import Std
namespace MAPartner
inductive Fact where
  | isLP | namedGP | namedLP | amount | other
  deriving DecidableEq
def notice15 (onFile : Bool) (f : Fact) := onFile && (f == .isLP || f == .namedGP)
def meetsGP1 (admittedAsGeneral namedGeneral : Bool) := admittedAsGeneral && namedGeneral
theorem constructiveOnly : notice15 true .namedGP = true ∧ notice15 true .namedLP = false ∧
    notice15 false .isLP = false ∧ meetsGP1 false true = false := by decide
structure Correction where
  contribution : Bool := true
  erroneousLPBelief : Bool := true
  honest : Bool := true
  uponDiscovery : Bool := true
  correctCertificateOrAmendmentExecuted : Bool := false
  correctFiled : Option Nat := none
  withdrawalDeclarationExecuted : Bool := true
  withdrawalFiled : Option Nat := some 10
  withdrawalEffective : Option Nat := some 10
def qualifies20 (x : Correction) := x.contribution && x.erroneousLPBelief && x.honest
def correctionDate (x : Correction) :=
  if x.correctCertificateOrAmendmentExecuted then x.correctFiled else none
def withdrawalDate (x : Correction) : Option Nat := do
  if !x.withdrawalDeclarationExecuted then none else
  return max (← x.withdrawalFiled) (← x.withdrawalEffective)
def cutoff20 (x : Correction) :=
  match correctionDate x, withdrawalDate x with
  | some a, some b => some (min a b)
  | a, none => a
  | none, b => b
def relief20 (x : Correction) := qualifies20 x && x.uponDiscovery && (cutoff20 x).isSome
structure Counterparty where
  transacted : Bool := true
  whenDeal : Nat := 9
  actualBeliefGP : Bool := true
  goodFaith : Bool := true
def exceptional20 (x : Correction) (y : Counterparty) :=
  qualifies20 x && y.transacted && y.actualBeliefGP && y.goodFaith &&
    !(cutoff20 x).any (fun n => n ≤ y.whenDeal)
inductive Treatment where
  | liableAsGP | protectedAsToListedActs | unresolved
  deriving DecidableEq
def treatment20 (x : Correction) (y : Counterparty) (solelyContributionDistributionOrLPRights : Bool) :=
  if exceptional20 x y then Treatment.liableAsGP
  else if relief20 x && solelyContributionDistributionOrLPRights then .protectedAsToListedActs
  else .unresolved
theorem correctionNotRetroactive : treatment20 {} {} true = .liableAsGP ∧
    treatment20 {} {whenDeal := 10} true = .protectedAsToListedActs ∧
    treatment20 {} {actualBeliefGP := false} true = .protectedAsToListedActs := by decide
theorem bothSteps : exceptional20 {withdrawalEffective := some 14} {whenDeal := 12} = true ∧
    relief20 {withdrawalFiled := none} = false ∧
    treatment20 {withdrawalFiled := none} {goodFaith := false} true = .unresolved := by decide
theorem noInferredBelief (x : Correction) (y : Counterparty) :
    exceptional20 x {y with actualBeliefGP := false} = false := by simp [exceptional20]
theorem eitherCorrection : cutoff20 {correctCertificateOrAmendmentExecuted := true,correctFiled := some 7} =
    some 7 := by decide
inductive Component where
  | profits | losses | distributions | specificAssets | management
  deriving DecidableEq
def lpPersonal39 (c : Component) := c == .profits || c == .losses || c == .distributions
def assignable40 (overrideAgreement : Option Bool) := overrideAgreement.getD true
def ceases40 (effectiveAssignment allInterest : Bool) (agreementRetains : Option Bool) :=
  effectiveAssignment && allInterest && !agreementRetains.getD false
def receives40 (assigned assignorEntitled : Nat) := min assigned assignorEntitled
def admit42 (assignee authorizedGrant othersConsent : Bool) := assignee && (authorizedGrant || othersConsent)
def assumes42 (becameLP knownAtAdmission : Bool) (assignedReturnLiability : Nat) :=
  if becameLP && knownAtAdmission then assignedReturnLiability else 0
theorem interestNotManagement : lpPersonal39 .losses = true ∧ lpPersonal39 .management = false ∧
    lpPersonal39 .specificAssets = false ∧ receives40 30 80 = 30 ∧ admit42 true false false = false := by decide
theorem assignmentLimits : ceases40 true true none = true ∧ ceases40 true true (some true) = false ∧
    assumes42 true false 100 = 0 ∧ assumes42 true true 100 = 100 := by decide
structure Distribution where
  partner : Bool := true
  recordUndistributed : Option Nat := some 100
  fairShareBefore : Nat := 130
  fairShareAfter : Nat := 60
  distribution : Nat := 70
  agreementViolation : Bool := false
  otherChapterViolation : Bool := false
  postFairAssets : Nat := 800
  liabilitiesExcludingPartnerInterests : Nat := 800
  necessaryForEligibleCreditors : Nat := 12
  -- Calendar anniversaries supplied by date arithmetic, not multiples of 365 days.
  receipt : Nat := 10
  firstLast : Nat := 376
  sixthLast : Nat := 2202
def violates37 (x : Distribution) := decide (x.postFairAssets < x.liabilitiesExcludingPartnerInterests)
def wrongful38 (x : Distribution) := x.agreementViolation || x.otherChapterViolation || violates37 x
def eligibleCredit (startHeld creditExtended endHeld : Nat) := startHeld ≤ creditExtended && creditExtended < endHeld
-- Increase of the shortfall, caused solely by this distribution.
def returned38 (x : Distribution) : Option Nat := do
  let remaining ← x.recordUndistributed
  let increase := (remaining - x.fairShareAfter) - (remaining - x.fairShareBefore)
  if increase > x.distribution then none else some increase
def exposure38 (x : Distribution) (now : Nat) : Option Nat := do
  if !x.partner || now < x.receipt then return 0
  if x.firstLast < x.receipt || x.sixthLast < x.firstLast then none
  else if wrongful38 x then
    if now > x.sixthLast then return 0 else returned38 x
  else if now > x.firstLast then return 0
  else return min (← returned38 x) x.necessaryForEligibleCreditors
theorem onlyShortfall : returned38 {} = some 40 ∧
    returned38 {fairShareBefore := 80} = some 20 ∧
    returned38 {fairShareAfter := 100} = some 0 ∧ returned38 {recordUndistributed := none} = none := by decide
theorem windows : exposure38 {} 376 = some 12 ∧ exposure38 {} 377 = some 0 ∧
    exposure38 {postFairAssets := 799} 377 = some 40 ∧
    exposure38 {agreementViolation := true} 2202 = some 40 ∧
    exposure38 {agreementViolation := true} 2203 = some 0 := by decide
theorem zeroNeed : exposure38 {necessaryForEligibleCreditors := 0} 50 = some 0 ∧
    exposure38 {necessaryForEligibleCreditors := 0,agreementViolation := true} 50 = some 40 := by decide
theorem boundedShortfall (a b n : Nat) : (n-b)-(n-a) ≤ a-b := by omega
end MAPartner
#print axioms MAPartner.constructiveOnly
#print axioms MAPartner.correctionNotRetroactive
#print axioms MAPartner.bothSteps
#print axioms MAPartner.noInferredBelief
#print axioms MAPartner.eitherCorrection
#print axioms MAPartner.interestNotManagement
#print axioms MAPartner.assignmentLimits
#print axioms MAPartner.onlyShortfall
#print axioms MAPartner.windows
#print axioms MAPartner.zeroNeed
#print axioms MAPartner.boundedShortfall
