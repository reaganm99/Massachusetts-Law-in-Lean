import Sanctions
open MAKid
-- row 1465
example : (matches26 armed).contains .ordinary = true := by decide
example : permits .ordinary (.jail 24) (some 1000) = true := by decide
-- row 1466
example : (matches26 armed).contains .extortion = true := by decide
example : permits .extortion (.life) none = true := by decide
-- row 1467
example : (matches26 armed).contains .firearm = true := by decide
example : permits .firearm (.state 132) none = true := by decide
-- row 1468
example : (matches26 armed).contains .gunWithExtortion = true := by decide
example : permits .gunWithExtortion (.state 240) none = true := by decide
-- row 1469
example : (matches26 armed).contains .injury = true := by decide
example : permits .injury (.state 300) none = true := by decide
-- row 1470
example : (matches26 armed).contains .sexual = true := by decide
example : permits .sexual (.state 300) none = true := by decide
-- row 1471
example : (matches26 armed).contains .childUnder16 = true := by decide
example : permits .childUnder16 (.state 180) none = true := by decide
-- row 1472
example : sanctionA family = some (some .relative) := by decide
example : permits .relative (.house 12) (some 1000) = true := by decide
-- row 1473
example : sanctionA outside = some (some .aggravated) := by decide
example : permits .aggravated (.state 60) (some 5000) = true := by decide
-- row 1474
example : sanctionB {dosed with extortionIntent := false} = some (some .substance) := by decide
example : permits .substance (.state 120) none = true := by decide
-- row 1475
example : sanctionB dosed = some (some .withExtortion) := by decide
example : permits .withExtortion (.state 180) none = true := by decide
-- row 1476
example : sectionC decoy = some true := by decide
example : permits .lure (.house 30) (some 5000) = true := by decide
-- row 1477
example : sanctionD {msg with priorDelinquency26D := some false} = some (some .digital) := by decide
example : permits .digital  .absent (some 2500) = true := by decide
-- row 1478
example : sanctionD msg = some (some .repeatD) := by decide
example : permits .repeatD (.state 60) (some 10000) = true := by decide
