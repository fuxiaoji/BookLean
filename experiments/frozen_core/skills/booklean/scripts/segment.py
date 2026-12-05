"""Group indexed source blocks without losing structural boundaries or locators."""

import argparse
from common import digest, read, write


def segment(source, limit):
    chunk = []
    heading = {}
    segments = []
    size = 0

    def flush():
        if chunk:
            segments.append({"id": digest([source["id"], [row["id"] for row in chunk]])[:24],
                             "headings": list(heading.values()), "blocks": chunk[:]})
            chunk.clear()

    for block in source["blocks"]:
        kind = block["kind"]
        if kind in {"h1", "h2", "h3", "h4", "h5", "h6"}:
            flush()
            size = 0
            level = int(kind[1])
            heading = {key: value for key, value in heading.items() if key < level}
            heading[level] = block["text"]
        text = block["text"]
        parts = max(1, (len(text) + limit - 1) // limit)
        for n in range(parts):
            piece = block if parts == 1 else dict(
                block, id=digest([block["id"], n, limit])[:24], parent_id=block["id"],
                character_offset=n * limit, text=text[n * limit:(n + 1) * limit])
            if size + len(piece["text"]) > limit:
                flush()
                size = 0
            chunk.append(piece)
            size += len(piece["text"])
    flush()
    return {"source_id": source["id"], "metadata": source["metadata"], "segments": segments}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source")
    parser.add_argument("output")
    parser.add_argument("--characters", type=int, default=10000)
    args = parser.parse_args()
    if args.characters < 100:
        parser.error("--characters must be at least 100")
    index = segment(read(args.source), args.characters)
    write(args.output, index)
    print(f"{len(index['segments'])} searchable chunks")


if __name__ == "__main__":
    main()
