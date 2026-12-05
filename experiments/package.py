"""Produce the release archives from an explicit set of deliverable trees."""

import hashlib
import json
import os
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

ROOT = Path(__file__).resolve().parent.parent
EXCLUDE = {".local", ".lake", ".git", "__pycache__", "out"}


def included(item):
    path = item.relative_to(ROOT)
    return (not EXCLUDE.intersection(path.parts) and item.is_file() and not item.is_symlink()
            and item.suffix not in {".zip", ".olean", ".ilean", ".pyc", ".pdf", ".epub", ".html"})


def collect(roots):
    paths = set()
    for prefix in roots:
        path = ROOT / prefix
        if path.is_file():
            paths.add(path)
        else:
            for directory, children, files in os.walk(path):
                children[:] = [name for name in children if name not in EXCLUDE]
                paths.update(f for name in files if included(f := Path(directory) / name))
    return sorted(paths)


def archive(name, roots):
    files = collect(roots)
    output = ROOT / name
    with ZipFile(output, "w", compression=ZIP_DEFLATED, compresslevel=8) as target:
        for path in files:
            relative = Path("BookLean") / path.relative_to(ROOT)
            target.write(path, relative.as_posix())
    with ZipFile(output) as result:
        if result.testzip() is not None or len(result.namelist()) != len(files):
            raise RuntimeError(f"Archive validation failed for {name}")
    return {"file": name, "bytes": output.stat().st_size, "files": len(files),
            "sha256": hashlib.sha256(output.read_bytes()).hexdigest()}


def main():
    skill = archive("BookLean_V1_Skill.zip",
                    ["skills/booklean", "lean", "experiments/controls/corpus.json", "README.md"])
    research = archive("BookLean_V1_轻量科研验收包.zip",
                       ["skills/booklean", "lean", "corpora", "runs", "research", "experiments",
                        "reports", "README.md", ".gitignore"])
    print(json.dumps([skill, research], ensure_ascii=False))


if __name__ == "__main__":
    main()
