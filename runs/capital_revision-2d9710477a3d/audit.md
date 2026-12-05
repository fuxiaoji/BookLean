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
| attempted_claims | 6 |
| compiled_claims | 6 |
| source_reviewed_claims | 0 |
| verified_queries | 21 |
| query_statuses | {'COUNTERMODEL': 14, 'COMPATIBLE': 5, 'PROVED': 2} |
| query_count | 21 |
| enumerated_queries | 21 |
| solver_calls | 168 |
| solver_seconds | 0.176 |
| lean_seconds | 6.56 |
| potential_issue_clusters | 4 |
| lean_issue_clusters | 4 |
| reviewed_issue_clusters | 0 |
| known_disputes | 0 |
| novelty_candidates | 0 |
| formalization_errors | 0 |
| unresolved | 8 |
| verified_inference_clusters | 0 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E2': 7, 'E0': 5} |

## 独立原文复核通过的发现

本次运行的独立原文复核通过数为 0。

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_23ab8c97e5e90f27 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V2.C20.02 · V2 Ch20, BookLean DOM blocks 0013–0022 · 每部类年产品价值为耗用不变资本、补偿可变资本与剩余价值之和。。[原文](https://www.marxists.org/archive/marx/works/1885-c2/ch20_01.htm)
- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)
- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- definition｜`cost_reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- premise｜`advanced > consumed`｜区分留在生产中的固定资本价值和已转移价值。。 建模假设 固定资产当期尚未完全转移；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 和III卷按预付总资本为分母有口径异同。。
- definition｜`denominator_reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。
- target｜`cost_reference == denominator_reference`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'advanced': 1, 'consumed': 0, 'cost_reference': 1, 'denominator_reference': 2, 'variable': 1}`。

Lean 定理 `q_23ab8c97e5e90f27`。 [证书](certificates/BookLeanCertificates.lean)

### q_045397c88598f87e · 附加条件下的非空洞蕴含

F4 / E2 / PROVED · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)
- CAP.V3.C09.03 · V3 Ch09, BookLean DOM blocks 0031–0034 · 投入商品本身可以按偏离价值的生产价格买进，因而把成本价格等同于已耗生产资料的价值可能误差。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`p1 + p2 == s1 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。
- premise｜`c1 + delta1 >= 0 and c2 + delta2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- assumption｜`delta1 + delta2 == 0`｜成本从基准价值计值改为另一计值时所需的净成本抵消条件。。 建模假设 色散的总成本效应只作为一个会计量，未求解价格系统；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 价值转形的解释争论不能由一项总量恒等式解决。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

Lean 定理 `q_045397c88598f87e`。 [证书](certificates/BookLeanCertificates.lean)

### q_0f945a0cf15ab1ff · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)
- CAP.V3.C09.03 · V3 Ch09, BookLean DOM blocks 0031–0034 · 投入商品本身可以按偏离价值的生产价格买进，因而把成本价格等同于已耗生产资料的价值可能误差。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`c1 + delta1 >= 0 and c2 + delta2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- assumption｜`delta1 + delta2 == 0`｜成本从基准价值计值改为另一计值时所需的净成本抵消条件。。 建模假设 色散的总成本效应只作为一个会计量，未求解价格系统；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 价值转形的解释争论不能由一项总量恒等式解决。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 0, 'p1': 0, 'p2': 0, 's1': 0, 's2': 1}`。

Lean 定理 `q_0f945a0cf15ab1ff`。 [证书](certificates/BookLeanCertificates.lean)

### q_2dd6cf27d492c904 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- premise｜`p1 + p2 == s1 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。
- premise｜`c1 + delta1 >= 0 and c2 + delta2 >= 0`｜以独立的基准成本写出成本加剩余价值的价值分解。。 建模假设 c1、c2为非负基准成本，变量域已载明；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 1, 'p1': 0, 'p2': 0, 's1': 0, 's2': 0}`。

Lean 定理 `q_2dd6cf27d492c904`。 [证书](certificates/BookLeanCertificates.lean)

### q_b4a64c1c39531edf · 两种定义可以分离

F5 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V3.C01.01 · V3 Ch01, BookLean DOM blocks 0005–0009 · 成本价格补偿所耗资本；商品价值可记为成本价格加剩余价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch01.htm)
- CAP.V3.C02.01 · V3 Ch02, BookLean DOM blocks 0005–0008 · 剩余价值相对于总预付资本是利润率，相对于可变资本是剩余价值率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch02.htm)

- definition｜`cost_reference == consumed + variable`｜本期商品成本为本期耗用不变资本加本期可变资本。。 建模假设 一次生产期，现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 成本价格与III卷把投入按生产价格购买时的成本需区分。。
- definition｜`denominator_reference == advanced + variable`｜利润率分母是预付总资本。。 建模假设 分离预付不变资本与耗用量；现金预付可变资本恰等于本期耗用可变资本；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 部门均等化之后的实际利润需用所得利润量。。

有限域见证 `{'advanced': 0, 'consumed': 0, 'cost_reference': 1, 'denominator_reference': 2, 'variable': 1}`。

Lean 定理 `q_b4a64c1c39531edf`。 [证书](certificates/BookLeanCertificates.lean)

### q_652142f0512e8812 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two sectors, annual closed accounts

- CAP.V3.C09.02 · V3 Ch09, BookLean DOM blocks 0013–0017 · 在分配模型中，生产价格为成本加平均利润，社会总利润等于总剩余价值，总生产价格等于总价值。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- target｜`c1 + delta1 + p1 + c2 + delta2 + p2 == c1 + s1 + c2 + s2`｜部门间重新分配的总量前提，利润总量等于剩余价值总量。。 建模假设 同一计值单位，两个部类构成闭合账户；整数或布尔量限制在模型 aggregation 登记的取值域。。 省略 该式的数值例证及后续投入成本修正的关系需分开检验。。

有限域见证 `{'c1': 0, 'c2': 0, 'delta1': 0, 'delta2': 0, 'p1': 0, 'p2': 0, 's1': 0, 's2': 1}`。

Lean 定理 `q_652142f0512e8812`。 [证书](certificates/BookLeanCertificates.lean)

### q_8b1cdf48df2cf215 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Used capital and capital advanced, accounting period

- CAP.V3.C09.01 · V3 Ch09, BookLean DOM blocks 0003–0012 · 同一部类的剩余价值和预付资本固定时，固定资本当期转移量变动改变成本和产品价值而不改变该定义下利润率。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)

- target｜`cost_reference == denominator_reference`｜区分测试：将“成本”和“分母”误用作同一金额是否仍可能。原文区别两者。。 建模假设 一次生产期；审计提出的同一化测试；整数或布尔量限制在模型 capital_bases 登记的取值域。。 省略 机器实际生产条件变化可能同时影响其他项。。

有限域见证 `{'cost_reference': 1, 'denominator_reference': 2}`。

Lean 定理 `q_8b1cdf48df2cf215`。 [证书](certificates/BookLeanCertificates.lean)

### emp_3731a5b201fc · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 有部门间资本移动的竞争条件

- CAP.V3.C10.01 · V3 Ch10, BookLean DOM blocks 0004–0010 · 竞争中资本的部门间分配被用于说明利润率趋同和生产价格形成。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch10.htm)


### emp_39778dc11f4f · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 单位商品社会必要劳动时间

- CAP.V1.C01.05 · V1 Ch01, BookLean DOM blocks 0035, anchors 039 · 在影响劳动耗费的条件按分析保持可比时，较高生产率降低单位商品价值。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch01.htm)


### emp_5cfc93a9b2a4 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 资本主义积累与相对过剩人口

- CAP.V1.C25.02 · V1 Ch25, BookLean DOM blocks 0043–0050 · 随积累发生的技术和价值构成变化通过劳动需求相对降低形成相对过剩人口。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch25.htm)


### emp_a3922a1924d7 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 资本主义私有制的历史趋势

- CAP.V1.C32.01 · V1 Ch32, BookLean DOM blocks 0003–0007 · 作者将资本集中和劳动组织的社会化描述为改变资本主义私有制的趋势。。[原文](https://www.marxists.org/archive/marx/works/1867-c1/ch32.htm)


### emp_c9096e1bf2d7 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 现代资本主义社会阶级结构

- CAP.V3.C52.01 · V3 Ch52, BookLean DOM blocks 0003–0008 · 以工资、利润、地租为主要收入来源划出三大阶级，同时承认经验中界线不纯、来源分类可进一步细分。。[原文](https://www.marxists.org/archive/marx/works/1894-c3/ch52.htm)


