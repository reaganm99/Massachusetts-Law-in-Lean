import Std
/- Massachusetts c.90 §24G, post-2018 statutory model. Read README before use.
   A true result is limited to the selected path, not a conviction/sentence.
   Each event is one driver, one operation, one victim and a single version. -/
namespace Vehicular
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def meet : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def join : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr meet y
def anyOf (xs : List T) := xs.foldr join n

-- Enter an accepted blood-alcohol percentage by weight as an exact fraction.
-- 0.08% is ⟨8,100⟩. Neither test admissibility nor extrapolation is supplied.
structure Percent where
  num : Nat
  den : Nat
  deriving Repr
def threshold (p : Option Percent) (hundredths : Nat) : T := do
  let a ← p
  if a.den = 0 ∨ 100 * a.den < a.num then none
  else some (decide (hundredths * a.den ≤ 100 * a.num))
structure Exposure where
  atOperation : Option Percent := none
  liquor : T := none
  marijuana : T := none
  narcotic : T := none
  depressant : T := none
  stimulant : T := none
  fumes : T := none
  deriving Repr
-- Each substance finding means impairment at operation by a qualifying agent,
-- not mere use. See c.94C §1 and c.270 §18.
def Exposure.present (e : Exposure) :=
  anyOf [threshold e.atOperation 8,e.liquor,e.marijuana,e.narcotic,e.depressant,e.stimulant,e.fumes]
structure Cause where
  otherDied : T := none
  butFor : T := none
  simultaneousOtherSufficient : T := none
  ownConductIndependentlySufficient : T := none
  foreseeableDeathOrSeriousHarm : T := none
  naturalProbableConsequence : T := none
  deriving Repr
def Cause.established (c : Cause) :=
  every [c.otherDied,join c.butFor (meet c.simultaneousOtherSufficient c.ownConductIndependentlySufficient),
    c.foreseeableDeathOrSeriousHarm,c.naturalProbableConsequence]
structure Event where
  postReform : T := none
  motorVehicle : T := none
  operation : T := none
  publicWay : T := none
  publicRight : T := none
  inviteeOrLicenseeAccess : T := none
  cause : Cause := {}
  exposure : Exposure := {}
  failedDueCare : T := none
  potentialPublicDanger : T := none
  consciouslyDisregarded : T := none
  substantialRisk : T := none
  unjustifiableRisk : T := none
  deriving Repr
def Event.common (e : Event) :=
  every [e.motorVehicle,e.operation,anyOf [e.publicWay,e.publicRight,e.inviteeOrLicenseeAccess],
    e.cause.established]
def Event.negligent (e : Event) := meet e.failedDueCare e.potentialPublicDanger
def Event.reckless (e : Event) :=
  every [e.consciouslyDisregarded,e.substantialRisk,e.unjustifiableRisk,e.potentialPublicDanger]
-- Paths are nonexclusive. Overlap does not license cumulative punishment.
inductive Path where
  | aNeg | aReck | bNeg | bExposure | cReck
  deriving Repr, DecidableEq, BEq
inductive Charge where | a | b | c deriving Repr, DecidableEq, BEq
def Path.section : Path → Charge
  | .aNeg | .aReck => .a
  | .bNeg | .bExposure => .b
  | .cReck => .c
def route (base exposure negligence recklessness : T) : Path → T
  | .aNeg => every [base,exposure,negligence]
  | .aReck => every [base,exposure,recklessness]
  | .bNeg => meet base negligence
  | .bExposure => meet base exposure
  | .cReck => meet base recklessness
def path (e : Event) (p : Path) : T :=
  if e.postReform == y then route e.common e.exposure.present e.negligent e.reckless p else none
def elements (e : Event) : Charge → T
  | .a => join (path e .aNeg) (path e .aReck)
  | .b => join (path e .bNeg) (path e .bExposure)
  | .c => path e .cReck

