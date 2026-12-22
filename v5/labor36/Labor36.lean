import Std

namespace MA.Labor36

-- Massachusetts Register 1331, 2017-01-27, pp. 49–50, PDF physical pages 1–2.
-- https://www.mass.gov/doc/452-cmr-900-adjudicatory-procedures-for-departmental-administrative-hearings/download
-- https://www.mass.gov/regulations/452-CMR-900-other-agency-administrative-proceedings
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter152/Section5
-- https://www.mass.gov/doc/801-cmr-1-standard-adjudicatory-rules/download#page=2

/-- Elapsed offsets with legally effective start and finish. No calendar inferred. -/
def window (start width finish : Nat) : Bool := start ≤ finish && finish ≤ start + width

inductive Requester where
  | physician30A | employer6 | other
  deriving DecidableEq, Repr

structure Packet where
  party : Requester
  aggrieved : Bool
  written : Bool
  includesRelevantDocs : Bool
  issue : Nat
  notice : Nat
  -- None means that the date of receipt of the documented request is not established.
  documentedReceipt : Option Nat
  deriving Repr

def Packet.form (p : Packet) : Bool :=
  p.party != .other && p.aggrieved && p.written && p.includesRelevantDocs &&
  window p.issue 30 p.notice

inductive Clock where
  | outsideModel | unconfirmed | due (day : Nat)
  deriving Repr, DecidableEq

/-- A qualifying formal request and evidence of receipt are distinct findings.
    OutsideModel has no implication for cure, tolling or other remedies. -/
def Packet.findingClock (p : Packet) : Clock :=
  if p.form then
    match p.documentedReceipt with
    | none => .unconfirmed
    | some r => if r < p.notice then .outsideModel else .due (r+30)
  else .outsideModel

def physician (issue notice : Nat) (receipt : Option Nat) : Packet :=
  ⟨.physician30A, true, true, true, issue, notice, receipt⟩

--% m452-57-51 | 452 CMR 9.03(2) | 医师获得可计算的认定期限需按时书面通知并随附相关文件，且须有附文件请求收讫日 | 已不服第152章第30A条处罚，有效通知不晚于收件，未处理补正或豁免
theorem documentedClock (i n r d : Nat) (w docs : Bool) :
    Packet.findingClock ⟨.physician30A,true,w,docs,i,n,some r⟩ = .due d ↔
      w ∧ docs ∧ i ≤ n ∧ n ≤ i+30 ∧ n ≤ r ∧ d = r+30 := by
  cases w <;> cases docs <;> simp [Packet.findingClock, Packet.form, window]
  split <;> simp_all <;> first | omega | (split <;> simp_all <;> omega)

--% m452-57-51 | 452 CMR 9.03(2) | 直接把申请日当收件日会凭空得到期限，申请形式齐备仍可能缺收件证据 | 缺证输出未确认，未裁定事实上未收到，不默补申请日
theorem unknownReceipt (i n : Nat) (h : window i 30 n) :
    (physician i n none).findingClock = .unconfirmed ∧
    (physician i n (some n)).findingClock = .due (n+30) := by
  simp [physician,Packet.findingClock,Packet.form,h]

--% m452-57-51 | 452 CMR 9.03(2) | 同一可证收件日期不足以补救逾期通知，逾期必阻断该模型的正常路径 | 罚款发出为起算事件，收件证明不是补正决定
theorem issuanceControls (i n : Nat) (d : Option Nat) (late : i+30 < n) :
    (physician i n d).findingClock = .outsideModel := by
  simp [physician,Packet.findingClock,Packet.form,window, Nat.not_le.mpr late]

--% m452-57-51 | 452 CMR 9.03(2) | 同一附文件请求的通知与收讫若法律上不同日，误用通知日起算会错排末段，长度至多三十天 | 仅比较两个认定窗口内已经收件的时段，通知和收件同日差异为零
theorem shiftedFinding (n r f : Nat) (h : n ≤ r) :
    (window r 30 f ∧ ¬window n 30 f) ↔
      f > n+30 ∧ f ≤ r+30 ∧ f ≥ r := by
  simp [window]; omega

