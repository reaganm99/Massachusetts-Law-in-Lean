import Std

namespace MA.Physicians37

-- Primary law: M.G.L. c.152 §§13, 20, 20A, 30A, 45.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section45
-- External comparisons, not extra fixed-library IDs:
-- https://www.mass.gov/doc/452-cmr-900-adjudicatory-procedures-for-departmental-administrative-hearings/download#page=1
-- https://www.mass.gov/doc/richard-higgins-v-town-of-maynard-school-department/download#page=3

/-- All monetary examples are in cents. Index 0 is the first chargeable incident.
    A candidate schedule is an input, never asserted to be the commissioner's schedule. -/
abbrev Scale := Nat → Nat
def bounds (f : Scale) : Prop := ∀ k, 2500 ≤ f k ∧ f k ≤ 100000
def climbs (f : Scale) (steps : Nat) : Prop :=
  ∀ k, k < steps → f k < f (k+1)
--@ 35705 | 每档至少增加一美分时，第 n 次上调后罚额至少为起始额加 n 美分 | 假设同一序列相邻各次均须严格上调，仅推导候选表性质，金额为整数美分
theorem growth (f : Scale) (n : Nat) (h : climbs f n) : f 0 + n ≤ f n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have prev := ih (fun k hk => h k (by omega))
    have step := h n (by omega)
    omega

--@ 35705 | 严格连续上调最多97500步，超过97501个事件不可能既次次上升又始终不越法定区间 | 仅排除无封顶无重置的严格递增解释，未把每次涨一分视作法定表
theorem maximumSteps (f : Scale) (n : Nat) (hb : bounds f) (hc : climbs f n) :
    n ≤ 97500 ∧ (n = 97500 → f 0 = 2500 ∧ f n = 100000) := by
  have := growth f n hc
  have a := hb 0
  have b := hb n
  omega

def capped (k : Nat) := min 100000 (2500+k)
--@ 35705 | 上限步数是紧的，逐分增加的例表可做到该步数并在下一步持平 | 仅证明数学可行性，不提供真实量罚建议
theorem attainable : bounds capped ∧ climbs capped 97500 ∧ ¬climbs capped 97501 := by
  refine ⟨?_,?_,?_⟩
  · intro k; unfold capped; omega
  · intro k h; unfold capped; omega
  · intro h; have := h 97500 (by decide); unfold capped at this; omega

/-- Family of nondecreasing schedules with a finite flat first tier. -/
def tier (lastLow k : Nat) := if k ≤ lastLow then 2500 else 5000
def raisesSomewhere (f : Scale) : Prop :=
  (∀ i j, i ≤ j → f i ≤ f j) ∧ ∃ k, f k < f (k+1)
--@ 35705 | 任意有限段每次二十五美元均能嵌入之后至少上调一次的非降候选表，不能由观察到的有限前段判定从无上调 | 对照452 CMR 9.03，按有分档而非次次加价建模，仅作可满足性检验
theorem finiteObservations (m : Nat) :
    bounds (tier m) ∧ raisesSomewhere (tier m) ∧ (∀ i, i ≤ m → tier m i = 2500) := by
  refine ⟨?_,⟨?_,m,?_⟩,?_⟩
  · intro k; unfold tier; split <;> omega
  · intro i j h; unfold tier; split <;> split <;> omega
  · simp [tier]; split <;> omega
  · intro i h; simp [tier,h]

def allNoticeEvents (f : Scale) (noticeEvents : Nat → Prop) : Prop :=
  ∀ k, noticeEvents k → f k = 2500
