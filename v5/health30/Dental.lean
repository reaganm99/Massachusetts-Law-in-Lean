import Std
namespace MA.Dental30
/- External authorities are not separate corpus IDs. Compare the original 2022 c.287 §§1,4
https://malegislature.gov/Laws/SessionLaws/Acts/2022/Chapter287
with c.176X §§1–4 for plans issued, made effective, delivered or renewed from 1 January 2024.
The DOI regulation below bears 4/12/24 footers. No retroactive application assumed.
211 CMR 156.02–.03, pp.1–3, scope, ratio, employee, Member and market definitions
https://www.mass.gov/doc/dental-insurance/download#page=1
https://www.mass.gov/doc/dental-insurance/download#page=2
https://www.mass.gov/doc/dental-insurance/download#page=3
156.07(1)–(3)(a), p.12, employer bins and enrollment fields
https://www.mass.gov/doc/dental-insurance/download#page=12
156.07(3)(b)13.g and (5), p.14, carrier payroll and missing information
https://www.mass.gov/doc/dental-insurance/download#page=14
156.07(6) and 156.09, p.15, collection penalty and hearing limits
https://www.mass.gov/doc/dental-insurance/download#page=15
156.06(8)(d), p.11, de minimus (spelling in source), credit feasibility and impairment
https://www.mass.gov/doc/dental-insurance/download#page=11
June 24, 2024 Filing Guidance Notice 2024-I, pp.1–2. Page 1 says DRAFT.
https://www.mass.gov/doc/filing-guidance-notice-2024-i-further-guidance-about-dental-rate-filings-required-under-mgl-c-176x/download#page=1
The hypothetical in offerContext does not assert that this draft is binding. -/

-- 211 CMR 156.02, .03. One MA plan, one transaction, under the cited version.
structure Plan where
  eventYear : Nat
  listedOrDesignated : Bool
  selfEmployer : Bool
  administratorHere : Bool
  insuredDental : Bool
  otherwiseMLRReported : Bool

def statute (p : Plan) : Prop :=
  p.eventYear ≥ 2024 ∧ p.listedOrDesignated ∧ ¬p.selfEmployer ∧ ¬p.administratorHere
def standAlone (p : Plan) : Prop := p.insuredDental ∧ ¬p.otherwiseMLRReported
def joint (p : Plan) : Prop := statute p ∧ standAlone p
--@ 39755 39758|单有列举或指定和保险属性仍不足以同时通过章内例外及行政独立牙险定义，失败恰由任一排除条件触发|在州内签发或续保，时间按2022年法287章第4节，211 CMR 156.02–03另加并列筛查；不把额外行政条件回填法律
theorem intersection (p : Plan) (yr : p.eventYear ≥ 2024)
    (listed : p.listedOrDesignated) (insured : p.insuredDental) :
    ¬joint p ↔ p.selfEmployer ∨ p.administratorHere ∨ p.otherwiseMLRReported := by
  simp only [joint,statute,standAlone,yr,listed,insured]
  grind

structure Worker where
  employed : Bool
  owner : Bool
  stockBP : Nat
  temporary : Bool
  seasonal : Bool
  substitute : Bool
  fullTime : Bool
  hours : Nat
  monthsHired : Nat

def eligible (w : Worker) : Bool :=
  w.employed && !w.owner && decide (w.stockBP ≤ 200)
def onPayrollField (w : Worker) : Bool :=
  w.employed && w.fullTime && decide (30 ≤ w.hours) && !w.temporary && !w.substitute
def generalHealth (w : Worker) : Bool :=
  onPayrollField w && decide (5 ≤ w.monthsHired)
def size (xs : List Worker) := (xs.filter eligible).length
def large (n : Nat) : Prop := 51 ≤ n
--@ 39757|任意无重复在册名单增加一人后从非大组变大组，恰需原合格雇员50人、新人受雇、非业主且持股至多2%|211 CMR 156.03，名单每人一行，持股按基点，业主身份独立输入，假定当前分类时点
theorem pivot (w : Worker) (xs : List Worker) :
    ¬large (size xs) ∧ large (size (w::xs)) ↔
      size xs=50 ∧ w.employed ∧ ¬w.owner ∧ w.stockBP ≤ 200 := by
  have step : size (w::xs) = size xs + (if eligible w then 1 else 0) := by
    cases h : eligible w <;> simp [size,h]
  rw [step]
  unfold large
  by_cases h : eligible w = true
  · simp only [if_pos h]
    simp [eligible] at h
    grind
  · simp only [if_neg h]
    simp [eligible] at h
    grind

