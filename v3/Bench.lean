import Depth
open MADepth
namespace Bench

def mentions (key : String) : Test → Bool
  | .fact s | .quantity s _ => key == s
  | .both a b | .either a b => mentions key a || mentions key b
  | .neg a => mentions key a
  | _ => false

-- Synthetic assumptions only. First hold the textual trigger true, then switch off
-- its antecedent, assert the exception, and independently toggle performance.
def scene (r : Rule) (g x done : Bool) : Facts :=
  { fact := fun k => if mentions k r.given then some g else
       if mentions k r.exceptIf then some x else some done
    measure := fun _ => none }

def check (r : Rule) : IO Nat := do
  let err := IO.userError s!"span {r.spanId}"
  unless r.assess {} none false == .unreviewed do throw err
  if r.grade == .nonoperative || r.grade == .withheld then
    unless r.assess {} (some true) true == .unreviewed do throw err
    return 0
  let yes := scene r true false true
  unless r.trigger yes == some true do throw err
  unless r.assess yes (some false) true == .outside do throw err
  match r.given with
  | .yes => pure ()
  | _ => unless r.trigger (scene r false false true) == some false do throw err
  match r.exceptIf with
  | .no => pure ()
  | _ => unless r.trigger (scene r true true true) == some false do throw err
  for b in r.limits do
    let expected := b.cmp == .le || b.cmp == .ge || b.cmp == .eq
    unless b.check ⟨b.num,b.den,b.unit⟩ == some expected do throw err
    unless b.check ⟨b.num,b.den,"?unit"⟩ == none do throw err
  match r.mode with
  | .duty | .ban =>
    let positive := r.mode == .duty
    let no := scene r true false false
    let good := if positive then yes else no
    let bad := if positive then no else yes
    match r.performance with
    | .both _ (.quantity k b) =>
      let early := Facts.mk good.fact (fun name => if name == k then some (Measure.mk b.num b.den b.unit) else none)
      let late := Facts.mk good.fact (fun _ => some (Measure.mk (b.num+1) b.den b.unit))
      unless r.complied early == some true && r.complied late == some false &&
        r.complied good == none do throw err
    | _ =>
      unless r.complied good == some true && r.complied bad == some false do throw err
    return 2
  | _ =>
    unless r.complied yes == none do throw err
    return 1

def checkAll (xs : Array Article) : IO Unit := do
  let mut n := 0
  let mut parsed := 0
  let mut pair := 0
  for a in xs do
    for r in a.rules do
      let t ← check r
      n := n+1
      if t > 0 then parsed := parsed+1
      if t == 2 then pair := pair+1
  IO.println s!"PASS {xs.size} {n} {parsed} {pair}"
end Bench
