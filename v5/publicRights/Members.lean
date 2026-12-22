import Std
namespace MA.PassThroughBase
def memberBase (x y t : Nat) := (x-t) + (y-t)
def pooled (x y t : Nat) := (x+y)-t
def standardBase (x y : Nat) := x+y
--@ 23694 23701 | 对两个满足一般资格的成员，63D基数减去63E基数恰为两人各自阈值以内份额之和 | 按同一外部阈值，非负应计入分配额，变量均已通过一般资格审查
theorem difference (x y t : Nat) :
 standardBase x y - memberBase x y t = min x t + min y t := by
 unfold standardBase memberBase; omega
--@ 23701 | 把两人分配额合并只扣一次门槛，会严格高估逐人计算的基数，当且仅当门槛为正、两人分配均为正且合计超过门槛 | 两个其他条件合格的成员，同一适用门槛，Nat截减表示不超过门槛者不贡献
theorem excessIff (x y t : Nat) :
 pooled x y t > memberBase x y t ↔ 0<t ∧ 0<x ∧ 0<y ∧ t<x+y := by
 unfold pooled memberBase; omega
--@ 23701 | 即使将合计门槛改为双倍也会出错，恰在两人分居门槛两侧时低估 | 严格分居，不含等于，收入已计入
theorem twoThresholds (x y t : Nat) :
 x+y-2*t < memberBase x y t ↔ (x<t ∧ t<y) ∨ (y<t ∧ t<x) := by
 unfold memberBase; omega
--@ 23701 23702 | 两人均恰达门槛时，一个错误的合并扣除算法会产生正的4%税额，逐人扣除为零 | 只比较基数公式乘税率，乘100保留精度，非实缴税额
theorem zeroBoundary (t : Nat) (h : 0<t) :
 4 * memberBase t t t = 0 ∧ 4 * pooled t t t = 4*t ∧ 4*t>0 := by
 unfold memberBase pooled; omega
--@ 23694 23701 23695 23702 | 两章按各自基数和5%与4%分别测算时，前者与后者的税额差至少为一般基数的1% | 两种独立情形的名义金额放大100倍，不汇总征税，不决定申报舍入
theorem margin (x y t : Nat) :
 5 * standardBase x y ≥ 4 * memberBase x y t + standardBase x y := by
 unfold standardBase memberBase; omega
--@ 23696 23703 | 两章均受联邦扣除限制存续条件制约，2021至2025税年只能通过较早一章的这对门槛 | 按起始年，2026文本已生效后审视，联邦限制是否生效作为输入，未代替其他条件
theorem years (y : Nat) (live : Bool) :
 ((2021≤y ∧ live) ∧ ¬(2026≤y ∧ live)) ↔ (2021≤y ∧ y<2026 ∧ live) := by grind
abbrev bound (chosen : Bool) (year current : Nat) := chosen ∧ year=current
--@ 23699 23706 23701 | 年度选择约束全体成员，低于附加税门槛者可受约束却不进入63E合格成员集合，次年不能仅凭该次选择延续 | 假设本年有效选择且不可撤销，收入资格之外其余具备；分别考虑两章，无跨年选择
theorem notEligible (y t x : Nat) (h : x≤t) :
 bound true y y ∧ ¬(t<x) ∧ ¬bound true y (y+1) := by simp [bound]; omega
end MA.PassThroughBase
#print axioms MA.PassThroughBase.difference
#print axioms MA.PassThroughBase.excessIff
#print axioms MA.PassThroughBase.twoThresholds
#print axioms MA.PassThroughBase.zeroBoundary
#print axioms MA.PassThroughBase.margin
#print axioms MA.PassThroughBase.years
#print axioms MA.PassThroughBase.notEligible
