import Std
namespace MA.TradeRegs

-- 515 CMR. Administrative processes only.
def recordNotice (found discrepancy reasons returnMail : Bool) (days : Nat) : Option Bool :=
  if !found || discrepancy then some (reasons && returnMail && decide (days ≤ 30)) else none
theorem discrepancyRoute : recordNotice true true true true 30 = some true ∧
    recordNotice true false true true 30 = none ∧ recordNotice false false true true 31 = some false := by decide
def captainExam (rankYears uniformYears : Nat) := decide (2 ≤ rankYears ∧ 15 ≤ uniformYears)
def lieutenantExam (sergeant uniformYears : Nat) := decide (1 ≤ sergeant ∧ 8 ≤ uniformYears)
theorem serviceDistinct : captainExam 1 15 = false ∧ captainExam 2 15 = true ∧
    lieutenantExam 1 8 = true ∧ lieutenantExam 0 12 = false := by decide
def photo (months : Nat) (colorPassport signed sealed : Bool) :=
  decide (months ≤ 12) && colorPassport && signed && sealed
theorem sworn : photo 12 true true true = true ∧ photo 13 true true true = false ∧
    photo 1 true true false = false := by decide
def instructorTerm (years : Nat) (revoked : Bool) := decide (years < 10) && !revoked
theorem earlierRevocation : instructorTerm 9 true = false ∧ instructorTerm 9 false = true ∧
    instructorTerm 10 false = false := by decide
def specialFees (months : Nat) (appeal finalJudgment : Bool) :=
  decide (18 < months) || (appeal && finalJudgment)
theorem interim : specialFees 18 false true = false ∧ specialFees 19 false false = true ∧
    specialFees 1 true true = true := by decide
def candidate (age : Nat) (citizen employed : Bool) := decide (19 ≤ age) && citizen && employed
theorem agencyEmployee : candidate 18 true true = false ∧ candidate 19 true false = false ∧
    candidate 19 true true = true := by decide
def separation (years : Nat) (probationCompleted serviceDisability : Bool) :=
  decide (10 ≤ years) || (probationCompleted && serviceDisability)
theorem disability : separation 9 true true = true ∧ separation 9 false true = false ∧
    separation 10 false false = true := by decide
def retain (related custody parole probation : Bool) :=
  related && (custody || parole || probation)
theorem paroleOnly : retain true false true false = true ∧ retain true false false true = true ∧
    retain false true false false = false := by decide
def toll (businessDays : Nat) (written dueDate forms : Bool) :=
  decide (businessDays = 30) && written && dueDate && forms
theorem limitedEvidence : toll 30 true true true = true ∧ toll 30 true false true = false ∧
    toll 29 true true true = false := by decide
def promotion (captain investigation discretion : Bool) (years : Nat) :=
  (captain && decide (15 ≤ years) && (!investigation || discretion), investigation && discretion)
theorem memorandum : promotion true true false 15 = (false,false) ∧
    promotion true true true 15 = (true,true) ∧ promotion true false false 14 = (false,false) := by decide

-- 522 CMR. Scope tests, not equipment instructions.
def papers (days : Nat) (eachCity : Bool) := eachCity && decide (10 ≤ days)
theorem publication : papers 10 true = true ∧ papers 9 true = false ∧ papers 12 false = false := by decide
inductive Activity where | manufacture | construction | inspection | installation | other deriving DecidableEq
def materials (covered listed : Bool) (work : Activity) :=
  covered && listed && (work == .manufacture || work == .construction)
def qualifications (covered listed : Bool) := covered && listed
def atomicScope (covered atomic listed : Bool) (work : Activity) :=
  covered && atomic && listed && (work == .construction || work == .inspection || work == .installation)
theorem listedInspection : materials true true .inspection = false ∧ qualifications true true = true ∧
    atomicScope true true true .inspection = true ∧ atomicScope true false true .inspection = false ∧
    materials true true .construction = true := by decide
