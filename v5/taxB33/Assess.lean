import Std
namespace MA.Assess33

def timing (request deferred : Bool) (conference determination : Nat) : Prop :=
  if request then conference < determination else
    if deferred then 30 < determination else determination = 30
-- https://www.mass.gov/regulations/830-CMR-62c31a1-responsible-persons
--% m830-131 | 830 CMR 62C.31A.1(8)(b) | 听证会安排在第30日或之后且已及时请求时，第30日不能依默认路径确定个人责任；未请求又无推迟时则恰在当日 | 从通知发出起按整日比较，排除同日先后细分
theorem delay (d : Bool) (t : Nat) (h : 30 ≤ t) :
    ¬ timing true d t 30 ∧ timing false false t 30 := by
  simp [timing, h]

def valid (special granted : Bool) (paid due : Nat) :=
  granted = true ∧ (if special then 50 else 80) * due ≤ 100 * paid
-- https://www.mass.gov/regulations/830-CMR-62c331-interest-penalties-and-application-of-payments
--% m830-132 | 830 CMR 62C.33.1(2) | 同样已获准延期申报时，只有及时付款达到应列金额五成且不足八成才区分§§11、12与普通申报 | 不改变付款期限，按本版定义
theorem splitRate (p d : Nat) :
    (valid true true p d ∧ ¬ valid false true p d) ↔ d ≤ 2*p ∧ 5*p < 4*d := by
  simp [valid]; omega

-- https://www.mass.gov/regulations/830-CMR-62c371-abatements
--% m830-134 | 830 CMR 62C.37.1(6)(a)3–5 | 补件延长期覆盖原申请时限末日时，等到逾延长期因资料不足被驳回再新申请，已不及原时限 | 书面索要缺失信息，无其他时限或救济顺延；只判新申请
theorem renewal (extension limit denial fresh : Nat)
    (h : 30 ≤ extension) (k : limit ≤ extension) (l : extension < denial) (j : denial ≤ fresh) :
    30 < denial ∧ ¬ fresh ≤ limit := by omega

def listProvider (townPopulation contract1 contract2 : Nat) :=
  ¬ townPopulation < 5000 ∧ contract1 + contract2 ≥ 500000
-- https://www.mass.gov/regulations/830-CMR-62c47a1-lists-of-licenses-and-providers
--% m830-136 | 830 CMR 62C.47A.1(2)(a) | 人口恰五千的镇对同一供应商两笔低于五千美元的合同可合计触发年报，人口少一人时不触发 | 上财政年度已供货，同一镇无豁免付款，金额美分；非许可名册
theorem provider : listProvider 5000 250000 250000 ∧ ¬ listProvider 4999 250000 250000 ∧
    ¬ listProvider 5000 250000 249999 := by unfold listProvider; decide

def effective (proper timely : Bool) (old new : Nat) :=
  if proper && timely then old else new
-- https://www.mass.gov/regulations/830-CMR-62c501-lien-on-property
--% m830-138 | 830 CMR 62C.50.1(5)(b) | 原通知生效与重报之间的时点，重报后回看生效日能覆盖它当且仅当重报规范且及时 | 仅区分通知日期，不判债权优先或重报前对抗效力
theorem relation (a b : Bool) (x t y : Nat) (hx : x < t) (hy : t < y) :
    effective a b x y ≤ t ↔ a ∧ b := by
  cases a <;> cases b <;> simp [effective] <;> omega

-- https://www.mass.gov/regulations/830-CMR-62c55a1-determination-of-amount-exempt-from-levy
--% m830-140 | 830 CMR 62C.55A.1(3)(d)–(e) | 同一合资格受抚养人数下，全年24次半月豁免表额较12次月额每人多12美分；仅零人相等 | 1987所载数值，全年频率不变，仅表额非实取或当前标准
theorem periodic (n : Nat) :
    24*(16250+5417*n) = 12*(32500+10833*n)+12*n ∧
    (24*(16250+5417*n) = 12*(32500+10833*n) ↔ n = 0) := by omega

def gate (facilitate assigned accepted alternative : Prop) :=
  facilitate ∧ ((assigned ∧ accepted) ∨ alternative)
-- https://www.mass.gov/regulations/830-CMR-62c641-release-of-levy
--% m830-142 | 830 CMR 62C.64.1(1),(3)(d)–(e) | 雇主不接受工资转付时，满足释放前提仍须有利于征收的认定及另一合格清偿方案 | 售前未即时全额支付，释放仍属裁量，不消灭再执行权
theorem alternative (f s other : Prop) : gate f s False other ↔ f ∧ other := by simp [gate]

def posted (counter atCounter visibleMain : Bool) :=
  if counter then atCounter else visibleMain
-- https://www.mass.gov/regulations/830-CMR-62c671-display-of-certificates-of-registration
--% m830-143 | 830 CMR 62C.67.1(3)(a) | 无收银机且仅在主要入口醒目展示时，增设客服柜台会使原展示不再满足该分支 | 无其他展示，主要入口为多数顾客所用且进门可读
theorem entrance (c : Bool) : posted c false true = true ↔ c = false := by cases c <;> decide

def portion (common unaware noReason : Bool) := common && unaware && noReason
-- https://www.mass.gov/regulations/830-CMR-62c841-spousal-relief-from-joint-income-tax-liability
--% m830-144 | 830 CMR 62C.84.1(4)(b)–(c) | 联合申报一部分已知，另一部分不知且无理由知，不能从首项不合资格推出另一项也不合 | 假设及时申请、归因他方且追责不公，签署时事实已分项证明，非必获减免
theorem partialKnowledge : portion true false true = false ∧ portion true true true = true ∧
    portion true true false = false := by decide

-- https://www.mass.gov/regulations/830-CMR-62e21-reporting-of-new-hires
--% m830-145 | 830 CMR 62E.2.1(3) | 入职14日后才提出工伤申索，不存在同时落在两次事件各自14日窗内的单日报告 | 普通雇员雇主，c.152 申索；仅检日期不判报告合并许可
theorem reportOverlap (start claim : Nat) (h : start ≤ claim) :
    (∃ day, start ≤ day ∧ day ≤ start+14 ∧ claim ≤ day ∧ day ≤ claim+14) ↔ claim ≤ start+14 := by
  constructor
  · rintro ⟨d, _, h1, h2, _⟩; omega
  · intro k; exact ⟨claim,h,k,Nat.le_refl _,by omega⟩

end MA.Assess33
#print axioms MA.Assess33.delay
#print axioms MA.Assess33.splitRate
#print axioms MA.Assess33.renewal
#print axioms MA.Assess33.provider
#print axioms MA.Assess33.relation
#print axioms MA.Assess33.periodic
#print axioms MA.Assess33.alternative
#print axioms MA.Assess33.entrance
#print axioms MA.Assess33.partialKnowledge
#print axioms MA.Assess33.reportOverlap
