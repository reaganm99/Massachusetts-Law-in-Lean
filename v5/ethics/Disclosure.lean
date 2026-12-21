import Interests
namespace MAEth

-- c.268B §4. Separate phase, custodian, exceptions and substantive scope.
inductive Recipient where
  | attorneyGeneral | usAttorney | competentDA | other
  deriving DecidableEq
structure Confidential where
  preliminaryInquiry : Bool
  initialStaffReview : Bool
  unauthorizedDisclosure : Bool
  counsel : Bool
  usableInCriminalProceeding : Bool
  recipient : Recipient
  applicabilityAndOtherExceptionsCleared : Option Bool

def inquiryRequired (swornSignedComplaint sufficientEvidence : Bool) :=
  swornSignedComplaint || sufficientEvidence
def permittedTurnover (x : Confidential) := x.counsel && x.usableInCriminalProceeding &&
  x.recipient != .other
def confidentiality7 (x : Confidential) : Option Bool :=
  if (x.preliminaryInquiry || x.initialStaffReview) && x.unauthorizedDisclosure &&
     !permittedTurnover x then x.applicabilityAndOtherExceptionsCleared else some false
def timelySubjectNotice (days : Nat) := decide (days ≤ 30)
def adjudicationGate (reasonableCause majorityVote : Bool)
    (start fiveYearAnniversaryDiscovery sixYearAnniversaryLastAct : Nat) :=
  reasonableCause && majorityVote &&
  decide (start ≤ fiveYearAnniversaryDiscovery ∧ start ≤ sixYearAnniversaryLastAct)
def hearingPublic (executiveSessionVote : Bool) := !executiveSessionVote
def falseTestimony7 (adjudication4c swornOrAffirmed willful falseStatement material : Bool) :=
  adjudication4c && swornOrAffirmed && willful && falseStatement && material
def civilCap (briberyA2 : Bool) := if briberyA2 then 25000 else 10000
def judicialReview (interestedParty : Bool) (days : Nat) := interestedParty && decide (days ≤ 30)
def reviewReimbursement (regulatedEmployee substantialCourtChange : Bool) (incurred : Nat) :=
  if regulatedEmployee && substantialCourtChange then min 30000 incurred else 0

-- c.268B §§1,5. Date facts are precomputed from the statutory calendar.
def financialEmployee (majorPolicy compensatedBeyondExpenses bodyMaySpendOther barExaminers : Bool) :=
  majorPolicy && compensatedBeyondExpenses && bodyMaySpendOther && !barExaminers
def candidate (seeks campaignContributionOrExpenseConsent qualified : Bool) :=
  seeks || campaignContributionOrExpenseConsent || qualified
def publicOffice (statePrimaryOrElection congressional regionalDistrictSchool : Bool) :=
  statePrimaryOrElection && !congressional && !regionalDistrictSchool
inductive Filing where
  | nomination (submission : Nat)
  | writeIn (organizationFiled : Nat)
  | officialAnnual (lastTuesdayMay : Nat)
  | newEmployee (entry : Nat)
  | employeeAnnual (mayOne : Nat)
  | afterLeaving (nextMayOne daysServedInExitYear : Nat)
def deadline : Filing → Option Nat
  | .nomination n | .officialAnnual n | .employeeAnnual n => some n
  | .writeIn n => some (n+3)
  | .newEmployee n => some (n+30)
  | .afterLeaving n days => if days < 30 then none else some n
def employmentBlocked (employee required filed : Bool) := employee && required && !filed

inductive ReportItem where
  | businessIncome | securityValue | maSecurityIncome | debt | reimbursement | gift
  | realEstate | honorarium | forgivenDebt | businessLeave | equityTransfer
def amountGate (r : ReportItem) (cents : Nat) :=
  match r with
  | .reimbursement | .gift | .honorarium => decide (10000 < cents)
  | .businessLeave | .equityTransfer => true
  | _ => decide (100000 < cents)
