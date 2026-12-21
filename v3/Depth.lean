import Std
/- Massachusetts, local rule semantics. Adapted from the workspace's Suzhou/Core.lean.
   All inputs are per source version, transaction, time, subject and rule. -/
namespace MADepth
inductive Mode where
  | duty | ban | permission | right | exceptionRule | sanction | definition | scope
  | exclusion | inclusion | procedure | status | repeal | purpose | construction
  | commencement | statement | inactive
  deriving Repr, DecidableEq, BEq
inductive Cmp where | ge | gt | le | lt | eq deriving Repr, DecidableEq, BEq
structure Bound where
  phrase : String
  cmp : Cmp
  num : Nat
  den : Nat
  unit : String
  deriving Repr
structure Measure where
  num : Nat
  den : Nat
  unit : String
  deriving Repr
def Bound.check (b : Bound) (m : Measure) : Option Bool :=
  if b.den == 0 || m.den == 0 || m.unit != b.unit then none else
    let a := m.num * b.den
    let c := b.num * m.den
    some (match b.cmp with
      | .ge => decide (c ≤ a)
      | .gt => decide (c < a)
      | .le => decide (a ≤ c)
      | .lt => decide (a < c)
      | .eq => a == c)

inductive Test where
 | yes | no | fact (text : String) | quantity (key : String) (b : Bound)
 | both (a b : Test) | either (a b : Test) | neg (a : Test)
 deriving Repr
structure Facts where
  fact : String → Option Bool := fun _ => none
  measure : String → Option Measure := fun _ => none

def and3 : Option Bool → Option Bool → Option Bool
  | some false, _ | _, some false => some false
  | some true, some true => some true
  | _, _ => none
def or3 : Option Bool → Option Bool → Option Bool
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none
def Test.eval (f : Facts) : Test → Option Bool
  | .yes => some true
  | .no => some false
  | .fact s => f.fact s
  | .quantity key b => (f.measure key).bind b.check
  | .both a b => and3 (a.eval f) (b.eval f)
  | .either a b => or3 (a.eval f) (b.eval f)
  | .neg a => (a.eval f).map Bool.not

inductive Grade where | selected | draft | review | nonoperative | withheld
  deriving Repr, DecidableEq, BEq
structure Rule where
  mode : Mode
  actor : String
  given : Test
  exceptIf : Test
  content : String
  limits : List Bound
  performance : Test
  grade : Grade
  spanId : Nat
  deriving Repr
structure Article where
  source : Nat
  citation : String
  rules : Array Rule
  deriving Repr

-- never infer legality from an absent match, or an outcome from a missing fact
def Rule.trigger (r : Rule) (f : Facts) : Option Bool :=
  and3 (r.given.eval f) ((r.exceptIf.eval f).map Bool.not)
def Rule.denote (r : Rule) (f : Facts)
    (relation : Mode → String → String → List Bound → Prop) : Prop :=
  r.trigger f = some true → relation r.mode r.actor r.content r.limits
def Rule.complied (r : Rule) (f : Facts) : Option Bool :=
  match r.trigger f, r.mode with
  | some true, .duty => r.performance.eval f
  | some true, .ban => (r.performance.eval f).map Bool.not
  | _, _ => none
inductive Answer where
  | outside | unreviewed | unknown | complied | breached | applies (m : Mode)
  deriving Repr, DecidableEq, BEq
def Rule.assess (r : Rule) (f : Facts) (scope : Option Bool) (approved : Bool) : Answer :=
  if r.grade == .withheld || r.grade == .nonoperative || !approved then .unreviewed
  else match and3 scope (r.trigger f) with
  | some false => .outside
  | none => .unknown
  | some true =>
    match r.mode with
    | .ban | .duty => match r.complied f with
      | some true => .complied
      | some false => .breached
      | none => .unknown
    | m => .applies m

theorem defeats (r : Rule) (f : Facts) (h : r.exceptIf.eval f = some true) :
    r.trigger f = some false := by
  simp [Rule.trigger,h]
  cases r.given.eval f with
  | none => rfl
  | some b => cases b <;> rfl
theorem noApproval (r : Rule) (f : Facts) (s : Option Bool) :
    r.assess f s false = .unreviewed := by simp [Rule.assess]
theorem blocked (r : Rule) (f : Facts) (s : Option Bool) (h : r.grade = .withheld) :
    r.assess f s true = .unreviewed := by unfold Rule.assess; rw [h]; rfl
theorem unknownScope (r : Rule) (f : Facts) (a : Bool) :
    r.assess f none a ≠ .breached := by
  unfold Rule.assess
  split
  · decide
  · cases r.trigger f with
    | none => simp [and3]
    | some b => cases b <;> simp [and3]
theorem zeroDen (b : Bound) (m : Measure) (h : m.den = 0) :
    b.check m = none := by simp [Bound.check,h]
theorem differentUnits (b : Bound) (m : Measure) (h : m.unit ≠ b.unit) :
    b.check m = none := by simp [Bound.check,h]
theorem unknownAnd : and3 none (some false) = some false := rfl
theorem unknownOr : or3 none (some true) = some true := rfl
end MADepth
#print axioms MADepth.defeats
#print axioms MADepth.noApproval
#print axioms MADepth.blocked
#print axioms MADepth.unknownScope
#print axioms MADepth.zeroDen
#print axioms MADepth.differentUnits
#print axioms MADepth.unknownAnd
#print axioms MADepth.unknownOr
