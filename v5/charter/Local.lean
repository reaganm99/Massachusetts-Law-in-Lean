import Court
namespace MACharter
def form89 (city : Bool) (population : Nat) := decide (population ≥ if city then 12000 else 6000)
def formerRepresentative (population : Nat) (majorityRequested : Bool) :=
  population > 6000 && majorityRequested
def formerCity (population : Nat) (majorityRequested : Bool) :=
  population ≥ 12000 && majorityRequested
-- @ 18310 18334 18349|Exactly six thousand now clears the representative meeting floor but the city threshold stays twelve thousand|Population gate only
theorem floors : formerRepresentative 6000 true = false ∧ form89 false 6000 = true ∧
    formerCity 12000 true = true ∧ form89 true 11999 = false ∧ form89 true 12000 = true := by decide
def petition (registered valid : Nat) := registered > 0 && 100*valid ≥ 15*registered
def localClocks (certDays orderDays electionDays : Nat) :=
  certDays ≤ 10 && orderDays ≤ 30 && electionDays ≥ 60
def commission (askedApproved sameElection atLarge noParty alphabetical : Bool) (members : Nat) :=
  askedApproved && sameElection && atLarge && noParty && alphabetical && members == 9
def publishAndAdopt (monthsFromElection monthsToVote : Nat) (modern published : Bool) (vote : Division) :=
  monthsFromElection ≤ (if modern then 18 else 10) && monthsToVote ≥ 2 && published && majority vote
-- @ 18349|At 1001 prior voters 150 signatures are inadequate; certification, order and election use different clocks|No challenge or registration adjudication
theorem validSignatures : petition 1001 150 = false ∧ petition 1001 151 = true ∧
    localClocks 10 30 60 = true ∧ localClocks 10 30 59 = false := by decide
-- @ 18349 18300|The submission window expands to eighteen months while minimum two-month publication-to-vote interval measured from submission remains|Next eligible election and legal calendar supplied
theorem submission : publishAndAdopt 18 2 false true ⟨51,100,true⟩ = false ∧
    publishAndAdopt 18 2 true true ⟨51,100,true⟩ = true ∧
    publishAndAdopt 18 1 true true ⟨51,100,true⟩ = false := by decide
def amendment89 (legislative : Division) (hasMayor concurs structuralChange : Bool) :=
  twoThirds legislative && (!hasMayor || concurs) && !structuralChange
-- @ 18349|Structural changes cannot use the ordinary amendment shortcut even with mayor and unanimous vote|Covered composition, selection or term change
theorem structural (v : Division) (m c : Bool) : amendment89 v m c true = false := by simp [amendment89]
inductive Subject where
  | elections | tax | debt | park | privateLaw | felonyOrPrison | other
  deriving DecidableEq
def reserved (s : Subject) (localCharterVote merelyIncidental : Bool) :=
  match s with
  | .elections => !localCharterVote
  | .privateLaw => !merelyIncidental
  | .other => false
  | _ => true
def canExercise (conferable consistent charterDenial reservedPower specificGrant : Bool) :=
  conferable && consistent && !charterDenial && (!reservedPower || specificGrant)
def statePath (generalClassSize : Nat) (petitionLocal governorRecommends regional boundaryOnly : Bool)
    (s h : Division) :=
  generalClassSize ≥ 2 || petitionLocal || (governorRecommends && twoThirds s && twoThirds h) ||
  regional || boundaryOnly
-- @ 18349|General home rule cannot itself authorize local taxation, express grant can change the result; incidental private law differs|Valid independent municipal power assumed
theorem home : canExercise true true false (reserved .tax false false) false = false ∧
    canExercise true true false (reserved .tax false false) true = true ∧ reserved .privateLaw false true = false := by decide
def employment115 (municipalities : Nat) (employmentCost accepted sameSessionAssumption : Bool)
    (s h : Division) :=
  municipalities < 2 || !employmentCost || accepted || sameSessionAssumption || (twoThirds s && twoThirds h)
-- @ 18349 18303|Two-city general law route does not by itself establish local effect for additional employment costs|Charter-compliant acceptance and same-session funding supplied
theorem unfunded : statePath 2 false false false false ⟨1,2,true⟩ ⟨1,2,true⟩ = true ∧
    employment115 2 true false false ⟨1,2,true⟩ ⟨1,2,true⟩ = false ∧
    employment115 2 true false true ⟨1,2,true⟩ ⟨1,2,true⟩ = true := by decide
def emergencyVote (senate : Bool) (requests : Nat) (separatelyRecorded : Bool) (v : Division) :=
  separatelyRecorded && twoThirds v && (requests < (if senate then 2 else 5) || v.roll)
-- @ 18332 18383|Recorded preamble vote becomes roll-call mandatory at two Senate or five House requests|Legislative emergency path only
theorem rollCall : emergencyVote true 1 true ⟨2,3,false⟩ = true ∧ emergencyVote true 2 true ⟨2,3,false⟩ = false ∧
    emergencyVote false 4 true ⟨2,3,false⟩ = true ∧ emergencyVote false 5 true ⟨2,3,false⟩ = false := by decide
def vacancyChoice (inSession councilSeat concurrent joint governorConsent localEligible : Bool) :=
  if inSession then (if councilSeat then concurrent && localEligible else joint) else governorConsent
def succession83 (unavailable enemyDisaster temporary : Bool) := unavailable && enemyDisaster && temporary
-- @ 18394 18339 18347|Concurrent district choice for council differs from joint ballot for listed executive offices; disaster continuity is separately limited|Assume otherwise eligible candidates
theorem appointmentType : vacancyChoice true true true false false true = true ∧
    vacancyChoice true false true false false true = false ∧ vacancyChoice false false false false true true = true ∧
    succession83 true false true = false := by decide
def officer53 (exam : Bool) (militaryYears : Nat) := exam || militaryYears ≥ 1
-- @ 18317|Military officer exam and qualifying year of service are alternative routes|Appointment procedure external
theorem alternateExam : officer53 false 0 = false ∧ officer53 false 1 = true ∧ officer53 true 0 = true := by decide
end MACharter
#print axioms MACharter.floors
#print axioms MACharter.validSignatures
#print axioms MACharter.submission
#print axioms MACharter.structural
#print axioms MACharter.home
#print axioms MACharter.unfunded
#print axioms MACharter.rollCall
#print axioms MACharter.appointmentType
#print axioms MACharter.alternateExam
