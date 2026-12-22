import Std
namespace MA.Transition36
-- https://www.doe.mass.edu/lawsregs/603cmr56.html

/- Historical exercise. The agency page gives the adoption date as June 30,
   2020. The Governor terminated the specified declaration on June 15, 2021
   at 12:01 a.m. See Order 69 §3, page 3.
   https://www.mass.gov/doc/covid-19-order-69/download#page=3
   https://www.doe.mass.edu/lawsregs/603cmr56.html?section=56.02
   Day zero marks termination. Bounds are inclusive for this comparison only.
   This is a ceiling on continuation, never a guarantee of duration. -/
def continued (day stop : Nat) (notified : Prop) :=
  day ≤ 45 ∨ (notified ∧ day ≤ stop ∧ day ≤ 90)
def initiate (chapter : Nat) (active cause stateOK federalOK : Prop) :=
  1 ≤ chapter ∧ chapter ≤ 55 ∧ active ∧ cause ∧ stateOK ∧ federalOK
--% m603-174 | 603 CMR 56.01、56.02(1) | 既有调整在终止后仍可能延续，但将延续窗口用于新作调整，会在整个可延续窗口错误放行新措施 | 历史情形；1至55章，假设先前措施有效、事由及上位法许可均满足，按终止后整日偏移只测时间上界
theorem carryNotCreate (c day stop : Nat) (h : 1 ≤ c ∧ c ≤ 55) (notice : Prop) :
    (initiate c (continued day stop notice) True True True ∧
      ¬initiate c False True True True) ↔ continued day stop notice := by
  simp [initiate,h.1,h.2]
--% m603-174 | 603 CMR 56.02(1)–(2) | 将通知写明的额外期限误作从第45天另起90天，恰在第91至135天且通知涵盖该日时放宽上界 | 仅比较有效措施的最迟上界，通知合规为前提，向后延续天数以紧急状态终止为起点，不主张越限通知部分有效
theorem stacked (day stop : Nat) (notice : Prop) :
    ((day ≤ 45 ∨ (notice ∧ day ≤ stop ∧ day ≤ 45+90)) ∧
      ¬continued day stop notice) ↔ notice ∧ 91 ≤ day ∧ day ≤ 135 ∧ day ≤ stop := by
  unfold continued
  grind
--% m603-174 | 603 CMR 56.02(1)–(2) | 原本止于第45日的上界因指定较晚日期而扩张，当且仅当通知有效且查询日位于第46日至指定日和第90日两者较早者之间 | 明示更晚期限作为外部条件，不把通知的预计截止日当然当作延长决定，假定已通知两类对象
theorem notifiedWindow (day stop : Nat) (valid : Prop) :
    (continued day stop valid ∧ ¬continued day stop False) ↔
    valid ∧ 46 ≤ day ∧ day ≤ min stop 90 := by
  simp only [continued,Nat.le_min]
  grind
--% m603-174 | 603 CMR 56.02(1) 与州长第69号令第3节 | 以2021年6月15日00时01分为基点，若用终止后第90个日历日整日替代90个完整昼夜，两读法在9月13日00时02分起分离 | 以当地分钟计且两上界均含端点，先前措施和通知均覆盖上限，未认定法定计时法；日期以州长令为外部事实
theorem lastDay (minute : Nat) (h : minute < 1440) :
    let sinceMidnight := (15+31+31+13)*1440 + minute
    (sinceMidnight < 91*1440 ∧ ¬sinceMidnight ≤ 1+90*1440) ↔ minute ≥ 2 := by
  dsimp
  omega


end MA.Transition36
#print axioms MA.Transition36.carryNotCreate
#print axioms MA.Transition36.stacked
#print axioms MA.Transition36.notifiedWindow
#print axioms MA.Transition36.lastDay
