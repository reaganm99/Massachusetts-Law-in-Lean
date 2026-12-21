import Std
namespace MA.RegTopics

/-- 110 CMR 1.13. Commentary has no automatic reach beyond the facts. -/
def illustration (sameFacts : Bool) (_analogous : Bool) := sameFacts
theorem noAnalogy : illustration false true = false ∧ illustration true false = true := by decide

/-- 110 CMR 3.03. An information request is not a merits application. -/
def referralDuty (requested _otherNeed _programEligible : Bool) := requested
theorem openAccess (n e : Bool) : referralDuty true n e = true := by rfl

/-- 110 CMR 5.03. Elapsed working days from the applicable opening event. -/
def fullAssessment (days : Nat) (riskMatrixConsidered : Bool) :=
  decide (days ≤ 45) && riskMatrixConsidered
theorem assessed :
    fullAssessment 45 true = true ∧ fullAssessment 46 true = false ∧ fullAssessment 44 false = false := by decide

/-- 110 CMR 6.02(1) completed review intervals and current open interval.
    Intervals are validated calendar-month comparisons, not units of 30 days. -/
def reviewSchedule (completedIntervals : List Nat) (stillOutOfHome : Bool) (elapsed : Nat) :=
  completedIntervals.all (fun m => decide (m ≤ 6)) && (!stillOutOfHome || decide (elapsed ≤ 6))
theorem priorLapse : reviewSchedule [6,7] true 1 = false ∧
    reviewSchedule [6,6] true 7 = false ∧ reviewSchedule [6,6] false 7 = true := by decide

/-- 110 CMR 11.02, special definition confined to chapter 11. -/
def custody11 (courtOrder surrender emergencyRemoval beforeNextCourtAppearance : Bool) :=
  courtOrder || surrender || (emergencyRemoval && beforeNextCourtAppearance)
theorem interimCustody :
    custody11 false false true true = true ∧ custody11 false false true false = false ∧
    custody11 true false true false = true := by decide

/-- 110 CMR 12.10(1), subject's own records. -/
inductive Mask where
  | specialRule | redact | preserve
  deriving DecidableEq
def identifier (moreSpecific employee provider : Bool) : Mask :=
  if moreSpecific then .specialRule else if employee || provider then .preserve else .redact
theorem providerException :
    identifier false false false = .redact ∧ identifier false false true = .preserve ∧
    identifier true true false = .specialRule := by decide

/-- 110 CMR 13.04(1), external release of conclusions/recommendations only. -/
def mayRelease (properPortion removedIDs writtenRequest favorableFinding redactionInsufficient : Bool) :=
  properPortion && removedIDs && writtenRequest && favorableFinding && !redactionInsufficient
theorem redactionNotEnough (a b c d : Bool) : mayRelease a b c d true = false := by
  simp [mayRelease]

/-- 110 CMR 14.02(2). Requirements for the agency's request. -/
def requestedChecks (educationEmployment : Bool) (references : Nat) (registry cori sori : Bool) :=
  educationEmployment && decide (2 ≤ references) && registry && cori && sori
theorem references :
    requestedChecks true 2 true true true = true ∧ requestedChecks true 1 true true true = false ∧
    requestedChecks true 3 true true false = false := by decide

/-- 110 CMR 16.05. Decision -> written notice, approval -> arrangements. -/
def researchSteps (approved writtenPrompt noticeArrangements : Bool) :=
  writtenPrompt && (!approved || noticeArrangements)
theorem notifyRejection :
    researchSteps false false false = false ∧ researchSteps false true false = true ∧
    researchSteps true true false = false := by decide

/-- 110 CMR 23.02: two discretionary departures from ordinary duration.
    No independent eligibility test. -/
def extension (age : Nat) (degreeWouldFail : Bool) :=
  decide (22 ≤ age ∧ age < 23) && degreeWouldFail
def earlyEnd (age : Nat) (otherPrimary : Bool) := decide (age < 22) && otherPrimary
theorem durationSplit (age : Nat) (d p : Bool) :
    extension age d = true → earlyEnd age p = false := by
  simp [extension,earlyEnd]
  intros
  omega
theorem degreeException : extension 22 true = true ∧ extension 23 true = false ∧
    earlyEnd 21 true = true ∧ earlyEnd 22 true = false := by decide

end MA.RegTopics
#print axioms MA.RegTopics.noAnalogy
#print axioms MA.RegTopics.openAccess
#print axioms MA.RegTopics.assessed
#print axioms MA.RegTopics.priorLapse
#print axioms MA.RegTopics.interimCustody
#print axioms MA.RegTopics.providerException
#print axioms MA.RegTopics.redactionNotEnough
#print axioms MA.RegTopics.references
#print axioms MA.RegTopics.notifyRejection
#print axioms MA.RegTopics.durationSplit
#print axioms MA.RegTopics.degreeException
