import Assault
/- M.G.L. c.265 §13K. A separate comparison provision. Do not import its
   protected class, bodily injury definition or duration threshold into §15A. -/
namespace MA15
structure Protected where
  years : Option Nat := none
  physicalOrMentalImpairment : Tri := none
  permanentOrLongTerm : Tri := none
  restrictsSelfCareOrProtection : Tri := none
def Protected.disability (p : Protected) :=
  p.physicalOrMentalImpairment ⋏ p.permanentOrLongTerm ⋏ p.restrictsSelfCareOrProtection
def Protected.covered (p : Protected) := atLeast 60 p.years ⋎ p.disability

structure CareEvidence where
  minor : Tri := none
  adjudicatedIncompetent : Tri := none
  reasonableAdverseHealthRiskFromFailure : Tri := none
  relative : Tri := none
  primarySubstantialAssistance : Tri := none
  guardianConservatorOrAttorneyInFact : Tri := none
  legalDutyToApplyEstateForNecessities : Tri := none
  bargainedPrimaryCareForBenefit : Tri := none
  voluntaryPrimaryCare : Tri := none
  livesThereOrRegularlyPresent : Tri := none
  reasonToBelieveReliedUpon : Tri := none
  responsibilityEstablishedSeparately : Tri := none
def CareEvidence.mayInfer (p : CareEvidence) :=
  let family := p.relative ⋏ p.primarySubstantialAssistance
  let fiduciary := p.guardianConservatorOrAttorneyInFact ⋏ p.legalDutyToApplyEstateForNecessities
  let voluntary := p.voluntaryPrimaryCare ⋏ (p.livesThereOrRegularlyPresent ⋎ p.reasonToBelieveReliedUpon)
  neg (p.minor ⋎ p.adjudicatedIncompetent) ⋏ p.reasonableAdverseHealthRiskFromFailure ⋏
    (family ⋎ fiduciary ⋎ p.bargainedPrimaryCareForBenefit ⋎ voluntary)
def CareEvidence.established (p : CareEvidence) :=
  neg (p.minor ⋎ p.adjudicatedIncompetent) ⋏ p.reasonableAdverseHealthRiskFromFailure ⋏
  p.responsibilityEstablishedSeparately

-- The factual impairment is evaluated under the separate §13K(a) definition.
-- The statute gives non-exhaustive examples. Medical characterization is an input.
structure KInjury where
  bodilyUnder13K : Tri := none
  consequences : Outcome := {}
  impairmentProtracted : Tri := none
def KInjury.severe (x : KInjury) :=
  x.bodilyUnder13K ⋏ (x.consequences.permanentDisfigurement ⋎
    (x.consequences.impairment ⋏ x.impairmentProtracted) ⋎ x.consequences.substantialRiskOfDeath)
-- Inputs concern a particular act or omission. Do not join predicates across acts.
structure Conduct where
  wouldOtherwiseBeWantonOrReckless : Tri := none
  directedByCompetentProtectedPerson : Tri := none
  soleBasisPrayerInsteadOfMedical : Tri := none
  conformsToEstablishedReligiousTradition : Tri := none
  competentDirectionOrProperHealthProxy : Tri := none
def Conduct.bar (p : Conduct) :=
  p.directedByCompetentProtectedPerson ⋎
    (p.soleBasisPrayerInsteadOfMedical ⋏ p.conformsToEstablishedReligiousTradition ⋏
     p.competentDirectionOrProperHealthProxy)
def Conduct.qualifies (p : Conduct) := p.wouldOtherwiseBeWantonOrReckless ⋏ neg p.bar
structure AbusePath where
  harmfulOrSubstantialLikelihood : Tri := none
  physicalContact : Tri := none
  failureNecessaryTreatmentOrServices : Tri := none
  medicationTreatmentIsolationRestraint : Tri := none
def AbusePath.matches (p : AbusePath) :=
  p.harmfulOrSubstantialLikelihood ⋏ (p.physicalContact ⋎ p.failureNecessaryTreatmentOrServices ⋎
    p.medicationTreatmentIsolationRestraint)
structure KCase where
  person : Protected := {}
  caretaker : CareEvidence := {}
  culpability : Conduct := {}
  directBattery : Tri := none
  directBatteryCausedInjury : Tri := none
  permittedInjury : Tri := none
  permittedOtherBatteryCausingInjury : Tri := none
  injury : KInjury := {}
  ownAbuse : AbusePath := {}
  permittedAnotherAbuse : AbusePath := {}
