"""Compile source-grounded human annotations into the separate Theory IR registries."""

import json
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[2]
DATA = ROOT / "corpora"
SNAPSHOTS = ROOT / ".local" / "sources"
MODALITY = {
    "definition": "stipulative", "identity": "exact under conventions",
    "universal": "universal within scope", "existential": "existence within scope",
    "conditional": "conditional", "tendency": "tendency with possible exceptions",
    "causal": "proposed causal account", "empirical": "historical or empirical",
    "normative": "methodological or normative", "analogy": "illustrative analogy",
}
WORKS = {
    "capital": dict(
        id="capital", title="《资本论》第一、二、三卷", author="Karl Marx",
        edition="MIA HTML snapshots. Vol. I Moore–Aveling English edition (1887, with marked German fourth-edition changes), Progress Publishers. Vol. II revised German second edition (1893), Progress Publishers Moscow 1956 English edition. Vol. III English text sourced to Institute of Marxism-Leninism 1959, International Publishers NY per MIA; edited by Engels, first published 1894.",
        language="German original; English study text",
        translation="Vol. I Samuel Moore and Edward Aveling, ed. Frederick Engels. Vol. II I. Lasker. Vol. III translator unspecified by HTML index.",
        rights="Public Marxists Internet Archive pages. Underlying text, translations and volunteer transcription may have distinct rights. Export carries locators, author-independent annotations and no full source text.",
        total=106,
    ),
    "mao": dict(
        id="mao", title="《毛泽东选集》第一卷及《论持久战》", author="毛泽东",
        edition="Marxists Internet Archive 中文马克思主义文库《毛泽东选集》在线文字版。以目录内选集正文为准，排除标为未删节本的异本；网站未标明统一纸本印次。",
        language="zh-Hans", translation="中文原文，无翻译",
        rights="Public Marxists Internet Archive pages consulted. The repository carries locators and author-independent annotations. Source snapshots are local.",
        total=19,
    ),
}


def records(path, size):
    for index, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line or line.startswith("#"):
            continue
        fields = [field.strip() for field in line.split("|")]
        if len(fields) != size:
            raise ValueError(f"{path.name}:{index} has {len(fields)} columns; expected {size}.")
        yield fields


def split(value):
    return [part.strip() for part in value.split("；") if part.strip() and part.strip() != "-"]


def span(work, source_id, reference, source_by_id):
    source = source_by_id[source_id]
    lo, _, hi = reference.partition("-")
    if not re.fullmatch(r"\d+", lo) or (hi and not re.fullmatch(r"\d+", hi)):
        raise ValueError(f"Invalid source span in {source_id}: {reference}")
    hi = hi or lo
    raw = (SNAPSHOTS / work / f"{source_id}.txt").read_text(encoding="utf-8").splitlines()
    if not 1 <= int(lo) <= int(hi) <= len(raw):
        raise ValueError(f"Out-of-bounds locator in {source_id}: {reference}")
    labels = [raw[index - 1].split()[2] for index in [int(lo), int(hi)]]
    anchors = ", anchors " + " to ".join(dict.fromkeys(labels)) if all(a != "-" for a in labels) else ""
    block_range = lo.zfill(4) if lo == hi else f"{lo.zfill(4)}–{hi.zfill(4)}"
    return f"{source['chapter']}, BookLean DOM blocks {block_range}{anchors}"


def build(work, metadata):
    folder = DATA / work
    sources = json.loads((folder / "scan.json").read_text(encoding="utf-8"))
    source_by_id = {source["id"]: source for source in sources}
    concepts = {}
    for key, label, ref, pos, meaning, unit, level in records(folder / "concepts.psv", 7):
        concept = concepts.setdefault(key, dict(id=key, label=label, definitions=[]))
        concept["definitions"].append(dict(source_id=ref, source_span=span(work, ref, pos, source_by_id), meaning=meaning, unit=unit, level=level))
    claims = []
    for key, ref, pos, kind, keys, eligible, scope, time, paraphrase, premises, implicit, deps, omission in records(folder / "claims.psv", 13):
        if eligible not in {"yes", "no"}:
            raise ValueError(f"Invalid eligibility for {key}")
        if any(concept not in concepts for concept in keys.split()):
            raise ValueError(f"Unregistered concept in {key}: {keys}")
        if kind == "universal":
            quantifiers = ["∀ object or stage in the registered scope"]
        elif kind == "existential":
            quantifiers = ["∃ object in the registered scope"]
        else:
            quantifiers = []
        claims.append(dict(
            claim_id=key, source_id=ref, author=metadata["author"], source_span=span(work, ref, pos, source_by_id),
            paraphrase=paraphrase, claim_type=kind, concepts=keys.split(), explicit_premises=split(premises),
            implicit_premise_candidates=split(implicit), conclusion=paraphrase, quantifiers=quantifiers,
            scope=scope, time_context=time, modality=MODALITY[kind],
            interpretations=[dict(id="literal", description="源文本范围内的分析性重述。", assumptions=[], omissions=split(omission))],
            dependencies=deps.split() if deps != "-" else [], lean_declaration="",
            formalization_status="eligible" if eligible == "yes" else "deferred",
        ))
    found = {row["claim_id"] for row in claims}
    if len(found) != len(claims) or any(not set(row["dependencies"]) <= found for row in claims):
        raise ValueError(f"Duplicate claims or unresolved claim dependencies in {work}")
    read = len({source_by_id[row["source_id"]]["chapter"] for row in claims})
    scoped = [s for s in sources if s["chapter"] != "Paratext"]
    acquired = len({s["chapter"] for s in scoped if not s["error"]})
    total = metadata["total"]
    output = {key: value for key, value in metadata.items() if key != "total"}
    output.update(
        sources=[{key: source[key] for key in ("id", "url", "sha256", "chapter") if key in source} for source in sources],
        coverage=dict(total_chapters=total, read_chapters=read, scanned_fraction=acquired / total,
                      basis=f"{acquired}/{total} 目标目录章/篇的 HTML 已获取并建立 DOM 文本索引；{read} 章/篇至少一处正文进行了语义登记。部分 HTML 图片公式、排版及版本异本仅保留定位，覆盖率为章节索引比例。"),
        concepts=list(concepts.values()), claims=claims,
    )
    model_path = folder / "model_groups.psv"
    if model_path.exists():
        claim_by_id = {row["claim_id"]: row for row in claims}
        models = {}
        for case, name, bounds in records(folder / "model_variables.psv", 3):
            model = models.setdefault(case, {"variables": {}, "groups": []})
            model["variables"][name] = bounds if bounds == "bool" else [int(i) for i in bounds.split(",")]
        for case, group_id, claim_id, interpretation, scope, role, expression, reading, assumptions in records(model_path, 9):
            claim = claim_by_id[claim_id]
            models[case]["groups"].append(dict(
                id=group_id, claim_id=claim_id, interpretation=interpretation, scope=scope, role=role, expr=expression,
                concepts=claim["concepts"], chapter=source_by_id[claim["source_id"]]["chapter"],
            ))
            if all(item["id"] != interpretation for item in claim["interpretations"]):
                claim["interpretations"].append(dict(
                    id=interpretation, description=reading,
                    assumptions=split(assumptions) + [f"整数或布尔量限制在模型 {case} 登记的取值域。"],
                    omissions=claim["interpretations"][0]["omissions"],
                ))
        output["models"] = models
    (folder / "corpus.json").write_text(json.dumps(output, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(work, len(claims), sum(row["formalization_status"] == "eligible" for row in claims), read, acquired, len(concepts))


if __name__ == "__main__":
    for work, metadata in WORKS.items():
        build(work, metadata)
