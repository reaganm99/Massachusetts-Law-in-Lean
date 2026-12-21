import Std
/- Massachusetts c.265 §§17–21A. One transaction, victim, adjudicated weapon
   class and version at a time. Each result is limited to the tested branch. -/
namespace Robbery
abbrev T := Option Bool
def yes : T := some true
def no : T := some false
def neg (t : T) := t.map Bool.not
def both : T → T → T
  | some false, _ | _, some false => no
  | some true, some true => yes
  | _, _ => none
def either : T → T → T
  | some true, _ | _, some true => yes
  | some false, some false => no
  | _, _ => none
def all (xs : List T) := xs.foldr both yes
def any (xs : List T) := xs.foldr either no
def ageAtLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (x ≥ k)
def sameOrUnknown {α : Type} [DecidableEq α] (a b : α) : Option α :=
  if a = b then some a else none
def choose {α : Type} [DecidableEq α] (t : T) (a b : α) : Option α :=
  match t with
  | some true => some a
  | some false => some b
  | none => sameOrUnknown a b

-- A firearm under c.140 §121 is a legal finding for the offense date.
-- The display variable belongs to the directory only.
structure Weapon where
  dangerous : T := none
  firearm121 : T := none
  other18bListed : T := none
  display : T := none
  deriving Repr
def Weapon.armed (w : Weapon) := either w.dangerous w.firearm121
def Weapon.listed18b (w : Weapon) := either w.firearm121 w.other18bListed
structure Take where
  assault : T := none
  forceViolence : T := none
  putInFear : T := none
  fromPerson : T := none
  immediateControl : T := none
  larcenable : T := none
  theftIntent : T := none
  takingByForceOrThreat : T := none
  deriving Repr
def Take.source (v : Take) := either v.fromPerson v.immediateControl
def Take.nexus (v : Take) := all [v.source,v.larcenable,v.theftIntent,v.takingByForceOrThreat]
def robbery17 (v : Take) (w : Weapon) := all [w.armed,v.assault,either v.forceViolence v.putInFear,v.nexus]
def robbery19b (v : Take) (w : Weapon) :=
  all [neg w.armed,v.nexus,either v.forceViolence (both v.assault v.putInFear)]
def robbery19a (v : Take) (w : Weapon) (age : Option Nat) :=
  both (robbery19b v w) (ageAtLeast age 60)
def assault20 (w : Weapon) (assault forceViolence intentRob intentSteal : T) :=
  all [neg w.armed,assault,forceViolence,either intentRob intentSteal]
structure Cover where
  masked : T
  disguised : T
  distortedFeatures : T
  deriving Repr
def Cover.qualifies (c : Cover) := any [c.masked,c.disguised,c.distortedFeatures]
-- Years. zero = no positive floor supplied by this clause. Uncertainty
-- in priors is resolved only where all compatible choices give the same output.
def tier (qualifies subsequent : T) (first later : Nat) : Option Nat :=
  match qualifies with
  | some false => some 0
  | some true => choose subsequent later first
  | none => none
def combine (a b : Option Nat) : Option Nat := do
  let x ← a
  let z ← b
  return max x z
def floor17 (w : Weapon) (c : Cover) (repeatCover repeatGun : T) :=
  combine (tier c.qualifies repeatCover 5 10) (tier w.firearm121 repeatGun 5 15)
-- Only the six §17 display-factor entries, distinct from firearm charges.
def grid17 (cover repeatCover display : T) : Option Nat := do
  let m ← cover
  let d ← display
  let r ← if m then repeatCover else no
  return 6 + (if r then 1 else 0) + (if d then 1 else 0)

inductive Intent where | rob | murder deriving Repr, DecidableEq
structure Aim where
  rob : T
  murder : T
  deriving Repr
def Aim.attempted (a : Aim) : Intent → T
  | .rob => a.rob
  | .murder => a.murder
-- §18(a) does not exclude §18(b) for older victims.
def assault18a (w : Weapon) (assault : T) (aim : Aim) (i : Intent) (age : Option Nat) :=
  all [w.armed,assault,aim.attempted i,ageAtLeast age 60]
