"""Run Lean-only baselines and score the frozen eight-case experiment."""

import argparse
import collections
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "skills/booklean/scripts"))
from common import read, write
from logic import conjunction, lean, relation
from search_countermodels import query_parts
from summarize_findings import classify
from verify_certificates import AXIOMS, FOOTER, HEADER, binders, dependencies, invoke, theorem


def baseline(arm, corpus, answers, dest, lean_bin):
    text, methods = [HEADER], {}
    for case, answer in answers.items():
        query = dict(answer, case=case)
        model = corpus["models"][case]
        by_id = {row["id"]: row for row in model["groups"]}
        original = query["premises"]
        if arm == "b" and query["target"]:
            chapter = by_id[query["target"]]["chapter"]
            query["premises"] = [key for key in original if by_id[key]["chapter"] == chapter]
        elif arm == "b" and len({by_id[key]["chapter"] for key in original}) > 1:
            methods[case] = {"status": "UNKNOWN", "reason": "Global comparison requires a shared theory"}
            continue
        variables, premises, target = query_parts(corpus, query)
        expression = relation(query["kind"], premises, target)
        name = "q_" + case
        text.append(theorem(name, expression, variables))
        methods[case] = {"retained_premises": query["premises"], "checks": {name: {
            "consistency": "INCONSISTENT", "entailment": "PROVED", "equivalence": "PROVED"}[query["kind"]]}}
        if query["kind"] in {"consistency", "entailment"}:
            feasible = conjunction(premises)
            keys, types = binders(feasible, variables)
            prefix = "".join(f"∃ v_{key} : {types[key]}, " for key in keys)
            guard = name + "_feasible"
            text.append(f"\ntheorem {guard} : {prefix}{lean(feasible, variables)} := by decide\n"
                        f"#print axioms {guard}\n")
            if query["kind"] == "consistency":
                methods[case]["checks"][guard] = "COMPATIBLE"
            else:
                methods[case]["guard"] = guard
    text.append(FOOTER)
    file = dest / f"Baseline{arm.upper()}.lean"
    file.write_text("".join(text), encoding="utf-8")
    result = invoke([lean_bin, str(file)], dest, 240)
    deps = dependencies(result["output"])
    for method in methods.values():
        method.setdefault("status", "UNKNOWN")
        guard = method.get("guard")
        if guard is not None and (guard not in deps or not deps[guard] <= AXIOMS):
            continue
        for name, status in method.get("checks", {}).items():
            if name in deps and deps[name] <= AXIOMS:
                method["status"] = status
    return {"checks": result, "results": methods, "new_host_assignments": 0, "exact_tokens": None,
            "uses_frozen_theory_ir": True}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("booklean_run", type=Path)
    args = parser.parse_args()
    dest = ROOT / "experiments/controls"
    answers = read(dest / "answer_key.json")
    corpus = read(dest / "corpus.json")
    lean_bin = os.environ.get("BOOKLEAN_LEAN", "lean")
    results = {"A": read(dest / "baseline_a.json")}
    for arm in ("b", "c"):
        run = baseline(arm, corpus, answers, dest, lean_bin)
        write(dest / f"baseline_{arm}.json", run)
        results[arm.upper()] = run
    queries = read(args.booklean_run / "queries.json")
    searched = read(args.booklean_run / "search.json")
    verified = read(args.booklean_run / "certificates/verification.json")
    data = {}
    for case, expected in answers.items():
        query = next((q for q in queries["queries"] if q["case"] == case
                      and q["kind"] == expected["kind"] and set(q["premises"]) == set(expected["premises"])
                      and q["target"] == expected["target"]), None)
        if query is None:
            data[case] = {"status": "UNKNOWN", "reason": "Query was not selected"}
        else:
            qid = query["id"]
            cert = verified["rows"].get(qid, {})
            status = classify(query, searched["results"][qid], cert.get("verified", False))[1]
            data[case] = {"status": status, "qid": qid, "minimal": cert.get("deletion_minimal", False)}
    results["BookLean"] = {"results": data, "search_calls": sum(v["calls"] for v in searched["results"].values()),
                           "search_seconds": sum(v["elapsed_s"] for v in searched["results"].values()),
                           "lean_seconds": sum(verified[k]["seconds"] for k in ("initial", "build"))}
    scored = {}
    for arm, result in results.items():
        scores = collections.Counter()
        for case, expected in answers.items():
            status = result["results"].get(case, {}).get("status", "UNKNOWN")
            if status == expected["status"]:
                scores["correct"] += 1
                if status in {"COUNTERMODEL", "INCONSISTENT"}:
                    scores["true_issues"] += 1
            elif status == "UNKNOWN":
                scores["unknown"] += 1
            else:
                scores["wrong"] += 1
        scored[arm] = dict(scores)
    write(dest / "comparison.json", {"scores": scored, "expectations": answers, "results": results})
    print(scored)


if __name__ == "__main__":
    main()
