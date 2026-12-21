import Std
/- M.G.L. c.266 §§16–20B. Source-specific candidate findings, not a verdict.
   Facts refer to one actor, event and identified place. No offence stacking. -/
namespace MAEntry
abbrev Tri := Option Bool
def conj : Tri → Tri → Tri
 | some false, _ | _, some false => some false
 | some true, some true => some true
 | _, _ => none
def disj : Tri → Tri → Tri
 | some true, _ | _, some true => some true
 | some false, some false => some false
 | _, _ => none
def inv (t : Tri) := t.map Bool.not
infixr:56 " ⋏ " => conj
infixr:52 " ⋎ " => disj
-- c.278 §10: absolute minutes on one local mean-time axis around a single
-- sunset and the next sunrise. Exact endpoints left open; use the legal
-- classification directly when resolved independently.
def nightAt (sunset nextSunrise minute : Nat) : Tri :=
  if nextSunrise ≤ sunset + 120 || minute < sunset || minute > nextSunrise then none
  else if minute == sunset+60 || minute+60 == nextSunrise then none
  else some (decide (sunset+60 < minute ∧ minute+60 < nextSunrise))
structure Place where
  dwelling : Tri := none
  otherBuilding : Tri := none
  ship : Tri := none
  vessel : Tri := none
  motorVehicle : Tri := none
  otherVehicle : Tri := none
  railcar : Tri := none
  truck : Tri := none
  tractorTrailer : Tri := none
  trailer : Tri := none
  semiTrailer : Tri := none
  freightContainer : Tri := none
-- These categories can overlap. A truck's status as motor vehicle and a
-- railcar's status under the general vehicle provisions are external facts.
def Place.building (p : Place) := p.dwelling ⋎ p.otherBuilding
def Place.water (p : Place) := p.ship ⋎ p.vessel
def Place.day18 (p : Place) := p.building ⋎ p.water ⋎ p.motorVehicle
def Place.general (p : Place) := p.day18 ⋎ p.otherVehicle
def Place.freight (p : Place) :=
  p.truck ⋎ p.tractorTrailer ⋎ p.trailer ⋎ p.semiTrailer ⋎ p.freightContainer
structure Firearm where
  armedAtTime : Tri := none
  itemWithinPositiveDefinition121 : Tri := none
  antique : Tri := none
  permanentlyInoperable : Tri := none
def Firearm.applies (f : Firearm) :=
  f.armedAtTime ⋏ f.itemWithinPositiveDefinition121 ⋏ inv (f.antique ⋎ f.permanentlyInoperable)

structure Theft where
  wrongfullyTookAndCarried : Tri := none
  personalPropertyOfAnother : Tri := none
  intentPermanentDeprivation : Tri := none
  protectedByBuilding : Tri := none
def Theft.steals (t : Theft) :=
  t.wrongfullyTookAndCarried ⋏ t.personalPropertyOfAnother ⋏ t.intentPermanentDeprivation
structure Deposit where
  safeVaultOrOtherValuablesDepositoryOfAnother : Tri := none
  completedProhibitedAct : Tri := none
  qualifyingAttempt : Tri := none
  larcenyIntentAtAct : Tri := none
  felonyIntentAtAct : Tri := none
def Deposit.applies (d : Deposit) :=
  d.safeVaultOrOtherValuablesDepositoryOfAnother ⋏
  (d.completedProhibitedAct ⋎ d.qualifyingAttempt) ⋏ (d.larcenyIntentAtAct ⋎ d.felonyIntentAtAct)

structure Event where
  place : Place := {}
  night : Tri := none
  unauthorizedEntryOfAnother : Tri := none
  breaking : Tri := none
  felonyIntentAtRelevantTime : Tri := none
  misdemeanorIntentAtRelevantTime : Tri := none
  lawfulOccupantPutInFear : Tri := none
  byFalsePretenses : Tri := none
  laterLarcenyUnder30 : Tri := none
  weapon : Firearm := {}
  theft : Theft := {}
  deposit : Deposit := {}
def Event.felonyEntry (x : Event) := x.unauthorizedEntryOfAnother ⋏ x.felonyIntentAtRelevantTime
def Event.brokeIn (x : Event) := x.unauthorizedEntryOfAnother ⋏ x.breaking
def Event.night16 (x : Event) := x.place.general ⋏ x.brokeIn ⋏ x.felonyIntentAtRelevantTime ⋏ x.night
def Event.route17 (x : Event) :=
  x.place.general ⋏ x.felonyEntry ⋏ ((x.night ⋏ inv x.breaking) ⋎ (inv x.night ⋏ x.breaking))
def Event.day18 (x : Event) := x.place.day18 ⋏ x.felonyEntry ⋏ x.breaking ⋏ inv x.night
def Event.night18 (x : Event) := x.place.dwelling ⋏ x.felonyEntry ⋏ inv x.breaking ⋏ x.night
-- Hold the route fixed to isolate the Lockwood issue. Compare only the fear condition.
def Event.route18 (x : Event) := x.day18 ⋎ x.night18
def Event.naive18 (x : Event) := x.route18 ⋏ inv x.lawfulOccupantPutInFear
-- 8.104 proof test, distinct from the time-indexed catalog. 8.100 note:
-- lack of sufficient proof of nighttime is not an affirmative finding of daytime.
def Event.proof104 (x : Event) := x.place.day18 ⋏ x.brokeIn ⋏ x.felonyIntentAtRelevantTime
def Event.lesserAvailable (x : Event) (instructionAppropriate nightProved : Tri) :=
  x.proof104 ⋏ instructionAppropriate ⋏ inv nightProved
