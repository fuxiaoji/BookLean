"""Freeze eight synthetic source-based calibration arguments and their answer key."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "skills/booklean/scripts"))
from common import write

CASES = {
    "correct": (
        {"p": "bool", "q": "bool"}, "entailment", "PROVED", [
            ("premise", 1, "每个练习样本中，登记审批后即有登记标签。", "implies(p, q)"),
            ("premise", 1, "这个样本获批。", "p"),
            ("target", 1, "这个样本有登记标签。", "q")]),
    "missing": (
        {"p": "bool", "q": "bool"}, "entailment", "COUNTERMODEL", [
            ("premise", 1, "登记审批后即有登记标签。", "implies(p, q)"),
            ("target", 1, "这个样本有登记标签。", "q")]),
    "quantifier": (
        {"a": "bool", "b": "bool"}, "entailment", "COUNTERMODEL", [
            ("premise", 1, "甲乙中至少一位认可该条件。", "a or b"),
            ("target", 1, "甲乙都认可该条件。", "a and b")]),
    "direction": (
        {"t": "bool", "e": "bool"}, "entailment", "COUNTERMODEL", [
            ("premise", 1, "在这个简单模型中，系统重启会清除暂存状态。", "implies(t, e)"),
            ("premise", 1, "暂存状态已清除。", "e"),
            ("target", 1, "系统必定重启过。", "t")]),
    "definition": (
        {"specific": "bool", "open": "bool"}, "equivalence", "COUNTERMODEL", [
            ("definition", 1, "有效申请指对所有人公开且材料齐全的申请。", "open and specific"),
            ("definition", 2, "有效申请指所有材料齐全的申请。", "specific")]),
    "exception": (
        {"p": "bool", "q": "bool", "e": "bool"}, "entailment", "COUNTERMODEL", [
            ("premise", 1, "若申请登记且没有例外，申请允许继续。", "implies(p and not e, q)"),
            ("premise", 1, "这份申请已登记。", "p"),
            ("target", 1, "这份申请一定允许继续。", "q")]),
    "crosschapter": (
        {"a": [0, 4], "b": [0, 4]}, "consistency", "INCONSISTENT", [
            ("premise", 1, "同一期计划给甲至少两份资源。", "a >= 2"),
            ("premise", 3, "同一期计划给乙至少两份资源。", "b >= 2"),
            ("premise", 9, "同一期计划给二人的资源总额不超过三份。", "a + b <= 3")]),
    "compatible": (
        {"a": [0, 4], "b": [0, 4]}, "consistency", "COMPATIBLE", [
            ("premise", 1, "同一期计划给甲至少一份资源。", "a >= 1"),
            ("premise", 3, "同一期计划给乙至少一份资源。", "b >= 1"),
            ("premise", 9, "同一期计划给二人的资源总额不超过三份。", "a + b <= 3")]),
}


def main():
    public, answers, concepts, claims, models = [], {}, [], [], {}
    for case, (variables, kind, answer, items) in CASES.items():
        concept = {"id": case, "label": case, "definitions": [
            {"source_id": "synthetic", "source_span": case, "meaning": "该合成案例共享测试语境"}]}
        concepts.append(concept)
        groups = []
        public.append(f"## {case}\n")
        for n, (role, chapter, text, expr) in enumerate(items, 1):
            cid = f"control.{case}.c{n}"
            public.append(f"- §{chapter} {text}")
            claims.append({"claim_id": cid, "source_id": "synthetic", "source_span": f"{case} §{chapter}",
                           "author": "BookLean test fixture", "paraphrase": text, "claim_type": "conditional",
                           "concepts": [case], "explicit_premises": [], "implicit_premise_candidates": [],
                           "conclusion": text, "quantifiers": [], "scope": case, "time_context": "同一合成情境",
                           "modality": "确定性", "interpretations": [{"id": "literal", "description": "按照记录的测试命题",
                                                                    "assumptions": [], "omissions": []}],
                           "dependencies": [], "lean_declaration": "", "formalization_status": "eligible"})
            groups.append({"id": f"g{n}", "claim_id": cid, "interpretation": "literal", "scope": case,
                           "chapter": str(chapter), "concepts": [case], "role": role, "expr": expr})
        public.append("")
        models[case] = {"variables": variables, "groups": groups}
        answers[case] = {"kind": kind, "status": answer, "premises": [g["id"] for g in groups if g["role"] != "target"],
                         "target": next((g["id"] for g in groups if g["role"] == "target"), None)}
    destination = ROOT / "experiments" / "controls"
    write(destination / "corpus.json", {
        "id": "controls", "title": "合成对照", "author": "BookLean", "edition": "1.0", "language": "zh",
        "translation": "", "rights": "本次实验生成", "synthetic": True,
        "sources": [{"id": "synthetic", "url": "", "chapter": "合成文本"}],
        "coverage": {"total_chapters": len(CASES), "read_chapters": len(CASES), "scanned_fraction": 1,
                     "basis": "合成案例"},
        "concepts": concepts, "claims": claims, "models": models})
    write(destination / "answer_key.json", answers)
    (destination / "passages.md").write_text("# 独立对照输入\n\n" + "\n".join(public), encoding="utf-8")


if __name__ == "__main__":
    main()
