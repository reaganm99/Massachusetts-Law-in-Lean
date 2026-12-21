import Std
namespace MAEligibility

def physician (miles : Nat) (listed nearHome dcf emergency prior unavailable accepted benefit : Bool) :=
  (decide (miles ≤ 50) && listed && nearHome) || dcf ||
  (decide (50 < miles) && (emergency || (prior && unavailable && accepted && benefit)))
-- @ 7218|非六州近境、非儿童家庭部门授权居外时，50英里外紧急路径可免非急诊事前授权，但非急诊仅有批准不足|限州外医师覆盖条件，州内不可得、通常实践、显著获益为外部评估
theorem distantDoctor :
    physician 51 false false false true false false false false = true ∧
    physician 51 false false false false true false true true = false ∧
    physician 50 true true false false false false false false = true := by decide

def challenge (member modifiedOrDenied : Bool) (daysFromNotice : Nat) :=
  (true, member && modifiedOrDenied && decide (daysFromNotice ≤ 30))
-- @ 7275|精神科门诊医院授权修改或拒绝，提供方和成员均可补充重交，只有成员获此处30日上诉权|按拒绝通知日计算，仅比较本款明文，其他听证依据保留
theorem resubmit :
    challenge false true 10 = (true,false) ∧ challenge true true 30 = (true,true) ∧
    challenge true true 31 = (true,false) := by decide

def screeningNotice (workDays : Nat) (written approval number : Bool) :=
  decide (workDays ≤ 2) && written && (!approval || number)
-- @ 7292|慢病及康复住院筛查后两工作日书面通知医院，核准需附预批号，拒绝无需该号|只测列明通知，工作日差外给
theorem numberOnApproval :
    screeningNotice 2 true false false = true ∧ screeningNotice 2 true true false = false ∧
    screeningNotice 3 true true true = false := by decide

def radiation (clinic satellite based need substitute physician : Bool) :=
  clinic && !satellite && !based && (need || substitute) && physician
-- @ 7307|放射肿瘤中心需要性决定可由合格替代文件满足，医院卫星点或Medicare provider-based身份仍排除|仅州内中心许可和医师等所选门槛
theorem satellite :
    radiation true false false false true true = true ∧ radiation true true false false true true = false ∧
    radiation true false true true false true = false := by decide

def hospiceCertification (early : Nat) (writtenInTwo : Bool) (oralLag : Nat) (beforeClaim : Bool) :=
  decide (early ≤ 15) && (writtenInTwo || (decide (oralLag ≤ 2) && beforeClaim))
-- @ 7325|临终照护无法两日取得书面证明时须两日内口头并于请款前补书面，提前签发不超15日|自然日，限证明时间；early为提前天数，迟签时取0
theorem oralBridge :
    hospiceCertification 0 false 2 true = true ∧ hospiceCertification 0 false 2 false = false ∧
    hospiceCertification 16 true 0 true = false := by decide

def continuous (minutes : Nat) (specific necessary authorized : Bool) :=
  decide (120 < minutes) && specific && necessary && authorized
-- @ 7341|CSN有具体护理需求且医疗必要并获授权时仍须一次连续超过两小时|仅438.410(B)，不把分次累计或CCA等同
theorem twoHours :
    continuous 120 true true true = false ∧ continuous 121 true true true = true ∧
    continuous 121 true true false = false := by decide

def chiropractor (office manipulation : Nat) := decide (20 < office + manipulation)
-- @ 7376|同成员日历年办公室就诊和脊柱手法合计超过20即须授权，即使各自未超过|已分配可计数事件，未定同次两服务如何编码
theorem combination : chiropractor 11 10 = true ∧ chiropractor 10 10 = false := by decide

def orthotic (daysBefore : Nat) (approved : Bool) :=
  (decide (1 ≤ daysBefore ∧ daysBefore ≤ 14), approved)
