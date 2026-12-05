# The Road to Serfdom · BookLean 审计

F. A. Hayek · Reader’s Digest (April 1945), IEA combined edition 2005; Aspen excerpt from UChicago 1944 Chapter 6 kept separate

## 覆盖与计算预算

| 指标 | 数值 |
|---|---:|
| coverage | {'abridgment_read_sections': 10, 'abridgment_scanned_fraction': 1.0, 'abridgment_total_sections': 10, 'basis': '定本目录为 16 章，只有第 6 章有判明获许可的原书选载（带尾部省略号，完整原书正文比例未知）；另独立扫描 2005 IEA 版 Reader’s Digest 节本完整正文印页 39–70，10/10 标题节及开篇，版权材料和后附漫画单列。单章有文本层核读，节本双页按列检读。', 'read_chapters': 1, 'scanned_fraction': None, 'total_chapters': 16} |
| claims | 40 |
| concepts | 22 |
| claim_types | {'empirical': 5, 'causal': 6, 'conditional': 13, 'definition': 7, 'existential': 5, 'tendency': 2, 'normative': 2} |
| eligible_claims | 26 |
| attempted_claims | 13 |
| compiled_claims | 13 |
| source_reviewed_claims | 7 |
| verified_queries | 46 |
| query_statuses | {'COMPATIBLE': 13, 'PROVED': 11, 'COUNTERMODEL': 22} |
| query_count | 46 |
| enumerated_queries | 683 |
| solver_calls | 305 |
| solver_seconds | 0.178 |
| lean_seconds | 1.953 |
| potential_issue_clusters | 6 |
| lean_issue_clusters | 6 |
| reviewed_issue_clusters | 3 |
| known_disputes | 4 |
| novelty_candidates | 0 |
| formalization_errors | 3 |
| unresolved | 21 |
| verified_inference_clusters | 1 |
| new_inference_clusters | 0 |
| finding_clusters_by_evidence | {'E3': 4, 'E2': 16, 'E0': 12} |

## 独立原文复核通过的发现

### q_344adc68e87a5e3c · 全面控制下丧失同类替代出口的跨节条件链

F7 / E3 / PROVED · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

IEA 2005 所收 Reader’s Digest 节本印页 40–42 把集中界定为原本独立分散的经济控制汇入同一机构。印页 62–63 把拒绝某供给者后转向可达替代者作为竞争下的特定选择自由，并举一方控制行业或全国供给的情形。Lean 逆译为全面控制蕴含相关供给由单一机构控制，该条件排除针对同一所需商品的独立、可达替代渠道。可达替代蕴含可退出的布尔前提也保留，但链条本身由前两个链接成立。该证书只覆盖这一制度机制和这一退出定义。印页 45–47 允许为竞争建立一般制度、采取某些法规和补足竞争不能完成的服务。局部干预与一般规则须保留在全面替代竞争的模型域之外。

Lean 定理 `q_344adc68e87a5e3c`。 [证书](certificates/BookLeanCertificates.lean)

### q_6e952155611cbd3f · 依法授权与按一般规则约束行政权可分离

F5 / E3 / COUNTERMODEL · institutions

- HAYEK.Law.03 · 印页 58，授权规划机构讨论 · 民主程序可以合法授予自由裁量权。按程序作出的授权与受一般规则约束这两项性质可以分离。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)

- target｜`implies(legal_delegation,rule_of_law)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用单个布尔制度状态代表可分离的属性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'legal_delegation': True, 'rule_of_law': False}`。

IEA 2005 节本印页 57 先以事前可知的一般规则解释法治，印页 58 随即举授权某机构按自身裁量行动的情形。授权成立且法治约束不成立是同一制度的两种不同属性。Lean 的真／假见证重述了原文思想实验，适用于宽泛授权且缺乏约束的代理，不需要断言每种授权都带来任意权。它没有编码权力的授予方式细节、裁量程度或任一国家是否满足这些条件。属于原文有意的概念区分。

