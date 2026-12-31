# 马萨诸塞州法律的 Lean 形式化

[English](README.md) · [逐章核对表](data/coverage.csv) · [逐命题证据](data/evidence.csv) · [各批进度](PROGRESS.md) · [复验指南](VERIFY.md)

据我们对公开项目的检索，这是**首个专门面向马萨诸塞州，同时为州宪法、成文法和行政法规建立全州法源目录，并公开条文与 Lean 定理对应关系的项目**。首创主张限于上述范围。我们列出了[对照项目、检索方式和判断依据](SOURCES.md#prior-work)，欢迎提供更早的公开成果。

## 目前做到了哪一步

2026 年 12 月 31 日，第 66 批。每章或宪法条目至少有一个从实质法文提出、由 Lean 检查的局部命题或具体算例，才计入“已有证明”。同一组只计一次。

| 法源 | 已有证明 / 总组数 | 占比 | 待登记 | 直接关联定理的原文 / 非空原文 |
|---|---:|---:|---:|---:|
| 州宪法 | 223 / 233 | 95.71% | 10 | 223 / 233 |
| 成文法 | 614 / 615 | 99.84% | 1 | 24,019 / 24,620 |
| 行政法规 | 1,487 / 1,488 | 99.93% | 1 | 12,078 / 18,133 |
| **合计** | **2,324 / 2,336** | **99.49%** | **12** | **36,320 / 42,986** |

**99.49% 衡量每组有没有一项证明。** 如果只计至少有一项定理单独关联该组的情形，结果为 2,324 组（99.49%）。所有已登记组均有本组独立命题，另有跨组证明。逐条计算，直接关联定理的非空原文占 84.49%。目前通过整条语义验收的记录为 0 条。快照仍有缺页、旧版本和待核条界，无法据此断言已收全所有现行法。

**补充规章单列统计。** 在另存的675份文件或分节中，已有609份机关材料对应874项额外的 Lean 证明。[查看补充规章索引](PROGRESS.md#additional-regulations)。其中包含不同版本及附件，不能把文件数视为规章章数。上表分母和直接关联原文仅计算固定快照，编译总数包括两部分。

## 从条文到证明，中间做了什么？

以[第 71 章第 37H½ 节](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71/Section37H1~2)为例。学生第 5 天才申请上诉，听证来得及安排吗？

1. **翻译。** 用 `r` 表示申请日，`h` 表示听证日。假设处分在第 0 日作出并生效，听证不能早于申请。两款都要求 `r ≤ 5` 和 `r ≤ h`。停学款从申请日起算，写作 `h ≤ r + 3`。开除款从开除日起算，写作 `h ≤ 3`。
2. **证明。** [Lean 检验全部整数申请日](v5/school43/School43.lean#L5-L46)，证明第 4 和第 5 日是仅有的两个分歧日。这两天申请仍及时，停学款排得出听证，开除款按字面已排不出。模型也检查听证后五日的决定期限。
3. **复核。** 两款各自的适用事由、起算点和事件顺序要回到原文判断。证明本身不能裁定应当怎样救济、哪种解释优先，也不能认定某个学生的申请无效。

[进度报告](PROGRESS.md)还展示了另一组案例。改变两份通知的收件日期，期限比较的结果会反过来。

## 正好 1.5% 算达标吗？

在可负担住房的用地比例上，[麻州普通法第 40B 章第 20 条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40B/Section20)写的是 **1.5% 或以上**。[760 CMR 56.03(3)(b)](https://www.mass.gov/regulations/760-CMR-5600-comprehensive-permit-low-or-moderate-income-housing)在引入计算方法时用的是**超过 1.5%**。[州政府计算指南](https://www.mass.gov/doc/guidelines-for-calculating-general-land-area-minimum-0/download#page=1)也采用后一表述。

| 合格用地 | 净用地 | 精确比例 | 按法条措辞 | 按规章措辞 |
|---:|---:|---:|---|---|
| 30 英亩 | 2,000 英亩 | 1.5% | 达标 | 未达标 |
| 30.01 英亩 | 2,000 英亩 | 1.5005% | 达标 | 达标 |

[Lean 模型](v5/zoning37/Housing.lean#L212-L233)固定土地计算口径，将两种比较方式分别代入相同的[第 23 条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40B/Section23)撤销判断。假设一万套住房中有九百套合格，当年合格开工面积一英亩，拒绝申请的决定不合理，也没有别的依据认定其符合地方需求。只有第一行会改变模型结论。若报告只显示到 1.50%，这两个情形就无法区分。法院如何协调两段文字仍需另查。

## 只提出一个新争点，能再开一次听证吗？

假设纳税人在税额核定前已经参加过听证。申请减免时，他提出一个上次没有讨论的法律争点，所用事实和判例当时都已具备。假设请求及时，申请可能被驳回，其他程序条件均满足。

[麻州普通法第 62C 章第 37 条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37)相邻两段都写到应请求举行听证。后一段对已开过听证的情形加了条件，列出新事实和新法律先例。[税务局对修订的说明](https://www.mass.gov/technical-information-release/tir-03-18-changes-to-gl-c-62c-contained-in-the-fiscal-year-2004-budget)也把它作为前提。[规章第 (7) 项](https://www.mass.gov/regulations/830-CMR-62c371-abatements)和[行政程序 AP 627](https://www.mass.gov/administrative-procedure/ap-627-applications-for-abatement)还列出先前没有讨论的新争点。

[第一组证明](v5/advance37/Review37.lean)说明，若把法条两段都当成独立的充分条件，较宽的一段就决定了全部结果。[第二组证明](v5/hearings37/Hearing37.lean)把限定段与规章逐项对照。两边列举的理由恰在开过听证、只有新争点而无新事实或新先例时给出不同结果。某个主张能否算独立的新争点仍需解释。未满足一项充分条件，不能据此推定禁止听证。

## 抽检 125 台燃气表，7 台不合格怎么办？

[麻州燃气表抽样表第 7 页](https://www.mass.gov/doc/220-cmr-3600-12-11-20/download#page=7)规定，一批 1,201 至 3,200 台适用该规章的新表要抽 125 台。允许接收的上限为 6 台不合格，表中要求拒收的下限为 8 台。**7 台超过接收上限，却还没到拒收下限。**

[Lean 核对全部 11 档](v5/defects36/MeterPlan.lean)，只有这一档的这一个数落在两个门槛之间。表下注明按不合格的台数计，同一台有两处缺陷也只算一次。这个空档限于表中的两项数值测试。第 36.05 条另有未获接收批次的处理规定，第 36.08(6)(c) 项另涉严重缺陷。不能据此放行。

## 比较罚金时，两边各算几个月？

[2026 年 2 月一项已过期的临时修订](https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise-emergency-regulation-expired)把已评定罚金与最近十二个月完全不预缴时的假想罚金比较。按[常规公式第 (6)(a) 至 (c) 项](https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise)，税款义务不变，按时多预缴不会使罚金上升。[Lean 证明](v5/hardship36/Hardship36.lean)，若两边取同样的十二个月且没有其他调整，就无法满足已评定额严格更高的条件。

若把更早的月份计入已评定额，结果就会改变。假想账目中，十三个月罚金 1,200 美元，十二个月的比较基准为 600 美元。若罚金已缴 900 美元，差额 600 美元就超过了未缴余额 300 美元。这个例子检验按差额减免与余额封顶能否同时按字面满足。机关如何解释、另行举证困难以及是否批准减免仍需分别判断。

## 超过油价门槛，为什么拖车燃油附加费系数会是负数？

按[2023 年 12 月版 220 CMR 272.05](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=3)，假设前三个周一的柴油价格都是每加仑 3.200 美元。均价高于 3.196 美元，已触发授权条件，但[第 4 页公式](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=4)算出的系数约为 **−0.03454%**。

[Lean 证明](v5/utility34/Towing34.lean#L4-L38)给出了全部分歧区间。每次报价精确到千分之一美元时，触发授权且系数为负，当且仅当三次报价之和介于 9.589 和 9.652 美元之间，含两端。公式扣除的 6.8% 略高于基本费用中燃料成本的实际占比 8.92/132。模型另做了一个假设检验，若改扣精确占比，系数转正与触发授权就会同步。

第 (8) 项明确附加费自愿适用。模型没有中途舍入或设置零下限，不能据此认定实际账单出现负收费或产生退款权。[后续修订提案第 19–20 页](https://www.mass.gov/doc/dpu-26-70-order-opening-rulemaking/download#page=20)另计。

## 同一笔工资，为什么相差 4,000 美元？

麻州税务局的[航空公司收入分摊规章第 (3)(b)4 项例 2](https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines)把同一笔 2,000 万美元的飞行人员工资分摊到麻州。文字说明写 **12,088,000 美元**，下方计算使用 **12,084,000 美元**。相差的 4,000 美元是算例中的工资分摊额，不能当成税款差额。

[三项 Lean 证明](v5/taxB33/Apportion.lean#L14-L44)从例 1 的飞机价值和起飞架次还原权重。精确比例为 (90/240) × (1,000/2,000) + (150/240) × (800/1,200) = 29/48。按百分数保留两位小数得到 60.42%，能复现算式。文字说明用的是 60.44%。若中间不舍入，分摊额在 12,083,333 和 12,083,334 美元之间。这里检验舍入假设，未认定法定舍入方法。

**为什么只验最终答案会漏掉这处差异？** 两笔金额分别加上麻州非飞行人员工资 1,000 万美元，再除以工资总额 4,500 万美元，保留四位小数都得到 **0.4908**。[Lean 证明](v5/flight36/Flight36.lean)表明，按四舍五入，从 12,083,750 到 12,088,249 美元的 4,500 种整数金额都能得到这个结果。保留五位小数时，两笔金额才分别显示为 0.49076 和 0.49084。若一直保留精确比例 29/48，最后才把工资因子 53/108 舍入到四位，则得到 **0.4907**。

## 可读性公式究竟要加哪两个数？

[211 CMR 143.03 第 2 页](https://www.mass.gov/doc/211-cmr-14300-credit-insurance-disclosure-requirements/download#page=2)要求相关信用保险书面披露的 Flesch 分数至少为 50。第 (2)(d) 项要求将 (a) 和 (b) 的数值相加，但 (a) 规定的是怎样选取分析文本。两个计算项分别在 (b) 和 (c)。

[Lean 模型](v5/carriers32/Filings.lean#L82-L94)将缺少的数值保留为未定义，再按规章引用的[第 175 章第 2B 条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section2B)计算。假设全文 100 词、5 句，161 个音节得 50.329 分，162 个音节得 49.483 分。多一个音节就从达标变为未达标。这个结论按未舍入分数计算，未判断官方是否已勘误或版式是否合规。

## 修车估价恰好 4,000 美元，算哪一档？

[211 CMR 133.07 第 3 页](https://www.mass.gov/doc/211-cmr-13300-standards-for-the-repair-of-damaged-motor-vehicles/download#page=3)对三类车损理赔规定了强化评估的最低比例。低于 4,000 美元的一档为 25%，高于 4,000 美元的一档为 75%。[Lean 证明](v5/carriers32/Filings.lean#L41-L49)确认恰好等于该数额时落在两档之外，但不能由此推出免检。另一个算例说明为什么要分档取整。两档各有 5 辆时，分别至少要评估 2 辆和 4 辆。若先把两项小数相加再取整，只会算出 5 辆。

## 尼斯分类换版后，只改类号够吗？

[950 CMR 65.00](https://www.mass.gov/regulations/950-CMR-6500-classification-of-goods-and-services)为旧第110B章引入尼斯分类。对照世界知识产权组织的[第八版第32页](https://www.wipo.int/export/sites/www/classifications/nice/en/pdf/8_alphabetical_list.pdf#page=32)和[第九版第34页](https://www.wipo.int/documents/d/classification-nice/docs-en-9engp1.pdf#page=34)，法律服务从42类移到45类，软件开发留在42类，安保服务留在45类。[Lean 证明](v5/nice30/Nice.lean#L4-L77)，仅凭旧类号无法正确迁移这三项服务。模型把两版作为对照输入，未断言旧案自动换版。[2006年第195章](https://malegislature.gov/Laws/SessionLaws/Acts/2006/Chapter195)已废止第110B章，并保留特定待决事项。

另做一次费用试算。固定[州内普通申请费](https://www.mass.gov/doc/950-cmr-62-trademark-administration-general-provisions-and-definitions/download#page=4)每类50美元，只将[州分类表](https://www.sec.state.ma.us/divisions/corporations/filing-by-subject/trademarks/corporations-about-trademarks.htm)替换为第九版。一个商标同时用于法律服务与软件开发，费用从50升至100美元。若用于法律服务与安保，费用从100降至50美元。[模型](v5/nice30/Nice.lean#L80-L157)还给出金额相同但类号不同的条件。[第110H章第10条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section10)对参照联邦分类附有可行性限定，换表仅为假设。

## 地区委员会应有多少人？

[第18B章第13条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section13)规定儿童与家庭地区委员会有 **23 人**。[110 CMR 15.01 和 15.02(1)](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=1)明确引用第13条，却要求每个地区委员会有 **21 人**。规章另列了州级咨询委员会，两处人数都针对地区委员会。

[Lean 证明](v5/public26/Public26.lean#L28-L51)表明，同一个满编委员会在同一时点无法同时满足两项要求。前提是两项均适用且人数要求没有暂停。第15.03(6)项的临时暂停机制是否涵盖人数、实际是否获准、规章与成文法的效力关系仍待核实。[第14条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section14)另有从按时提交的名单中任命21人的要求，该程序是否覆盖全部席位须单独判断。

[2008 年第176章第37、38节](https://malegislature.gov/Laws/SessionLaws/Acts/2008/Chapter176)替换了第13条，修改了第14条的交叉引用。[任命模型](v5/council29/Council.lean#L74-L105)区分逾期未交名单与按时提交名单。若只对被否决者一对一递补，仍有两席的来源需要解释。

### 七人出席，三票赞成能通过吗？

地区委员会就一项书面规则表决。三人赞成，两人反对，两人弃权。按[规章15.04，第2页](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=2)，三票超过实际投票的五人之半。按[15.08，第3页](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=3)，三票未超过出席的七人之半。

[Lean 证明了两种门槛何时分开](v5/council29/Meetings.lean#L5-L79)。达到法定人数后，赞成票须多于反对票，且净胜票数不超过弃权人数。一般表决条款写明了通过的充分条件。要由条件不满足断定表决失败，还须证明这一条件也是必要的。模型分别检验两种读法，审批效力另核。

**州级咨询委员会**还有一个不同的问题。[第16条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section16)要求每个地区委员会选出一人。[规章15.16，第5页](https://www.mass.gov/doc/110-cmr-15-area-boards-and-statewide-advisory-council/download#page=5)规定共45人，其中5人由专员任命。[人数模型](v5/council29/Council.lean#L4-L47)表明，若允许另增成员，40人选出、5人另委任的计数可行。若选出者已穷尽成员，则无法容纳额外五席。这里检验的是条文读法，实际名册未核。

## 执照恢复条款能同时满足吗？

[249 CMR 3.04(3)(c)，州政府 PDF 第 3 页](https://www.mass.gov/doc/249-cmr-3-application-and-licensure/download#page=3)讨论失效超过五年的足病医执照。开头要求申请人未满足 (b) 的条件，第 1 项又要求满足 (b) 的全部条件。如果两处都指同一时点的同一组条件，任何申请人都无法走完这条路径。

[Lean 证明与两个见证](v5/practice25/Practice25.lean#L232-L285)还检验了两种读法。若第 1 项只引用材料要求，缺少两年外地执业经历但材料齐全、胜任能力合格的人可以满足模型。若按申请和决定分时审查，原先只缺证明的人补齐后也有可行路径。两种读法能让不同申请人通过。主管机关采用哪一种仍待核实。

## 日期顺延怎样改变结论

复核请求发出后第 29 天收到建议，还来得及按规定作出决定吗？

[310 CMR 40.0932 第 5 款第 c 项第 6 至 8 目](https://www.mass.gov/doc/310-cmr-40-massachusetts-contingency-plan/download#page=195)要求提请复核至少早于认定 60 天，收到建议后又须在 30 天内作出认定。只做加法，最迟第 59 天，最早第 60 天。继续查[同章第 40.0008 条](https://www.mass.gov/doc/310-cmr-40-massachusetts-contingency-plan/download#page=39)，末日遇周末或其他闭门日可能顺延。

| 提请复核 | 第 59 天 | 最迟期限 | 两个要求能否同时满足 |
|---|---|---|---|
| 周一 | 周四 | 第 59 天 | 不能 |
| 周四 | 周日 | 第 60 天 | 可以，仅余周一这一天 |

[Lean 证明](v5/filing/Deadlines.lean#L67-L92)给出了完整的数值条件。**收件日序号加上允许顺延的天数，至少要达到 30。** 这个反例推翻了“第 29 天收到建议就一定无解”的说法。两例均假设同一次决定、只有周末闭门、下周一办公，且没有草案程序或特别命令改变期限。是否构成实际法律冲突还要查适用程序和具体事实。

其他例子包括[照护授权中两名成年见证人的年龄](v5/accrual/Witnesses.lean#L14-L43)和[公制与英制坡度上限的差异](v5/transportRegs/Road.lean#L10-L13)。

### 退款暂存就能最终抵债吗？

[第62D章第5条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section5)涉及托管，[第2条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62D/Section2)列明最终抵销的门槛。认证债务与退款各50美元，听证核减一美分后，若按核定额重新审查门槛，已暂存的款项也不能直接抵债。[模型和证明](v5/civilTerms/Offset.lean)将暂存、听证、中止与实际入账分开。按最终额重检属于待核的解释前提。

## 从原文到证明

1. [原文台账](data/inventory.csv)共 45,338 项。42,986 项有正文，2,352 项为空，包含废止、保留及待核记录。
2. [批量翻译](v3/stats.json)得到 42,100 项带候选规则的记录。另有 784 项仅保留文本，102 项隔离待核。共 500,079 个片段中，315,479 个有候选规则。能编译不代表已经正确理解法条。
3. [专题证明](PROGRESS.md)登记了 23,426 个不同定理，涉及 50,683 个去重后的原文与定理组合。每行都有主张、假设、限制、源码位置和法源编号。
4. [工程复验](VERIFY.md)共 605 个专题模块、27,653 条具名证明，包含辅助结论。本地冷编译与 DGX Spark 分批复验一致。部分专题还以 Z3 检查反例。

下载仓库并解压，打开[离线检索页](data/index.html)即可查看各组进度、定理、限制、法源链接和 SHA-256 摘要。要在本机展开原文，可在解压目录中运行 `python3 -B v5/browse_topics.py` 后重新打开页面。待核项目包括第282章的废止索引和252 CMR 1 的序言。宪法未登记的 10 项含 8 个标题和 2 个说明类条目。项目未做全量两两比较。

[详细核查与遗留问题](PROGRESS.md) · [法源与版本](SOURCES.md) · [复验步骤](VERIFY.md)

本项目用于研究。实际适用时请核对相应时点的官方文本和具体事实。

第113章和169章仅作历史模型。第175D章目录疑有缺漏，标作第3条的记录38955与[第175H章第3条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175H/Section3)内容相似。归属待核，不纳入证明登记。
