"""Create a new corpus version for two source-review corrections."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "skills/booklean/scripts"))
from common import digest, read, write
from validate_registry import validate


def main():
    corpus = read(ROOT / "corpora/capital/corpus.json")
    original = digest(corpus)
    corpus["models"] = {key: corpus["models"][key] for key in ("capital_bases", "aggregation")}
    sizes = corpus["models"]["capital_bases"]
    domain = sizes["variables"].pop("reference")
    sizes["variables"].update(cost_reference=domain, denominator_reference=domain)
    groups = {g["id"]: g for g in sizes["groups"]}
    groups["cost_base"]["expr"] = "cost_reference == consumed + variable"
    groups["profit_base"]["expr"] = "denominator_reference == advanced + variable"
    groups["probe_same_base"]["expr"] = "cost_reference == denominator_reference"
    aggregate = {g["id"]: g for g in corpus["models"]["aggregation"]["groups"]}
    aggregate["valuation_fixed"]["expr"] = "c1 + delta1 >= 0 and c2 + delta2 >= 0"
    corpus["id"] = "capital_source_revision"
    corpus["revision"] = {"parent_corpus_sha256": original, "purpose": "Independent source-review corrections",
                          "query_ids": ["q_d7ca180374739c1e", "q_2dd6cf27d492c904"]}
    validate(corpus)
    write(ROOT / "experiments/capital_revision/corpus.json", corpus)


if __name__ == "__main__":
    main()
