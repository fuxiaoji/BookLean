"""Graph statistics for a specific directed graph, including cyclic inputs."""
from collections import deque


def reachable(graph, start):
    found = set()
    queue = list(graph[start])
    while queue:
        node = queue.pop()
        if node not in found:
            found.add(node)
            queue.extend(graph[node])
    return found


def summarize(nodes, pairs):
    graph = {n: set() for n in nodes}
    inverse = {n: set() for n in nodes}
    for a, b in pairs:
        if a in graph and b in graph:
            graph[a].add(b)
            inverse[b].add(a)
    components, belongs = [], {}
    influence = {n: reachable(graph, n) for n in nodes}
    for n in nodes:
        if n not in belongs:
            group = sorted(({n} | influence[n]) & ({n} | reachable(inverse, n)))
            for item in group:
                belongs[item] = len(components)
            components.append(group)
    condensed = [set() for _ in components]
    incoming = [0] * len(components)
    for a, neighbors in graph.items():
        for b in neighbors:
            c, d = belongs[a], belongs[b]
            if c != d and d not in condensed[c]:
                condensed[c].add(d)
                incoming[d] += 1
    queue = deque(i for i, degree in enumerate(incoming) if degree == 0)
    depth = [0] * len(components)
    while queue:
        node = queue.popleft()
        for child in condensed[node]:
            depth[child] = max(depth[child], depth[node] + 1)
            incoming[child] -= 1
            if incoming[child] == 0:
                queue.append(child)
    return {
        "nodes": len(graph), "edges": sum(map(len, graph.values())),
        "scc": components, "cycle_candidates": [c for c in components if len(c) > 1 or c[0] in graph[c[0]]],
        "mean_depth_on_scc_dag": sum(depth) / len(depth) if depth else None,
        "longest_chain_on_scc_dag": max(depth, default=0),
        "mean_direct_premises": sum(map(len, inverse.values())) / len(graph) if graph else None,
        "isolated_nodes": sum(not (graph[n] or inverse[n]) for n in graph),
        "influence": {n: len(v - {n}) for n, v in influence.items()},
        "in_degree": {n: len(inverse[n]) for n in graph},
    }
