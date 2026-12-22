import Std
namespace MA.Returns33

inductive Form | combinedIncome | nonIncome | info deriving DecidableEq
def monthlyDeadline (member sameYear : Bool) (f : Form) :=
  if member && (f == .combinedIncome || (f == .nonIncome && sameYear)) then 4 else 3
-- https://www.mass.gov/regulations/830-CMR-62c111-return-due-dates-for-s-corporations-included-in-a-combined-group
--% m830-113 | 830 CMR 62C.11.1(3)(a)–(b) | 集团纳税成员的计税年度若与集团错开，非所得额申报与信息表同按第三个月，年度相同则仅前者改为第四个月 | S公司；只比较各自年度结束后的月序，第15日，不等同于实际同日，不处理另获延期
theorem returnType (same : Bool) :
    (monthlyDeadline true same .nonIncome = monthlyDeadline true same .info ↔ ¬same) ∧
    monthlyDeadline true same .combinedIncome = 4 := by cases same <;> decide

inductive Frequency | annual | quarter | monthly deriving DecidableEq
def initialPeriod (tax : Nat) := if tax≤100 then Frequency.annual else
  if tax≤1200 then Frequency.quarter else Frequency.monthly
-- https://www.mass.gov/regulations/830-CMR-62c162-sales-and-use-tax-returns-and-payments
--% m830-114 | 830 CMR 62C.16.2(4)(b)–(e) | 估计的非餐饮税恰1200美元时仍按季档，误加任何正额餐饮税就会错入月档 | 按网页门槛比较初次选档，普通16(h)卖方，整美元；不使用网页所载历史缴纳日、降频及疫情规则
theorem mealExclusion (meals : Nat) (h : meals>0) :
    initialPeriod 1200 = .quarter ∧ initialPeriod (1200+meals) = .monthly := by
  simp [initialPeriod,show ¬1200+meals≤100 by omega,show ¬1200+meals≤1200 by omega]

def threshold (n : Nat) := n>150000
-- https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise
--% m830-115 | 830 CMR 62C.16B.1(5)(a) | 两个税种合并后过线而逐税种均不过线，恰在两项均不超十五万且第二项大于第一项可用余额时 | 同一纳税人上历年两个独立税种，整美元，已扣法定排除，未断定其他例外
theorem crossTax (a b : Nat) :
    threshold (a+b) ∧ ¬threshold a ∧ ¬threshold b ↔
    a≤150000 ∧ b≤150000 ∧ 150000-a<b := by unfold threshold;omega

def adequate (paid collected prior : Nat) :=
  collected≤paid ∨ (0<prior ∧ 4*prior≤5*paid)
def shield (paid total : Nat) := 7*total≤10*paid
-- https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise
--% m830-115 | 830 CMR 62C.16B.1(3)–(4),(6) | 当期和上期均100且前21日已收80时，按期缴70至79会差欠预付款但满足七成免罚条件 | 2021年12月13日以后，有上月税，整单位，适用预缴，按八成最低值，不推定免于补缴
theorem underpaid (paid : Nat) :
    ¬adequate paid 80 100 ∧ shield paid 100 ↔ 70≤paid ∧ paid<80 := by
  unfold adequate shield;omega

def inspect (appointed evidence authorized necessary : Bool) :=
  appointed && evidence && authorized && necessary
-- https://www.mass.gov/regulations/830-CMR-62c211-confidentiality-of-tax-information
--% m830-117 | 830 CMR 62C.21.1(4)(a)2 | 公司受托人员工获授权并有任命证据后，任期届满或超出履职必要范围仍阻却本条查阅路径 | 死者或法律上无行为能力者的个人申报，任命证据应令主管满意，仅该身份
theorem fiduciary (active needed : Bool) :
    ¬inspect active true true needed ↔ ¬active ∨ ¬needed := by
  cases active <;> cases needed <;> decide

def deliver (headWritten named purpose needed : Bool) :=
  headWritten && named && purpose && needed
-- https://www.mass.gov/regulations/830-CMR-62c221-exchange-of-information-with-other-taxing-authorities
--% m830-119 | 830 CMR 62C.22.1(4)–(5)(a) | 向其他州税务机关交付时，正式负责人请求和指定收件人缺一不可，不能由收件人获指定替代负责人请求 | 假定机关有权、其余书面材料与互惠条件均满足，专为税务且必要，非联邦路径
theorem exchange :
    ¬deliver false true true true ∧ ¬deliver true false true true ∧
    deliver true true true true := by decide

