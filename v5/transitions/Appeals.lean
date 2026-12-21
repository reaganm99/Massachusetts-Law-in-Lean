import Eligibility
namespace MA.Transition
inductive Review where | disability | person | agency deriving DecidableEq
structure Record where
 determinationIssued : Nat
 planApproved : Nat
 personReceived : Nat
 requestReceived : Nat
 deriving DecidableEq

def base (r : Record) : Review → Nat
 | .disability => r.determinationIssued
 | .person => r.personReceived
 | .agency => r.planApproved
def period : Review → Nat
 | .disability => 60
 | .person => 90
 | .agency => 30
def timely (r : Record) (kind : Review) (filed : Nat) : Bool :=
 decide (base r kind ≤ filed ∧ filed ≤ base r kind + period kind)
def replyDue (r : Record) : Review → Option Nat
 | .disability => some (r.requestReceived + 90)
 | .person => some (r.requestReceived + 30)
 | .agency => none
def disabilityReview (r : Record) (adverse requested : Bool) (day : Nat) :=
 adverse && requested && timely r .disability day
def personAppeal (r : Record) (qualified approved written concernsAgency eligibility : Bool) (day : Nat) :=
 qualified && approved && written && (!concernsAgency || eligibility) && timely r .person day
def agencyAppeal (r : Record) (designated written permittedIssues : Bool) (day : Nat) :=
 designated && written && permittedIssues && timely r .agency day
def mustCopy (k : Review) (evidence bureau person : Bool) : Option Bool :=
 match k with
 | .agency => some (evidence && bureau && person)
 | .person => some (evidence && bureau)
 | .disability => none
def waiver (r : Record) (day : Nat) (qualified received timelyNotice : Bool) :=
 qualified && received && decide (day > r.personReceived + 90) && !timelyNotice
def ruling (written affirmedOrModified copyToPerson copyToBureau allSubmitting : Bool) :=
 written && affirmedOrModified && copyToPerson && copyToBureau && allSubmitting
def administrativeFinal (k : Review) := k != .disability
def extension (request later localAuthority court bureauAppeals notInPlace : Bool) :=
 request && ((later && (localAuthority || court || bureauAppeals)) || notInPlace)
def terminate (planDeveloped servicesProvided : Bool) := planDeveloped && servicesProvided
def continueMonitoring (servicesProvided : Bool) := !servicesProvided
def designateLead (agencies : Nat) := decide (agencies > 1)
def sample : Record := ⟨0,10,20,30⟩
theorem periods : timely sample .agency 40 ∧ ¬ timely sample .agency 41 ∧
 timely sample .disability 60 ∧ ¬ timely sample .disability 61 ∧
 timely sample .person 110 ∧ ¬ timely sample .person 111 := by decide
theorem sameDayDifferentRoles : personAppeal sample true true true false false 41 ∧
 ¬ agencyAppeal sample true true true 41 := by decide
theorem filingDifferentReply :
 timely sample .person 30 ∧ timely sample .agency 30 ∧ timely sample .disability 30 ∧
 replyDue sample .person = some 60 ∧ replyDue sample .agency = none ∧
 replyDue sample .disability = some 120 := by decide
theorem noCommonLimit :
 ¬ ∃ f : Record → Nat → Bool, ∀ r d k, f r d = timely r k d := by
 rintro ⟨f,h⟩
 have x : f sample 41 = true := h sample 41 .person
 have y : f sample 41 = false := h sample 41 .agency
 rw [x] at y
 contradiction
theorem noCommonStart :
 ¬ ∃ f : Nat → Nat → Bool, ∀ r d, f r.planApproved d = timely r .person d := by
 rintro ⟨f,h⟩
 have x : f 10 111 = false := h sample 111
 have y : f 10 111 = true := h {sample with personReceived := 21} 111
 rw [x] at y
 contradiction
theorem eligibilityGuard : ¬ personAppeal sample true true true true false 40 := by decide
theorem copyDistinction : mustCopy .agency true true false = some false ∧
 mustCopy .person true true false = some true := by decide
theorem waiverBoundary : ¬ waiver sample 110 true true false ∧ waiver sample 111 true true false := by decide
theorem service : ¬ ruling true true true true false := by decide
theorem independentExtension : extension true false false false false true := by decide
theorem extensionNeedsReason : ¬ extension true true false false false false := by decide
theorem unsignedPlan : ¬ terminate false true ∧ ¬ continueMonitoring true := by decide
theorem prematureTermination : ¬ terminate true false ∧ continueMonitoring false := by decide
theorem chiefManager : ¬ designateLead 1 ∧ designateLead 2 := by decide

#print axioms MA.Transition.periods
#print axioms MA.Transition.sameDayDifferentRoles
#print axioms MA.Transition.filingDifferentReply
#print axioms MA.Transition.noCommonLimit
#print axioms MA.Transition.noCommonStart
#print axioms MA.Transition.eligibilityGuard
#print axioms MA.Transition.copyDistinction
#print axioms MA.Transition.waiverBoundary
#print axioms MA.Transition.service
#print axioms MA.Transition.independentExtension
#print axioms MA.Transition.extensionNeedsReason
#print axioms MA.Transition.unsignedPlan
#print axioms MA.Transition.prematureTermination
#print axioms MA.Transition.chiefManager
end MA.Transition
