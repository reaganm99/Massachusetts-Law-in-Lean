import Std
namespace MA.Review
def copyDecision (asked nameRemoved addressRemoved otherPersonalRemoved : Bool) :=
 asked && nameRemoved && addressRemoved && otherPersonalRemoved
def establish (nonfinancial financial verified : Bool) := nonfinancial && financial && verified
def provide (worker qc administration : Bool) := (worker || qc) && administration
def changeReport (material earnedOrDeemed sameSourceEarnedReported : Bool) (changeCents : Nat) :=
 material && !(earnedOrDeemed && changeCents < 10000) && !sameSourceEarnedReported
def timely (event received days : Nat) := decide (event ≤ received ∧ received ≤ event + days)
def reschedule (scheduled contact substitute : Nat) :=
 decide (contact ≤ scheduled) && timely scheduled substitute 10
def process (file disposition date : Nat) := decide (file ≤ date ∧ date ≤ disposition)
def verifyAgain (onlyMissing : Bool) (denied submitted : Nat) := onlyMissing && timely denied submitted 30
def beginAid (first full verified : Nat) (otherStateEnd : Option Nat) :=
 let filing := min first full
 match otherStateEnd with
 | none => max filing verified
 | some t => max (t+1) (max filing verified)
def reviewFocus (financialChanges nonfinancialChanges : Bool) := financialChanges || nonfinancialChanges
def recordAction (taken entry reason : Bool) := !taken || (entry && reason)
def voucher (cashed : Bool) (request paid : Nat) := timely request paid (if cashed then 14 else 7)
def appeal (written personal authorized : Bool) (notice receipt : Nat) :=
 written && (personal || authorized) && timely notice receipt 90
def continueAid (pending withinNotice waiver presumed laterIneligible disputed : Bool) :=
 pending && withinNotice && !waiver && !(presumed && laterIneligible && disputed)
def exposed (paid upheld : Bool) := paid && upheld
def esp (statusOrParticipation adverse failure : Bool) := statusOrParticipation || (adverse && failure)
def massHealth (transport medical : Bool) := transport && medical
theorem delete : ¬ copyDecision true true true false := by decide
theorem eligibility : ¬ establish true true false ∧ provide false true true := by decide
theorem changes : changeReport true true false 10000 ∧ ¬ changeReport true true false 9999 ∧
 ¬ changeReport true true true 20000 := by decide
theorem newDate : reschedule 8 8 18 ∧ ¬ reschedule 8 9 18 ∧ ¬ reschedule 8 7 19 := by decide
theorem processWindow : process 8 20 20 ∧ ¬ process 8 20 21 := by decide
theorem verification : verifyAgain true 8 38 ∧ ¬ verifyAgain true 8 39 := by decide
theorem outOfState (a b e t : Nat) : beginAid a b e (some t) ≠ beginAid a b e none ↔
 max (min a b) e ≤ t := by simp [beginAid]; omega
theorem review : reviewFocus false true ∧ ¬ recordAction true true false := by decide
theorem clock : voucher true 10 19 ∧ ¬ voucher false 10 19 := by decide
theorem twoClocks : appeal true true false 10 40 ∧ ¬ continueAid true false false false false false := by decide
theorem presumption (p i d : Bool) : continueAid true true false p i d = false ↔ p ∧ i ∧ d := by
 cases p <;> cases i <;> cases d <;> decide
theorem recoup : exposed true true ∧ ¬ exposed false true := by decide
theorem independent : esp true false false ∧ ¬ esp false true false := by decide
theorem external : massHealth true true ∧ ¬ massHealth true false := by decide

#print axioms MA.Review.delete
#print axioms MA.Review.eligibility
#print axioms MA.Review.changes
#print axioms MA.Review.newDate
#print axioms MA.Review.processWindow
#print axioms MA.Review.verification
#print axioms MA.Review.outOfState
#print axioms MA.Review.review
#print axioms MA.Review.clock
#print axioms MA.Review.twoClocks
#print axioms MA.Review.presumption
#print axioms MA.Review.recoup
#print axioms MA.Review.independent
#print axioms MA.Review.external
end MA.Review
