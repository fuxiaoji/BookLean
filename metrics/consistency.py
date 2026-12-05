"""Enumerate MUS/MCS by subset blocking against a fixed monotone oracle."""

from fractions import Fraction
from collections import defaultdict
from itertools import combinations
import z3


def measure(clauses, oracle, *, weights=None, budget=10000):
    """oracle(ids) returns (sat|unsat|unknown, witness). Empty set must be admissible."""
    ids = tuple(clauses)
    weights = weights or {i: 1 for i in ids}
    if not ids or len(set(ids)) != len(ids) or set(weights) != set(ids) or any(
            not isinstance(w, int) or w <= 0 for w in weights.values()):
        raise ValueError("Expected distinct constraints and positive integer weights")
    universe = frozenset(ids)
    controls = {i: z3.Bool(f"include_{n}") for n, i in enumerate(ids)}
    explorer = z3.Solver()
    cache, mus, mcs, witness, reason = {}, [], [], {}, None

    def ask(subset):
        if subset not in cache:
            if len(cache) >= budget:
                raise StopIteration("check budget exhausted")
            cache[subset] = oracle([i for i in ids if i in subset])
        status, model = cache[subset]
        if status == "unknown":
            raise StopIteration("oracle returned unknown")
        return status, model

    try:
        status, empty = ask(frozenset())
        if status != "sat":
            return {"status": "inconsistent_background", "checks": len(cache)}
        witness[frozenset()] = empty
        while explorer.check() == z3.sat:
            assignment = explorer.model()
            seed = frozenset(i for i, flag in controls.items()
                             if z3.is_true(assignment.eval(flag, model_completion=True)))
            status, model = ask(seed)
            if status == "unsat":
                for item in ids:
                    if item in seed and ask(seed - {item})[0] == "unsat":
                        seed = seed - {item}
                mus.append(seed)
                explorer.add(z3.Or(*(z3.Not(controls[i]) for i in seed)))
            else:
                for item in ids:
                    if item not in seed:
                        outcome, next_model = ask(seed | {item})
                        if outcome == "sat":
                            seed, model = seed | {item}, next_model
                deletion = universe - seed
                mcs.append(deletion)
                witness[seed] = model
                explorer.add(z3.Or(*(controls[i] for i in deletion)))
    except StopIteration as exc:
        reason = str(exc)

    def ordered(items):
        return sorted(items, key=ids.index)

    def minimum(weights):
        candidates = [universe - subset for subset in witness]
        # The empty set is a valid repair witness unless even the background is inconsistent.
        best = min(candidates, key=lambda s: (sum(weights[i] for i in s), ordered(s)), default=None)
        if best is None:
            return {"lower": 0, "upper": None, "repair": None, "witness": None, "optimal": False}
        upper = sum(weights[i] for i in best)
        if reason is None:
            lower = upper
        else:
            flags = {i: z3.Bool(f"delete_{n}") for n, i in enumerate(ids)}
            s = z3.Optimize()
            for conflict in mus:
                s.add(z3.Or(*(flags[i] for i in conflict)))
            cost = z3.Sum(*(z3.If(flags[i], weights[i], 0) for i in ids))
            objective = s.minimize(cost)
            lower = s.lower(objective).as_long() if s.check() == z3.sat else 0
        return {"lower": lower, "upper": upper, "repair": ordered(best),
                "witness": witness[universe - best], "optimal": upper == lower}

    contribution = defaultdict(Fraction)
    involved = set()
    for conflict in mus:
        involved.update(conflict)
        for i in conflict:
            contribution[i] += Fraction(1, len(conflict))
    deletion = minimum(dict.fromkeys(ids, 1))
    n = len(ids)
    return {
        "status": "complete" if reason is None else "bounded", "stop_reason": reason,
        "checks": len(cache), "denominator": n, "mus_count_lower": len(mus),
        "mus_density_lower": len(mus) / n, "problematic_ratio_lower": len(involved) / n,
        "mus": sorted([ordered(m) for m in mus]), "mcs": sorted([ordered(m) for m in mcs]),
        "shapley": {i: str(contribution[i]) for i in ids}, "shapley_scope": "enumerated MUS",
        "minimum_repair": deletion, "weighted_repair": minimum(weights),
        "repair_rate": [deletion["lower"] / n, None if deletion["upper"] is None else deletion["upper"] / n],
        "maximum_consistent_ratio": [None if deletion["upper"] is None else 1 - deletion["upper"] / n,
                                     1 - deletion["lower"] / n],
    }


def exhaustive_mus(ids, consistent):
    """Reference implementation for independent small-instance regression tests."""
    result = []
    for n in range(1, len(ids) + 1):
        for subset in combinations(ids, n):
            current = frozenset(subset)
            if not any(core <= current for core in result) and not consistent(current):
                result.append(current)
    return set(result)
