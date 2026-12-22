import Std
namespace MA.Review37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62c/Section35c
-- https://www.mass.gov/technical-information-release/tir-03-18-changes-to-gl-c-62c-contained-in-the-fiscal-year-2004-budget
-- Comparison of sufficient triggers, never of a duty and a prohibition.
def broad (requested : Prop) := requested
def qualified (requested prior facts precedent satisfied : Prop) :=
  requested ∧ (¬prior ∨ ((facts ∨ precedent) ∧ satisfied))

--@ 23405 | 同一条相邻两段分别单读，请求即触发和附条件触发的差集恰是已请求且开过前置听证、又未使机关确信因新事实或新先例须再开者 | 以有效申请为前提，新材料在原会议时不可得；后一段未触发不表示禁止听证，未认定两段关系
theorem neighboring (r p f l s : Prop) :
    (broad r ∧ ¬qualified r p f l s) ↔ r ∧ p ∧ (¬s ∨ (¬f ∧ ¬l)) := by
  unfold broad qualified
  grind

--@ 23405 | 若将相邻两段都作为独立充分条件并取并集，则限定段完全不改变触发范围；若将限定视作共同前提，保留它会改变结果 | 仅测试文本合并运算，未决定哪一条为优先，举例者无新依据
theorem merging (r p f l s : Prop) :
    ((broad r ∨ qualified r p f l s) ↔ broad r) ∧
    ((broad r ∧ qualified r p f l s) ↔ qualified r p f l s) ∧
    (broad True ∧ ¬qualified True True False False False) := by
  unfold broad qualified
  grind

--@ 23380 23405 | 第26条三十天内享有会议机会不等于已实际开会。没有新依据时，将机会误作既往听证会漏掉恰好有机会但没开会者的后续触发 | 只计第26(b)(1)一般通知路径，假定有效请求、报税人确曾有机会且若开会则在窗口内，其他资格另核
theorem opportunity (elapsed : Nat) (met : Prop) :
    (qualified True met False False False ∧
      ¬qualified True (elapsed ≤ 30) False False False) ↔ elapsed ≤ 30 ∧ ¬met := by
  unfold qualified
  grind

-- Month offsets on the same calendar day. No agreement extending assessment.
def generalEnd (filed assessed paid : Nat) :=
  max (filed+36) (max (assessed+24) (paid+12))

--@ 23405 23466 | 提前申报若错用实际日而非原法定截止日，三分支最晚期限缩短恰在截止日加三年同时晚于另两项时 | 同一月日历位置按月比较，忽略延期确定原截止日，评定与付款时点已依法校正；排除延长协议及特殊税种，未算退款限额
theorem earlyReturn (f due a pay : Nat) (early : f < due) :
    (generalEnd f a pay < generalEnd (max f due) a pay) ↔
      a+24 < due+36 ∧ pay+12 < due+36 := by
  unfold generalEnd
  omega

--@ 23398 | 同一申报同时触发两种制表人罚金时，第二项抵减后总额仍等于第二项抵减前的数额，且有正的第二项余款恰在相关税款超一万美元时 | 第一项实际施罚足额千美元，第二项取百分之十与千元较高者，整美元输入，结果以十分之一美元表示，不计其他减免
theorem netPreparer (tax : Nat) :
    let gross := max 10000 tax
    10000+(gross-10000) = gross ∧ (0 < gross-10000 ↔ 10000 < tax) := by
  dsimp
  omega

--@ 23398 23405 | 若把一般最晚期限误套于第35C(b)特别两年时限，会多出申请时间恰在申报后三年或付款后一年晚于评定后两年时 | 对比时间窗口上端，固定有效评定及同一日历日，按月，假设以特别条款优先；不推断缴清才可申请
theorem specialB (f a p : Nat) :
    (∃ d, a+24 < d ∧ d ≤ generalEnd f a p) ↔
    a < f+12 ∨ a+12 < p := by
  unfold generalEnd
  constructor
  · rintro ⟨d,h,g⟩
    omega
  · intro h
    exact ⟨a+25, by omega⟩

--@ 23398 | 同一申报两项制表人罚金若同日评定且第一项不早于评定日缴清，则第一项减免期限至少晚一年，付款越晚差距越大 | 第一项为付款后三年，第二项为评定后两年；同日历日按月，无延展，不把评定时效和减免时效混同
theorem clockDistance (assessment payment : Nat) (h : assessment ≤ payment) :
    payment+36-(assessment+24) = 12+(payment-assessment) ∧
    (assessment+24 < payment ↔ 24 < payment-assessment) := by omega

--@ 23398 23405 | 同一申报第0月提交、第6月同日评定两罚、第9月支付、第40月申请。第一项期限尚存，第二项届满，一般最晚期限也已过 | 假定两项适用且已实际施罚，月界为同一日历日；仅比截止点，不作可受理结论
theorem threeClocks :
    6 ≤ (0:Nat)+36 ∧ 40 ≤ (9:Nat)+36 ∧ (6:Nat)+24 < 40 ∧
    generalEnd 0 6 9 < 40 := by decide
end MA.Review37
#print axioms MA.Review37.neighboring
#print axioms MA.Review37.merging
#print axioms MA.Review37.opportunity
#print axioms MA.Review37.earlyReturn
#print axioms MA.Review37.netPreparer
#print axioms MA.Review37.specialB
#print axioms MA.Review37.clockDistance
#print axioms MA.Review37.threeClocks
