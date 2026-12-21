import Std
namespace MA.LaterActs

/-- 190B §§5A-201 to -204, -206. Calendar-month predicates include
    statutory temporary absences. Home classification is state-specific. -/
def home201 (currentConsecutiveMonths : Nat) (noCurrentAnywhere : Bool)
    (pastConsecutiveMonths monthsSinceEnd : Nat) :=
  decide (6 ≤ currentConsecutiveMonths) ||
    (noCurrentAnywhere && decide (6 ≤ pastConsecutiveMonths ∧ monthsSinceEnd ≤ 6))
def significant201 (home significantBeyondPresence substantialEvidence : Bool) :=
  !home && significantBeyondPresence && substantialEvidence
def exclusive202 (courtMA adult guardianOrProtection : Bool) :=
  courtMA && adult && guardianOrProtection
inductive Home where
  | commonwealth | other | absent
  deriving DecidableEq
structure Application where
  home : Home
  significantAtFiling : Bool
  homeDeclinedInFavor : Bool
  pendingAtHome : Bool
  pendingOtherSignificant : Bool
  filedAtHomeBeforeOrder : Bool
  requiredPersonObjected : Bool
  courtFindsAppropriate206 : Bool
  allRelevantDeclinedForMA : Bool
  constitutionalBoth : Bool
inductive Basis where
  | home | significantA | significantB | residual | special | noBasis
  deriving DecidableEq
def basis203 (x : Application) (special204 : Bool) : Basis :=
  if x.home == .commonwealth then .home
  else if x.significantAtFiling && (x.home == .absent || x.homeDeclinedInFavor) then .significantA
  else if x.significantAtFiling && x.home == .other &&
    !x.pendingAtHome && !x.pendingOtherSignificant && !x.filedAtHomeBeforeOrder &&
    !x.requiredPersonObjected && x.courtFindsAppropriate206 then .significantB
  else if x.allRelevantDeclinedForMA && x.constitutionalBoth then .residual
  else if special204 then .special else .noBasis
def emergency201 (likelySubstantialHarm guardianNecessary authorizedAndWillingOther : Bool) :=
  likelySubstantialHarm && guardianNecessary && !authorizedAndWillingOther
def initialEmergency204 (emergency physicalPresence : Bool) (days : Nat)
    (extraordinaryFindingsInOrder dateCertain : Bool) :=
  emergency && physicalPresence && (decide (days ≤ 90) || (extraordinaryFindingsInOrder && dateCertain))
def special204 (initialEmergency localRealOrTangible protectiveOrder
    protectedOrIncapacitated provisionalTransferSimilar : Bool) :=
  initialEmergency || (localRealOrTangible && protectiveOrder) ||
    (protectedOrIncapacitated && provisionalTransferSimilar)
def dismiss204 (emergencyPetition : Bool) (home : Home) (homeCourtRequests _alreadyAppointed : Bool) :=
  emergencyPetition && home == .other && homeCourtRequests
def stayOrDismiss206 (jurisdiction : Basis) (otherForumBetter actuallyDeclines : Bool) :=
  jurisdiction != .noBasis && otherForumBetter && actuallyDeclines

theorem sixMonths :
    home201 5 true 6 6 = true ∧ home201 5 false 6 6 = false ∧ home201 6 false 0 0 = true := by decide
theorem notPresence : significant201 false false true = false ∧
    exclusive202 true false true = false ∧ exclusive202 true true true = true := by decide
theorem homePriority (a : Application) (s : Bool) (h : a.home = .commonwealth) :
    basis203 a s = .home := by simp [basis203,h]
def cleanFiling : Application := ⟨.other,true,false,false,false,false,false,true,false,true⟩
theorem timelyObjection : basis203 cleanFiling false = .significantB ∧
    basis203 {cleanFiling with requiredPersonObjected := true} false = .noBasis ∧
    basis203 {cleanFiling with requiredPersonObjected := true, homeDeclinedInFavor := true} false = .significantA ∧
    basis203 {cleanFiling with filedAtHomeBeforeOrder := true} true = .special := by decide
theorem forumDiscretion : stayOrDismiss206 .home true false = false ∧
    stayOrDismiss206 .significantB true true = true := by decide
theorem emergencyLimits : initialEmergency204 true true 90 false false = true ∧
    initialEmergency204 true true 91 true false = false ∧ initialEmergency204 true true 91 true true = true ∧
    dismiss204 true .other true true = true := by decide

/-- c.200A §1A. The class of possible predicates comes from the express list,
    not all neighboring sections. §6D's override is a separate question. -/
structure Grounds where
  s3 : Bool
  s4 : Bool
  s5 : Bool
  s5A : Bool
  s5B : Bool
  s6A : Bool
  s6B : Bool
  s6D : Bool
def hasGround (x : Grounds) := x.s3 || x.s4 || x.s5 || x.s5A || x.s5B || x.s6A || x.s6B || x.s6D
def oldDeposit3 (qualifiedDeposit writing interestCreditedOnRequest recordedTransaction
    changedAmount otherActiveProperty otherRelationshipActivity noticeAtRegularAddress : Bool) :=
  qualifiedDeposit && !(writing || interestCreditedOnRequest || recordedTransaction || changedAmount ||
    ((otherActiveProperty || otherRelationshipActivity) && noticeAtRegularAddress))
