# 《资本论》第一、二、三卷 · BookLean 审计

Karl Marx · MIA HTML snapshots. Vol. I Moore–Aveling English edition (1887, with marked German fourth-edition changes), Progress Publishers. Vol. II revised German second edition (1893), Progress Publishers Moscow 1956 English edition. Vol. III English text sourced to Institute of Marxism-Leninism 1959, International Publishers NY per MIA; edited by Engels, first published 1894.

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'basis': '106/106 目标目录章/篇的 HTML 已获取并建立 DOM 文本索引；33 章/篇至少一处正文进行了语义登记。部分 HTML 图片公式、排版及版本异本仅保留定位，覆盖率为章节索引比例。', 'read_chapters': 33, 'scanned_fraction': 1.0, 'total_chapters': 106} |
| claims | 48 |
| concepts | 24 |
| claim_types | {'definition': 11, 'conditional': 21, 'tendency': 3, 'existential': 1, 'identity': 9, 'causal': 2, 'empirical': 1} |
| eligible_claims | 29 |
| attempted_claims | 18 |
| compiled_claims | 18 |
| source_reviewed_claims | 10 |
| verified_queries | 52 |
| query_statuses | {'COUNTERMODEL': 36, 'COMPATIBLE': 9, 'PROVED': 6, 'UNKNOWN': 5, 'INCONSISTENT': 1} |
| query_count | 57 |
| enumerated_queries | 57 |
| solver_calls | 419 |
| solver_seconds | 0.634 |
| lean_seconds | 9.519 |
| potential_issue_clusters | 11 |
| lean_issue_clusters | 11 |
| reviewed_issue_clusters | 0 |
| known_disputes | 1 |
| novelty_candidates | 0 |
| formalization_errors | 2 |
| unresolved | 18 |
| verified_inference_clusters | 4 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E3': 4, 'E2': 24, 'E0': 8} |

## 独立原文复核通过的发现

### q_a24519cb2d2cb2b3 · 同工作日比较中必要劳动缩短会增加剩余劳动

F7 / E3 / PROVED · Relative surplus effort comparison

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V1.C12.01 · V1 Ch12, BookLean DOM blocks 0008–0011, anchors 2a to 3a · 延长工作日增加绝对剩余价值；在工作日给定时缩短必要劳动增加相对剩余部分。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)
- CAP.V1.C12.02 · V1 Ch12, BookLean DOM blocks 0011–0017 · 一般相对剩余价值机制通过降低必要生活资料价值及关联投入价值缩短必要劳动。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)
- CAP.V1.C17.01 · V1 Ch17, BookLean DOM blocks 0008–0016 · 当工作日长度和劳动强度不变时，新创造的总价值量不随同一日实物产量而自动上升。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch17.htm)

- premise｜`necessary1 < necessary0`｜将工资品链条传导完毕后的必要劳动下降固定为对照条件。。 建模假设 工资品篮子与劳动强度保持可比，价值下降传导到必要劳动；整数或布尔量限制在模型 workday 登记的取值域。。 省略 个别资本靠较低个别价值取得额外剩余价值是另一个层次。。
- premise｜`length0 == necessary0 + surplus0 and length1 == necessary1 + surplus1`｜以必要劳动和剩余劳动分解两期工作日。。 建模假设 时间以抽象整数单位计，忽略劳动强度变化；整数或布尔量限制在模型 workday 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- assumption｜`length0 == length1`｜单列工作日相同的比较条件。。 建模假设 两期以同一劳动时间单位和强度换算；整数或布尔量限制在模型 workday 登记的取值域。。 省略 原章另有其他变量组合。。
- target｜`surplus1 > surplus0`｜跟踪相对剩余部分是否增大。。 建模假设 在原义中工作日相同；删去此条件的结果是控制探针；整数或布尔量限制在模型 workday 登记的取值域。。 省略 两种增殖机制可同时出现。。

反向释义：在两期各自满足总工作日等于必要劳动与剩余劳动之和、总工作日长度相同且第二期必要劳动较短时，剩余劳动时间必增长。Lean 的有限域证明同时有前提相容见证。第一卷第12章 0008–0011 明确在工作日给定时缩短必要劳动并相应改变两个工作日部分，第17章的对照还固定劳动强度。固定时长是原文已有的比较条件。有限证书针对时间分解和已实现的必要劳动下降，未证明任何生产率提高自动降低生活资料价值，也未检验工资和价值在现实中的传导。

