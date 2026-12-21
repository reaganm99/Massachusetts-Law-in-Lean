import Formation
namespace MASale
inductive Holder where
  | lessor | lessee | third
def applies302 (exception titleThird : Bool) (possession : Holder) (fraudPresumption : Bool) :=
  let _ := (titleThird,possession,fraudPresumption)
  !exception
theorem invariance (x t f : Bool) (p : Holder) :
    applies302 x t p f = applies302 x false .lessor false := rfl
inductive Basis where
  | noLien | statute (contrary : Bool) | legalRule (contrary : Bool)
structure Artisan where
  ordinary : Bool := true
  furnishedService : Bool := false
  furnishedMaterial : Bool := true
  possession : Bool := true
  lienForSupply : Basis := .statute false
def preferred306 (x : Artisan) :=
  x.ordinary && (x.furnishedService || x.furnishedMaterial) && x.possession &&
    match x.lienForSupply with
    | .noLien => false
    | .statute c | .legalRule c => !c
theorem artisanLimits : preferred306 {} = true ∧ preferred306 {possession := false} = false ∧
    preferred306 {lienForSupply := .legalRule true} = false := by decide
def mayAvoid308 (retained fraudAgainstCreditor honest currentCourse reasonableTime : Bool) :=
  retained && fraudAgainstCreditor && !(honest && currentCourse && reasonableTime)
def preserved308 (effective currentCourse securityOrSatisfactionOfPriorClaim
    fraudTransferOrVoidablePreference : Bool) :=
  effective && !currentCourse && securityOrSatisfactionOfPriorClaim && fraudTransferOrVoidablePreference
def sellerAvoid308 (retained fraudAgainstCreditor connectedSaleLeaseback buyerValue buyerGoodFaith : Bool) :=
  retained && fraudAgainstCreditor && !(connectedSaleLeaseback && buyerValue && buyerGoodFaith)
theorem saleLeaseback : sellerAvoid308 true true true true true = false ∧
    sellerAvoid308 true true true false true = true ∧ mayAvoid308 true true true true true = false := by decide

-- Ordinary course is a narrower test than awareness of a security interest.
structure GoodsLease where
  honest : Bool := true
  fair : Bool := true
  awareViolation : Bool := false
  customary : Bool := true
  dealsKind : Bool := true
  pawnbroker : Bool := false
  bulkSecurityOrDebt : Bool := false
  createdByLessor : Bool := true
  value : Value := {}
  delivered : Bool := true
  knowsInterest : Bool := true
  beforePerfection : Bool := false
  purchaseMoney : Bool := false
  debtorDeliveryDay : Nat := 0
  filingDay : Option Nat := none
  rightsBetweenAttachmentAndFiling : Bool := false
def ordinary (x : GoodsLease) :=
  goodFaith x.honest x.fair && !x.awareViolation && x.customary && x.dealsKind &&
  !x.pawnbroker && !x.bulkSecurityOrDebt
def protected321 (x : GoodsLease) := ordinary x && x.createdByLessor
def priority317e (x : GoodsLease) := x.purchaseMoney && x.rightsBetweenAttachmentAndFiling &&
  x.filingDay.any (fun n => n ≤ x.debtorDeliveryDay + 20) && !protected321 x
def protected317 (x : GoodsLease) := generalValue x.value && x.delivered && !x.knowsInterest &&
    x.beforePerfection && !priority317e x
structure Advance where
  enforceDay : Nat := 0
  learnedDay : Option Nat := none
  advancedDay : Nat := 45
  pursuantCommitmentWithoutKnowledge : Option Nat := none
def protected323 (x : GoodsLease) (a : Advance) :=
  let endDay := a.enforceDay + 45
  !ordinary x && a.advancedDay > min endDay (a.learnedDay.getD endDay) &&
  !a.pursuantCommitmentWithoutKnowledge.any (fun n => n < endDay)
def subjectSI (x : GoodsLease) (advance : Option Advance) :=
  !(protected321 x || protected317 x || advance.any (protected323 x))
theorem existenceVsViolation : subjectSI {} none = false ∧
    subjectSI {awareViolation := true} none = true := by decide
def pmsi : GoodsLease :=
  {purchaseMoney := true,rightsBetweenAttachmentAndFiling := true,
    filingDay := some 20,customary := false,knowsInterest := false,beforePerfection := true}
theorem filingDay20 : subjectSI pmsi none = true ∧
    subjectSI {pmsi with filingDay := some 21} none = false ∧
    subjectSI {pmsi with customary := true} none = false := by decide
def atypical : GoodsLease := {customary := false}
theorem advances : subjectSI atypical (some {}) = true ∧
    subjectSI atypical (some {advancedDay := 46}) = false ∧
    subjectSI atypical (some {learnedDay := some 30}) = false ∧
    subjectSI atypical (some {advancedDay := 46,pursuantCommitmentWithoutKnowledge := some 40}) = true := by decide
inductive Position where
  | creditorSubject | artisanFirst | earlierLienException | reserved308 | referCreatingLaw
  | subjectSecurity | freeAsToClaim
  deriving DecidableEq
-- Classify one interest at a time. An earlier lien does not itself adjudicate priority.
def general307 (lesseeCreditor : Bool) (service : Option Artisan) (reserved : Bool)
    (lienAttached : Option Nat) (enforceable : Nat) : Position :=
  if service.any preferred306 then .artisanFirst
  else if service.any (fun x => x.possession && x.ordinary &&
      (x.furnishedMaterial || x.furnishedService) &&
      match x.lienForSupply with
      | .statute true | .legalRule true => true
      | _ => false) then .referCreatingLaw
  else if lesseeCreditor then .creditorSubject
  else if reserved then .reserved308
  else if lienAttached.any (fun n => n < enforceable) then .earlierLienException
  else .creditorSubject
def secured307 (x : GoodsLease) (advance : Option Advance) : Position :=
  if subjectSI x advance then .subjectSecurity else .freeAsToClaim
def subordinate311 (holderEntitled agreement : Bool) := holderEntitled && agreement
theorem strictAttachment : general307 false none false (some 9) 10 = .earlierLienException ∧
    general307 false none false (some 10) 10 = .creditorSubject ∧
    general307 true none false (some 9) 10 = .creditorSubject ∧
    general307 true (some {}) false none 10 = .artisanFirst := by decide
theorem contractualPriority : subordinate311 true false = false ∧ subordinate311 false true = false ∧
    subordinate311 (preferred306 {}) true = true := by decide
end MASale
#print axioms MASale.invariance
#print axioms MASale.artisanLimits
#print axioms MASale.saleLeaseback
#print axioms MASale.existenceVsViolation
#print axioms MASale.filingDay20
#print axioms MASale.advances
#print axioms MASale.strictAttachment
#print axioms MASale.contractualPriority
