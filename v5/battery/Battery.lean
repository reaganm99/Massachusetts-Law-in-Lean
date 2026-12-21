import Std
namespace MABattery

inductive T where | y | n | u deriving Repr, DecidableEq
open T
def conj : T → T → T
| n, _ | _, n => n
| y, y => y
| _, _ => u
def disj : T → T → T
| y, _ | _, y => y
| n, n => n
| _, _ => u
def neg : T → T | y => n | n => y | u => u
infixr:60 " ⋏ " => conj
infixr:56 " ⋎ " => disj

inductive Fact where
| attemptForce | intendedHarm | closeEnough | objectiveImmediateRisk | intentFear | perceivedRisk
| intentionalTouch | likelyHarm | consent | voluntaryReckless | injuryCaused | justified
| disfigurePermanent | impaired | protracted | deathRisk
| pregnant | knowsPregnancy | reasonPregnancy | knowsOrder | activeAgainstActorForVictim
| vacateRestrainOrNoContact | complaintA | appearanceLikely
| marriedEver | commonChild | substantiveRelationship | livedTogether | kin
| conviction | priorM | violationM | cwofM | goodCause | writtenFindings | unsuitable
| misdemeanor | forceElement | attemptedForceElement | deadlyThreatElement
| publicEmployee | transitWorker | contractedOrEmployedTransit | onDuty | knowsStatus
| police | disarmAttempt | operatingTransitVehicle | probableCause
| victimID | knowsID | actorID | indecentAB | subsequentF
| longImpairment | restrictsCareOrProtection | substantialPhysicalImpairment
| careResponsibility | reasonableHealthRisk | minorActor | adjudgedIncompetent
| relativePrimaryCare | specifiedFiduciaryWithDuty | bargainBenefitPrimaryCare
| volunteeredPrimary | regularHousehold | apparentReliance
| wantonOrReckless | competentDirection | solePrayerGround | establishedPractice
| competentPrayerDirection | properProxyPrayerDirection | permitsInjury | permitsOtherABCausing
| commitsOrAllows | contact | failureNecessaryCare | medicationIsolationRestraint | harm | substantialLikelihood
deriving Repr, DecidableEq, BEq

inductive Basis where
| c208s18 | c208s34B | c208s34C | c209s32 | c209As3 | c209As4 | c209As5 | c209Cs15 | c209Cs20
| other | unknown
deriving Repr, DecidableEq
def listed : Basis → T | .other => n | .unknown => u | _ => y
structure Case where
  f : Fact → T := fun _ => u
  basis : Basis := .unknown
  age : Option Nat := none
  dateYmd : Option Nat := none
instance : CoeFun Case (fun _ => Fact → T) := ⟨Case.f⟩

def assault (x : Case) := neg (x .justified) ⋏
  ((x .attemptForce ⋏ x .intendedHarm ⋏ x .closeEnough) ⋎
   (x .objectiveImmediateRisk ⋏ x .intentFear ⋏ x .perceivedRisk))
def ab (x : Case) := neg (x .justified) ⋏
  ((x .intentionalTouch ⋏ (x .injuryCaused ⋎ x .likelyHarm ⋎ neg (x .consent))) ⋎
   (x .voluntaryReckless ⋏ x .injuryCaused))
def result (x : Case) (extended : Bool) : T :=
  (x .disfigurePermanent ⋎ x .deathRisk ⋎ (x .impaired ⋏ if extended then x .protracted else y))
def serious (x : Case) (extended : Bool) := x .injuryCaused ⋏ result x extended
def preg (x : Case) := x .pregnant ⋏ (x .knowsPregnancy ⋎ x .reasonPregnancy)
def order (x : Case) := x .knowsOrder ⋏ x .activeAgainstActorForVictim ⋏
  x .vacateRestrainOrNoContact ⋏ listed x.basis
