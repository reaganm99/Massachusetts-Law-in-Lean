import Std
namespace MA.Utility34
-- https://www.mass.gov/doc/220-cmr-11200-12-11-20/download
-- https://www.mass.gov/doc/220-cmr-11300-12-11-20/download
-- https://www.mass.gov/doc/220-cmr-11400-1/download
-- https://www.mass.gov/doc/220-cmr-11500-v2/download
-- https://www.mass.gov/files/220_cmr_125.00.pdf
-- https://www.mass.gov/files/220_cmr_126.00_final_10_3_08_notice_of_cor.pdf
-- https://www.mass.gov/files/220_cmr_149.00.pdf
-- https://www.mass.gov/doc/220-cmr-15100-1/download

-- These are isolated regulatory predicates, not engineering decisions.
--% m220-91 | 220 CMR 112.03 | 紧急口头例外先请求后获准时，从请求日算七日会误拒部分有效书面确认 | 已获准，确认不早于批准，按日，非普通书面决定的上诉期限
theorem confirmAfterGrant (request grant confirm : Nat)
    (order : request ≤ grant ∧ grant ≤ confirm) :
    (confirm-grant ≤ 7 ∧ ¬confirm-request ≤ 7) ↔
      confirm-grant ≤ 7 ∧ 7-(confirm-grant) < grant-request := by omega
def lowPipe (feetInches strain : Nat) (exposedUndermined near sheetRemains : Prop) :=
  60 < feetInches ∧ (exposedUndermined ∨ (near ∧ ¬sheetRemains) ∨ strain > 500)
--% m220-92 | 220 CMR 113.02 与 113.07(3) | 对影响角内平行低压铸铁管，保留原用挡板仅在深沟、靠边、无暴露掏空并且预测应变未超界时改变这一支 | 按英寸和微应变，靠边事实已判，排除113.04(5)日常作业，非施工建议
theorem sheetDifference (depth strain : Nat) (bad near : Prop) :
    (lowPipe depth strain bad near False ∧ ¬lowPipe depth strain bad near True) ↔
      60 < depth ∧ near ∧ ¬bad ∧ strain ≤ 500 := by
  unfold lowPipe
  grind
--% m220-92 | 220 CMR 113.07(3) | 当暴露掏空另已成立时，保留挡板不能解除本项更换要求 | 低压管深沟平行且位于影响角内，排除113.04(5)日常作业
theorem exposureIndependent (depth strain : Nat) (near sheet : Prop) (h : depth > 60) :
    lowPipe depth strain True near sheet := by
  exact ⟨h,Or.inl trivial⟩
--% m220-93 | 220 CMR 114.04 | 若二级泄漏在满十二个月时才消除，中间仅复评一次要使两个间隔均不超过六月，复评只能在第六月点 | 按分类至消除时间间隔读法，未含位置与程度要求的更高频率，不是维护计划
theorem middleEvaluation (m : Nat) :
    (m ≤ 6 ∧ 12 ≤ m+6) ↔ m = 6 := by omega
def priority (feet : Nat) (qualifying workRequired : Prop) :=
  qualifying ∧ feet ≤ 50 ∧ workRequired
--% m220-93 | 220 CMR 114.02 与 114.06 | 把校区边界误写为不到五十英尺只会遗漏恰五十英尺且另有维修或更换要求的适格校园项目 | 适格学校地块距离已知，仅测优先顺序，不产生新维修义务
theorem schoolBoundary (d : Nat) (campus required : Prop) :
    (priority d campus required ∧ ¬(campus ∧ d < 50 ∧ required)) ↔
      d = 50 ∧ campus ∧ required := by
  unfold priority
  grind
def lauf (purchased delivered used : Int) := purchased - (delivered + used)
--% m220-94 | 220 CMR 115.02 与 115.04 | 漏减自用量会使未计量差额由非正转正的精确区间是购入大于交付且不超过交付与自用之和 | 同一时期同单位的有符号账面差额，不把差额解释为实际泄漏
theorem signSwitch (p d u : Int) :
    (lauf p d u ≤ 0 ∧ lauf p d 0 > 0) ↔ d < p ∧ p ≤ d+u := by
  unfold lauf
  omega
