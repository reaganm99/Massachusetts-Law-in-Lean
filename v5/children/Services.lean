import Std
namespace MA.Child110

/-- 7.001, 7.051. Distinguish purchased service channels from eligibility. -/
def purchased7001 (openToEligibleCitizens eligibleCitizen referredDepartmentClient : Bool) :=
  (openToEligibleCitizens && eligibleCitizen) || referredDepartmentClient
def otherRespite7051 (otherPopulation servedByDepartment : Bool) :=
  otherPopulation && servedByDepartment
theorem channelLimits : purchased7001 true true false = true ∧ purchased7001 false true false = false ∧
    otherRespite7051 true false = false ∧ otherRespite7051 true true = true := by decide

/-- 7.046, .084 and .118 read with §§10.06–.08 and .37. -/
inductive Kind where
  | babysitting | counseling | other
  deriving DecidableEq
inductive Action where
  | denial | reduction | termination | suspension | other
  deriving DecidableEq
def request7 (service : Kind) (action : Action) (aggrievedClient : Bool) :=
  aggrievedClient && service != .other &&
    (action == .denial || action == .reduction || action == .termination)
def recipient1006 (action : Action) (rightsEnded allPermanentOrGuardianship
    parentChildTurned18 personAtLeast22 : Bool) :=
  action == .suspension || action == .reduction ||
    (action == .termination && !(rightsEnded || allPermanentOrGuardianship || parentChildTurned18 || personAtLeast22))
def foster1006 (homeClosureOrLicenseTerminationOrRenewalDenied guardianOrAdoptionDenied : Bool)
    (placementMonths : Nat) :=
  homeClosureOrLicenseTerminationOrRenewalDenied || (guardianOrAdoptionDenied && decide (6 ≤ placementMonths))
def shortage1007 (soleUnavailability firstCome proofQueueJump uniformReductionOrEnd proofUnequal : Bool) :=
  soleUnavailability && ((firstCome && !proofQueueJump) || (uniformReductionOrEnd && !proofUnequal))
def fairGround (listed1006 shortageBar initialIneligible newlyDisqualifyingAssessmentStop otherBar : Bool) :=
  listed1006 && !(shortageBar || initialIneligible || newlyDisqualifyingAssessmentStop || otherBar)
inductive Route where
  | hearing | treatAsHearing | grievance | outside
  deriving DecidableEq
def appeal7118 (aggrieved fairEligible filedGrievance : Bool) : Route :=
  if !aggrieved then .outside else if fairEligible then
    if filedGrievance then .treatAsHearing else .hearing
  else .grievance
def timely1008 (noticeRequired : Bool) (decision : Nat) (receipt : Option Nat) (filed : Nat) : Option Bool :=
  let origin := if noticeRequired then receipt else some decision
  origin.map fun t => decide (t ≤ filed ∧ filed ≤ t + 30)
theorem requestNotHearing :
    request7 .babysitting .termination true = true ∧
    request7 .counseling .denial true = true ∧
    recipient1006 .termination false false false true = false ∧
    recipient1006 .reduction false false false true = true := by decide
theorem exceptionsMatter :
    shortage1007 true true true false false = false ∧
    shortage1007 true true false false false = true ∧
    fairGround true false true false false = false := by decide
theorem appealChannels : foster1006 false true 5 = false ∧ foster1006 false true 6 = true ∧
    appeal7118 true true true = .treatAsHearing ∧ appeal7118 true false true = .grievance := by decide
theorem differentClocks : timely1008 true 0 (some 5) 35 = some true ∧
    timely1008 false 0 (some 5) 35 = some false ∧ timely1008 true 0 none 35 = none := by decide

/-- 7.090–.095. Program description does not entail approval. -/
def scope7090 (population crisisSeriousHarmOrRiskFromListedCauses financialHousingBarrier : Bool) :=
  population && (crisisSeriousHarmOrRiskFromListedCauses || financialHousingBarrier)
def transition7090 (woman householdThreatOrExperience _hasChildren : Bool) :=
  woman && householdThreatOrExperience
def mayShelter7093 (childHarm abandonedNeedsTemporary pendingCourtCustody previousPlacementCrisis
    runaway householdThreat homelessFamilyWithChildren : Bool) :=
  childHarm || abandonedNeedsTemporary || pendingCourtCustody || previousPlacementCrisis ||
    runaway || householdThreat || homelessFamilyWithChildren
def childDays7095 (courtOutOfHomeOrder : Bool) (usedInSixMonths proposedDays : Nat) :=
  decide (usedInSixMonths + proposedDays ≤ if courtOutOfHomeOrder then 45 else 30)
def transitionDays7095 (consecutiveDays : Nat) := decide (consecutiveDays ≤ 42)
def withoutConsent7095 (mature agreementRequired agreementSigned : Bool) (hours : Nat) :=
  decide (hours ≤ 72) && (!(mature && agreementRequired) || agreementSigned)
def continuation7095 (consentInWindow courtContinuationInWindow : Bool) :=
  consentInWindow || courtContinuationInWindow
theorem descriptionAndDecision : scope7090 true false true = true ∧
    mayShelter7093 false false false false false false false = false ∧
    transition7090 true true false = true := by decide
