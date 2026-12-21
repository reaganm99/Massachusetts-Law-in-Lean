import Transfer
namespace MATransfer
open T
inductive Site where | state | jail | house | unspecified | none | life deriving Repr, DecidableEq, BEq
structure Sentence where
  site : Site
  months : Nat
  dollars : Nat
deriving Repr
def money (s : Sentence) (max : Nat) := test
  (s.site == .none && s.months == 0 && 1 ≤ s.dollars && s.dollars ≤ max)
def term (s : Sentence) (site : Site) (lo : Nat) (hi : Option Nat) (fineMax : Nat := 0) :=
  let place := if site == .unspecified && (s.site == .state || s.site == .house || s.site == .jail)
    then u else test (s.site == site)
  place ⋏ test (lo ≤ s.months && hi.all (s.months ≤ ·) && s.dollars ≤ fineMax)
def localTerm (s : Sentence) (lo hi : Nat) :=
  term s .jail lo (some hi) ⋎ term s .house lo (some hi)
def life (s : Sentence) := test (s.site == .life && s.months == 0 && s.dollars ≤ 150000)
def entryTerm (s : Sentence) (hi : Nat) :=
  term s .state 1 (some hi) 10000 ⋎ term s .house 1 (some 30) 10000 ⋎ money s 10000
def currentB (s : Sentence) :=
  if s.site = .life ∧ s.months = 0 ∧ s.dollars = 0 then u else term s .unspecified 30 none
def currentI (s : Sentence) :=
  if s.site = .life ∧ s.months = 0 ∧ s.dollars = 0 then u else term s .state 240 none
def sanction (x : Case) (s : Sentence) : Nat → T
| 1956 => term s .state 1 (some 60) ⋎ localTerm s 1 30
| 1957 => term s .state 1 (some 84)
| 1958 => term s .state 30 (some 60) ⋎ localTerm s 12 30
| 1959 => term s .state 1 (some 120) 50000 ⋎ money s 50000
| 1960 => term s .state 60 (some 240) 100000
| 1961 => term s .state 120 none 150000 ⋎ life s
| 1962 => term s .state 30 (some 120)
| 1963 | 1964 => term s .state 60 (some 180)
| 1965 => term s .house 1 (some 30) 5000 ⋎ money s 5000
| 1966 => term s .unspecified 60 (some 120)
| 1967 => term s .state 120 (some 240)
| 1968 => currentI s
| 1969 | 1970 => entryTerm s 60
| 1971 | 1972 | 1973 | 1974 | 1975 | 1976 => entryTerm s 120
| 1977 => entryTerm s 240
| 1978 => select x.modern (currentB s) (term s .state 30 (some 60) ⋎ localTerm s 6 30)
| 1979 => select x.modern (term s .unspecified 12 (some 30))
    (money s 200 ⋎ term s .unspecified 1 (some 30))
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) := catalog x i ⋏ sanction x s i
def atDate (x : Case) (s : Sentence) (i date : Nat) :=
  candidate {x with modern := afterReform date} s i
def datedCandidate (x : Case) (s : Sentence) (i : Nat) :=
  select x.modern (candidate {x with modern := y} s i) (candidate {x with modern := n} s i)
-- Sentence minima, separate from the additional post-conviction restrictions.
def restrictionFloor : Nat → Option Nat
| 1960 => some 60
| 1961 => some 120
| 1962 => some 30
| 1963 | 1964 => some 60
| _ => none
def belowFloor (i months : Nat) :=
  match restrictionFloor i with
  | some threshold => test (months < threshold)
  | none => n
def quotaE (i : Nat) := 1959 ≤ i && i ≤ 1961
def quotaF (i : Nat) := 1962 ≤ i && i ≤ 1964
def barredFilingOrCWOF (i : Nat) (charged : T) := charged ⋏ test (quotaE i || quotaF i)
def barred87 (i : Nat) (age : Option Nat) (publicInterest charged : T) :=
  charged ⋏ (if quotaE i then observe age (· ≥ 18) ⋎
    (observe age (fun a => 14 ≤ a && a < 18) ⋏ publicInterest)
   else if quotaF i then observe age (· ≥ if i = 1964 then 17 else 18)
   else n)
inductive P where
| conviction | recommendation | countyAdministrator | commissioner | officerCustody
| relativeFuneral | spouseOrKinFuneral | criticalRelative | criticalCloseOrSpouse
| medicalEmergency | psychiatricEmergency | unavailable | writtenOrder
| lawfulOwner | lawfulOperator | procedure24W | auction
deriving BEq, DecidableEq
abbrev Post := P → T
def releaseBar (i served : Nat) (p : Post) := p .conviction ⋏ belowFloor i served
def reductionBar (i served proposed : Nat) (p : Post) :=
  p .conviction ⋏ (belowFloor i proposed ⋎ (test (quotaE i) ⋏ belowFloor i served))
def suspensionBar (i served : Nat) (p : Post) :=
  p .conviction ⋏ (test (quotaF i) ⋎ belowFloor i served)
def groundsE (p : Post) := p .relativeFuneral ⋎ p .criticalRelative ⋎
    ((p .medicalEmergency ⋎ p .psychiatricEmergency) ⋏ p .unavailable)
def groundsF (p : Post) := p .spouseOrKinFuneral ⋎ p .criticalCloseOrSpouse ⋎
    (p .medicalEmergency ⋏ p .unavailable)
def exceptionRelease (i served : Nat) (p : Post) :=
  releaseBar i served p ⋏ p .commissioner ⋏ p .officerCustody ⋏
    (if quotaE i then p .recommendation ⋏ groundsE p
     else (p .recommendation ⋎ p .countyAdministrator) ⋏ groundsF p)
def confiscationA (p : Post) := p .conviction
def dispositionOrder (i : Nat) (p : Post) := test (i == 1956 || i == 1978 || i == 1979) ⋏
  p .conviction ⋏ p .writtenOrder
def forfeitureJ (i : Nat) (p : Post) :=
  test (1969 ≤ i && i ≤ 1974) ⋏ p .conviction ⋏ (p .lawfulOwner ⋎ p .lawfulOperator)
def proceedsTrainingFund (i : Nat) (p : Post) := forfeitureJ i p ⋏ p .procedure24W ⋏ p .auction
end MATransfer
