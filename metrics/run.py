"""Measure each frozen formal model compartment and build auditable receipts."""
from collections import Counter, defaultdict
from pathlib import Path
import sys
import z3

from atlas.build.lean_export import ROOT, RUNS, read, write
from atlas.build.data import model_cases
from .argument_validity import discovery_profile, frozen_validity
from .coverage import coverage
from .consistency import measure
from .interpretation import stability
from .proof_structure import summarize

sys.path.insert(0, str(ROOT / "skills/booklean/scripts"))
from logic import names, parse, smt


def finite_oracle(variables, constraints):
    expressions = {key: parse(value, variables) for key, value in constraints.items()}
    used = set().union(*(names(x) for x in expressions.values()))
    symbols = {name: (z3.Bool(name) if variables[name] == "bool" else z3.Int(name)) for name in sorted(used)}
    solver = z3.Solver()
    solver.set(timeout=2000)
    for name, symbol in symbols.items():
        if variables[name] != "bool":
            low, high = variables[name]
            solver.add(symbol >= low, symbol <= high)
    guards = {key: z3.FreshBool("include") for key in constraints}
    for key in constraints:
        solver.add(z3.Implies(guards[key], smt(expressions[key], symbols)))

    def oracle(ids):
        answer = solver.check(*(guards[key] for key in ids))
        if answer != z3.sat:
            return str(answer), None
        model = solver.model()
        return "sat", {key: z3.is_true(value) if variables[key] == "bool" else value.as_long()
                       for key, s in symbols.items() if (value := model.eval(s, model_completion=True)) is not None}

    return oracle


def compartments(frozen, book):
    result = []
    chapter_position = {s["id"]: i for i, s in enumerate(book["sections"])}
    for case, model in model_cases(frozen).items():
        groups = defaultdict(list)
        for group in model["groups"]:
            if group["role"] != "target":
                groups[group.get("scope") or case].append(group)
        for scope, members in groups.items():
            if not members:
                continue
            expressions = {g["id"]: g["expr"] for g in members}
            model_oracle = finite_oracle(model["variables"], expressions)
            scores = measure(expressions, model_oracle,
                             weights={g["id"]: 1 if g["role"] == "assumption" else 2 for g in members})
            premises = [g["id"] for g in members if g["role"] != "assumption"]
            scores["premise_definition_only"] = measure(premises, model_oracle) if premises else None
            by_id = {g["id"]: g for g in members}
            scores["scope"] = scope
            scores["case"] = case
            scores["units"] = members
            scores["domain"] = model["variables"]
            status = {}
            augmented = finite_oracle(model["variables"], expressions | {
                f"__neg_{i}": f"not ({value})" for i, value in expressions.items()})
            for token in expressions:
                others = [key for key in expressions if key != token]
                without = augmented(others)[0]
                if without == "sat":
                    test, witness = augmented([*others, f"__neg_{token}"])
                    status[token] = {"status":{"sat":"independent","unsat":"redundant"}.get(test,"unknown"),
                                     "countermodel_without_unit":witness}
                else:
                    status[token] = {"status":"masked_by_incompatible_remainder" if without=="unsat" else "unknown"}
            scores["independence"] = status
            scores["conflict_footprints"] = []
            for conflict in scores.get("mus", []):
                chapters = sorted({book["claims"][by_id[k]["claim_id"]]["chapter"] for k in conflict})
                positions = [chapter_position[c] for c in chapters if c in chapter_position]
                scores["conflict_footprints"].append(
                    {"units": conflict, "chapters": chapters, "chapter_count": len(chapters),
                     "includes_optional_assumption": any(by_id[k]["role"] == "assumption" for k in conflict),
                     "model_module_count": 1, "indexed_position_distance": max(positions) - min(positions) if positions else None})
            result.append(scores)
    return result