def assault18b (w : Weapon) (assault : T) (aim : Aim) (i : Intent) :=
  all [either w.armed w.listed18b,assault,aim.attempted i]
def floor18a (w : Weapon) (priorArmed priorFirearm : T) :=
  combine (tier yes priorArmed 0 2) (tier w.firearm121 priorFirearm 10 20)
def floor18b (w : Weapon) := choose w.listed18b 5 0
def floor19a (priorConviction : T) := choose priorConviction 2 0
-- Explicit upper clauses and ordinary term floors. A nonempty interval of
-- numbers is not a finding that an indeterminate sentence can be imposed.
inductive Cap where | years (k : Nat) | life | noExpressCap deriving Repr, DecidableEq
inductive Count where | r17 | a18 | b18 | entry18A | additional18B | invasion18C
  | r19a | r19b | a20 | depository21 | car | carArmed | carGun
  deriving Repr, DecidableEq
def cap : Count → Cap
  | .a18 | .b18 | .carArmed | .carGun => .years 20
  | .a20 => .years 10
  | .car => .years 15
  | .additional18B => .noExpressCap
  | _ => .life
-- .carGun inherits the armed-route upper limit as an explicit assumption.
def within (lo : Option Nat) (upper : Cap) (years : Nat) : T :=
  let low := lo.map fun k => decide (k ≤ years)
  let high := match upper with
    | .years k => some (decide (years ≤ k))
    | _ => yes
  all [some (decide (years > 0)),low,high]

-- §18A and §18C, Commonwealth v. Ruiz. Being armed at entry matters.
structure Entry where
  enteredDwelling : T
  armedAtEntry : Weapon
  assaultInside : T
  intentFelony : T
  deriving Repr
def assault18A (e : Entry) :=
  all [e.enteredDwelling,e.armedAtEntry.armed,e.assaultInside,e.intentFelony]
def entryFloor18A := 10
def paroleFloor18A (w : Weapon) := choose w.firearm121 10 5
def beforeParole18A (w : Weapon) (monthsServed : Nat) :=
  (paroleFloor18A w).map fun years => decide (monthsServed < 12*years)
structure Home where
  knowingEntryIntoAnotherDwelling : T
  armedAtEntry : Weapon
  occupantKnowledgeOnEntry : T
  laterOccupantKnowledge : T
  appreciableStayAfterLearningBeforeAct : T
  forceOnPersonInside : T
  imminentThreatInside : T
  intentionalInjuryInside : T
  deriving Repr
def invasionFloor18C := 20
def invasion18C (h : Home) :=
  all [h.knowingEntryIntoAnotherDwelling,h.armedAtEntry.armed,
    either h.occupantKnowledgeOnEntry
      (both h.laterOccupantKnowledge h.appreciableStayAfterLearningBeforeAct),
    any [h.forceOnPersonInside,h.imminentThreatInside,h.intentionalInjuryInside]]

-- Capital B. For a later charge, the former qualifying offense was committed
-- with possession/control. Keep this separate from an attempt now.
structure Predicate where
  statePrisonPossible : T
  completed : T
  attempted : T
  possessed : T
  controlled : T
  qualifyingFirearm : T
  deriving Repr
def Predicate.linked (f : Predicate) (current : Bool) :=
  all [f.statePrisonPossible,if current then either f.completed f.attempted else f.completed,
    either f.possessed f.controlled,f.qualifyingFirearm]
structure Capacity where
  large : T
  semiautomatic : T
  machineGun : T
  deriving Repr
def aggravation (w : Capacity) (prior : Bool) :=
  either w.machineGun (if prior then both w.large w.semiautomatic else w.large)
def additional18B (current prior : Predicate) (w : Capacity) : Option Nat := do
  let ok ← current.linked true
  if !ok then return 0
  let repeatOffender ← prior.linked false
  let large ← aggravation w repeatOffender
  return (if repeatOffender then 20 else 5) + (if large then 5 else 0)