structure Process where
  issue : Nat
  notice : Nat
  packetReceived : Nat
  found : Nat
  findingReceived : Nat
  requested : Nat
  hearingRequestReceived : Nat
  scheduled : Nat
  deriving Repr

/-- The second and fourth 30-day duties concern different officials.
    Scheduling means the scheduling action, not a guarantee of hearing completion. -/
def Process.timeline (p : Process) : Bool :=
  window p.issue 30 p.notice && p.notice ≤ p.packetReceived &&
  window p.packetReceived 30 p.found && p.found ≤ p.findingReceived &&
  window p.findingReceived 14 p.requested && p.requested ≤ p.hearingRequestReceived &&
  window p.hearingRequestReceived 30 p.scheduled

def Process.transit (p : Process) : Nat :=
  (p.packetReceived - p.notice) + (p.findingReceived - p.found) +
  (p.hearingRequestReceived - p.requested)

def Process.lastDays (p : Process) : Prop :=
  p.notice = p.issue + 30 ∧ p.found = p.packetReceived + 30 ∧
  p.requested = p.findingReceived + 14 ∧ p.scheduled = p.hearingRequestReceived + 30

--% m452-57-51 | 452 CMR 9.03(2)–(3) | 四段均及时则排期行为最迟为罚款发出后104天加三段传递时间，取等恰须四段都压线 | 医师两次不服，书面材料齐，依法顺序送收，按排期动作读法，不含日历顺延
theorem fullChain (p : Process) (h : p.timeline) :
    p.scheduled ≤ p.issue + 104 + p.transit ∧
    (p.scheduled = p.issue + 104 + p.transit ↔ p.lastDays) := by
  simp [Process.timeline,window] at h
  unfold Process.transit Process.lastDays
  omega

def slowDelivery (d : Nat) : Process := ⟨0,30,30,60,60+d,74+d,74+d,104+d⟩
def missedRequest : Process := ⟨0,20,20,40,40,55,55,70⟩

--% m452-57-51 | 452 CMR 9.03(2)–(3) | 即使书面请求均当天到达，认定送达延迟仍使104天不足，反向总用时70天也可能错过复听申请 | 假设两次请求有效日与收讫日相同，期限只按未顺延天数计算
theorem aggregateFails (d : Nat) (h : d > 0) :
    (slowDelivery d).timeline ∧ (slowDelivery d).scheduled > 104 ∧
    missedRequest.scheduled ≤ 104 ∧ ¬missedRequest.timeline := by
  simp [slowDelivery,missedRequest,Process.timeline,window]; omega

--% m452-57-51 | 452 CMR 9.02(2), 9.03(3) | 收到认定后十四日请求，收到听证请求后三十日排期，两步时限可能比机械四十四日相加晚 | 仅比较排期终点，申请已及时且批准机关正确，传递日期由外部证据决定
theorem hearingTail (f q r s : Nat) (h : window f 14 q) (hr : q ≤ r) (hs : window r 30 s) :
    (s > f+44 ↔ r-q > (f+14-q) + (r+30-s)) := by
  simp [window] at *; omega

def permittedReviewCount (party : Requester) (prior : Nat) : Option Bool :=
  match party with
  | .employer6 => some (prior == 0)
  | _ => none

--% m452-57-51 | 452 CMR 9.02(2)–(3), 9.03(2)–(3) | 同伤已有一次行政复核，雇主不能再获本项复核，但仍可及时请求后续听证；该次数条文未给医师结论 | 同雇主同一声称工伤，已对认定不服，未知不等于医师无限次
theorem hearingNotRepeat (day : Nat) :
    permittedReviewCount .employer6 1 = some false ∧
    window day 14 (day+14) ∧ permittedReviewCount .physician30A 1 = none := by
  simp [permittedReviewCount,window]

