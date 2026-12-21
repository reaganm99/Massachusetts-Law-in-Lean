import Std
namespace MA.HealthRegs

def affiliate100 (direct indirect sharedControl : Bool) :=
  direct || indirect || sharedControl
theorem partialControl : affiliate100 false true false = true ∧
    affiliate100 false false true = true ∧ affiliate100 false false false = false := by decide
def letter124 (covered opted request voteEvidence quantity consignee : Bool) : Option Bool :=
  if covered && opted then some (request && voteEvidence && quantity && consignee) else none
theorem voteEvidence : letter124 true true true false true true = some false ∧
    letter124 true false true true true true = none ∧ letter124 true true true true true true = some true := by decide
def director145 (physician board candidate significant : Bool) (training experience : Nat) :=
  physician && (board || candidate) && significant && decide (training ≥ 1 ∨ experience ≥ 2)
theorem alternativeExperience : director145 true false true true 0 2 = true ∧
    director145 true true false false 1 2 = false ∧ director145 true true false true 0 1 = false := by decide
def partnership158 (general limited : Bool) (basisPoints : Nat) :=
  general || (limited && decide (basisPoints ≥ 500))
theorem deeming : partnership158 true false 0 = true ∧
    partnership158 false true 499 = false ∧ partnership158 false true 500 = true := by decide
def classroom156 (compliant : Bool) (longest : Nat) := compliant && decide (50 ≤ longest)
theorem classBreak : classroom156 true (max 25 25) = false ∧ classroom156 false 50 = false ∧
    classroom156 true 50 = true := by decide
def ems173 (primaryActivated emergency911 localEquivalent : Bool) :=
  primaryActivated && (emergency911 || localEquivalent)
theorem localDispatch : ems173 true false true = true ∧ ems173 false true false = false := by decide
def accredited180 (federallyRecognized departmentEquivalent : Bool) :=
  federallyRecognized || departmentEquivalent
theorem equivalentApproval : accredited180 false true = true ∧ accredited180 false false = false := by decide
def entrant200 (entry transfer withinPriorYear : Bool) (afterEntry : Option Nat) : Option Bool :=
  if entry || transfer then some (withinPriorYear || afterEntry.any (· ≤ 30)) else none
theorem transferGate : entrant200 false true false (some 31) = some false ∧
    entrant200 false true true none = some true ∧ entrant200 true false false (some 30) = some true := by decide
def committees215 (regionalUpperOnly feeder shareChief : Bool) :=
  (regionalUpperOnly && feeder,shareChief)
theorem distinctOptions : committees215 true true false = (true,false) ∧
    committees215 false true true = (false,true) := by decide
inductive Catch where | bait | otherFish | nonBaitBottom | lobster | shell
inductive Area where | north | middle | south
def barred260 : Area → Catch → Bool
  | .north,.bait => false
  | .north,_ => true
  | _,.lobster => true
  | .middle,.nonBaitBottom => true
  | _,_ => false
theorem zones : (∀ a, barred260 a .lobster = true) ∧ barred260 .north .bait = false ∧
    barred260 .middle .nonBaitBottom = true ∧ barred260 .south .nonBaitBottom = false := by
  constructor
  · intro a; cases a <;> rfl
  · decide
def abstractor302 (departmentAgent authorized : Bool) := departmentAgent && authorized
theorem delegatedAccess : abstractor302 true false = false ∧ abstractor302 true true = true := by decide
def certificate315 (received maOfficial deathJurisdiction viewed noFurther : Bool) :=
  received && (maOfficial || deathJurisdiction) && viewed && noFurther
theorem outOfState : certificate315 true false true true true = true ∧
    certificate315 true false true false true = false ∧ certificate315 true false false true true = false := by decide
def ceiling420 (total tall : Nat) := decide (total ≤ 4*tall)
theorem quarter : ceiling420 101 25 = false ∧ ceiling420 100 25 = true := by decide
def campsite440 (width base parking : Nat) (level : Bool) :=
  level && decide (25 ≤ width ∧ 1200 ≤ base ∧ 200 ≤ parking)
theorem noOffset : campsite440 25 1200 200 true = true ∧ campsite440 24 1600 200 true = false ∧
    campsite440 25 1300 100 true = false := by decide
def closure445 (failed applicableBoard department : Bool) := failed || applicableBoard || department
theorem independentClosure : closure445 false true false = true ∧ closure445 false false true = true ∧
    closure445 true false false = true := by decide
def outdoor661 (covered : Bool) (total clear highWalls : Nat) :=
  if covered then decide (total ≤ 2*clear) else decide (highWalls ≤ 2)
theorem presumption : outdoor661 true 100 50 3 = true ∧ outdoor661 true 101 50 1 = false ∧
    outdoor661 false 101 0 2 = true ∧ outdoor661 false 101 0 3 = false := by decide
def revise720 (listTwo necessary : Bool) := (listTwo,listTwo && necessary)
theorem distinguishAuthority : revise720 true false = (true,false) ∧ revise720 true true = (true,true) ∧
    revise720 false true = (false,false) := by decide
def provision722 (initiallyValid courtDeclares : Bool) (target tested : Nat) :=
  initiallyValid && !(courtDeclares && decide (target = tested))
def provision724 (initiallyValid competent invalid unconstitutional : Bool) (target tested : Nat) :=
  initiallyValid && !(competent && (invalid || unconstitutional) && decide (target = tested))
theorem preserveOthers (x y : Nat) (h : x ≠ y) (v : Bool) :
    provision722 v true x y = v ∧ provision724 v true false true x y = v := by
  simp [provision722,provision724,h]
def medication775 (age : Nat) (highSchool ged currentCna trained exam : Bool) :=
  decide (18 ≤ age) && (highSchool || ged) && currentCna && trained && exam
theorem aide : medication775 18 false true true true true = true ∧
    medication775 17 true true true true true = false ∧ medication775 18 true false true true false = false := by decide
end MA.HealthRegs
#print axioms MA.HealthRegs.partialControl
#print axioms MA.HealthRegs.voteEvidence
#print axioms MA.HealthRegs.alternativeExperience
#print axioms MA.HealthRegs.deeming
#print axioms MA.HealthRegs.classBreak
#print axioms MA.HealthRegs.localDispatch
#print axioms MA.HealthRegs.equivalentApproval
#print axioms MA.HealthRegs.transferGate
#print axioms MA.HealthRegs.distinctOptions
#print axioms MA.HealthRegs.zones
#print axioms MA.HealthRegs.delegatedAccess
#print axioms MA.HealthRegs.outOfState
#print axioms MA.HealthRegs.quarter
#print axioms MA.HealthRegs.noOffset
#print axioms MA.HealthRegs.independentClosure
#print axioms MA.HealthRegs.presumption
#print axioms MA.HealthRegs.distinguishAuthority
#print axioms MA.HealthRegs.preserveOthers
#print axioms MA.HealthRegs.aide
