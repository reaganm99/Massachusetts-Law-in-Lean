import Std
namespace MAPrograms

def witness (noticeHours filingDays : Nat) (practical : Bool) (boardLimit : Option Nat) :=
  practical && decide (noticeHours ≤ 48 ∧ filingDays ≤ boardLimit.getD 14)
-- @ 14091|紧急证人保护开始支出后须尽快且不超48小时通知，申请通常14日，委员会可另定申请期|仅期限及尽快条件，通知和申请内容预设
theorem emergencyFunds :
    witness 49 10 true (some 20) = false ∧ witness 48 16 true (some 20) = true ∧
    witness 48 16 true none = false := by decide

def front (named issuerAndAddress date photo issuerPhone : Bool) :=
  named && issuerAndAddress && date && photo && issuerPhone
-- @ 14103|合资格退休执法人员证件正面字段须含签发机构电话，照片日期不能替代|字段合规检验，未包括背面要求
theorem issuerContact :
    front true true true true false = false ∧ front true true true true true = true := by decide

def cigaretteBar (year : Nat) (sold offered heldForSale tested standard filed marked : Bool) :=
  decide (year ≥ 2008) && (sold || offered || heldForSale) && !(tested && standard && filed && marked)
-- @ 14109|2008年起香烟未作规定书面认证即使其余达标，仅为销售持有也在禁止范围|仅14.04(1)四项前提，年度按公历年
theorem certificationMissing :
    cigaretteBar 2008 false false true true true false true = true ∧
    cigaretteBar 2008 false false false true true false true = false := by decide

def fulltime (officer coveredAgency academy waiver : Bool) (averageHours : Nat) :=
  officer && coveredAgency && decide (averageHours ≥ 20) && (academy || waiver)
-- @ 14119|本章全职执法人员须符合主体及机构定义、平均周20小时并完成指定学院或获豁免|机构限市警及MBTA交通警，平均数整小时
theorem academyWaiver :
    fulltime true true false true 20 = true ∧ fulltime true true true false 19 = false := by decide

def harborCouncil (meetings : Nat) (openLaw : Bool) := decide (4 ≤ meetings) && openLaw
-- @ 14127|港务长委员会每日历年至少四次会议，次数合格不替代公开会议法|公开会议法另核，不计算法定人数
theorem annualMeetings :
    harborCouncil 4 false = false ∧ harborCouncil 3 true = false ∧ harborCouncil 4 true = true := by decide

inductive Recommendation where | favorable | adverse
  deriving DecidableEq
def transmit (days : Nat) (recommendation : Option Recommendation) (petition support : Bool) :=
  decide (days ≤ 21) && recommendation.isSome && petition && support
-- @ 14140|医疗假释负面意见亦须收件21日内向专员转交意见、请愿及支持文件|只验证转交，无涉是否准许假释
theorem adverseReferral (d : Nat) (p s : Bool) :
    transmit d (some .adverse) p s = transmit d (some .favorable) p s := by rfl

def recidivism (inWindow rearraigned reconvicted reincarcerated : Bool) :=
  inWindow && (rearraigned || reconvicted || reincarcerated)
-- @ 14154|统计定义中观察窗内重新提审可独立触发再犯记录，无须再次定罪|仅报告分类，释放后一年二年三年口径分开输入，不是刑事定罪
theorem reportingOnly :
    recidivism true true false false = true ∧ recidivism false true true true = false := by decide

def registration (newResident : Bool) (lag : Nat) := decide (lag ≤ if newResident then 60 else 7)
-- @ 14164|登记期限在新居民与列举持照经营主体之间相差第8至60日|仅比较两类进口登记法定期限，排除19.09例外和身份交叉
theorem distinctDeadlines (n : Nat) :
    (registration true n && !registration false n) = true ↔ 7 < n ∧ n ≤ 60 := by simp [registration,and_comm]

def eachDevice (counts : List Nat) (written : Bool) := counts.all (· ≥ 1) && written
-- @ 14181|每台获认证呼气检测设备至少一位指定负责人，书面报送且人员总数不足以证明逐台分配|仅核指定人数和主管或受托人报送，不涉检测值
theorem designated :
    eachDevice [0,2] true = false ∧ eachDevice [1,1] true = true ∧ eachDevice [1,1] false = false := by decide

