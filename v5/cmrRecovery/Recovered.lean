import Std
namespace MACMRRecovery

/-- 940 CMR 15.05(1). Each day offset is positive before departure.
    'before' distinguishes same-day receipt before the departure instant.
    No inferred deadline in a textual gap. -/
inductive Deadline where
  | seven | three | before | unspecified
  deriving DecidableEq, Repr

def deadline (paid : Nat) : Deadline :=
  if 14 ≤ paid then .seven else if 10 ≤ paid then .three
  else if paid < 3 then .before else .unspecified

def timely (paid received : Nat) (before : Bool) : Option Bool :=
  match deadline paid with
  | .seven => some (decide (received ≥ 7))
  | .three => some (decide (received ≥ 3))
  | .before => some before
  | .unspecified => none

theorem unresolvedGap (n : Nat) :
    deadline n = .unspecified ↔ 3 ≤ n ∧ n ≤ 9 := by
  unfold deadline
  repeat' split
  all_goals simp <;> omega

theorem overlappingDeadlines (paid days : Nat) (h : 14 ≤ paid) (b : Bool) :
    timely paid days b = some true ↔ 7 ≤ days ∧ 3 ≤ days := by
  simp [timely, deadline, h]
  omega

theorem receiptBoundary : timely 13 3 true = some true ∧
    timely 14 3 true = some false ∧ timely 3 1 true = none ∧
    timely 2 0 true = some true ∧ timely 2 0 false = some false := by decide

/-- Compare the two payment markers when their dates differ. -/
def markers (sellerReceipt authorization : Nat) : Option Deadline :=
  if deadline sellerReceipt = deadline authorization then some (deadline authorization) else none

theorem markerConflict : markers 13 14 = none ∧ markers 11 12 = some .three := by decide

def agentComplies (directAgent missingInTime immediateReport diligentEffort : Bool) : Bool :=
  !(directAgent && missingInTime) || (immediateReport && diligentEffort)

theorem noticeAlone : agentComplies true true true false = false := by decide

/-- 940 CMR 17.01. Materials furnished directly or indirectly, for return to the
    employer or on its order. Each legal characterization is a factual input. -/
def industrial (furnished workAtHome returnRequired personalOrFamilyUse domesticService : Bool) : Bool :=
  furnished && workAtHome && returnRequired && !personalOrFamilyUse && !domesticService

theorem domesticExcluded (u v w x : Bool) : industrial u v w x true = false := by
  simp [industrial]

/-- 17.02. Rates in a common smallest unit. Piece rate converted externally.
    Durations in minutes, filtered to one employer and one week. -/
def rateOK (state federal effective : Nat) : Bool := decide (max state federal ≤ effective)
def overtime (home plant : Nat) : Nat := home + plant - 2400
def premiumOK (home plant regular overtimeRate : Nat) : Bool :=
  decide (overtime home plant = 0 ∨ 3 * regular ≤ 2 * overtimeRate)
def ticketOK (piece onDelivery written amounts basis : Bool) : Bool :=
  !piece || (onDelivery && written && amounts && basis)

theorem bothFloors (s f p : Nat) :
    rateOK s f p = true ↔ s ≤ p ∧ f ≤ p := by simp [rateOK, Nat.max_le]
theorem combinedWeek (x y : Nat) : 0 < overtime x y ↔ 2400 < x + y := by
  unfold overtime
  omega
theorem exactPremium (x y r p : Nat) (h : 2400 < x + y) :
    premiumOK x y r p = true ↔ 3 * r ≤ 2 * p := by
  simp [premiumOK, overtime]
  omega
theorem jointHoursExample : premiumOK 1200 1200 101 151 = true ∧
    premiumOK 1200 1201 101 151 = false ∧ premiumOK 1200 1201 101 152 = true := by decide
theorem missingBasis : ticketOK true true true true false = false ∧
    ticketOK false false false false false = true := by decide

/-- 17.03. Necessary conditions and obligations separated from actual issuance. -/
def permitFee (applications : Nat) : Nat := 200 + 25 * applications
def permitPrereqs (complete maNonResidence fullRoster atApplication : Bool)
    (applications paid : Nat) : Bool :=
  complete && maNonResidence && fullRoster && atApplication && decide (paid = permitFee applications)
def permitInTime (deliversOrCauses annualPermitBefore : Bool) : Bool :=
  !deliversOrCauses || annualPermitBefore
def transportation (homeDelivery workerRoundTrip materialRoundTrip : Bool) : Bool :=
  homeDelivery || workerRoundTrip || materialRoundTrip

theorem marginalFee (n : Nat) : permitFee (n+1) = permitFee n + 25 := by
  unfold permitFee
  omega
theorem noImpliedPermit :
    permitPrereqs true true true true 2 250 = true ∧ permitInTime true false = false := by decide
