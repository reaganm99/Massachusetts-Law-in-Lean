import Std
namespace MA.Payments35
-- https://mtrs.state.ma.us/about-us/807-cmr-12-00-rollover-distributions-trust-trust-transfers/
-- https://mtrs.state.ma.us/about-us/807-cmr-13-00-transfer-membership-retirementplus-members/
-- https://mtrs.state.ma.us/about-us/807-cmr-14-00-purchase-creditable-service-prior-vocational-work-experience/
-- https://mtrs.state.ma.us/about-us/807-cmr-15-00-confidentiality-information/
-- https://mtrs.state.ma.us/about-us/807-cmr-16-00-qualified-excess-benefit-arrangement/
-- https://mtrs.state.ma.us/about-us/807-cmr-17-00-workers-compensation-benefit-offset-verification/
-- https://mtrs.state.ma.us/about-us/807-cmr-18-00-mandatory-direct-deposit/
-- https://mtrs.state.ma.us/about-us/807-cmr-19-00-eligibility-state-service-purchase/
-- https://mtrs.state.ma.us/about-us/807-cmr-20-00-employer-qualified-governmental-plan/
-- https://mtrs.state.ma.us/about-us/807-cmr-24-00-shared-employees/

-- Direct transfers and purchase credit are different directions of payment.
def outbound (year : Nat) (taxable afterTax : Prop) :=
  taxable ∨ (2002 ≤ year ∧ afterTax)
def inbound (taxable hardship : Prop) := taxable ∧ ¬hardship
--% m807-26 | 807 CMR 12.01 与12.02 | 非困难且排除其余限制后，转出与转入对同一非应税部分的分歧恰在2002年起的税后雇员缴款 | 只测应税性排除，转出目的地、分账和转入来源条件另核，不推直接承接权
theorem directional (year : Nat) (taxable afterTax : Prop) :
    (outbound year taxable afterTax ∧ ¬inbound taxable False) ↔
    2002 ≤ year ∧ afterTax ∧ ¬taxable := by
  unfold outbound inbound
  grind
def available (mandatory everMandatory elected missed : Prop) :=
  ¬mandatory ∧ ¬everMandatory ∧ ¬elected ∧ ¬missed
--% m807-27 | 807 CMR 13.04(1)–(3) | 仅查现时强制身份与已选记录，仍会误放行曾强制参加者或错过先前机会者 | 仅转入，已选含明确拒绝，自对应入会或退款再入会时点核先前机会
theorem missedElection (now past chose missed : Prop) :
    (¬now ∧ ¬chose ∧ ¬available now past chose missed) ↔
    ¬now ∧ ¬chose ∧ (past ∨ missed) := by
  unfold available
  grind
--% m807-27 | 807 CMR 13.03–13.04 | 退款后在分界日之后直接重入与先入其他系统再转入，假设后者无其他排除，只有后者进入选择入口 | 2001年7月1日之后，排除波士顿中转，非所有中转都能再选
theorem differentRoute :
    ¬available True False False False ∧ available False False False False := by simp [available]
--% m807-28 | 807 CMR 14.02–14.04 | 已有四个可查合格年份而其中一年已获学分，若先封顶三年再剔除重复，可能少买一年 | 假设最近一年重复，仅比较按剩余合格年份倒序选与先锁三年，未认定机关顺序
theorem orderOfScreening (n : Nat) (h : n ≥ 1) :
    (min n 3 - 1 < min (n-1) 3 ↔ 4 ≤ n) ∧
    (min n 3 - 1 + 1 = min (n-1) 3 ↔ 4 ≤ n) := by omega
--% m807-28 | 807 CMR 14.06 | 按半职实际年薪与错误折为等额全职年薪相比，缴费计算基数差恰为实际年薪 | 最后入会兼任半职，假设同工资率等比例，未测试利率和最终金额
theorem wageBase (actual : Nat) : 2*actual-actual = actual := by omega
inductive Field where | address | birth | identifier deriving DecidableEq
def permitted (f : Field) := f ≠ .identifier ∧ f ≠ .birth
--% m807-29 | 807 CMR 15.01–15.03 | 候选人专门请求路径从三类个人信息剔除两类后只剩地址 | 限定合格候选人请求在职与退休成员资料，另行公开规则不在内，仅形式类别
theorem candidateFields (f : Field) : permitted f ↔ f = .address := by
  cases f <;> simp [permitted]
