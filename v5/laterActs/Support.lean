import Std
namespace MA.LaterActs

/-- c.207 §23. Removes compulsion, does not invalidate voluntary receipt. -/
def needNotReceive23 (clerkOrRegistrar intentions sunday holiday office : Bool) :=
  clerkOrRegistrar && intentions && (sunday || holiday || !office)
theorem separateExcuses : needNotReceive23 true true false false false = true ∧
    needNotReceive23 true true true false true = true ∧
    needNotReceive23 true true false false true = false := by decide

inductive Institution where
  | probateFamily | district | bostonMunicipal | revenue | other
  deriving DecidableEq
def tribunal103 (x : Institution) :=
  x == .probateFamily || x == .district || x == .bostonMunicipal
def enforcementAgency103 (x : Institution) := x == .revenue
theorem distinctActors (x : Institution) : (tribunal103 x && enforcementAgency103 x) = false := by
  cases x <;> decide
theorem threeForums : tribunal103 .district = true ∧ tribunal103 .bostonMunicipal = true ∧
    tribunal103 .probateFamily = true := by decide

/-- c.209D §1-104. Other-law grounds survive independently.
    The second component is the independent availability of comity. -/
inductive Relief where
  | establish | enforce | custody | visitation
  deriving DecidableEq
def available104 (relief : Relief) (chapterSupportRoute independentlyAvailable : Bool) :=
  independentlyAvailable || (chapterSupportRoute && (relief == .establish || relief == .enforce))
def foreignRoutes104 (chapterRoute comity : Bool) := (chapterRoute, comity)
theorem noCustodyGrant (a b : Bool) : available104 .custody a b = b := by simp [available104]
theorem preserveOther : available104 .enforce false true = true ∧
    available104 .visitation true false = false ∧ foreignRoutes104 false true = (false,true) := by decide

/-- §§2-205, -206, -211 are assessed for the same support order. -/
structure ChildOrder where
  lawfulIssuanceMA : Bool
  controlling : Bool
  residentAtRequest : Bool
  consentRecordOrOpenCourt : Bool
  validTransferConsentAll : Bool
  temporaryConflictOrExParte : Bool
  modifiedElsewhereUIFSA : Bool
def modify205 (x : ChildOrder) :=
  x.lawfulIssuanceMA && x.controlling && (x.residentAtRequest || x.consentRecordOrOpenCourt) &&
  !x.validTransferConsentAll && !x.temporaryConflictOrExParte && !x.modifiedElsewhereUIFSA
def initiate206 (x : ChildOrder) (priorArrearsInterestJudgment : Bool) :=
  x.lawfulIssuanceMA && ((x.controlling && !x.modifiedElsewhereUIFSA) || priorArrearsInterestJudgment)
def spousal211 (lawfullyIssuedMA obligationExists : Bool) := lawfullyIssuedMA && obligationExists
def continues202 (previouslyAcquired supportMatter continuingExclusiveModification
    continuingEnforcement : Bool) :=
  previouslyAcquired && supportMatter && (continuingExclusiveModification || continuingEnforcement)
theorem enforcementSurvives : continues202 true true false true = true ∧
    continues202 false true true true = false ∧ continues202 true true false false = false := by decide
theorem arrearsDifferent :
    modify205 ⟨true,false,true,true,false,false,true⟩ = false ∧
    initiate206 ⟨true,false,true,true,false,false,true⟩ true = true := by decide
theorem consentRoute : modify205 ⟨true,true,false,true,false,false,false⟩ = true ∧
    modify205 ⟨true,true,false,true,true,false,false⟩ = false := by decide

/-- §5-503 Test a sufficient compliance route, not an exclusive one. -/
def compliance503 (employerOrPeriodic sameObligor : Bool) (orders obligees : Nat)
    (priorityUnderPrincipalState allocationUnderPrincipalState : Bool) :=
  employerOrPeriodic && sameObligor && decide (2 ≤ orders ∧ 2 ≤ obligees) &&
    priorityUnderPrincipalState && allocationUnderPrincipalState
theorem twoByTwo : compliance503 true true 2 2 true true = true ∧
    compliance503 true true 2 1 true true = false ∧ compliance503 true true 3 2 true false = false := by decide

inductive Article where
  | ordinary | conventionControls | harmonize
  deriving DecidableEq
def article702 (conventionSupport conflictWithOneToSix : Bool) : Article :=
  if !conventionSupport then .ordinary else if conflictWithOneToSix then .conventionControls else .harmonize
def agency703 (x : Institution) (conventionSupport designatedFunction : Bool) :=
  conventionSupport && designatedFunction && enforcementAgency103 x
