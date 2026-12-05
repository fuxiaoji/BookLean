# Principles of Microeconomics 3e · BookLean 审计

David Shapiro; Daniel MacDonald; Steven A. Greenlaw · OpenStax Third Edition, published 2022-12-14; HTML REX content d5cadb4, archive 20260604.144757, revised 2026-07-09

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'ancillary_pages_read': 143, 'basis': '章节介绍＋全部编号节逐页读取 HTML 正文文本块为广扫分母；摘要和图注表格另计；不声称图形细节经 OCR 或对全部段落完成人工语义验证。核心命题有单独证据定位。', 'body_characters': 1138266, 'body_sections_read': 96, 'body_sections_total': 96, 'indexed_figures': 201, 'indexed_tables': 174, 'read_chapters': 20, 'scanned_fraction': 1.0, 'total_chapters': 20} |
| claims | 54 |
| concepts | 28 |
| claim_types | {'definition': 19, 'tendency': 2, 'conditional': 16, 'identity': 7, 'universal': 3, 'existential': 4, 'empirical': 1, 'causal': 2} |
| eligible_claims | 43 |
| attempted_claims | 18 |
| compiled_claims | 18 |
| source_reviewed_claims | 11 |
| verified_queries | 31 |
| query_statuses | {'COMPATIBLE': 4, 'COUNTERMODEL': 23, 'UNKNOWN': 3, 'PROVED': 4} |
| query_count | 34 |
| enumerated_queries | 34 |
| solver_calls | 199 |
| solver_seconds | 0.382 |
| lean_seconds | 2.532 |
| potential_issue_clusters | 10 |
| lean_issue_clusters | 10 |
| reviewed_issue_clusters | 4 |
| known_disputes | 3 |
| novelty_candidates | 0 |
| formalization_errors | 2 |
| unresolved | 17 |
| verified_inference_clusters | 0 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E3': 4, 'E2': 19, 'E0': 7} |

## 独立原文复核通过的发现

### q_23c990ddd24c48a3 · 首件边际成本等于首件总成本需要零产量成本为零

F3 / E3 / COUNTERMODEL · first-unit-cost

- MICRO.7_3.01 · §7.3，平均成本、边际成本定义和组件表〔HTML #eip-343〕 · 相邻产量之间的边际成本等于总成本增量与产量增量之比。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)
- MICRO.7_3.02 · §7.3，widgets 成本表后的首件成本陈述〔HTML #eip-270〕 · 该段写道首个单位边际成本总是等于总成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)
- MICRO.7_3.03 · §7.3，Fixed and Variable Costs 与 The Clip Joint 表〔HTML #fs-idm30866864〕 · 短期总成本等于固定成本与可变成本之和。固定成本不会因产量为零而必然消失。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)

- premise｜`c1 >= c0`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- premise｜`c1 == c0 + variable_cost`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`c1 - c0 == c1`｜把“always”扩展到正固定成本的所有企业。。 建模假设 首个单位是从产量0到1。 省略 有限整数成本表不表达跨期沉没性。

有限域见证 `{'c0': 1, 'c1': 1, 'variable_cost': 0}`。

OpenStax 3e §7.3 教材先定义 MC=ΔTC/ΔQ，widgets 表 7.8 后给出首件 MC 始终等于总成本，同节图 7.7 则明确零产量可保留固定成本。Lean 的见证 C(0)=C(1)=1、首件可变增量为 0，因而首件 MC=0 而总成本为 1。若另要求边际成本为正，C(0)=1、C(1)=2 给出同样的差别。按例题只计工资或以 C(0)=0 作局部归一化时表 7.8 可以成立，范围问题出在推广到各类短期总成本；不涉及对该 widgets 数表的否定。

Lean 定理 `q_23c990ddd24c48a3`。 [证书](certificates/BookLeanCertificates.lean)

### q_78ef554597d6875b · 始终为负的需求价格弹性陈述需排除零弹性

