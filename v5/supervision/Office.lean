import Contact
namespace MA.Office
open MA.Contact
inductive Position where
 | policeIncludingListedVariants | publicCollege15A | prosecutor | publicEMT
 | deputySheriff | correction | court | probation | parole | youthServices | constable
 | campus (specialStateAuthority : Bool) | other deriving DecidableEq
def covered : Position → Bool
 | .other => false
 | .campus authorized => authorized
 | _ => true
structure Actor where
 role : Position
 impersonatingListedOfficer : Bool
 victimInOwnCustodyOrControl : Bool
 contactSexualNature : Bool
def officerElements (x : Conduct) (a : Actor) :=
 core x && (covered a.role || a.impersonatingListedOfficer) &&
 a.victimInOwnCustodyOrControl && (a.contactSexualNature || x.noValidConsentEstablished)
def b (x : Conduct) (a : Actor) := officerElements x a && decide (14 ≤ x.age)
def c (x : Conduct) (a : Actor) (d : Disability) :=
 officerElements x a && vulnerable x.age d
def d (x : Conduct) (a : Actor) (intellectualDisability known : Bool) :=
 officerElements x a && intellectualDisability && known
def e (x : Conduct) (a : Actor) := officerElements x a && decide (x.age < 14)
inductive Reading where | literal | table deriving DecidableEq
-- Positive finite months only. A missing upper bound is not a holding of unlimited authority.
def dTerm (how : Reading) (later : Bool) (months : Nat) :=
 decide (0 < months) && match how, later with
 | .literal,false => decide (60 ≤ months ∨ months ≤ 120)
 | .table,false => decide (60 ≤ months ∧ months ≤ 120)
 | .literal,true => decide (120 ≤ months)
 | .table,true => decide (months = 120)
def dRestrictions (later : Bool) (served : Nat) :=
 (later,later && decide (served < 120))
inductive Profession where
 | physician | dentist | registeredOrLicensedNurse | optometrist | podiatrist | chiropractor
 | physicalTherapist | psychologist | socialWorker | acupuncturist | other deriving DecidableEq
structure Clinical where
 profession : Profession
 licensedMA : Bool
 withinEmployment : Bool
 clergy : Bool
 heldOutAsProviderOrClergy : Bool
 patientOrClient : Bool
 duringDiagnosisCounselOrTreatment : Bool
 sexualNature : Bool
 consentObtainedByFalseLegitimatePurpose : Bool
 inconsistentWithGenerallyAcceptedPractice : Bool
def roleGate (a : Clinical) :=
 (a.profession != .other && a.licensedMA && a.withinEmployment) ||
 a.clergy || a.heldOutAsProviderOrClergy
def incapacity (a : Clinical) := a.sexualNature &&
 a.consentObtainedByFalseLegitimatePurpose && a.inconsistentWithGenerallyAcceptedPractice
def clinical (x : Conduct) (a : Clinical) :=
 core x && roleGate a && a.patientOrClient && a.duringDiagnosisCounselOrTreatment &&
 (x.noValidConsentEstablished || incapacity a)
def clinicalOptions := [fixed .state 60,fixed .house 30]
def fake : Actor := ⟨.other,true,true,true⟩
def client : Clinical := ⟨.other,false,false,false,true,true,true,true,true,true⟩
def assertedConsent : Conduct := {mature with noValidConsentEstablished:=false}

theorem impersonation : b assertedConsent fake = true ∧
 ordinary assertedConsent = false ∧ b assertedConsent {fake with victimInOwnCustodyOrControl:=false}
 = false := by decide
theorem campus : covered (.campus true) = true ∧ covered (.campus false) = false ∧
 covered .publicEMT = true := by decide
theorem noAutomatic : b assertedConsent {fake with contactSexualNature:=false} = false ∧
 b mature {fake with contactSexualNature:=false} = true := by decide
theorem ageTracks : b junior fake = false ∧ e junior fake = true ∧ e mature fake = false := by decide
theorem multiple : b mature fake = true ∧ c mature fake ⟨true,true,true⟩ = true ∧
 d mature fake true true = true ∧ d mature fake true false = false := by decide
theorem tautology (n : Nat) (h : 0 < n) : dTerm .literal false n = true := by
 simp [dTerm,h]; omega
theorem firstGap (n : Nat) :
 dTerm .literal false n ≠ dTerm .table false n ↔ (0 < n ∧ n < 60) ∨ 120 < n := by
 simp [dTerm]; grind
theorem repeatGap (n : Nat) :
 dTerm .literal true n ≠ dTerm .table true n ↔ 120 < n := by
 simp [dTerm]; grind
theorem tableInclusion (n : Nat) (later : Bool) (h : dTerm .table later n = true) :
 dTerm .literal later n = true := by
 cases later <;> simp [dTerm] at * <;> grind
theorem limits : dRestrictions false 1 = (false,false) ∧
 dRestrictions true 119 = (true,true) ∧ dRestrictions true 120 = (true,false) := by decide
theorem treatment : clinical assertedConsent client = true ∧ clinical assertedConsent
 {client with heldOutAsProviderOrClergy:=false} = false ∧ clinical assertedConsent
 {client with duringDiagnosisCounselOrTreatment:=false} = false := by decide
theorem misrepresentation : clinical assertedConsent
 {client with inconsistentWithGenerallyAcceptedPractice:=false} = false ∧
 clinical mature {client with inconsistentWithGenerallyAcceptedPractice:=false} = true := by decide
theorem scope : roleGate {client with profession:=.dentist,licensedMA:=true, heldOutAsProviderOrClergy:=false} = false ∧
 roleGate {client with clergy:=true,heldOutAsProviderOrClergy:=false} = true := by decide
theorem clinicalJail :
 offered clinicalOptions .jail (.months 24) = false ∧
 offered clinicalOptions .house (.months 24) = true := by decide

#print axioms MA.Office.impersonation
#print axioms MA.Office.campus
#print axioms MA.Office.noAutomatic
#print axioms MA.Office.ageTracks
#print axioms MA.Office.multiple
#print axioms MA.Office.tautology
#print axioms MA.Office.firstGap
#print axioms MA.Office.repeatGap
#print axioms MA.Office.tableInclusion
#print axioms MA.Office.limits
#print axioms MA.Office.treatment
#print axioms MA.Office.misrepresentation
#print axioms MA.Office.scope
#print axioms MA.Office.clinicalJail
end MA.Office
