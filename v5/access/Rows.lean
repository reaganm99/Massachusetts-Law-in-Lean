import Menus
open MA266A
-- row 1770
example : classify (some (medical120E medical)) (some false) .medicalE = some (some (menu .medicalE false)) := by decide
example : (menu .medicalE false).localMax = 6 ∧ (menu .medicalE false).stateLo = 0 ∧ (menu .medicalE false).stateHi = 0 := by decide
-- row 1771
example : classify (some (medical120E medical)) (some true) .medicalE = some (some (menu .medicalE true)) := by decide
example : (menu .medicalE true).localMax = 30 ∧ (menu .medicalE true).stateLo = 0 ∧ (menu .medicalE true).stateHi = 0 := by decide
-- row 1772
example : classify (breachC proper 1 near) (some false) .withdrawalC = some (some (menu .withdrawalC false)) := by decide
example : (menu .withdrawalC false).localMax = 3 ∧ (menu .withdrawalC false).stateLo = 0 ∧ (menu .withdrawalC false).stateHi = 0 := by decide
-- row 1773
example : classify (breachC proper 1 near) (some true) .withdrawalC = some (some (menu .withdrawalC true)) := by decide
example : (menu .withdrawalC true).localMax = 30 ∧ (menu .withdrawalC true).stateLo = 0 ∧ (menu .withdrawalC true).stateHi = 0 := by decide
-- row 1774
example : classify (some (d attempt)) (some false) .violenceD = some (some (menu .violenceD false)) := by decide
example : (menu .violenceD false).localMax = 12 ∧ (menu .violenceD false).stateLo = 0 ∧ (menu .violenceD false).stateHi = 0 := by decide
-- row 1775
example : classify (some (d attempt)) (some true) .violenceD = some (some (menu .violenceD true)) := by decide
example : (menu .violenceD true).localMax = 30 ∧ (menu .violenceD true).stateLo = 0 ∧ (menu .violenceD true).stateHi = 60 := by decide
-- row 1776
example : classify (some (e difficulty)) (some false) .intentE = some (some (menu .intentE false)) := by decide
example : (menu .intentE false).localMax = 6 ∧ (menu .intentE false).stateLo = 0 ∧ (menu .intentE false).stateHi = 0 := by decide
-- row 1777
example : classify (some (e difficulty)) (some true) .intentE = some (some (menu .intentE true)) := by decide
example : (menu .intentE true).localMax = 30 ∧ (menu .intentE true).stateLo = 0 ∧ (menu .intentE true).stateHi = 60 := by decide
-- row 1778
example : classify (some (f attempt)) (some false) .knowingF = some (some (menu .knowingF false)) := by decide
example : (menu .knowingF false).localMax = 3 ∧ (menu .knowingF false).stateLo = 0 ∧ (menu .knowingF false).stateHi = 0 := by decide
-- row 1779
example : classify (some (f attempt)) (some true) .knowingF = some (some (menu .knowingF true)) := by decide
example : (menu .knowingF true).localMax = 30 ∧ (menu .knowingF true).stateLo = 0 ∧ (menu .knowingF true).stateHi = 0 := by decide
-- row 1780
example : classify (some (g parking)) (some false) .recklessG = some (some (menu .recklessG false)) := by decide
example : (menu .recklessG false).localMax = 3 ∧ (menu .recklessG false).stateLo = 0 ∧ (menu .recklessG false).stateHi = 0 := by decide
-- row 1781
example : classify (some (g parking)) (some true) .recklessG = some (some (menu .recklessG true)) := by decide
example : (menu .recklessG true).localMax = 30 ∧ (menu .recklessG true).stateLo = 0 ∧ (menu .recklessG true).stateHi = 0 := by decide
-- row 1782
example : classify (some (computer system)) (some false) .systemF = some (some (menu .systemF false)) := by decide
example : (menu .systemF false).localMax = 30 ∧ (menu .systemF false).stateLo = 0 ∧ (menu .systemF false).stateHi = 0 := by decide
-- row 1783
example : classify (some (armedEntry parcel)) (some false) .armed121 = some (some (menu .armed121 false)) := by decide
example : (menu .armed121 false).localMax = 2 ∧ (menu .armed121 false).stateLo = 0 ∧ (menu .armed121 false).stateHi = 0 := by decide
-- row 1784
example : classify (some (publicEntry countySite true false false)) (some false) .public123 = some (some (menu .public123 false)) := by decide
example : (menu .public123 false).localMax = 3 ∧ (menu .public123 false).stateLo = 0 ∧ (menu .public123 false).stateHi = 0 := by decide
-- row 1785
example : waterSchedule {supply with priorConvictionB := some false} = some (some (menu .waterIntent false)) := by decide
example : (menu .waterIntent false).localMax = 24 ∧ (menu .waterIntent false).stateLo = 0 ∧ (menu .waterIntent false).stateHi = 60 := by decide
-- row 1786
example : waterSchedule {supply with priorConvictionB := some true} = some (some (menu .waterIntent true)) := by decide
example : (menu .waterIntent true).localMax = 0 ∧ (menu .waterIntent true).stateLo = 60 ∧ (menu .waterIntent true).stateHi = 120 := by decide
