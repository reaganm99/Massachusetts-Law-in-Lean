import Injury
namespace MAInjury
open T
inductive Site where | state | jail | house | none deriving Repr, DecidableEq, BEq
structure Sentence where
  site : Site
  months : Nat
  fine : Nat
  atLeast90Days : T := u
deriving Repr
inductive Local where | jail | house | both | neither deriving Repr, DecidableEq
def localAllowed (p : Local) (s : Site) : Bool :=
  match p with
  | .jail => s == .jail
  | .house => s == .house
  | .both => s == .house || s == .jail
  | .neither => false
inductive Combination where
| exclusive
| optional
| localPlusFine
| bothRequired
deriving Repr, DecidableEq, BEq

-- Caps in whole months and dollars. No imputed minimum from a directory blank.
def menu (s : Sentence) (stateCap capFine : Nat) (p : Local) (m : Combination)
    (stateMin : Nat := 1) (localMin : Nat := 1) : T :=
  let validFine := s.fine > 0 && s.fine ≤ capFine
  let single := m == .exclusive || m == .optional
  match s.site with
  | .none => test (s.months == 0 && single && validFine)
  | .state => test (s.months ≥ stateMin && s.months ≤ stateCap &&
      (if m == .bothRequired then validFine
       else s.fine == 0 || (m == .optional && validFine)))
  | loc => test (localAllowed p loc && s.months ≥ localMin && s.months ≤ 30 &&
      ((s.fine == 0 && single) || (validFine && m != .exclusive)))

def medicalMenu (s : Sentence) :=
  menu s 0 5000 .house .optional ⋏ test (s.fine == 0 || s.fine ≥ 500) ⋏
  (if s.months > 0 then s.atLeast90Days else y)
-- §15D(c) final "and" either reaches both custodial routes or only the latter.
def globalFineD (s : Sentence) := menu s 120 10000 .house .bothRequired
def localFineD (s : Sentence) := menu s 120 10000 .house .localPlusFine
def aggravatedDMenu (s : Sentence) := agree (globalFineD s) (localFineD s)
def repeatBMinimum (s : Sentence) := test (s.site != .none && s.months ≥ 24 && s.fine == 0)
def directoryB (s : Sentence) := menu s 60 0 .jail .exclusive 24 24
def sanction (s : Sentence) : Nat → T
| 1336 => menu s 60 0 .both .exclusive 36
| 1337 => menu s 120 0 .neither .exclusive 60
| 1341 => menu s 120 1000 .both .localPlusFine
| 1346 => menu s 60 0 .neither .exclusive
| 1357 => medicalMenu s
| 1358 | 1368 => menu s 0 0 .house .exclusive
| 1359 => menu s 60 0 .both .exclusive
| 1360 => menu s 60 0 .house .exclusive
| 1361 => menu s 180 0 .house .exclusive
| 1373 | 1403 => menu s 240 1000 .jail .localPlusFine
| 1374 => menu s 120 1000 .jail .localPlusFine
| 1391 | 1393 => menu s 60 1000 .jail .exclusive
| 1392 => agree (repeatBMinimum s) (directoryB s)
| 1394 => menu s 120 1000 .house .optional
| 1395 => menu s 180 5000 .house .optional
| 1396 => menu s 60 5000 .house .optional
| 1397 | 1398 | 1399 | 1400 => aggravatedDMenu s
| 1401 => menu s 240 10000 .house .optional
| 1402 => menu s 180 10000 .house .optional
| _ => u
def additionalHire (x : Case) (s : Sentence) (underlyingPunishment : T) :=
  forHire x ⋏ sanction s 1346 ⋏ underlyingPunishment
def candidate (x : Case) (s : Sentence) (i : Nat) := applies x i ⋏ sanction s i
-- These functions only identify restrictions; ending a period never grants release.
def barB (x : Case) (served : Nat) := repeatB x ⋏ test (served < 12)
def loanSuspensionBar (x : Case) := applies x 1337
def loanProbationParoleBar (x : Case) (served : Nat) := applies x 1337 ⋏ test (served < 60)
end MAInjury
