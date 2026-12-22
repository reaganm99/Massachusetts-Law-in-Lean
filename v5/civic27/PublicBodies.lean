import Std
namespace Civic27
/-- Timing mismatch only. Work in common monetary units. -/
def chiaAvailable (credited mostRecent : Nat) := min credited mostRecent
--@ 19029|收支时间错配期，实际入账与最近系统估算同时构成上限；改用较高值会多认证恰两者差额|仅认证额度，未赋予支付权，法定用途另核
theorem chiaDifference (c e : Nat) : max c e - chiaAvailable c e = (c-e)+(e-c) ∧
 (∀ payment, payment ≤ chiaAvailable c e ↔ payment ≤ c ∧ payment ≤ e) := by
 unfold chiaAvailable
 constructor
 · omega
 · intro payment; omega

def initialTermSlots (one two three : Nat) := one+two+three
abbrev respiratoryComposition (therapists doctors nurses consumers : Nat) :=
 therapists=2 ∧ doctors=2 ∧ nurses=1 ∧ consumers=2
--@ 19049|呼吸护理委员会七个职位，首次任期按明列三档各两人仅安排六人；若三档穷尽则无解|字面名额核算，不排除第七人适用普通三年规则
theorem firstBoard (t d n c : Nat) (h : respiratoryComposition t d n c) :
 t+d+n+c = 7 ∧ initialTermSlots 2 2 2 ≠ t+d+n+c ∧
 initialTermSlots 2 2 2 + 1 = t+d+n+c := by
 unfold respiratoryComposition at h
 unfold initialTermSlots
 omega
def newFullTerm (priorFull : Nat) (yearLapsed : Bool) := yearLapsed || decide (priorFull<2)
--@ 19049|只任过不足一整届后再任两整届不受阻，连任第三整届须区分已有一年间隔|只看任期障碍，普通资格另核；未解短于一年非连续情形
theorem partialThenTwo : newFullTerm 0 false ∧ newFullTerm 1 false ∧
 ¬newFullTerm 2 false ∧ newFullTerm 2 true := by decide

def educationReport (members governor auditor prescribed writtenApproval : Bool) :=
 members && governor && auditor && prescribed && writtenApproval
def educationAudit (thirdYear auditorNeeds : Bool) := thirdYear || auditorNeeds
--@ 19313|年度报告齐备仍可能在未满三年时因审计员认定必要而产生额外审计要求|thirdYear指常规周期到期，报告内容已合格
theorem independentAudit : educationReport true true true true true ∧
 educationAudit false true ∧ ¬educationAudit false false ∧ ¬educationReport true true true true false := by decide

def childCareExcluded (onBase dodFamily coastGuardFamily : Bool) :=
 onBase || dodFamily || coastGuardFamily
def sixthSectionPenalty (excluded otherwiseViolation : Bool) (count : Nat) :=
 if !excluded && otherwiseViolation then 5000*count else 0
--@ 19361 19344|非基地设施获海岸警卫队家庭托育认证也排除第6条，不能沿第15条按第6条违法累加罚金上限|只核法定罚金上界，零指本路径不适用；监禁排版21/2不据此换算
theorem offshoreCertification (n : Nat) (h : n>0) :
 sixthSectionPenalty (childCareExcluded false false true) true n = 0 ∧
 sixthSectionPenalty (childCareExcluded false false false) true n > 0 := by
 simp [sixthSectionPenalty,childCareExcluded,h]
def adoptBackground (qualifying consentPersonRequests signedWaiver : Bool) :=
 qualifying && consentPersonRequests && !signedWaiver
--@ 19343|有同意权者在交付前申请背景信息后，只有签署书面放弃才排除此书面提供路径|合格安置场景，不要求披露家庭身份或地点
theorem surrender (w : Bool) : adoptBackground true true w = false ↔ w = true := by simp [adoptBackground]

def compact (localAgency active severeMedicalExit serviceDeath : Bool) (monthsSinceEvent : Nat) :=
 localAgency && (active || ((severeMedicalExit || serviceDeath) && decide (monthsSinceEvent < 12)))
--@ 19375|重伤医疗退役一年内的子女与服役死亡子女可在地方教育机构适用，超过一年且无现役理由则均不再依此纳入|同一合格军人、排除非现役预备等；月份取周年前后，无重叠身份
theorem militaryTransition (n : Nat) (h : n ≥ 13) :
 compact true false true false 11 ∧ compact true false false true 11 ∧
 ¬compact false false true false 11 ∧ ¬compact true false true true n := by
 simp [compact];omega

