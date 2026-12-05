"""Freeze, certify and score paired, source-grouped synthetic argument text."""
from argparse import ArgumentParser
from collections import defaultdict
from functools import lru_cache
from hashlib import sha256
from itertools import product
import json
import random
import re
import subprocess

from atlas.build.lean_export import ROOT, lean_tool, read, write
from metrics.run import finite_oracle
from logic import conjunction, negation, parse
from search_countermodels import search as v1_search
from verify_certificates import theorem

OUT = ROOT / "benchmark"
VARS = dict.fromkeys(("p", "q", "r"), "bool")
SEEDS = (17, 41, 73)
DOSES = (0, 5, 10, 20, 40)
# Each row gives clean premises, clean conclusion, edited premises, edited conclusion.
EDIT = {
    "missing_condition": (["p", "implies(p,q)"], "q", ["implies(p,q)"], "q"),
    "insert_conflict": (["p", "implies(p,q)"], "q", ["p", "not p", "implies(p,q)"], "q"),
    "quantifier_on_two_objects": (["p and r"], "p", ["p or r"], "p"),
    "definition_swap": (["p", "iff(p,q)"], "q", ["p", "iff(p,r)"], "q"),
    "shift_time": (["p", "implies(p,q)"], "q", ["p", "implies(p,q)"], "r"),
    "necessity_as_sufficiency": (["p", "implies(p,q)"], "q", ["q", "implies(p,q)"], "p"),
    "reverse_direction": (["p", "implies(p,q)"], "q", ["p", "implies(q,p)"], "q"),
    "ungrounded_cycle": (["p", "implies(p,q)", "implies(q,p)"], "q",
                         ["implies(p,q)", "implies(q,p)"], "q"),
    "unconditional_generalization": (["implies(p,q)", "p and r"], "q",
                                     ["implies(p,q)", "r"], "q"),
}
TOPICS = (
    ("the gate is open", "the indicator lights", "the backup is active"),
    ("the assumption holds today", "the prediction holds today", "the prediction holds tomorrow"),
    ("the first sample passes", "the guarantee applies", "the second sample passes"),
    ("the cost condition holds", "the margin is positive", "the accounting period changes"),
    ("the module is active", "the conclusion follows in this context", "another module is active"),
    ("the order is confirmed", "the receipt is valid", "the second order is confirmed"),
    ("the original rule applies", "the statement is accepted", "the revised rule applies"),
    ("the premise is available", "the conclusion is justified", "the extended scope applies"),
)


def eval_expr(expr, valuation):
    _, kind, *parts = expr
    if kind in {"var", "value"}:
        return valuation[parts[0]] if kind == "var" else parts[0]
    args = [eval_expr(p, valuation) for p in parts]
    if kind == "and": return all(args)
    if kind == "or": return any(args)
    if kind == "not": return not args[0]
    if kind == "iff": return args[0] == args[1]
    if kind == "implies": return not args[0] or args[1]
    raise ValueError(kind)


def english(expr, labels):
    _, kind, *parts = expr
    if kind == "var": return labels[parts[0]]
    if kind == "value": return str(parts[0]).lower()
    args = [english(p, labels) for p in parts]
    if kind == "not": return "it is false that (" + args[0] + ")"
    if kind == "implies": return f"if {args[0]}, then {args[1]}"
    join = {"iff": " if and only if ", "and": " and ", "or": " or "}[kind]
    return "(" + join.join(args) + ")"


def cell(ground, row, edited, paraphrased, labels):
    premises, conclusion = row[2:] if edited else row[:2]
    if paraphrased:
        premises = [f"not not ({x})" for x in reversed(premises)]
        conclusion = f"not not ({conclusion})"
    exprs = [parse(s, VARS) for s in premises]
    target = parse(conclusion, VARS)
    text = "Given " + "; ".join(english(p, labels) for p in exprs) + ". Hence " + english(target, labels) + "."
    return {"premises": premises, "conclusion": conclusion, "text": text,
            "injection": ground if edited else None}


