import Std
namespace MA.TradeRegs

-- 237 CMR
def clockMinutes (hours : Nat) := 60*hours
def classes (total core supplementary : Nat) (approved : Bool) :=
  approved && decide (21 ≤ total ∧ 15 ≤ core ∧ 6 ≤ supplementary)
theorem renewalHours : clockMinutes 21 = 1260 ∧ classes 21 14 7 true = false ∧
    classes 21 15 6 true = true ∧ classes 21 15 6 false = false := by decide
def master (years : Nat) (active satisfactory : Bool) := active && satisfactory && decide (1 ≤ years)
theorem experience : master 1 false true = false ∧ master 1 true true = true := by decide
def examinations (first second : Nat) := decide (70 ≤ first ∧ 70 ≤ second)
theorem averageFails : examinations 69 100 = false ∧ examinations 70 70 = true := by decide
def reciprocal (outState equivalent writtenPrivilege : Bool) := outState && equivalent && writtenPrivilege
theorem noEntitlement : reciprocal true true false = false ∧ reciprocal true true true = true := by decide
def contact (name mailing legalAddress written : Bool) (days : Nat) :=
  (name || mailing || legalAddress) && (!written || decide (10 < days))
theorem addressAlone : contact false false true true 11 = true ∧
    contact true false false true 10 = false ∧ contact false true false false 0 = true := by decide
def employment (years : Nat) (accurate requested inspect copy : Bool) :=
  accurate && decide (9 ≤ years) && (!requested || (inspect && copy))
theorem copying : employment 9 true true true false = false ∧
    employment 9 true false false false = true ∧ employment 8 true true true true = false := by decide
def journeyman (hours : Nat) (dc ac otherObjectives : Bool) :=
  decide (600 ≤ hours) && dc && ac && otherObjectives
theorem requiredGoals : journeyman 620 true false true = false ∧ journeyman 600 true true true = true := by decide
def insurance (cancelled interrupted : Bool) (notice : Option Nat) :=
  (cancelled || interrupted) && !(notice.any (· ≤ 5))
theorem interruption : insurance false true none = true ∧ insurance false true (some 5) = false ∧
    insurance true false (some 6) = true := by decide
-- 240 CMR
def primaryStudent (practice : Nat) (legOnly : Bool) := decide (practice < 100) && !legOnly
theorem primaryEnd : primaryStudent 99 false = true ∧ primaryStudent 100 false = false ∧
    primaryStudent 20 true = false := by decide
def education (initial : Bool) (current focus : Nat) := initial || decide (10 ≤ current ∧ 3 ≤ focus)
theorem cycle : education true 0 0 = true ∧ education false 10 2 = false ∧
    education false 9 3 = false ∧ education false 10 3 = true := by decide
def cosmetology (training : Nat) (approved passed : Bool) :=
  approved && passed && decide (1000 ≤ training)
def barber (training : Nat) (approved passed filed fees exam : Bool) :=
  approved && passed && filed && fees && exam && decide (1000 ≤ training)
theorem applicationStage : cosmetology 1000 true true = true ∧ cosmetology 999 true true = false ∧
    barber 1000 true true true true false = false ∧ barber 1000 true true true true true = true := by decide
def salon (lead : Nat) (newApplication fees approved : Bool) :=
  (decide (30 ≤ lead),newApplication && fees && approved)
theorem sale : salon 30 true false true = (true,false) ∧ salon 29 true true true = (false,true) := by decide
def clinic (n : Nat) := max 100 (20*n)
def seminar (n : Nat) := 20*n
theorem differentFloor (n : Nat) : clinic n > seminar n ↔ n < 5 := by
  unfold clinic seminar; omega
def bond (students : Nat) := if students ≤ 24 then 10000 else 20000
theorem oneStudent : bond 25 = 2*bond 24 := by decide
def nails (licensedCosmetology location transfer : Bool) : Option Bool :=
  if licensedCosmetology then none else some (location && !transfer)
theorem nailSchool : nails true false false = none ∧ nails false true true = some false ∧
    nails false true false = some true := by decide
def newOffice (lead : Nat) (form inspected approved : Bool) :=
  decide (30 ≤ lead) && form && inspected && approved
theorem branchOffice : newOffice 30 true true false = false ∧ newOffice 30 true true true = true ∧
    newOffice 29 true true true = false := by decide
end MA.TradeRegs
#print axioms MA.TradeRegs.renewalHours
#print axioms MA.TradeRegs.experience
#print axioms MA.TradeRegs.averageFails
#print axioms MA.TradeRegs.noEntitlement
#print axioms MA.TradeRegs.addressAlone
#print axioms MA.TradeRegs.copying
#print axioms MA.TradeRegs.requiredGoals
#print axioms MA.TradeRegs.interruption
#print axioms MA.TradeRegs.primaryEnd
#print axioms MA.TradeRegs.cycle
#print axioms MA.TradeRegs.applicationStage
#print axioms MA.TradeRegs.sale
#print axioms MA.TradeRegs.differentFloor
#print axioms MA.TradeRegs.oneStudent
#print axioms MA.TradeRegs.nailSchool
#print axioms MA.TradeRegs.branchOffice
