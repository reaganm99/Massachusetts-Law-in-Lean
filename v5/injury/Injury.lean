import Std
namespace MAInjury
inductive T where | y | n | u deriving DecidableEq, Repr
open T
def conj : T → T → T
| y,b => b
| n,_ => n
| u,n => n
| u,_ => u
def disj : T → T → T
| n,b => b
| y,_ => y
| u,y => y
| u,_ => u
def neg : T → T | y => n | n => y | u => u
infixr:61 " ⋏ " => conj
infixr:58 " ⋎ " => disj
def test (b : Bool) := if b then y else n
def agree (a b : T) := if a = b then a else u
def less (age : Option Nat) (cutoff : Nat) := age.elim u (fun a => test (a < cutoff))

-- A fact is a legal or evidentiary finding for a single incident and victim.
-- A prior always means an applicable conviction before this offense.
inductive F where
| assault | battery | collectingLoan | repeatLoan | felonyCompleted | paidForIt | promisedForIt
| fire1 | fire2 | fire5 | fire5A | fire7 | injuryToFirefighterCaused | firefighterOnDuty
| emt | ambulanceOperator | ambulanceAttendant | licensedProvider | intern | licensedTraineeOrOfficer
| facilityOrStaff111 | publicHospitalOrStaff | treating | transporting | onDuty | knowsStatusAndService
| substantialPhysicalImpairment | listedInjuryJ | injuryFromRepeatedHarm | substantialHealthPeril
| permanentDisfigurement | functionalLossOrImpairment | protracted | substantialDeathRisk
| parent | guardian | institutionEmployee | temporaryEquivalentCare | permanentEquivalentCare
| intentionalConductOrOmission | awareVeryLikelyHarm | reasonableRecognitionOnKnownFacts
| permitsInjury | permitsOtherBatteryCausingInjury | injuryByBattery
| substantialRisk | unjustifiable | awareOfRisk | consciouslyDisregards | grossDeviation
| riskOfSeriousInjuryL | createsRisk | dutyToAct | failedReasonableSteps
| listedMaimingAct | maliciousMaimIntent | touching | dangerousMeans14 | qualifyingResultCaused14
| underlyingMayhemByOther | privyToIntent | present | aidsCommission | sharesRequiredIntent
| intentKill | mitigated | justifiedOrExcused | intentMaimAs14 | overtProximateAct
| expresslyEnumeratedMeans16 | nonachievement | dangerousWeaponAssault | prior15Ba | prior15Aa
| prior18a | charged15Ba | authorizedRecommendation | commissionerApproves | officerCustody
| qualifyingFuneral | criticalRelativeVisit | unavailableEmergencyCare
| syringeOrNeedle | otherCoveredInstrument
| intentionalActD | modeOneWithStatutoryThreshold | modeTwo | actualInterferenceCaused
| specificPurposeToInterfere | bodilyInjuryCausedD | pregnantAtTime | knowsPregnancy | reasonToKnow
| convictionD | priorD | likeState | likeFederal | likeMilitary | likeTerritorial | likeTribal
| knowsOrder | orderActiveAgainstActorForVictim | qualifyingRelief
| violationD | cwofD | goodCause | specificWrittenReasons | unsuitableByProgram
| qualifyingFirearm121 | antique | permanentlyInoperable | batteryByDischarge
| intendedBatteryByDischarge | proximateActF
deriving DecidableEq, BEq, Repr

inductive RiskCode where
| s13B | s13Bhalf | s13BthreeQuarters | s13H | s22 | s22A | s22B | s22C
| s23 | s23A | s23B | s24 | s24B | other | unknown
deriving DecidableEq, Repr
inductive OrderCode where
| c208s18 | c208s34B | c208s34C | c209s32 | c209As3 | c209As4 | c209As5
| c209Cs15 | c209Cs20 | other | unknown
deriving DecidableEq, Repr
structure Case where
  facts : F → T := fun _ => u
  age : Option Nat := none
  accusedAge : Option Nat := none
  riskCode : RiskCode := .unknown
  orderCode : OrderCode := .unknown
