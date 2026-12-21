import Std
namespace MA.PublicOrder

structure Gathering where
  total : Nat
  armedCount : Nat
  cityOrTown : Bool
  specialCampus : Bool
  commonViolentPurpose : Bool
  actualViolence : Bool
  actsSupportingProbableCauseImminent : Bool

def numbers (g : Gathering) :=
  g.armedCount ≤ g.total && (g.armedCount ≥ 5 || g.total ≥ 10)
def abramms (g : Gathering) := g.commonViolentPurpose &&
  (g.actualViolence || g.actsSupportingProbableCauseImminent)
def assembly1 (g : Gathering) :=
  numbers g && (g.cityOrTown || g.specialCampus) && abramms g

inductive Role where
  | mayorAlderman | selectman | residentJustice | police | countySheriffOrDeputy | other
  deriving BEq
structure Notice where
  official : Role
  geographicallyQualified : Bool
  amongOrAsNearAsSafe : Bool
  inNameOfCommonwealth : Bool
  immediatePeacefulDispersalCommand : Bool
  crowdDidNotImmediatelyPeaceablyDisperse : Bool
def firstStage (g : Gathering) (n : Notice) :=
  assembly1 g && n.official != .other && n.geographicallyQualified &&
  n.amongOrAsNearAsSafe && n.inNameOfCommonwealth && n.immediatePeacefulDispersalCommand
def assistanceDue (g : Gathering) (n : Notice) :=
  firstStage g n && n.crowdDidNotImmediatelyPeaceablyDisperse

structure Person where
  present : Bool
  requiredToDepart : Bool
  refusesOrNeglectsDeparture : Bool
  commandedAssistInArrestOrSuppression : Bool
  refusesOrNeglectsAssistance : Bool
def refusal2 (g : Gathering) (n : Notice) (p : Person) :=
  p.present && firstStage g n &&
  ((p.requiredToDepart && p.refusesOrNeglectsDeparture) ||
   (assistanceDue g n && p.commandedAssistInArrestOrSuppression && p.refusesOrNeglectsAssistance))

def neglect3 (r : Role) (noticeRiotousUnlawfulInResidence failurePromptResponse
    failureExerciseAuthority : Bool) :=
  r != .police && r != .other && noticeRiotousUnlawfulInResidence &&
  (failurePromptResponse || failureExerciseAuthority)
def further4 (previousCommand stillRefusing : Bool) (qualifiedOfficers : Nat) :=
  previousCommand && stillRefusing && 2 ≤ qualifiedOfficers
def orders5 (called33 coveredOccasion arrived governorJudgeOrSheriff : Bool)
    (onsiteQualifiedOfficials : Nat) :=
  called33 && coveredOccasion && arrived && (governorJudgeOrSheriff || 2 ≤ onsiteQualifiedOfficials)

-- §6 prima facie statutory text only. No ultimate immunity or liability finding.
def text6 (originalAssembly refusal causalConnection coveredActor injury : Bool)
    (officials remaining : Nat) :=
  originalAssembly && refusal && causalConnection && coveredActor && injury &&
  2 ≤ officials && 0 ≤ remaining

structure Damage where
  personSoAssembled : Bool
  buildingOrVessel : Bool
  destruction : Bool
  begun : Bool
  claimantCausalLoss : Bool
def property7 (x : Damage) :=
  x.personSoAssembled && x.buildingOrVessel && (x.destruction || x.begun)
def tort7 (x : Damage) := property7 x && x.claimantCausalLoss

-- Destruction value and partial damage are alternative measures, not additive.
structure Loss where
  actors : Nat
  qualifiesUnderRiotDamageRule : Bool
  destroyed : Bool
  valueCents : Nat
  damageCents : Nat
  locatedInMunicipality : Bool
  observedDuring : Bool
  reportedDuring : Bool
  diligencePrevention : Bool
  diligenceProsecution : Bool
def measure (x : Loss) := if x.destroyed then x.valueCents else x.damageCents
def common8 (x : Loss) := x.qualifiesUnderRiotDamageRule && x.locatedInMunicipality &&
  5000 ≤ measure x && x.diligencePrevention && x.diligenceProsecution
