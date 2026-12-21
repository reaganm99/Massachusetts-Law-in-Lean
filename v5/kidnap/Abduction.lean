import Custody
namespace MAKid

-- Closed facts only. For §26B this record describes the intended deprivation.
structure Conduct where
  unauthorized : Bool
  restrainedInMA : Bool
  forced : Bool
  secret : Bool
  againstWill : Bool
  carriedOrSentOut : Bool
  seizedAndConfined : Bool
  inveigledWithRestraint : Bool
  purposeSecretInMAAgainstWill : Bool
  purposeExportAgainstWill : Bool
  purposeServiceAgainstWill : Bool

def simple (x : Conduct) := x.unauthorized &&
  ((x.restrainedInMA && (x.forced || x.secret) && x.againstWill) ||
   (x.forced && x.carriedOrSentOut) ||
   (((x.forced && x.seizedAndConfined) || x.inveigledWithRestraint) &&
    (x.purposeSecretInMAAgainstWill || x.purposeExportAgainstWill || x.purposeServiceAgainstWill)))

def confined : Conduct :=
  ⟨true,true,false,true,true,false,false,false,false,false,false⟩
def tricked := {confined with
  restrainedInMA := false
  inveigledWithRestraint := true
  purposeServiceAgainstWill := true}

theorem no_specific_purpose_first : simple confined = true := by decide
theorem second_without_local_restraint :
    simple {confined with restrainedInMA := false, forced := true, carriedOrSentOut := true} = true := by decide
theorem trick_requires_purpose : simple tricked = true ∧
    simple {tricked with purposeServiceAgainstWill := false} = false := by decide
theorem authority_blocks_all (x : Conduct) (h : x.unauthorized = false) : simple x = false := by
  simp [simple,h]

def sexual265 : List String :=
  ["13B","13B1/2","13B3/4","13F","13H","22","22A","22B","22C","23","23A","23B","24","24B"]
structure Injury where
  bodily : Bool
  permanentDisfigurement : Bool
  protractedLossOrImpairment : Bool
  substantialDeathRisk : Bool
def serious (x : Injury) := x.bodily &&
  (x.permanentDisfigurement || x.protractedLossOrImpairment || x.substantialDeathRisk)
structure Abduction where
  conduct : Conduct
  age : Nat
  parentTakingCustody : Bool
  extortionIntent : Bool
  firearm121 : Bool
  dangerousWeapon : Bool
  resultingInjury : Injury
  assaultsAgainstVictim : List String

def extort (x : Abduction) := simple x.conduct && x.extortionIntent
def gun (x : Abduction) := simple x.conduct && x.firearm121 &&
  !(x.parentTakingCustody && decide (x.age < 18))
def gunExtort (x : Abduction) := extort x && x.firearm121
def armedInjury (x : Abduction) := simple x.conduct && x.dangerousWeapon && serious x.resultingInjury
def armedSex (x : Abduction) := simple x.conduct && x.dangerousWeapon &&
  x.assaultsAgainstVictim.any (sexual265.contains ·)
def child (x : Abduction) := simple x.conduct && decide (x.age < 16) && !x.parentTakingCustody

def armed : Abduction :=
  ⟨confined,15,false,true,true,true,⟨true,false,true,false⟩,["13B1/2"]⟩
def parent := {armed with parentTakingCustody := true}
theorem exceptions_local : child parent = false ∧ gun parent = false ∧
    simple parent.conduct = true ∧ gunExtort parent = true := by decide
theorem parent_boundary (a : Nat) : gun {parent with age := a} = true ↔ 18 ≤ a := by
  simp [gun,parent,armed,simple,confined]
theorem child_boundary (a : Nat) : child {armed with age := a} = true ↔ a < 16 := by
  simp [child,armed,simple,confined]
theorem independent_armed : armedInjury {armed with assaultsAgainstVictim := []} = true ∧
    armedSex {armed with resultingInjury := ⟨false,false,false,false⟩} = true := by decide
theorem weapon_needed : armedSex {armed with dangerousWeapon := false, firearm121 := false} = false := by decide
theorem list_specific : armedSex {armed with assaultsAgainstVictim := ["13A"]} = false := by decide

structure Substance where
  applied : Bool
  administered : Bool
  causedTaking : Bool
  toStupefy : Bool
  toOverpower : Bool
  intendedOffense : Conduct
  extortionIntent : Bool
def drug (x : Substance) := (x.applied || x.administered || x.causedTaking) &&
  (x.toStupefy || x.toOverpower) && simple x.intendedOffense
def drugExtort (x : Substance) := drug x && x.extortionIntent
def dosed : Substance := ⟨false,false,true,true,false,tricked,true⟩
theorem purpose_not_delivery : drug {dosed with causedTaking := false} = false ∧
    drug {dosed with toStupefy := false} = false := by decide
theorem aggravationB (x : Substance) (h : drugExtort x = true) : drug x = true := by
  exact (Bool.and_eq_true _ _ |>.mp h).1

end MAKid

#print axioms MAKid.no_specific_purpose_first
#print axioms MAKid.second_without_local_restraint
#print axioms MAKid.trick_requires_purpose
#print axioms MAKid.authority_blocks_all
#print axioms MAKid.exceptions_local
#print axioms MAKid.parent_boundary
#print axioms MAKid.child_boundary
#print axioms MAKid.independent_armed
#print axioms MAKid.weapon_needed
#print axioms MAKid.list_specific
#print axioms MAKid.purpose_not_delivery
#print axioms MAKid.aggravationB