Lean 定理 `q_6e952155611cbd3f`。 [证书](certificates/BookLeanCertificates.lean)

### q_815c1fec6471d059 · 固定份额转移波动的相对比例需要正的剩余基期

F4 / E3 / PROVED · fixed allocation

- HAYEK.Security.04 · 印页 68，variable cake 类比段 · 总量波动时若固定受保护一方所得，剩余一方承担更大比例的变动。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=34)

- assumption｜`total > fixed`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 剩余基期份额为正；不允许跨期借贷、征税或外部补贴。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`shock * total > shock * (total - fixed)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 剩余基期份额为正；不允许跨期借贷、征税或外部补贴。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

IEA 2005 节本印页 66–69 先区分普遍最低生活保障与保障特定收入或相对地位，印页 68 的蛋糕类比指后者。Lean 在正固定量 K、正变动幅度 d 与 W>K 的离散域检验 dW>d(W−K)，即用正的基期分母将 d/(W−K)>d/W 交叉相乘。解释为实际可行的收缩时还须保持缩减后总量至少为 K；外部补偿、跨期借贷及保障份额变化均未建模。这个证书量化了类比适用边界，不能移用为反驳普遍最低生活保障。

Lean 定理 `q_815c1fec6471d059`。 [证书](certificates/BookLeanCertificates.lean)

### q_e4ff2b0a5fc4c511 · 对公共福利目标的同意与对资源排序的同意可分离

F5 / E3 / COUNTERMODEL · collective agreement

- HAYEK.Utopia.03 · 印页 49，general welfare 段 · 能够同意抽象目标，不推出同意实现目标所需的具体资源排序。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=24)

- assumption｜`agree_ends`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 把两个不同政策排序压缩为是否形成一个共同的详细排序。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(agree_ends,agree_details)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 把两个不同政策排序压缩为是否形成一个共同的详细排序。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'agree_details': False, 'agree_ends': True}`。

IEA 2005 节本印页 48–50 区分同意规划或公共福利这一笼统意图与同意具体优先事项及资源取舍，随后的议会段讨论把后一层判断交给决策机构。Lean 逆译为存在抽象目标获同意而具体方案未获同意的布尔配置，符合原文的两层范围。证书只展示两层可分离，没有给出具有制度约束的偏好聚合函数，也未证明所有公众必然不能同意细节。

Lean 定理 `q_e4ff2b0a5fc4c511`。 [证书](certificates/BookLeanCertificates.lean)

## 有限模型结果和待核候选

以下内容包含依具体建模解释成立的结果。完整查询与模型见 findings.json。

### q_00ec90c57e8a0b9e · 前提与结论之间存在有限域反例

F8 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Liberal.02 · 印页 45 中段至 46 首段 · 有效竞争依赖特定制度条件。竞争在这些条件缺失的领域不能直接被假定有效。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=23)
- HAYEK.Liberal.04 · 印页 46，This does not mean 段及末段 · 只有维持竞争的框架性规划可以和竞争结合；以总体中央指挥取代竞争属于所批判的关系。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=23)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- premise｜`implies(market,reachable_supplier)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将必要制度条件缩写为布尔变量，不作充分性假设。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,not market)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 动词 planning 必须按具体段落区分，不把统一指挥与一般制度设计混写。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'central': True, 'exit_option': True, 'market': False, 'reachable_supplier': False, 'unique_control': True}`。

冻结公式允许唯一供给控制且缺少独立可达供应方时仍令同类退出为真。印页 62–63 的出口由可实际转向的独立替代途径解释，本查询的见证没有同时实现这些语义条件。

Lean 定理 `q_00ec90c57e8a0b9e`。 [证书](certificates/BookLeanCertificates.lean)

### q_01d6098a8a7f8ee7 · 有限域内成立的非空洞蕴含

