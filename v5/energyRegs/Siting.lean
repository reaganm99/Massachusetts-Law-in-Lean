import Std
namespace MAPrograms

def storageException (licensed increase : Nat) := decide (licensed + increase ≤ 25000)
-- @ 18211|储存许可容量增加的例外看增加后总容量而非增加量，恰好25000加仑仍可触发|限1.02(2)(k)及新设施相同数值，不判其他例外
theorem cumulativeCapacity :
    storageException 24000 1000 = true ∧ storageException 24001 1000 = false := by decide

def waiver (adopted safe publicInterest noAlternative substitute statutory : Bool) :=
  adopted && safe && publicInterest && noAlternative && substitute && statutory
-- @ 18245|委员会豁免自己制定的规则须兼有安全、公共利益、无可行替代、保护性条件且不违反c.21D|仅2.05(1)裁量要件，不判断部门专员路径
theorem safeguards :
    waiver true true true true false true = false ∧ waiver true true true true true true = true := by decide

def accident (unintended relevant injury damage : Bool) (gallons : Nat) :=
  unintended && relevant && (injury || damage || decide (gallons > 50))
-- @ 18247|所列活动中的意外事故，恰50加仑未达泄漏单独门槛，但重伤或设备重大损坏可独立成立|仅法规定义，非应急行动标准
theorem alternateAccident :
    accident true true false false 50 = false ∧ accident true true true false 50 = true ∧
    accident true true false false 51 = true := by decide

def separateNotices (specific filings : Nat) (distinct : Bool) :=
  decide (specific ≤ 1) || (distinct && decide (specific ≤ filings))
-- @ 18250|提议多个具体地点须每处单独提交意向通知，文件数量足够仍须逐地对应|仅多地点额外条件，distinct表示逐一独立对应
theorem sites :
    separateNotices 3 3 false = false ∧ separateNotices 3 2 true = false ∧ separateNotices 3 3 true = true := by decide

def feasibility (days : Nat) (department dep comments : Bool) :=
  decide (days ≤ 15) && department && dep && comments
-- @ 18255|意向通知确认完整后15日内评定可行性与是否值得资助，须咨询两部门并审查收到的意见|只核评定程序，不推断评定结论
theorem consultation :
    feasibility 15 true true true = true ∧ feasibility 14 true false true = false := by decide

def briefing (days sitesInHost : Nat) (heldInHost improves : Bool) :=
  (decide (days ≤ 30) && heldInHost, decide (sitesInHost > 1) && improves)
-- @ 18264|已指明地点时首次说明会须公布可行及资助决定后30日内在当地举办，同市多址仅在改善公众知情参与时可合并|分别为首会时地与合并权限，不含未指定地点
theorem consolidation :
    briefing 30 2 true false = (true,false) ∧ briefing 30 2 true true = (true,true) := by decide

def suggestion (days : Nat) (written owner financial lawful : Bool) :=
  decide (days ≤ 50) && written && (owner || financial) && lawful
-- @ 18267|说明会结束后初始50日内自然人书面建议，可凭所有权或重大经济利益之一|只测7.02(1)(a)，c.21D §9限制外给
theorem suggestions :
    suggestion 50 true false true true = true ∧ suggestion 51 true true true true = false := by decide

def committeeDeadline (notice finalList : Nat) := max notice finalList + 30
-- @ 18271|两种选址通知均已收到时，地方行政首长采取设立评估委员会行动的期限从较晚通知起算|两触发均有，日期为日序
theorem laterTrigger (a b : Nat) (h : a < b) :
    committeeDeadline a b > a + 30 := by unfold committeeDeadline;omega

def grant (host adjacent suggestions feasible form : Bool) :=
  (host || adjacent) && (if suggestions then form else feasible)
-- @ 18278|技术援助金在建议选址路径等项目通知表，单一指定且不用建议路径等可行及值得资助认定|host与adjacent按本州主体定义，非自动发放
theorem grantStart :
    grant false true true true false = false ∧ grant false true false true false = true ∧
    grant true false true false true = true := by decide

def ppir (estimated : Nat) := if estimated < 25000000 then 180 else 270
def afterDecline (estimated meeting : Nat) (timelyWritten : Bool) :=
  if timelyWritten then meeting + 30 else ppir estimated
