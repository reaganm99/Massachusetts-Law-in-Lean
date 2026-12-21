import Covered
namespace MASpeech
inductive Count where
  | a | b | c | d | other
  deriving DecidableEq
def inD (charge : Count) := charge == .b || charge == .c || charge == .d

structure Youth where
  newLawApplies : Bool := true
  ageAtOffense : Nat := 17
  visual31 : Bool := true
  juvenile : Bool := true
  soleSelf : Bool := false
  onlyOneDepicted : Bool := true
  subjectAge : Nat := 16
  voluntaryKnowingCreation : Bool := true
  voluntaryKnowingProvisionBySubject : Bool := true
  noOtherDisclosure : Bool := true
  knowing : Bool := true
  designatedRecipient : Bool := false
  report : Bool := false
  access : Bool := false
  withinRole : Bool := false

def affirmative (count : Count) (y : Youth) := y.newLawApplies && y.juvenile && y.visual31 &&
  (count == .a || inD count) && (y.soleSelf || (decide (y.ageAtOffense < 18) && y.onlyOneDepicted &&
  decide (16 ≤ y.subjectAge) && y.voluntaryKnowingCreation &&
  y.voluntaryKnowingProvisionBySubject && y.noOtherDisclosure))
def safeCommunication (y : Youth) :=
  y.knowing && y.designatedRecipient && (y.report || (y.access && y.withinRole))

structure Grounds where
  bDistribution : Bool := false
  bPossession : Bool := false
  cPurchaseOrPossession : Bool := true
def baseD (y : Youth) (g : Grounds) := y.newLawApplies && decide (y.ageAtOffense < 18) && y.visual31 &&
  ((g.bDistribution && !safeCommunication y) || g.bPossession || g.cPurchaseOrPossession)
def screenedD (y : Youth) (g : Grounds) := baseD y g && !affirmative .d y
def juvenileRoute (y : Youth) (g : Grounds) :=
  screenedD y g && y.juvenile && decide (12 ≤ y.ageAtOffense)
def distributionOnly : Grounds := {bDistribution := true,cPurchaseOrPossession := false}
def reportOnly : Youth := {report := true,designatedRecipient := true,noOtherDisclosure := false}
theorem changed2024 : affirmative .a {} = true ∧ affirmative .a {newLawApplies := false} = false ∧
    inD .a = false := by decide
theorem independentDefense :
    affirmative .b {subjectAge := 15} = false ∧ affirmative .b {subjectAge := 15,soleSelf := true} = true := by decide
theorem exact16 : affirmative .c {} = true ∧ affirmative .c {noOtherDisclosure := false} = false := by decide
theorem accessRole : safeCommunication {access := true,designatedRecipient := true} = false ∧
    safeCommunication {access := true,designatedRecipient := true,withinRole := true} = true := by decide
theorem limitedReporting :
    baseD reportOnly distributionOnly = false ∧ baseD reportOnly {} = true := by decide
theorem ageScreen : juvenileRoute {reportOnly with ageAtOffense := 11} {} = false ∧
    juvenileRoute {reportOnly with ageAtOffense := 12} {} = true := by decide

inductive Route where
  | outside | stayBefore | probationAfter | consultCounsel | judicialReview
  deriving DecidableEq
def diversion (count : Count) (coveredAllegation arraigned writtenObjection consulted : Bool) : Route :=
  if !inD count || !coveredAllegation then .outside
  else if writtenObjection then .judicialReview
  else if !arraigned then .stayBefore else if consulted then .probationAfter else .consultCounsel
inductive Result where
  | pending | hearing | restoreAndArraign | restore | reportCompletion
  deriving DecidableEq
def progress (arraigned completion failureFound onMotion opportunity : Bool) : Result :=
  if completion then .reportCompletion else if !failureFound then .pending
  else if arraigned then .restore else if onMotion && !opportunity then .hearing else .restoreAndArraign

theorem routeTiming : diversion .b true false false false = .stayBefore ∧
    diversion .c true true false true = .probationAfter ∧ diversion .a true false false false = .outside := by decide
theorem objectionNotVeto : diversion .d true false true true = .judicialReview := by decide
theorem motionGuarantee :
    progress false false true true false = .hearing ∧ progress false false true true true = .restoreAndArraign := by decide
theorem afterArraignment : progress true false true false false = .restore := by decide
def excluded54B (refusal objection assessment eligibilityStatement : Bool) :=
  refusal || objection || assessment || eligibilityStatement
def nondisclosure54B (childDisclosureDuringDiversion criminalUseChildOrCodefendant : Bool) :=
  childDisclosureDuringDiversion && criminalUseChildOrCodefendant
structure Consequences where
  waiveRegistration : Bool
  barTransmission : Bool
  exclude100J : Bool
  expungementEligible : Bool
  deriving DecidableEq
def outcomes (count : Count) (adjudicated : Bool) : Option Consequences :=
  if count == .d && adjudicated then some ⟨true,true,true,true⟩ else none
theorem adjudicationSpecific : outcomes .d true = some ⟨true,true,true,true⟩ ∧
    outcomes .c true = none ∧ outcomes .d false = none := by decide
def reportG (mmdd offices : Nat) (complete deidentified : Bool) :=
  decide (mmdd ≤ 215 ∧ offices = 11) && complete && deidentified
theorem reporting : reportG 215 11 true true = true ∧ reportG 216 11 true true = false ∧
    reportG 215 11 true false = false := by decide
end MASpeech
#print axioms MASpeech.changed2024
#print axioms MASpeech.independentDefense
#print axioms MASpeech.exact16
#print axioms MASpeech.accessRole
#print axioms MASpeech.limitedReporting
#print axioms MASpeech.ageScreen
#print axioms MASpeech.routeTiming
#print axioms MASpeech.objectionNotVeto
#print axioms MASpeech.motionGuarantee
#print axioms MASpeech.afterArraignment
#print axioms MASpeech.adjudicationSpecific
#print axioms MASpeech.reporting
