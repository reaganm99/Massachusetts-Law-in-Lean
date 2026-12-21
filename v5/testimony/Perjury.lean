import Std
namespace MA.Testimony

structure Oath where
  judicialOrCourseOfJustice : Bool
  legallyRequiredToDeposeTruth : Bool
  materialToIssue : Bool
  oathRequiredByLaw : Bool
  materialToSubjectOfRequiredOath : Bool
  swearsOrAffirms : Bool
  falsehood : Bool
  willful : Bool
def perjury1 (o : Oath) :=
  o.swearsOrAffirms && o.falsehood && o.willful &&
   ((o.judicialOrCourseOfJustice && o.legallyRequiredToDeposeTruth && o.materialToIssue) ||
    (o.oathRequiredByLaw && o.materialToSubjectOfRequiredOath))

structure Writing where
  requiredByLaw : Bool
  underPenaltiesInWriting : Bool
  signs : Bool
  issues : Bool
  falseInMaterialMatter : Bool
  willful : Bool
def noMagistrateNeeded (w : Writing) := w.requiredByLaw && w.underPenaltiesInWriting
def perjury1A (w : Writing) :=
  noMagistrateNeeded w && w.signs && w.issues && w.falseInMaterialMatter && w.willful

-- A different statutory use of "violent crime" from the ACCA setting.
-- Retain a context parameter for the residual category.
structure Violent where
  overYearIfAdult : Bool
  juvenile : Bool
  deadlyWeaponPossessionOrUse : Bool
  forceOrDeadlyWeaponElement : Bool
  listedBurglaryExtortionArsonKidnapping : Bool
  explosives : Bool
  seriousRiskOnly : Bool
def violent121 (residualAllowed : Bool) (v : Violent) :=
  v.overYearIfAdult && (!v.juvenile || v.deadlyWeaponPossessionOrUse) &&
  (v.forceOrDeadlyWeaponElement || v.listedBurglaryExtortionArsonKidnapping ||
    v.explosives || (residualAllowed && v.seriousRiskOnly))

structure Declaration where
  knowinglyMade : Bool
  underOath : Bool
  material : Bool
  timely : Bool
  believedTrue : Bool
  goodFaithError : Bool
structure Series where
  declarations : List Declaration
  beforeOrAncillaryCourtOrGrandJury : Bool
  chargeForViolentCrime : Bool
  irreconcilableAtLeastOneFalse : Bool

-- Scope is the charged set; irreconcilability must be established independently.
def contradictionProof (s : Series) :=
  decide (2 ≤ s.declarations.length) && s.irreconcilableAtLeastOneFalse &&
    s.declarations.all (fun d => d.underOath && d.material)
def omissionPermitted (s : Series) :=
  contradictionProof s && s.beforeOrAncillaryCourtOrGrandJury &&
    s.chargeForViolentCrime && s.declarations.all (fun d => d.knowinglyMade && d.timely)
def declarationDefense (s : Series) :=
  !s.declarations.isEmpty && s.declarations.all (fun d => d.believedTrue || d.goodFaithError)

structure Admission where
  sameContinuousCourtOrGrandJury : Bool
  admitsFalse : Bool
  substantialEffectAlready : Bool
  exposureManifest : Bool
def prosecutionBar (a : Admission) := a.sameContinuousCourtOrGrandJury &&
  a.admitsFalse && (!a.substantialEffectAlready || !a.exposureManifest)
def notBlocked (o : Oath) (s : Series) (a : Admission) :=
  perjury1 o && !prosecutionBar a && !declarationDefense s

def suborn2 (procured otherCommittedPerjury : Bool) := procured && otherCommittedPerjury
def attempt3 (attemptInciteOrProcure targetIsPerjury : Bool) :=
  attemptInciteOrProcure && targetIsPerjury
-- §4 and §5 permit measures on a preliminary finding. Not a conviction.
def preliminary (courtOfRecord partyOrWitness swornExamined affidavit proceeding reasonable : Bool) :=
  courtOfRecord && partyOrWitness && (swornExamined || affidavit) && proceeding && reasonable
def retain (presumed produced necessary courtOrdered stillNeeded : Bool) :=
  presumed && produced && necessary && courtOrdered && stillNeeded

