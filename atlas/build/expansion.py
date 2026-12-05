"""Attach registered V2 source paraphrases with a separate denominated sample."""
import csv
from hashlib import sha256

from .lean_export import ROOT, read, write

BASE = ROOT / "atlas/expansion"
ALIASES = {"advance":"turnover", "experience":"practice", "rulelaw":"law"}


def attach(book, claims, sources, sections, formal, queries, edges, named):
    if book == "capital_revision":
        return []
    frozen = read(BASE / "frozen.json")
    rows = BASE / "sources.tsv"
    source_arguments = BASE / "ARGUMENTS.json"
    for path, key in [(rows, "source_manifest_sha256"), (source_arguments, "argument_manifest_sha256")]:
        if sha256(path.read_bytes()).hexdigest() != frozen[key]:
            raise ValueError(f"Changed after argument registration: {path}")
    with rows.open(encoding="utf-8", newline="") as stream:
        for r in csv.DictReader(stream, delimiter="\t"):
            if r["book"] != book:
                continue
            chapter = sources[r["source"]]["chapter"]
            claims[r["id"]] = {
                "claim_id":r["id"], "source_id":r["source"], "source_span":r["locator"],
                "chapter":chapter, "paraphrase":r["paraphrase"], "claim_type":r["type"],
                "concepts":[ALIASES.get(r["concept"], r["concept"])], "layer":"v2_source_registration", "dependencies":[r["depends"]],
                "formalization_status":"pending", "scope":"定位所示版本及例证范围",
            }
            edges.append({"from":r["id"],"to":r["depends"],"relation":"derives","status":"candidate_v2"})
    new = []
    arguments = read(source_arguments)["units"]
    for a in arguments:
        if a["book"] != book:
            continue
        def linked(claim_id, role):
            return {"id": f"{a['id']}_{claim_id}", "claim_id":claim_id, "role":role,
                    "expr":claims[claim_id]["paraphrase"], "chapter":claims[claim_id]["chapter"]}
        declaration = a.get("declaration")
        if declaration:
            unit = declaration.split(".")[-2]
            for name, row in named.items():
                if f".{unit}." in name:
                    formal[name] = row
        compiled = declaration in formal
        if compiled:
            claims[a["conclusion"]]["formalization_status"] = "partial_named_projection"
        status = "open" if not compiled else "checked"
        new.append(a | {"compiled":compiled, "semantic_review":None, "status":"unresolved"})
        queries.append({
            "id": a["id"], "title": (claims[a["conclusion"]]["paraphrase"] if a["kind"]=="source_projection"
                                    else "兼容性探针：阶段切换与根本矛盾持续"),
            "case": "registered_source_argument", "kind": "projection", "scope": a["scope"],
            "groups":[linked(cid, "premise") for cid in a["premises"]],
            "conclusion_group":linked(a["conclusion"],"target") if a["kind"]=="source_projection" else None,
            "core":[], "concepts":claims[a["conclusion"]]["concepts"], "status":status,
            "result":{"status":"checked_projection" if compiled else "unknown"},
            "verification":{"verified":compiled,"projection":True}, "domains":{},
            "declarations":[declaration] if compiled else [], "review":None,
        })
    return new


def save_layers(book):
    base = ROOT / "atlas/graph_export/layers" / book["key"]
    write(base / "G_source.json", {"nodes": book["claims"], "sections":book["sections"],
                                 "passage_references": [{"id":"passage:"+c["claim_id"], "claim":c["claim_id"],
                                                         "source":c["source_id"], "locator":c["source_span"]}
                                                        for c in book["claims"].values()],
                                 "relations": book["source_edges"],
                                 "statement": "relations are candidate source mappings"})
    for layer in ("statement", "proof"):
        write(base / f"G_{layer}.json", {name: {"direct": item[layer+"_direct"],
                                              "transitive": item[layer+"_transitive"],
                                              "axioms": item["axioms"]}
                                        for name, item in book["formal"].items()})
