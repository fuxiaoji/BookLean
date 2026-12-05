"""Select connected finite-model queries from the frozen claim registry."""

import argparse
from collections import defaultdict, deque
from itertools import combinations

from common import digest, read, write
from logic import names, parse
from validate_registry import models, validate


def generate(corpus, mode, limit):
    lanes = defaultdict(list)
    width = 2 if mode == "quick" else 4
    for case, model in sorted(models(corpus).items()):
        scopes = defaultdict(list)
        for group in model["groups"]:
            expr = parse(group["expr"], model["variables"])
            scopes[group["scope"]].append(dict(group, variables=names(expr)))
        for scope, rows in sorted(scopes.items()):
            rows.sort(key=lambda row: row["id"])

            def linked(a, b):
                if a["claim_id"] == b["claim_id"]:
                    return a["interpretation"] == b["interpretation"]
                return bool(a["variables"] & b["variables"] or set(a["concepts"]) & set(b["concepts"]))

            def add(kind, parts, target=None, purpose=""):
                groups = list(parts) + ([target] if target else [])
                chapters = sorted({g["chapter"] for g in groups})
                shared = set().union(*(set(g["concepts"]) for g in groups))
                query = {"case": case, "scope": scope, "kind": kind, "premises": [g["id"] for g in parts],
                         "target": target["id"] if target else None, "purpose": purpose,
                         "chapters": chapters, "concepts": sorted(shared)}
                query["id"] = "q_" + digest(query)[:16]
                score = 8 * (len(chapters) > 1) + 2 * len(groups) - len(shared)
                lanes[purpose or kind].append((score, query))

            base = [row for row in rows if row["role"] in {"premise", "definition"}]
            definitions = [row for row in base if row["role"] == "definition"]
            assumptions = [row for row in rows if row["role"] == "assumption"]
            targets = [row for row in rows if row["role"] == "target"]
            neighbors = {row["id"]: [other for other in base if other is not row and linked(row, other)][:12]
                         for row in rows}
            for a, b in combinations(definitions, 2):
                if set(a["concepts"]) & set(b["concepts"]):
                    add("equivalence", [a, b], purpose="concept_drift")
            # Explore connected subsets by adding only adjacent vertices.
            queue = deque((row,) for row in base)
            visited = set()
            while queue and len(visited) < max(500, 12 * limit):
                parts = queue.popleft()
                key = tuple(sorted(row["id"] for row in parts))
                if key in visited:
                    continue
                visited.add(key)
                claim_versions = defaultdict(set)
                for row in parts:
                    claim_versions[row["claim_id"]].add(row["interpretation"])
                if any(len(v) > 1 for v in claim_versions.values()):
                    continue
                ordered = sorted(parts, key=lambda row: row["id"])
                if len(parts) > 1:
                    add("consistency", ordered)
                if len(parts) < width:
                    for row in {g["id"]: g for part in parts for g in neighbors[part["id"]]}.values():
                        if row not in parts:
                            queue.append((*parts, row))
            for target in targets:
                add("entailment", [], target, "independence")
                candidates = neighbors[target["id"]]
                for count in range(1, min(width, len(candidates)) + 1):
                    for parts in combinations(candidates[:8], count):
                        ids = [row["claim_id"] for row in parts]
                        if len(set(ids)) != len(ids):
                            continue
                        add("entailment", parts, target)
                        if mode == "deep" and count < width:
                            for assumption in assumptions:
                                if linked(target, assumption) and assumption["expr"] != target["expr"]:
                                    add("entailment", [*parts, assumption], target, "repair")
                if not candidates:
                    for assumption in assumptions:
                        if linked(target, assumption) and assumption["expr"] != target["expr"]:
                            add("entailment", [assumption], target, "repair")
    ranked = {}
    for lane, entries in sorted(lanes.items()):
        # Round-robin model scopes before taking additional variants in a scope.
        scopes = defaultdict(list)
        for score, query in sorted(entries, key=lambda pair: (-pair[0], pair[1]["id"])):
            scopes[(query["case"], query["scope"])].append(query)
        by_scope = [deque(entries) for entries in scopes.values()]
        ranked[lane] = deque()
        while any(by_scope):
            for queue in by_scope:
                if queue:
                    ranked[lane].append(queue.popleft())
    result = []
    while any(ranked.values()) and len(result) < limit:
        for queue in ranked.values():
            if queue and len(result) < limit:
                result.append(queue.popleft())
    return {"corpus_sha256": digest(corpus), "mode": mode, "limit": limit,
            "enumerated": sum(map(len, lanes.values())), "queries": result}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    parser.add_argument("output")
    parser.add_argument("--mode", choices=["quick", "deep"], default="quick")
    parser.add_argument("--limit", type=int, default=100)
    args = parser.parse_args()
    corpus = read(args.corpus)
    validate(corpus)
    write(args.output, generate(corpus, args.mode, args.limit))


if __name__ == "__main__":
    main()
