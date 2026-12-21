import Std
namespace MA.TransportRegs

-- 540 CMR. Conditions limited to the subsections identified in register.txt.
def part2 (privateCar individual : Bool) (business total : Nat) :=
  privateCar && individual && decide (0 < total ∧ 5*business ≤ 2*total)
theorem partTime : part2 true true 40 100 = true ∧ part2 true true 41 100 = false ∧
    part2 true false 40 100 = false := by decide
-- Show that the two rounded descriptions of the site slope do not agree exactly.
def metric3 (slope : Nat) := decide (slope ≤ 40)
def customary3 (slope : Nat) := decide (24*slope ≤ 1000)
theorem inconsistentUnits (m : Nat) : metric3 m ≠ customary3 m ↔ m = 41 := by
  simp [metric3,customary3]; omega
def first4 (registered presented : Nat) := decide (registered ≤ presented ∧ presented ≤ registered+7)
theorem registrationOrigin : first4 10 17 = true ∧ first4 10 18 = false ∧ first4 10 9 = false := by decide
def title5 (yearsAgreement : Nat) (exception : Bool) : Option Nat :=
  if exception then none else some (max 5 yearsAgreement)
theorem dealerTerm : title5 4 false = some 5 ∧ title5 7 false = some 7 ∧ title5 7 true = none := by decide
def change6 (front rear : Nat) (impaired : Bool) :=
  impaired || decide (front+2 < rear ∨ rear+2 < front)
theorem height : change6 14 12 false = false ∧ change6 12 15 false = true ∧
    change6 12 12 true = true := by decide
def pupil7 (passenger waiver : Bool) (weight seats : Nat) :=
  passenger && decide (weight ≤ 10000) && (decide (seats ≤ 10) || (waiver && decide (seats = 11)))
def inspect21 (passenger waiver : Bool) (weight builtSeats : Nat) :=
  !passenger || decide (10000 < weight) || (!waiver && decide (10 < builtSeats))
theorem noRemovedSeats : pupil7 true true 10000 11 = true ∧ pupil7 true true 10001 11 = false ∧
    pupil7 true true 10000 12 = false ∧ inspect21 true false 10000 11 = true ∧
    inspect21 true true 10001 11 = true := by decide
def instructor8 (years : Nat) (other : Bool) := decide (2 ≤ years) && other
theorem teaching : instructor8 2 true = true ∧ instructor8 3 false = false ∧ instructor8 1 true = false := by decide
def registrar9 (investigation : Bool) (days : Nat) : Option Bool :=
  if investigation then none else some (decide (days ≤ 10))
def refusal11 (opportunityDays decisionBusinessDays : Nat) :=
  (decide (opportunityDays ≤ 15),decide (decisionBusinessDays ≤ 10))
theorem hearingClocks : registrar9 true 11 = none ∧ registrar9 false 11 = some false ∧
    refusal11 15 11 = (true,false) ∧ refusal11 16 10 = (false,true) := by decide
def inspect12 (vin odometer : Bool) := vin && odometer
theorem bothReadings : inspect12 true false = false ∧ inspect12 true true = true := by decide
def vehicle13 (soleMA full planMA foreignPlan validCab trip : Bool) :=
  full || (if soleMA then planMA else (foreignPlan && validCab) || trip)
theorem soleBase : vehicle13 true false false true true true = false ∧
    vehicle13 true false true false false false = true ∧ vehicle13 false false false true true false = true ∧
    vehicle13 false false false true false false = false := by decide
def intrastate14 (onlyLocal initialAfter hazardous : Bool) :=
  (onlyLocal, onlyLocal && !initialAfter && !hazardous)
theorem exemptions : intrastate14 true true false = (true,false) ∧
    intrastate14 true false true = (true,false) ∧ intrastate14 true false false = (true,true) := by decide
def origin15 (firstAlternative secondAlternative subtypeB subtypeC : Bool) :=
  (firstAlternative || secondAlternative) && subtypeB && subtypeC
theorem originPaper : origin15 false true true true = true ∧ origin15 true true false true = false := by decide
def repair16 (length width vehicleLength vehicleWidth : Nat) (enclosed neat dedicated : Bool) :=
  enclosed && neat && dedicated && decide (vehicleLength+10 ≤ length ∧ vehicleWidth+5 ≤ width)
theorem independentWidths : repair16 40 11 20 7 true true true = false ∧
    repair16 30 12 20 7 true true true = true := by decide
def placard17 (diagnosis requiresHelp : Bool) (uninterruptedFeet : Nat) :=
  diagnosis && (requiresHelp || decide (uninterruptedFeet < 200))
