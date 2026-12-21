import General
namespace MASpeech

inductive Class where
  | a | b
  deriving DecidableEq
structure A where
  actor : Entity := {}
  minorProven : Bool := true
  knowsMinor : Bool := true
  factsGivingReason : Bool := false
  specifiedAct : Bool := true
  permits : Bool := false
  knowinglyPermits : Bool := false
  classA : Bool := true
  classB : Bool := false
  purposeVisual : Bool := true
  qualifyingLive : Bool := false
  statutoryIntent : Bool := true
  allegedConsent : Bool := false
def baseA (x : A) := x.minorProven && (x.knowsMinor || x.factsGivingReason) &&
  (x.specifiedAct || (x.permits && x.knowinglyPermits)) && !theater32 x.actor
def chargeA (c : Class) (x : A) := baseA x &&
  match c with
  | .a => x.classA && x.statutoryIntent && x.purposeVisual
  | .b => (x.classB && x.purposeVisual) || x.qualifyingLive
def liveB : A := {classA := false, purposeVisual := false,qualifyingLive := true,statutoryIntent := false}
theorem differentIntent : chargeA .a {statutoryIntent := false} = false ∧ chargeA .b liveB = true := by decide
theorem consentA (x : A) (c : Class) :
    chargeA c {x with allegedConsent := true} = chargeA c {x with allegedConsent := false} := rfl
theorem permitKnowledge : chargeA .a {specifiedAct := false,permits := true} = false := by decide
theorem constructiveA : chargeA .a {knowsMinor := false,factsGivingReason := true} = true := by decide
theorem theaterExclusion (x : A) (c : Class) :
    chargeA c {x with actor := mgr} = false := by simp [chargeA,baseA,theater32,mgr]

structure B where
  minorProven : Bool := true
  coveredVisual : Bool := true
  classA : Bool := true
  classB : Bool := false
  statutoryIntent : Bool := true
  actualKnowledge : Bool := true
  sufficientFacts : Bool := false
  independent31Act : Bool := false
  transmissionToSubjectAlone : Bool := true
  possesses : Bool := false
  intends : Bool := false
  claimedConsent : Bool := false
  bonaFidePurpose : Bool := false
  bonaFideInstitution : Bool := false
def dissemination31 (x : B) := x.independent31Act || x.transmissionToSubjectAlone
def intentEvidence (x : B) := x.bonaFidePurpose && x.bonaFideInstitution && dissemination31 x
def chargeB (c : Class) (x : B) := x.minorProven && x.coveredVisual &&
  (if c == .a then x.classA else x.classB) && x.statutoryIntent &&
  (x.actualKnowledge || x.sufficientFacts) && (dissemination31 x || (x.possesses && x.intends))
def holdingB : B := {classA := false,classB := true,transmissionToSubjectAlone := false,possesses := true,intends := true}
theorem ubeda : dissemination31 {} = true ∧ chargeB .a {} = true := by decide
theorem dingleIntent : chargeB .b holdingB = true ∧
    chargeB .b {holdingB with statutoryIntent := false} = false := by decide
theorem dingleOverlap :
    chargeB .a {classB := true} = true ∧ chargeB .b {classB := true} = true := by decide
theorem noAutomaticDefense :
    intentEvidence {bonaFidePurpose := true,bonaFideInstitution := true} = true ∧
    chargeB .a {bonaFidePurpose := true,bonaFideInstitution := true} = true := by decide
theorem consentB (x : B) (c : Class) :
    chargeB c {x with claimedConsent := true} = chargeB c {x with claimedConsent := false} := rfl

inductive Evidence where
  | personal | qualifyingProducer | medical | inspection | observer | otherwiseAdmitted
  deriving DecidableEq
def expresslyListed (sectionB : Bool) (kind : Evidence) :=
  kind != .observer || sectionB
theorem observerDistinction : expresslyListed true .observer = true ∧
    expresslyListed false .observer = false := by decide

structure C where
  knowinglyBuys : Bool := false
  knowinglyHolds : Bool := true
  coveredForm : Bool := true
  actualMinorProven : Bool := true
  knowsAge : Bool := true
  ageKnowledgeBeyondReasonableDoubt : Bool := false
  category : Nat := 7
  classRequirements : Bool := true
  knowledgeOfNatureOrContent : Bool := true
  statutoryProfession : Bool := false
  lawfulOfficialDuty : Bool := false
  qualifyingEmployee : Bool := false
  qualifyingComputerExamples : Bool := false
  legitimatePurpose : Bool := false
def professionalC (x : C) := x.statutoryProfession && x.lawfulOfficialDuty
def enterpriseC (x : C) := x.qualifyingEmployee && x.qualifyingComputerExamples && x.legitimatePurpose
def exemptC (x : C) := x.knowinglyHolds && (professionalC x || enterpriseC x)
def elementsC (x : C) := (x.knowinglyBuys || x.knowinglyHolds) && x.coveredForm &&
  x.actualMinorProven && (x.knowsAge || x.ageKnowledgeBeyondReasonableDoubt) &&
  decide (1 ≤ x.category ∧ x.category ≤ 7) && x.classRequirements && x.knowledgeOfNatureOrContent
def chargeC (x : C) : Option Bool :=
  if !elementsC x then some false
  else if x.knowinglyBuys && (professionalC x || enterpriseC x) then none
  else some (!exemptC x)
theorem kenney : chargeC {knowsAge := false} = some false ∧
    chargeC {knowsAge := false,ageKnowledgeBeyondReasonableDoubt := true} = some true := by decide
theorem statutoryClassNeeded : chargeC {category := 8} = some false ∧
    chargeC {classRequirements := false} = some false := by decide
theorem dutyNecessary : chargeC {statutoryProfession := true} = some true ∧
    chargeC {statutoryProfession := true,lawfulOfficialDuty := true} = some false := by decide
theorem legitimateWork :
    chargeC {qualifyingEmployee := true,qualifyingComputerExamples := true,legitimatePurpose := true} =
    some false := by decide
theorem purchaseScope :
    chargeC {statutoryProfession := true,lawfulOfficialDuty := true,knowinglyBuys := true} = none := by decide
def possessionUnits (sameCachePlaceTime : Bool) (items : Nat) : Option Nat :=
  if items == 0 then some 0 else if sameCachePlaceTime then some 1 else none
theorem rollins (n : Nat) : possessionUnits true (n+1) = some 1 := by simp [possessionUnits]
theorem noGeneralization : possessionUnits false 2 = none := by decide
end MASpeech
#print axioms MASpeech.differentIntent
#print axioms MASpeech.consentA
#print axioms MASpeech.permitKnowledge
#print axioms MASpeech.constructiveA
#print axioms MASpeech.theaterExclusion
#print axioms MASpeech.ubeda
#print axioms MASpeech.dingleIntent
#print axioms MASpeech.dingleOverlap
#print axioms MASpeech.noAutomaticDefense
#print axioms MASpeech.consentB
#print axioms MASpeech.observerDistinction
#print axioms MASpeech.kenney
#print axioms MASpeech.statutoryClassNeeded
#print axioms MASpeech.dutyNecessary
#print axioms MASpeech.legitimateWork
#print axioms MASpeech.purchaseScope
#print axioms MASpeech.rollins
#print axioms MASpeech.noGeneralization