theorem materialSuffices (h w : Bool) : transportation h w true = true := by
  simp [transportation]

/-- 17.04. Inspection timing is not made into an extra issuance element. -/
def certPrereqs (age : Nat) (applied fee25FromEmployer : Bool) : Bool :=
  decide (age ≥ 16) && applied && fee25FromEmployer
def certUse (working ownsCert : Bool) : Bool := !working || ownsCert
def inspectionRequired (first periodicDue : Bool) : Bool := first || periodicDue

theorem underSixteen (age : Nat) (h : age < 16) (a f : Bool) :
    certPrereqs age a f = false := by simp [certPrereqs, Nat.not_le.mpr h]
theorem newApplicant : certPrereqs 16 true true = true ∧ inspectionRequired true false = true ∧
    certUse true false = false := by decide

/-- 235 CMR 5.09. An unspecified clock is not an exemption from responding.
    Elapsed days already computed according to applicable counting rules. -/
def sentClock (writtenFromBoardOrDesignee registered certified returnRequested lastAddress : Bool)
    (elapsed : Nat) : Option Bool :=
  if writtenFromBoardOrDesignee && (registered || certified) && returnRequested && lastAddress
  then some (decide (elapsed ≤ 30)) else none

def recordsDuty (inquiryOrComplaint relevant authorized : Bool) : Bool :=
  inquiryOrComplaint && relevant && authorized
def cooperateDuty (divisionActingForBoard professionalInvestigation reasonable : Bool) : Bool :=
  divisionActingForBoard && professionalInvestigation && reasonable

theorem dispatchClock : sentClock true false true true true 30 = some true ∧
    sentClock true true false true true 31 = some false ∧
    sentClock true false false true true 31 = none := by decide
theorem authorizationMatters : recordsDuty true true false = false ∧
    cooperateDuty true true true = true := by decide

/-- 272 CMR 7.03. For a single event, one candidate provider. -/
def topic (scope core specialHealth specifiedLawOrBoardPolicy : Bool) : Bool :=
  scope || core || specialHealth || specifiedLawOrBoardPolicy
def provider (offersOrSponsors full warning affirmativeNotice specific approvedList : Bool) : Bool :=
  offersOrSponsors && (full || (warning && affirmativeNotice) || specific || approvedList)
def renewalGate (topicOK providerOK : Bool) : Bool := topicOK && providerOK
def reviewPermitted (complete signed : Bool) : Bool := complete && signed
def writtenResponseOK (reviewCompleted writtenGrantOrDenial : Bool) : Bool :=
  !reviewCompleted || writtenGrantOrDenial
def denialGround (focusConcern competenceConcern accuracyConcern : Bool) : Bool :=
  focusConcern || competenceConcern || accuracyConcern

theorem warningOnly (n : Bool) : provider true false true n false false = n := by
  simp [provider]
theorem independentPath : provider true false true false true false = true ∧
    provider false true true true true true = false := by decide
theorem approvalNotEnough (p : Bool) : renewalGate false p = false := by rfl
theorem reviewDistinct : reviewPermitted true true = true ∧
    writtenResponseOK false false = true ∧ writtenResponseOK true false = false ∧
    denialGround false false true = true := by decide

/-- 940 CMR 10.12. Preserve the independent c.93A statement in the text. -/
def cooperative (betweenCoopAndShareholders disputeOrTransaction unfair : Bool) : Bool × Bool :=
  (!(betweenCoopAndShareholders && disputeOrTransaction), unfair)

theorem unfairSurvives : cooperative true true true = (false, true) := by decide
end MACMRRecovery
#print axioms MACMRRecovery.unresolvedGap
#print axioms MACMRRecovery.overlappingDeadlines
#print axioms MACMRRecovery.receiptBoundary
#print axioms MACMRRecovery.markerConflict
#print axioms MACMRRecovery.noticeAlone
#print axioms MACMRRecovery.domesticExcluded
#print axioms MACMRRecovery.bothFloors
#print axioms MACMRRecovery.combinedWeek
#print axioms MACMRRecovery.exactPremium
#print axioms MACMRRecovery.jointHoursExample
#print axioms MACMRRecovery.missingBasis
#print axioms MACMRRecovery.marginalFee
#print axioms MACMRRecovery.noImpliedPermit
#print axioms MACMRRecovery.materialSuffices
#print axioms MACMRRecovery.underSixteen
#print axioms MACMRRecovery.newApplicant
#print axioms MACMRRecovery.dispatchClock
#print axioms MACMRRecovery.authorizationMatters
#print axioms MACMRRecovery.warningOnly
#print axioms MACMRRecovery.independentPath
#print axioms MACMRRecovery.approvalNotEnough
#print axioms MACMRRecovery.reviewDistinct
#print axioms MACMRRecovery.unfairSurvives