F7 / E2 / PROVED · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Law.02 · 印页 57–58，资源分配与规则对比诸段 · 结论针对按具体目标不断决策的全面规划。作者认为在这类规划中事前一般规则不足以约束所有强制决策。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,discretion)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 对集中指挥与裁量作狭义机制抽象，不作历史必然性测试。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

Lean 定理 `q_01d6098a8a7f8ee7`。 [证书](certificates/BookLeanCertificates.lean)

### q_1953ff4d393c8694 · 前提与结论之间存在有限域反例

F3 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Law.01 · 印页 57，Planning vs. the Rule of Law 首段 · 法治通过事前公布并约束行政强制行为的规则，使个人能以合理确定性安排自身事务。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Law.02 · 印页 57–58，资源分配与规则对比诸段 · 结论针对按具体目标不断决策的全面规划。作者认为在这类规划中事前一般规则不足以约束所有强制决策。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- definition｜`implies(rule_of_law,general_rule and not discretion)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用事前规则约束行政裁量这个单一维度代理法治理型。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,discretion)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 对集中指挥与裁量作狭义机制抽象，不作历史必然性测试。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(formal_spending, exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'central': False, 'discretion': False, 'exit_option': False, 'formal_spending': True, 'general_rule': False, 'reachable_supplier': False, 'rule_of_law': False, 'unique_control': False}`。

Lean 定理 `q_1953ff4d393c8694`。 [证书](certificates/BookLeanCertificates.lean)

### q_1b1dba5696d27fd4 · 前提与结论之间存在有限域反例

F8 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Liberal.02 · 印页 45 中段至 46 首段 · 有效竞争依赖特定制度条件。竞争在这些条件缺失的领域不能直接被假定有效。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=23)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(market,reachable_supplier)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将必要制度条件缩写为布尔变量，不作充分性假设。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(formal_spending, exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'central': False, 'exit_option': False, 'formal_spending': True, 'market': False, 'reachable_supplier': False, 'unique_control': False}`。

冻结见证给名义消费许可赋真、同类退出赋假，但给全面控制和唯一控制同时赋假。印页 62–63 原思想实验明确由全面控制供给构成语境。该配置不能检验这一机制，单独的名义／实质区分也需相应具体制度支撑。

Lean 定理 `q_1b1dba5696d27fd4`。 [证书](certificates/BookLeanCertificates.lean)

### q_404b6d675e4e674c · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Security.02 · 印页 66 段尾–67 第1段，最低生活与社会保险 · 在富裕程度足够的社会中，普遍最低生活保障和常见风险保险可以与一般自由相容。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=34)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- assumption｜`adequate_resources and basic_floor and market`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 有限模型仅表示相容性，不能估计财政或行政条件。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(formal_spending, exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'adequate_resources': True, 'basic_floor': True, 'central': False, 'exit_option': False, 'formal_spending': True, 'market': True, 'reachable_supplier': False, 'unique_control': False}`。

Lean 定理 `q_404b6d675e4e674c`。 [证书](certificates/BookLeanCertificates.lean)

### q_99be0407c6d22b3e · 附加条件下的非空洞蕴含

F4 / E2 / PROVED · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Choice.03 · 印页 63，Our freedom of choice 段 · 若有另一供给者可达，买方可拒绝第一家；若所有供给都由单一方控制，就没有同类退出选项。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Security.02 · 印页 66 段尾–67 第1段，最低生活与社会保险 · 在富裕程度足够的社会中，普遍最低生活保障和常见风险保险可以与一般自由相容。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=34)

