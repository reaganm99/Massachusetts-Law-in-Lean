import Proceedings
namespace MA.Testimony

-- Quantities in whole months and whole dollars. Capital classification external.
inductive Place where | none | unspecified | jail | house | state | life deriving BEq
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
def term (s : Sentence) (p : Place) (n : Nat) :=
  s.place == p && 0 < s.months && s.months ≤ n
def money (s : Sentence) (lo hi : Nat) := lo ≤ s.fine && s.fine ≤ hi
def onlyMoney (s : Sentence) (lo hi : Nat) :=
  s.place == .none && s.months == 0 && money s lo hi
def menu (s : Sentence) (custody : Bool) (lo hi : Nat) (both := true) :=
  onlyMoney s lo hi || (custody && (s.fine == 0 || (both && money s lo hi)))
def stateOnly (s : Sentence) (m : Nat) := term s .state m && s.fine == 0
def perjuryPenalty (capitalTrial : Bool) (s : Sentence) :=
  if capitalTrial then s.fine == 0 &&
    ((s.place == .life && s.months == 0) ||
     (s.place == .state && s.months > 0 && s.months % 12 == 0))
  else stateOnly s 240 || menu s (term s .jail 30) 1 1000
def briberyPenalty (mixedEligible similarAbsentProven exercise : Bool) (s : Sentence) :=
  stateOnly s 60 || (term s .jail 12 && money s 1 1000) ||
   (mixedEligible && similarAbsentProven && exercise &&
    (onlyMoney s 1 1000 || (term s .jail 12 && s.fine == 0)))
def intimidatePenalty (aggravated : Bool) (s : Sentence) :=
  menu s (term s .house 30 || term s .state (if aggravated then 240 else 120))
    (if aggravated then 1 else 1000) (if aggravated then 10000 else 5000)
def evidencePenalty (criminal : Bool) (s : Sentence) :=
  menu s (term s .house 30 || term s .jail 30 || term s .state (if criminal then 120 else 60))
    1 (if criminal then 25000 else 10000)

def rowPenalty (n : Nat) (s : Sentence) :=
  match n with
  | 1855 | 1859 => perjuryPenalty true s
  | 1856 | 1857 | 1858 => perjuryPenalty false s
  | 1860 => stateOnly s 60 || (term s .jail 12 && s.fine == 0)
  | 1861 | 1862 => menu s (term s .unspecified 12) 1 1000
  | 1863 => menu s (term s .unspecified 12) 1 500 false
  | 1864 => menu s (term s .jail 2 || term s .house 2) 50 200
  | 1865 | 1872 => briberyPenalty false false false s
  | 1866 => menu s (term s .unspecified 12) 1 5000
  | 1867 => intimidatePenalty false s
  | 1868 => menu s (term s .jail 12 || term s .house 12) 1 1000
  | 1869 => menu s (term s .house 30 || term s .state 60) 1 5000
  | 1870 => evidencePenalty false s
  | 1871 => evidencePenalty true s
  | 1873 => menu s (term s .unspecified 1) 1 200
  | _ => false

-- A finite ordinary state sentence with a house alternative. Not a mandatory term.
def statutoryPair (aggravated : Bool) (lo hi : Nat) : Prop :=
  12 ≤ lo ∧ lo < hi ∧ hi ≤ (if aggravated then 240 else 120)
def listPair (lo hi : Nat) : Prop := 30 ≤ lo ∧ lo < hi ∧ hi ≤ 120

theorem gap (lo hi : Nat) :
    statutoryPair false lo hi ∧ ¬ listPair lo hi ↔
      12 ≤ lo ∧ lo < 30 ∧ lo < hi ∧ hi ≤ 120 := by
  simp only [listPair,statutoryPair,Bool.false_eq_true,↓reduceIte]
  omega
theorem reverseIncluded (lo hi : Nat) : listPair lo hi → statutoryPair false lo hi := by
  simp only [listPair,statutoryPair,Bool.false_eq_true,↓reduceIte]
  omega
theorem highMaximum :
    statutoryPair true 30 121 ∧ ¬ listPair 30 121 ∧ ¬ statutoryPair false 30 121 := by
  unfold statutoryPair listPair
  decide
theorem aggravatedFineFloor :
    intimidatePenalty true ⟨.none,0,999⟩ = true ∧
    intimidatePenalty false ⟨.none,0,999⟩ = false ∧
    intimidatePenalty false ⟨.none,0,1000⟩ = true := by decide
theorem placeMismatch :
    intimidatePenalty false ⟨.jail,12,0⟩ = false ∧
    intimidatePenalty false ⟨.house,12,0⟩ = true ∧
    evidencePenalty false ⟨.jail,12,0⟩ = true := by decide
theorem routeCombined :
    perjuryPenalty false ⟨.jail,30,1000⟩ = true ∧
    perjuryPenalty false ⟨.state,240,1000⟩ = false ∧
    perjuryPenalty true ⟨.state,252,0⟩ = true ∧ perjuryPenalty false ⟨.state,252,0⟩ = false := by decide
theorem serviceNoJoint : rowPenalty 1863 ⟨.unspecified,12,500⟩ = false ∧
    rowPenalty 1862 ⟨.unspecified,12,500⟩ = true := by decide
theorem appointmentFloor : rowPenalty 1864 ⟨.jail,2,49⟩ = false ∧
    rowPenalty 1864 ⟨.jail,2,50⟩ = true ∧ rowPenalty 1864 ⟨.jail,2,0⟩ = true := by decide
theorem conditionalLocal : briberyPenalty true true false ⟨.jail,12,0⟩ = false ∧
    briberyPenalty true true true ⟨.jail,12,0⟩ = true ∧
    briberyPenalty false false false ⟨.jail,12,1⟩ = true := by decide
theorem ordinaryVsCriminal : evidencePenalty false ⟨.state,61,10001⟩ = false ∧
    evidencePenalty true ⟨.state,61,10001⟩ = true ∧ evidencePenalty true ⟨.state,121,0⟩ = false := by decide

#print axioms MA.Testimony.gap
#print axioms MA.Testimony.reverseIncluded
#print axioms MA.Testimony.highMaximum
#print axioms MA.Testimony.aggravatedFineFloor
#print axioms MA.Testimony.placeMismatch
#print axioms MA.Testimony.routeCombined
#print axioms MA.Testimony.serviceNoJoint
#print axioms MA.Testimony.appointmentFloor
#print axioms MA.Testimony.conditionalLocal
#print axioms MA.Testimony.ordinaryVsCriminal
end MA.Testimony
