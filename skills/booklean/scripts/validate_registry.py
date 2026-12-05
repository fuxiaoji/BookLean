"""Validate the Theory IR, its foreign keys, and the supported model expressions."""

import argparse
import jsonschema

from common import SKILL, read, unique
from logic import check_variables, parse


def models(corpus):
    raw = corpus.get("models", {})
    if "model" in corpus:
        if "default" in raw:
            raise ValueError("Duplicate default model")
        raw = dict(raw, default=corpus["model"])
    return raw


def validate(corpus):
    for key in ("id", "title", "author", "edition", "language", "translation", "rights"):
        if not isinstance(corpus[key], str):
            raise ValueError(f"Corpus {key} must be a string")
    sources = unique(corpus["sources"], "id")
    concepts = unique(corpus["concepts"], "id")
    claims = unique(corpus["claims"], "claim_id")
    check_claim = jsonschema.Draft202012Validator(read(SKILL / "assets/claim.schema.json"))
    for concept in concepts.values():
        for definition in concept["definitions"]:
            if definition["source_id"] not in sources:
                raise ValueError(f"{concept['id']}: unregistered definition source")
            if not definition["source_span"] or not definition["meaning"]:
                raise ValueError(f"{concept['id']}: definition lacks locator or meaning")
    for claim in claims.values():
        check_claim.validate(claim)
        unique(claim["interpretations"], "id")
        if claim["source_id"] not in sources:
            raise ValueError(f"{claim['claim_id']}: unknown source")
        for field, index in (("concepts", concepts), ("dependencies", claims)):
            missing = set(claim[field]) - index.keys()
            if missing:
                raise ValueError(f"{claim['claim_id']}: unregistered {field}: {sorted(missing)}")
    for case, model in models(corpus).items():
        check_variables(model["variables"])
        groups = unique(model["groups"], "id")
        for group in groups.values():
            where = f"{case}.{group['id']}"
            claim = claims[group["claim_id"]]
            if group["interpretation"] not in unique(claim["interpretations"], "id"):
                raise ValueError(f"{where}: unknown interpretation for {claim['claim_id']}")
            if set(group["concepts"]) - concepts.keys():
                raise ValueError(f"{where}: unknown model concept")
            if group["role"] not in {"premise", "target", "definition", "assumption"}:
                raise ValueError(f"{where}: invalid role")
            for field in ("scope", "chapter", "id"):
                if not isinstance(group[field], str) or not group[field]:
                    raise ValueError(f"{where}: invalid {field}")
            try:
                parse(group["expr"], model["variables"])
            except (ValueError, SyntaxError) as exc:
                raise ValueError(f"{where}: {exc}") from exc
    return {"sources": len(sources), "concepts": len(concepts), "claims": len(claims),
            "modeled_claims": len({g["claim_id"] for m in models(corpus).values() for g in m["groups"]})}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    args = parser.parse_args()
    print(validate(read(args.corpus)))


if __name__ == "__main__":
    main()
