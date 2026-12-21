import Std
namespace MAOrder

-- Statutory classes and authorizations are judicial input, never engineering tests.
structure Commerce where
  listed : Bool := true
  makesOrCauses : Bool := false
  sellsOrDisplays : Bool := true
  specifiedSportingClubCase : Bool := false

def text12 (x : Commerce) :=
  x.listed && (x.makesOrCauses || x.sellsOrDisplays) && !x.specifiedSportingClubCase

def enforce12 (x : Commerce) (adjudicated : Option Bool) :=
  if text12 x then adjudicated else some false

theorem noInferredValidity : enforce12 {} none = none := by decide
theorem noSimplePossession : text12 {sellsOrDisplays := false} = false := by decide
theorem sportsLimit (x : Commerce) : text12 {x with specifiedSportingClubCase := true} = false := by
  simp [text12]

def minorTransfer (age : Nat) (covered sale furnished parentGuardian adultInstructor : Bool) :=
  covered && decide (age < 18) && (sale || (furnished && !(parentGuardian || adultInstructor)))

theorem saleNotFurnishingException : minorTransfer 17 true true true true false = true ∧
    minorTransfer 17 true false true true false = false ∧
    minorTransfer 18 true true true false false = false := by decide

structure MinorCase where
  age : Nat := 17
  covered : Bool := true
  publicPossession : Bool := true
  adultPresent : Bool := false
  sportOrHunt : Bool := true
  permitOnPerson : Bool := false
  discharged : Bool := true
  statutoryWay : Bool := false

def publicB (x : MinorCase) := x.covered && decide (x.age < 18) && x.publicPossession &&
  !(x.adultPresent || (x.sportOrHunt && x.permitOnPerson))
def dischargeB (x : MinorCase) := x.covered && x.discharged &&
  (x.statutoryWay || (decide (x.age < 18) && !(x.adultPresent || x.sportOrHunt)))

theorem separate12B : publicB {} = true ∧ dischargeB {} = false := by decide
theorem allAges : dischargeB {age := 18, statutoryWay := true} = true := by decide

inductive RoadTier where
  | normalLoaded | higherLoaded | normalUnloaded | higherUnloaded
  deriving DecidableEq
structure Road where
  personalCarry : Bool := true
  publicWay : Bool := true
  covered : Bool := true
  legallyLoaded : Bool := true
  coveredCase : Bool := false
  largeA : Option Bool := some false
  largeB : Option Bool := some false
  statutoryConcurrence : Bool := false
  permittedCeremony : Bool := false
  publicServiceClass : Bool := false
  competentAuthorization : Bool := false
  dutyOrTraining : Bool := false
  lawfulHunt : Bool := false
  validLicense : Bool := false
  licensedGallery : Bool := false
  otherwiseExempt : Bool := false

def exemptD (r : Road) :=
  (r.publicServiceClass && r.competentAuthorization && r.dutyOrTraining) ||
  (r.lawfulHunt && r.validLicense) || r.licensedGallery || r.otherwiseExempt

-- outer none: class unresolved; inner none: no applicable branch
def road (r : Road) : Option (Option RoadTier) := do
  if !r.personalCarry || !r.publicWay || !r.covered || exemptD r then return none
  if r.legallyLoaded then
    return some (if ← r.largeA then .higherLoaded else .normalLoaded)
  if r.coveredCase || r.permittedCeremony then return none
  if !r.statutoryConcurrence then return some .normalUnloaded
  return some (if ← r.largeB then .higherUnloaded else .normalUnloaded)

def ordinaryB : Road := {legallyLoaded := false, largeB := some true}
def majorB : Road := {ordinaryB with statutoryConcurrence := true}
theorem headingLosesConjunction : road ordinaryB = some (some .normalUnloaded) ∧
    road majorB = some (some .higherUnloaded) := by decide
theorem unresolvedClass : road {largeA := none} = none ∧
    road {ordinaryB with largeB := none} = some (some .normalUnloaded) := by decide
theorem ceremonyScope : road {permittedCeremony := true} = some (some .normalLoaded) ∧
    road {majorB with permittedCeremony := true} = some none := by decide
theorem authorityAlone : road {publicServiceClass := true, competentAuthorization := true} =
    some (some .normalLoaded) := by decide
theorem dutyExemption (r : Road) :
    road {r with publicServiceClass := true, competentAuthorization := true, dutyOrTraining := true} =
    some none := by simp [road,exemptD]
theorem huntExemption (r : Road) :
    road {r with lawfulHunt := true, validLicense := true} = some none := by simp [road,exemptD]
def canArrestD (r : Road) := (road r).map Option.isSome
def seizeD (conviction : Bool) := conviction
def forwardD (conviction writtenOrder : Bool) := seizeD conviction && writtenOrder
theorem processStages : canArrestD {} = some true ∧ seizeD false = false ∧
    seizeD true = true ∧ forwardD true false = false := by decide
end MAOrder
#print axioms MAOrder.noInferredValidity
#print axioms MAOrder.noSimplePossession
#print axioms MAOrder.sportsLimit
#print axioms MAOrder.saleNotFurnishingException
#print axioms MAOrder.separate12B
#print axioms MAOrder.allAges
#print axioms MAOrder.headingLosesConjunction
#print axioms MAOrder.unresolvedClass
#print axioms MAOrder.ceremonyScope
#print axioms MAOrder.authorityAlone
#print axioms MAOrder.dutyExemption
#print axioms MAOrder.huntExemption
#print axioms MAOrder.processStages
