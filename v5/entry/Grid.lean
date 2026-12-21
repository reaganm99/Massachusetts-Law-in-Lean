import Entry
namespace MAEntry
-- Checklist of affirmative elements in the four specified March 2023
-- District Court instructions. The statutory route and the checklist
-- serve different purposes. No routing or sentencing based on this alone.
def Event.proof102 (x : Event) :=
  x.place.general ⋏ x.brokeIn ⋏ x.felonyIntentAtRelevantTime ⋏ x.lawfulOccupantPutInFear
def Event.proof108 (x : Event) :=
  x.place.general ⋏ x.felonyEntry ⋏ x.night ⋏ x.lawfulOccupantPutInFear
def Event.proof110 (x : Event) := x.place.dwelling ⋏ x.felonyEntry ⋏ x.night
theorem proofForNightEntry :
    let z := { day with place := home, breaking := none, night := some true }
    z.night18 = none ∧ z.proof110 = some true ∧ z.proof108 = none := by decide
theorem noFalseInference :
    let z := { day with night := none, lawfulOccupantPutInFear := some true }
    z.proof102 = some true ∧ z.proof104 = some true ∧ z.route17 = none := by decide

-- The dollar figure enters only the grid lookup. Compare two possible
-- readings of "to $50,000" without changing the high-band wording.
inductive Upper where | openEnd | closedEnd deriving DecidableEq, Repr
inductive Band where | low | middle | high deriving DecidableEq, Repr
def membership (u : Upper) (cents : Nat) : Band → Bool
 | .low => decide (cents < 1000000)
 | .middle => decide (1000000 ≤ cents) &&
    (if u = .openEnd then decide (cents < 5000000) else decide (cents ≤ 5000000))
 | .high => decide (5000000 ≤ cents)
def moneyLevels (s : Section) (u : Upper) (amount : Option Nat) : Option (List Nat) := do
  guard (s = .s20 ∨ s = .s20B)
  let cents ← amount
  let bs := [Band.low,.middle,.high].filter (membership u cents)
  return bs.map fun b => match b with
    | .low => if s = .s20 then 2 else 3
    | .middle => 4
    | .high => 5
def housing (dwelling armed : Bool) : Nat :=
  3 + (if dwelling then 1 else 0) + (if armed then 1 else 0)
inductive Route where
 | general16 | misdemeanor | fear17 | day18 | night18 | false18A
 | rail19 | steals20 | freight20A | steals20B
 deriving DecidableEq, Repr
def Route.section : Route → Section
 | .general16 => .s16 | .misdemeanor => .s16A | .fear17 => .s17
 | .day18 | .night18 => .s18 | .false18A => .s18A | .rail19 => .s19
 | .steals20 => .s20 | .freight20A => .s20A | .steals20B => .s20B
def Route.gate (r : Route) (x : Event) :=
  match r with
  | .day18 => x.day18
  | .night18 => x.night18
  | _ => applies x r.section
-- Kept separate because the catalog factor might require a finding of its own.
def Route.levels (r : Route) (x : Event) (catalogDwelling : Tri) (cents : Option Nat)
    (u : Upper) : Option (List Nat) :=
  match r.gate x with
  | none => none
  | some false => some []
  | some true => match r with
    | .general16 => catalogDwelling.map fun d => [housing d false]
    | .misdemeanor => some [2]
    | .fear17 | .day18 => do
        let d ← catalogDwelling
        let a ← x.weapon.applies
        return [housing d a]
    | .night18 => x.weapon.applies.map fun a => [housing true a]
    | .false18A => some [4]
    | .rail19 | .freight20A => some [3]
    | .steals20 | .steals20B => moneyLevels r.section u cents

theorem closedOverlap (v : Nat) :
    (membership .closedEnd v .middle = true ∧ membership .closedEnd v .high = true)
    ↔ v = 5000000 := by simp [membership]; omega
theorem openNoOverlap (v : Nat) :
    ¬ (membership .openEnd v .middle = true ∧ membership .openEnd v .high = true) := by
  simp [membership]
theorem openCovered (v : Nat) :
    membership .openEnd v .low = true ∨ membership .openEnd v .middle = true ∨
    membership .openEnd v .high = true := by simp [membership]; omega
theorem highEdge :
    moneyLevels .s20 .closedEnd (some 5000000) = some [4,5] ∧
    moneyLevels .s20 .openEnd (some 5000000) = some [5] ∧
    moneyLevels .s20B .openEnd (some 4999999) = some [4] := by decide
theorem lowEdge :
    moneyLevels .s20 .openEnd (some 999999) = some [2] ∧
    moneyLevels .s20B .openEnd (some 999999) = some [3] ∧
    moneyLevels .s20 .openEnd (some 1000000) = some [4] ∧
    moneyLevels .s20B .openEnd (some 1000000) = some [4] := by decide
theorem amountNotNeeded :
    let x := { day with theft := clearTheft }
    sanctions x .s20 = some (regular .s20) ∧ Route.steals20.levels x none none .openEnd = none := by decide
theorem noInferredGrade :
    let x := { day with night := some true }
    applies x .s16 = some true ∧ Route.general16.levels x none none .openEnd = none := by decide
theorem twoAxes :
    housing true false = housing false true ∧ regular .s18 ≠ armedPenalty := by decide
theorem rowAndPenalty :
    let truck := { day with place := { blankPlace with truck := some true }, theft := clearTheft }
    applies truck .s20 = some false ∧ applies truck .s20B = some true ∧
    Route.steals20B.levels truck none (some 100) .openEnd = some [3] ∧
    regular .s20B = regular .s20 := by decide
end MAEntry
#print axioms MAEntry.proofForNightEntry
#print axioms MAEntry.noFalseInference
#print axioms MAEntry.closedOverlap
#print axioms MAEntry.openNoOverlap
#print axioms MAEntry.openCovered
#print axioms MAEntry.highEdge
#print axioms MAEntry.lowEdge
#print axioms MAEntry.amountNotNeeded
#print axioms MAEntry.noInferredGrade
#print axioms MAEntry.twoAxes
#print axioms MAEntry.rowAndPenalty