def sworn : Oath := ⟨true,true,true,false,false,true,true,true⟩
def report : Writing := ⟨true,true,true,true,true,true⟩
def statement : Declaration := ⟨true,true,true,true,false,false⟩
def pair : Series := ⟨[statement,statement],true,true,true⟩
def correction : Admission := ⟨true,true,true,false⟩
def violent : Violent := ⟨true,false,false,true,false,false,false⟩

theorem giles :
    let x := {sworn with judicialOrCourseOfJustice := false, oathRequiredByLaw := true}
    perjury1 x = false ∧ perjury1 {x with materialToSubjectOfRequiredOath := true} = true := by decide
theorem writtenSteps : perjury1A report = true ∧
    perjury1A {report with issues := false} = false ∧
    perjury1A {report with requiredByLaw := false} = false ∧
    perjury1A {report with falseInMaterialMatter := false} = false := by decide
theorem perjuryRequired (o : Oath) (h : o.willful = false) : perjury1 o = false := by simp [perjury1,h]
theorem juvenileThreshold :
    let x := {violent with juvenile := true}
    violent121 true x = false ∧ violent121 false {x with deadlyWeaponPossessionOrUse := true} = true ∧
    violent121 true {violent with overYearIfAdult := false} = false := by decide
theorem residualSensitive :
    let x := {violent with forceOrDeadlyWeaponElement := false, seriousRiskOnly := true}
    violent121 true x = true ∧ violent121 false x = false := by decide
theorem proofNotCharging :
    let x := {pair with chargeForViolentCrime := false}
    contradictionProof x = true ∧ omissionPermitted x = false ∧ omissionPermitted pair = true := by decide
theorem omissionRequiresProof (s : Series) (h : omissionPermitted s = true) :
    contradictionProof s = true := by
  simp only [omissionPermitted,Bool.and_eq_true] at h
  exact h.1.1.1
theorem timelyEvery :
    let x := {pair with declarations := [statement,{statement with timely := false}]}
    omissionPermitted x = false ∧ contradictionProof x = true ∧
    contradictionProof {pair with declarations := [statement]} = false := by decide
theorem defenseEvenIfContradictory :
    let x := {pair with declarations := [{statement with believedTrue := true},{statement with goodFaithError := true}]}
    contradictionProof x = true ∧ declarationDefense x = true ∧
    declarationDefense {x with declarations := []} = false := by decide
theorem disjunctiveBar :
    prosecutionBar correction = true ∧
    prosecutionBar {correction with substantialEffectAlready := false, exposureManifest := true} = true ∧
    prosecutionBar {correction with exposureManifest := true} = false ∧
    prosecutionBar {correction with sameContinuousCourtOrGrandJury := false} = false := by decide
theorem noAutomaticConviction :
    omissionPermitted pair = true ∧ perjury1 sworn = true ∧
    notBlocked sworn pair correction = false := by decide
theorem exactFailure (substantial manifest : Bool) :
    prosecutionBar ⟨true,true,substantial,manifest⟩ = false ↔
    substantial = true ∧ manifest = true := by cases substantial <;> cases manifest <;> decide
theorem separateAttempts : suborn2 true true = true ∧ suborn2 true false = false ∧
    attempt3 true true = true ∧ attempt3 true false = false := by decide
theorem temporary :
    preliminary true true false true true true = true ∧ retain true true true true true = true ∧
    retain true true true true false = false := by decide

#print axioms MA.Testimony.giles
#print axioms MA.Testimony.writtenSteps
#print axioms MA.Testimony.perjuryRequired
#print axioms MA.Testimony.juvenileThreshold
#print axioms MA.Testimony.residualSensitive
#print axioms MA.Testimony.proofNotCharging
#print axioms MA.Testimony.omissionRequiresProof
#print axioms MA.Testimony.timelyEvery
#print axioms MA.Testimony.defenseEvenIfContradictory
#print axioms MA.Testimony.disjunctiveBar
#print axioms MA.Testimony.noAutomaticConviction
#print axioms MA.Testimony.exactFailure
#print axioms MA.Testimony.separateAttempts
#print axioms MA.Testimony.temporary
end MA.Testimony
