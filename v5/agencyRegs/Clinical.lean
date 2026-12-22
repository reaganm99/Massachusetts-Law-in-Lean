import Std
namespace MALicensing
def contact (longest : Nat) := decide (50 ≤ longest)
-- @ 9758|护理教育一学时要求连续50分钟，两个不连续25分钟片段不足|输入有组织学习最长连续分钟，仅测单学时
theorem uninterrupted : contact 50 ∧ ¬contact (max 25 25) := by decide

def delegation (initial periodic onFile communicated : Bool) :=
  initial && periodic && onFile && communicated
-- @ 9764|未持证者相关能力须初始及定期确认并归档，指定护士仍须告知委派护士|仅本段能力与告知条件，原文层有重印
theorem competency :
    delegation true true true true ∧ ¬delegation true true true false := by decide

def supervision (registration supervised independent : Nat) :=
  decide (registration ≥ 1 ∧ ((supervised ≥ 2 ∧ independent ≥ 1) ∨ independent ≥ 3))
-- @ 9771|监督资格所列经历组合，两年受监督加一年独立或三年独立，另需登记满年|完整年，执照与专业匹配另核
theorem authority :
    supervision 1 2 1 ∧ supervision 1 0 3 ∧ ¬supervision 1 1 2 ∧ ¬supervision 0 2 2 := by decide

def ce (activeWithin90 : Bool) (hours : Nat) := activeWithin90 || decide (hours ≥ 15)
-- @ 9775 9800|通常续期前两年需15小时，续期截止前90日内现役者该周期豁免|仅注册或实用护士，其他例外另核
theorem nursingRenewal (n : Nat) :
    (ce true n && !ce false n) = true ↔ n < 15 := by simp [ce]

def externalProgram (leadMonths : Nat) (complete accredited faculty usesPreceptor qualified : Bool) :=
  decide (leadMonths ≥ 6) && complete && accredited && faculty && (!usesPreceptor || qualified)
-- @ 9781|外州护理教育在州内教学须提前六个月完整申请，带教者条件仅适用时要求|仅节选申请条件，不视为已获批准
theorem clinicalLearning :
    externalProgram 6 true true true false false ∧ ¬externalProgram 6 true true true true false ∧
    ¬externalProgram 5 true true true true true := by decide

def complaint (days : Nat) (exemptionClaimed legalStatement signed : Bool) :=
  if exemptionClaimed then legalStatement else signed && decide (days ≤ 21)
-- @ 9791|护士被要求书面回应通常收件21日内签署，主张法定豁免另须书面陈述依据|豁免分支只判断主张手续，未裁决豁免成立
theorem signedReply :
    complaint 21 false false true ∧ ¬complaint 22 false false true ∧ ¬complaint 1 true false true := by decide

def change (days : Nat) (written surrender suspension revoked : Bool) :=
  (written && decide (days ≤ 30),surrender || suspension || revoked)
-- @ 9808|APRN登记受影响须30日内书面通知，交回、停用或撤销另触发立即停止处方业务|限登记变动，第二分量仅测列举停业触发
theorem immediateEffect :
    change 30 true false true false = (true,true) ∧ change 31 true false false false = (false,false) := by decide

def service (daysSinceRelease : Nat) (activeBeforeRenewal : Bool) :=
  (decide (daysSinceRelease ≤ 90), activeBeforeRenewal)
-- @ 9800|退役后90日执照效期与续期前90日内现役的继续教育豁免是两种时钟|仅军役继续有效路径，第二量为截止前90日内实际现役
theorem militaryClocks : service 89 false = (true,false) ∧ service 100 true = (false,true) := by decide

def summary (documented immediate serious action : Bool) (lag : Nat) :=
  (documented && (immediate || serious),action && decide (lag > 7))
-- @ 9857|有文证且属立即或严重威胁可采取药师简易措施，采取后必要性听证超过七日不合|只测试权限和已采取措施后听证迟延，不判实体
theorem interimAction :
    summary true false true true 8 = (true,true) ∧ summary false true true false 10 = (false,false) := by decide

def automatic (ceased renamed moved sold : Bool) := ceased || renamed || moved || sold
-- @ 9866|药房等登记主体改名、迁址、出售、消灭均可独立使受控物质登记终止|仅11.08(1)，后续款反引11.09(1)不自行修正
theorem invalidation : automatic false false true false ∧ automatic false false false true ∧
    ¬automatic false false false false := by decide

def deemed (elapsed : Nat) (decided applicantDelay : Bool) :=
  decide (150 < elapsed) && !decided && !applicantDelay
-- @ 9874|首次核药房许可150日无决定推定批准，申请人导致迟延除外|以届满后整日为判定点，不涉及技术业务
theorem permitDelay : deemed 151 false false ∧ ¬deemed 151 false true ∧ ¬deemed 150 false false := by decide

def waive (bar interest impractical undue safeguards : Bool) :=
  !bar && interest && impractical && undue && safeguards
-- @ 9878|药业规则豁免须无法律禁止、强公共利益、不可行且负担过重并有足够保障|仅裁量前提，不推出应当豁免
theorem discretion :
    waive false true true true true ∧ ¬waive true true true true true ∧ ¬waive false true false true true := by decide

def qre (hours : Nat) (description identifiers : Bool) :=
  decide (hours ≤ 24) && description && identifiers
-- @ 9880|药师发现或获知QRE后24小时内初记，仍需事件叙述及记录分析人员信息|记录字段节选，时间从发现或告知起
theorem initialRecord : qre 24 true true ∧ ¬qre 25 true true ∧ ¬qre 23 true false := by decide

