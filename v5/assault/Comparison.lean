import Care
namespace MA15
-- Published wording in the complaint template 265/15A/D(4), PDF page 8.
-- Same threshold in St.2002 c.35 §2. St.2014 c.284 §78 changed it to 18.
def printedChild (x : Incident) :=
  x.conduct.abdw ⋏ atLeast 17 x.actorYears ⋏ under 14 x.victimYears
def printedAggravated (x : Incident) :=
  x.conduct.abdw ⋏ (x.sbi ⋎ x.pregnancy ⋎ anyOrder x.orders ⋎
    (atLeast 17 x.actorYears ⋏ under 14 x.victimYears))
def teen (d v : Nat) : Incident :=
  { adult with actorYears := some d, victimYears := some v }
theorem ageDisagreement (d v : Nat) :
    (printedChild (teen d v) = some true ∧ matchesBranch (teen d v) .civ = some false)
     ↔ d = 17 ∧ v < 14 := by
  change (both (some true) (both (some (decide (17 ≤ d))) (some (decide (v < 14)))) = some true ∧
    both (some true) (both (some (decide (18 ≤ d))) (some (decide (v < 14)))) = some false) ↔ _
  by_cases a : 17 ≤ d <;> by_cases b : 18 ≤ d <;> by_cases c : v < 14 <;>
    simp [a,b,c,both] <;> omega
-- Exact characterization for the full aggravated test with all other inputs
-- resolved. The unaltered routes can mask the threshold difference.
def resolved (ab other : Bool) (d v limit : Nat) :=
  ab && (other || (decide (limit ≤ d) && decide (v < 14)))
theorem fullDifference (ab other : Bool) (d v : Nat) :
    resolved ab other d v 17 ≠ resolved ab other d v 18 ↔
     ab = true ∧ other = false ∧ d = 17 ∧ v < 14 := by
  cases ab <;> cases other <;> simp [resolved]
  by_cases a : 17 ≤ d <;> by_cases b : 18 ≤ d <;> by_cases c : v < 14 <;>
    simp [a,b,c] <;> omega
theorem concreteMismatch :
    printedAggravated (teen 17 13) = some true ∧
    aggravated (teen 17 13) = some false ∧
    matchesBranch (teen 17 13) .b = some true := by decide
theorem masked :
    let y := { teen 17 13 with causedBodilyInjury := some true,
                               harm := { substantialRiskOfDeath := some true } }
    printedAggravated y = some true ∧ aggravated y = some true ∧
    matchesBranch y .civ = some false := by decide
theorem noGuessingAge :
    printedChild { teen 17 13 with actorYears := none } = none ∧
    matchesBranch { teen 17 13 with actorYears := none } .civ = none := by decide

-- Only the Master Crime List row predicates, not eligibility requirements.
inductive Scale where | noMinor | moderate | significant | permanent deriving DecidableEq, Repr
def level (k : Branch) (s : Scale) : Nat :=
  match k with
  | .a | .b => match s with
    | .noMinor => 3 | .moderate => 4 | .significant => 6 | .permanent => 7
  | .aRepeat => match s with
    | .noMinor => 4 | .moderate => 5 | .significant => 7 | .permanent => 8
  | .ci => 6
  | _ => 5
def tableDescription (x : Incident) (k : Branch) : Tri :=
  match k with
  | .cii | .ciii | .civ => matchesBranch x k ⋏ neg x.sbi
  | _ => penaltyGate x k
theorem noNegativeElement :
    matchesBranch overlap .cii = some true ∧ tableDescription overlap .cii = some false ∧
    matchesBranch overlap .ciii = some true ∧ tableDescription overlap .ciii = some false := by decide
theorem noNegativeElementChild :
    let x := { overlap with actorYears := some 18, victimYears := some 13 }
    matchesBranch x .civ = some true ∧ tableDescription x .civ = some false := by decide
theorem sameGridDifferentSanction (s : Scale) :
    level .a s = level .b s ∧ sanctions .a ≠ sanctions .b := by cases s <;> decide
theorem repeatLevel (s : Scale) :
    level .aRepeat s = level .a s + 1 := by cases s <;> decide
-- Supplemental limits as presented by the complaint manual. They are
-- not inferred from the bare floor in the second paragraph of (a).
def repeatGuide (v : Venue) (months : Nat) :=
  match v with
  | .state => decide (24 ≤ months ∧ months ≤ 120)
  | .jail => decide (24 ≤ months ∧ months ≤ 30)
  | .correction => false
theorem repeatEdges :
    repeatGuide .state 24 = true ∧ repeatGuide .state 120 = true ∧
    repeatGuide .state 121 = false ∧ repeatGuide .jail 23 = false ∧
    repeatGuide .jail 30 = true ∧ repeatGuide .jail 31 = false := by decide
-- Bridge the resolved Boolean theorem to the executable three-valued model.
def otherBranches (x : Incident) := x.sbi ⋎ x.pregnancy ⋎ anyOrder x.orders
theorem exactExecutableDifference (x : Incident) (d v : Nat) (ab other : Bool)
    (hd : x.actorYears = some d) (hv : x.victimYears = some v)
    (hb : x.conduct.abdw = some ab) (ho : otherBranches x = some other) :
    printedAggravated x ≠ aggravated x ↔
      ab = true ∧ other = false ∧ d = 17 ∧ v < 14 := by
  have assoc (a b c : Tri) : ((a ⋎ b) ⋎ c) = (a ⋎ (b ⋎ c)) := by
    have c3 (t : Tri) : t = none ∨ t = some true ∨ t = some false := by
      cases t with
      | none => exact .inl rfl
      | some z => cases z <;> decide
    rcases c3 a with rfl|rfl|rfl <;> rcases c3 b with rfl|rfl|rfl <;>
      rcases c3 c with rfl|rfl|rfl <;> decide
  have scalarAnd (p q : Bool) : both (some p) (some q) = some (p && q) := by
    cases p <;> cases q <;> rfl
  have scalarOr (p q : Bool) : either (some p) (some q) = some (p || q) := by
    cases p <;> cases q <;> rfl
  unfold printedAggravated aggravated Incident.child
  unfold otherBranches at ho
  simp only [← assoc] at ho ⊢
  rw [ho, hd, hv, hb]
  simp only [atLeast, under, Option.map, scalarAnd, scalarOr, ne_eq, Option.some.injEq]
  exact fullDifference ab other d v
end MA15
#print axioms MA15.ageDisagreement
#print axioms MA15.fullDifference
#print axioms MA15.concreteMismatch
#print axioms MA15.masked
#print axioms MA15.noGuessingAge
#print axioms MA15.noNegativeElement
#print axioms MA15.noNegativeElementChild
#print axioms MA15.sameGridDifferentSanction
#print axioms MA15.repeatLevel
#print axioms MA15.repeatEdges
#print axioms MA15.exactExecutableDifference
