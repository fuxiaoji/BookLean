"""Replay the archived Lexifina retirement case on its pinned Lean toolchain."""

import argparse
import hashlib
import json
import re
import subprocess
import time
from pathlib import Path


ROOT = Path(__file__).resolve().parent
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AXIOMS = re.compile(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)")


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def run(arguments, log, commands):
    start = time.monotonic()
    result = subprocess.run(arguments, cwd=ROOT, capture_output=True, encoding="utf-8", errors="replace", timeout=300)
    output = result.stdout + result.stderr
    log.write_text(output, encoding="utf-8")
    commands.append({"arguments": [Path(arguments[0]).name, *arguments[1:]], "exit_code": result.returncode,
                     "elapsed_seconds": round(time.monotonic() - start, 3), "log": log.name})
    if result.returncode:
        raise SystemExit(f"Command failed, see {log}")
    return output


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--lake", default="lake", help="Lake from the Lean v4.35.0 toolchain")
    parser.add_argument("--logs", type=Path, default=ROOT / "logs")
    args = parser.parse_args()
    logs = args.logs.resolve()
    logs.mkdir(parents=True, exist_ok=True)
    provenance = json.loads((ROOT / "upstream.json").read_text(encoding="utf-8"))
    for file, source in provenance["files"].items():
        if sha256(ROOT / file) != source["sha256"]:
            raise SystemExit(f"Upstream file changed: {file}")

    commands = []
    (ROOT / "tools" / "out").mkdir(parents=True, exist_ok=True)
    lake = [args.lake]
    version = run(lake + ["env", "lean", "--version"], logs / "01-toolchain.log", commands)
    if "version 4.35.0," not in version:
        raise SystemExit("Expected Lean 4.35.0")
    run(lake + ["build"], logs / "02-build.log", commands)
    axioms = run(lake + ["env", "lean", "Recheck.lean"], logs / "03-axioms.log", commands)
    dependencies = {name: [axiom.strip() for axiom in used.split(",") if axiom.strip()]
                    for name, used in AXIOMS.findall(axioms)}
    targets = set(re.findall(r"^#print axioms (\S+)", (ROOT / "Recheck.lean").read_text(encoding="utf-8"), re.M))
    if targets != set(dependencies) or any(set(used) - ALLOWED_AXIOMS for used in dependencies.values()):
        raise SystemExit("Missing axiom output or unexpected axioms")
    run(lake + ["env", "leanchecker", "--fresh", "Recheck"], logs / "04-kernel-recheck.log", commands)
    search = run(lake + ["env", "lean", "USTax/Retirement/Search.lean"], logs / "05-search.log", commands)
    outputs = re.findall(r"most Roth money at no tax: \+\$(\d+) \(taxed \$(\d+)\)", search)
    if len(outputs) != 5 or outputs[0] != ("77000", "0"):
        raise SystemExit("Search output differs from the documented result")

    tree = ROOT / "tools" / "out" / "retirement_tree.json"
    tree_data = json.loads(tree.read_text(encoding="utf-8"))
    summary = {
        "revision": provenance["revision"], "commands": commands, "axioms": dependencies,
        "search_runs": [{"roth_gain": int(roth), "newly_taxable_income": int(taxable)} for roth, taxable in outputs],
        "exported_tree": {"states_by_depth": tree_data["counts"], "total_including_root": len(tree_data["nodes"]),
                          "sha256": sha256(tree)},
    }
    (logs / "summary.json").write_text(json.dumps(summary, indent=2) + "\n", encoding="utf-8")
    print(f"Reproduced archived Lean proofs and search; logs: {logs}")


if __name__ == "__main__":
    main()
