import Incidents
import Relief
import Forfeiture
open MA265T
-- row 1501
example : vending snacks = true := by decide
example : punish48 (some 30) (some 1000) = true := by decide
-- row 1502
example : candidates .sexual (sec50 promise) (some 18) false (some []) = some [.ordinary] := by decide
example : expresslyListed .ordinary (.years 20) (some 25000) = true := by decide
-- row 1503
example : candidates .sexual (sec50 promise) (some 17) false (some []) = some [.minor] := by decide
example : expresslyListed .minor .life none = true := by decide
-- row 1504
example : candidates .labor ((some (sec51 labor))) (some 18) false (some []) = some [.ordinary] := by decide
example : expresslyListed .ordinary (.years 5) (some 25000) = true := by decide
-- row 1505
example : candidates .labor ((some (sec51 labor))) (some 17) false (some []) = some [.minor] := by decide
example : expresslyListed .minor .life none = true := by decide
-- row 1506
example : candidates .sexual (sec50 promise) (some 18) false (some [juvenile]) = some [.ordinary,.subsequent] := by decide
example : expresslyListed .subsequent (.years 10) none = true := by decide
-- row 1507
example : candidates .organ ((some (sec53 sale))) (some 18) false (some []) = some [.organAdult] := by decide
example : expresslyListed .organAdult (.years 15) (some 50000) = true := by decide
-- row 1508
example : candidates .organ ((some (sec53 sale))) (some 17) false (some []) = some [.organMinor] := by decide
example : expresslyListed .organMinor (.years 5) none = true := by decide
