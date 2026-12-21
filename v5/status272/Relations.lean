import Std
namespace MAStatus

structure Marriage where
  priorLiving : Bool := true
  remarriedInState : Bool := true
  continuesSecondCohabitationMA : Bool := false
  divorced : Bool := false
  continuouslyOverseas : Bool := false
  voluntaryContinuousWithdrawal : Bool := false
  consecutiveYears : Nat := 0
  knewAliveDuringInterval : Bool := false

def exception15 (x : Marriage) := x.divorced ||
  ((x.continuouslyOverseas || x.voluntaryContinuousWithdrawal) &&
    decide (7 ≤ x.consecutiveYears) && !x.knewAliveDuringInterval)
def s15 (x : Marriage) := x.priorLiving &&
  (x.remarriedInState || x.continuesSecondCohabitationMA) && !exception15 x
def seven : Marriage := {consecutiveYears := 7, voluntaryContinuousWithdrawal := true}
theorem sevenBoundary : s15 seven = false ∧ s15 {seven with consecutiveYears := 6} = true ∧
    s15 {seven with knewAliveDuringInterval := true} = true := by decide
theorem endedMarriage (x : Marriage) : s15 {x with divorced := true} = false := by simp [s15,exception15]
theorem continuingCohabitation :
    s15 {remarriedInState := false,continuesSecondCohabitationMA := true} = true := by decide

structure Exposure where
  coveredExposureToOther : Bool := true
  intentionalAct : Bool := true
  intentToExpose : Bool := false
  recklessSubstantialRisk : Bool := true
  potentialOffense : Bool := true
  reasonableAlarm : Bool := true
  actuallyShockedCount : Nat := 1
def s16 (x : Exposure) := x.coveredExposureToOther && x.intentionalAct &&
  (x.intentToExpose || x.recklessSubstantialRisk) && x.potentialOffense && x.reasonableAlarm &&
  decide (0 < x.actuallyShockedCount)
theorem maguire : s16 {actuallyShockedCount := 0} = false ∧ s16 {reasonableAlarm := false} = false := by decide
theorem openNotMereIntent : s16 {recklessSubstantialRisk := false} = false ∧
    s16 {intentionalAct := false} = false := by decide
theorem alarmRequired (x : Exposure) (h : s16 x = true) : 0 < x.actuallyShockedCount := by
  simp only [s16,Bool.and_eq_true,decide_eq_true_eq] at h
  exact h.2

inductive Kin where
  | directFirstSecond | sibling | avuncular | onlyAffinity | otherUnresolved
  deriving DecidableEq
def restricted : Kin → Option Bool
  | .directFirstSecond | .sibling | .avuncular => some true
  | .onlyAffinity => some false
  | .otherUnresolved => none

def relation17 (expanded : Bool) (kin : Kin) (intermarry priorAct addedActivity : Bool) : Option Bool :=
  if intermarry || priorAct || (expanded && addedActivity) then restricted kin else some false
theorem smithChange : relation17 false .sibling false false true = some false ∧
    relation17 true .sibling false false true = some true := by decide
theorem noAffinityAlone : relation17 true .onlyAffinity true false false = some false := by decide
theorem uncertaintyPreserved : relation17 true .otherUnresolved false true false = none := by decide

structure Concealment where
  parent : Bool := true
  deathOfOwnIssue : Bool := true
  historicalMaritalCriterion : Bool := true
  concealed : Bool := true
  obscuresLiveBirth : Bool := true
  bornAlive : Bool := false
  obscuresMurder : Bool := false
def s22 (x : Concealment) := x.parent && x.deathOfOwnIssue && x.historicalMaritalCriterion &&
  x.concealed && (x.obscuresLiveBirth || (x.bornAlive && x.obscuresMurder))
def join23 (parent indictedMurder qualifyingInfant : Bool) :=
  parent && indictedMurder && qualifyingInfant
def alternate23 (x : Concealment) (qualifyingIndictment joined acquitted : Bool) :=
  qualifyingIndictment && joined && acquitted && s22 x
theorem independentProof : alternate23 {concealed := false} true true true = false ∧
    alternate23 {} true true true = true := by decide
theorem consequenceNeeded :
    s22 {obscuresLiveBirth := false,obscuresMurder := true} = false ∧
    s22 {obscuresLiveBirth := false,obscuresMurder := true,bornAlive := true} = true := by decide

structure Venue where
  publicOnSiteSale : Bool := true
  licenseRequired138 : Bool := false
  covered26 : Bool := true
  ownerManagerControl : Bool := false
  employee : Bool := true
  conducts : Bool := false
  providesUsesOrPermits : Bool := true
  obscuredView : Bool := true
  licensingApproval : Bool := false
  accessBarrier : Bool := false
  deviceToImpede : Bool := false
  resorts : Bool := false
  solicitationOrBargainingPurpose : Bool := true
  inducementPurpose : Bool := false
  inOrAbout : Bool := false
  engaged : Bool := false
  induces : Bool := false
  knowinglyPermits : Bool := true
  otherPersonQualifyingPurpose : Bool := true
def insider (x : Venue) := x.ownerManagerControl || x.employee
def s25 (x : Venue) := (x.publicOnSiteSale || x.licenseRequired138) &&
  ((insider x && x.providesUsesOrPermits && x.obscuredView && !x.licensingApproval) ||
   (x.conducts && (x.accessBarrier || x.deviceToImpede)))
def s26 (x : Venue) := x.covered26 &&
  ((x.resorts && (x.solicitationOrBargainingPurpose || x.inducementPurpose)) ||
   (x.inOrAbout && x.engaged) ||
   (insider x && (x.induces || x.knowinglyPermits) && x.otherPersonQualifyingPurpose))
def copy27 (convicted25 convicted26 licensingRecipient : Bool) :=
  (convicted25 || convicted26) && licensingRecipient
theorem approvalLimited : s25 {licensingApproval := true} = false ∧
    s25 {licensingApproval := true,conducts := true,accessBarrier := true} = true := by decide
theorem merePresence : s26 {employee := false,inOrAbout := true} = false := by decide
theorem unsolicitedPermission : s26 {knowinglyPermits := false} = false ∧ s26 {} = true := by decide
theorem separateLicensing : copy27 false false true = false ∧ copy27 false true true = true := by decide
end MAStatus
#print axioms MAStatus.sevenBoundary
#print axioms MAStatus.endedMarriage
#print axioms MAStatus.continuingCohabitation
#print axioms MAStatus.maguire
#print axioms MAStatus.openNotMereIntent
#print axioms MAStatus.alarmRequired
#print axioms MAStatus.smithChange
#print axioms MAStatus.noAffinityAlone
#print axioms MAStatus.uncertaintyPreserved
#print axioms MAStatus.independentProof
#print axioms MAStatus.consequenceNeeded
#print axioms MAStatus.approvalLimited
#print axioms MAStatus.merePresence
#print axioms MAStatus.unsolicitedPermission
#print axioms MAStatus.separateLicensing
