import Std
namespace MA.LaterActs

/-- 190B §§2-902, 2-905. Different creation dates may be needed
    for the Part and the prospective-application question. -/
inductive Creation where
  | dated (t : Nat) | pending | competing (a b : Nat)
  deriving DecidableEq
def unilateral902 (instrumentPower alone unqualifiedBeneficial nonvested power901bc : Bool) :=
  instrumentPower && alone && unqualifiedBeneficial && (nonvested || power901bc)
def created902 (ordinary : Nat) (unilateral : Bool) (ended : Option Nat)
    (priorFundedContribution : Option Nat) : Creation :=
  if unilateral then
    match ended, priorFundedContribution with
    | none, _ => .pending
    | some t, none => .dated t
    | some t, some u => if t == u then .dated u else .competing t u
  else .dated (priorFundedContribution.getD ordinary)
def prospective905 (ordinary : Creation) (viaExercise : Bool) (irrevocable : Option Nat) : Creation :=
  if viaExercise then match irrevocable with
    | some t => .dated t
    | none => .pending
  else ordinary
theorem dualDates :
    created902 30 false none (some 10) = .dated 10 ∧
    created902 30 true (some 20) (some 10) = .competing 20 10 ∧
    prospective905 (.dated 10) true (some 31) = .dated 31 := by decide
theorem aloneRequired (a b c d : Bool) : unilateral902 a false b c d = false := by
  simp [unilateral902]

inductive InterestBasis where
  | judgmentControls | contractControls | legalRateFrom (judgmentDate : Nat) | review
  deriving DecidableEq
def allowed806 (otherCourt againstRepresentative estateEnforcement : Bool) :=
  otherCourt && againstRepresentative && estateEnforcement
def interest806 (allowed otherJudgmentOverrides interestContract : Bool)
    (judgmentDate : Option Nat) : InterestBasis :=
  if !allowed then .review else if otherJudgmentOverrides then .judgmentControls
  else if interestContract then .contractControls else
    match judgmentDate with
    | some t => .legalRateFrom t
    | none => .review
theorem judgmentWins (date : Option Nat) :
    interest806 (allowed806 true true true) true true date = .judgmentControls := by rfl
theorem statutoryFallback :
    interest806 true false false (some 7) = .legalRateFrom 7 ∧
    interest806 true false true (some 7) = .contractControls ∧
    interest806 true false false none = .review := by decide

inductive Restoration where
  | outside | returnAsset (income : Nat) | payValue (total : Nat)
  deriving DecidableEq
def return909 (improperQualifiedReceipt adjudication estoppel limitation stillHeld : Bool)
    (incomeSinceDistribution valueAtDisposition realizedGain : Nat) : Restoration :=
  if !improperQualifiedReceipt || adjudication || estoppel || limitation then .outside
  else if stillHeld then .returnAsset incomeSinceDistribution
  else .payValue (valueAtDisposition + incomeSinceDistribution + realizedGain)
theorem retainedOrSold :
    return909 true false false false true 8 100 14 = .returnAsset 8 ∧
    return909 true false false false false 8 100 14 = .payValue 122 := by decide
theorem estoppelBar (h : Bool) (i v g : Nat) :
    return909 true false true false h i v g = .outside := by rfl

/-- 4-201(a–c), 4-203. Separate payment authority from effect of a
    completed good-faith payment under 4-202. -/
structure ForeignPayment where
  eligiblePropertyOrDebt : Bool
  afterSixtyDays : Bool
  proofOfAppointment : Bool
  affidavitHasDeathDate : Bool
  affidavitNoLocalCase : Bool
  affidavitEntitlement : Bool
  appointedInDomicile : Bool
  affidavitNoDomiciliaryRep : Bool
  affidavitNoDomiciliaryProceeding : Bool
  affidavitFirstProceeding : Bool
  tangibleInMAAtDeath : Bool
  abodeInPrior12Months : Bool
  proofFiledCopyToRevenueMonthElapsed : Bool
  residentCreditorBlock : Bool
def documents201 (x : ForeignPayment) :=
  x.proofOfAppointment && x.affidavitHasDeathDate && x.affidavitNoLocalCase &&
    x.affidavitEntitlement && (x.appointedInDomicile ||
    (x.affidavitNoDomiciliaryRep && x.affidavitNoDomiciliaryProceeding && x.affidavitFirstProceeding))