instance : CoeFun Case (fun _ => F → T) := ⟨Case.facts⟩

def loan (x : Case) := x .battery ⋏ x .collectingLoan
def fire (x : Case) := (x .fire1 ⋎ x .fire2 ⋎ x .fire5 ⋎ x .fire7) ⋏
  x .injuryToFirefighterCaused ⋏ x .firefighterOnDuty
def forHire (x : Case) := x .felonyCompleted ⋏ (x .paidForIt ⋎ x .promisedForIt)
def provider (x : Case) := x .emt ⋎ x .ambulanceOperator ⋎ x .ambulanceAttendant ⋎
  x .licensedProvider ⋎ x .intern ⋎ x .licensedTraineeOrOfficer ⋎ x .facilityOrStaff111 ⋎
  x .publicHospitalOrStaff
def literalI (x : Case) := (x .assault ⋎ x .battery) ⋏ provider x ⋏
  (x .treating ⋎ x .transporting) ⋏ x .onDuty
def medic (x : Case) := literalI x ⋏ x .knowsStatusAndService

-- §13J actual bodily injury; §13L addresses qualifying risk, even without injury.
def bodilyJ (x : Case) := x .substantialPhysicalImpairment ⋎ x .listedInjuryJ ⋎
  x .injuryFromRepeatedHarm ⋎ x .substantialHealthPeril
def seriousResult (x : Case) (requiresDuration : Bool) :=
  x .permanentDisfigurement ⋎ x .substantialDeathRisk ⋎
  (x .functionalLossOrImpairment ⋏ if requiresDuration then x .protracted else y)
def minorJ (x : Case) := less x.age 14
def directJ (x : Case) := minorJ x ⋏ x .battery ⋏ x .injuryByBattery ⋏ bodilyJ x
def careJ (x : Case) := x .parent ⋎ x .guardian ⋎ x .institutionEmployee ⋎
  x .temporaryEquivalentCare ⋎ x .permanentEquivalentCare
def recklessJ (x : Case) := x .intentionalConductOrOmission ⋏
  (x .awareVeryLikelyHarm ⋎ x .reasonableRecognitionOnKnownFacts)
def permitJ (x : Case) := minorJ x ⋏ careJ x ⋏ recklessJ x ⋏
  (x .permitsInjury ⋎ x .permitsOtherBatteryCausingInjury) ⋏ bodilyJ x
def listedRisk : RiskCode → T | .unknown => u | .other => n | _ => y
def recklessL (x : Case) := x .unjustifiable ⋏ x .awareOfRisk ⋏
  x .consciouslyDisregards ⋏ x .grossDeviation
def endanger (x : Case) := less x.age 18 ⋏ x .substantialRisk ⋏
  (x .riskOfSeriousInjuryL ⋎ listedRisk x.riskCode) ⋏ recklessL x ⋏
  (x .createsRisk ⋎ (x .dutyToAct ⋏ x .failedReasonableSteps))

-- §§14, 15, 16. The second mayhem theory requires the prescribed causal result.
def mayhemI (x : Case) := x .listedMaimingAct ⋏ x .maliciousMaimIntent
def mayhemII (x : Case) := x .touching ⋏ x .dangerousMeans14 ⋏ x .maliciousMaimIntent ⋏
  x .qualifyingResultCaused14
def participation (x : Case) := x .underlyingMayhemByOther ⋏ x .sharesRequiredIntent ⋏
  (x .privyToIntent ⋎ (x .present ⋏ x .aidsCommission))
def mayhem (x : Case) := mayhemI x ⋎ mayhemII x ⋎ participation x
def murderMind (x : Case) := x .intentKill ⋏ neg (x .justifiedOrExcused ⋎ x .mitigated)
def assaultMurder (x : Case) := x .assault ⋏ murderMind x
def assault15 (x : Case) := assaultMurder x ⋎ (x .assault ⋏ x .intentMaimAs14)
def attempted16 (x : Case) := murderMind x ⋏ x .overtProximateAct ⋏
  (x .expresslyEnumeratedMeans16 ⋎ neg (assaultMurder x))
