import Std
namespace MALicensing
def independent (total supervised week1 week2 pairSupervised : Nat) :=
  decide (total ≥ 1500 ∧ supervised ≥ 75 ∧ 10 ≤ week1 ∧ week1 ≤ 30 ∧
    10 ≤ week2 ∧ week2 ≤ 30 ∧ 20*pairSupervised ≥ week1+week2)
-- @ 10347|行为分析独立实习总督导满75小时仍可能未达某双周5%要求|单一路径，抽一双周测试，整小时
theorem fortnight :
    independent 1500 75 20 20 2 ∧ ¬independent 1500 75 20 20 1 ∧ ¬independent 1500 75 9 30 2 := by decide

def courses (semester : Bool) (hours : Nat) (practicum intern : Bool) :=
  practicum && intern && decide (hours ≥ if semester then 60 else 80)
-- @ 10352|60学期学分或80季学分另须含实习，两门槛若按1.33精确转换会差0.2季学分|按原学制分支，不裁定折算舍入
theorem roundedCredit :
    courses true 60 true true ∧ courses false 80 true true ∧ ¬courses false 79 true true ∧
    60*133 < (80*100 : Nat) := by decide

def marriage (clients face individual : Nat) := decide (clients ≥ 300 ∧ face = 100 ∧ individual ≥ 50)
-- @ 10357|婚姻家庭治疗实习300小时直接接触不能替代100小时面对面督导中50个人督导|仅总督导恰100的样本，不判超额
theorem familyHours : marriage 300 100 50 ∧ ¬marriage 350 100 49 := by decide

def rehab (crc licensed eligible degree : Bool) (clinicalYears : Nat) :=
  crc || licensed || eligible || (degree && decide (clinicalYears ≥ 5))
-- @ 10362|康复咨询督导已有CRC可单独进入，学历路径另需五年临床|degree限列举学位
theorem crcAlternative : rehab true false false false 0 ∧ ¬rehab false false false true 4 := by decide

def school (licensed eligible : Bool) (years : Nat) := (licensed || eligible) && decide (years ≥ 5)
-- @ 10363|教育心理督导持照或符合执照资格仍需五学年持证学校心理工作|全职等值年数外给
theorem academic : school false true 5 ∧ ¬school true true 4 := by decide

def sanction (license grounds hearing majority : Bool) := license && grounds && hearing && majority
-- @ 10366|联合心理服务委员会处分持照人须事由、法定听证和多数票，并非有多数即必须处分|多数计算与c.30A及801合规为外部事实
theorem requiredHearing : ¬sanction true true false true ∧ sanction true true true true := by decide

def biennial (recognizedHours : Nat) (training : Bool) := decide (recognizedHours ≥ 30) && training
-- @ 10369|双年续照认可团体30学时不替代家暴性暴力训练|只测续期条件
theorem separateTraining : ¬biennial 40 false ∧ biennial 30 true := by decide

def destroyAfter (lastContact majority : Nat) := max (lastContact+7) (majority+1)
-- @ 10372|未成年客户记录最低保留期限，成年后一年分支严格更迟当且仅当末次接触到成年间隔超过六年|按同一周年坐标，仅下限，不授权销毁
theorem minorRetention (last adult : Nat) :
    last+7 < destroyAfter last adult ↔ last+6 < adult := by unfold destroyAfter;omega

def reinstate (cycles : Nat) (fees credits other : Bool) :=
  if cycles ≤ 1 then some (fees && credits && other) else none
-- @ 10375|失效一周期内恢复需补费、迟延费、现费及教育和其他要求，超过一周期另审|none转第2款，非拒绝
theorem lapse :
    reinstate 1 true true true = some true ∧ reinstate 2 true true true = none ∧
    reinstate 1 false true true = some false := by decide

def entire (yes board : Nat) (hearing violation : Bool) := hearing && violation && decide (2*yes > board)
-- @ 10447|住宅检查员处分须全体多数而非仅出席多数，另有听证及违法认定|未判处分类别
theorem attendance : ¬entire 3 7 true true ∧ entire 4 7 true true := by decide