-- Sensitivity analysis only. Never substituted into elements.
-- Restrict attention to the objective reading of the 5.156 wording.
def objectiveVariant (e : Event) (intentionalAct knownOrShouldKnowGraveRisk : T) : T :=
  if e.postReform == y then
    every [e.common,e.potentialPublicDanger,intentionalAct,knownOrShouldKnowGraveRisk]
  else none

-- Separate statutory options; with fine ≠ alternative fine.
inductive Place where | state | jail | house deriving Repr, DecidableEq, BEq
inductive Time where | days (d : Nat) | months (m : Nat) deriving Repr, DecidableEq
structure Package where
  custody : Option (Place × Time) := none
  cents : Option Nat := none
  deriving Repr
-- Endpoints inclusive. Mixed clocks remain unknown where the comparison is not
-- guaranteed even allowing a 28..31-day calendar month. No fixed day conversion.
def leTime : Time → Time → T
  | .days a, .days b | .months a, .months b => some (decide (a ≤ b))
  | .days d, .months m =>
    if d ≤ 28*m then y else if 31*m < d then n else none
  | .months m, .days d =>
    if 31*m ≤ d then y else if d < 28*m then n else none
def interval (t : Time) (lo : Option Time) (hi : Time) :=
  meet (match lo with | none => y | some x => leTime x t) (leTime t hi)
def termBound (q : Charge) (p : Place) (t : Time) : T :=
  match q,p with
  | .a,.state => interval t (some (.months 30)) (.months 180)
  | .a,_ => interval t (some (.months 12)) (.months 30)
  | .b,.state => n
  | .b,_ => interval t (some (.days 30)) (.months 30)
  | .c,.state => interval t none (.months 60)
  | .c,_ => interval t none (.months 30)
def fineBound (q : Charge) (cents : Nat) : T :=
  match q with
  | .a => some (decide (cents ≤ 500000))
  | .b => some (decide (30000 ≤ cents ∧ cents ≤ 300000))
  | .c => some (decide (cents ≤ 300000))
def positive : Time → Bool
  | .days d | .months d => decide (d > 0)
-- A selected component is a positive sanction. Absence is not zero.
-- This is a branch/limit check, not the validity of a final sentencing order.
def textLimits (q : Charge) (s : Package) : T :=
  let term := match s.custody with
    | none => some (decide (q ≠ .a))
    | some (p,t) => meet (some (positive t)) (termBound q p t)
  let fine := match s.cents with
    | none => some (decide (q ≠ .a))
    | some f => meet (some (decide (0 < f))) (fineBound q f)
  every [some (s.custody.isSome || s.cents.isSome),term,fine]
def permittedHere (convicted : T) (q : Charge) (s : Package) :=
  meet convicted (textLimits q s)
-- c.274 §1. All options for the specified §24G branch are known.
def stateOption (q : Charge) : Bool := match q with | .b => false | _ => true
inductive Grade where | felony | misdemeanor deriving Repr, DecidableEq, BEq
def grade (q : Charge) : Grade := if stateOption q then .felony else .misdemeanor

-- §24G(a) sentence administration and release exception.
inductive Benefit where | probation | parole | furlough | deduction deriving Repr
def benefitBar (convictedA : T) (_ : Benefit) (monthsServed : Option Nat) :=
  meet convictedA (monthsServed.map fun m => decide (m < 12))
def reductionBar (convictedA : T) (reducedMonths : Option Nat) :=
  meet convictedA (reducedMonths.map fun m => decide (m < 12))
def suspensionBar (convictedA : T) := convictedA
inductive Purpose where
  | funeral (relative : T)
  | visit (relative critical : T)
  | emergency (medicalOrPsychiatric unavailableInside : T)
  | work (workReleaseProgram : T)
  | other
  deriving Repr
def purposeOK : Purpose → T
  | .funeral r => r
  | .visit r c => meet r c
  | .emergency m u => meet m u
  | .work w => w
  | .other => n
inductive Recommender where
  | warden | superintendent | institutionHead | countyAdministrator | other
  deriving Repr, DecidableEq
structure Leave where
  committedA : T
  commissionerDecides : T
  recommendationBy : Option Recommender
  officerCustody : T
  reason : Option Purpose
  deriving Repr
