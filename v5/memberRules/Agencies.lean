import Std
namespace MAEligibility

def release (signed riskWritten allTimes : Bool) := signed && (riskWritten || allTimes)
-- @ 21|司法社区服务及工作释放计划须签署披露，另须书面风险结论或全程实体监督|签署仅指合法范围披露，riskWritten表示认定无不可接受风险
theorem supervisedRelease :
    release true false true = true ∧ release false true true = false ∧ release true false false = false := by decide

def interagency (request statute program consistent : Bool) := (request || statute) && program && consistent
-- @ 36|机构间客户资料使用或披露须与项目管理直接相关且不违反州或联邦法，仅有请求不足|条件限16.05的职责，未判其他保密例外
theorem information :
    interagency true false true false = false ∧ interagency false true true true = true := by decide

def safetyTraining (firstMonth maxGap : Nat) (written : Bool) :=
  decide (firstMonth ≤ 3 ∧ maxGap ≤ 24) && written
-- @ 43|新入职人类服务人员头三月培训与员工每两年复训并要求书面记录|输入完整月份及最大复训间隔
theorem violencePrevention :
    safetyTraining 4 20 true = false ∧ safetyTraining 3 24 true = true ∧ safetyTraining 2 23 false = false := by decide

def residentDenom100 (residentDays capacity days : Nat) := max (100 * residentDays) (87 * capacity * days)
-- @ 67|居民护理机构基年可变成本日额分母以实际居住日与平均许可床日87%较大者为准|分母乘100避免舍入，平均床位取整数，只测分母
theorem occupancyFloor (n cap days : Nat) (h : 100*n < 87*cap*days) :
    residentDenom100 n cap days > 100*n := by unfold residentDenom100; omega

def adjustment (nursing capital : Bool) :=
  if nursing then 5480+683 else if capital then 5420 else 6310
-- @ 75|2025年10月起2023基年护理标准调整5.48%加0.683%，与运营及资本不同|每十万单位，三类互斥，不作紧急新版本推断
theorem facilityRates :
    adjustment true false = 6163 ∧ adjustment false false > adjustment true false ∧
    adjustment false true < adjustment true false := by decide

def periodic (hospital soldiers congregate designated regular risk : Bool) :=
  (hospital || soldiers || congregate || designated) && regular && risk
-- @ 92|机构员工检测文本中，指定其他场所可与州医院同样覆盖定期到场且有暴露可能的志愿人员|只测21.04(1)(2)(a)历史文本，未核行政终止
theorem volunteers :
    periodic false false false true true true = true ∧ periodic false false false false true true = false := by decide

def testingData (requested received : Bool) := (requested,received,false)
-- @ 98|应EOHHS要求检测商必须交结果，EOHHS转告本机构是许可而非本条义务|历史条文权限分层，收到后另受保密限制
theorem vendorDuty : testingData true true = (true,true,false) ∧ testingData true false = (true,false,false) := by decide

def vaccination (contracted breach mitigationBreach : Bool) :=
  let violation := breach || mitigationBreach
  (!contracted && violation,contracted && violation)
-- @ 105|违反适用证明义务或减缓要求，机构员工面临纪律处分，承包人员不得在站点工作|历史文本，输入已排除适用例外，不预断实际解雇
theorem personnel :
    vaccination true false true = (false,true) ∧ vaccination false true false = (true,false) := by decide

def referral (age : Nat) (parent court district : Bool) := decide (age ≥ 16) || parent || court || district
-- @ 112|IRT本人自荐须16岁，家长、州少年法院及学区路径不受此年龄限制|仅四类转介来源，不保证个案受理
theorem referralOptions : referral 15 false false false = false ∧ referral 15 true false false = true ∧
    referral 16 false false false = true := by decide

def credit10 (first : Bool) (wages : Nat) := min (if first then 50000 else 20000) (3*wages)
-- @ 123|已合格残障雇佣抵免首年5000后续2000美元封顶，同按工资30%，低工资结果相同|十倍美元，资质和连续12月条件预设
theorem disabilityCredit (w : Nat) :
    credit10 true w = credit10 false w ↔ 3*w ≤ 20000 := by simp [credit10];omega

def withdrawal (emergency : Bool) (calendarDays : Nat) :=
  if emergency then none else some (decide (calendarDays ≥ 15))
-- @ 138|州长期照护监察员撤销指定普通路径书面通知至少提前15日，紧急情形另行评估|仅生效日期，none转30.08(2)
theorem emergencyDate :
    withdrawal false 14 = some false ∧ withdrawal false 15 = some true ∧ withdrawal true 10 = none := by decide

