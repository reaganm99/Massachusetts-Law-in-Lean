import Std
namespace MA.Compound
inductive Force where | require | forbid | allow deriving DecidableEq, Repr
inductive Answer where | out | openFact | breach | met | permitted deriving DecidableEq, Repr
def localAnswer (mode : Force) (done : Option Bool) : Answer :=
 match mode,done with
 | .allow,_ => .permitted
 | _,none => .openFact
 | .require,some true | .forbid,some false => .met
 | _,_ => .breach

def applicable (scope exception : Option Bool) : Option Bool :=
 match scope,exception with
 | some false,_ | _,some true => some false
 | some true,some false => some true
 | _,_ => none

def single (mode : Force) (scope exception performed : Option Bool) : Answer :=
 match applicable scope exception with
 | none => .openFact
 | some false => .out
 | some true => localAnswer mode performed
structure Pair where
 source : Nat
 span : Nat
 left : Force
 right : Force
 deriving Repr

def pair (p : Pair) (scope exception a b : Option Bool) : Answer × Answer :=
 (single p.left scope exception a, single p.right scope exception b)
def breach (r : Answer × Answer) := r.1 == .breach || r.2 == .breach
def complete (r : Answer × Answer) := r.1 != .openFact && r.2 != .openFact

theorem defeats (p : Pair) (s a b : Option Bool) :
 pair p s (some true) a b = (.out,.out) := by cases s <;> first | rfl | rename_i v; cases v <;> rfl
theorem scopeUnknown (p : Pair) (a b : Option Bool) :
 pair p none (some false) a b = (.openFact,.openFact) := rfl
theorem outside (p : Pair) (a b e : Option Bool) :
 pair p (some false) e a b = (.out,.out) := by cases e <;> first | rfl | rename_i v; cases v <;> rfl
theorem missingCannotViolate (m : Force) : localAnswer m none ≠ .breach := by cases m <;> decide
theorem permission (b : Option Bool) : localAnswer .allow b = .permitted := by cases b <;> first | rfl | rename_i v; cases v <;> rfl
theorem leftIndependent (p : Pair) (s e a b b' : Option Bool) :
 (pair p s e a b).1 = (pair p s e a b').1 := rfl
theorem rightIndependent (p : Pair) (s e a a' b : Option Bool) :
 (pair p s e a b).2 = (pair p s e a' b).2 := rfl
theorem duality (b : Bool) : localAnswer .require (some b) = localAnswer .forbid (some !b) := by cases b <;> rfl
theorem partialBreach : breach (.breach,.openFact) ∧ ¬ complete (.breach,.openFact) := by decide
theorem lostPolarity :
 ¬ ∃ g : Bool → Answer × Answer, ∀ a b : Bool,
 g (a && b) = (localAnswer .require (some a),localAnswer .forbid (some b)) := by
 rintro ⟨g,h⟩
 have x : g false = (.met,.met) := h true false
 have y : g false = (.breach,.met) := h false false
 rw [x] at y
 contradiction
theorem permissionNotDuty : localAnswer .allow (some false) ≠ localAnswer .require (some false) := by decide

def parseForce : String → Option Force
 | "D" => some .require
 | "B" => some .forbid
 | "P" => some .allow
 | _ => none
def load (line : String) : Option Pair := do
 let [src,span,a,b] := line.splitOn "," | none
 return ⟨← src.toNat?,← span.toNat?,← parseForce a,← parseForce b⟩
def mark : Answer → String
 | .out => "o"
 | .openFact => "?"
 | .breach => "x"
 | .met => "v"
 | .permitted => "p"
def signatureOf (p : Pair) : String := Id.run do
 let mut result := ""
 let choices := [none,some false,some true]
 for s in choices do
  for e in choices do
   for a in choices do
    for b in choices do
     let r := pair p s e a b
     result := result ++ mark r.1 ++ mark r.2
 return result
def checkRecords (path : String) : IO Unit := do
 let lines ← IO.FS.lines path
 let mut prev := 0
 for line in lines do
  let some p := load line | throw (IO.userError "invalid record")
  unless p.source > 0 && p.span > prev do throw (IO.userError "invalid provenance")
  IO.println s!"{p.source},{p.span},{signatureOf p}"
  prev := p.span



#print axioms MA.Compound.defeats
#print axioms MA.Compound.scopeUnknown
#print axioms MA.Compound.outside
#print axioms MA.Compound.missingCannotViolate
#print axioms MA.Compound.permission
#print axioms MA.Compound.leftIndependent
#print axioms MA.Compound.rightIndependent
#print axioms MA.Compound.duality
#print axioms MA.Compound.partialBreach
#print axioms MA.Compound.lostPolarity
#print axioms MA.Compound.permissionNotDuty
end MA.Compound