inductive KBranch where | aHalf | b | c | d | dHalf | e deriving DecidableEq, Repr
def kMatch (x : KCase) (k : KBranch) :=
  let role := x.caretaker.established ⋏ x.culpability.qualifies
  let permit := role ⋏ (x.permittedInjury ⋎ x.permittedOtherBatteryCausingInjury)
  let injury := x.directBattery ⋏ x.directBatteryCausedInjury
  x.person.covered ⋏ (match k with
   | .aHalf => x.directBattery
   | .b => injury ⋏ x.injury.bodilyUnder13K
   | .c => injury ⋏ x.injury.severe
   | .d => permit ⋏ x.injury.bodilyUnder13K
   | .dHalf => role ⋏ (x.ownAbuse.matches ⋎ x.permittedAnotherAbuse.matches)
   | .e => permit ⋏ x.injury.severe)
def kSanctions : KBranch → List Choice
 | .aHalf => alternatives 36 1000
 | .b => alternatives 60 1000
 | .c => alternatives 120 5000
 | .d => alternatives 60 5000
 | .dHalf => alternatives 36 5000
 | .e => alternatives 120 10000
def kPenalty (x : KCase) (k : KBranch) :=
  match kMatch x k with
  | some true => some (kSanctions k)
  | some false => some []
  | none => none

def younger : Protected := ⟨some 59,some true,some true,some true⟩
def impairmentOnly : Outcome := ⟨some false,some true,some false,some false,some false⟩
def kin : CareEvidence :=
  { minor := some false, adjudicatedIncompetent := some false, reasonableAdverseHealthRiskFromFailure := some true,
    relative := some true, primarySubstantialAssistance := some true }
def prayer : Conduct := ⟨some true,some false,some true,some true,some true⟩
def riskCase : KCase :=
  { person := younger, caretaker := { kin with responsibilityEstablishedSeparately := some true },
    culpability := { prayer with soleBasisPrayerInsteadOfMedical := some false },
    injury := { bodilyUnder13K := some false },
    ownAbuse := { harmfulOrSubstantialLikelihood := some true, failureNecessaryTreatmentOrServices := some true } }
theorem disabledUnderSixty :
    kMatch { person := younger, directBattery := some true } .aHalf = some true ∧
    matchesBranch { adult with victimYears := younger.years } .a = some false := by decide
theorem shortImpairmentDoesNotSuffice :
    ({ younger with permanentOrLongTerm := some false } : Protected).covered = some false := by decide
theorem protractionDistinct :
    impairmentOnly.severe (some true) = some true ∧
    (KInjury.mk (some true) impairmentOnly (some false)).severe = some false ∧
    (KInjury.mk (some true) impairmentOnly none).severe = none := by decide
theorem inferenceNotFinding : kin.mayInfer = some true ∧ kin.established = none := by decide
theorem ineligibleCaretakers :
    ({ kin with minor := some true } : CareEvidence).established = some false ∧
    ({ kin with adjudicatedIncompetent := some true } : CareEvidence).mayInfer = some false := by decide
theorem soleBasis : prayer.qualifies = some false ∧
    ({ prayer with soleBasisPrayerInsteadOfMedical := some false } : Conduct).qualifies = some true ∧
    ({ prayer with competentDirectionOrProperHealthProxy := none } : Conduct).qualifies = none := by decide
theorem riskWithoutInjury :
    kMatch riskCase .dHalf = some true ∧ kMatch riskCase .d = some false ∧
    kMatch riskCase .e = some false := by decide
theorem directionException :
    kMatch { riskCase with culpability := { prayer with directedByCompetentProtectedPerson := some true } } .dHalf =
       some false := by decide
theorem menusDistinct :
    kSanctions .b ≠ kSanctions .d ∧ kSanctions .c ≠ kSanctions .e := by decide
end MA15
#print axioms MA15.disabledUnderSixty
#print axioms MA15.shortImpairmentDoesNotSuffice
#print axioms MA15.protractionDistinct
#print axioms MA15.inferenceNotFinding
#print axioms MA15.ineligibleCaretakers
#print axioms MA15.soleBasis
#print axioms MA15.riskWithoutInjury
#print axioms MA15.directionException
#print axioms MA15.menusDistinct