def collaborative (insurance years date : Nat) (covered degree equivalent : Bool) :=
  decide (insurance ≥ 1000000) && covered &&
   (decide (years ≥ 5) || (degree && decide (date ≤ 20170630)) || equivalent)
-- @ 9883|协作执业PharmD旧协议可替代五年经验但不替代每次百万美元专项责任保险|日期YYYYMMDD，等效资历由委员会核定，其他门槛另核
theorem grandfather :
    collaborative 1000000 1 20170630 true true false ∧ ¬collaborative 1000000 1 20170701 true true false ∧
    ¬collaborative 999999 5 20170630 true true true := by decide

def pharmacyHour (minutes : Nat) (approved satisfactory equivalent : Bool) :=
  approved && satisfactory && (decide (50 ≤ minutes) || equivalent)
-- @ 9887|药学继续教育获认可及合格参与时，委员会认定等值可替代50分钟|不推出其他职业也承认等值
theorem equivalentTime :
    pharmacyHour 45 true true true ∧ ¬pharmacyHour 45 true true false ∧ ¬pharmacyHour 50 false true false := by decide

def profile (address phone email : Bool) (elapsed : Nat) := (address || phone || email) && decide (elapsed > 14)
-- @ 9890|持照人仅电子邮件变更也须14自然日内更新在线资料|仅未更新至今的逾期标记，改名手续另核
theorem onlineUpdate : profile false false true 15 ∧ ¬profile true true true 14 := by decide

def outsourcing (inState : Bool) (prior after : Nat) :=
  if inState then some (decide (prior ≥ 60),decide (after ≤ 60)) else none
-- @ 9902|本州外包设施所有权转移旧方提前至少60日通知，新方转移后60日内申请|两段日差独立，仅21.08
theorem oppositeClocks :
    outsourcing true 59 59 = some (false,true) ∧ outsourcing true 61 61 = some (true,false) ∧
    outsourcing false 60 60 = none := by decide

def reciprocity (mpje : Nat) (nabp intern requested appear : Bool) :=
  decide (75 ≤ mpje) && nabp && intern && (!requested || appear)
-- @ 9908|互认申请MPJE至少75%，被要求时必须本人出席|假定外州资质与信誉合格，仅证明文件分支
theorem appearance : reciprocity 75 true true false false ∧ ¬reciprocity 75 true true true false := by decide

def annual (other mediated law : Nat) := decide (20 ≤ other + min mediated 15 ∧ 2 ≤ law)
-- @ 9914|2015年起续期每历年20学时，居家等最多抵15，药事法至少两小时，不能仅看两年总数|law已包含于可计学时，未核其他专项
theorem yearly :
    annual 5 15 2 ∧ ¬annual 4 16 2 ∧ ¬annual 20 0 1 ∧ ¬(annual 19 0 2 && annual 21 0 2) := by decide

def opening (withinYear written : Bool) := withinYear || written
-- @ 9923|批准后超过一日历年开业须有委员会书面许可|年度日历外给，不含许可转让
theorem openingException : opening false true ∧ ¬opening false false := by decide

def wholesale (days : Nat) (complete sworn fee : Bool) := decide (days > 15) && complete && sworn && fee
-- @ 9939|批发许可备案后15日内不予审查，期后仍须完整宣誓公证并缴费用|仅审查时机，不是许可授予
theorem waitingPeriod : ¬wholesale 15 true true true ∧ wholesale 16 true true true ∧ ¬wholesale 17 true true false := by decide

def internship (total setting designated : Nat) :=
  decide (1500 ≤ total ∧ 1000 ≤ setting ∧ 500 ≤ designated)
-- @ 9942|药师实习1500总小时不消灭1000场所和500指定领域分项要求|分别已获认可的小时数，未推断重合计法
theorem trainingMix : internship 1500 1000 500 ∧ ¬internship 1500 999 501 := by decide

def shiftBar (hours rest : Nat) (extenuating interest minimized record : Bool) :=
  decide (12 < hours ∧ rest < 8) && !(extenuating && interest && minimized && record)
-- @ 9950|24小时内超12小时无连续8小时休息的限制有特殊情形例外，须兼有患者利益、最小化与记载|仅药师、实习和技术人员条文时间条件
theorem documentedException :
    shiftBar 13 7 true true true false ∧ ¬shiftBar 13 7 true true true true ∧ ¬shiftBar 13 8 false false false false := by decide

end MALicensing
#print axioms MALicensing.uninterrupted
#print axioms MALicensing.competency
#print axioms MALicensing.authority
#print axioms MALicensing.nursingRenewal
#print axioms MALicensing.clinicalLearning
#print axioms MALicensing.signedReply
#print axioms MALicensing.immediateEffect
#print axioms MALicensing.militaryClocks
#print axioms MALicensing.interimAction
#print axioms MALicensing.invalidation
#print axioms MALicensing.permitDelay
#print axioms MALicensing.discretion
#print axioms MALicensing.initialRecord
#print axioms MALicensing.grandfather
#print axioms MALicensing.equivalentTime
#print axioms MALicensing.onlineUpdate
#print axioms MALicensing.oppositeClocks
#print axioms MALicensing.appearance
#print axioms MALicensing.yearly
#print axioms MALicensing.openingException
#print axioms MALicensing.waitingPeriod
#print axioms MALicensing.trainingMix
#print axioms MALicensing.documentedException