F5 / E3 / COUNTERMODEL · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_1.02 · §5.1，The Midpoint Method〔HTML #fs-idm24209232〕 · 用两个观测点的中点作为百分比变化的基数，互换起点和终点不会改变弹性数值。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_2.01 · §5.2，极端弹性开头及图5.5 · 需求量在不同价格下固定时，教材定义该垂直需求曲线的价格弹性为零。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-2-polar-cases-of-elasticity-and-constant-elasticity)

- premise｜`p2 > p1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- premise｜`q2 == q1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`(q2 - q1) * (p2 - p1) < 0`｜把“always”读成包含水平和垂直极端的普遍量词。。 建模假设 两价格不同且分母有效。 省略 方向以百分比差值符号编码。

有限域见证 `{'p1': 1, 'p2': 2, 'q1': 1, 'q2': 1}`。

OpenStax 3e §5.1 在分类前用价格与数量反向变动说明有符号需求弹性始终为负，§5.2 图 5.5 明示垂直需求曲线和零弹性。Lean 见证用正价格 (1,2) 及同一正需求量 (1,1)；正的价格与数量中点、非零价格差保证按中点法的有符号弹性为 0。绝对值记号不改变这一点。若 §5.1 限于严格向下需求，前后两节相容，问题仅是文字缺少限定。

Lean 定理 `q_78ef554597d6875b`。 [证书](certificates/BookLeanCertificates.lean)

### q_7ad4fb9578d78e49 · 严格需求反应下有效价格上限导致超额需求

F5 / E3 / PROVED · binding-price-ceiling

- MICRO.3_1.03 · §3.1，Equilibrium—Where Demand and Supply Intersect · 局部市场的均衡价格是供给量和需求量相等的价格，其对应数量为均衡数量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-1-demand-supply-and-equilibrium-in-markets-for-goods-and-services)
- MICRO.3_2.01 · §3.2, The Ceteris Paribus Assumption〔HTML #fs-idm144923824〕 · 改变同一曲线中标示的价格产生沿曲线的数量变化；收入等其他决定因素变化可使整条曲线移动。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-2-shifts-in-demand-and-supply-for-goods-and-services)
- MICRO.3_4.01 · §3.4，Price Ceilings、图3.21〔HTML #fs-idm61612032〕 · 有效价格上限低于出清价格时，在教材需求向下与供给向上的模型中，需求量大于供给量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-4-price-ceilings-and-price-floors)

