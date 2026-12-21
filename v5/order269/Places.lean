import Std
namespace MAOrder

structure Building where
  statutoryDischarge : Bool := true
  dwelling : Bool := true
  otherInUse : Bool := false
  tenthsFoot : Nat := 4999
  permission : Bool := false
  lawfulDefenseE : Bool := false
  lawfulDefenseG : Bool := false
  officerDuty : Bool := false
  exception148 : Bool := false
  sameProperty : Bool := false
  authorizedIndoor : Bool := false
  authorizedOutdoor : Bool := false
  licensedGallery : Bool := false
  strikes : Bool := false
  intentional : Bool := false
  reckless : Bool := false

def relevant (b : Building) := b.statutoryDischarge && (b.dwelling || b.otherInUse) &&
  !b.officerDuty && !(b.sameProperty && (b.authorizedIndoor || b.authorizedOutdoor || b.licensedGallery))

def near (b : Building) : Option Bool :=
  if !(relevant b) || b.permission || b.lawfulDefenseE || b.exception148 then some false
  else if b.tenthsFoot == 5000 then none else some (decide (b.tenthsFoot < 5000))

def impact (b : Building) :=
  relevant b && !b.lawfulDefenseG && b.strikes && (b.intentional || b.reckless)

theorem addedNotReplacement : near {} = some true ∧ impact {} = false := by decide
def remoteHit : Building := {tenthsFoot := 5001, reckless := true, strikes := true}
theorem separateResult : impact remoteHit = true ∧ near remoteHit = some false := by decide
theorem exactBoundary : near {tenthsFoot := 5000} = none ∧
    near {tenthsFoot := 5000,permission := true} = some false := by decide
theorem consentLimited : near {remoteHit with tenthsFoot := 4000,permission := true} = some false ∧
    impact {remoteHit with tenthsFoot := 4000,permission := true} = true := by decide
theorem propertyNexus : near {authorizedIndoor := true} = some true ∧
    near {authorizedIndoor := true, sameProperty := true} = some false := by decide
theorem official (b : Building) : impact {b with officerDuty := true} = false ∧
    near {b with officerDuty := true} = some false := by simp [near,impact,relevant]

inductive Item where
  | prohibited | cutting | other
  deriving DecidableEq
structure Airport where
  secureArea : Bool := true
  coveredAircraft : Bool := false
  passengerOrCrewArea : Bool := false
  inOrOverMA : Bool := false
  item : Item := .prohibited
  officialAuthorization : Bool := false
  licensed : Bool := false
  lawfulUnloaded : Bool := false
  inaccessibleBaggage : Bool := false
  carrierNotified : Bool := false
  lawfulTradeUse : Bool := false
  workAuthorizedThere : Bool := false
  occupies : Bool := true
  attemptsEntryOrOccupancy : Bool := false
  knowingPossessionOrControl : Bool := true
  knowingConcealment : Bool := true
  felonyIntent : Bool := false
  places : Bool := false
  attemptsPlacement : Bool := false
  attemptsToHavePlaced : Bool := false
  willful : Bool := false
  disregardLife : Bool := false
  recklessDisregardLife : Bool := false

def airportExcept (a : Airport) := a.officialAuthorization ||
  (a.licensed && a.inaccessibleBaggage && (a.item == .cutting || (a.lawfulUnloaded && a.carrierNotified))) ||
  (a.item == .cutting && a.lawfulTradeUse && a.workAuthorizedThere)
def airportScope (a : Airport) := (a.secureArea || (a.coveredAircraft && a.passengerOrCrewArea &&
  a.inOrOverMA)) && a.item != .other && !airportExcept a
def presence (a : Airport) := airportScope a && (a.occupies || a.attemptsEntryOrOccupancy) &&
  a.knowingPossessionOrControl
def bF (a : Airport) := presence a && a.knowingConcealment
def cF (a : Airport) := presence a && a.felonyIntent
def dF (a : Airport) := airportScope a && a.felonyIntent &&
  (a.places || a.attemptsPlacement || a.attemptsToHavePlaced)
def eF (a : Airport) := (bF a || cF a || dF a) &&
  ((a.willful && a.disregardLife) || a.recklessDisregardLife)
def intentCase : Airport := {knowingConcealment := false, felonyIntent := true}
def placement : Airport := {intentCase with occupies := false, attemptsToHavePlaced := true}

theorem aloneNoExemption : bF {licensed := true} = true := by decide
theorem independentBC : bF {} = true ∧ cF {} = false ∧
    bF intentCase = false ∧ cF intentCase = true := by decide
theorem independentD : bF placement = false ∧ cF placement = false ∧ dF placement = true := by decide
theorem noBareWillfulness : eF {willful := true} = false := by decide
theorem enhancementRequiresPredicate (a : Airport) (h : eF a = true) :
    bF a = true ∨ cF a = true ∨ dF a = true := by
  simp only [eF,Bool.and_eq_true,Bool.or_eq_true] at h
  exact or_assoc.mp h.1
theorem exemptionExcludesAll (a : Airport) (h : airportExcept a = true) :
    bF a = false ∧ cF a = false ∧ dF a = false ∧ eF a = false := by
  simp [bF,cF,dF,eF,presence,airportScope,h]
theorem occupationClass : airportExcept {lawfulTradeUse := true, workAuthorizedThere := true} = false ∧
    airportExcept {lawfulTradeUse := true, workAuthorizedThere := true, item := .cutting} = true := by decide
theorem cabinNexus : bF {secureArea := false,coveredAircraft := true,passengerOrCrewArea := true} = false ∧
    bF {secureArea := false,coveredAircraft := true,passengerOrCrewArea := true,inOrOverMA := true} = true := by decide
end MAOrder
#print axioms MAOrder.addedNotReplacement
#print axioms MAOrder.separateResult
#print axioms MAOrder.exactBoundary
#print axioms MAOrder.consentLimited
#print axioms MAOrder.propertyNexus
#print axioms MAOrder.official
#print axioms MAOrder.aloneNoExemption
#print axioms MAOrder.independentBC
#print axioms MAOrder.independentD
#print axioms MAOrder.noBareWillfulness
#print axioms MAOrder.enhancementRequiresPredicate
#print axioms MAOrder.exemptionExcludesAll
#print axioms MAOrder.occupationClass
#print axioms MAOrder.cabinNexus