theorem alternatives : placard17 true false 200 = false ∧ placard17 true false 199 = true ∧
    placard17 true true 250 = true := by decide
def registration18 (nameAddress ownership corporateMinority closure franchiseEnd : Bool) :=
  nameAddress || (ownership && !corporateMinority) || closure || franchiseEnd
def update18 (trigger writing : Bool) (days : Nat) := trigger && (!writing || decide (30 < days))
theorem minority : registration18 false true true false false = false ∧
    update18 (registration18 true true true false false) true 31 = true := by decide
def stubs19 (appraiser employer : Bool) (months : Nat) :=
  (appraiser || employer) && decide (12 ≤ months)
theorem alternativeCustodian : stubs19 false true 12 = true ∧ stubs19 true true 11 = false := by decide
def glare22 (sufficient oncoming : Bool) (measured height : Nat) :=
  (sufficient || oncoming) && decide (75 ≤ measured ∧ 42 < height)
theorem boundary22 : glare22 true true 75 42 = false ∧ glare22 true true 75 43 = true ∧
    glare22 true true 74 43 = false := by decide
def operating23 (age qualifiedMonths : Nat) (learnerOnly : Bool) :=
  !learnerOnly && decide (21 ≤ age ∧ 24 ≤ qualifiedMonths)
theorem learner : operating23 21 24 true = false ∧ operating23 21 24 false = true ∧
    operating23 20 48 false = false := by decide
def surrender24 (requested : Bool) (whenReturned : Option Nat) :=
  requested && !(whenReturned.any (· ≤ 10))
theorem nonReturn : surrender24 true none = true ∧ surrender24 true (some 10) = false ∧
    surrender24 true (some 11) = true := by decide
def service25 (previous next : Nat) := decide (previous+25 ≤ next ∧ next ≤ previous+30)
theorem serviceWindow (d : Nat) : service25 d (d+24) = false ∧ service25 d (d+25) = true ∧
    service25 d (d+30) = true ∧ service25 d (d+31) = false := by simp [service25]
def plow26 (weight : Nat) (plow hitch govtOwned govtOperated : Bool) :=
  decide (weight < 26000) && (plow || hitch) && !(govtOwned || govtOperated)
theorem publicOperation : plow26 25999 false true false false = true ∧
    plow26 25999 true false false true = false ∧ plow26 26000 true false false false = false := by decide
def school27 (known active traffic safety cost : Bool) (feet : Nat) :=
  known && active && decide (feet ≤ 100) && !(traffic || safety || cost)
theorem schoolFinding : school27 true true false false false 100 = true ∧
    school27 true true false true false 80 = false ∧ school27 true false false false false 10 = false := by decide
def tours29 (cameras sensors days : Nat) (coverage properPlacement : Bool) :=
  coverage && properPlacement && decide (4 ≤ cameras ∧ 2 ≤ sensors ∧ 30 ≤ days)
theorem retention : tours29 4 2 29 true true = false ∧ tours29 4 2 30 true true = true ∧
    tours29 5 2 30 false true = false := by decide
def tnc30 (nextAnnual anniversary : Nat) := min nextAnnual anniversary
theorem earlierOf (n a : Nat) : tnc30 n a ≤ n ∧ tnc30 n a ≤ a := by unfold tnc30; omega
end MA.TransportRegs
#print axioms MA.TransportRegs.partTime
#print axioms MA.TransportRegs.inconsistentUnits
#print axioms MA.TransportRegs.registrationOrigin
#print axioms MA.TransportRegs.dealerTerm
#print axioms MA.TransportRegs.height
#print axioms MA.TransportRegs.noRemovedSeats
#print axioms MA.TransportRegs.teaching
#print axioms MA.TransportRegs.hearingClocks
#print axioms MA.TransportRegs.bothReadings
#print axioms MA.TransportRegs.soleBase
#print axioms MA.TransportRegs.exemptions
#print axioms MA.TransportRegs.originPaper
#print axioms MA.TransportRegs.independentWidths
#print axioms MA.TransportRegs.alternatives
#print axioms MA.TransportRegs.minority
#print axioms MA.TransportRegs.alternativeCustodian
#print axioms MA.TransportRegs.boundary22
#print axioms MA.TransportRegs.learner
#print axioms MA.TransportRegs.nonReturn
#print axioms MA.TransportRegs.serviceWindow
#print axioms MA.TransportRegs.publicOperation
#print axioms MA.TransportRegs.schoolFinding
#print axioms MA.TransportRegs.retention
#print axioms MA.TransportRegs.earlierOf
