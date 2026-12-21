import Disposition
open MAStatus Duration
-- row 2054
example : s1 {} = some true := by decide
example : let r := bounds .s1; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s1) = (absent,years 1,absent,absent,0) := by decide
-- row 2055
example : s2 {prostitutionPurpose := true} = true := by decide
example : let r := bounds .s2; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s2) = (absent,years 1,absent,years 3,0) := by decide
-- row 2056
example : s3 true false false true true false = true := by decide
example : let r := bounds .s3; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s3) = (absent,absent,years 10,life,0) := by decide
-- row 2057
example : s4 17 true true (some true) = some true := by decide
example : let r := bounds .s4; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s4) = (absent,twoAndHalf,absent,years 3,0) := by decide
-- row 2058
example : s4a 17 false true true = true := by decide
example : let r := bounds .s4a; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s4a) = (absent,absent,years 3,years 5,3) := by decide
-- row 2059
example : s4b {} = some true := by decide
example : let r := bounds .s4b; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s4b) = (absent,absent,years 5,noStatedCap,5) := by decide
-- row 2060
example : s6 {} = true := by decide
example : let r := bounds .s6; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s6) = (absent,absent,years 5,years 5,2) := by decide
-- row 2061
example : brown {} = true := by decide
example : let r := bounds .s7; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s7) = (absent,absent,years 5,years 5,2) := by decide
-- row 2062
example : s8 true false true = true := by decide
example : let r := bounds .s8; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s8) = (absent,twoAndHalf,absent,absent,0) := by decide
-- row 2063
example : general12 {} = true := by decide
example : let r := bounds .s12; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s12) = (months 3,years 2,absent,absent,0) := by decide
-- row 2064
example : s13 {} = true := by decide
example : let r := bounds .s13; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s13) = (years 1,twoAndHalf,absent,years 5,0) := by decide
-- row 2065
example : review .adultery {} = .newConductBarred := by decide
example : historicalGrid .adultery = (years 2,absent,years 3) := by decide
-- row 2066
example : s15 {} = true := by decide
example : let r := bounds .s15; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s15) = (absent,twoAndHalf,absent,years 5,0) := by decide
-- row 2067
example : s16 {} = true := by decide
example : let r := bounds .s16; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s16) = (absent,years 2,absent,years 3,0) := by decide
-- row 2068
example : relation17 true .sibling true false false = some true := by decide
example : let r := bounds .s17; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s17) = (absent,twoAndHalf,absent,years 20,0) := by decide
-- row 2069
example : review .fornication {} = .newConductBarred := by decide
example : historicalGrid .fornication = (months 3,absent,absent) := by decide
-- row 2070
example : review .fatal19 {} = .newConductBarred := by decide
example : historicalGrid .fatal19 = (absent,years 5,years 20) := by decide
-- row 2071
example : review .nonfatal19 {} = .newConductBarred := by decide
example : historicalGrid .nonfatal19 = (absent,absent,years 7) := by decide
-- row 2072
example : review .notice20 {} = .newConductBarred := by decide
example : historicalGrid .notice20 = (twoAndHalf,absent,years 3) := by decide
-- row 2073
example : review .article21 {} = .newConductBarred := by decide
example : historicalGrid .article21 = (twoAndHalf,absent,years 5) := by decide
-- row 2074
example : s22 {} = true := by decide
example : let r := bounds .s22; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s22) = (absent,years 1,absent,absent,0) := by decide
-- row 2075
example : s24 house = true := by decide
example : let r := bounds .s24; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s24) = (absent,years 2,absent,absent,0) := by decide
-- row 2076
example : s25 {} = true := by decide
example : let r := bounds .s25; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s25) = (absent,months 6,absent,absent,0) := by decide
-- row 2077
example : s26 {} = true := by decide
example : let r := bounds .s26; (r.lowerLocal,r.upperLocal,r.lowerState,r.upperState,floorYears .s26) = (absent,years 1,absent,absent,0) := by decide
