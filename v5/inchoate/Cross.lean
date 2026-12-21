import Accessories
namespace MA274
-- Partial evaluator for expressly displaced conspiracies. An established
-- chapter 94C §40 override is not an authorization to impose any particular term.
def conspiracy94 (a : Agreement) (purpose : Target) (means : List Target)
    (covered94 otherwiseSpecial : Tri) :=
  conspiracy a purpose means (covered94 ⋎ otherwiseSpecial)
def eligible94Component (a : Agreement) (purpose : Target) (means : List Target)
    (covered94 : Tri) (maxValue proposed : Option Nat) :=
  match conspiracy94 a purpose means covered94 (some false) with
  | .special => cap94C covered94 maxValue proposed
  | _ => none
-- c.266 §30(1): the general and enhanced branches differ for felony
-- classification, but both go to §6 Fourth. This asks only about the target.
def larcenyTarget (firearm : Tri) (valueCents : Option Nat) :=
  match firearm ⋎ valueCents.map (fun n => decide (120000 < n)) with
  | some true => Target.state 60
  | some false => .localOrFine
  | none => .unknown
def attempt30 (a : Attempt) (confirmed30 special : Tri) :=
  govern (a.elements ⋏ confirmed30) special (.general .fourth (attemptMenu .fourth))
-- Rolled-up §1 classification of the menu in the general provision alone.
def Menu.felonyUnderThisText (m : Menu) := m.stateMonths.isSome
theorem specificExclusion :
    conspiracy94 agreed (.state 36) [] (some true) none = .special ∧
    eligible94Component agreed (.state 36) [] (some true) (some 36) (some 60) = some false ∧
    conspiracy94 agreed (.state 36) [] none (some false) = .pending := by decide
theorem no94WithoutElements :
    eligible94Component { agreed with knowinglyJoined := some false } (.state 36) []
      (some true) (some 36) (some 12) = none := by decide
theorem targetBoundary :
    felony (larcenyTarget (some false) (some 120000)) = some false ∧
    felony (larcenyTarget (some false) (some 120001)) = some true ∧
    felony (larcenyTarget (some true) none) = some true := by decide
theorem sameLarcenyTier (f : Tri) (n : Option Nat) :
    generalAttempt (larcenyTarget f n) (some true) = .general .fourth (attemptMenu .fourth) := by
  unfold larcenyTarget
  split <;> rfl
theorem targetNotOffense :
    felony (.state 60) = some true ∧ (attemptMenu .fourth).felonyUnderThisText = false ∧
    (attemptMenu .second).felonyUnderThisText = true := by decide
theorem specialStillControls :
    attempt30 tried (some true) (some true) = .special ∧
    attempt30 tried (some true) (some false) = .general .fourth (attemptMenu .fourth) := by decide
theorem generalVersusProcurement :
    solicitation sought (.state 120) (some false) =
      .multiple [(.second,solicitationMenu .second),(.third,solicitationMenu .third)] ∧
    tier7 (.state 120) [] = .general .third (conspiracyMenu .third) := by decide
theorem purposeLifeDominates (xs : List Target) :
    tier7 .life xs = .general .first (conspiracyMenu .first) := by
  unfold tier7
  have h : exists7 (.life :: xs) .first = some true := by
    change either (some true) (exists7 xs .first) = some true
    cases exists7 xs .first with
    | none => rfl
    | some b => cases b <;> rfl
  simp [firstTrue,h]
theorem equalPenaltyThresholdsDistinct (n : Nat) (h : 60 ≤ n) (q : n < 120) :
    finiteText n = [.third] ∧ tier7 (.state n) [] = .general .third (conspiracyMenu .third) := by
  have z : ¬ n > 120 := by omega
  simp [finiteText, firstTrue,tier7,exists7,predicate7,z,h,Nat.not_le.mpr q,either]
end MA274
#print axioms MA274.specificExclusion
#print axioms MA274.no94WithoutElements
#print axioms MA274.targetBoundary
#print axioms MA274.sameLarcenyTier
#print axioms MA274.targetNotOffense
#print axioms MA274.specialStillControls
#print axioms MA274.generalVersusProcurement
#print axioms MA274.purposeLifeDominates
#print axioms MA274.equalPenaltyThresholdsDistinct
