# BookLean V1.0

BookLean 用宿主 Agent 阅读原文和编写 Theory IR，随后自动生成有语境联系的查询，运行 Z3 搜索，把有限模型或无解结论写成可构建的 Lean 证书。独立复核把证书与原文逐项对齐。宿主的文件工具与模型即可完成语义阶段。

科研验收包包含 [科研验收报告](reports/BookLean_V1_Research_Report.md)、[四部书来源清单](corpora/sources.md)、[对照协议](experiments/protocol.md) 和 [原项目复现](research/reproduction_log.md)。Skill 包包含可独立重放的合成控制样例。

## 安装和调用

Codex 中将 `skills/booklean` 目录复制到用户技能目录 `~/.codex/skills/booklean`。当前机器的安装路径是 `C:\Users\fwj\.codex\skills\booklean`。在已发现技能的 Codex 聊天中输入“使用 $booklean 深度审计我提供的 PDF，按原文页码复核发现”。也可将 Skill 文件路径交给宿主读取。Windows 安装完成后的文件系统与 CLI 已核验，宿主的技能列表可能在下一次刷新时更新。

Python 3.10+ 与 Lean/Lake 4.29.0 是确定性阶段的运行环境。用官方 Elan 安装 `leanprover/lean4:v4.29.0` 后将其设为终端当前工具链，或将此版本的官方二进制目录放到 PATH。运行目录自带 `lean-toolchain`。保留多个 Lean 版本时，用 `BOOKLEAN_LEAN` 和 `BOOKLEAN_LAKE` 指向匹配的可执行文件。Windows 上本项目的官方二进制和下载数据在 `.local`，压缩包中不分发。

```powershell
python -m pip install -r skills/booklean/requirements.txt
python skills/booklean/scripts/validate_registry.py experiments/controls/corpus.json
python skills/booklean/scripts/audit.py experiments/controls/corpus.json runs --mode deep --limit 120 --kernel-replay
```

同一命令会复用搜索检查点与已验证证书，输入、核心脚本或选项变更生成新运行目录。跨机复查可在相同工具版本上对已保存的证书运行 `lake build` 和 `lake env leanchecker --fresh BookLeanCertificates`。

## 从新文本开始

```powershell
python skills/booklean/scripts/ingest.py .local/source.pdf .local/source-index.json --title "作品" --author "作者" --edition "版次" --language zh --rights "用户持有并授权本地研究"
python skills/booklean/scripts/segment.py .local/source-index.json .local/source-chunks.json
```

将分块结果交给宿主 Agent，按 [Skill](skills/booklean/SKILL.md) 和 [Theory IR](skills/booklean/references/formalization.md) 提取命题、概念和适合建模的公式。PDF 会保留物理页、提取质量提示和图像标记，对扫描页需要提供 OCR 层。EPUB 按 spine 排序。Markdown、TXT 和 HTML 保留相应的章节与块定位。HTML 可以接收用户授权访问的 URL，站点目录的抓取范围由宿主明确选择。

Quick 审计用于全量可获得正文的索引及精选论证验证。Deep 增加组合深度、附加假设检验和原文独立复核。CLI 的 `--through` 支持分阶段执行。要纳入审查意见，使用 `python skills/booklean/scripts/summarize_findings.py RUN_DIR --review REVIEW_JSON`。独立模型阶段和审查写在宿主任务里，CLI 可在离线环境对现有 IR 重放定量结果。

## Lean 模块

在 `lean` 运行 `lake build` 编译公共状态、规范逻辑表示和成本校准。自动生成的证书使用 Lean 核心及小型有限整型或布尔域。扩展工程 `lean/mathlib` 固定 Mathlib 提交，供实数、优化与有限概率表达使用。从该目录运行 `lake exe cache get --skip-proofwidgets Mathlib.Data.Real.Basic` 及 `lake build`。该 CLI 扩展不使用 ProofWidgets 的网页资源。扩展的实测状态以科研报告为准。

## 再现本轮

查看 [运行清单](runs/index.json) 的固定预算、路径及语义复核文件。运行 `python experiments/controls.py` 冻结合成材料，再按清单重跑其审计。用 `python experiments/compare.py CONTROLS_RUN_DIR` 复现 B/C 与 BookLean 计分。A 组的盲审原始答卷已保存在实验目录。

下载数据、书籍完整正文、Lean 发行包、Mathlib 缓存与应用状态均保存在本机。科研验收包包含经过筛选的来源索引、实际用于实验的释义、证书与日志。
