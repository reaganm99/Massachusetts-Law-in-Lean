import Std
namespace MABurglar
inductive V where | yes | no | undetermined deriving DecidableEq, Repr
open V
def and3 : V → V → V
| no,_ => no
| yes,v => v
| undetermined,no => no
| undetermined,_ => undetermined
def or3 : V → V → V
| yes,_ => yes
| no,v => v
| undetermined,yes => yes
| undetermined,_ => undetermined
def opposite : V → V | yes => no | no => yes | undetermined => undetermined
infixr:60 " ⋏ " => and3
infixr:58 " ⋎ " => or3
def check (b : Bool) := if b then yes else no
def agree (a b : V) := if a = b then a else undetermined

-- Local mean time. Independently dated absolute minute offsets, all on the same
-- axis. Do not invent a sunrise or resolve exactly-on-the-hour cases.
structure Solar where
  sunset : Nat
  sunrise : Nat
  event : Nat
deriving Repr
def night : Option Solar → V
| none => undetermined
| some t =>
    if t.sunset + 120 ≥ t.sunrise ∨ t.event < t.sunset ∨ t.event > t.sunrise then undetermined
    else if t.event = t.sunset + 60 ∨ t.event + 60 = t.sunrise then undetermined
    else check (t.event > t.sunset + 60 && t.event + 60 < t.sunrise)

-- Legal findings and times for the same incident. Actual assault on a lawful
-- occupant supplies lawful presence. The weapon categories remain separate.
inductive F where
| dwellingOfAnother | breaking | entered | breakThenEntry | enteredThenBreak
| felonyIntentDuringBreakEntry | felonyIntentAtInitialEntry
| occupantAtEntry | lawfulArrivalDuringStay | arrivalOnlyAfterDeparture
| dangerousAtBreakOrEntry | becameDangerouslyArmedInside | actualAssaultLawfulInside
| otherAssaultLawfulInside | armedWithItemDuringOffense | qualifyingDevice
| qualifyingFrameOrReceiver | qualifyingUnfinished | antique | permanentlyInoperable
| prior14Firearm | prior14Other | prior15
| convictionPrincipal | convictionAccessory | burglary | robbery | robberyOrLarcenyPurpose
| breakingAndEntering | enteringBuilding | c265s17 | c265s18 | c265s18A | c265s18B | c265s18C
| c265s19 | c265s20 | specifiedProperty | otherPropertyOfAnother | derivedFromSameCrime
| possession | control | lawfulOwnerRequest | refused | failedToDeliver | ableToDeliver
| intentLarceny | buildingOrEnclosure | livePoultryKept | poultryOwner | authorizedAgent | employee
| suitablePlace | complaintWarrantProcessPending | foundCommitting | authorizedOfficer
| makesOrRepairs | beginsMakingOrRepair | knowingPossession | reasonableSuitability
| knowsSuitability | intendedPersonalUse | intendedAllowUse | targetListedOrDepository
| intendedTakingTherefrom | intendedOtherCrime | lawfulUsesAlso
| masterKey | intendedVehicleTheft | intendedTheftFromVehicle
| remains | withoutRight | anotherListedPremises | schoolBus90 | lawfulController
| directBan | postedBan | distinctSign | reasonablePosition | actuallySawSign
| specifiedOrderViolated | courtGaveNoticeProved | orderNoticeEstablished
| residentialTenantOrOccupant | initiallyRightful | terminatedOrAlleged
| governmentControl | notMerelyProtectedExpression
deriving DecidableEq, BEq, Repr

structure Event where
  facts : F → V := fun _ => undetermined
  breakingTime : Option Solar := none
  entryTime : Option Solar := none
  keyDesignCount : Option Nat := none
instance : CoeFun Event (fun _ => F → V) := ⟨Event.facts⟩

-- §§14–15: the second route requires felony intent on earlier entry and
-- a nighttime breaking. An earlier entry is not required to be at night.
def forward (x : Event) := x .breakThenEntry ⋏ night x.entryTime ⋏ x .felonyIntentDuringBreakEntry
def reverseRoute (x : Event) := x .enteredThenBreak ⋏ x .felonyIntentAtInitialEntry
def common (x : Event) := x .dwellingOfAnother ⋏ x .breaking ⋏ x .entered ⋏
  night x.breakingTime ⋏ (forward x ⋎ reverseRoute x)
