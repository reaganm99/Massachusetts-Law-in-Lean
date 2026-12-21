import Std

/- February 2026 Master Crime List. Select a guideline level *after* confirming
   the cited offense, version and branch. This is not a conviction or sentence.
   Monetary input = established property loss in cents for this same event. -/
namespace MA5.Stair

inductive Attribute where
  | money | injury | firearmDisplay | dwelling | voluntary
  deriving BEq, DecidableEq, Repr

inductive Injury where
  | noneOrMinor | moderate | significant | permanent
  deriving Repr, DecidableEq

inductive Upper where
  | inclusive | exclusive
  deriving Repr, DecidableEq

inductive Last where
  | atLeast | strictlyOver
  deriving Repr, DecidableEq

inductive Scale where
  | money (last : Last) (lo mid hi : Nat)
  | injury (minor moderate significant permanent : Nat)
  | binary (what : Attribute) (no yes : Nat)
  deriving Repr, DecidableEq

inductive Fact where
  | cents (n : Nat)
  | injury (i : Injury)
  | yesNo (what : Attribute) (yes : Bool)
  deriving Repr, DecidableEq

inductive Result where
  | excluded | unknown | gap | unique (level : Nat) | overlap (a b : Nat)
  deriving Repr, DecidableEq, BEq

def inMiddle (policy : Upper) (n : Nat) : Bool :=
  decide (1000000 ≤ n) && (match policy with
    | .inclusive => decide (n ≤ 5000000)
    | .exclusive => decide (n < 5000000))

def inLast (wording : Last) (n : Nat) : Bool :=
  match wording with
    | .atLeast => decide (5000000 ≤ n)
    | .strictlyOver => decide (5000000 < n)

def valueLevel (p : Upper) (last : Last) (lo mid hi n : Nat) : Result :=
  if n < 1000000 then .unique lo else
  match inMiddle p n, inLast last n with
    | true,true => .overlap mid hi
    | true,false => .unique mid
    | false,true => .unique hi
    | false,false => .gap

def raw (p : Upper) : Scale → Fact → Result
  | .money last l m h, .cents n => valueLevel p last l m h n
  | .injury a b c d, .injury i => .unique (match i with
     | .noneOrMinor => a
     | .moderate => b
     | .significant => c
     | .permanent => d)
  | .binary what a b, .yesNo k y =>
    if k == what then .unique (if y then b else a) else .unknown
  | _,_ => .unknown

def apply (p : Upper) (s : Scale) (offenseEstablished : Option Bool) (input : Option Fact) :=
  match offenseEstablished, input with
  | some false,_ => Result.excluded
  | some true,some f => raw p s f
  | _,_ => .unknown

-- No default endpoint convention. Report uncertainty if the readings diverge.
def robust (s : Scale) (basis : Option Bool) (x : Option Fact) :=
  let a := apply .inclusive s basis x
  let b := apply .exclusive s basis x
  if a == b then a else .unknown

theorem divergence (n a b c : Nat) (k : Last) :
    valueLevel .inclusive k a b c n ≠ valueLevel .exclusive k a b c n ↔ n = 5000000 := by
  by_cases v : n < 1000000
  · simp only [valueLevel, if_pos v]; simp; omega
  by_cases h : n < 5000000
  · have h' : n ≤ 5000000 := by omega
    simp [valueLevel, inMiddle, v, h, h', Nat.ne_of_lt h]
  by_cases t : n = 5000000
  · subst n; cases k <;> simp [valueLevel, inMiddle, inLast]
  · have k' : ¬ n ≤ 5000000 := by omega
    simp [valueLevel, inMiddle, v, h, t, k']

theorem overlapOnly (a b c n : Nat) :
    valueLevel .inclusive .atLeast a b c n = .overlap b c ↔ n = 5000000 := by
  by_cases h : n < 1000000
  · simp [valueLevel,h]; omega
  have l : 1000000 ≤ n := by omega
  by_cases t : n = 5000000
  · subst n; simp [valueLevel, inMiddle, inLast]
  by_cases q : n < 5000000
  · have r : n ≤ 5000000 := by omega
    simp [valueLevel, inMiddle, inLast, h, t, l, r, Nat.not_le.mpr q]
  have r : 5000000 ≤ n := by omega
  have w : ¬ n ≤ 5000000 := by omega
  simp [valueLevel, inMiddle, inLast, h, t, l, r, w]

theorem gapOnly (a b c n : Nat) :
    valueLevel .exclusive .strictlyOver a b c n = .gap ↔ n = 5000000 := by
  by_cases h : n < 1000000
  · simp [valueLevel,h]; omega
  have l : 1000000 ≤ n := by omega
  by_cases t : n = 5000000
  · subst n; simp [valueLevel, inMiddle, inLast]
  by_cases q : n < 5000000
  · have r : ¬ 5000000 < n := by omega
    simp [valueLevel, inMiddle, inLast, h, t, l, r, q]
  have r : 5000000 < n := by omega
  simp [valueLevel, inMiddle, inLast, h, t, l, r, q]

theorem noSingleUniformConvention (u : Upper) :
    valueLevel u .atLeast 3 4 5 5000000 = .overlap 4 5 ∨
    valueLevel u .strictlyOver 3 4 5 5000000 = .gap := by cases u <;> decide
theorem conservativeBoundary (k : Last) :
    robust (.money k 3 4 5) (some true) (some (.cents 5000000)) = .unknown := by
  cases k <;> decide
theorem otherEndpoint :
    robust (.money .atLeast 3 4 5) (some true) (some (.cents 1000000)) = .unique 4 := by decide
theorem branchAbsent (u : Upper) (s : Scale) (f : Option Fact) :
    apply u s (some false) f = .excluded := by rfl
theorem missingFact (s : Scale) : robust s (some true) none = .unknown := by rfl
theorem wrongFactor : robust (.binary .dwelling 3 4) (some true)
    (some (.yesNo .firearmDisplay true)) = .unknown := by decide
theorem missingOffense (p : Upper) (s : Scale) (f : Option Fact) :
    apply p s none f = .unknown := by rfl
theorem noInjuryInterpolation :
    robust (.injury 3 4 6 7) (some true) (some (.injury .significant)) = .unique 6 := by decide
end MA5.Stair
#print axioms MA5.Stair.divergence
#print axioms MA5.Stair.overlapOnly
#print axioms MA5.Stair.gapOnly
#print axioms MA5.Stair.noSingleUniformConvention
#print axioms MA5.Stair.conservativeBoundary
#print axioms MA5.Stair.otherEndpoint
#print axioms MA5.Stair.branchAbsent
#print axioms MA5.Stair.missingFact
#print axioms MA5.Stair.wrongFactor
#print axioms MA5.Stair.missingOffense
#print axioms MA5.Stair.noInjuryInterpolation
