"""Build the claim graph and find strongly connected argument components."""

import argparse
from collections import defaultdict
from itertools import combinations

from common import read, write
from validate_registry import validate

RELATIONS = {"definition_dependency", "cites", "entails", "equivalent", "derives",
             "potential_conflict", "scope_includes", "interpretation_disagrees"}


def build(corpus):
    claims = {c["claim_id"]: c for c in corpus["claims"]}
    graph = {key: [] for key in claims}
    reverse = {key: [] for key in claims}
    edges = []
    concept_index = defaultdict(list)
    for key, claim in claims.items():
        for concept in claim["concepts"]:
            concept_index[concept].append(key)
        for target in claim["dependencies"]:
            edges.append({"from": key, "to": target, "relation": "derives", "status": "candidate"})
            graph[key].append(target)
            reverse[target].append(key)
    for edge in corpus.get("relations", []):
        if (edge["from"] not in claims or edge["to"] not in claims
                or edge["relation"] not in RELATIONS or edge["status"] not in {"source", "candidate"}):
            raise ValueError(f"Invalid input graph edge: {edge}")
        edges.append(edge)
    types = {c["id"]: c for c in corpus["concepts"]}
    drift = []
    for key, concept in types.items():
        for a, b in combinations(concept["definitions"], 2):
            changed = [field for field in ("unit", "level") if a.get(field) and b.get(field)
                       and a[field] != b[field]]
            if changed or a["meaning"] != b["meaning"]:
                drift.append({"concept": key, "definition_a": a, "definition_b": b, "dimensions": changed})
    return {"claims": list(claims), "concept_index": dict(concept_index), "edges": edges,
            "argument_cycles": cycles(graph, reverse), "possible_definition_changes": drift}


def cycles(graph, reverse):
    seen, order = set(), []
    for node in graph:
        if node in seen:
            continue
        stack = [(node, iter(graph[node]))]
        seen.add(node)
        while stack:
            key, neighbors = stack[-1]
            neighbor = next(neighbors, None)
            if neighbor is None:
                order.append(key)
                stack.pop()
            elif neighbor not in seen:
                seen.add(neighbor)
                stack.append((neighbor, iter(graph[neighbor])))
    seen.clear()
    components = []
    for node in reversed(order):
        if node in seen:
            continue
        current, stack = [], [node]
        seen.add(node)
        while stack:
            key = stack.pop()
            current.append(key)
            for neighbor in reverse[key]:
                if neighbor not in seen:
                    seen.add(neighbor)
                    stack.append(neighbor)
        if len(current) > 1 or node in graph[node]:
            components.append(sorted(current))
    return sorted(components)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    parser.add_argument("output")
    args = parser.parse_args()
    corpus = read(args.corpus)
    validate(corpus)
    write(args.output, build(corpus))


if __name__ == "__main__":
    main()
