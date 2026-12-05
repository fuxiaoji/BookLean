# 上游复现记录

2026-12-05 在 Windows x86_64 使用 Git 2.55.0.windows.3、Python 3.10.6 和上游指定的 Lean 4.35.0 执行。运行证据与原样保存的 CC0 模块位于 [退休案例复现目录](reproduction/retirement/)。

## 已运行并验证

### Lexifina 退休账户案例

- 上游固定提交为 `b4d1fe5a9cfb796d1daa43c01d5d9dc447c53a5e`。通过 `git clone --depth 1 --filter=tree:0 --no-checkout --no-tags`，再用 `git sparse-checkout set lean-proofs`，从该提交定位归档案例。未初始化各国法条或当前税收模型子模块。该稀疏检出包含 `lean-proofs` 内部分体量较大的历史归档，Git pack 实测约 191.46 MiB。交付时只保留本次实际运行的四个模块和根仓许可，通过 `git show <commit>:<path>` 逐文件按原字节提取。
- Lean 使用 v4.35.0 官方 Windows 发布包 `lean-4.35.0-windows.tar.zst`，SHA-256 为 `893fde3f52b48c647e3edcf33844cbb61f8ef70fcd88e0536bfc83f29844081e`。运行的 Lean 提交为 `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`。案例使用 Lean 核心与 Std，未下载 Mathlib 以复跑该案例，也未运行第三方安装脚本。[官方发行版](https://github.com/leanprover/lean4/releases/tag/v4.35.0) · [输入哈希](reproduction/retirement/upstream.json)
- 新建只注册所需模块的 Lake 配置。纯证明模块先构建。上游 `Search.lean` 独立运行，其 `#eval` 输出的深度 5 树写入本项目的局部 `tools/out`。原样的四个模块各自保持哈希，新增 `Recheck.lean` 重新写出固定起点的两个待验性质。[重陈述的目标](reproduction/retirement/Recheck.lean)

| 已执行命令 | 结果 | 证据 |
| --- | --- | --- |
| `lake env lean --version` | 固定版命中，退出 0 | [工具版本](reproduction/retirement/logs/01-toolchain.log) |
| `lake build` | `Rules`、`Theorems`、`Found`、`Recheck` 构建成功。无缓存隔离目录构建耗时 3.984 秒，已有缓存时为 0.203 秒。 | [无缓存构建](reproduction/retirement/logs/00-fresh-build.log) · [复跑构建](reproduction/retirement/logs/02-build.log) |
| `lake env lean Recheck.lean` | 10 个 `#print axioms` 均有输出。依赖为 `propext`、`Classical.choice`、`Quot.sound` 的子集，三个具体证书的依赖为空。 | [逐定理公理输出](reproduction/retirement/logs/03-axioms.log) |
| `lake env leanchecker --fresh Recheck` | 退出码 0，82.094 秒。该工具成功时无 stdout/stderr，退出码记录在运行摘要。 | [重检输出](reproduction/retirement/logs/04-kernel-recheck.log) · [命令与退出码](reproduction/retirement/logs/summary.json) |
| `lake env lean USTax/Retirement/Search.lean` | 上游五个条件均执行，24.453 秒。运行时生成的树包含 47,653 个节点（含根）。其逐层计数、SHA-256 和全部五组的搜索输出可供核验。 | [搜索输出](reproduction/retirement/logs/05-search.log) · [运行摘要](reproduction/retirement/logs/summary.json) |

| 原搜索条件 | 深度 6 累计新状态 | 首次达到该组最佳的深度 | 零新增应税纳入额时，模型内 Roth 余额增量 |
| --- | ---: | ---: | ---: |
| 全动作 | 345,075 | 5 | 77,000 美元 |
| 禁止 IRA 转入 401(k) | 105,261 | 2 | 70,000 美元 |
| 禁止 401(k) 税后缴款和计划内 Roth 转入 | 34,122 | 3 | 7,000 美元 |
| 同上一组并禁止 IRA 转入 401(k) | 6,979 | 0（初始状态） | 0 美元 |
| 收入降到 140,000 美元且同样禁用两种 401(k) 税后动作 | 37,421 | 1 | 7,000 美元 |

第一组恢复了上游已知的五步见证。`BookLean.Retirement.concrete` 还核验在相同起点上直接向 Roth IRA 缴入 7,000 的动作被拒。`BookLean.Retirement.ceiling` 要求动作序列合规且终态新增应税纳入额为零，证明任意长度动作列表的 Roth 余额都不超过 77,000 美元。第 4 组有限搜索找到新增应税纳入额 6,543 美元的方案，`Found.without_roll_in` 重算该数值。`no_escape` 另外给出更强前提下的守恒结论，要求排除 roll-in 与 deferral 且 IRA 最终清空。两个不同量化范围须分别引用。[原始证明与假设](https://github.com/lexifina/global-law/blob/b4d1fe5a9cfb796d1daa43c01d5d9dc447c53a5e/lean-proofs/tax/archive/us-tax/USTax/Retirement/Theorems.lean)

语义核对中，`Acct.taxed` 累计的是纳入总收入的金额。模型使用 2025 税年指数调整、单一纳税人、无增长、能接受特定动作的雇主计划和按次分摊。 `income_limit_void` 中阈值假设实际是 `dedHi ≤ magi`。要同时断言直接 Roth 动作被禁，还需 `rothHi ≤ magi`，复现固定起点满足这一条件。博客也记录了按次分摊与法定年底取值的差异。上述结果作为已知正控制与模型解释边界，整套现行法规的忠实度未经本次测试。[2025 年阈值来源](https://www.irs.gov/pub/irs-drop/n-24-80.pdf) · [上游范围说明](https://lexifina.com/blog/searching-the-tax-code-for-loopholes)

### Kavanagh 两节静态检查

固定提交为 `c666da3ccd0ce0e6c00cb0a3dc77f9984066f3d1`。浅克隆使用 `--filter=blob:none --no-checkout --no-tags`。稀疏检出暴露 `tools/`、`scripts/`、`src/Common/`、§1、§61 和项目配置。Git pack 约 210.01 KiB。

实际导入上游依赖分析、矛盾候选和漏洞扫描器，在 §1 与 §61 上得到 0 对矛盾候选、0 条模式告警、56 条扫描器计入的引用匹配。依赖分析器从两节各得到 0 个去自引用后目标。两套计数使用不同模式和分母。零告警只是静态工具结果，例如同一修订的 §61 仍含两个 `sorry`。本测试未登录 Aristotle 服务，未运行上游整库 Lean 构建，也未复现其全库统计的语义覆盖率。[运行输出](reproduction/kavanagh_smoke.log) · [本地运行器](reproduction/kavanagh_smoke.py)

## 阅读与复现边界

- 源码阅读包括 USLM 条文及引文抽取、退休状态空间与证明、跨国共同输入输出协议、已知项目目录、生成证书和审查输入，以及 Kavanagh 的批处理、证明集成、依赖图、候选扫描与逐模块构建。
- 仅阅读 Lexifina 关于美国全税法、五国、202 个税制模型和上千个候选的原始报告。这些跨国全量搜索和第三方税务计算器比对不在本次运行范围。
- 退休案例重放使用 Lean 自带的 `leanchecker`。未执行 `comparator` 沙箱或外部内核。原文审查限于任务相关的模型声明、源码和上游的解释边界。本次未邀请税务专家。

## 复跑

下载或用 Elan 选择 Lean v4.35.0，进入 `research/reproduction/retirement`。由项目 `lean-toolchain` 固定匹配的版本。若操作系统已有解压好的发行版，把其 Lake 可执行文件的绝对路径传入 `--lake`。

```powershell
python reproduce.py --logs replay-logs
```

若只重取精确复现需要的上游文件，可按 `upstream.json` 的固定 revision 和路径从 Git 获取 blob。启动器用登记的 SHA-256 核对这些文件，然后执行构建、axiom 检查、内核重放和原样搜索。压缩包无需携带 Lean 发行版、`.lake` 及可由搜索生成的树。

Kavanagh 的复查步骤使用独立路径，命令从 BookLean 根目录运行。

```powershell
$tax = Join-Path $env:TEMP 'BookLean-Kavanagh-Replay'
git clone --depth 1 --filter=blob:none --no-checkout --no-tags https://github.com/kavanaghpatrick/us-tax-code-lean $tax
git -C $tax sparse-checkout set --no-cone '/tools/' '/src/TaxCode/Section1.lean' '/src/TaxCode/Section61.lean'
git -C $tax checkout c666da3ccd0ce0e6c00cb0a3dc77f9984066f3d1
python -X utf8 research/reproduction/kavanagh_smoke.py $tax
```

若远端默认分支之后更新，用 `git -C $tax fetch --depth 1 origin c666da3ccd0ce0e6c00cb0a3dc77f9984066f3d1` 取回固定修订再检出。
