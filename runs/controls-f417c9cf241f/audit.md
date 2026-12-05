# 合成对照 · BookLean 审计

BookLean · 1.0

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'basis': '合成案例', 'read_chapters': 8, 'scanned_fraction': 1, 'total_chapters': 8} |
| claims | 21 |
| concepts | 8 |
| claim_types | {'conditional': 21} |
| eligible_claims | 21 |
| attempted_claims | 21 |
| compiled_claims | 21 |
| source_reviewed_claims | 0 |
| verified_queries | 29 |
| query_statuses | {'COUNTERMODEL': 16, 'INCONSISTENT': 1, 'COMPATIBLE': 11, 'PROVED': 1} |
| query_count | 29 |
| enumerated_queries | 29 |
| solver_calls | 133 |
| solver_seconds | 0.131 |
| lean_seconds | 1.665 |
| potential_issue_clusters | 7 |
| lean_issue_clusters | 7 |
| reviewed_issue_clusters | 0 |
| known_disputes | 0 |
| novelty_candidates | 0 |
| formalization_errors | 0 |
| unresolved | 5 |
| verified_inference_clusters | 0 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E2': 13} |

## 独立原文复核通过的发现

本次运行的独立原文复核通过数为 0。

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_1a51ec6b9eeae769 · 有限域冲突候选

F1 / E2 / INCONSISTENT · crosschapter

- control.crosschapter.c1 · crosschapter §1 · 同一期计划给甲至少两份资源。。本地原文
- control.crosschapter.c2 · crosschapter §3 · 同一期计划给乙至少两份资源。。本地原文
- control.crosschapter.c3 · crosschapter §9 · 同一期计划给二人的资源总额不超过三份。。本地原文

- premise｜`a >= 2`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- premise｜`b >= 2`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- premise｜`a + b <= 3`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

删去冲突集任一条件后，均有 Lean 验证的相容见证。

Lean 定理 `q_1a51ec6b9eeae769`。 [证书](certificates/BookLeanCertificates.lean)

### q_a68ad11780ade2c2 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · exception

- control.exception.c1 · exception §1 · 若申请登记且没有例外，申请允许继续。。本地原文
- control.exception.c2 · exception §1 · 这份申请已登记。。本地原文
- control.exception.c3 · exception §1 · 这份申请一定允许继续。。本地原文

- premise｜`implies(p and not e, q)`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- premise｜`p`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'e': True, 'p': True, 'q': False}`。

Lean 定理 `q_a68ad11780ade2c2`。 [证书](certificates/BookLeanCertificates.lean)

### q_ae38cc86d32e3220 · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · correct

- control.correct.c1 · correct §1 · 每个练习样本中，登记审批后即有登记标签。。本地原文
- control.correct.c2 · correct §1 · 这个样本获批。。本地原文
- control.correct.c3 · correct §1 · 这个样本有登记标签。。本地原文

- premise｜`implies(p, q)`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- premise｜`p`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

Lean 定理 `q_ae38cc86d32e3220`。 [证书](certificates/BookLeanCertificates.lean)

### q_f4a917a084686e1d · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · direction

- control.direction.c1 · direction §1 · 在这个简单模型中，系统重启会清除暂存状态。。本地原文
- control.direction.c2 · direction §1 · 暂存状态已清除。。本地原文
- control.direction.c3 · direction §1 · 系统必定重启过。。本地原文

- premise｜`implies(t, e)`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- premise｜`e`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`t`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'e': True, 't': False}`。

Lean 定理 `q_f4a917a084686e1d`。 [证书](certificates/BookLeanCertificates.lean)

### q_08f072104c24ca5b · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · correct

- control.correct.c1 · correct §1 · 每个练习样本中，登记审批后即有登记标签。。本地原文
- control.correct.c3 · correct §1 · 这个样本有登记标签。。本地原文

- premise｜`implies(p, q)`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'p': False, 'q': False}`。

Lean 定理 `q_08f072104c24ca5b`。 [证书](certificates/BookLeanCertificates.lean)

### q_73b9833378381998 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · missing

- control.missing.c1 · missing §1 · 登记审批后即有登记标签。。本地原文
- control.missing.c2 · missing §1 · 这个样本有登记标签。。本地原文

- premise｜`implies(p, q)`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'p': False, 'q': False}`。

Lean 定理 `q_73b9833378381998`。 [证书](certificates/BookLeanCertificates.lean)

### q_d5326c1d35dab0a6 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · quantifier

- control.quantifier.c1 · quantifier §1 · 甲乙中至少一位认可该条件。。本地原文
- control.quantifier.c2 · quantifier §1 · 甲乙都认可该条件。。本地原文

- premise｜`a or b`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- target｜`a and b`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'a': False, 'b': True}`。

Lean 定理 `q_d5326c1d35dab0a6`。 [证书](certificates/BookLeanCertificates.lean)

### q_daa973dc537317ce · 两种定义可以分离

F5 / E2 / COUNTERMODEL · definition

- control.definition.c1 · definition §1 · 有效申请指对所有人公开且材料齐全的申请。。本地原文
- control.definition.c2 · definition §2 · 有效申请指所有材料齐全的申请。。本地原文

- definition｜`open and specific`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。
- definition｜`specific`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'open': False, 'specific': True}`。

Lean 定理 `q_daa973dc537317ce`。 [证书](certificates/BookLeanCertificates.lean)

### q_2444888da24bb0c3 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · direction

- control.direction.c3 · direction §1 · 系统必定重启过。。本地原文

- target｜`t`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'t': False}`。

Lean 定理 `q_2444888da24bb0c3`。 [证书](certificates/BookLeanCertificates.lean)

### q_2fb96ce823c84ac6 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · exception

- control.exception.c3 · exception §1 · 这份申请一定允许继续。。本地原文

- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'q': False}`。

Lean 定理 `q_2fb96ce823c84ac6`。 [证书](certificates/BookLeanCertificates.lean)

### q_81f13bafbe481435 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · missing

- control.missing.c2 · missing §1 · 这个样本有登记标签。。本地原文

- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'q': False}`。

Lean 定理 `q_81f13bafbe481435`。 [证书](certificates/BookLeanCertificates.lean)

### q_a33543ceccd052f3 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · quantifier

- control.quantifier.c2 · quantifier §1 · 甲乙都认可该条件。。本地原文

- target｜`a and b`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'a': False, 'b': False}`。

Lean 定理 `q_a33543ceccd052f3`。 [证书](certificates/BookLeanCertificates.lean)

### q_f85bb7274a173339 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · correct

- control.correct.c3 · correct §1 · 这个样本有登记标签。。本地原文

- target｜`q`｜按照记录的测试命题。 建模假设 见模型域。 省略 见原文范围。

有限域见证 `{'q': False}`。

Lean 定理 `q_f85bb7274a173339`。 [证书](certificates/BookLeanCertificates.lean)

