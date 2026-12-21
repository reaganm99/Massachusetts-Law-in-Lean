import Conduct
namespace MAConduct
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
def capDays (max : Nat) : Duration → T
| .days d => test (d ≤ max)
| .calendarHalfYears _ => n
def legacyTerm (s : Sentence) := term s .unspecified (capDays 30) ⋏
    test (s.duration == months 1) ⋏ neg s.suspended
def legacyCandidate (x : Case) (s : Sentence) (i : Nat) :=
  legacyRepeat x i ⋏ legacyTerm s
def bothSix (s : Sentence) :=
  money s 200 ⋎ term s .house maxSix 200 ⋎ term s .jail maxSix 200
def first53B (x : Case) (s : Sentence) (i : Nat) :=
  neg (x .subsequent) ⋏ money s 150 ⋏
  (match i with | 2112 => publicDisorder x | 2113 => peace x | _ => n)
def houseRange (s : Sentence) (lo hi : Nat) :=
  term s .house (capHalf 5) hi ⋏ (test (s.dollars = 0) ⋎ fine s lo hi)
inductive Reading where | mandatory | optional | localOnly deriving Repr, BEq, DecidableEq
def cTerms (s : Sentence) (mode : Reading) :=
  let f := fine s 3000 10000
  let state := term s .state (capYear 10) 10000
  let localTerm := term s .house (capHalf 5) 10000
  let payment := f ⋎ test (s.dollars = 0)
  match mode with
  | .mandatory => (state ⋎ localTerm) ⋏ f
  | .optional => money s 10000 3000 ⋎ ((state ⋎ localTerm) ⋏ payment)
  | .localOnly => (state ⋏ payment) ⋎ (localTerm ⋏ f)
def agree (a b : T) := if a = b then a else u
def sanction (s : Sentence) : Nat → T
| 2095 | 2099 | 2103 => money s 50 ⋎ term s .unspecified (capDays 30)
| 2096 | 2100 | 2104 => n
| 2097 | 2098 => money s 100 ⋎ term s .unspecified (capDays 30) 100
| 2101 => money s 1000 ⋎ term s .house (capYear 1) 1000
| 2102 => money s 2000 ⋎ term s .house (capYear 2) 2000
| 2105 => money s 100 ⋎ term s .unspecified (capDays 10) 100
| 2106 | 2107 | 2108 | 2109 | 2110 | 2111 | 2112 | 2113 => bothSix s
| 2114 => money s 500 ⋎ term s .house (capYear 1) 500
| 2115 => money s 5000 1000 ⋎ houseRange s 1000 5000
| 2116 => agree (cTerms s .mandatory) (agree (cTerms s .optional) (cTerms s .localOnly))
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) := screened x i ⋏ sanction s i
def may62 (x : Case) (s : Sentence) (complaintNight : T) :=
  screened x 2106 ⋏ complaintNight ⋏ testNum x.priorProved (· ≥ 2) ⋏ term s .house (capHalf 5)
def noFile (i : Nat) (sectionWide : Bool) :=
  test (i == 2116 || (sectionWide && (i == 2114 || i == 2115)))
def noFileConsensus (i : Nat) := agree (noFile i true) (noFile i false)

inductive P where
| exploitedChild | caseAlleged | petition | motion | juvenileAlleged | protectionFinding
| hasObjection | arraigned | noncompliance | welfareRequires | schoolPendingAtReform
| disposition | defendantMotion | juvenileAdjudication | qualifyingAllegations
| traffickingDocs | courtFindsCausalProbability | victim | coerced
| priorBeyondReasonableDoubt | probableCauseOnly | nontrivialPrior
| conviction | appeal | recognizance | likeBeforeJudgment
deriving Repr, BEq, DecidableEq
structure Procedure where
  fact : P → T := fun _ => u
  ageAtEvent : Option Nat := none
