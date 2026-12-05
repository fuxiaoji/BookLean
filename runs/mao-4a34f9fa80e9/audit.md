# 《毛泽东选集》第一卷及《论持久战》 · BookLean 审计

毛泽东 · Marxists Internet Archive 中文马克思主义文库《毛泽东选集》在线文字版。以目录内选集正文为准，排除标为未删节本的异本；网站未标明统一纸本印次。

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'basis': '19/19 目标目录章/篇的 HTML 已获取并建立 DOM 文本索引；4 章/篇至少一处正文进行了语义登记。部分 HTML 图片公式、排版及版本异本仅保留定位，覆盖率为章节索引比例。', 'read_chapters': 4, 'scanned_fraction': 1.0, 'total_chapters': 19} |
| claims | 41 |
| concepts | 15 |
| claim_types | {'causal': 2, 'definition': 6, 'tendency': 4, 'conditional': 16, 'normative': 4, 'universal': 2, 'analogy': 2, 'existential': 3, 'empirical': 2} |
| eligible_claims | 25 |
| attempted_claims | 19 |
| compiled_claims | 19 |
| source_reviewed_claims | 9 |
| verified_queries | 55 |
| query_statuses | {'COUNTERMODEL': 40, 'COMPATIBLE': 15} |
| query_count | 55 |
| enumerated_queries | 55 |
| solver_calls | 277 |
| solver_seconds | 0.149 |
| lean_seconds | 1.695 |
| potential_issue_clusters | 9 |
| lean_issue_clusters | 9 |
| reviewed_issue_clusters | 0 |
| known_disputes | 0 |
| novelty_candidates | 0 |
| formalization_errors | 2 |
| unresolved | 18 |
| verified_inference_clusters | 4 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E3': 4, 'E2': 22, 'E0': 7} |

## 独立原文复核通过的发现

### q_4cc76ba218fa192b · 观察到非决定性局部异常不足以推出整体异常

F7 / E3 / COUNTERMODEL · Two parts of an abstract system

- MAO.PW.C02 · 论持久战, BookLean DOM blocks 0031–0035 · 作者认为不能把问题的一侧面或一时表现当成整个问题，要求作多面具体现实判断。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C04 · 论持久战, BookLean DOM blocks 0060–0062 · 作者反对凭任一正反因素单独解释总结果，也反对简单数因素个数推定其共同作用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.ST.C03 · 中国革命战争的战略问题, BookLean DOM blocks 0026–0028 · 全局由局部构成；有些不具决定性的局部失败可与全局未显著恶化并存。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)

- premise｜`minor_bad and not other_bad`｜非决定性子部分异常的抽象情形。。 建模假设 两个子部分是简化，不指定总体函数；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 不从部分–整体一概推出全局表现。。
- premise｜`observed_one and not complete_scope`｜仅观察一处而没有检查完整范围。。 建模假设 历史文本的认识论结构，抽象掉具体历史对象；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 原文的具体历史案例不作为一般公理。。
- target｜`implies(minor_bad and observed_one, system_bad)`｜用一个局部的已观察异常推出总体异常的扰动推理。。 建模假设 主体、尺度一致，缺失总体响应规则；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 仅形式化反对单因素或等权计数的推理形态。。

有限域见证 `{'complete_scope': False, 'minor_bad': True, 'observed_one': True, 'other_bad': False, 'system_bad': False}`。

逆译见证：只观察到一个非决定性子部分异常，未覆盖全部范围，另一子部分正常，整体也可以不异常。《中国革命战争的战略问题》0026–0028 已陈述有些局部失败可以和整体未显著恶化并存，并保留决定性局部会改变整体的可能。《论持久战》0032 与后续论述同样反对把单一侧面或阶段当成全部。布尔模型没有给出整体的真实聚合机制，只在抽象层面验证文本所支持的相容可能，不能用于任何实际历史因果或决策推断。

Lean 定理 `q_4cc76ba218fa192b`。 [证书](certificates/BookLeanCertificates.lean)

### q_7ca18d25748c6293 · 理论来自实践与后来起决定性作用可以并存

F7 / E3 / COUNTERMODEL · Theory and practice, same study episode

- MAO.CO.C15 · 矛盾论, BookLean DOM blocks 0081–0082 · 文章把实践通常的主要地位与特定条件下理论起决定作用的判断并列。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.PR.C08 · 实践论, BookLean DOM blocks 0021–0023 · 理性认识依赖感性认识，感性认识有待进一步发展到理性阶段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.PR.C09 · 实践论, BookLean DOM blocks 0024 · 理性认识用于实践并接受检验才完成文章要求的认识运动第二段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- premise｜`formative_practice`｜理论的认识材料来自早先实践。。 建模假设 早先材料与现在何者决定行动分开；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 有待发展表示应进一步处理，未承诺任一感知必达理性。。
- premise｜`not ordinary_context and theory_decisive`｜拟写一处理论成果对当前实践起明显指导作用的例外状态。。 建模假设 作者明确论及相反地位的条件在《矛盾论》§4，借《实践论》提供时序反馈方向；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 所有学科是否共享具体的检验程序尚需解释。。
- target｜`implies(formative_practice, not theory_decisive)`｜探针：从材料来自实践是否可推出理论在后期不能起决定作用。强读把不同层次合并。。 建模假设 没有给出跨时间或跨层级的排斥规则；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 不等于理论不再依赖感性认识或实践检验。。

