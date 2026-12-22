import Std
namespace MA.Procedures34

-- Day 0 Friday, day 3 Monday, no holiday. Input counts elapsed days.
def fridayDeadline (n : Nat) := if n ≤ 5 then n+2 else n
-- https://www.mass.gov/files/220_cmr_1.00_6_17_16.pdf
--% m220-51 | 220 CMR 1.02(4) | 周五发生起算事件，五日期限会比六日期限还晚一天届满 | 无假日且正常开闭门，仅比较5与6日，无另加送达时间
theorem inversion : fridayDeadline 5 = 7 ∧ fridayDeadline 6 = 6 ∧
    fridayDeadline 5 > fridayDeadline 6 := by decide

-- Index 0 Monday. Count qualified elapsed days after the triggering day.
def dayCount (start term : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => dayCount start term d + if term ≤ 5 ∧ (start+d+1)%7 ≥ 5 then 0 else 1
-- https://www.mass.gov/files/220_cmr_1.00_6_17_16.pdf
--% m220-51 | 220 CMR 1.02(4) | 七种起始星期中，恰周二至周五发生事件的五日与六日期限分别落在其后第7与第6日 | 无额外假日或延期，起始日不计。只检所述两日为计数首次达到且当日开门，不概括所有顺延
theorem weekdays : ∀ s : Fin 7,
    (dayCount s.val 5 6 < 5 ∧ 5 ≤ dayCount s.val 5 7 ∧ (s.val+7)%7 < 5 ∧
    dayCount s.val 6 5 < 6 ∧ 6 ≤ dayCount s.val 6 6 ∧ (s.val+6)%7 < 5) ↔
    1 ≤ s.val ∧ s.val ≤ 4 := by decide

def mayDispense (necessary contrary : Bool) := necessary && contrary
def beyondThree (notice comments permanent : Bool) := notice && comments && permanent
-- https://www.mass.gov/files/220_cmr_2.00_6_17_16_0.pdf
--% m220-52 | 220 CMR 2.04(3) | 原紧急性与公共利益认定足以打开免程序入口，却不能替代有效期内正式采纳，即便已通知且开放意见 | 无须公听的分支，已载明理由并备案，超过三个月仅检必要条件
theorem emergency : mayDispense true true ∧ ¬beyondThree true true false ∧
    ¬mayDispense true false := by decide

-- Year with 31 days in January, 28 days in February.
def dateForTariff (jan : Nat) := if jan + 14 ≤ 31 then 32 else 60
-- https://www.mass.gov/files/220_cmr_5.00_9-8-17_0.pdf
--% m220-53 | 220 CMR 5.02(4)(a)–(b) | 平年1月17及18日分别申报，气电水费表生效日跳过28天，合同最早日期只差一天，二者先后次序逆转 | 按14日届满所在月的下月首日，申报日已确定，无特别许可或顺延
theorem monthCliff : dateForTariff 18 - dateForTariff 17 = 28 ∧
    dateForTariff 17 < 17+30 ∧ dateForTariff 18 > 18+30 ∧ (18+30)-(17+30)=1 := by decide

def seasonal (lead : Nat) (winter list docs : Prop) :=
  45 ≤ lead ∧ (winter → list ∧ docs)
-- https://www.mass.gov/files/220_cmr_6.00_6_17_16_0.pdf
--% m220-54 | 220 CMR 6.04,6.11 | 恰提前45日，非冬季与冬季申报所列要求发生差别，当且仅当缺少上年费用明细或调节文档 | 无主管另行通知，标准表已齐，月报独立处理
theorem winterPacket (list docs : Prop) :
    (seasonal 45 False list docs ∧ ¬seasonal 45 True list docs) ↔ ¬list ∨ ¬docs := by
  simp [seasonal]; grind

def planGate (filed tables comparison reconcile waived : Bool) :=
  filed && tables && comparison && (reconcile || waived)
-- https://www.mass.gov/files/220_cmr_7_00_11_21_14.pdf
--% m220-55 | 220 CMR 7.02(1)–(5) | 按期提三年计划且表中单列和对比上期支出，仍不能以对比表代替考虑上期收入盈亏，除非此项已获豁免 | 仅对此项特许例外，假定额外材料齐全；只判四项门槛
theorem priorBalance (waiver : Bool) :
    planGate true true true false waiver = waiver := by cases waiver <;> decide

-- https://www.mass.gov/files/220_cmr_8.00_7_10_09.pdf
--% m220-56 | 220 CMR 8.03(1)(c) | 报价提交与收件可能不同日，答复截止迟于提交后90日节点当且仅当送达延迟超过60天 | 合格设施售电，答复自收件起算，未达成条款仅可申请调查，不自动认定违法
theorem lag (sent received : Nat) (h : sent ≤ received) :
    (received+30 > sent+90 ↔ received-sent > 60) ∧
    (received+30 = sent+90 ↔ received-sent = 60) := by omega

def reduction (months proceeds book : Nat) := if months ≤ 48 then proceeds-book else 0
-- https://www.mass.gov/files/220_cmr_11.00_6_17_16_0.pdf
--% m220-57 | 220 CMR 11.03 Transition Cost Recovery | 向非受管制关联方转让后再转第三方，48个月内只冲减超出账面净值部分，正额恰在未过窗且溢价时产生 | 限该过渡成本路径，按月周年含端点，假定待冲减额充足
theorem premium (m p b : Nat) : 0 < reduction m p b ↔ m ≤ 48 ∧ b < p := by
  unfold reduction; split <;> omega

def eligible (best minimal accurate : Bool) := best && minimal && accurate
def sharedStaffBooks (active separateBooks : Bool) := active && separateBooks
-- https://www.mass.gov/files/220_cmr_12.00_10_3_08.pdf
--% m220-58 | 220 CMR 12.03(15)–(17) | 即使三项证明成立并已经有效获准共享员工，仍需分账；获准前只有三项证明也不够 | 竞争性能源关联方，豁免仅针对人员隔离，未推断成本分配已履行
theorem books : eligible true true true ∧ ¬sharedStaffBooks true false ∧
    ¬sharedStaffBooks false true ∧ sharedStaffBooks true true := by decide

def demandDisclosure (monthsBack : Nat) := monthsBack ≤ 36
-- https://www.mass.gov/files/220_cmr_14.00_6_17_16.pdf
--% m220-59 | 220 CMR 14.03(8)(a)1–2 | 最近一次按需计费仅在第13到36个月时，按最近12个月决定是否披露需求数据会漏判 | 授权齐全，月序从1起，近12月为需提供资料期，估算另须说明
theorem lookback (n : Nat) :
    demandDisclosure n ∧ ¬ n ≤ 12 ↔ 13 ≤ n ∧ n ≤ 36 := by unfold demandDisclosure; omega

def rejectionReport (day : Nat) (effectShown : Bool) := day ≤ 10 ∧ effectShown
-- https://www.mass.gov/files/220_cmr_17.00_8_20_10.pdf
--% m220-60 | 220 CMR 17.03(1),17.04(3) | 历史招标允许因资产负债表负担拒绝，恰第十个工作日报告迟一天即不及时，空报未展示影响也不够 | 2009年7月到2014年6月计划，已判断不合理且拒绝，计工作日
theorem cliff (d : Nat) :
    rejectionReport d true ∧ ¬rejectionReport (d+1) true ∧ ¬rejectionReport d false ↔ d=10 := by
  simp [rejectionReport]; omega

end MA.Procedures34
#print axioms MA.Procedures34.inversion
#print axioms MA.Procedures34.weekdays
#print axioms MA.Procedures34.emergency
#print axioms MA.Procedures34.monthCliff
#print axioms MA.Procedures34.winterPacket
#print axioms MA.Procedures34.priorBalance
#print axioms MA.Procedures34.lag
#print axioms MA.Procedures34.premium
#print axioms MA.Procedures34.books
#print axioms MA.Procedures34.lookback
#print axioms MA.Procedures34.cliff
