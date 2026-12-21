import Std
namespace MAFire
inductive T where | yes | no | unknown deriving DecidableEq, Repr
open T
def both : T → T → T
| no,_ => no
| yes,t => t
| unknown,no => no
| unknown,_ => unknown
def either : T → T → T
| yes,_ => yes
| no,t => t
| unknown,yes => yes
| unknown,_ => unknown
def neg : T → T | yes => no | no => yes | unknown => unknown
infixr:63 " ⋏ " => both
infixr:61 " ⋎ " => either
def test (p : Bool) := if p then yes else no
def compareOpt (n : Option Nat) (p : Nat → Bool) := n.elim unknown (fun i => test (p i))

-- Facts apply to one incident, target, role and defendant. Liability is never inferred
-- merely from presence, a later failure to act, or contemporaneous ownership.
inductive Fact where
| ownTarget | occupied | building | usedAsDwelling | capableHousing
| adjoiningCapableDwelling | causedCapableDwellingBurn
| publicBuilding | privateBuilding | listedOtherObject | structureOrContents
| directOrCaused | aidCounselProcure | actuallyBurned | charred
| purpose | deliberateUnlawfulOrInjurious | objectivePlainStrongLikelihood | justified
| maliceEstablished | wilful | attemptAct | assistsAttempt | furtherance | statutoryPreparation
| enumeratedNaturalOrFence | personalty | anotherOwns | boat | motorVehicle90 | otherConveyance
| causedInjuryByBurning | wanton | reckless | negligent | setFire | increaseFire | harmedStandingWoodOfOther
| landOther | tenant | otherPropertyHarmed | ownLand | allowedSpreadBeyond
| controlled | leftWithoutFullExtinguishment | propertyEndangered | propertyInjured | anotherInjured
| city | acceptingTown | earlierAcceptance
| fireTownPlaintiff | extinguishingCost | filedWithinTwoYears
| fireInsuredThen | intentDefraudInsurer | intentInjureInsurer | attemptSet
| accidentalStart | ableToExtinguish | intentionalFailureCausingBurn
| actualPropertyFire | during | intentional | withoutRight | localAlarmInterference
| localApparatusDamage | preventedAlarm | obstructedExtinction | apparatusInjured
| hotelOrFamilyHotel | manager | managerAbsent | personInCharge | awareOfFireThere
| timelyDepartmentNotice | occupiedRoomThreatened | timelyCodeAlarm
| affectedOwnersGoods | stole | conveyed | concealed | deadlineExpired
| returnedInTime | ownerKnown | notifiedOwnerInTime | notifiedLocalOfficialInTime
| theftInsideBurningBuilding | theftOfRemovedAfterFireAlarm
| burnedMotorVehicle | registeredOwner | appropriateDepartment | signedUnderPerjury | requiredDetails
deriving Repr, DecidableEq, BEq

structure Incident where
  fact : Fact → T := fun _ => unknown
  valueCents : Option Nat := none
  secondsBefore : Option Nat := none
instance : CoeFun Incident (fun _ => Fact → T) := ⟨Incident.fact⟩

-- §§1, 2. The exclusion depends on the object, not guilt or a §1 conviction.
def dwelling (x : Incident) := x .usedAsDwelling ⋏ x .capableHousing
def object1 (x : Incident) := x .building ⋏
  (dwelling x ⋎ x .adjoiningCapableDwelling ⋎ x .causedCapableDwellingBurn)
def object2 (x : Incident) := neg (object1 x) ⋏
  (x .building ⋎ x .publicBuilding ⋎ x .privateBuilding ⋎ x .listedOtherObject ⋎ x .structureOrContents)
def fireAct (x : Incident) := (x .directOrCaused ⋎ x .aidCounselProcure) ⋏
  (x .actuallyBurned ⋎ x .charred)
def mind1 (x : Incident) := neg (x .justified) ⋏
  (x .purpose ⋎ (x .deliberateUnlawfulOrInjurious ⋏ x .objectivePlainStrongLikelihood))
def wm (x : Incident) := x .wilful ⋏ x .maliceEstablished ⋏ neg (x .justified)
def arson (x : Incident) := object1 x ⋏ fireAct x ⋏ mind1 x
def nonDwelling (x : Incident) := object2 x ⋏ fireAct x ⋏ wm x
-- Restricted projections of the two DGX prerequisite fields, for differential tests.
def short1 (x : Incident) := x .building ⋏ (dwelling x ⋎ x .adjoiningCapableDwelling)
def short2 (x : Incident) := x .publicBuilding

-- §5. Value in cents only for the residual personal-property category.
def over25 (x : Incident) := compareOpt x.valueCents (fun c => c > 2500)
def object5 (x : Incident) := x .boat ⋎ x .motorVehicle90 ⋎ x .otherConveyance ⋎
  (x .anotherOwns ⋏ (x .enumeratedNaturalOrFence ⋎ (x .personalty ⋏ over25 x)))
def property5 (x : Incident) := object5 x ⋏ wm x ⋏ (fireAct x ⋎ x .causedInjuryByBurning)
-- §5A. Specific purpose includes procurement. A statutory preparation is input as
-- a legal finding, without implementing operational details of fire-setting.
def attempt (x : Incident) (target : T) := target ⋏ wm x ⋏ x .purpose ⋏
  (x .attemptAct ⋎ x .assistsAttempt ⋎ x .furtherance ⋎ x .statutoryPreparation)

def spreadMind (x : Incident) := x .wilful ⋎ x .negligent
def wood7 (x : Incident) := (x .wanton ⋎ x .reckless) ⋏ (x .setFire ⋎ x .increaseFire) ⋏
  x .harmedStandingWoodOfOther