def weapon (x : Event) := x .dangerousAtBreakOrEntry ⋎ x .becameDangerouslyArmedInside
def aggravating (x : Event) := weapon x ⋎ x .actualAssaultLawfulInside
def occupied (x : Event) := x .occupantAtEntry ⋎ x .lawfulArrivalDuringStay ⋎
  x .actualAssaultLawfulInside ⋎ x .otherAssaultLawfulInside
def aggravated (x : Event) := common x ⋏ occupied x ⋏ aggravating x
def instantOnly (x : Event) := common x ⋏ x .occupantAtEntry ⋏ aggravating x
def unarmed (x : Event) := common x ⋏ opposite (aggravating x ⋎ x .otherAssaultLawfulInside)
def firearm (x : Event) := x .armedWithItemDuringOffense ⋏
  (x .qualifyingDevice ⋎ x .qualifyingFrameOrReceiver ⋎ x .qualifyingUnfinished) ⋏
  opposite (x .antique ⋎ x .permanentlyInoperable)
def prior14 (x : Event) := x .prior14Firearm ⋎ x .prior14Other
def prior15 (x : Event) := prior14 x ⋎ x .prior15
def suspensionProbationBar (x : Event) := aggravated x ⋏ prior14 x

-- "subsequent such offense" after the firearm sentence. Keep a sensitivity
-- analysis for a prior §14 offense without a firearm.
inductive PriorScope where | firearmOnly | all14 deriving DecidableEq, Repr
def firearmPrior (x : Event) : PriorScope → V
| .firearmOnly => x .prior14Firearm
| .all14 => prior14 x
def aggravatedRow (x : Event) (reading : PriorScope) : Nat → V
| 1525 => aggravated x ⋏ opposite (firearm x) ⋏ opposite (prior14 x)
| 1526 => aggravated x ⋏ opposite (firearm x) ⋏ prior14 x
| 1527 => aggravated x ⋏ firearm x ⋏ opposite (firearmPrior x reading)
| 1528 => aggravated x ⋏ firearm x ⋏ firearmPrior x reading
| _ => undetermined
def cautiousRow (x : Event) (i : Nat) :=
  agree (aggravatedRow x .firearmOnly i) (aggravatedRow x .all14 i)

-- c.274 §6/Dykens: no count based only on the number of acts. The legal
-- independence of the two endeavors must be established separately.
structure Attempt where
  intentToCommit15 : V
  proximateAct : V
  failedOrIntercepted : V
deriving Repr
def attempted15 (a : Attempt) := a.intentToCommit15 ⋏ a.proximateAct ⋏ a.failedOrIntercepted
def twoAttempts (a b : Attempt) (distinctAttempts : V) :=
  attempted15 a ⋏ attempted15 b ⋏ distinctAttempts

-- §21. One prior conviction with a matching property link. Straight-numbered
-- references and the interleaved §§18A–18C are tested separately.
def numbered (x : Event) := x .c265s17 ⋎ x .c265s18 ⋎ x .c265s19 ⋎ x .c265s20
def lettered (x : Event) := x .c265s18A ⋎ x .c265s18B ⋎ x .c265s18C
def entry21 (x : Event) (wideBE : Bool) :=
  (x .breakingAndEntering ⋏ (if wideBE then yes else x .robberyOrLarcenyPurpose)) ⋎
  (x .enteringBuilding ⋏ x .robberyOrLarcenyPurpose)
def predicate21 (x : Event) (wideBE includeLetters : Bool) :=
  (x .convictionPrincipal ⋎ x .convictionAccessory) ⋏
  (x .burglary ⋎ x .robbery ⋎ numbered x ⋎ (if includeLetters then lettered x else no) ⋎
   entry21 x wideBE)
def withholding (x : Event) := (x .specifiedProperty ⋎ x .otherPropertyOfAnother) ⋏
  x .derivedFromSameCrime ⋏ (x .possession ⋎ x .control) ⋏ x .lawfulOwnerRequest ⋏
  (x .refused ⋎ x .failedToDeliver) ⋏ x .ableToDeliver
