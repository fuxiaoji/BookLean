# 方法渊源与设计取舍

## 三张图

Lean Blueprint 的 `uses` 关系用于叙述文档的依赖规划，`lean` 链接把叙述指到正式声明。借用其双向定位思路。书本章、登记命题和论证超边由原文锚点和记录支持，形成 G_source。Lean 依赖图不从叙述的先后顺序推断。 [Lean Blueprint](https://github.com/PatrickMassot/leanblueprint)

LeanDojo 的 ExtractData 区分目标状态、tactic 的源码范围和引用定位。在本项目固定的 Lean 4.29.0 版本，用环境中声明类型的常量生成 G_statement，用已解析证明值的常量生成 G_proof。两个传递闭包分别遍历类型和证明值。标准 `collectAxioms` 另列逻辑公理闭包。Trace 复跑 Lean 前端并读取 InfoTree 提供的前后目标与本地上下文。原证书源码以既有收据的 SHA-256 核对，源码位置只负责显示和关联。自动 tactic 的内部搜索步骤不属于可观测的 tactic 轨迹。 [LeanDojo](https://leandojo.org/leandojo.html) · [抽取实现](https://github.com/lean-dojo/LeanDojo/blob/main/src/lean_dojo/data_extraction/ExtractData.lean) · [Lean 公理文档](https://lean-lang.org/doc/reference/latest/Axioms/)

AIF 区分信息与推理方案节点，适合表达合取前提、反驳和例外。Toulmin 区分数据、论证依据及适用限定，给登记字段提供了映射。Dung 的攻击图提供不同层面的可接受性研究范式，本轮保留攻击与依赖的不同含义。Stab 和 Gurevych 对成分抽取与关系识别的区分说明，为每句生成形式化无法替代论证图标注。 [AIF](https://doi.org/10.1017/S0269888906001044) · [Toulmin](https://assets.cambridge.org/97805218/27485/excerpt/9780521827485_excerpt.pdf) · [Dung](https://www.sciencedirect.com/science/article/pii/000437029400041X) · [Stab & Gurevych](https://aclanthology.org/J17-3005/)

## 不一致、修复与证明边界

Hunter 和 Konieczny 给出按最小冲突构造合作博弈的 Shapley 归因。Grant 和 Hunter 把保留的相容信息和冲突信息都纳入评价。Thimm 和 Wallner 对计算复杂性分层，促使 Atlas 明确小域、预算和下界。TweetyProject 提供了不一致测量工作台和 Java 库，可作为独立对照对象。首轮用 Python、Z3 及有限域 Lean 重放实现，暂未运行 Tweety 交叉复验。 [Hunter & Konieczny](https://www.cril.fr/~konieczny/papers/kr08a.pdf) · [Grant & Hunter](https://ijcai.org/proceedings/2011/438) · [Thimm & Wallner](https://doi.org/10.1016/j.artint.2019.07.001) · [TweetyProject](https://tweetyproject.org/)

MARCO 体现了最小冲突与极大相容集合的对偶性。Atlas 使用作用域内的超集／子集封锁搜索。等权修复是保留最多软约束的优化，带权版本可按加权 MaxSAT 的目标理解。实现采用 SMT 兼容性查询加完整枚举和击中集界。AGM 对逻辑封闭信念集提出收缩与修订公设，本项目只给出索引有限模型的删减修复和见证，不直接赋予这些修复 AGM 意义。 [MARCO](https://doi.org/10.1007/S10601-015-9183-0) · [AGM](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/on-the-logic-of-theory-change-partial-meet-contraction-and-revision-functions/7ED837BAD5FB6D9A7C77906D73527F9C)

Cook–Reckhow 研究固定系统下证明长度的比较。Atlas 展示的 tactic、证明项依赖、结构可达性分别依赖不同建模决策，不能从这些序量直接推出著作严谨程度。可满足且反推目标失败的模型可以证实某个假设在给定前提中的独立性。可靠表述自动形式化的评测与 theory-level autoformalization 都把语义对应和相互依赖列为主要难题，因此 V2 先冻结待检论证并把原文有效率与有限模型命中率分开。 [Cook & Reckhow](https://doi.org/10.2307/2273702) · [EMNLP 评测](https://aclanthology.org/2025.emnlp-main.907/) · [Theory-Level Autoformalization](https://arxiv.org/abs/2607.13292)

## 界面与归属

Cytoscape.js 3.33.1 以带 MIT 许可证的固定静态资源提供交互布局与 PNG 输出。SVG 是同一图结构和节点坐标的独立矢量投影。阅读界面用浅蓝图区表示导航层，用墨蓝与灰蓝区分结构层级，用深绿与暗红区分核验和否决。原文、形式证明和审核属于同一节点的不同检查入口。BookLean 自行定义的归一化、跨章距离、复核门控及层间映射已经在指标说明中标记。 [Cytoscape.js](https://js.cytoscape.org/) · [指标说明](metrics.md)
