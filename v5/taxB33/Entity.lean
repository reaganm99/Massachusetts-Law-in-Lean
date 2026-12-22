import Std
namespace MA.Entity33

-- Number in dollars, mass share measured as the lower threshold times sector tax (not dividing).
def floorTimesSector (parentFunds parentContributes : Bool) (ownTwoYearsBack : Nat) :=
  if parentFunds && parentContributes then 0 else 20000000 * ownTwoYearsBack
-- https://www.mass.gov/regulations/830-CMR-63291-credits-for-insurance-companies
--% m830-147 | 830 CMR 63.29.1(3)(c) | 新寿险子公司前两年基准税额为正时，母公司出资与其参与计划须兼具才把比例门槛降至零 | 1997年末后成立，正的行业分母已乘回，仅最低门槛，不套用示例中2003年抵免年份
theorem parent (funds contributor : Bool) (tax : Nat) (h : 0 < tax) :
    floorTimesSector funds contributor tax = 0 ↔ funds ∧ contributor := by
  cases funds <;> cases contributor <;> simp [floorTimesSector] <;> omega

def allowable (loss used afterAllocation : Nat) := min (loss-used) afterAllocation
-- https://www.mass.gov/regulations/830-CMR-63302-net-operating-loss-deductions-and-carry-forward
--% m830-148 | 830 CMR 63.30.2(4)(b)–(d) | 一笔尚有效的亏损若直接用分摊前所得作上限，仅在分摊确使所得下降且剩余额超过分摊后所得时高估扣除 | 合资格公司，非负所得，未扣亏损，排除其他限制，不保证日后仍能结转
theorem cap (loss used pre post : Nat) :
    allowable loss used pre > allowable loss used post ↔
    post < pre ∧ post+used < loss := by unfold allowable; omega

inductive Classification | corp | partnership | ignored deriving DecidableEq
def defaults (foreign allLimited : Bool) (members : Nat) :=
  if foreign && allLimited then Classification.corp else
    if members = 1 then Classification.ignored else Classification.partnership
-- https://www.mass.gov/regulations/830-CMR-63303-entity-classification-under-st-2008-c-173
--% m830-149 | 830 CMR 63.30.3(3) | 同样成员结构且均未选择时，美国与外国合资格实体的默认分类相异恰在所有成员有限责任时 | 成员至少一名，无8832选择，限该版一般规则，不处理特例
theorem domestic (limited : Bool) (n : Nat) (_h : 0 < n) :
    defaults true limited n ≠ defaults false limited n ↔ limited := by
  cases limited <;> by_cases h : n = 1 <;> simp [defaults,h]

def unreasonableRoute (acquisition proven filed : Bool) (rate statutory : Nat) :=
  ¬acquisition ∧ proven ∧ filed ∧ statutory ≤ rate+300
def contest (validPurpose substance principalAvoidance : Bool) :=
  ¬validPurpose ∨ ¬substance ∨ principalAvoidance
-- https://www.mass.gov/regulations/830-CMR-63311-add-back-of-interest-or-intangible-expense
--% m830-151 | 830 CMR 63.31.1(4)(a)1.a | 有效税率仅低两百分点也不消除主管质疑权；收购利息连此路径的门槛都不能通过 | 税率基点且有效不高于法定，假定资料齐全及清楚有说服力的证明，不判其他例外或最终补加
theorem challenge :
    unreasonableRoute false true true 600 800 ∧ contest true true true ∧
    ¬ unreasonableRoute true true true 600 800 := by
  unfold unreasonableRoute contest; decide

def adjusted (gross federal state : Int) :=
  gross + max (federal-state) 0 - max (state-federal) 0
-- https://www.mass.gov/regulations/830-CMR-6331n1-massachusetts-property-basis-adjustments
--% m830-153 | 830 CMR 63.31N.1(3)(a) | 单项处置在联邦有利得而州内反成亏损的充要条件是价款严格落在联邦和州调整基础之间 | 联邦所得已含该项，带符号金额，假定损益全额确认，无其他项目
theorem reversal (price fed ma : Int) :
    0 < price-fed ∧ adjusted (price-fed) fed ma < 0 ↔ fed<price ∧ price<ma := by
  unfold adjusted; omega

def attributed (parent child : Nat) := if 50 < parent then child else 0
-- https://www.mass.gov/regulations/830-CMR-6332b2-combined-reporting
--% m830-155 | 830 CMR 63.32B.2(2) Common Ownership (a) | 两层各51%的表决权满足逐层归属，直接把比例相乘却低于半数，第一层降为50%则此归属路径关闭 | 单一控制链，整数百分数，无关系人或其他路径；共同所有不充分决定并表
theorem tier : attributed 51 51 > 50 ∧ 51*51 < 50*100 ∧ attributed 50 51 = 0 := by decide

end MA.Entity33
#print axioms MA.Entity33.parent
#print axioms MA.Entity33.cap
#print axioms MA.Entity33.domestic
#print axioms MA.Entity33.challenge
#print axioms MA.Entity33.reversal
#print axioms MA.Entity33.tier
