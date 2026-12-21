import Sanctions
namespace MA.Support
inductive Reading where | textOnly | assumeGrade2 | assumeNoStatutoryPunishment
inductive Answer where
 | outside
 | listed (grade2 grade3 : Bool)
 | unresolved
 | customRequired
 deriving DecidableEq, Repr

-- On the domain of §§1 and 15, classify all supported predicates.
-- Never decide how to merge multiple counts or punish the same conduct twice.
def resolve (r : Reading) (x : Facts) : Answer :=
 if tier2 x || tier3 x then .listed (tier2 x) (tier3 x)
 else if route 2163 x then
  match r with
  | .textOnly => .unresolved
  | .assumeGrade2 => .listed true false
  | .assumeNoStatutoryPunishment => .customRequired
 else .outside

theorem gapIff (x : Facts) : resolve .textOnly x = .unresolved ↔ uncovered x = true := by
 unfold resolve uncovered
 cases tier2 x <;> cases tier3 x <;> cases route 2163 x <;> decide
theorem differentReadings :
 resolve .textOnly isolated = .unresolved ∧ resolve .assumeGrade2 isolated = .listed true false ∧
 resolve .assumeNoStatutoryPunishment isolated = .customRequired := by decide
theorem independentReading (r : Reading) : resolve r income = .listed true false := rfl
theorem impossibleCollapse :
 ¬ ∃ f : Bool → Answer, ∀ x : Facts, f (route 2163 x) = resolve .textOnly x := by
 rintro ⟨f,h⟩
 have h1 : f true = .unresolved := h isolated
 have h2 : f true = .listed true false := h {isolated with abandoned := true}
 rw [h1] at h2
 contradiction

def general5 (convictedMisdemeanor imprisonment expressContrary : Bool) :=
 convictedMisdemeanor && imprisonment && !expressContrary
def forum2 (lastCommonResidence spouseResidence parentResidence : Bool) :=
 lastCommonResidence || spouseResidence || parentResidence
def juvenile2 (same119Allegations specifiedDistrict otherJurisdiction : Bool) :=
 (same119Allegations && specifiedDistrict,same119Allegations && !specifiedDistrict && otherJurisdiction)
def allocate3 (imposed part : Nat) (spouse actualSupporter treasuryForCommitted : Bool) :=
 decide (0 < part ∧ part ≤ imposed) && (spouse || actualSupporter || treasuryForCommitted)
def void6 (appears hasCivilOrder currentAbility enforceable complies : Bool) :=
 appears && (!(hasCivilOrder && currentAbility && enforceable) || complies)
def requireCoverage18A (reviewOrModify extendible employerOrOrg reasonableCost : Bool) :=
 reviewOrModify && extendible && (employerOrOrg || reasonableCost)
theorem default5 : general5 true true false ∧ ¬ general5 true true true := by decide
theorem lastCommon : forum2 true false false := by decide
theorem juvenile : juvenile2 true false true = (false,true) ∧ juvenile2 false true true = (false,false) := by decide
theorem allocation : allocate3 500 499 false true false ∧ ¬ allocate3 500 501 true true true := by decide
theorem noCivilDefault : void6 true true false true false ∧ ¬ void6 true true true true false := by decide
theorem independentAttendance (a b c d : Bool) : void6 false a b c d = false := rfl
theorem insurance : requireCoverage18A true true false true ∧ ¬ requireCoverage18A true false true true := by decide


#print axioms MA.Support.gapIff
#print axioms MA.Support.differentReadings
#print axioms MA.Support.independentReading
#print axioms MA.Support.impossibleCollapse
#print axioms MA.Support.default5
#print axioms MA.Support.lastCommon
#print axioms MA.Support.juvenile
#print axioms MA.Support.allocation
#print axioms MA.Support.noCivilDefault
#print axioms MA.Support.independentAttendance
#print axioms MA.Support.insurance
end MA.Support
