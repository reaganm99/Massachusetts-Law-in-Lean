import Trespass
namespace MA266A

inductive Branch where
  | medicalE | withdrawalC | violenceD | intentE | knowingF | recklessG
  | systemF | armed121 | motor121A | sign122 | public123 | waterBasic | waterIntent
  deriving DecidableEq
inductive Venue where
  | none | jailOrHouse | house | unspecified | houseDays
  deriving DecidableEq
structure Menu where
  fineLo : Nat
  fineHi : Nat
  venue : Venue
  localMax : Nat
  stateLo : Nat := 0
  stateHi : Nat := 0
  both : Bool := true
  deriving DecidableEq
def basicMenu (lo hi localMax : Nat) : Menu :=
  {fineLo := lo, fineHi := hi, venue := .jailOrHouse, localMax := localMax}
def menu (r : Branch) (later : Bool) : Menu :=
  match r, later with
  | .medicalE, false | .intentE, false => basicMenu 1 1000 6
  | .medicalE, true | .withdrawalC, true => basicMenu 500 5000 30
  | .withdrawalC, false | .knowingF, false | .recklessG, false => basicMenu 1 500 3
  | .violenceD, false => basicMenu 1 2000 12
  | .violenceD, true => {basicMenu 10000 50000 30 with stateHi := 60}
  | .intentE, true => {basicMenu 5000 25000 30 with stateHi := 60}
  | .knowingF, true | .recklessG, true => basicMenu 1000 5000 30
  | .systemF, _ => ⟨1,1000,.houseDays,30,0,0,true⟩
  | .armed121, _ => ⟨1,200,.unspecified,2,0,0,true⟩
  | .motor121A, _ => ⟨1,500,.none,0,0,0,false⟩
  | .sign122, _ => ⟨1,25,.none,0,0,0,false⟩
  | .public123, _ => ⟨1,50,.unspecified,3,0,0,false⟩
  | .waterBasic, _ => ⟨250,1000,.none,0,0,0,false⟩
  | .waterIntent, false => ⟨1000,5000,.house,24,0,60,true⟩
  | .waterIntent, true => ⟨1000,10000,.none,0,60,120,true⟩

inductive Term where
  | absent | stateMonths (n : Nat) | localTerm (venue : Venue) (duration : Nat)
  deriving DecidableEq
def matchesTerm (m : Menu) : Term → Bool
  | .absent => false
  | .stateMonths n => decide (0 < n ∧ m.stateLo ≤ n ∧ n ≤ m.stateHi)
  | .localTerm v n => v == m.venue && decide (0 < n ∧ n ≤ m.localMax)
def permits (m : Menu) (t : Term) (fine : Option Nat) :=
  let amountOK := fine.any (fun n => decide (m.fineLo ≤ n ∧ n ≤ m.fineHi))
  (t == Term.absent && amountOK) ||
    (matchesTerm m t && (fine.isNone || (m.both && amountOK)))

def classify (violation prior : Option Bool) (r : Branch) : Option (Option Menu) :=
  match violation with
  | some false => some none
  | none => none
  | some true =>
    if menu r false == menu r true then some (some (menu r false))
    else prior.map (fun b => some (menu r b))
def waterSchedule (x : Water) : Option (Option Menu) :=
  if waterB x then classify (some true) x.priorConvictionB .waterIntent
  else classify (some (waterA x)) none .waterBasic

theorem water_fine_only : permits (menu .waterIntent true) .absent (some 1000) = true ∧
    permits (menu .waterIntent true) (.stateMonths 59) (some 1000) = false := by decide
theorem water_state_window (n : Nat) :
    permits (menu .waterIntent true) (.stateMonths n) none = true ↔ 60 ≤ n ∧ n ≤ 120 := by
  simp [permits,menu,matchesTerm]
  omega
theorem no_repeat_house : permits (menu .waterIntent true) (.localTerm .house 24) none = false ∧
    permits (menu .waterIntent false) (.localTerm .house 24) none = true := by decide
theorem missing_prior_open : waterSchedule {supply with priorConvictionB := none} = none := by decide
theorem no_both : permits (menu .public123 false) (.localTerm .unspecified 3) (some 50) = false ∧
    permits (menu .armed121 false) (.localTerm .unspecified 2) (some 200) = true := by decide
theorem unit_distinction : permits (menu .systemF false) (.localTerm .houseDays 30) none = true ∧
    permits (menu .systemF false) (.localTerm .house 30) none = false := by decide
theorem different_floors : permits (menu .withdrawalC true) .absent (some 500) = true ∧
    permits (menu .knowingF true) .absent (some 500) = false := by decide
theorem state_option_limited : permits (menu .violenceD true) (.stateMonths 60) (some 10000) = true ∧
    permits (menu .intentE true) (.stateMonths 60) (some 5000) = true ∧
    permits (menu .recklessG true) (.stateMonths 60) none = false := by decide
theorem fine_not_required : permits (menu .violenceD true) (.stateMonths 60) none = true ∧
    permits (menu .violenceD true) (.stateMonths 60) (some 9999) = false := by decide
theorem fine_only : permits (menu .motor121A false) .absent (some 500) = true ∧
    permits (menu .sign122 false) .absent (some 26) = false := by decide

end MA266A

#print axioms MA266A.water_fine_only
#print axioms MA266A.water_state_window
#print axioms MA266A.no_repeat_house
#print axioms MA266A.missing_prior_open
#print axioms MA266A.no_both
#print axioms MA266A.unit_distinction
#print axioms MA266A.different_floors
#print axioms MA266A.state_option_limited
#print axioms MA266A.fine_not_required
#print axioms MA266A.fine_only