def yearEnd (r : ReportItem) :=
  match r with
  | .securityValue | .maSecurityIncome | .debt | .realEstate => true
  | _ => false
def sourceGate (r : ReportItem) (legislative executive directInterestForReporter : Bool) :=
  match r with
  | .reimbursement => legislative || executive || directInterestForReporter
  | .honorarium => legislative || directInterestForReporter
  | .gift => directInterestForReporter
  | _ => true
def reportAmount (r : ReportItem) (cents : Nat)
    (otherwiseQualifies privileged immediateFamily primaryResidenceMortgage : Bool) :=
  amountGate r cents && otherwiseQualifies && !privileged && !immediateFamily &&
    !(primaryResidenceMortgage && match r with | .debt => true | _ => false)
def exemptDebt (retail education medicalDental ordinaryBusiness support relativeWithinThird : Bool) :=
  retail || education || medicalDental || ordinaryBusiness || support || relativeWithinThird
def proceedings5 (detailedWrittenNotice : Bool) (daysSinceReceipt : Nat)
    (unfiled incompleteFiledAfterNotice : Bool) :=
  detailedWrittenNotice && ((decide (10 < daysSinceReceipt) && unfiled) || incompleteFiledAfterNotice)
def financialFalse7 (filedUnder5 willful materialFalse : Bool) :=
  filedUnder5 && willful && materialFalse

def leak : Confidential := ⟨true,false,true,false,true,.other,some true⟩
theorem counsel_exception :
    confidentiality7 {leak with counsel := true,recipient := .competentDA} = some false := by decide
theorem public_proceedings :
    confidentiality7 {leak with preliminaryInquiry := false} = some false ∧
    hearingPublic false = true := by decide
theorem scope_review :
    confidentiality7 {leak with applicabilityAndOtherExceptionsCleared := none} = none := by decide
theorem dual_deadlines : adjudicationGate true true 50 50 49 = false ∧
    adjudicationGate true true 50 49 50 = false ∧ adjudicationGate true true 50 50 50 = true := by decide
theorem oath_required : falseTestimony7 true false true true true = false := by decide
theorem deadline_after_exit : deadline (.afterLeaving 300 29) = none ∧
    deadline (.afterLeaving 300 30) = some 300 := by decide
theorem first_filing : deadline (.newEmployee 4) = some 34 ∧ deadline (.writeIn 4) = some 7 := by decide
theorem unpaid_exclusion : financialEmployee true false true false = false := by decide
theorem separate_gift_rules : substantial (some 10000) = some true ∧
    amountGate .gift 10000 = false ∧ amountGate .gift 10001 = true := by decide
theorem source_difference : sourceGate .gift true false false = false ∧
    sourceGate .reimbursement true false false = true := by decide
theorem amounts_exempt :
    reportAmount .debt 100001 true false false true = false ∧
    reportAmount .securityValue 100001 true false true false = false := by decide
theorem incomplete_not_perjury :
    proceedings5 true 1 false true = true ∧ financialFalse7 true false true = false := by decide
theorem notice_deadline : proceedings5 true 10 true false = false ∧
    proceedings5 true 11 true false = true := by decide
theorem civil_not_criminal : civilCap true = 25000 ∧
    reviewReimbursement true true 35000 = 30000 := by decide

end MAEth

#print axioms MAEth.counsel_exception
#print axioms MAEth.public_proceedings
#print axioms MAEth.scope_review
#print axioms MAEth.dual_deadlines
#print axioms MAEth.oath_required
#print axioms MAEth.deadline_after_exit
#print axioms MAEth.first_filing
#print axioms MAEth.unpaid_exclusion
#print axioms MAEth.separate_gift_rules
#print axioms MAEth.source_difference
#print axioms MAEth.amounts_exempt
#print axioms MAEth.incomplete_not_perjury
#print axioms MAEth.notice_deadline
#print axioms MAEth.civil_not_criminal
