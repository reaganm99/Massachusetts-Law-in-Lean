import Std
namespace MA.TransportRegs

-- 523 CMR. The outputs are individual regulatory gates, not event approvals.
def applies5 (licenseRequired sanctioned professional onlyAmateur onlyProfessional : Bool) :=
  licenseRequired && sanctioned && (if professional then !onlyAmateur else !onlyProfessional)
def residual17 (licenseRequired expresslyCovered : Bool) := licenseRequired && !expresslyCovered
theorem residualCoverage : applies5 true true false false false = true ∧
    applies5 true true false false true = false ∧ residual17 true false = true ∧
    residual17 true true = false := by decide
def duration6 (combatant suspended revoked : Bool) (eventsUsed months : Nat) :=
  !suspended && !revoked && (if combatant then decide (eventsUsed = 0) else decide (months < 12))
def credential8 (cardCurrent licenseCurrent : Bool) := cardCurrent && licenseCurrent
theorem identificationSeparate : duration6 true false false 1 1 = false ∧
    duration6 false false false 1 1 = true ∧ credential8 true false = false := by decide
def medical7 (appointed medical : Nat) (majority : Bool) :=
  majority && decide (3 ≤ appointed ∧ medical = appointed)
theorem everyMember : medical7 4 3 true = false ∧ medical7 3 3 true = true ∧ medical7 3 3 false = false := by decide
inductive Agreement where
  | amateurBar | mandatoryRefusal | discretionaryRefusal | neither
  deriving DecidableEq
def manager9 (amateur compliant : Bool) (leadHours months : Nat) : Agreement :=
  if amateur then .amateurBar
  else if 36 < months then .mandatoryRefusal
  else if leadHours < 72 || !compliant then .discretionaryRefusal else .neither
theorem contractStrength : manager9 false true 71 36 = .discretionaryRefusal ∧
    manager9 false true 71 37 = .mandatoryRefusal ∧ manager9 true true 72 36 = .amateurBar ∧
    manager9 false true 72 36 = .neither := by decide
def bond10 (amount : Nat) (filed executed sureties conditions : Bool) :=
  decide (amount = 50000) && filed && executed && sureties && conditions
theorem surety : bond10 50000 true true false true = false ∧ bond10 50000 true true true true = true := by decide
def excluded11 (collected complimentary : Nat) := min complimentary (15*collected / 100)
theorem ticketLimit (n c : Nat) : 100*excluded11 n c ≤ 15*n := by unfold excluded11; omega
theorem fractionalTickets : excluded11 19 4 = 2 ∧ excluded11 20 4 = 3 := by decide
def ready12 (ambulance localOnly topTransport alsUnavailable : Bool) (als top : Nat) :=
  (ambulance || (localOnly && topTransport)) &&
  (decide (2 ≤ als) || (alsUnavailable && decide (2 ≤ top)))
theorem localException : ready12 false true true false 2 0 = true ∧
    ready12 false false true false 2 0 = false ∧ ready12 true false false true 0 2 = true ∧
    ready12 true false false false 1 2 = false := by decide
def weigh13 (personal approved : Bool) (hours : Nat) :=
  personal && approved && decide (hours ≤ 36)
theorem officialScale : weigh13 true true 36 = true ∧ weigh13 false true 24 = false ∧
    weigh13 true true 37 = false := by decide
def rest14 (mma override : Bool) (rounds : Nat) : Option Nat :=
  if override then none else if mma then some (4*rounds)
  else if rounds = 0 || rounds > 12 then none
  else some (if rounds ≤ 4 then 4 else if rounds ≤ 6 then 7 else if rounds ≤ 8 then 14
             else if rounds ≤ 10 then 21 else 30)
theorem restSchedule : rest14 false false 4 = some 4 ∧ rest14 false false 5 = some 7 ∧
    rest14 true false 5 = some 20 ∧ rest14 false false 11 = some 30 ∧ rest14 false true 11 = none := by decide
inductive Verdict where | left | right | draw deriving DecidableEq
def winner15 (a b c : Verdict) : Verdict :=
  if a = b ∨ a = c then a else if b = c then b else .draw
theorem majority (a b : Verdict) : winner15 a b b = b ∧ winner15 a b a = a := by
  cases a <;> cases b <;> decide
theorem noMajority : winner15 .left .right .draw = .draw := by decide
def ordinary16 (override : Bool) (rounds minutes rest : Nat) : Option Bool :=
  if override then none else some (decide (rounds ≤ 3 ∧ minutes = 5 ∧ rest = 1))
def ordinary23 (override amateur title fiveRounds : Bool) (rounds minutes rest : Nat) : Option Bool :=
  if override then none else some (decide (rounds = (if title || (!amateur && fiveRounds) then 5 else 3) ∧
    minutes = (if amateur then 2 else 3) ∧ rest = 1))
theorem separateFormats : ordinary16 false 3 5 1 = some true ∧ ordinary16 false 5 5 1 = some false ∧
    ordinary23 false true true false 5 2 1 = some true ∧
    ordinary23 false true false true 5 2 1 = some false ∧ ordinary23 true true false true 5 2 1 = none := by decide
def application19 (fileDate program : Nat) := decide (fileDate+10 ≤ program)
theorem amateurLead (day : Nat) : application19 day (day+10) = true ∧
    application19 day (day+9) = false := by simp [application19]
def penalty20 (licensedRequired covered : Bool) (violations : Nat) : Option Nat :=
  if licensedRequired && covered then some (2000*violations) else none
theorem perViolation (n : Nat) : penalty20 true true (n+1) = some (2000*n + 2000) ∧
    penalty20 false true n = none := by simp [penalty20,Nat.mul_add]
def complaint21 (selfInitiated written form withinYear : Bool) :=
  selfInitiated || (written && form && withinYear)
theorem commissionOrigin : complaint21 true false false false = true ∧
    complaint21 false true true false = false ∧ complaint21 false true true true = true := by decide
def rank22 (resident boxer alreadyRanked : Bool) (listed inState six four : Nat) :=
  !alreadyRanked && decide (listed < 10) &&
  (resident || decide ((if boxer then 2 else 4) ≤ inState)) &&
  (!boxer || decide (2 ≤ six ∨ 3 ≤ four))
theorem boxingGate : rank22 false true false 9 2 1 3 = true ∧ rank22 false false false 9 2 0 0 = false ∧
    rank22 true true false 9 5 1 2 = false ∧ rank22 true false false 10 5 0 0 = false := by decide
end MA.TransportRegs
#print axioms MA.TransportRegs.residualCoverage
#print axioms MA.TransportRegs.identificationSeparate
#print axioms MA.TransportRegs.everyMember
#print axioms MA.TransportRegs.contractStrength
#print axioms MA.TransportRegs.surety
#print axioms MA.TransportRegs.ticketLimit
#print axioms MA.TransportRegs.fractionalTickets
#print axioms MA.TransportRegs.localException
#print axioms MA.TransportRegs.officialScale
#print axioms MA.TransportRegs.restSchedule
#print axioms MA.TransportRegs.majority
#print axioms MA.TransportRegs.noMajority
#print axioms MA.TransportRegs.separateFormats
#print axioms MA.TransportRegs.amateurLead
#print axioms MA.TransportRegs.perViolation
#print axioms MA.TransportRegs.commissionOrigin
#print axioms MA.TransportRegs.boxingGate