- premise｜`implies(unique_control,not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 排除无法负担或合同禁止等实际不可达渠道。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- assumption｜`adequate_resources and basic_floor and market`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 有限模型仅表示相容性，不能估计财政或行政条件。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

Lean 定理 `q_99be0407c6d22b3e`。 [证书](certificates/BookLeanCertificates.lean)

### q_a5c3d85d24f99a66 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Power.03 · 印页 41，谈私有财产段至 42 开头 · 分散的独立控制中心允许人拒绝某个雇主或供给者，控制的集中则会损害这种退出机会。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)
- HAYEK.Security.02 · 印页 66 段尾–67 第1段，最低生活与社会保险 · 在富裕程度足够的社会中，普遍最低生活保障和常见风险保险可以与一般自由相容。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=34)

- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(reachable_supplier,exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 将存在一个可达替代者作为退出的充分条件；具体摩擦未计。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(basic_floor and adequate_resources,general_rule or private_choice)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 有限模型仅表示相容性，不能估计财政或行政条件。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- assumption｜`adequate_resources and basic_floor and market`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 有限模型仅表示相容性，不能估计财政或行政条件。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'adequate_resources': True, 'basic_floor': True, 'central': True, 'exit_option': True, 'general_rule': False, 'market': True, 'private_choice': True, 'reachable_supplier': False, 'unique_control': True}`。

Lean 定理 `q_a5c3d85d24f99a66`。 [证书](certificates/BookLeanCertificates.lean)

### q_aa27daf131263a8e · 附加条件下的非空洞蕴含

F4 / E2 / PROVED · institutions

- HAYEK.Law.01 · 印页 57，Planning vs. the Rule of Law 首段 · 法治通过事前公布并约束行政强制行为的规则，使个人能以合理确定性安排自身事务。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Law.02 · 印页 57–58，资源分配与规则对比诸段 · 结论针对按具体目标不断决策的全面规划。作者认为在这类规划中事前一般规则不足以约束所有强制决策。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Law.03 · 印页 58，授权规划机构讨论 · 民主程序可以合法授予自由裁量权。按程序作出的授权与受一般规则约束这两项性质可以分离。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)
- HAYEK.Power.02 · 印页 40 段尾–41 第2段 · 把原分散于多个决策者的经济权力集中到一个机构会产生不同量级和覆盖面的控制能力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)

- definition｜`implies(rule_of_law,general_rule and not discretion)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用事前规则约束行政裁量这个单一维度代理法治理型。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,discretion)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 对集中指挥与裁量作狭义机制抽象，不作历史必然性测试。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- premise｜`implies(central,unique_control)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用是否唯一控制者粗略表达控制覆盖面。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- assumption｜`legal_delegation and discretion`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 用单个布尔制度状态代表可分离的属性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(central,not rule_of_law)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 对集中指挥与裁量作狭义机制抽象，不作历史必然性测试。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

Lean 定理 `q_aa27daf131263a8e`。 [证书](certificates/BookLeanCertificates.lean)

### q_3251bd3e5bfeb112 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · collective agreement

- HAYEK.Ch06.03 · Aspen 转载 p. 4，行业内对公平的意见和资本劳动例 · 行业内利益相关者的同意不足以代表受政策影响的全体，包括消费者的利益。。[原文](https://www.aspeninstitute.org/wp-content/uploads/files/content/docs/HAYEK_ROAD_TO_SERFDOM_CH._6_%28AS08%29.PDF)
- HAYEK.Utopia.03 · 印页 49，general welfare 段 · 能够同意抽象目标，不推出同意实现目标所需的具体资源排序。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=24)