Lean 定理 `q_a24519cb2d2cb2b3`。 [证书](certificates/BookLeanCertificates.lean)

### q_3f0fdaed81767d68 · 不同周转可消除单轮利润率的严格排序

F7 / E3 / COUNTERMODEL · Different sector turnover with equal surplus per cycle

- CAP.V2.C16.01 · V2 Ch16, BookLean DOM blocks 0010–0018 · 在假定条件下，年剩余价值率为实际每轮率乘周转次数。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch16.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`na < nb and s > 0`｜II卷的年度比例换算，模型中每轮剩余相同而B周转较快。。 建模假设 个别周转处理为整数；周转条件为研究设定；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 实际期间异质时应按各轮聚合。。
- premise｜`s * (cb + v) > s * (ca + v)`｜按单轮率定义构造A的单轮利润率高于B。。 建模假设 两部门预付可变资本相等且为正；分母都正；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。
- target｜`s * na * (cb + v) > s * nb * (ca + v)`｜审计探针：单轮排序是否能迁移到年度利润率。第9章明确暂且撇开不同周转造成的差别。。 建模假设 暂不作部门间利润均等化；使用II卷年化规则与III卷预付总资本口径；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'ca': 0, 'cb': 1, 'na': 1, 'nb': 2, 's': 1, 'v': 1}`。

反向释义：两部类同轮剩余价值均为 1、预付可变资本均为 1、不变资本分别为 0 与 1，先按预付总资本计算单轮率，得 A=1、B=1/2。年度周转分别为 1 和 2 次时，两者年度率均为 1。证书证明严格排序可以消失，这个具体见证达到平局。《资本论》第二卷第16章 0012–0018 按周转次数年化的是剩余价值量及相对预付可变资本的年率。将同一累计分子再除以第三卷第2章的预付总资本构成该审计的跨卷会计投影。第三卷第9章 0003 明确暂不考虑不同周转造成的率差，故该见证与章节边界相符。需要每轮同额、固定预付额、尚未按竞争均等化；无法直接描述现实部门利润。已有定义的跨卷适用边界，由这次有限见证演示。

Lean 定理 `q_3f0fdaed81767d68`。 [证书](certificates/BookLeanCertificates.lean)

### q_48ef87e193ee43d5 · 给定正剩余价值率的两期利润率比较

F7 / E3 / PROVED · Profit trend, two periods with positive advances

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- assumption｜`s1 * v0 == s0 * v1`｜候选独立条件：两期剥削率相同。。 建模假设 同期价值口径；正可变资本；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- target｜`s1 * (c0 + v0) < s0 * (c1 + v1)`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。

反向释义：正可变资本在两期相同、正剩余价值率相同且预付不变资本增加，因此剩余价值额不变，正分母变大，短式利润率下降。三元证明另带前提相容见证。第三卷第13章 0004–0007 的数表和文字明确用固定剥削率的对照；第14章 0003–0008 补充提高剥削强度等反作用，第15章区分利润率、利润量和已实现利润。条件已在作者前提中。结论限于该比较，不外推实际历史时间序列或反作用强度。

Lean 定理 `q_48ef87e193ee43d5`。 [证书](certificates/BookLeanCertificates.lean)

### q_6ddaf8c38a7c2dd9 · 净成本差抵消时保留双总量等式

F7 / E3 / PROVED · Two sectors, annual closed accounts

- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)
- CAP.V3.C09.03 · V3 Ch09, BookLean DOM blocks 0031–0034 · 投入商品本身可以按偏离价值的生产价格买进，因而把成本价格等同于已耗生产资料的价值可能误差。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`p1 + p2 == s1 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。
- assumption｜`delta1 + delta2 == 0`｜成本从基准价值计值改为另一计值时所需的净成本抵消条件。。 建模假设 色散的总成本效应只作为一个会计量，未求解价格系统；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 价值转形的解释争论不能由一项总量恒等式解决。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