instance : CoeFun Procedure (fun _ => P → T) := ⟨Procedure.fact⟩
def schoolBar (x : Case) (i : Nat) := school x ⋏ test (i == 2095 || i == 2112 || i == 2113)
def ashe (x : Case) (p : Procedure) (date : Nat) := school x ⋏
    (test (date ≥ 20180413) ⋎ p .schoolPendingAtReform)
def minorMisdemeanor (i : Nat) :=
  test ((2095 ≤ i && i ≤ 2099 && !legacy i) || i == 2103 || (2105 ≤ i && i ≤ 2113))
def nonFirst (p : Procedure) := p .priorBeyondReasonableDoubt ⋎ p .nontrivialPrior
def delinquencyScreen (x : Case) (p : Procedure) (i : Nat) :=
  testNum p.ageAtEvent (fun a => 12 ≤ a && a < 18) ⋏ neg (schoolBar x i) ⋏
  (neg (minorMisdemeanor i) ⋎ nonFirst p) ⋏ test (!legacy i)
def protectionPresumption (p : Procedure) (i : Nat) :=
  p .caseAlleged ⋏ p .exploitedChild ⋏ test (i == 2106 || i == 2107 || i == 2114)
def mustHear (p : Procedure) := p .petition
def intervention (p : Procedure) (i : Nat) := p .caseAlleged ⋏ p .juvenileAlleged ⋏
    test (2106 ≤ i && i ≤ 2114) ⋏ p .motion ⋏ p .protectionFinding ⋏ neg (p .hasObjection)
def stayAndFile (p : Procedure) (i : Nat) := intervention p i ⋏ neg (p .arraigned)
def probation39L (p : Procedure) (i : Nat) := intervention p i ⋏ p .arraigned
def mayRestore (p : Procedure) (i : Nat) :=
  intervention p i ⋏ (p .noncompliance ⋎ p .welfareRequires)
def possibleConflict (p : Procedure) (i : Nat) (wide : Bool) :=
  stayAndFile p i ⋏ noFile i wide
def covered59 (i : Nat) := test ((2106 ≤ i && i ≤ 2111) || i == 2114)
def presumption59 (p : Procedure) (i : Nat) :=
  covered59 i ⋏ p .disposition ⋏
  ((testNum p.ageAtEvent (· < 18) ⋏ p .juvenileAdjudication ⋏ p .qualifyingAllegations) ⋎
   (testNum p.ageAtEvent (· ≥ 18) ⋏ p .traffickingDocs))
def vacate (p : Procedure) (i : Nat) := covered59 i ⋏ p .disposition ⋏
    p .defendantMotion ⋏ p .courtFindsCausalProbability
def defense59 (p : Procedure) (i : Nat) := covered59 i ⋏ p .victim ⋏ p .coerced
def breach56 (p : Procedure) (i : Nat) := test (2106 ≤ i && i ≤ 2113) ⋏
    p .conviction ⋏ p .appeal ⋏ p .recognizance ⋏ p .likeBeforeJudgment

-- Event, six-year anniversary and filings are civil day ordinals, after
-- outside legal determination of the operative incident and cut-off date.
structure Clock where
  startDay : Nat
  sixthAnniversary : Nat
  filed : Nat
  excludedDays : Nat
  correctProcedure : T
  knownAnchor : T
  transitionResolved : T
def unadjustedValid (c : Clock) :=
  c.startDay ≤ c.filed && c.startDay + 6 * 365 ≤ c.sixthAnniversary &&
  c.sixthAnniversary ≤ c.startDay + 6 * 366 && c.excludedDays ≤ c.filed - c.startDay
def ordinaryClock (c : Clock) :=
  if unadjustedValid c && c.correctProcedure = y && c.knownAnchor = y && c.transitionResolved = y then
     test (c.filed ≤ c.sixthAnniversary + c.excludedDays) else u
def timely (i : Nat) (c : Clock) :=
  if 2095 ≤ i ∧ i ≤ 2116 ∧ ¬ legacy i then ordinaryClock c else u
def combined (x : Case) (s : Sentence) (c : Clock) (i : Nat) :=
  candidate x s i ⋏ timely i c
end MAConduct