- premise｜`d0 == s0`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- premise｜`implies(ceiling < eq,d1 > d0 and s1 <= s0)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(ceiling < eq,d1 > s1)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

OpenStax 3e §3.1 定义出清点，§3.2 比较给定曲线上价格变动，§3.4 图 3.21 在需求发生变动后比较新的两条给定曲线。Lean 逆译为在均衡价供需相等时，若上限严格低于均衡价并在上限处需求严格较高、供给不高于均衡量，则有需求严格超过供给。严格变化在前提中可见，若供需在两价均平坦则严格结论不自动成立。其非价格配给、图示后续质量变化及政策福利需要另行建模。这是已知结论的适用条件控制。

Lean 定理 `q_7ad4fb9578d78e49`。 [证书](certificates/BookLeanCertificates.lean)

### q_cd9455b30ae135ad · 统一降价且已有正销量时新增收入低于新价格

F5 / E3 / PROVED · monopoly-marginal-revenue

- MICRO.9_2.01 · §9.2，Demand Curves Perceived by a Perfectly Competitive Firm and by a Monopoly〔HTML #fs-idm34638752〕 · 完全竞争个体接受水平的感知需求曲线，而单一供给者面对市场需求，典型情况下随产量改变价格。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/9-2-how-a-profit-maximizing-monopoly-chooses-output-and-price)
- MICRO.9_2.02 · §9.2，HealthPill，图9.5及边际收益计算段〔HTML #fs-idp217228672〕 · 单一定价者必须考虑增售一单位会降低原有销量上的收入，因此其边际收入与价格可能不同。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/9-2-how-a-profit-maximizing-monopoly-chooses-output-and-price)

- premise｜`price_next < price_first`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`price_next * (quantity + 1) - price_first * quantity < price_next`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

OpenStax 3e §9.2 的 HealthPill 例先分辨价格接受者与面对向下需求的垄断者，讨论降价增销时已有销量亦使用新价格。Lean 逆译为旧销量 q>0 且新单价 p₂<p₁、从 q 增至 q+1 时，统一定价给出新增收入 p₂(q+1)−p₁q<p₂。按不同购买人或既有合同保留原价、旧销量为零、或新旧单价相同均超出严格比较范围。它是已知算例机制的边界校验。

Lean 定理 `q_cd9455b30ae135ad`。 [证书](certificates/BookLeanCertificates.lean)

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_a6869906b88ed0bc · 前提与结论之间存在有限域反例

F8 / E2 / COUNTERMODEL · integer-consumption

- MICRO.2_1.01 · §2.1，Alphonso 预算约束与图2.2 · 可负担的组合总支出不超过预算。全额支出的边界斜率由相对价格决定。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/2-1-how-individuals-make-choices-based-on-their-budget-constraint)
- MICRO.6_1.02 · §6.1，José 效用表及边际效用递减段〔HTML #fs-idm111185456〕 · 在该商品效用递减例中，每增加一单位得到的新增效用下降。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices)
- MICRO.6_1.03 · §6.1，Finding the Utility-Maximizing Choice，表6.4、一般规则〔HTML #fs-idp25912608〕 · 该段把效用最优点表述为两商品边际效用之比等于价格之比。José 例含离散交换，碰巧在其最优点满足边际比等式。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices)

- premise｜`implies(chosen_a,u_a >= u_b) and implies(not chosen_a,u_b >= u_a)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- premise｜`u_a > u_a2 and u_b > u_b2`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(chosen_a,u_a2 == u_b) and implies(not chosen_a,u_b2 == u_a)`｜把教材等式当作任意可负担离散选择的必要条件。。 建模假设 正价格与整数单位；单个消费者在有限预算内效用最大。 省略 不引入未定义的无限小交易。

有限域见证 `{'chosen_a': False, 'u_a': 2, 'u_a2': 1, 'u_b': 2, 'u_b2': 1}`。

§6.1 表 6.5 及下一段明确比较两种商品各自最后一件已经购买的边际效用，并在 Work It Out 中区分不可分交易。当前冻结见证预算只能购一件，且检测的是已购商品的下一件与未购商品第一件，另一个商品的最后已购单位根本不存在。这能检验一个额外的角点边际比较设定，不能作为教材该等式的直接反例。独立补充证书另取两种商品均购、2:1 价格和预算耗尽的例子。

Lean 定理 `q_a6869906b88ed0bc`。 [证书](certificates/BookLeanCertificates.lean)

### q_194fefca3f6dbfa1 · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_1.02 · §5.1，The Midpoint Method〔HTML #fs-idm24209232〕 · 用两个观测点的中点作为百分比变化的基数，互换起点和终点不会改变弹性数值。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)

- premise｜`p2 > p1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(q2 < q1, (q2 - q1) * (p2 - p1) < 0)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

Lean 定理 `q_194fefca3f6dbfa1`。 [证书](certificates/BookLeanCertificates.lean)

### q_2740bf21116a6972 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · integer-consumption

- MICRO.6_1.02 · §6.1，José 效用表及边际效用递减段〔HTML #fs-idm111185456〕 · 在该商品效用递减例中，每增加一单位得到的新增效用下降。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices)
- MICRO.6_1.03 · §6.1，Finding the Utility-Maximizing Choice，表6.4、一般规则〔HTML #fs-idp25912608〕 · 该段把效用最优点表述为两商品边际效用之比等于价格之比。José 例含离散交换，碰巧在其最优点满足边际比等式。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices)