def seasonalTemp (bp : Nat) (isOwner : Bool) : Worker :=
  ⟨true,isOwner,bp,true,true,false,true,40,6⟩
--@ 39757 39533|季节性临时工可以是牙险分组第51人，却不计入承保人雇员报表的临时工项，也不符合176J一般雇员口径|211 CMR 156.03、.07(3)(b)13.g；同一属性分别代入不同主体，非将两个雇主视为同一，176J仅比较
theorem differentCounts :
    eligible (seasonalTemp 200 false) ∧ ¬eligible (seasonalTemp 201 false) ∧
    ¬eligible (seasonalTemp 200 true) ∧ ¬onPayrollField (seasonalTemp 200 false) ∧
    ¬generalHealth (seasonalTemp 200 false) := by decide

def smallHealthTest (workdays qualifying : Nat) := workdays ≤ 2*qualifying
--@ 39533 39757|上一年半数工作日合格的普通健康险小企业可在观察当日有51名牙险合格雇员|176J假设营业中且已合并关联企业，合格日满足人数与州内多数；此题比较两法，不将年度比例移入牙险
theorem yearVsSnapshot (k : Nat) (pos : 0<k) :
    smallHealthTest (2*k) k ∧ ¬smallHealthTest (2*k) (k-1) ∧ large 51 := by
  unfold smallHealthTest large
  omega

-- .07(1) Eight employer cells, excluding the separate individual market.
def incidence (firstLarge n : Nat) : Nat :=
  (if 1 ≤ n ∧ n ≤ 5 then 1 else 0) +
  (if 6 ≤ n ∧ n ≤ 10 then 1 else 0) +
  (if 11 ≤ n ∧ n ≤ 25 then 1 else 0) +
  (if 26 ≤ n ∧ n ≤ 50 then 1 else 0) +
  (if firstLarge ≤ n ∧ n ≤ 100 then 1 else 0) +
  (if 101 ≤ n ∧ n ≤ 500 then 1 else 0) +
  (if 501 ≤ n ∧ n ≤ 1000 then 1 else 0) +
  (if n > 1000 then 1 else 0)

--@ 39757|行政规则八档对任意正整数恰覆盖一次，零人不在内；与单纯按法条数值分类相比，仅在50减少一格|211 CMR 156.07(1)按合格雇员计的雇主市场，不含个人与协会，法条独立闭区间只作对照
theorem completePartition (n : Nat) :
    incidence 51 n = (if n = 0 then 0 else 1) ∧
    incidence 50 n = incidence 51 n + (if n=50 then 1 else 0) := by
  unfold incidence
  grind (splits := 20)

def restrictedLarge (n : Nat) := large n ∧ 50 ≤ n ∧ n ≤ 100
--@ 39757|先依行政定义确认大组再适用法律第一大组数值区间，恰得到行政报表第一大组区间|大小组名称具有独立前置效力的解释；不改写176X第3条
theorem compatible (n : Nat) :
    restrictedLarge n ↔ 51 ≤ n ∧ n ≤ 100 := by
  unfold restrictedLarge large
  omega

def applicable (inScope itemApplies waived : Bool) : Prop :=
  inScope ∧ itemApplies ∧ ¬waived
def conflict (active : Prop) (n : Nat) :=
  active ∧ 50 ≤ n ∧ n ≤ 100 ∧ ¬(51 ≤ n ∧ n ≤ 100)
--@ 39757|第一大组栏的裸数字强制填报与行政排他读法冲突，恰需适用、该项相关、未豁免及50人|211 CMR 156.07(1)，额外假设法律要求逐档匹配且行政禁止错栏，非认定双重义务
theorem strictReading (a b c : Bool) (n : Nat) :
    conflict (applicable a b c) n ↔ a ∧ b ∧ ¬c ∧ n=50 := by
  unfold conflict applicable
  grind

