import Std
namespace MA.RightsCalendar
abbrev docket (start last day : Nat) := start≤day ∧ day≤last
--@ 18646 | 相邻会期首日与前一会期最后营业日按相邻日期衔接时，每日最多属于一册且中间无空档 | 开始日已确定为一月第一个周三，按日计到前一日营业结束，未推断非营业时间
theorem switch (first next last d : Nat) (h : first≤d ∧ d≤last) (n : 0<next) :
 (docket first (next-1) d ↔ ¬docket next last d) := by unfold docket; omega
abbrev tailPeriod (qualified : Bool) (effective last now : Nat) :=
 qualified ∧ effective<last ∧ last≤now ∧ now<last+4
--@ 24991 | 终止事件相隔两年时，以首次替代最后一次，会错过两个周年格点的延续期 | 已在生效时具备资格，仅第3及4节，按周年格点及右端开区间作测试，不解当天时刻
theorem lastEvent (first now : Nat) (h : 0<first) :
 (tailPeriod true 0 (first+2) now ∧ ¬tailPeriod true 0 first now) ↔ first+4≤now ∧ now<first+6 := by
 simp [tailPeriod]; omega
--@ 24991 | 即使当时符合资格，终止恰在生效日不满足后于生效日的条件 | 仅本节延续路径
theorem sameDay (d t : Nat) : ¬tailPeriod true d d t := by simp [tailPeriod]
abbrev charter (study compare assess : Bool) := study && compare && assess
--@ 24309 | 比较其他可行形式和评估改革效果是不同任务，完成全部研究可得出不改革意见 | assess涵盖回应性、问责、经济效率等判断，结论内容未作为合规要件
theorem duties : ¬charter true false true ∧ ¬charter true true false ∧ charter true true true := by decide
abbrev campus (board commissioner trustees : Bool) := (board || commissioner) && trustees
--@ 27160 | 许可两机关择一与校董会租赁安排不能相互替代 | 合格银行且采用租赁情形，将两项程序合取，不断言机关必须批准
theorem twoRoles : campus true false true ∧ campus false true true ∧ ¬campus true true false := by decide
abbrev weigh (qualifying : Bool) (month sworn : Nat) :=
 qualifying → ((month=3 ∨ month=4) ∧ 0<sworn)
--@ 29320 | 适格运输地年度任命时增加宣誓人员不能弥补推迟到五月 | 任命机关正确，石、砾石或沙运输已满足，单次任命
theorem marchApril (n : Nat) : weigh true 3 1 ∧ weigh true 4 1 ∧ ¬weigh true 5 (n+1) := by
 simp [weigh]
abbrev postClosure (finish endCare delivered : Nat) := finish+5≤endCare ∧ delivered≤endCare
--@ 32024 | 监管确实延长到第七年时，第六年交齐档案不违反按实际期末计算的交接期限 | 实际持续观察维护且符合许可证，整数周年，另将固定第五年读法保留作对照
theorem longerCare (c : Nat) : postClosure c (c+7) (c+6) ∧ ¬postClosure c (c+5) (c+6) := by
 unfold postClosure; omega
abbrev exams (count : Nat) (written partialOral consent : Bool) :=
 count≥2 ∧ written ∧ (partialOral → consent)
--@ 32049 | 获准部分口试不能替代书面主体，也不能弥补每年只有一次考试 | 适用考试要求，时间地点与形式合格，不推定补考当然权
theorem oral : exams 2 true true true ∧ ¬exams 2 false true true ∧
 ¬exams 2 true true false ∧ ¬exams 1 true false false := by decide
abbrev advance (elect : Bool) (estimate actual : Nat) := elect → estimate=actual
--@ 32939 | 两月总额相等无法取代按月预拨，前月少一单位后月多一单位仍双月不符 | 已选联邦管理，actual是实际拨款而非实际福利支出，月估算合法确定
theorem timing (a b : Nat) (h : a>0) :
 a+b=a-1+(b+1) ∧ ¬advance true a (a-1) ∧ ¬advance true b (b+1) := by
 simp [advance]; omega
