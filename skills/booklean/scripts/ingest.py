"""Extract local source blocks with edition, byte identity and quality metadata."""

import argparse
import re
import urllib.parse
import urllib.request
import zipfile
from pathlib import Path
from xml.etree import ElementTree as ET

from common import digest, sha, write


def html_blocks(raw, locator, selector):
    from bs4 import BeautifulSoup

    soup = BeautifulSoup(raw, "html.parser")
    root = soup.select_one(selector) if selector else soup.find("main") or soup.body
    if root is None:
        raise ValueError(f"No matching HTML source body for {locator}")
    for tag in root.select("script,style,nav,form"):
        tag.decompose()
    names = ["p", "li", "blockquote", "pre", "table", "figure", "img", "math", "svg", "aside"]
    names += [f"h{i}" for i in range(1, 7)]
    tags = root.find_all(names)
    if not tags:
        tags = [root]
    for i, tag in enumerate(tags, 1):
        chain = []
        for parent in tag.parents:
            if parent is root:
                break
            chain.append(parent.name)
        if tag is not root and set(chain).intersection(names):
            continue
        images = ([tag] if tag.name == "img" else tag.find_all("img"))
        math = ([tag] if tag.name == "math" else tag.find_all("math"))
        text = tag.get_text(" ", strip=True)
        if tag.name in ("table", "svg") or images or math:
            quality = f"review {tag.name}, layout, math or media"
            text = (text + " " + " ".join(im.get("alt", "") or "[image]" for im in images)).strip()
            text = (text + " " + " ".join(f"[math: {node.get_text(' ', strip=True)}]" for node in math)).strip()
            text = text or f"[{tag.name}]"
        else:
            quality = "extracted HTML"
        if text:
            yield tag.name, f"{locator}#{tag.get('id') or i}", text, quality


def epub_blocks(path, selector):
    import posixpath

    with zipfile.ZipFile(path) as epub:
        root = ET.fromstring(epub.read("META-INF/container.xml"))
        opf_path = root.find(".//{*}rootfile").attrib["full-path"]
        opf = ET.fromstring(epub.read(opf_path))
        manifest = {x.attrib["id"]: x.attrib["href"] for x in opf.findall(".//{*}manifest/{*}item")}
        for item in opf.findall(".//{*}spine/{*}itemref"):
            href = urllib.parse.unquote(manifest[item.attrib["idref"]])
            member = posixpath.normpath(posixpath.join(posixpath.dirname(opf_path), href))
            yield from html_blocks(epub.read(member), member, selector)


def text_blocks(raw, label):
    lines = raw.decode("utf-8-sig").splitlines()
    heading = re.compile(r"^(#{1,6}\s|(?:chapter|part)\s+[\wIVX]+\b|第.{1,12}[章节篇卷])", re.I)
    i = 0
    while i < len(lines):
        line = lines[i].strip()
        if not line:
            i += 1
            continue
        start = i + 1
        if heading.match(line):
            level = len(line.split()[0]) if line.startswith("#") else 1
            yield f"h{level}", f"{label}:{start}", line.lstrip("# "), "extracted text"
            i += 1
            continue
        block = [line]
        i += 1
        while i < len(lines) and lines[i].strip() and not heading.match(lines[i].strip()):
            block.append(lines[i])
            i += 1
        quality = "review markup, math or media" if re.search(r"\$|\[\^|\|.*\||!\[", "\n".join(block)) else "extracted text"
        yield "p", f"{label}:{start}-{i}", "\n".join(block), quality


def extract(path, raw, fmt, selector):
    if fmt == "pdf":
        import io
        from pypdf import PdfReader

        pdf = PdfReader(io.BytesIO(raw))
        for i, page in enumerate(pdf.pages, 1):
            body = (page.extract_text(extraction_mode="layout") or "") if page.get("/Contents") is not None else ""
            flags = "review layout, formulae and annotations"
            if len(body.strip()) < 40:
                flags += "; OCR may be required"
            if page.images:
                flags += "; page contains images"
            if page.get("/Annots"):
                flags += "; page contains annotations"
            yield "page", f"pdf-page:{i}", body, flags
    elif fmt == "epub":
        yield from epub_blocks(path, selector)
    elif fmt in {"html", "htm"}:
        yield from html_blocks(raw, path.name, selector)
    elif fmt in {"md", "markdown", "txt"}:
        yield from text_blocks(raw, path.name)
    else:
        raise ValueError(f"Unsupported format: {fmt}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("input", help="Local path or explicitly authorized HTTP(S) page URL")
    parser.add_argument("output", type=Path)
    for field in ("title", "author", "edition", "language", "rights"):
        parser.add_argument("--" + field, required=True)
    parser.add_argument("--translation", default="")
    parser.add_argument("--source-url", default="")
    parser.add_argument("--format", choices=["pdf", "epub", "html", "htm", "md", "markdown", "txt"])
    parser.add_argument("--selector", help="HTML body CSS selector for clean extraction")
    args = parser.parse_args()
    url = urllib.parse.urlparse(args.input)
    path = Path(urllib.parse.unquote(url.path) if url.scheme in {"http", "https"} else args.input)
    source_url = args.source_url
    fmt = args.format or path.suffix.lstrip(".").lower()
    if url.scheme in {"http", "https"}:
        if fmt == "epub":
            parser.error("Download authorized EPUB files to a local path before indexing")
        request = urllib.request.Request(args.input, headers={"User-Agent": "BookLean/1.0 corpus indexer"})
        with urllib.request.urlopen(request, timeout=30) as response:
            raw = response.read()
            source_url = response.geturl()
        fmt = fmt if fmt in {"txt", "pdf", "md", "html", "htm"} else "html"
    else:
        raw = path.read_bytes()
    metadata = {key: getattr(args, key) for key in ("title", "author", "edition", "language", "rights", "translation")}
    metadata.update(source_url=source_url, sha256=sha(raw), format=fmt, filename=path.name)
    source_id = digest(metadata)[:20]
    blocks = []
    for position, (kind, locator, body, quality) in enumerate(extract(path, raw, fmt, args.selector), 1):
        block_id = digest([source_id, position, locator, body])[:24]
        blocks.append(dict(id=block_id, kind=kind, locator=locator, text=body, quality=quality))
    if not blocks:
        raise ValueError("Extraction returned zero blocks")
    write(args.output, {"id": source_id, "metadata": metadata, "blocks": blocks})
    print(f"{source_id}: {len(blocks)} blocks ({fmt})")


if __name__ == "__main__":
    main()
