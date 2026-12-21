import Compound
namespace MA.Compound
theorem sample : parseForce "D" = some .require ∧ parseForce "B" = some .forbid := by decide
end MA.Compound

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected a single input path")
 MA.Compound.checkRecords path
namespace MA.Compound


#print axioms MA.Compound.sample
end MA.Compound
