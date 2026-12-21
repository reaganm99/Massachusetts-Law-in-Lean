import Sanctions
open MAOrder
-- row 1980
example : text12 {} = true := by decide
example : limits .s12 = ⟨50,1000,0,0,0,0,0,6,.alternative⟩ := by decide
-- row 1981
example : minorTransfer 17 true true false false false = true := by decide
example : limits .s12a = ⟨50,200,0,0,0,0,0,6,.alternative⟩ := by decide
-- row 1982
example : road {} = some (some .normalLoaded) := by decide
example : limits .dA = ⟨500,5000,0,24,0,0,0,0,.eitherOrBoth⟩ := by decide
-- row 1983
example : road {largeA := some true} = some (some .higherLoaded) := by decide
example : limits .dPlus = ⟨1000,10000,0,0,0,0,12,120,.eitherOrBoth⟩ := by decide
-- row 1984
example : road majorB = some (some .higherUnloaded) := by decide
example : limits .dPlus = ⟨1000,10000,0,0,0,0,12,120,.eitherOrBoth⟩ := by decide
-- row 1985
example : near {} = some true := by decide
example : limits .e = ⟨50,100,0,3,0,0,0,0,.eitherOrBoth⟩ := by decide
-- row 1986
example : bF {} = true := by decide
example : limits .fb = ⟨0,5000,0,30,0,60,0,0,.eitherOrBoth⟩ := by decide
-- row 1987
example : cF intentCase = true := by decide
example : limits .fc = ⟨0,10000,0,24,0,120,0,0,.eitherOrBoth⟩ := by decide
-- row 1988
example : dF placement = true := by decide
example : limits .fd = ⟨0,10000,0,30,0,120,0,0,.eitherOrBoth⟩ := by decide
-- row 1989
example : eF {recklessDisregardLife := true} = true := by decide
example : limits .fe = ⟨0,20000,0,0,0,240,0,0,.eitherOrBoth⟩ := by decide
-- row 1990
example : fire false false true true false = true := by decide
example : limits .fire = ⟨100,500,0,12,0,0,0,0,.alternative⟩ := by decide
-- row 1991
example : report true false true true true true true = true := by decide
example : limits .report = ⟨100,500,0,12,0,0,0,0,.eitherOrBoth⟩ := by decide
-- row 1992
example : ushon {} = true := by decide
example : limits .threat = ⟨0,10000,0,30,0,240,0,0,.eitherOrBoth⟩ := by decide
-- row 1993
example : aggravated {causedSeriousDisruption := true} = some true := by decide
example : limits .disruption = ⟨1000,50000,6,30,36,240,0,0,.eitherOrBoth⟩ := by decide
-- row 1994
example : contact {} = true := by decide
example : limits .contact = ⟨0,500,0,0,0,0,0,3,.eitherOrBoth⟩ := by decide
-- row 1995
example : callBand {} = some .psap := by decide
example : limits .psap = ⟨0,1000,0,30,0,0,0,0,.alternative⟩ := by decide
-- row 1996
example : callBand {priorViolations := 1} = some .psapRepeat := by decide
example : limits .psapRepeat = ⟨0,5000,0,30,0,120,0,0,.eitherOrBoth⟩ := by decide
-- row 1997
example : (sale16 14 2 true false true).map saleBand = some .sale3 := by decide
example : limits .sale3 = ⟨1000,1000,6,12,0,0,0,0,.both⟩ := by decide
-- row 1998
example : offense17 {} true false = true := by decide
example : limits .initiation = ⟨0,3000,0,12,0,0,0,0,.eitherOrBoth⟩ := by decide
