import Std
namespace MA.Succession
def supplement (displaced : Bool) := !displaced
inductive Standard where | preponderance deriving DecidableEq
def standard (contested : Bool) := if contested then some Standard.preponderance else none
def passesIntestate (effectiveWillDisposition modified : Bool) := !effectiveWillDisposition && !modified
def disclaim (expresslyExcluded survives : Bool) := expresslyExcluded && survives

-- Money units are integer cents in, quarter cents out. No intermediate rounding.
inductive Descendants where | absent | allShared | someNotShared deriving DecidableEq
structure Family where
 spouse : Bool := true
 descendants : Descendants := .absent
 survivingParent : Bool := false
 otherSpouseDescendants : Bool := false
 deriving DecidableEq
def share4 (f : Family) (estate : Nat) : Nat :=
 if !f.spouse then 0 else
 match f.descendants with
 | .absent => if f.survivingParent then 4 * min estate 20000000 + 3 * (estate - 20000000) else 4 * estate
 | .allShared => if f.otherSpouseDescendants then 4 * min estate 10000000 + 2 * (estate - 10000000) else 4 * estate
 | .someNotShared => 4 * min estate 10000000 + 2 * (estate - 10000000)
def residue4 (f : Family) (e : Nat) := 4*e - share4 f e
-- Literal universal quantification over an empty set would also trigger paragraph (1)(ii).
def vacuousFull (f : Family) :=
 f.spouse && f.descendants != .someNotShared && !f.otherSpouseDescendants
def survivesParent : Family := {survivingParent := true}
theorem proofStandard : standard true = some .preponderance ∧ standard false = none := by decide
theorem priority : ¬ supplement true ∧ disclaim true true := by decide
theorem bounds (f : Family) (e : Nat) : share4 f e ≤ 4 * e := by
 unfold share4
 split
 · omega
 split <;> (try split) <;> omega
theorem conserved (f : Family) (e : Nat) : share4 f e + residue4 f e = 4*e := by
 have := bounds f e
 unfold residue4
 omega
theorem parentConflict (e : Nat) : vacuousFull survivesParent = true ∧
 (4 * e ≠ share4 survivesParent e ↔ 20000000 < e) := by
 constructor
 · decide
 change 4 * e ≠ 4 * min e 20000000 + 3 * (e - 20000000) ↔ _
 omega
theorem pennyWitness : residue4 survivesParent 20000001 = 1 := by decide
theorem dollarWitness : residue4 survivesParent 20000100 = 100 := by decide
theorem spouseOnlyDescendant : share4 {otherSpouseDescendants := true} 20000100 = 80000400 := by decide
theorem blended : share4 {descendants := .allShared,otherSpouseDescendants := true} 10000100 = 40000200 := by decide
theorem monotone (f : Family) (a b : Nat) (h : a ≤ b) : share4 f a ≤ share4 f b := by
 unfold share4
 split
 · omega
 cases f.descendants <;> simp only <;> (try split) <;> omega

inductive Destination where
 | descendants | parents | parentalLine | equalKin | commonwealth | legacy
 deriving DecidableEq
def priorityGroup (descendant parent parentalDesc kin veteranDiedMember : Bool) :=
 if descendant then Destination.descendants else if parent then .parents else
 if parentalDesc then .parentalLine else if kin then .equalKin else
 if veteranDiedMember then .legacy else .commonwealth
def prefer (degreeA degreeB ancestorA ancestorB : Nat) :=
 decide (degreeA < degreeB ∨ (degreeA = degreeB ∧ ancestorA < ancestorB))
def bloodShare (_half : Bool) (otherwise : Nat) := otherwise
def afterborn (gestating : Bool) (hours : Nat) := gestating && decide (120 ≤ hours)
def alienBar (_self _through : Bool) := false
def dowerOrCurtesy := false
def debtMayCharge (ownDebt debtorSurvives : Bool) := ownDebt && debtorSurvives
def twoLines (a b : Nat) := max a b
theorem parentFirst : priorityGroup false true true true true = .parents := by decide
theorem defaultEstate : priorityGroup false false false false false = .commonwealth ∧
 priorityGroup false false false false true = .legacy := by decide
theorem nearest : prefer 4 4 2 3 ∧ ¬ prefer 5 4 1 2 := by decide
theorem halfBlood (n : Nat) : bloodShare true n = bloodShare false n := rfl
theorem hourBoundary : afterborn true 120 ∧ ¬ afterborn true 119 := by decide
theorem noAlienExclusion (x y : Bool) : alienBar x y = false := rfl
theorem noLegacyEstate : dowerOrCurtesy = false := rfl
theorem noDescendantCharge : ¬ debtMayCharge false false := by decide
theorem noDouble (a b : Nat) (ha : 0 < a) (hb : 0 < b) : twoLines a b < a + b := by
 unfold twoLines; omega


#print axioms MA.Succession.proofStandard
#print axioms MA.Succession.priority
#print axioms MA.Succession.bounds
#print axioms MA.Succession.conserved
#print axioms MA.Succession.parentConflict
#print axioms MA.Succession.pennyWitness
#print axioms MA.Succession.dollarWitness
#print axioms MA.Succession.spouseOnlyDescendant
#print axioms MA.Succession.blended
#print axioms MA.Succession.monotone
#print axioms MA.Succession.parentFirst
#print axioms MA.Succession.defaultEstate
#print axioms MA.Succession.nearest
#print axioms MA.Succession.halfBlood
#print axioms MA.Succession.hourBoundary
#print axioms MA.Succession.noAlienExclusion
#print axioms MA.Succession.noLegacyEstate
#print axioms MA.Succession.noDescendantCharge
#print axioms MA.Succession.noDouble
end MA.Succession