有限域见证 `{'formative_practice': True, 'ordinary_context': False, 'theory_decisive': True}`。

逆译见证：即使理论材料来自较早实践，在设定的特殊情境中，理论仍可对现在的实践起决定作用。《实践论》0023–0024 同时陈述感性到理性及回到实践两个阶段，《矛盾论》第4节 0082 明确把实践一般的主要作用与理论在一定条件下的作用区别。形式见证中 ordinary_context=false，未编码这些条件的具体实证充分性。所得关系示范两种不同问题分别涉及认识来源和当前作用，符合两篇并读。

Lean 定理 `q_7ca18d25748c6293`。 [证书](certificates/BookLeanCertificates.lean)

### q_36b438d117256062 · 根本矛盾持续与主要矛盾换位可以并存

F7 / E3 / COUNTERMODEL · Two contradictions in two stages of one stable process

- MAO.CO.C09 · 矛盾论, BookLean DOM blocks 0048–0050 · 根本矛盾在同一过程终结以前仍然存在，但其他矛盾、激化程度和阶段性质可变化。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.CO.C12 · 矛盾论, BookLean DOM blocks 0068–0072 · 每个语境充分限定的阶段中，主要矛盾只有一个，而且不同阶段的主要矛盾可改变。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- premise｜`fundamental0 and fundamental1`｜将同一根本矛盾在两阶段持续存在作为模型前提。。 建模假设 变量记录根本矛盾是否继续存在；不规定它在该阶段都是主要的；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 根本性的判准需要解释。。
- definition｜`a0 != b0 and a1 != b1`｜每个阶段仅在A、B两种候选中存在唯一主要矛盾，可以换位。。 建模假设 只有两个阶段；只跟踪两个候选；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。
- target｜`a0 == a1`｜每个阶段仅在A、B两种候选中存在唯一主要矛盾，可以换位。。 建模假设 只有两个阶段；只跟踪两个候选；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。

有限域见证 `{'a0': False, 'a1': True, 'b0': True, 'b1': False, 'fundamental0': True, 'fundamental1': True}`。

逆译 Lean 见证：两个阶段内分别只有 B、A 被列为主要，两个阶段均有同一根本矛盾。原引《矛盾论》第3节 0048–0049 把同一过程内根本矛盾的存续和阶段性区分，第4节 0068–0073 例示地位变化并将主要矛盾的唯一性限定到阶段。证书给出较窄的两个候选、两个阶段的相容见证。根本矛盾的存在量由两个布尔量表示，未指定它在候选 A、B 中的同一性或历史上的实际地位。这里的不同性质是层级与时间谓词，既不检查过程本质为何，也不把辩证矛盾翻译成逻辑否定。

Lean 定理 `q_36b438d117256062`。 [证书](certificates/BookLeanCertificates.lean)

### q_d45f270ae3abd2b1 · 一个矛盾内有主要方面仍可处于过程次位

F7 / E3 / COUNTERMODEL · Two contrasts each having two sides

- MAO.CO.C12 · 矛盾论, BookLean DOM blocks 0068–0072 · 每个语境充分限定的阶段中，主要矛盾只有一个，而且不同阶段的主要矛盾可改变。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.CO.C13 · 矛盾论, BookLean DOM blocks 0073–0074 · 主要方面在任何一个具体矛盾的两个方面内比较；主要矛盾在过程中诸矛盾之间比较。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- premise｜`kind_a_principal != kind_b_principal`｜假设A和B概括一个阶段中所有待比较的矛盾。。 建模假设 布尔值刻画主要地位；整数或布尔量限制在模型 aspect_level 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。
- target｜`implies(aspect_left_of_a, kind_a_principal)`｜探针：只知A的某侧在A内部主要，能否推出A在过程层面主要。原文区分两个关系。。 建模假设 无跨层级桥接规则；整数或布尔量限制在模型 aspect_level 登记的取值域。。 省略 两层序关系不能无桥接规则混合。。

有限域见证 `{'aspect_left_of_a': True, 'kind_a_principal': False, 'kind_b_principal': True}`。