def mayGrant (r : Leave) :=
  every [r.committedA,r.commissionerDecides,
    r.recommendationBy.map (fun k => decide (k ≠ .other)),r.officerCustody,r.reason.bind purposeOK]
-- section-wide prohibition vs subsection-specific c.276 §87 exclusion
inductive Disposition where | continueWithoutFinding | file | section87 deriving Repr
def barred (prosecutionCommenced : T) (q : Charge) : Disposition → T
  | .continueWithoutFinding | .file => prosecutionCommenced
  | .section87 => meet prosecutionCommenced (some (decide (q = .a)))

-- §24G(d) first-offense and subsequent-offense predicates refer to the
-- current conviction; do not infer prior count from a second victim.
inductive Ground where
  | conviction24G (q : Charge)
  | punished265s13
  | other
  deriving Repr, DecidableEq
inductive Stage where | first | subsequent deriving Repr, DecidableEq
inductive Duration where | fifteenYears | lifetime | outside deriving Repr, DecidableEq
def duration (g : Option Ground) (vehicleInstrument : T) (stage : Option Stage) : Option Duration :=
  match g with
  | none => none
  | some .other => some .outside
  | some ground =>
    match vehicleInstrument, stage with
    | some false, _ => some .outside
    | some true, some .first => some .fifteenYears
    | some true, some .subsequent =>
      match ground with
      | .conviction24G _ => some .lifetime
      | _ => none  -- no automatic lifetime derivation for a later §13 case
    | _, _ => none
inductive Review where | appeal | newTrial | exceptions | noMotion deriving Repr
inductive Status where | outside | revoke | restore | termElapsed deriving Repr, DecidableEq
-- Years are completed calendar anniversaries since conviction, not elapsed
-- days since the crash. termElapsed does not itself imply license issuance.
def status (d : Option Duration) (completedYears : Option Nat)
    (ultimatelyFavorable : T) (_ : Review) : Option Status :=
  match d with
  | none => none
  | some .outside => some .outside
  | some term =>
    match ultimatelyFavorable with
    | some true => some .restore
    | none => none
    | some false =>
      match term with
      | .lifetime => some .revoke
      | _ => completedYears.map fun years => if years < 15 then .revoke else .termElapsed

-- §24Q: two sufficient assessment paths within §24G only. Evidence at trial
-- and legally established BAC at operation are distinct inputs.
def assessment (sentenceForConvictionOrAssignment : T) (evidence : Option Percent)
    (q : Charge) (bByBACOrLiquor priorLike : T) : T :=
  let listed := match q with | .a => y | .b => bByBACOrLiquor | .c => n
  meet sentenceForConvictionOrAssignment (join (threshold evidence 20) (meet listed priorLike))

-- Directory rows are provenance, not premises of statutory grading.
structure Row where
  number : Nat
  branch : Path
  label : Grade
  level : Nat
  deriving Repr
def rows : List Row :=
  [⟨338,.aNeg,.felony,6⟩,⟨339,.aReck,.felony,6⟩,
   ⟨340,.bNeg,.misdemeanor,3⟩,⟨341,.bExposure,.misdemeanor,4⟩,⟨342,.cReck,.misdemeanor,6⟩]
def mismatches := (rows.filter fun r => r.label != grade r.branch.section).map Row.number
def baseline : Event :=
  { postReform := y, motorVehicle := y, operation := y, publicWay := n,
    publicRight := n, inviteeOrLicenseeAccess := y, cause := ⟨y,y,n,n,y,y⟩,
    exposure := ⟨some ⟨8,100⟩,n,n,n,n,n,n⟩, failedDueCare := y,
    potentialPublicDanger := y, consciouslyDisregarded := y, substantialRisk := y, unjustifiableRisk := y }
def yesBAC := baseline.exposure
def clear : Exposure := {yesBAC with atOperation := some ⟨0,1⟩}
def withoutBAC : Event := {baseline with exposure := clear}
def noRisk : Event := {baseline with potentialPublicDanger := n, consciouslyDisregarded := n, failedDueCare := n}
def state (m : Nat) (cents : Option Nat) : Package := ⟨some (.state,.months m),cents⟩
def localTerm (t : Time) (cents : Option Nat) : Package := ⟨some (.house,t),cents⟩
def cash (cents : Nat) : Package := ⟨none,some cents⟩

