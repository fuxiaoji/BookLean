# OpenStax 微观经济学教材直接阅读基线记录

本记录由语料登记角色在读取引擎输出之前直接对照教材原文形成。检读重点沿用户指定的消费、生产、市场结构和福利分别选取，并核对表格／相邻小节。它是普通 LLM 阅读结果的定性参照。由于该角色也参与候选编码，且宿主未暴露逐项 token、分阶段时间或独立抽样计量，当前记录支持方法差异举例，不能充作匹配预算的比较估计。

| 来源 | 直接发现 | 对结论的影响 |
|---|---|---|
| §5.1 与 §5.2 | §5.1 用“always”概括需求价格弹性的负号。§5.2 正面接受完全无弹性需求为零 | 区分严格向下和弱下降／垂直的范围。两点价格必须不同，零数量变化足够反驳泛化读法。 [§5.1](https://openstax.org/books/principles-microeconomics-3e/pages/5-1-price-elasticity-of-demand-and-price-elasticity-of-supply#fs-idp21961264) · [§5.2](https://openstax.org/books/principles-microeconomics-3e/pages/5-2-polar-cases-of-elasticity-and-constant-elasticity) |
| §6.1 及表6.4–6.5 | 讲解将最优点表述为两种商品每美元末单位效用相同。离散可行的预算替换说法应优先保留。表 6.5 另有第七件 T 恤的单位效用抄算错误 `12÷14=1.2`；正确约为 `0.857` | 区分离散选择和连续内点一阶条件。表格订正不改变 José 所举预算边界下的最优决定。早期官方 PDF 同样可见这一条，未做全面勘误目录排查。 [§6.1](https://openstax.org/books/principles-microeconomics-3e/pages/6-1-consumption-choices#fs-idp25912608) · [PDF 表6.5](https://assets.openstax.org/oscms-prodcms/media/documents/Microeconomics3e-WEB.pdf#page=155) |
| §7.3 的 `#eip-270` 和后续 Fixed and Variable Costs | 首单位边际成本为 `C(1)−C(0)`。当 `C(0)>0` 时不等于 `C(1)` | 零基线是被省略的条件。前面的成本示例表从产量 1 开始，后文明确允许非零固定成本。 [§7.3](https://openstax.org/books/principles-microeconomics-3e/pages/7-3-costs-in-the-short-run#eip-270) |
| §7.4 章末摘要与 §7.5 | 短期固定投入的边际产量递减与长期共同改变投入的规模报酬容易被相同术语混淆 | 登记概念漂移，后续要比较原文不同口径。长期要素可调性不能单独排除规模不经济。 [第7章摘要](https://openstax.org/books/principles-microeconomics-3e/pages/7-key-concepts-and-summary) · [§7.5](https://openstax.org/books/principles-microeconomics-3e/pages/7-5-costs-in-the-long-run) |
| §8.2 表8.3 与 §9.2 表9.3 | 覆盆子农场的 70 与 80 单位都得到 90 的利润，原文记录增加至 80 时利润不变。HealthPill 的 MR=MC 同样是一个离散表格中的新增单位 | 交点与局部变动的条件明确；检查是否声称最优唯一，并保留不营业、可行域边界和边际项穿越方向。 [§8.2](https://openstax.org/books/principles-microeconomics-3e/pages/8-2-how-perfectly-competitive-firms-make-output-decisions) · [§9.2](https://openstax.org/books/principles-microeconomics-3e/pages/9-2-how-a-profit-maximizing-monopoly-chooses-output-and-price) |
| §8.4 与 §12.1 | 私人边际成本相等只能在适当条件下支撑社会配置效率。§8.4 已明说污染不在模型内，§12.1 给出外部成本 | 这是教材的明确适用边界，用作误报控制。 [§8.4](https://openstax.org/books/principles-microeconomics-3e/pages/8-4-efficiency-in-perfectly-competitive-markets#ch08mod04_p09) · [§12.1](https://openstax.org/books/principles-microeconomics-3e/pages/12-1-the-economics-of-pollution#fs-idm6243184) |
| §18.3 表决例 | 三种顺序各自传递，成对多数仍可循环 | 符合教材原论证，应作为已知正确的形式化控制。 [§18.3](https://openstax.org/books/principles-microeconomics-3e/pages/18-3-flaws-in-the-democratic-system-of-government#fs-idm18491056) |
