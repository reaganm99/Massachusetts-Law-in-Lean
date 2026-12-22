# 马萨诸塞州法律的 Lean 形式化

[English](README.md) · [逐章核对表](data/coverage.csv) · [逐命题证据](data/evidence.csv) · [各批进度](PROGRESS.md) · [复验指南](VERIFY.md)

据我们对公开项目的检索，这是**首个专门面向马萨诸塞州，同时为州宪法、成文法和行政法规建立全州法源目录，并公开条文与 Lean 定理对应关系的项目**。首创主张限于上述范围。我们列出了[对照项目、检索方式和判断依据](SOURCES.md#prior-work)，欢迎提供更早的公开成果。

## 目前做到了哪一步

2026 年 12 月 23 日，第 34 批。每章或宪法条目至少有一个从实质法文提出、由 Lean 检查的局部命题或具体算例，才计入“已有证明”。同一组只计一次。

| 法源 | 已有证明 / 总组数 | 占比 | 待登记 | 直接关联定理的原文 / 非空原文 |
|---|---:|---:|---:|---:|
| 州宪法 | 223 / 233 | 95.71% | 10 | 223 / 233 |
| 成文法 | 614 / 615 | 99.84% | 1 | 1,068 / 24,620 |
| 行政法规 | 1,487 / 1,488 | 99.93% | 1 | 1,681 / 18,133 |
| **合计** | **2,324 / 2,336** | **99.49%** | **12** | **2,972 / 42,986** |

**99.49% 衡量每组有没有一项证明。** 如果只计至少有一项定理单独关联该组的情形，结果为 2,324 组（99.49%）。所有已登记组均有本组独立命题，另有跨组证明。逐条计算，直接关联定理的非空原文占 6.91%。目前通过整条语义验收的记录为 0 条。快照仍有缺页、旧版本和待核条界，无法据此断言已收全所有现行法。

**补充规章单列统计。** 在另存的675份文件或分节中，已有498份机关材料对应641项额外的 Lean 证明。[查看补充规章索引](PROGRESS.md#additional-regulations)。其中包含不同版本及附件，不能把文件数视为规章章数。上表分母和直接关联原文仅计算固定快照，编译总数包括两部分。

## 超过油价门槛，为什么拖车燃油附加费系数会是负数？

按[2023 年 12 月版 220 CMR 272.05](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=3)，假设前三个周一的柴油价格都是每加仑 3.200 美元。均价高于 3.196 美元，已触发授权条件，但[第 4 页公式](https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download#page=4)算出的系数约为 **−0.03454%**。

[Lean 证明](v5/utility34/Towing34.lean#L4-L38)给出了全部分歧区间。每次报价精确到千分之一美元时，触发授权且系数为负，当且仅当三次报价之和介于 9.589 和 9.652 美元之间，含两端。公式扣除的 6.8% 略高于基本费用中燃料成本的实际占比 8.92/132。模型另做了一个假设检验，若改扣精确占比，系数转正与触发授权就会同步。

第 (8) 项明确附加费自愿适用。模型没有中途舍入或设置零下限，不能据此认定实际账单出现负收费或产生退款权。[后续修订提案第 19–20 页](https://www.mass.gov/doc/dpu-26-70-order-opening-rulemaking/download#page=20)另计。

## 同一笔工资，为什么相差 4,000 美元？

麻州税务局的[航空公司收入分摊规章第 (3)(b)4 项例 2](https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines)把同一笔 2,000 万美元的飞行人员工资分摊到麻州。文字说明写 **12,088,000 美元**，下方计算使用 **12,084,000 美元**。相差的 4,000 美元是算例中的工资分摊额，不能当成税款差额。

[三项 Lean 证明](v5/taxB33/Apportion.lean#L14-L44)从例 1 的飞机价值和起飞架次还原权重。精确比例为 (90/240) × (1,000/2,000) + (150/240) × (800/1,200) = 29/48。按百分数保留两位小数得到 60.42%，能复现算式。文字说明用的是 60.44%。若中间不舍入，分摊额在 12,083,333 和 12,083,334 美元之间。这里检验舍入假设，未认定法定舍入方法。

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
3. [专题证明](PROGRESS.md)登记了 3,145 个不同定理，涉及 3,947 个去重后的原文与定理组合。每行都有主张、假设、限制、源码位置和法源编号。
4. [工程复验](VERIFY.md)共 421 个专题模块、7,139 条具名证明，包含辅助结论。本地冷编译与 DGX Spark 分批复验一致。部分专题还以 Z3 检查反例。

下载仓库并解压，打开[离线检索页](data/index.html)即可并排查看各组进度、定理、限制和原文。待核项目包括第282章的废止索引和252 CMR 1 的序言。宪法未登记的 10 项含 8 个标题和 2 个说明类条目。项目未做全量两两比较。

[详细核查与遗留问题](PROGRESS.md) · [法源与版本](SOURCES.md) · [复验步骤](VERIFY.md)

本项目用于研究。实际适用时请核对相应时点的官方文本和具体事实。

第113章和169章仅作历史模型。第175D章目录疑有缺漏，标作第3条的记录38955与[第175H章第3条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175H/Section3)内容相似。归属待核，不纳入证明登记。
