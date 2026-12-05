"""Publish verified relations as scoped hyperedges beside the candidate graph."""

import json

from finalize import ROOT, read


def main():
    index = read(ROOT / "runs/index.json")
    for item in index["runs"].values():
        dest = ROOT / "runs" / item["directory"]
        graph = read(dest / "graph.json")
        corpus = read(dest / "frozen.json")
        queries = read(dest / "queries.json")["queries"]
        results = read(dest / "search.json")["results"]
        verification = read(dest / "certificates/verification.json")
        findings = {row["id"]: row for row in read(dest / "findings.json")["findings"]}
        models = dict(corpus.get("models", {}))
        if "model" in corpus:
            models["default"] = corpus["model"]
        groups = {k: {g["id"]: g for g in m["groups"]} for k, m in models.items()}
        edges = []
        for query in queries:
            qid = query["id"]
            if not verification["rows"].get(qid, {}).get("verified"):
                continue
            result = results[qid]
            case = groups[query["case"]]
            target = case[query["target"]]["claim_id"] if query["target"] else None
            outcome = result["status"]
            relation = {
                ("entailment", "sat"): "countermodel",
                ("entailment", "unsat"): "entails",
                ("consistency", "sat"): "compatible",
                ("consistency", "unsat"): "incompatible",
                ("equivalence", "sat"): "distinguishable",
                ("equivalence", "unsat"): "equivalent",
            }[(query["kind"], outcome)]
            edges.append({"from": [case[key]["claim_id"] for key in result.get("core", query["premises"])],
                          "to": target, "relation": relation, "status": "verified_model",
                          "scope": query["scope"], "case": query["case"],
                          "certificate": "certificates/BookLeanCertificates.lean", "declaration": qid,
                          "evidence": findings.get(qid, {}).get("evidence", "E2")})
        graph["verified_hyperedges"] = edges
        (dest / "graph_verified.json").write_text(json.dumps(graph, ensure_ascii=False, indent=2) + "\n",
                                                  encoding="utf-8")


if __name__ == "__main__":
    main()
