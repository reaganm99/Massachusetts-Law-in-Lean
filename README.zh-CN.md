# 马萨诸塞州法律的 Lean 形式化

[English](README.md) · [逐章核对表](data/coverage.csv) · [逐命题证据](data/evidence.csv) · [各批进度](PROGRESS.md) · [复验指南](VERIFY.md)

据我们对公开项目的检索，这是**首个专门面向马萨诸塞州，同时为州宪法、成文法和行政法规建立全州法源目录，并公开条文与 Lean 定理对应关系的项目**。首创主张限于上述范围。我们列出了[对照项目、检索方式和判断依据](SOURCES.md#prior-work)，欢迎提供更早的公开成果。

## 目前做到了哪一步

2026 年 12 月 22 日，第 29 批。每章或宪法条目至少有一个从实质法文提出、由 Lean 检查的局部命题或具体算例，才计入“已有证明”。同一组只计一次。

| 法源 | 已有证明 / 总组数 | 占比 | 待登记 | 直接关联定理的原文 / 非空原文 |
|---|---:|---:|---:|---:|
| 州宪法 | 223 / 233 | 95.71% | 10 | 223 / 233 |
| 成文法 | 614 / 615 | 99.84% | 1 | 1,051 / 24,620 |
| 行政法规 | 1,486 / 1,488 | 99.87% | 2 | 1,655 / 18,133 |
| **合计** | **2,323 / 2,336** | **99.44%** | **13** | **2,929 / 42,986** |

**99.44% 衡量每组有没有一项证明。** 如果只计至少有一项定理单独关联该组的情形，结果为 2,323 组（99.44%）。所有已登记组均有本组独立命题，另有跨组证明。逐条计算，直接关联定理的非空原文占 6.81%。目前通过整条语义验收的记录为 0 条。快照仍有缺页、旧版本和待核条界，无法据此断言已收全所有现行法。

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
3. [专题证明](PROGRESS.md)登记了 3,030 个不同定理，涉及 3,714 个去重后的原文与定理组合。每行都有主张、假设、限制、源码位置和法源编号。
4. [工程复验](VERIFY.md)共 369 个专题模块、6,383 条具名证明，包含辅助结论。本地冷编译与 DGX Spark 分批复验一致。部分专题还以 Z3 检查反例。

下载仓库并解压，打开[离线检索页](data/index.html)即可并排查看各组进度、定理、限制和原文。待核项目包括第282章的废止索引、252 CMR 1 的序言和950 CMR 65引用的外部分级表。宪法未登记的 10 项含 8 个标题和 2 个说明类条目。项目未做全量两两比较。

[详细核查与遗留问题](PROGRESS.md) · [法源与版本](SOURCES.md) · [复验步骤](VERIFY.md)

本项目用于研究。实际适用时请核对相应时点的官方文本和具体事实。

第113章和169章仅作历史模型。第175D章目录疑有缺漏，标作第3条的记录38955与[第175H章第3条](https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175H/Section3)内容相似。归属待核，不纳入证明登记。
