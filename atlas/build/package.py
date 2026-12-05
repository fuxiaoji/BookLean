"""Build the three V2 archives with selected, redistributable evidence."""
from hashlib import sha256
import os
from pathlib import Path, PurePosixPath
from zipfile import ZIP_DEFLATED, ZipFile

from .lean_export import ROOT, RUNS, read, write

SKIP_DIR = {".git", ".local", ".lake", "__pycache__", "node_modules"}
SKIP_SUFFIX = {".pyc", ".pyo", ".olean", ".ilean", ".zip", ".pdf", ".epub"}


def receive(prefixes):
    for prefix in prefixes:
        start = ROOT / prefix
        if start.is_file():
            yield start
        elif start.is_dir():
            for path, dirs, files in os.walk(start):
                dirs[:] = [d for d in dirs if d not in SKIP_DIR]
                for child in files:
                    item = Path(path) / child
                    if (item.suffix not in SKIP_SUFFIX and item.name != "delivery_manifest.json"
                            and not item.name.startswith("custom_") and not item.is_symlink()):
                        yield item
        else:
            raise FileNotFoundError(start)


def package(name, inputs, required):
    dest = ROOT / name
    temp = dest.with_name(dest.name + ".tmp")
    members = sorted({f.relative_to(ROOT).as_posix(): f for f in receive(inputs)}.items())
    with ZipFile(temp, "w", compression=ZIP_DEFLATED, compresslevel=8) as out:
        for rel, file in members:
            out.write(file, "BookLean-V2/" + rel)
    with ZipFile(temp) as out:
        assert out.testzip() is None
        names = set(out.namelist())
        for rel in required:
            assert out.read("BookLean-V2/" + rel) == (ROOT / rel).read_bytes()
        assert all(not set(PurePosixPath(n).parts).intersection(SKIP_DIR) for n in names)
    temp.replace(dest)
    return {"file": name, "bytes": dest.stat().st_size, "members": len(members),
            "sha256": sha256(dest.read_bytes()).hexdigest()}


def main():
    root = "README_V2.md"
    core = [root, "requirements-v2.txt", "skills/booklean", "atlas/__init__.py", "atlas/app",
            "atlas/build", "atlas/vendor", "atlas/expansion", "metrics", "lean", "benchmark/__init__.py",
            "benchmark/logicbench.py", "benchmark/reader_baselines.py", "benchmark/metric_profiles.py"]
    research = "reports/V2/BookLean_V2_Research_Report.md"
    public_html = [f"atlas/site/{name}.html" for name in ("index", "capital", "mao", "hayek", "micro")]
    index = read(ROOT / "runs/index.json")["runs"]
    originals = ["runs/index.json", *(f"runs/{index[key]['directory']}" for key in RUNS)]
    packages = [
        package("BookLean_V2_Skill.zip", core, [root,"skills/booklean/SKILL.md","atlas/build/custom.py"]),
        package("BookLean_V2_LogicAtlas.zip", ["atlas/START.md","atlas/site","atlas/vendor/LICENSE.cytoscape",
                                               "atlas/graph_export/layers", "atlas/graph_export/metrics.json"],
                [*public_html,"atlas/graph_export/metrics.json"]),
        package("BookLean_V2_轻量科研验收包.zip", [*core,"atlas/START.md","atlas/site","atlas/graph_export","reports/V2",
                "benchmark","corpora",*originals,"experiments/micro_supplement","research"],
                [research, *public_html, "reports/V2/screenshots/02-conflict-original.png",
                 "benchmark/evaluation/results.json", "lean/BookLean/Metrics/AtlasCertificates.lean"]),
    ]
    write(ROOT / "reports/V2/delivery_manifest.json", packages)
    for p in packages:
        print(p)


if __name__ == "__main__":
    main()