def coverage (noncompliant interrupted : Bool) (lag : Nat) :=
  (noncompliant, interrupted && decide (lag > 5))
-- @ 10450|LLC或LLP不合规须停业，保险中断另有五工作日通知，不以通知期替代停业|迟延按工作日，未判个人责任
theorem insurance : coverage true true 5 = (true,false) ∧ coverage false true 6 = (false,true) := by decide

def centralAC (ducts pipes plug : Bool) (rooms : Nat) := (ducts || pipes) && !plug && decide (rooms > 1)
-- @ 10452|中央空调定义要求规定管道服务多室且不接普通插座|管道类型及插座事实外给
theorem cooling : centralAC true false false 2 ∧ ¬centralAC false true false 1 ∧ ¬centralAC true true true 3 := by decide

def inspections (paid approvedMocks : Nat) := decide (25 ≤ paid + min approvedMocks 10)
-- @ 10453|准住宅检查员25次中模拟至多抵10次，付费实检少于15次必不足|仅符合直接监督及核准提供方的次数
theorem realMinimum (n : Nat) : (∃ m, inspections n m = true) ↔ 15 ≤ n := by
  simp only [inspections,decide_eq_true_eq]
  constructor
  · rintro ⟨m,h⟩;omega
  · intro h;exact ⟨10,by omega⟩

def appeal (days : Nat) (letter requested permission : Bool) :=
  (decide (days ≤ 21) && letter, requested && permission)
-- @ 10464|培训学时争议收件21日内书面申诉不自动取得申诉期间执业许可|执业另需请求及委员会准许
theorem pending : appeal 21 true true false = (true,false) ∧ appeal 21 true true true = (true,true) := by decide

def inspectorCE (months total rules ethics : Nat) :=
  decide (months ≤ 24 ∧ 2*total ≥ months ∧ rules ≥ 4 ∧ ethics ≥ 1)
-- @ 10469|周期内发证按每两月一小时，若同时执行规则四小时与伦理一小时则短周期比例本身不够|整偶数月，保留短周期专项是否调整
theorem proration : inspectorCE 24 12 4 1 ∧ ¬inspectorCE 6 3 3 0 ∧ inspectorCE 6 5 4 1 := by decide

def energyDocument (single multi condo : Bool) (units : Nat) :=
  single || ((multi || condo) && decide (units < 5))
-- @ 10481|购房客户能源审计文件门槛，公寓依所在建筑总户数，五户不在该分支|应于交割时或之前提供，只判列举房型
theorem buildingCount : energyDocument false false true 4 ∧ ¬energyDocument false false true 5 := by decide

def responseDay (sent current : Nat) := decide (sent ≤ current ∧ current < sent+10)
-- @ 10484|委员会寄往登记地址当日起算10日，收件延迟不重启时钟|以发送日为第1日，未处理休假日顺延
theorem dispatch :
    responseDay 10 19 ∧ ¬responseDay 10 20 ∧ responseDay 12 20 := by decide

def inspectionKeep (own supervised : Bool) (years : Nat) :=
  (own || supervised) && decide (years < 3)
-- @ 10485|检查员本人和督导完成的报告均从书面完成日起保留至少三年|仅判断最低期限尚未届满
theorem supervisedWork : inspectionKeep false true 2 ∧ ¬inspectionKeep true true 3 := by decide

def inquiry (lag : Nat) (officer head union prosecutor : Bool) :=
  decide (lag ≤ 30) && officer && head && union && prosecutor
-- @ 14903|POST初查通知从表决起30日，通知涉事人员与两位负责人不能遗漏有管辖权的检察官|假定存在工会及所列收件人
theorem fourRecipients : inquiry 30 true true true true ∧ ¬inquiry 15 true true true false := by decide

