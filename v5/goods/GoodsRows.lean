import Goods
namespace MAGoods
open T
-- Statutory coverage precedes table eligibility. An absent loss amount must
-- not veto offenses with no statutory value element.
def elements (x : Case) : Nat → T
| 1662 | 1663 | 1664 => treasury x
| 1665 | 1666 | 1667 => localOffice x
| 1668 | 1669 | 1670 => offense52 x
| 1671 => offense53A x
| 1672 => offense54 x
| 1673 => offense55 x
| 1674 | 1675 | 1676 => offense56 x
| 1677 | 1678 | 1679 => offense57 x
| 1680 | 1681 | 1682 | 1683 => offense58 x
| 1684 | 1685 | 1686 | 1687 => offense59 x
| _ => u
def leveled (x : Case) (mClosed : Bool) : Nat → T
| 1662 | 1665 | 1668 | 1674 | 1677 | 1681 | 1685 => amount x.value (fun v => v < 1000000)
| 1663 | 1666 | 1669 | 1675 | 1678 | 1682 | 1686 =>
    amount x.value (fun v => 1000000 ≤ v && (if mClosed then v ≤ 5000000 else v < 5000000))
| 1664 | 1667 | 1670 | 1676 | 1679 | 1683 | 1687 => amount x.value (fun v => v ≥ 5000000)
| 1671 | 1672 | 1673 | 1680 | 1684 => y
| _ => u
def highValue (x : Case) := amount x.value (fun v => v > 120000)
def highPenalty (x : Case) := x .firearm121 ⋎ highValue x
def indexed (x : Case) (i : Nat) := elements x i ⋏ agree (leveled x false i) (leveled x true i) ⋏
  (if i = 1680 ∨ i = 1684 then neg (highPenalty x)
   else if 1680 < i ∧ i ≤ 1687 then highValue x else y)

inductive Sentence where
| life | state (months : Nat) | jail (months dollars : Nat) | house (months dollars : Nat)
| unspecified (months dollars : Nat) | fine (dollars : Nat)
deriving DecidableEq, Repr
def range (v limit : Nat) := 0 < v && v ≤ limit
def paired (s : Sentence) (stateCap localCap fineCap : Nat) (allowHouse : Bool) : T :=
  match s with
  | .state m => test (range m stateCap)
  | .jail m f => test (range m localCap && range f fineCap)
  | .house m f => test (allowHouse && range m localCap && range f fineCap)
  | _ => n
def low30 : Sentence → T
| .jail m 0 => test (range m 12)
| .fine f => test (range f 1500)
| _ => n
def high30 (s : Sentence) := paired s 60 24 25000 false
def penalty30 (x : Case) (s : Sentence) := match highPenalty x with
| y => high30 s
| n => low30 s
| u => agree (high30 s) (low30 s)
def cap50 : Sentence → T
| .life => y
| .state m => test (0 < m)
| .fine f => test (range f 2000)
| _ => n
-- Explicit constructor for §53A state custody plus a fine.
inductive Proposed where
| ordinary (s : Sentence)
| statePlus (months dollars : Nat)
deriving DecidableEq, Repr
def cap53A : Proposed → T
| .statePlus m f => test (range m 120 && range f 10000)
| .ordinary (.state m) => test (range m 120)
| .ordinary (.fine f) => test (range f 10000)
| .ordinary (.jail m f) | .ordinary (.house m f) => test (range m 30 && f ≤ 10000)
| _ => n
def cap54 : Sentence → T
| .unspecified m f => test (range m 30 && f ≤ 5000)
| .fine f => test (range f 5000)
| .house m f | .jail m f => if range m 30 && f ≤ 5000 then u else n
| _ => n
def cap56 : Sentence → T
| .state m => test (range m 60)
| .jail m 0 => test (range m 30)
| .fine f => test (range f 500)
| _ => n
def ordinaryMenu (s : Sentence) : Nat → T
| 1662 | 1663 | 1664 => cap50 s
| 1665 | 1666 | 1667 => paired s 120 24 1000 false
| 1668 | 1669 | 1670 => paired s 180 30 2000 false
| 1671 => cap53A (.ordinary s)
| 1672 => cap54 s
| 1673 => paired s 120 24 1000 true
| 1674 | 1675 | 1676 => cap56 s
| 1677 | 1678 | 1679 => paired s 120 24 2000 false
| 1680 | 1684 => low30 s
| 1681 | 1682 | 1683 | 1685 | 1686 | 1687 => high30 s
| _ => u
def sanction (p : Proposed) (i : Nat) :=
  match p with
  | .ordinary s => ordinaryMenu s i
  | .statePlus _ _ => if i = 1671 then cap53A p else n
def candidate (x : Case) (p : Proposed) (i : Nat) := indexed x i ⋏ sanction p i
end MAGoods
