import Penalty
namespace MASpeech
def oneB (x : B) : Nat := if chargeB .a x || chargeB .b x then 1 else 0
theorem dingleSameConduct :
    chargeB .a {classB := true} = true ∧ chargeB .b {classB := true} = true ∧
    oneB {classB := true} = 1 := by decide
theorem noDoubleByLabel (x : B) : oneB x ≤ 1 := by
  unfold oneB
  split <;> decide
def oldPrint28 (x : General) (actualMinor knowsMinor : Bool) :=
  harmful x.findings && x.distributed && x.awareOfCharacter && actualMinor && knowsMinor && !defenses x &&
    !x.parentalOrGuardian && !x.electronic
theorem jones : oldPrint28 {} true false = false ∧ oldPrint28 {} true true = true := by decide
def youthB (x : B) (y : Youth) := oneB x == 1 && !affirmative .b y
def youthC (x : C) (y : Youth) := if affirmative .c y then some false else chargeC x
theorem twoStatutes : chargeC {} = some true ∧ youthC {} {} = some false ∧
    youthB {} {noOtherDisclosure := false} = true := by decide
def knownRangeC (prior : Nat) (x : C) (y : Youth) : Option Limits :=
  if youthC x y == some true && !y.juvenile then some (limits (.classC prior)) else none
theorem noAutomaticAdultPenalty :
    knownRangeC 1 {} {noOtherDisclosure := false} = none ∧
    knownRangeC 1 {} {juvenile := false,ageAtOffense := 20} = some (limits (.classC 1)) := by decide
end MASpeech
#print axioms MASpeech.dingleSameConduct
#print axioms MASpeech.noDoubleByLabel
#print axioms MASpeech.jones
#print axioms MASpeech.twoStatutes
#print axioms MASpeech.noAutomaticAdultPenalty