def extend (before good commissioners : Bool) (days : Nat) :=
  before && good && (decide (days ≤ 30) || commissioners)
-- @ 14916|附条件SRO认证延期须初定期限前请求及正当理由，超30自然日另需委员批准|裁量权限，不表示必准
theorem longer : extend true true true 31 ∧ ¬extend true true false 31 ∧ ¬extend false true true 30 := by decide

def agenda (complete placed prompt : Bool) (lead : Nat) :=
  complete && placed && (!prompt || decide (lead < 2))
-- @ 14926|完成步骤且列入公开议程时通知请愿人既须合理及时又须至少提前两工作日|只测11.04(1)违反，未完成步骤仍可酌处
theorem scheduled : agenda true true true 1 ∧ agenda true true false 3 ∧ ¬agenda true true true 2 := by decide

def auditNotice (lead : Nat) (emailHead parameters : Bool) := emailHead && parameters && decide (lead ≥ 21)
-- @ 14940|执法机构审计预告应至少提前21天电邮负责人且须附范围参数|其他送达及结案报告另核
theorem auditDetails : auditNotice 21 true true ∧ ¬auditNotice 22 true false := by decide

def listing (web mailed contact : Bool) := web || (mailed && contact)
-- @ 14947|POST会议通知名册可由网站表单或附联络信息邮请，单寄不够|仅列名途径，地址更新另核
theorem registerNotice : listing true false false ∧ ¬listing false true false := by decide

def duty (force death serious : Bool) := force && (death || serious)
-- @ 14957|使用武力致重伤即触发主管立即通知机构首长或受托人，无需死亡|因果外给，不涉及行为方法
theorem reportTrigger : duty true false true ∧ ¬duty true false false := by decide

def writtenResponse (days : Nat) (good : Bool) (allowed : Nat) (copied : Bool) :=
  copied && (decide (days ≤ 14) || (good && decide (days ≤ allowed)))
-- @ 14963|人员答复自报告提交起14自然日，正当理由获准延长仍须同时抄送雇用机关|allowed为已核准总日限
theorem simultaneous : writtenResponse 20 true 20 true ∧ ¬writtenResponse 14 false 0 false := by decide

def withhold (former moreThanThree decertified : Bool) := former && moreThanThree && !decertified
-- @ 14975|已离任且距末次认证逾三年但未撤证者适用一般公众库限制，撤证者不由本项排除|8.06(4)第13项，特定访问及其他限制另核
theorem publicAccess : withhold true true false ∧ ¬withhold true true true := by decide

def references (forms : List Bool) := forms.length == 3 && forms.any id
-- @ 14983|三份职业推荐表至少一名为认证执法人员，三名均非则不足|只核恰好三人样本，表格及人格适格内容预设
theorem officerReference : references [false,true,false] ∧ ¬references [false,false,false] := by decide

end MALicensing
#print axioms MALicensing.fortnight
#print axioms MALicensing.roundedCredit
#print axioms MALicensing.familyHours
#print axioms MALicensing.crcAlternative
#print axioms MALicensing.academic
#print axioms MALicensing.requiredHearing
#print axioms MALicensing.separateTraining
#print axioms MALicensing.minorRetention
#print axioms MALicensing.lapse
#print axioms MALicensing.attendance
#print axioms MALicensing.insurance
#print axioms MALicensing.cooling
#print axioms MALicensing.realMinimum
#print axioms MALicensing.pending
#print axioms MALicensing.proration
#print axioms MALicensing.buildingCount
#print axioms MALicensing.dispatch
#print axioms MALicensing.supervisedWork
#print axioms MALicensing.fourRecipients
#print axioms MALicensing.longer
#print axioms MALicensing.scheduled
#print axioms MALicensing.auditDetails
#print axioms MALicensing.registerNotice
#print axioms MALicensing.reportTrigger
#print axioms MALicensing.simultaneous
#print axioms MALicensing.publicAccess
#print axioms MALicensing.officerReference