def employeeCount (subscribers optedOut : Nat) := subscribers + optedOut
def lives (subscribers dependents : Nat) := subscribers + dependents
--@ 39757|误用覆盖总人数会向上错分恰当且仅当订户加未参保者不超过50而订户加家属至少51，此时家属必多于未参保者|211 CMR 156.07(3)(a)，单一雇主每个订户是合格雇员且无家属重复，同日快照
theorem upward (s o d : Nat) :
    ¬large (employeeCount s o) ∧ large (lives s d) ↔
      s+o≤50 ∧ 51≤s+d ∧ o<d := by
  unfold large employeeCount lives
  omega

def reportCells (subs deps : Nat) := (1,subs,lives subs deps,subs*12,lives subs deps*12)
--@ 39757|雇主数、订户数、总人数、全年人月和月均相同仍不足以反推大小组|单一雇主全年参保稳定，同一业务线，211 CMR 156.07(3)(a)，仅看单元格内人数，不观察栏名或参保率
theorem nonIdentification (s d : Nat) (h : 1≤s) (k : s≤50) :
    ∃ o₁ o₂ : Nat, employeeCount s o₁=50 ∧ employeeCount s o₂=51 ∧
      reportCells (50-o₁) d = reportCells (51-o₂) d ∧ 0 < 50-o₁ := by
  refine ⟨50-s,51-s,?_,?_,?_,?_⟩
  · unfold employeeCount; omega
  · unfold employeeCount; omega
  · rw [show 50-(50-s)=51-(51-s) by omega]
  · omega


def draft (continuesOffering renewedClosed : Bool) := continuesOffering && renewedClosed
--@ 39755 39756|仅有停售续保个人产品与另有在售产品的两家承保人，即使续保同样的产品，按草案理解承保人资格不同|只测2025年1月1日之后的续保，2024-I封面明确DRAFT，非生效规范，不据此排除法定义务
theorem offerContext : draft false true = false ∧ draft true true = true := by decide

def noticeGap (waived health house senate : Bool) :=
  waived && !(health && house && senate)
def explanationDue (active missing : Bool) := active && missing
--@ 39757|特定豁免后的书面通知与缺失说明分别触发，未豁免的另一适用项目缺数仍需详细解释|第3条f三处收件人，假设主管已认定类别不适用并行使豁免；156.07(5)仅指确实无法提供，不推定说明等于豁免
theorem independentDuties (h a b : Bool) :
    (noticeGap true h a b = false ↔ h ∧ a ∧ b) ∧
      explanationDue true true ∧ ¬explanationDue false true := by
  cases h <;> cases a <;> cases b <;> decide

def ready (notice ad filing hearing : Nat) : Prop :=
  notice + 30 ≤ hearing ∧ ad + 21 ≤ hearing ∧ filing + 15 ≤ hearing ∧ hearing ≤ 60
--@ 39757|完整报表后安排听证可行当且仅当书面通知、登报及提交听证资料距起算分别不超过30、39、45日|156.09(1)至(6)假设合并资本比率超过700%，均在完整报表日或之后，整日差，仅核四个法定时间不等式
theorem calendar (n a f : Nat) :
    (∃ h, ready n a f h) ↔ n ≤ 30 ∧ a ≤ 39 ∧ f ≤ 45 := by
  constructor
  · rintro ⟨h,u⟩
    unfold ready at u
    omega
  · intro r
    exact ⟨60, by unfold ready; omega⟩

-- March 31 is day 0. The collection target is distinct from the penalty trigger.
def collectionMiss (day : Nat) := day > 0
def statutoryLate (day : Nat) := day > 1
--@ 39757|从3月31日起，超过机关收表目标但未触发迟交处罚的提交日只有4月1日|156.07前言与(6)、法条第3条d，假定当日提交当日收取，无顺延，不推定处罚固定额
theorem oneDay (n : Nat) : collectionMiss n ∧ ¬statutoryLate n ↔ n=1 := by
  unfold collectionMiss statutoryLate
  omega

-- Net premium and combined claims + qualified improvements in common monetary units.
def below (numerator premium : Nat) := 100*numerator < 83*premium
--@ 39756|单个分档低于83%不能推出全组合退款，另一档只需足够盈余即能抵消|156.03实际比率分母已扣税费，分子含合格质量投入；两档全组合、纯算术无豁免，人数不作权重
theorem aggregate (x y p q : Nat) (h : below x p) :
    ¬below (x+y) (p+q) ↔ 100*y ≥ 83*q+(83*p-100*x) := by
  unfold below at *
  omega