def mayPay201 (x : ForeignPayment) :=
  x.eligiblePropertyOrDebt && x.afterSixtyDays && documents201 x && !x.residentCreditorBlock
def mayAccept201 (x : ForeignPayment) :=
  mayPay201 x && (!(x.tangibleInMAAtDeath || x.abodeInPrior12Months) || x.proofFiledCopyToRevenueMonthElapsed)
def discharge202 (completed eligiblePayor goodFaith basedOnProofAndAffidavit : Bool)
    (localExtent : Nat) : Option Nat :=
  if completed && eligiblePayor && goodFaith && basedOnProofAndAffidavit then some localExtent else none
theorem creditorBlock (x : ForeignPayment) (b : x.residentCreditorBlock = true) :
    mayPay201 x = false := by simp [mayPay201,b]
theorem additionalMonth (x : ForeignPayment) (h : x.abodeInPrior12Months = true)
    (f : x.proofFiledCopyToRevenueMonthElapsed = false) :
    mayAccept201 x = false := by simp [mayAccept201,h,f]
theorem releaseLimited :
    discharge202 true true true true 17 = some 17 ∧ discharge202 true true false true 17 = none := by decide

/-- 4-401. Effect follows local party-equivalence, including limits. -/
def binding401 (nonresident representativeAdjudication _favorable localPartyBound : Bool) : Option Bool :=
  if nonresident && representativeAdjudication then some localPartyBound else none
theorem eitherDirection (x : Bool) :
    binding401 true true true x = binding401 true true false x := by rfl
theorem notAbsolute : binding401 true true false false = some false ∧
    binding401 false true true true = none := by decide

inductive Counterparty where
  | conservator | spouse | agent | attorney | entity | outsider
  deriving DecidableEq
def voidable421 (who : Counterparty) (saleOrEncumbrance substantialBeneficial
    otherEstateTransaction substantialConflict courtApprovedAfterDirectedNotice : Bool) :=
  let connected := match who with
    | .entity => substantialBeneficial
    | .outsider => false
    | _ => true
  ((saleOrEncumbrance && connected) || (otherEstateTransaction && substantialConflict)) &&
    !courtApprovedAfterDirectedNotice
theorem approvalException (p : Counterparty) (s b t c : Bool) :
    voidable421 p s b t c true = false := by simp [voidable421]
theorem entityLimit :
    voidable421 .entity true false false false false = false ∧
    voidable421 .spouse true false false false false = true ∧
    voidable421 .outsider false false true true false = true := by decide

def durable501 (written designation survivesOrSpringsOnDisability : Bool) :=
  written && designation && survivesOrSpringsOnDisability
def binding502 (durable withinAuthority recognizedIncapacityOrDisability : Bool) :=
  durable && withinAuthority && recognizedIncapacityOrDisability
def lapseAloneNoBar502 (durable hasTerminationTime : Bool) (_elapsed : Nat) :=
  durable && !hasTerminationTime
theorem passageNoBar (n : Nat) : lapseAloneNoBar502 true false n = true := by rfl
theorem principalBound : binding502 (durable501 true true true) true true = true ∧
    binding502 true false true = false ∧ lapseAloneNoBar502 true true 1 = false := by decide

end MA.LaterActs
#print axioms MA.LaterActs.dualDates
#print axioms MA.LaterActs.aloneRequired
#print axioms MA.LaterActs.judgmentWins
#print axioms MA.LaterActs.statutoryFallback
#print axioms MA.LaterActs.retainedOrSold
#print axioms MA.LaterActs.estoppelBar
#print axioms MA.LaterActs.creditorBlock
#print axioms MA.LaterActs.additionalMonth
#print axioms MA.LaterActs.releaseLimited
#print axioms MA.LaterActs.eitherDirection
#print axioms MA.LaterActs.notAbsolute
#print axioms MA.LaterActs.approvalException
#print axioms MA.LaterActs.entityLimit
#print axioms MA.LaterActs.passageNoBar
#print axioms MA.LaterActs.principalBound
