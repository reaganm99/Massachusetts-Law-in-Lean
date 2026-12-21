import Std
namespace MAOrder

def sale15 (sold offered definedFirst primaryPurpose soldForPurpose : Bool) :=
  (sold || offered) && (definedFirst || (primaryPurpose && soldForPurpose))

inductive SaleGrade where
  | first | second | later
  deriving DecidableEq
def sale16 (age prior : Nat) (sold offered coveredClass : Bool) : Option SaleGrade :=
  if !(sold || offered) || !coveredClass || age ≥ 15 then none
  else some (match prior with | 0 => .first | 1 => .second | _ => .later)
theorem exclusivePurpose : sale15 true false false true false = false := by decide
theorem thirdSale : sale16 14 1 false true true = some .second ∧
    sale16 14 2 false true true = some .later ∧ sale16 15 2 false true true = none := by decide
theorem noAgeSubstitution (n p : Nat) (h : n ≥ 15) (s o c : Bool) :
    sale16 n p s o c = none := by simp [sale16,h]

structure Initiation where
  studentOrganization : Bool := true
  initiation : Bool := true
  willful : Bool := false
  reckless : Bool := true
  physicalDanger : Bool := false
  mentalDanger : Bool := true
  privateProperty : Bool := true
  consent : Bool := true

def hazing (x : Initiation) := x.studentOrganization && x.initiation && (x.willful || x.reckless) &&
  (x.physicalDanger || x.mentalDanger)
def offense17 (x : Initiation) (principalOrganizer participant : Bool) :=
  hazing x && (principalOrganizer || participant)
structure Bystander where
  knowsAnotherVictim : Bool := true
  present : Bool := true
  safeForSelf : Bool := true
  safeForOthers : Bool := true
  reportedToProperOfficial : Bool := false
  asSoonPracticable : Bool := false

def omission (x : Initiation) (b : Bystander) := hazing x && b.knowsAnotherVictim && b.present &&
  b.safeForSelf && b.safeForOthers && !(b.reportedToProperOfficial && b.asSoonPracticable)

theorem consentIrrelevant (x : Initiation) (a b : Bool) :
    offense17 {x with consent := true} a b = offense17 {x with consent := false} a b := rfl
theorem placeIrrelevant (x : Initiation) :
    hazing {x with privateProperty := true} = hazing {x with privateProperty := false} := rfl
theorem mereWitness : offense17 {} false false = false ∧ omission {} {} = true := by decide
theorem reportingLimit (x : Initiation) (b : Bystander) :
    omission x {b with safeForOthers := false} = false := by simp [omission]
theorem untimely : omission {} {reportedToProperOfficial := true} = true := by decide
theorem commonDefinition (x : Initiation) (h : hazing x = false) (a b : Bool) (w : Bystander) :
    offense17 x a b = false ∧ omission x w = false := by simp [omission,offense17,h]

structure Group where
  affiliated : Bool := false
  recognized : Bool := false
  permittedNameOrFacilities : Bool := false
  knownUnaffiliated : Bool := true
  institutionIssuedAll : Bool := true
  distributedAllThree : Bool := true
  annualAttestedByOfficer : Bool := true
  confirmsGroupReceipt : Bool := true
  confirmsRecipients17and18 : Bool := true
  confirmsAgreement : Bool := true
def subject19 (g : Group) := g.affiliated || g.recognized || g.permittedNameOrFacilities || g.knownUnaffiliated
def acceptance19 (g : Group) := g.annualAttestedByOfficer && g.confirmsGroupReceipt &&
  g.confirmsRecipients17and18 && g.confirmsAgreement
def groupMet (g : Group) := !subject19 g || (g.distributedAllThree && acceptance19 g)
structure Institution where
  groups : List Group := [{}]
  annualFullTimeCopies : Bool := true
  byEnrollment : Bool := true
  policyAdopted : Bool := true
  prominentNotice : Bool := true
  annualReportProperBoard : Bool := true
  certifiedNoticeAndPolicy : Bool := true

def institutionMet (i : Institution) := i.groups.all (fun g => !subject19 g || g.institutionIssuedAll) &&
  i.annualFullTimeCopies && i.byEnrollment && i.policyAdopted && i.prominentNotice &&
  i.annualReportProperBoard && i.certifiedNoticeAndPolicy
def referralRequired (i : Institution) := !i.annualReportProperBoard

theorem knownOnly : subject19 {} = true ∧ ({} : Group).recognized = false := by decide
theorem attestationNotDistribution :
    acceptance19 {distributedAllThree := false} = true ∧ groupMet {distributedAllThree := false} = false := by decide
theorem distinctResponsibilities :
    institutionMet {groups := [{distributedAllThree := false}]} = true ∧
    institutionMet {groups := [{institutionIssuedAll := false}]} = false := by decide
theorem limitedReferral : institutionMet {byEnrollment := false} = false ∧
    referralRequired {byEnrollment := false} = false ∧
    referralRequired {annualReportProperBoard := false} = true := by decide
end MAOrder
#print axioms MAOrder.exclusivePurpose
#print axioms MAOrder.thirdSale
#print axioms MAOrder.noAgeSubstitution
#print axioms MAOrder.consentIrrelevant
#print axioms MAOrder.placeIrrelevant
#print axioms MAOrder.mereWitness
#print axioms MAOrder.reportingLimit
#print axioms MAOrder.untimely
#print axioms MAOrder.commonDefinition
#print axioms MAOrder.knownOnly
#print axioms MAOrder.attestationNotDistribution
#print axioms MAOrder.distinctResponsibilities
#print axioms MAOrder.limitedReferral
