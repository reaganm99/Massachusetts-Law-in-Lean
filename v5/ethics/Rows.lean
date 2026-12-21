import Penalties
open MAEth
-- row 1903
example : bribe payment = true := by decide
example : limits .bribe = ⟨120,30,100000⟩ := by decide
-- row 1904
example : gratuity payment = some true := by decide
example : limits .gratuity = ⟨60,30,50000⟩ := by decide
-- row 1905
example : currentA (present .state) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1906
example : formerA (left .state) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1907
example : interest (conflicted .state) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1908
example : contractViolation (ordinary .state) = some true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1909
example : section8 true true true true true = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1910
example : currentA (present .county) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1911
example : formerA (left .county) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1912
example : interest (conflicted .county) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1913
example : contractViolation (ordinary .county) = some true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1914
example : currentA (present .municipal) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1915
example : formerA (left .municipal) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1916
example : interest (conflicted .municipal) = true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1917
example : contractViolation (ordinary .municipal) = some true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1918
example : crime26 perk = some true := by decide
example : limits .conflict = ⟨60,30,10000⟩ := by decide
-- row 1919
example : confidentiality7 leak = some true := by decide
example : limits .secrecy = ⟨0,12,1000⟩ := by decide
-- row 1920
example : falseTestimony7 true true true true true = true := by decide
example : limits .sworn = ⟨60,30,10000⟩ := by decide
-- row 1921
example : financialFalse7 true true true = true := by decide
example : limits .sworn = ⟨60,30,10000⟩ := by decide
