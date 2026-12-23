import Std
namespace MA.Inspection38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7N
-- Restricted to immediate personal/family use, a licensed station, qualifying
-- defect and signed agent statement with estimate. Elapsed day 0 is sale.
def steps (inspection notify deliver written : Nat) :=
  inspection ≤ 7 ∧ notify ≤ 14 ∧ deliver ≤ 14 ∧ written ≤ 14
--@ 28116 | 若误把检验后另给七天当作售后十四日，恰在提前检验且最后一步晚于检验后七日但不晚于售后十四日时误拒 | 假设买方三步均发生在检验后，通知卖方、交车、书面签署说明及估价缺一不可，按日差含末日
theorem nested (i n d w : Nat) :
    let last := max n (max d w)
    (steps i n d w ∧ i+7 < last) ↔ i < 7 ∧ i+7 < last ∧ last ≤ 14 := by
  dsimp [steps]
  omega
--@ 28116 | 费用须严格超过百分之十，若以整分计，满足的第一笔报价恰为售价除十取整再加一分；售价整除十时非严格比较会在等号处放行 | 只看取得检验证明所需费用，售价取既定输入，未引入其他保修定义
theorem strictFee (price cost : Nat) :
    (price < 10*cost ↔ price/10+1 ≤ cost) ∧
    (10*cost ≥ price ∧ ¬price < 10*cost ↔ 10*cost = price) := by omega
--@ 28116 | 即使三步及时且修理费过线，买卖双方另有符合要求的书面修理协议时不能沿用通常退款结论；只有口头约定不能满足文字要件 | 仅比较已有效行使撤销路径后的退款例外，修理须由卖方担费且时限合理
theorem exception (written pays reasonable : Prop) :
    (¬(written ∧ pays ∧ reasonable) ∧ ¬¬(pays ∧ reasonable)) ↔
      ¬written ∧ pays ∧ reasonable := by grind
end MA.Inspection38
#print axioms MA.Inspection38.nested
#print axioms MA.Inspection38.strictFee
#print axioms MA.Inspection38.exception
