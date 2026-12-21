import Std
namespace MA.Transition

structure Work where
 weeklyMinutes : Nat
 cash : Bool
 inKind : Bool
 sheltered : Bool := false
 supported : Bool := false
 therapy : Bool := false
 governmentAssistedParticipation : Bool := false
def substantial (w : Work) := decide (1200 ≤ w.weeklyMinutes) && (w.cash || w.inKind) &&
 !(w.sheltered || w.supported || w.therapy || w.governmentAssistedParticipation)
def paid : Work := ⟨1200,false,true,false,false,false,false⟩

-- No inference from actual unemployment to inability. Capacity is a separate fact.
structure Capacity where
 medicallyDeterminable : Bool := true
 expectedDeath : Bool := false
 expectedMonths : Nat := 12
 unableDueToImpairment : Bool := true
 previousJob : Bool := false
 canReturn : Bool := false
 capacityWithAgeEducationExperience : Bool := false

def disabled12A (c : Capacity) := c.medicallyDeterminable && (c.expectedDeath || decide (12 ≤ c.expectedMonths)) &&
 c.unableDueToImpairment && !(c.previousJob && c.canReturn) && !c.capacityWithAgeEducationExperience
def transitionalPlan (habilitation disabled lostOrWillLose graduationOr22 : Bool) :=
 habilitation && disabled && lostOrWillLose && graduationOr22
def qualifyingAgency (stateAgency insideEOHHS designatedAtStart developPlan coordinate : Bool) :=
 stateAgency && insideEOHHS && designatedAtStart && developPlan && coordinate

-- Comparison of two textual membership lists, without resolving legal successors by string matching.
inductive Seat where
 | labor | mental | developmental | families | assistance | health | employment | deaf | blind | education | youth
 deriving DecidableEq
def statuteSeat (s : Seat) := s != .youth
def regulationSeat (_s : Seat) := true
def committee (seats : Seat → Nat) (chair designation : Bool) : Prop :=
 chair = true ∧ designation = true ∧ ∀ s, statuteSeat s = true → seats s = 1
def agenda (disabled ended withinTwoYears : Bool) := disabled && (ended || withinTwoYears)
def meetingDuty (regular monthly rules compensation : Bool) := regular && monthly && rules && !compensation

inductive DisabilityPath where | deemed | refer | determineAgencies | adverse deriving DecidableEq
def path (titleII titleXVI : Bool) (agencyDetermination : Option Bool) : DisabilityPath :=
 if titleII || titleXVI then .deemed else
 match agencyDetermination with
 | none => .refer
 | some true => .determineAgencies
 | some false => .adverse

def consent (self parent guardian : Bool) := self || parent || guardian
def noticeRequired (consented responsible : Bool) := consented && responsible
def noticeContent (needReviewed nameAddress servicesRecord expectedEnd : Bool) :=
 needReviewed && nameAddress && servicesRecord && expectedEnd
def planningDue (twoBeforeGrad twoBefore22 : Nat) := min twoBeforeGrad twoBefore22
def submitDue (sixMonthsBeforeGrad sixMonthsBefore22 : Nat) := min sixMonthsBeforeGrad sixMonthsBefore22
def available (specialEducation eligible appropriation graduated turned22 : Bool) :=
 specialEducation && eligible && appropriation && (graduated || turned22)
def serviceDuty (availableNow approved : Bool) := availableNow && approved
def fileReady (elapsed : Nat) (begun relevantInfo copiesWhenConsented submissionOpportunity allIncluded : Bool) :=
 decide (elapsed ≤ 30) && begun && relevantInfo && copiesWhenConsented && submissionOpportunity && allIncluded
def parentParticipation (approvedDesignation objects : Bool) := approvedDesignation && !objects
def contents (services providers leastRestrictiveLocation duration : Bool) :=
 services && providers && leastRestrictiveLocation && duration
def mayModify (ownPortion consulted writtenNotification necessaryOrAppropriate : Bool) :=
 ownPortion && consulted && writtenNotification && necessaryOrAppropriate
def deemedApproved (elapsed : Nat) (modifiedWithin60 : Bool) := decide (elapsed > 60) && !modifiedWithin60

theorem threshold : substantial paid ∧ ¬ substantial {paid with weeklyMinutes := 1199} := by decide
theorem protectedWork (w : Work) : substantial {w with supported := true} = false := by simp [substantial]
theorem forecast : disabled12A {} ∧ ¬ disabled12A {expectedMonths := 11} := by decide
theorem alternative : disabled12A {expectedMonths := 1, expectedDeath := true} := by decide
theorem returnPossible : ¬ disabled12A {previousJob := true, canReturn := true} := by decide
theorem membershipDifference : regulationSeat .youth ∧ ¬ statuteSeat .youth := by decide
theorem inclusion (s : Seat) : statuteSeat s = true → regulationSeat s = true := by intro; rfl
theorem meeting : ¬ meetingDuty true true true true := by decide
theorem deem (d : Option Bool) : path false true d = .deemed := rfl
theorem independentReview : path false false none = .refer ∧ path false false (some false) = .adverse := by decide
theorem earlier (a b t : Nat) : t ≤ planningDue a b ↔ t ≤ a ∧ t ≤ b := by unfold planningDue; omega
theorem deadlines (a b t : Nat) : t ≤ submitDue a b ↔ t ≤ a ∧ t ≤ b := by unfold submitDue; omega
theorem graduation : available true true true true false ∧ ¬ available true true false true false := by decide
theorem beginning : fileReady 30 true true true true true ∧ ¬ fileReady 31 true true true true true := by decide
theorem veto : ¬ parentParticipation true true ∧ consent false true false := by decide
theorem external : ¬ mayModify false true true true := by decide
theorem lapse : deemedApproved 61 false ∧ ¬ deemedApproved 61 true := by decide


#print axioms MA.Transition.threshold
#print axioms MA.Transition.protectedWork
#print axioms MA.Transition.forecast
#print axioms MA.Transition.alternative
#print axioms MA.Transition.returnPossible
#print axioms MA.Transition.membershipDifference
#print axioms MA.Transition.inclusion
#print axioms MA.Transition.meeting
#print axioms MA.Transition.deem
#print axioms MA.Transition.independentReview
#print axioms MA.Transition.earlier
#print axioms MA.Transition.deadlines
#print axioms MA.Transition.graduation
#print axioms MA.Transition.beginning
#print axioms MA.Transition.veto
#print axioms MA.Transition.external
#print axioms MA.Transition.lapse
end MA.Transition