- premise｜`u_a > u_a2 and u_b > u_b2`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(chosen_a,u_a2 == u_b) and implies(not chosen_a,u_b2 == u_a)`｜把教材等式当作任意可负担离散选择的必要条件。。 建模假设 正价格与整数单位；单个消费者在有限预算内效用最大。 省略 不引入未定义的无限小交易。

有限域见证 `{'chosen_a': False, 'u_a': 2, 'u_a2': 1, 'u_b': 2, 'u_b2': 1}`。

Lean 定理 `q_2740bf21116a6972`。 [证书](certificates/BookLeanCertificates.lean)

### q_332d22d039957152 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · welfare-externality

- MICRO.12_1.01 · §12.1，社会成本定义与图12.2〔HTML #fs-idm6243184〕 · 有污染时，社会成本还包括私人生产者未支付的外部成本；边际社会成本可高于边际私人成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution)
- MICRO.8_2.01 · §8.2，边际收入和边际成本讨论〔HTML #ch08mod02_p10〕 · 在固定市场价格下，企业出售的每个新增单位带来的收入等于市场价格。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions)

- premise｜`p == mc`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- assumption｜`external_cost > 0`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`p == mc + external_cost`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'external_cost': 1, 'mc': 1, 'p': 1}`。

Lean 定理 `q_332d22d039957152`。 [证书](certificates/BookLeanCertificates.lean)

### q_3e8380a66de021c1 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · binding-price-ceiling

- MICRO.3_2.01 · §3.2, The Ceteris Paribus Assumption〔HTML #fs-idm144923824〕 · 改变同一曲线中标示的价格产生沿曲线的数量变化；收入等其他决定因素变化可使整条曲线移动。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-2-shifts-in-demand-and-supply-for-goods-and-services)
- MICRO.3_4.01 · §3.4，Price Ceilings、图3.21〔HTML #fs-idm61612032〕 · 有效价格上限低于出清价格时，在教材需求向下与供给向上的模型中，需求量大于供给量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-4-price-ceilings-and-price-floors)

- premise｜`implies(ceiling < eq,d1 > d0 and s1 <= s0)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(ceiling < eq,d1 > s1)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'ceiling': 1, 'd0': 1, 'd1': 2, 'eq': 2, 's0': 2, 's1': 2}`。

Lean 定理 `q_3e8380a66de021c1`。 [证书](certificates/BookLeanCertificates.lean)

### q_50e5c3baca62aeae · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_1.02 · §5.1，The Midpoint Method〔HTML #fs-idm24209232〕 · 用两个观测点的中点作为百分比变化的基数，互换起点和终点不会改变弹性数值。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)

- premise｜`p2 > p1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`(q2 - q1) * (p2 - p1) < 0`｜把“always”读成包含水平和垂直极端的普遍量词。。 建模假设 两价格不同且分母有效。 省略 方向以百分比差值符号编码。

有限域见证 `{'p1': 1, 'p2': 2, 'q1': 1, 'q2': 1}`。

Lean 定理 `q_50e5c3baca62aeae`。 [证书](certificates/BookLeanCertificates.lean)

### q_5263bc70968539f0 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · first-unit-cost

- MICRO.7_3.02 · §7.3，widgets 成本表后的首件成本陈述〔HTML #eip-270〕 · 该段写道首个单位边际成本总是等于总成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)
- MICRO.7_3.03 · §7.3，Fixed and Variable Costs 与 The Clip Joint 表〔HTML #fs-idm30866864〕 · 短期总成本等于固定成本与可变成本之和。固定成本不会因产量为零而必然消失。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)

- premise｜`c1 == c0 + variable_cost`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`c1 - c0 == c1`｜把“always”扩展到正固定成本的所有企业。。 建模假设 首个单位是从产量0到1。 省略 有限整数成本表不表达跨期沉没性。

有限域见证 `{'c0': 1, 'c1': 1, 'variable_cost': 0}`。

Lean 定理 `q_5263bc70968539f0`。 [证书](certificates/BookLeanCertificates.lean)

### q_7c68cdf11df156e5 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · welfare-externality

- MICRO.12_1.01 · §12.1，社会成本定义与图12.2〔HTML #fs-idm6243184〕 · 有污染时，社会成本还包括私人生产者未支付的外部成本；边际社会成本可高于边际私人成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution)
- MICRO.8_2.01 · §8.2，边际收入和边际成本讨论〔HTML #ch08mod02_p10〕 · 在固定市场价格下，企业出售的每个新增单位带来的收入等于市场价格。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions)

- premise｜`p == mc`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`p == mc + external_cost`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'external_cost': 1, 'mc': 1, 'p': 1}`。

