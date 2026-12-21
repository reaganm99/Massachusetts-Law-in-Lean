import Std
namespace MA.HealthRegs

-- Completed years. Each predicate has its own chapter scope.
def adult120 (age : Nat) : Bool := decide (18 ≤ age)
def pediatric141 (age : Nat) : Bool := decide (age < 19)
def adolescent164 (age : Nat) : Bool := decide (13 ≤ age ∧ age ≤ 17)
def early270 (age : Nat) : Bool := decide (age ≤ 8)
def minor432 (age : Nat) : Bool := decide (age < 18)
theorem dualStatus (n : Nat) : (adult120 n && pediatric141 n) = true ↔ n = 18 := by
  simp [adult120,pediatric141]; omega
theorem ageGap (n : Nat) : (minor432 n && !adolescent164 n && !early270 n) = true ↔
    9 ≤ n ∧ n ≤ 12 := by
  simp [minor432,adolescent164,early270]; omega

def annual121 (leap : Bool) (days : Nat) := decide (days ≤ if leap then 366 else 365)
def annual127 (contraryContext : Bool) (months : Nat) : Option Bool :=
  if contraryContext then none else some (decide (months ≤ 12))
theorem leapEdge (d : Nat) : annual121 true d ≠ annual121 false d ↔ d = 366 := by
  simp [annual121]; omega
theorem monthEdge : annual127 false 12 = some true ∧ annual127 false 13 = some false ∧
    annual127 true 13 = none := by decide
def effective122 (publication today : Nat) := decide (publication + 30 ≤ today)
theorem noEarlyEffect (p : Nat) : effective122 p (p+29) = false ∧ effective122 p (p+30) = true := by
  simp [effective122]

-- Return the two prohibitions separately, absent a contrary board/DPH decision.
def tanning123 (override : Bool) (client operatorAge : Nat) : Option (Bool × Bool) :=
  if override then none else some (decide (client < 18), decide (operatorAge < 18))
theorem independentDuties :
    tanning123 false 18 17 = some (false,true) ∧ tanning123 false 17 18 = some (true,false) ∧
    tanning123 true 17 17 = none := by decide
def ceMinutes125 (credits : Nat) := 50*credits
def organized802 (run : Nat) := decide (run ≥ 50)
def organized803 (run : Nat) := decide (run ≥ 50)
theorem duration : ceMinutes125 2 = 100 ∧ ceMinutes125 1 = 50 ∧
    organized802 (max 25 25) = false ∧ organized803 (max 25 25) = false ∧
    organized802 50 = true ∧ organized803 50 = true := by decide

-- Total patient days over completed stays, no rounding of the mean.
def chronic130 (excluded cms : Bool) (days stays : Nat) :=
  !excluded && cms && decide (0 < stays ∧ 25*stays < days)
theorem fractional : chronic130 false true 51 2 = true ∧ chronic130 false true 50 2 = false ∧
    chronic130 true true 51 2 = false ∧ chronic130 false false 51 2 = false := by decide
def clinic140 (primary : Bool) (months : Nat) := primary || decide (months < 18)
theorem clinicBoundary : clinic140 false 17 = true ∧ clinic140 false 18 = false ∧
    clinic140 true 18 = true := by decide
def covered271 (screeningProvider patient screeningClaimCarrier : Bool) (months : Nat) :=
  screeningClaimCarrier || (screeningProvider && patient && decide (months ≤ 6))
theorem carrierSeparate : covered271 true true false 7 = false ∧ covered271 true true false 6 = true ∧
    covered271 false false true 7 = true := by decide
def aquatics430 (trained certified supervisor : Bool) (age experienceWeeks : Nat) :=
  trained && certified && supervisor && decide (21 ≤ age ∧ 6 ≤ experienceWeeks)
theorem cumulative : aquatics430 true true true 20 9 = false ∧ aquatics430 true true true 21 5 = false ∧
    aquatics430 true true true 21 6 = true := by decide
def pool435 (artificial bathing special residential baptism healing : Bool) (maxInches : Nat) :=
  artificial && bathing && !(special || residential || baptism || healing) && decide (24 ≤ maxInches)
def wading435 (childPurpose residential : Bool) (maxInches : Nat) :=
  childPurpose && !residential && decide (maxInches < 24)
theorem disjointPool (a b c d e f g : Bool) (depth : Nat) :
    (pool435 a b c d e f depth && wading435 g d depth) = false := by
  by_cases h : depth < 24
  · simp [pool435, Nat.not_le.mpr h]
  · simp [wading435,h]
def cell470 (adultDetention juvenileRoom : Bool) (minutes : Nat) :=
  juvenileRoom || (adultDetention && decide (480 < minutes))
theorem juvenileRoute : cell470 true false 480 = false ∧ cell470 true false 481 = true ∧
    cell470 false true 1 = true := by decide
def shelf500 (frozen : Bool) (days : Nat) := !frozen && decide (90 ≤ days)
theorem frozenExclusion (n : Nat) : shelf500 true n = false ∧ shelf500 false 90 = true := by
  simp [shelf500]
def returned620 (qualifyingReturn : Bool) (days : Nat) : Option Bool :=
  if qualifyingReturn then some (decide (days ≤ 30)) else none
theorem exchangeBoundary : returned620 true 30 = some true ∧ returned620 true 31 = some false ∧
    returned620 false 31 = none := by decide
end MA.HealthRegs
#print axioms MA.HealthRegs.dualStatus
#print axioms MA.HealthRegs.ageGap
#print axioms MA.HealthRegs.leapEdge
#print axioms MA.HealthRegs.monthEdge
#print axioms MA.HealthRegs.noEarlyEffect
#print axioms MA.HealthRegs.independentDuties
#print axioms MA.HealthRegs.duration
#print axioms MA.HealthRegs.fractional
#print axioms MA.HealthRegs.clinicBoundary
#print axioms MA.HealthRegs.carrierSeparate
#print axioms MA.HealthRegs.cumulative
#print axioms MA.HealthRegs.disjointPool
#print axioms MA.HealthRegs.juvenileRoute
#print axioms MA.HealthRegs.frozenExclusion
#print axioms MA.HealthRegs.exchangeBoundary