逆译见证：B 在过程内是主要矛盾，A 不是，同时 A 内部的一个方面仍主导。《矛盾论》第4节 0072–0074 先比较过程内若干矛盾的地位，再明说无论一个矛盾本身主要或次要，它内部两方面仍可以分主次。证书只示范二者间不存在这里测试的跨层级推导，不验证程度、规定关系的因果性或实际案例的各方力量。

Lean 定理 `q_d45f270ae3abd2b1`。 [证书](certificates/BookLeanCertificates.lean)

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_8b8ec7f256622be3 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Knowledge revision across two times

- MAO.PR.C08 · 实践论, BookLean DOM blocks 0021–0023 · 理性认识依赖感性认识，感性认识有待进一步发展到理性阶段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.PR.C09 · 实践论, BookLean DOM blocks 0024 · 理性认识用于实践并接受检验才完成文章要求的认识运动第二段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.PR.C10 · 实践论, BookLean DOM blocks 0025–0026 · 既定阶段的实践检验可使该阶段认识告一段落，过程发展后则需继续认识。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.ST.C05 · 中国革命战争的战略问题, BookLean DOM blocks 0039–0042 · 先从材料形成判断，实行后的新材料又对先前判断进行检查，必要时修改。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)

- premise｜`verified0 and true0`｜第一阶段的此项认识在相应条件下通过检验。。 建模假设 第二阶段应单独考虑，其真值和已作检验各有变量；整数或布尔量限制在模型 revision 登记的取值域。。 省略 一些计划在实施中就会修改，不能强制每期均已证实。。
- premise｜`implies(reason0, sense0)`｜采用同一对象的早期感性材料作为后来理性认识的必要输入。。 建模假设 sense0 与 reason0的下标标记同一研究轮次，内部先后在释义限定；整数或布尔量限制在模型 revision 登记的取值域。。 省略 有待发展表示应进一步处理，未承诺任一感知必达理性。。
- premise｜`reason0 and application0 and changed`｜用先有理解并实行、随后条件改变的抽象轨迹作为候选。。 建模假设 仅记录认知阶段和条件变动；不编码历史案例的行动细节；整数或布尔量限制在模型 revision 登记的取值域。。 省略 历史案例只抽取认识更新结构。。
- target｜`implies(reason0 and application0, verified1)`｜探针：有应用便足以确保后期已经完成检验这一过强读法。。 建模假设 规定一个有限时点，检验延迟和未完成被允许；整数或布尔量限制在模型 revision 登记的取值域。。 省略 所有学科是否共享具体的检验程序尚需解释。。

有限域见证 `{'application0': True, 'changed': True, 'reason0': True, 'sense0': True, 'true0': True, 'verified0': True, 'verified1': False}`。

Lean 定理 `q_8b8ec7f256622be3`。 [证书](certificates/BookLeanCertificates.lean)

### q_f3269d1a9a8f8411 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · Two parts of an abstract system

- MAO.PW.C02 · 论持久战, BookLean DOM blocks 0031–0035 · 作者认为不能把问题的一侧面或一时表现当成整个问题，要求作多面具体现实判断。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C04 · 论持久战, BookLean DOM blocks 0060–0062 · 作者反对凭任一正反因素单独解释总结果，也反对简单数因素个数推定其共同作用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.ST.C02 · 中国革命战争的战略问题, BookLean DOM blocks 0023–0025 · 一个需要关照其各方面和阶段的整体可充当该尺度的全局，多个全局可以嵌套。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)
- MAO.ST.C03 · 中国革命战争的战略问题, BookLean DOM blocks 0026–0028 · 全局由局部构成；有些不具决定性的局部失败可与全局未显著恶化并存。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)

- premise｜`minor_bad and not other_bad`｜非决定性子部分异常的抽象情形。。 建模假设 两个子部分是简化，不指定总体函数；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 不从部分–整体一概推出全局表现。。
- premise｜`observed_one and not complete_scope`｜仅观察一处而没有检查完整范围。。 建模假设 历史文本的认识论结构，抽象掉具体历史对象；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 原文的具体历史案例不作为一般公理。。
- assumption｜`iff(system_bad, minor_bad and other_bad)`｜示例总体规则：两处同时异常才触发整体异常，用于刻画一个原义允许的情况。。 建模假设 这是人为选择的聚合函数，原著没有给出；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 分析的是形式上的部分–整体关系。。
- target｜`implies(minor_bad and observed_one, system_bad)`｜用一个局部的已观察异常推出总体异常的扰动推理。。 建模假设 主体、尺度一致，缺失总体响应规则；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 仅形式化反对单因素或等权计数的推理形态。。

有限域见证 `{'complete_scope': False, 'minor_bad': True, 'observed_one': True, 'other_bad': False, 'system_bad': False}`。

Lean 定理 `q_f3269d1a9a8f8411`。 [证书](certificates/BookLeanCertificates.lean)

### q_78e1d65b37013b2f · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · Conditional historical prediction from 1938

