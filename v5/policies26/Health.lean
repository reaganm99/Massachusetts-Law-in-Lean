import Std
namespace Policies26
def canWithdraw (participatedFromCutoff allOfferedWindow : Bool) := !participatedFromCutoff || allOfferedWindow
def barredReentry (months : Nat) (commissionerEarlier : Bool) := decide (months < 60) && !commissionerEarlier
--@ 39552|满足全员获转投机会的退出条件不消除退出后五年市场禁入，主管因重大公共利益提前准入例外|适用起日已过，按周年月；仅b和c两项门槛
theorem withdrawal (n : Nat) (h : n < 60) :
 canWithdraw true true ∧ barredReentry n false ∧ ¬barredReentry n true := by
 simp [canWithdraw,barredReentry,h]
inductive PremiumStage where
 | insurer | intermediary | group | members
 deriving DecidableEq
def taxFallback (sourcePaid intermediaryPaid groupPaid : Bool) :=
 if sourcePaid then PremiumStage.insurer else if intermediaryPaid then .intermediary
 else if groupPaid then .group else .members
--@ 39573|采购团体保费税责任顺位中仅前三层均未缴时才轮及每一成员|本州居民或本州风险，未缴指完全未缴，不算成员分摊额
theorem memberFallback (s i g : Bool) :
 taxFallback s i g = .members ↔ s = false ∧ i = false ∧ g = false := by
 cases s <;> cases i <;> cases g <;> decide
def lateEnrollment (otherMaximum months : Nat) (forbiddenBasis : Bool) :=
 decide (months ≤ min 12 otherMaximum) && !forbiddenBasis
--@ 39582|迟登记者排除期既受十二月上限亦受其他法更短上限拘束，禁止理由不能借短期限规避|资格已具备，其他更广覆盖仅取排除期参数，非肯定授权
theorem strongerLaw (m n : Nat) (bad : Bool) :
 lateEnrollment m n bad = true ↔ n ≤ 12 ∧ n ≤ m ∧ bad = false := by
 cases bad <;> simp [lateEnrollment]
 omega
--@ 39582|仅核十二个月会在其他法上限更短时放过至少一个被禁期限|零个月代表不得延迟
theorem missedMonth (m : Nat) : (∃ n, n ≤ 12 ∧ ¬lateEnrollment m n false) ↔ m < 12 := by
 constructor
 · rintro ⟨n,h,no⟩
   simp [lateEnrollment] at no
   omega
 · intro h
   exact ⟨12, Nat.le_refl _, by simp [lateEnrollment]; omega⟩

structure Nurse where
 participant : Bool
 inScopeIncludingCollaboration : Bool
 equivalentCovered : Bool
 planRequiresPCP : Bool
 publicList : Bool
def primary (x : Nurse) := x.participant && x.inScopeIncludingCollaboration
def parity (x : Nurse) := primary x && x.equivalentCovered
def nurseSwitch (x : Nurse) := primary x && x.planRequiresPCP
def listDuty (x : Nurse) := x.participant && x.publicList
--@ 39709 39710 39711 39712|执业范围内合格参与护士的人选变更权及公开名录义务可同时存在，而某项服务无同类现有保障，未触发该服务同等待遇|限保险期内要求指定主诊者，合格含适用协作规范，非认定不保
theorem distinctNurseRights : ∃ x : Nurse, nurseSwitch x ∧ listDuty x ∧ ¬parity x := by
 exact ⟨⟨true,true,false,true,true⟩,rfl,rfl,by decide⟩
--@ 39709 39710|同等保障触发情形必有主诊资格条件；反向还缺同类项目已承保|同一参与者且服务在相同执业权限判断下
theorem parityRequires (x : Nurse) (h : parity x) : primary x := by
 exact (Bool.and_eq_true _ _ |>.mp h).1

def assistantSelect (participating licenseWithSupervision required : Bool) :=
 participating && licenseWithSupervision && required
def assistantCare (participating delegated identical : Bool) := participating && delegated && identical
--@ 39715 39716 39717|医师助理可作主诊并不使委托权限外的单项治疗自动触发同等保障|主诊资格与具体服务授权分开；本章未据此推断任意时变更权
theorem taskAuthority : assistantSelect true true true ∧ ¬assistantCare true false true := by decide

