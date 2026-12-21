import Youth
import Liberties
namespace MASpeech
inductive Tier where
  | first | second | later
  deriving DecidableEq
def tier : Nat → Tier
  | 0 => .first
  | 1 => .second
  | _ => .later
def amounts : Tier → Nat × Nat
  | .first => (1000,10000)
  | .second => (5000,20000)
  | .later => (10000,30000)
inductive Term where
  | absent | years (n : Nat) | twoHalfYears | unstated
  deriving DecidableEq
open Term
inductive Band where
  | general28 (prior : Nat) | general29 (prior : Nat)
  | classA | classB (gain : Nat) | classC (prior : Nat)
  | natural | act | child (stage : Grade) | speech | worship
  deriving DecidableEq
structure Limits where
  lowerState : Term
  upperState : Term
  upperOther : Term
  fineMin : Nat
  fineMax : Nat
  pair : Bool
  deriving DecidableEq

def generalLimits (prior : Nat) : Limits :=
  ⟨absent,years 5,twoHalfYears,(amounts (tier prior)).1,(amounts (tier prior)).2,true⟩
def limits : Band → Limits
  | .general28 n | .general29 n => generalLimits n
  | .classA => ⟨years 10,years 20,absent,10000,50000,true⟩
  | .classB g => ⟨years 10,years 20,absent,10000,max 50000 (3*g),true⟩
  | .classC n =>
    match tier n with
    | .first => generalLimits 0
    | .second => ⟨years 5,unstated,absent,5000,20000,true⟩
    | .later => ⟨years 10,unstated,absent,10000,30000,true⟩
  | .natural => ⟨absent,years 20,absent,0,0,false⟩
  | .act | .child .base => ⟨absent,years 5,twoHalfYears,100,1000,false⟩
  | .child .higher => ⟨years 5,unstated,absent,0,0,false⟩
  | .speech => ⟨absent,absent,years 1,0,300,false⟩
  | .worship => ⟨absent,absent,years 1,0,1000,false⟩
def noFilingOrCwof : Band → Bool
  | .general28 _ | .general29 _ | .classC _ => true
  | _ => false
def goodBehaviorMayAttach (b : Band) := b == .speech
inductive Site where
  | neither | state | other
  deriving DecidableEq
def select (b : Band) (p : Site) (fine : Nat) :=
  let r := limits b
  let availability := match p with
    | .neither => fine != 0
    | .state => r.upperState != absent
    | .other => r.upperOther != absent
  availability && (fine == 0 ||
    (decide (r.fineMin ≤ fine ∧ fine ≤ r.fineMax) && (r.pair || p == .neither)))
def fineB (gain fine : Nat) : Option Bool :=
  let cap := max 50000 (3 * gain)
  let upperModel := decide (10000 ≤ fine ∧ fine ≤ cap)
  let higherModel := decide (max 10000 (3 * gain) ≤ fine ∧ fine ≤ cap)
  if upperModel == higherModel then some upperModel else none

theorem mergedGrid :
    (limits (.general28 1)).upperState = (limits (.general28 2)).upperState ∧
    select (.general28 1) .neither 25000 = false ∧ select (.general28 2) .neither 25000 = true := by decide
theorem anyLater (n : Nat) : tier (n+2) = .later := by rfl
theorem laterC (n : Nat) : limits (.classC (n+2)) = limits (.classC 2) := by rfl
theorem minimumConditional : select .classA .neither 10000 = true ∧
    select (.classC 2) .neither 10000 = true ∧ select (.child .higher) .neither 10000 = false := by decide
theorem noAlternative : select (.classC 1) .other 0 = false ∧
    select (.classC 0) .other 0 = true := by decide
theorem combined : select (.classA) .state 15000 = true ∧ select .act .state 500 = false := by decide
theorem gainBoundary : (limits (.classB 16666)).fineMax = 50000 ∧
    (limits (.classB 16667)).fineMax = 50001 := by decide
theorem noForcedInterpretation : fineB 20000 55000 = none ∧
    fineB 20000 60000 = some true ∧ fineB 20000 60001 = some false := by decide
theorem upperAgreement (g f : Nat) (h : fineB g f = some true) : f ≤ max 50000 (3*g) := by
  simp [fineB] at h
  exact h.2.2
theorem postDifference : noFilingOrCwof (.classC 3) = true ∧
    noFilingOrCwof .classA = false ∧ goodBehaviorMayAttach .speech = true := by decide
end MASpeech
#print axioms MASpeech.mergedGrid
#print axioms MASpeech.anyLater
#print axioms MASpeech.laterC
#print axioms MASpeech.minimumConditional
#print axioms MASpeech.noAlternative
#print axioms MASpeech.combined
#print axioms MASpeech.gainBoundary
#print axioms MASpeech.noForcedInterpretation
#print axioms MASpeech.upperAgreement
#print axioms MASpeech.postDifference
