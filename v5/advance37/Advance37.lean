import Std
namespace MA.Advance37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section16B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62c/Section16
-- https://www.mass.gov/regulations/830-CMR-62c16b1-advance-payments-of-sales-and-use-tax-and-room-occupancy-excise
-- Historical comparison only. Money in cents. A payment may be larger than the floor.
-- A minimum integer amount is a model convention, not an administrative rounding rule.
def priorFloor (previous : Nat) := (4*previous+4)/5
def required (early previous : Nat) := min early (priorFloor previous)
def alternatives (early previous paid : Nat) :=
  paid ≥ early ∨ 5*paid ≥ 4*previous
--@ 23366 | 预缴可取截至当期末月21日的全额或前期八成以上，按整分且不许向下少缴时，合格金额的最小值恰为前者与向上取整八成中的较小数 | 假设其他条件齐备，两条路径是最低额，前期正数，税基按法条，无行政舍入推断
theorem floorRule (early prior paid : Nat) (_exists : prior > 0) :
    alternatives early prior paid ↔ paid ≥ required early prior := by
  unfold alternatives required priorFloor
  omega

-- The ordinary regulation uses the prior month only if liability existed.
def regulatory (early previous : Nat) :=
  if previous = 0 then early else required early previous
--@ 23366 | 法条前期零额仍允许取八成的字面模型与规章有上月税才启用该选项的模型，恰在前期零且未缴足21日额时对付款充足性分歧 | 对照830 CMR 62C.16B.1(4)(a)，按月、税基相同、上年累计超门槛，未裁断零额能否作为选项
theorem zeroPrior (early prior paid : Nat) :
    (alternatives early prior paid ∧ paid < regulatory early prior) ↔
      prior = 0 ∧ paid < early := by
  unfold regulatory alternatives required priorFloor
  split <;> omega

-- Twenty times gross penalty in cents, excluding adjustments.
def fine20 (due total paid : Nat) :=
  if 10*paid ≥ 7*total then 0 else due-paid
--@ 23366 | 给定预缴最低额，虽少缴但七成例外可使原始罚金为零的整分金额存在，当且仅当最低额至少比七成向上取整多一分 | 固定同期实收总税，忽略其他合理理由，按规定日期前实付，未推定未缴义务消失
theorem safeShortfall (due total : Nat) :
    (∃ paid, paid < due ∧ fine20 due total paid = 0) ↔
      (7*total+9)/10 < due := by
  constructor
  · rintro ⟨paid,h,g⟩
    unfold fine20 at g
    split at g <;> omega
  · intro h
    refine ⟨(7*total+9)/10, h, ?_⟩
    unfold fine20
    split <;> omega

--@ 23366 | 上月零额且本月一分钱未预缴时，若本月总税与21日额都为正，零额可选与零额选项关闭会给出不同原始罚金 | 与第(4)(a)项作条件对照，固定适用的月报主体，没有合理理由或其他调整，数值为罚金的20倍
theorem effect (early total : Nat) (h : 0 < early) (ht : early ≤ total) :
    fine20 (required early 0) total 0 = 0 ∧
    fine20 (regulatory early 0) total 0 = early ∧
    0 < fine20 (regulatory early 0) total 0 := by
  have z : ¬ 10 * 0 ≥ 7 * total := by omega
  simp only [fine20, if_neg z]
  simp [required,regulatory,priorFloor,h]

-- Distinguish the legal filing period from the previous calendar month.
--@ 23364 23366 | 假设依法季报且上季末月有税，误把上季总额换成上月额会放宽最低预缴额，当且仅当末月八成上取整同时低于本季前段额与上季八成上取整 | 第16条仅授权另定申报期，不断言实际存在高额季报者；固定同一税基与整分单位，未将规章按月文字直接适用季报
theorem quarter (early first second last : Nat) (_positive : last > 0) :
    (∃ paid, alternatives early last paid ∧
      ¬alternatives early (first+second+last) paid) ↔
    priorFloor last < early ∧ priorFloor last < priorFloor (first+second+last) := by
  constructor
  · rintro ⟨paid,yes,no⟩
    rw [floorRule _ _ _ _positive] at yes
    rw [floorRule _ _ _ (by omega)] at no
    unfold required at *
    omega
  · intro h
    refine ⟨priorFloor last, ?_⟩
    rw [floorRule _ _ _ _positive, floorRule _ _ _ (by omega)]
    unfold required
    omega

def advanceVendor (lastYear : Nat) (materialman : Prop) :=
  lastYear > 15000000 ∧ ¬materialman
def filingLimit (materialman : Bool) := if materialman then 50 else 30
--@ 23364 23366 | 超门槛且属材料供应商时，若把其同时套用普通商户两条规则，会误加预缴义务并在申报期结束后第31至50日误标逾期 | 第16(h)特别期限按优先读法，假设材料供应商符合第16B条排除且须月报，实际申报日以期末为零，不处理延期和节假日
theorem excludedVendor (lastYear elapsed : Nat) :
    ((advanceVendor lastYear False ∧ ¬advanceVendor lastYear True) ∧
      elapsed > filingLimit false ∧ elapsed ≤ filingLimit true) ↔
      lastYear ≥ 15000001 ∧ 31 ≤ elapsed ∧ elapsed ≤ 50 := by
  simp [advanceVendor,filingLimit]
  omega
end MA.Advance37
#print axioms MA.Advance37.floorRule
#print axioms MA.Advance37.zeroPrior
#print axioms MA.Advance37.safeShortfall
#print axioms MA.Advance37.effect
#print axioms MA.Advance37.quarter
#print axioms MA.Advance37.excludedVendor