def summons (x : Case) := x .complaintA ⋏ x .appearanceLikely
-- On assault alone (ii) retain uncertainty unless the two readings agree.
def aggravatedAssault (x : Case) := assault x ⋏ (order x ⋎ (preg x ⋏ u))
def householdM (x : Case) := x .marriedEver ⋎ x .commonChild ⋎ x .substantiveRelationship
def householdN (x : Case) := householdM x ⋎ x .livedTogether ⋎ x .kin
def determineN (x : Case) := x .conviction ⋏ x .misdemeanor ⋏
  (x .forceElement ⋎ x .attemptedForceElement ⋎ x .deadlyThreatElement)
def recordN (x : Case) := determineN x ⋏ householdN x
def program (x : Case) := (x .violationM ⋎ x .cwofM) ⋏
  neg ((x .goodCause ⋏ x .writtenFindings) ⋎ x .unsuitable)
def newD (x : Case) := match x.dateYmd with
| none => u
| some d => if d ≥ 20260303 then y else n
def employee (x : Case) := x .publicEmployee ⋎ x .police
def baseD (x : Case) := ab x ⋏ x .onDuty ⋏ x .knowsStatus ⋏
  (employee x ⋎ (newD x ⋏ (x .transitWorker ⋎ x .contractedOrEmployedTransit)))
def arrestD (x : Case) := baseD x ⋏ employee x ⋏ x .operatingTransitVehicle ⋏ x .probableCause
def coveredF (x : Case) := x .victimID ⋏ x .knowsID ⋏ neg (x .actorID)
def elder (x : Case) := match x.age with
| none => u
| some a => if a ≥ 60 then y else n
def protectedK (x : Case) := elder x ⋎ (x .longImpairment ⋏ x .restrictsCareOrProtection)
def eligible (x : Case) := protectedK x ⋏ x .reasonableHealthRisk ⋏
  neg (x .minorActor ⋎ x .adjudgedIncompetent)
def mayInferCare (x : Case) := eligible x ⋏
  (x .relativePrimaryCare ⋎ x .specifiedFiduciaryWithDuty ⋎ x .bargainBenefitPrimaryCare ⋎
   (x .volunteeredPrimary ⋏ (x .regularHousehold ⋎ x .apparentReliance)))
def exceptK (x : Case) := x .competentDirection ⋎
  (x .solePrayerGround ⋏ x .establishedPractice ⋏
  (x .competentPrayerDirection ⋎ x .properProxyPrayerDirection))
def care (x : Case) := eligible x ⋏ x .careResponsibility ⋏ x .wantonOrReckless ⋏ neg (exceptK x)
def permittedInjury (x : Case) := care x ⋏ (x .permitsInjury ⋎ x .permitsOtherABCausing) ⋏
  x .substantialPhysicalImpairment
def abuse (x : Case) := (x .contact ⋎ x .failureNecessaryCare ⋎ x .medicationIsolationRestraint) ⋏
  (x .harm ⋎ x .substantialLikelihood)

def applies (x : Case) : Nat → T
| 1327 => assault x
| 1328 => ab x
| 1329 => aggravatedAssault x
| 1330 => ab x ⋏ serious x false
| 1331 => ab x ⋏ preg x
| 1332 => ab x ⋏ order x
| 1338 => baseD x
| 1339 => baseD x ⋏ x .police ⋏ serious x true
| 1340 => baseD x ⋏ x .police ⋏ x .disarmAttempt
| 1342 => ab x ⋏ coveredF x ⋏ neg (x .subsequentF)
| 1343 => ab x ⋏ coveredF x ⋏ x .subsequentF
| 1344 => x .indecentAB ⋏ coveredF x ⋏ neg (x .subsequentF)
| 1345 => x .indecentAB ⋏ coveredF x ⋏ x .subsequentF
| 1362 => ab x ⋏ protectedK x
| 1363 => ab x ⋏ protectedK x ⋏ x .injuryCaused ⋏ x .substantialPhysicalImpairment
| 1364 => ab x ⋏ protectedK x ⋏ x .substantialPhysicalImpairment ⋏ serious x true
| 1365 => permittedInjury x
| 1366 => care x ⋏ x .commitsOrAllows ⋏ abuse x
| 1367 => permittedInjury x ⋏ result x true
| 1369 => assault x ⋏ householdM x
| 1370 => ab x ⋏ householdM x
| 1371 => assault x ⋏ householdM x ⋏ x .priorM ⋏ x .conviction
| 1372 => ab x ⋏ householdM x ⋏ x .priorM ⋏ x .conviction
| _ => u

