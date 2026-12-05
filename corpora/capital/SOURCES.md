# 《资本论》版本与扫描

| 卷 | 首次出版及本次底本 | 章节索引 | 登记原文片段的章数 |
|---|---|---:|---:|
| I | 德文 1867。MIA 底本为 Samuel Moore、Edward Aveling 译，Friedrich Engels 编的 1887 英译本，载明收录部分第四版德文修改，Progress Publishers。 | 33/33 | 18 |
| II | 1885 由 Engels 编辑发表，底本依据 1893 修订第二版，为 I. Lasker 英译的 Progress Publishers 1956 版。 | 21/21 | 7 |
| III | 1894 由 Engels 编辑发表。MIA 标注底本 Institute of Marxism-Leninism 1959，出版标识 International Publishers, NY。HTML 目录未署明译者。 | 52/52 | 8 |

以英语底本为统一工作语言。中文目录作为可选版本入口。论证定位固定于实际读取的英语 HTML。第二卷第20、21章按网页分块保留独立哈希，第三卷补篇及序言保留为副文本。版本来源见 [卷 I](https://www.marxists.org/archive/marx/works/1867-c1/index.htm)、[卷 II](https://www.marxists.org/archive/marx/works/1885-c2/index.htm)、[卷 III](https://www.marxists.org/archive/marx/works/1894-c3/index.htm)、[中文目录](https://www.marxists.org/chinese/marx-engels/index.htm)。

115 个公开 HTML 页进入本地索引，所有 106 个编号章至少一个相应主文本页。scan.json 登记 URL、SHA-256、HTML 编码、转换替换字符、结构节点和提取字符数。定位附有可用的原生 HTML 锚点，另有第 1 起算的快照 DOM 块编号。HTML 脚注和表格计入索引，图片公式按原 HTML 或替代文本保留。原始 HTML 仅在 .local/sources/capital/。未逐条图像公式转录，无 OCR。scan_metrics.json 单列登记片段占已索引正文字符的比率 5.0961%，可区别机器覆盖和登记深度。

48 项登记中，29 项判定适合待形式化，18 个不同的 Claim 实际进入七个有限案例。先按任务指定主题跨章节抽取可追踪命题，保留难以形式化的历史趋势、因果和定义。普通论证包括周转期间、第11章剩余价值量关系及第23章简单再生产。正对照包括纯比例利润率和工作日分解。第二卷与第三卷的周转排序迁移、社会再生产价值和实物补偿、跨章成本口径是编录阶段的组合探针。样本按目的选取。

第三卷第9章正文既给出双总量等式，又告诫成本价格可能已反映投入品生产价格的偏离。aggregation 两部类差额模型分开检查这两个处理。这项已知争论的会计校准尚未重建 Bortkiewicz 的一般均衡或多期转换系统。宏观货币解释对重新转换预付货币量的必要性持异议，因此不同解释的成本变量应分别研究。参见 [原文章节](https://www.marxists.org/archive/marx/works/1894-c3/ch09.htm)、[Bortkiewicz 的原始分析](https://classiques.uqam.ca/classiques/Bortkiewicz_ladislaus_von/value_and_price_marxian_system/value_and_price_marxian_system.html)、[Samuelson 1971](https://www.jstor.org/stable/2721055)、[Moseley 的原始论证](https://citeseerx.ist.psu.edu/document?doi=82e1579247a772a25ea22f04613ce2bac2e3ac5d&repid=rep1&type=pdf)。

版权说明见 [MIA 使用条款](https://www.marxists.org/admin/legal/terms-of-use.htm)。项目根目录下依次执行 python corpora/capital/acquire_mia.py、python corpora/capital/build_corpora.py 和 python corpora/capital/scan_metrics.py 可重建本地证据与表。需要 requests 和 lxml。网站重排时应比较哈希并重新定位。