-- Only the §18B five-year first-offense test. Thomas n.8 followed Hines;
-- Rossetti rejected that construction. The general validity of the sentence
-- and the order in which sentences run are outside this comparison.
inductive Reading where | former | rossetti deriving Repr
def firstFive (law : Reading) (low high : Nat) :=
  decide (0 < low ∧ low < high ∧ (match law with | .former => high | .rossetti => low) ≥ 5)
def benefitBar18B (minimumMonths served : Option Nat) : T := do
  let k ← minimumMonths
  let t ← served
  return decide (t < k)
def noReductionOrSuspension18B (convicted prior : T) := both convicted prior
def filingOrContinuanceBar18B (commenced : T) := commenced

-- Shared §18(a) and §19(a) recidivist restriction and §87 gate.
def twoYearRestriction (qualifiedRepeat : T) (monthsServed : Option Nat) :=
  both qualifiedRepeat (monthsServed.map fun t => decide (t < 24))
inductive Restricted where | elderAssault | elderRobbery | firearmFelony deriving Repr
def no87 (_ : Restricted) (charged : T) (ageOfAccused : Option Nat) :=
  both charged (ageAtLeast ageOfAccused 18)
inductive Reason where
  | funeral (spouse nextOfKin : T)
  | criticalVisit (spouse closeRelative criticallyIll : T)
  | emergencyMedical (unavailableInside : T)
  | other
def purpose : Reason → T
  | .funeral s k => either s k
  | .criticalVisit s c ill => both (either s c) ill
  | .emergencyMedical u => u
  | .other => no
def temporaryLeave (covered authorizedRecommender commissioner officerCustody : T) (r : Reason) :=
  all [covered,authorizedRecommender,commissioner,officerCustody,purpose r]

structure Depository where
  larcenyIntent : T
  felonyIntent : T
  listedTarget : T
  stealingFromTargetPurpose : T
  confinesMaimsInjuresOrWounds : T
  attemptsListedHarm : T
  threatensListedHarm : T
  putsInFear : T
  intimidationForceOrThreats : T
  compelsOpeningMeans : T
  attemptsCompulsion : T
  deriving Repr
def depository21 (d : Depository) :=
  all [either d.larcenyIntent d.felonyIntent,d.listedTarget,
    either (both d.stealingFromTargetPurpose (any [d.confinesMaimsInjuresOrWounds,
      d.attemptsListedHarm,d.threatensListedHarm,d.putsInFear]))
      (both d.intimidationForceOrThreats (either d.compelsOpeningMeans d.attemptsCompulsion))]
def car21A (intentVehicle purposeVehicle assaults confines maims fear : T) :=
  all [intentVehicle,purposeVehicle,any [assaults,confines,maims,fear]]
-- The state term is measured in months. The armed fine on the local route
-- uses $5,000 in the court manual. Show the alternative $5 parse explicitly.
inductive Auto where | ordinary | armed | firearm deriving Repr, DecidableEq
def carCategory (w : Weapon) : Option Auto := do
  let f ← w.firearm121
  if f then return .firearm
  let d ← w.dangerous
  return if d then .armed else .ordinary
def localCar (q : Auto) (months dollars : Nat) (readThousands : Bool := true) : Bool :=
  match q with
  | .ordinary => decide (0 < months ∧ months ≤ 30 ∧ 1000 ≤ dollars ∧ dollars ≤ 15000)
  | .armed => decide (12 ≤ months ∧ months ≤ 30 ∧ (if readThousands then 5000 else 5) ≤ dollars ∧ dollars ≤ 15000)
  | .firearm => false
def stateCar (q : Auto) (months : Nat) :=
  match q with
  | .ordinary => decide (0 < months ∧ months ≤ 180)
  | .armed => decide (0 < months ∧ months ≤ 240)
  | .firearm => decide (84 ≤ months ∧ months ≤ 240)

