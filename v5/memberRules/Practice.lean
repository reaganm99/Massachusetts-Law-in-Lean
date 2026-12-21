import Std
namespace MAEligibility

inductive Purpose where | other | substance | renal
def standing (p : Purpose) (necessary inPlan : Bool) (days : Nat) :=
  let maxDays := match p with | .other => 180 | .substance => 30 | .renal => 365
  necessary && inPlan && decide (days ≤ maxDays)
-- @ 6570|独立检验室重复检测须必要并纳入治疗计划，成瘾30日、普通180日和ESRD365日上限相互分离|限目的单一的长期医嘱，不含下单书面要求
theorem standingDuration (days : Nat) :
    (standing .renal true true days && !standing .other true true days) = true ↔
      180 < days ∧ days ≤ 365 := by simp [standing,and_comm]

def visionBlock (age lastMonths : Nat) (doctorReferral chartException : Bool) :=
  !doctorReferral && !chartException && decide (lastMonths < if age < 21 then 12 else 24)
-- @ 6588|15个月前已检查，20岁与21岁给付阻却不同，医师转诊或病历记载列举情形排除阻却|限所列眼科综合检查和视力分析，未决等月截止日
theorem optometry :
    visionBlock 20 15 false false = false ∧ visionBlock 21 15 false false = true ∧
    visionBlock 21 15 false true = false ∧ visionBlock 21 15 true false = false := by decide

def border (miles : Nat) (allCertified stateMedicaid conditions nearMember numbered : Bool)
    (changeAge : Option Nat) :=
  decide (miles ≤ 50) && allCertified && stateMedicaid && conditions && nearMember && numbered &&
    (changeAge.all (· ≤ 14))
-- @ 6600|邻州居家护理机构50英里内路径须覆盖分支认证、当地Medicaid与服务前编号，变更书面报告第15日越界|仅403.406(A)，变更至书面通知日差外给，距离以整英里给定
theorem homeAgency :
    border 50 true true true true true (some 14) = true ∧
    border 50 true true true true true (some 15) = false ∧
    border 50 false true true true true none = false := by decide

def chc (hours : Nat) (maxAccess : Bool) (board : List (Bool × Bool)) :=
  decide (20 ≤ hours) && maxAccess && board.any (fun p => p.1 && !p.2)
-- @ 6639|社区卫生中心每周20小时不能替代董事会有经常使用者且该人非机构或持证方雇员|regular开放与便利性给定，董事会含顾问委员会
theorem boardWitness :
    chc 20 true [(true,true),(false,false)] = false ∧ chc 20 true [(true,false)] = true := by decide

def refills (count supply : Nat) (withinYear asked noSpecialLimit compliantD : Bool) :=
  withinYear && asked && noSpecialLimit && (decide (count ≤ 11) || (decide (supply < 30) && compliantD))
-- @ 6689|12个月内第12次续配可走不足30日且符合D项的路径，但每次须明确请求且不能过原方一年|只测无额外限制的续配，全部例外续配均按给定供量
theorem refillRequest :
    refills 12 29 true true true true = true ∧ refills 12 30 true true true true = false ∧
    refills 1 10 true false true true = false ∧ refills 1 10 false true true true = false := by decide

def transit (suitable regular : Bool) (wait transfers origin dest : Nat) :=
  suitable && regular && decide (wait ≤ 60 ∧ transfers ≤ 2 ∧ origin ≤ 75 ∧ dest ≤ 75)
-- @ 6709|适合且有固定班次，等候一小时两次换乘仍合理，两端须分别符合0.75英里距离|百分之一英里，判定明示可用条件，不反推其他出行获偿
theorem bothStops :
    transit true true 60 2 75 75 = true ∧ transit true true 60 2 74 76 = false := by decide

def dme (hours : Nat) (staff accessible accredited enrolled subcontract stock : Bool) :=
  decide (30 ≤ hours) && staff && accessible && (!(accredited && enrolled) || subcontract || stock)
-- @ 6752|耐用设备设施30小时和在岗可及之外，认证且登记产品由分包商提供可免该库存条件|单产品，仅409.404的营业与库存子条件
theorem stock :
    dme 30 true true true true true false = true ∧ dme 30 true true true true false false = false := by decide

def outpatientPA (ot pt speech : Nat) := decide (ot > 20 ∨ pt > 20 ∨ speech > 35)
-- @ 6777|医院门诊同一成员十二个月含团体治疗，OT和PT分别20次不合并，言语治疗第36次触发授权|只测410.408(E)列明路径
theorem hospitalTherapy (ot pt : Nat) (h : ot ≤ 20) (k : pt ≤ 20) :
    outpatientPA ot pt 35 = false ∧ outpatientPA ot pt 36 = true := by
  simp [outpatientPA];omega

