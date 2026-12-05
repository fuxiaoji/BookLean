"""Storage and identifiers shared by BookLean's command-line stages."""

import hashlib
import json
import os
import tempfile
from pathlib import Path

SKILL = Path(__file__).resolve().parent.parent


def sha(data):
    return hashlib.sha256(data).hexdigest()


def canonical(value):
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode()


def digest(value):
    return sha(canonical(value))


def read(path):
    return json.loads(Path(path).read_text(encoding="utf-8-sig"))


def write(path, value):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    data = json.dumps(value, ensure_ascii=False, sort_keys=True, indent=2) + "\n"
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as file:
        tmp = Path(file.name)
        file.write(data.encode())
    try:
        os.replace(tmp, path)
    finally:
        tmp.unlink(missing_ok=True)


def unique(rows, key):
    index = {}
    for row in rows:
        name = row[key]
        if name in index:
            raise ValueError(f"Duplicate {key}: {name}")
        index[name] = row
    return index
