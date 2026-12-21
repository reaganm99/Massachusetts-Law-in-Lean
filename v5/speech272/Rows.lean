import Applications
open MASpeech Term
-- row 2078
example : screen28 {findings := onlyMinor} = some true := by decide
example : limits (.general28 0) = ⟨absent,years 5,twoHalfYears,1000,10000,true⟩ := by decide
-- row 2079
example : screen28 {electronic := true,directed := true} = some true := by decide
example : limits (.general28 1) = ⟨absent,years 5,twoHalfYears,5000,20000,true⟩ := by decide
example : amounts (tier 2) = (10000,30000) ∧ limits (.general28 2) = ⟨absent,years 5,twoHalfYears,10000,30000,true⟩ := by decide
-- row 2080
example : screen29 {} = some true := by decide
example : limits (.general29 0) = ⟨absent,years 5,twoHalfYears,1000,10000,true⟩ := by decide
-- row 2081
example : screen29 {book := true,procedures28I := true} = some true := by decide
example : limits (.general29 1) = ⟨absent,years 5,twoHalfYears,5000,20000,true⟩ := by decide
example : amounts (tier 2) = (10000,30000) ∧ limits (.general29 2) = ⟨absent,years 5,twoHalfYears,10000,30000,true⟩ := by decide
-- row 2082
example : chargeA .a {} = true := by decide
example : limits (.classA) = ⟨years 10,years 20,absent,10000,50000,true⟩ := by decide
-- row 2083
example : chargeA .b liveB = true := by decide
example : limits (.classA) = ⟨years 10,years 20,absent,10000,50000,true⟩ := by decide
-- row 2084
example : chargeB .a {} = true := by decide
example : limits (.classB 0) = ⟨years 10,years 20,absent,10000,50000,true⟩ := by decide
-- row 2085
example : chargeB .b holdingB = true := by decide
example : limits (.classB 0) = ⟨years 10,years 20,absent,10000,50000,true⟩ := by decide
-- row 2086
example : chargeC {} = some true := by decide
example : limits (.classC 0) = ⟨absent,years 5,twoHalfYears,1000,10000,true⟩ := by decide
-- row 2087
example : chargeC {knowsAge := false,ageKnowledgeBeyondReasonableDoubt := true} = some true := by decide
example : limits (.classC 1) = ⟨years 5,unstated,absent,5000,20000,true⟩ := by decide
-- row 2088
example : chargeC {knowinglyBuys := true} = some true := by decide
example : limits (.classC 2) = ⟨years 10,unstated,absent,10000,30000,true⟩ := by decide
-- row 2089
example : s34 exposed = some true := by decide
example : limits (.natural) = ⟨absent,years 20,absent,0,0,false⟩ := by decide
-- row 2090
example : s35 exposed = some true := by decide
example : limits (.act) = ⟨absent,years 5,twoHalfYears,100,1000,false⟩ := by decide
-- row 2091
example : child35A 15 0 none true false false = some (some .base) := by decide
example : limits (.child .base) = ⟨absent,years 5,twoHalfYears,100,1000,false⟩ := by decide
-- row 2092
example : child35A 15 1 (some true) true false false = some (some .higher) := by decide
example : limits (.child .higher) = ⟨years 5,unstated,absent,0,0,false⟩ := by decide
-- row 2093
example : literal36 {} = true ∧ reviewed36 {} = some false := by decide
example : limits (.speech) = ⟨absent,absent,years 1,0,300,false⟩ := by decide
-- row 2094
example : reviewed38 disruption = some true := by decide
example : limits (.worship) = ⟨absent,absent,years 1,0,1000,false⟩ := by decide
