import Std
namespace MAPrograms

inductive Physician where | blocked | deductibleAndFifth | open
  deriving DecidableEq
def physician (partB extra paidElsewhere : Bool) : Physician :=
  if partB then (if extra then .blocked else .deductibleAndFifth)
  else if paidElsewhere then .blocked else .open
-- @ 5369|Part B有补充保险时医师费不予授权，无补充则承担免赔额与标准费率20%余额，非Medicare已由保险支付亦阻却|只分医师服务，open保留其他规则，不含保费
theorem medical :
    physician true true false = .blocked ∧ physician true false false = .deductibleAndFifth ∧
    physician false false true = .blocked := by decide

def gulf (ma period honorable injury purple deathQualified : Bool) (days : Nat) :=
  ma && period && (deathQualified || (honorable && (decide (days ≥ 30) || injury || purple)))
-- @ 5380|指定海湾战争时期实际服役未满30天可因紫心勋章、VA认定或合格殉职豁免时长，但保留本州住所要求|period为1990年8月2日至1991年4月11日内服役，deathQualified含非不名誉条件，不计算奖金
theorem shortService :
    gulf true true true false true false 20 = true ∧ gulf true true true false false false 20 = false ∧
    gulf false true true false true false 20 = false := by decide

def replacement (pop : Nat) (partTime termEnds reappointed : Bool) :=
  decide (12000 < pop) && partTime && termEnds && !reappointed
-- @ 5387|人口超过12000且兼职任期终结才触发加入服务区或任命全职义务，原任续聘例外|未判具体人事事实
theorem incumbent :
    replacement 12000 true true false = false ∧ replacement 12001 true true false = true ∧
    replacement 12001 true true true = false := by decide

def reimbursement4 (allowed : Nat) := 3 * allowed
-- @ 5390|核准退伍军人给付报销75%，净额每增加4美元报销多3美元|四倍金额避免舍入，VS-20B扣减及核准预先处理
theorem municipalIncrease (x : Nat) :
    reimbursement4 (x+4) = reimbursement4 x + 12 := by unfold reimbursement4;omega

def certified (appointed yearly : Bool) (firstMonth examIntervalYears : Nat) :=
  appointed && yearly && decide (firstMonth ≤ 6 ∧ examIntervalYears ≤ 3)
-- @ 5392|新任代理首次六个月训练、以后每日历年训练和三年通过考试各自独立|只核最低时间条件，不替代现任人员过渡条文
theorem ongoingTraining :
    certified true true 6 3 = true ∧ certified true false 5 2 = false ∧ certified true true 7 3 = false := by decide

def outsideRecord (uses localReview notice copy explain : Bool) :=
  !uses || (localReview && notice && copy && explain)
-- @ 5401|EOVS或供应项目采用外州定罪和未决事项时须按州内审查，并通知、给来源副本和解释机会|仅15.03(5)列明程序，不推定必须采用
theorem proceduralRights :
    outsideRecord false false false false false = true ∧ outsideRecord true true true false true = false := by decide

def certificate (issued requested : Nat) := decide (issued + requested ≤ 1000000)
-- @ 5415|EOVS税额证书每年累计上限百万美元，恰满后无正额余量|只核当年总量，不推定部分批准或次年结转；PDF文字层重复
theorem annualLimit (n : Nat) :
    certificate 1000000 n = true ↔ n = 0 := by simp [certificate];omega

def equalityScope (benefitCause dadt listed : Bool) := benefitCause && (dadt || listed)
-- @ 5422|退伍平等复核委员会限于州福利失格源于指定退役或其他列举原因，单有原因不够|listed为已核实列举事由，未判复核结果
theorem causalLink : equalityScope false true false = false ∧ equalityScope true false true = true := by decide

def district (count : Nat) (adjacent : Bool) := decide (count ≥ 2) && adjacent
-- @ 5427|退伍服务区定义要求至少两相邻市镇，数量不能代替毗邻|通常语境，组织法c.115 §§10至15另计
theorem towns : district 2 false = false ∧ district 1 true = false ∧ district 2 true = true := by decide