theorem boundary (a d : Nat) (hd : 0 < d) (h : a ≤ 100*d) :
    threshold (some ⟨a,d⟩) 8 = y ↔ 8*d ≤ 100*a := by
  simp [threshold, y, Nat.ne_of_gt hd, Nat.not_lt.mpr h]
theorem headlineCounterexample :
    threshold (some ⟨8,100⟩) 8 = y ∧ ¬ (8*100 < 100*8) ∧
    threshold (some ⟨7999,100000⟩) 8 = n := by decide
theorem invalidBAC :
    threshold (some ⟨1,0⟩) 8 = none ∧ threshold (some ⟨101,1⟩) 8 = none := by decide
theorem coveredPlace : elements baseline .c = y ∧
    elements {baseline with inviteeOrLicenseeAccess := n} .c = n ∧
    elements {baseline with inviteeOrLicenseeAccess := none} .c = none := by decide
theorem versionGate (e : Event) (p : Path) (h : e.postReform ≠ y) :
    path e p = none := by simp [path,h]
theorem exactThresholdMatters :
    let below := {yesBAC with atOperation := some ⟨7999,100000⟩}
    path baseline .aReck = y ∧ path noRisk .bExposure = y ∧
    path {baseline with exposure := below} .aReck = n ∧
    path {noRisk with exposure := below} .bExposure = n := by decide
theorem noDeath (p : Path) :
    path {baseline with cause := {baseline.cause with otherDied := n}} p = n := by cases p <;> decide
theorem butForFailure : elements {baseline with cause := {baseline.cause with butFor := n}} .a = n := by decide
theorem alternativeCause :
    Cause.established ⟨y,n,y,y,y,y⟩ = y ∧ Cause.established ⟨y,n,y,n,y,y⟩ = n ∧
    Cause.established ⟨y,n,y,none,y,y⟩ = none := by decide
theorem foreseeabilityIndependent :
    Cause.established ⟨y,y,n,n,n,y⟩ = n ∧ Cause.established ⟨y,n,y,y,y,n⟩ = n := by decide
theorem intoxicationOnly :
    elements noRisk .b = y ∧ elements noRisk .a = n ∧ elements noRisk .c = n := by decide
theorem noIntoxication :
    elements withoutBAC .a = n ∧ elements withoutBAC .b = y ∧ elements withoutBAC .c = y := by decide
theorem incompleteRisk :
    elements {baseline with consciouslyDisregarded := none} .c = none ∧
    elements {baseline with unjustifiableRisk := n} .c = n := by decide
theorem objectiveSensitivity :
    let e := {baseline with consciouslyDisregarded := n}
    elements e .c = n ∧ objectiveVariant e y y = y := by decide
theorem overlap :
    elements baseline .a = y ∧ elements baseline .b = y ∧ elements baseline .c = y := by decide
theorem independentEvidence :
    Exposure.present {clear with fumes := y} = y ∧
    Exposure.present {clear with atOperation := none, stimulant := y} = y ∧
    Exposure.present {clear with marijuana := none} = none := by decide
theorem meetBoth (x z : Bool) : meet (some x) (some z) = some (x && z) := by
  cases x <;> cases z <;> rfl
theorem stateA (m f : Nat) :
    textLimits .a (state m (some f)) = y ↔ (30 ≤ m ∧ m ≤ 180 ∧ 0 < f ∧ f ≤ 500000) := by
  simp [textLimits,state,termBound,interval,leTime,positive,fineBound,every,meetBoth,y]
  omega
theorem fineOnlyB (f : Nat) :
    textLimits .b (cash f) = y ↔ (30000 ≤ f ∧ f ≤ 300000) := by
  simp [textLimits,cash,fineBound,every,meetBoth,y]
  omega