def bare : Weapon := ⟨no,no,no,no⟩
def blade : Weapon := ⟨yes,no,no,no⟩
def pistol : Weapon := ⟨yes,yes,no,no⟩
def masked : Cover := ⟨yes,no,no⟩
def plain : Cover := ⟨no,no,no⟩
def taking : Take := ⟨yes,yes,yes,no,yes,yes,yes,yes⟩
def root : Predicate := ⟨yes,yes,no,no,yes,yes⟩
def ordinaryGun : Capacity := ⟨no,no,no⟩
def house : Home := ⟨yes,blade,yes,no,no,no,yes,no⟩
def vault : Depository := ⟨yes,no,yes,no,no,no,no,no,yes,no,yes⟩

theorem displayIndependent (v : Take) (w : Weapon) (d : T) :
    robbery17 v {w with display := d} = robbery17 v w := rfl
theorem concealedFirearm :
    robbery17 taking pistol = yes ∧ floor17 pistol plain no no = some 5 := by decide
theorem noWeaponInference :
    robbery17 taking {bare with display := yes} = no ∧
    robbery17 taking {display := yes} = none := by decide
theorem controlPath :
    robbery19b taking bare = yes ∧ robbery17 taking bare = no ∧
    robbery19b taking pistol = no := by decide
theorem fearAlone :
    robbery19b {taking with forceViolence := no,assault := no} bare = no := by decide
theorem noTheft :
    robbery17 {taking with theftIntent := no} pistol = no ∧
    robbery19b {taking with theftIntent := none} bare = none := by decide
theorem gridChanges : grid17 yes yes no = some 7 ∧ grid17 yes yes yes = some 8 ∧
    grid17 yes yes none = none := by decide
theorem disguise : floor17 blade ⟨no,yes,no⟩ no none = some 5 ∧
    floor17 blade ⟨no,no,yes⟩ yes none = some 10 := by decide
theorem forceAfterAbandonment :
    robbery17 {taking with takingByForceOrThreat := no} pistol = no := by decide
theorem noSummation : floor17 pistol masked yes yes = some 15 ∧
    floor17 pistol masked yes no = some 10 := by decide
theorem unresolvedPrior : floor17 blade masked none no = none := by decide
theorem senior : robbery19a taking bare (some 59) = no ∧
    robbery19a taking bare (some 60) = yes ∧ robbery19a taking bare none = none := by decide
theorem splitIntent : assault18a blade yes ⟨yes,no⟩ .rob (some 60) = yes ∧
    assault18a blade yes ⟨yes,no⟩ .murder (some 60) = no := by decide
theorem ageNotInGeneral :
    assault18a blade yes ⟨no,yes⟩ .murder (some 59) = no ∧
    assault18b blade yes ⟨no,yes⟩ .murder = yes := by decide
theorem otherWeapon18 : floor18b {blade with other18bListed := yes} = some 5 ∧
    floor18a {blade with other18bListed := yes} no no = some 0 := by decide
theorem armedHistoryNotFirearmHistory :
    floor18a pistol yes no = some 10 ∧ floor18a pistol yes yes = some 20 := by decide
theorem endpoint (k : Nat) :
    (20 ≤ k ∧ k ≤ 20) ↔ k = 20 := by omega
theorem repeatBoundary :
    within (floor18a pistol yes yes) (cap .a18) 19 = no ∧
    within (floor18a pistol yes yes) (cap .a18) 20 = yes ∧
    within (floor18a pistol yes yes) (cap .a18) 21 = no := by decide
theorem entryTiming : assault18A ⟨yes,bare,yes,yes⟩ = no ∧
    invasion18C {house with armedAtEntry := bare} = no := by decide
theorem noInjuryNeeded : invasion18C house = yes := by decide
theorem laterKnowledge : invasion18C {house with occupantKnowledgeOnEntry := no, laterOccupantKnowledge := yes} = no ∧
    invasion18C {house with occupantKnowledgeOnEntry := no, laterOccupantKnowledge := yes, appreciableStayAfterLearningBeforeAct := yes} = yes := by decide
theorem stateTerms :
    within (some entryFloor18A) (cap .entry18A) 9 = no ∧
    within (some invasionFloor18C) (cap .invasion18C) 19 = no ∧
    within (some invasionFloor18C) (cap .invasion18C) 20 = yes ∧
    within (some 0) (cap .a20) 11 = no := by decide
