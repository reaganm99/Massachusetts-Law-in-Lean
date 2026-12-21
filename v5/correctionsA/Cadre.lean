import Media
namespace MACorr
inductive Prior where
  | departmentalPolicy | institutionalPolicy | departmentalRule | institutionalRule | statute | unrelated
  deriving DecidableEq
def scope453 (male preRelease minimum : Bool) := male && (preRelease || minimum)
def cancels453 (prior : Prior) (previous cadreSelection : Bool) (_inconsistent : Bool) :=
  previous && cadreSelection && match prior with
    | .departmentalPolicy | .institutionalPolicy | .departmentalRule | .institutionalRule => true
    | _ => false
theorem cancellation (p : Prior) (a b : Bool) :
    cancels453 p a b false = cancels453 p a b true := rfl
theorem contrast : cancels453 .institutionalRule true true false = true ∧
    priorPolicy131 true true true false = false ∧ cancels453 .statute true true true = false := by decide
inductive Offense where
  | s22 | s22A | s22B | s22C | s23 | s23A | s23B | s24 | other
  deriving DecidableEq
def listed453 : Offense → Bool
  | .s22 | .s22A | .s23 | .s24 => true
  | _ => false
structure Candidate where
  minimumEstablished : Bool := true
  plymouth : Bool := true
  servingForOffenseOrAttempt : Bool := true
  offense : Offense := .s23A
  firstDegreeMurderLife : Bool := false
  meetsPosting : Bool := true
def eligible08 (x : Candidate) :=
  x.minimumEstablished && !(x.plymouth && x.servingForOffenseOrAttempt && listed453 x.offense)
-- Exclusions only. §83B refers to removal to camps; §453.08 refers specifically to cadre at MCI-Plymouth.
def excluded83B (x : Candidate) := x.firstDegreeMurderLife ||
  (x.servingForOffenseOrAttempt && x.offense != .other)
def boardCriteria (x : Candidate) (campRemoval : Bool) :=
  eligible08 x && x.meetsPosting && !(campRemoval && excluded83B x)
def screen09 (newPosition : Bool) (vacancyIn : Option Nat) := newPosition || vacancyIn.any (fun d => d ≤ 60)
def postingDue (screening cannotIdentifySuitable : Bool) := screening && cannotIdentifySuitable
def application10 (requestToOwnSuperintendent information evidence : Bool) :=
  requestToOwnSuperintendent && information && evidence
def selection12 (boardRecommended deputyOrDelegateApproved forwarded reviewedAllApproved
    selectedBySuperintendentOrDelegate : Bool) :=
  boardRecommended && deputyOrDelegateApproved && forwarded && reviewedAllApproved &&
    selectedBySuperintendentOrDelegate
theorem mismatch : eligible08 {} = true ∧ excluded83B {} = true ∧ boardCriteria {} true = false ∧
    eligible08 {offense := .s24} = false ∧ eligible08 {plymouth := false,offense := .s24} = true := by decide
theorem oldSubset (o : Offense) (h : listed453 o = true) : o ≠ .other := by cases o <;> simp_all [listed453]
theorem vacancy : screen09 false (some 60) = true ∧ screen09 false (some 61) = false ∧
    selection12 true true true true false = false := by decide
-- 411.09 snapshot versus c.127 §129D. Unit = half-day. No automatic award.
def old411 (work educationOrVocational activities : Bool) :=
  (if work then 5 else 0) + (if educationOrVocational then 5 else 0) + (if activities then 5 else 0)
def monthly129D (statePrison : Bool) (eligiblePrograms : Nat) :=
  if statePrison then min 30 (15*eligiblePrograms) else min 20 (10*eligiblePrograms)
def successfulCompletion (statePrison designated satisfied competent : Bool)
    (requiredMonths : Nat) :=
  if designated && satisfied && competent && (statePrison || requiredMonths ≥ 6) then 20 else 0
def completionCredit (statePrison designated satisfied competent : Bool) (award aggregate maximum : Nat) :=
  statePrison && designated && satisfied && competent && award ≤ 160 && 40*(aggregate+award) ≤ 7*maximum
def cap35 (reduction term : Nat) := decide (20*reduction ≤ 7*term)
def camp129C (satisfactory : Bool) (months : Nat) := if satisfactory then 5*months else 0
def camp411 (satisfactory : Bool) (days : Nat) := if satisfactory then 5*(days/30) else 0
theorem lowerRegulatorySchedule : old411 true true false = 10 ∧ monthly129D true 2 = 30 ∧
    monthly129D false 2 = 20 ∧ monthly129D true 3 = 30 := by decide
theorem caps : cap35 35 100 = true ∧ cap35 36 100 = false ∧
    completionCredit true true true true 70 0 400 = true ∧
    completionCredit true true true true 71 0 400 = false ∧
    successfulCompletion false true true true 5 = 0 ∧ successfulCompletion false true true true 6 = 20 := by decide
end MACorr
#print axioms MACorr.cancellation
#print axioms MACorr.contrast
#print axioms MACorr.mismatch
#print axioms MACorr.oldSubset
#print axioms MACorr.vacancy
#print axioms MACorr.lowerRegulatorySchedule
#print axioms MACorr.caps
