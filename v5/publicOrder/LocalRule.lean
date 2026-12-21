import Durations
namespace MA.PublicOrder

-- Ordinary valid birth dates on opposite sides of the bylaw boundary.
-- Calendar age is evaluated on December 21, 2026.
def calendarAge (birth asOf : Nat) :=
  asOf / 10000 - birth / 10000 - (if asOf % 10000 < birth % 10000 then 1 else 0)
def fixedAgeRule (n b d : Nat) := decide (calendarAge b d < n)
def earlier : Sale := ⟨20261221,19991231,20171231,20201231,true,false,true,true,true⟩
def later : Sale := {exampleSale with date := 20261221}

theorem sameAgeDifferentOutcome :
    calendarAge earlier.born earlier.date = 26 ∧ calendarAge later.born later.date = 26 ∧
    joined earlier = some false ∧ joined later = some true := by decide
theorem noFunctionOfAge (f : Nat → Bool) :
    ¬ (joined earlier = some (f (calendarAge earlier.born earlier.date)) ∧
       joined later = some (f (calendarAge later.born later.date))) := by
  change ¬ (some false = some (f 26) ∧ some true = some (f 26))
  cases f 26 <;> decide
theorem noSingleThreshold (n : Nat) :
    ¬ (joined earlier = some (fixedAgeRule n earlier.born earlier.date) ∧
       joined later = some (fixedAgeRule n later.born later.date)) := by
  exact noFunctionOfAge (fun age => decide (age < n))
theorem noPermissionInference :
    state6b later = false ∧ localInForce later = true ∧
    joined later = some true ∧ joined {later with brookline := false} = some false := by decide
theorem noAgeExpansionForGifts :
    let g := {later with sale := false, givesWithoutSale := true}
    localInForce g = false ∧
    state6b {g with born := 20080101,attained18 := 20260101,attained21 := 20290101} = true := by decide
theorem cohortNotStatePenalty :
    state6b later = false ∧ sample6c true false false true false false = false ∧
    localInForce later = true := by decide

#print axioms MA.PublicOrder.sameAgeDifferentOutcome
#print axioms MA.PublicOrder.noFunctionOfAge
#print axioms MA.PublicOrder.noSingleThreshold
#print axioms MA.PublicOrder.noPermissionInference
#print axioms MA.PublicOrder.noAgeExpansionForGifts
#print axioms MA.PublicOrder.cohortNotStatePenalty
end MA.PublicOrder
