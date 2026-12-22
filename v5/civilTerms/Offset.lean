import Std
namespace MA.Refund
-- Monetary inputs are nonnegative integer cents. One ordinary claim, no fees.
-- Separate notification, provisional transfer, adjudication and final credit.
def notice (year refundYear : Nat) (byDeadline complete : Bool) :=
 byDeadline && complete && (refundYear == year+1)
def hold (cert refund : Nat) := if 5000 ≤ refund then min cert refund else 0
def meets (debt refund : Nat) : Prop := 5000 ≤ debt ∧ 5000 ≤ refund
def ready (determined defaulted stayed : Bool) : Prop :=
 (determined ∨ defaulted) ∧ ¬ stayed
def credit (cert refund due : Nat) (determined defaulted stayed : Bool) :=
 if (determined || defaulted) && !stayed && decide (5000 ≤ due ∧ 5000 ≤ refund)
 then min due (hold cert refund) else 0
--@ 23492 | 及时完整通知只能启动次一日历年退款的抵销，逾部门指定截止日也不通过 | 已确定申报完整性和适用的截止日，不推断债务本身是否有效
theorem nextYear (n : Nat) : notice n (n+1) true true ∧ ¬notice n (n+2) true true ∧
 ¬notice n (n+1) false true := by simp [notice]
--@ 23490 23491 23493 | 仅按第5条首段计算出正暂存额而未通过第2条最终抵债金额门槛，当且仅当退款至少50美元且认证债务为1至4999美分 | 假设通知已到达且认证金额等于最终债务；第3条受全章限制，未证明低额请求可合法进入流程
theorem gap (cert refund : Nat) :
 (0 < hold cert refund ∧ ¬ meets cert refund) ↔
 5000 ≤ refund ∧ 0 < cert ∧ cert < 5000 := by
 unfold hold meets
 split <;> omega
--@ 23490 23493 23494 23496 | 初始债务和退款都达门槛时，听证下调后的债务若用于重检门槛，正额暂存却不能最终入账恰在核定额低于50美元时发生 | 单笔一般债权，听证结束未中止；按核定额重检为解释假设，不裁断应采何时点
theorem adjustedGap (cert refund due : Nat) (h : meets cert refund) :
 (0 < hold cert refund ∧ credit cert refund due true false false = 0) ↔ due < 5000 := by
 unfold meets at h
 simp [credit,hold,h.2]
 omega
--@ 23490 23493 23494 23496 23497 | 认证债务及退款各50美元，听证核减1美分时暂存为50美元，若按最终额复核则本模型抵债为零；未核减时可入账50美元 | 合法通知、无其他债务与费用、无配偶份额，未定余额返还途径及时间
theorem cent : hold 5000 5000 = 5000 ∧ credit 5000 5000 4999 true false false = 0 ∧
 credit 5000 5000 5000 true false false = 5000 := by decide
--@ 23493 23495 23496 | 若第8条被读作须从托管中取出全额核定债务，退款达到门槛时足额可取当且仅当债务不超过认证额并且不超过退款 | 仅检验资金约束；不排除限额抵债读法或其他清偿途径，假设无中止、已具备终局事由
theorem liquidity (cert refund due : Nat) (h : 5000 ≤ refund) :
 due ≤ hold cert refund ↔ due ≤ cert ∧ due ≤ refund := by
 simp [hold,h]; omega
--@ 23493 23495 23496 | 认证债务和核定债务均为50.01美元且退款50美元时，全额提取差1美分，按托管余额封顶可入账50美元；法院中止使本次入账暂停 | 假定单笔且其余前提均成立，比较两种翻译，不是已确认法律冲突
theorem shortfall : hold 5001 5000 + 1 = 5001 ∧ credit 5001 5000 5001 true false false = 5000 ∧
 credit 5001 5000 5001 true false true = 0 := by decide
--@ 23490 23493 23495 23496 | 最终入账为正当且仅当有确定结果或程序失权且无中止、最终额和退款都至少50美元、认证额为正 | 采用最终额重检与托管余额封顶；不包含特别程序或遗漏通知
theorem finalConditions (c r d : Nat) (a b s : Bool) :
 0 < credit c r d a b s ↔ ready a b s ∧ meets d r ∧ 0 < c := by
 unfold credit ready meets hold
 cases a <;> cases b <;> cases s <;> simp <;> by_cases h : 5000 ≤ r <;> simp [h] <;> split <;> omega
--@ 23493 23496 23497 | 退款可分解为初始退回、最终抵债和托管中未用于抵债的余额，三者之和恒等于原退款 | 单一纳税人，忽略费用、利息和配偶请求，不推断所有余额均须在同一天支付
theorem conserved (c r d : Nat) (a b s : Bool) :
 let escrow := hold c r
 let applied := credit c r d a b s
 (r - escrow) + applied + (escrow - applied) = r := by
 simp only [credit,hold]
 by_cases h : 5000 ≤ r <;> simp [h] <;> split <;> omega
def contest (days : Nat) (written ivd : Bool) :=
 if ivd then none else some (written && decide (days ≤ 30))
--@ 23492 23493 23494 | 前次通知后第16日超出15日案头审查期限，转账通知寄出后第16日仍在通常30日书面争议期内；IV–D另走特别程序 | 两个起点分别计日，普通债务人、无顺延，未把第4条请求等同第5条书面申请
theorem twoNotices : ¬ (16 ≤ (15:Nat)) ∧ contest 16 true false = some true ∧
 contest 31 true false = some false ∧ contest 16 true true = none := by decide
def attributable (refund other days : Nat) (written : Bool) :=
 if written && decide (days ≤ 60) then refund - other else refund
--@ 23489 23493 | 跨州互抵的共同申报中，在第31日书面主张且证实的非债务人份额可使可归属金额下降；通常第5条听证路径已过30日 | 两个不同程序，起点均假设第0日，份额真实且已确定；非跨州情形不套用60日
theorem distinctTracks : attributable 6000 1000 31 true = 5000 ∧
 attributable 6000 1000 61 true = 6000 ∧ contest 31 true false = some false := by decide
end MA.Refund
#print axioms MA.Refund.nextYear
#print axioms MA.Refund.gap
#print axioms MA.Refund.adjustedGap
#print axioms MA.Refund.cent
#print axioms MA.Refund.liquidity
#print axioms MA.Refund.shortfall
#print axioms MA.Refund.finalConditions
#print axioms MA.Refund.conserved
#print axioms MA.Refund.twoNotices
#print axioms MA.Refund.distinctTracks
