import Interference
namespace MAInterference
open T
inductive Site where | state | jail | house | unspecified | none deriving Repr, DecidableEq, BEq
structure Sentence where
  site : Site
  months : Nat
  fine : Nat
  atLeastFiveDays : T := u
deriving Repr
inductive Combination where
| exclusive
| both
| localPaired
| jailAndOr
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
-- the two five-day minimum rules. A partial month can be recorded as its upper
-- month bucket when no minimum is specified in months.
def menu (s : Sentence) (stateMax : Nat) (loc : Loc) (localMax fineMax : Nat)
    (m : Combination) (stateMin : Nat := 1) (localMin : Nat := 1) (fineMin : Nat := 1) : T :=
  let validFine := s.fine ≥ fineMin && s.fine ≤ fineMax
  match s.site with
  | .none => test (s.months == 0 && validFine && m != .localPaired)
  | .state => test (stateMin ≤ s.months && s.months ≤ stateMax &&
      (s.fine == 0 || (m == .both && validFine)))
  | site => placeAllowed loc site ⋏ test (localMin ≤ s.months && s.months ≤ localMax &&
      ((s.fine == 0 && m != .localPaired) || (m != .exclusive && validFine)))
def higherLand (s : Sentence) :=
  menu s 0 .unspecified 6 500 .exclusive 1 1 5 ⋏ (if s.months > 0 then s.atLeastFiveDays else y)
def sanction (s : Sentence) : Nat → T
| 1742 => menu s 120 .house 30 25000 .both 60
| 1743 => menu s 60 .house 30 10000 .both
| 1744 => menu s 240 .house 30 25000 .both 120
| 1745 => menu s 300 .house 30 25000 .both 120
| 1746 => menu s 300 .noLocal 0 50000 .both 180 1 50000
| 1747 => menu s 300 .house 30 50000 .both
| 1748 => menu s 60 .jail 30 300 .exclusive
| 1749 => menu s 0 .unspecified 2 50 .exclusive
| 1750 => menu s 120 .either 30 25000 .localPaired
| 1751 => menu s 60 .either 30 10000 .localPaired
| 1752 => menu s 60 .jail 24 500 .localPaired
| 1753 => menu s 120 .jail 30 0 .exclusive
| 1754 => menu s 240 .jail 30 5000 .localPaired
| 1755 | 1756 => menu s 120 .jail 24 5000 .localPaired
| 1757 => menu s 60 .jail 30 10000 .jailAndOr 1 6 500
| 1758 => menu s 60 .house 30 10000 .both 1 6 1000
| 1759 => menu s 60 .either 30 4000 .exclusive 1 6 1000
| 1760 => menu s 84 .house 30 5000 .both
| 1761 => menu s 120 .noLocal 0 10000 .both
| 1762 | 1764 | 1765 | 1766 => menu s 0 .unspecified 6 500 .exclusive
| 1763 | 1767 => higherLand s
| 1768 => menu s 0 .unspecified 2 200 .both
| _ => u
def candidate (x : Case) (s : Sentence) (i : Nat) :=
  (if i = 1757 then appliesPenaltyA x else applies x i) ⋏ sanction s i
def fineOnly (s : Sentence) (lo hi : Nat) := test
  (s.site == .none && s.months == 0 && s.fine ≥ lo && s.fine ≤ hi)
def fine104A (x : Case) (s : Sentence) := s104A x ⋏ fineOnly s 50 200
def fine105 (x : Case) (s : Sentence) := s105 x ⋏ fineOnly s 1 10
def fine106 (x : Case) (s : Sentence) := s106 x ⋏ fineOnly s 1 100
def fine116A (x : Case) (s : Sentence) := s116A x ⋏ fineOnly s 1 5
def fine118 (x : Case) (s : Sentence) := s118 x ⋏ fineOnly s 1 10

-- Restitution inputs refer to the same conviction, payee and proven causal loss.
inductive R where
| ownerOrInsurer | insurer | causalLoss | aggrieved | consents | indigent | hardship
| courtFindsInterestsNotServed | writtenFindings | restitutionOrdered
| substantialHardshipAfterOrder | motion | actualOrImpendingChange | defaulted
| goodFaithEffort | licensedAppraiser | registeredShop | ableToPay | provenCausation
deriving Repr, BEq, DecidableEq
abbrev Remedy := R → T
def allowedPayee (r : Remedy) := neg (r .aggrieved) ⋎ r .consents
def hearing108 (x : Case) := s108 x ⋏ x .conviction
def hearingB (x : Case) := s111B x ⋏ x .conviction
def waiver108 (r : Remedy) :=
  (r .indigent ⋎ r .hardship) ⋏ r .courtFindsInterestsNotServed ⋏ r .writtenFindings
def requires108 (x : Case) (r : Remedy) := hearing108 x ⋏ (r .ownerOrInsurer ⋎ r .insurer) ⋏
  r .causalLoss ⋏ allowedPayee r ⋏ neg (waiver108 r)
def requiresB (x : Case) (r : Remedy) :=
  hearingB x ⋏ r .insurer ⋏ r .causalLoss ⋏ allowedPayee r
def revocationB (x : Case) (r : Remedy) :=
  s111B x ⋏ (r .licensedAppraiser ⋎ r .registeredShop)
def revocationTermB (months : Nat) := test (0 < months && months ≤ 24)
def doubledFeasible (lossCents : Nat) : Prop := 100000 ≤ 2 * lossCents ∧ 2 * lossCents ≤ 1000000
def doubledTarget (lossCents : Nat) (otherwisePossible : T) :=
  test (100000 ≤ 2 * lossCents && 2 * lossCents ≤ 1000000) ⋏ otherwisePossible
def hardshipMotion108 (r : Remedy) := r .restitutionOrdered ⋏ r .motion ⋏ r .substantialHardshipAfterOrder
def hardshipMotionB (r : Remedy) := hardshipMotion108 r ⋏ r .actualOrImpendingChange
def defaultWithoutEffort (r : Remedy) := r .restitutionOrdered ⋏ r .defaulted ⋏ neg (r .goodFaithEffort)
inductive Contempt where | permitted | directed | notTriggered | unresolved deriving Repr, DecidableEq
def consequence (r : Remedy) (sectionBCase : Bool) : Contempt :=
  match defaultWithoutEffort r with
  | n => .notTriggered
  | u => .unresolved
  | y => if sectionBCase then .directed else .permitted
def goodFaithDefault (r : Remedy) := r .restitutionOrdered ⋏ r .defaulted ⋏ r .goodFaithEffort
def remissionDefault108 (r : Remedy) := goodFaithDefault r ⋏ r .motion
def noCompleteRemissionDefaultB (r : Remedy) := goodFaithDefault r
-- Independent probation-condition screen, not a replacement for statutory duties.
def probationScreen (r : Remedy) (loss award : Nat) :=
  r .provenCausation ⋏ r .ableToPay ⋏ test (award ≤ loss)
end MAInterference
