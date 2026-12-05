"""Prove that conditional activation guards reject the observed regression."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "skills/booklean/scripts"))

from search_countermodels import search
from verify_certificates import certificate


def experiment(conditions, target, must_allow):
    groups = [{"id": f"p{i}", "expr": expr} for i, expr in enumerate(conditions)]
    query = {"id": "q_regression", "kind": "entailment", "case": "default",
             "premises": [g["id"] for g in groups], "target": "t"}
    corpus = {"model": {"variables": {"p": "bool", "q": "bool", "r": "bool"},
                        "groups": groups + [{"id": "t", "expr": target}]}}
    outcome = search(corpus, query, 1000)
    declarations, required, reason = certificate(corpus, query, outcome)
    assert outcome["status"] == "unsat"
    assert bool(required) == must_allow, (outcome, declarations, reason)
    print(conditions, target, [item["status"] for item in outcome["activation_checks"]], reason)


def main():
    experiment(["p"], "implies(not p, q)", False)
    experiment(["p"], "implies(p, p)", True)
    experiment(["p"], "implies(p, implies(not p, q))", False)
    experiment([], "implies(p, p) and implies(not p, not p)", True)


if __name__ == "__main__":
    main()