def repayment (breach elected : Bool) (shortRateBasisPoints : Nat) :=
  if breach && elected then some (shortRateBasisPoints + 100,12) else none
-- @ 186|贷款偿还援助违约可裁量追偿，过付单利联邦短期率加一百分点，违约一年内偿还|年率基点和月数，未算继续计息金额
theorem loanBreach :
    repayment true false 365 = none ∧ repayment true true 365 = some (465,12) := by decide

def proceduresTwice (major minor : Nat) (major51 minor51 : Bool) :=
  if !major51 && minor51 then some (2*major+minor) else none
-- @ 200|同次两项操作主项无修饰码，次项加51按半额，交换修饰码不合|只测本修饰码与表价合计两倍，其他限制外给
theorem modifier :
    proceduresTwice 100 80 false true = some 280 ∧ proceduresTwice 100 80 true false = none := by decide

def pcc (qualified enrolled : Bool) (dollars : Nat) :=
  if qualified && enrolled then dollars+10 else dollars
-- @ 361|PCC Plan列明初级和预防访视增强费须当天登记该PCC，符合则加10美元|只算增强分量，不承诺底价支付
theorem dayEnrollment (fee : Nat) :
    pcc true true fee = pcc true false fee + 10 := by simp [pcc]

inductive Route where | technology | navigation | transition
def referralRates : Route → List Nat
  | .technology => [322,423]
  | .navigation => [423]
  | .transition => []
-- @ 371|MFP辅助技术交叉引用322和423，社区导航仅423，过渡援助IC无固定转表|只测来源路由，辅助技术423限列明I及J级，空表表示个案
theorem mfp :
    referralRates .navigation = [423] ∧ (referralRates .technology).contains 322 ∧ referralRates .transition = [] := by decide

def deductible5 (patient : Nat) (others : List Nat) (premium lowest twicePoverty : Nat) :=
  if 150 < patient && patient ≤ 300 && others.all (· > 150)
  then max (5*premium) (2*(lowest-twicePoverty)) else 0
-- @ 562|HSN部分低收入患者PBFG任一成员150%即免全组，否则适用调整保费及差额40%较高者|金额放大五倍，整数FPL百分比，限所选年度语料
theorem familyExemption (premium lowest fpl : Nat) :
    deductible5 300 [150] premium lowest fpl = 0 ∧ deductible5 300 [151] 100 600 200 = 800 := by
  exact ⟨rfl,by decide⟩

def dsh (acute : Bool) (payerPct : Nat) := acute && decide (63 ≤ payerPct)
-- @ 568|公众付款占比63%为DSH含端点门槛，还须急性医院|只测614.02定义，比例外给
theorem hospitalShare : dsh true 63 = true ∧ dsh false 90 = false ∧ dsh true 62 = false := by decide

def trust (acute license : Bool) (srp median : Nat) := acute && license && decide (5*srp < 6*median)
-- @ 577|社区医院信托基金许可急性医院SRP须严格低于中位数120%|限资格，未推断审计承诺及实际拨款
theorem strictMedian (n : Nat) : trust true true (6*n) (5*n) = false := by simp [trust];omega

def highDrug (covered : Bool) (annual aggregate : Nat) :=
  covered && decide (annual > 25000 ∨ aggregate > 10000000)
-- @ 582|高价药按折扣后预计每使用者年额超25000或总额超千万美元，双等号不够|仅801.02定义，未推断后续谈判
theorem postRebate :
    highDrug true 25000 10000000 = false ∧ highDrug true 25001 0 = true ∧
    highDrug true 20000 10000001 = true := by decide
end MAEligibility

#print axioms MAEligibility.supervisedRelease
#print axioms MAEligibility.information
#print axioms MAEligibility.violencePrevention
#print axioms MAEligibility.occupancyFloor
#print axioms MAEligibility.facilityRates
#print axioms MAEligibility.volunteers
#print axioms MAEligibility.vendorDuty
#print axioms MAEligibility.personnel
#print axioms MAEligibility.referralOptions
#print axioms MAEligibility.disabilityCredit
#print axioms MAEligibility.emergencyDate
#print axioms MAEligibility.loanBreach
#print axioms MAEligibility.modifier
#print axioms MAEligibility.dayEnrollment
#print axioms MAEligibility.mfp
#print axioms MAEligibility.familyExemption
#print axioms MAEligibility.hospitalShare
#print axioms MAEligibility.strictMedian
#print axioms MAEligibility.postRebate
