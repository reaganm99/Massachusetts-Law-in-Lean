import RateData
namespace MA.DME
inductive Formula where
 | fixed (tenThousandths : Nat)
 | adjusted (percent flat : Nat)
 | individual
 deriving Repr, DecidableEq
def decode (s : String) : Option (String × Formula) := do
 match s.splitOn " " with
 | [k,"F",n] => return (k,.fixed (← n.toNat?))
 | [k,"A",p,q] => return (k,.adjusted (← p.toNat?) (← q.toNat?))
 | [k,"I"] => return (k,.individual)
 | _ => none
def entries := (raw.splitOn "\n").filterMap decode
def lookup (k : String) := entries.lookup k
-- Output in millionths USD, no rounding rule invented.
def value (aac : Nat) : Formula → Option Nat
 | .fixed n => some (100*n)
 | .adjusted p q => some ((100+p)*aac+100*q)
 | .individual => none
def quote (k : String) (aac : Nat) := (lookup k).bind (value aac)
def withLimit (base : Nat) : Option Nat → Nat
 | none => base
 | some n => min base n
def purchase (usual schedule : Nat) (preferredInclHandling rebate : Option Nat) :=
 withLimit (withLimit (min usual schedule) preferredInclHandling) rebate
def pharmacy (designated online : Bool) (wholesale usual : Nat) : Option Nat :=
 if designated && online then some (min wholesale usual) else none
def admissible (aac catalogue retainedPromptDiscount : Nat) :=
 decide (aac ≤ catalogue ∧ retainedPromptDiscount * 100 ≤ 5 * aac)
theorem caps (u s p r : Nat) :
 purchase u s (some p) (some r) ≤ u ∧ purchase u s (some p) (some r) ≤ s ∧
 purchase u s (some p) (some r) ≤ p ∧ purchase u s (some p) (some r) ≤ r := by
 simp only [purchase,withLimit]; omega
theorem absent (u s : Nat) : purchase u s none none = min u s := by rfl
theorem noRound : value 0 (.fixed 26) = some 2600 := by decide
theorem monotone (a b p f : Nat) (h : a ≤ b) :
 (100+p)*a+100*f ≤ (100+p)*b+100*f := Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _
theorem special (a : Nat) :
 value a (.adjusted 20 80000) = some (120*a+8000000) := by rfl
theorem noImputation (a : Nat) : value a .individual = none := rfl
theorem prompt : admissible 10000 10000 500 ∧ ¬ admissible 10000 10000 501 := by decide
theorem separate : pharmacy true true 700 500 = some 500 ∧ pharmacy false true 700 500 = none := by decide
theorem modifiers : value 0 (.fixed 5100) ≠ value 0 (.fixed 6300) := by decide

#print axioms MA.DME.caps
#print axioms MA.DME.absent
#print axioms MA.DME.noRound
#print axioms MA.DME.monotone
#print axioms MA.DME.special
#print axioms MA.DME.noImputation
#print axioms MA.DME.prompt
#print axioms MA.DME.separate
#print axioms MA.DME.modifiers
end MA.DME
