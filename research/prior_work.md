# BookLean V1.0 前期研究

调研日期为 2026-12-05。上游代码的固定版本、阅读位置和移植判断见 [源码架构](upstream_architecture.md)。本地复跑的证据见 [复现记录](reproduction_log.md)。

## 法律自动形式化

| 一手材料 | 阅读结论 | 对 BookLean 的影响 |
| --- | --- | --- |
| [Lean proof to search for US tax loopholes](https://lexifina.com/blog/searching-the-tax-code-for-loopholes) | 用有起始状态、可行动作和评分函数的广度优先搜索复现已知退休账户组合。证明另行覆盖模型内任意长度的动作列表。作者明确列出按次和年末计算比例规则的差异。 | 用已知答案校准搜索，分别记录搜索域、见证复算和定理覆盖，复核时保留建模近似。 |
| [Formalizing the US tax code](https://lexifina.com/blog/formalizing-the-us-tax-code) | 法条结构检查与家庭级计算模型是两个层次。上游比较 5,000 个家庭样本，和独立计算器的分歧也暴露了自己模型的错误。文中至少一个候选经过第二位审查者手算。 | 允许异议推翻初始编码，定位数据、模型、外部基准各自可能出错的位置。 |
| [Auditing the IRS and four other national tax systems with Lean](https://lexifina.com/blog/auditing-the-irs-and-four-other-national-tax-systems-with-lean) | 共用输入输出约定允许五国模型与各自官方数据比较。作者报告 268 个已知项目中重现 192 项，且五个模型各至少检出一处需更正之处。 | 用正反控制和统一口径评价搜索。共同接口必须能表达领域特有条件与未覆盖特征。 |
| [Detecting over 1000 novel tax loopholes using formal methods](https://lexifina.com/blog/detecting-novel-tax-loopholes-using-formal-methods) | 工作流把搜索提案、Lean 复算与回读当年法条串联，并按误报与漏报修订模型和搜索。作者报告 1,501 个通过法条核对的候选，其中 1,087 个标作 novel。 | 复核结论、依据版本和重新检索结果都应留档。该上游报告的运行规模和发现数量没有作为 BookLean 的实测指标。 |
| [The auto-formalization of mathematics versus law](https://lexifina.com/blog/auto-formalisation-of-law) | 法律形式化的主要困难是定量评估解释忠实度。术语、背景和可接受语义需要领域阅读。 | 证明证据与原文复核需要独立的字段和分母。 |
| [US Tax Code Formalization in Lean 4](https://github.com/kavanaghpatrick/us-tax-code-lean/tree/c666da3ccd0ce0e6c00cb0a3dc77f9984066f3d1) | 逐节文件、成批投递、进度记录和构建扫描有可移植的工程价值。关键词和正则查找只提供候选。 | 保留进度和局部验证。由可求解的同域合取及证书承担形式冲突结论。 |

## 论证解释、理论库与忠实度

**Computational Hermeneutics: Using Automated Reasoning for the Logical Analysis of Natural-Language Arguments**，David Fuenmayor。§2.1–2.2 描述从暂定形式到模型查找、隐含前提外显、反向表达和反思平衡的迭代。非经典逻辑可通过高阶逻辑语义嵌入实现。BookLean 将补入前提作为有独立语义、可回读的候选并保留修改前后的版本。[论文全文](https://christoph-benzmueller.de/papers/R68.pdf)

**A Computational-Hermeneutic Approach for Conceptual Explicitation**，David Fuenmayor 与 Christoph Benzmüller，2019。§3.4–4.3 分别评价单条论证的形式重建和其对其他论证的支持或反驳作用。§4.2 的 Isabelle/HOL 示例用不同前提集和嵌入逻辑迭代重建 Lowe 的论证。BookLean 据此记录解释选择、论证关系和命题的概念角色，另设冻结轮次，保留初始论证在各解释下的失败结果。[arXiv v2 全文](https://arxiv.org/html/1906.06582)

**Position: Theory-Level Autoformalization, From Isolated Statements to Unified Formal Knowledge Bases**，Marcus J. Min 等，ICML 2026。§4 讨论等价检查、层级分解和抽象学习，也涵盖领域专用语言和非文本输入。§5 提议有可靠等价检查的理论级基准、通用代理和公共中间表示。BookLean 的 Claim／Concept 统一库与该路线一致。本次把关系网、条件和来源定位纳入中间表示，使用编译结果检验既定解释中的陈述。[PMLR 论文及 PDF](https://proceedings.mlr.press/v306/min26h.html)

**Beyond Compilation: Evaluating Faithful Natural-Language-to-Lean Statement Formalization**，Ke Zhang 等，arXiv v4。§2–5 把编译、跨模型语义评分及人工审查分开。在 227 条大学数学陈述上，有工具的 GPT-5.2 代理编译率为 87.2%，双评审接受率为 57.7%。研究还发现拒绝可以来自评审错误，尤其在后发布的模型上。BookLean 分别报告编译、逆译复核和专家评审状态，并保留评审分歧。该文数值限于作者自己的任务和判据。[arXiv v4 全文](https://arxiv.org/html/2606.31002v4)

**LeanFaith** 的目标是基于可信参考或自然语言评估陈述忠实性，项目文档明确用比真值层逻辑等价更严格的目标，并有确定性扰动设计。BookLean 借鉴量词、条件和术语替换作为控制实验的思路。该工具训练、私有数据和评审输出未在本机复现。[项目及方法计划](https://github.com/epfl-lara/LeanFaith)

## 实施规范

- Mathlib 提供数学与战术基础。应将依赖和 Lean 版本成套固定，按需导入并缓存，统计时分别呈现 Lean 核心可运行范围和 Mathlib 扩展覆盖范围。[Mathlib4](https://github.com/leanprover-community/mathlib4)
- Agent Skills 要求与目录名一致的 `name` 与简洁的 `description`。执行入口留在 `SKILL.md`，其余工作流通过相对路径按需加载。[Agent Skills Specification](https://agentskills.io/specification)
- Lean 的验证指南要求区分命题语言和证明有效性。初步检查包括构建、逐定理公理追踪和从构建产物重放。对未审查或可能有害的证明，指南进一步要求可信挑战陈述、沙箱和独立内核比较。本次复现的上游模块经过源代码阅读并在固定版本构建。[Validating a Lean Proof](https://lean-lang.org/doc/reference/latest/ValidatingProofs/)