def determination (endDay sent : Nat) := max 31 endDay < sent
-- https://www.mass.gov/regulations/830-CMR-62c24a1-unified-audit-procedures-for-pass-through-entities
--% m830-120 | 830 CMR 62C.24A.1(4)(e),(g) | 及时请求会议后，仅按拟议调整通知后31日等待会误放行恰在会议尚未结束或同日发出的决定 | 审计未终止，日期按整数日严格解释after，若允许同日稍后办理则边界另论
theorem conference (ending sent : Nat) :
    31<sent ∧ ¬determination ending sent ↔ 31<sent ∧ sent≤ending := by
  unfold determination;omega

def retainThrough (due filed : Nat) := max due filed + 36
-- https://www.mass.gov/regulations/830-CMR-62c251-record-retention
--% m830-121 | 830 CMR 62C.25.1(8)(d) | 长期持有资产的成本基础记录若按取得年度申报起算会提前，差额恰等于两年度相应较晚日的间隔 | 未来处置记录，未获提前销毁同意，按周年月，仅本项最低限，不排除更长期间
theorem disposition (early due filed : Nat) (h : early<due) :
    retainThrough due filed > early+36 ∧
    retainThrough due filed-(early+36)=max due filed-early := by
  unfold retainThrough;omega

def ordinaryAssessment (notice limitation assessed : Nat) :=
  notice+30<assessed ∧ assessed≤limitation
-- https://www.mass.gov/regulations/830-CMR-62c261-assessment
--% m830-123 | 830 CMR 62C.26.1(6)(a) | 一般补征在意向通知后尚有恰三十日期限仍无满足两项约束的整数日，至少须余三十一日 | 非免通知情形，时效末日已独立确定，不含延长或中止，严格按after计
theorem remainingDays (notice limit : Nat) :
    (∃ d, ordinaryAssessment notice limit d) ↔ notice+31≤limit := by
  constructor
  · rintro ⟨d,h⟩; unfold ordinaryAssessment at h;omega
  · intro h; exact ⟨limit,by unfold ordinaryAssessment;omega⟩

def passiveDeeming (books refund qualifyingNotice otherAction : Bool) :=
  !(books || refund || qualifyingNotice || otherAction)
-- https://www.mass.gov/regulations/830-CMR-62c262-amended-returns
--% m830-125 | 830 CMR 62C.26.2(5) | 未退款且账面未减少不推出主管未行动，时效届满前有合格通知也能阻却被动视为减免申请的路径 | 合规减额更正表，其他行动含法定其余形式；不排除主动视为及其独立后果
theorem noticeAction (letter other : Bool) :
    passiveDeeming false false letter other ↔ ¬letter ∧ ¬other := by
  cases letter <;> cases other <;> decide

def increase (before afterTax : Nat) := before<afterTax
-- https://www.mass.gov/regulations/830-CMR-62c301-changes-in-federal-taxable-income-federal-tax-credits-or-federal-taxable-estate
--% m830-126 | 830 CMR 62C.30.1(3)(a) | 以抵销后净额误判联邦变更是否增加州税，恰在税额原本上升且抵销额至少覆盖增量时漏报 | 第62章，已收最终认定通知，比较一年报告触发，抵销仅在变更后扣除，不计算利息
theorem offset (base revised credit : Nat) :
    increase base revised ∧ ¬increase base (revised-credit) ↔ base<revised ∧ revised-base≤credit := by
  unfold increase;omega

def stateChange (claimed finalOrder : Bool) (old revised : Nat) :=
  claimed && finalOrder && decide (revised<old)
-- https://www.mass.gov/regulations/830-CMR-62c30a1-changes-in-tax-due-to-any-other-united-states-or-canadian-jurisdiction
--% m830-128 | 830 CMR 62C.30A.1(3) | 同为终局外地税额下降，先前是否据此在麻州申领抵免会改变报告触发，即使补缴额另算 | 限第62章第6(a)已定义其他辖区，通知起一年；2016年12月5日起适用更正表路径
theorem priorClaim (old revised : Nat) (h : revised<old) (claimed : Bool) :
    stateChange claimed true old revised = claimed := by simp [stateChange,h]

end MA.Returns33
#print axioms MA.Returns33.returnType
#print axioms MA.Returns33.mealExclusion
#print axioms MA.Returns33.crossTax
#print axioms MA.Returns33.underpaid
#print axioms MA.Returns33.fiduciary
#print axioms MA.Returns33.exchange
#print axioms MA.Returns33.conference
#print axioms MA.Returns33.disposition
#print axioms MA.Returns33.remainingDays
#print axioms MA.Returns33.noticeAction
#print axioms MA.Returns33.offset
#print axioms MA.Returns33.priorClaim
