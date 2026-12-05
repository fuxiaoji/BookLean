"""Elaborate frozen source and collect data from Lean's environment."""

from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[2]
RUNS = ("capital", "mao", "hayek", "micro", "capital_revision")


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def lean_tool():
    explicit = os.environ.get("BOOKLEAN_LEAN")
    sibling = ROOT.parent / "BookLean" / ".local/toolchain/lean-4.29.0-windows/bin/lean.exe"
    return explicit or (str(sibling) if sibling.is_file() else shutil.which("lean")) or "lean"


def extract(key, source, prefix, expected=None):
    output_dir = ROOT / "atlas/graph_export/proofs"
    scratch = ROOT / ".local/atlas-lean"
    scratch.mkdir(parents=True, exist_ok=True)
    output_dir.mkdir(parents=True, exist_ok=True)
    digest = sha256(source.read_bytes()).hexdigest()
    if expected and digest != expected:
        raise ValueError(f"Certificate differs from frozen receipt: {source}")
    program = scratch / f"{key}.lean"
    raw = source.read_text(encoding="utf-8-sig")
    body = raw.removeprefix("import Lean\n")
    if body.startswith("import "):
        raise ValueError(f"Unexpected import prelude: {source}")
    exporter = (ROOT / "lean/BookLean/GraphExtraction/Export.lean").read_text(encoding="utf-8")
    out = scratch / f"{key}.json"
    program.write_text(exporter + "\n" + body
                       + f'\n#atlas_export "{prefix}" to "{out.as_posix()}"\n', encoding="utf-8")
    process = subprocess.run([lean_tool(), str(program)], cwd=ROOT, capture_output=True,
                             encoding="utf-8", errors="replace", timeout=240)
    (output_dir / f"{key}.log").write_text(process.stdout + process.stderr, encoding="utf-8")
    process.check_returncode()
    rows = read(out)
    trace_path = scratch / f"{key}-trace.json"
    trace_program = ROOT / "lean/BookLean/GraphExtraction/Trace.lean"
    trace_source = source
    if not raw.startswith("import "):
        trace_source = scratch / f"{key}-source.lean"
        trace_source.write_text("import Lean\n" + raw, encoding="utf-8")
    traced = subprocess.run([lean_tool(), "--run", str(trace_program), str(trace_source), str(trace_path)],
                            cwd=ROOT, capture_output=True, encoding="utf-8", errors="replace", timeout=240)
    with (output_dir / f"{key}.log").open("a", encoding="utf-8") as log:
        log.write(f"\nInfoTree replay exit={traced.returncode}\n" + traced.stdout + traced.stderr)
    traced.check_returncode()
    offset = int(trace_source != source)
    starts = [(raw[:m.start()].count("\n") + 1, m[1])
              for m in re.finditer(r"(?m)^(?:private )?(?:theorem|def|lemma) ([\w']+)", raw)]
    steps = sorted(read(trace_path), key=lambda s:(s["line"], s["column"], s["end_line"]))
    for index, (at, leaf) in enumerate(starts):
        end = starts[index + 1][0] if index + 1 < len(starts) else float("inf")
        hit = next((row for row in rows if row["name"].endswith("." + leaf)), None)
        if hit is None:
            continue
        selected = {}
        for step in steps:
            line = step["line"] - offset
            if at <= line < end:
                signature = (line, step["column"], step["syntax"].strip(), tuple(step["before"]), tuple(step["after"]))
                selected[signature] = step | {"line": line, "end_line": step["end_line"] - offset}
        hit["tactic_trace"] = list(selected.values())
    record = {"source": (source.relative_to(ROOT).as_posix() if source.is_relative_to(ROOT) else source.name),
              "sha256": digest,
              "extraction": "Lean Environment, Expr.getUsedConstants and re-elaboration InfoTree",
              "declarations": {row["name"]: row for row in rows}}
    write(output_dir / f"{key}.json", record)
    return key, len(rows)


def main():
    index = read(ROOT / "runs/index.json")["runs"]
    jobs = []
    for key in RUNS:
        base = ROOT / "runs" / index[key]["directory"] / "certificates"
        verify = read(base / "verification.json")
        jobs.append((key, base / "BookLeanCertificates.lean", "BookLeanCertificates.q_", verify["lean_sha256"]))
    jobs.append(("micro_supplement", ROOT / "experiments/micro_supplement/MicroSupplement.lean",
                 "BookLean.MicroSupplement.", None))
    jobs.append(("source_models", ROOT / "lean/BookLean/Metrics/SourceModels.lean",
                 "BookLean.Atlas.Models.", None))
    with ThreadPoolExecutor(max_workers=3) as workers:
        for key, count in workers.map(lambda args: extract(*args), jobs):
            print(f"{key}: {count} elaborated declarations")


if __name__ == "__main__":
    main()
