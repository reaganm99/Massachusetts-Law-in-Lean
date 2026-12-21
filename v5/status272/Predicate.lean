import Std
namespace MAStatus

structure Abduction where
  fraud : Bool := true
  deceit : Bool := true
  entices : Bool := true
  takes : Bool := false
  age : Nat := 15
  unmarried : Bool := true
  custodianExists : Bool := true
  consentsToRemoval : Bool := false
  clandestineMarriagePurpose : Bool := true
  intendsWithoutConsent : Bool := true
  prostitutionPurpose : Bool := false
  unlawfulIntercoursePurpose : Bool := false
  assistedQualifyingAbduction : Bool := false

def core (x : Abduction) := x.fraud && x.deceit && (x.entices || x.takes)
def s1 (x : Abduction) : Option Bool :=
  if !(core x && decide (x.age < 16) && x.unmarried && x.clandestineMarriagePurpose)
  then some false else if !x.custodianExists then none
  else some (!x.consentsToRemoval && x.intendsWithoutConsent)
def s2 (x : Abduction) := (core x || x.assistedQualifyingAbduction) &&
  (x.prostitutionPurpose || x.unlawfulIntercoursePurpose)

theorem sixteenthBirthday : s1 {age := 16} = some false ∧
    s2 {age := 16, prostitutionPurpose := true} = true := by decide
theorem distinctConsent : s1 {consentsToRemoval := true} = some false ∧
    s1 {intendsWithoutConsent := false} = some false := by decide
theorem noCustodian : s1 {custodianExists := false} = none := by decide
theorem aiding2 :
    s2 {entices := false, assistedQualifyingAbduction := true, unlawfulIntercoursePurpose := true} = true := by decide
theorem noPurpose (x : Abduction) :
    s2 {x with prostitutionPurpose := false, unlawfulIntercoursePurpose := false} = false := by
  simp [s2]

def s3 (applies administers causes intentToOverpower enablingPurpose _completion : Bool) :=
  (applies || administers || causes) && intentToOverpower && enablingPurpose
theorem noCompletionElement (a b c d e : Bool) :
    s3 a b c d e true = s3 a b c d e false := rfl

def s4 (age : Nat) (induces unlawful : Bool) (status : Option Bool) :=
  if decide (age < 18) && induces && unlawful then status else some false
def s4a (age : Nat) (induces aids knowingly : Bool) :=
  decide (age < 18) && (induces || (aids && knowingly))

theorem unknownStatus : s4 17 true true none = none ∧ s4 18 true true none = some false := by decide
theorem assistance4a : s4a 17 false true false = false ∧ s4a 17 false true true = true := by decide

structure Income where
  qualifyingActivity : Bool := true
  age : Nat := 17
  supportFromProceeds : Bool := true
  sharesProceeds : Bool := false
  knowledgeOfSource : Bool := true
  knowledgeOfStatus : Bool := true
  coveredAdvanceSupportOrShare : Bool := false
  intentToProfit : Bool := true

def s4b (i : Income) : Option Bool :=
  if !(i.qualifyingActivity && decide (i.age < 18)) then some false
  else if i.knowledgeOfSource then some (i.supportFromProceeds || i.sharesProceeds)
  else if i.sharesProceeds then none else some false

def text7 (i : Income) := i.qualifyingActivity && i.knowledgeOfStatus &&
  (i.supportFromProceeds || i.sharesProceeds || i.coveredAdvanceSupportOrShare)
def brown (i : Income) := text7 i && i.intentToProfit
theorem separateKnowledge : s4b {knowledgeOfSource := false,sharesProceeds := true} = none ∧
    s4b {knowledgeOfSource := false} = some false := by decide
theorem brownLimits : text7 {intentToProfit := false} = true ∧
    brown {intentToProfit := false} = false := by decide
theorem ageMaterial : s4b {age := 18} = some false ∧ brown {age := 18} = true := by decide
theorem noGainIntent (i : Income) :
    brown {i with intentToProfit := false} = false := by simp [brown]

