"""Compute registered-set bounds separately from discovery-query evidence."""
from collections import Counter


def frozen_validity(rows):
    statuses = Counter(row["status"] for row in rows)
    n = len(rows)
    accepted, invalid = statuses["valid"], statuses["invalid"]
    return {"valid": accepted, "invalid": invalid, "unresolved": n - accepted - invalid,
            "denominator": n,
            "validity_bounds": None if not n else [accepted / n, 1 - invalid / n]}


def discovery_profile(queries):
    audited = [q for q in queries if q.get("verification", {}).get("verified") and q["kind"] == "entailment"]
    nonvacuous = sum(q["result"]["status"] == "unsat"
                     and bool(q["result"].get("activation_checks"))
                     and all(w["status"] == "sat" for w in q["result"]["activation_checks"]) for q in audited)
    refuted = sum(q["result"]["status"] == "sat" and "assignment" in q["result"] for q in audited)
    return {"scope": "inherited search queries, including probes", "checked_entailments": len(audited),
            "nonvacuous_proofs": nonvacuous, "counterexamples": refuted,
            "open_queries": sum(q["status"] == "open" for q in queries),
            "rejected_source_links": sum(q["status"] == "rejected" for q in queries)}