-- Differential checks only. Nonachievement is not a distinct element per LaBrie.
def extraFailure16 (x : Case) := attempted16 x ⋏ x .nonachievement
def attemptElements (intent proximateAct : T) := intent ⋏ proximateAct
def restrictedScenario (intent proximateAct failed : T) :=
  attemptElements intent proximateAct ⋏ failed

-- §15B general and elder clauses. The ordinary clause has no age exclusion.
def dangerous (x : Case) := x .assault ⋏ x .dangerousWeaponAssault
def elderB (x : Case) := dangerous x ⋏ neg (less x.age 60)
def previousB (x : Case) := x .prior15Ba ⋎ x .prior15Aa ⋎ x .prior18a
def repeatB (x : Case) := elderB x ⋏ previousB x
def excluded87 (x : Case) := x .charged15Ba ⋏ neg (less x.accusedAge 18)
def temporaryPermission (x : Case) := repeatB x ⋏ x .authorizedRecommendation ⋏
  x .commissionerApproves ⋏ x .officerCustody ⋏
  (x .qualifyingFuneral ⋎ x .criticalRelativeVisit ⋎ x .unavailableEmergencyCare)
def instrumentC (x : Case) := x .syringeOrNeedle ⋎ x .otherCoveredInstrument

-- §15D. The mode inputs attest the statutory physical findings, not how to act.
def baseD (x : Case) := x .intentionalActD ⋏
  (x .modeOneWithStatutoryThreshold ⋎ x .modeTwo) ⋏ x .actualInterferenceCaused
def specificD (x : Case) := baseD x ⋏ x .specificPurposeToInterfere
def pregnancyD (x : Case) := x .pregnantAtTime ⋏ (x .knowsPregnancy ⋎ x .reasonToKnow)
def priorD (x : Case) := x .priorD ⋎ x .likeState ⋎ x .likeFederal ⋎
  x .likeMilitary ⋎ x .likeTerritorial ⋎ x .likeTribal
def listedOrderD : OrderCode → T
| .c208s34C | .other => n
| .unknown => u
| _ => y
def listedOrderA : OrderCode → T | .other => n | .unknown => u | _ => y
def orderD (x : Case) := listedOrderD x.orderCode ⋏ x .knowsOrder ⋏
  x .orderActiveAgainstActorForVictim ⋏ x .qualifyingRelief
def programD (x : Case) := (x .violationD ⋎ x .cwofD) ⋏
  neg ((x .goodCause ⋏ x .specificWrittenReasons) ⋎ x .unsuitableByProgram)
def firearm (x : Case) := x .qualifyingFirearm121 ⋏ neg (x .antique ⋎ x .permanentlyInoperable)

def applies (x : Case) : Nat → T
| 1336 => loan x ⋏ neg (x .repeatLoan)
| 1337 => loan x ⋏ x .repeatLoan
| 1341 => fire x
| 1346 => forHire x
| 1357 => medic x
| 1358 => permitJ x
| 1359 => permitJ x ⋏ seriousResult x true
| 1360 => directJ x
| 1361 => directJ x ⋏ seriousResult x true
| 1368 => endanger x
| 1373 => mayhem x
| 1374 => assault15 x
| 1391 => elderB x ⋏ neg (previousB x)
| 1392 => repeatB x
| 1393 => dangerous x
| 1394 => x .assault ⋏ instrumentC x
| 1395 => x .battery ⋏ instrumentC x
| 1396 => baseD x
| 1397 => baseD x ⋏ x .bodilyInjuryCausedD ⋏ seriousResult x false
| 1398 => baseD x ⋏ pregnancyD x
| 1399 => baseD x ⋏ x .convictionD ⋏ priorD x
| 1400 => baseD x ⋏ orderD x
| 1401 => x .battery ⋏ x .batteryByDischarge ⋏ firearm x
| 1402 => attemptElements (x .intendedBatteryByDischarge) (x .proximateActF) ⋏ firearm x
| 1403 => attempted16 x
| _ => u
end MAInjury
