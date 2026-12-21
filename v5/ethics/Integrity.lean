import Std
namespace MAEth

inductive Level where
  | state | county | municipal
  deriving DecidableEq
inductive Relation where
  | spouse | parentEither | child | siblingEither | other
  deriving DecidableEq
def familyA (r : Relation) := r != .other
def familyB (r : Relation) (dependentResidentChild : Bool) :=
  r == .spouse || (r == .child && dependentResidentChild)
def particular (listed generalLegislation organizationalPetition : Bool) :=
  listed && !generalLegislation && !organizationalPetition
def officialAct (decisionOrAction matter legislation : Bool) := decisionOrAction && (matter || legislation)
def participates (personal substantial agencyActionOrMatter : Bool) :=
  personal && substantial && agencyActionOrMatter

inductive Direction where
  | giveOfferPromise | solicitAcceptAgree
  deriving DecidableEq
structure Exchange where
  direction : Direction
  officerEmployeeJudgeOrSelected : Bool
  formerCovered : Bool
  coveredWitnessProceeding : Bool
  corrupt : Bool
  knowing : Bool
  anyValue : Bool
  substantialCents : Option Nat
  intentOrBargainOfficialAct : Bool
  intentOrBargainPublicFraud : Bool
  intentOrBargainDutyBreach : Bool
  intentOrBargainSwornTestimonyOrAbsence : Bool
  forBecauseOfOfficialAct : Bool
  forBecauseOfOwnResponsibility : Bool
  influenceOrAttempt : Bool
  forBecauseOfSwornTestimonyOrAbsence : Bool
  recipientForSelf : Bool
  authorizedDuty : Bool
  exemptGiftUnderRules : Bool
  statutoryWitnessFee : Bool
  qualifyingReasonableWitnessExpense : Bool
  qualifyingReasonableExpertFee : Bool

def fee (x : Exchange) := x.statutoryWitnessFee || x.qualifyingReasonableWitnessExpense ||
  x.qualifyingReasonableExpertFee
def official2 (x : Exchange) := x.officerEmployeeJudgeOrSelected &&
  (x.intentOrBargainOfficialAct || x.intentOrBargainPublicFraud || x.intentOrBargainDutyBreach)
def witness2 (x : Exchange) := x.coveredWitnessProceeding &&
  x.intentOrBargainSwornTestimonyOrAbsence && !fee x
def bribe (x : Exchange) := x.corrupt && x.anyValue && (official2 x || witness2 x)
def disqualified (x : Exchange) (finalConviction : Bool) := bribe x && finalConviction

def substantial (amount : Option Nat) := amount.map (fun n => decide (5000 ≤ n))
def official3 (x : Exchange) := (x.officerEmployeeJudgeOrSelected || x.formerCovered) &&
  !x.authorizedDuty && (x.influenceOrAttempt ||
    match x.direction with
    | .giveOfferPromise => x.forBecauseOfOfficialAct
    | .solicitAcceptAgree => x.recipientForSelf &&
      (x.forBecauseOfOfficialAct || x.forBecauseOfOwnResponsibility))
def witness3 (x : Exchange) := x.coveredWitnessProceeding &&
  x.forBecauseOfSwornTestimonyOrAbsence && !fee x &&
  (x.direction == .giveOfferPromise || x.recipientForSelf)
def gratuity (x : Exchange) : Option Bool :=
  if x.knowing && x.anyValue && !x.exemptGiftUnderRules && (official3 x || witness3 x)
  then substantial x.substantialCents else some false

-- §23(b)(2),(4), §23(d) and §26(a). Annual aggregate is a rolling-window finding.
structure Privilege where
  currentOfficer : Bool
  knowsOrReason : Bool
  substantial : Bool
  unauthorizedOfficialPositionBenefit : Bool
  usedOrAttemptedPosition : Bool
  unwarrantedAndNotSimilarlyAvailable : Bool
  falseOrFraudulentEmployerClaim : Bool
  specificallyExempt : Bool
  fraudIntent : Bool
  causesViolationByAnother : Bool
  offersOrGivesSubstantialInViolation : Bool
  maxAggregateCentsInAny12Months : Option Nat

def predicate23 (x : Privilege) := x.currentOfficer && x.knowsOrReason && x.substantial &&
  !x.specificallyExempt && (x.unauthorizedOfficialPositionBenefit ||
  (x.usedOrAttemptedPosition && x.unwarrantedAndNotSimilarlyAvailable) || x.falseOrFraudulentEmployerClaim)
def crime26 (x : Privilege) : Option Bool :=
  if x.fraudIntent && !x.specificallyExempt &&
      (predicate23 x || x.causesViolationByAnother || x.offersOrGivesSubstantialInViolation)
  then x.maxAggregateCentsInAny12Months.map (fun n => decide (100000 < n))
  else some false
def section8 (employeeAgentOrAgency publicConstruction competitivelyBidOrPending
    requiredNamedInsurerBrokerOrSurety requiredApplicationDataOrProcurement : Bool) :=
  employeeAgentOrAgency && publicConstruction && competitivelyBidOrPending &&
  requiredNamedInsurerBrokerOrSurety && requiredApplicationDataOrProcurement

def payment : Exchange :=
  ⟨.giveOfferPromise,true,false,false,true,true,true,some 5000,true,false,false,false,
   true,false,false,false,true,false,false,false,false,false⟩
def witness := {payment with
  officerEmployeeJudgeOrSelected := false
  coveredWitnessProceeding := true
  intentOrBargainSwornTestimonyOrAbsence := true
  forBecauseOfSwornTestimonyOrAbsence := true}
def perk : Privilege := ⟨true,true,true,false,true,true,false,false,true,false,false,some 100001⟩

theorem distinct_families : familyA .siblingEither = true ∧ familyB .siblingEither false = false := by decide
theorem legislation_distinct :
    particular true true false = false ∧ officialAct true false true = true := by decide
theorem below_threshold : bribe {payment with substantialCents := some 4999} = true ∧
    gratuity {payment with substantialCents := some 4999} = some false := by decide
theorem status_alone : gratuity {payment with forBecauseOfOfficialAct := false, intentOrBargainOfficialAct := false} = some false := by decide
theorem influence_alternative : gratuity {payment with forBecauseOfOfficialAct := false, influenceOrAttempt := true} = some true := by decide
theorem expert_exception :
    bribe {witness with qualifyingReasonableExpertFee := true} = false ∧
    gratuity {witness with qualifyingReasonableExpertFee := true} = some false := by decide
theorem unvalued : gratuity {payment with substantialCents := none} = none := by decide
theorem only_final : disqualified payment false = false ∧ disqualified payment true = true := by decide
theorem fraud_required : predicate23 perk = true ∧
    crime26 {perk with fraudIntent := false} = some false := by decide
theorem exact26 (n : Nat) :
    crime26 {perk with maxAggregateCentsInAny12Months := some n} = some true ↔ 100000 < n := by
  simp [crime26,perk,predicate23]
theorem third_party : crime26 {perk with currentOfficer := false, causesViolationByAnother := true} = some true := by decide
theorem approval_only : section8 true true true false true = false := by decide

end MAEth

#print axioms MAEth.distinct_families
#print axioms MAEth.legislation_distinct
#print axioms MAEth.below_threshold
#print axioms MAEth.status_alone
#print axioms MAEth.influence_alternative
#print axioms MAEth.expert_exception
#print axioms MAEth.unvalued
#print axioms MAEth.only_final
#print axioms MAEth.fraud_required
#print axioms MAEth.exact26
#print axioms MAEth.third_party
#print axioms MAEth.approval_only
