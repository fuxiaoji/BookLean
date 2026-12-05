"""Measure indexed text and registered passage spans without exporting source text."""

from collections import Counter, defaultdict
from hashlib import sha256
import json
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[2]


def summarize(work):
    folder = ROOT / "corpora" / work
    corpus = json.loads((folder / "corpus.json").read_text(encoding="utf-8"))
    scans = json.loads((folder / "scan.json").read_text(encoding="utf-8"))
    intervals = defaultdict(set)
    for claim in corpus["claims"]:
        span = re.search(r"DOM blocks (\d+)(?:–(\d+))?", claim["source_span"])
        low = int(span[1])
        high = int(span[2] or low)
        intervals[claim["source_id"]].update(range(low, high + 1))
    registered_blocks = 0
    registered_chars = 0
    primary = [s for s in scans if s["chapter"] != "Paratext" and not s["error"]]
    for source in primary:
        normalized = ROOT / ".local" / "sources" / work / f"{source['id']}.txt"
        blocks = normalized.read_text(encoding="utf-8").splitlines()
        registered_blocks += len(intervals[source["id"]])
        registered_chars += sum(len(blocks[index - 1].split(" ", 3)[3]) for index in intervals[source["id"]])
    chars = sum(s["extracted_chars"] for s in primary)
    groups = [group for model in corpus["models"].values() for group in model["groups"]]
    result = {
        "source_pages_acquired": sum(not row["error"] for row in scans),
        "numbered_chapters_in_scope": corpus["coverage"]["total_chapters"],
        "indexed_chapters": len({s["chapter"] for s in primary}),
        "chapters_with_claims": corpus["coverage"]["read_chapters"],
        "indexed_character_denominator": chars,
        "unique_registered_span_characters": registered_chars,
        "registered_span_indexed_character_ratio": round(registered_chars / chars, 6),
        "unique_registered_span_blocks": registered_blocks,
        "indexed_blocks": sum(row["extracted_blocks"] for row in primary),
        "primary_HTML_table_count": sum(row["tables"] for row in primary),
        "primary_HTML_image_count": sum(row["images"] for row in primary),
        "primary_HTML_superscript_count": sum(row["superscripts"] for row in primary),
        "replacement_characters": sum(row["replacement_characters"] for row in scans),
        "claims": len(corpus["claims"]),
        "eligible_claims": sum(c["formalization_status"] == "eligible" for c in corpus["claims"]),
        "modeled_claims": len({g["claim_id"] for g in groups}),
        "formula_groups": len(groups),
        "claim_types": dict(Counter(c["claim_type"] for c in corpus["claims"])),
        "claim_counts_by_source": dict(Counter(claim["source_id"] for claim in corpus["claims"])),
        "registry_file_sha256": sha256((folder / "corpus.json").read_bytes()).hexdigest(),
    }
    (folder / "scan_metrics.json").write_text(json.dumps(result, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    del result["claim_counts_by_source"]
    print(work, result)


if __name__ == "__main__":
    for name in ("capital", "mao"):
        summarize(name)
