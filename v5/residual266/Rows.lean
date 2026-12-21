import Sanctions
open MA266R
-- row 1795
example : prison129 prison = true := by decide
example : (menu .prison).stateMonths = 36 ∧ (menu .prison).otherMonths = 0 := by decide
-- row 1796
example : jail130 jail = true := by decide
example : (menu .jail).stateMonths = 0 ∧ (menu .jail).otherMonths = 30 := by decide
-- row 1797
example : pigeon132 true true true false 99 = some true := by decide
example : (menu .pigeons).stateMonths = 0 ∧ (menu .pigeons).otherMonths = 1 := by decide
-- row 1798
example : penalties133 hut = true := by decide
example : (menu .society).stateMonths = 0 ∧ (menu .society).otherMonths = 6 := by decide
-- row 1799
example : damage135 true true true true = true := by decide
example : (menu .beacon).stateMonths = 0 ∧ (menu .beacon).otherMonths = 3 := by decide
-- row 1800
example : mill137 mill = true := by decide
example : (menu .mill).stateMonths = 0 ∧ (menu .mill).otherMonths = 6 := by decide
-- row 1801
example : works138 works = true := by decide
example : (menu .works).stateMonths = 60 ∧ (menu .works).otherMonths = 24 := by decide
-- row 1802
example : irrigation works = true := by decide
example : (menu .irrigation).stateMonths = 60 ∧ (menu .irrigation).otherMonths = 24 := by decide
-- row 1803
example : alter139 vin = true := by decide
example : (menu .alter).stateMonths = 36 ∧ (menu .alter).otherMonths = 0 := by decide
-- row 1804
example : sell139 vin = true := by decide
example : (menu .sale).stateMonths = 36 ∧ (menu .sale).otherMonths = 0 := by decide
-- row 1805
example : buy139 vin = true := by decide
example : (menu .possess).stateMonths = 0 ∧ (menu .possess).otherMonths = 24 := by decide
-- row 1806
example : plate139 true false true = true := by decide
example : (menu .plate).stateMonths = 0 ∧ (menu .plate).otherMonths = 30 := by decide
-- row 1807
example : machine139A true true false false false = true := by decide
example : (menu .machine).stateMonths = 0 ∧ (menu .machine).otherMonths = 12 := by decide
-- row 1808
example : machineSale true true true = true := by decide
example : (menu .machineDeal).stateMonths = 0 ∧ (menu .machineDeal).otherMonths = 12 := by decide
-- row 1809
example : key140 true true true = true := by decide
example : (menu .master).stateMonths = 0 ∧ (menu .master).otherMonths = 12 := by decide
-- row 1810
example : criminal141A gauge = true := by decide
example : (menu .odometer).stateMonths = 0 ∧ (menu .odometer).otherMonths = 24 := by decide
-- row 1811
example : buyer142A sale = true := by decide
example : (menu .precious).stateMonths = 0 ∧ (menu .precious).otherMonths = 12 := by decide
-- row 1812
example : printed .i = .iii ∧ (statute .i == statute .iii) = false := by decide
example : quantity (a exampleA) 99 0 = [.i] := by decide
example : (statute .i).houseMonths = 12 ∧ (statute .i).stateMonths = 0 := by decide
-- row 1813
example : printed .ii = .ii ∧ (statute .ii == statute .ii) = true := by decide
example : quantity (a exampleA) 100 0 = [.ii] := by decide
example : (statute .ii).houseMonths = 24 ∧ (statute .ii).stateMonths = 0 := by decide
-- row 1814
example : printed .iii = .i ∧ (statute .iii == statute .i) = false := by decide
example : quantity (a exampleA) 1000 0 = [.iii] := by decide
example : (statute .iii).houseMonths = 0 ∧ (statute .iii).stateMonths = 60 := by decide
-- row 1815
example : printed .i = .iii ∧ (statute .i == statute .iii) = false := by decide
example : quantity (b exampleB) 99 0 = [.i] := by decide
example : (statute .i).houseMonths = 12 ∧ (statute .i).stateMonths = 0 := by decide
-- row 1816
example : printed .ii = .ii ∧ (statute .ii == statute .ii) = true := by decide
example : quantity (b exampleB) 100 0 = [.ii] := by decide
example : (statute .ii).houseMonths = 24 ∧ (statute .ii).stateMonths = 0 := by decide
-- row 1817
example : printed .iii = .i ∧ (statute .iii == statute .i) = false := by decide
example : quantity (b exampleB) 1000 0 = [.iii] := by decide
example : (statute .iii).houseMonths = 0 ∧ (statute .iii).stateMonths = 60 := by decide
-- row 1818
example : printed .i = .iii ∧ (statute .i == statute .iii) = false := by decide
example : quantity (c exampleC) 99 0 = [.i] := by decide
example : (statute .i).houseMonths = 12 ∧ (statute .i).stateMonths = 0 := by decide
-- row 1819
example : printed .ii = .ii ∧ (statute .ii == statute .ii) = true := by decide
example : quantity (c exampleC) 100 0 = [.ii] := by decide
example : (statute .ii).houseMonths = 24 ∧ (statute .ii).stateMonths = 0 := by decide
-- row 1820
example : printed .iii = .i ∧ (statute .iii == statute .i) = false := by decide
example : quantity (c exampleC) 1000 0 = [.iii] := by decide
example : (statute .iii).houseMonths = 0 ∧ (statute .iii).stateMonths = 60 := by decide
-- row 1821
example : sanctionsF screening (some false) = some (some (statute .ii)) := by decide
example : (statute .ii).houseMonths = 24 ∧ (statute .ii).stateMonths = 0 := by decide
-- row 1822
example : sanctionsF screening (some true) = some (some (statute .iii)) := by decide
example : (statute .iii).houseMonths = 0 ∧ (statute .iii).stateMonths = 60 := by decide
-- row 1823
example : markExposure marked [⟨100,1000,none⟩] 0 0 false false = [.i] := by decide
example : prison147 .i = (30,0) := by decide
-- row 1824
example : markExposure marked [⟨100,1000,none⟩] 0 1 false false = [.ii] := by decide
example : prison147 .ii = (0,60) := by decide
-- row 1825
example : markExposure marked [⟨101,1000,none⟩] 0 0 false false = [.ii] := by decide
example : prison147 .ii = (0,60) := by decide
-- row 1826
example : markExposure marked [⟨100,1000,none⟩] 0 2 false false = [.iii] := by decide
example : prison147 .iii = (0,120) := by decide
-- row 1827
example : markExposure marked [⟨1000,1000,none⟩] 0 0 false false = [.iii] := by decide
example : prison147 .iii = (0,120) := by decide