theorem higherUnknown :
    within none (cap .a18) 22 = no ∧ within none (cap .a18) 18 = none := by decide
theorem paroleDiffers : beforeParole18A blade 60 = some false ∧
    beforeParole18A pistol 60 = some true ∧ beforeParole18A pistol 120 = some false := by decide
theorem felonyRequired :
    additional18B {root with statePrisonPossible := no} root ordinaryGun = some 0 ∧
    additional18B {root with statePrisonPossible := none} root ordinaryGun = none := by decide
theorem temporalAsymmetry :
    let attempt := {root with completed := no,attempted := yes}
    additional18B attempt root ordinaryGun = some 20 ∧
    additional18B root attempt ordinaryGun = some 5 := by decide
theorem capacityDifference :
    let large := Capacity.mk yes no no
    additional18B root {root with completed := no} large = some 10 ∧
    additional18B root root large = some 20 ∧
    additional18B root root {large with semiautomatic := yes} = some 25 := by decide
theorem machineAlternative :
    additional18B root root ⟨none,none,yes⟩ = some 25 := by decide
theorem missingSemi :
    additional18B root root ⟨yes,none,no⟩ = none := by decide
theorem precedentWitness : firstFive .former 2 5 = true ∧
    firstFive .rossetti 2 5 = false ∧ firstFive .rossetti 5 6 = true := by decide
theorem differenceIff (l h : Nat) :
    (firstFive .former l h = true ∧ firstFive .rossetti l h = false) ↔
    (0 < l ∧ l < 5 ∧ 5 ≤ h) := by
  simp [firstFive]
  omega
theorem barUntilMinimum : benefitBar18B (some 240) (some 239) = yes ∧
    benefitBar18B (some 240) (some 240) = no := by decide
theorem service : twoYearRestriction yes (some 23) = yes ∧
    twoYearRestriction yes (some 24) = no ∧ twoYearRestriction no none = no := by decide
theorem adultGate (r : Restricted) : no87 r yes (some 17) = no ∧
    no87 r yes (some 18) = yes ∧ no87 r yes none = none := by cases r <;> decide
theorem emergencyConditions :
    temporaryLeave yes yes yes yes (.emergencyMedical yes) = yes ∧
    temporaryLeave yes yes yes yes (.emergencyMedical no) = no ∧
    temporaryLeave yes none yes yes (.funeral yes no) = none := by decide
theorem assaultBeforeTaking : assault20 bare yes yes no yes = yes ∧
    assault20 blade yes yes no yes = no := by decide
theorem unsuccessfulCompulsion : depository21 vault = yes ∧
    depository21 {vault with intimidationForceOrThreats := no} = no := by decide
theorem separateMeans :
    depository21 {vault with attemptsCompulsion := no, stealingFromTargetPurpose := yes, putsInFear := yes} = yes := by decide
theorem carIntent :
    car21A yes yes no no no yes = yes ∧ car21A no yes no no no yes = no := by decide
theorem localAlternative :
    localCar .ordinary 1 1000 = true ∧ localCar .armed 11 5000 = false ∧
    localCar .armed 12 5000 = true ∧ localCar .firearm 24 15000 = false := by decide
theorem fineParsing : localCar .armed 12 5 false = true ∧ localCar .armed 12 5 true = false := by decide
theorem gunThreshold : stateCar .firearm 83 = false ∧ stateCar .firearm 84 = true := by decide

