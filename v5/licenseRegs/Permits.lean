import Std
namespace MA.LicenseRegs
def preceptor (current onsite approved : Bool) (years : Nat) :=
  current && decide (5 ≤ years) && (onsite || approved)
theorem locationOnly : preceptor true false true 5 ∧ ¬ preceptor true false true 4 ∧
    ¬ preceptor true false false 6 := by decide
def selfStudy (certificate : Bool) (score : Nat) :=
  !certificate || decide (75 ≤ score)
theorem certificateRule : selfStudy true 75 ∧ ¬ selfStudy true 74 ∧ selfStudy false 74 := by decide
def misuseTitle (identified current : Bool) := identified && !current
theorem designation : misuseTitle true false ∧ ¬ misuseTitle false false ∧ ¬ misuseTitle true true := by decide
def consecutive (longest : Nat) := decide (50 ≤ longest)
theorem fragmented : ¬ consecutive (max 25 25) ∧ consecutive 50 := by decide
def optometry (age : Nat) (character graduate proof : Bool) :=
  decide (18 ≤ age) && character && graduate && proof
theorem graduateEvidence : optometry 18 true true true ∧ ¬ optometry 20 true true false ∧
    ¬ optometry 18 true false true := by decide
def retainUntil (ageAtVisit : Nat) := max (ageAtVisit+7) 18
theorem minority (age : Nat) : age + 7 < retainUntil age ↔ age < 11 := by
  unfold retainUntil; omega
def summaryPath (beyond writing : Bool) (annual days : Nat) :=
  beyond && writing && decide (annual ≤ 12 ∧ days ≤ 45)
theorem payor : summaryPath true true 12 45 ∧ ¬ summaryPath true true 13 2 ∧
    ¬ summaryPath true true 2 46 := by decide
def affiliation (majority adequate : Bool) := majority && adequate
theorem supervisionFinding : affiliation true true ∧ ¬ affiliation true false ∧
    ¬ affiliation false true := by decide
def interrupted (cancel other : Bool) (business : Nat) :=
  (cancel || other) && decide (5 < business)
theorem coverage : interrupted false true 6 ∧ ¬ interrupted true false 5 ∧
    ¬ interrupted false false 7 := by decide
end MA.LicenseRegs
#print axioms MA.LicenseRegs.locationOnly
#print axioms MA.LicenseRegs.certificateRule
#print axioms MA.LicenseRegs.designation
#print axioms MA.LicenseRegs.fragmented
#print axioms MA.LicenseRegs.graduateEvidence
#print axioms MA.LicenseRegs.minority
#print axioms MA.LicenseRegs.payor
#print axioms MA.LicenseRegs.supervisionFinding
#print axioms MA.LicenseRegs.coverage