反向释义：两个部类总利润与总剩余价值相等，并且两部类成本计值变化之和为零时，把各自成本及利润加总得到的产出合计与原基准价值合计相同。证书有相容前提见证。第三卷第9章 0013–0017 在给定成本计值的抽象下讨论再分配和总量相等，0033 随后明确修正个别成本与投入价值的对应，并承认它们可有偏差。净成本差为零是本有限双部类加总的显式桥接条件。从原文无法直接确认任意投入产出系统满足这个条件，模型没有解共同利润率、数量约束、同时定价或再生产。这是价值转形已知讨论的局部代数校准。

Lean 定理 `q_6ddaf8c38a7c2dd9`。 [证书](certificates/BookLeanCertificates.lean)

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_045397c88598f87e · 附加条件下的非空洞蕴含

F4 / E2 / PROVED · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)
- CAP.V3.C09.03 · V3 Ch09, BookLean DOM blocks 0031–0034 · 投入商品本身可以按偏离价值的生产价格买进，因而把成本价格等同于已耗生产资料的价值可能误差。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`p1 + p2 == s1 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。
- premise｜`c1 >= 0 and c2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- assumption｜`delta1 + delta2 == 0`｜成本从基准价值计值改为另一计值时所需的净成本抵消条件。。 建模假设 色散的总成本效应只作为一个会计量，未求解价格系统；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 价值转形的解释争论不能由一项总量恒等式解决。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

Lean 定理 `q_045397c88598f87e`。 [证书](certificates/BookLeanCertificates.lean)

### q_0f945a0cf15ab1ff · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)
- CAP.V3.C09.03 · V3 Ch09, BookLean DOM blocks 0031–0034 · 投入商品本身可以按偏离价值的生产价格买进，因而把成本价格等同于已耗生产资料的价值可能误差。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`c1 >= 0 and c2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- assumption｜`delta1 + delta2 == 0`｜成本从基准价值计值改为另一计值时所需的净成本抵消条件。。 建模假设 色散的总成本效应只作为一个会计量，未求解价格系统；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 价值转形的解释争论不能由一项总量恒等式解决。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 0, 'p1': 0, 'p2': 0, 's1': 0, 's2': 1}`。

Lean 定理 `q_0f945a0cf15ab1ff`。 [证书](certificates/BookLeanCertificates.lean)

### q_2f7b625b4ac42432 · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · Used capital and capital advanced, accounting period

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- definition｜`reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- definition｜`reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。
- target｜`advanced + variable == consumed + variable`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

Lean 定理 `q_2f7b625b4ac42432`。 [证书](certificates/BookLeanCertificates.lean)

### q_6873e0f402a33090 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Profit trend, two periods with positive advances

- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)
- CAP.V3.C14.01 · V3 Ch14, BookLean DOM blocks 0003–0016 · 剩余价值率升高及不变资本要素便宜等条件可削弱或抵消利润率下降作用。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch14.htm)
- CAP.V3.C15.01 · V3 Ch15, BookLean DOM blocks 0010–0019 · 利润率下降可以与利润量上升并存，因为预付总资本规模也可上升。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch15.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- premise｜`s1 * v0 > s0 * v1`｜将第14章所列提高剥削程度的作用单列为比较方向。。 建模假设 同期价值口径；尚未设定变化幅度；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 不能从倾向推出任何单一实际期间的必然下降。。
- target｜`s1 <= s0`｜研究探针：利润率下降的条件能否单独限制利润量。原文给出可反向变动的机制。。 建模假设 同一模型以同口径剩余价值代表尚未再分配的利润量；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 原文讨论有机构成上升与利润量的其他路径。。

有限域见证 `{'c0': 0, 'c1': 1, 's0': 1, 's1': 2, 'v0': 1, 'v1': 1}`。

Lean 定理 `q_6873e0f402a33090`。 [证书](certificates/BookLeanCertificates.lean)

### q_70927bd71a7f7560 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · Relative surplus effort comparison

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V1.C12.01 · V1 Ch12, BookLean DOM blocks 0008–0011, anchors 2a to 3a · 延长工作日增加绝对剩余价值；在工作日给定时缩短必要劳动增加相对剩余部分。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)
- CAP.V1.C17.01 · V1 Ch17, BookLean DOM blocks 0008–0016 · 当工作日长度和劳动强度不变时，新创造的总价值量不随同一日实物产量而自动上升。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch17.htm)