theorem cumulative : childDays7095 false 16 14 = true ∧ childDays7095 false 16 15 = false ∧
    childDays7095 true 16 29 = true ∧ childDays7095 true 16 30 = false ∧
    transitionDays7095 42 = true ∧ transitionDays7095 43 = false := by decide
theorem separateConsent : withoutConsent7095 true true true 72 = true ∧
    withoutConsent7095 true true true 73 = false ∧ withoutConsent7095 true true false 1 = false ∧
    continuation7095 false false = false := by decide

/-- 7.500, .503, .507. Aggregate triggers before resolving overlap. -/
def scope7500 (personOrAgency childPlacement acrossStates acrossNations : Bool) :=
  personOrAgency && childPlacement && (acrossStates || acrossNations)
def excluded7503 (bothListed institution visit foreignFinalBeforeFirstEntry : Bool) :=
  bothListed || institution || visit || foreignFinalBeforeFirstEntry
def inbound36 (toMA nonmemberOrForeign bothListed : Bool) :=
  toMA && nonmemberOrForeign && !bothListed
inductive Compact where
  | applies | excluded | review | bothRoutes
  deriving DecidableEq
def compact7507 (initialDivorceParentAward agreedListedRelative parentToOtherNoncustodial
    modifyingOrderToPreviouslyNoncustodial agencyCareToParent thirdPartyAgainstParents : Bool) : Compact :=
  let noRoute := initialDivorceParentAward || agreedListedRelative || parentToOtherNoncustodial
  let yesRoute := modifyingOrderToPreviouslyNoncustodial || agencyCareToParent || thirdPartyAgainstParents
  if noRoute then if yesRoute then .bothRoutes else .excluded
  else if yesRoute then .applies else .review
theorem borders : scope7500 true true false true = true ∧ inbound36 true true false = true ∧
    inbound36 true true true = false := by decide
theorem changedOrder :
    compact7507 true false false false false false = .excluded ∧
    compact7507 false false false true false false = .applies ∧
    compact7507 false false true true false false = .bothRoutes := by decide

/-- 8.01 notice is a separate cross-reference, not an age entitlement
    manufactured from the policy at 8.02. -/
def notice801 (youngAdult exceptionNoAdvance : Bool) (sent action : Nat) :=
  let lead := if exceptionNoAdvance then 0 else if youngAdult then 30 else 15
  decide (sent + lead ≤ action)
theorem noAdvanceNotLate : notice801 true true 1 1 = true ∧
    notice801 true true 2 1 = false ∧ notice801 true false 1 30 = false := by decide

/-- 9.01 definition and 9.02–.05 application. -/
def caseClosure901 (activitiesEndServices individualOrFamily : Bool) :=
  activitiesEndServices && individualOrFamily
def mustClose902 (unsupportedNoVoluntary adoptionGuardianNoNeed jointAgreement
    voluntaryWithdrawalOrRefusal supportedRefusalAfterEfforts noLegalOrNewReport
    dismissedNoFamilyServices : Bool) :=
  unsupportedNoVoluntary || adoptionGuardianNoNeed || jointAgreement || voluntaryWithdrawalOrRefusal ||
    (supportedRefusalAfterEfforts && noLegalOrNewReport) || dismissedNoFamilyServices
def procedures903 (jointClinical clientDiscussion planCompleted reviewed signedIfApproved
    writtenNotice appealOutline : Bool) :=
  jointClinical && clientDiscussion && planCompleted && reviewed && signedIfApproved && writtenNotice && appealOutline
def mayClose904 (supported investigationComplete : Bool) := supported && investigationComplete
def custodyGate905 (orderedCustody soughtReturn soughtDismissal : Bool) :=
  !orderedCustody || (soughtReturn && soughtDismissal)
theorem closeNotAutomatic : caseClosure901 true true = true ∧ mayClose904 true true = true ∧
    mustClose902 false false false false true false false = false ∧
    mustClose902 false false false false true true false = true ∧ custodyGate905 true true false = false := by decide


/-- A placement may satisfy the six-month cap but fail the hourly test.
    The 72-hour test applies only to this no-parental-consent pathway. -/
def combined7095 (courtOutOfHome : Bool) (used proposed : Nat)
    (mature requireSignature signed : Bool) (hours : Nat) :=
  childDays7095 courtOutOfHome used proposed && withoutConsent7095 mature requireSignature signed hours
theorem limitsIndependent :
    childDays7095 false 0 4 = true ∧ combined7095 false 0 4 false false false 73 = false ∧
    combined7095 false 30 1 false false false 1 = false := by decide
theorem thirtyCalendarDays (x : Nat) :
    timely1008 true 0 (some x) (x+30) = some true ∧
    timely1008 true 0 (some x) (x+31) = some false := by
  simp [timely1008]

end MA.Child110

#print axioms MA.Child110.channelLimits
#print axioms MA.Child110.requestNotHearing
#print axioms MA.Child110.exceptionsMatter
#print axioms MA.Child110.appealChannels
#print axioms MA.Child110.differentClocks
#print axioms MA.Child110.descriptionAndDecision
#print axioms MA.Child110.cumulative
#print axioms MA.Child110.separateConsent
#print axioms MA.Child110.borders
#print axioms MA.Child110.changedOrder
#print axioms MA.Child110.noAdvanceNotLate
#print axioms MA.Child110.closeNotAutomatic
#print axioms MA.Child110.limitsIndependent
#print axioms MA.Child110.thirtyCalendarDays
