"""Read-only, two-section smoke check for a reviewed upstream sparse checkout."""

import argparse
import json
import subprocess
import sys
from pathlib import Path


REVISION = "c666da3ccd0ce0e6c00cb0a3dc77f9984066f3d1"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkout", type=Path)
    args = parser.parse_args()
    checkout = args.checkout.resolve()
    revision = subprocess.check_output(["git", "-C", str(checkout), "rev-parse", "HEAD"], text=True).strip()
    if revision != REVISION:
        parser.error(f"Use upstream commit {REVISION}")
    files = checkout / "src" / "TaxCode"
    if {path.name for path in files.glob("*.lean")} != {"Section1.lean", "Section61.lean"}:
        parser.error("The sparse checkout must expose exactly Section1.lean and Section61.lean")

    sys.path.insert(0, str(checkout / "tools"))
    import contradiction_detector as conflicts
    import dependency_analyzer as dependencies
    from loophole_scanner import LoopholeScanner

    records = conflicts.analyze_sections()
    graph, _ = dependencies.build_dependency_graph()
    scanner = LoopholeScanner(str(files))
    for file in sorted(files.glob("*.lean")):
        scanner.scan_file(file)
    code_paths = subprocess.check_output(
        ["git", "-C", str(checkout), "ls-tree", "-r", "--name-only", "HEAD", "--", "src/TaxCode"], text=True
    ).splitlines()
    lean_paths = [path for path in code_paths if path.endswith(".lean")]
    direct_children = [Path(path).name for path in lean_paths if Path(path).parent.as_posix() == "src/TaxCode"]
    primary = sum(name.startswith("Section") and not any(mark in name for mark in ("_aristotle", "_output", "_backup"))
                  for name in direct_children)
    print(json.dumps({
        "revision": revision,
        "sections": [record.number for record in records],
        "dependency_reference_counts": {number: len(refs) for number, refs in graph.items()},
        "candidate_pairs": len(conflicts.detect_contradictions(records)),
        "regex_summary": scanner.results.summary(),
        "tracked_lean_paths_under_src_taxcode": len(lean_paths),
        "primary_section_paths": primary,
    }, indent=2))


if __name__ == "__main__":
    main()