-- @ 7384|矫形器新增地点事前通知与获批后才可开账分离|限变更前14日内通知，以整日计且不测试同日
theorem location :
    orthotic 7 false = (true,false) ∧ orthotic 7 true = (true,true) := by decide

def acupuncture (sessions : Nat) (benefit improved : Bool) :=
  (decide (sessions = 4) && !benefit, !improved)
-- @ 7408|完成四次针灸未见临床获益须重评，继续治疗无实质症状改善构成独立必要性阻却|只记录第四次节点与进一步治疗的否定条件
theorem reassess :
    acupuncture 4 false false = (true,true) ∧ acupuncture 4 true false = (false,true) := by decide

def adverse (occurredOffDay : Bool) (hoursFromDiscovery : Nat) (nextBusiness : Bool) :=
  if occurredOffDay then nextBusiness else decide (hoursFromDiscovery ≤ 24)
-- @ 7418|社区行为健康中心不良事件发生于周末节假日用下一工作日，普通日按发现后24小时|依据发生日选分支，假日表及发现事实外给
theorem incidentClocks :
    adverse true 40 true = true ∧ adverse false 40 true = false ∧ adverse false 24 false = true := by decide

def urgentBilling (visit treatment procedure listedDiagnostic : Bool) :=
  (visit.toNat + treatment.toNat + procedure.toNat ≤ 1 : Bool) && (!listedDiagnostic || visit)
-- @ 7549|同人同日同地急诊门诊三类基础服务最多报一项，访视可另加列明诊断|listedDiagnostic专指依附访视的加报，不判断独立检查
theorem diagnosticExtra :
    urgentBilling true false false true = true ∧ urgentBilling true true false true = false := by decide

def facility (units missing : Nat) := decide (0 < units ∧ missing ≤ 1 ∧ missing < units)
-- @ 7562|仅一护理单元时须获Medicare认证，多个单元最多一个未认证|只测有执照熟练护理单元，不审查设施层面及所有权变更
theorem onlyOne (n : Nat) :
    facility n 1 = true ↔ 1 < n := by simp [facility];omega

def birthCenter (years : Nat) (full : Bool) := (decide (years ≥ 6), !full, false)
-- @ 7619|独立分娩中心资料留存六年不能补正记录不足，记录维护不得另取费用|三元组分别是留存合格、文书拒付、维护另付
theorem fbcDenial : birthCenter 7 false = (true,true,false) ∧ birthCenter 6 true = (true,false,false) := by decide

structure Post where
  acuteAdmissionOrED : Bool
  resolvingManageable : Bool
  nursingLevel : Bool
  leavingAcuteStable : Bool
  noSafeOption : Bool
  independentOrBriefRecovery : Bool
def discharge (p : Post) :=
  p.acuteAdmissionOrED && p.resolvingManageable && !p.nursingLevel &&
    p.leavingAcuteStable && p.noSafeOption && p.independentOrBriefRecovery
def respite (age : Nat) (homeless necessity : Bool) (p : Post) (scheduledLag : Nat) (bathroomBarrier : Bool) :=
  decide (18 ≤ age) && homeless && necessity && (discharge p || (decide (scheduledLag ≤ 1) && bathroomBarrier))
-- @ 7622|无家可归者医疗暂住的术前已排期分支可独立于出院分支，但仍受成年、必要性和缺乏稳定私人卫生间影响准备的限制|只比较已排期结肠镜，单有转介的时限歧义保留
theorem independentRoutes :
    let p : Post := ⟨false,false,false,false,true,true⟩
    respite 18 true true p 1 true = true ∧ respite 17 true true p 1 true = false ∧
    respite 18 true true p 2 true = false := by decide

def cspHI (years : Nat) (mental addiction chronic hud staff : Bool) :=
  decide (2 ≤ years) && (mental || addiction) && chronic && hud && staff
-- @ 7646|CSP-HI心理或成瘾经验可择一，住房支持两年仍须慢性无家可归服务、HUD记载经验和专员|限461.404(B)完整支持历年，不含一般注册要求
theorem housingSupport :
    cspHI 2 false true true true true = true ∧ cspHI 3 true true true false true = false := by decide