- premise｜`length0 == necessary0 + surplus0 and length1 == necessary1 + surplus1`｜以必要劳动和剩余劳动分解两期工作日。。 建模假设 时间以抽象整数单位计，忽略劳动强度变化；整数或布尔量限制在模型 workday 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- assumption｜`length0 == length1`｜单列工作日相同的比较条件。。 建模假设 两期以同一劳动时间单位和强度换算；整数或布尔量限制在模型 workday 登记的取值域。。 省略 原章另有其他变量组合。。
- target｜`surplus1 > surplus0`｜跟踪相对剩余部分是否增大。。 建模假设 在原义中工作日相同；删去此条件的结果是控制探针；整数或布尔量限制在模型 workday 登记的取值域。。 省略 两种增殖机制可同时出现。。

有限域见证 `{'length0': 2, 'length1': 2, 'necessary0': 1, 'necessary1': 1, 'surplus0': 1, 'surplus1': 1}`。

Lean 定理 `q_70927bd71a7f7560`。 [证书](certificates/BookLeanCertificates.lean)

### q_8fd1f622d8573233 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V2.C20.02 · V2 Ch20, BookLean DOM blocks 0013–0022 · 每部类年产品价值为耗用不变资本、补偿可变资本与剩余价值之和。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- definition｜`reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- premise｜`advanced > consumed`｜区分留在生产中的固定资本价值和已转移价值。。 建模假设 固定资产当期尚未完全转移；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 和III卷按预付总资本为分母有口径异同。。
- target｜`advanced + variable == consumed + variable`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'advanced': 1, 'consumed': 0, 'reference': 1, 'variable': 1}`。

Lean 定理 `q_8fd1f622d8573233`。 [证书](certificates/BookLeanCertificates.lean)

### q_93d6e1b3c9d9eb6d · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Relative surplus effort comparison

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V1.C12.01 · V1 Ch12, BookLean DOM blocks 0008–0011, anchors 2a to 3a · 延长工作日增加绝对剩余价值；在工作日给定时缩短必要劳动增加相对剩余部分。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)
- CAP.V1.C12.02 · V1 Ch12, BookLean DOM blocks 0011–0017 · 一般相对剩余价值机制通过降低必要生活资料价值及关联投入价值缩短必要劳动。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)

- premise｜`necessary1 < necessary0`｜将工资品链条传导完毕后的必要劳动下降固定为对照条件。。 建模假设 工资品篮子与劳动强度保持可比，价值下降传导到必要劳动；整数或布尔量限制在模型 workday 登记的取值域。。 省略 个别资本靠较低个别价值取得额外剩余价值是另一个层次。。
- premise｜`length0 == necessary0 + surplus0 and length1 == necessary1 + surplus1`｜以必要劳动和剩余劳动分解两期工作日。。 建模假设 时间以抽象整数单位计，忽略劳动强度变化；整数或布尔量限制在模型 workday 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- target｜`surplus1 > surplus0`｜跟踪相对剩余部分是否增大。。 建模假设 在原义中工作日相同；删去此条件的结果是控制探针；整数或布尔量限制在模型 workday 登记的取值域。。 省略 两种增殖机制可同时出现。。

有限域见证 `{'length0': 3, 'length1': 2, 'necessary0': 2, 'necessary1': 1, 'surplus0': 1, 'surplus1': 1}`。

Lean 定理 `q_93d6e1b3c9d9eb6d`。 [证书](certificates/BookLeanCertificates.lean)

### q_b3995f4156dcc827 · 附加条件下的非空洞蕴含

F4 / E2 / PROVED · Profit trend, two periods with positive advances

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)
- CAP.V3.C15.01 · V3 Ch15, BookLean DOM blocks 0010–0019 · 利润率下降可以与利润量上升并存，因为预付总资本规模也可上升。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch15.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- assumption｜`s1 * v0 == s0 * v1`｜候选独立条件：两期剥削率相同。。 建模假设 同期价值口径；正可变资本；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- target｜`s1 <= s0`｜研究探针：利润率下降的条件能否单独限制利润量。原文给出可反向变动的机制。。 建模假设 同一模型以同口径剩余价值代表尚未再分配的利润量；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 原文讨论有机构成上升与利润量的其他路径。。

Lean 定理 `q_b3995f4156dcc827`。 [证书](certificates/BookLeanCertificates.lean)

### q_b99ed34cf2544c0b · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Two-department annual replacement

- CAP.V2.C20.01 · V2 Ch20, BookLean DOM blocks 0006–0015 · 社会再生产需说明年产品每部分价值和物质用途，个别资本的单纯货币售购假定不够。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V2.C20.02 · V2 Ch20, BookLean DOM blocks 0013–0022 · 每部类年产品价值为耗用不变资本、补偿可变资本与剩余价值之和。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V2.C20.03 · V2 Ch20, BookLean DOM blocks 0034–0042 · 在模型设定下，I部类 v+s 的生产资料须与II部类 c 的消费品互换。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)

- premise｜`vi + si == cii`｜年度简单再生产中的价值交换量平衡。。 建模假设 I为生产资料，II为消费资料；假设实现的交换按同一价值量计；整数或布尔量限制在模型 reproduction 登记的取值域。。 省略 本式是交换的必要条件，充分性需考虑其他物量匹配。。
- premise｜`replacement == cii`｜只捕捉补偿所耗用不变资本的等价值额。。 建模假设 单一金额抽象，单独记录种类匹配；整数或布尔量限制在模型 reproduction 登记的取值域。。 省略 和III卷按预付总资本为分母有口径异同。。
- target｜`required_kind`｜探针：只检验价值量等式能否推出实物补偿条件。作者显式区分了价值和实物补偿。。 建模假设 原文未声称等量价值必导致实物匹配；整数或布尔量限制在模型 reproduction 登记的取值域。。 省略 原文明确论及一定价格偏离不改实物总流向，但个体价值关系可变。。

有限域见证 `{'cii': 1, 'replacement': 1, 'required_kind': False, 'si': 0, 'vi': 1}`。

Lean 定理 `q_b99ed34cf2544c0b`。 [证书](certificates/BookLeanCertificates.lean)

### q_d7ca180374739c1e · 共用引用金额造成人工最小冲突

F8 / E2 / INCONSISTENT · Used capital and capital advanced, accounting period

- CAP.V2.C20.02 · V2 Ch20, BookLean DOM blocks 0013–0022 · 每部类年产品价值为耗用不变资本、补偿可变资本与剩余价值之和。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)

- definition｜`reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- premise｜`advanced > consumed`｜区分留在生产中的固定资本价值和已转移价值。。 建模假设 固定资产当期尚未完全转移；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 和III卷按预付总资本为分母有口径异同。。
- definition｜`reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。

删去冲突集任一条件后，均有 Lean 验证的相容见证。

Lean 的最小性证书检查了三个形式条件：同一个 reference 既等于 consumed+variable 又等于 advanced+variable，且 advanced>consumed，删除任一个条件都会有模型。第三卷第1、2章分别定义成本与利润率分母，第9章 0008–0012 明确区分固定资本已转移量和预付投资总额。以同一 reference 作两个等式的左端预先强制了两个不同量恒等。独立复核确认冲突来自建模阶段，不能计为原著内部冲突。建议同一模型中的两个金额使用独立变量。

Lean 定理 `q_d7ca180374739c1e`。 [证书](certificates/BookLeanCertificates.lean)

### q_19c6ea55f3a21d91 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Profit trend, two periods with positive advances

- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)
- CAP.V3.C14.01 · V3 Ch14, BookLean DOM blocks 0003–0016 · 剩余价值率升高及不变资本要素便宜等条件可削弱或抵消利润率下降作用。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch14.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- premise｜`s1 * v0 > s0 * v1`｜将第14章所列提高剥削程度的作用单列为比较方向。。 建模假设 同期价值口径；尚未设定变化幅度；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 不能从倾向推出任何单一实际期间的必然下降。。
- target｜`s1 * (c0 + v0) < s0 * (c1 + v1)`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。

有限域见证 `{'c0': 0, 'c1': 1, 's0': 1, 's1': 2, 'v0': 1, 'v1': 1}`。

Lean 定理 `q_19c6ea55f3a21d91`。 [证书](certificates/BookLeanCertificates.lean)

### q_2cff849861c8608d · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Different sector turnover with equal surplus per cycle

- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`s * (cb + v) > s * (ca + v)`｜按单轮率定义构造A的单轮利润率高于B。。 建模假设 两部门预付可变资本相等且为正；分母都正；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。
- target｜`s * na * (cb + v) > s * nb * (ca + v)`｜审计探针：单轮排序是否能迁移到年度利润率。第9章明确暂且撇开不同周转造成的差别。。 建模假设 暂不作部门间利润均等化；使用II卷年化规则与III卷预付总资本口径；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'ca': 0, 'cb': 1, 'na': 1, 'nb': 2, 's': 1, 'v': 1}`。

