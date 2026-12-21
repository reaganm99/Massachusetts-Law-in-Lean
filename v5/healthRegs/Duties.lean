import Std
namespace MA.HealthRegs

-- Triggered obligations, with external facts for periods in non-convertible units.
def correction135 (written coversEveryViolation : Bool) (workdays : Nat) :=
  written && coversEveryViolation && decide (workdays ≤ 10)
theorem everyViolation : correction135 true true 10 = true ∧ correction135 true true 11 = false ∧
    correction135 true false 1 = false := by decide
def start143 (indexWeek started : Nat) := decide (indexWeek ≤ started ∧ started ≤ indexWeek+26)
theorem cardiacWindow (d : Nat) : start143 d (d+26) = true ∧ start143 d (d+27) = false := by
  simp [start143]
def investigation155 (reportedMisappropriation controlledSubstance : Bool) (hours : Nat) : Option Bool :=
  if reportedMisappropriation && !controlledSubstance then some (decide (hours ≤ 48)) else none
theorem inquiryScope : investigation155 true false 48 = some true ∧
    investigation155 true false 49 = some false ∧ investigation155 true true 49 = none := by decide
def opening157 (signed complete : Bool) (filed begins : Nat) :=
  signed && complete && decide (filed+30 ≤ begins)
theorem separateBranch (d : Nat) : opening157 true true d (d+29) = false ∧
    opening157 false true d (d+30) = false ∧ opening157 true true d (d+30) = true := by
  simp [opening157]
def cycle170 (year month : Nat) := if month < 4 then year - 1 else year
theorem marchSplit (y : Nat) : cycle170 y 4 = cycle170 (y+1) 3 ∧
    cycle170 y 4 ≠ cycle170 (y+1) 4 := by simp [cycle170]
def initial171 (guard prompt byFirstAnniversary : Bool) (daysAfterFirstShift : Nat) :=
  if guard then decide (daysAfterFirstShift ≤ 15) else prompt && byFirstAnniversary
theorem specialTraining : initial171 true true true 16 = false ∧ initial171 true true true 15 = true ∧
    initial171 false false true 16 = false ∧ initial171 false true true 16 = true := by decide
def exposure172 (transporting atArrival : Bool) (hoursAfterExposure : Nat) :=
  if transporting then atArrival else decide (hoursAfterExposure ≤ 24)
theorem exposureClock : exposure172 true false 1 = false ∧ exposure172 false false 24 = true ∧
    exposure172 false false 25 = false := by decide

-- The second component tracks the substitute review, not the full examination.
def custody205 (term : Nat) (recordAge : Option Nat) (examDay : Option Nat) : Bool × Bool :=
  let recent := recordAge.any (· < 90)
  let late := !(examDay.any (· ≤ 14))
  (decide (30 ≤ term) && !recent && late, recent && examDay.isNone)
theorem recordBoundary : custody205 30 (some 90) none = (true,false) ∧
    custody205 30 (some 89) none = (false,true) ∧ custody205 30 none (some 14) = (false,false) ∧
    custody205 29 none none = (false,false) ∧ custody205 30 none (some 15) = (true,false) := by decide
-- Review clocks at the two distinct schools-policy points.
def review201 (sportsNeed : Bool) (years : Nat) := sportsNeed || decide (2 ≤ years)
def review210 (medicationNeed : Bool) (years : Nat) := medicationNeed || decide (2 ≤ years)
theorem reviewJoint (x y : Bool) (n : Nat) :
    (review201 x n && review210 y n) = true ↔ (x = true ∧ y = true) ∨ 2 ≤ n := by
  by_cases h : 2 ≤ n <;> simp [review201,review210,h]
def grace220 (exempt findFailures followUp : Bool) (days : Nat) : Option Bool :=
  if exempt then none else some (findFailures && followUp && decide (days ≤ 30))
theorem schoolGrace : grace220 false true true 30 = some true ∧
    grace220 false true false 15 = some false ∧ grace220 false true true 31 = some false ∧
    grace220 true true true 31 = none := by decide
def immunization222 (unnamedBirth : Bool) (admin named reported : Nat) :=
  if unnamedBirth then decide (admin ≤ named ∧ named ≤ reported ∧ reported ≤ named + 24)
  else decide (admin ≤ reported ∧ reported ≤ admin+72)
theorem namingShift : immunization222 true 0 60 84 = true ∧ immunization222 false 0 60 84 = false ∧
    immunization222 true 0 12 37 = false ∧ immunization222 false 0 12 37 = true := by decide
def payer223 (surchargePayer : Bool) (fiscalCents : Nat) :=
  surchargePayer && decide (100000000 ≤ fiscalCents)
theorem thresholdPayer : payer223 true 99999999 = false ∧ payer223 true 100000000 = true ∧
    payer223 false 100000000 = false := by decide
-- Keep overlapping unconditional clauses visible; no priority is presumed.
def sale225 (vending event qualifyingProduce stricterLocal : Bool) (elapsed : Nat) : Option Bool :=
  if event || qualifyingProduce then (if vending then none else some false)
  else some (vending || stricterLocal || decide (elapsed ≤ 30))
