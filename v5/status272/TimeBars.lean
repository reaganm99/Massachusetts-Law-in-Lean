import Std
namespace MAStatus

inductive Former where
  | adultery | fornication | fatal19 | nonfatal19 | notice20 | article21
  deriving DecidableEq
structure Archive where
  coveredConduct : Bool := true
  marriedA : Bool := false
  marriedB : Bool := false
  spouses : Bool := false
  intent19 : Bool := true
  unlawful : Bool := true
  resultingDeath : Bool := false
  knowingNotice : Bool := true
  coveredPurpose : Bool := true
  exempt21 : Bool := false
def archivedForm (f : Former) (a : Archive) := a.coveredConduct &&
  match f with
  | .adultery => (a.marriedA || a.marriedB) && !a.spouses
  | .fornication => !a.marriedA && !a.marriedB
  | .fatal19 => a.intent19 && a.unlawful && a.resultingDeath
  | .nonfatal19 => a.intent19 && a.unlawful && !a.resultingDeath
  | .notice20 => a.knowingNotice && a.unlawful && a.coveredPurpose
  | .article21 => a.coveredPurpose && !a.exempt21

inductive Review where
  | newConductBarred | invalidApplication | savingsReview | historicalOnly
  deriving DecidableEq
structure Timing where
  conductBeforeRepeal : Bool := false
  pendingAtRepeal : Bool := false
  penaltyIncurred : Bool := false
  unmarriedContraceptiveDiscrimination : Bool := false
def review (f : Former) (t : Timing) : Review :=
  if !t.conductBeforeRepeal then .newConductBarred
  else if f == .article21 && t.unmarriedContraceptiveDiscrimination then .invalidApplication
  else if t.pendingAtRepeal || t.penaltyIncurred then .savingsReview
  else .historicalOnly
theorem allRepealed (f : Former) (t : Timing) :
    review f {t with conductBeforeRepeal := false} = .newConductBarred := by simp [review]
theorem savedNotGreenlight :
    review .fatal19 {conductBeforeRepeal := true,pendingAtRepeal := true} = .savingsReview := by decide
theorem baird :
    review .article21 {conductBeforeRepeal := true,penaltyIncurred := true,unmarriedContraceptiveDiscrimination := true} =
    .invalidApplication := by decide
theorem different19 (a : Archive) :
    ¬ (archivedForm .fatal19 a = true ∧ archivedForm .nonfatal19 a = true) := by
  simp [archivedForm]
  grind
theorem legacyNotCurrent :
    archivedForm .adultery {marriedB := true} = true ∧ review .adultery {} = .newConductBarred := by decide

inductive Charge where
  | s1 | s2 | s3 | s4 | s4a | s4b | s6 | s7 | s8 | s12 | s13 | s15 | s16 | s17 | s22 | s24 | s25 | s26
  deriving DecidableEq
def special : Charge → Bool
  | .s2 | .s4 | .s6 => true
  | _ => false
def delayEligible : Charge → Bool
  | .s1 | .s2 | .s3 | .s4 | .s4a | .s4b | .s6 | .s7 | .s8 | .s12 | .s13 | .s17 | .s26 => true
  | _ => false
def corroborationPass (c : Charge) (oneWitnessOnly material : Bool) :=
  !(special c) || !oneWitnessOnly || material

-- All dates are externally calculated chronological ordinal dates, not numbers of years.
def start63 (c : Charge) (under16 : Bool) (act birthday : Nat) (reported : Option Nat) :=
  if delayEligible c && under16 then min birthday (reported.getD birthday) else act
def indictmentYears63 (c : Charge) : Nat := if c == .s17 then 10 else 6

structure Deadline where
  filed : Nat := 101
  firstAnniversary : Nat := 100
  delayedAnniversary : Nat := 130
  possibleExtension : Bool := false
  generalLastDay : Nat := 500
def timely (c : Charge) (d : Deadline) : Option Bool :=
  if special c then
    if d.filed ≤ d.firstAnniversary then some true
    else if d.possibleExtension && d.filed ≤ d.delayedAnniversary then none else some false
  else some (decide (d.filed ≤ d.generalLastDay))
def procedural (c : Charge) (d : Deadline) (one material : Bool) :=
  if corroborationPass c one material then timely c d else some false
theorem corroborationScope :
    corroborationPass .s4 true false = false ∧ corroborationPass .s4a true false = true ∧
    corroborationPass .s6 true true = true := by decide
theorem elevenInclusive : timely .s2 {filed := 100} = some true ∧ timely .s2 {} = some false := by decide
theorem elevenIndependent :
    procedural .s4 {filed := 100} true false = some false ∧
    procedural .s4 {filed := 101} true true = some false := by decide
theorem constructionQuestion : timely .s4 {possibleExtension := true} = none := by decide
theorem reportChoice : start63 .s17 true 1 500 (some 220) = 220 ∧
    start63 .s17 true 1 500 (some 600) = 500 ∧ start63 .s16 true 1 500 none = 1 := by decide
theorem term17 : indictmentYears63 .s17 = 10 ∧ indictmentYears63 .s16 = 6 := by decide
end MAStatus
#print axioms MAStatus.allRepealed
#print axioms MAStatus.savedNotGreenlight
#print axioms MAStatus.baird
#print axioms MAStatus.different19
#print axioms MAStatus.legacyNotCurrent
#print axioms MAStatus.corroborationScope
#print axioms MAStatus.elevenInclusive
#print axioms MAStatus.elevenIndependent
#print axioms MAStatus.constructionQuestion
#print axioms MAStatus.reportChoice
#print axioms MAStatus.term17