Lean 定理 `q_2cff849861c8608d`。 [证书](certificates/BookLeanCertificates.lean)

### q_2dd6cf27d492c904 · 总量反例允许负的计值后成本

F8 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`p1 + p2 == s1 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。
- premise｜`c1 >= 0 and c2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': -1, 'p1': 0, 'p2': 0, 's1': 0, 's2': 0}`。

机械见证把两个基准成本及利润剩余价值全取 0，同时给第二部门净成本变化 −1，使其计值后成本和产出都是 −1。第三卷第9章 0033 容许投入计值偏离相应价值，同时讨论正的既有成本与产出的关系；证书的自由计值偏差缺少这种约束及投入产出闭合条件。该结果是实验域的设计瑕疵。

Lean 定理 `q_2dd6cf27d492c904`。 [证书](certificates/BookLeanCertificates.lean)

### q_3bc4d333a2036544 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Division of labour and commodity production

- CAP.V1.C01.06 · V1 Ch01, BookLean DOM blocks 0041–0049, anchors 049 to 059 · 同一生产活动作为具体有用劳动形成使用价值，作为抽象劳动形成价值。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch01.htm)
- CAP.V1.C01.07 · V1 Ch01, BookLean DOM blocks 0043, anchors 051 · 社会分工是商品生产的必要条件，反向蕴含不成立。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch01.htm)