- MAO.PW.C01 · 论持久战, BookLean DOM blocks 0007 · 作者把早期必败与速胜两种判断批评为片面，并诉诸已有十个月的经验。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C03 · 论持久战, BookLean DOM blocks 0056–0059 · 作者承认不利前途的可能性，同时认为存在实现解放的条件并作以这些条件为背景的展望。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.ST.C01 · 中国革命战争的战略问题, BookLean DOM blocks 0010–0019 · 一般规律与特殊情境中的规律需要共同分析；时间、地域和性质变更限制直接移用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)

- premise｜`possibility_a and possibility_b`｜文章承认两个结果在不同条件下是可能走向。。 建模假设 两布尔量表达可能性而非同时实际发生；整数或布尔量限制在模型 historical 登记的取值域。。 省略 不解读为所有路径中无条件保证同一结果。。
- assumption｜`implies(extra_condition, not adverse_path)`｜用另一谓词表示有利条件下没有走向不利路径的范围假设。。 建模假设 行为含义未编码，只用于区分条件和结果；整数或布尔量限制在模型 historical 登记的取值域。。 省略 这里提取知识适用域，历史叙述中其余操作内容留在来源中。。
- target｜`implies(predicted_a, not possibility_b)`｜探针：有利条件下的预测会否排除其他条件下的不利可能性。。 建模假设 强读与原文承认另有可能走向分开。没有实际军事机制；整数或布尔量限制在模型 historical 登记的取值域。。 省略 十个月经验不能直接视作后期全部证据。。

有限域见证 `{'adverse_path': False, 'extra_condition': False, 'possibility_a': True, 'possibility_b': True, 'predicted_a': True}`。

Lean 定理 `q_78e1d65b37013b2f`。 [证书](certificates/BookLeanCertificates.lean)

### q_93796fed3aa69fef · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Knowledge revision across two times

- MAO.PR.C08 · 实践论, BookLean DOM blocks 0021–0023 · 理性认识依赖感性认识，感性认识有待进一步发展到理性阶段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.PR.C10 · 实践论, BookLean DOM blocks 0025–0026 · 既定阶段的实践检验可使该阶段认识告一段落，过程发展后则需继续认识。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.ST.C05 · 中国革命战争的战略问题, BookLean DOM blocks 0039–0042 · 先从材料形成判断，实行后的新材料又对先前判断进行检查，必要时修改。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193612.htm)

- premise｜`implies(reason0, sense0)`｜采用同一对象的早期感性材料作为后来理性认识的必要输入。。 建模假设 sense0 与 reason0的下标标记同一研究轮次，内部先后在释义限定；整数或布尔量限制在模型 revision 登记的取值域。。 省略 有待发展表示应进一步处理，未承诺任一感知必达理性。。
- premise｜`reason0 and application0 and changed`｜用先有理解并实行、随后条件改变的抽象轨迹作为候选。。 建模假设 仅记录认知阶段和条件变动；不编码历史案例的行动细节；整数或布尔量限制在模型 revision 登记的取值域。。 省略 历史案例只抽取认识更新结构。。
- target｜`implies(verified0 and changed, verified1 and true1)`｜探针：旧阶段已验证在条件改变时能否自动迁移到新阶段。文章安排持续再检验。。 建模假设 不给验证成功和真值跨阶段的桥接假设；整数或布尔量限制在模型 revision 登记的取值域。。 省略 一些计划在实施中就会修改，不能强制每期均已证实。。

有限域见证 `{'application0': True, 'changed': True, 'reason0': True, 'sense0': True, 'true1': False, 'verified0': True, 'verified1': False}`。

Lean 定理 `q_93796fed3aa69fef`。 [证书](certificates/BookLeanCertificates.lean)

### q_06fca41cfc6f085e · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Theory and practice, same study episode

- MAO.CO.C15 · 矛盾论, BookLean DOM blocks 0081–0082 · 文章把实践通常的主要地位与特定条件下理论起决定作用的判断并列。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.PR.C08 · 实践论, BookLean DOM blocks 0021–0023 · 理性认识依赖感性认识，感性认识有待进一步发展到理性阶段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- premise｜`formative_practice`｜理论的认识材料来自早先实践。。 建模假设 早先材料与现在何者决定行动分开；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 有待发展表示应进一步处理，未承诺任一感知必达理性。。
- target｜`implies(formative_practice, not theory_decisive)`｜探针：从材料来自实践是否可推出理论在后期不能起决定作用。强读把不同层次合并。。 建模假设 没有给出跨时间或跨层级的排斥规则；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 不等于理论不再依赖感性认识或实践检验。。

有限域见证 `{'formative_practice': True, 'theory_decisive': True}`。

Lean 定理 `q_06fca41cfc6f085e`。 [证书](certificates/BookLeanCertificates.lean)

