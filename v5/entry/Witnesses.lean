import Grid
open MAEntry
set_option maxHeartbeats 3000000
def event1531 : Event := { day with place := office, night := some true }
example : Route.general16.levels event1531 (some false) (none) .openEnd = some [3] := by decide
example : sanctions event1531 .s16 = some (regular .s16) := by decide
example : Penalty.term .state none (some 240) ∈ (regular .s16) := by decide
example : Penalty.term .correction none (some 30) ∈ (regular .s16) := by decide
def event1532 : Event := { day with place := home, night := some true }
example : Route.general16.levels event1532 (some true) (none) .openEnd = some [4] := by decide
example : sanctions event1532 .s16 = some (regular .s16) := by decide
example : Penalty.term .state none (some 240) ∈ (regular .s16) := by decide
example : Penalty.term .correction none (some 30) ∈ (regular .s16) := by decide
def event1533 : Event := { day with place := office, misdemeanorIntentAtRelevantTime := some true, felonyIntentAtRelevantTime := some false }
example : Route.misdemeanor.levels event1533 (none) (none) .openEnd = some [2] := by decide
example : sanctions event1533 .s16A = some (regular .s16A) := by decide
example : Penalty.term .unspecified none (some 6) ∈ (regular .s16A) := by decide
def event1534 : Event := { day with place := office, lawfulOccupantPutInFear := some true }
example : Route.fear17.levels event1534 (some false) (none) .openEnd = some [3] := by decide
example : sanctions event1534 .s17 = some (regular .s17) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s17) := by decide
def event1535 : Event := { day with place := home, lawfulOccupantPutInFear := some true }
example : Route.fear17.levels event1535 (some true) (none) .openEnd = some [4] := by decide
example : sanctions event1535 .s17 = some (regular .s17) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s17) := by decide
def event1536 : Event := { day with place := office, lawfulOccupantPutInFear := some true, weapon := gun }
example : Route.fear17.levels event1536 (some false) (none) .openEnd = some [4] := by decide
example : sanctions event1536 .s17 = some armedPenalty := by decide
example : armedPenalty = [.term .state (some 84) none,.term .correction (some 24) (some 30)] ∧ insideTableStateRange 120 = true := by decide
def event1537 : Event := { day with place := home, lawfulOccupantPutInFear := some true, weapon := gun }
example : Route.fear17.levels event1537 (some true) (none) .openEnd = some [5] := by decide
example : sanctions event1537 .s17 = some armedPenalty := by decide
example : armedPenalty = [.term .state (some 84) none,.term .correction (some 24) (some 30)] ∧ insideTableStateRange 120 = true := by decide
def event1538 : Event := { day with place := office }
example : Route.day18.levels event1538 (some false) (none) .openEnd = some [3] := by decide
example : sanctions event1538 .s18 = some (regular .s18) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s18) := by decide
example : Penalty.paired .jail 24 500 ∈ (regular .s18) := by decide
def event1539 : Event := { day with place := home }
example : Route.day18.levels event1539 (some true) (none) .openEnd = some [4] := by decide
example : sanctions event1539 .s18 = some (regular .s18) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s18) := by decide
example : Penalty.paired .jail 24 500 ∈ (regular .s18) := by decide
def event1540 : Event := { day with place := office, weapon := gun }
example : Route.day18.levels event1540 (some false) (none) .openEnd = some [4] := by decide
example : sanctions event1540 .s18 = some armedPenalty := by decide
example : armedPenalty = [.term .state (some 84) none,.term .correction (some 24) (some 30)] ∧ insideTableStateRange 120 = true := by decide
def event1541 : Event := { day with place := home, weapon := gun }
example : Route.day18.levels event1541 (some true) (none) .openEnd = some [5] := by decide
example : sanctions event1541 .s18 = some armedPenalty := by decide
example : armedPenalty = [.term .state (some 84) none,.term .correction (some 24) (some 30)] ∧ insideTableStateRange 120 = true := by decide
def event1542 : Event := { day with place := home, night := some true, breaking := some false }
example : Route.night18.levels event1542 (none) (none) .openEnd = some [4] := by decide
example : sanctions event1542 .s18 = some (regular .s18) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s18) := by decide
example : Penalty.paired .jail 24 500 ∈ (regular .s18) := by decide
def event1543 : Event := { day with place := home, night := some true, breaking := some false, weapon := gun }
example : Route.night18.levels event1543 (none) (none) .openEnd = some [5] := by decide
example : sanctions event1543 .s18 = some armedPenalty := by decide
example : armedPenalty = [.term .state (some 84) none,.term .correction (some 24) (some 30)] ∧ insideTableStateRange 120 = true := by decide
def event1544 : Event := { day with place := home, breaking := some false, byFalsePretenses := some true, lawfulOccupantPutInFear := some false }
example : Route.false18A.levels event1544 (none) (none) .openEnd = some [4] := by decide
example : sanctions event1544 .s18A = some (regular .s18A) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s18A) := by decide
example : Penalty.paired .correction 24 5000 ∈ (regular .s18A) := by decide
def event1545 : Event := { day with place := { blankPlace with railcar := some true } }
example : Route.rail19.levels event1545 (none) (none) .openEnd = some [3] := by decide
example : sanctions event1545 .s19 = some (regular .s19) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s19) := by decide
example : Penalty.paired .correction 24 500 ∈ (regular .s19) := by decide
def event1546 : Event := { day with place := office, theft := clearTheft }
example : Route.steals20.levels event1546 (none) (some 1) .openEnd = some [2] := by decide
example : sanctions event1546 .s20 = some (regular .s20) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20) := by decide
def event1547 : Event := { day with place := office, theft := clearTheft }
example : Route.steals20.levels event1547 (none) (some 1000000) .openEnd = some [4] := by decide
example : sanctions event1547 .s20 = some (regular .s20) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20) := by decide
def event1548 : Event := { day with place := office, theft := clearTheft }
example : Route.steals20.levels event1548 (none) (some 5000000) .openEnd = some [5] := by decide
example : sanctions event1548 .s20 = some (regular .s20) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20) := by decide
def event1549 : Event := { day with place := { blankPlace with freightContainer := some true } }
example : Route.freight20A.levels event1549 (none) (none) .openEnd = some [3] := by decide
example : sanctions event1549 .s20A = some (regular .s20A) := by decide
example : Penalty.term .state none (some 120) ∈ (regular .s20A) := by decide
example : Penalty.paired .correction 24 500 ∈ (regular .s20A) := by decide
def event1550 : Event := { day with place := { blankPlace with freightContainer := some true }, theft := clearTheft }
example : Route.steals20B.levels event1550 (none) (some 1) .openEnd = some [3] := by decide
example : sanctions event1550 .s20B = some (regular .s20B) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20B) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20B) := by decide
def event1551 : Event := { day with place := { blankPlace with freightContainer := some true }, theft := clearTheft }
example : Route.steals20B.levels event1551 (none) (some 1000000) .openEnd = some [4] := by decide
example : sanctions event1551 .s20B = some (regular .s20B) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20B) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20B) := by decide
def event1552 : Event := { day with place := { blankPlace with freightContainer := some true }, theft := clearTheft }
example : Route.steals20B.levels event1552 (none) (some 5000000) .openEnd = some [5] := by decide
example : sanctions event1552 .s20B = some (regular .s20B) := by decide
example : Penalty.term .state none (some 60) ∈ (regular .s20B) := by decide
example : Penalty.term .jail none (some 24) ∈ (regular .s20B) := by decide