Lean 定理 `q_7c68cdf11df156e5`。 [证书](certificates/BookLeanCertificates.lean)

### q_fe2213e049162391 · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · welfare-externality

- MICRO.8_2.01 · §8.2，边际收入和边际成本讨论〔HTML #ch08mod02_p10〕 · 在固定市场价格下，企业出售的每个新增单位带来的收入等于市场价格。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions)
- MICRO.8_4.01 · §8.4，配置效率与外部问题的范围说明〔HTML #ch08mod04_p09〕 · 给定教材基准条件，竞争的价格等于企业边际成本用作配置效率基准；原节明确把污染等因素排除。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-4-efficiency-in-perfectly-competitive-markets)

- premise｜`p == mc`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(external_cost == 0,p == mc + external_cost)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

Lean 定理 `q_fe2213e049162391`。 [证书](certificates/BookLeanCertificates.lean)

### q_263684bdae8921f0 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · welfare-externality

- MICRO.8_4.01 · §8.4，配置效率与外部问题的范围说明〔HTML #ch08mod04_p09〕 · 给定教材基准条件，竞争的价格等于企业边际成本用作配置效率基准；原节明确把污染等因素排除。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-4-efficiency-in-perfectly-competitive-markets)

- target｜`implies(external_cost == 0,p == mc + external_cost)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'external_cost': 0, 'mc': 1, 'p': 2}`。

Lean 定理 `q_263684bdae8921f0`。 [证书](certificates/BookLeanCertificates.lean)

### q_3ba0dd765219b1f7 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · absolute-vs-comparative

- MICRO.19_1.01 · §19.1，Comparative Advantage〔HTML #fs-idp36463776〕 · 比较优势用机会成本衡量；绝对优势用给定资源产出的生产率衡量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/19-1-absolute-and-comparative-advantage)

- target｜`a*d < c*b and b*c < d*a`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'a': 1, 'b': 1, 'c': 1, 'd': 1}`。

Lean 定理 `q_3ba0dd765219b1f7`。 [证书](certificates/BookLeanCertificates.lean)

### q_65f4579ab2f0fde1 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · binding-price-ceiling

- MICRO.3_4.01 · §3.4，Price Ceilings、图3.21〔HTML #fs-idm61612032〕 · 有效价格上限低于出清价格时，在教材需求向下与供给向上的模型中，需求量大于供给量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-4-price-ceilings-and-price-floors)

- target｜`implies(ceiling < eq,d1 > s1)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'ceiling': 1, 'd1': 1, 'eq': 2, 's1': 1}`。

Lean 定理 `q_65f4579ab2f0fde1`。 [证书](certificates/BookLeanCertificates.lean)

### q_69f126bdf320b994 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)

- target｜`(q2 - q1) * (p2 - p1) < 0`｜把“always”读成包含水平和垂直极端的普遍量词。。 建模假设 两价格不同且分母有效。 省略 方向以百分比差值符号编码。

有限域见证 `{'p1': 1, 'p2': 2, 'q1': 1, 'q2': 1}`。

Lean 定理 `q_69f126bdf320b994`。 [证书](certificates/BookLeanCertificates.lean)

### q_7ef7e59f3ca4cafa · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · monopoly-marginal-revenue

- MICRO.9_2.02 · §9.2，HealthPill，图9.5及边际收益计算段〔HTML #fs-idp217228672〕 · 单一定价者必须考虑增售一单位会降低原有销量上的收入，因此其边际收入与价格可能不同。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/9-2-how-a-profit-maximizing-monopoly-chooses-output-and-price)

- target｜`price_next * (quantity + 1) - price_first * quantity < price_next`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'price_first': 1, 'price_next': 1, 'quantity': 1}`。