def offense21 (x : Event) :=
  -- Weakest and strongest interpretations bracket the four monotone readings.
  agree (predicate21 x false false) (predicate21 x true true) ⋏ withholding x

-- §22. Disagreement limited to unbroken daytime entry; no Sunday exclusion
-- attaches to the statutory offense.
def literal22 (x : Event) := x .breaking ⋎ x .entered ⋎
  (x .entered ⋏ night x.entryTime ⋏ opposite (x .breaking))
def narrow22 (x : Event) := x .breaking ⋎ (x .entered ⋏ night x.entryTime)
def poultry (x : Event) := x .buildingOrEnclosure ⋏ x .livePoultryKept ⋏ x .intentLarceny ⋏
  agree (literal22 x) (narrow22 x)

-- §49. Suitability is not exclusivity of use. No actual entry or completed
-- theft is required by these two branches.
def implements (x : Event) :=
  (x .makesOrRepairs ⋎ x .beginsMakingOrRepair ⋎ x .knowingPossession) ⋏
  x .reasonableSuitability ⋏ x .knowsSuitability ⋏ x .targetListedOrDepository ⋏
  (x .intendedPersonalUse ⋎ x .intendedAllowUse) ⋏
  (x .intendedTakingTherefrom ⋎ x .intendedOtherCrime)
def vehicleCount (x : Event) := x.keyDesignCount.elim undetermined (fun n => check (n > 1))
def keyBranch (x : Event) := x .knowingPossession ⋏ x .masterKey ⋏ vehicleCount x ⋏
  (x .intendedVehicleTheft ⋎ x .intendedTheftFromVehicle)
def offense49 (x : Event) := implements x ⋎ keyBranch x

-- §120. Prima facie evidence does not automatically resolve the notice finding.
def posted (x : Event) := x .postedBan ⋏ x .distinctSign ⋏ x .reasonablePosition
def controllerBan (x : Event) := x .lawfulController ⋏ (x .directBan ⋎ posted x)
def noticeEvidence (x : Event) := x .courtGaveNoticeProved
def orderRoute (x : Event) := x .specifiedOrderViolated ⋏ x .orderNoticeEstablished
def holdover (x : Event) := x .residentialTenantOrOccupant ⋏ x .initiallyRightful ⋏
  x .remains ⋏ x .terminatedOrAlleged
def trespass (x : Event) := (x .entered ⋎ x .remains) ⋏
  (x .anotherListedPremises ⋎ x .schoolBus90) ⋏ x .withoutRight ⋏
  (controllerBan x ⋎ orderRoute x) ⋏ opposite (holdover x) ⋏
  (opposite (x .governmentControl) ⋎ x .notMerelyProtectedExpression)

-- Same local time-limit wording, different authorized actors. This is only a
-- conditional textual check, not authority to detain or a release instruction.
structure Period where
  elapsedMinutes : Nat
  sundayMinutes : Nat
deriving Repr
def duration : Option Period → V
| none => undetermined
| some p =>
    if p.sundayMinutes > p.elapsedMinutes then undetermined
    else check (p.elapsedMinutes - p.sundayMinutes ≤ 1440)
def processOpen (x : Event) (p : Option Period) :=
  x .suitablePlace ⋏ x .complaintWarrantProcessPending ⋏ duration p
def condition22 (x : Event) (p : Option Period) :=
  poultry x ⋏ (x .poultryOwner ⋎ x .authorizedAgent ⋎ x .employee) ⋏ processOpen x p
def condition120 (x : Event) (p : Option Period) :=
  trespass x ⋏ x .foundCommitting ⋏ x .authorizedOfficer ⋏ processOpen x p

def applies (x : Event) : Nat → V
| 1525 => cautiousRow x 1525
| 1526 => cautiousRow x 1526
| 1527 => cautiousRow x 1527
| 1528 => cautiousRow x 1528
| 1529 => unarmed x ⋏ opposite (prior15 x)
| 1530 => unarmed x ⋏ prior15 x
| 1553 => offense21 x
| 1554 => poultry x
| 1661 => offense49 x
| 1769 => trespass x
| _ => undetermined

end MABurglar
