import Std
namespace MA.HousingRegs

-- 760 CMR. Currency and areas use a common unit within each test.
def large11 (updated : Option Nat) (cost : Nat) := decide (updated.getD 100000 ≤ cost)
theorem changingThreshold : large11 none 100000 = true ∧ large11 (some 100001) 100000 = false := by decide
def retain12 (completed settled : Nat) := max (completed+7) (settled+3)
theorem laterClaim (c s : Nat) : c+7 < retain12 c s ↔ c+4 < s := by unfold retain12; omega
def criteria14 (incidenceYears : Nat) (stock lowIncome prevention : Bool) :=
  decide (incidenceYears = 5) && stock && lowIncome && prevention
theorem allCriteria : criteria14 4 true true true = false ∧ criteria14 5 true true false = false ∧
    criteria14 5 true true true = true := by decide
def regional18 (adjusted median : Nat) := decide (5*adjusted ≤ 4*median)
def household4 (gross localMedian : Nat) := decide (5*gross ≤ 4*localMedian)
def affordable62 (adjusted ami : Nat) := decide (5*adjusted < 4*ami)
theorem eighty (k : Nat) : regional18 (4*k) (5*k) = true ∧
    household4 (4*k) (5*k) = true ∧ affordable62 (4*k) (5*k) = false := by
  simp [regional18,household4,affordable62]; omega
def fcf19 (original : Bool) (cost loan : Nat) (additionalLimits : Bool) :=
  additionalLimits && (if original then decide (10*loan ≤ 3*cost) else decide (2*loan ≤ cost))
theorem generations : fcf19 true 100 40 true = false ∧ fcf19 false 100 40 true = true ∧
    fcf19 false 100 40 false = false := by decide
def adjusted23 (income areaGrossMedian : Nat) := decide (10*income ≤ 3*areaGrossMedian)
def hsf24 (income ami : Nat) := decide (10*income < 3*ami)
def gross63 (income householdMedian : Nat) := decide (10*income ≤ 3*householdMedian)
theorem thirty (k : Nat) : adjusted23 (3*k) (10*k) = true ∧ hsf24 (3*k) (10*k) = false ∧
    gross63 (3*k) (10*k) = true := by
  simp [adjusted23,hsf24,gross63]; omega
def contract25 (municipality entity sent : Nat) :=
  decide (max municipality entity ≤ sent ∧ sent ≤ max municipality entity + 5)
theorem laterSignature : contract25 1 8 13 = true ∧ contract25 1 8 7 = false ∧
    contract25 1 8 14 = false := by decide
def displacement27 (covered : Bool) (count : Nat) := covered && decide (5 < count)
theorem moreThanFive : displacement27 true 5 = false ∧ displacement27 true 6 = true ∧
    displacement27 false 6 = false := by decide
def csbg29 (income poverty : Nat) := decide (4*income ≤ 5*poverty)
theorem povertyLine (k : Nat) : csbg29 (5*k) (4*k) = true ∧ csbg29 (5*k+1) (4*k) = false := by
  simp [csbg29]; omega
def city34 (ch180 signedMayor majority attested : Bool) := ch180 && signedMayor && majority && attested
theorem municipalAssent : city34 true true true false = false ∧ city34 true false true true = false ∧
    city34 true true true true = true := by decide
def screening38 (age : Nat) (cori sori : Bool) := decide (18 ≤ age) && !(cori && sori)
theorem bothRecords : screening38 18 true false = true ∧ screening38 18 true true = false ∧
    screening38 17 false false = false := by decide
def equality47 (policy law reasonableMeasures : Bool) := policy && law && reasonableMeasures
theorem opportunity : equality47 true true false = false ∧ equality47 true true true = true := by decide
-- Only nonpartner pairs of different sexes/genders in the respective provisions.
def must49 (x y : Nat) := decide (x < 8 ∧ y < 8)
def must5 (x y : Nat) := decide (max x y < 8)
def protected65 (x y : Nat) := decide (10 < x ∨ 10 < y)
theorem roomAge (x y : Nat) : (must49 x y = must5 x y) ∧
    ((!must49 x y && !protected65 x y) = true ↔ 8 ≤ max x y ∧ max x y ≤ 10) := by
  constructor
  · unfold must49 must5; apply Bool.eq_iff_iff.mpr; simp; omega
  · simp [must49,protected65]; omega