theorem bothRequiredA :
    textLimits .a (cash 100000) = n ∧ textLimits .a (state 30 none) = n ∧
    textLimits .a (state 30 (some 500000)) = y := by decide
theorem localABoundary :
    textLimits .a (localTerm (.months 11) (some 10000)) = n ∧
    textLimits .a (localTerm (.months 12) (some 10000)) = y ∧
    textLimits .a (localTerm (.months 31) (some 10000)) = n := by decide
theorem localBBoundary :
    textLimits .b (localTerm (.days 29) none) = n ∧ textLimits .b (localTerm (.days 30) none) = y ∧
    textLimits .b (localTerm (.months 1) none) = none ∧ textLimits .b (localTerm (.months 30) (some 30000)) = y := by decide
theorem noStateB (t : Time) (f : Option Nat) : textLimits .b ⟨some (.state,t),f⟩ = n := by
  have left (x : T) : meet n x = n := by
    cases x with
    | none => rfl
    | some b => cases b <;> rfl
  have right (x : T) : meet x n = n := by
    cases x with
    | none => rfl
    | some b => cases b <;> rfl
  simp only [textLimits,every,List.foldr,termBound,right,left]
theorem gradeIffStatePackage (q : Charge) :
    grade q = .felony ↔ ∃ t f, textLimits q ⟨some (.state,t),f⟩ = y := by
  cases q with
  | a => exact ⟨fun _ => ⟨.months 30,some 10000,by decide⟩,fun _ => rfl⟩
  | c => exact ⟨fun _ => ⟨.months 60,none,by decide⟩,fun _ => rfl⟩
  | b =>
    constructor
    · intro h
      contradiction
    · rintro ⟨t,f,h⟩
      rw [noStateB] at h
      contradiction
theorem rangeC :
    textLimits .c (state 60 none) = y ∧ textLimits .c (state 61 none) = n ∧
    textLimits .c (state 60 (some 300000)) = y ∧ textLimits .c (cash 300001) = n ∧
    textLimits .c (cash 300000) = y ∧ textLimits .c {} = n := by decide
theorem notASentence : permittedHere none .c (state 30 none) = none := by decide
theorem service (b : Benefit) (m : Nat) :
    benefitBar y b (some m) = y ↔ m < 12 := by
  by_cases h : m < 12 <;> simp [benefitBar,y,n,meet,h]
theorem ordinaryBars :
    reductionBar y (some 11) = y ∧ reductionBar y (some 12) = n ∧ suspensionBar y = y := by decide
theorem releaseExamples :
    mayGrant ⟨y,y,some .warden,y,some (.funeral y)⟩ = y ∧
    mayGrant ⟨y,y,some .superintendent,y,some (.visit y y)⟩ = y ∧
    mayGrant ⟨y,y,some .countyAdministrator,y,some (.emergency y y)⟩ = y ∧
    mayGrant ⟨y,y,some .institutionHead,y,some (.work y)⟩ = y := by decide
theorem releaseNotAutomatic :
    mayGrant ⟨y,y,some .warden,n,some (.funeral y)⟩ = n ∧
    mayGrant ⟨y,y,none,y,some (.visit y y)⟩ = none ∧
    mayGrant ⟨y,y,some .warden,y,some (.emergency y n)⟩ = n ∧
    mayGrant ⟨y,y,some .other,y,some (.work y)⟩ = n := by decide
theorem dispositions (q : Charge) :
    barred y q .file = y ∧ barred y q .continueWithoutFinding = y ∧
    (barred y q .section87 = y ↔ q = .a) := by cases q <;> decide
theorem coverageD (q : Charge) :
    duration (some (.conviction24G q)) y (some .first) = some .fifteenYears ∧
    duration (some (.conviction24G q)) y (some .subsequent) = some .lifetime := by
  cases q <;> decide
theorem manslaughter :
    duration (some .punished265s13) y (some .first) = some .fifteenYears ∧
    duration (some .punished265s13) n (some .first) = some .outside ∧
    duration (some .punished265s13) y (some .subsequent) = none := by decide
