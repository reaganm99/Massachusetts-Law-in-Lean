import Std
namespace MA.Hardship36
-- https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise
-- https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise-emergency-regulation-expired

/- Historical comparison only. The 2026 emergency text is marked expired.
   Hold applicability, required advance, total liability and period fixed.
   Amounts are nonnegative. Model the gross formula before relief, without
   intermediate rounding. To represent 5% exactly, store penalties times 20. -/
structure Month where
  requiredAdvance : Nat
  totalTax : Nat
  timelyAdvance : Nat

def charge20 (m : Month) (advance : Nat) : Nat :=
  if 10 * advance ≥ 7 * m.totalTax then 0 else m.requiredAdvance - advance
def actual20 (ms : List Month) := (ms.map fun m => charge20 m m.timelyAdvance).sum
def hypothetical20 (ms : List Month) := (ms.map fun m => charge20 m 0).sum

--% m830-115 | 830 CMR 62C.16B.1(6)(a)–(c) | 固定各期应预缴额和总税额时，提高及时预缴额不能增加原始罚金；包含达到七成的跳变 | 2024年文本，已适用预缴义务，正差额的百分之五，免除裁量及后续调整未计
theorem monotoneAdvance (m : Month) (x y : Nat) (h : x ≤ y) :
    charge20 m y ≤ charge20 m x := by
  unfold charge20
  split <;> split <;> omega

--% m830-116 | 830 CMR 62C.16B.1(6)(e)iii.a 与(6)(a)–(c) | 若已评罚金也只取同一批十二个月且等于常规公式之和，严格超过零预缴假想额的路径不可达，对任意同窗列表成立 | 已过期紧急修订，假设各期义务不随反事实变化，无其他加罚、调整，不排除独立举证路径
theorem sameWindow (ms : List Month) : ¬ actual20 ms > hypothetical20 ms := by
  induction ms with
  | nil => simp [actual20,hypothetical20]
  | cons m rest ih =>
    have h := monotoneAdvance m 0 m.timelyAdvance (Nat.zero_le _)
    simp only [actual20,hypothetical20,List.map_cons,List.sum_cons] at *
    omega

--% m830-116 | 830 CMR 62C.16B.1(6)(e)iii.a | 若总评定额另含早期罚金，严格超过基准当且仅当早期额大于最近期间因预缴减少的罚金 | 已过期历史文本；仅检验不同期间范围，早期款也在适格日期内，最近列表代表十二个月，沿用常规计算
theorem longerWindow (older20 : Nat) (ms : List Month) :
    older20 + actual20 ms > hypothetical20 ms ↔
      older20 > hypothetical20 ms - actual20 ms := by
  have := sameWindow ms
  omega

-- Assumed subtraction from the same pool with no credits, transfers or refunds.
def joint (assessed baseline paid reduction : Nat) :=
  reduction = assessed - baseline ∧ reduction ≤ assessed - paid
--% m830-116 | 830 CMR 62C.16B.1(6)(e)iii.a 及余额限制 | 若已决定按差额减免且余额上限同样适用，存在同时满足两项要求的数额当且仅当已缴罚金不超过假想罚金 | 已过期条款；只测选定路径，假设同一罚金池且无其他抵扣，不认定有权获得减免或上限必适用于该项
theorem compatible (a b p : Nat) (qualifies : a > b) (openBalance : p < a) :
    (∃ r, joint a b p r) ↔ p ≤ b := by
  simp only [joint,exists_eq_left]
  omega
--% m830-116 | 830 CMR 62C.16B.1(6)(e)iii.a 及余额限制 | 按先求差额再封顶的解释，未获实现的差额部分恰为已缴额正超假想额的部分 | 已过期规则的备选解释，并非行政实践；正余额且评定额更高，未推断现金返还
theorem capLoss (a b p : Nat) (qualifies : a > b) (openBalance : p < a) :
    (a-b) - min (a-b) (a-p) = p-b := by omega

-- Monthly liability and prior liability $20,000, with first 21 days'
-- collections of $12,000 once, then $1,000 in each of twelve months.
def due (early previous : Nat) := min early (previous * 80 / 100)
def recent := List.replicate 12 (Month.mk (due 1000 20000) 20000 0)
def older := Month.mk (due 12000 20000) 20000 0
--% m830-115 | 830 CMR 62C.16B.1(4)(a)、(6)(a)–(c) | 假设连续十三个月应税销售所收税款如模型所示，最早一期罚600，随后十二期合计600，均为零预缴 | 2024文本，适用同一税种且有上期税，常规申报时补足税，每月总税20000，首21天先12000后逐月1000，按八成下限
theorem ledger :
    recent.length = 12 ∧ charge20 older 0 = 20*600 ∧
    actual20 recent = 20*600 ∧ hypothetical20 recent = 20*600 ∧
    actual20 (older :: recent) = 20*1200 := by decide
--% m830-116 | 830 CMR 62C.16B.1(6)(e)i–iii | 十三期总评定1200对照最近十二期假想600，已缴罚金900时差额600超过余额300，无法同时取等和守上限 | 已过期，仅假设全十三期符合时段、无欠税且已选减免，未决定上限范围、是否封顶或机关立场
theorem exampleGap :
    let a := actual20 (older :: recent) / 20
    let b := hypothetical20 recent / 20
    a > b ∧ a - b = 600 ∧ a - 900 = 300 ∧ ¬ ∃ r, joint a b 900 r := by
  change 1200 > 600 ∧ 1200 - 600 = 600 ∧ 1200 - 900 = 300 ∧ ¬ ∃ r, joint 1200 600 900 r
  rw [compatible 1200 600 900 (by decide) (by decide)]
  decide

-- In-scope dates, open eligible penalties, timely request and all
-- supporting material are external inputs. No award is implied.
def screen (inScope unpaid noOtherTax evidence : Prop) (a b : Nat) :=
  inScope ∧ unpaid ∧ noOtherTax ∧ (a > b ∨ evidence)
--% m830-116 | 830 CMR 62C.16B.1(6)(e)i–iii.b | 同窗按常规公式评定时，金额比较不能替代独立的清楚且有说服力的困难举证，余额与无欠税条件仍须同时满足 | 过期条文；限申请按时且材料齐备；证据指纳税人本身，未把第33条合理原因当替代，未证明应裁准
theorem remainingRoute (ms : List Month) (scope unpaid clear evidence : Prop) :
    screen scope unpaid clear evidence (actual20 ms) (hypothetical20 ms) ↔
      scope ∧ unpaid ∧ clear ∧ evidence := by
  simp [screen,sameWindow]

end MA.Hardship36
#print axioms MA.Hardship36.monotoneAdvance
#print axioms MA.Hardship36.sameWindow
#print axioms MA.Hardship36.longerWindow
#print axioms MA.Hardship36.compatible
#print axioms MA.Hardship36.capLoss
#print axioms MA.Hardship36.ledger
#print axioms MA.Hardship36.exampleGap
#print axioms MA.Hardship36.remainingRoute
