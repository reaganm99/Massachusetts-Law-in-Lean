import Criminal
namespace MADepth.Criminal
-- Partial constraints in cents or whole months. A lower-only or upper-only
-- constraint says nothing about omitted limits, alternatives or mandatory time.
inductive Kind where | fineCents | stateMonths | jailMonths | correctionMonths
  deriving Repr, DecidableEq
structure Limit where
  source : Nat
  offset : Nat
  phrase : String
  kind : Kind
  floor : Option Nat
  ceiling : Option Nat
  deriving Repr
def Limit.withinText (b : Limit) (amount : Nat) :=
  (b.floor.all fun l => decide (l ≤ amount)) && (b.ceiling.all fun u => decide (amount ≤ u))
def Limit.test (b : Limit) (confirmedBranch : Option Bool) (k : Kind) (amount : Option Nat) :=
  if confirmedBranch == some true && k == b.kind then amount.map b.withinText else none
-- Positive evidence only, conditional on the option being statutorily available for this crime.
def Limit.inferClass (b : Limit) (confirmed : Option Bool) :=
  if confirmed == some true && b.kind == .stateMonths then classify none (some true) else none
theorem noImputedClass (b : Limit) (h : b.kind ≠ .stateMonths) :
    b.inferClass (some true) = none := by simp [Limit.inferClass,h]
theorem noConfirmedBranch (b : Limit) (k : Kind) (n : Nat) : b.test none k (some n) = none := by rfl
theorem aboveCeiling (b : Limit) (u n : Nat) (h : b.ceiling = some u) (hn : u < n) :
    b.test (some true) b.kind (some n) = some false := by
  simp [Limit.test,Limit.withinText,h,Nat.not_le.mpr hn]
theorem belowFloor (b : Limit) (l n : Nat) (h : b.floor = some l) (hn : n < l) :
    b.test (some true) b.kind (some n) = some false := by
  simp [Limit.test,Limit.withinText,h,Nat.not_le.mpr hn]
def checkLimits (xs : Array Limit) : IO Unit := do
  let mut state := 0
  for b in xs do
    let err := IO.userError s!"source={b.source}, offset={b.offset}"
    let ok := b.test (some true) b.kind
    unless ok none == none && b.inferClass none == none do throw err
    let other := if b.kind == .fineCents then Kind.jailMonths else Kind.fineCents
    unless b.test (some true) other (some 1) == none do throw err
    if let some l := b.floor then
      unless l > 0 && ok (some l) == some true && ok (some (l-1)) == some false do throw err
    if let some u := b.ceiling then
      unless ok (some u) == some true && ok (some (u+1)) == some false do throw err
    if b.kind == .stateMonths then
      unless b.inferClass (some true) == some .felony do throw err
      state := state+1
    else unless b.inferClass (some true) == none do throw err
  IO.println s!"PASS {xs.size} constraints, {state} state-prison phrases"
end MADepth.Criminal
#print axioms MADepth.Criminal.noImputedClass
#print axioms MADepth.Criminal.noConfirmedBranch
#print axioms MADepth.Criminal.aboveCeiling
#print axioms MADepth.Criminal.belowFloor
