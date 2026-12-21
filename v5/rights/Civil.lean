import Std
namespace MA.Rights
-- All amounts in whole dollars unless a function explicitly specifies cents.
-- A type with solid fields is used only for an externally established packet.
-- The venue .unstated preserves an omission in the statute.
inductive Venue where | house | jail | state | unstated deriving DecidableEq
structure Limits where
 custody : List (Venue × Nat × Nat)
 fine : Option (Nat × Nat)
 combination : Bool
 deriving DecidableEq
inductive Sentence where
 | fine (dollars : Nat)
 | custody (v : Venue) (months : Nat)
 | both (v : Venue) (months dollars : Nat)
def custodyOk (l : Limits) (v : Venue) (months : Nat) :=
 l.custody.any fun (place,lo,hi) => place == v && decide (0 < months ∧ lo ≤ months ∧ months ≤ hi)
def fineOk (l : Limits) (d : Nat) :=
 l.fine.any fun (lo,hi) => decide (0 < d ∧ lo ≤ d ∧ d ≤ hi)
def check (l : Limits) : Sentence → Bool
 | .fine d => fineOk l d
 | .custody v n => custodyOk l v n
 | .both v n d => l.combination && custodyOk l v n && fineOk l d
structure Civil where
 securedStateOrFederalRight : Bool
 freeExerciseNexus : Bool
 force : Bool
 threatenedForce : Bool
 specificIntentToDeprive : Bool
 injureIntimidateOrInterfere : Bool
 attemptedOneOfThree : Bool
 oppressOrThreaten : Bool
 actedUnderColor : Bool
def violated (x : Civil) := x.securedStateOrFederalRight && x.freeExerciseNexus &&
 (x.force || x.threatenedForce) && x.specificIntentToDeprive &&
 (x.injureIntimidateOrInterfere || x.attemptedOneOfThree || x.oppressOrThreaten)
def civilSchedule (x : Civil) (resultingBodilyInjury : Option Bool) : Option Limits :=
 if violated x then resultingBodilyInjury.map fun b =>
  if b then ⟨[(.unstated,0,120)],some (0,10000),true⟩
  else ⟨[(.unstated,0,12)],some (0,1000),true⟩
 else none
structure Medication where
 lawfulPossession : Bool
 medicallyIndicatedAndProportionedPrescribedUse : Bool
 approvedAndUsedForOpioidDisorder : Bool
 obtainedDirectlyOrProperOrder : Bool
 practitionerNecessaryInPractice : Bool
 properlyReviewedPlan : Bool
def medication (m : Medication) := m.lawfulPossession &&
 m.medicallyIndicatedAndProportionedPrescribedUse && m.approvedAndUsedForOpioidDisorder &&
 m.obtainedDirectlyOrProperOrder && m.practitionerNecessaryInPractice && m.properlyReviewedPlan
structure Condition where
 substantialMajorLifeLimit : Bool
 recordThereof : Bool
 regardedAsSuch : Bool
 treatment : Medication
 isCurrentIllegalUse : Bool
 primarilyFromAlcoholOrControlled : Bool
def general (c : Condition) :=
 (c.substantialMajorLifeLimit || c.recordThereof || c.regardedAsSuch || medication c.treatment) &&
 !c.isCurrentIllegalUse
def disability (c : Condition) := general c && !c.primarilyFromAlcoholOrControlled
inductive Motive where
 | race | color | religion | nationalOrigin | sexualOrientation | genderIdentity
 | disabilityBased (c : Condition)
 | other
def listed : Motive → Bool
 | .other => false
 | .disabilityBased c => disability c
 | _ => true
structure Bias where
 assault : Bool
 battery : Bool
 realOrPersonalDamage : Bool
 intendedToIntimidateSamePerson : Bool
 actualOrPerceivedMotivatingFactors : List Motive
def violation (x : Bias) :=
 (x.assault || x.battery || x.realOrPersonalDamage) &&
 x.intendedToIntimidateSamePerson && x.actualOrPerceivedMotivatingFactors.any listed
structure Harm where
 substantialPhysicalImpairment : Bool
 burn : Bool
 fracture : Bool
 subduralHematoma : Bool
 internalOrgan : Bool
 injuryByRepeatedHarm : Bool
def injury39 (h : Harm) :=
 h.substantialPhysicalImpairment || h.burn || h.fracture || h.subduralHematoma ||
 h.internalOrgan || h.injuryByRepeatedHarm
inductive Grade where | base | injury | armed deriving DecidableEq
def biasGrade (x : Bias) (caused : Option Harm) (armed140s121 : Option Bool) : Option Grade :=
 if !violation x then none
 else if !x.battery then some .base else do
  let h ← caused
  if !injury39 h then return .base
  if ← armed140s121 then return .armed else return .injury
def biasLimits : Grade → Limits
 | .base => ⟨[(.house,0,30)],some (0,5000),true⟩
 | .injury => ⟨[(.state,0,60)],some (0,10000),true⟩
 | .armed => ⟨[(.state,0,120),(.house,0,30)],none,false⟩
