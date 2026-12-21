import Custody
namespace MACustody
open T
inductive Site where | state | jail | house | unspecified | none deriving Repr, DecidableEq, BEq
structure Sentence where
  site : Site
  months : Nat
  fine : Nat
  atLeastThirtyDays : T := u
deriving Repr
inductive Combination where
| exclusive
| both
| localPair

deriving Repr, DecidableEq, BEq
inductive Loc where | jail | house | either | noLocal | unspecified deriving Repr, DecidableEq
def placeAllowed (loc : Loc) (site : Site) : T :=
  match loc with
  | .jail => test (site == .jail)
  | .house => test (site == .house)
  | .either => test (site == .house || site == .jail)
  | .noLocal => n
  | .unspecified => if site = .unspecified then y else u

-- Whole months and US dollars. An independent elapsed-day finding is used for
-- the thirty-day minimum rule. A partial month can be recorded as its upper
-- month bucket when no minimum is specified in months.
def menu (s : Sentence) (stateMax : Nat) (loc : Loc) (localMax fineMax : Nat)
    (m : Combination) (stateMin : Nat := 1) (localMin : Nat := 1) (fineMin : Nat := 1) : T :=
  let validFine := s.fine ≥ fineMin && s.fine ≤ fineMax
  match s.site with
  | .none => test (s.months == 0 && validFine)
  | .state => if loc = .unspecified then u ⋏ test (localMin ≤ s.months && s.months ≤ localMax && (s.fine == 0 || (m == .both && validFine))) else test (stateMin ≤ s.months && s.months ≤ stateMax &&
      (s.fine == 0 || (m == .both && validFine)))
  | site => placeAllowed loc site ⋏ test (localMin ≤ s.months && s.months ≤ localMax &&
      ((s.fine == 0) || (m != .exclusive && validFine)))
def version33 (newLaw : T) (s : Sentence) :=
  let a := menu s 0 .unspecified 12 400 .exclusive
  let b := menu s 0 .unspecified 30 1000 .exclusive
  match newLaw with
  | y => b
  | n => a
  | u => if a = b then a else u
def sanction (x : Case) (s : Sentence) : Nat → T
| 1874 => menu s 120 .noLocal 0 500 .exclusive
| 1875 => menu s 84 .noLocal 0 0 .exclusive
| 1876 => menu s 0 .jail 24 500 .exclusive
| 1877 => menu s 0 .either 30 500 .both
| 1878 => menu s 120 .either 30 0 .exclusive
| 1879 | 1881 => menu s 0 .unspecified 24 500 .exclusive
| 1880 => menu s 240 .noLocal 0 0 .exclusive
| 1882 => menu s 60 .noLocal 0 10000 .both 1 1 10000
| 1883 | 1897 => menu s 0 .unspecified 12 500 .exclusive
| 1884 | 1885 => menu s 0 .unspecified 1 50 .exclusive
| 1886 | 1887 => menu s 0 .unspecified 2 50 .exclusive
| 1888 => menu s 60 .either 24 1000 .exclusive
| 1889 => menu s 0 .unspecified 3 50 .exclusive
| 1890 => menu s 36 .jail 30 500 .exclusive
| 1891 => menu s 120 .noLocal 0 0 .exclusive 84
| 1892 => menu s 0 .unspecified 24 1000 .both 1 1 500
| 1893 => menu s 60 .either 30 1000 .localPair 1 1 100 ⋏
    (if s.site = .jail ∨ s.site = .house then s.atLeastThirtyDays else y)
| 1894 => menu s 0 .either 30 500 .both
| 1895 => version33 (x .newLaw) s
| 1896 => menu s 0 .jail 12 5000 .both
| 1898 => menu s 0 .house 12 1000 .both
| 1899 => menu s 60 .jail 12 0 .exclusive
| 1900 => menu s 0 .jail 24 500 .exclusive
| 1901 => menu s 0 .unspecified 24 2500 .both 1 5 250
| 1902 => menu s 0 .unspecified 60 5000 .both 1 12 500
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) := applies x i ⋏ sanction x s i
def separateHighway (x : Case) (s : Sentence) := highway32 x ⋏ menu s 0 .noLocal 0 500 .exclusive 1 1 100
def additional31 (x : Case) (s : Sentence) (additional : T) := candidate x s 1891 ⋏ additional
def bond34 (x : Case) (s : Sentence) (afterMonths : Nat) :=
  candidate x s 1897 ⋏ test (s.months > 0 && afterMonths == 12)
def follows34A (x : Case) (s : Sentence) (underlying consecutive : T) :=
  candidate x s 1898 ⋏ (neg underlying ⋎ consecutive)
def restitution34A (x : Case) (assumedIdentity resultingMoneyLoss : T) :=
  applies x 1898 ⋏ assumedIdentity ⋏ resultingMoneyLoss

-- Disposition filters conditioned on an actual prosecution/conviction.
inductive D where
| convicted | prosecution | recommendation | commissionerApproval | officerCustody
| qualifyingFuneral | criticalRelativeVisit | emergency | unavailableInside
deriving BEq, DecidableEq
abbrev Post := D → T
def repeatConviction (x : Case) (p : Post) := applies x 1902 ⋏ p .convicted
def barsOrdinaryRelease (x : Case) (p : Post) := repeatConviction x p
def specialRelease (x : Case) (p : Post) :=
  repeatConviction x p ⋏ p .recommendation ⋏ p .commissionerApproval ⋏ p .officerCustody ⋏
  (p .qualifyingFuneral ⋎ p .criticalRelativeVisit ⋎ (p .emergency ⋏ p .unavailableInside))
def barsFilingOrCWOF (p : Post) := p .prosecution
def forbiddenReduction (x : Case) (p : Post) (imposed reduced : Nat) :=
  repeatConviction x p ⋏ test (0 < imposed && reduced < imposed && reduced < 12)
end MACustody