structure Premises where
  owner : Bool := false
  managesControls : Bool := false
  assistsManagement : Bool := true
  induces : Bool := false
  permits : Bool := true
  knows : Bool := true
  unlawfulPurpose : Bool := true
  financialGain : Bool := true
  keepsHouse : Bool := false
  coveredHouse : Bool := false
  resortedForProstitution : Bool := false
  resortedForLewdness : Bool := false

def s6 (x : Premises) := (x.owner || x.managesControls || x.assistsManagement) &&
  (x.induces || (x.permits && x.knows)) && x.unlawfulPurpose && x.financialGain
def s24 (x : Premises) := x.keepsHouse && x.coveredHouse &&
  (x.resortedForProstitution || x.resortedForLewdness)
def house : Premises := {assistsManagement := false, keepsHouse := true, coveredHouse := true, resortedForLewdness := true}
theorem differentPremises : s6 {} = true ∧ s24 {} = false ∧ s6 house = false ∧ s24 house = true := by decide
theorem managementNotEnough : s6 {knows := false} = false ∧
    s6 {financialGain := false} = false := by decide

def s8 (solicits compensationForSolicitation forAnother : Bool) :=
  (solicits || compensationForSolicitation) && forAnother
theorem unpaid : s8 true false true = true := by decide

structure Agency where
  knows : Bool := true
  procuresOrSends : Bool := true
  enticesOrAssists : Bool := false
  practicePurpose : Bool := false
  specifiedEntry : Bool := true
  proprietorOrKeeper : Bool := false
  viaAgent : Bool := false
  reasonableInquiry : Bool := false
  inState : Bool := true

def general12 (x : Agency) := x.knows && (x.procuresOrSends || x.enticesOrAssists) &&
  (x.practicePurpose || x.specifiedEntry)
def agency12 (x : Agency) := x.proprietorOrKeeper && (x.procuresOrSends || x.viaAgent) &&
  x.specifiedEntry && x.reasonableInquiry
def negligence : Agency := {knows := false, proprietorOrKeeper := true, reasonableInquiry := true}
theorem agencyDifferent : agency12 negligence = true ∧ general12 negligence = false := by decide
theorem geography12 (x : Agency) :
    general12 {x with inState := true} = general12 {x with inState := false} := rfl

structure Detention where
  location : Bool := true
  unlawfulCompleted : Bool := false
  attempted : Bool := true
  overtAct : Bool := true
  assistedCompletedOrAttempt : Bool := false
  coveredProvisionOrAid : Bool := false
  detentionPurpose : Bool := false
def s13 (x : Detention) := x.location && (x.unlawfulCompleted || (x.attempted && x.overtAct) ||
  x.assistedCompletedOrAttempt || (x.coveredProvisionOrAid && x.detentionPurpose))
theorem attemptFacts : s13 {} = true ∧ s13 {overtAct := false} = false := by decide
theorem distinctPurpose : s13 {attempted := false,coveredProvisionOrAid := true} = false ∧
    s13 {attempted := false,coveredProvisionOrAid := true,detentionPurpose := true} = true := by decide
end MAStatus
#print axioms MAStatus.sixteenthBirthday
#print axioms MAStatus.distinctConsent
#print axioms MAStatus.noCustodian
#print axioms MAStatus.aiding2
#print axioms MAStatus.noPurpose
#print axioms MAStatus.noCompletionElement
#print axioms MAStatus.unknownStatus
#print axioms MAStatus.assistance4a
#print axioms MAStatus.separateKnowledge
#print axioms MAStatus.brownLimits
#print axioms MAStatus.ageMaterial
#print axioms MAStatus.noGainIntent
#print axioms MAStatus.differentPremises
#print axioms MAStatus.managementNotEnough
#print axioms MAStatus.unpaid
#print axioms MAStatus.agencyDifferent
#print axioms MAStatus.geography12
#print axioms MAStatus.attemptFacts
#print axioms MAStatus.distinctPurpose
