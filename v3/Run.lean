import Applications
import Criminal
open MADepth MADepth.Applied MADepth.Criminal
def main (args : List String) : IO Unit := do
  let vals ← if args.isEmpty then pure [some 24999,some 25000,none] else
    args.mapM fun a => if a == "?" then pure none else
      match a.toNat? with
      | some n => pure (some n)
      | none => throw (IO.userError "Pass retail cents or ? for unknown.")
  IO.println "Fixed §30A and §30(1) facts. Last result only tests the §30A exclusion."
  for retail in vals do
    let (a,b,x,r) := analyze witness retail
    IO.println s!"retailCents={repr retail} shop={repr a} base30={repr b} excludes30={repr x} residual30={repr r}"
  IO.println "§2-207 merchant case. limit / material / objection / autoTerm / wrongJoin"
  let mut diff := 0
  for l in [false,true] do
    for m in [false,true] do
      for o in [false,true] do
        let e := { Forms.ordinary with limitsAcceptance := l, material := m, priorObjection := o }
        let a := Forms.autoTerm e
        let b := Forms.wrongJoin e
        if a != b then diff := diff + 1
        IO.println s!"{l} {m} {o} {a} {b}"
  unless diff == 6 do throw (IO.userError "Unexpected truth table")
  IO.println s!"§52D foreseeable, lead 6/7 days: {repr (Leave.notice (some true) (some 6) none)} / {repr (Leave.notice (some true) (some 7) none)}"
  for d in [none,some true,some false] do
    IO.println s!"§9-524 covered delay, diligence={repr d} assessment={repr (Office.filing.assess (Office.late d) (some true) true)}"