structure Rebate where
  due : Bool
  impairmentFinding : Bool
  creditInfeasible : Bool
  distributionCost : Nat
  value : Nat
  smallFinding : Bool

def minimal (r : Rebate) : Prop := r.smallFinding ∧ r.value < r.distributionCost
def regGround (r : Rebate) : Prop :=
  r.due ∧ ((r.creditInfeasible ∧ r.impairmentFinding) ∨ minimal r)
def statuteCondition (r : Rebate) (authorize : Prop) :=
  authorize → r.impairmentFinding
--@ 39756|将微额路径理解为同一退款豁免或调整的充分授权时，和法定必要条件分歧恰在应退、有微额认定且成本严格超额、无财务受损认定时|第2条d与156.06(8)(d)，比较许可集合，不把可以理解为必须，不裁断效力
theorem permissionGap (r : Rebate) :
    ¬statuteCondition r (regGround r) ↔
      r.due ∧ r.smallFinding ∧ r.value < r.distributionCost ∧ ¬r.impairmentFinding := by
  unfold statuteCondition regGround minimal
  grind

--@ 39756|一分退款两分分发成本足以产生许可差异，同一事实下不授权仍可满足两套必要条件|假设核定微额、无受损认定且退款产生，金额为整数分；不是现实案例
theorem witness :
    let r : Rebate := ⟨true,false,false,2,1,true⟩
    regGround r ∧ ¬statuteCondition r True ∧ statuteCondition r False ∧
      (False → regGround r) := by
  simp [regGround,minimal,statuteCondition]

--@ 39756|无受损认定时分发成本与正退款额之和至少三分，恰三分时唯一是二比一|固定最小单位一分，单笔、无其他成本构成假设，最小指金额和
theorem minimum (r : Rebate) (h : regGround r) (k : ¬r.impairmentFinding)
    (p : 0 < r.value) :
    3 ≤ r.value+r.distributionCost ∧
    (r.value+r.distributionCost=3 ↔ r.value=1 ∧ r.distributionCost=2) := by
  have lt : r.value < r.distributionCost := by unfold regGround minimal at h; grind
  omega

def allowedBoth (r : Rebate) := regGround r ∧ r.impairmentFinding
--@ 39756|若在行政两条路径上叠加法定受损认定，仍可保留信用抵扣可行但符合微额条件且有受损认定的情形|保守合并假说，非断言主管机关实际执行，余款用于整体降费另查
theorem concurrent (r : Rebate) :
    (allowedBoth r ↔ r.due ∧ r.impairmentFinding ∧
      (r.creditInfeasible ∨ minimal r)) ∧
    statuteCondition r (allowedBoth r) := by
  unfold allowedBoth statuteCondition regGround
  grind

def conserved (due paid pooled : Nat) := due=paid+pooled
--@ 39756|总额守恒且确有微额未直接退还而用于整体降费时，直接退款合计必小于应退总额|156.06(8)(d)，若降费算作法定退款则无此总额缺口，未断定受益人对应或合法性
theorem allocation (due paid pooled : Nat) (h : conserved due paid pooled) :
    paid<due ↔ 0<pooled := by unfold conserved at h; omega

end MA.Dental30
#print axioms MA.Dental30.intersection
#print axioms MA.Dental30.pivot
#print axioms MA.Dental30.differentCounts
#print axioms MA.Dental30.yearVsSnapshot
#print axioms MA.Dental30.completePartition
#print axioms MA.Dental30.compatible
#print axioms MA.Dental30.strictReading
#print axioms MA.Dental30.upward
#print axioms MA.Dental30.nonIdentification
#print axioms MA.Dental30.offerContext
#print axioms MA.Dental30.independentDuties
#print axioms MA.Dental30.calendar
#print axioms MA.Dental30.oneDay
#print axioms MA.Dental30.aggregate
#print axioms MA.Dental30.permissionGap
#print axioms MA.Dental30.witness
#print axioms MA.Dental30.minimum
#print axioms MA.Dental30.concurrent
#print axioms MA.Dental30.allocation
