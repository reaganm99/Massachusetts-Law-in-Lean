import Burglar
namespace MABurglar
open V

-- Match locations and time units exactly. No generic conversion of days to months.
inductive Sentence where
| life
| stateMonths (months : Nat)
| jailMonths (months fine : Nat)
| houseMonths (months fine : Nat)
| fineOnly (dollars : Nat)
| unspecifiedDays (days fine : Nat)
deriving DecidableEq, Repr
def floor14 (minimum : Nat) : Sentence → V
| .life => yes
| .stateMonths m => check (m ≥ minimum)
| _ => no
def cap15 (minimum : Nat) : Sentence → V
| .stateMonths m => check (0 < m && minimum ≤ m && m ≤ 240)
| _ => no
def cap21 : Sentence → V
| .stateMonths m => check (0 < m && m ≤ 60)
| .houseMonths m f | .jailMonths m f => check (0 < m && m ≤ 24 && f == 0)
| _ => no
def cap22 : Sentence → V
| .stateMonths m => check (0 < m && m ≤ 36)
| .houseMonths m f => check (0 < m && m ≤ 24 && 0 < f && f ≤ 500)
| _ => no
def cap49 : Sentence → V
| .stateMonths m => check (0 < m && m ≤ 120)
| .jailMonths m f => check (0 < m && m ≤ 30 && 0 < f && f ≤ 1000)
| _ => no
def cap120 : Sentence → V
| .fineOnly f => check (0 < f && f ≤ 100)
| .unspecifiedDays d f => check (0 < d && d ≤ 30 && f ≤ 100)
| _ => no
def capAttempt15 : Sentence → V
| .stateMonths m => check (0 < m && m ≤ 60)
| .houseMonths m f | .jailMonths m f => check (0 < m && m ≤ 30 && f == 0)
| _ => no
def sanction (s : Sentence) : Nat → V
| 1525 | 1526 => floor14 120 s
| 1527 => floor14 180 s
| 1528 => floor14 240 s
| 1529 => cap15 0 s
| 1530 => cap15 60 s
| 1553 => cap21 s
| 1554 => cap22 s
| 1661 => cap49 s
| 1769 => cap120 s
| _ => undetermined

structure Disposition where
  sentence : Sentence
  suspended : V
  probation : V
deriving Repr
def respectsRestriction (x : Event) (d : Disposition) :=
  opposite (suspensionProbationBar x ⋏ (d.suspended ⋎ d.probation))
def rowCandidate (x : Event) (d : Disposition) (i : Nat) :=
  applies x i ⋏ sanction d.sentence i ⋏
  (if 1525 ≤ i ∧ i ≤ 1528 then respectsRestriction x d else yes)

-- Correlated readings: even when the row is uncertain the common allowed
-- sentence can be determinate. Do not join the projections prematurely.
def firearmDisposition (x : Event) (d : Disposition) (r : PriorScope) :=
  aggravated x ⋏ firearm x ⋏ respectsRestriction x d ⋏
  match firearmPrior x r with
  | yes => floor14 240 d.sentence
  | no => floor14 180 d.sentence
  | undetermined => agree (floor14 180 d.sentence) (floor14 240 d.sentence)
def robustFirearm (x : Event) (d : Disposition) :=
  agree (firearmDisposition x d .firearmOnly) (firearmDisposition x d .all14)
end MABurglar