def Event.falseEntry (x : Event) :=
  x.place.dwelling ⋏ x.unauthorizedEntryOfAnother ⋏ x.byFalsePretenses ⋏ inv x.breaking ⋏
   (x.felonyIntentAtRelevantTime ⋎ x.laterLarcenyUnder30)
-- No automatic transfer of Lockwood to §18A.
def Event.text18A (x : Event) := x.falseEntry ⋏ inv x.lawfulOccupantPutInFear
def Event.theft20 (x : Event) :=
  x.theft.steals ⋏ ((x.place.building ⋏ x.theft.protectedByBuilding) ⋎ x.place.water ⋎ x.place.railcar)
inductive Section where | s16 | s16A | s17 | s18 | s18A | s19 | s20 | s20A | s20B
 deriving DecidableEq, Repr
def applies (x : Event) : Section → Tri
 | .s16 => x.night16 ⋎ x.deposit.applies
 | .s16A => x.place.general ⋏ x.brokeIn ⋏ x.misdemeanorIntentAtRelevantTime
 | .s17 => x.route17 ⋏ x.lawfulOccupantPutInFear
 | .s18 => x.route18
 | .s18A => x.text18A
 | .s19 => x.place.railcar ⋏ x.felonyEntry ⋏ (x.breaking ⋎ x.night)
 | .s20 => x.theft20
 | .s20A => x.place.freight ⋏ x.felonyEntry
 | .s20B => x.place.freight ⋏ x.theft.steals

-- Fines in whole USD; imprisonment in whole months; omitted bounds remain unspecified.
inductive Venue where | state | jail | correction | unspecified deriving DecidableEq, Repr
inductive Penalty where
 | term (venue : Venue) (minimum maximum : Option Nat)
 | fine (maxUSD : Nat)
 | paired (venue : Venue) (maxMonths maxUSD : Nat)
 deriving DecidableEq, Repr
def armedPenalty : List Penalty :=
  [.term .state (some 84) none,.term .correction (some 24) (some 30)]
def regular : Section → List Penalty
 | .s16 => [.term .state none (some 240),.term .jail none (some 30),.term .correction none (some 30)]
 | .s16A => [.fine 200,.term .unspecified none (some 6),.paired .unspecified 6 200]
 | .s17 => [.term .state none (some 120)]
 | .s18 => [.term .state none (some 120),.paired .jail 24 500]
 | .s18A => [.term .state none (some 120),.paired .correction 24 5000]
 | .s19 | .s20A => [.term .state none (some 120),.paired .correction 24 500]
 | .s20 | .s20B => [.term .state none (some 60),.fine 500,.term .jail none (some 24)]
-- Conservative common portion of §18A. The final phrase might also allow
-- a state-prison term combined with the fine. Do not silently choose.
def possible18A := regular .s18A ++ [.paired .state 120 5000]
def selection (s : Section) (armed : Tri) : Option (List Penalty) :=
  match s with
  | .s17 | .s18 => armed.map fun b => if b then armedPenalty else regular s
  | _ => some (regular s)
def sanctions (x : Event) (s : Section) :=
  match applies x s with
  | some false => some []
  | none => none
  | some true => selection s x.weapon.applies
def barredByArmedStateFloor (months : Nat) := decide (months < 84)
def insideArmedLocalText (m : Nat) := decide (24 ≤ m ∧ m ≤ 30)
def insideTableStateRange (m : Nat) := decide (84 ≤ m ∧ m ≤ 120)

def blankPlace : Place := ⟨some false,some false,some false,some false,some false,some false,
                          some false,some false,some false,some false,some false,some false⟩
def office : Place := { blankPlace with otherBuilding := some true }
def home : Place := { blankPlace with dwelling := some true }
def day : Event :=
  { place := office, night := some false, unauthorizedEntryOfAnother := some true, breaking := some true,
    felonyIntentAtRelevantTime := some true, weapon := { armedAtTime := some false } }
def clearTheft : Theft := ⟨some true,some true,some true,some true⟩
def gun : Firearm := ⟨some true,some true,some false,some false⟩

theorem nightInterior (s r t : Nat) (h1 : s+60 < t) (h2 : t+60 < r) :
    nightAt s r t = some true := by
  simp only [nightAt, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq]
  split <;> try omega
  split <;> simp_all <;> omega
theorem duskAndDawn :
    nightAt 1080 1800 1110 = some false ∧ nightAt 1080 1800 1140 = none ∧
    nightAt 1080 1800 1141 = some true ∧ nightAt 1080 1800 1740 = none ∧
    nightAt 1080 1800 1750 = some false := by decide
