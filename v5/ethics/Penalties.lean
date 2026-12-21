import Disclosure
namespace MAEth
inductive Band where
  | bribe | gratuity | conflict | secrecy | sworn
  deriving DecidableEq
structure Limits where
  stateMonths : Nat
  localMonths : Nat
  fine : Nat
  deriving DecidableEq
def limits : Band → Limits
  | .bribe => ⟨120,30,100000⟩
  | .gratuity => ⟨60,30,50000⟩
  | .conflict | .sworn => ⟨60,30,10000⟩
  | .secrecy => ⟨0,12,1000⟩

-- local means unspecified imprisonment for secrecy; otherwise jail or house.
def permits (b : Band) (state localMonths fine : Nat) :=
  let m := limits b
  decide (state ≤ m.stateMonths ∧ localMonths ≤ m.localMonths ∧ fine ≤ m.fine ∧
    (state = 0 ∨ localMonths = 0) ∧ 0 < state + localMonths + fine)

-- Compare the complaint manual's explicitly dated pre-2009 entry to current limits.
def historicalWitness : Limits := ⟨36,30,5000⟩
def aggregateGifts (sameSourceWithin365 commissionAggregates : Bool) (value other : Nat) :=
  if sameSourceWithin365 && commissionAggregates then value + other else value
theorem cannot_merge_templates :
    historicalWitness.stateMonths < (limits .bribe).stateMonths ∧
    historicalWitness.fine < (limits .bribe).fine := by decide
theorem aggregation_discretion :
    substantial (some (aggregateGifts true true 3000 2000)) = some true ∧
    substantial (some (aggregateGifts true false 3000 2000)) = some false := by decide
theorem local_still_available : permits .bribe 0 30 0 = true ∧ permits .bribe 0 31 0 = false := by decide
theorem alternative_terms (b : Band) (s l f : Nat) (h : permits b s l f = true) :
    s = 0 ∨ l = 0 := by simp [permits] at h; exact h.2.2.2.1
theorem penalties7 : permits .secrecy 60 0 0 = false ∧ permits .sworn 60 0 10000 = true := by decide
theorem gifts_distinct : permits .gratuity 60 0 50000 = true ∧ permits .conflict 60 0 50000 = false := by decide
theorem fine_only : permits .conflict 0 0 10000 = true ∧ permits .secrecy 0 0 1000 = true := by decide
end MAEth

#print axioms MAEth.cannot_merge_templates
#print axioms MAEth.aggregation_discretion
#print axioms MAEth.local_still_available
#print axioms MAEth.alternative_terms
#print axioms MAEth.penalties7
#print axioms MAEth.gifts_distinct
#print axioms MAEth.fine_only
