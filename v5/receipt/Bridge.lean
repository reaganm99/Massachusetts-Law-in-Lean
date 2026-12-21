import Library
namespace MA.CrossCheck
open MA.Receive MA.Library
-- 'preceding section' in §61 is not normalized by numerical subtraction.
-- The applicable source has to be resolved before using this bar.
def bar61 (sourceConfirmed firstConviction simpleLarceny fullValueOfUnrestoredPaid : T) :=
  all [sourceConfirmed,firstConviction,simpleLarceny,fullValueOfUnrestoredPaid]
def removeState (b : Limits) (bar : T) : Option Limits :=
  if !(b.custodyMaxMonths.any fun x => x.1 == .state) then some b else
  match bar with
  | none => none
  | some false => some b
  | some true => some {b with custodyMaxMonths := b.custodyMaxMonths.filter fun x => x.1 != .state}
def commonReceiver (convictedKnowingReceipt previouslyConvictedLike : T)
    (distinctQualifyingConvictionsAtSameSitting : Option Nat) :=
  alt (joint convictedKnowingReceipt previouslyConvictedLike)
    (distinctQualifyingConvictionsAtSameSitting.map (fun n => decide (3 ≤ n)))
def commonOptions (trigger : T) : Option (Venue × Nat) :=
  if trigger == Y then some (.state,120) else none
-- §279:6 checks venue only. It is deliberately separate from the original statutory list.
def jailMaySubstitute (base : Limits) :=
  base.custodyMaxMonths.any fun x => x.1 == .correction
def correctionMaySubstitute (base : Limits) :=
  base.custodyMaxMonths.any fun x => x.1 == .jail
theorem restitutionAndClassification :
   removeState greater (bar61 Y Y Y Y) =
    some ⟨[(.correction,30)],none,500000,true⟩ ∧
   greater.custodyMaxMonths.contains (.state,60) = true := by decide
theorem unknownCitation : removeState greater (bar61 none Y Y Y) = none ∧
    removeState lesser none = some lesser := by decide
theorem commonCondition (k : Nat) :
    commonReceiver N N (some k) = Y ↔ 3 ≤ k := by
  by_cases h : 3 ≤ k <;> simp [h,commonReceiver,alt,joint,N,Y]
theorem noAggregation : commonOptions (commonReceiver N N (some 2)) = none ∧
   commonOptions (commonReceiver Y Y (some 1)) = some (.state,120) := by decide
theorem venueDistinct : jailMaySubstitute lesser = true ∧
    correctionMaySubstitute low = true ∧ jailMaySubstitute high = false := by decide

-- A proposed single-item fine is distinct from the replacement payment.
-- This is a range test conditioned on the overdue branch, not a total owed.
def inRange (maxCents : Nat) (fine : Nat) := decide (10000 ≤ fine ∧ fine ≤ maxCents)
def screen (applies : T) (upper : Nat) (proposed : Option Nat) : T :=
  if applies == Y then proposed.map (inRange upper) else none
def compare (applies : T) (proposed : Option Nat) :=
  (screen applies 100000 proposed,screen applies 50000 proposed)
def oneItem := overdue Y Y Y Y Y (.returned 31)
theorem disagreement (c : Nat) :
    compare oneItem (some c) = (Y,N) ↔ 50000 < c ∧ c ≤ 100000 := by
  change (some (decide (10000 ≤ c ∧ c ≤ 100000)), some (decide (10000 ≤ c ∧ c ≤ 50000))) =
    (some true,some false) ↔ _
  simp
  omega
theorem insufficientEvidence :
   compare (overdue Y Y Y none Y (.returned 31)) (some 75000) = (none,none) := by decide
theorem cap : compare oneItem (some 50000) = (Y,Y) ∧
  compare oneItem (some 50001) = (Y,N) ∧ compare oneItem (some 100001) = (N,N) := by decide
theorem noPolicyFromSameTotal : compare oneItem (some 75000) = (Y,N) ∧
   singleItemFine 50000 ∧ amount (some 20000) (some 5000) = some 25000 := by
  refine ⟨by decide, ?_, by decide⟩
  unfold singleItemFine
  omega
-- A one-item comparison cannot be applied to separate fines for two items.
theorem twoItems : singleItemFine 37500 ∧ 37500+37500 = 75000 ∧ ¬singleItemFine 75000 := by
  unfold singleItemFine; omega
end MA.CrossCheck
#print axioms MA.CrossCheck.restitutionAndClassification
#print axioms MA.CrossCheck.unknownCitation
#print axioms MA.CrossCheck.commonCondition
#print axioms MA.CrossCheck.noAggregation
#print axioms MA.CrossCheck.venueDistinct
#print axioms MA.CrossCheck.disagreement
#print axioms MA.CrossCheck.insufficientEvidence
#print axioms MA.CrossCheck.cap
#print axioms MA.CrossCheck.noPolicyFromSameTotal
#print axioms MA.CrossCheck.twoItems
