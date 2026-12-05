# 留出文本前向测试

独立于核心开发的执行 Agent 用冻结版 BookLean 审计 Boyd 与 Vandenberghe 的 *Convex Optimization* §4.2.3。样本为 Cambridge University Press 2004 年版中印刷页 139–140，在作者托管的 714 页 PDF 中分别是第 153、154 页。该样本在核心冻结后登记。作者网站说明版权归 Cambridge University Press，该社同意作者在线提供。 [作者页面](https://web.stanford.edu/~boyd/cvxbook/) · [公开 PDF](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=153)

## 输入与流程

1. 用 pypdf 6.20.1 从原 PDF 取物理页 153、154 到本地临时文件，先后运行冻结版 ingest.py、segment.py。页内共提取 5,415 字符，得到 2 个有页定位的块及 2 个分段。Poppler 渲染两页，对照 Figure 4.2、公式 (4.20)–(4.22) 和跨页证明。自动分段未识别 PDF 小节标题，登记时以图像及印刷页补证；域、导数和上下标也以视觉对照为准。
2. 执行 Agent 读取提取段，登记 5 个共享概念及 6 条命题。4 条进入 3 个有限模型，实数线段的反向证明和矩阵正定的一般结论保留为 deferred。命题、假设、源定位和模型表达式都在 [Theory IR](../corpora/holdout/corpus.json)。原 PDF 哈希、页块定位、渲染和分段数据见 [来源记录](../corpora/holdout/source_scan.json)。
3. 注册验证通过，随后使用与四本著作相同的 BookLean CLI，以 Quick、查询预算 24、启用独立内核重放运行。运行配置的 11 项脚本 SHA-256 与 [预先冻结清单](frozen_v1.json) 逐项一致。留出测试新增的工件只有材料登记、结果及本报告。所有 16 项候选查询花费 67 次 Z3 检查，求解记录累计 0.104 秒。摄取 0.495 秒，分段 0.105 秒。主机模型的输入 token 与内部推理资源未提供可独立重放或审计的计数。

## 验证结果

16 项查询生成 21 个 Lean 定理，全部通过自动验证。结果包括 5 项有界蕴含、8 项对删减前提或扩大范围的探针反例、3 项前提相容见证。已编译的注册命题数为 4。生成的证明仅用标准依赖 propext 与 Quot.sound，未检出自定义公理。Lean 4.29.0 对候选文件的初次检查耗时 1.772 秒，lake build 1.925 秒，leanchecker --fresh 独立重放 87.530 秒且退出码为 0。整个 CLI 首次运行用时 91.742 秒。见 [验证记录](../runs/holdout-67648adaff9c/certificates/verification.json) 和 [统一报告](../runs/holdout-67648adaff9c/audit.md)。

## 已定位的对照

| 搜索案例 | 代表查询 | 有界结果与解读 |
|---|---|---|
| 由仿射下界推出成对最优性 | q_5f28a740319d9c0b | 两个前提共同使用时不存在反例，另有前提相容见证。值差下界及非负方向项都是正对照条件。 |
| 只保留一阶下界 | q_0cade28c844f97f0 | f(x)=0、f(y)=−1、线性方向项=−1；仍有下界，但不能推出成对最优性。 |
| 凸性限定与驻点 | q_cbb790cbc15aee4a、q_b0a50efc4152925c | 限定 p≥0 时，标量二次函数在 q=0 时满足对 f(1)≥f(0) 的检查。移走凸性可得 p=−1、q=0，驻点不保证该比较。 |
| 约束边界不要求零梯度 | q_2da6847efee1845b、q_3671076ad997fade | 对 f(y)=(y+1)²，候选 x=0 在探针 y∈{0,1,2} 上最优，但其真实环境梯度为 2。将无约束零梯度结论移到这个边界会导致反例。 |

这些是已知正确结论和假设删除条件的留出对照。拟合于同一函数的边界见证选用了包含真实梯度等式 grad=2 的查询。其余省略该等式的探针可能返回与这个函数不符的梯度值，仍可用于暴露编码中缺了哪些约束。检验范围为显式有限域。凸性与一阶下界的数学关系在模型中由教材给出。实数任意维度的导数、线段极限及支持超平面证明未由该组证书重建。

本轮由一名独立于核心开发的试用执行 Agent 登记新材料并操作工具。没有额外 Agent 对该注册做独立源文判决，独立语义复核及已确认原著问题均为 0。前向测试检验的是同一工作流能否接受一个未见过的论证并生成可检结果。连续优化中需要任意实数、任意维度与导数的部分超出此次验证。

## 重放

原 PDF 只放在本地私有目录。pypdf 应以从零起算的页索引 152、153 生成 2 页 PDF。用 ingest.py 将它转为 source JSON，再用 segment.py 将该 JSON 转为 segments JSON。登记数据可通过 python corpora/holdout/register.py 生成。随后执行 python skills/booklean/scripts/audit.py corpora/holdout/corpus.json runs --mode quick --limit 24 --kernel-replay。原始运行路径和查询、证书均固定于 [holdout-67648adaff9c](../runs/holdout-67648adaff9c/)。
