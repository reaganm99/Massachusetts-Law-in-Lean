import Consequences
open MA265C
-- row 1441
example : applyRoute .aggravated22 .first (sec22a compelled unarmed) first = some (some ⟨0,.life,0⟩) := by decide
example : layered .aggravated22 .first = some ⟨0,.life,0⟩ := by decide
-- row 1442
example : applyRoute .aggravated22 .later (sec22a compelled unarmed) repeated = some (some ⟨0,.life,0⟩) := by decide
example : layered .aggravated22 .later = some ⟨0,.life,0⟩ := by decide
-- row 1443
example : applyRoute .aggravated22 .firearm (sec22a compelled unarmed) armed = some (some ⟨10,.notStated,0⟩) := by decide
example : layered .aggravated22 .firearm = some ⟨10,.life,0⟩ := by decide
-- row 1444
example : applyRoute .aggravated22 .laterFirearm (sec22a compelled unarmed) armedLater = some (some ⟨15,.life,0⟩) := by decide
example : layered .aggravated22 .laterFirearm = some ⟨15,.life,0⟩ := by decide
-- row 1445
example : applyRoute .ordinary22 .first (bViaEither compelled noOfficer) first = some (some ⟨0,.years 20,0⟩) := by decide
example : layered .ordinary22 .first = some ⟨0,.years 20,0⟩ := by decide
-- row 1446
example : applyRoute .ordinary22 .later (bViaEither compelled noOfficer) repeated = some (some ⟨0,.life,0⟩) := by decide
example : layered .ordinary22 .later = some ⟨0,.life,0⟩ := by decide
-- row 1447
example : applyRoute .ordinary22 .firearm (bViaEither compelled noOfficer) armed = some (some ⟨10,.notStated,0⟩) := by decide
example : layered .ordinary22 .firearm = some ⟨10,.years 20,0⟩ := by decide
-- row 1448
example : applyRoute .ordinary22 .laterFirearm (bViaEither compelled noOfficer) armedLater = some (some ⟨15,.life,0⟩) := by decide
example : layered .ordinary22 .laterFirearm = some ⟨15,.life,0⟩ := by decide
-- row 1449
example : applyRoute .childA .first (forceChild compelled) first = some (some ⟨0,.life,0⟩) := by decide
example : layered .childA .first = some ⟨0,.life,0⟩ := by decide
-- row 1450
example : applyRoute .childB .first (sec22B compelled unarmed) first = some (some ⟨15,.life,0⟩) := by decide
example : layered .childB .first = some ⟨15,.life,0⟩ := by decide
-- row 1451
example : applyRoute .childC .first (sec22C compelled (some [localPrior])) first = some (some ⟨20,.life,0⟩) := by decide
example : layered .childC .first = some ⟨20,.life,0⟩ := by decide
-- row 1456
example : applyRoute .assault24 .first (sec24Force attemptGeneral) first = some (some ⟨0,.years 20,30⟩) := by decide
example : layered .assault24 .first = some ⟨0,.years 20,30⟩ := by decide
-- row 1457
example : applyRoute .assault24 .later (sec24Force attemptGeneral) repeated = some (some ⟨0,.life,0⟩) := by decide
example : layered .assault24 .later = some ⟨0,.life,0⟩ := by decide
-- row 1458
example : applyRoute .assault24 .firearm (sec24Force attemptGeneral) armed = some (some ⟨5,.notStated,0⟩) := by decide
example : layered .assault24 .firearm = some ⟨5,.years 20,0⟩ := by decide
-- row 1459
example : applyRoute .assault24 .laterFirearm (sec24Force attemptGeneral) armedLater = some (some ⟨20,.life,0⟩) := by decide
example : layered .assault24 .laterFirearm = some ⟨20,.life,0⟩ := by decide
-- row 1460
example : applyRoute .assault24B .first (sec24B attemptChild) first = some (some ⟨0,.life,0⟩) := by decide
example : layered .assault24B .first = some ⟨0,.life,0⟩ := by decide
-- row 1461
example : applyRoute .assault24B .later (sec24B attemptChild) repeated = some (some ⟨5,.life,0⟩) := by decide
example : layered .assault24B .later = some ⟨5,.life,0⟩ := by decide
-- row 1462
example : applyRoute .assault24B .firearm (sec24B attemptChild) armed = some (some ⟨10,.life,0⟩) := by decide
example : layered .assault24B .firearm = some ⟨10,.life,0⟩ := by decide
-- row 1463
example : applyRoute .assault24B .laterFirearm (sec24B attemptChild) armedLater = some (some ⟨15,.life,0⟩) := by decide
example : layered .assault24B .laterFirearm = some ⟨15,.life,0⟩ := by decide
