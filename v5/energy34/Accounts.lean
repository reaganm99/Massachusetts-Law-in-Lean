import Std
namespace MA.Accounts34

def shutoffShield (hardship illness winter allAtLeast65 minor : Bool) (youngestMonths : Nat) :=
  hardship ∧ (illness ∨ youngestMonths < 12 ∨ winter ∨ (allAtLeast65 ∧ minor))
-- https://www.mass.gov/files/220_cmr_25.00_2_6_09_tel._corr._5_14_12.pdf
--% m220-68 | 220 CMR 25.03(1) | 最小儿童满12个月当天，仅婴儿路径退出；没有疾病和冬季事由时，全体成年人至少65岁且困难仍可保护有未成年人的家庭 | 按2009版所列，经有效证明、同住且仍有未成年人，困难按定义；不排除更新或其他保护
theorem birthday (older poor : Bool) :
    (shutoffShield poor false false older true 11 ↔ poor) ∧
    (shutoffShield poor false false older true 12 ↔ poor ∧ older) := by
  cases older <;> cases poor <;> unfold shutoffShield <;> decide

def automatic (paidMonths longestLag : Nat) := 24 ≤ paidMonths ∧ longestLag ≤ 45
-- https://www.mass.gov/files/220_cmr_26.00_9-8-17.pdf
--% m220-69 | 220 CMR 26.04 | 24个月账单均已付清仍可能不达自动退保证金门槛，窗口中最迟付款46天即不合，45天则合 | 非住宅账户，指定连续24月，按收单后45日内付清读法，未判其他窗口；退款还含未入账利息
theorem lastDay (d : Nat) :
    (automatic 24 d ∧ ¬automatic 24 (d+1)) ↔ d=45 := by simp [automatic]; omega

def continuePlan (previous first second : Bool) (months : Nat) :=
  ¬((previous ∧ first) ∨ (first ∧ second)) ∧ months ≤ 3
-- https://www.mass.gov/files/220_cmr_27.00.pdf
--% m220-70 | 220 CMR 27.00 | 三张历史账单中同为两次逾期，分隔出现时可受三个月分期继续服务保护，相邻出现则不能据此要求 | 住宅气电，完整三张已确定应付账单，正在按计划还款；不推出可要求预存款或可停供
theorem consecutive : continuePlan true false true 3 ∧ ¬continuePlan true true false 3 ∧
    ¬continuePlan true false true 4 := by unfold continuePlan; decide

def changeDate (receive anniversary : Nat) := max (receive+30) anniversary
-- https://www.mass.gov/files/220_cmr_28.00.pdf
--% m220-71 | 220 CMR 28.04(1) | 即使距上次请求已过十二个月，本次变更仍可能超过收件后30日，恰在前次生效周年日更晚时 | 公寓公共区域，合格书面请求，既往变更生效周年日另给，排除未计量照明例外
theorem status (receipt anniversary : Nat) :
    changeDate receipt anniversary > receipt+30 ↔ receipt+30 < anniversary := by
  unfold changeDate; omega

def tenantGate (atInspection atCitation _now : Bool) (copyDay : Nat) :=
  atInspection ∧ atCitation ∧ copyDay ≤ 60
-- https://www.mass.gov/files/220_cmr_29.00.pdf
--% m220-72 | 220 CMR 29.05(2)–(3) | 已经搬走但在检查和认定时均是住户兼公用事业客户者，第60日交副本仍过所列门槛；第61日才交阻却退款 | 1994版所引卫生规范，假设合格通知已收、业主信息齐全，只检两项，不推定实际可退
theorem moved : tenantGate true true false 60 ∧ ¬tenantGate true true true 61 ∧
    ¬tenantGate false false true 60 := by unfold tenantGate; decide

def allowed (index equity : Nat) :=
  min 1450 (max 1150 (index + if equity ≤ 2500 then 350 else if equity < 7500 then 300 else 250))
-- https://www.mass.gov/files/220_cmr_31.00.pdf
--% m220-73 | 220 CMR 31.02–31.03 | 水公司权益率从25%升至25.01%，允许回报严格下降的充要条件是指数大于8%且小于11.5%，上下限使其余区域无差 | 非负指数，均以基点计，已选择公式，主管无特例，仅可反驳推定
theorem clipped (index : Nat) :
    allowed index 2500 > allowed index 2501 ↔ 800 < index ∧ index < 1150 := by
  simp [allowed]; omega

-- For samples of 100, each rate numerically equals its corresponding count.
def acceptable (count limit : Nat) := count ≤ limit
-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(2)(b),(3)(b)–(c),(4)(b),(e) | 若将公式的defectives按定义读作不合格件数，则每百件有一件带两个缺陷时，限值1下与正文按缺陷总数比较得相反结果 | 2020版原PDF第4至5页，100件同一组别，按过程平均值示例，不判断批次验收
theorem countUnit : acceptable 1 1 ∧ ¬acceptable 2 1 := by unfold acceptable; decide

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(4)(b),(e) | 百件过程均值比较，按件通过而按缺陷数不过恰在阈值落入件数与缺陷总数的左闭右开区间，超过10须用每百件缺陷数 | 只检两种分子读法，整数量，非抽样选表或解释裁决
theorem discrepancy (units extra limit : Nat) :
    (acceptable units limit ∧ ¬acceptable (units+extra) limit) ↔
    units ≤ limit ∧ limit < units+extra := by unfold acceptable; omega

-- Do not divide before comparing. Products are rates times the common sample size.
def printedScaled (singles doubles : Nat) := 100*(singles+doubles)
def proseScaled (singles doubles : Nat) := 100*(singles+2*doubles)
-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(2)(b),(3)(c) | 将样本划作无缺陷、一个及两个缺陷三类，公式和行文两项每百件率可共用同一精确值当且仅当双缺陷件数为零 | 非空，使用同一正样本量交叉比较，不舍入。假定公式defectives沿用本节定义，不改原文
theorem commonReading (good one two : Nat) (_nonempty : good+one+two > 0) :
    (∃ scaled, printedScaled one two = scaled ∧ proseScaled one two = scaled) ↔ two=0 := by
  constructor
  · rintro ⟨_,h,k⟩
    unfold printedScaled at h
    unfold proseScaled at k
    omega
  · intro h; subst two; exact ⟨100*one,by simp [printedScaled],by simp [proseScaled]⟩

def petition (day : Nat) (harm cessation materials : Bool) :=
  day ≤ 15 ∧ harm ∧ cessation ∧ materials
-- https://www.mass.gov/doc/220-cmr-4500-12-24-21/download
--% m220-75 | 220 CMR 45.03(4) | 临时救济申请第15日交齐其他材料且证明不可弥补损害，仍须证明服务很可能停止；第16日才交则两项证明也不够 | 随投诉并针对(3)(a)通知，收件后按日，无获准延期；仅审理门槛
theorem interim (stop : Bool) :
    (petition 15 true stop true ↔ stop) ∧ ¬petition 16 true true true := by
  cases stop <;> unfold petition <;> decide

end MA.Accounts34
#print axioms MA.Accounts34.birthday
#print axioms MA.Accounts34.lastDay
#print axioms MA.Accounts34.consecutive
#print axioms MA.Accounts34.status
#print axioms MA.Accounts34.moved
#print axioms MA.Accounts34.clipped
#print axioms MA.Accounts34.countUnit
#print axioms MA.Accounts34.discrepancy
#print axioms MA.Accounts34.commonReading
#print axioms MA.Accounts34.interim
