import Std
namespace MA.TransportRegs

-- 333 CMR. Administrative review, due dates, eligibility and payment only.
def perDiem2 (whole fractions expenses : Nat) := 50 * (whole+fractions) + expenses
theorem partDay (w p e : Nat) : perDiem2 w (p+1) e = perDiem2 w p e + 50 := by
  unfold perDiem2; omega
def meetings3 (march : Bool) (others : Nat) (chair : Bool) (requesters : Nat) :=
  (march && decide (3 ≤ others), chair || decide (2 ≤ requesters))
theorem callIndependent : meetings3 true 3 false 2 = (true,true) ∧
    meetings3 true 2 true 1 = (false,true) ∧ meetings3 true 3 false 1 = (true,false) := by decide
def terms4 (consecutive : Nat) := (3*consecutive,decide (consecutive ≤ 3))
theorem termsCap : terms4 3 = (9,true) ∧ terms4 4 = (12,false) := by decide
def fee7 (agency : Bool) (permits : Nat) := if agency then 0 else 25*permits
theorem publicWaiver (n : Nat) : fee7 true n = 0 ∧ fee7 false (n+1) = fee7 false n + 25 := by
  simp [fee7,Nat.mul_add]
def carry8 (expiry : Nat) (notified : Option Nat) :=
  match notified with
  | none => expiry+90
  | some d => min (expiry+90) d
theorem noLonger (e d : Nat) : carry8 e (some d) ≤ d ∧ carry8 e (some d) ≤ carry8 e none := by
  simp [carry8]; omega
def dealer9 (ageAtExam : Nat) (written oralNeeded oral : Bool) :=
  decide (18 ≤ ageAtExam) && written && (!oralNeeded || oral)
theorem examRequirements : dealer9 18 true false false = true ∧ dealer9 18 true true false = false ∧
    dealer9 17 true true true = false := by decide
def review10 (years : Nat) (requested produced : Bool) :=
  decide (3 ≤ years) && (!requested || produced)
theorem recordAccess : review10 3 true false = false ∧ review10 3 false false = true ∧
    review10 2 true true = false := by decide
def appeal11 (aggrieved : Bool) (delivered received : Nat) :=
  aggrieved && decide (delivered ≤ received ∧ received ≤ delivered + 21)
theorem receiptControls : appeal11 true 0 21 = true ∧ appeal11 true 0 22 = false ∧
    appeal11 false 0 1 = false := by decide
def consultation12 (environment health : Nat) (available : Bool) :=
  available && decide (environment ≤ 15 ∧ health ≤ 15)
theorem dualReferral : consultation12 1 16 true = false ∧ consultation12 15 15 true = true ∧
    consultation12 1 2 false = false := by decide
def exclusion13 (receipt day last : Nat) := decide (receipt + 14 ≤ day ∧ day ≤ last)
theorem lateRequest (received last : Nat) (h : last < received + 14) (day : Nat) :
    exclusion13 received day last = false := by simp [exclusion13]; omega
def older14 (age : Nat) (special : Bool) := decide (age ≤ 14) || (special && decide (age ≤ 21))
theorem extendedAge (age : Nat) : older14 age true ≠ older14 age false ↔ 15 ≤ age ∧ age ≤ 21 := by
  by_cases h : age ≤ 14
  · simp [older14,h]; omega
  · simp [older14,h]; omega
end MA.TransportRegs
#print axioms MA.TransportRegs.partDay
#print axioms MA.TransportRegs.callIndependent
#print axioms MA.TransportRegs.termsCap
#print axioms MA.TransportRegs.publicWaiver
#print axioms MA.TransportRegs.noLonger
#print axioms MA.TransportRegs.examRequirements
#print axioms MA.TransportRegs.recordAccess
#print axioms MA.TransportRegs.receiptControls
#print axioms MA.TransportRegs.dualReferral
#print axioms MA.TransportRegs.lateRequest
#print axioms MA.TransportRegs.extendedAge