- assumption｜`agree_ends`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 把两个不同政策排序压缩为是否形成一个共同的详细排序。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(industry_agrees,outsiders_agree)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 简模必须保留业外受影响者。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'agree_ends': True, 'industry_agrees': True, 'outsiders_agree': False}`。

Lean 定理 `q_3251bd3e5bfeb112`。 [证书](certificates/BookLeanCertificates.lean)

### q_f337570c35734fb5 · 试验附加条件仍容许反例

F10 / E2 / COUNTERMODEL · collective agreement

- HAYEK.Ch06.03 · Aspen 转载 p. 4，行业内对公平的意见和资本劳动例 · 行业内利益相关者的同意不足以代表受政策影响的全体，包括消费者的利益。。[原文](https://www.aspeninstitute.org/wp-content/uploads/files/content/docs/HAYEK_ROAD_TO_SERFDOM_CH._6_%28AS08%29.PDF)
- HAYEK.Utopia.03 · 印页 49，general welfare 段 · 能够同意抽象目标，不推出同意实现目标所需的具体资源排序。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=24)

- assumption｜`industry_agrees`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 简模必须保留业外受影响者。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。
- target｜`implies(agree_ends,agree_details)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 把两个不同政策排序压缩为是否形成一个共同的详细排序。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'agree_details': False, 'agree_ends': True, 'industry_agrees': True}`。

Lean 定理 `q_f337570c35734fb5`。 [证书](certificates/BookLeanCertificates.lean)

### q_9e27aaef95c422e3 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)

- target｜`implies(central, not exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'central': True, 'exit_option': True}`。

Lean 定理 `q_9e27aaef95c422e3`。 [证书](certificates/BookLeanCertificates.lean)

### q_b09ef156b93f3e69 · 有限域内成立的非空洞蕴含

F8 / E2 / PROVED · fixed allocation

- HAYEK.Security.04 · 印页 68，variable cake 类比段 · 总量波动时若固定受保护一方所得，剩余一方承担更大比例的变动。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=34)

- target｜`shock * total > shock * (total - fixed)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 剩余基期份额为正；不允许跨期借贷、征税或外部补贴。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

同一交叉乘积在冻结有限域中虽成立，但缺少 W>K，域内包括 W=K 与 W<K，因而百分比解释可能无定义或符号错置。保留有基期前提的 q_815c1fec6471d059 作为证据。

Lean 定理 `q_b09ef156b93f3e69`。 [证书](certificates/BookLeanCertificates.lean)

### q_bec4ee1b900cbc80 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · institutions

- HAYEK.Choice.02 · 印页 63，nominally free to spend 段和随后两段 · 即使顾客名义上可按意愿消费，全面控制供给的一方也能限制真实可选择的商品和条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=31)

- target｜`implies(formal_spending, exit_option)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 二元退出表征不写偏好强度和供给弹性。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'exit_option': False, 'formal_spending': True}`。

Lean 定理 `q_bec4ee1b900cbc80`。 [证书](certificates/BookLeanCertificates.lean)

### q_bf2923d5c85e9950 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · collective agreement

- HAYEK.Ch06.03 · Aspen 转载 p. 4，行业内对公平的意见和资本劳动例 · 行业内利益相关者的同意不足以代表受政策影响的全体，包括消费者的利益。。[原文](https://www.aspeninstitute.org/wp-content/uploads/files/content/docs/HAYEK_ROAD_TO_SERFDOM_CH._6_%28AS08%29.PDF)

- target｜`implies(industry_agrees,outsiders_agree)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 简模必须保留业外受影响者。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'industry_agrees': True, 'outsiders_agree': False}`。

Lean 定理 `q_bf2923d5c85e9950`。 [证书](certificates/BookLeanCertificates.lean)

### q_c9c9a03f057f0288 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · collective agreement

- HAYEK.Utopia.03 · 印页 49，general welfare 段 · 能够同意抽象目标，不推出同意实现目标所需的具体资源排序。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=24)

- target｜`implies(agree_ends,agree_details)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 把两个不同政策排序压缩为是否形成一个共同的详细排序。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'agree_details': False, 'agree_ends': True}`。

Lean 定理 `q_c9c9a03f057f0288`。 [证书](certificates/BookLeanCertificates.lean)

### q_e96259fb75dffc16 · 无前提条件下的独立性见证

F10 / E2 / COUNTERMODEL · institutions

- HAYEK.Law.02 · 印页 57–58，资源分配与规则对比诸段 · 结论针对按具体目标不断决策的全面规划。作者认为在这类规划中事前一般规则不足以约束所有强制决策。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=29)

