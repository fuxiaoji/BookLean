"""Execute the deterministic BookLean phases on a source-grounded Theory IR."""

import argparse
import json
import os
from pathlib import Path

from build_graph import build
from common import digest, read, sha, write
from generate_queries import generate
from search_countermodels import run_search
from summarize_findings import report
from validate_registry import validate
from verify_certificates import check


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("corpus", type=Path)
    parser.add_argument("runs", type=Path)
    parser.add_argument("--mode", choices=["quick", "deep"], default="quick")
    parser.add_argument("--limit", type=int)
    parser.add_argument("--timeout-ms", type=int, default=1000)
    parser.add_argument("--lean", default=os.environ.get("BOOKLEAN_LEAN", "lean"))
    parser.add_argument("--lake", default=os.environ.get("BOOKLEAN_LAKE", "lake"))
    parser.add_argument("--lean-timeout", type=int, default=240)
    parser.add_argument("--kernel-replay", action="store_true")
    parser.add_argument("--review", type=Path)
    parser.add_argument("--through", choices=["query", "search", "verify", "report"], default="report")
    args = parser.parse_args()
    limit = args.limit if args.limit is not None else (120 if args.mode == "deep" else 40)
    if min(limit, args.timeout_ms, args.lean_timeout) < 1:
        parser.error("Budget and timeouts must be positive")
    corpus = read(args.corpus)
    counts = validate(corpus)
    scripts = Path(__file__).resolve().parent
    code = {file.name: sha(file.read_bytes()) for file in scripts.glob("*.py")}
    config = {"corpus_sha256": digest(corpus), "mode": args.mode, "limit": limit, "timeout_ms": args.timeout_ms,
              "lean_timeout": args.lean_timeout, "kernel_replay": args.kernel_replay, "scripts": code}
    root = args.runs / f"{args.corpus.parent.name}-{digest(config)[:12]}"
    write(root / "configuration.json", config)
    write(root / "frozen.json", corpus)
    graph = build(corpus)
    queries = generate(corpus, args.mode, limit)
    write(root / "graph.json", graph)
    write(root / "queries.json", queries)
    print(json.dumps({"run": str(root.resolve()), **counts, "queries": len(queries["queries"])}), flush=True)
    if args.through == "query":
        return
    file = root / "search.json"
    state = run_search(corpus, queries, args.timeout_ms, read(file) if file.exists() else None, file)
    write(file, state)
    if args.through == "search":
        return
    certs = root / "certificates"
    receipt = certs / "verification.json"
    verification = read(receipt) if receipt.is_file() else None
    if (not verification or verification["search_sha256"] != digest(state)
            or verification["build"]["exit"] != 0
            or not (certs / "BookLeanCertificates.lean").is_file()
            or verification["lean_sha256"] != sha((certs / "BookLeanCertificates.lean").read_bytes())):
        verification = check(corpus, queries, state, certs, args.lean, args.lake,
                             args.lean_timeout, args.kernel_replay)
    print(json.dumps({"build_exit": verification["build"]["exit"],
                      "verified": sum(item["verified"] for item in verification["rows"].values())}), flush=True)
    if args.through == "verify":
        return
    payload, markdown = report(corpus, queries, state, verification, read(args.review) if args.review else None, graph)
    write(root / "findings.json", payload)
    (root / "audit.md").write_text(markdown, encoding="utf-8")
    if verification["build"]["exit"] != 0:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
