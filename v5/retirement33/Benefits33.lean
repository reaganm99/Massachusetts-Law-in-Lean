import Std
namespace MA.Benefits33
-- https://www.mass.gov/regulations/840-CMR-300-internal-revenue-code-compliance-provisions
-- https://www.mass.gov/regulations/840-CMR-900-approval-of-retirement-board-decisions
-- https://www.mass.gov/regulations/840-CMR-1000-standard-rules-for-disability-retirement
-- https://www.mass.gov/regulations/840-CMR-1300-service-purchases-and-buybacks

-- Compare two definitions at the level of the disputed portion, not an entitlement
-- to transfer between plans. Assume no overriding board-specific rollover rule.
def outgoing (year amount : Nat) (taxable afterTax : Prop) :=
  amount ≥ 200 ∧ (taxable ∨ (2002 ≤ year ∧ afterTax))
def buyback (taxable hardship : Prop) := taxable ∧ ¬hardship
--% m840-55 | 840 CMR 3.07 | 在已符合目的地条件、年度预期总额达标时，将不计入总收入一概排除会错拒2002年起的税后雇员缴款部分 | 1993起默认规则，美元整数，排除其他排除项及地方替代规则，限本段
theorem afterTaxShift (year amount : Nat) (taxable contributed : Prop) :
    (outgoing year amount taxable contributed ∧ ¬(amount ≥ 200 ∧ taxable)) ↔
    200 ≤ amount ∧ 2002 ≤ year ∧ contributed ∧ ¬taxable := by
  unfold outgoing
  grind
--% m840-55 | 840 CMR 3.07 | 年度总额199与200美元的差异并不授权在2007年走列明的Roth IRA税后转入途径 | 仅税后非应税部分和列举Roth入口，单年一次分配，尚须其他条件
theorem rothThreshold :
    ¬outgoing 2007 199 False True ∧ outgoing 2007 200 False True ∧ ¬2008 ≤ 2007 := by
  simp [outgoing]
--% m840-65 | 840 CMR 13.01 与 3.07 | 若把缴费年限买回页定义用于该页，非困难款下两处过滤双向分歧有不同来源 | 网页定义回指13.08未解，取同一部分作比较，未从13.01漏列金额推出许可，两种业务分别测试
theorem transferDirections (y amount : Nat) (tax contrib : Prop) :
    ((outgoing y amount tax contrib ∧ ¬buyback tax False) ↔
      (amount ≥ 200 ∧ y ≥ 2002 ∧ contrib ∧ ¬tax)) ∧
    ((buyback tax False ∧ ¬outgoing y amount tax contrib) ↔
      (tax ∧ amount < 200)) := by
  unfold outgoing buyback
  grind
--% m840-65 | 840 CMR 13.01 Eligible Rollover Distribution | 定期等额给付若另属终身系列，改短指定期间仍不能退出本排除，非终身才会在十年处分流 | 假设定义适用于本页，至少每年，终身包含所列寿命和联合寿命条件，其他排除另查
theorem periodicPayments (life : Prop) (short long : Nat) (a : short < 10) (b : 10 ≤ long) :
    ((life ∨ long ≥ 10) ∧ ¬(life ∨ short ≥ 10)) ↔ ¬life := by grind

def dispatch (disability approved inactive : Prop) (elapsed : Nat) :=
  approved ∨ (inactive ∧ ((disability ∧ elapsed > 30) ∨ (¬disability ∧ elapsed > 90)))
--% m840-61 | 840 CMR 9.01 | 同日通知后，仅残疾退休通过发送分支的期间是未获批准、无行动且已过30日尚未过90日 | 以整日结束后次日为首日，只测发送决定，不视为待遇计算通过
theorem dispatchInterval (a i : Prop) (d : Nat) :
    (dispatch True a i d ∧ ¬dispatch False a i d) ↔
      ¬a ∧ i ∧ 31 ≤ d ∧ d ≤ 90 := by
  unfold dispatch
  grind

-- Cardinality only. The count of distinct items from a finite pool cannot
-- exceed the pool. The model does not decide representativeness.
def requested (population sampleSize : Nat) :=
  2 ≤ sampleSize ∧ population ≤ 20*sampleSize
