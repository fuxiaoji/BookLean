"""Solve frozen bounded queries and minimize conflict sets by deletion."""

import argparse
import time

import z3

from common import digest, read, write
from logic import activation_conditions, conjunction, names, parse, relation, smt
from validate_registry import models


def query_parts(corpus, query):
    model = models(corpus)[query["case"]]
    groups = {g["id"]: g for g in model["groups"]}
    variables = model["variables"]

    def formula(key):
        return parse(groups[key]["expr"], variables)

    parts = [formula(key) for key in query["premises"]]
    target = formula(query["target"]) if query["target"] else None
    return variables, parts, target


def find(expr, variables, timeout_ms, calls):
    domain = {name: variables[name] for name in sorted(names(expr))}
    symbols = {name: z3.Bool(name) if bounds == "bool" else z3.Int(name)
               for name, bounds in domain.items()}
    solver = z3.Solver()
    solver.set(timeout=timeout_ms, random_seed=0)
    for name, bounds in domain.items():
        if bounds != "bool":
            solver.add(symbols[name] >= bounds[0], symbols[name] <= bounds[1])
    solver.add(smt(expr, symbols))

    def check():
        calls[0] += 1
        return solver.check()

    status = check()
    if status == z3.unknown:
        return {"status": "unknown", "reason": solver.reason_unknown()}
    if status == z3.unsat:
        return {"status": "unsat"}
    model = solver.model()
    # Canonicalize toward False and low absolute integer magnitudes when
    # a few cheap trial assignments suffice. Preserve the last SAT model.
    for name, bounds in domain.items():
        symbol = symbols[name]
        if bounds == "bool":
            trials = [False]
        else:
            lo, hi = bounds
            start = min(max(0, lo), hi)
            trials = [n for n in (start, start - 1, start + 1, start - 2, start + 2) if lo <= n <= hi]
        for candidate in trials:
            solver.push()
            solver.add(symbol == candidate)
            result = check()
            if result == z3.sat:
                model = solver.model()
            solver.pop()
            if result == z3.sat:
                solver.add(symbol == candidate)
                break
    values = {name: z3.is_true(model.eval(symbol, model_completion=True)) if domain[name] == "bool"
              else model.eval(symbol, model_completion=True).as_long() for name, symbol in symbols.items()}
    return {"status": "sat", "assignment": values}


def search(corpus, query, timeout_ms):
    start = time.perf_counter()
    calls = [0]
    variables, premises, target = query_parts(corpus, query)
    expr = relation(query["kind"], premises, target)
    result = find(expr, variables, timeout_ms, calls)
    result["id"] = query["id"]
    if result["status"] == "unsat" and query["kind"] == "entailment":
        result["activation_checks"] = [find(condition, variables, timeout_ms, calls)
                                       for condition in activation_conditions(premises, target)]
    if result["status"] == "unsat" and query["kind"] == "consistency":
        working = list(zip(query["premises"], premises))
        for key in query["premises"]:
            rest = [(k, p) for k, p in working if key != k]
            attempt = find(conjunction([p for _, p in rest]), variables, timeout_ms, calls)
            if attempt["status"] == "unsat":
                working = rest
        result["core"] = [k for k, _ in working]
        result["deletions"] = {
            key: find(conjunction([p for k, p in working if k != key]), variables, timeout_ms, calls)
            for key, _ in working
        }
    result["calls"] = calls[0]
    result["elapsed_s"] = round(time.perf_counter() - start, 6)
    return result


def run_search(corpus, queries, timeout_ms, saved=None, checkpoint=None):
    if queries["corpus_sha256"] != digest(corpus):
        raise ValueError("Query registry does not match frozen corpus")
    key = {"queries_sha256": digest(queries), "timeout_ms": timeout_ms, "z3_version": z3.get_version_string(),
           "activation_check_version": 1}
    if saved and saved.get("configuration") != key:
        raise ValueError("Existing search checkpoint has different configuration")
    state = saved or {"configuration": key, "results": {}}
    for query in queries["queries"]:
        if query["id"] not in state["results"]:
            state["results"][query["id"]] = search(corpus, query, timeout_ms)
            if checkpoint:
                write(checkpoint, state)
    return state


def main():
    from pathlib import Path

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    parser.add_argument("queries")
    parser.add_argument("output", type=Path)
    parser.add_argument("--timeout-ms", type=int, default=1000)
    args = parser.parse_args()
    result = run_search(read(args.corpus), read(args.queries), args.timeout_ms,
                        read(args.output) if args.output.exists() else None, args.output)
    write(args.output, result)


if __name__ == "__main__":
    main()
