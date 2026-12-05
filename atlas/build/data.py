"""Project the frozen corpus, query receipts and kernel exports without conflating them."""

from collections import Counter, defaultdict
import re

from .lean_export import ROOT, RUNS, read, write
from .expansion import attach, save_layers

BOOKS = {
    "capital": ["资本论", "Capital"],
    "mao": ["毛泽东选集", "Selected Works of Mao Zedong"],
    "hayek": ["通往奴役之路", "The Road to Serfdom"],
    "micro": ["微观经济学原理", "Principles of Microeconomics"],
    "capital_revision": ["资本论 · V1 修复模型", "Capital · V1 repair"],
}
SHOWCASE = {
    "capital": ["q_d7ca180374739c1e", "q_3f0fdaed81767d68"],
    "mao": ["q_36b438d117256062", "q_7ca18d25748c6293"],
    "hayek": ["q_6e952155611cbd3f", "q_344adc68e87a5e3c"],
    "micro": ["q_23c990ddd24c48a3", "atlas_discrete_utility"],
    "capital_revision": ["q_d7ca180374739c1e"],
}


def model_cases(corpus):
    return corpus.get("models") or {"default": corpus["model"]}


def source_sections(corpus):
    sources = {row["id"]: row for row in corpus["sources"]}
    sections = defaultdict(list)
    for source in sources.values():
        sections[source.get("chapter") or source["id"]].append(source["id"])
    for claim in corpus["claims"]:
        source = sources[claim["source_id"]]
        claim["chapter"] = source.get("chapter") or source["id"]
    return sources, sections


def snippets(path):
    """Recorded source commands for display only. Dependency facts come from Lean."""
    code = path.read_text(encoding="utf-8-sig")
    matches = list(re.finditer(r"(?m)^(?:private )?(?:theorem|def|lemma) ([\w']+)", code))
    return {match[1]: re.split(r"(?m)^#print axioms|^end ", code[match.start():end], 1)[0].strip()
            for match, end in zip(matches, [*(m.start() for m in matches[1:]), len(code)])}


def declarations(key, source_path=None):
    record = read(ROOT / "atlas/graph_export/proofs" / f"{key}.json")
    code = snippets(source_path or ROOT / record["source"])
    for name, value in record["declarations"].items():
        leaf = name.rsplit(".", 1)[-1]
        value["source"] = record["source"]
        value["code"] = code.get(leaf)
    return record["declarations"]


def load_book(key, run, *, base=None, add_registered=True):
    base = base or ROOT / "runs" / run["directory"]
    corpus = read(base / "frozen.json")
    sources, sections = source_sections(corpus)
    claims = {row["claim_id"]: row for row in corpus["claims"]}
    formal = declarations(key, base / "certificates/BookLeanCertificates.lean")
    rx = read(base / "certificates/verification.json")["rows"]
    solve = read(base / "search.json")["results"]
    findings = {row["id"]: row for row in read(base / "findings.json")["findings"]}
    judgement = read(ROOT / run["review"])["queries"] if "review" in run else {}
    graph_file = base / "graph_verified.json"
    graph = read(graph_file if graph_file.is_file() else base / "graph.json")
    cases = model_cases(corpus)
    case_groups = {key: {g["id"]: g for g in model["groups"]} for key, model in cases.items()}
    proofs = []
    for query in read(base / "queries.json")["queries"]:
        tag = query["id"]
        result = solve[tag]
        verified = rx[tag]
        review = judgement.get(tag)
        item = findings.get(tag)
        groups = case_groups[query["case"]]
        premises = [groups[ident] for ident in query["premises"]]
        target = groups.get(query["target"])
        scope = cases[query["case"]]["variables"]
        status = "rejected" if review and review.get("accepted") is False else (
            "checked" if verified["verified"] else "open")
        title = (review or {}).get("title") or (item or {}).get("title") or tag
        names = [f"BookLeanCertificates.{name}" for name in verified["theorems"]]
        if any(name not in formal for name in names):
            raise ValueError(f"Missing Lean environment declaration: {key} {tag}")
        proofs.append(dict(query, groups=premises, conclusion_group=target, domains=scope,
                           result=result, verification=verified, finding=item, review=review,
                           status=status, title=title, declarations=names,
                           core=[groups[i] for i in result.get("core", [])]))
    if key == "micro":
        supplementary = declarations("micro_supplement")
        formal.update(supplementary)
        proofs.append({
            "id": "atlas_discrete_utility", "title": "离散最优组合中的末件边际效用价格比",
            "kind": "entailment", "case": "micro_supplement", "status": "checked", "concepts": ["utility"],
            "groups": [], "core": [], "scope": "OpenStax §6.1 / Natural-number quantities", "domains": {},
            "result": {"status": "sat", "assignment": {"A": 1, "B": 2, "预算": 4}},
            "review": {"accepted": True, "category": "F3", "notes":
                       (ROOT / "experiments/micro_supplement/independent_source_review.md").read_text(
                           encoding="utf-8").split("## SUB-MICRO-MC")[0]},
            "source_url": "https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices",
            "declarations": ["BookLean.MicroSupplement.discreteOptimalInterior",
                             "BookLean.MicroSupplement.lastUnitRatiosDiffer"],
            "conclusion_group": next(
                (row for row in case_groups.get("integer-consumption", {}).values()
                 if row["role"] == "target"), None)
        })
    arguments = (attach(key, claims, sources, sections, formal, proofs, graph["edges"], declarations("source_models"))
                 if add_registered else [])
    footprint = Counter(c["chapter"] for c in claims.values())
    concepts = corpus["concepts"]
    labels = {c["id"]: c["label"] for c in concepts}
    topics = defaultdict(Counter)
    for c in claims.values():
        topics[c["chapter"]].update(c["concepts"])
    return {
        "key": key, "title": BOOKS.get(key, [corpus["title"],corpus["title"]]), "edition": corpus["edition"], "coverage": corpus["coverage"],
        "sources": sources, "sections": [{"id": chapter, "sources": ids, "claims": footprint[chapter],
                                          "topics": [labels.get(code, code) for code, _ in topics[chapter].most_common(3)]}
                                         for chapter, ids in sections.items()],
        "claims": claims, "concepts": concepts, "formal": formal, "source_edges": graph["edges"],
        "verified_hyperedges": graph.get("verified_hyperedges", []), "queries": proofs,
        "showcase": [*SHOWCASE.get(key, [q["id"] for q in proofs if q["status"] == "checked"][:4]),
                     *(a["id"] for a in arguments if a["compiled"])],
        "registered_arguments": arguments, "stats": read(base / "findings.json")["stats"],
        "source_sha256": read(base / "configuration.json")["corpus_sha256"],
    }


def main():
    index = read(ROOT / "runs/index.json")["runs"]
    for key in RUNS:
        book = load_book(key, index[key])
        write(ROOT / "atlas/graph_export/data" / f"{key}.json", book)
        save_layers(book)
        print(key, len(book["claims"]), len(book["queries"]), len(book["formal"]))


if __name__ == "__main__":
    main()