Lean 定理 `q_7ef7e59f3ca4cafa`。 [证书](certificates/BookLeanCertificates.lean)

### q_a88cce37139bc2ad · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · welfare-externality

- MICRO.12_1.01 · §12.1，社会成本定义与图12.2〔HTML #fs-idm6243184〕 · 有污染时，社会成本还包括私人生产者未支付的外部成本；边际社会成本可高于边际私人成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution)

- target｜`p == mc + external_cost`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'external_cost': 0, 'mc': 1, 'p': 2}`。

Lean 定理 `q_a88cce37139bc2ad`。 [证书](certificates/BookLeanCertificates.lean)

### q_ae384af9c01547e0 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · first-unit-cost

- MICRO.7_3.02 · §7.3，widgets 成本表后的首件成本陈述〔HTML #eip-270〕 · 该段写道首个单位边际成本总是等于总成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run)

- target｜`c1 - c0 == c1`｜把“always”扩展到正固定成本的所有企业。。 建模假设 首个单位是从产量0到1。 省略 有限整数成本表不表达跨期沉没性。

有限域见证 `{'c0': 1, 'c1': 0}`。

Lean 定理 `q_ae384af9c01547e0`。 [证书](certificates/BookLeanCertificates.lean)

### q_c1c80e08679f92c4 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)

- target｜`implies(q2 < q1, (q2 - q1) * (p2 - p1) < 0)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'p1': 2, 'p2': 2, 'q1': 2, 'q2': 1}`。

Lean 定理 `q_c1c80e08679f92c4`。 [证书](certificates/BookLeanCertificates.lean)

### q_e689a205f79ffd57 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · integer-consumption

- MICRO.6_1.03 · §6.1，Finding the Utility-Maximizing Choice，表6.4、一般规则〔HTML #fs-idp25912608〕 · 该段把效用最优点表述为两商品边际效用之比等于价格之比。José 例含离散交换，碰巧在其最优点满足边际比等式。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices)

- target｜`implies(chosen_a,u_a2 == u_b) and implies(not chosen_a,u_b2 == u_a)`｜把教材等式当作任意可负担离散选择的必要条件。。 建模假设 正价格与整数单位；单个消费者在有限预算内效用最大。 省略 不引入未定义的无限小交易。

有限域见证 `{'chosen_a': False, 'u_a': 1, 'u_a2': 1, 'u_b': 1, 'u_b2': 2}`。

Lean 定理 `q_e689a205f79ffd57`。 [证书](certificates/BookLeanCertificates.lean)

### q_f7dc9b5e5456ee90 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · absolute-vs-comparative

- MICRO.19_1.01 · §19.1，Comparative Advantage〔HTML #fs-idp36463776〕 · 比较优势用机会成本衡量；绝对优势用给定资源产出的生产率衡量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/19-1-absolute-and-comparative-advantage)

- premise｜`a < c and b < d`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`a*d < c*b and b*c < d*a`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

有限域见证 `{'a': 1, 'b': 1, 'c': 2, 'd': 2}`。

Lean 的平比例见证对绝对优势和比较优势的区分是正确的，但机会成本恰好相同，不能作有严格比较优势和贸易收益的教材例子的认证。此规则已在 §19.1 直接解释，单独入统计易与校准混淆。

Lean 定理 `q_f7dc9b5e5456ee90`。 [证书](certificates/BookLeanCertificates.lean)

### q_68170093f02d3ac1 · 蕴含的证书或前提相容性待核

F8 / E0 / UNKNOWN · welfare-externality

- MICRO.12_1.01 · §12.1，社会成本定义与图12.2〔HTML #fs-idm6243184〕 · 有污染时，社会成本还包括私人生产者未支付的外部成本；边际社会成本可高于边际私人成本。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution)
- MICRO.8_2.01 · §8.2，边际收入和边际成本讨论〔HTML #ch08mod02_p10〕 · 在固定市场价格下，企业出售的每个新增单位带来的收入等于市场价格。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions)
- MICRO.8_4.01 · §8.4，配置效率与外部问题的范围说明〔HTML #ch08mod04_p09〕 · 给定教材基准条件，竞争的价格等于企业边际成本用作配置效率基准；原节明确把污染等因素排除。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/8-4-efficiency-in-perfectly-competitive-markets)

- premise｜`p == mc`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- assumption｜`external_cost > 0`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(external_cost == 0,p == mc + external_cost)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

Lean 的假设强制外部边际成本严格为正，而结论是外部成本为零时价格等于社会边际成本。结论的零成本前件在每个允许状态均为假，联合前提 SAT 无法消除这种嵌套的空洞蕴含。§8.4 原文已排除污染等其他因素，§12.1 把外部损害另计。该证书没有检验有污染时 P=私人 MC 是否推出社会最优。

### q_7feb6caea512bd4a · 蕴含的证书或前提相容性待核

F10 / E0 / UNKNOWN · elasticity-sign

- MICRO.5_1.01 · §5.1，分类定义表之前〔HTML #fs-idp21961264〕 · 教材解释符号时写出需求价格弹性始终为负。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_1.02 · §5.1，The Midpoint Method〔HTML #fs-idm24209232〕 · 用两个观测点的中点作为百分比变化的基数，互换起点和终点不会改变弹性数值。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply)
- MICRO.5_2.01 · §5.2，极端弹性开头及图5.5 · 需求量在不同价格下固定时，教材定义该垂直需求曲线的价格弹性为零。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/5-2-polar-cases-of-elasticity-and-constant-elasticity)

- premise｜`p2 > p1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- premise｜`q2 == q1`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。
- target｜`implies(q2 < q1, (q2 - q1) * (p2 - p1) < 0)`｜按选定市场、比较条件和时间尺度转述。。 建模假设 见模型域。 省略 保留原比较方向及边界；形式投影的附加条件另列。。

