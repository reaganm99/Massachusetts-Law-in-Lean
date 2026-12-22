import Std
namespace MABoards
def address (application : Nat) (laterWritten : Option Nat) := laterWritten.getD application
-- @ 10599|较新合规书面变更替换申请表登记地址|地址用编号，输入已按日期筛选
theorem changeAddress (old fresh : Nat) (h : old ≠ fresh) : address old (some fresh) ≠ address old none := Ne.symm h
def chwNotice (name addr ssn prescribedWritten : Bool) (days : Nat) := (name || addr || ssn) && !(prescribedWritten && decide (days ≤ 30))
-- @ 10605|单独变更社保号也须按规定三十日内书面通知|仅列举资料变动
theorem ssnOnly : chwNotice false false true true 31 ∧ ¬ chwNotice false false true true 30 := by decide
def jointRatings (a b c : Fin 10 → Bool) := ∀ i, a i || b i || c i
def eightRatings (i : Fin 10) := decide (i.val < 8)
-- @ 10608|三封推荐均评相同前八项无法共同覆盖十项|真代表非不适用，另需合格直接提交
theorem missingCompetency : ¬jointRatings eightRatings eightRatings eightRatings := by
  intro h
  have last := h 9
  revert last
  decide
abbrev training (total core specific : Nat) := total ≥ 80 ∧ core ≥ 64 ∧ specific ≥ 16
-- @ 10613|无重叠且无其他课时时总额恰80只能按64和16分配|两类课程均合格
theorem exactSplit (a b : Nat) (h : a+b = 80) : training (a+b) a b ↔ a = 64 ∧ b = 16 := by unfold training;omega
def certifiedWorker (claimsCurrent holdsCurrent practicing matchingName : Bool) :=
 (!claimsCurrent || holdsCurrent) && (!practicing || matchingName)
-- @ 10620|有现行证书可通过称谓门槛，执业时仍须使用发证姓名|只看称谓和姓名
theorem identity : ¬certifiedWorker true true true false ∧ certifiedWorker true true true true := by decide
def hearingStay (request mutuallyAgreed continued : Bool) := request && mutuallyAgreed && continued
-- @ 10625|应持证人请求并已依法准延期时停证效力继续|只检验该继续条款，未触发不推出恢复
theorem continuation : hearingStay true true true ∧ ¬ hearingStay true true false := by decide
def college (regular boardAlternative cnme : Bool) := (regular || boardAlternative) && cnme
-- @ 10628|委员会另行批准路径仍受博士课程专业认证限制|按但书修饰两路径，含继任机构
theorem collegeGate (a b : Bool) : ¬college a b false := by simp [college]
abbrev ordinaryRenewal (year prior24 : Nat) := year % 2 = 1 ∧ prior24 ≥ 50
-- @ 10634|通常续证在奇数年十一月底前看最近24月，早期课时不能自动填补|不含毕业豁免、批准结转，非充分条件
theorem cutoff (k : Nat) : ordinaryRenewal (2*k+1) 50 ∧ ¬ordinaryRenewal (2*k+1) 49 := by unfold ordinaryRenewal;omega
def naturopathEnd (ageLast : Nat) := max (ageLast+7) (18+3)
-- @ 10640|未成年患者末次治疗年龄达十四周岁时七年线不早于二十一岁线|按整周年年龄，仍须保密
theorem ageBreakpoint (a : Nat) : naturopathEnd a = a+7 ↔ a ≥ 14 := by unfold naturopathEnd;omega
def sharing (requiredLaw authorized patientBenefit : Bool) := requiredLaw || (authorized && patientBenefit)
-- @ 10642|无法定强制时授权分享仍受患者福祉或保护目的限定|合适信息，目的修饰授权支路
theorem benefit : ¬sharing false true false ∧ sharing false true true := by decide
def graduateObligations (qualifyingGraduationPeriod ethics pharmacy bls boardEquivalent : Bool) :=
 (qualifyingGraduationPeriod || (ethics && pharmacy)) && (bls || boardEquivalent)
-- @ 10644 10645|合资格毕业期虽免伦理药学项目仍须保持基础生命支持认证或认可等效项|另保留6.03第一款，不裁定3.05总量优先级
theorem carveout : ¬graduateObligations true false false false false ∧ graduateObligations true false false false true ∧ ¬graduateObligations false false false false true := by decide
def reopen (formal closed newEvidence unavailable : Bool) := !formal && closed && (newEvidence || unavailable)
-- @ 10651|未正式立案而结案者收到此前无法取得证据可重开，不限新生证据|仅授权路径
theorem evidence : reopen false true false true ∧ ¬reopen true true true true := by decide
def infantReport (written townBoard : Bool) (hours : Nat) := written && townBoard && decide (hours ≤ 6)
-- @ 10658|符合婴儿眼病专项触发条件后六小时内仍须书面报所在地卫生委员会|假定观察事实成立，非一般时限
theorem specific : ¬infantReport false true 6 ∧ ¬infantReport true true 7 ∧ infantReport true true 6 := by decide
def midwifeExpiry (publicAvailability : Nat) := publicAvailability + 180
-- @ 10664|不可续临时助产执照到期按常规申请公开日起180天，不随晚领取顺延|两项申请同日开放，固定计日
theorem publicClock (opening issue : Nat) (h : opening < issue) : midwifeExpiry opening < issue + 180 := by unfold midwifeExpiry;omega
end MABoards
#print axioms MABoards.changeAddress
#print axioms MABoards.ssnOnly
#print axioms MABoards.missingCompetency
#print axioms MABoards.exactSplit
#print axioms MABoards.identity
#print axioms MABoards.continuation
#print axioms MABoards.collegeGate
#print axioms MABoards.cutoff
#print axioms MABoards.ageBreakpoint
#print axioms MABoards.benefit
#print axioms MABoards.carveout
#print axioms MABoards.evidence
#print axioms MABoards.specific
#print axioms MABoards.publicClock
