import Petitions
namespace MAConst

inductive Entry where
  | constitutive | declaration | amendment | history | rejection | heading
  deriving DecidableEq
def needsOperativeText : Entry → Bool
  | .constitutive | .declaration | .amendment => true
  | _ => false

inductive Status where
  | noRule | notAdopted | notYetApplicable | displaced | review | withinScope
  deriving DecidableEq
structure Source where
  entry : Entry := .amendment
  ratified : Bool := true
  inTime : Bool := true
  supersessionOfThisPart : Option Bool := none

def classify (s : Source) : Status :=
  if s.entry == .rejection then .notAdopted
  else if !needsOperativeText s.entry then .noRule
  else if s.entry == .amendment && !s.ratified then .notAdopted
  else if !s.inTime then .notYetApplicable
  else match s.supersessionOfThisPart with
    | none => .review
    | some true => .displaced
    | some false => .withinScope

theorem notesNeverRules (s : Source) : classify {s with entry := .history} = .noRule := by
  simp [classify,needsOperativeText]
theorem failedProposition (s : Source) : classify {s with entry := .rejection} = .notAdopted := by simp [classify]
theorem headingsNeverRules (s : Source) : classify {s with entry := .heading} = .noRule := by
  simp [classify,needsOperativeText]
theorem ratificationInsufficient : classify {} = .review ∧
    classify {supersessionOfThisPart := some true} = .displaced := by decide

-- Art. XLVIII, general provision VIII annuls two amendments, not two rights.
inductive Series where
  | declaration | amendments
  deriving DecidableEq
def annulledBy48 (series : Series) (article : Nat) :=
  series == .amendments && (article == 9 || article == 42)
def alteredBy107 (article sectionNumber : Nat) := article == 63 && sectionNumber == 2
theorem twoSeries : annulledBy48 .amendments 9 = true ∧ annulledBy48 .declaration 9 = false := by decide
theorem notWholeArticle : alteredBy107 63 2 = true ∧ alteredBy107 63 1 = false := by decide

inductive Funding where
  | publicEducation | affordablePublicHigherEd | transportRepairAndMaintenance | other
  deriving DecidableEq

-- Art. CXXI, base plus annual adjustment supplied externally, amounts in cents.
def excess (taxYear annualTaxable adjustment : Nat) :=
  if taxYear < 2023 then 0 else annualTaxable - (100000000 + adjustment)
-- Numerator of cents with denominator 100, before tax rounding.
def additionalNumerator (taxYear annualTaxable adjustment : Nat) :=
  4 * excess taxYear annualTaxable adjustment
def earmark (appropriated : Bool) (purpose : Funding) :=
  appropriated && purpose != .other

theorem earliestYear (income adjustment : Nat) :
    additionalNumerator 2022 income adjustment = 0 := rfl
theorem thresholdOnly (adjustment : Nat) :
    additionalNumerator 2023 (100000000 + adjustment) adjustment = 0 := by
  simp [additionalNumerator,excess]
theorem marginalPortion (n increase : Nat) :
    additionalNumerator 2023 (100000000 + increase + n) increase = 4 * n := by
  simp [additionalNumerator,excess]
theorem adjustedNotFixed : additionalNumerator 2024 100000100 0 = 400 ∧
    additionalNumerator 2024 100000100 100 = 0 := by decide
theorem spendingLimit :
    earmark false .publicEducation = false ∧ earmark true .other = false ∧
    earmark true .transportRepairAndMaintenance = true := by decide
def budgetWeeks (firstYear servedPreviousYear : Bool) : Nat :=
  if firstYear && !servedPreviousYear then 8 else 3
def budget107 (firstYear servedPreviousYear : Bool) (elapsedDays : Nat)
    (expensesIncludingAuthorized allFinancing correctForm : Bool) :=
  decide (elapsedDays ≤ 7 * budgetWeeks firstYear servedPreviousYear) &&
    expensesIncludingAuthorized && allFinancing && correctForm
def notice108 (individuals residences fullText majorityReportExists reportWithNames
    votes summary additionalInfoAndArguments : Bool) :=
  (individuals || residences) && fullText && (!majorityReportExists || reportWithNames) &&
    votes && summary && additionalInfoAndArguments
theorem newGovernorOnly : budget107 true false 56 true true true = true ∧
    budget107 true true 56 true true true = false ∧ budget107 true false 57 true true true = false := by decide
theorem namedReport : notice108 false true true true false true true true = false ∧
    notice108 false true true false false true true true = true := by decide
end MAConst
#print axioms MAConst.notesNeverRules
#print axioms MAConst.failedProposition
#print axioms MAConst.headingsNeverRules
#print axioms MAConst.ratificationInsufficient
#print axioms MAConst.twoSeries
#print axioms MAConst.notWholeArticle
#print axioms MAConst.earliestYear
#print axioms MAConst.thresholdOnly
#print axioms MAConst.marginalPortion
#print axioms MAConst.adjustedNotFixed
#print axioms MAConst.spendingLimit
#print axioms MAConst.newGovernorOnly
#print axioms MAConst.namedReport