def hearingRights (counsel witnesses questionAdmin : Bool) : Bool :=
  counsel && witnesses && questionAdmin
def procedure (underChapterOne compliant30A standard801 needs25A compliant25A : Bool) : Option Bool :=
  if underChapterOne then none
  else some (compliant30A && standard801 && (!needs25A || compliant25A))

--% m452-57-51 | 452 CMR 9.03(3), 9.04(1)–(2) | 医师处罚听证未在六项明列中不排除适用行政程序法与标准规则，章一程序须先分流 | 部门召开且符合法定范围，假设无25A附加要求，不排除其他依据
theorem openList (a b : Bool) :
    (procedure false a b false false = some true ↔ a ∧ b) ∧
    procedure true a b false false = none := by simp [procedure]

--% m452-57-51 | 452 CMR 9.04(1)–(2) | 自保许可等若第25A条适用，符合行政程序法和标准规则仍不足；不适用则该项不构成障碍 | 已排除章一程序，25A适用须个案另判，不把列举案一律当自保
theorem addOn (required met : Bool) :
    (procedure false true true required met = some false) ↔ required ∧ ¬met := by
  cases required <;> cases met <;> decide

--% m452-57-51 | 452 CMR 9.02(2), 9.03(3) | 允许聘请律师及传唤证人不能替代质询行政主管或其代理人的权利 | 只检三项权利是否提供，未行使不等于未提供
theorem questionRight (q : Bool) : hearingRights true true q = q := by simp [hearingRights]

def chapterNine (dispute chapterOne : Bool) : Bool := !(dispute && chapterOne)
--% m452-57-51 | 452 CMR 9.01, 9.04(1) | 范围句双要件与听证条款仅按章一排除，两筛选在且仅在章一适用但不属争议解决部门的输入上不同 | 同一部门行政听证的文本筛选，未证明此组合现实存在
theorem differingScope (d c : Bool) :
    (chapterNine d c ∧ procedure c true true false true = none) ↔ ¬d ∧ c := by
  cases d <;> cases c <;> decide


/-- §30A text targets medical reports for apparently compensable injuries.
    §9.03(1) names an attending physician, initial exam or qualifying change.
    These indicators do not decide whether any unmodeled rule applies. -/
def statuteReport (appearsCompensable physician otherProvider : Bool) : Bool :=
  appearsCompensable && (physician || otherProvider)
def listedExam (attending initial workCapacityChange : Bool) : Bool :=
  attending && (initial || workCapacityChange)

--% m452-57-51 | 452 CMR 9.03(1)–(2) + M.G.L. c.152 §30A | 后续检查未显示工作能力变化时，规章这句不点名，仍可能是制定法应交报告 | 同一主诊医师就表面可获赔伤情已有报告，未主张规章免除法律义务
theorem unchangedFollowUp (changes : Bool) :
    (statuteReport true true false ∧ ¬listedExam true false changes) ↔ ¬changes := by
  simp [statuteReport,listedExam]

--% m452-57-51 | 452 CMR 9.03(1)–(2) + M.G.L. c.152 §30A | 其他非医师医疗提供者可在法律报送主体内，但从仅指医师的复核条款推不出其申请资格 | 假设赔偿表征及医疗提供者资格成立，不否定其他救济
theorem providerBoundary (i : Nat) :
    statuteReport true false true ∧
    (Packet.mk .other true true true i i (some i)).findingClock = .outsideModel := by
  simp [statuteReport,Packet.findingClock,Packet.form]

/-- This is only a lower bound on medical completion, not an automatic completion date. -/
def testsPermitCompletion (exam complete : Nat) (latestOrderedResult : Option Nat) : Bool :=
  match latestOrderedResult with
  | none => false
  | some r => max exam r ≤ complete