theorem vendingOverlap : sale225 false false false false 31 = some false ∧
    sale225 false false false false 30 = some true ∧ sale225 true false false false 31 = some true ∧
    sale225 true true false false 31 = none := by decide
def refer240 (coveredDenial claimsEligible : Bool) (satisfactory : Option Nat) :=
  coveredDenial && claimsEligible && !(satisfactory.any (· ≤ 30))
theorem lateResolution : refer240 true true none = true ∧ refer240 true true (some 31) = true ∧
    refer240 true true (some 30) = false ∧ refer240 true false none = false := by decide
def registry301 (elsewhere : Bool) (diagnosed firstContact : Nat) :=
  (if elsewhere then firstContact else diagnosed) + 180
theorem startChange (d gap : Nat) :
    registry301 true d (d+gap) = registry301 false d (d+gap)+gap := by
  simp [registry301]; omega
def dog330 (triplicate correctClerk ownerCopy retained : Bool) (filingDay : Nat) :=
  triplicate && correctClerk && ownerCopy && retained && decide (filingDay ≤ 30)
theorem vaccineCopy : dog330 true true true true 30 = true ∧ dog330 true false true true 1 = false ∧
    dog330 true true true true 31 = false := by decide
def board365 (assessment contacts : Nat) := decide (assessment ≤ 3 ∧ contacts ≤ 3)
theorem bothBegun (x y : Nat) : board365 x y = true ↔ max x y ≤ 3 := by
  simp [board365]; omega
def petition400 (complied written : Bool) (days : Nat) :=
  complied && written && decide (days ≤ 7)
theorem emergencyReview : petition400 false true 1 = false ∧ petition400 true true 7 = true ∧
    petition400 true true 8 = false := by decide
def notice410 (emergencyRepair : Bool) (hours : Option Nat) :=
  emergencyRepair || hours.any (· ≥ 48)
theorem noNotice : notice410 true none = true ∧ notice410 false (some 47) = false ∧
    notice410 false (some 48) = true := by decide
def visits425 (working : Bool) (shiftEnd : Nat) :=
  if working then (min shiftEnd 1080, max (shiftEnd + 240) 1350) else (600,1350)
theorem floorVisits (t : Nat) :
    (visits425 true t).1 ≤ 1080 ∧ 1350 ≤ (visits425 true t).2 ∧
    t+240 ≤ (visits425 true t).2 := by
  simp [visits425]; omega
def bedding450 (betweenResidents continuous needed : Bool) (months : Nat) :=
  betweenResidents || (continuous && (needed || decide (3 ≤ months)))
def bedding451 (betweenUsers continuous needed : Bool) (months : Nat) :=
  (betweenUsers,continuous && (needed || decide (3 ≤ months)))
theorem blankets : bedding450 true false false 1 = true ∧ bedding451 true false false 1 = (true,false) ∧
    bedding450 false true true 1 = true ∧ bedding451 false true false 3 = (false,true) ∧
    bedding450 false true false 2 = false := by decide
def expiration726 (reachedStart beforeAnniversary interveningFinding : Bool) :=
  reachedStart && beforeAnniversary && !interveningFinding
theorem oneYear : expiration726 true true false = true ∧ expiration726 true true true = false ∧
    expiration726 true false false = false := by decide
def extension910 (noncompliant reasonsWritten : Bool) (grant : Option Nat) : Option Nat := do
  let extra ← grant
  if noncompliant && reasonsWritten && decide (extra ≤ 60) then some (180+extra) else none
theorem outerLimit (a b : Bool) (duration finalDay : Nat)
    (h : extension910 a b (some duration) = some finalDay) : finalDay ≤ 240 := by
  simp [extension910] at h
  omega
def disclosure970 (committee speaker consultant : Bool) (tailYears : Nat) :=
  committee && (speaker || consultant) && decide (tailYears < 2)
theorem consultantTail : disclosure970 true false true 1 = true ∧
    disclosure970 true true false 2 = false ∧ disclosure970 false true true 0 = false := by decide
end MA.HealthRegs
#print axioms MA.HealthRegs.everyViolation
#print axioms MA.HealthRegs.cardiacWindow
#print axioms MA.HealthRegs.inquiryScope
#print axioms MA.HealthRegs.separateBranch
#print axioms MA.HealthRegs.marchSplit
#print axioms MA.HealthRegs.specialTraining
#print axioms MA.HealthRegs.exposureClock
#print axioms MA.HealthRegs.recordBoundary
#print axioms MA.HealthRegs.reviewJoint
#print axioms MA.HealthRegs.schoolGrace
#print axioms MA.HealthRegs.namingShift
#print axioms MA.HealthRegs.thresholdPayer
#print axioms MA.HealthRegs.vendingOverlap
#print axioms MA.HealthRegs.lateResolution
#print axioms MA.HealthRegs.startChange
#print axioms MA.HealthRegs.vaccineCopy
#print axioms MA.HealthRegs.bothBegun
#print axioms MA.HealthRegs.emergencyReview
#print axioms MA.HealthRegs.noNotice
#print axioms MA.HealthRegs.floorVisits
#print axioms MA.HealthRegs.blankets
#print axioms MA.HealthRegs.oneYear
#print axioms MA.HealthRegs.outerLimit
#print axioms MA.HealthRegs.consultantTail
