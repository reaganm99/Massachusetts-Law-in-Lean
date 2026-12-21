import Std
namespace MASpeech

structure Privacy where
  adults : Bool := true
  consent : Bool := true
  intendedExposure : Bool := false
  recklessExposure : Bool := false
  potentiallyOffendedObserver : Bool := false
  publicAddress : Bool := false
  humanPredicate34 : Bool := true
  animalPredicate34 : Bool := false
  otherPerson : Bool := true
  statutoryAct35 : Bool := true
def publicTest (x : Privacy) := (x.intendedExposure || x.recklessExposure) && x.potentiallyOffendedObserver
-- Return an unresolved result for affected minors, outside the adult rule.
def adultTest (x : Privacy) : Option Bool :=
  if !x.adults then none else some (!x.consent || publicTest x)
def s34 (x : Privacy) : Option Bool :=
  if x.animalPredicate34 then some true else if x.humanPredicate34 then adultTest x else some false
def s35 (x : Privacy) : Option Bool :=
  if x.statutoryAct35 && x.otherPerson then adultTest x else some false
def exposed : Privacy := {recklessExposure := true,potentiallyOffendedObserver := true}
theorem privateConsenting : s34 {} = some false ∧ s35 {} = some false := by decide
theorem nonconsent : s35 {consent := false} = some true := by decide
theorem notAddress : s35 {publicAddress := true} = some false ∧ s35 exposed = some true := by decide
theorem noAnimalExtension : s34 {humanPredicate34 := false,animalPredicate34 := true} = some true := by decide
theorem conflictOutsideAdults : s35 {adults := false} = none := by decide

inductive Grade where
  | base | higher
  deriving DecidableEq
def child35A (ageOfOther prior : Nat) (actorOver18 : Option Bool)
    (statutoryAct _consent _public : Bool) : Option (Option Grade) :=
  if !statutoryAct || ageOfOther ≥ 16 then some none
  else if prior == 0 then some (some .base)
  else actorOver18.map fun over => some (if over then .higher else .base)
theorem benoit (age prior : Nat) (status : Option Bool) (act p q : Bool) :
    child35A age prior status act p q = child35A age prior status act false false := rfl
theorem ageLimit : child35A 16 1 (some true) true false false = some none ∧
    child35A 15 1 (some true) true false false = some (some .higher) := by decide
theorem notAnyRepeat : child35A 15 1 (some false) true false false = some (some .base) ∧
    child35A 15 1 none true false false = none := by decide
theorem noStatusFirst : child35A 15 0 none true true false = some (some .base) := by decide

structure Religion where
  willful : Bool := true
  clauseOne : Bool := true
  clauseTwo : Bool := false
  clauseThree : Bool := false
  protectedViewpoint : Bool := true
  worshipAssembly : Bool := false
  interrupted : Bool := false
  disturbed : Bool := false
  constitutionalReview38 : Option Bool := none
def literal36 (x : Religion) := x.willful && (x.clauseOne || x.clauseTwo || x.clauseThree)
def reviewed36 (x : Religion) : Option Bool :=
  if !literal36 x || x.protectedViewpoint then some false else none
def literal38 (x : Religion) := x.willful && x.worshipAssembly && (x.interrupted || x.disturbed)
def reviewed38 (x : Religion) := if literal38 x then x.constitutionalReview38 else some false
def disruption : Religion := {clauseOne := false,protectedViewpoint := false,worshipAssembly := true,disturbed := true,constitutionalReview38 := some true}

theorem speechAlone : literal36 {} = true ∧ reviewed36 {} = some false ∧ literal38 {} = false := by decide
theorem distinct38 : literal36 disruption = false ∧ reviewed38 disruption = some true := by decide
theorem reserve36 (x : Religion) : reviewed36 x ≠ some true := by
  unfold reviewed36
  split <;> decide
theorem unresolved38 : reviewed38 {disruption with constitutionalReview38 := none} = none := by decide
theorem willfulness (x : Religion) : literal38 {x with willful := false} = false := by simp [literal38]
end MASpeech
#print axioms MASpeech.privateConsenting
#print axioms MASpeech.nonconsent
#print axioms MASpeech.notAddress
#print axioms MASpeech.noAnimalExtension
#print axioms MASpeech.conflictOutsideAdults
#print axioms MASpeech.benoit
#print axioms MASpeech.ageLimit
#print axioms MASpeech.notAnyRepeat
#print axioms MASpeech.noStatusFirst
#print axioms MASpeech.speechAlone
#print axioms MASpeech.distinct38
#print axioms MASpeech.reserve36
#print axioms MASpeech.unresolved38
#print axioms MASpeech.willfulness