def multiple (justified necessary insufficient recorded : Bool) :=
  justified && necessary && insufficient && recorded
-- @ 6833|同周心理治疗多模式要求单法必要且不足并记录，单法不足本身不够|仅多模式条件，不推翻同日复诊限制
theorem multipleModes (j r : Bool) :
    multiple j false true r = false ∧ multiple true true true true = true := by simp [multiple]

def dialysis (eligible necessary code clinic : Bool) :=
  (eligible && necessary, code, clinic)
-- @ 6838|有必要的肾透析承保不自动满足诊所药品代码门槛及家庭透析培训到诊所现场门槛|后两项为各自必要条件，代码据手册第6分章提供
theorem homeTraining :
    dialysis true true false false = (true,false,false) ∧ dialysis true true true false = (true,true,false) := by decide

def groupDefined (n : Nat) := decide (1 < n ∧ n < 7)
def groupPay (n : Nat) := decide (2 < n ∧ n < 7)
-- @ 6840 6847|言语听力中心团体治疗定义人数与可支付人数的差集恰为2人|只比较人数，治疗技术及其他限制另核
theorem twoPatientGap (n : Nat) :
    (groupDefined n && !groupPay n) = true ↔ n = 2 := by simp [groupDefined,groupPay];omega

def nurseExperience (direct csn acute : Nat) (sameHouse consent submitted : Bool) :=
  decide (3 ≤ direct ∨ 2 ≤ csn ∨ 1 ≤ acute) || (sameHouse && consent && submitted)
-- @ 6855|独立护士注册时三种经历可择一，缺经历者限同户已识别对象书面同意并提交文件|只算首次对象，后续另取同意，原文413414.404疑排版错
theorem identifiedNurse :
    nurseExperience 2 1 0 true true true = true ∧ nurseExperience 2 1 0 true false true = false ∧
    nurseExperience 0 0 1 false false false = true := by decide

def hospitalConsent (ageAtConsent : Nat) (informed recorded incompetent institutional : Bool) :=
  decide (ageAtConsent ≥ 18) && informed && recorded && !incompetent && !institutional
-- @ 6880|住院绝育给付按同意时年龄判断，年满18且有记录仍受机构收容排除|仅415.409(A)主体，法定概念及同意时序另核
theorem hospitalConsentAge :
    hospitalConsent 17 true true false false = false ∧ hospitalConsent 18 true true false true = false ∧
    hospitalConsent 18 true true false false = true := by decide

def dayTreatment (ma licensed : Bool) (days : List Nat) :=
  ma && licensed && decide (5 ≤ days.length) && days.all (fun h => decide (6 ≤ h ∧ h < 24))
-- @ 6898|州内精神科日间治疗至少五日且各日六小时以上不足24，周总时数不能替代逐日条件|每项不同营业日，整数小时，许可给定
theorem dailyCheck :
    dayTreatment true true [6,6,6,6,6] = true ∧ dayTreatment true true [5,7,6,6,6] = false ∧
    dayTreatment true true [6,6,6,6,24] = false := by decide

def pregnancyProgram (startedInPregnancy : Bool) (length endMonth lastPostpartumMonth : Nat) :=
  startedInPregnancy && decide (length ≤ 10 ∧ endMonth ≤ lastPostpartumMonth)
-- @ 6919|孕期特殊成瘾治疗计划连续十月上限不被产后十二月所在月末的资格截止延长|起始需临床确认，输入连续月数及同轴终止月，不裁断其他项目
theorem notTwelve :
    pregnancyProgram true 11 11 12 = false ∧ pregnancyProgram true 10 10 12 = true := by decide

def dentalTraining (oralSurgery : Bool) (years : Nat) (programQualified : Bool) :=
  programQualified && decide ((if oralSurgery then 4 else 2) ≤ years)
-- @ 6956|口腔外科和正畸的培训年限差异在两年至不足四年|只比较年限，合格CODA项目类别、考资及CAGS分别给定
theorem trainingGap (y : Nat) :
    (dentalTraining false y true && !dentalTraining true y true) = true ↔ 2 ≤ y ∧ y < 4 := by simp [dentalTraining]

def fasc (idNumber clinic medicare national : Bool) (dedicated : Nat) :=
  idNumber && clinic && medicare && national && decide (2 ≤ dedicated)
-- @ 7044|州内独立手术中心须有两间专用手术室，Medicare参与不能代替全国性认证|仅州内分支，州许可和编号独立输入
theorem dedicatedRooms :
    fasc true true true true 1 = false ∧ fasc true true true false 2 = false ∧
    fasc true true true true 2 = true := by decide

def podiatry (hospital pairedSameDatePlace : Bool) (visits : Nat) :=
  !pairedSameDatePlace && decide (visits ≤ if hospital then 2 else 1)
