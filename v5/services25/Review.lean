import Std
namespace MA.Services25
-- 502 CMR. Review and granting a petition are separate events.
def petition (interested addressed selfSign agentSign clearText : Bool) :=
  interested && addressed && (selfSign || agentSign) && clearText
def initialReview (days : Nat) (considered decidedWhether : Bool) :=
  considered && decidedWhether && decide (days ≤ 60)
theorem marshalPetition : petition true true false true true ∧
    ¬ petition true true false false true ∧ initialReview 60 true true ∧
    ¬ initialReview 59 true false ∧ ¬ initialReview 61 true true := by decide
def removal (removed dismantled demolished form : Bool) (days : Nat) :=
  (removed || dismantled || demolished) && !(form && decide (days ≤ 7))
theorem removalNotice : ¬ removal true false false true 7 ∧
    removal false true false false 6 ∧ removal false false true true 8 ∧
    ¬ removal false false false false 10 := by decide

-- 503. Board initiative and post-meeting hearing duty do not coincide.
def fixHearing (publicMeeting advisable : Bool) := publicMeeting && advisable
theorem meeting : fixHearing true true ∧ ¬ fixHearing true false ∧
    ¬ fixHearing false true := by decide
def grant (rollover priorOrConcurrentWithdrawal : Bool) (facilities requested eligible : Nat) :=
  (!rollover || priorOrConcurrentWithdrawal) && decide (facilities = 1 ∧ 2*requested ≤ eligible)
theorem grantBound (m : Nat) : grant true true 1 m (2*m+1) ∧
    ¬ grant true true 1 (m+1) (2*m+1) ∧ ¬ grant true false 1 m (2*m+1) ∧
    ¬ grant false false 2 m (2*m+1) := by simp [grant];omega

-- Statutory base schedule, ten-thousandths of a cent before any rounding.
def delivery (rate gallons : Nat) := rate*gallons
def annual (qualifyingTanks : Nat) := 25000*qualifyingTanks
def advanceCharge (tanks : Nat) (_closed passedThrough : Bool) (charged : Nat) :=
  !passedThrough && decide (charged = annual tanks)
theorem distinctFees (g h r n : Nat) :
    delivery r (g+h) = delivery r g + delivery r h ∧
    advanceCharge n true false (annual n) ∧ ¬ advanceCharge n false true (annual n) ∧
    ¬ advanceCharge (n+1) true false (annual n) := by simp [delivery,Nat.mul_add,advanceCharge,annual]
-- Civil disclosure under 505 CMR 1.04. Give literal effect to the family-specific wording.
def civil (shown order heard suspicious controlled familyClear statement : Bool) :=
  shown && order && heard && (!(suspicious && controlled) || familyClear) && statement
theorem civilGap (s c : Bool) :
    ¬ civil true true true s c false true ↔ s ∧ c := by cases s <;> cases c <;> decide
def cremation (claimed priorWriting exam cleared goodCause : Bool) :=
  (claimed && priorWriting && exam && cleared,goodCause)
theorem waiverPower : cremation true false true true true = (false,true) ∧
    cremation true true true false true = (false,true) ∧
    cremation true true true true false = (true,false) := by decide
inductive Sample where | fluid | nonFluidSample | other
def elapsed (days years : Nat) : Sample → Bool
  | .fluid => decide (90 ≤ days)
  | .nonFluidSample => decide (3 ≤ years)
  | .other => decide (30 ≤ days)
def discretionary (s : Sample) (days years : Nat) (timelyRequest order prosecution : Bool) :=
  elapsed days years s && !timelyRequest && !order && !prosecution
theorem hold (d : Nat) :
    (discretionary .other d 0 false false false ∧
      ¬ discretionary .fluid d 0 false false false) ↔ 30 ≤ d ∧ d < 90 := by
  simp [discretionary,elapsed]
theorem override (s : Sample) (d y : Nat) (t : Bool) :
    ¬ discretionary s d y t false true ∧ ¬ discretionary s d y t true false ∧
    ¬ discretionary .nonFluidSample 900 2 false false false := by simp [discretionary,elapsed]
def consent (priorWritten : Bool) (specialMonths : Option Nat) (age : Nat) :=
  priorWritten && decide (age < specialMonths.getD 36)
theorem specifiedPeriod : consent true none 35 ∧ ¬ consent true none 36 ∧
    consent true (some 40) 36 ∧ ¬ consent false (some 40) 1 := by decide
end MA.Services25
#print axioms MA.Services25.marshalPetition
#print axioms MA.Services25.removalNotice
#print axioms MA.Services25.meeting
#print axioms MA.Services25.grantBound
#print axioms MA.Services25.distinctFees
#print axioms MA.Services25.civilGap
#print axioms MA.Services25.waiverPower
#print axioms MA.Services25.hold
#print axioms MA.Services25.override
#print axioms MA.Services25.specifiedPeriod