def liquidation6A (dissolutionOrLiquidation unclaimedThroughYear : Bool) :=
  dissolutionOrLiquidation && unclaimedThroughYear
def demutualization6D (covered unclaimed treasurerFindsEfforts : Bool)
    (lastContact lastActivity payable asOf : Nat) :=
  covered && unclaimed && treasurerFindsEfforts &&
  decide (min lastContact (min lastActivity payable) + 3 ≤ asOf)
inductive Address where
  | ma | missing | noTakingState | foreignNation | other
  deriving DecidableEq
inductive Holder where
  | privateParty | maGovernment | maSubdivisionOrAgency
  deriving DecidableEq
def nexus1A (addr : Address) (h : Holder) (domiciledMA otherKnownMA alreadyPaid : Bool) :=
  match addr with
  | .ma => true
  | .missing => otherKnownMA || ((domiciledMA || h != Holder.privateParty) && !alreadyPaid)
  | .noTakingState => domiciledMA || h != Holder.privateParty
  | .foreignNation => domiciledMA || h == Holder.maSubdivisionOrAgency
  | .other => false
def presumed1A (intangible specialRule : Bool) (g : Grounds) (nexus : Bool) :=
  intangible && !specialRule && hasGround g && nexus

theorem missingAddress :
    nexus1A .missing .privateParty true false true = false ∧
    nexus1A .missing .privateParty true true true = true ∧
    nexus1A .foreignNation .maSubdivisionOrAgency false false true = true := by decide
theorem independentGround (n : Bool) :
    presumed1A true false ⟨false,false,false,false,false,false,false,false⟩ n = false := by
  simp [presumed1A, hasGround]
theorem relatedProperty :
    oldDeposit3 true false false false false true false false = true ∧
    oldDeposit3 true false false false false true false true = false := by decide
theorem earlierActivity :
    demutualization6D true true true 7 4 6 7 = true ∧
    demutualization6D true true false 7 4 6 7 = false := by decide

/-- c.201A §8 -/
def discharge8 (coveredTransfer custodianAcknowledgesDelivery written : Bool) :=
  coveredTransfer && custodianAcknowledgesDelivery && written
theorem writingNeeded (x y : Bool) : discharge8 x y false = false := by simp [discharge8]

/-- c.203E §113. Supplemental sources: 2012 c.140 and Mass.gov. -/
inductive TrusteeRule where
  | qualify | exemptForAct | insufficientAlone | otherLaw
  deriving DecidableEq
inductive Act where
  | distribution | hold | invest | manage | acquire | litigation | other
  deriving DecidableEq
def qualification113 (foreign corporate ownPrincipalInMA coTrusteeSoleBasis otherBusiness : Bool)
    (act : Act) : TrusteeRule :=
  if !foreign then .otherLaw
  else if corporate && ownPrincipalInMA then .qualify
  else if coTrusteeSoleBasis then .insufficientAlone
  else if !otherBusiness && act != .other then .exemptForAct else .otherLaw
theorem coTrusteeAlone :
    qualification113 true true false true false .other = .insufficientAlone ∧
    qualification113 true true true false false .hold = .qualify ∧
    qualification113 true false false false false .litigation = .exemptForAct ∧
    qualification113 true false false false true .litigation = .otherLaw := by decide


/-- None means beyond the scope of the adult proceedings rule.
    A court lacking a basis in a covered matter gets some .noBasis. -/
def jurisdiction203 (ma adult appointmentOrOrder : Bool) (x : Application)
    (specialFacts : Bool) : Option Basis :=
  if exclusive202 ma adult appointmentOrOrder then some (basis203 x specialFacts) else none
theorem outOfScopeVersusNoBasis :
    jurisdiction203 true false true cleanFiling true = none ∧
    jurisdiction203 true true true {cleanFiling with pendingOtherSignificant := true} false =
      some .noBasis := by decide
theorem connectionNotEnough :
    jurisdiction203 true true true {cleanFiling with courtFindsAppropriate206 := false} false =
      some .noBasis ∧
    jurisdiction203 true true true {cleanFiling with significantAtFiling := false, allRelevantDeclinedForMA := true} false = some .residual := by decide
theorem overrideDisplaces (g : Grounds) (n : Bool) :
    presumed1A true true g n = false := by simp [presumed1A]
theorem coverageNotReceipt :
    discharge8 false true true = false ∧ discharge8 true true true = true := by decide

end MA.LaterActs
#print axioms MA.LaterActs.sixMonths
#print axioms MA.LaterActs.notPresence
#print axioms MA.LaterActs.homePriority
#print axioms MA.LaterActs.timelyObjection
#print axioms MA.LaterActs.forumDiscretion
#print axioms MA.LaterActs.emergencyLimits
#print axioms MA.LaterActs.missingAddress
#print axioms MA.LaterActs.independentGround
#print axioms MA.LaterActs.relatedProperty
#print axioms MA.LaterActs.earlierActivity
#print axioms MA.LaterActs.writingNeeded
#print axioms MA.LaterActs.coTrusteeAlone
#print axioms MA.LaterActs.outOfScopeVersusNoBasis
#print axioms MA.LaterActs.connectionNotEnough
#print axioms MA.LaterActs.overrideDisplaces
#print axioms MA.LaterActs.coverageNotReceipt