### q_13a53f2aae43d2de · 同一性两方面比较省略了时间与对象关系

F8 / E2 / COUNTERMODEL · Conditioned coexistence and transformation

- MAO.CO.C16 · 矛盾论, BookLean DOM blocks 0086–0092 · 矛盾同一性包含彼此依存与可在条件下转换地位两种意义。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.CO.C17 · 矛盾论, BookLean DOM blocks 0098–0101 · 只有在所需具体条件下才能谈论两方面的现实转化；逻辑想象不提供实际转化。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- definition｜`coexist and necessary_conditions`｜仅记录有条件的共存这一面。。 建模假设 不将共同存在直接写成两个对象相等；整数或布尔量限制在模型 identity_conditions 登记的取值域。。 省略 不预设同一性意味着数值相等或同义。。
- definition｜`transformation and necessary_conditions`｜另记录条件下出现的可达转换。。 建模假设 未编码实际因果机制；整数或布尔量限制在模型 identity_conditions 登记的取值域。。 省略 各例的条件不一定能转为可计算变量。。

有限域见证 `{'coexist': False, 'necessary_conditions': True, 'transformation': True}`。

证书选择 necessary_conditions=true、transformation=true、coexist=false；三个布尔值没有把转化发生的前后时刻、两方面的共同过程和所需条件分别表达。《矛盾论》第5节 0086、0091–0092 对彼此依存和有条件转化有区分，且在一个统一体内讨论两方面。不能根据这项赋值得出有条件转化可脱离同一过程内的任何依存。保留为任意独立谓词可区分的编码诊断。

Lean 定理 `q_13a53f2aae43d2de`。 [证书](certificates/BookLeanCertificates.lean)

### q_300c7755481cb7b7 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Conditional historical prediction from 1938

- MAO.PW.C01 · 论持久战, BookLean DOM blocks 0007 · 作者把早期必败与速胜两种判断批评为片面，并诉诸已有十个月的经验。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C03 · 论持久战, BookLean DOM blocks 0056–0059 · 作者承认不利前途的可能性，同时认为存在实现解放的条件并作以这些条件为背景的展望。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)

- premise｜`possibility_a and possibility_b`｜文章承认两个结果在不同条件下是可能走向。。 建模假设 两布尔量表达可能性而非同时实际发生；整数或布尔量限制在模型 historical 登记的取值域。。 省略 不解读为所有路径中无条件保证同一结果。。
- target｜`implies(predicted_a, not possibility_b)`｜探针：有利条件下的预测会否排除其他条件下的不利可能性。。 建模假设 强读与原文承认另有可能走向分开。没有实际军事机制；整数或布尔量限制在模型 historical 登记的取值域。。 省略 十个月经验不能直接视作后期全部证据。。

有限域见证 `{'possibility_a': True, 'possibility_b': True, 'predicted_a': True}`。

Lean 定理 `q_300c7755481cb7b7`。 [证书](certificates/BookLeanCertificates.lean)

### q_4a0e5ce64e9527cb · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Two contradictions in two stages of one stable process

- MAO.CO.C09 · 矛盾论, BookLean DOM blocks 0048–0050 · 根本矛盾在同一过程终结以前仍然存在，但其他矛盾、激化程度和阶段性质可变化。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.CO.C12 · 矛盾论, BookLean DOM blocks 0068–0072 · 每个语境充分限定的阶段中，主要矛盾只有一个，而且不同阶段的主要矛盾可改变。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- premise｜`fundamental0 and fundamental1`｜将同一根本矛盾在两阶段持续存在作为模型前提。。 建模假设 变量记录根本矛盾是否继续存在；不规定它在该阶段都是主要的；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 根本性的判准需要解释。。
- target｜`a0 == a1`｜每个阶段仅在A、B两种候选中存在唯一主要矛盾，可以换位。。 建模假设 只有两个阶段；只跟踪两个候选；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。

有限域见证 `{'a0': False, 'a1': True, 'fundamental0': True, 'fundamental1': True}`。

Lean 定理 `q_4a0e5ce64e9527cb`。 [证书](certificates/BookLeanCertificates.lean)

### q_4db18342ed307715 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Practical test with an expected outcome

- MAO.PR.C04 · 实践论, BookLean DOM blocks 0010 · 认识通过社会实践检验；达到预想结果被列为得到证实的必要条件。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)
- MAO.PR.C07 · 实践论, BookLean DOM blocks 0019–0021 · 从此类材料形成正确概念需要材料充分而合实际，然后需加以整理。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- premise｜`adequate`｜用足够且符合实际的材料作正面控制。。 建模假设 材料充足与是否能够识别另一解释是不同指标；整数或布尔量限制在模型 trial 登记的取值域。。 省略 条件的必要性不能读作对所有推理的充分性。。
- target｜`implies(expected, validated)`｜互换证实条件方向的扰动。源文的可能强读还须回读和对照其他段落。。 建模假设 只给一个测试事件，未定义统计意义；整数或布尔量限制在模型 trial 登记的取值域。。 省略 暂无概率化证据理论；不把任意成功当成唯一解释。。

