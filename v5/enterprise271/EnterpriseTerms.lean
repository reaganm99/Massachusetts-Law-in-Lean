import Enterprise
namespace MAEnterprise
open T
-- c.4 §7 cl.19: imprisonment months are exactly 30 days.
-- Calendar half-year ticks express the fraction in "two and one half years".
-- Ticks are not defined as multiples of imprisonment months.
inductive Duration where
| days (n : Nat) | calendarHalfYears (n : Nat)
deriving Repr, BEq, DecidableEq
def years (k : Nat) := Duration.calendarHalfYears (2*k)
def months (k : Nat) := Duration.days (30*k)
def positive : Duration → T
| .days d | .calendarHalfYears d => test (0 < d)
def minQuarter : Duration → T
| .days d => test (90 ≤ d)
| .calendarHalfYears k => test (0 < k)
def maxSix : Duration → T
| .days d => test (d ≤ 180)
| .calendarHalfYears _ => n
-- Return unknown within the gap without actual calendar dates.
def capHalf (ticks : Nat) : Duration → T
| .calendarHalfYears k => test (k ≤ ticks)
| .days d =>
  if d ≤ 365 * (ticks / 2) then y
  else if 366 * ((ticks + 1) / 2) < d then n else u
def capYear (k : Nat) := capHalf (2*k)
def fixedYear : Duration → T
| .calendarHalfYears k => test (k = 2)
| .days d => if 365 ≤ d ∧ d ≤ 366 then u else n
inductive Site where | state | jail | house | unspecified | none deriving Repr, BEq, DecidableEq
structure Sentence where
  site : Site
  duration : Duration
  dollars : Nat
  suspended : T := u
deriving Repr
def fine (s : Sentence) (low high : Nat) := test (low ≤ s.dollars && s.dollars ≤ high)
def money (s : Sentence) (high : Nat) (low : Nat := 1) :=
  test (s.site == .none && s.duration == .days 0) ⋏ fine s low high
def atPlace (s : Sentence) (whereAt : Site) :=
  if s.site = whereAt then y
  else if s.site = .none then n
  else if whereAt = .unspecified then u else n
def term (s : Sentence) (whereAt : Site) (limit : Duration → T) (fineMax : Nat := 0) :=
  atPlace s whereAt ⋏ positive s.duration ⋏ limit s.duration ⋏ test (s.dollars ≤ fineMax)
def eitherLocal (s : Sentence) (fineMax : Nat := 0) :=
  term s .jail (capHalf 5) fineMax ⋎ term s .house (capHalf 5) fineMax
def basic (s : Sentence) (maxFine : Nat) :=
  money s maxFine ⋎ term s .unspecified (capYear 1)
def subsequent (s : Sentence) (cap : Nat) :=
  term s .unspecified (capYear 1) cap ⋏ fine s 1 cap ⋏ minQuarter s.duration ⋏ neg s.suspended
def obstructionSecond (x : Case) (s : Sentence) :=
  second26 x false ⋏ x .ownerAtSecond ⋏ money s 500 250
def rights26 (s : Sentence) := money s 1000 500 ⋎ term s .unspecified fixedYear
def boxing (s : Sentence) :=
  if s.site = .none then test (s.duration == .days 0 && 50 ≤ s.dollars)
  else atPlace s .unspecified ⋏ minQuarter s.duration ⋏ test (s.dollars == 0 || 50 ≤ s.dollars)
def sanction (s : Sentence) : Nat → T
| 2027 | 2029 | 2034 => basic s 2000
| 2028 | 2030 | 2035 => subsequent s 2000
| 2031 => term s .state (capYear 15) 10000 ⋎ money s 10000
| 2032 => money s 3000 ⋎ term s .state (capYear 3) ⋎ eitherLocal s
| 2033 => subsequent s 3000
| 2036 => basic s 500
| 2037 => rights26 s
| 2038 | 2041 => money s 1000 ⋎ term s .unspecified (capYear 1) 1000
| 2039 => money s 5000 ⋎ term s .state (capYear 5) 5000 ⋎ eitherLocal s 5000
| 2040 => money s 500 ⋎ term s .unspecified maxSix
| 2042 | 2044 => basic s 1000
| 2043 | 2045 => term s .unspecified (capYear 5)
| 2046 => term s .state (capYear 5) 10000 ⋎ money s 10000
| 2047 => term s .state (capYear 5) 5000 ⋎ term s .house (capYear 2) 5000 ⋎ money s 5000
| 2048 => term s .unspecified (capYear 2) 1000 ⋎ money s 1000
| 2049 => boxing s
| 2050 => term s .state (capYear 10) 10000 ⋎ money s 10000
| 2051 => money s 5000 ⋎ eitherLocal s 5000
| 2052 => money s 100 ⋎ term s .unspecified maxSix 100
| 2053 => term s .state (capYear 15) 25000 ⋎ money s 25000
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) := applies x i ⋏ sanction s i
def lien26 (x : Case) (s : Sentence) := obstructionSecond x s ⋎ (candidate x s 2037 ⋏ money s 1000 500)
def misusedNotice (x : Case) (s : Sentence) := misuse x ⋏ money s 1000 1000
def noticeFormReading (x : Case) (s : Sentence) := misuse x ⋏ money s 1000
inductive R where
| domestic | foreign | corporateSecondConviction | AGInformationInEquity | relationDOR
| directProceedsOrProperty | proceedings94C | actualViolation | removalCostIncurred
| attorneyGeneralRequest | relevantCriminalProceeding | attorneyGeneral | districtAttorney | AGApproval
deriving Repr, BEq, DecidableEq
abbrev Remedy := R → T
def corporateProceeding (p : Remedy) :=
  p .corporateSecondConviction ⋏ p .AGInformationInEquity ⋏ p .relationDOR
def possibleDissolution (p : Remedy) := corporateProceeding p ⋏ p .domestic
def possibleRestraint (p : Remedy) := corporateProceeding p ⋏ p .foreign
def lien25 (x : Case) (p : Remedy) := removal25 x ⋏ p .removalCostIncurred
def forfeitable271A (p : Remedy) := p .actualViolation ⋏ p .directProceedsOrProperty
def inProceeding271A (p : Remedy) := forfeitable271A p ⋏ p .proceedings94C
def inspect49 (p : Remedy) := p .attorneyGeneralRequest
def recordUse49 (p : Remedy) := p .relevantCriminalProceeding ⋏
    (p .attorneyGeneral ⋎ (p .districtAttorney ⋏ p .AGApproval))
end MAEnterprise
