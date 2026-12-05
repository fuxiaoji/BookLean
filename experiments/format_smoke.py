"""Run ingest and segment through their CLI on five independent formats."""

import functools
import http.server
import json
import subprocess
import sys
import tempfile
import threading
from pathlib import Path
from zipfile import ZipFile

from pypdf import PdfWriter

ROOT = Path(__file__).resolve().parent.parent
SCRIPTS = ROOT / "skills/booklean/scripts"


def inputs(path):
    (path / "book.md").write_text(
        "# Chapter 1\nFirst paragraph\n## Section Two\nA formula $x$ and a footnote[^1].\n\n[^1]: Note\n",
        encoding="utf-8")
    (path / "book.txt").write_text(
        "Chapter I\nFirst paragraph\nChapter II\nSecond paragraph\n", encoding="utf-8")
    (path / "book.html").write_text(
        '<main><h1>Title</h1><p>Words.</p><figure><img alt="figure"><figcaption>Caption</figcaption>'
        '</figure><table><tr><td>4</td></tr></table><aside>Note</aside></main>', encoding="utf-8")
    with ZipFile(path / "book.epub", "w") as epub:
        epub.writestr("META-INF/container.xml", '<container><rootfiles><rootfile full-path="OEBPS/book.opf"/>'
                      '</rootfiles></container>')
        epub.writestr("OEBPS/book.opf", '<package><manifest><item id="a" href="one.xhtml"/>'
                      '<item id="b" href="two.xhtml"/></manifest><spine><itemref idref="b"/>'
                      '<itemref idref="a"/></spine></package>')
        epub.writestr("OEBPS/one.xhtml", "<body><h1>One</h1><p>First.</p></body>")
        epub.writestr("OEBPS/two.xhtml", "<body><h1>Two</h1><p>Second.</p></body>")
    pdf = PdfWriter()
    pdf.add_blank_page(width=300, height=400)
    pdf.write(path / "book.pdf")


def check(path, source, tag):
    output = path / f"indexed-{tag}.json"
    segments = path / f"segments-{tag}.json"
    subprocess.run([sys.executable, str(SCRIPTS / "ingest.py"), str(source), str(output),
                    "--title", "Fixture", "--author", "BookLean", "--edition", "1", "--language", "en",
                    "--rights", "synthetic control"], check=True)
    subprocess.run([sys.executable, str(SCRIPTS / "segment.py"), str(output), str(segments)],
                   check=True)
    loaded = json.loads(output.read_text(encoding="utf-8"))
    rows = loaded["blocks"]
    assert all(row["id"] and row["locator"] for row in rows)
    if tag == "md":
        assert [row["text"] for row in rows if row["kind"] == "h2"] == ["Section Two"]
        assert sum("review" in row["quality"] for row in rows) == 2
    if tag == "txt":
        assert len([row for row in rows if row["kind"] == "h1"]) == 2
    if tag == "epub":
        assert [row["text"] for row in rows if row["kind"] == "h1"] == ["Two", "One"]
    if tag == "pdf":
        assert "OCR may be required" in rows[0]["quality"]
    if tag in {"html", "url"}:
        assert {"figure", "table", "aside"} <= {row["kind"] for row in rows}
    if tag == "url":
        assert loaded["metadata"]["source_url"] == source
    return {"source_hash": loaded["metadata"]["sha256"], "blocks": len(rows),
            "segments": len(json.loads(segments.read_text(encoding="utf-8"))["segments"])}


def main():
    with tempfile.TemporaryDirectory(prefix="booklean-formats-") as temporary:
        path = Path(temporary)
        inputs(path)
        result = {kind: check(path, path / f"book.{kind}", kind)
                  for kind in ("md", "txt", "html", "epub", "pdf")}
        handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory=temporary)
        with http.server.ThreadingHTTPServer(("127.0.0.1", 0), handler) as server:
            worker = threading.Thread(target=server.serve_forever, daemon=True)
            worker.start()
            try:
                result["url"] = check(path, f"http://127.0.0.1:{server.server_port}/book.html", "url")
            finally:
                server.shutdown()
                worker.join()
    print(json.dumps(result, indent=2))


if __name__ == "__main__":
    main()
