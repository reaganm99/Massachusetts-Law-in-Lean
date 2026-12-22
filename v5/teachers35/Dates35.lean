import Std
namespace MA.Dates35
-- https://www.mass.gov/doc/700-cmr-9-driving-on-state-highways/download
-- https://mtrs.state.ma.us/about-us/807-cmr-22-00-interest-incorrect-payments/
-- https://mtrs.state.ma.us/about-us/807-cmr-23-00-effective-date-service-purchase-interest-rate/
-- https://masscannabiscontrol.com/document/935-cmr-500-000-adult-use-of-marijuana-effective-09-11-26-pdf/
-- https://masscannabiscontrol.com/document/935-cmr-501-000-medical-use-of-marijuana-effective-09-11-26-pdf/
-- https://www.mass.gov/doc/940-cmr-39-shared-appreciation-mortgages/download
-- https://www.massschoolbuildings.org/wp-content/uploads/2026/08/Regulations-FINAL-for-Website-.pdf

def credit (principal : Nat) := principal + principal / 100
--% m807-36 | 807 CMR 22.01–22.03 | 差额一万元跨两次年末，按假定年率百分之一复利比单利多一元 | 未豁免且无中间偿付，假设年率，数字可整除，不设取整政策
theorem compound : credit (credit 10000) = 10000 + 2*100 + 1 := by decide
def rate (filing low invoice : Nat) (can : Bool) :=
  if can && low < filing then invoice else filing
--% m807-37 | 807 CMR 23.02–23.03 | 若曾可撤回并以较低率重申就推定开单日，开单利率高于原率时，推定反而提高适用率 | 假定未反驳推定且低点对应可重申日，若要求降息持续至开单则不适用，未认定实际利率
theorem reversal (f l i : Nat) (can : Bool) :
    (f < rate f l i can) ↔ can = true ∧ l < f ∧ f < i := by
  cases can <;> simp [rate]
  split <;> omega
--% m807-37 | 807 CMR 23.03 | 假定申请、期间低点、开单依次为500、400、600个基点，按曾经可降与开单时仍可降两种解释相差100基点 | 仅解释敏感性，低点可重申，无实际个案
theorem dip : rate 500 400 600 true = rate 500 600 600 true + 100 := by decide
def closed (days : Nat) (reopening : Prop) := 60 < days ∧ ¬reopening
def voided (ceased relocated approved : Prop) := ceased ∨ (relocated ∧ ¬approved)
--% m935-19 | 935 CMR 500.002、500.103 | 已获搬迁许可也不能阻断停业事由，无实质重开行动且停业无交易时第60与61日有别 | 只测关闭且未交易路径，排除其他实际或表见终止的认定
theorem permittedMove :
    ¬voided (closed 60 False) True True ∧ voided (closed 61 False) True True := by
  simp [voided,closed]
--% m935-20 | 935 CMR 501.002、501.103 | 医疗机构条款若把无许可误读为两个事由的共同条件，漏掉的恰是已获许可却另有停业事由的情形 | 假定实际搬迁，停业认定外给，仅测试失效分句
theorem medical (ceased approved : Prop) :
    (voided ceased True approved ∧ ¬((ceased ∨ True) ∧ ¬approved)) ↔
      ceased ∧ approved := by unfold voided; grind
--% m963-118 | 963 CMR 2.03(4)(a) | 两个财年预算均100，第一年支出40，第二年60，合并可过半数线但逐年不行 | 自1999财年起的两个相关年度，其他各年合规，未处理其他审批条件
theorem pool : 2*(40+60) ≥ 100+100 ∧ ¬(2*40 ≥ 100 ∧ 2*60 ≥ 100) := by decide
--% m720-54-80 | 700 CMR 9.03(1)(l)、9.04(2)(o) | 无人看管连续停放超过30分钟且仅见限制告示时，限制告示成立而拖车区告示条件不成立 | 假设适用同一休息区，各类告示单独判断，不推定实际拖移结果
theorem signs (minutes : Nat) (restriction tow : Prop) :
    ((30 < minutes ∧ restriction) ∧ ¬(30 < minutes ∧ tow)) ↔
    31 ≤ minutes ∧ restriction ∧ ¬tow := by grind
def full (gross cost : Nat) := if 5000 < cost then gross-cost else gross
--% m940-ext88-96 | 940 CMR 39.02 | 单项合格改良价值超过5000时，仅扣超额部分所得估值比扣全额恰高5000，否则相同 | 假设有记录且业主支付，排除承保例外，原估值不低于成本，未处理多笔合并
theorem difference (gross cost : Nat) (h : cost ≤ gross) :
    gross-(cost-5000) - full gross cost = if cost > 5000 then 5000 else 0 := by
  unfold full
  split <;> omega


end MA.Dates35
#print axioms MA.Dates35.compound
#print axioms MA.Dates35.reversal
#print axioms MA.Dates35.dip
#print axioms MA.Dates35.permittedMove
#print axioms MA.Dates35.medical
#print axioms MA.Dates35.pool
#print axioms MA.Dates35.signs
#print axioms MA.Dates35.difference