有限域见证 `{'adequate': True, 'expected': True, 'validated': False}`。

Lean 定理 `q_4db18342ed307715`。 [证书](certificates/BookLeanCertificates.lean)

### q_6e9a66554c661ac9 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Conditioned coexistence and transformation

- MAO.CO.C16 · 矛盾论, BookLean DOM blocks 0086–0092 · 矛盾同一性包含彼此依存与可在条件下转换地位两种意义。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)
- MAO.CO.C17 · 矛盾论, BookLean DOM blocks 0098–0101 · 只有在所需具体条件下才能谈论两方面的现实转化；逻辑想象不提供实际转化。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- definition｜`transformation and necessary_conditions`｜另记录条件下出现的可达转换。。 建模假设 未编码实际因果机制；整数或布尔量限制在模型 identity_conditions 登记的取值域。。 省略 各例的条件不一定能转为可计算变量。。
- target｜`implies(coexist and necessary_conditions, numerically_same)`｜探针：把相互依存误读为两项相等。。 建模假设 numerically_same是人为对比的另一谓词；整数或布尔量限制在模型 identity_conditions 登记的取值域。。 省略 不预设同一性意味着数值相等或同义。。

有限域见证 `{'coexist': True, 'necessary_conditions': True, 'numerically_same': False, 'transformation': True}`。

Lean 定理 `q_6e9a66554c661ac9`。 [证书](certificates/BookLeanCertificates.lean)

### q_9b9be7e63dab84fd · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Two parts of an abstract system

- MAO.PW.C02 · 论持久战, BookLean DOM blocks 0031–0035 · 作者认为不能把问题的一侧面或一时表现当成整个问题，要求作多面具体现实判断。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C04 · 论持久战, BookLean DOM blocks 0060–0062 · 作者反对凭任一正反因素单独解释总结果，也反对简单数因素个数推定其共同作用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)

- premise｜`observed_one and not complete_scope`｜仅观察一处而没有检查完整范围。。 建模假设 历史文本的认识论结构，抽象掉具体历史对象；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 原文的具体历史案例不作为一般公理。。
- target｜`implies(minor_bad and observed_one, system_bad)`｜用一个局部的已观察异常推出总体异常的扰动推理。。 建模假设 主体、尺度一致，缺失总体响应规则；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 仅形式化反对单因素或等权计数的推理形态。。

有限域见证 `{'complete_scope': False, 'minor_bad': True, 'observed_one': True, 'system_bad': False}`。

Lean 定理 `q_9b9be7e63dab84fd`。 [证书](certificates/BookLeanCertificates.lean)

### q_df2c1084ea0f8242 · 历史条件为假的赋值无法检验条件式预测

F8 / E2 / COUNTERMODEL · Conditional historical prediction from 1938

- MAO.PW.C01 · 论持久战, BookLean DOM blocks 0007 · 作者把早期必败与速胜两种判断批评为片面，并诉诸已有十个月的经验。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)
- MAO.PW.C03 · 论持久战, BookLean DOM blocks 0056–0059 · 作者承认不利前途的可能性，同时认为存在实现解放的条件并作以这些条件为背景的展望。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)

- premise｜`implies(extra_condition, predicted_a)`｜文章承认两个结果在不同条件下是可能走向。。 建模假设 两布尔量表达可能性而非同时实际发生；整数或布尔量限制在模型 historical 登记的取值域。。 省略 不解读为所有路径中无条件保证同一结果。。
- target｜`implies(predicted_a, not possibility_b)`｜探针：有利条件下的预测会否排除其他条件下的不利可能性。。 建模假设 强读与原文承认另有可能走向分开。没有实际军事机制；整数或布尔量限制在模型 historical 登记的取值域。。 省略 十个月经验不能直接视作后期全部证据。。

有限域见证 `{'extra_condition': False, 'possibility_b': True, 'predicted_a': True}`。

Lean 见证将 extra_condition 取 false，故条件预测前提自动成立，同时 predicted_a 被单独设为真。原引《论持久战》0056–0059 同时讨论若干前途及有利条件下的预测。这个实际赋值未使原文的有利情境成立，也未区分可能、预测和事后实际发生。保留为量词与模态抽象须改进的练习，排除出著作问题。

Lean 定理 `q_df2c1084ea0f8242`。 [证书](certificates/BookLeanCertificates.lean)

### q_09d954bf55cc41a3 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two parts of an abstract system

- MAO.PW.C04 · 论持久战, BookLean DOM blocks 0060–0062 · 作者反对凭任一正反因素单独解释总结果，也反对简单数因素个数推定其共同作用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)

