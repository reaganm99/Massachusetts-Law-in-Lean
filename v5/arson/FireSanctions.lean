import FireRules
namespace MAFire
open T

inductive Place where | none | state | jail | house | unspecified deriving DecidableEq, BEq, Repr
structure Sentence where
  site : Place
  months : Nat
  dollars : Nat
  suretyOrder : T := unknown
deriving Repr
inductive Combo where
| exclusive      -- fine alone, or incarceration alone
| optional       -- also both
| localWithFine  -- state alone or local custody AND fine
deriving DecidableEq, Repr
inductive LocalSite where | both | jail | notStated deriving Repr, DecidableEq

def siteFits (s : Sentence) (mode : LocalSite) : T :=
  match mode with
  | .both => test (s.site == .jail || s.site == .house)
  | .jail => test (s.site == .jail)
  | .notStated => if s.site = .unspecified then yes else unknown

-- Dollar amounts and months are positive for a selected punishment.
def term (s : Sentence) (stateCap localCap fineCap : Nat) (loc : LocalSite) (combo : Combo) : T :=
  match s.site with
  | .none => test (s.months == 0 && s.dollars > 0 && s.dollars ≤ fineCap &&
      decide (combo ≠ .localWithFine))
  | .state => test (s.months > 0 && s.months ≤ stateCap && s.dollars ≤ fineCap &&
      (s.dollars == 0 || decide (combo = .optional)))
  | _ => siteFits s loc ⋏ test (0 < s.months && s.months ≤ localCap && s.dollars ≤ fineCap &&
      (match combo with
       | .exclusive => s.dollars == 0
       | .optional => true
       | .localWithFine => s.dollars > 0))

def penalty24 (s : Sentence) := term s 60 24 500 .jail .localWithFine
def sanction (s : Sentence) : Nat → T
| 1511 => term s 240 30 10000 .both .optional
| 1512 => term s 120 30 0 .both .exclusive
| 1513 => term s 36 12 500 .both .localWithFine
| 1514 | 1515 | 1516 => term s 120 30 1000 .both .exclusive
| 1517 | 1518 => term s 0 24 1000 .notStated .exclusive
| 1519 => term s 0 1 100 .jail .optional
| 1520 => term s 60 30 0 .both .exclusive
| 1521 => term s 0 24 500 .notStated .exclusive
| 1522 => term s 84 30 1000 .jail .exclusive
| 1523 => term s 0 24 500 .notStated .exclusive ⋏ s.suretyOrder
| 1524 => term s 0 30 1000 .both .exclusive
| 1555 | 1556 | 1557 => penalty24 s
| _ => unknown

-- If an ordinary conviction of §23 larceny cannot independently be linked to
-- §24, the penalty for that larceny cannot be determined by this function.
def candidate (x : Incident) (s : Sentence) (i : Nat) :=
  applies x i ⋏
  (if i = 1555 ∨ i = 1556 ∨ i = 1557 then
    (if stealing24 x = yes then sanction s i else unknown)
   else sanction s i)

-- Differential test: a state-only output is a proper subset of each actual menu.
def stateOnly (s : Sentence) (limit : Nat) :=
  test (s.site == .state && s.months > 0 && s.months ≤ limit && s.dollars == 0)
end MAFire
