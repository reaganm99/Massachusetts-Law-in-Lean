import Printed
namespace MA.Proration
open MA.SnapGrid
def normalized (day : Nat) := min day 30
def minimumIssue (n : Nat) := if n < 10 then 0 else n
def formula (amount day : Nat) := minimumIssue (amount * (31 - normalized day) / 30)
def initial (amount day : Nat) : Option Nat :=
 if 1 ≤ amount ∧ 1 ≤ day ∧ day ≤ 31 then
   if amount ≤ 400 then some (cell amount (normalized day)) else some (formula amount day)
 else none
def trigger (farm missedAny missedMoreThanMonth : Bool) :=
 if farm then missedMoreThanMonth else missedAny
def combined (initialMonth expedited : Bool) (calendarDay : Nat) :=
 initialMonth && expedited && decide (15 < calendarDay)
def issue (amount second cyclicalDay calendarDay : Nat) (initialMonth expedited : Bool) : Option (Nat × Bool) := do
 let first ← if initialMonth then initial amount cyclicalDay else some amount
 let together := combined initialMonth expedited calendarDay
 return (first + (if together then second else 0),together)
def inSeven (request issued : Nat) := decide (request ≤ issued ∧ issued ≤ request+7)
def mixed (allMembers eligibleSubset : Nat) :=
 if allMembers ≤ eligibleSubset then allMembers else eligibleSubset
def reduction (incomeCents : Nat) := (incomeCents * 30 / 100 + 99) / 100
def aboveEight (size max8 increment netCents : Nat) : Option Nat :=
 let maximum := max8+(size-8)*increment
 if 8 < size ∧ reduction netCents < maximum then some (maximum-reduction netCents) else none
def monthly (eligible : Bool) (lookupDollars : Nat) :=
 if eligible then some lookupDollars else none
def floorForSmall (categorical initialMonth : Bool) (size : Nat) :=
 categorical && !initialMonth && decide (1 ≤ size ∧ size ≤ 2)
theorem formulaNondecreasing (a b d : Nat) (h : a ≤ b) : formula a d ≤ formula b d := by
 have z := Nat.div_le_div_right (Nat.mul_le_mul_right (31-normalized d) h) (c := 30)
 unfold formula minimumIssue
 split <;> split <;> omega
theorem large (a b d : Nat) (ha : a > 400) (h : a ≤ b) (hd : 1 ≤ d ∧ d ≤ 31) :
 ∃ u v, initial a d = some u ∧ initial b d = some v ∧ u ≤ v := by
 refine ⟨formula a d,formula b d,?_,?_,formulaNondecreasing a b d h⟩ <;>
   unfold initial <;> split <;> first | (split <;> first | rfl | omega) | omega
theorem dropFour : initial 217 4 = some 195 ∧ initial 218 4 = some 193 := by decide
theorem dropTwo : initial 395 2 = some 391 ∧ initial 396 2 = some 382 := by decide
theorem noUniformMonotone :
 ¬ ∀ a b d u v : Nat, a ≤ b → initial a d = some u → initial b d = some v → u ≤ v := by
 intro h
 have bad := h 395 396 2 391 382 (by decide) dropTwo.1 dropTwo.2
 omega
theorem noSingleFormula : ¬ ∀ a d : Nat, 1 ≤ a → 1 ≤ d → d ≤ 31 → initial a d = some (formula a d) := by
 intro h
 have bad := (h 395 2 (by decide) (by decide) (by decide)).symm.trans dropTwo.1
 exact (by decide : some (formula 395 2) ≠ some 391) bad
theorem sharedColumn (a : Nat) : initial a 31 = initial a 30 := by
 simp [initial,formula,normalized]
theorem cutoff : initial 400 2 = some 386 ∧ initial 401 2 = some 387 := by decide
theorem noBenefit : initial 150 29 = some 0 ∧ formula 150 29 = 10 := by decide
theorem invalid (a : Nat) : initial a 0 = none ∧ initial a 32 = none := by simp [initial]
theorem migrant : ¬ trigger true true false ∧ trigger false true false := by decide
theorem calendar : issue 217 300 4 15 true true = some (195,false) ∧
 issue 217 300 4 16 true true = some (495,true) := by decide
theorem expedited : inSeven 12 19 ∧ ¬ inSeven 12 20 := by decide
theorem mixedMinimum (u v : Nat) : mixed u v = min u v := by unfold mixed; split <;> omega
theorem truncation : reduction 3334 = 10 ∧ reduction 3337 = 11 := by decide
theorem zeroCut : aboveEight 9 9 1 3334 = none ∧ aboveEight 9 9 2 3334 = some 1 := by decide
theorem initialException : ¬ floorForSmall true true 2 ∧ floorForSmall true false 2 := by decide
theorem full (a : Nat) : monthly true a = some a := by rfl



-- Two adjacent FY2027 schedule ranges for an otherwise eligible three-person household.
def household3 (netDollars : Nat) : Option Nat :=
 if 1371 ≤ netDollars ∧ netDollars ≤ 1373 then some 396
 else if 1374 ≤ netDollars ∧ netDollars ≤ 1376 then some 395
 else none
def payment3 (net day : Nat) := (household3 net).bind (fun a => initial a day)
theorem incomeInversion : household3 1373 = some 396 ∧ household3 1374 = some 395 ∧
 payment3 1373 2 = some 382 ∧ payment3 1374 2 = some 391 := by decide
theorem incomeIntervals (low high : Nat) (a : 1371 ≤ low) (b : low ≤ 1373)
    (c : 1374 ≤ high) (d : high ≤ 1376) :
    payment3 low 2 = some 382 ∧ payment3 high 2 = some 391 := by
 have e : ¬ (1371 ≤ high ∧ high ≤ 1373) := by omega
 simp only [payment3,household3,if_neg e,if_pos (And.intro a b),if_pos (And.intro c d)]
 exact ⟨dropTwo.2,dropTwo.1⟩
theorem breaksIncomeOrder :
 ¬ ∀ u v x y : Nat, u ≤ v → payment3 u 2 = some x → payment3 v 2 = some y → y ≤ x := by
 intro h
 have bad := h 1373 1374 382 391 (by decide) incomeInversion.2.2.1 incomeInversion.2.2.2
 omega

#print axioms MA.Proration.formulaNondecreasing
#print axioms MA.Proration.large
#print axioms MA.Proration.dropFour
#print axioms MA.Proration.dropTwo
#print axioms MA.Proration.noUniformMonotone
#print axioms MA.Proration.noSingleFormula
#print axioms MA.Proration.sharedColumn
#print axioms MA.Proration.cutoff
#print axioms MA.Proration.noBenefit
#print axioms MA.Proration.invalid
#print axioms MA.Proration.migrant
#print axioms MA.Proration.calendar
#print axioms MA.Proration.expedited
#print axioms MA.Proration.mixedMinimum
#print axioms MA.Proration.truncation
#print axioms MA.Proration.zeroCut
#print axioms MA.Proration.initialException
#print axioms MA.Proration.full
#print axioms MA.Proration.incomeInversion
#print axioms MA.Proration.incomeIntervals
#print axioms MA.Proration.breaksIncomeOrder
end MA.Proration