- target｜`implies(minor_bad and observed_one, system_bad)`｜用一个局部的已观察异常推出总体异常的扰动推理。。 建模假设 主体、尺度一致，缺失总体响应规则；整数或布尔量限制在模型 local_global 登记的取值域。。 省略 仅形式化反对单因素或等权计数的推理形态。。

有限域见证 `{'minor_bad': True, 'observed_one': True, 'system_bad': False}`。

Lean 定理 `q_09d954bf55cc41a3`。 [证书](certificates/BookLeanCertificates.lean)

### q_2be960128ce7a5bc · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Conditioned coexistence and transformation

- MAO.CO.C16 · 矛盾论, BookLean DOM blocks 0086–0092 · 矛盾同一性包含彼此依存与可在条件下转换地位两种意义。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- target｜`implies(coexist and necessary_conditions, numerically_same)`｜探针：把相互依存误读为两项相等。。 建模假设 numerically_same是人为对比的另一谓词；整数或布尔量限制在模型 identity_conditions 登记的取值域。。 省略 不预设同一性意味着数值相等或同义。。

有限域见证 `{'coexist': True, 'necessary_conditions': True, 'numerically_same': False}`。

Lean 定理 `q_2be960128ce7a5bc`。 [证书](certificates/BookLeanCertificates.lean)

### q_372f216a42478e61 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Knowledge revision across two times

- MAO.PR.C09 · 实践论, BookLean DOM blocks 0024 · 理性认识用于实践并接受检验才完成文章要求的认识运动第二段。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- target｜`implies(reason0 and application0, verified1)`｜探针：有应用便足以确保后期已经完成检验这一过强读法。。 建模假设 规定一个有限时点，检验延迟和未完成被允许；整数或布尔量限制在模型 revision 登记的取值域。。 省略 所有学科是否共享具体的检验程序尚需解释。。

有限域见证 `{'application0': True, 'reason0': True, 'verified1': False}`。

Lean 定理 `q_372f216a42478e61`。 [证书](certificates/BookLeanCertificates.lean)

### q_633ec2fb474e9677 · 两种定义可以分离

F5 / E2 / COUNTERMODEL · Two contradictions in two stages of one stable process

- MAO.CO.C12 · 矛盾论, BookLean DOM blocks 0068–0072 · 每个语境充分限定的阶段中，主要矛盾只有一个，而且不同阶段的主要矛盾可改变。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- definition｜`a0 != b0 and a1 != b1 and a0 == a1`｜强解探针：要求同一个主要矛盾贯穿两个阶段。第4节写的是逐阶段唯一，故强解不是同等有力的原文解释。。 建模假设 作为量词次序的扰动对照；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。
- definition｜`a0 != b0 and a1 != b1`｜每个阶段仅在A、B两种候选中存在唯一主要矛盾，可以换位。。 建模假设 只有两个阶段；只跟踪两个候选；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。

有限域见证 `{'a0': False, 'a1': True, 'b0': True, 'b1': False}`。

Lean 定理 `q_633ec2fb474e9677`。 [证书](certificates/BookLeanCertificates.lean)

### q_7026152826309b76 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Practical test with an expected outcome

- MAO.PR.C04 · 实践论, BookLean DOM blocks 0010 · 认识通过社会实践检验；达到预想结果被列为得到证实的必要条件。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- target｜`implies(expected, validated)`｜互换证实条件方向的扰动。源文的可能强读还须回读和对照其他段落。。 建模假设 只给一个测试事件，未定义统计意义；整数或布尔量限制在模型 trial 登记的取值域。。 省略 暂无概率化证据理论；不把任意成功当成唯一解释。。

有限域见证 `{'expected': True, 'validated': False}`。

Lean 定理 `q_7026152826309b76`。 [证书](certificates/BookLeanCertificates.lean)

### q_72cc0c5701489c1b · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two contrasts each having two sides

- MAO.CO.C13 · 矛盾论, BookLean DOM blocks 0073–0074 · 主要方面在任何一个具体矛盾的两个方面内比较；主要矛盾在过程中诸矛盾之间比较。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- target｜`implies(aspect_left_of_a, kind_a_principal)`｜探针：只知A的某侧在A内部主要，能否推出A在过程层面主要。原文区分两个关系。。 建模假设 无跨层级桥接规则；整数或布尔量限制在模型 aspect_level 登记的取值域。。 省略 两层序关系不能无桥接规则混合。。

有限域见证 `{'aspect_left_of_a': True, 'kind_a_principal': False}`。

Lean 定理 `q_72cc0c5701489c1b`。 [证书](certificates/BookLeanCertificates.lean)

### q_8d9b9d09fd9205ac · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Knowledge revision across two times

- MAO.PR.C10 · 实践论, BookLean DOM blocks 0025–0026 · 既定阶段的实践检验可使该阶段认识告一段落，过程发展后则需继续认识。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)

