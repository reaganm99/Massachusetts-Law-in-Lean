import Std
namespace MA.Child110

/-- 4.03. The seven-day cap never extends an earlier safety deadline.
    No substitute emergency clock is imposed on non-emergency requests. -/
inductive Response where
  | assessmentAndPlan | provideOrAuthorizeBy (day : Nat) | checkSequence
  deriving DecidableEq
def response403 (emergency : Bool) (received : Nat) (earlierSafetyLimit : Option Nat) : Response :=
  if !emergency then .assessmentAndPlan else
  match earlierSafetyLimit with
  | none => .provideOrAuthorizeBy (received + 7)
  | some t => if t < received then .checkSequence else .provideOrAuthorizeBy (min t (received + 7))
theorem emergencyCap (r t n : Nat) (h : response403 true r (some t) = .provideOrAuthorizeBy n) :
    n ≤ r + 7 ∧ n ≤ t := by
  simp [response403] at h
  split at h <;> simp_all <;> omega
theorem shorter : response403 true 5 (some 7) = .provideOrAuthorizeBy 7 ∧
    response403 true 5 none = .provideOrAuthorizeBy 12 ∧ response403 false 5 none = .assessmentAndPlan := by decide

/-- Compare a permission in 4.09(1) with the acceptance duty in c.119 §39½.
    The age input is legal day-age, not a rounding of hours. -/
inductive Facility where
  | hospital | police | staffedFire | other
  deriving DecidableEq
def designated (f : Facility) := f != .other
def permitted409 (ageDays : Nat) (f : Facility) (parentVoluntaryNewborn : Bool) :=
  parentVoluntaryNewborn && designated f && decide (ageDays < 7)
def placement39half (ageDays : Nat) (f : Facility) (parentVoluntaryNewborn : Bool) :=
  parentVoluntaryNewborn && designated f && decide (ageDays ≤ 7)
def duty39half (ageDays : Nat) (f : Facility) (parentVoluntaryNewborn appropriation : Bool) :=
  appropriation && placement39half ageDays f parentVoluntaryNewborn
def ageGap (ageDays : Nat) (f : Facility) (v appropriation : Bool) :=
  duty39half ageDays f v appropriation && !permitted409 ageDays f v
theorem uniqueBoundary (n : Nat) :
    ageGap n .hospital true true = true ↔ n = 7 := by
  simp [ageGap, duty39half, placement39half, permitted409, designated]
  omega
theorem allFacilities (n : Nat) (f : Facility) (v funded : Bool) :
    ageGap n f v funded = true ↔ n = 7 ∧ f ≠ .other ∧ v = true ∧ funded = true := by
  cases f <;> cases v <;> cases funded <;>
    simp [ageGap, duty39half, placement39half, permitted409, designated] <;> omega
theorem noReverse (n : Nat) (f : Facility) (h : permitted409 n f true = true) :
    duty39half n f true true = true := by
  simp [permitted409] at h
  simp [duty39half, placement39half, h.1]
  omega

/-- Distinguish the petition-specific presumption, automatic termination
    and independent grounds for mandatory reporting. -/
def petitionPresumption (coveredStatutoryPlacement terminationPetitionPurpose : Bool) :=
  coveredStatutoryPlacement && terminationPetitionPurpose
def reporting39half (mandatedReporter independentSuspicion : Bool) :=
  mandatedReporter && independentSuspicion
def placementAloneNoAutomaticTermination (coveredStatutoryPlacement : Bool) :=
  coveredStatutoryPlacement
def immediateNotice409 (parentLeftAtFacility : Bool) := parentLeftAtFacility
def arrange409 (noticeReceived : Bool) := noticeReceived
def explore409 (identityKnown : Bool) := identityKnown
def custodyPetition409 (covered identifiedAtFacility unwillingToSign : Bool) :=
  covered && (!identifiedAtFacility || unwillingToSign)
def petitionTiming409 (immediate : Bool) (receipt filing nextCourtDay : Nat) :=
  immediate && decide (receipt ≤ filing ∧ filing ≤ nextCourtDay)
theorem noAutomaticFinding : petitionPresumption true true = true ∧
    placementAloneNoAutomaticTermination true = true ∧
    reporting39half true false = false ∧ reporting39half true true = true := by decide
theorem knownAndUnwilling :
    explore409 true = true ∧ custodyPetition409 true true true = true ∧
    petitionTiming409 false 1 2 3 = false ∧ petitionTiming409 true 1 4 3 = false := by decide

/-- 4.51–.52. Separate mandatory pathways. Director approval pertains
    to discretionary referrals only. -/
inductive Referral where
  | immediate | withinFiveBusinessDays | permitted | approvalNeeded | noRouteHere
  deriving DecidableEq
def referral452 (immediate451 screenedOutOrNonCaregiver listed
    otherReportOrInfo seriousConductChildImpact seriousPublicThreat
    awareDuringInvolvement areaDirector siuDirector : Bool) : Referral :=
  if immediate451 then .immediate
  else if screenedOutOrNonCaregiver && listed then .withinFiveBusinessDays
  else if otherReportOrInfo && (seriousConductChildImpact || seriousPublicThreat) &&
    awareDuringInvolvement then
      if areaDirector || siuDirector then .permitted else .approvalNeeded
  else .noRouteHere
theorem mandatoryIndependent (x y : Bool) :
    referral452 true false false true true true true x y = .immediate := by rfl
theorem approvalRoutes :
    referral452 false false false true true false true false false = .approvalNeeded ∧
    referral452 false false false true false true true false true = .permitted ∧
    referral452 false true true false false false false false false = .withinFiveBusinessDays := by decide

/-- 4.61: listed triggers independently suffice, after the application. -/
def involved461 (filed referral temporaryCustody prescribedServices postFindingCustody : Bool) :=
  filed && (referral || temporaryCustody || prescribedServices || postFindingCustody)
theorem filingRequired (a b c d : Bool) : involved461 false a b c d = false := by rfl
theorem noCustodyNeeded : involved461 true false false true false = true ∧
    involved461 true false false false false = false := by decide


/-- Separate the apparently unattended child path under c.119 §23(a)(5)
    from the more specific surrender predicates. -/
def care23 (left apparentNoParentOrGuardian : Bool) := left && apparentNoParentOrGuardian
def lawfulProvision23 (path23 notLocated unable refuses : Bool) :=
  path23 && (notLocated || unable || refuses)
theorem generalPathDistinct :
    permitted409 8 .other false = false ∧ care23 true true = true ∧
    lawfulProvision23 true false true false = true := by decide
theorem boundaryExample :
    permitted409 7 .hospital true = false ∧ placement39half 7 .hospital true = true ∧
    duty39half 7 .hospital true true = true ∧ duty39half 7 .hospital true false = false := by decide

end MA.Child110

#print axioms MA.Child110.emergencyCap
#print axioms MA.Child110.shorter
#print axioms MA.Child110.uniqueBoundary
#print axioms MA.Child110.allFacilities
#print axioms MA.Child110.noReverse
#print axioms MA.Child110.noAutomaticFinding
#print axioms MA.Child110.knownAndUnwilling
#print axioms MA.Child110.mandatoryIndependent
#print axioms MA.Child110.approvalRoutes
#print axioms MA.Child110.filingRequired
#print axioms MA.Child110.noCustodyNeeded
#print axioms MA.Child110.generalPathDistinct
#print axioms MA.Child110.boundaryExample