theorem actualMismatch (x : Event) (h : x.route18 = some true) :
    (x.naive18 ≠ applies x .s18) ↔ x.lawfulOccupantPutInFear ≠ some false := by
  simp only [Event.naive18, applies, h]
  cases x.lawfulOccupantPutInFear with
  | none => decide
  | some b => cases b <;> decide
theorem knownFear :
    let x := { day with lawfulOccupantPutInFear := some true }
    applies x .s17 = some true ∧ applies x .s18 = some true ∧ x.naive18 = some false := by decide
theorem unknownFear :
    applies day .s17 = none ∧ applies day .s18 = some true ∧ day.naive18 = none := by decide
theorem noFear :
    let x := { day with lawfulOccupantPutInFear := some false }
    applies x .s17 = some false ∧ applies x .s18 = some true ∧ x.naive18 = some true := by decide
theorem unknownClock :
    let x := { day with night := none }
    x.night16 = none ∧ x.day18 = none ∧ x.proof104 = some true ∧
    x.lesserAvailable (some true) (some false) = some true ∧ x.lesserAvailable (some true) none = none := by decide
theorem homeAtNight :
    let x := { day with night := some true, breaking := some false }
    applies x .s18 = some false ∧ applies { x with place := home } .s18 = some true := by decide
theorem motorDistinction :
    let x := { day with place := { blankPlace with otherVehicle := some true }, lawfulOccupantPutInFear := some true }
    applies x .s17 = some true ∧ applies x .s18 = some false := by decide
theorem noCompletedTheftRequired :
    let d : Deposit := ⟨some true,some false,some true,some true,some false⟩
    applies { deposit := d, night := some false } .s16 = some true := by decide
theorem misdemeanorAtEitherTime :
    let x := { day with misdemeanorIntentAtRelevantTime := some true, night := none }
    applies x .s16A = some true := by decide
theorem laterLarceny :
    let x := { day with
      place := home, breaking := some false, felonyIntentAtRelevantTime := some false,
      byFalsePretenses := some true, laterLarcenyUnder30 := some true, lawfulOccupantPutInFear := some false }
    applies x .s18A = some true ∧ applies x .s18 = some false ∧
    applies { x with lawfulOccupantPutInFear := none } .s18A = none := by decide
theorem railVsFreight :
    let x := { day with place := { blankPlace with railcar := some true }, breaking := some false }
    let y := { x with place := { blankPlace with freightContainer := some true } }
    applies x .s19 = some false ∧ applies { x with night := some true } .s19 = some true ∧
    applies y .s20A = some true := by decide
theorem mereLocationInsufficient :
    let x := { day with theft := clearTheft }
    applies x .s20 = some true ∧
    applies { x with theft := { clearTheft with protectedByBuilding := some false } } .s20 = some false := by decide
theorem antiqueOrInoperable :
    gun.applies = some true ∧ ({ gun with antique := some true } : Firearm).applies = some false ∧
    ({ gun with permanentlyInoperable := some true } : Firearm).applies = some false := by decide
theorem noWeaponGuess :
    sanctions { day with weapon := {} } .s18 = none ∧
    sanctions { day with weapon := gun } .s18 = some armedPenalty ∧
    sanctions day .s18 = some (regular .s18) := by decide
theorem pairedNotAlone :
    Penalty.fine 500 ∉ regular .s18 ∧ Penalty.fine 500 ∈ regular .s20 ∧
    Penalty.paired .jail 24 500 ∈ regular .s18 ∧ regular .s18 ≠ regular .s19 := by decide
theorem noImputedStateMaximum :
    Penalty.term .state (some 84) none ∈ armedPenalty ∧
    Penalty.term .state (some 84) (some 120) ∉ armedPenalty ∧
    insideTableStateRange 121 = false ∧ barredByArmedStateFloor 121 = false := by decide
theorem localRange :
    insideArmedLocalText 23 = false ∧ insideArmedLocalText 24 = true ∧
    insideArmedLocalText 30 = true ∧ insideArmedLocalText 31 = false := by decide
theorem interpretationDifference :
    Penalty.paired .state 120 5000 ∉ regular .s18A ∧ Penalty.paired .state 120 5000 ∈ possible18A := by decide
end MAEntry
#print axioms MAEntry.nightInterior
#print axioms MAEntry.duskAndDawn
#print axioms MAEntry.actualMismatch
#print axioms MAEntry.knownFear
#print axioms MAEntry.unknownFear
#print axioms MAEntry.noFear
#print axioms MAEntry.unknownClock
#print axioms MAEntry.homeAtNight
#print axioms MAEntry.motorDistinction
#print axioms MAEntry.noCompletedTheftRequired
#print axioms MAEntry.misdemeanorAtEitherTime
#print axioms MAEntry.laterLarceny
#print axioms MAEntry.railVsFreight
#print axioms MAEntry.mereLocationInsufficient
#print axioms MAEntry.antiqueOrInoperable
#print axioms MAEntry.noWeaponGuess
#print axioms MAEntry.pairedNotAlone
#print axioms MAEntry.noImputedStateMaximum
#print axioms MAEntry.localRange
#print axioms MAEntry.interpretationDifference
