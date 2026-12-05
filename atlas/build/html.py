"""Build offline HTML with no browser fetches for data or dependencies."""
import json
import re
from .lean_export import ROOT, RUNS, read


def template_fields():
    app = ROOT / "atlas/app"
    template = (app / "index.html").read_text(encoding="utf-8")
    content = {"STYLE": (app / "style.css").read_text(encoding="utf-8"),
               "APP": (app / "app.js").read_text(encoding="utf-8"),
               "VENDOR": (ROOT / "atlas/vendor/cytoscape.min.js").read_text(encoding="utf-8")}
    if "</script" in content["VENDOR"].lower() or "</script" in content["APP"].lower():
        raise ValueError("Script embed contains a closing HTML script token")
    return template, content


def render(books, template, content):
    data = json.dumps({"books": books}, ensure_ascii=False).replace("<", "\\u003c")
    fields = dict(content, DATA=data)
    return re.sub(r"@@(STYLE|DATA|VENDOR|APP)@@", lambda match: fields[match[1]], template)


def main():
    export = ROOT / "atlas/graph_export"
    out = ROOT / "atlas/site"
    out.mkdir(parents=True, exist_ok=True)
    template, content = template_fields()
    books = {key: read(export / "data" / f"{key}.json") for key in RUNS}
    metrics = export / "metrics.json"
    if metrics.is_file():
        profile = read(metrics)
        for key, book in books.items():
            book["metrics"] = profile.get(key)
    pages = {"index": books}
    for key in RUNS:
        if key != "capital_revision":
            pages[key] = {key: books[key]}
            if key == "capital":
                pages[key]["capital_revision"] = books["capital_revision"]
    for name, selected in pages.items():
        result = render(selected, template, content)
        (out / f"{name}.html").write_text(result, encoding="utf-8")
        print(f"{name}.html {len(result.encode('utf-8')):,} bytes")


if __name__ == "__main__":
    main()
