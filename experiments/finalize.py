"""Render the research report from the actual frozen run summaries."""

import argparse
import json
from itertools import zip_longest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WORKS = {
    "capital": "《资本论》",
    "mao": "《毛泽东选集》",
    "hayek": "《通往奴役之路》",
    "micro": "OpenStax 微观经济学",
}


def read(path):
    return json.loads(path.read_text(encoding="utf-8-sig"))


def fmt(rows, keys):
    return " | ".join(str(rows[key]) for key in keys)


def evidence_line(title, row, run):
    evidence = f"{row['evidence']} · {row['category']} · {row['status']}"
    return (f"- **{title} · {row['title']}**（{evidence}，`{row['id']}`）。{row['source_review']}"
            f" [原文、模型与证书](../runs/{run}/audit.md)")


def generate(index):
    records = {}
    for corpus in WORKS:
        run = index["runs"][corpus]["directory"]
        root = ROOT / "runs" / run
        report = read(root / "findings.json")
        review = read(ROOT / "corpora" / corpus / "review.json")
        verification = read(root / "certificates/verification.json")
        if verification["build"]["exit"] != 0 or verification["kernel_replay"]["exit"] != 0:
            raise ValueError(f"Unsuccessful final build or replay: {run}")
        records[corpus] = (run, report, review, verification)
    summary_keys = ["claims", "eligible_claims", "attempted_claims", "compiled_claims", "verified_queries",
                    "potential_issue_clusters", "lean_issue_clusters", "reviewed_issue_clusters"]
    totals = {key: sum(x[1]["stats"][key] for x in records.values()) for key in summary_keys}
    lines = [
        "# BookLean V1.0 科研验收报告", "",
        "## 核心结果", "",
        f"已交付并安装可运行的 Codex Skill。宿主 Agent 负责原文释义、Theory IR 和独立语义复核。"
        f"脚本负责索引、依赖图、查询选择、有限域搜索、Lean 证书、恢复与计数。"
        f"四部书共登记 {totals['claims']} 条命题，{totals['attempted_claims']} 条进入有限模型，"
        f"{totals['compiled_claims']} 条参与至少一项已验证查询，共通过 {totals['verified_queries']} 项 Lean 查询。", "",
        "| 著作 | 登记 | 适合建模 | 进入建模 | 参与已验证查询 | 已验证查询 | 问题或范围候选簇 | Lean 通过候选簇 | 原文与 Lean 双通过簇 |",
        "|---|---:|---:|---:|---:|---:|---:|---:|---:|",
    ]
    for corpus, title in WORKS.items():
        run, report, _, _ = records[corpus]
        lines.append(f"| [{title}](../runs/{run}/audit.md) | {fmt(report['stats'], summary_keys)} |")
    lines += ["",
              "候选簇含不同范围、刻意放宽的读法和建模诊断。双通过簇统计 F1–F6，其中范围提醒需按分类阅读。"
              "命题参与查询表示该命题的有限模型表达进入一个通过 Lean 的证书。部分推导属于支持性的条件关系。"
              "以下独立补强证书另计。", "",
              "OpenStax §7.3 的首件边际成本表述有直接可证的条件缺口。在离散单位下，"
              "`MC(1)=C(1)-C(0)`，故要恰好等于 `C(1)`，充要条件是 `C(0)=0`。"
              "同节介绍了正固定成本。基础 Lean 工程另给出不受小整数域限制的整数充要条件。"
              " [教材 §7.3](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)"
              " · [Lean 证书](../lean/BookLean/CostCalibration.lean)", "",
              "八例合成对照中，直接阅读盲审和 BookLean 均答对 8 例。BookLean 将 6 个真问题转成机器可复查的证据，"
              "并对三项资源约束的冲突保存了每次删去一项后的相容见证。"
              "本轮未确立具备文献新颖性的原创成果。可复查证据和分类边界是相对直接阅读所增加的产物。", "",
              "## 重点发现和复核案例", ""]
    accepted = {}
    for corpus, title in WORKS.items():
        run, report, _, _ = records[corpus]
        seen = set()
        accepted[corpus] = []
        for row in report["findings"]:
            if row["evidence"] == "E3" and row["cluster"] not in seen:
                seen.add(row["cluster"])
                accepted[corpus].append((title, row, run))
        accepted[corpus].sort(key=lambda item: item[1]["category"] == "F7")
    ordered = [item for rank in zip_longest(*accepted.values()) for item in rank if item]
    ordered.sort(key=lambda item: item[1]["category"] == "F7")
    lines += [evidence_line(title, row, run) for title, row, run in ordered[:10]]
    if (ROOT / "experiments/micro_supplement/README.md").is_file():
        lines += ["", "补充实验的独立原文复核确认，双商品均为正且花完预算的离散最优组合也可以有不同的末件边际效用价格比，"
                  "加入 1 个 E3 问题根因。理发店表中 15 美元是平均总成本，首批边际成本为 5 美元，作为同一固定成本根因的补充证据。"
                  " [补充复核](../experiments/micro_supplement/independent_source_review.md)"]
    lines += ["", "## 文本覆盖、样本与资源", ""]
    for corpus, title in WORKS.items():
        run, report, review, verification = records[corpus]
        stats = report["stats"]
        coverage = stats["coverage"]
        bad = [q for q, x in review["queries"].items() if x.get("accepted") is False]
        lines += [f"### {title}", "", coverage["basis"], "",
                  f"命题库含 {stats['concepts']} 个概念，命题类型分布为 {stats['claim_types']}。执行 "
                  f"{stats['query_count']}/{stats['enumerated_queries']} 项候选查询，共调用求解器 "
                  f"{stats['solver_calls']} 次，累积求解 {stats['solver_seconds']} 秒，Lean 检查及 Lake 构建 "
                  f"{stats['lean_seconds']} 秒，内核重放 {verification['kernel_replay']['seconds']} 秒。"
                  f" {stats['source_reviewed_claims']} 条命题参与获独立接受的查询。"
                  f" 独立审查否决 {len(bad)} 个具体查询的原文升级，识别 {stats['formalization_errors']} 个 F8 建模错误簇。"
                  f" 未决或需要经验验证的根因簇 "
                  f"{stats['unresolved']} 个。已知争论或校准标签 {stats['known_disputes']} 个，"
                  f"潜在新颖性标签 {stats['novelty_candidates']} 个，"
                  f"独立通过的推论或范围演示 {stats['verified_inference_clusters']} 个。"
                  f" [完整审计](../runs/{run}/audit.md) · [独立复核](../corpora/{corpus}/review.json)", ""]
    lines += [
        "四个冻结样本含高价值论证、普通章节命题、范围控制、跨章配对和已知争论。机器覆盖按实际目录与抽取单位披露。"
        "首轮模型优先选择语义与数理边界清楚的子集，选择可得性影响数量。分层随机抽样及原著的等预算四臂对照未完成。",
        "《资本论》登记片段约占已索引正文字符的 5.10%，《毛泽东选集》约占 11.34%。"
        " [《资本论》覆盖](../corpora/capital/SOURCES.md) · [《毛泽东选集》覆盖](../corpora/mao/SOURCES.md)",
        "", "## 方法对照", "",
        "| 组别 | 答对 / 8 | 正确检出 / 6 | 未决 | 错误 |",
        "|---|---:|---:|---:|---:|",
    ]
    comparison = read(ROOT / "experiments/controls/comparison.json")
    for arm in ("A", "B", "C", "BookLean"):
        score = comparison["scores"][arm]
        lines.append(f"| {arm} | {score.get('correct', 0)} | {score.get('true_issues', 0)} | "
                     f"{score.get('unknown', 0)} | {score.get('wrong', 0)} |")
    a = comparison["results"]["A"]
    book = comparison["results"]["BookLean"]
    lines += ["",
              f"A 为独立盲评，输入 {a['input_bytes']} 字节，记录 {a['elapsed_seconds']} 秒与一次分派。"
              f" BookLean 对控制集用了 {book['search_calls']} 次求解器检查、{book['search_seconds']:.3f} 秒求解、"
              f"{book['lean_seconds']:.3f} 秒 Lean 检查与构建。B/C 使用共用 IR 的结构消融与相同的直接 Lean 检查规则。"
              "宿主未提供精确 token、内部模型调用或等额算力日志。该试验尺度用于能力校准。"
              " [协议](../experiments/protocol.md) · [原始答卷](../experiments/controls/baseline_a.json)"
              " · [逐例四组结果](../experiments/controls/comparison.json)", "",
              "## 上游复现与泛化", "",
              "Lexifina 退休账户案例采用同一提交和上游固定的 Lean 4.35.0。全动作组共探索 345,075 个新状态，"
              "深度 5 找到 Roth 余额增加 77,000 美元且额外应税纳入额为零的模型见证。"
              "复查 10 项公理输出和任意长度的上界定理，重跑五组搜索并通过内核重放。"
              "Kavanagh 项目做了源码审计及两节静态工具实测。 [复现记录](../research/reproduction_log.md)"
              " · [代码架构](../research/upstream_architecture.md) · [方法与文献](../research/prior_work.md)", ""]
    holdout = index["runs"].get("holdout")
    if holdout:
        run = holdout["directory"]
        frozen = holdout["frozen_forward_test"]
        s = read(ROOT / "runs" / frozen / "findings.json")["stats"]
        reviewed = read(ROOT / "runs" / run / "findings.json")["stats"]
        lines += [f"冻结后独立取用 Boyd 与 Vandenberghe《Convex Optimization》§4.2.3。登记 {s['claims']} 条命题，"
                  f"{s['attempted_claims']} 条进入有限模型，通过 {s['verified_queries']}/{s['query_count']} 个 Lean 查询。"
                  f"复用同一 Skill 和 CLI。维护版重跑通过 {reviewed['verified_queries']} 项，"
                  f"有 {reviewed['verified_inference_clusters']} 类结论通过独立原文复核。"
                  f" [泛化记录](../experiments/holdout.md) · [审计](../runs/{run}/audit.md)", ""]
    revised = index["runs"]["capital_revision"]["directory"]
    lines += [f"独立复核找出了成本与利润率分母共用一个变量的伪冲突，以及允许负的转换后成本的探针。"
              f" 两项修正另建命题库版本并重跑。原先冲突的三条约束现在有共同模型，费用与分母分别取 1 和 2。"
              f" 修正后的总量探针仍有正向净计值变动的反例，说明总量等式依赖额外的净计值约束。"
              f" [修正版](../runs/{revised}/audit.md) · [版本补丁](../experiments/revise_capital.py)", ""]
    if index.get("mathlib"):
        lines += [index["mathlib"]["summary"] + " [构建日志](../runs/toolchain/mathlib_extension.log)"
                  " · [内核重放](../runs/toolchain/mathlib_replay.log)", ""]
    lines += [
        "## 证据限制和可重放性", "",
        "- 自动证书层支持布尔和有限整数域。概率分布、实数优化、模态和时序使用共享 Lean 接口手工建模。"
        "首轮没有自动证明任意无限域命题、史实或因果效应。",
        "- 每个最终审计目录含冻结 IR、依赖图、被选查询、求解输出、Lean 尝试、通过的证书、Lake 日志和公理检查。"
        "Lean 失败及求解未决保留为 UNKNOWN。正式比较受阅读深度与授权版本差异影响。",
        "- 角色 A 编写原文登记与模型，B 运行统一搜索和证书管线，C 对照原文独立复核入选发现。"
        "未进行独立领域专家评审，所以最高证据为 E3。",
        "- 原文观察和有限域结果的价值取决于解释、文本位置和所处的模型类。"
        "评价指标用于比较流程能力。全部初始试跑及拒绝记录可从运行清单和独立审查中查看。",
        "", "[安装与重放](../README.md) · [来源清单](../corpora/sources.md) · [运行清单](../runs/index.json)"
        " · [新颖性核查](../research/novelty_scope.md)", "",
    ]
    return "\n".join(lines)


def main():
    argparse.ArgumentParser(description=__doc__).parse_args()
    output = ROOT / "reports/BookLean_V1_Research_Report.md"
    output.parent.mkdir(exist_ok=True)
    output.write_text(generate(read(ROOT / "runs/index.json")), encoding="utf-8")
    print(output)


if __name__ == "__main__":
    main()