def minimumCount (n : Nat) := max 2 ((n+19)/20)
--% m840-61 | 840 CMR 9.03 半年度样本 | 六个月内系统计算的代表样本数量下限等于向上取整的百分之五与二的较大者 | 假设适用半年摘要，数量是必要条件，未证明代表性
theorem minimumSample (n k : Nat) : requested n k ↔ minimumCount n ≤ k := by
  unfold requested minimumCount
  omega
--% m840-61 | 840 CMR 9.03 半年度样本 | 若须提交且每笔计算至多入样一次，则无可行样本数的充要条件是六个月内不足两笔 | 数量层，无特殊豁免，零笔是否仍用系统须另核，非现实违规认定
theorem lowVolume (n : Nat) : (¬∃ k ≤ n, requested n k) ↔ n < 2 := by
  constructor
  · intro h
    apply Classical.byContradiction; intro h'
    exact h ⟨n, Nat.le_refl n, by unfold requested; omega⟩
  · rintro h ⟨k,hk,hreq⟩
    unfold requested at hreq
    omega
--% m840-61 | 840 CMR 9.03 半年度样本 | 两笔至四十笔只需满足至少两笔的数值下限，第四十一笔使最低量变为三笔 | 未声称数量充分或可重复取样
theorem tierChange (n : Nat) (h : 2 ≤ n) :
    (minimumCount n = 2 ↔ n ≤ 40) ∧ minimumCount 41 = 3 := by
  unfold minimumCount
  omega
def capped (n k : Nat) := k ≤ n ∧ min n (minimumCount n) ≤ k
--% m840-61 | 840 CMR 9.03 半年度样本 | 若假设少于两笔时全报，只在零笔或一笔且全报时才新增可行样本数 | 对照修订假设，未在原文找到这种自动例外，不推可合法替代
theorem censusRepair (n k : Nat) :
    (capped n k ∧ ¬requested n k) ↔ n < 2 ∧ k = n := by
  rw [minimumSample]
  unfold capped minimumCount
  omega
--% m840-61 | 840 CMR 9.03 半年度样本 | 允许重复与要求不同的样本在仅有一笔时分流，重复两次只解决计数 | 假设有放回可重复记笔，不主张具有代表性，未认定机关接受
theorem replacementWitness : requested 1 2 ∧ ¬∃ k ≤ 1, requested 1 k := by
  exact ⟨by unfold requested; decide, (lowVolume 1).mpr (by decide)⟩

def ordinaryConsideration (leadHours : Nat) (special : Prop) := leadHours ≥ 48 ∨ special
--% m840-62 | 840 CMR 10.08 | 10.10(5)回指例外只在不足48小时改变通常不考虑分开检查的限制 | 例外事实外给，能提交不等于必须受理，未禁止其他酌情处理
theorem lateRequest (hours : Nat) :
    (ordinaryConsideration hours True ∧ ¬ordinaryConsideration hours False) ↔ hours < 48 := by
  simp [ordinaryConsideration]
--% m840-62 | 840 CMR 10.10 | 若成员书面同意且有一至两医到场，缺席者各另检查时，另查人数为一或二 | 三医面板，未合并人数成场次数，未将书面同意推广到其他程序
theorem separateDoctors (attend : Nat) (h : 0 < attend ∧ attend < 3) :
    (3-attend = 1 ∨ 3-attend = 2) ∧ attend + (3-attend) = 3 := by omega
--% m840-62 | 840 CMR 10.10 | 申请人虽书面放弃十四日通知，其他未放弃的当事人在短通知下仍可使全员通知条件未达 | 存在另一个享有通知权者且未放弃，统一通知日，限通知间隔
theorem waiverPersonal (applicantWaiver : Prop) (days : Nat) :
    ((14 ≤ days ∨ applicantWaiver) ∧ ¬14 ≤ days) ↔
    applicantWaiver ∧ days < 14 := by grind

end MA.Benefits33
#print axioms MA.Benefits33.afterTaxShift
#print axioms MA.Benefits33.rothThreshold
#print axioms MA.Benefits33.transferDirections
#print axioms MA.Benefits33.periodicPayments
#print axioms MA.Benefits33.dispatchInterval
#print axioms MA.Benefits33.minimumSample
#print axioms MA.Benefits33.lowVolume
#print axioms MA.Benefits33.tierChange
#print axioms MA.Benefits33.censusRepair
#print axioms MA.Benefits33.replacementWitness
#print axioms MA.Benefits33.lateRequest
#print axioms MA.Benefits33.separateDoctors
#print axioms MA.Benefits33.waiverPersonal