def profile(key, run, *, book=None, frozen=None):
    if book is None:
        book = read(ROOT / "atlas/graph_export/data" / f"{key}.json")
    if frozen is None:
        frozen = read(ROOT / "runs" / run["directory"] / "frozen.json")
    scopes = compartments(frozen, book)
    cs = list(book["claims"])
    edges = [(e["to"], e["from"]) for e in book["source_edges"] if e["relation"] == "derives"]
    graph = summarize(cs, edges)
    checked_arcs = defaultdict(list)
    for q in book["queries"]:
        if q["status"] != "checked" or q["kind"] != "entailment" or q["result"]["status"] != "unsat":
            continue
        if not q.get("conclusion_group"):
            continue
        gate = q["id"]
        scoped = (q["case"], q["scope"])
        checked_arcs[scoped].extend((g["id"], gate) for g in q["groups"])
        checked_arcs[scoped].append((gate, q["conclusion_group"]["id"]))
    verified_graph = [{"case":case, "scope":scope, **summarize(sorted({i for e in arcs for i in e}), arcs)}
                      for (case,scope),arcs in checked_arcs.items()]
    cross = sum(book["claims"][a]["chapter"] != book["claims"][b]["chapter"] for a, b in edges)
    # A known source-rejected conflict uses a common query ID across the two explicit models.
    aligned = {}
    contrast = {
        "capital": ("capital_revision", "original", "repaired"),
        "capital_revision": ("capital", "repaired", "original"),
    }
    if key in contrast:
        other, this_side, other_side = contrast[key]
        other_book = read(ROOT / "atlas/graph_export/data" / f"{other}.json")
        for qid in ["q_d7ca180374739c1e"]:
            statuses = {}
            for version, candidate in [(this_side, book), (other_side, other_book)]:
                q = next(q for q in candidate["queries"] if q["id"] == qid)
                statuses[version] = {"unsat": "conflict", "sat": "compatible"}.get(q["result"]["status"], "unknown")
            aligned[qid] = statuses
    registered = [a for a in book["registered_arguments"] if a["kind"]=="source_projection"]
    # Machine projections alone do not resolve the source-soundness judgment.
    summary = {
        "finite_compartments": len(scopes), "complete_compartments": sum(r["status"] == "complete" for r in scopes),
        "sum_local_MUS": sum(r.get("mus_count_lower", 0) for r in scopes),
        "sum_MUS_without_optional_assumptions": sum((r["premise_definition_only"] or {}).get("mus_count_lower", 0) for r in scopes),
        "registered_source_validity": frozen_validity(registered),
        "registered_source_named_projection_checks": sum(a["compiled"] for a in registered),
        "cross_chapter_source_edges": {"numerator": cross, "denominator": len(edges)},
        "source_graph_cycles": len(graph["cycle_candidates"]),
        "within_chapter_source_connection_fraction": (len(edges)-cross)/len(edges) if edges else None,
        "longest_verified_chain_gate_edges_within_scope": max((r["longest_chain_on_scc_dag"] for r in verified_graph),default=0),
        "registered_implicit_assumption_candidates": sum(len(c.get("implicit_premise_candidates", [])) for c in book["claims"].values()),
        "optional_assumption_constraints": sum(g["role"] == "assumption" for r in scopes for g in r["units"]),
        "independence_outcomes": dict(Counter(x["status"] for r in scopes for x in r["independence"].values())),
        "verified_necessity_sufficiency_confusions_from_original": None,
        "verified_drift_induced_source_failures": None,
        "confirmed_source_circular_arguments": None,
    }
    return {"summary": summary, "coverage": coverage(book),
            "query_profile": discovery_profile(book["queries"]),
            "source_graph": graph, "verified_conditional_graph": verified_graph,
            "case_summary": [dict(case=x["case"], scope=x["scope"], units=x.get("denominator"), mus=x.get("mus_count_lower"),
                                  repair=x.get("minimum_repair", {}).get("repair")) for x in scopes],
            "scopes": scopes, "interpretation": stability(aligned)}


def main():
    index = read(ROOT / "runs/index.json")["runs"]
    results = {key: profile(key, index[key]) for key in RUNS}
    write(ROOT / "atlas/graph_export/metrics.json", results)
    for key, result in results.items():
        print(key, result["summary"])


if __name__ == "__main__":
    main()
