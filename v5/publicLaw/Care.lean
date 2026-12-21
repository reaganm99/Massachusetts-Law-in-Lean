import Std
namespace MA.Care
def older (years : Nat) := decide (60 ≤ years)
def protectedAdult (years : Nat) (guardian conservator otherOrder : Bool) :=
 older years && (guardian || conservator || otherOrder)
inductive Action where
 | report | furnish (personal : Bool) | petition | emergency (authorized : Bool)
 | representative (protectedPerson authorizedConsent : Bool)
 | fiduciary (protectedPerson : Bool) | additional (departmentNecessary : Bool)
def enumerated (designated : Bool) (a : Action) := designated && match a with
 | .report | .petition => true
 | .furnish c | .emergency c | .fiduciary c | .additional c => c
 | .representative p c => p && c
-- Personal consent, representative authority and the refusal bar are distinct.
def permissibleRoute (years : Nat) (requested affirmative refusedOrWithdrawn representative order20 : Bool) :=
 older years && (order20 || (!refusedOrWithdrawn && (requested || affirmative || representative)))
def enjoinPetition (requestedOrConsented ongoing department agency publicGuardian : Bool) :=
 requestedOrConsented && ongoing && (department || agency || publicGuardian)
def ordinaryPetition (deptOrAgency reasonableAbuse reasonableIncapacity statedFacts : Bool) :=
 deptOrAgency && reasonableAbuse && reasonableIncapacity && statedFacts
def timing (file notice hearing : Nat) :=
 decide (file ≤ hearing ∧ hearing ≤ file + 14 ∧ notice + 5 ≤ hearing)
def representation (indigent lacksCounselCapacity counsel guardianAdLitem : Bool) :=
 (!indigent || counsel) && (!lacksCounselCapacity || guardianAdLitem)
def findings (abuse need incapacity alternateAvailableAndWilling : Bool) :=
 abuse && need && incapacity && !alternateAvailableAndWilling
def ordinaryMonths (stipulated : Option Nat) := stipulated.getD 6
def emergencyPetition (emergency deptOrAgency family caretaker reasonAbuse reasonIncapacity : Bool) :=
 emergency && (deptOrAgency || family || caretaker) && reasonAbuse && reasonIncapacity
def emergencyNotice (hours : Option Nat) (waived harmFromDelay attempted : Bool) :=
 hours.any (fun h => decide (24 ≤ h)) || (waived && harmFromDelay && attempted)
def emergencyOrder (abuse emergency incapacity necessaryOnly specified : Bool) :=
 abuse && emergency && incapacity && necessaryOnly && specified
def duration (initial extra : Nat) (necessary : Bool) :=
 decide (initial ≤ 14 ∧ extra ≤ 14) && (decide (extra = 0) || necessary)
def placement (mentalCommitment relocation noLesser : Bool) :=
 !mentalCommitment && (!relocation || noLesser)
theorem threshold : protectedAdult 60 false false true ∧ ¬ protectedAdult 59 true true true := by decide
theorem guardianAlone : ¬ enumerated true (.representative true false) := by decide
theorem withdrawn (r c g e : Bool) : permissibleRoute 60 r c true g e = e := by cases e <;> rfl
theorem interference : enjoinPetition true true false false true ∧ ¬ enjoinPetition true false false false true := by decide
theorem factsRequired : ¬ ordinaryPetition true true true false := by decide
theorem hearingWindow (f n h : Nat) (ok : timing f n h) : n ≤ f + 9 := by
 simp [timing] at ok
 omega
theorem hearings : timing 10 19 24 ∧ ¬ timing 10 20 24 ∧ ¬ timing 10 19 25 := by decide
theorem bothDuties : ¬ representation true true true false ∧ ¬ representation true true false true := by decide
theorem alternate : ¬ findings true true true true ∧ findings true true true false := by decide
theorem months : ordinaryMonths none = 6 ∧ ordinaryMonths (some 4) = 4 := by decide
theorem family : emergencyPetition true false true false true true ∧ ¬ ordinaryPetition false true true true := by decide
theorem waiver : ¬ emergencyNotice none true true false ∧ emergencyNotice none true true true := by decide
theorem limit : ¬ emergencyOrder true true true true false := by decide
theorem extension (a b : Nat) (n : Bool) (ok : duration a b n) : a + b ≤ 28 := by
 simp [duration] at ok
 omega
theorem noPooling : ¬ duration 15 13 true ∧ duration 14 14 true ∧ ¬ duration 14 14 false := by decide
theorem commitment (r n : Bool) : placement true r n = false := by rfl

#print axioms MA.Care.threshold
#print axioms MA.Care.guardianAlone
#print axioms MA.Care.withdrawn
#print axioms MA.Care.interference
#print axioms MA.Care.factsRequired
#print axioms MA.Care.hearingWindow
#print axioms MA.Care.hearings
#print axioms MA.Care.bothDuties
#print axioms MA.Care.alternate
#print axioms MA.Care.months
#print axioms MA.Care.family
#print axioms MA.Care.waiver
#print axioms MA.Care.limit
#print axioms MA.Care.extension
#print axioms MA.Care.noPooling
#print axioms MA.Care.commitment
end MA.Care
