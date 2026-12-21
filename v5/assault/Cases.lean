import Comparison
open MA15
def main (args : List String) : IO Unit := do
  let pairs ← match args with
    | [] => pure [(16,13),(17,13),(18,13),(17,14)]
    | [d,v] => match d.toNat?, v.toNat? with
      | some a,some b => pure [(a,b)]
      | _,_ => throw (IO.userError "Use nonnegative whole years")
    | _ => throw (IO.userError "Expected actor and victim years")
  IO.println "Assume ABDW. All other (c) branches false. No determination of criminal liability."
  for (a,b) in pairs do
    let x := teen a b
    IO.println s!"actor={a} victim={b} template={repr (printedAggravated x)} statute={repr (aggravated x)} basic={repr (matchesBranch x .b)}"
  IO.println "A separate case satisfies three statutory branches simultaneously."
  for k in [Branch.ci,.cii,.ciii] do
    IO.println s!"{repr k} statutory={repr (matchesBranch overlap k)} narrowTable={repr (tableDescription overlap k)}"
