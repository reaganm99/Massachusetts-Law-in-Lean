import Property
/- c.266 §30(5),(6), §30A last paragraph. Legal availability of one path
   is kept separate from adjudication, general police powers and discretion.
   A supplied probable-cause predicate is scoped to that particular offense.
   Inputs must be independently verified and concern the same incident. -/
namespace MADepth.Protection
open MADepth.Criminal
open MADepth.Property
-- c.265 §13K(a), as incorporated in §30(5).
structure Impairment where
  permanent : Tri := none
  longTerm : Tri := none
  physical : Tri := none
  mental : Tri := none
  preventsOrRestrictsSelfCare : Tri := none
  preventsOrRestrictsSelfProtection : Tri := none
  deriving Repr
def disability (i : Impairment) :=
  joint [or3 i.permanent i.longTerm, or3 i.physical i.mental,
    or3 i.preventsOrRestrictsSelfCare i.preventsOrRestrictsSelfProtection]
def protectedOwner (years : Option Nat) (i : Impairment) :=
  or3 (years.map (fun n => decide (60 ≤ n))) (disability i)
-- Separate the ownership/§30 predicates, protected class and §30A exclusion.
def path5 (base shopSameEvent : Tri) (retail years : Option Nat) (i : Impairment) :=
  and3 (residual30 base shopSameEvent retail) (protectedOwner years i)
def fromFacts (f : Facts) (kinds : List Kind) (otherGround another : Tri)
    (retail years : Option Nat) (i : Impairment) :=
  and3 (ordinary f kinds otherGround another retail) (protectedOwner years i)
-- A special clause has its own threshold. No merging with §30(1) penalty options.
def over250 (value : Option Nat) := value.map (fun n => decide (25000 < n))
structure Choices where
  durations : List (Place × Nat)
  fineMaxCents : Nat
  fineWithCustodyAllowed : Bool
  deriving Repr, DecidableEq
def schedule (larger : Bool) : Choices :=
  if larger then ⟨[(.state,120),(.correction,30)],5000000,true⟩
  else ⟨[(.correction,30)],100000,true⟩
-- Combination allowed in the abstract. No claim as to attachment to a particular institution.
def choices (applies : Tri) (value : Option Nat) : Option Choices :=
  if applies == some true then (over250 value).map schedule else none
-- This denotes only the court's discretionary power. No amount is computed.
def restitutionPower (applies : Tri) := applies

-- Last sentence of §30A is represented as one sufficient statutory route.
-- No converse. The statement must allege a violation of this very section.
inductive Speaker where | merchant | employee | agent | other deriving Repr, DecidableEq
def qualifies : Speaker → Bool
  | .other => false
  | _ => true
def statementPath (speaker : Option Speaker) (alleges30A : Tri) :=
  and3 (speaker.map qualifies) alleges30A
def statutory30A (authorizedOfficer pcOther : Tri) (speaker : Option Speaker) (alleges30A : Tri) :=
  and3 authorizedOfficer (or3 pcOther (statementPath speaker alleges30A))
def statutory30 (authorizedOfficer pc30 : Tri) (value : Option Nat) :=
  and3 authorizedOfficer (and3 pc30 (over250 value))
-- pc30 already includes the applicable statutory qualifications. It cannot be
-- inferred from shoplifting probable cause, nor inferred from a conviction model.
def noDuration : Impairment := {permanent := some false, longTerm := some false}
def qualifying : Impairment :=
  {longTerm := some true, mental := some true, preventsOrRestrictsSelfProtection := some true}
theorem protectedByAge (n : Nat) (h : n ≥ 60) (i : Impairment) :
    protectedOwner (some n) i = some true := by
  simp [protectedOwner,h]
  cases disability i with
  | none => rfl
  | some x => cases x <;> rfl
theorem ageEdge : protectedOwner (some 59) noDuration = some false ∧
    protectedOwner (some 60) noDuration = some true := by decide
theorem alternativePath : protectedOwner none qualifying = some true ∧
    protectedOwner (some 59) qualifying = some true := by decide
theorem missingEffects : protectedOwner (some 59) { permanent := some true, physical := some true } = none := by decide
theorem blockedFive (n : Nat) (h : n < 25000) (age : Option Nat) (i : Impairment) :
    path5 (some true) (some true) (some n) age i = some false := by
  unfold path5
  rw [(exclusionRange n).mpr h]
  cases protectedOwner age i with
  | none => rfl
  | some b => cases b <;> rfl
theorem valueUnknown : choices (some true) none = none ∧ restitutionPower (some true) = some true := by decide
theorem ordinaryAndProtectedDiffer :
    high30 (some false) (some 25001) = some false ∧ over250 (some 25001) = some true := by decide
theorem optionsDiffer : choices (some true) (some 25000) = some (schedule false) ∧
    choices (some true) (some 25001) = some (schedule true) := by decide
theorem noForcedPermission : statutory30A (some false) (some true) (some .merchant) (some true) = some false := by decide
theorem speakerPath : statutory30A (some true) none (some .agent) (some true) = some true ∧
    statutory30A (some true) none (some .other) (some true) = none := by decide
theorem pcIncomplete : statutory30 (some true) none (some 25001) = none ∧
    statutory30 (some true) (some true) none = none := by decide
theorem separatePowers :
    statutory30 (some true) (some true) (some 25000) = some false ∧
    statutory30A (some true) (some true) none none = some true := by decide
-- Assume all non-monetary predicates for the respective threshold tests and
-- equal valuations, just for this comparison. Absence of a trigger is not a ban.
def gap (retail propertyValue : Nat) :=
  excludes30 (some true) (some retail) = some false ∧
  statutory30 (some true) (some true) (some propertyValue) = some false
theorem region (r v : Nat) : gap r v ↔ (25000 ≤ r ∧ v ≤ 25000) := by
  unfold gap
  by_cases h : r < 25000 <;> by_cases k : 25000 < v <;>
    simp [excludes30,under250,statutory30,over250,h,k,and3] <;> omega
theorem singleBoundary (n : Nat) : gap n n ↔ n = 25000 := by
  rw [region]
  omega
theorem distinctValues : gap 30000 24000 := by rw [region]; decide
theorem fullWitness :
    fromFacts witness [.chattel] none (some true) (some 24999) (some 60) {} = some false ∧
    fromFacts witness [.chattel] none (some true) (some 25000) (some 60) {} = some true := by decide
end MADepth.Protection
#print axioms MADepth.Protection.protectedByAge
#print axioms MADepth.Protection.ageEdge
#print axioms MADepth.Protection.alternativePath
#print axioms MADepth.Protection.missingEffects
#print axioms MADepth.Protection.blockedFive
#print axioms MADepth.Protection.valueUnknown
#print axioms MADepth.Protection.ordinaryAndProtectedDiffer
#print axioms MADepth.Protection.optionsDiffer
#print axioms MADepth.Protection.noForcedPermission
#print axioms MADepth.Protection.speakerPath
#print axioms MADepth.Protection.pcIncomplete
#print axioms MADepth.Protection.separatePowers
#print axioms MADepth.Protection.region
#print axioms MADepth.Protection.singleBoundary
#print axioms MADepth.Protection.distinctValues
#print axioms MADepth.Protection.fullWitness