def specialRisk (employer individual significant : Bool) := (employer || individual) && significant
def collectionBar (providerOrAgent patient defendantDebtFromOrganization : Bool) :=
 providerOrAgent && patient && defendantDebtFromOrganization
def clauseMissing (providerContract conspicuous : Bool) := providerContract && !conspicuous
--@ 39721 39725|与雇主约定重大下行风险可能受列举保险章调整，不能据此消灭向患者追索组织欠款的诉讼禁止|风险认定外置，限已签约医疗提供者或代理；无其他优先规则
theorem cumulativeRegulation : specialRisk true false true ∧ collectionBar true true true := by decide
--@ 39725|合同未醒目标示禁止收款可独立违反合同要求，即使尚未提起追讨诉讼|第二项仅表示本例没有针对患者的诉讼事实
theorem drafting : clauseMissing true false ∧ ¬collectionBar true false true := by decide

inductive OfferTarget where
 | group | eachProposed
 deriving DecidableEq
def groupTarget (clauseFour retirementOrSimilar : Bool) :=
 if clauseFour && !retirementOrSimilar then OfferTarget.eachProposed else .group
def interstateDetermination (domestic comparableState finding : Bool) := domestic || comparableState && finding
--@ 39730 39733|州外第四类团险满足外州等效认定仍须另查要约对象，持续护理退休社区例外改向团体投保人|仅州内居民，domestic为本州已认定；不把要约等同已投保
theorem groupException :
 interstateDetermination false true true ∧ groupTarget true false = .eachProposed ∧
 groupTarget true true = .group ∧ ¬interstateDetermination false false true := by decide

abbrev upperSmall (size : Nat) := 26 ≤ size ∧ size ≤ 50
abbrev lowerLarge (size : Nat) := 50 ≤ size ∧ size ≤ 100
--@ 39757|牙险财报相邻两档的闭区间交集恰为五十人|2024年起适用版本，按端点均含理解，无特定豁免，非认定双报
theorem overlappingBins (size : Nat) :
 upperSmall size ∧ lowerLarge size ↔ size = 50 := by unfold upperSmall lowerLarge;omega
def dentalPlan (qualifyingEvent selfInsured thirdParty : Bool) :=
 qualifyingEvent && !selfInsured && !thirdParty
def appendix (reportingRequired selfInsuredClients waived : Bool) :=
 reportingRequired && selfInsuredClients && !waived
--@ 39757 39758|某自保团体计划本身不适用，仍不排除另有财报义务的承保人就代管的自保客户提交附录|2024年起签发、生效、交付或续保，承保人另有受管计划且未获该项豁免
theorem appendixStillDue :
 ¬dentalPlan true true true ∧ dentalPlan true false false ∧ appendix true true false := by decide
abbrev dentalHearing (capitalPercent elapsed : Nat) := capitalPercent > 700 ∧ elapsed > 60
--@ 39757|合并口径报告恰700%不触发该项，超过时无听证经过61日已超期|仅未举行听证场景，比例整数
theorem ratio : ¬dentalHearing 700 61 ∧ dentalHearing 701 61 := by decide

def pbmRestriction (retained relevantProcess listed otherArrangement conflictFound : Bool) :=
 retained && relevantProcess && (listed || otherArrangement) && conflictFound
--@ 39762|列举佣金类别仍须主管认定冲突；未列明安排也可能被涵盖|既定PBM付款、计划发起方聘用的顾问或经纪及竞标签约场景
theorem openList : ¬pbmRestriction true true true false false ∧
 pbmRestriction true true false true true ∧ ¬pbmRestriction true false true false true := by decide
end Policies26
#print axioms Policies26.withdrawal
#print axioms Policies26.memberFallback
#print axioms Policies26.strongerLaw
#print axioms Policies26.missedMonth
#print axioms Policies26.distinctNurseRights
#print axioms Policies26.parityRequires
#print axioms Policies26.taskAuthority
#print axioms Policies26.cumulativeRegulation
#print axioms Policies26.drafting
#print axioms Policies26.groupException
#print axioms Policies26.overlappingBins
#print axioms Policies26.appendixStillDue
#print axioms Policies26.ratio
#print axioms Policies26.openList