def historic8 (x : Loss) := common8 x && 5 ≤ x.actors
def current8 (x : Loss) := common8 x && 15 ≤ x.actors && x.observedDuring && x.reportedDuring
-- Unit is a quarter of one cent. This does not silently round a fractional award.
def awardQuarterCents (x : Loss) :=
  if current8 x then some (3 * measure x) else none

def group : Gathering := ⟨10,0,true,false,true,false,true⟩
def call : Notice := ⟨.police,true,true,true,true,false⟩
def refusal : Person := ⟨true,true,true,false,false⟩
def dmg : Damage := ⟨true,true,false,true,false⟩
def claim : Loss := ⟨15,true,true,5000,0,true,true,true,true,true⟩

theorem bounds : assembly1 group = true ∧ assembly1 {group with total := 9} = false ∧
    assembly1 {group with total := 5,armedCount := 5} = true ∧
    assembly1 {group with total := 5,armedCount := 4} = false ∧
    assembly1 {group with total := 4,armedCount := 5} = false := by decide
theorem abrammsBoundary :
    refusal2 group call refusal = true ∧
    refusal2 {group with commonViolentPurpose := false} call refusal = false ∧
    refusal2 {group with actsSupportingProbableCauseImminent := false} call refusal = false := by decide
theorem campusLimited :
    assembly1 {group with cityOrTown := false,specialCampus := true} = true ∧
    assembly1 {group with cityOrTown := false} = false := by decide
theorem twoCommands :
    let p := {refusal with requiredToDepart := false,commandedAssistInArrestOrSuppression := true,refusesOrNeglectsAssistance := true}
    refusal2 group call p = false ∧
    refusal2 group {call with crowdDidNotImmediatelyPeaceablyDisperse := true} p = true := by decide
theorem differentOfficers :
    firstStage group call = true ∧ neglect3 .police true true false = false ∧
    neglect3 .mayorAlderman true true false = true := by decide
theorem twoOfficials : further4 true true 1 = false ∧ further4 true true 2 = true ∧
    orders5 true true true true 1 = true ∧ orders5 true true true false 1 = false := by decide
theorem reducedCrowd (n : Nat) : text6 true true true true true 2 n = true := by simp [text6]
theorem actBeforeLoss : property7 dmg = true ∧ tort7 dmg = false ∧
    tort7 {dmg with claimantCausalLoss := true} = true := by decide
theorem earlierNotCurrent :
    let x := {claim with actors := 14}
    let y := {claim with reportedDuring := false}
    historic8 x = true ∧ current8 x = false ∧ historic8 y = true ∧ current8 y = false := by decide
theorem subset (x : Loss) (h : current8 x = true) : historic8 x = true := by
  simp only [current8,historic8,Bool.and_eq_true,decide_eq_true_eq] at *
  exact ⟨h.1.1.1,by omega⟩
theorem exactDifference (x : Loss) (h : common8 x = true) :
    historic8 x = true ∧ current8 x = false ↔
    5 ≤ x.actors ∧ (x.actors < 15 ∨ x.observedDuring = false ∨ x.reportedDuring = false) := by
  simp [historic8,current8,h]
  grind
theorem monetaryThreshold :
    awardQuarterCents claim = some 15000 ∧
    awardQuarterCents {claim with valueCents := 4999} = none ∧
    awardQuarterCents {claim with valueCents := 5001} = some 15003 ∧
    awardQuarterCents {claim with destroyed := false} = none := by decide
theorem distinctDuties :
    current8 {claim with diligencePrevention := false} = false ∧
    current8 {claim with diligenceProsecution := false} = false := by decide

#print axioms MA.PublicOrder.bounds
#print axioms MA.PublicOrder.abrammsBoundary
#print axioms MA.PublicOrder.campusLimited
#print axioms MA.PublicOrder.twoCommands
#print axioms MA.PublicOrder.differentOfficers
#print axioms MA.PublicOrder.twoOfficials
#print axioms MA.PublicOrder.reducedCrowd
#print axioms MA.PublicOrder.actBeforeLoss
#print axioms MA.PublicOrder.earlierNotCurrent
#print axioms MA.PublicOrder.subset
#print axioms MA.PublicOrder.exactDifference
#print axioms MA.PublicOrder.monetaryThreshold
#print axioms MA.PublicOrder.distinctDuties
end MA.PublicOrder
