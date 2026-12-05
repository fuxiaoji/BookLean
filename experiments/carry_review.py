"""Keep source reviews attached to identical root statements after guard changes."""

import argparse
from pathlib import Path

from finalize import ROOT, read


def statement(code, key):
    marker = f"\ntheorem {key} : "
    start = code.find(marker)
    if start < 0:
        return None
    return code[start + len(marker):].partition(" := ")[0]


def main():
    import json

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus")
    parser.add_argument("prior")
    parser.add_argument("current")
    args = parser.parse_args()
    prior = ROOT / "runs" / args.prior
    current = ROOT / "runs" / args.current
    review_file = ROOT / "corpora" / args.corpus / "review.json"
    archived = prior / "review.json"
    old = read(prior / "certificates/verification.json")
    new = read(current / "certificates/verification.json")
    review = read(archived if archived.is_file() else review_file)
    assert review["queries_sha256"] == old["queries_sha256"] == new["queries_sha256"]
    assert review["lean_sha256"] == old["lean_sha256"]
    if not archived.is_file():
        archived.write_bytes(review_file.read_bytes())
    before = (prior / "certificates/BookLeanCertificates.lean").read_text(encoding="utf-8")
    after = (current / "certificates/BookLeanCertificates.lean").read_text(encoding="utf-8")
    carried, dropped = [], []
    for qid, decision in review["queries"].items():
        if decision.get("accepted") is not True:
            continue
        original = statement(before, qid)
        if original and original == statement(after, qid) and new["rows"][qid]["verified"]:
            carried.append(qid)
        else:
            decision["accepted"] = False
            decision["notes"] += " 本次迭代未重新通过相同根陈述及激活检查，保留前轮审阅记录。"
            decision["category"] = "F10"
            dropped.append(qid)
    review["lean_sha256"] = new["lean_sha256"]
    review["carry_forward"] = {"from": args.prior, "identical_main_statements": carried, "removed": dropped}
    review_file.write_text(json.dumps(review, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{args.corpus}: {len(carried)} unchanged reviewed main statements, {len(dropped)} dropped")


if __name__ == "__main__":
    main()
