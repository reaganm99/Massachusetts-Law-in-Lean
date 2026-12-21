import Std
namespace MAConst
inductive Locality where
  | outsideScope | consistent | assess | concern
  deriving DecidableEq
structure Trial where
  criminal : Bool := true
  vicinity : Option Bool := none
  sameCounty : Bool := true
  impartialTransferIssue : Bool := false
def vicinity13 (x : Trial) : Locality :=
  if !x.criminal then .outsideScope
  else match x.vicinity with
    | some true => .consistent
    | some false => if x.impartialTransferIssue then .assess else .concern
    | none => .assess
theorem notCounty (x : Trial) : vicinity13 {x with sameCounty := true} =
    vicinity13 {x with sameCounty := false} := rfl
theorem localityPossible : vicinity13 {sameCounty := false,vicinity := some true} = .consistent := by decide
theorem criminalOnly (x : Trial) :
    vicinity13 {x with criminal := false} = .outsideScope := by simp [vicinity13]
theorem noAutomaticTransfer :
    vicinity13 {vicinity := some false, impartialTransferIssue := true} = .assess := by decide

-- Distances are measured in tenths of a rod or tenths of a league, as indicated.
def county57 (onOrNearBoundaryOfPair : Bool) (tenthsRod : Nat) :=
  onOrNearBoundaryOfPair && decide (tenthsRod ≤ 1000)
def district57 (onOrNearBoundaryOfPair : Bool) (tenthsRod : Nat) :=
  onOrNearBoundaryOfPair && decide (tenthsRod ≤ 500)
def sea57 (atSea adjacentCounty : Bool) (tenthsLeague : Nat) :=
  atSea && adjacentCounty && decide (tenthsLeague ≤ 10)
def noDischarge57A (outside prosecutor beforeTrial doubtBasedOnEvidence hearing orderToProceed : Bool) :=
  outside && prosecutor && beforeTrial && doubtBasedOnEvidence && hearing && orderToProceed
def larceny58 (larceny possessedInCandidateCounty : Bool) := larceny && possessedInCandidateCounty
theorem twoBoundaryTests :
    county57 true 1000 = true ∧ county57 true 1001 = false ∧
    district57 true 500 = true ∧ district57 true 501 = false := by decide
theorem subsetBoundary (b : Bool) (n : Nat) (h : district57 b n = true) :
    county57 b n = true := by
  simp [district57,county57] at *
  exact ⟨h.1,by omega⟩
theorem notConverse : county57 true 800 = true ∧ district57 true 800 = false := by decide
theorem seaNexus : sea57 true false 9 = false ∧ sea57 true true 9 = true := by decide
theorem timing57A : noDischarge57A true true false true true true = false ∧
    noDischarge57A true true true true true true = true := by decide

structure Death where
  statutoryCausalAct : Bool := true
  actCounty : Option Nat := some 1
  onLandOrHighSeas : Bool := true
  deathCounty : Option Nat := some 2
  deathOutside : Bool := false

def venue60 (x : Death) (c : Nat) := x.statutoryCausalAct && x.actCounty.isSome &&
  x.deathCounty.isSome && x.actCounty != x.deathCounty &&
  (x.actCounty == some c || x.deathCounty == some c)
def venue61 (x : Death) (c : Nat) :=
  x.statutoryCausalAct && x.onLandOrHighSeas && x.deathCounty == some c
def venue62 (x : Death) (c : Nat) :=
  x.statutoryCausalAct && x.actCounty == some c && x.deathOutside
theorem bothCounties : venue60 {} 1 = true ∧ venue60 {} 2 = true ∧ venue60 {} 3 = false := by decide
theorem crossedBorder :
    venue61 {actCounty := none} 2 = true ∧
    venue62 {deathCounty := none,deathOutside := true} 1 = true ∧
    venue62 {deathCounty := none} 1 = false := by decide

structure Retro where
  actDate : Nat := 50
  lawDate : Nat := 51
  appliedBackward : Bool := true
  criminalPunishment : Bool := true
  alreadyCrime : Bool := false
  aggravatedGrade : Bool := false
  greaterPenalty : Bool := false
  loweredEvidenceThreshold : Bool := false
  changedParoleRules : Bool := false
  significantRiskOnFace : Bool := false
  significantRiskInPractice : Bool := false