theorem reviewAloneNoStay (d : Option Duration) (yrs : Option Nat) (outcome : T) (r : Review) :
    status d yrs outcome r = status d yrs outcome .noMotion := by rfl
theorem expiry (k : Nat) :
    status (some .fifteenYears) (some k) n .appeal = some .termElapsed ↔ 15 ≤ k := by
  by_cases h : k < 15 <;> simp [status,n,h] <;> omega
theorem lifetime (k : Nat) :
    status (some .lifetime) (some k) n .newTrial = some .revoke := by rfl
theorem restore :
    status (some .fifteenYears) none y .appeal = some .restore ∧
    status (some .lifetime) none y .exceptions = some .restore ∧
    status (some .lifetime) none none .exceptions = none := by decide
theorem assessmentPaths :
    assessment y (some ⟨20,100⟩) .c n n = y ∧ assessment y (some ⟨19,100⟩) .b y y = y ∧
    assessment y (some ⟨19,100⟩) .b n y = n ∧ assessment y none .a n none = none := by decide
-- For fixed, known exposure, three-valued conjunction cannot defeat
-- an independently established negligence branch under (b).
theorem independentNegligence (v : T) :
    elements {withoutBAC with exposure := {clear with liquor := v}} .b = y := by
  cases v with
  | none => decide
  | some b => cases b <;> decide
theorem onlyMismatch : mismatches = [342] := by decide

-- Independent finite table of the five conjunctions. 81 assignments.
def values : List T := [none,n,y]
def reference (xs : List T) : T :=
  if xs.contains n then n else if xs.contains none then none else y
def regression : IO Unit := do
  let mut count := 0
  for b in values do
    for x in values do
      for g in values do
        for r in values do
          let expected := [reference [b,x,g],reference [b,x,r],reference [b,g],reference [b,x],reference [b,r]]
          let actual := rows.map fun row => route b x g r row.branch
          unless actual == expected do throw (IO.userError "path mismatch")
          count := count + actual.length
  unless count == 405 do throw (IO.userError "five routes expected")
  IO.println s!"PASS {count} three-valued comparisons"
  for row in rows do
    IO.println s!"{row.number}: {repr row.branch}, statute={repr (grade row.branch.section)}, table={repr row.label}"
#eval regression
end Vehicular

#print axioms Vehicular.boundary
#print axioms Vehicular.headlineCounterexample
#print axioms Vehicular.invalidBAC
#print axioms Vehicular.coveredPlace
#print axioms Vehicular.versionGate
#print axioms Vehicular.exactThresholdMatters
#print axioms Vehicular.noDeath
#print axioms Vehicular.butForFailure
#print axioms Vehicular.alternativeCause
#print axioms Vehicular.foreseeabilityIndependent
#print axioms Vehicular.intoxicationOnly
#print axioms Vehicular.noIntoxication
#print axioms Vehicular.incompleteRisk
#print axioms Vehicular.objectiveSensitivity
#print axioms Vehicular.overlap
#print axioms Vehicular.independentEvidence
#print axioms Vehicular.meetBoth
#print axioms Vehicular.stateA
#print axioms Vehicular.fineOnlyB
#print axioms Vehicular.bothRequiredA
#print axioms Vehicular.localABoundary
#print axioms Vehicular.localBBoundary
#print axioms Vehicular.noStateB
#print axioms Vehicular.gradeIffStatePackage
#print axioms Vehicular.rangeC
#print axioms Vehicular.notASentence
#print axioms Vehicular.service
#print axioms Vehicular.ordinaryBars
#print axioms Vehicular.releaseExamples
#print axioms Vehicular.releaseNotAutomatic
#print axioms Vehicular.dispositions
#print axioms Vehicular.coverageD
#print axioms Vehicular.manslaughter
#print axioms Vehicular.reviewAloneNoStay
#print axioms Vehicular.expiry
#print axioms Vehicular.lifetime
#print axioms Vehicular.restore
#print axioms Vehicular.assessmentPaths
#print axioms Vehicular.independentNegligence
#print axioms Vehicular.onlyMismatch
