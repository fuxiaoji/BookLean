# Convex Optimization · BookLean 审计

Stephen Boyd and Lieven Vandenberghe · Cambridge University Press (2004); Stanford author-hosted edition PDF

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'total_chapters': 1, 'read_chapters': 1, 'scanned_fraction': 1.0, 'basis': 'One held-out excerpt only: §4.2.3 on printed pp.139–140, PDF physical pages 153–154.'} |
| claims | 6 |
| concepts | 5 |
| claim_types | {'conditional': 6} |
| eligible_claims | 4 |
| attempted_claims | 4 |
| compiled_claims | 4 |
| source_reviewed_claims | 0 |
| verified_queries | 16 |
| query_statuses | {'COMPATIBLE': 3, 'PROVED': 5, 'COUNTERMODEL': 8} |
| query_count | 16 |
| enumerated_queries | 16 |
| solver_calls | 67 |
| solver_seconds | 0.104 |
| lean_seconds | 3.697 |
| potential_issue_clusters | 3 |
| lean_issue_clusters | 3 |
| reviewed_issue_clusters | 0 |
| known_disputes | 0 |
| novelty_candidates | 0 |
| formalization_errors | 0 |
| unresolved | 3 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E2': 10} |

## 独立原文复核通过的发现

本次运行的独立原文复核通过数为 0。

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_0cade28c844f97f0 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · One feasible pair under first-order support

- BV.OPT.01 · printed p.139, §4.2.3, equation (4.20) · A differentiable convex objective dominates its first-order affine support at a domain point.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)
- BV.OPT.02 · printed p.139, §4.2.3, equation (4.21) and first proof paragraph · For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- premise｜`fy >= fx + d`｜Use integer objective values fx, fy and the directional linear term d.。 建模假设 Examine one candidate pair; f values and d have bounded integral representatives.。 省略 The convexity-to-support theorem is assumed in this finite abstraction.。
- target｜`fy >= fx`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。

有限域见证 `{'d': -1, 'fx': 0, 'fy': -1}`。

Lean 定理 `q_0cade28c844f97f0`。 [证书](certificates/BookLeanCertificates.lean)

### q_5f28a740319d9c0b · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · One feasible pair under first-order support

- BV.OPT.01 · printed p.139, §4.2.3, equation (4.20) · A differentiable convex objective dominates its first-order affine support at a domain point.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)
- BV.OPT.02 · printed p.139, §4.2.3, equation (4.21) and first proof paragraph · For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- premise｜`d >= 0`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。
- premise｜`fy >= fx + d`｜Use integer objective values fx, fy and the directional linear term d.。 建模假设 Examine one candidate pair; f values and d have bounded integral representatives.。 省略 The convexity-to-support theorem is assumed in this finite abstraction.。
- target｜`fy >= fx`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。

Lean 定理 `q_5f28a740319d9c0b`。 [证书](certificates/BookLeanCertificates.lean)

### q_826e357a4c61c4dc · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · Boundary point of a constrained convex scalar quadratic

- BV.OPT.02 · printed p.139, §4.2.3, equation (4.21) and first proof paragraph · For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)
- BV.OPT.05 · printed p.139, §4.2.3 paragraph after (4.21), Figure 4.2 · A constrained optimum may have a nonzero gradient and a supporting hyperplane to X.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- premise｜`grad == 2`｜Use the convex 1-D objective f(t)=(t+1)² on the nonnegative half-line, formally checking integer test points t∈{0,1,2} with candidate x=0 and derivative 2.。 建模假设 Parameter y ranges over {0,1,2}; candidate is 0. No differentiability claim is taken from a finite set by itself.。 省略 The positive certificate is finite. The model formula derives from the stated ambient real polynomial.。
- target｜`(y+1)*(y+1) >= 1`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。

Lean 定理 `q_826e357a4c61c4dc`。 [证书](certificates/BookLeanCertificates.lean)

### q_2da6847efee1845b · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · Boundary point of a constrained convex scalar quadratic

- BV.OPT.02 · printed p.139, §4.2.3, equation (4.21) and first proof paragraph · For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- target｜`(y+1)*(y+1) >= 1`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。

Lean 定理 `q_2da6847efee1845b`。 [证书](certificates/BookLeanCertificates.lean)

### q_3671076ad997fade · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · Boundary point of a constrained convex scalar quadratic