abbrev report (elapsed : Nat) (urgent : Bool) := 6≤elapsed ∨ urgent
--@ 33562 | 距上次书面报告仅五个月也可能因行政处置判断提前触发 | 时间按月末，紧急标记由主管判断，收件人为州长
theorem urgent (m : Nat) : (report m true ∧ ¬report m false) ↔ m<6 := by simp [report]
abbrev early (perishable falls published : Bool) (worth cost : Nat) :=
 (perishable ∨ falls ∨ worth<cost) ∧ published
--@ 33877 | 等值不能仅据成本提前变卖，易腐则可另走一支，但仍须预先公告 | 两月内合规公开拍卖，本市报纸已合理预告时地，预计价值比较
theorem sale (v : Nat) : ¬early false false true v v ∧ early true false true v v ∧
 ¬early true true false v (v+1) ∧ early false false true v (v+1) := by simp [early]
abbrev inspect (admin delegate s54 s59 : Bool) :=
 (admin || delegate) && (s54 || s59)
--@ 34435 | 经授权代理人只面对第59节持牌场所也可落入检查授权，未获授权者不能仅据两证进入 | 第2节合规检查目的及经营场所限定，未处理另行搜查限制
theorem entry : inspect false true false true ∧ ¬inspect false false true true ∧
 ¬inspect true false false false := by decide
abbrev notice (attested inHand abode : Bool) (lead : Nat) :=
 attested ∧ (inHand ∨ abode) ∧ 10≤lead
--@ 34667 | 对所有人或代理人通常住所留置经证明副本可替代亲交，九日提前量不能靠双重递交补足 | 章内无另定，按至少十日解释，住所含最后或通常住所
theorem serve : notice true false true 10 ∧ ¬notice true true true 9 ∧ ¬notice false true true 10 := by decide
abbrev explicitPerson (leaseMonths : Nat) (mortgagePoss : Bool) :=
 120<leaseMonths ∨ mortgagePoss
--@ 34679 | 十年租期恰在界点未满足超十年列举，另有占有抵押权人身份则仍落入列举 | 仅60A与60B的两项明确列举，非穷尽定义，未入选不推定排除
theorem possession : ¬explicitPerson 120 false ∧ explicitPerson 121 false ∧ explicitPerson 120 true := by decide
abbrev moreTrustees (interested income : Bool) (n : Nat) := interested ∧ income ∧ 0<n
--@ 40722 | 利害关系人申请时任命两位受托人不因复数被排除，增加人数不能取代申请 | 前节动产收益权已定，持续相关配偶生存期间，任命是裁量
theorem probate : moreTrustees true true 2 ∧ ¬moreTrustees false true 3 ∧ ¬moreTrustees true true 0 := by decide
abbrev survives (parties deaths paid total : Nat) := 0<deaths ∧ deaths<parties ∧ paid<total
--@ 43748 | 有生存者的复数当事人中，清偿差一单位与完全清偿对死亡后程序准用结果不同 | 同一方、无其他消灭事由，仅判断有生存者可援用的情形，不断言程序逐项相同
theorem debt (d : Nat) : survives 3 2 d (d+1) ∧ ¬survives 3 2 d d := by simp [survives]
end MA.RightsCalendar
#print axioms MA.RightsCalendar.switch
#print axioms MA.RightsCalendar.lastEvent
#print axioms MA.RightsCalendar.sameDay
#print axioms MA.RightsCalendar.duties
#print axioms MA.RightsCalendar.twoRoles
#print axioms MA.RightsCalendar.marchApril
#print axioms MA.RightsCalendar.longerCare
#print axioms MA.RightsCalendar.oral
#print axioms MA.RightsCalendar.timing
#print axioms MA.RightsCalendar.urgent
#print axioms MA.RightsCalendar.sale
#print axioms MA.RightsCalendar.entry
#print axioms MA.RightsCalendar.serve
#print axioms MA.RightsCalendar.possession
#print axioms MA.RightsCalendar.probate
#print axioms MA.RightsCalendar.debt
