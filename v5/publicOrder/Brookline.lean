import Std
namespace MA.PublicOrder

-- Civil dates supplied as YYYYMMDD, ages via externally computed anniversaries.
-- Only the current 2018-Act framework. No retrospective application.
structure Sale where
  date : Nat
  born : Nat
  attained18 : Nat
  attained21 : Nat
  sale : Bool
  givesWithoutSale : Bool
  stateProduct : Bool
  localProduct : Bool
  brookline : Bool
def coherent (s : Sale) :=
  s.born ≤ s.date && s.born < s.attained18 && s.attained18 < s.attained21
def transitional (s : Sale) := s.sale && s.attained18 < 20181231
def state6b (s : Sale) :=
  s.stateProduct && (s.sale || s.givesWithoutSale) && s.date < s.attained21 &&
  !transitional s
def localCohort (s : Sale) :=
  s.brookline && s.localProduct && s.sale && s.born ≥ 20000101
def localInForce (s : Sale) := localCohort s && s.date ≥ 20210827
def localEnforced (s : Sale) := localInForce s && s.date ≥ 20210927
def joined (s : Sale) : Option Bool :=
  if coherent s && s.date ≥ 20181231 then some (state6b s || localInForce s) else none

-- Fixed shared-product sale in Brookline from the enforcement date onward,
-- with additional restrictions outside these two provisions held aside.
def ageOnly (born asOf : Nat) := decide (asOf < born + 210000)
def cohort (born : Nat) := decide (20000101 ≤ born)
def both (born asOf : Nat) := ageOnly born asOf || cohort born

def stateProduct (consumptionTobaccoOrNicotine componentPartAccessory
    fdaApprovedCessation marketedAndSoldExclusively : Bool) :=
  (consumptionTobaccoOrNicotine || componentPartAccessory) &&
  !(fdaApprovedCessation && marketedAndSoldExclusively)
def sample6c (product manufacturerOrRetailer distributesOrCausesFreeSample
    commercial retailTobaccoStore22 smokingBar22 : Bool) :=
  product && manufacturerOrRetailer && distributesOrCausesFreeSample &&
    commercial && !retailTobaccoStore22 && !smokingBar22
def fine6 (priors : Nat) := if priors == 0 then 1000 else if priors == 1 then 2000 else 5000
def papers6A (sold : Bool) (age priors : Nat) : Option Nat :=
  if sold && age < 21 then some (if priors == 0 then 25 else if priors == 1 then 50 else 100)
  else none
def posting7 (retail conspicuousCopies cessationSigns : Bool) :=
  retail && !(conspicuousCopies && cessationSigns)
def removal7 (unlawfulRemoval : Bool) := if unlawfulRemoval then 10 else 0

def exampleSale : Sale :=
  ⟨20210927,20000101,20180101,20210101,true,false,true,true,true⟩
theorem effectiveNotEnforcement :
    let x := {exampleSale with date := 20210827}
    localInForce x = true ∧ localEnforced x = false ∧ localEnforced exampleSale = true := by decide
theorem boundary :
    joined exampleSale = some true ∧ state6b exampleSale = false ∧
    joined {exampleSale with born := 19991231, attained18 := 20171231, attained21 := 20201231} =
      some false := by decide
theorem sameAge :
    let later := {exampleSale with date := 20210630}
    state6b later = false ∧ joined later = some false ∧ joined exampleSale = some true := by decide
theorem jurisdiction : joined {exampleSale with brookline := false} = some false ∧
    joined {exampleSale with localProduct := false} = some false := by decide
theorem transitionBoundary :
    let x := {exampleSale with date := 20190501, born := 20001230, attained18 := 20181230, attained21 := 20211230}
    state6b x = false ∧
    state6b {x with born := 20001231,attained18 := 20181231,attained21 := 20211231} = true := by decide
theorem noBackwardInference : joined {exampleSale with date := 20180101} = none ∧
    joined {exampleSale with attained21 := 20180101} = none := by decide
theorem exactIncrement (b d : Nat) :
    both b d = true ∧ ageOnly b d = false ↔ 20000101 ≤ b ∧ b + 210000 ≤ d := by
  simp [both,ageOnly,cohort]
  omega
theorem stateCannotOverride (b d : Nat) (h : ageOnly b d = true) :
    both b d = true := by simp [both,h]
theorem noFurtherAgeCut (b d : Nat) (hd : 20210927 ≤ d) :
    both b d = cohort b := by
  by_cases h : 20000101 ≤ b
  · simp [both,cohort,h]
  · have k : ¬ d < b + 210000 := by omega
    simp [both,ageOnly,k]
theorem timePersists (b d e : Nat) (hd : 20210927 ≤ d) (he : d ≤ e) :
    both b d = both b e := by
  rw [noFurtherAgeCut b d hd,noFurtherAgeCut b e (by omega)]
theorem noUniqueAgeCut :
    both 19991231 20261221 = false ∧ both 20000101 20261221 = true ∧
    (2026 - 1999 - 1 : Nat) = 2026 - 2000 := by decide
theorem cessationConjunction :
    stateProduct true false true true = false ∧
    stateProduct true false true false = true ∧ stateProduct false true false false = true := by decide
theorem noImportedException :
    sample6c true true true true true false = false ∧
    sample6c true true true true false true = false ∧
    sample6c true true true true false false = true ∧
    state6b {exampleSale with born := 20020101,attained18 := 20200101,attained21 := 20230101} = true := by decide
theorem separateFines : fine6 0 = 1000 ∧ fine6 1 = 2000 ∧ fine6 2 = 5000 ∧
    papers6A true 20 2 = some 100 ∧ papers6A true 21 2 = none ∧
    posting7 true true false = true ∧ removal7 true = 10 := by decide

#print axioms MA.PublicOrder.effectiveNotEnforcement
#print axioms MA.PublicOrder.boundary
#print axioms MA.PublicOrder.sameAge
#print axioms MA.PublicOrder.jurisdiction
#print axioms MA.PublicOrder.transitionBoundary
#print axioms MA.PublicOrder.noBackwardInference
#print axioms MA.PublicOrder.exactIncrement
#print axioms MA.PublicOrder.stateCannotOverride
#print axioms MA.PublicOrder.noFurtherAgeCut
#print axioms MA.PublicOrder.timePersists
#print axioms MA.PublicOrder.noUniqueAgeCut
#print axioms MA.PublicOrder.cessationConjunction
#print axioms MA.PublicOrder.noImportedException
#print axioms MA.PublicOrder.separateFines
end MA.PublicOrder