--% m220-94 | 220 CMR 115.02 与 115.04 | 相同差额和购入总量不能还原用户交付量，故不能仅从差额重建报告的交付字段 | 整数示例，未评估数据质量或其他应填项目
theorem deliveredNotIdentified :
    lauf 100 92 3 = lauf 100 90 5 ∧ (92 : Int) ≠ 90 := by unfold lauf; decide
--% m220-95 | 220 CMR 125.20(1)(b) | 若日历年内需两次相隔至少三月的巡视，仅有一次且已到十月才作，年内已无可行的第二次同日号时点 | 按月份整数同日号，只查例行两次要求，运行情况额外要求另计
theorem latestFirst (first : Nat) (h : 1 ≤ first ∧ first ≤ 12) :
    (¬∃ second ≤ 12, first+3 ≤ second) ↔ 10 ≤ first := by
  constructor
  · intro n
    by_cases cut : 10 ≤ first
    · exact cut
    · exact False.elim (n ⟨12,by omega,by omega⟩)
  · rintro h1 ⟨s,_,_⟩
    omega
--% m220-96 | 220 CMR 126.01 Electric Supply Lines | 线间电压恰四百伏时两处严格比较都未给信号线分档，与对地上限分开 | 只审两比较的字面范围，未排除其他定义或推定豁免
theorem signalGap (v : Nat) : (¬(v > 400 ∨ v < 400)) ↔ v = 400 := by omega
--% m220-96 | 220 CMR 126.01 | 通信条目的电压功率数值条件与信号线强制供电分类在数字上可重叠 | 只设假想比较值，另假设信号用途，非实际电路或互斥分类主张
theorem numericOverlap :
    ∃ ground between power : Nat, ground ≤ 400 ∧ between ≤ 750 ∧
    power ≤ 150 ∧ between > 400 ∧ between = 2*ground := by
  exact ⟨250,500,100,by decide⟩
--% m220-97 | 220 CMR 149.02(3)–(4) | 会议安排不早于第三十日时，书面答复同时满足三十日与最晚会日两上限等价于满足前者 | 以通知作成日为零，假定两款累计适用，非授权延期
theorem dualFiling (conference written : Nat) (h : conference ≥ 30) :
    (written ≤ 30 ∧ written ≤ conference) ↔ written ≤ 30 := by omega
--% m220-97 | 220 CMR 149.02(3)–(4) | 仅取会议日为上限会多允许的答复日数恰是会议超出第三十日的日数 | 两种读取的时间差，未判逾期救济，按日历整数
theorem conferenceExtra (c r : Nat) :
    (r ≤ c ∧ ¬r ≤ 30) ↔ 0 < r-30 ∧ r-30 ≤ c-30 := by omega
--% m220-98 | 220 CMR 151.01(9) | 实施计划的六十日若从书面确认而非收到修订标准起算，额外日期由实际确认延迟决定 | thereof回指比较，工作日另判，按实际经过自然日计延迟
theorem acknowledgementLag (lag sent : Nat) :
    (sent ≤ lag+60 ∧ ¬sent ≤ 60) ↔ 1 ≤ sent-60 ∧ sent-60 ≤ lag := by omega

end MA.Utility34
#print axioms MA.Utility34.confirmAfterGrant
#print axioms MA.Utility34.sheetDifference
#print axioms MA.Utility34.exposureIndependent
#print axioms MA.Utility34.middleEvaluation
#print axioms MA.Utility34.schoolBoundary
#print axioms MA.Utility34.signSwitch
#print axioms MA.Utility34.deliveredNotIdentified
#print axioms MA.Utility34.latestFirst
#print axioms MA.Utility34.signalGap
#print axioms MA.Utility34.numericOverlap
#print axioms MA.Utility34.dualFiling
#print axioms MA.Utility34.conferenceExtra
#print axioms MA.Utility34.acknowledgementLag
