import Distribution
namespace MA.References
open MA.Rights MA.Stalking MA.Distribution

inductive Edition where | manual2023 | post118 deriving DecidableEq
inductive Subsection where | a | b | c deriving DecidableEq
inductive Rule where | pattern | image | repeatOffense deriving DecidableEq
def resolve : Edition → Subsection → Option Rule
 | _, .a => some .pattern
 | .manual2023, .b => some .repeatOffense
 | .manual2023, .c => none
 | .post118, .b => some .image
 | .post118, .c => some .repeatOffense
def applies (pattern image prior : Bool) : Rule → Bool
 | .pattern => pattern
 | .image => image
 | .repeatOffense => (pattern || image) && prior
def route (s : Subsection) (p i r : Bool) :=
 (resolve .post118 s).any (applies p i r)
def patternFine (e : Edition) (d : Nat) :=
 decide (0 < d ∧ d ≤ if e == .manual2023 then 1000 else 5000)
theorem anchoredChange : resolve .manual2023 .b = resolve .post118 .c ∧
 resolve .manual2023 .b ≠ resolve .post118 .b := by decide
theorem versionOnly (d : Nat) :
 patternFine .manual2023 d ≠ patternFine .post118 d ↔ 1000 < d ∧ d ≤ 5000 := by
 simp [patternFine]
 grind
-- What happens if the title's subsection token is used as the rule key?
theorem exactTitleError (p i r : Bool) : route .b p i r ≠ route .c p i r ↔
 (i = true ∧ r = false) ∨ (i = false ∧ p = true ∧ r = true) := by
 cases p <;> cases i <;> cases r <;> decide
theorem falseNegative : route .b (harass three) false true = false ∧
 route .c (harass three) false true = true ∧
 (graded (harass three) false false true).any (fun l => check l (.custody .state 120)) =
 true := by decide
theorem falsePositive : route .b false (violates sent normal) false = true ∧
 route .c false (violates sent normal) false = false ∧
 (graded false (violates sent normal) false false).any (fun l => check l (.custody .state 120)) =
 false := by decide
theorem sameUnderlying : route .b false true true = true ∧ route .c false true true = true := by decide
theorem twoTenYearTerms : check (limits .repeatStalking) (.custody .state 120) = true ∧
 check (limits .repeatStalking) (.fine 100) = false ∧
 (graded true false true false).any (fun l => check l (.fine 100)) = true := by decide

#print axioms MA.References.anchoredChange
#print axioms MA.References.versionOnly
#print axioms MA.References.exactTitleError
#print axioms MA.References.falseNegative
#print axioms MA.References.falsePositive
#print axioms MA.References.sameUnderlying
#print axioms MA.References.twoTenYearTerms
end MA.References
