import Punishment
namespace MA265T

-- §57 vs §59. Section 53(a) of c.272 contains additional acts beyond common walking.
inductive Charge where
  | c272s26 | commonWalking53a | other53a | s53A_a | s53A_other | simplePossession94C34 | other
  deriving DecidableEq

def included57 : Charge → Bool
  | .c272s26 | .commonWalking53a | .s53A_a | .s53A_other => true
  | _ => false
def core59 : Charge → Bool
  | .c272s26 | .commonWalking53a | .other53a | .s53A_a => true
  | _ => false
def included59 (c : Charge) := core59 c || c == Charge.simplePossession94C34
inductive Judgment where
  | conviction | adjudication | continuedWithoutFinding
  deriving DecidableEq
structure CaseFile where
  charge : Charge
  subjectedTo50 : Bool
  subjectedTo51 : Bool
  federalVictim : Bool
  coercedOrDuressWhileVictim : Bool
  ageWhenCommitted : Nat
  childUnder18Adjudicated : Bool
  prostitutionAllegations : Bool
  disposition : Option Judgment
  defendantMotionInIssuingCourt : Bool
  officialAgencyDocumentOfStatusAtTime : Bool
  courtFindsReasonableProbabilityOfCausation : Option Bool

def victim20M (x : CaseFile) := x.subjectedTo50 || x.subjectedTo51
def defense57 (x : CaseFile) := included57 x.charge && victim20M x &&
  x.coercedOrDuressWhileVictim
def mayMove (x : CaseFile) := included59 x.charge && x.disposition.isSome
def hearing59 (x : CaseFile) := mayMove x && x.defendantMotionInIssuingCourt
def childPresumption (x : CaseFile) := hearing59 x && core59 x.charge &&
  x.childUnder18Adjudicated && x.disposition == some Judgment.adjudication && x.prostitutionAllegations
def adultPresumption (x : CaseFile) := hearing59 x && core59 x.charge &&
  decide (18 ≤ x.ageWhenCommitted) && x.officialAgencyDocumentOfStatusAtTime
def defendantBurden (x : CaseFile) :=
  hearing59 x && !(childPresumption x || adultPresumption x)
def mustConsiderHearsay (x : CaseFile) (offeredInOfficialStatusDocumentation : Bool) :=
  hearing59 x && offeredInOfficialStatusDocumentation
def vacate (x : CaseFile) : Option Bool :=
  if hearing59 x && (victim20M x || x.federalVictim)
  then x.courtFindsReasonableProbabilityOfCausation else some false

structure After where
  withdrawAssociatedPleaOrAdmissionAllowed : Bool
  notGuiltyPlea : Bool
  onMerits : Bool
  affirmativeDefense : Bool
deriving DecidableEq
def effects59 (x : CaseFile) : Option After :=
  (vacate x).map (fun y => ⟨y,y,y,y && x.coercedOrDuressWhileVictim⟩)

def claimant : CaseFile :=
  ⟨.s53A_a,true,false,false,true,18,false,true,some .conviction,true,true,some true⟩
def juvenileClaim := {claimant with
  ageWhenCommitted := 16
  childUnder18Adjudicated := true
  disposition := some .adjudication
  officialAgencyDocumentOfStatusAtTime := false}
def controlled := {claimant with charge := .simplePossession94C34}
def only57 := {claimant with charge := .s53A_other}

theorem defense_not_reopening : defense57 only57 = true ∧ mayMove only57 = false := by decide
theorem reopening_not_defense :
    defense57 controlled = false ∧ vacate controlled = some true ∧
    effects59 controlled = some ⟨true,true,true,true⟩ := by decide
theorem broader53a : defense57 {claimant with charge := .other53a} = false ∧
    mayMove {claimant with charge := .other53a} = true := by decide
theorem no_drug_presumption (x : CaseFile) (h : x.charge = .simplePossession94C34) :
    adultPresumption x = false ∧ childPresumption x = false := by
  simp [adultPresumption,childPresumption,h,core59]
theorem status_is_not_causation :
    adultPresumption claimant = true ∧
    vacate {claimant with courtFindsReasonableProbabilityOfCausation := none} = none ∧
    vacate {claimant with courtFindsReasonableProbabilityOfCausation := some false} = some false := by decide
theorem document_not_necessary :
    vacate {claimant with officialAgencyDocumentOfStatusAtTime := false} = some true ∧
    defendantBurden {claimant with officialAgencyDocumentOfStatusAtTime := false} = true := by decide
theorem child_path :
    childPresumption juvenileClaim = true ∧
    childPresumption {juvenileClaim with prostitutionAllegations := false} = false := by decide
theorem no_disposition : vacate {claimant with disposition := none} = some false := by decide
theorem duress_distinct :
    effects59 {claimant with coercedOrDuressWhileVictim := false} = some ⟨true,true,true,false⟩ := by decide
theorem federal_only :
    defense57 {claimant with subjectedTo50 := false, federalVictim := true} = false ∧
    vacate {claimant with subjectedTo50 := false, federalVictim := true} = some true := by decide
theorem offered_hearsay : mustConsiderHearsay controlled true = true := by decide


def mayHear59 (x : CaseFile) (sittingJustice competentJurisdiction : Bool) :=
  hearing59 x && sittingJustice && competentJurisdiction
def criminalTrialAdmissibilityRequired59 (x : CaseFile) : Option Bool :=
  if hearing59 x then some false else none
theorem hearing_rule : mayHear59 claimant true true = true ∧
    criminalTrialAdmissibilityRequired59 claimant = some false := by decide
theorem prior_continuance :
    vacate {claimant with disposition := some .continuedWithoutFinding} = some true := by decide

end MA265T
#print axioms MA265T.defense_not_reopening
#print axioms MA265T.reopening_not_defense
#print axioms MA265T.broader53a
#print axioms MA265T.no_drug_presumption
#print axioms MA265T.status_is_not_causation
#print axioms MA265T.document_not_necessary
#print axioms MA265T.child_path
#print axioms MA265T.no_disposition
#print axioms MA265T.duress_distinct
#print axioms MA265T.federal_only
#print axioms MA265T.offered_hearsay
#print axioms MA265T.hearing_rule
#print axioms MA265T.prior_continuance