def benefits (required registered notice opportunity : Bool) :=
 (required && !registered, required && !registered && notice && opportunity)
--@ 19466|新福利申请有登记义务但未登记时不得批准，不等于可直接拒绝；通知与合理陈述机会缺一时程序未齐|第二分量仅本项拒绝前提，不自动决定结果
theorem proceduralGap (reg noted heard : Bool) :
 benefits true reg noted heard = (true,false) ↔ reg = false ∧ (noted = false ∨ heard = false) := by
 cases reg <;> cases noted <;> cases heard <;> decide

inductive Regime where
 | ordinaryEmployee | civilService | publicEmployee258 | taxableGrant62
 deriving DecidableEq
def grantTreatment (r : Regime) : Bool := r == .publicEmployee258
--@ 19632|培训补助受领者普通雇员身份排除不能搬入第258章，也不能把该补助计为第62章所得|限依法设立的部门培训补助本身
theorem contextualStatus :
 grantTreatment .publicEmployee258 ∧ ¬grantTreatment .ordinaryEmployee ∧
 ¬grantTreatment .civilService ∧ ¬grantTreatment .taxableGrant62 := by decide

abbrev agricultureSafe (opening first laterRevenue second : Nat) :=
 first ≤ opening ∧ first+second ≤ opening+laterRevenue
def protectedCarry (balance : Nat) := min balance 200000
--@ 19686|农业基金期末虽有20万受保护余额，若支出先于收入仍可违反年内任意时点不得亏空|两笔支出按时序，无其他流水；未推断超过上限余额归属
theorem intrayear (b : Nat) :
 ¬agricultureSafe b (b+1) 200001 0 ∧ protectedCarry (b+200001-(b+1)) = 200000 := by
 unfold agricultureSafe protectedCarry;omega

abbrev stewardship (paid expenses available : Nat) := paid ≤ expenses ∧ paid ≤ available ∧ paid ≤ 3000
--@ 19730|管理委员会全年合并报销最多三千，两名成员各不超三千仍可能超额；首笔后的最大剩余额度由三重上限决定|必要公务费用和可用资金按同一年度聚合，不含薪金
theorem reimbursement (a x necessary available : Nat) (ok : stewardship a necessary available) :
 stewardship (a+x) necessary available ↔ x ≤ min (min necessary available) 3000 - a := by
 unfold stewardship at *;omega

abbrev waterPolicy (interval : Nat) (house senate : Bool) := interval ≤ 60 ∧ house = true ∧ senate = true
--@ 19882|供水政策两次更新平均五年不能补救一次超过五年；每次完成还须分别报两院书记|按周年月，酌采建议外置
theorem updates (n : Nat) (h : n>0) (k : n≤60) :
 (60-n)+(60+n)=120 ∧ ¬waterPolicy (60+n) true true ∧ ¬waterPolicy (60-n) true false := by
 simp [waterPolicy];omega

def sitingDeadline (applied agreement : Nat) := max (applied+60) (agreement+21)
--@ 19938|危险废物设施地方许可取较晚期限，选址协议晚于申请39天以上时才严格延后|限生效日以前已须办理的许可，两时间点俱确定，日历顺延另核
theorem laterOf (a s : Nat) :
 sitingDeadline a s > a+60 ↔ s > a+39 := by unfold sitingDeadline;omega
--@ 19938|若协议成立日无上界则不能仅从提交日推出固定最迟天数|未断言其他条文无任何约束
theorem noFixedFromFiling (a bound : Nat) : ∃ s, sitingDeadline a s > a+bound := by
 exact ⟨a+bound,by unfold sitingDeadline;omega⟩
def increaseScope (capacity existing terms : Bool) := capacity && !(existing && terms)
--@ 19941|已有选址协议但未约定容量增加条件时，单凭协议存在不能排除适用|本章依法订立的协议，指定废物类型
theorem capacity : increaseScope true true false ∧ ¬increaseScope true true true := by decide

structure MissingChild where
 qualifyingReporter : Bool
 formerlyEnrolled : Bool
 schoolInformed : Bool
 marked : Bool
 recordRequested : Bool
 locationKnown : Bool
def childDuties (x : MissingChild) :=
 (x.qualifyingReporter, x.qualifyingReporter, x.schoolInformed && x.formerlyEnrolled,
  (x.marked && x.recordRequested) || x.locationKnown)
--@ 20146 20151|合格报案即时录入和寻找独立于学校后续义务；曾就读学校得通知后，收到已标记记录请求即便不知下落也须立即报告|四项为即时录入、寻找、标记、立即报告；限仍在失踪阶段
theorem formerSchool :
 childDuties ⟨true,true,true,true,true,false⟩ = (true,true,true,true) ∧
 childDuties ⟨true,true,true,true,false,false⟩ = (true,true,true,false) := by decide

