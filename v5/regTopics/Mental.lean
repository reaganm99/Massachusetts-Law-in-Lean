import Std
namespace MA.RegTopics

/-- 104 CMR 25.04. Timeline after initiating day. Each item is true on a
    business day. For short periods count only business days, for longer
    periods keep the nominal deadline or roll forward. -/
def businessDue : Nat → List Bool → Option Nat
  | 0, _ => some 0
  | _+1, [] => none
  | n+1, b::bs => (businessDue (if b then n else n+1) bs).map Nat.succ
termination_by structural _ days => days
def due (n : Nat) (calendar : List Bool) :=
  if n < 7 then businessDue n calendar else
    (businessDue 1 (calendar.drop (n-1))).map (fun t => n-1+t)
theorem longerEarlier :
    due 6 [true,false,false,true,true,true,true,true] = some 8 ∧
    due 7 [true,false,false,true,true,true,true,true] = some 7 := by decide
theorem carryHoliday : due 7 [true,true,true,true,false,false,false,true] = some 8 := by decide

/-- 104 CMR 26.03(1)(e), ordinary composition gate; 110 CMR 15.02
    also counts political subdivision employees. -/
def advisory (members stateEmployees deptEmployees : Nat) :=
  decide (deptEmployees = 0 ∧ stateEmployees * 3 ≤ members)
def areaBoard (members publicEmployees deptEmployees : Nat) :=
  decide (members = 21 ∧ publicEmployees ≤ 7 ∧ deptEmployees = 0)
theorem equalAtTwentyOne (n d : Nat) : advisory 21 n d = areaBoard 21 n d := by
  have h : (d = 0 ∧ n * 3 ≤ 21) ↔ (21 = 21 ∧ n ≤ 7 ∧ d = 0) := by omega
  exact decide_eq_decide.mpr h
theorem categoriesDiffer : advisory 21 7 0 = true ∧ areaBoard 21 8 0 = false ∧
    areaBoard 21 7 1 = false := by decide

/-- 104 CMR 27.11(2), notice recipients. -/
def reviewNotice (authorizedRep knowingObjection : Bool) :=
  (authorizedRep, !authorizedRep && !knowingObjection)
theorem nearestRelative :
    reviewNotice false false = (false,true) ∧ reviewNotice false true = (false,false) ∧
    reviewNotice true false = (true,false) := by decide

/-- 104 CMR 28.08 and 30.02. Distinguish protection from affirmative
    authority to restrict. -/
def propertyProtection (statusException chapter30 prohibited courtOrder imminentSerious : Bool) :=
  !(statusException || chapter30 || prohibited || courtOrder || imminentSerious)
def storage (taken receipt safe : Bool) := !taken || (receipt && safe)
def fundProtection (operated contracted minor authorizedRep fundsAuthority : Bool) :=
  (operated || contracted) && !(minor || (authorizedRep && fundsAuthority))
theorem safetyNotReceipt : propertyProtection false false false false true = false ∧
    storage true false true = false := by decide
theorem specificAuthority :
    fundProtection false true false true false = true ∧ fundProtection false true false true true = false := by decide

/-- 104 CMR 29.02. Definition only within Chapter 29. -/
def adult29 (age : Nat) := decide (22 ≤ age)
theorem boundary29 (n : Nat) : (adult29 n = false ∧ adult29 (n+1) = true) ↔ n = 21 := by
  simp [adult29]
  omega

/-- 104 CMR 31.06. Referral to investigators does not transfer the IRB's
    research decision authority. -/
def complaint31 (merit immediateRisk falls3204 : Bool) := (merit, immediateRisk, falls3204)
def irbRetained (_referred : Bool) := true
theorem parallelReview : complaint31 true false true = (true,false,true) ∧
    irbRetained true = true := by decide

/-- 104 CMR 32.05. Order discretionary, log required once ordered. -/
def mayOrder (withinComplaint significant : Bool) := !withinComplaint && significant
def compliant32 (ordered publicNumber investigated reportReceived decision : Bool) :=
  (!ordered || (publicNumber && investigated)) && (!reportReceived || decision)
theorem noAutomaticOrder : mayOrder false true = true ∧ compliant32 false false false false false = true ∧
    compliant32 true false true false false = false ∧ compliant32 true true true true false = false := by decide

/-- 104 CMR 33.05(1),(6). Negative appeal rule is restricted to the
    named types, no converse claim for other determinations. -/
inductive Adverse where
  | terminateCandidate | supervisorRevocation | mentorRevocation | other
  deriving DecidableEq
def excluded33 (x : Adverse) := x != .other
def mayEndCandidate (covered goodCause : Bool) := covered && goodCause
theorem candidateNotOfficer : excluded33 .terminateCandidate = true ∧ excluded33 .mentorRevocation = true ∧
    excluded33 .other = false ∧ mayEndCandidate true false = false := by decide


def adultDefault (age : Nat) := decide (age ≥ 18)
theorem localAge (a : Nat) :
    (adultDefault a ≠ adult29 a) ↔ (18 ≤ a ∧ a < 22) := by
  unfold adultDefault adult29
  by_cases h : a ≥ 22
  · have t : a ≥ 18 := by omega
    simp [t,h]
  · simp [h]
    omega

end MA.RegTopics
#print axioms MA.RegTopics.longerEarlier
#print axioms MA.RegTopics.carryHoliday
#print axioms MA.RegTopics.equalAtTwentyOne
#print axioms MA.RegTopics.categoriesDiffer
#print axioms MA.RegTopics.nearestRelative
#print axioms MA.RegTopics.safetyNotReceipt
#print axioms MA.RegTopics.specificAuthority
#print axioms MA.RegTopics.boundary29
#print axioms MA.RegTopics.parallelReview
#print axioms MA.RegTopics.noAutomaticOrder
#print axioms MA.RegTopics.candidateNotOfficer
#print axioms MA.RegTopics.localAge
