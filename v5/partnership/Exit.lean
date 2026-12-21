import Limited
namespace MAPartner
-- Inputs in §23(5) are observations at the expiration of the legal interval.
structure Financial where
  assignmentForCreditors : Bool := false
  voluntaryBankruptcy : Bool := false
  adjudicatedBankruptOrInsolvent : Bool := false
  petitionsOrAnswersSeekingRelief : Bool := false
  admitsOrFailsContestMaterialAllegations : Bool := false
  seeksConsentsOrAcquiescesAppointment : Bool := false
def financial23 (x : Financial) :=
  x.assignmentForCreditors || x.voluntaryBankruptcy || x.adjudicatedBankruptOrInsolvent ||
  x.petitionsOrAnswersSeekingRelief || x.admitsOrFailsContestMaterialAllegations ||
  x.seeksConsentsOrAcquiescesAppointment
structure Involuntary where
  proceedingAgainstDays : Option Nat := none
  dismissedBy120 : Bool := false
  appointmentWithoutConsentOrAcquiescenceDays : Option Nat := none
  vacatedBy90 : Bool := false
  stayedBy90 : Bool := false
  daysFromEndOfStay : Option Nat := none
  vacatedWithin90AfterStay : Bool := false
def involuntary23 (x : Involuntary) :=
  (x.proceedingAgainstDays.any (fun n => n ≥ 120) && !x.dismissedBy120) ||
  (x.appointmentWithoutConsentOrAcquiescenceDays.isSome &&
    ((x.appointmentWithoutConsentOrAcquiescenceDays.any (fun n => n ≥ 90) &&
      !x.vacatedBy90 && !x.stayedBy90) ||
     (x.stayedBy90 && !x.vacatedBy90 && x.daysFromEndOfStay.any (fun n => n ≥ 90) &&
       !x.vacatedWithin90AfterStay)))
inductive Identity where
  | individual (dead competentCourtIncapacity : Bool)
  | trustee (trustTerminated replacementOnly : Bool)
  | partnership (dissolved windingBegan : Bool)
  | corporation (dissolutionCertificateOrEquivalent charterRevoked : Bool)
  | estate (fiduciaryDistributedEntireInterest : Bool)
  | other
def identity23 : Identity → Bool
  | .individual d i | .corporation d i => d || i
  | .trustee d _ | .estate d => d
  | .partnership d w => d && w
  | .other => false
structure Exit where
  currentGP : Bool := true
  specificWrittenAllNow : Bool := false
  writtenNoticeToOthers : Bool := false
  effectiveAssignment : Bool := false
  entire : Bool := false
  agreementRetains : Option Bool := none
  removedUnderAgreement : Bool := false
  writtenException4 : Bool := false
  writtenException5 : Bool := false
  finance : Financial := {}
  involuntary : Involuntary := {}
  identity : Identity := .other
def trigger23 (x : Exit) :=
  x.writtenNoticeToOthers || ceases40 x.effectiveAssignment x.entire x.agreementRetains ||
  x.removedUnderAgreement || (!x.writtenException4 && financial23 x.finance) ||
  (!x.writtenException5 && involuntary23 x.involuntary) || identity23 x.identity
def ceases23 (x : Exit) := x.currentGP && !x.specificWrittenAllNow && trigger23 x
def offset32 (x : Exit) (violatesAgreement : Bool) (damages otherwiseDistributable : Nat) :=
  if x.currentGP && x.writtenNoticeToOthers && violatesAgreement then min damages otherwiseDistributable else 0
theorem timelyObjection : involuntary23 {proceedingAgainstDays := some 119} = false ∧
    involuntary23 {proceedingAgainstDays := some 120} = true ∧
    involuntary23 {proceedingAgainstDays := some 121,dismissedBy120 := true} = false := by decide
def stayed (n : Nat) : Involuntary :=
  {appointmentWithoutConsentOrAcquiescenceDays := some 200,stayedBy90 := true,daysFromEndOfStay := some n}
theorem secondClock : involuntary23 (stayed 89) = false ∧ involuntary23 (stayed 90) = true ∧
    involuntary23 {(stayed 91) with vacatedWithin90AfterStay := true} = false := by decide
theorem substitution : identity23 (.trustee false true) = false ∧
    identity23 (.partnership true false) = false ∧ identity23 (.partnership true true) = true := by decide
theorem overrideScope : ceases23 {finance := {voluntaryBankruptcy := true},writtenException4 := true} = false ∧
    ceases23 {identity := .corporation false true,writtenException4 := true} = true ∧
    ceases23 {effectiveAssignment := true,entire := true} = true := by decide
theorem universalConsent (x : Exit) : ceases23 {x with specificWrittenAllNow := true} = false := by simp [ceases23]
theorem breachWithdrawal : ceases23 {writtenNoticeToOthers := true} = true ∧
    offset32 {writtenNoticeToOthers := true} true 100 60 = 60 := by decide
structure Continuation where
  anotherGP : Bool := false
  writtenPermit : Bool := false
  carriesOn : Bool := false
  allWrittenAgreementDay : Option Nat := none
  appointmentNeededOrDesired : Bool := false
  appointmentAgreed : Bool := false
  elapsed : Nat := 91
  otherDissolutionEvent : Bool := false
inductive Closure where
  | noTrigger | openWindow | dissolve
  deriving DecidableEq
def closes44 (x : Exit) (k : Continuation) :=
  if k.otherDissolutionEvent then Closure.dissolve
  else if !ceases23 x || (k.anotherGP && k.writtenPermit && k.carriesOn) then .noTrigger
  else if k.allWrittenAgreementDay.any (fun d => d ≤ min k.elapsed 90) &&
      (!k.appointmentNeededOrDesired || k.appointmentAgreed) then .noTrigger
  else if k.elapsed ≤ 90 then .openWindow else .dissolve
def departed : Exit := {writtenNoticeToOthers := true}
theorem cureWindow : closes44 departed {elapsed := 60} = .openWindow ∧
    closes44 departed {allWrittenAgreementDay := some 90} = .noTrigger ∧
    closes44 departed {allWrittenAgreementDay := some 91} = .dissolve ∧
    closes44 departed {allWrittenAgreementDay := some 80,appointmentNeededOrDesired := true} = .dissolve := by decide
theorem continuation : closes44 departed {anotherGP := true,writtenPermit := true,carriesOn := true} = .noTrigger ∧
    closes44 departed {anotherGP := true} = .dissolve := by decide
end MAPartner
#print axioms MAPartner.timelyObjection
#print axioms MAPartner.secondClock
#print axioms MAPartner.substitution
#print axioms MAPartner.overrideScope
#print axioms MAPartner.universalConsent
#print axioms MAPartner.breachWithdrawal
#print axioms MAPartner.cureWindow
#print axioms MAPartner.continuation