- BV.OPT.05 · printed p.139, §4.2.3 paragraph after (4.21), Figure 4.2 · A constrained optimum may have a nonzero gradient and a supporting hyperplane to X.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- premise｜`grad == 2`｜Use the convex 1-D objective f(t)=(t+1)² on the nonnegative half-line, formally checking integer test points t∈{0,1,2} with candidate x=0 and derivative 2.。 建模假设 Parameter y ranges over {0,1,2}; candidate is 0. No differentiability claim is taken from a finite set by itself.。 省略 The positive certificate is finite. The model formula derives from the stated ambient real polynomial.。
- target｜`implies((y+1)*(y+1) >= 1, grad == 0)`｜Use the convex 1-D objective f(t)=(t+1)² on the nonnegative half-line, formally checking integer test points t∈{0,1,2} with candidate x=0 and derivative 2.。 建模假设 Parameter y ranges over {0,1,2}; candidate is 0. No differentiability claim is taken from a finite set by itself.。 省略 The positive certificate is finite. The model formula derives from the stated ambient real polynomial.。

有限域见证 `{'grad': 2, 'y': 0}`。

Lean 定理 `q_3671076ad997fade`。 [证书](certificates/BookLeanCertificates.lean)

### q_40f8d87a9786f82d · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · One feasible pair under first-order support

- BV.OPT.02 · printed p.139, §4.2.3, equation (4.21) and first proof paragraph · For a feasible candidate, nonnegative objective derivative toward every feasible point suffices for optimality.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- target｜`fy >= fx`｜Take one arbitrary feasible pair and check the inequality for that pair.。 建模假设 The pair is already in X.。 省略 A finite set of scalar values replaces an arbitrary Euclidean function.。

有限域见证 `{'fx': 0, 'fy': -1}`。

Lean 定理 `q_40f8d87a9786f82d`。 [证书](certificates/BookLeanCertificates.lean)

### q_814103fd95954357 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · Boundary point of a constrained convex scalar quadratic

- BV.OPT.05 · printed p.139, §4.2.3 paragraph after (4.21), Figure 4.2 · A constrained optimum may have a nonzero gradient and a supporting hyperplane to X.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

- target｜`implies((y+1)*(y+1) >= 1, grad == 0)`｜Use the convex 1-D objective f(t)=(t+1)² on the nonnegative half-line, formally checking integer test points t∈{0,1,2} with candidate x=0 and derivative 2.。 建模假设 Parameter y ranges over {0,1,2}; candidate is 0. No differentiability claim is taken from a finite set by itself.。 省略 The positive certificate is finite. The model formula derives from the stated ambient real polynomial.。

有限域见证 `{'grad': 1, 'y': 0}`。

Lean 定理 `q_814103fd95954357`。 [证书](certificates/BookLeanCertificates.lean)

### q_9add6012a16594ac · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · One comparison in a differentiable scalar quadratic

- BV.OPT.04 · printed p.140, §4.2.3, Unconstrained problems, equation (4.22) · For the unconstrained differentiable convex problem, optimality and zero gradient are equivalent.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=154)

- target｜`implies(q == 0, p + 2*q >= 0)`｜Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.。 建模假设 p and q are bounded integers; q=0 represents stationarity at x=0.。 省略 This proves a finite algebraic projection, not the continuous necessity theorem.。

有限域见证 `{'p': -1, 'q': 0}`。

Lean 定理 `q_9add6012a16594ac`。 [证书](certificates/BookLeanCertificates.lean)

### q_b0a50efc4152925c · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · One comparison in a differentiable scalar quadratic

- BV.OPT.04 · printed p.140, §4.2.3, Unconstrained problems, equation (4.22) · For the unconstrained differentiable convex problem, optimality and zero gradient are equivalent.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=154)

- premise｜`q == 0`｜Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.。 建模假设 p and q are bounded integers; q=0 represents stationarity at x=0.。 省略 This proves a finite algebraic projection, not the continuous necessity theorem.。
- target｜`implies(q == 0, p + 2*q >= 0)`｜Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.。 建模假设 p and q are bounded integers; q=0 represents stationarity at x=0.。 省略 This proves a finite algebraic projection, not the continuous necessity theorem.。

有限域见证 `{'p': -1, 'q': 0}`。

Lean 定理 `q_b0a50efc4152925c`。 [证书](certificates/BookLeanCertificates.lean)

### q_cbb790cbc15aee4a · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · One comparison in a differentiable scalar quadratic

- BV.OPT.04 · printed p.140, §4.2.3, Unconstrained problems, equation (4.22) · For the unconstrained differentiable convex problem, optimality and zero gradient are equivalent.。[原文](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=154)

- premise｜`p >= 0`｜Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.。 建模假设 p and q are bounded integers; q=0 represents stationarity at x=0.。 省略 This proves a finite algebraic projection, not the continuous necessity theorem.。
- target｜`implies(q == 0, p + 2*q >= 0)`｜Use x=0 in f(y)=p·y²/2+q·y and one comparison y=1. Convexity, p≥0, can be included or deliberately deleted in the search.。 建模假设 p and q are bounded integers; q=0 represents stationarity at x=0.。 省略 This proves a finite algebraic projection, not the continuous necessity theorem.。

Lean 定理 `q_cbb790cbc15aee4a`。 [证书](certificates/BookLeanCertificates.lean)

