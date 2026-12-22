import Std
namespace MA.Pilots32
-- https://www.masspilotage.com/_files/ugd/eb45d8_0097336e2f324b079590f998fc6d0570.pdf
-- https://www.masspilotage.com/_files/ugd/978a04_7f8cbd1ea864439c9f15e11110aada6c.pdf
-- https://www.masspilotage.com/_files/ugd/eb45d8_7d726eb54d9c4809916e2e6072561207.pdf

-- Compare numerical thresholds only. Districts, stages and voter populations differ.
def reportsOne (n r : Nat) := 3*n ≤ 4*r
def reportsTwo (n r : Nat) := n < 2*r
def letterOne (n r : Nat) := 3*n < 4*r
def requestLetter (trips done months : Nat) := 4*trips ≤ 5*done ∧ 10 ≤ months
--% m995-10 | 995 CMR 2.08(1)(i)2 | 第一地区书面报告的最低不同出具人数是总数四分之三向上取整 | 仅合格报告人数，固定当期持证者，未考虑豁免或其余条件
theorem distinctReports (n r : Nat) : reportsOne n r ↔ (3*n+3)/4 ≤ r := by
  unfold reportsOne
  omega
--% m995-15 | 995 CMR 3.08(1)(i)2 | 相同规模下，达到第二区严格多数而未达第一区报告比例的人数区间 | 严格过半，报告内容均合格，分别按两区普通程序测试，非重复管辖
theorem majorityDifference (n r : Nat) :
    (reportsTwo n r ∧ ¬ reportsOne n r) ↔ n/2+1 ≤ r ∧ r < (3*n+3)/4 := by
  unfold reportsOne reportsTwo
  omega
--% m995-15 | 995 CMR 3.08(1)(i)2 | 两报告门槛能区分申请人的持证人数恰为三或至少五 | 假定可选任意人数出具合格报告，排除空组，不主张实际编制
theorem rosterGap (n : Nat) :
    (∃ r ≤ n, reportsTwo n r ∧ ¬ reportsOne n r) ↔ n = 3 ∨ n ≥ 5 := by
  constructor
  · rintro ⟨r, _, h⟩
    rw [majorityDifference] at h
    omega
  · intro h
    refine ⟨n/2+1, by omega, ?_⟩
    rw [majorityDifference]
    omega
--% m995-10 | 995 CMR 2.17(2)(i) | 恰好四分之三能过受训报告门槛却不能通过后续能力信表决，分歧要求总数为四的倍数 | 把两种人员总体的规模与赞成人数设成相同值比较，未认定两组为同一人群
theorem strictVote (n r : Nat) :
    (reportsOne n r ∧ ¬ letterOne n r) ↔ n % 4 = 0 ∧ r = 3*(n/4) := by
  unfold reportsOne letterOne
  omega
--% m995-10 | 995 CMR 2.17(2)(i) | 完成十个月且五次中完成四次可请求能力信，八人中六赞成仍不足 | 只测试比例与时间，五次是假想分母，十个月已届满
theorem requestNotAcceptance : requestLetter 5 4 10 ∧ ¬ letterOne 8 6 := by
  unfold requestLetter letterOne
  omega
--% m995-11 | 995 CMR 4.10(2)(a)–(d) | 第三地区普通合格海勤外的低运转船日数即使按上限折算仍不足两年的充要条件 | 普通合格日不重复，五年窗口已处理，计入的后备船日均合格，不预设有权获上限或满足职务限制
theorem reserveShortfall (full reserve : Nat) :
    (∀ credit : Nat, credit ≤ reserve → 2*full + credit < 720) ↔
      full < 360 ∧ reserve < 2*(360-full) := by
  constructor
  · intro h
    specialize h reserve (by omega)
    omega
  · intros
    omega
--% m995-11 | 995 CMR 4.24(7) | 第三地区原费率合法但拟涨额超出第一区同项上限的精确界限 | 固定可比项目和第一区费率，不对单列过境服务或调价权作推断
theorem rateRoom (one three delta : Nat) (h : three ≤ one) :
    ¬ (three + delta ≤ one) ↔ one - three < delta := by omega

end MA.Pilots32
#print axioms MA.Pilots32.distinctReports
#print axioms MA.Pilots32.majorityDifference
#print axioms MA.Pilots32.rosterGap
#print axioms MA.Pilots32.strictVote
#print axioms MA.Pilots32.requestNotAcceptance
#print axioms MA.Pilots32.reserveShortfall
#print axioms MA.Pilots32.rateRoom
