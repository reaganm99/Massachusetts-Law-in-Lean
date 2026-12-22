import Std
namespace MA.LicenseRegs
def dentalTime (limited : Bool) (n minutes : Nat) :=
  decide ((if limited then 20 else 40) ≤ n ∧ n*50 ≤ minutes)
theorem clinicalTime (n m : Nat) (h : dentalTime false n m) : 2000 ≤ m ∧ dentalTime true n m := by
  simp [dentalTime] at *; omega
def history (months : Nat) (afterExam health impairments : Bool) :=
  afterExam && health && impairments && decide (months ≤ 12)
theorem statement : history 12 true true true ∧ ¬ history 13 true true true ∧
    ¬ history 10 true true false := by decide
def collaboration (license trained : Bool) (fullYears hours : Nat) (written dentist agency : Bool) :=
  (license && trained && decide (3 ≤ fullYears ∨ 4500 ≤ hours),written && (dentist || agency))
theorem separateAgreement : collaboration true true 2 4500 false true false = (true,false) ∧
    collaboration true true 3 4300 true false true = (true,true) := by decide
def overdueDeath (during resulting : Bool) (elapsed : Nat) :=
  (during || resulting) && decide (24 < elapsed)
theorem resultLater : overdueDeath false true 25 ∧ ¬ overdueDeath false false 25 ∧
    ¬ overdueDeath true false 24 := by decide
def closing (days : Nat) (writing service records : Bool) :=
  writing && service && records && decide (days ≤ 30)
theorem disposition : closing 30 true true true ∧ ¬ closing 29 true true false := by decide
def answer (claims signedResponse legalWriting : Bool) (days : Nat) :=
  if claims then legalWriting else signedResponse && decide (days ≤ 21)
theorem privilege : answer true false true 14 ∧ ¬ answer true false false 14 ∧
    ¬ answer false true true 22 := by decide
def callMeeting (request : Bool) (count elapsed : Nat) :=
  request && decide (3 ≤ count ∧ 14 < elapsed)
theorem lateCall : callMeeting true 3 15 ∧ ¬ callMeeting false 3 15 ∧ ¬ callMeeting true 2 15 := by decide
def nextReview (scheduled : Bool) (lead : Nat) := !scheduled || decide (lead < 60)
theorem earlyReview (n : Nat) (h : 60 ≤ n) : nextReview false n ∧ ¬ nextReview true n := by
  simp [nextReview,h]
def renewal (newPeriod : Bool) (total admin : Nat) :=
  decide (12 ≤ total) && (!newPeriod || decide (3 ≤ admin))
theorem changed (n a : Nat) : (renewal false n a ∧ ¬ renewal true n a) ↔ 12 ≤ n ∧ a < 3 := by
  simp [renewal];omega
def restart (passedAll : Bool) (months : Nat) := !passedAll || decide (60 < months)
theorem retake : restart true 61 ∧ restart false 60 ∧ ¬ restart true 60 := by decide
def order (copy description personal attorney complete : Bool) (days : Nat) :=
  (copy || description,(personal || attorney) && complete && decide (days ≤ 10))
theorem modes : order false true false true true 10 = (true,true) ∧
    order true false true false false 8 = (true,false) := by decide
def medical (age : Nat) (moral pre med2 med3 post2 post3 : Bool) :=
  decide (18 ≤ age) && moral && pre && (med2 || med3) && (post2 || post3)
theorem splitPaths : medical 18 true true true false false true ∧
    ¬ medical 20 true true true true false false := by decide
def recheck (ordinary : Bool) (months : Nat) : Option Bool :=
  if ordinary then some (decide (24 < months)) else none
theorem temporary : recheck true 25 = some true ∧ recheck false 25 = none ∧
    recheck true 24 = some false := by decide
def board (filled present voting yes : Nat) :=
  decide (filled < 2*present ∧ voting < 2*yes)
theorem abstention : board 7 4 3 2 ∧ ¬ board 7 4 4 2 ∧ ¬ board 8 4 3 2 := by decide
def supervisor (active full prior panel sub : Bool) := active && full && prior && (panel || sub)
theorem beforeIssue : supervisor true true true false true ∧ ¬ supervisor true true false true true := by decide
end MA.LicenseRegs
#print axioms MA.LicenseRegs.clinicalTime
#print axioms MA.LicenseRegs.statement
#print axioms MA.LicenseRegs.separateAgreement
#print axioms MA.LicenseRegs.resultLater
#print axioms MA.LicenseRegs.disposition
#print axioms MA.LicenseRegs.privilege
#print axioms MA.LicenseRegs.lateCall
#print axioms MA.LicenseRegs.earlyReview
#print axioms MA.LicenseRegs.changed
#print axioms MA.LicenseRegs.retake
#print axioms MA.LicenseRegs.modes
#print axioms MA.LicenseRegs.splitPaths
#print axioms MA.LicenseRegs.temporary
#print axioms MA.LicenseRegs.abstention
#print axioms MA.LicenseRegs.beforeIssue
