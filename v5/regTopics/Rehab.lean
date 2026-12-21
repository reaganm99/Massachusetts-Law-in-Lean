import Std
namespace MA.RegTopics

/-- 107 CMR 1.03, clock runs from request. -/
def mustHear60 (resolvedDay : Option Nat) (jointSpecificExtension : Bool) :=
  !jointSpecificExtension && !resolvedDay.any (fun n => decide (n < 60))
def electronic (inUsualHours signedFollowup : Bool) (minutesAfterMidnight : Nat) :=
  inUsualHours && signedFollowup && decide (minutesAfterMidnight ≤ 1020)
theorem priorToSixty : mustHear60 (some 59) false = false ∧
    mustHear60 (some 60) false = true ∧ mustHear60 none true = false := by decide
theorem fivePM : electronic true true 1020 = true ∧ electronic true true 1021 = false ∧
    electronic true false 900 = false := by decide

/-- 107 CMR 2.09. State whether a hearing is wanted, not necessarily yes. -/
def accessAppeal (receipt filed : Nat) (written portions reasons : Bool) (hearingChoice : Option Bool) :=
  written && portions && reasons && hearingChoice.isSome && decide (receipt ≤ filed ∧ filed ≤ receipt + 30)
theorem choiceIsNotConsent :
    accessAppeal 3 33 true true true (some false) = true ∧
    accessAppeal 3 33 true true true none = false ∧
    accessAppeal 3 34 true true true (some true) = false := by decide

/-- 107 CMR 3.02. Scope of independent living services. -/
inductive IL where
  | informationReferral | skills | peer | advocacy | counseling | qualifyingHousing
  deriving DecidableEq
def core : IL → Bool
  | .counseling | .qualifyingHousing => false
  | _ => true
def withinIL (x : IL) := core x || x == .counseling || x == .qualifyingHousing
theorem counselingClasses :
    core .peer = true ∧ core .counseling = false ∧ withinIL .counseling = true := by decide

/-- 107 CMR 4.06, presumption only. -/
inductive Level where
  | noPresumptionHere | significant | mostSignificant
  deriving DecidableEq
def presumed (disability verifiedSSI verifiedSSDI most : Bool) : Level :=
  if disability && (verifiedSSI || verifiedSSDI)
  then if most then .mostSignificant else .significant else .noPresumptionHere
theorem eitherProgram (m : Bool) : presumed true true false m = presumed true false true m := by rfl
theorem noCeiling : presumed true true false true = .mostSignificant ∧
    presumed true false false true = .noPresumptionHere := by decide

/-- 107 CMR 5.05 -/
def planReady (agreed signedByIndividualOrProperRep reviewed approved signedByCounselor : Bool) :=
  agreed && signedByIndividualOrProperRep && reviewed && approved && signedByCounselor
def amend (changedGoal changedService changedProvider : Bool) :=
  changedGoal || changedService || changedProvider
theorem approvalDoesNotSign : planReady true true true true false = false ∧
    amend false false true = true := by decide

/-- 107 CMR 6.11, necessary gates, financial participation external. -/
def familyServices (necessary substantial described reasonsOnPlan : Bool) :=
  necessary && substantial && described && reasonsOnPlan
def endFamily (stillNecessary : Bool) := !stillNecessary
theorem necessityLost (s d r : Bool) :
    familyServices false s d r = false ∧ endFamily false = true := by simp [familyServices,endFamily]

/-- 107 CMR 7.03(1), (9), distinguish post-employment services. -/
def closeVocational (unavailable ineligible employmentAchieved needsOtherThanPost : Bool) :=
  unavailable || ineligible || (employmentAchieved && !needsOtherThanPost)
def writtenNotice (closed writtenToProperPerson : Bool) := !closed || writtenToProperPerson
theorem needsMatter :
    closeVocational false false true false = true ∧ closeVocational false false true true = false ∧
    writtenNotice true false = false := by decide

/-- 107 CMR 8.06–07 -/
def trial (current qualifyingPlacement : Bool) (chosenMonths : Nat) :=
  current && qualifyingPlacement && decide (0 < chosenMonths ∧ chosenMonths ≤ 6)
def mayReturn (eligibleTrial unableToComplete : Bool) := eligibleTrial && unableToComplete
def mayReapply (former terminatedFromQualifying : Bool) := former && terminatedFromQualifying
theorem returnOrReapply :
    mayReturn (trial true true 6) true = true ∧ trial true true 7 = false ∧
    mayReturn false true = false ∧ mayReapply true true = true := by decide

/-- 107 CMR 10.05, compare two people in a funded category only. -/
def earlierService (waitingList samePriority funded : Bool) (approvedA approvedB : Nat) :=
  waitingList && samePriority && funded && decide (approvedA < approvedB)
theorem ordering (a b : Nat) (h : a < b) :
    earlierService true true true a b = true ∧ earlierService true true true b a = false := by
  simp [earlierService,h,Nat.not_lt.mpr (Nat.le_of_lt h)]
theorem notAcrossClasses : earlierService true false true 1 2 = false := by decide

/-- 107 CMR 11.09 -/
def changeNotice (eligible coveredStatus mayAffect : Bool) (elapsed : Nat) :=
  if eligible && coveredStatus && mayAffect then some (decide (elapsed ≤ 30)) else none
theorem materialChange :
    changeNotice true true true 30 = some true ∧ changeNotice true true true 31 = some false ∧
    changeNotice true true false 31 = none := by decide

/-- 107 CMR 12.05, for a SHIP consumer. -/
def obligationsSHIP (medicaid residential24x7 : Bool) := (!medicaid, residential24x7)
theorem medicaidNotExemptionFromBoth :
    obligationsSHIP true true = (false,true) ∧ obligationsSHIP false false = (true,false) := by decide

end MA.RegTopics
#print axioms MA.RegTopics.priorToSixty
#print axioms MA.RegTopics.fivePM
#print axioms MA.RegTopics.choiceIsNotConsent
#print axioms MA.RegTopics.counselingClasses
#print axioms MA.RegTopics.eitherProgram
#print axioms MA.RegTopics.noCeiling
#print axioms MA.RegTopics.approvalDoesNotSign
#print axioms MA.RegTopics.necessityLost
#print axioms MA.RegTopics.needsMatter
#print axioms MA.RegTopics.returnOrReapply
#print axioms MA.RegTopics.ordering
#print axioms MA.RegTopics.notAcrossClasses
#print axioms MA.RegTopics.materialChange
#print axioms MA.RegTopics.medicaidNotExemptionFromBoth
