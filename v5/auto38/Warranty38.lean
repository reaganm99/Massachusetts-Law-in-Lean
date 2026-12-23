import Std
namespace MA.Warranty38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section7N1~4
-- https://www.mass.gov/doc/201-cmr-11-new-and-used-motor-vehicle-arbitration/download#page=10
-- All monetary variables in cents. One unresolved covered defect unless noted.
def stalled (ordered evidence allPapers : Prop) := ordered ∧ evidence ∧ allPapers
open Classical
def beyond (business eligible : Nat) (pause : Prop) :=
  if pause then business > 10 + min eligible 21 else business > 10
--@ 28118 8002 8003 8004 | 若把11.16(4)对11.18的引用理解为须另满足厂家保修条件，相比只要求法定订件与完整收据，恰在额外条件不成立、凭证齐全、累计停用超十日且可扣天数足以回到十日以内时翻转 | 只测同一承保故障且未达三次维修。额外条件与厂家保修排除的先后另核。eligible为经日历筛选后可扣的工作日，上限另用原文21日，非统一换算
theorem citation (days eligible : Nat) (order evidence papers manufacturer : Prop) :
    (beyond days eligible (stalled order evidence papers ∧ manufacturer) ∧
      ¬beyond days eligible (stalled order evidence papers)) ↔
    order ∧ evidence ∧ papers ∧ ¬manufacturer ∧ 11 ≤ days ∧
       days ≤ 31 ∧ days ≤ 10+eligible := by
  classical
  unfold beyond stalled
  split <;> split <;> grind
--@ 28118 8002 8003 8004 | 第十一工作日有一天符合订件与凭证要求，不存在厂家保修，强加厂家条件与非适用时不另加条件对是否超过十日结果相反 | 11.16(4)原文指11.18，11.17(2)(3)独立规定凭证，假设是非厂家承保但依法有经销商保障。未断言原文有笔误
theorem oneDay :
    beyond 11 1 (stalled True True True ∧ False) ∧
    ¬beyond 11 1 (stalled True True True) := by
  classical
  simp [beyond,stalled]
--@ 28118 8002 8003 | 两次各停用六个工作日，完整凭证可各停算一天；缺任一笔附件就超过十日 | 假设两笔订件及时、无重复日、厂家条款不另加门槛，其他停算事由不存在，故障一直存在
theorem twoReceipts (a b : Bool) :
    (¬beyond 12 (a.toNat+b.toNat) True) ↔ a ∧ b := by
  cases a <;> cases b <;> simp [beyond]
--@ 28118 8002 | 若把超过21天的零件等待全部直接从工作日计数中扣除，可能同时混淆保修延长与维修停算。累计至少32个工作日时即使扣满21也超十日 | 前提为同一适格故障、无其他停算；不假设自然日皆为工作日。第二项仅为错误算法的算术反例
theorem separateClocks (days eligible : Nat) (h : days ≥ 32) :
    beyond days eligible True ∧ (¬(days > 10+eligible) ↔ eligible ≥ days-10) := by
  simp only [beyond, if_true]
  omega

-- Inspection during discovery does not count toward the number of attempts.
def attempts (repairs diagnoses : Nat) := 3 ≤ repairs + diagnoses
--@ 28118 7994 8002 | 已返修后的单独诊断计一次，仲裁取证试车不计。误计一次试车恰在原维修及返修诊断合计两次时改变三次门槛 | 仅看同一反复故障，无重复计算；两个事件性质已核，排除停用天数独立路径，未认定每次取证都作出诊断
theorem diagnosticTest (repairs diagnoses : Nat) :
    (attempts repairs (diagnoses+1) ∧ ¬attempts repairs diagnoses) ↔
      repairs+diagnoses = 2 := by unfold attempts; omega

def copiedCost (pages actual : Nat) :=
  if 50 < pages then min actual (10*pages) else 0
--@ 7994 | 超过五十页可按全部页数计算实际复印成本上限；若每页成本至少十美分，只对超过五十的部分计费会少算上限五美元 | 限额度比较，提供者可免费，不推断实际收费
theorem pages (n cost : Nat) (h : 10*n ≤ cost) :
    copiedCost n cost - 10*(n-50) = (if 50 < n then 500 else 0) := by
  unfold copiedCost
  split <;> omega

-- Cutoffs use elapsed days; the twelve-month and six-month dates are external.
--@ 28118 8001 | 保修完整文本迟交可能使保修尚未开始时已到原交付起算的六个月仲裁申请点，存在过该点但尚未起算的一整日恰在相差至少两天 | 只对比两条时钟；未裁定迟交是否使仲裁顺延，11.15(3)保留权利，未排除其他救济
theorem lateCopy (sixMonths corrected : Nat) :
    (∃ day, sixMonths < day ∧ day < corrected) ↔ sixMonths+2 ≤ corrected := by
  constructor
  · rintro ⟨day,h,k⟩
    omega
  · intro h
    exact ⟨sixMonths+1, by omega⟩

--@ 28118 8006 | 若误把购买价定义中的融资费用计入七百美元适用门槛，恰在合格售价未到七百且融资费用足以补足缺口时改变判断 | 假定只有融资费一项差异；合格售价含折抵与相关收费，限价格路径，未推定回购净额
theorem finance (sale financeFee : Nat) :
    (sale < 70000 ∧ sale+financeFee ≥ 70000) ↔
    sale ≤ 69999 ∧ financeFee ≥ 70000-sale := by omega

--@ 28118 8004 | 假设厂家和经销商条款所涉保修范围相同、已转让且可执行、条款相容并已保障修复，仅漏交销售时的保修副本，会阻断规章列举的排除 | 只对比明列要件，法条(2)(A)(ii)起句称经销商签发后文称厂家。未断定不交副本时其他路径效果
theorem missingCopy (assigned enforceable consistent repaired copy : Prop) :
    let common := assigned ∧ enforceable ∧ consistent ∧ repaired
    (common ∧ ¬(copy ∧ common)) ↔ assigned ∧ enforceable ∧ consistent ∧ repaired ∧ ¬copy := by
  dsimp
  grind

end MA.Warranty38
#print axioms MA.Warranty38.citation
#print axioms MA.Warranty38.oneDay
#print axioms MA.Warranty38.twoReceipts
#print axioms MA.Warranty38.separateClocks
#print axioms MA.Warranty38.diagnosticTest
#print axioms MA.Warranty38.pages
#print axioms MA.Warranty38.lateCopy
#print axioms MA.Warranty38.finance
#print axioms MA.Warranty38.missingCopy