- premise｜`internal_only and division and not commodities`｜用同一生产单位内部的非市场分工构造区别案例。。 建模假设 这里的“无商品”限定在单位内部诸环节互无独立交换；整数或布尔量限制在模型 division 登记的取值域。。 省略 同质劳动及熟练系数的社会折算未数值化。。
- target｜`implies(division, commodities)`｜倒置必要条件方向的既知反例探针，原著明确拒绝反向。。 建模假设 用于控制组；作者归属以正向句为准；整数或布尔量限制在模型 division 登记的取值域。。 省略 历史例证与反向蕴含的适用域。。

有限域见证 `{'commodities': False, 'division': True, 'internal_only': True}`。

Lean 定理 `q_3bc4d333a2036544`。 [证书](certificates/BookLeanCertificates.lean)

### q_7cc29ca638b24144 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`c1 >= 0 and c2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 0, 'p1': 0, 'p2': 0, 's1': 0, 's2': 1}`。

Lean 定理 `q_7cc29ca638b24144`。 [证书](certificates/BookLeanCertificates.lean)

### q_b4a64c1c39531edf · 两种定义可以分离

F5 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)

- definition｜`reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- definition｜`reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。

有限域见证 `{'advanced': 0, 'consumed': 1, 'reference': 1, 'variable': 1}`。

Lean 定理 `q_b4a64c1c39531edf`。 [证书](certificates/BookLeanCertificates.lean)

### q_088fd435778db606 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Profit trend, two periods with positive advances

- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)

- target｜`s1 * (c0 + v0) < s0 * (c1 + v1)`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。

有限域见证 `{'c0': 0, 'c1': 0, 's0': 1, 's1': 1, 'v0': 1, 'v1': 1}`。

Lean 定理 `q_088fd435778db606`。 [证书](certificates/BookLeanCertificates.lean)

### q_1b995ad40b1a9067 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Profit trend, two periods with positive advances

- CAP.V3.C15.01 · V3 Ch15, BookLean DOM blocks 0010–0019 · 利润率下降可以与利润量上升并存，因为预付总资本规模也可上升。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch15.htm)