--% m452-57-51 | 452 CMR 9.03(1) | 全部预定检验最晚结果迟到时，自就诊日加十四天过早；依检查完成日可恰好及时 | 确有医师开具的检验，none 表示尚未收齐，完成日另给，不自动认定完成
theorem lastTest (exam result complete : Nat) (late : exam < result)
    (ok : testsPermitCompletion exam complete (some result)) :
    ¬testsPermitCompletion exam exam (some result) ∧
    window complete 14 (complete+14) ∧ ¬window exam 14 (complete+14) := by
  simp [testsPermitCompletion,window] at *; omega

def allReports (deadline agency worker insurer : Nat) : Bool :=
  max agency (max worker insurer) ≤ deadline
def noticeMiss (notice report : Nat) : Bool := notice+14 < report

--% m452-57-51 | 452 CMR 9.03(1) + M.G.L. c.152 §30A | 机关与保险人准时收到不能抵消雇员晚收，原十四日迟报与催告后再逾期也可分离 | 三方对应同一适格报告，送交采用同一有效日，单次催告，不能以未触发罚款推断免除立即提交要求
theorem lateRecipient (complete notice worker : Nat)
    (hn : complete+14 < notice) (hw : notice ≤ worker) :
    (¬allReports (complete+14) (complete+14) worker (complete+14) ∧
      ¬noticeMiss notice worker) ↔ worker ≤ notice+14 := by
  simp [allReports,noticeMiss]; omega

/-- Conditional only on two independently established, non-exempt violations. -/
def section30Range (amount : Nat) : Bool := 25 ≤ amount && amount ≤ 1000
def flatSchedule (count : Nat) := 25*count
--% m452-57-51 | 452 CMR 9.03(1) + M.G.L. c.152 §30A | 每次二十五美元在制定法数额区间内，但若某档必须严格递增，连续两次均固定二十五不能满足该增幅 | 假设同一义务、同等计次、两次均无例外且独立，严格增加为待核假设，未声称存在冲突
theorem floorVersusIncrease (prev next : Nat)
    (h : section30Range prev) (increase : prev < next) :
    section30Range 25 ∧ flatSchedule 2 < prev + next := by
  simp [section30Range,flatSchedule] at *; omega

/-- Distinct clocks under §6 and §9.02. No statutory tolling conclusion is assumed. -/
def paymentLate (billReceived paid : Nat) : Bool := paid > billReceived + 30
--% m452-57-51 | 452 CMR 9.02(1) + M.G.L. c.152 §6 | 罚款发出日与账单收讫日相差时，复核通知可已逾期但同日付款尚未迟延 | 已依法评估罚款，纯比较书面通知和付款时钟，同日办理，无停算
theorem payVsContest (issued bill action : Nat) (h : issued ≤ bill) (a : bill ≤ action) :
    (¬window issued 30 action ∧ ¬paymentLate bill action) ↔
    issued + 30 < action ∧ action ≤ bill+30 := by
  simp [window,paymentLate]; omega

--% m452-57-51 | 452 CMR 9.02(1)–(2) + M.G.L. c.152 §6 | 即使及时复核和及时认定，若等到认定才付，账单与处罚同时收发时也可能跨过付款时点 | 按罚单和账单同日、复核不暂停付款的情景，复核是否有停止效果未决
theorem pendingReview (i : Nat) (lag : Nat) (lo : 0 < lag) (hi : lag ≤ 30) :
    window i 30 (i+lag) ∧ window (i+lag) 30 (i+lag+30) ∧
    paymentLate i (i+lag+30) := by simp [window,paymentLate]; omega

