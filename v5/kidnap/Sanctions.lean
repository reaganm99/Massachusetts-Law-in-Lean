import Enticement
namespace MAKid

inductive Route where
  | ordinary | extortion | firearm | gunWithExtortion | injury | sexual | childUnder16
  | relative | aggravated | substance | withExtortion | lure | digital | repeatD
  deriving DecidableEq, Repr

inductive Term where
  | absent
  | jail (months : Nat)
  | house (months : Nat)
  | state (months : Nat)
  | life
  deriving DecidableEq, Repr

def atMost (n k : Nat) := decide (0 < n ∧ n ≤ k)
def capped (f : Option Nat) (k : Nat) := f.any (atMost · k)
def floorFine (f : Option Nat) (k : Nat) := f.any (fun n => decide (k ≤ n))
def finiteState : Term → Nat → Bool
  | .state n, k => decide (k ≤ n)
  | _, _ => false
def overOrLife (t : Term) (k : Nat) := t == .life || finiteState t k
def localOrState : Term → Bool
  | .house n => atMost n 30
  | .state n => atMost n 60
  | _ => false
def alternative (t : Term) (f : Option Nat) (allowedTerm allowedFine : Bool) :=
  (allowedTerm && (f.isNone || allowedFine)) || (t == .absent && allowedFine)

-- Tests express only constraints in the named section, never a complete sentence.
def permits (r : Route) (t : Term) (f : Option Nat) : Bool :=
  match r with
  | .ordinary => match t with
    | .state n => atMost n 120 && f.isNone
    | .jail n => atMost n 24 && capped f 1000
    | _ => false
  | .extortion => overOrLife t 1 && f.isNone
  | .firearm => f.isNone && (finiteState t 120 || match t with
    | .house n => atMost n 30
    | _ => false)
  | .gunWithExtortion => overOrLife t 240 && f.isNone
  | .injury | .sexual => finiteState t 300 && f.isNone
  | .childUnder16 => f.isNone && match t with
    | .state n => atMost n 180
    | _ => false
  | .relative => alternative t f (match t with
    | .house n => atMost n 12
    | _ => false) (capped f 1000)
  | .aggravated => alternative t f (match t with
    | .state n => atMost n 60
    | _ => false) (capped f 5000)
  | .substance => overOrLife t 120 && f.isNone
  | .withExtortion => overOrLife t 180 && f.isNone
  | .lure => localOrState t && (f.isNone || capped f 5000)
  | .digital => alternative t f (localOrState t) (floorFine f 2500)
  | .repeatD => finiteState t 60 && floorFine f 10000

def selected (base enhanced : Fact) (low high : Route) : Option (Option Route) :=
  match base, enhanced with
  | some false, _ => some none
  | some true, some true => some (some high)
  | some true, some false => some (some low)
  | _, _ => none
def sanctionA (x : Custody) := selected (ordinary26A x) (felony26A x) .relative .aggravated
def sanctionD (x : Message) := selected (sectionD x) (subsequent x) .digital .repeatD
def sanctionB (x : Substance) := selected (some (drug x)) (some (drugExtort x)) .substance .withExtortion
def matches26 (x : Abduction) : List Route :=
  let options : List (Route × Bool) :=
    [(.ordinary,simple x.conduct),(.extortion,extort x),(.firearm,gun x),(.gunWithExtortion,gunExtort x),
     (.injury,armedInjury x),(.sexual,armedSex x),(.childUnder16,child x)]
  (options.filter Prod.snd).map Prod.fst

inductive Benefit where
  | probation | parole | workRelease | furlough | goodConduct
def barredByD (x : Message) (_ : Benefit) (served : Nat) :=
  both (subsequent x) (some (decide (served < 60)))
def repeatSentence (months dollars : Nat) (suspended : Bool) (afterReduction : Nat) :=
  permits .repeatD (.state months) (some dollars) && !suspended &&
  decide (60 ≤ afterReduction ∧ afterReduction ≤ months)

theorem jail_needs_fine : permits .ordinary (.jail 24) none = false ∧
    permits .ordinary (.jail 24) (some 1000) = true := by decide
theorem firearm_not_capped_at_ten (m : Nat) (h : 120 < m) :
    permits .firearm (.state m) none = true := by
  simp [permits,finiteState]; omega
theorem firearm_house_still_open : permits .firearm (.house 30) none = true ∧
    permits .firearm (.house 31) none = false := by decide
theorem same_sentence (t : Term) (f : Option Nat) :
    permits .injury t f = permits .sexual t f := by rfl
theorem crossing_changes_menu : sanctionA family = some (some .relative) ∧
    sanctionA outside = some (some .aggravated) ∧
    permits .relative (.state 60) (some 5000) = false ∧
    permits .aggravated (.state 60) (some 5000) = true := by decide
theorem unknown_cannot_default : sanctionA {outside with outsideTakeOrHold := none} = none ∧
    sanctionD {msg with priorDelinquency26D := none} = none := by decide
theorem extortion_raises_B : permits .substance (.state 120) none = true ∧
    permits .withExtortion (.state 120) none = false := by decide
theorem fine_only_differs : permits .lure .absent (some 2500) = false ∧
    permits .digital .absent (some 2500) = true := by decide
theorem repeat_both (n k : Nat) : permits .repeatD (.state n) (some k) = true ↔
    60 ≤ n ∧ 10000 ≤ k := by simp [permits,finiteState,floorFine]
theorem no_substitution : permits .repeatD (.state 60) none = false ∧
    permits .repeatD .absent (some 10000) = false := by decide
theorem no_suspension (m k a : Nat) : repeatSentence m k true a = false := by
  simp [repeatSentence]
theorem reduction_limit : repeatSentence 72 10000 false 59 = false ∧
    repeatSentence 72 10000 false 60 = true := by decide
theorem benefit_boundary (b : Benefit) :
    barredByD msg b 59 = some true ∧ barredByD msg b 60 = some false := by
  constructor <;> rfl

-- Master Crime List row 1467. Compare the state branch only.
def table1467 (n : Nat) := decide (120 ≤ n ∧ n ≤ 120)
theorem gun_difference_exact (n : Nat) :
    (permits .firearm (.state n) none = true ∧ table1467 n = false) ↔ 120 < n := by
  simp [permits,finiteState,table1467]
  omega
theorem gun_difference_witness :
    permits .firearm (.state 132) none = true ∧ table1467 132 = false := by decide
theorem danger_changes_menu : sanctionA ward = some (some .aggravated) ∧
    sanctionA risk = some (some .aggravated) := by decide
theorem both_branches_not_additive :
    sanctionA {risk with outsideTakeOrHold := some true} = some (some .aggravated) := by decide
end MAKid

#print axioms MAKid.jail_needs_fine
#print axioms MAKid.firearm_not_capped_at_ten
#print axioms MAKid.firearm_house_still_open
#print axioms MAKid.same_sentence
#print axioms MAKid.crossing_changes_menu
#print axioms MAKid.unknown_cannot_default
#print axioms MAKid.extortion_raises_B
#print axioms MAKid.fine_only_differs
#print axioms MAKid.repeat_both
#print axioms MAKid.no_substitution
#print axioms MAKid.no_suspension
#print axioms MAKid.reduction_limit
#print axioms MAKid.benefit_boundary
#print axioms MAKid.gun_difference_exact
#print axioms MAKid.gun_difference_witness
#print axioms MAKid.danger_changes_menu
#print axioms MAKid.both_branches_not_additive