- target｜`s1 <= s0`｜研究探针：利润率下降的条件能否单独限制利润量。原文给出可反向变动的机制。。 建模假设 同一模型以同口径剩余价值代表尚未再分配的利润量；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 原文讨论有机构成上升与利润量的其他路径。。

有限域见证 `{'s0': 1, 's1': 2}`。

Lean 定理 `q_1b995ad40b1a9067`。 [证书](certificates/BookLeanCertificates.lean)

### q_46d29dd8eb4d4640 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Division of labour and commodity production

- CAP.V1.C01.07 · V1 Ch01, BookLean DOM blocks 0043, anchors 051 · 社会分工是商品生产的必要条件，反向蕴含不成立。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch01.htm)

- target｜`implies(division, commodities)`｜倒置必要条件方向的既知反例探针，原著明确拒绝反向。。 建模假设 用于控制组；作者归属以正向句为准；整数或布尔量限制在模型 division 登记的取值域。。 省略 历史例证与反向蕴含的适用域。。

有限域见证 `{'commodities': False, 'division': True}`。

Lean 定理 `q_46d29dd8eb4d4640`。 [证书](certificates/BookLeanCertificates.lean)

### q_652142f0512e8812 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 0, 'p1': 0, 'p2': 0, 's1': 0, 's2': 1}`。

Lean 定理 `q_652142f0512e8812`。 [证书](certificates/BookLeanCertificates.lean)

### q_72d865001942e8cc · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Relative surplus effort comparison

- CAP.V1.C12.01 · V1 Ch12, BookLean DOM blocks 0008–0011, anchors 2a to 3a · 延长工作日增加绝对剩余价值；在工作日给定时缩短必要劳动增加相对剩余部分。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch12.htm)

- target｜`surplus1 > surplus0`｜跟踪相对剩余部分是否增大。。 建模假设 在原义中工作日相同；删去此条件的结果是控制探针；整数或布尔量限制在模型 workday 登记的取值域。。 省略 两种增殖机制可同时出现。。

有限域见证 `{'surplus0': 0, 'surplus1': 0}`。

Lean 定理 `q_72d865001942e8cc`。 [证书](certificates/BookLeanCertificates.lean)

### q_8a7299754e0cb521 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two-department annual replacement

- CAP.V2.C20.01 · V2 Ch20, BookLean DOM blocks 0006–0015 · 社会再生产需说明年产品每部分价值和物质用途，个别资本的单纯货币售购假定不够。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)

- target｜`required_kind`｜探针：只检验价值量等式能否推出实物补偿条件。作者显式区分了价值和实物补偿。。 建模假设 原文未声称等量价值必导致实物匹配；整数或布尔量限制在模型 reproduction 登记的取值域。。 省略 原文明确论及一定价格偏离不改实物总流向，但个体价值关系可变。。

有限域见证 `{'required_kind': False}`。

Lean 定理 `q_8a7299754e0cb521`。 [证书](certificates/BookLeanCertificates.lean)

### q_8b1cdf48df2cf215 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- target｜`advanced + variable == consumed + variable`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'advanced': 0, 'consumed': 1, 'variable': 1}`。

Lean 定理 `q_8b1cdf48df2cf215`。 [证书](certificates/BookLeanCertificates.lean)

### q_e0522c4d78b2163f · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Different sector turnover with equal surplus per cycle

- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- target｜`s * na * (cb + v) > s * nb * (ca + v)`｜审计探针：单轮排序是否能迁移到年度利润率。第9章明确暂且撇开不同周转造成的差别。。 建模假设 暂不作部门间利润均等化；使用II卷年化规则与III卷预付总资本口径；整数或布尔量限制在模型 turnover 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'ca': 0, 'cb': 0, 'na': 1, 'nb': 1, 's': 1, 'v': 1}`。

Lean 定理 `q_e0522c4d78b2163f`。 [证书](certificates/BookLeanCertificates.lean)

### q_23ab8c97e5e90f27 · 蕴含的证书或前提相容性待核

F10 / E0 / UNKNOWN · Used capital and capital advanced, accounting period

- CAP.V2.C20.02 · V2 Ch20, BookLean DOM blocks 0013–0022 · 每部类年产品价值为耗用不变资本、补偿可变资本与剩余价值之和。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- definition｜`reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- premise｜`advanced > consumed`｜区分留在生产中的固定资本价值和已转移价值。。 建模假设 固定资产当期尚未完全转移；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 和III卷按预付总资本为分母有口径异同。。
- definition｜`reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。
- target｜`advanced + variable == consumed + variable`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

### q_a560552facbecaa9 · 蕴含的证书或前提相容性待核

F10 / E0 / UNKNOWN · Profit trend, two periods with positive advances

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)
- CAP.V3.C14.01 · V3 Ch14, BookLean DOM blocks 0003–0016 · 剩余价值率升高及不变资本要素便宜等条件可削弱或抵消利润率下降作用。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch14.htm)
- CAP.V3.C15.01 · V3 Ch15, BookLean DOM blocks 0010–0019 · 利润率下降可以与利润量上升并存，因为预付总资本规模也可上升。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch15.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- premise｜`s1 * v0 > s0 * v1`｜将第14章所列提高剥削程度的作用单列为比较方向。。 建模假设 同期价值口径；尚未设定变化幅度；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 不能从倾向推出任何单一实际期间的必然下降。。
- assumption｜`s1 * v0 == s0 * v1`｜候选独立条件：两期剥削率相同。。 建模假设 同期价值口径；正可变资本；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- target｜`s1 <= s0`｜研究探针：利润率下降的条件能否单独限制利润量。原文给出可反向变动的机制。。 建模假设 同一模型以同口径剩余价值代表尚未再分配的利润量；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 原文讨论有机构成上升与利润量的其他路径。。

### q_2373597f029bda37 · 蕴含的证书或前提相容性待核

F10 / E0 / UNKNOWN · Profit trend, two periods with positive advances

- CAP.V1.C09.01 · V1 Ch09, BookLean DOM blocks 0014–0019 · 剩余价值率 s/v 与剩余劳动时间／必要劳动时间相等。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch09.htm)
- CAP.V3.C13.01 · V3 Ch13, BookLean DOM blocks 0004–0008 · 可变资本和剩余价值固定、不变资本增加时，利润率下降。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch13.htm)
- CAP.V3.C14.01 · V3 Ch14, BookLean DOM blocks 0003–0016 · 剩余价值率升高及不变资本要素便宜等条件可削弱或抵消利润率下降作用。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch14.htm)

- premise｜`c1 > c0 and v1 == v0`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。
- premise｜`s1 * v0 > s0 * v1`｜将第14章所列提高剥削程度的作用单列为比较方向。。 建模假设 同期价值口径；尚未设定变化幅度；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 不能从倾向推出任何单一实际期间的必然下降。。
- assumption｜`s1 * v0 == s0 * v1`｜候选独立条件：两期剥削率相同。。 建模假设 同期价值口径；正可变资本；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 II卷年剩余价值率使用预付额有另一口径。。
- target｜`s1 * (c0 + v0) < s0 * (c1 + v1)`｜第13章对照：可变资本固定、预付不变资本增加。。 建模假设 同一期间长度；全模型分母恒正；整数或布尔量限制在模型 profit_trend 登记的取值域。。 省略 第14章允许实际剩余价值率和资本要素价格变化。。

### emp_3731a5b201fc · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 有部门间资本移动的竞争条件

- CAP.V3.C10.01 · V3 Ch10, BookLean DOM blocks 0004–0010 · 竞争中资本的部门间分配被用于说明利润率趋同和生产价格形成。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch10.htm)


### emp_39778dc11f4f · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 单位商品社会必要劳动时间

- CAP.V1.C01.05 · V1 Ch01, BookLean DOM blocks 0035, anchors 039 · 在影响劳动耗费的条件按分析保持可比时，较高生产率降低单位商品价值。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch01.htm)


### emp_5cfc93a9b2a4 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 资本主义积累与相对过剩人口

- CAP.V1.C25.02 · V1 Ch25, BookLean DOM blocks 0043–0050 · 随积累发生的技术和价值构成变化通过劳动需求相对降低形成相对过剩人口。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch25.htm)