def retroactive (x : Retro) := x.appliedBackward && decide (x.actDate < x.lawDate)
def text24 (x : Retro) := retroactive x && x.criminalPunishment && !x.alreadyCrime
def risk (x : Retro) := x.changedParoleRules &&
  (x.significantRiskOnFace || x.significantRiskInPractice)
def calder (x : Retro) := retroactive x && x.criminalPunishment &&
  (!x.alreadyCrime || x.aggravatedGrade || x.greaterPenalty || x.loweredEvidenceThreshold || risk x)
theorem narrower (x : Retro) (h : text24 x = true) : calder x = true := by
  simp [text24] at h
  simp [calder,h.1,h.2]
theorem aggravation : text24 {alreadyCrime := true,greaterPenalty := true} = false ∧
    calder {alreadyCrime := true,greaterPenalty := true} = true := by decide
theorem prospective (x : Retro) (h : x.lawDate ≤ x.actDate) :
    calder x = false := by simp [calder,retroactive,Nat.not_lt_of_ge h]
theorem practiceMatters :
    calder {alreadyCrime := true,changedParoleRules := true} = false ∧
    calder {alreadyCrime := true,changedParoleRules := true,significantRiskInPractice := true} = true := by decide

inductive Crime where
  | treason | felony | other
  deriving DecidableEq
def forbidden25 (legislature subject declaredGuilty : Bool) (crime : Crime) (_date : Nat) :=
  legislature && subject && declaredGuilty && (crime == .treason || crime == .felony)
theorem noTimeLimit (a b : Nat) (c : Crime) :
    forbidden25 true true true c a = forbidden25 true true true c b := rfl
theorem legislativeAdjudication : forbidden25 true true true .felony 1 = true ∧
    forbidden25 true true false .felony 1 = false ∧
    forbidden25 false true true .treason 1 = false := by decide
theorem independentScreens :
    text24 {} = true ∧ forbidden25 true true false .felony 51 = false ∧
    text24 {lawDate := 1} = false ∧ forbidden25 true true true .felony 51 = true := by decide

structure Military where
  subjectToLaw : Bool := true
  painOrPenaltyByVirtueOfLaw : Bool := false
  armyEmployment : Bool := false
  navyEmployment : Bool := false
  militia : Bool := false
  actuallyServing : Bool := false
  legislativeAuthority : Option Bool := some false
def serviceException (x : Military) :=
  x.armyEmployment || x.navyEmployment || (x.militia && x.actuallyServing)
def conflict28 (x : Military) : Option Bool :=
  if !(x.subjectToLaw || x.painOrPenaltyByVirtueOfLaw) || serviceException x then some false
  else x.legislativeAuthority.map (!·)
theorem actualService : conflict28 {militia := true} = some true ∧
    conflict28 {militia := true,actuallyServing := true} = some false := by decide
theorem personnelDistinct :
    conflict28 {navyEmployment := true} = some false ∧
    conflict28 {actuallyServing := true} = some true := by decide
theorem penaltyAlsoCovered :
    conflict28 {subjectToLaw := false,painOrPenaltyByVirtueOfLaw := true} = some true := by decide
theorem authorityUnclear : conflict28 {legislativeAuthority := none} = none ∧
    conflict28 {legislativeAuthority := some true} = some false := by decide
end MAConst
#print axioms MAConst.notCounty
#print axioms MAConst.localityPossible
#print axioms MAConst.criminalOnly
#print axioms MAConst.noAutomaticTransfer
#print axioms MAConst.twoBoundaryTests
#print axioms MAConst.subsetBoundary
#print axioms MAConst.notConverse
#print axioms MAConst.seaNexus
#print axioms MAConst.timing57A
#print axioms MAConst.bothCounties
#print axioms MAConst.crossedBorder
#print axioms MAConst.narrower
#print axioms MAConst.aggravation
#print axioms MAConst.prospective
#print axioms MAConst.practiceMatters
#print axioms MAConst.noTimeLimit
#print axioms MAConst.legislativeAdjudication
#print axioms MAConst.independentScreens
#print axioms MAConst.actualService
#print axioms MAConst.personnelDistinct
#print axioms MAConst.penaltyAlsoCovered
#print axioms MAConst.authorityUnclear
