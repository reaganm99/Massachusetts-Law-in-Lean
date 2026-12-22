import Std
namespace MA.Services25
-- 761 CMR. All portfolio amounts in cents. No rounding applied.
def commitment (requested principal : Nat) :=
  decide (25000000 ≤ requested ∧ requested ≤ 250000000 ∧ requested % 5000000 = 0 ∧
    10*requested = 9*principal)
theorem exactGrid (r p : Nat) (h : commitment r p) : r % 45000000 = 0 ∧
    45000000 ≤ r ∧ r ≤ 225000000 := by simp [commitment] at h; omega
theorem attainable : commitment 45000000 50000000 ∧ commitment 225000000 250000000 := by decide
def findings (lowGap moderateGap alleviation appropriate : Bool) :=
  lowGap && moderateGap && alleviation && appropriate
def affordable (housing income : Nat) := decide (4*housing ≤ income)
theorem affordability (n : Nat) : affordable n (4*n) ∧ ¬ affordable (n+1) (4*n) ∧
    ¬ findings true false true true ∧ findings true true true true := by
  simp [affordable,findings]
def audit (form uniform : Bool) (fromFiscalEnd : Nat) :=
  form && uniform && decide (fromFiscalEnd ≤ 90)
theorem fiscal : audit true true 90 ∧ ¬ audit true true 91 ∧ ¬ audit false true 10 := by decide

def value (rehab : Bool) (price appraisal improved : Nat) :=
  if rehab then improved else min price appraisal
def limits (principal property : Nat) (publicCover privateCover : Bool) :=
  decide (20*principal ≤ 19*property) &&
    (decide (5*principal ≤ 4*property) || publicCover || privateCover)
theorem coverInterval (p v : Nat) :
    (limits p v true false ∧ ¬ limits p v false false) ↔
      4*v < 5*p ∧ 20*p ≤ 19*v := by simp [limits];omega
theorem rehabilitation : ¬ limits 9600 (value false 10000 12500 12000) true true ∧
    limits 9600 (value true 10000 12500 12000) false false := by decide
-- 21.41 and .42 are approximate normal ratios. This is a reference calculation only.
def counted (support : Bool) (remaining amount : Nat) :=
  if (if support then 12 ≤ remaining else 12 < remaining) then amount else 0
def ratios (stable loan escrow dues debt : Nat) :=
  let housing := loan+escrow+dues
  (decide (4*housing ≤ stable),decide (20*(housing+debt) ≤ 7*stable))
theorem twelfthMonth :
    ratios 10000 1800 400 300 (counted true 12 1001) = (true,false) ∧
    ratios 10000 1800 400 300 (counted false 12 1001) = (true,true) ∧
    ratios 10000 1800 400 301 0 = (false,true) := by decide

def charge (days amount fee : Nat) (contract prohibitedMethod foreclosed : Bool) :=
  contract && !prohibitedMethod && !foreclosed && decide (15 < days ∧ 25*fee ≤ amount)
def remaining (cash interest principal escrow : Nat) := cash-interest-principal-escrow
def allocated (cash interest principal escrow fee : Nat) :=
  min fee (remaining cash interest principal escrow)
theorem finalPriority (cash i p e f : Nat) (h : 0 < f) :
    (allocated cash i p e f = f ↔ i+p+e+f ≤ cash) := by unfold allocated remaining; omega
theorem separatePayment : charge 16 10000 400 true false false ∧
    ¬ charge 15 10000 400 true false false ∧ ¬ charge 16 10000 401 true false false ∧
    ¬ charge 16 10000 400 true true false ∧ ¬ charge 16 10000 400 true false true ∧
    allocated 10000 2000 7000 1000 400 = 0 := by decide
def neighborhood (submitted willing sufficient otherLoans codes services support participation : Bool) :=
  (submitted || willing) && sufficient && otherLoans && codes && services && support && participation
theorem communityInput :
    neighborhood false true true true true true true true ∧
    ¬ neighborhood true true true true true true true false ∧
    ¬ neighborhood true false true false true true true true := by decide
end MA.Services25
#print axioms MA.Services25.exactGrid
#print axioms MA.Services25.attainable
#print axioms MA.Services25.affordability
#print axioms MA.Services25.fiscal
#print axioms MA.Services25.coverInterval
#print axioms MA.Services25.rehabilitation
#print axioms MA.Services25.twelfthMonth
#print axioms MA.Services25.finalPriority
#print axioms MA.Services25.separatePayment
#print axioms MA.Services25.communityInput