-- @ 18213|初步报告按估价2500万美元分180及270日，适格书面延期请求如在例会上被拒仍自动延至会后30日|期限相对范围确定日，meeting指下一次例会，不模拟多次延长
theorem automaticExtension :
    ppir 24999999 = 180 ∧ ppir 25000000 = 270 ∧ afterDecline 20000000 190 true = 220 := by decide

def localStatus (elapsed extra votes total : Nat) :=
  decide (60 + extra < elapsed ∧ elapsed ≤ 60 + extra + 7 ∧ 2*votes > total)
-- @ 18217|草案合格后60日加获准延期届满仍无协议，地方委员会七日内报告须多数通过|民选与开发商是否联报不影响委员会多数，限到期后
theorem negotiation :
    localStatus 67 0 5 10 = false ∧ localStatus 67 0 6 10 = true ∧ localStatus 68 0 6 10 = false := by decide

def compensation (start personalLead paperLead : Nat) :=
  decide (start ≤ 45 ∧ personalLead ≥ 14 ∧ paperLead ≥ 7)
-- @ 18221|邻接社区补偿听证在批准协议后45日内开，通知相关方至少14日与登报至少7日分别计算|已满足对象与报纸地域要求，日差外给
theorem hearingNotice :
    compensation 45 14 7 = true ∧ compensation 44 13 8 = false ∧ compensation 46 15 8 = false := by decide

def arbitration (days : Nat) (extended filedAgreement compensationAgreed : Bool) :=
  (if extended then none else some (decide (days ≤ 45)), filedAgreement || compensationAgreed)
-- @ 18225|仲裁一般45日自任命起算，选址双方协议并提交或邻区补偿达成时须请求终止仲裁|终止请求不等于已终止，有延期不判期限
theorem termination :
    arbitration 45 false false true = (some true,true) ∧ arbitration 46 true true false = (none,true) := by decide

inductive Review where | approve | returnNegotiators | returnArbitrator
  deriving DecidableEq
def agreementReview (arbitrated procedure chapterLaw : Bool) :=
  if procedure && chapterLaw then Review.approve
  else if arbitrated then .returnArbitrator else .returnNegotiators
-- @ 18232|选址协议程序或c.21D不合规须附理由退回，收件人依仲裁或谈判来源而分|仅审查路径，批准期限及最终约束力另论
theorem recipients :
    agreementReview true false true = .returnArbitrator ∧ agreementReview false true false = .returnNegotiators ∧
    agreementReview true true true = .approve := by decide

def eminentDomain (notice hearingDay : Nat) (allNotified monitorRequested : Bool) :=
  decide (notice ≤ 14 ∧ hearingDay ≤ 45) && allNotified && monitorRequested
-- @ 18235 18236|征用申请收件14日内通知所列各方并另请求刊登，45日内举行听证|通知与听证从同次收件计，不推断裁决
theorem distinctEvents :
    eminentDomain 14 45 true true = true ∧ eminentDomain 15 44 true true = false ∧
    eminentDomain 13 46 true true = false := by decide

def clearFee (cost : Nat) : Option Nat :=
  if cost ≤ 1000000 then some 600 else if cost ≥ 25000000 then some 10000 else none
-- @ 18239|意向通知基础费在100万美元及以下为600，2500万美元及以上一万，中间档抽取错列留空|仅基础费，未含附加与1983过渡；none明确表示未决
theorem unreadableBand :
    clearFee 1000000 = some 600 ∧ clearFee 1000001 = none ∧ clearFee 25000000 = some 10000 := by decide
end MAPrograms

#print axioms MAPrograms.cumulativeCapacity
#print axioms MAPrograms.safeguards
#print axioms MAPrograms.alternateAccident
#print axioms MAPrograms.sites
#print axioms MAPrograms.consultation
#print axioms MAPrograms.consolidation
#print axioms MAPrograms.suggestions
#print axioms MAPrograms.laterTrigger
#print axioms MAPrograms.grantStart
#print axioms MAPrograms.automaticExtension
#print axioms MAPrograms.negotiation
#print axioms MAPrograms.hearingNotice
#print axioms MAPrograms.termination
#print axioms MAPrograms.recipients
#print axioms MAPrograms.distinctEvents
#print axioms MAPrograms.unreadableBand