def injury8 (x : Incident) := x .otherPropertyHarmed ⋏
  ((x .landOther ⋏ neg (x .tenant) ⋏ (x .setFire ⋎ x .increaseFire)) ⋎
   (x .ownLand ⋏ spreadMind x ⋏ x .allowedSpreadBeyond))
def townRecovery (x : Incident) := injury8 x ⋏ x .fireTownPlaintiff ⋏
  x .extinguishingCost ⋏ x .filedWithinTwoYears

def accepted (x : Incident) := x .acceptingTown ⋎ x .earlierAcceptance
def first9 (x : Incident) := neg (x .ownLand ⋎ x .controlled) ⋏ x .setFire ⋏
  x .leftWithoutFullExtinguishment
def later9 (x : Incident) := spreadMind x ⋏
  ((neg (x .ownLand ⋎ x .controlled) ⋏ x .setFire ⋏
    (x .propertyEndangered ⋎ x .propertyInjured ⋎ x .otherPropertyHarmed)) ⋎
   (x .ownLand ⋏ x .allowedSpreadBeyond ⋏ (x .anotherInjured ⋎ x .otherPropertyHarmed)))
inductive Reach where | allClauses | firstOnly deriving Repr, DecidableEq
def nine (x : Incident) (reading : Reach) := neg (x .city) ⋏
  ((accepted x ⋏ first9 x) ⋎ ((if reading = .allClauses then accepted x else yes) ⋏ later9 x))
def consensus (a b : T) := if a = b then a else unknown
def town9 (x : Incident) := consensus (nine x .allClauses) (nine x .firstOnly)
def damage9 (x : Incident) (causalDamages : T) := town9 x ⋏ causalDamages
def split9 (fineCents complainant town : Nat) : Prop :=
  complainant = town ∧ complainant + town = fineCents

-- §10: intentional omission with ability and causal effect per Cali, not §1.
def omission10 (x : Incident) := x .accidentalStart ⋏ x .ableToExtinguish ⋏
  x .intentionalFailureCausingBurn
def insurer (x : Incident) := (x .building ⋎ x .personalty) ⋏ x .fireInsuredThen ⋏
  (x .intentDefraudInsurer ⋎ x .intentInjureInsurer) ⋏ x .wilful ⋏
  (fireAct x ⋎ x .attemptSet ⋎ omission10 x)

-- §§11–13A. Seconds are elapsed before an actual fire, not time after it.
def before11 (x : Incident) := x .actualPropertyFire ⋏
  compareOpt x.secondsBefore (fun t => 0 < t && t ≤ 86400) ⋏
  x .wilful ⋏ x .intentional ⋏ x .withoutRight ⋏
  (x .localAlarmInterference ⋎ x .localApparatusDamage)
def during12 (x : Incident) := x .actualPropertyFire ⋏ x .during ⋏ wm x ⋏
  (x .localAlarmInterference ⋎ x .localApparatusDamage ⋎ x .preventedAlarm ⋎ x .obstructedExtinction)
def apparatus13 (x : Incident) := (x .wanton ⋎ x .maliceEstablished) ⋏
  (x .apparatusInjured ⋎ x .localApparatusDamage)
def notifyDuty (x : Incident) := x .hotelOrFamilyHotel ⋏ x .awareOfFireThere ⋏
  (x .manager ⋎ (x .managerAbsent ⋏ x .personInCharge))
def alarmDuty (x : Incident) := notifyDuty x ⋏ x .occupiedRoomThreatened
def hotel13A (x : Incident) := (notifyDuty x ⋏ neg (x .timelyDepartmentNotice)) ⋎
  (alarmDuty x ⋏ neg (x .timelyCodeAlarm))

-- §§23,24. A directory cross-reference cannot replace independent elements.
def notice23 (x : Incident) := (x .ownerKnown ⋏ x .notifiedOwnerInTime) ⋎
  (neg (x .ownerKnown) ⋏ x .notifiedLocalOfficialInTime)
def larceny23 (x : Incident) := x .affectedOwnersGoods ⋏
  (x .stole ⋎ x .conveyed ⋎ x .concealed) ⋏ neg (x .returnedInTime ⋎ notice23 x) ⋏
  (if x .deadlineExpired = yes then yes else unknown)
def stealing24 (x : Incident) := x .theftInsideBurningBuilding ⋎ x .theftOfRemovedAfterFireAlarm
def grid (x : Incident) (i : Nat) (middleClosed : Bool) :=
  compareOpt x.valueCents fun v => match i with
  | 1555 => v < 1000000
  | 1556 => 1000000 ≤ v && (if middleClosed then v ≤ 5000000 else v < 5000000)
  | 1557 => v ≥ 5000000
  | _ => false
def indexed23 (x : Incident) (i : Nat) := larceny23 x ⋏ consensus (grid x i true) (grid x i false)
def report29B (x : Incident) := x .burnedMotorVehicle ⋏ x .registeredOwner
def complete29B (x : Incident) := x .appropriateDepartment ⋏ x .signedUnderPerjury ⋏ x .requiredDetails

def applies (x : Incident) : Nat → T
| 1511 => arson x
| 1512 => nonDwelling x
| 1513 => property5 x
| 1514 => attempt x (object1 x)
| 1515 => attempt x (object2 x)
| 1516 => attempt x (object5 x)
| 1517 => wood7 x
| 1518 => injury8 x
| 1519 => town9 x
| 1520 => insurer x
| 1521 => before11 x
| 1522 => during12 x
| 1523 => apparatus13 x
| 1524 => hotel13A x
| 1555 => indexed23 x 1555
| 1556 => indexed23 x 1556
| 1557 => indexed23 x 1557
| _ => unknown

end MAFire
