import Std
namespace MA.District
-- Restricted relation of the *duplicated* explicit block numbers, not a map of boundaries.
inductive Seat where | fourthM | seventhM | nineteenthW deriving DecidableEq
def six : List Nat := [250173839041004,250173839041005,250173839041006,250173839041010,250173839042009,250173839042010]
def lastBlock : Nat := 250173839021018
def seats (b : Nat) : List Seat :=
 if b ∈ six then [.fourthM,.seventhM] else if b = lastBlock then [.seventhM,.nineteenthW] else []
theorem distinctSeven : (lastBlock :: six).Nodup ∧ six.length = 6 := by decide
theorem multiplicity (b : Nat) : (seats b).length = 2 ↔ b ∈ lastBlock :: six := by
 unfold seats
 by_cases h : b ∈ six <;> by_cases e : b = lastBlock <;> simp_all
theorem cannotFlatten (f : Nat → Seat) (b : Nat) (h : b ∈ lastBlock :: six) :
 ¬ ∀ s ∈ seats b, f b = s := by
 intro hf
 have len := (multiplicity b).mpr h
 unfold seats at hf len
 split at hf
 · have eq := (hf .fourthM (by simp)).symm.trans (hf .seventhM (by simp))
   contradiction
 · split at hf
   · have eq := (hf .seventhM (by simp)).symm.trans (hf .nineteenthW (by simp))
     contradiction
   · split at len <;> simp_all
theorem witness : seats 250173839021018 = [.seventhM,.nineteenthW] := by decide

#print axioms MA.District.distinctSeven
#print axioms MA.District.multiplicity
#print axioms MA.District.cannotFlatten
#print axioms MA.District.witness
end MA.District
