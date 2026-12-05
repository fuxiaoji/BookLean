"""Export a compatible, previously completed BookLean run as an offline Atlas."""
from argparse import ArgumentParser
from pathlib import Path
import re

from .lean_export import extract, read
from .data import load_book
from .html import render, template_fields
from metrics.run import profile


def main():
    parser = ArgumentParser()
    parser.add_argument("run", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--review", type=Path)
    args = parser.parse_args()
    run = args.run.resolve()
    key = "custom_" + re.sub(r"[^a-zA-Z0-9_-]", "_", run.name)
    source = run / "certificates/BookLeanCertificates.lean"
    verification = read(source.parent / "verification.json")
    if args.review:
        review = read(args.review)
        if review.get("lean_sha256") != verification["lean_sha256"]:
            raise ValueError("Review and certificate hashes differ")
    extract(key, source, "BookLeanCertificates.q_", verification["lean_sha256"])
    book = load_book(key, {"review":args.review.resolve()} if args.review else {},
                     base=run, add_registered=False)
    book["metrics"] = profile(key, {}, book=book, frozen=read(run / "frozen.json"))
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(render({key:book}, *template_fields()), encoding="utf-8")
    print(args.output.resolve())


if __name__ == "__main__":
    main()