theorem priorityRule : article702 true true = .conventionControls ∧
    article702 true false = .harmonize ∧ article702 false true = .ordinary := by decide
theorem designationLimited : agency703 .revenue true true = true ∧
    agency703 .revenue true false = false ∧ agency703 .district true true = false := by decide

/-- §§6-605–608 and §§7-702, 7-707. Nonresident is relative to the USA.
    Distinguish enforceability without adjudicating an implied confirmation
    when the Convention text states the former only. -/
def window605 (convention nonresidentUS : Bool) : Nat :=
  match article702 convention true with
  | .conventionControls => if nonresidentUS then 60 else 30
  | _ => 20
inductive Status where
  | openForContest | contested | automatic | confirmedAfterHearing | enforceable707 | outside
  deriving DecidableEq
def status606 (registered noticeValid convention nonresidentUS : Bool)
    (elapsed : Nat) (firstContest : Option Nat) (confirmedAfterNoticeHearing : Bool) : Status :=
  let limit := window605 convention nonresidentUS
  if !registered then .outside
  else if confirmedAfterNoticeHearing then .confirmedAfterHearing
  else if !noticeValid then .outside
  else if firstContest.any (fun n => decide (n ≤ limit ∧ n ≤ elapsed)) then .contested
  else if elapsed ≤ limit then .openForContest
  else if convention then .enforceable707 else .automatic
def precluded608 (s : Status) (couldRaiseAtRegistration : Bool) :=
  couldRaiseAtRegistration && (s == .automatic || s == .confirmedAfterHearing)
def confirm607 (ordinaryContest defenseEstablished : Bool) :=
  ordinaryContest && !defenseEstablished

theorem ordinaryDeadline :
    status606 true true false true 20 none false = .openForContest ∧
    status606 true true false true 21 (some 20) false = .contested ∧
    status606 true true false true 21 (some 21) false = .automatic := by decide
theorem conventionDeadline :
    status606 true true true false 31 (some 31) false = .enforceable707 ∧
    status606 true true true true 61 (some 60) false = .contested ∧
    status606 true true true true 60 none false = .openForContest := by decide
theorem claimSpecific : precluded608 .automatic true = true ∧
    precluded608 .confirmedAfterHearing false = false ∧
    precluded608 .enforceable707 true = false ∧ confirm607 true false = true := by decide

/-- c.246 §39 permissive omission, without releasing a trustee. -/
def amountMayBeOmitted39 (adjudgedTrustee : Bool) (_amountKnown : Bool) :=
  adjudgedTrustee
theorem noNeedForUnknown : amountMayBeOmitted39 true true = true ∧
    amountMayBeOmitted39 false false = false := by decide

/-- c.274 §1 statutory classification, not the validity or availability
    of any particular sentence. -/
inductive Grade where
  | felony | misdemeanor | notCrime | unknown
  deriving DecidableEq
def classify1 (crime : Bool) (deathAuthorized statePrisonAuthorized : Option Bool)
    (_actualImprisonment : Bool) : Grade :=
  if !crime then .notCrime else match deathAuthorized, statePrisonAuthorized with
  | some true, _ | _, some true => .felony
  | some false, some false => .misdemeanor
  | _, _ => .unknown
theorem sentenceIrrelevant (a b : Option Bool) :
    classify1 true a b true = classify1 true a b false := by rfl
theorem thresholdNotDuration :
    classify1 true (some false) (some true) false = .felony ∧
    classify1 true (some false) (some false) true = .misdemeanor ∧
    classify1 true (some false) none false = .unknown ∧ classify1 false none none true = .notCrime := by decide

end MA.LaterActs
#print axioms MA.LaterActs.separateExcuses
#print axioms MA.LaterActs.distinctActors
#print axioms MA.LaterActs.threeForums
#print axioms MA.LaterActs.noCustodyGrant
#print axioms MA.LaterActs.preserveOther
#print axioms MA.LaterActs.enforcementSurvives
#print axioms MA.LaterActs.arrearsDifferent
#print axioms MA.LaterActs.consentRoute
#print axioms MA.LaterActs.twoByTwo
#print axioms MA.LaterActs.priorityRule
#print axioms MA.LaterActs.designationLimited
#print axioms MA.LaterActs.ordinaryDeadline
#print axioms MA.LaterActs.conventionDeadline
#print axioms MA.LaterActs.claimSpecific
#print axioms MA.LaterActs.noNeedForUnknown
#print axioms MA.LaterActs.sentenceIrrelevant
#print axioms MA.LaterActs.thresholdNotDuration