-- Whole months, whole dollars. A fact carries the actual 90 day comparison.
inductive Place where | none | house | state | jail deriving DecidableEq, BEq, Repr
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
  meets90Days : T := u
deriving Repr
def test (b : Bool) := if b then y else n
def regular (s : Sentence) (stateMax fineMax : Nat) (both : T) : T :=
  test (s.fine ≤ fineMax && ((s.place == .none && s.months == 0 && s.fine > 0) ||
    (s.months > 0 && ((s.place == .house && s.months ≤ 30) ||
      (s.place == .state && s.months ≤ stateMax))))) ⋏
    (if s.fine > 0 ∧ s.months > 0 then both else y)
def officer (s : Sentence) := test (s.months ≥ 12 &&
  ((s.place == .state && s.months ≤ 120) || (s.place == .house && s.months ≤ 30)) &&
  (s.fine == 0 || (500 ≤ s.fine && s.fine ≤ 10000)))
def disarm (s : Sentence) := test (s.months > 0 &&
  ((s.place == .state && s.months ≤ 120 && s.fine == 0) ||
   ((s.place == .house || s.place == .jail) && s.months ≤ 30 && 0 < s.fine && s.fine ≤ 1000)))
def within (x : Case) (s : Sentence) : Nat → T
| 1327 | 1328 => regular s 0 1000 n
| 1329 | 1330 | 1331 | 1332 => regular s 60 5000 y
| 1338 => regular s 0 5000 (newD x) ⋏ test (s.fine == 0 || s.fine ≥ 500) ⋏
    (if s.months > 0 then s.meets90Days else y)
| 1339 => officer s
| 1340 => disarm s
| 1342 | 1371 | 1372 => regular s 60 0 n
| 1343 => test (s.place == .state && s.months > 0 && s.months ≤ 120 && s.fine == 0)
| 1344 => test (s.place == .state && s.months > 0 && s.fine == 0) ⋏
    (if 60 ≤ s.months ∧ s.months ≤ 120 then y else u)
| 1345 => test (s.place == .state && s.months ≥ 120 && s.fine == 0)
| 1362 => regular s 36 1000 y
| 1363 => regular s 60 1000 y
| 1364 => regular s 120 5000 y
| 1365 => regular s 60 5000 y
| 1366 => regular s 36 5000 y
| 1367 => regular s 120 10000 y
| 1369 | 1370 => regular s 0 5000 y
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) := applies x i ⋏ within x s i
-- Alternative reading extending the one-year floor beyond the last paragraph.
def broadD (x : Case) (s : Sentence) (i : Nat) :=
  within x s i ⋏ test (s.months ≥ 12)
def disarmDirectoryFloor (s : Sentence) := disarm s ⋏
  (if s.place == .house then s.meets90Days else y)
def restrictionD (policeSeriousConviction : T) (servedMonths : Nat) :=
  policeSeriousConviction ⋏ test (servedMonths < 12)
def restrictionF (subsequentIndecentConviction : T) (servedMonths : Nat) :=
  subsequentIndecentConviction ⋏ test (servedMonths < 120)
def literalF (m : Nat) : Prop := 60 ≤ m ∨ m ≤ 120
def intervalF (m : Nat) : Prop := 60 ≤ m ∧ m ≤ 120
end MABattery
