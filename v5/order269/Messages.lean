import Std
namespace MAOrder
def fire (made circulated caused alarmFalse reasonable : Bool) :=
  (made || circulated || caused) && alarmFalse && !reasonable

def report (made caused crime toPolice falseReport intentional knows : Bool) :=
  (made || caused) && crime && toPolice && falseReport && intentional && knows
theorem salyer (m c r p f k : Bool) : report m c r p f false k = false := by simp [report]
theorem knowledgeRequired (m c r p f i : Bool) : report m c r p f i false = false := by simp [report]
theorem reasonableAlarm : fire false true false true true = false := by decide

structure Threat where
  communicatedOrCaused : Bool := true
  willful : Bool := true
  objectivelyThreatening : Bool := true
  coveredLocationThreat : Bool := true
  hijackThreat : Bool := false
  causedDistress : Bool := false
  protectedExpression : Bool := false
  consciousRiskOfViolentMeaning : Bool := true
  coveredSite : Bool := true
  causedEvacuation : Bool := false
  causedSeriousDisruption : Bool := false
  seriousPublicAlarmOrInconvenience : Bool := false
  publicEffectNexus : Bool := false

def kerns (x : Threat) := x.communicatedOrCaused && x.willful &&
  x.objectivelyThreatening && !x.protectedExpression &&
  (x.coveredLocationThreat || (x.hijackThreat && x.causedDistress))
def ushon (x : Threat) := kerns x && x.consciousRiskOfViolentMeaning
-- Conservative threat-dependent interpretation of subsection (c).
def disruption (x : Threat) := x.coveredSite && (x.causedEvacuation || x.causedSeriousDisruption)
def aggravated (x : Threat) : Option Bool :=
  if x.protectedExpression then some false
  else if ushon x && (disruption x ||
      (x.seriousPublicAlarmOrInconvenience && x.publicEffectNexus)) then some true
  else if x.seriousPublicAlarmOrInconvenience then none else some false

theorem countermanChangesTest : kerns {consciousRiskOfViolentMeaning := false} = true ∧
    ushon {consciousRiskOfViolentMeaning := false} = false := by decide
theorem riskNecessary (x : Threat) (h : ushon x = true) :
    x.consciousRiskOfViolentMeaning = true := (Bool.and_eq_true _ _).mp h |>.2
theorem hijackEffect : ushon {coveredLocationThreat := false,hijackThreat := true} = false ∧
    ushon {coveredLocationThreat := false,hijackThreat := true,causedDistress := true} = true := by decide
theorem publicAlarmAmbiguity :
    aggravated {seriousPublicAlarmOrInconvenience := true} = none ∧
    aggravated {seriousPublicAlarmOrInconvenience := true,publicEffectNexus := true} = some true := by decide
theorem noAlarmNecessary : aggravated {causedEvacuation := true} = some true := by decide
theorem protectedSpeech (x : Threat) :
    aggravated {x with protectedExpression := true} = some false ∧
    ushon {x with protectedExpression := true} = false := by simp [aggravated,ushon,kerns]

structure Contact where
  direct : Nat := 3
  causedAdditional : Nat := 0
  individual : Bool := true
  solePurposeAgainstPersonOrFamily : Bool := true
  indecentOrObscene : Bool := false
  knowsGeneralCharacter : Bool := false

def contact (x : Contact) := x.individual &&
  ((decide (3 ≤ x.direct + x.causedAdditional) && x.solePurposeAgainstPersonOrFamily) ||
  (decide (3 ≤ x.direct) && x.indecentOrObscene && x.knowsGeneralCharacter))
theorem wotan : contact {direct := 2} = false ∧ contact {} = true := by decide
theorem mixedPurpose : contact {direct := 11, solePurposeAgainstPersonOrFamily := false} = false := by decide
theorem separateLanguage :
    contact {solePurposeAgainstPersonOrFamily := false,indecentOrObscene := true,knowsGeneralCharacter := true} = true ∧
    contact {solePurposeAgainstPersonOrFamily := false,indecentOrObscene := true} = false := by decide
theorem cannotSubstituteCaused :
    contact {direct := 2, causedAdditional := 1} = true ∧
    contact {direct := 2, causedAdditional := 1,solePurposeAgainstPersonOrFamily := false, indecentOrObscene := true,knowsGeneralCharacter := true} = false := by decide

structure Emergency where
  willful : Bool := true
  malicious : Bool := true
  madeOrCausedToPSAP : Bool := true
  falseInfo : Bool := false
  knows : Bool := false
  reasonToKnow : Bool := false
  causedNonexistentDispatch : Bool := false
  causedWrongPlaceDispatch : Bool := false
  qualifyingSilent : Nat := 3
  resultingDispatches : Nat := 3
  priorViolations : Nat := 0

def silent (_automaticData : Bool) (voluntaryIdentityLocationOrEmergency : Bool) :=
  !voluntaryIdentityLocationOrEmergency
def emergencyFalse (x : Emergency) := x.falseInfo && (x.knows || x.reasonToKnow) &&
  (x.causedNonexistentDispatch || x.causedWrongPlaceDispatch)
def emergencySilent (x : Emergency) :=
  decide (3 ≤ x.qualifyingSilent ∧ 3 ≤ x.resultingDispatches)
def emergency (x : Emergency) : Option Bool :=
  if x.willful && x.malicious && x.madeOrCausedToPSAP && (emergencyFalse x || emergencySilent x)
  then some (0 < x.priorViolations) else none

theorem automatedInsufficient (v : Bool) : silent true v = silent false v := rfl
theorem doubleThreshold : emergency {resultingDispatches := 2} = none ∧
    emergency {qualifyingSilent := 2} = none ∧ emergency {} = some false := by decide
theorem oneDispatch : emergency {qualifyingSilent := 0,resultingDispatches := 0, falseInfo := true, reasonToKnow := true, causedWrongPlaceDispatch := true} = some false := by decide
theorem noGeneralIntent (x : Emergency) :
    emergency {x with malicious := false} = none := by simp [emergency]

inductive Remedy where
  | noOrder | hearingAndRestitution | hearingWithDiscretion
  deriving DecidableEq
def remedy (convicted section14B substantialHardship : Bool) : Remedy :=
  if !convicted then .noOrder else if section14B && substantialHardship then .hearingWithDiscretion
  else .hearingAndRestitution
theorem hardshipScope : remedy true false true = .hearingAndRestitution ∧
    remedy true true true = .hearingWithDiscretion ∧
    remedy true true false = .hearingAndRestitution := by decide
end MAOrder
#print axioms MAOrder.salyer
#print axioms MAOrder.knowledgeRequired
#print axioms MAOrder.reasonableAlarm
#print axioms MAOrder.countermanChangesTest
#print axioms MAOrder.riskNecessary
#print axioms MAOrder.hijackEffect
#print axioms MAOrder.publicAlarmAmbiguity
#print axioms MAOrder.noAlarmNecessary
#print axioms MAOrder.protectedSpeech
#print axioms MAOrder.wotan
#print axioms MAOrder.mixedPurpose
#print axioms MAOrder.separateLanguage
#print axioms MAOrder.cannotSubstituteCaused
#print axioms MAOrder.automatedInsufficient
#print axioms MAOrder.doubleThreshold
#print axioms MAOrder.oneDispatch
#print axioms MAOrder.noGeneralIntent
#print axioms MAOrder.hardshipScope