-- Assert representative facts per directory row. A row can overlap another row.
-- Limit is an explicit lower number in years, zero for no stated number.
def probe (i : Nat) : T × Option Nat × Option Nat :=
  if i < 1414 then
    let w := if i ≥ 1410 then pistol else blade
    let c := if [1405,1407,1408,1409,1411,1413].contains i then masked else plain
    let r := some ([1408,1409,1412,1413].contains i)
    let d := some ([1406,1407,1409].contains i)
    (robbery17 taking w, floor17 w c r r, if i < 1410 then grid17 c.qualifies r d else none)
  else if i < 1426 then
    let w := if [1416,1417,1420,1421,1423,1425].contains i then pistol else blade
    let r := some ([1415,1417,1419,1421].contains i)
    let intent := if (1418 ≤ i ∧ i ≤ 1421) ∨ i ≥ 1424 then Intent.murder else Intent.rob
    let aim := if intent = .rob then Aim.mk yes no else Aim.mk no yes
    if i < 1422 then (assault18a w yes aim intent (some 60), floor18a w r r, none)
    else (assault18b w yes aim intent, floor18b w, none)
  else if i < 1428 then
    let w := if i = 1427 then pistol else blade
    (assault18A ⟨yes,w,yes,yes⟩,some entryFloor18A,none)
  else if i < 1432 then
    let prior := {root with completed := some ([1429,1431].contains i)}
    let w := Capacity.mk (some (decide (i ≥ 1430))) yes no
    (root.linked true,additional18B root prior w,none)
  else if i = 1432 then (invasion18C house,some invasionFloor18C,none)
  else if i < 1435 then (robbery19a taking bare (some 60),floor19a (some (decide (i = 1434))),none)
  else if i = 1435 then (robbery19b taking bare,some 0,none)
  else if i = 1436 then (assault20 bare yes yes yes no,some 0,none)
  else if i = 1437 then (depository21 vault,some 0,none)
  else
    let w := if i = 1438 then bare else if i = 1439 then blade else pistol
    let floor := (carCategory w).map fun q => if q = .firearm then 7 else 0
    (car21A yes yes yes no no no,floor,none)
def chargeAt (i : Nat) : Count :=
  if i < 1414 then .r17 else if i < 1422 then .a18 else if i < 1426 then .b18
  else if i < 1428 then .entry18A else if i < 1432 then .additional18B
  else if i = 1432 then .invasion18C else if i < 1435 then .r19a
  else if i = 1435 then .r19b else if i = 1436 then .a20 else if i = 1437 then .depository21
  else if i = 1438 then .car else if i = 1439 then .carArmed else .carGun
def capString : Cap → String
  | .life => "Life"
  | .noExpressCap => "?"
  | .years k => toString k
def regression : IO Unit := do
  for i in [1404:1441] do
    let (ok,lo,grid) := probe i
    unless ok == yes && lo.isSome do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i} {lo.getD 0} {grid.getD 0} {capString (cap (chargeAt i))}"
#eval regression
end Robbery

#print axioms Robbery.displayIndependent
#print axioms Robbery.concealedFirearm
#print axioms Robbery.noWeaponInference
#print axioms Robbery.controlPath
#print axioms Robbery.fearAlone
#print axioms Robbery.noTheft
#print axioms Robbery.gridChanges
#print axioms Robbery.disguise
#print axioms Robbery.forceAfterAbandonment
#print axioms Robbery.noSummation
#print axioms Robbery.unresolvedPrior
#print axioms Robbery.senior
#print axioms Robbery.splitIntent
#print axioms Robbery.ageNotInGeneral
#print axioms Robbery.otherWeapon18
#print axioms Robbery.armedHistoryNotFirearmHistory
#print axioms Robbery.endpoint
#print axioms Robbery.repeatBoundary
#print axioms Robbery.entryTiming
#print axioms Robbery.noInjuryNeeded
#print axioms Robbery.laterKnowledge
#print axioms Robbery.stateTerms
#print axioms Robbery.higherUnknown
#print axioms Robbery.paroleDiffers
#print axioms Robbery.felonyRequired
#print axioms Robbery.temporalAsymmetry
#print axioms Robbery.capacityDifference
#print axioms Robbery.machineAlternative
#print axioms Robbery.missingSemi
#print axioms Robbery.precedentWitness
#print axioms Robbery.differenceIff
#print axioms Robbery.barUntilMinimum
#print axioms Robbery.service
#print axioms Robbery.adultGate
#print axioms Robbery.emergencyConditions
#print axioms Robbery.assaultBeforeTaking
#print axioms Robbery.unsuccessfulCompulsion
#print axioms Robbery.separateMeans
#print axioms Robbery.carIntent
#print axioms Robbery.localAlternative
#print axioms Robbery.fineParsing
#print axioms Robbery.gunThreshold