/-- Formal-rule presumption only. Days use the effective mailing and filing dates. -/
def presumedReceipt (postmark : Nat) := postmark + 3
--% m452-57-51 | 452 CMR 9.03(3) + 801 CMR 1.01(4)(c) | 若正式规则的邮寄推定适用，直接从邮戳起算会错排最后三天的听证请求 | 仅限依法邮寄且未推翻推定，申请按有效日期，无闭门顺延，未断言所有案件采正式规则
theorem mailDifference (p q : Nat) :
    (window (presumedReceipt p) 14 q ∧ ¬window p 14 q) ↔
    p+15 ≤ q ∧ q ≤ p+17 := by simp [window,presumedReceipt]; omega

--% m452-57-51 | 452 CMR 9.03(3) + 801 CMR 1.01(4)(b),(d) | 若正式规则适用，末日正常开门但下班后送达可迟延，末日本来闭门则可能相反 | 比较两种日历，假设顺延日均为法定收件日，未认定第9章全部期限自动顺延
theorem afterHours (received delay : Nat) (h : delay > 0) :
    ¬window received 14 (received+14+delay) ∧
    window received (14+delay) (received+14+delay) := by simp [window]; omega

/-- The Chapter 152 §5 special nonapplication direction is local to dispute resolution. -/
def specialNonapplication (dispute impossible : Bool) := dispute && impossible
--% m452-57-51 | 452 CMR 9.01 + M.G.L. c.152 §5 | 若争议解决程序均按第一章，法定个案不适用路径与第九章范围绝不同时触发 | 第一章覆盖为显式假定，另需有权机关认定执行使制定法适用不可能，未否定法院救济
theorem noAutomaticOverride (dispute chapterOne impossible : Bool)
    (coverage : dispute → chapterOne) :
    ¬(specialNonapplication dispute impossible ∧ chapterNine dispute chapterOne) := by
  cases dispute <;> cases chapterOne <;> simp_all [specialNonapplication,chapterNine]


-- Boundary tests are evaluated without adding any theorem dependencies.
#guard (physician 100 130 (some 130)).findingClock == .due 160
#guard (physician 100 130 none).findingClock == .unconfirmed
#guard (physician 100 131 (some 131)).findingClock == .outsideModel
#guard (physician 100 109 (some 108)).findingClock == .outsideModel
#guard (Packet.mk .physician30A true true false 100 130 (some 130)).findingClock == .outsideModel
#guard (Packet.mk .physician30A false true true 100 130 (some 130)).findingClock == .outsideModel
#guard (Packet.mk .employer6 true true true 100 130 (some 130)).findingClock == .due 160
#guard (slowDelivery 1).timeline
#guard !missedRequest.timeline
#guard !testsPermitCompletion 10 15 none
#guard testsPermitCompletion 10 15 (some 15)
#guard !testsPermitCompletion 10 15 (some 16)
#guard procedure false true true true false == some false
#guard procedure true true true true true == none
#guard !noticeMiss 15 29
#guard noticeMiss 15 30

end MA.Labor36
#print axioms MA.Labor36.documentedClock
#print axioms MA.Labor36.unknownReceipt
#print axioms MA.Labor36.issuanceControls
#print axioms MA.Labor36.shiftedFinding
#print axioms MA.Labor36.fullChain
#print axioms MA.Labor36.aggregateFails
#print axioms MA.Labor36.hearingTail
#print axioms MA.Labor36.hearingNotRepeat
#print axioms MA.Labor36.openList
#print axioms MA.Labor36.addOn
#print axioms MA.Labor36.questionRight
#print axioms MA.Labor36.differingScope
#print axioms MA.Labor36.unchangedFollowUp
#print axioms MA.Labor36.providerBoundary
#print axioms MA.Labor36.lastTest
#print axioms MA.Labor36.lateRecipient
#print axioms MA.Labor36.floorVersusIncrease
#print axioms MA.Labor36.payVsContest
#print axioms MA.Labor36.pendingReview
#print axioms MA.Labor36.mailDifference
#print axioms MA.Labor36.afterHours
#print axioms MA.Labor36.noAutomaticOverride