### emp_04b365a6f6f0 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 同一供给曲线；通常成立

- MICRO.3_1.02 · §3.1, Supply of Goods and Services〔HTML #fs-idp102318432〕 · 其他相关因素不变时，较高售价通常伴随较高供给量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-1-demand-supply-and-equilibrium-in-markets-for-goods-and-services)


### emp_0e0856978161 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 计划资格规则及实际就业反应

- MICRO.15_2.01 · §15.2 The Poverty Trap · 劳动收入增加但转移支付相应下降时，可支配所得的增量受到削弱，可能影响工作激励。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/15-2-the-poverty-trap)


### emp_1d4e882059c3 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 质量不可直接观测、没有足以改变估计的可靠信号

- MICRO.16_1.01 · §16.1，Lemons 讨论 · 卖方比买方更了解质量时，买方可能出价较低，导致高品质卖方减少交易。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/16-1-the-problem-of-imperfect-information-and-asymmetric-information)


### emp_9b56f2029a34 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 情境、受试者和经验研究

- MICRO.6_3.01 · §6.3，Behavioral Economics，损失和框架案例〔HTML #eip-31〕 · 从相同结果的不同心理框架出发，人们可能有不同决定；教材以损失敏感和心理核算为例。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/6-3-behavioral-economics-an-alternative-framework-for-consumer-choice)


### emp_e8b5a6dfc3a9 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 同一需求曲线；通常成立

- MICRO.3_1.01 · §3.1, Demand for Goods and Services〔HTML #fs-idp162371840〕 · 其他相关因素不变时，多数商品价格提高会降低需求量。。[原文](https://openstax.org/books/principles-microeconomics-3e/pages/3-1-demand-supply-and-equilibrium-in-markets-for-goods-and-services)