abbrev fireAppeal (file notice hearing decision : Nat) :=
 file ≤ 45 ∧ file ≤ notice ∧ notice+10 ≤ hearing ∧ hearing ≤ file+60 ∧
 hearing ≤ decision ∧ decision ≤ hearing+45
--@ 20236|消防申诉未协议延长期限时最迟第150日作决定，达到该上界必同时用尽三项期限且通知至迟第95日|以送达为第零日，合格申诉，通知不早于申诉，未加顺延
theorem fireSharp (f n h d : Nat) (ok : fireAppeal f n h d) :
 d ≤ 150 ∧ (d = 150 → f = 45 ∧ h = 105 ∧ n ≤ 95) ∧ fireAppeal 45 95 105 150 := by
 unfold fireAppeal at *;omega
def stay (appeal life property : Bool) := appeal && !(life || property)
--@ 20236|适格消防申诉仍可能因执法方出示紧迫财产危险证据失去自动停止效果|只测法定停止不判断申诉胜负
theorem peril : stay true false false ∧ ¬stay true false true := by decide

def adultTail (minorAtEntry extendsBeyond signedByAll approved registered : Bool) :=
 minorAtEntry && extendsBeyond && signedByAll && approved && registered
--@ 20265|未成年学徒合规签订跨成年期限协议，经批准登记后成年不截断约束，仅批准未登记则不足|签署含监护人与副主任，限本条明示延续效果
theorem trainingTerm : adultTail true true true true true ∧ ¬adultTail true true true true false := by decide

abbrev weatherization (received sent : Nat) := received ≤ sent ∧ sent ≤ received+6
--@ 20389|节能改造受拨单位通知的六个月从收到姓名另起，不能直接当作燃料补助受领后的六个月|假设项目可用，整月周年，不推迟传姓名合法
theorem relay (benefit received : Nat) (h : received > benefit) :
 weatherization received (received+6) ∧ received+6 > benefit+6 := by unfold weatherization;omega

def incubation (month : Nat) (boardDetermination permission : Bool) (extension : Nat) :=
 decide (month ≤ 60) || (boardDetermination && permission && decide (month ≤ 60+extension))
--@ 20473|孵化企业超五年留驻需治理机构决定及主办人许可，有限延长期本身也会届满|月为周年，决定已考虑场地、财务和合理迁址证据
theorem limitedExtension (n : Nat) :
 ¬incubation (61+n) true true n ∧ ¬incubation 61 true false n := by
 simp [incubation];omega
def mandatoryReport (belief statePrisonEligible onSite inCare : Bool) :=
 belief && statePrisonEligible && (onSite || inCare)
abbrev feasibleAfterKnowledge (act known reported : Nat) :=
 known ≤ reported ∧ reported ≤ act+7
--@ 19615|即使事件发生在设施外，受照护者涉案仍可触发报告；迟至案发一周后方知悉时，无同时满足知悉后行动与案发日起一周期限的日期|主管有理由相信发生可判州监禁之罪，向案发地区检察官报告；不推出迟知应受罚
theorem lateDiscovery (act known : Nat) :
 mandatoryReport true true false true ∧
 ((∃ day, feasibleAfterKnowledge act known day) ↔ known ≤ act+7) := by
 refine ⟨by decide,?_⟩
 constructor
 · rintro ⟨day,h⟩;unfold feasibleAfterKnowledge at h;omega
 · intro h;exact ⟨known,Nat.le_refl _,h⟩

end Civic27
#print axioms Civic27.chiaDifference
#print axioms Civic27.firstBoard
#print axioms Civic27.partialThenTwo
#print axioms Civic27.independentAudit
#print axioms Civic27.offshoreCertification
#print axioms Civic27.surrender
#print axioms Civic27.militaryTransition
#print axioms Civic27.proceduralGap
#print axioms Civic27.contextualStatus
#print axioms Civic27.intrayear
#print axioms Civic27.reimbursement
#print axioms Civic27.updates
#print axioms Civic27.laterOf
#print axioms Civic27.noFixedFromFiling
#print axioms Civic27.capacity
#print axioms Civic27.formerSchool
#print axioms Civic27.fireSharp
#print axioms Civic27.peril
#print axioms Civic27.trainingTerm
#print axioms Civic27.relay
#print axioms Civic27.limitedExtension
#print axioms Civic27.lateDiscovery
