import Std
namespace MAKid

-- §26A. One victim and one episode. Distinguish fact findings from proof sufficiency.
abbrev Fact := Option Bool
def both : Fact → Fact → Fact
  | some false, _ | _, some false => some false
  | some true, some true => some true
  | _, _ => none
def either : Fact → Fact → Fact
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none
def under (a : Option Nat) (k : Nat) := a.map (fun n => decide (n < k))

structure Custody where
  unauthorized : Fact
  relative : Fact
  age : Option Nat
  heldPermanentOrLong : Fact
  intendsPermanentOrLong : Fact
  tookFromCustodian : Fact
  enticedFromCustodian : Fact
  incompetent : Fact
  entrustedByLaw : Fact
  outsideTakeOrHold : Fact
  exposedToDanger : Fact
deriving Repr

def taken (x : Custody) := either x.tookFromCustodian x.enticedFromCustodian
def minorRoute (x : Custody) := both (both x.relative (under x.age 18))
  (either (either x.heldPermanentOrLong x.intendsPermanentOrLong) (taken x))
-- Last limb. Parameterize whether an additional actor restriction is satisfied.
def wardRoute (x : Custody) (actorGate : Fact) :=
  both actorGate (both (either x.incompetent x.entrustedByLaw) (taken x))
def basicA (x : Custody) (actorGate : Fact) :=
  both x.unauthorized (either (minorRoute x) (wardRoute x actorGate))
def aggravatedA (x : Custody) (actorGate : Fact) :=
  both (basicA x actorGate)
    (either (both (minorRoute x) x.outsideTakeOrHold) (both (taken x) x.exposedToDanger))

theorem both_true (x y : Fact) : both x y = some true ↔ x = some true ∧ y = some true := by
  cases x with
  | none => cases y with | none => decide | some v => cases v <;> decide
  | some u =>
    cases y with
    | none => cases u <;> decide
    | some v => cases u <;> cases v <;> decide

theorem either_true (x y : Fact) : either x y = some true ↔ x = some true ∨ y = some true := by
  cases x with
  | none => cases y with | none => decide | some v => cases v <;> decide
  | some u =>
    cases y with
    | none => cases u <;> decide
    | some v => cases u <;> cases v <;> decide

theorem aggravation_requires_basic (x : Custody) (g : Fact) (h : aggravatedA x g = some true) :
    basicA x g = some true := ((both_true _ _).mp h).1
theorem no_authority_no_inference (x : Custody) (g : Fact) (h : x.unauthorized = none) :
    aggravatedA x g ≠ some true := by
  intro a
  have e := ((both_true _ _).mp (aggravation_requires_basic x g a)).1
  simp [h] at e
theorem independent_grounds (x : Custody) (g : Fact) (h : basicA x g = some true) :
    aggravatedA x g = some true ↔
      (minorRoute x = some true ∧ x.outsideTakeOrHold = some true) ∨
      (taken x = some true ∧ x.exposedToDanger = some true) := by
  simp only [aggravatedA,both_true,either_true,h,true_and]
def family : Custody :=
  ⟨some true,some true,some 5,none,some true,some false,some false,some false,
    some false,some false,some false⟩
def outside := {family with outsideTakeOrHold := some true}
def risk := {family with tookFromCustodian := some true, exposedToDanger := some true}
def ward := {risk with age := some 35, relative := some false, entrustedByLaw := some true}

theorem intent_suffices_even_if_duration_unknown : basicA family none = some true ∧
    aggravatedA family none = some false := by decide
theorem duration_unresolved :
    basicA {family with intendsPermanentOrLong := some false} none = none := by decide
theorem outside_without_risk : aggravatedA outside none = some true := by decide
theorem risk_without_crossing : aggravatedA risk none = some true := by decide
theorem risk_alone_not_taken :
    aggravatedA {family with exposedToDanger := some true} none = some false := by decide
theorem taking_independent_of_duration :
    basicA {risk with heldPermanentOrLong := some false, intendsPermanentOrLong := some false} none
    = some true := by decide
theorem age_boundary_A : basicA {risk with age := some 18} none = some false := by decide
theorem ward_scope_open : aggravatedA ward none = none ∧
    aggravatedA ward (some true) = some true ∧ aggravatedA ward (some false) = some false := by decide

-- §§27 and 27A. County contacts concern the statutory victim in the given case.
structure County where
  committed : Bool
  confined : Bool
  held : Bool
  carried : Bool
  brought : Bool

def venueA (c : County) := c.committed || c.held || c.carried || c.brought
def venue (c : County) := venueA c || c.confined
def consentGate (consent juryFindsFreeOfFraudDuressThreats : Fact) :=
  both consent juryFindsFreeOfFraudDuressThreats
theorem county_inclusion (c : County) (h : venueA c = true) : venue c = true := by
  simp [venue,h]
theorem alleged_consent_only : consentGate (some true) none = none := by decide

-- Instruction 6.400 note 4 explicitly allows non-relatives on the ward route.
def ordinary26A (x : Custody) := basicA x (some true)
def felony26A (x : Custody) := aggravatedA x (some true)
theorem nonrelative_ward : felony26A ward = some true := by decide
theorem exposure_unresolved :
    felony26A {risk with exposedToDanger := none} = none := by decide
theorem authority_blocks_crossing :
    felony26A {outside with unauthorized := some false} = some false := by decide

end MAKid

#print axioms MAKid.both_true
#print axioms MAKid.either_true
#print axioms MAKid.aggravation_requires_basic
#print axioms MAKid.no_authority_no_inference
#print axioms MAKid.independent_grounds
#print axioms MAKid.intent_suffices_even_if_duration_unknown
#print axioms MAKid.duration_unresolved
#print axioms MAKid.outside_without_risk
#print axioms MAKid.risk_without_crossing
#print axioms MAKid.risk_alone_not_taken
#print axioms MAKid.taking_independent_of_duration
#print axioms MAKid.age_boundary_A
#print axioms MAKid.ward_scope_open
#print axioms MAKid.county_inclusion
#print axioms MAKid.alleged_consent_only
#print axioms MAKid.nonrelative_ward
#print axioms MAKid.exposure_unresolved
#print axioms MAKid.authority_blocks_crossing
