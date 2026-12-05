# BookLean V2 Logic Atlas

在解压后的 `atlas/site` 中用浏览器打开 `index.html`。同目录的 `capital.html`、`mao.html`、`hayek.html`、`micro.html` 分别可离线打开。依赖和数据嵌在 HTML 中。 [科研报告](reports/V2/BookLean_V2_Research_Report.md)

左栏从目录进入章节和原文定位。中间可切换全书、理论、论证和 Lean 证明视图。右栏查看原文释义、复核、目标及证明项。联合前提经独立节点连接，《资本论》的模型菜单保留 V1 原始错误和修复结果。

## 复现

V2 复用 V1 的 Python 依赖及 Lean 4.29.0。LogicBench 使用 SciPy 和 scikit-learn。E2E 检查使用 Playwright 和本机 Edge。实数模块接在 V1 固定的 Mathlib 提交上。

带冻结数据的完整复现从科研验收包的解压根目录运行。单独使用 Skill 包时，可用自己的完整审计目录运行自定义导出，或先运行 `python -m benchmark.logicbench --freeze` 生成合成基准。使用 `BOOKLEAN_LEAN` 指定 Lean 4.29.0 的绝对路径可覆盖默认查找路径。

```powershell
python -m pip install -r requirements-v2.txt
python -m atlas.build.lean_export
python -m atlas.build.data
python -m metrics.run
python -m metrics.certify
python -m unittest metrics.test_metrics
python -m benchmark.logicbench
python -m atlas.build.html
python -m http.server 8765 --bind 127.0.0.1 --directory atlas/site
```

在另一个终端运行 `python -m atlas.build.browser_check` 测试本地 HTTP、断网的独立 HTML、图交互及导出。进入 `lean` 运行 `lake build` 编译 Lean 项目。进入 `lean/mathlib` 使用 V1 固定的缓存方案编译实数模块。

纯文本模型对照使用可登录的 Codex CLI，通过 `python -m benchmark.reader_baselines` 重跑，仅投入合成文本。完整发布用 `python -m atlas.build.package`。

要为另一份已完成的 BookLean 审计生成图谱，先运行该次审计和 findings 汇总，再执行 `python -m atlas.build.custom RUN_DIR out.html`。可用 `--review REVIEW_JSON` 载入与证书哈希一致的复核。自定义图谱由相同的模板、Lean 抽取和指标引擎生成。
