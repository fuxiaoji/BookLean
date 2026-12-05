"""Render a source-linked report and count root-level findings by evidence."""

import argparse
import collections
from pathlib import Path

import jsonschema

from common import SKILL, digest, read, sha, write
from validate_registry import models


def classify(query, result, verified):
    kind = query["kind"]
    if result["status"] == "unknown":
        return "F10", "UNKNOWN", "求解未决"
    if kind == "consistency" and result["status"] == "sat":
        return None, "COMPATIBLE" if verified else "UNKNOWN", "有限域相容见证"
    if kind == "consistency":
        return "F1", "INCONSISTENT" if verified else "UNKNOWN", "有限域冲突候选"
    if kind == "equivalence" and result["status"] == "sat":
        return "F5", "COUNTERMODEL" if verified else "UNKNOWN", "两种定义可以分离"
    if kind == "equivalence":
        return "F7", "PROVED" if verified else "UNKNOWN", "两种定义在有限域等价"
    if result["status"] == "sat":
        if query["purpose"] == "repair":
            return "F10", "COUNTERMODEL" if verified else "UNKNOWN", "试验附加条件仍容许反例"
        if query["purpose"] == "independence":
            return "F10", "COUNTERMODEL" if verified else "UNKNOWN", "无前提条件下的独立性见证"
        return "F3", "COUNTERMODEL" if verified else "UNKNOWN", "前提与结论之间存在有限域反例"
    if not verified:
        return "F10", "UNKNOWN", "蕴含的证书或前提相容性待核"
    if query["purpose"] == "repair":
        return "F4", "PROVED", "附加条件下的非空洞蕴含"
    return "F7", "PROVED", "有限域内成立的非空洞蕴含"