def retro (days : Nat) (prior recommendation accident illness : Bool) :=
  decide (days ≤ 60) && prior && recommendation && (accident || illness)
-- @ 5431|严重事故或疾病导致需要且有预批与推荐时最多追溯申请前60天|事故或疾病发生于本人或受抚养人，属裁量权限
theorem preapplication :
    retro 60 true true false true = true ∧ retro 61 true true true true = false ∧
    retro 30 true false true false = false := by decide

def shortForm (inactiveMonths : Nat) (nonfinancialChange : Bool) :=
  decide (inactiveMonths ≤ 6) && !nonfinancialChange
-- @ 5437|前申请停用六个月内且仅财务需要改变仍可用VS-21A，其他变化阻却|不含连续领取三年另填VS-1的独立义务
theorem VS21A : shortForm 6 false = true ∧ shortForm 6 true = false ∧ shortForm 7 false = false := by decide

def elder (retired permanentTotal listed inpatient personalNeeds : Bool) :=
  (retired || permanentTotal) && listed && !(inpatient && personalNeeds)
-- @ 5441|REBA对退休或永久完全残障且领取列举给付者，住院并领取个人需求款才触发该项排除|仅申请人与配偶分别判断，不计每案最多两份的金额
theorem reba :
    elder true false true true false = true ∧ elder true false true true true = false := by decide

def exemptProceeds (months : Nat) (oldResidence newResidence purchased : Bool) :=
  decide (months ≤ 6) && oldResidence && newResidence && purchased
-- @ 5443|自住房出售所得六个月内用于另购自住房才满足此项资产豁免|限全部用于购买，按整数月
theorem reinvest :
    exemptProceeds 6 true true true = true ∧ exemptProceeds 6 true false true = false ∧
    exemptProceeds 7 true true true = false := by decide

def employmentPlan (days : Nat) (history reason searchCount : Bool) :=
  (decide (days ≤ 90), history && reason && searchCount)
-- @ 5446|可就业申请人的90日建议提交目标与两年就业史、失业原因和每周求职数等必备字段分开|字段仅节选，逾期不推定拒绝
theorem plan : employmentPlan 91 true true true = (false,true) ∧ employmentPlan 80 true false true = (true,false) := by decide

def notice (denial : Bool) (days : Nat) := if denial then decide (days ≤ 14) else decide (days ≥ 21)
-- @ 5459|拒绝给付最迟申请完成后14日，变更或终止至少生效前21日|分别计算正向与提前日差，另有尽快和更正义务
theorem opposedClocks (days : Nat) : ¬ (notice true days ∧ notice false days) := by simp [notice];omega

def burial (cost days : Nat) (resourcesUsed complete : Bool) :=
  if cost ≤ 3000 && days ≤ 60 && resourcesUsed && complete then some 2000 else none
-- @ 5467|丧葬总费上限3000美元与津贴2000美元不同，代理须死亡后60日内提交VS-9并先用资源|资格和附件预设，输出名义津贴，未算实际差额
theorem allowance :
    burial 3000 60 true true = some 2000 ∧ burial 3001 60 true true = none ∧ burial 2000 61 true true = none := by decide
end MAPrograms

#print axioms MAPrograms.medical
#print axioms MAPrograms.shortService
#print axioms MAPrograms.incumbent
#print axioms MAPrograms.municipalIncrease
#print axioms MAPrograms.ongoingTraining
#print axioms MAPrograms.proceduralRights
#print axioms MAPrograms.annualLimit
#print axioms MAPrograms.causalLink
#print axioms MAPrograms.towns
#print axioms MAPrograms.preapplication
#print axioms MAPrograms.VS21A
#print axioms MAPrograms.reba
#print axioms MAPrograms.reinvest
#print axioms MAPrograms.plan
#print axioms MAPrograms.opposedClocks
#print axioms MAPrograms.allowance
