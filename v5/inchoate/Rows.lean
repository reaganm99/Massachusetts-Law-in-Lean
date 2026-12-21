import Cross
open MA274
-- row 2171
example : inheritPenalty participant (some menu4) = some menu4 := by decide
-- row 2172
example : substantiveForm participant prior = some true ∧ separateAccessoryForm participant prior = some false := by decide
-- row 2173
example : useMenu4 assisted (some false) = some true := by decide
example : menu4.stateMonths = (some 84) ∧ menu4.localTerm.map Prod.snd = (some 30) ∧ menu4.felonyUnderThisText = true := by decide
-- row 2174
example : attempt tried .death (some false) (some false) = .general .first (attemptMenu .first) := by decide
example : (attemptMenu .first).stateMonths = (some 120) ∧ (attemptMenu .first).localTerm.map Prod.snd = none ∧ (attemptMenu .first).felonyUnderThisText = true := by decide
-- row 2175
example : attempt tried (.state 60) (some false) (some false) = .general .second (attemptMenu .second) := by decide
example : (attemptMenu .second).stateMonths = (some 60) ∧ (attemptMenu .second).localTerm.map Prod.snd = (some 30) ∧ (attemptMenu .second).felonyUnderThisText = true := by decide
-- row 2176
example : attempt tried (.state 59) (some false) (some false) = .general .third (attemptMenu .third) := by decide
example : (attemptMenu .third).stateMonths = none ∧ (attemptMenu .third).localTerm.map Prod.snd = (some 12) ∧ (attemptMenu .third).felonyUnderThisText = false := by decide
-- row 2177
example : attempt tried (.state 60) (some true) (some false) = .general .fourth (attemptMenu .fourth) := by decide
example : (attemptMenu .fourth).stateMonths = none ∧ (attemptMenu .fourth).localTerm.map Prod.snd = (some 30) ∧ (attemptMenu .fourth).felonyUnderThisText = false := by decide
-- row 2178
example : conspiracy agreed .noncrime [.life] (some false) = .general .first (conspiracyMenu .first) := by decide
example : (conspiracyMenu .first).stateMonths = (some 240) ∧ (conspiracyMenu .first).localTerm.map Prod.snd = (some 30) ∧ (conspiracyMenu .first).felonyUnderThisText = true := by decide
-- row 2179
example : conspiracy agreed .noncrime [(.state 121)] (some false) = .general .second (conspiracyMenu .second) := by decide
example : (conspiracyMenu .second).stateMonths = (some 120) ∧ (conspiracyMenu .second).localTerm.map Prod.snd = (some 30) ∧ (conspiracyMenu .second).felonyUnderThisText = true := by decide
-- row 2180
example : conspiracy agreed .noncrime [(.state 120)] (some false) = .general .third (conspiracyMenu .third) := by decide
example : (conspiracyMenu .third).stateMonths = (some 60) ∧ (conspiracyMenu .third).localTerm.map Prod.snd = (some 30) ∧ (conspiracyMenu .third).felonyUnderThisText = true := by decide
-- row 2181
example : conspiracy agreed .noncrime [.localOrFine] (some false) = .general .fourth (conspiracyMenu .fourth) := by decide
example : (conspiracyMenu .fourth).stateMonths = none ∧ (conspiracyMenu .fourth).localTerm.map Prod.snd = (some 30) ∧ (conspiracyMenu .fourth).felonyUnderThisText = false := by decide
-- row 2182
example : solicitation sought (.state 121) (some false) = .multiple [(.second,solicitationMenu .second),(.third,solicitationMenu .third)] := by decide
example : (solicitationMenu .second).stateMonths = (some 120) ∧ (solicitationMenu .second).localTerm.map Prod.snd = (some 30) ∧ (solicitationMenu .second).felonyUnderThisText = true := by decide
-- row 2183
example : solicitation sought (.state 59) (some false) = .general .fourth (solicitationMenu .fourth) := by decide
example : (solicitationMenu .fourth).stateMonths = none ∧ (solicitationMenu .fourth).localTerm.map Prod.snd = (some 30) ∧ (solicitationMenu .fourth).felonyUnderThisText = false := by decide
-- row 2184
example : solicitation sought (.state 61) (some false) = .general .third (solicitationMenu .third) := by decide
example : (solicitationMenu .third).stateMonths = (some 60) ∧ (solicitationMenu .third).localTerm.map Prod.snd = (some 30) ∧ (solicitationMenu .third).felonyUnderThisText = true := by decide
-- row 2185
example : solicitation sought .life (some false) = .general .first (solicitationMenu .first) := by decide
example : (solicitationMenu .first).stateMonths = (some 240) ∧ (solicitationMenu .first).localTerm.map Prod.snd = (some 30) ∧ (solicitationMenu .first).felonyUnderThisText = true := by decide