--@ 35705 | 若整份递增表的每个位置都被规章定额事件覆盖，则表中存在任何一次上调即不兼容 | 强假设为同义务、同主体、无例外、同一总罚额及所有序号均被覆盖；不据此认定规范冲突
theorem coverageNeeded (f : Scale) (notice : Nat → Prop)
    (flat : allNoticeEvents f notice) (inc : raisesSomewhere f) :
    ∃ k, ¬ notice k := by
  obtain ⟨k,hk⟩ := inc.2
  by_cases h : notice k
  · refine ⟨k+1, ?_⟩
    intro h'
    rw [flat k h, flat (k+1) h'] at hk
    omega
  · exact ⟨k,h⟩

/-- Subsequence argument without assuming that every event was followed by notice.
    Under a nondecreasing table, even a sparse set of fixed-amount cases constrains earlier tiers. -/
--@ 35705 | 同一非降候选表内一旦发生过严格上调，任何更晚被要求固定为二十五美元的总额都不可实现 | 比较规章催告后定额路径与制定法表，假设单一连续序列、无重置、金额无另行调整
theorem laterNotice (f : Scale) (hb : bounds f) (inc : raisesSomewhere f)
    (k m : Nat) (h : f k < f (k+1)) (later : k < m) :
    f m ≠ 2500 := by
  have hm := inc.1 (k+1) m (by omega)
  have lo := hb k
  omega

/-- Reporting clock: the employee, insurer and department must each be furnished a report.
    The event of furnishing must itself be established; no mailbox rule is assumed. -/
structure Delivery where
  employee : Nat
  insurer : Nat
  department : Nat
  deriving Repr

def hits (time finish : Nat) := decide (time ≤ finish+14)
def Delivery.violationsByRecipient (r : Delivery) (finish : Nat) :=
  (if hits r.employee finish then 0 else 1) +
  (if hits r.insurer finish then 0 else 1) +
  (if hits r.department finish then 0 else 1)
def Delivery.violationsByReport (r : Delivery) (finish : Nat) :=
  if max r.employee (max r.insurer r.department) > finish+14 then 1 else 0
--@ 35705 | 按每份报告与每名逾期收件人两种计次，是否触发相同，但至少两人迟收时计数不同 | 一份表面可赔报告，三名收件人不同，交付日期已确定，未决定判罚单位
theorem countBoundary (r : Delivery) (f : Nat) :
    (r.violationsByRecipient f = 0 ↔ r.violationsByReport f = 0) ∧
    (r.violationsByReport f < r.violationsByRecipient f ↔ 2 ≤ r.violationsByRecipient f) := by
  simp [Delivery.violationsByRecipient,Delivery.violationsByReport,hits]
  constructor
  · omega
  · repeat' first | omega | split

def amount (f : Scale) (n : Nat) := ((List.range n).map f).sum
--@ 35705 | 恰一人按时、两人迟交时，计次选择可让同一候选表跨越第二档，即使使用全程最低额的结果也不同 | 示例表首25美元次50美元，另一解释单位为整份报告，均未认定实际裁量结果
theorem twoLate :
    let r := Delivery.mk 14 15 16
    amount (tier 0) (r.violationsByRecipient 0) = 7500 ∧
    amount (tier 0) (r.violationsByReport 0) = 2500 ∧
    amount (fun _ => 2500) (r.violationsByRecipient 0) = 5000 := by decide

def reportLate (finish delivery : Nat) := decide (finish+14 < delivery)
def afterDemand (receipt delivery : Nat) := decide (receipt+14 < delivery)
--@ 35705 | 只有报告本来已逾十四天、催告后也逾十四天才落入两个时间触发的交集，法定迟报与定额时间触发的差异恰为两个截止点之间 | 对照452 CMR 9.03，假设同一适格报告及各方同日交付，催告收讫不早于完成，金额例外另判
theorem delaySeparation (f r d : Nat) (h : f ≤ r) :
    (afterDemand r d → reportLate f d) ∧
    ((reportLate f d ∧ ¬afterDemand r d) ↔ f+14 < d ∧ d ≤ r+14) := by
  simp [reportLate,afterDemand]; omega

/-- Hypothetical completion of the payment record.
    A known nonpayment after expiry and a bill whose window is still open are distinct. -/
inductive BillState where | paidInTime | openWindow | missed deriving Repr, DecidableEq
def statusAt (bill observed : Nat) (sufficientPayment : Option Nat) : BillState :=
  if sufficientPayment.any (fun d => d ≤ observed && d ≤ bill+45) then .paidInTime
  else if observed < bill+45 then .openWindow else .missed

def earliestKnown (receipt bill : Nat) := max (receipt+15) (bill+45)
--@ 35705 | 催告后第十五天固定额时间条件已过，但账款例外仍待定，恰在催告早于账单日后三十天时发生 | 同一§30A报告及规章适用医师，补偿已约定、治疗合理必要，无VA冲突，日终尚未足额付，不推断必须等待
theorem unresolvedAtFirstMiss (bill receipt finish : Nat) (h : finish ≤ receipt) :
    reportLate finish (receipt+15) ∧
    (statusAt bill (receipt+15) none = .openWindow ↔ receipt < bill+30) ∧
    (earliestKnown receipt bill = receipt+15 ↔ receipt ≥ bill+30) := by
  simp [reportLate,statusAt,earliestKnown]; omega

--@ 35705 | 同一医师报告在催告后逾期，第四十五日足额付款和第四十六日付款在早期记录中仍相同，日终才分化 | 对照452 CMR 9.03(1)(b)，按§13已确定合理金额，不预设追溯处罚，上报义务不因此消失
theorem indistinguishable (b : Nat) :
    reportLate b (b+16) ∧ afterDemand b (b+16) ∧
    statusAt b (b+15) (some (b+45)) = .openWindow ∧
    statusAt b (b+15) (some (b+46)) = .openWindow ∧
    statusAt b (b+45) (some (b+45)) = .paidInTime ∧
    statusAt b (b+45) (some (b+46)) = .missed := by
  simp [reportLate,afterDemand,statusAt]


/-- Ordinary one-service rate only. A bilateral promise is not the three-party agreement.
    This deliberately omits hospital outpatient therapy, which has its own §13(1) formula. -/
def rate (published alternative : Nat) (insurer employer provider : Bool) : Nat :=
  if insurer && employer && provider then alternative else published

def amountShort (published alternative paid : Nat) (employer : Bool) : Bool :=
  paid < rate published alternative true employer true

--@ 35651 | 保险人与提供者同意较低费率时，忽略雇主同意会把付款不足误判成已足额，误判区间可精确限定 | 普通单项服务，依法应赔，替代率须有效三方约定，排除医院门诊治疗特例，不判断合理性争议
theorem rateConsent (base agreed paid : Nat) :
    (amountShort base agreed paid false ∧ ¬amountShort base agreed paid true) ↔
    agreed ≤ paid ∧ paid < base := by
  simp [amountShort,rate]; omega

/-- Distinguish statutory reporting breach from the fixed notice-fine path.
    The billing exception is evaluated only after the 45-day window has closed.
    A true result means that the modeled conditions support the $25 path only. -/
structure CaseFacts where
  coveredReport : Bool
  eligibleExam : Bool
  validDemand : Bool
  finished : Nat
  received : Nat
  furnished : Nat
  vaConflict : Bool
  compensationAgreed : Bool
  reasonableNecessary : Bool

def CaseFacts.statutory (c : CaseFacts) : Bool :=
  c.coveredReport && reportLate c.finished c.furnished
def CaseFacts.fixed (c : CaseFacts) (shortAt45 : Bool) : Bool :=
  c.eligibleExam && c.validDemand && afterDemand c.received c.furnished &&
  !c.vaConflict && !(c.compensationAgreed && c.reasonableNecessary && shortAt45)

def exampleCase : CaseFacts := ⟨true,true,true,0,15,30,false,true,true⟩
--@ 35705 35651 | 医师同一迟报已满足法律时间条件，三方同意较低合理费率却可能让规章定额路径由不适用变为适用 | 费率五十与八十美元为示例，四十五日内付足五十，补偿另有约定，仅比较规章付款例外，不判获准追罚
theorem agreementFlip :
    exampleCase.statutory ∧
    ¬exampleCase.fixed (amountShort 8000 5000 5000 false) ∧
    exampleCase.fixed (amountShort 8000 5000 5000 true) := by decide

--@ 35705 35651 | 即使费率不同，法定迟报与规章定额路径的交集仅在所有非金额前提成立且付款恰落两费率之间时才随三方同意而翻转 | 同一医师，普通服务，双方同意替代率，已补偿约定及合理必要性等作为实质布尔输入，款额截至第四十五日
theorem jointFlip (c : CaseFacts) (base agreed paid : Nat) :
    (c.statutory ∧ ¬c.fixed (amountShort base agreed paid false) ∧
      c.fixed (amountShort base agreed paid true)) ↔
    (c.statutory ∧ c.eligibleExam ∧ c.validDemand ∧ afterDemand c.received c.furnished ∧
     ¬c.vaConflict ∧ c.compensationAgreed ∧ c.reasonableNecessary ∧
     agreed ≤ paid ∧ paid < base) := by
  simp [CaseFacts.fixed,amountShort,rate]
  grind

/-- Independent duties of delivery, production for inspection, and filing for use.
    Scope: a §45 examining physician's report, employee is a party. -/
structure ReportUse where
  relevantToPendingMatter : Bool
  appearsCompensable : Bool
  workerDoctorPresent : Bool
  basisOfOrder : Bool
  deriving Repr

def ReportUse.inspection (r : ReportUse) := r.relevantToPendingMatter
def ReportUse.mandatoryFurnishing (r : ReportUse) := r.appearsCompensable
def ReportUse.insurerCopy (r : ReportUse) := !r.workerDoctorPresent && r.basisOfOrder

--@ 35664 35705 35739 | 将查阅权限定为应主动交付或保险人须提交的报告会漏掉哪些相关报告 | 按 Higgins 协调解释，同一保险人检查医师报告，雇员为当事人，未决事项相关性独立，不推定证据采纳
theorem inspectionGap (r : ReportUse) :
    (r.inspection ∧ ¬(r.mandatoryFurnishing ∨ r.insurerCopy)) ↔
    (r.relevantToPendingMatter ∧ ¬r.appearsCompensable ∧
      (r.workerDoctorPresent ∨ ¬r.basisOfOrder)) := by
  simp [ReportUse.inspection,ReportUse.mandatoryFurnishing,ReportUse.insurerCopy]
  grind

--@ 35664 35705 35739 | 未用作裁决依据时，表面可赔与否会改变主动交付判断，但不会改变已相关报告的查阅性 | 固定相关性且雇员医师不在场，两条记录是反事实比较，非 Higgins 个案事实认定
theorem twoWorlds :
    let r := ReportUse.mk true true false false
    let s := ReportUse.mk true false false false
    r.inspection ∧ s.inspection ∧ r.mandatoryFurnishing ∧
    ¬s.mandatoryFurnishing ∧ ¬r.insurerCopy ∧ ¬s.insurerCopy := by decide

/-- §20A requires a qualifying facility, written request and claimant objection for this bar.
    Assume a single furnishing after the request to a qualifying recipient. -/
def evidenceBar (qualifies written objection : Bool) (request supplied : Nat) :=
  qualifies && written && objection && decide (request + 20 < supplied)

--@ 35665 35705 | 同一检查完成后提出复制请求，主动报送与异议排除截止点至少相隔六天，迟报仍可在复制期限内 | 仅限雇主或保险人经营的合格诊疗机构，书面请求和异议具备，员工同次收取满足两条收件身份，其余两方已按时报送
theorem twoClocks (finish request delivered : Nat) (hr : finish ≤ request) (hd : request ≤ delivered) :
    ((reportLate finish delivered ∧ ¬evidenceBar true true true request delivered) ↔
      finish+14 < delivered ∧ request ≤ delivered ∧ delivered ≤ request+20) ∧
    (request+20) - (finish+14) = (request-finish)+6 ∧
    (evidenceBar true true true request delivered → reportLate finish delivered) := by
  simp [reportLate,evidenceBar]; omega

--@ 35665 35664 35705 | 一份相关报告可以同时可查阅、已逾主动交付期限且遭有效异议排除，排除并非保密 | 同一保险人诊所报告，检查完成次日书面请求，第二十二日首次给申请人，未先交代理人，雇员已异议
theorem openButExcluded :
    let r := ReportUse.mk true true false false
    r.inspection ∧ r.mandatoryFurnishing ∧ reportLate 0 22 ∧
    evidenceBar true true true 1 22 ∧ ¬evidenceBar true true false 1 22 := by decide

#guard statusAt 0 44 none == .openWindow
#guard statusAt 0 45 none == .missed
#guard statusAt 0 45 (some 45) == .paidInTime
#guard statusAt 0 45 (some 46) == .missed
#guard (Delivery.mk 14 14 14).violationsByReport 0 == 0
#guard (Delivery.mk 15 15 15).violationsByRecipient 0 == 3
#guard !(afterDemand 15 29)
#guard afterDemand 15 30
#guard !({exampleCase with vaConflict := true} : CaseFacts).fixed false
#guard !({exampleCase with validDemand := false} : CaseFacts).fixed false
#guard ({exampleCase with compensationAgreed := false} : CaseFacts).fixed true
#guard !evidenceBar true true true 1 21
#guard evidenceBar true true true 1 22
#guard !evidenceBar true false true 1 22

end MA.Physicians37
#print axioms MA.Physicians37.growth
#print axioms MA.Physicians37.maximumSteps
#print axioms MA.Physicians37.attainable
#print axioms MA.Physicians37.finiteObservations
#print axioms MA.Physicians37.coverageNeeded
#print axioms MA.Physicians37.laterNotice
#print axioms MA.Physicians37.countBoundary
#print axioms MA.Physicians37.twoLate
#print axioms MA.Physicians37.delaySeparation
#print axioms MA.Physicians37.unresolvedAtFirstMiss
#print axioms MA.Physicians37.indistinguishable
#print axioms MA.Physicians37.rateConsent
#print axioms MA.Physicians37.agreementFlip
#print axioms MA.Physicians37.jointFlip
#print axioms MA.Physicians37.inspectionGap
#print axioms MA.Physicians37.twoWorlds
#print axioms MA.Physicians37.twoClocks
#print axioms MA.Physicians37.openButExcluded