def freeze():
    buckets = defaultdict(list)
    types = list(EDIT)
    for seed in SEEDS:
        for number in range(8):
            rng = random.Random(seed * 100 + number)
            pattern = [types[(j + number + seed) % len(types)] for j in range(20)]
            places = rng.sample(range(20), 20)
            source = f"s{seed}_{number}"
            for dose in [*DOSES, "paraphrase"]:
                injected = set(places[:(dose // 5)]) if isinstance(dose, int) else set()
                rows = []
                for j, ground in enumerate(pattern):
                    labels = dict(zip(VARS, TOPICS[(j + number + seed) % len(TOPICS)]))
                    rows.append(cell(ground, EDIT[ground], j in injected, dose == "paraphrase", labels))
                split = "train" if number < 4 else "test"
                kind = "paraphrases" if dose == "paraphrase" else "clean" if dose == 0 else "corrupted"
                buckets[kind].append({"id": f"{source}_{dose}", "group": source, "split": split, "seed": seed,
                                      "dose": 0 if dose == "paraphrase" else dose, "units": rows})
    for category, rows in buckets.items():
        write(OUT / category / "set.json", rows)
    manifest = {name: sha256((OUT / name / "set.json").read_bytes()).hexdigest() for name in sorted(buckets)}
    write(OUT / "frozen.json", manifest)


def frozen_samples():
    for category, digest in read(OUT / "frozen.json").items():
        path = OUT / category / "set.json"
        if sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Frozen input changed: {category}")
        yield from read(path)


def signature(p, t):
    return "u_" + sha256(json.dumps([p, t]).encode()).hexdigest()[:12]


@lru_cache(maxsize=None)
def evidence(premises, conclusion):
    parsed = [parse(p, VARS) for p in premises]
    target = parse(conclusion, VARS)
    premise_expr = conjunction(parsed)
    falsifier = conjunction([*parsed, negation(target)])
    good, bad = None, None
    for bitset in product((False, True), repeat=len(VARS)):
        val = dict(zip(VARS, bitset))
        if eval_expr(premise_expr, val):
            good = val if good is None else good
            if not eval_expr(target, val) and bad is None:
                bad = val
    members = {f"p{i}": formula for i, formula in enumerate(premises)}
    oracle = finite_oracle(VARS, dict(members, contrary=f"not ({conclusion})"))
    ids = list(members)
    premises_sat = oracle(ids)[0] == "sat"
    refuted = oracle([*ids, "contrary"])[0] == "sat"
    assert (premises_sat, refuted) == (good is not None, bad is not None)
    corpus = {"model": {"variables": VARS, "groups": [{"id": k, "expr": v} for k,v in members.items()]+
                         [{"id": "conclusion", "expr": conclusion}]}}
    uid = signature(premises, conclusion)
    result = v1_search(corpus, {"id": uid, "case": "default", "premises": ids,
                               "target": "conclusion", "kind": "entailment"}, 1500)
    raw_v1_outcome = result["status"]
    v1_counterexample = raw_v1_outcome == "sat"
    v1_vacuous = raw_v1_outcome == "unsat" and any(x["status"] == "unsat" for x in result.get("activation_checks", []))
    return {"truth": "inconsistent" if good is None else "invalid" if bad else "valid",
            "one_formalization": int(refuted), "v1_counterexample": int(v1_counterexample or v1_vacuous),
            "v2_nonvacuous": int(not premises_sat or refuted),
            "witness": bad, "activation": good,
            "lean": [theorem(uid+"_premises", premise_expr, VARS, good),
                     theorem(uid+"_conclusion", falsifier, VARS, bad)]}


def rates(truth, guess):
    tp = sum(a and b for a,b in zip(truth,guess))
    fp = sum(not a and b for a,b in zip(truth,guess))
    fn = sum(a and not b for a,b in zip(truth,guess))
    tn = len(truth)-tp-fp-fn
    return {"tp":tp,"fp":fp,"fn":fn,"tn":tn, "precision":tp/(tp+fp) if tp+fp else None,
            "recall":tp/(tp+fn) if tp+fn else None, "f1":2*tp/(2*tp+fp+fn) if 2*tp+fp+fn else None,
            "false_positive_rate":fp/(fp+tn) if fp+tn else None}


def evaluate():
    from scipy.stats import spearmanr
    from sklearn.metrics import average_precision_score, roc_auc_score
    lines, cases, encoded = [], [], {}
    for sample in frozen_samples():
        tested = []
        for item in sample["units"]:
            p, t = tuple(item["premises"]), item["conclusion"]
            certificate = evidence(p, t)
            assert (certificate["truth"] != "valid") == bool(item["injection"]), (sample["id"], item)
            uid = signature(p, t)
            if uid not in encoded:
                encoded[uid] = True
                lines.extend(certificate["lean"])
            tested.append(dict({k:v for k,v in certificate.items() if k != "lean"},
                               injection=item["injection"], certificate=uid))
        cases.append({k:v for k,v in sample.items() if k != "units"} | {"results": tested})
    cert_path = ROOT / "lean/BookLean/Metrics/LogicBench.lean"
    cert_path.write_text("import Lean\n\nnamespace BookLean.LogicBench\n"
                         + "".join(lines) + "\nend BookLean.LogicBench\n", encoding="utf-8")
    execution = subprocess.run([lean_tool(), str(cert_path)], capture_output=True, encoding="utf-8",
                               errors="replace", timeout=180)
    log = OUT / "evaluation" / "logicbench-lean.log"
    log.parent.mkdir(parents=True, exist_ok=True)
    log.write_text(execution.stdout + execution.stderr, encoding="utf-8")
    execution.check_returncode()
    if "sorryAx" in execution.stdout:
        raise ValueError("Uncertified Lean code")
    test = [c for c in cases if c["split"] == "test"]
    if {c["group"] for c in test} & {c["group"] for c in cases if c["split"] == "train"}:
        raise ValueError("Group leakage")
    scores={}
    for method in ("one_formalization", "v1_counterexample", "v2_nonvacuous"):
        labels = [int(c["dose"]>0) for c in test]
        sums = [sum(r[method] for r in c["results"]) for c in test]
        score = rates(labels, [v>0 for v in sums])
        score["auroc"] = roc_auc_score(labels,sums)
        score["auprc_average_precision"] = average_precision_score(labels,sums)
        score["spearman"] = float(spearmanr([c["dose"] for c in test],sums).statistic)
        score["unit"] = rates([bool(r["injection"]) for c in test for r in c["results"]],
                              [r[method] for c in test for r in c["results"]])
        score["paraphrase_max_change"] = max(abs(sums[i] - sums[j]) for i,c in enumerate(test)
                                              for j,d in enumerate(test) if c["group"]==d["group"] and c["dose"]==d["dose"]==0)
        score["seeds"] = {str(seed): rates([c["dose"]>0 for c in test if c["seed"]==seed],
                                           [sums[i]>0 for i,c in enumerate(test) if c["seed"]==seed]) for seed in SEEDS}
        scores[method] = score
    write(OUT / "evaluation" / "results.json", {"documents": len(cases), "units": sum(len(c["results"]) for c in cases),
          "lean_distinct_formulations": len(encoded), "lean_theorems": len(lines), "test_documents": len(test),
          "scores": scores, "rows": cases})
    print(json.dumps(scores, ensure_ascii=False))


def main():
    cli = ArgumentParser()
    cli.add_argument("--freeze", action="store_true")
    args = cli.parse_args()
    if args.freeze:
        freeze()
    else:
        evaluate()


if __name__ == "__main__":
    main()