def report(corpus, queries, search, verification, review=None, graph=None):
    if queries["corpus_sha256"] != digest(corpus) or verification["queries_sha256"] != digest(queries):
        raise ValueError("Report inputs do not match the frozen registry")
    if verification["search_sha256"] != digest(search):
        raise ValueError("Report search data do not match the certificate run")
    if review and (review["corpus_sha256"] != digest(corpus) or review["queries_sha256"] != digest(queries)
                   or review.get("lean_sha256") != verification["lean_sha256"]):
        raise ValueError("Review addresses a different frozen corpus, query set, or certificate")
    reviewed = (review or {}).get("queries", {})
    claims = {c["claim_id"]: c for c in corpus["claims"]}
    source = {s["id"]: s for s in corpus["sources"]}
    model = {case: {g["id"]: g for g in m["groups"]} for case, m in models(corpus).items()}
    rows = []
    certificates = verification["rows"]
    statuses = collections.Counter()
    accepted_claims = set()
    for query in queries["queries"]:
        qid = query["id"]
        result = search["results"][qid]
        verified = certificates.get(qid, {}).get("verified", False)
        category, status, title = classify(query, result, verified)
        statuses[status] += 1
        parts = result.get("core", query["premises"]) + ([query["target"]] if query["target"] else [])
        groups = [model[query["case"]][part] for part in parts]
        claim_ids = sorted({g["claim_id"] for g in groups})
        if verified:
            accepted_claims.update(claim_ids)
        if not category:
            continue
        decision = reviewed.get(qid, {})
        reviewed_ok = (verified and decision.get("accepted") is True and review.get("independent") is True
                       and bool(review.get("reviewer")) and bool(decision.get("notes")))
        modeling_error = decision.get("accepted") is False and decision.get("category") == "F8"
        if reviewed_ok or modeling_error:
            category = decision.get("category", category)
        evidence = "E3" if reviewed_ok else ("E2" if verified else ("E1" if result["status"] == "sat" else "E0"))
        cluster_keys = result.get("core") or ([query["target"]] if query["target"] else parts)
        cluster_keys = decision.get("root_cause") or cluster_keys
        cluster = digest([query["case"], query["scope"], category, query["purpose"], cluster_keys])[:12]
        category_name = decision.get("title", title) if reviewed_ok or modeling_error else title
        rows.append({"id": qid, "title": category_name, "category": category, "status": status, "evidence": evidence,
                     "claims": claim_ids, "cluster": cluster, "scope": query["scope"],
                     "novelty": "synthetic" if corpus.get("synthetic") else decision.get("novelty", "unassessed"),
                     "source_review": decision.get("notes", ""),
                     "certificate": f"certificates/BookLeanCertificates.lean#{qid}" if verified else "",
                     "query": query, "solver": result, "groups": groups,
                     "deletion_minimal": certificates.get(qid, {}).get("deletion_minimal", False)})
    for claim in claims.values():
        if claim["claim_type"] in {"empirical", "causal", "tendency"} and claim["formalization_status"] == "deferred":
            cid = claim["claim_id"]
            rows.append({"id": "emp_" + digest(cid)[:12], "title": "需外部经验材料", "category": "F9",
                         "status": "EMPIRICAL_REQUIRED", "evidence": "E0", "claims": [cid],
                         "cluster": digest(cid)[:12], "scope": claim["scope"], "novelty": "unassessed",
                         "source_review": "", "certificate": ""})
    for component in (graph or {}).get("argument_cycles", []):
        key = "cycle_" + digest(component)[:12]
        rows.append({"id": key, "title": "论证依赖循环待审", "category": "F10", "status": "UNKNOWN", "evidence": "E0",
                     "claims": component, "cluster": key, "scope": "论证依赖图", "novelty": "unassessed",
                     "source_review": "", "certificate": ""})
    check = jsonschema.Draft202012Validator(read(SKILL / "assets/finding.schema.json"))
    for row in rows:
        check.validate(row)
    clusters = {}
    for row in sorted(rows, key=lambda r: (-int(r["evidence"][1:]), -len(r["claims"]), r["id"])):
        clusters.setdefault(row["cluster"], row)
    evidence = collections.Counter(row["evidence"] for row in clusters.values())
    issue = {"F1", "F2", "F3", "F4", "F5", "F6"}
    candidates = [r for r in clusters.values() if r["category"] in issue]
    semantic = [r for r in rows if r["evidence"] in {"E3", "E4"}]
    stats = {
        "coverage": corpus["coverage"],
        "claims": len(claims), "concepts": len(corpus["concepts"]),
        "claim_types": dict(collections.Counter(c["claim_type"] for c in claims.values())),
        "eligible_claims": sum(c["formalization_status"] != "deferred" for c in claims.values()),
        "attempted_claims": len({g["claim_id"] for case in model.values() for g in case.values()}),
        "compiled_claims": len(accepted_claims),
        "source_reviewed_claims": len({c for row in semantic for c in row["claims"]}),
        "verified_queries": sum(row["verified"] for row in certificates.values()),
        "query_statuses": dict(statuses),
        "query_count": len(queries["queries"]),
        "enumerated_queries": queries["enumerated"],
        "solver_calls": sum(r["calls"] for r in search["results"].values()),
        "solver_seconds": round(sum(r["elapsed_s"] for r in search["results"].values()), 3),
        "lean_seconds": round(sum(verification[k]["seconds"] for k in ("initial", "build")), 3),
        "potential_issue_clusters": len(candidates),
        "lean_issue_clusters": sum(r["evidence"] in {"E2", "E3", "E4"} for r in candidates),
        "reviewed_issue_clusters": sum(r["evidence"] in {"E3", "E4"} for r in candidates),
        "known_disputes": sum(r["novelty"] in {"known", "known-new-formalization"} for r in clusters.values()),
        "novelty_candidates": sum(r["novelty"] == "candidate" for r in clusters.values()),
        "formalization_errors": sum(r["category"] == "F8" for r in clusters.values()),
        "unresolved": sum(r["category"] in {"F9", "F10"} or r["status"] == "UNKNOWN" for r in clusters.values()),
        "verified_inference_clusters": sum(r["category"] == "F7" and r["evidence"] in {"E3", "E4"}
                                           for r in clusters.values()),
        "new_inference_clusters": sum(r["category"] == "F7" and r["novelty"] == "candidate"
                                      and r["evidence"] in {"E3", "E4"} for r in clusters.values()),
        "finding_clusters_by_evidence": dict(evidence),
    }
    md = [f"# {corpus['title']} · BookLean 审计", "", f"{corpus['author']} · {corpus['edition']}", "",
          "## 覆盖与计算预算", "", "| 指标 | 数值 |", "|---|---:|"]
    for key, value in stats.items():
        md.append(f"| {key} | {value} |")
    md += ["", "## 独立原文复核通过的发现", ""]
    selected = list(clusters.values())
    passed_source = [r for r in selected if r["evidence"] in {"E3", "E4"}]
    other = [r for r in selected if r["evidence"] not in {"E3", "E4"}]
    if not passed_source:
        md += ["本次运行的独立原文复核通过数为 0。", ""]
    for row in [*passed_source, None, *other[:30]]:
        if row is None:
            md += ["## 有限模型结果和待核候选", "",
                   "以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。", ""]
            continue
        md += [f"### {row['id']} · {row['title']}", "",
               f"{row['category']} / {row['evidence']} / {row['status']} · {row['scope']}", ""]
        for cid in row["claims"]:
            c = claims[cid]
            link = source[c["source_id"]].get("url")
            where = f"[原文]({link})" if link else "本地原文"
            md.append(f"- {cid} · {c['source_span']} · {c['paraphrase']}。{where}")
        md.append("")
        if row.get("groups"):
            for group in row["groups"]:
                c = claims[group["claim_id"]]
                interp = next(i for i in c["interpretations"] if i["id"] == group["interpretation"])
                md.append(f"- {group['role']}｜`{group['expr']}`｜{interp['description']}。"
                          f" 建模假设 {'；'.join(interp['assumptions']) or '见模型域'}。"
                          f" 省略 {'；'.join(interp['omissions']) or '见原文范围'}。")
            result = row["solver"]
            if "assignment" in result:
                md += ["", f"有限域见证 `{result['assignment']}`。"]
            if row.get("deletion_minimal"):
                md += ["", "删去冲突集任一条件后，均有 Lean 验证的相容见证。"]
        if row["source_review"]:
            md += ["", row["source_review"]]
        if row["certificate"]:
            md += ["", f"Lean 定理 `{row['id']}`。 [证书]({row['certificate'].split('#')[0]})"]
        md += [""]
    return {"stats": stats, "findings": rows, "clusters": list(clusters)}, "\n".join(md) + "\n"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("run", type=Path)
    parser.add_argument("--review", type=Path)
    args = parser.parse_args()
    root = args.run
    verification = read(root / "certificates/verification.json")
    if verification["lean_sha256"] != sha((root / "certificates/BookLeanCertificates.lean").read_bytes()):
        raise ValueError("Certificate source was modified after verification")
    report_data, md = report(read(root / "frozen.json"), read(root / "queries.json"), read(root / "search.json"),
                              verification, read(args.review) if args.review else None, read(root / "graph.json"))
    write(root / "findings.json", report_data)
    (root / "audit.md").write_text(md, encoding="utf-8")
    print(report_data["stats"])


if __name__ == "__main__":
    main()
