import Succession
namespace MA.Succession

-- Rational numbers as pairs. Inputs to allocate are prefiltered surviving lines.
structure Portion where
 num : Nat
 den : Nat
 deriving DecidableEq
def divide (x : Portion) (n : Nat) := Portion.mk x.num (x.den * n)
def scale (x : Portion) (k : Nat) := Portion.mk (x.num * k) x.den
def equivalent (x y : Portion) := x.den > 0 ∧ y.den > 0 ∧ x.num*y.den = y.num*x.den
structure Generation where
 living : Nat
 deadWithLivingLine : Nat
 deriving DecidableEq
def perGeneration : List Generation → Portion → Option (List (Nat × Portion))
 | [],p => if p.num == 0 then some [] else none
 | g::t,p =>
   if p.den == 0 then none else
   if g.living == 0 then perGeneration t p else
   let unit := divide p (g.living + g.deadWithLivingLine)
   let pooled := scale unit g.deadWithLivingLine
   if g.deadWithLivingLine == 0 then some [(g.living,unit)]
   else (perGeneration t pooled).map fun rest => (g.living,unit)::rest

theorem pooling : perGeneration [⟨1,2⟩,⟨3,0⟩] ⟨900,1⟩ =
 some [(1,⟨900,3⟩),(3,⟨1800,9⟩)] := by decide
theorem skipGeneration : perGeneration [⟨0,2⟩,⟨3,0⟩] ⟨900,1⟩ = some [(3,⟨900,3⟩)] := by decide
theorem missing : perGeneration [⟨1,1⟩] ⟨100,1⟩ = none := by decide
theorem pooledIdentity (num living dead : Nat) :
 num*living + num*dead = num*(living+dead) := (Nat.mul_add _ _ _).symm
theorem noDeadLineShare : equivalent ⟨1800,9⟩ ⟨200,1⟩ ∧ ¬ equivalent ⟨1800,9⟩ ⟨300,1⟩ := by unfold equivalent; decide

def qualifiesAdvance (intestate heirAtDeath contemporaneous donorSays recipientAcknowledges : Bool) :=
 intestate && heirAtDeath && ((contemporaneous && donorSays) || recipientAcknowledges)
def advanceValue (stated : Option Nat) (atGift : Nat) := stated.getD atGift
def extraDue (share advanced : Nat) := share - advanced
def advanceRemainder (estate advanced : Nat) := estate - advanced
def chargeRepresentatives (predeceasedLineal receivingDescendants : Bool) (value count : Nat) :=
 if predeceasedLineal && receivingDescendants && count > 0 then some (Portion.mk value count) else none
theorem writing : qualifiesAdvance true true false false true ∧ ¬ qualifiesAdvance true true false true false := by decide
theorem binding : advanceValue (some 70) 100 = 70 ∧ advanceValue none 100 = 100 := by decide
theorem noClawback (s a : Nat) (h : s ≤ a) : extraDue s a = 0 := Nat.sub_eq_zero_of_le h
theorem giftNotDebt : chargeRepresentatives true true 500 2 = some ⟨500,2⟩ ∧ ¬ debtMayCharge false false := by decide

inductive Path where | noGrant | intestateValue | equalPool | checkFacts deriving DecidableEq
structure Child where
 omitted : Bool := true
 afterBornOrAdopted : Bool := true
 mistakenDeathOnly : Bool := false
 shownIntentional : Bool := false
 outsideTransfer : Bool := false
 substitutionProved : Bool := false
 livingAtWill : Nat := 0
 beneficiaries : Nat := 0
 toOtherParentSubstantiallyAll : Bool := false
 otherParentSurvives : Bool := false
 otherParentEntitled : Bool := false
def exceptionB (x : Child) := x.shownIntentional || (x.outsideTransfer && x.substitutionProved)
def otherParent (x : Child) := x.toOtherParentSubstantiallyAll && x.otherParentSurvives && x.otherParentEntitled
def path302 (x : Child) :=
 if !x.omitted || !(x.afterBornOrAdopted || x.mistakenDeathOnly) || exceptionB x then Path.noGrant
 else if x.beneficiaries > x.livingAtWill then .checkFacts
 else if x.livingAtWill == 0 then (if otherParent x then .noGrant else .intestateValue)
 else if x.beneficiaries > 0 then .equalPool else .noGrant
def realPropertyGate (realty registryClaim withinYear : Bool) := !realty || (registryClaim && withinYear)
def poolShare (devisedToChildren beneficiaries eligibleOmissions : Nat) :=
 if beneficiaries > 0 && eligibleOmissions > 0 then
   some (Portion.mk devisedToChildren (beneficiaries + eligibleOmissions)) else none
def reducedGift (gift originalCount addedCount : Nat) :=
 Portion.mk (gift*originalCount) (originalCount+addedCount)
def failedDevise (antiLapse residuary : Bool) (beneficiaries : Nat) :=
 if antiLapse then none else if !residuary then some true else if beneficiaries ≥ 2 then some false else none
def defaultAbate (contraryOrder frustratesPurpose specialRule : Bool) :=
 !(contraryOrder || frustratesPurpose || specialRule)
def chargedSplit (general security : Nat) := (min general security,general - security)
def reduceOrder (need intestate residue general specific : Nat) :=
 (intestate - need, residue - (need - intestate), general - (need - intestate - residue),
 specific - (need - intestate - residue - general))

theorem equivalentOmission : path302 {afterBornOrAdopted := false,mistakenDeathOnly := true} = .intestateValue := by decide
theorem needsEvidence : path302 {outsideTransfer := true} = .intestateValue ∧
 path302 {outsideTransfer := true,substitutionProved := true} = .noGrant := by decide
theorem survivalGate : path302 {toOtherParentSubstantiallyAll := true,otherParentEntitled := true} = .intestateValue := by decide
theorem cappedPool : path302 {livingAtWill := 4,beneficiaries := 2} = .equalPool ∧
 poolShare 1500 2 1 = some ⟨1500,3⟩ := by decide
theorem reduced : reducedGift 1200 2 1 = ⟨2400,3⟩ ∧ reducedGift 300 2 1 = ⟨600,3⟩ := by decide
theorem realty : ¬ realPropertyGate true true false ∧ realPropertyGate false false false := by decide
theorem antiLapse : failedDevise true false 2 = none ∧ failedDevise false false 1 = some true := by decide
theorem abate : reduceOrder 95 10 25 30 70 = (0,0,0,40) ∧ ¬ defaultAbate true false false := by decide
theorem charging (x y : Nat) : (chargedSplit x y).1 + (chargedSplit x y).2 = x := by simp [chargedSplit]; omega


#print axioms MA.Succession.pooling
#print axioms MA.Succession.skipGeneration
#print axioms MA.Succession.missing
#print axioms MA.Succession.pooledIdentity
#print axioms MA.Succession.noDeadLineShare
#print axioms MA.Succession.writing
#print axioms MA.Succession.binding
#print axioms MA.Succession.noClawback
#print axioms MA.Succession.giftNotDebt
#print axioms MA.Succession.equivalentOmission
#print axioms MA.Succession.needsEvidence
#print axioms MA.Succession.survivalGate
#print axioms MA.Succession.cappedPool
#print axioms MA.Succession.reduced
#print axioms MA.Succession.realty
#print axioms MA.Succession.antiLapse
#print axioms MA.Succession.abate
#print axioms MA.Succession.charging
end MA.Succession