def glassScope (covered glass listedActivity storage : Bool) :=
  covered && glass && listedActivity && storage
theorem reportScope : glassScope true true true false = false ∧ glassScope true true true true = true := by decide
def waiver (routine unavailable granted company owner documented : Bool) :=
  routine && unavailable && granted && company && owner && documented
theorem twoWitnesses : waiver true true true true false true = false ∧
    waiver true true false true true true = false ∧ waiver true true true true true true = true := by decide
def boiler16 (listed : Bool) (rating : Nat) := listed && decide (12500000 ≤ rating)
theorem rated : boiler16 true 12499999 = false ∧ boiler16 true 12500000 = true ∧
    boiler16 false 12500000 = false := by decide
inductive Piping where | power | process | other deriving DecidableEq
def edition : Piping → Option (Nat × Nat)
  | .power => some (1,2014)
  | .process => some (3,2020)
  | .other => none
theorem incorporated : edition .power = some (1,2014) ∧ edition .process = some (3,2020) ∧
    edition .power ≠ edition .process := by decide
def unitDuration (minutes : Nat) (approved : Bool) := approved || decide (120 ≤ minutes)
theorem shortUnit : unitDuration 119 false = false ∧ unitDuration 119 true = true ∧
    unitDuration 120 false = true := by decide
def relocation (specialReading hot withinYear withinThree : Bool) :=
  if hot then withinThree && (specialReading || withinYear) else withinYear
theorem competingInterpretations (one three : Bool) :
    relocation true true one three ≠ relocation false true one three ↔ three ∧ ¬ one := by
  cases one <;> cases three <;> decide
def designation (days : Nat) (form letter : Bool) := decide (days ≤ 7) && form && letter
theorem appointment : designation 7 true true = true ∧ designation 8 true true = false ∧
    designation 0 true false = false := by decide
def interval (exempt steam man hand : Bool) : Option Nat :=
  if exempt then none else if steam then (if man && hand then some 1 else none)
  else if man || hand then some 3 else none
theorem internalReview : interval false false true false = some 3 ∧
    interval false true true false = none ∧ interval false true true true = some 1 ∧
    interval true true true true = none := by decide
def tanks (criteria excluded : Bool) (individualVolume : Nat) :=
  criteria && !excluded && decide (1000 < individualVolume)
theorem noAggregation : tanks true false 600 = false ∧ tanks true false 1000 = false ∧
    tanks true false 1200 = true ∧ tanks true true 1200 = false := by decide
def reporting (days : Nat) (form orders : Bool) := form && orders && decide (days ≤ 14)
theorem agencyReport : reporting 14 true true = true ∧ reporting 15 true true = false ∧
    reporting 2 true false = false := by decide
end MA.TradeRegs
#print axioms MA.TradeRegs.discrepancyRoute
#print axioms MA.TradeRegs.serviceDistinct
#print axioms MA.TradeRegs.sworn
#print axioms MA.TradeRegs.earlierRevocation
#print axioms MA.TradeRegs.interim
#print axioms MA.TradeRegs.agencyEmployee
#print axioms MA.TradeRegs.disability
#print axioms MA.TradeRegs.paroleOnly
#print axioms MA.TradeRegs.limitedEvidence
#print axioms MA.TradeRegs.memorandum
#print axioms MA.TradeRegs.publication
#print axioms MA.TradeRegs.listedInspection
#print axioms MA.TradeRegs.reportScope
#print axioms MA.TradeRegs.twoWitnesses
#print axioms MA.TradeRegs.rated
#print axioms MA.TradeRegs.incorporated
#print axioms MA.TradeRegs.shortUnit
#print axioms MA.TradeRegs.competingInterpretations
#print axioms MA.TradeRegs.appointment
#print axioms MA.TradeRegs.internalReview
#print axioms MA.TradeRegs.noAggregation
#print axioms MA.TradeRegs.agencyReport
