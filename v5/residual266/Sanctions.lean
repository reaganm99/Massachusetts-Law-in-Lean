import Commerce
namespace MA266R

inductive Offense where
  | prison | jail | pigeons | society | moor | beacon | mill | works | irrigation
  | alter | sale | possess | plate | machine | machineDeal | master | odometer | wire | precious
  | dairy | record | waste
  deriving DecidableEq
inductive Join where
  | optionalBoth | exclusive | prisonOrFinePlusJail | confinement | fine
  deriving DecidableEq
structure Sentence where
  stateMonths : Nat
  otherMonths : Nat
  fineLo : Nat
  fineHi : Nat
  join : Join
  deriving DecidableEq
def menu : Offense → Sentence
  | .prison => ⟨36,0,0,0,.confinement⟩
  | .jail => ⟨0,30,0,0,.confinement⟩
  | .pigeons => ⟨0,1,1,20,.exclusive⟩
  | .society => ⟨0,6,1,200,.exclusive⟩
  | .moor => ⟨0,0,1,50,.fine⟩
  | .beacon => ⟨0,3,1,100,.exclusive⟩
  | .mill => ⟨0,6,1,1000,.exclusive⟩
  | .works | .irrigation => ⟨60,24,1,500,.prisonOrFinePlusJail⟩
  | .alter | .sale => ⟨36,0,1,1000,.optionalBoth⟩
  | .possess => ⟨0,24,1,500,.optionalBoth⟩
  | .plate => ⟨0,30,500,1000,.optionalBoth⟩
  | .machine | .machineDeal | .master => ⟨0,12,1,500,.optionalBoth⟩
  | .odometer => ⟨0,24,500,1000,.optionalBoth⟩
  | .wire => ⟨0,0,1,50,.fine⟩
  | .precious => ⟨0,12,1,1000,.optionalBoth⟩
  | .dairy => ⟨0,0,10,100,.fine⟩
  | .record => ⟨0,0,1,500,.fine⟩
  | .waste => ⟨0,0,100,1000,.fine⟩

-- Whole month upper limits and separate calendar facts for minima; zero denotes absent.
def mix (off : Offense) (state other fine : Nat) (atLeast30Days : Bool) :=
  let m := menu off
  let valid := decide (state ≤ m.stateMonths ∧ other ≤ m.otherMonths ∧
    (fine = 0 ∨ (m.fineLo ≤ fine ∧ fine ≤ m.fineHi))) &&
    !(state > 0 && other > 0) &&
    (other == 0 || off != .jail || decide (6 ≤ other)) &&
    (other == 0 || off != .odometer || atLeast30Days)
  valid && (match m.join with
  | .optionalBoth => state + other + fine > 0
  | .exclusive => (other > 0) != (fine > 0)
  | .prisonOrFinePlusJail => (state > 0 && fine == 0) || (other > 0 && fine > 0)
  | .confinement => state + other > 0
  | .fine => fine > 0)
def mediaOptions (q : Clause) (state house fine : Nat) :=
  let m := statute q
  decide (state ≤ m.stateMonths ∧ house ≤ m.houseMonths ∧ fine ≤ m.fine ∧ 0 < state + house + fine)
theorem water_alternatives : mix .works 60 0 0 false = true ∧
    mix .irrigation 0 24 500 false = true ∧ mix .works 0 24 0 false = false ∧
    mix .works 0 0 500 false = false := by decide
theorem minima : mix .jail 0 5 0 true = false ∧ mix .jail 0 6 0 true = true ∧
    mix .odometer 0 1 0 false = false ∧ mix .odometer 0 1 0 true = true := by decide
theorem plate_floor : mix .plate 0 0 499 false = false ∧ mix .plate 0 0 500 false = true := by decide
theorem exclusive_penalty : mix .beacon 0 3 100 false = false ∧ mix .beacon 0 3 0 false = true := by decide
theorem wrong_route : mediaOptions .i 60 0 0 = false ∧ mediaOptions .iii 60 0 0 = true ∧
    mediaOptions .iii 0 12 0 = false ∧ mediaOptions .i 0 12 0 = true := by decide

end MA266R

#print axioms MA266R.water_alternatives
#print axioms MA266R.minima
#print axioms MA266R.plate_floor
#print axioms MA266R.exclusive_penalty
#print axioms MA266R.wrong_route