def domicile53 (principal : Bool) (months : Nat) := principal && decide (9 ≤ months)
theorem primaryHome : domicile53 true 9 = true ∧ domicile53 true 8 = false ∧
    domicile53 false 12 = false := by decide
def donation54 (necessary available other approved : Bool) (pct : Nat) :=
  decide (pct ≤ 50) || (necessary && available && other && approved && decide (pct ≤ 65))
theorem discretionaryIncrease : donation54 true true true false 55 = false ∧
    donation54 true true true true 65 = true ∧ donation54 true true true true 66 = false := by decide
-- Days after service, supplied booleans are business days. Longer periods roll forward.
def nextOpen56 : List Bool → Option Nat
  | [] => none
  | true::_ => some 1
  | false::xs => (nextOpen56 xs).map (· + 1)
def count56 (short : Bool) (n : Nat) : List Bool → Option Nat
  | [] => none
  | x::xs =>
    if n ≤ 1 then nextOpen56 (x::xs)
    else (count56 short (if x || !short then n-1 else n) xs).map (· + 1)
def due56 (n : Nat) (days : List Bool) := count56 (decide (n ≤ 5)) n days
theorem clockReversal :
    due56 5 [false,false,true,true,true,true,true] = some 7 ∧
    due56 6 [false,false,true,true,true,true,true] = some 6 := by decide
def unaffected57 (sameProvision sameApplication : Bool) := !sameProvision || !sameApplication
theorem asApplied : unaffected57 true false = true ∧ unaffected57 false true = true := by decide
def price58 (restricted occupied meetsPrice : Bool) (income ami : Nat) :=
  restricted && occupied && meetsPrice && decide (10*income ≤ 11*ami)
theorem occupancy : price58 true true true 110 100 = true ∧ price58 true false true 100 100 = false ∧
    price58 true true false 90 100 = false := by decide
def bonus59 (sameStarterLot : Bool) (area : Nat) : Option (Bool × Bool × Bool) :=
  if sameStarterLot && decide (area ≤ 600) then some (false,false,true) else none
def size71 (area principal : Nat) := decide (2*area ≤ principal ∧ area ≤ 900)
theorem accessory : bonus59 true 600 = some (false,false,true) ∧ size71 600 1199 = false ∧
    bonus59 true 700 = none ∧ size71 700 1400 = true ∧ size71 901 2000 = false := by decide
def rent6 (paysUtilities : Bool) (monthlyNet : Nat) := if paysUtilities then 25*monthlyNet else 30*monthlyNet
theorem utilityDelta (i : Nat) : rent6 false i = rent6 true i + 5*i := by unfold rent6; simp; omega
end MA.HousingRegs
#print axioms MA.HousingRegs.changingThreshold
#print axioms MA.HousingRegs.laterClaim
#print axioms MA.HousingRegs.allCriteria
#print axioms MA.HousingRegs.eighty
#print axioms MA.HousingRegs.generations
#print axioms MA.HousingRegs.thirty
#print axioms MA.HousingRegs.laterSignature
#print axioms MA.HousingRegs.moreThanFive
#print axioms MA.HousingRegs.povertyLine
#print axioms MA.HousingRegs.municipalAssent
#print axioms MA.HousingRegs.bothRecords
#print axioms MA.HousingRegs.opportunity
#print axioms MA.HousingRegs.roomAge
#print axioms MA.HousingRegs.primaryHome
#print axioms MA.HousingRegs.discretionaryIncrease
#print axioms MA.HousingRegs.clockReversal
#print axioms MA.HousingRegs.asApplied
#print axioms MA.HousingRegs.occupancy
#print axioms MA.HousingRegs.accessory
#print axioms MA.HousingRegs.utilityDelta