def withinRestitutionCap (lossCents amountCents : Nat) := decide (amountCents ≤ 3 * lossCents)
inductive ChargeReading where | perFineConviction | perConviction deriving DecidableEq
def surchargeDollars (how : ChargeReading) (convictions : List Bool) :=
 100 * (match how with
 | .perFineConviction => (convictions.filter id).length
 | .perConviction => convictions.length)
inductive Fund where | genocideEducation | diversityAwareness deriving DecidableEq
def destination (is39Surcharge : Bool) :=
 if is39Surcharge then Fund.diversityAwareness else .genocideEducation
def onTime (finished : Option Nat) (deadline : Nat) :=
 finished.any fun d => decide (d < deadline)

def tryOnly : Civil := ⟨true,true,false,true,true,false,true,false,false⟩
def prescription : Medication := ⟨true,true,true,true,true,true⟩
def medOnly : Condition := ⟨false,false,false,prescription,false,false⟩
def mixed : Bias := ⟨false,true,false,true,[.other,.color]⟩
def burn : Harm := ⟨false,true,false,false,false,false⟩
theorem colorIrrelevant (c : Civil) :
 violated {c with actedUnderColor:=true} = violated {c with actedUnderColor:=false} := rfl
theorem forceGate (c : Civil) : violated {c with force:=false,threatenedForce:=false} =
 false := by simp [violated]
theorem intentGate : violated tryOnly = true ∧
 violated {tryOnly with specificIntentToDeprive:=false} = false := by decide
theorem limits37 :
 (civilSchedule tryOnly (some true)).any (fun l => check l (.both .unstated 120 10000)) = true ∧
 (civilSchedule tryOnly (some false)).any (fun l => check l (.fine 1001)) = false ∧
 civilSchedule tryOnly none = none := by decide
theorem extraExclusion (c : Condition) :
 general c ≠ disability c ↔ general c = true ∧ c.primarilyFromAlcoholOrControlled = true := by
 unfold disability
 cases general c <;> cases c.primarilyFromAlcoholOrControlled <;> decide
theorem prescriptionOnly :
 disability medOnly = true ∧
 disability {medOnly with treatment:={prescription with properlyReviewedPlan:=false}} = false ∧
 disability {medOnly with isCurrentIllegalUse:=true} = false := by decide
theorem separateObjects :
 disability {medOnly with primarilyFromAlcoholOrControlled:=true} = false ∧
 general {medOnly with primarilyFromAlcoholOrControlled:=true} = true := by decide
theorem notSole : violation mixed = true ∧
 violation {mixed with actualOrPerceivedMotivatingFactors:=[.other]} = false := by decide
theorem batteryGate (x : Bias) (h : violation x = true) (k : x.battery = false)
 (harm : Option Harm) (gun : Option Bool) : biasGrade x harm gun = some .base := by
 simp [biasGrade,h,k]
theorem pureDamage :
 biasGrade {mixed with battery:=false,realOrPersonalDamage:=true} (some burn) (some true) =
 some .base ∧ biasGrade mixed (some burn) (some true) = some .armed := by decide
theorem factGap : biasGrade mixed none (some false) = none ∧
 biasGrade mixed (some burn) none = none ∧
 biasGrade mixed (some burn) (some false) = some .injury := by decide
theorem armedNoFine (n : Nat) : check (biasLimits .armed) (.fine n) = false := rfl
theorem armedAlternative :
 check (biasLimits .armed) (.custody .house 30) = true ∧
 check (biasLimits .armed) (.custody .house 31) = false ∧
 check (biasLimits .injury) (.both .state 60 10000) = true := by decide
theorem cap (v : Nat) :
 withinRestitutionCap v (v*3) = true ∧ withinRestitutionCap v (v*3+1) = false := by
 simp [withinRestitutionCap]; omega
theorem differentBases :
 surchargeDollars .perFineConviction [true,false] = 100 ∧
 surchargeDollars .perConviction [true,false] = 200 ∧ destination true ≠ destination false := by decide
theorem before : onTime (some 9) 10 = true ∧ onTime (some 10) 10 = false := by decide

#print axioms MA.Rights.colorIrrelevant
#print axioms MA.Rights.forceGate
#print axioms MA.Rights.intentGate
#print axioms MA.Rights.limits37
#print axioms MA.Rights.extraExclusion
#print axioms MA.Rights.prescriptionOnly
#print axioms MA.Rights.separateObjects
#print axioms MA.Rights.notSole
#print axioms MA.Rights.batteryGate
#print axioms MA.Rights.pureDamage
#print axioms MA.Rights.factGap
#print axioms MA.Rights.armedNoFine
#print axioms MA.Rights.armedAlternative
#print axioms MA.Rights.cap
#print axioms MA.Rights.differentBases
#print axioms MA.Rights.before
end MA.Rights
