import Std
namespace MA.Enterprise
inductive Expense where
 | principal | interest | depreciation | incomeTax | retirement | commute | oldLoss
 | labor | repairs | stock | other
 deriving DecidableEq
-- Literal shared scope: a documented payment of principal on income-producing equipment.
def expresslyAllowed (identified covered : Bool) (e : Expense) :=
 identified && match e with
 | .principal | .interest => covered
 | .labor | .repairs | .stock => true
 | _ => false
def expresslyExcluded (covered : Bool) (e : Expense) :=
 match e with
 | .principal => covered
 | .depreciation | .incomeTax | .retirement | .commute | .oldLoss => true
 | _ => false
def satisfies (i c : Bool) (e : Expense) (deduct : Bool) : Prop :=
 (expresslyAllowed i c e = true → deduct = true) ∧
 (expresslyExcluded c e = true → deduct = false)
theorem overlap (i c : Bool) (e : Expense) :
 (expresslyAllowed i c e ∧ expresslyExcluded c e) ↔ i ∧ c ∧ e = .principal := by
 cases e <;> cases i <;> cases c <;> decide
theorem infeasible (i c : Bool) (e : Expense) :
 (¬ ∃ d, satisfies i c e d) ↔ i ∧ c ∧ e = .principal := by
 rw [← overlap]
 unfold satisfies
 cases expresslyAllowed i c e <;> cases expresslyExcluded c e <;> decide
instance (i c : Bool) (e : Expense) (d : Bool) : Decidable (satisfies i c e d) := by unfold satisfies; infer_instance
theorem interest : satisfies true true .interest true ∧ ¬ satisfies true true .interest false := by decide
def allowFirst (i c : Bool) (e : Expense) : Option Bool :=
 if expresslyAllowed i c e then some true else if expresslyExcluded c e then some false else none
def excludeFirst (i c : Bool) (e : Expense) : Option Bool :=
 if expresslyExcluded c e then some false else if expresslyAllowed i c e then some true else none
theorem dispute (i c : Bool) (e : Expense) :
 allowFirst i c e ≠ excludeFirst i c e ↔ i ∧ c ∧ e = .principal := by
 rw [← overlap]; unfold allowFirst excludeFirst
 cases expresslyAllowed i c e <;> cases expresslyExcluded c e <;> decide
-- gross and costs are measured over the same averaging period, cents. No fiscal rounding assumed.
def numerator (gross other principal : Nat) (deduct : Bool) : Int :=
 (gross : Int) - other - (if deduct then (principal : Int) else 0)
theorem exactEffect (g o p : Nat) :
 numerator g o p false - numerator g o p true = (p : Int) := by
 simp [numerator]; omega
theorem exampleEffect : numerator 120000 20000 60000 true = 40000 ∧
 numerator 120000 20000 60000 false = 100000 := by decide
def selfEmployment (anySelf rental commercialBoarder roomer : Bool) :=
 anySelf || rental || commercialBoarder || roomer
def rentalEarned (weeklyMinutes : Nat) := decide (1200 ≤ weeklyMinutes)
theorem classification : selfEmployment false true false false ∧
 ¬ rentalEarned 1199 ∧ rentalEarned 1200 := by decide
def farmAnnual (stable yearRound predictable : Bool) (months : Nat) :=
 stable && yearRound && predictable && decide (1 ≤ months ∧ months ≤ 12)
def schoolPeriod (renewableAnnual : Bool) (_paidMonths : Nat) :=
 if renewableAnnual then some 12 else none
theorem school : schoolPeriod true 9 = some 12 := by decide
theorem farm : farmAnnual true true true 12 ∧ ¬ farmAnnual true true true 13 := by decide

#print axioms MA.Enterprise.overlap
#print axioms MA.Enterprise.infeasible
#print axioms MA.Enterprise.interest
#print axioms MA.Enterprise.dispute
#print axioms MA.Enterprise.exactEffect
#print axioms MA.Enterprise.exampleEffect
#print axioms MA.Enterprise.classification
#print axioms MA.Enterprise.school
#print axioms MA.Enterprise.farm
end MA.Enterprise