inductive Meeting where | telephone | video | personal | correspondence
  deriving DecidableEq
def consultation (mode : Meeting) (outside insufficient recorded active impede testimony : Bool) :=
  mode != .correspondence && outside && insufficient && recorded && active && impede && !testimony
-- @ 7670|独立行为临床人员个案会商可纯电话，仍须外机构专业人员、双方参与、其他通讯不足且有记录及协调阻碍，法庭证言不付|仅个案会商，未判家庭咨询
theorem phoneConsultation :
    consultation .telephone true true true true true false = true ∧
    consultation .correspondence true true true true true false = false ∧
    consultation .personal true true true true true true = false := by decide

def pactIntake (phoneImmediate : Bool) (businessDays : Nat) (attempts reason : Bool) :=
  (phoneImmediate, decide (businessDays ≤ 3), decide (businessDays ≤ 3) || (attempts && reason))
-- @ 7692|PACT立即电话启动与三工作日内会面并行，逾期记载尝试及原因不使会面变及时|三元组记录电话、会面及时、延误记录条件
theorem delayedIntake :
    pactIntake true 4 true true = (true,false,true) ∧ pactIntake true 4 true false = (true,false,false) := by decide

def clinicClaim (category : Nat) (licensed necessary statutoryGround officialReport lawful filed : Bool) (days : Nat) :=
  [0,1,2,3,5,6,7,8].contains category && licensed && lawful && filed &&
   (necessary || (statutoryGround && officialReport && decide (days ≤ 60)))
-- @ 7701|许可诊所484.001医疗必要与列举事件报案路径可替代，60日限期仅作用于后者且类别4不在清单|法律符合、医疗判断及事件性质为输入，不推断其他法律效力
theorem categoryAndReport :
    clinicClaim 3 true true false false true true 90 = true ∧
    clinicClaim 3 true false true true true true 61 = false ∧
    clinicClaim 4 true true true true true true 30 = false := by decide

inductive Event where | ordinary | premature | emergencyAbdominal
def consentWindow (kind : Event) (elapsedHours expectedLeadDays : Nat) (excludedState : Bool) :=
  !excludedState && match kind with
  | .ordinary => decide (720 ≤ elapsedHours ∧ elapsedHours ≤ 4320)
  | .premature => decide (72 ≤ elapsedHours ∧ 30 ≤ expectedLeadDays)
  | .emergencyAbdominal => decide (72 ≤ elapsedHours)
-- @ 7719|绝育同意普通30至180日与紧急腹部手术72小时分开，早产另核距预产期30日|以整24小时折日，排除状态含临产、寻求或正在终止妊娠和意识受影响，其他同意手续外给
theorem prematureWindow :
    consentWindow .ordinary 72 30 false = false ∧ consentWindow .premature 72 29 false = false ∧
    consentWindow .emergencyAbdominal 72 29 false = true ∧ consentWindow .premature 72 30 false = true ∧
    consentWindow .ordinary 4320 0 true = false := by decide
end MAEligibility

#print axioms MAEligibility.distantDoctor
#print axioms MAEligibility.resubmit
#print axioms MAEligibility.numberOnApproval
#print axioms MAEligibility.satellite
#print axioms MAEligibility.oralBridge
#print axioms MAEligibility.twoHours
#print axioms MAEligibility.combination
#print axioms MAEligibility.location
#print axioms MAEligibility.reassess
#print axioms MAEligibility.incidentClocks
#print axioms MAEligibility.diagnosticExtra
#print axioms MAEligibility.onlyOne
#print axioms MAEligibility.fbcDenial
#print axioms MAEligibility.independentRoutes
#print axioms MAEligibility.housingSupport
#print axioms MAEligibility.phoneConsultation
#print axioms MAEligibility.delayedIntake
#print axioms MAEligibility.categoryAndReport
#print axioms MAEligibility.prematureWindow
