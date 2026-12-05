# BookLean Atlas

BookLean 用 Lean 4 和有限模型搜索审计书籍中的论证。它把原文位置、形式化前提、定理依赖、证明和反例连在一起，供读者逐项检查。V2 还测量给定模型中的最小冲突，并展示删除哪些约束可以恢复相容。

## 查看结果

下载报告包并解压。先读 `01_做了什么.md` 和 `02_主要发现.md`，或用浏览器打开 `atlas/site/index.html` 逐部查看图谱。图谱可离线运行，支持切换证明与论证视图、检查原始和修复模型以及导出图数据。 [下载报告包](https://github.com/fuxiaoji/BookLean/releases/latest) · [完整科研报告](reports/V2/BookLean_V2_Research_Report.md)

| 实验 | V2 结果 |
| --- | --- |
| 四部作品 | 《资本论》《毛泽东选集》《通往奴役之路》及 OpenStax 微观经济学共登记 214 条命题，其中 31 条为 V2 新增 |
| 有限模型 | 25 个原始分区和 2 个修复分区完成枚举，Lean 核验 40 条声明 |
| 冲突诊断 | 《资本论》模型中的 3 个最小冲突来自 1 项资本口径误绑定和 2 项互斥比较条件的混用 |
| LogicBench | 72 篇合成留出文本上，仅检查前提一致性的篇级 F1 为 0.588，单一形式化下直接检查蕴含为 0.968，V1 与 V2 均为 1.000 |

上述结果适用于登记的范围、模型和合成基准。原著论证的独立语义判定仍待完成。 [发现备忘](reports/V2/findings.md) · [抽样与原文范围](reports/V2/source-sampling.md) · [基准协议](benchmark/PROTOCOL.md)

## 复现与使用

- 用已保存的图数据和证书复查实验，或按复现指南运行 Lean、指标和浏览器检查。 [复现指南](README_V2.md) · [指标与证书说明](reports/V2/metrics.md)
- 将 `skills/booklean` 复制到 Codex 的用户技能目录，即可在新审计中调用 BookLean。 [Skill 说明](skills/booklean/SKILL.md)
- V1 的验收成果保存在冻结标签。 [V1 冻结版本](https://github.com/fuxiaoji/BookLean/tree/booklean-v1-frozen)