- target｜`implies(central,not rule_of_law)`｜保留该段的对象、时间、语气和制度适用范围。。 建模假设 对集中指挥与裁量作狭义机制抽象，不作历史必然性测试。 省略 有限命题抽象略去多国史实、强度、时序和可执行性。

有限域见证 `{'central': True, 'rule_of_law': True}`。

Lean 定理 `q_e96259fb75dffc16`。 [证书](certificates/BookLeanCertificates.lean)

### emp_115748b0fef5 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 举例的美德历史与若干具体产业

- HAYEK.Inevitability.02 · 印页 60–61，规模、垄断与政策论证 · 作者认为部分历史垄断来自贸易保护和政策促进，规模经济不总是通往垄断的充分解释。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=30)


### emp_2343ceb7ea8b · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 战前德国的历史机制

- HAYEK.Intro.02 · 印页 39 末至 40 首 · 作者认为一部分追求善意目标的社会主义政策为后来掌握权力的政治力量创造了条件。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=20)


### emp_2ebc71e42246 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 作者所述的集权型组织与晋升机制

- HAYEK.Selection.02 · 印页 53–54，不择手段与组织晋升讨论 · 在组织把目标达成放在其他规范之上时，不受通常道德限制的执行者更易获得特定职位。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=26)


### emp_31d728768d31 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 1940 年代英美与战前德国

- HAYEK.Intro.01 · 印页 39，开头第一至三段 · 作者以德国为先例，认为导致自由消失的某些力量也可能在英美发挥作用。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=20)


### emp_4da2737f034f · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 所举时期与制度对照例

- HAYEK.Power.04 · 印页 41，工人、雇主与工程师比较段 · 作者用英国低薪工人与德俄处境较体面的职业者作比较，认为收入高低和人生选择范围不能等同。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)


### emp_698cfc8af83a · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 十九世纪晚期至二十世纪早期德国

- HAYEK.Background.03 · 印页 43–44，德国发展与政党组织段 · 作者指出德国在战前若干十年更早放弃若干自由主义制度并采用有组织的方向控制。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=22)


### emp_6e54efb9d2c1 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 分散市场信息与调整机制

- HAYEK.Inevitability.01 · 印页 59，现代复杂性和价格信号论证 · 作者提出分散信息随时变化，价格信号可帮助分散决策者协调，因此复杂性并不自动支持中央指挥。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=30)


### emp_73dfed6c6fa6 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 当时讨论的竞争和计划经济产量比较

- HAYEK.Utopia.02 · 印页 48 中段，产出比较讨论 · 作者对全面计划可显著提高总产量的主张提出经验性怀疑。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=24)


### emp_77ad7ae3f95c · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 近代以来的欧洲与工业发展

- HAYEK.Background.02 · 印页 42–43，科学增长与十九世纪经济发展段 · 作者把试验机会和自担风险的支持与科学和工业的迅速发展联系起来。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=22)


### emp_8df067370075 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 已朝集权方向发展的组织

- HAYEK.Selection.01 · 印页 51–52，三个选拔机制的引入段 · 作者提出，当领袖要统一安排众多人的行动时，能否动员一批服从共同目标者会影响组织选择。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=26)


### emp_951c2ff316d4 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 政治制度中文化与信息控制的历史论证

- HAYEK.Selection.03 · 印页 54–56，信息控制与自由研究讨论 · 集中控制信息被提出为促使公众接受单一目标并收窄反证机会的机制。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=26)


### emp_db809fce7875 · 需外部经验材料

F9 / E0 / EMPIRICAL_REQUIRED · 全面中央计划与民主程序

- HAYEK.Power.01 · 印页 40，Planning and power 第1段 · 以单一意志统摄经济目标需要扩张集中权力，民主程序在这一机制中会构成阻力。。[原文](https://iea.org.uk/wp-content/uploads/2016/07/upldbook351pdf.pdf#page=21)