def excess (benefit ceiling : Nat) := benefit - ceiling
--% m807-30 | 807 CMR 16.01 | 若超额安排只补足法定限额截去的部分，则原计划封顶金额与差额之和恰好恢复原额，超过限额才需正差额 | 假设限额已按个案确定且为唯一削减因素，未断言拨款到账
theorem restoreAmount (due cap : Nat) :
    min due cap + excess due cap = due ∧ (0 < excess due cap ↔ cap < due) := by
  unfold excess
  omega
def lateHold (elapsed : Nat) (answered notified chance : Prop) :=
  elapsed > 60 ∧ ¬answered ∧ notified ∧ chance
--% m807-31 | 807 CMR 17.02(b) | 第六十一日仍未回表也不能仅凭逾期启动暂停，尚缺通知或听证机会时条件不齐 | 以收件日为零，限不回应路径，暂停属裁量，未涉及不配合请求路径
theorem holdProcess (d : Nat) (notice chance : Prop) (h : d ≥ 61) :
    (¬lateHold d False notice chance) ↔ ¬notice ∨ ¬chance := by
  unfold lateHold
  grind
--% m807-31 | 807 CMR 17.01 | 若未收到生活费调整且已证明，仍机械增加抵扣会恰好多抵该年度调整额 | 假定原抵扣适用且系统认可证明，未核实际调整数字
theorem noCola (offset increment : Nat) :
    (offset+increment)-offset = increment ∧ (offset < offset+increment ↔ 0 < increment) := by omega
def paymentHold (covered opportunity designated paper : Prop) :=
  covered ∧ opportunity ∧ ¬designated ∧ ¬paper
--% m807-32 | 807 CMR 18.01–18.03 | 已给合理机会但尚未指定账户，书面请求纸支票尚未获准与已获准两种状态改变暂停入口 | 假定生效后津贴且例外获准即排除此路径，未自动停发或扣除医疗和税额
theorem paperDiscretion :
    paymentHold True True False False ∧ ¬paymentHold True True False True := by
  simp [paymentHold]
--% m807-32 | 807 CMR 18.02 | 补发若包括已付保险与税款会多算恰好这两项 | 已指定，剩余被停额应追补，金额按最小单位，假设无其他扣除
theorem backpay (gross health tax : Nat) (h : health+tax ≤ gross) :
    gross - (gross-health-tax) = health + tax := by omega
def otherPlan (db substitute onlyPlan supplement employer : Prop) :=
  employer ∧ (db ∨ ((substitute ∨ onlyPlan) ∧ ¬supplement))
--% m807-33 | 807 CMR 19.04 | 仅有雇主出资不能一概排除外州工龄，若为补充缴费计划且无固定给付计划，该项定义不纳入 | 已收到或有资格收到有关给付，外州政府计划，未断言工龄可获准
theorem supplemental (sub onlyPlan : Prop) :
    ¬otherPlan False sub onlyPlan True True ∧
    (otherPlan False sub onlyPlan False True ↔ sub ∨ onlyPlan) := by
  simp [otherPlan]
def eligibleEmployer (chapter publicPlan federal : Prop) := chapter ∧ publicPlan ∧ federal
--% m807-34 | 807 CMR 20.01 | 只按州法定义和公共身份筛查会遗漏联邦计划资格不符这一独立排除 | 公共身份包含列举的机构，联邦资格作为外部已核条件，未证明满足即入会
theorem federalFilter (chapter publicPlan federal : Prop) :
    (chapter ∧ publicPlan ∧ ¬eligibleEmployer chapter publicPlan federal) ↔
    chapter ∧ publicPlan ∧ ¬federal := by unfold eligibleEmployer; grind
--% m807-38 | 807 CMR 24.01–24.03 | 一公一私且未经核实时，按机构数均分与全额计公职的差是一半；与按核实工时相比，仅在私职时间更长时均分会高估公职 | 在职非退休，服务确为两实体，未核情形下均分及微量不分摊均为裁量假设，非认定应按哪种
theorem splitHalf (pub priv : Nat) :
    ((pub+priv) > 2*pub ↔ priv > pub) ∧ 2*(pub+priv) - (pub+priv) = pub+priv := by omega

end MA.Payments35
#print axioms MA.Payments35.directional
#print axioms MA.Payments35.missedElection
#print axioms MA.Payments35.differentRoute
#print axioms MA.Payments35.orderOfScreening
#print axioms MA.Payments35.wageBase
#print axioms MA.Payments35.candidateFields
#print axioms MA.Payments35.restoreAmount
#print axioms MA.Payments35.holdProcess
#print axioms MA.Payments35.noCola
#print axioms MA.Payments35.paperDiscretion
#print axioms MA.Payments35.backpay
#print axioms MA.Payments35.supplemental
#print axioms MA.Payments35.federalFilter
#print axioms MA.Payments35.splitHalf