def legacyDuty (priorPossession exempt valid : Bool) : Option Nat :=
  if priorPossession && !exempt && !valid then some 20261002 else none
-- @ 14199|旧有物品标识过渡义务到2026年10月2日，法定豁免或原有效号排除该项|只测20.08(1)文本期限，不涉及任何工艺
theorem transitionDate :
    legacyDuty true false false = some 20261002 ∧ legacyDuty true true false = none ∧
    legacyDuty true false true = none := by decide

def imageRequest (agency official written electronic : Bool) := agency && official && (written || electronic)
-- @ 14206|司法机关为公务的电子请求与书面请求均可触发持有人法定提供义务|仅3.02(2)所列，不否认其他法定渠道
theorem officialRequest :
    imageRequest true true false true = true ∧ imageRequest true false true true = false := by decide

def biasInference (indicators : Nat) (assessed supports : Bool) :=
  decide (indicators > 0) && assessed && supports
-- @ 14210|偏见动机可以单一迹象支持推论，但不能仅据迹象数机械认定|只测本款迹象评估，supports为执法判断，不是有罪认定
theorem judgment :
    biasInference 1 true true = true ∧ biasInference 3 true false = false ∧ biasInference 2 false true = false := by decide

inductive Aim where | lawfulCollection | excludedUse | unresolved
  deriving DecidableEq
def collector (deemed : Bool) (purpose : Aim) :=
  if deemed then some true else match purpose with
  | .lawfulCollection => some true
  | .excludedUse => some false
  | .unresolved => none
-- @ 14216|收藏者分类中列举合法收藏与单纯体育用途不同，联邦许可另有法定拟制|限分类，无混合目的及与拟制冲突的裁断，不推出许可
theorem deemedStatus :
    collector false .excludedUse = some false ∧ collector false .lawfulCollection = some true ∧
    collector true .unresolved = some true := by decide

def petitionRoster (publication filing : Nat) := decide (publication ≤ filing ∧ filing ≤ publication+90)
-- @ 14222|名录复议90日起算点为建议后下一版发布，区别于建议作出日|仅程序时限，按整日序号
theorem publication (recommend : Nat) :
    petitionRoster (recommend+10) (recommend+100) = true ∧
    petitionRoster recommend (recommend+100) = false := by simp [petitionRoster]

def program (mptc colonel components : Bool) (hours : Nat) :=
  (mptc || colonel) && components && decide (hours ≥ 6)
-- @ 14238|专项培训计划须获两类授权机关之一认证且至少六小时，合格不强制批准|仅行政认证及时长，其他课程要求外给
theorem minimumHours :
    program false true true 6 = true ∧ program false false true 8 = false ∧ program true true true 5 = false := by decide

def replacementLicense (active board localAuthority verified : Bool) (originalEnd : Nat) :=
  if active && board && localAuthority && verified then some (0,originalEnd) else none
-- @ 14243|失窃遗失补发须有效证、事先向两机关报告及核身，免费且沿用原到期日|其他档案更新和会商预设完成，仅行政补发
theorem sameTerm (expiry : Nat) :
    replacementLicense true true true true expiry = some (0,expiry) ∧
    replacementLicense true true false true expiry = none := by exact ⟨rfl,rfl⟩
end MAPrograms

#print axioms MAPrograms.emergencyFunds
#print axioms MAPrograms.issuerContact
#print axioms MAPrograms.certificationMissing
#print axioms MAPrograms.academyWaiver
#print axioms MAPrograms.annualMeetings
#print axioms MAPrograms.adverseReferral
#print axioms MAPrograms.reportingOnly
#print axioms MAPrograms.distinctDeadlines
#print axioms MAPrograms.designated
#print axioms MAPrograms.transitionDate
#print axioms MAPrograms.officialRequest
#print axioms MAPrograms.judgment
#print axioms MAPrograms.deemedStatus
#print axioms MAPrograms.publication
#print axioms MAPrograms.minimumHours
#print axioms MAPrograms.sameTerm