-- @ 7066|足科30天医院可两次而家中或长期照护仅一次，同日同地治疗手术与访视不可双计|同一成员同场所院外访视，paired指请求同时支付
theorem visitAndTreatment :
    podiatry true false 2 = true ∧ podiatry false false 2 = false ∧ podiatry true true 1 = false := by decide

def screeningDue (age : Nat) (admission conversion : Bool) := decide (age < 21) && (admission || conversion)
-- @ 7080|未满21岁住院精神科中途转MassHealth也是筛查团队事先筛查触发事件|只测425.406(A)，21岁以上另有条件
theorem conversionScreen :
    screeningDue 20 false true = true ∧ screeningDue 21 false true = false := by decide

def aidRecord (signed credentials : Bool) (elapsedMonths : Nat) :=
  signed && credentials && decide (elapsedMonths ≤ 6)
-- @ 7106|助听器配发前评估限六个月且须签署和列明资格|只测整月差、签名及可辨认姓名资历
theorem evaluationAge :
    aidRecord true true 6 = true ∧ aidRecord true true 7 = false ∧ aidRecord true false 5 = false := by decide

inductive Review where | deny | undetermined
  deriving DecidableEq
def oxygen (lag : Nat) := if lag > 90 then Review.deny else .undetermined
-- @ 7120|氧疗设备授权超过90日须拒，按期不等于准许|日期差按请求服务交付日计算，边界按含当日数值
theorem authorizationOutcome :
    oxygen 91 = .deny ∧ oxygen 90 = .undetermined := by decide

def bundled (normalWear fitting adjustment changed : Bool) (days : Nat) :=
  (normalWear && decide (days ≤ 90)) || (adjustment && (fitting || decide (days ≤ 90)) && !changed)
-- @ 7153|假肢90日内正常磨损维修不另付，因功能改变所必需的调整不套普通调整打包条件|只测两类条目，不据排除打包推定另付
theorem prosthesis :
    bundled true false false false 90 = true ∧ bundled false false true true 10 = false ∧
    bundled false false true false 10 = true := by decide

def urgentClinic (psychosocial : Bool) (urgentHours otherDays : Nat) :=
  psychosocial && decide (urgentHours ≤ 72 ∧ otherDays ≤ 14)
-- @ 7160|申请行为健康紧急服务指定时，紧急药物及MAT评估72小时和其他治疗14日可及性须分开承诺|只测所列预约条款，小时从初诊评估起算
theorem urgentAvailability :
    urgentClinic true 73 13 = false ∧ urgentClinic true 72 14 = true ∧ urgentClinic false 71 13 = false := by decide

def diagnosticRecord (years : Nat) (legible available referringSignature writtenOrder : Bool) :=
  decide (6 ≤ years) && legible && available && referringSignature && writtenOrder
-- @ 7197|IDTF保存六年不能代替转诊签名及书面检测指令|记录最小内容只取部分字段
theorem recordContent :
    diagnosticRecord 7 true true true false = false ∧ diagnosticRecord 6 true true true true = true := by decide

def cotreatment (providers members units : Nat) := decide (providers = 2 ∧ members = 1 ∧ units ≤ 4)
-- @ 7199|两位治疗人员合作一位会员每疗程最多四单位，不能按提供者倍增|按同一疗程理解session，限共同治疗
theorem unitsShared :
    cotreatment 2 1 4 = true ∧ cotreatment 2 1 8 = false ∧ cotreatment 2 2 4 = false := by decide
end MAEligibility

#print axioms MAEligibility.standingDuration
#print axioms MAEligibility.optometry
#print axioms MAEligibility.homeAgency
#print axioms MAEligibility.boardWitness
#print axioms MAEligibility.refillRequest
#print axioms MAEligibility.bothStops
#print axioms MAEligibility.stock
#print axioms MAEligibility.hospitalTherapy
#print axioms MAEligibility.multipleModes
#print axioms MAEligibility.homeTraining
#print axioms MAEligibility.twoPatientGap
#print axioms MAEligibility.identifiedNurse
#print axioms MAEligibility.hospitalConsentAge
#print axioms MAEligibility.dailyCheck
#print axioms MAEligibility.notTwelve
#print axioms MAEligibility.trainingGap
#print axioms MAEligibility.dedicatedRooms
#print axioms MAEligibility.visitAndTreatment
#print axioms MAEligibility.conversionScreen
#print axioms MAEligibility.evaluationAge
#print axioms MAEligibility.authorizationOutcome
#print axioms MAEligibility.prosthesis
#print axioms MAEligibility.urgentAvailability
#print axioms MAEligibility.recordContent
#print axioms MAEligibility.unitsShared
