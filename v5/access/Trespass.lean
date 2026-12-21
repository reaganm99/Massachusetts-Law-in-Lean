import Clinic
namespace MA266A

structure SystemUse where
  unauthorizedAtEntry : Bool
  knowinglyAccesses : Bool
  afterAccessKnowsUnauthorized : Bool
  failsToTerminate : Bool
  requiresAuthentication : Bool
def notice120F (x : SystemUse) := x.requiresAuthentication
def computer (x : SystemUse) := (x.unauthorizedAtEntry && x.knowinglyAccesses) ||
  (x.afterAccessKnowsUnauthorized && x.failsToTerminate)

structure Land where
  withoutRight : Bool
  anotherLand : Bool
  privateLand : Bool
  firearms : Bool
  intentDischargeThere : Bool
  ownerOccupantAgentRequestedLeave : Bool
  remained : Bool
  usedOrImmediatelyPossessedOrControlled : Bool
  mechanicallyPowered : Bool
  pavedPrivateRoadJunctionWithPublicWay : Bool
  distinguishingFeature : Bool
  forbiddenByController : Bool
  unrestrictedPowerboatOperation : Bool

def armedEntry (x : Land) := x.withoutRight && x.anotherLand && x.firearms &&
  x.intentDischargeThere && x.ownerOccupantAgentRequestedLeave && x.remained
def motorEntry (x : Land) := x.withoutRight && x.anotherLand && x.privateLand &&
  x.usedOrImmediatelyPossessedOrControlled && x.mechanicallyPowered &&
  (!x.pavedPrivateRoadJunctionWithPublicWay || x.distinguishingFeature || x.forbiddenByController) &&
  !x.unrestrictedPowerboatOperation
def notice122 (willful tore removed defaced postedWarning ownerLesseeCustodian landOr120 : Bool) :=
  willful && (tore || removed || defaced) && postedWarning && ownerLesseeCustodian && landOr120

inductive Institution where
  | publicCollege | correctional | tewksbury | veteransHome | mentalDevelopmentCare
  | trainingSchool | stateCharity | countyJail | countyHouse | countyCourthouse | other
  deriving DecidableEq
def appropriate123 (stateOrHigherEdAuthority county : Bool) (appurtenant : Institution) :=
  match appurtenant with
  | .countyJail | .countyHouse | .countyCourthouse => county
  | .other => false
  | _ => stateOrHigherEdAuthority
def publicEntry (qualifiedSite willfulTrespass institutionOfficerNotice remained : Bool) :=
  qualifiedSite && (willfulTrespass || (institutionOfficerNotice && remained))

structure Water where
  publicSource : Bool
  supplyFacility : Bool
  supplyLand : Bool
  willfulTrespass : Bool
  controllerOrAgent : Bool
  directProhibition : Bool
  postedOnFacilityOrLand : Bool
  intentCorruptPolluteDefile : Bool
  priorConvictionB : Option Bool
def waterA (x : Water) := (x.publicSource || x.supplyFacility || x.supplyLand) &&
  x.willfulTrespass && x.controllerOrAgent && (x.directProhibition || x.postedOnFacilityOrLand)
def waterB (x : Water) := waterA x && x.intentCorruptPolluteDefile
def laterWater (x : Water) := if waterB x then x.priorConvictionB else some false
def restitution (x : Water) (hearing : Bool) (analysisCost investigationCost : Nat) :=
  if waterA x && hearing then some (analysisCost + investigationCost) else none
def pcArrest (officer probableCause : Bool) := officer && probableCause

def system : SystemUse := ⟨false,true,true,true,true⟩
def parcel : Land := ⟨true,true,true,true,true,true,true,true,true,true,false,false,false⟩
def countySite := appropriate123 false true .countyCourthouse
def supply : Water := ⟨true,false,false,true,true,true,false,true,some false⟩
theorem authentication_not_guilt : notice120F system = true ∧
    computer {system with afterAccessKnowsUnauthorized := false} = false := by decide
theorem subsequent_knowledge : computer system = true ∧
    computer {system with failsToTerminate := false} = false := by decide
theorem no_request : armedEntry {parcel with ownerOccupantAgentRequestedLeave := false} = false := by decide
theorem road_exception : motorEntry parcel = false ∧
    motorEntry {parcel with distinguishingFeature := true} = true ∧
    motorEntry {parcel with forbiddenByController := true} = true := by decide
theorem posting_authority : notice122 true false true false true true true = true ∧
    notice122 true false true false true false true = false := by decide
theorem alternate_entry : publicEntry countySite false true true = true ∧
    publicEntry countySite true false false = true ∧
    publicEntry (appropriate123 true false .countyCourthouse) true true true = false := by decide
theorem water_requires_base (x : Water) (h : waterB x = true) : waterA x = true :=
  (Bool.and_eq_true _ _ |>.mp h).1
theorem notice_authority : waterB {supply with controllerOrAgent := false} = false := by decide
theorem no_intent : waterA {supply with intentCorruptPolluteDefile := false} = true ∧
    waterB {supply with intentCorruptPolluteDefile := false} = false := by decide
theorem prior_missing : laterWater {supply with priorConvictionB := none} = none := by decide
theorem hearing_gate : restitution supply false 40 15 = none ∧
    restitution supply true 40 15 = some 55 := by decide

end MA266A

#print axioms MA266A.authentication_not_guilt
#print axioms MA266A.subsequent_knowledge
#print axioms MA266A.no_request
#print axioms MA266A.road_exception
#print axioms MA266A.posting_authority
#print axioms MA266A.alternate_entry
#print axioms MA266A.water_requires_base
#print axioms MA266A.notice_authority
#print axioms MA266A.no_intent
#print axioms MA266A.prior_missing
#print axioms MA266A.hearing_gate
