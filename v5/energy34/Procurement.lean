import Std
namespace MA.Procurement34

def credit (gen usePower : Nat) := gen > usePower
def billEnergy (gen usePower : Nat) := gen < usePower
-- https://www.mass.gov/doc/220-cmr-1800-net-metering-effective-december-20-2024/download
--% m220-61 | 220 CMR 18.03(3)–(4) | 同一计费期既不触发超发计信用也不触发净消费计费，恰在发用电量相等时 | 2024年12月版，限所列合格设施和主客户，不推论其他费项或既有结余
theorem parity (g u : Nat) :
    (¬credit g u ∧ ¬billEnergy g u ↔ g = u) ∧ ¬(credit g u ∧ billEnergy g u) := by
  unfold credit billEnergy; omega

def validReview (day age : Nat) := day ≤ 15 ∧ age ≤ 12
def dailyExposure (day : Nat) := 500*(day-15)
-- https://www.mass.gov/files/220_cmr_19.00_1-27-17.pdf
--% m220-62 | 220 CMR 19.04(5) | 5月内按时提交却超过复核更新窗口时，不能仅凭提交日期判定计划合规；按迟交天数计算的金额仍为零 | 日为五月日期，复核年龄按对应月周年，未满足更新不自动等同迟交，罚款属裁量
theorem stale (d m : Nat) :
    (¬validReview d m ∧ dailyExposure d = 0) ↔ d ≤ 15 ∧ m > 12 := by
  unfold validReview dailyExposure; omega

def sampled (made tested : Nat) := made ≤ 10*tested
def raiseRate (tested bad : Nat) := tested ≤ 10*bad
-- https://www.mass.gov/doc/220-cmr-2000-4-29-22/download
--% m220-63 | 220 CMR 20.12(4) | 适用随机抽检的月度统计中，100个做10个检验且1个不合格，抽检达最低比例仍触发下月上调；多检1个均合格则不触发 | 仅比较两种分母，正数样本，适用通常最低率，不解读增加5%的基数，不给操作标准
theorem denominators : sampled 100 10 ∧ raiseRate 10 1 ∧
    sampled 100 11 ∧ ¬raiseRate 11 1 := by unfold sampled raiseRate; decide

def reserved (kw installed : Nat) (netMetered : Bool) :=
  kw ≤ 6000 ∧ installed ≤ 30000 ∧ ¬netMetered
-- https://www.mass.gov/files/220_cmr_21.00_5_24_13.pdf
--% m220-64 | 220 CMR 21.05(3) | 六兆瓦项目与全州既有三十兆瓦技术恰好双双不超限，仍可因符合I、II或III类净计量资格而被排除 | 千瓦，2012年4月1日前全州容量以DOER认定为准，10%预留且已满足地区、类别和单独竞标条件，不推定授予
theorem dualCap (net : Bool) :
    (reserved 6000 30000 net ↔ ¬net) ∧ ¬reserved 6001 30000 net ∧
    ¬reserved 6000 30001 net := by cases net <;> unfold reserved <;> decide

def eventEffort (emergencyPhase critical immediate unscheduled : Bool) :=
  !(emergencyPhase || (critical && immediate && unscheduled))
def annualMunicipal (paper email : Bool) := paper || email
def eventMunicipal (paper email : Bool) := paper && email
-- https://www.mass.gov/files/220_cmr_22.00_6_20_14_0_0.pdf
--% m220-65 | 220 CMR 22.03(1)–(2),22.04 | 仅电邮满足市政年度通知渠道却不足通常作业通知；非紧急阶段的关键事件只有立即且非计划作业才免本次善意通知努力 | 次年有计划作业，针对市政官员，年度另行通知主管，未获22.06例外，不影响其他法源
theorem channels (urgent unplanned : Bool) :
    annualMunicipal false true ∧ ¬eventMunicipal false true ∧
    (¬eventEffort false true urgent unplanned ↔ urgent ∧ unplanned) := by
  cases urgent <;> cases unplanned <;> decide

def priceBlock (old oldTx next nextTx : Nat) := next+nextTx ≥ old+oldTx
-- https://www.mass.gov/files/220_cmr_23.00_3_24_17.pdf
--% m220-66 | 220 CMR 23.04(5) | 新海风报价单价下降却触发不予批准，恰在输电费用增幅抵消全部降幅时，包括恰抵消 | 2017年版后续征求，统一每兆瓦时成本单位，不推定现行价限或其他批准条件
theorem transmission (old tx next fee : Nat) (h : next < old) :
    priceBlock old tx next fee ↔ old-next ≤ fee-tx := by
  unfold priceBlock; omega

-- Elapsed day stamps for decision and filing. The other clock uses its calendar anniversary.
def rejectAll (filed : Nat) (complete : Bool) := filed ≤ 20 ∧ complete
def review (decision anniversary : Nat) := decision ≤ anniversary
-- https://www.mass.gov/files/220_cmr_24.00_3_24_17.pdf
--% m220-67 | 220 CMR 24.04(12) | 所有方案均不合理时，配电公司按第20日备齐提交，用公司决定日错算主管复核截止将漏掉恰在两四月周年之间的及时决定 | 2017年版历史征求，年历对应日由外部确定，不将月换固定日数，主管仍可令复议
theorem filingAnchor (before actual date : Nat) :
    rejectAll 20 true ∧
    (review date actual ∧ ¬review date before ↔ before < date ∧ date ≤ actual) := by
  simp [rejectAll,review]; omega

end MA.Procurement34
#print axioms MA.Procurement34.parity
#print axioms MA.Procurement34.stale
#print axioms MA.Procurement34.denominators
#print axioms MA.Procurement34.dualCap
#print axioms MA.Procurement34.channels
#print axioms MA.Procurement34.transmission
#print axioms MA.Procurement34.filingAnchor
