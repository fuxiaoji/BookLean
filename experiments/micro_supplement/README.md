# OpenStax 微观经济学补充证书

来源为 OpenStax *Principles of Microeconomics 3e*。这两项补充由独立原文复核过程提出，采用独立 Lean 模块和固定工具链。原始 Micro 语料、查询和证书保持冻结。

## SUB-MICRO-MU · 离散内点最优解可有不等的末件边际效用价格比

§6.1 表 6.5 后把边际效用除以价格相等描述为花完预算时的效用最大化规则，并明确比较的是最后买到的单位。后面的 Work It Out 承认商品不可分，并比较用两场电影交换一件 T 恤。原例的最优组合恰好符合等式。本补充检验等式作为普遍必要条件时的适用范围。[OpenStax §6.1 A Rule for Maximizing Utility](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices#fs-idp25912608)

设 A、B 单价为 2、1，预算为 4，离散边际效用依次为 A 的 7、1 与 B 的 5、4、2、1，效用可加。按可负担的最高单位货币边际效用购买的顺序是 B、B、A。所有预算内的自然数组合中，`(1,2)` 效用为 16 并达到最大。两种商品均购且用完预算，最后一件 A 的边际效用价格比为 `7/2`，最后一件 B 为 `4/1`。Lean 分别检查严格递减、贪心顺序、内点最大值和末件比值不等。定理对本预算内的全部自然数组合量化，证明先从预算推得 `a < 3`、`b < 5`，再由穷举完成。

如果将教材等式解释为可微且活动预算下的连续内点必要条件，本例适用域在其外。如果按该节的整数交易和末件语言理解通用规则，本例是条件性反例。原 Micro 查询 `q_a6869906b88ed0bc` 取角点并比较下一件，独立复核拒绝以该查询作原文的直接反例。本补充改用末件且两种商品均已购，它没有改变原查询的证据等级，也没有推翻教材给出的 José 数值例。

## SUB-MICRO-MC · 理发店表中首批边际成本应为每次 5 美元

§7.3 图 7.7 及随后的正文说零产量时总成本仍有 160 美元，表 7.10 的第一批 16 次理发的总成本为 240 美元，表中边际成本和平均总成本均填 15 美元。Lean 核验按同节定义，首批增量成本每次为 `(240−160)/16 = 5`，15 则等于 `240/16` 的平均总成本。计算从零产量到首批，表中数据无法推得每一次理发自身的单独边际成本。把 15 理解为从零起平均分摊全部成本时，其数值适合平均总成本列。只有改用不计短期固定成本的另一条零基线，才会令首批边际成本与表中总成本直接相除，这与图 7.7 的口径不一致。[OpenStax §7.3 Figure 7.7](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run#fs-idm7566480) · [OpenStax §7.3 Table 7.10](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run#fs-idm42454032)

原 Micro 查询 `q_23c990ddd24c48a3` 已定位首件固定成本基线问题。本补充增加一条直接按教材数字重算的证据，与首件通用断言按同一根因聚类。`positiveVariableCostWitness` 还检查正可变成本下的简例 `C(0)=1,C(1)=2`，同组计数。

## 计数、范围与复跑

补充项共 2 项。MU 是新加入实验的 F3 条件性反例，MC 是同一固定成本口径下的 F3 数表支持证据。与原 Micro 结果合并时，补充最多增加 1 个根因组，表格核验增加 1 条同组证据。现有学术文献的新颖性待检索，两项均不作原创性主张。源文判断限定于指定小节与该版，其他版本未复核。补充项不计入原自动搜索或盲评对照的命题和查询分母。

固定官方 Lean 4.29.0，进入本目录执行。原始日志和每步退出码见 [运行摘要](logs/summary.json)。初次构建因证明中成本定义未显式展开而未通过，任何证明目标或前提均未更改。[初次失败日志](logs/00-initial-build-failure.log)

```text
lake env lean --version
lake build
lake env lean MicroSupplement.lean
lake env leanchecker --fresh MicroSupplement
```

[Lean 源码](MicroSupplement.lean) · [构建日志](logs/02-build.log) · [公理日志](logs/03-axioms.log) · [内核重放输出](logs/04-kernel-recheck.log)

最终构建、六项公理检查和内核重放均已通过。重放成功时没有标准输出，由运行摘要中的退出码确认。有限网格扩展到全部可负担自然数组合的证明依赖 `propext` 与 `Quot.sound`，其他五项公理依赖为空。