- target｜`implies(verified0 and changed, verified1 and true1)`｜探针：旧阶段已验证在条件改变时能否自动迁移到新阶段。文章安排持续再检验。。 建模假设 不给验证成功和真值跨阶段的桥接假设；整数或布尔量限制在模型 revision 登记的取值域。。 省略 一些计划在实施中就会修改，不能强制每期均已证实。。

有限域见证 `{'changed': True, 'true1': False, 'verified0': True, 'verified1': False}`。

Lean 定理 `q_8d9b9d09fd9205ac`。 [证书](certificates/BookLeanCertificates.lean)

### q_e5e08916e41f4721 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Two contradictions in two stages of one stable process

- MAO.CO.C12 · 矛盾论, BookLean DOM blocks 0068–0072 · 每个语境充分限定的阶段中，主要矛盾只有一个，而且不同阶段的主要矛盾可改变。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- target｜`a0 == a1`｜每个阶段仅在A、B两种候选中存在唯一主要矛盾，可以换位。。 建模假设 只有两个阶段；只跟踪两个候选；整数或布尔量限制在模型 stage_principal 登记的取值域。。 省略 无跨全部阶段唯一不变的主矛盾承诺。。

有限域见证 `{'a0': False, 'a1': True}`。

Lean 定理 `q_e5e08916e41f4721`。 [证书](certificates/BookLeanCertificates.lean)

### q_ee721662503cd668 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Theory and practice, same study episode

- MAO.CO.C15 · 矛盾论, BookLean DOM blocks 0081–0082 · 文章把实践通常的主要地位与特定条件下理论起决定作用的判断并列。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)

- target｜`implies(formative_practice, not theory_decisive)`｜探针：从材料来自实践是否可推出理论在后期不能起决定作用。强读把不同层次合并。。 建模假设 没有给出跨时间或跨层级的排斥规则；整数或布尔量限制在模型 practice_theory 登记的取值域。。 省略 不等于理论不再依赖感性认识或实践检验。。

有限域见证 `{'formative_practice': True, 'theory_decisive': True}`。

Lean 定理 `q_ee721662503cd668`。 [证书](certificates/BookLeanCertificates.lean)

### q_f32131aa497454c8 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Conditional historical prediction from 1938

- MAO.PW.C01 · 论持久战, BookLean DOM blocks 0007 · 作者把早期必败与速胜两种判断批评为片面，并诉诸已有十个月的经验。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)

- target｜`implies(predicted_a, not possibility_b)`｜探针：有利条件下的预测会否排除其他条件下的不利可能性。。 建模假设 强读与原文承认另有可能走向分开。没有实际军事机制；整数或布尔量限制在模型 historical 登记的取值域。。 省略 十个月经验不能直接视作后期全部证据。。

有限域见证 `{'possibility_b': True, 'predicted_a': True}`。

Lean 定理 `q_f32131aa497454c8`。 [证书](certificates/BookLeanCertificates.lean)

### emp_31c8912e8099 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 社会性认识的来源

- MAO.PR.C01 · 实践论, BookLean DOM blocks 0006–0008 · 生产实践是认识发展的基本来源，其他社会实践也提供认识材料。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)


### emp_4435184fb151 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 长时段的人类认识发展

- MAO.PR.C03 · 实践论, BookLean DOM blocks 0009 · 作者把社会生产的发展和认识从较片面到较丰富的趋向联系起来。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)


### emp_74d493aa3006 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 发展中具体过程的真理含义

- MAO.PR.C12 · 实践论, BookLean DOM blocks 0029 · 作者区分具体阶段真理的相对性与长进程真理积累的设想。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)


### emp_7d5a8e3aca6c · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 认识与实践的循环总体

- MAO.PR.C13 · 实践论, BookLean DOM blocks 0031 · 文末把认识和实践描述为循环发展，并把每轮内容描述为提升。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193707.htm)


### emp_bbbf68a6cde3 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 1938文章对抗战初期论点的评价

- MAO.PW.C01 · 论持久战, BookLean DOM blocks 0007 · 作者把早期必败与速胜两种判断批评为片面，并诉诸已有十个月的经验。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)


### emp_ddf080f042bf · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 事物内部发展及外部关系

- MAO.CO.C02 · 矛盾论, BookLean DOM blocks 0010–0013 · 事物发展以内部矛盾为根据，外部条件可经内部根据发挥作用。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193708.htm)


### emp_f196ceb008d5 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 1938对中日战争预计的历史分期

- MAO.PW.C05 · 论持久战, BookLean DOM blocks 0066–0067 · 三阶段叙述以作者对过程长度和最终走向的估计为前提，属于历史预测。。[原文](https://www.marxists.org/chinese/maozedong/marxist.org-chinese-mao-193805b.htm)


