import itertools
import unittest
from fractions import Fraction

from metrics.argument_validity import frozen_validity
from metrics.consistency import exhaustive_mus, measure
from metrics.proof_structure import summarize


def oracle_for(conflicts):
    return lambda subset: ("unsat", None) if any(set(c) <= set(subset) for c in conflicts) else ("sat", subset)


class ConsistencyTest(unittest.TestCase):
    def test_blocking_matches_exhaustive_and_repair(self):
        ids = tuple("abcde")
        possible = tuple(itertools.combinations(ids, 2))
        for known in [[], [possible[1]], list(possible), [("a","b"), ("a","b","c"), ("d","e")]]:
            oracle = oracle_for(known)
            cert = measure(ids, oracle, weights={"a":7,"b":2,"c":4,"d":5,"e":1})
            expected = exhaustive_mus(ids, lambda s: oracle(s)[0] == "sat")
            self.assertEqual(set(map(frozenset, cert["mus"])), expected)
            for sample in cert["mus"]:
                self.assertTrue(all(oracle(set(sample) - {x})[0] == "sat" for x in sample))
            self.assertEqual(sum(map(Fraction, cert["shapley"].values())), len(expected))
            for k in ("minimum_repair", "weighted_repair"):
                fix = cert[k]
                self.assertTrue(fix["optimal"])
                self.assertEqual(oracle(set(ids) - set(fix["repair"]))[0], "sat")

    def test_incomplete_bounds_and_granularity(self):
        complete = measure("abcd", oracle_for(["ab"]))
        partial = measure("abcd", oracle_for(["ab"]), budget=3)
        self.assertLessEqual(partial["minimum_repair"]["lower"], complete["minimum_repair"]["lower"])
        self.assertGreaterEqual(partial["minimum_repair"]["upper"], complete["minimum_repair"]["upper"])
        sparse = measure("abcde", oracle_for(["ab"]))
        repeated_indexed_claim = measure("abcx", oracle_for(["ab","bx"]))
        self.assertLess(sparse["mus_density_lower"], complete["mus_density_lower"])
        self.assertGreater(repeated_indexed_claim["mus_count_lower"], complete["mus_count_lower"])

    def test_scc_depth_and_validity_interval(self):
        g = summarize("abcd", [("a","b"),("b","a"),("b","c"),("c","d")])
        self.assertEqual(g["longest_chain_on_scc_dag"], 2)
        self.assertEqual(g["cycle_candidates"], [["a","b"]])
        scores = frozen_validity([{"status": k} for k in ("valid", "invalid", "unresolved", "unresolved")])
        self.assertEqual(scores["validity_bounds"], [.25,.75])


if __name__ == "__main__":
    unittest.main()
