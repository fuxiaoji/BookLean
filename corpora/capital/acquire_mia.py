"""Retrieve public MIA edition snapshots for local study and export locator metadata."""

from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
import json
from pathlib import Path
import re
from urllib.parse import urljoin

from lxml import html
import requests


ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / ".local" / "sources"
MARX = "https://www.marxists.org/archive/marx/works/"
CAPITAL = ("1867-c1", "1885-c2", "1894-c3")
MAO = "https://www.marxists.org/chinese/maozedong/"
BODY = "//body//p|//body//h1|//body//h2|//body//h3|//body//h4|//body//h5|//body//table|//body//li|//body//img[@alt]|//body//math"


def load(url, target):
    try:
        raw = target.read_bytes()
    except FileNotFoundError:
        response = requests.get(url, timeout=25, headers={"User-Agent": "BookLean source verification"})
        response.raise_for_status()
        raw = response.content
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(raw)
    declared = re.search(rb"charset\s*=\s*([w-]+)", raw[:4000], flags=re.I)
    if declared:
        encoding = declared.group(1).decode()
    elif "/chinese/" in url:
        encoding = "gb18030"
    else:
        try:
            raw.decode("utf-8")
            encoding = "utf-8"
        except UnicodeDecodeError:
            encoding = "windows-1252"
    if encoding.lower() in {"gb2312", "gbk"}:
        encoding = "gb18030"
    text = raw.decode(encoding, errors="replace")
    return raw, html.fromstring(text), encoding, text.count("\ufffd")


def plain(element):
    return " ".join(element.text_content().split())


def chapter_body(root):
    blocks = []
    for node in root.xpath(BODY):
        if node.xpath("ancestor::p|ancestor::li|ancestor::table"):
            continue
        content = plain(node) if node.tag != "img" else node.get("alt", "")
        if content:
            element_id = node.get("id") or node.get("name")
            if element_id is None:
                anchors = node.xpath("./a[@id or @name]")
                element_id = (anchors[0].get("id") or anchors[0].get("name")) if anchors else None
            blocks.append((node.tag, element_id, content))
    return blocks


def legacy_chinese_body(root):
    # The older Chinese transcriptions use free text separated by BR elements.
    separator = "\u241e"
    body = root.xpath("//body")[0]
    for node in body.iter():
        if node.tag in {"br", "hr"}:
            node.tail = separator + (node.tail or "")
        if node.tag in {"h1", "h2", "h3", "h4", "h5", "p", "li", "table"}:
            node.text = separator + (node.text or "")
            node.tail = separator + (node.tail or "")
    return [
        ("block", None, text)
        for item in body.text_content().split(separator)
        if (text := " ".join(item.split()))
    ]


def list_capital():
    entries = []
    for volume, folder in enumerate(CAPITAL, 1):
        index = f"{MARX}{folder}/index.htm"
        _, tree, _, _ = load(index, CACHE / "capital" / f"v{volume}" / "index.htm")
        for anchor in tree.xpath("//a[@href]"):
            href = anchor.get("href")
            match = re.fullmatch(r"ch(\d\d)(?:_(\d\d))?\.htm", href)
            if match and int(match[1]):
                chapter = f"V{volume} Ch{int(match[1]):02}"
                suffix = f".{match[2]}" if match[2] else ""
                entries.append(("capital", f"CAP.V{volume}.C{match[1]}{suffix}", urljoin(index, href), chapter, plain(anchor)))
            elif href.split("#")[0] in {"part0.htm", "appendix.htm", "pref.htm", "ch00.htm", "supp.htm"}:
                filename = href.split("#")[0]
                source_id = f"CAP.V{volume}.{Path(filename).stem}"
                if all(entry[1] != source_id for entry in entries):
                    entries.append(("capital", source_id, urljoin(index, filename), "Paratext", plain(anchor)))
    return entries


def list_mao():
    index = f"{MAO}index.htm"
    _, tree, _, _ = load(index, CACHE / "mao" / "index.htm")
    entries = []
    main_articles = {
        "marxist.org-chinese-mao-193612.htm": "strategy",
        "marxist.org-chinese-mao-193707.htm": "practice",
        "marxist.org-chinese-mao-193708.htm": "contradiction",
        "marxist.org-chinese-mao-193805b.htm": "protracted",
    }
    in_volume_one = False
    for anchor in tree.xpath("//a[@href]"):
        href = anchor.get("href")
        title = plain(anchor)
        if href == "marxist.org-chinese-mao-19251201.htm":
            in_volume_one = True
        if href in main_articles:
            entries.append(("mao", f"MAO.{main_articles[href]}", urljoin(index, href), title, title))
        elif in_volume_one and href.startswith("marxist.org-chinese-mao-") and not title.startswith("〔"):
            year_code = Path(href).stem.rsplit("-", 1)[-1]
            entries.append(("mao", f"MAO.V1.{year_code}", urljoin(index, href), title, title))
        if href == "marxist.org-chinese-mao-193708.htm":
            in_volume_one = False
    return entries


def acquire(entry):
    work, source_id, url, chapter, title = entry
    base = CACHE / work / source_id
    metadata = {"id": source_id, "url": url, "chapter": chapter, "title": title}
    try:
        raw, tree, encoding, replacements = load(url, base.with_name(base.name + ".html"))
        blocks = legacy_chinese_body(tree) if work == "mao" else chapter_body(tree)
        formatted = "\n".join(f"{i:04d} {tag} {element_id or '-'} {content}" for i, (tag, element_id, content) in enumerate(blocks, 1))
        base.with_name(base.name + ".txt").write_text(formatted, encoding="utf-8")
        metadata.update(
            sha256=sha256(raw).hexdigest(), encoding=encoding, replacement_characters=replacements,
            html_bytes=len(raw), extracted_blocks=len(blocks), extracted_chars=sum(len(x[2]) for x in blocks),
            tables=int(tree.xpath("count(//body//table)")), images=int(tree.xpath("count(//body//img)")),
            superscripts=int(tree.xpath("count(//body//sup)")), error=None
        )
        if not blocks:
            metadata["error"] = "HTML produced no nonempty blocks."
    except (OSError, requests.RequestException, UnicodeError, ValueError) as exc:
        metadata["error"] = str(exc)
    print(source_id, metadata.get("extracted_blocks", 0), metadata.get("error") or "", flush=True)
    return work, metadata


def main():
    results = {"capital": [], "mao": []}
    with ThreadPoolExecutor(max_workers=6) as executor:
        for work, row in executor.map(acquire, list_capital() + list_mao()):
            results[work].append(row)
    for work, sources in results.items():
        out = ROOT / "corpora" / work / "scan.json"
        out.write_text(json.dumps(sources, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
