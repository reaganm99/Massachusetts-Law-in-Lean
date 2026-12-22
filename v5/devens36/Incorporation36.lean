import Std
namespace MA.Incorporation36
-- https://devensec.com/rules-regs/decregs900.html
-- https://devensec.com/rules-regs/decregs506.html
-- https://www.mass.gov/doc/10th-edition-residential-chapter-1-scope-and-application/download
-- https://devensec.com/rules-regs/decregs502.html
-- https://www.mass.gov/doc/10th-edition-residential-chapter-11-energy-efficiency-amendments/download
-- https://devensec.com/rules-regs/decregs806.html
-- https://www.mass.gov/doc/310-cmr-19-solid-waste-management/download
-- https://devensec.com/rules-regs/decregs110.html
-- https://devensec.com/rules-regs/decregs305.html
-- https://devensec.com/rules-regs/decregs1001.html
-- https://devensec.com/rules-regs/decregs1004.html
-- https://devensec.com/rules-regs/decregs1010.html
-- https://devensec.com/rules-regs/decregs1011.html
-- https://devensec.com/rules-regs/decregs401.html
-- https://devensec.com/rules-regs/decregs403.html
-- https://devensec.com/rules-regs/decregs404.html

-- DEC recognizes State building codes. A building-permit exemption does not
-- declare satisfaction of the local land-use standards.
abbrev noFencePermit (inches : Nat) := inches≤84
abbrev fence (inches : Nat) (face clear : Bool) := inches≤72 ∧ face=true ∧ clear=true
--% m974-76 | 974 CMR 9.00 × 5.06 × 780 CMR 51.00 R105.2(2) | 州法不要求围栏建筑许可但地方住宅高度仍不合规的区间恰为73至84英寸 | 住宅区第十版，饰面朝邻地且视线安全，排除独立许可触发，仅比较两种法律效果
theorem fenceGap (h : Nat) :
 (noFencePermit h ∧ ¬fence h true true) ↔ 73≤h ∧ h≤84 := by
 simp [noFencePermit,fence] <;> omega

abbrev shedPermitFree (a : Nat) := a≤200
abbrev noMHC (a y : Nat) := a≤120 ∧ 5*a≤y
--% m974-76 | 974 CMR 9.00 × 5.06 × 780 CMR 51.00 R105.2(1) | 恰满足州许可豁免的单棚并不一定同时满足免MHC路径和地方覆盖率，两者间的面积差可随院子大小精确计算 | 规划适用的历史住宅地，独立单层工具棚为唯一附属建筑，无永久地基，后置隐蔽退距符合，面积与占地相等
theorem sheds (a y : Nat) :
 (shedPermitFree a ∧ ¬noMHC a y) ↔ min 120 (y/5)<a ∧ a≤200 := by
 unfold shedPermitFree noMHC;omega

abbrev localEnergy (plan actual : Nat) := plan≤60 ∧ actual≤60
abbrev newERI (plan actual cap : Nat) := plan≤cap ∧ actual≤cap
--% m974-76 | 974 CMR 9.00 × 5.02(1)(g) × 780 CMR 51.00 R406.5 | 对同一评分，地方两个60门槛都满足但基础版州表仍失败，恰在两值较高者超过适用上限且不超60 | 同一新建IRD R1单位、无豁免，选择州基础ERI路径，设计和完工均按可比的发电抵扣前整数HERS，非认定地方适用版本
theorem stricterBase (design built k : Nat) (h : k=52 ∨ k=55 ∨ k=58) :
 ((localEnergy design built ∧ ¬newERI design built k) ↔
  k<max design built ∧ max design built≤60) ∧
 (newERI design built k → localEnergy design built) := by
 unfold localEnergy newERI;omega

-- 8.06 incorporates the state waste-specific table. Restricted quantities
-- expressed in hundredths of the regulatory ton; generation week held fixed.
abbrev ban (date weekly : Nat) (residence : Bool) :=
 residence=false ∧ 20141001≤date ∧ weekly>(if date<20221101 then 100 else 50)
--% m974-70 | 974 CMR 8.06 × 310 CMR 19.006,19.017(3) | 2022年11月降档新增的商业有机物范围是周量超过半吨且不超一吨的非住宅来源 | 直接处置，吨取百分之一，同一实体同一口径，跨期对比，未计另有微量豁免，旧期按规范正文严格大于
theorem addedStream (q : Nat) (r : Bool) :
 (ban 20221101 q r ∧ ¬ban 20221031 q r) ↔ r=false ∧ 51≤q ∧ q≤100 := by
 cases r <;> simp [ban] <;> omega

def facilityBar (regulated approved handling : Bool) := regulated && !(approved && handling)
--% m974-70 | 974 CMR 8.06 × 310 CMR 19.017(3)(a)–(b) | 限制材料接收例外同时要求合规处理用途与获准计划，获准计划不使处置本身合法 | 限列明设施与材料，handling 只含按计划处理、回收或堆肥，排除其他例外，未推自动许可
theorem receipt (a h : Bool) :
 (facilityBar true false h ≠ facilityBar true a h) ↔ a=true ∧ h=true := by
 cases a <;> cases h <;> decide

def vestedClaim (existing health : Bool) := existing && !health
--% m974-70 | 974 CMR 8.06 × 1.10(b) × 310 CMR 19.017(3) | 符合旧许可的既有项目不能仅以既得权冻结第八章阈值，四分之三吨周量在新标准下仍进入限制范围 | 限旧有机物阈值对照，不以1.10决定州规独立效力，不推征罚
theorem noFreeze :
 ¬ban 20221031 75 false ∧ ban 20221101 75 false ∧
 ¬vestedClaim true true := by decide

-- 3.05 encourages innovation and directs the reader to 5.02. Conditions below
-- apply ONLY if the Residential I alternative is actually elected.
abbrev electedIRD (elected superior sensitive : Bool) (acres : Nat) :=
 elected=false ∨ (superior=true ∧ (25<acres ∨ sensitive=true))
--% m974-29 | 974 CMR 3.05 × 5.02(1)(b)–(d) | 促进创新不等于强制选择IRD；已优于传统方案但缺相邻兼容性说明时，相对未选者的新增特定要求恰在不超过25英亩时 | 住宅一区，整数英亩，模型只判本项条件，未选仍遵一般标准，不断言方案批准
theorem election (a : Nat) :
 (electedIRD false true false a ∧ ¬electedIRD true true false a) ↔ a≤25 := by simp [electedIRD]

abbrev density (acres units multi : Nat) := 7*acres≤units ∧ 20*multi≥3*units
--% m974-29 | 974 CMR 3.05 × 5.02(1)(e)1 | 选择IRD后每英亩七户和多户百分之十五合并，整英亩住宅开发面积至少需要每二十英亩二十一户的上取整数量 | 仅两项数值约束存在解，面积取住宅开发口径，户数不含零头，未获减免，不推完整项目可行
theorem multiMinimum (a m : Nat) :
 (∃ n, m≤n ∧ density a n m) ↔ m≥(21*a+19)/20 := by
 constructor
 · rintro ⟨n,_,h⟩;unfold density at h;omega
 · intro h;exact ⟨max m (7*a),by unfold density;omega⟩

-- The purpose clauses guide interpretation, and do not by themselves
-- authorize new restrictions.
def visual (secondScreen advances chosen : Bool) := secondScreen || (advances && chosen)
def screenedReview (near advanced chosen : Bool) :=
 visual near advanced chosen
--% m974-77 | 974 CMR 10.01 × 10.04 × 10.10末段 × 10.11 | 对伪装新建项目，五百英尺内外因二级视觉审查产生的关注差异，仅在区外一级许可未另附目标性视觉条件时保留 | 关注是额外审查或已选择附加条件至少一项，区内指边界带，非共址，排除其他二级触发，不以目标自创许可义务
theorem discretion (chosen : Bool) :
 (screenedReview true true chosen ≠ screenedReview false true chosen ↔ chosen=false) ∧
 screenedReview false true chosen=chosen := by
 cases chosen <;> decide

def relevant (ordinary special : Bool) := ordinary || special
def reviewStage (near special possible : Bool) :=
 (near && relevant false special,special && possible)
--% m974-33 | 974 CMR 4.01 × 4.03(3)(b) × 4.04 External Impacts | 特殊外部受体即使没有普通外部受体，潜在干扰的选址证明也不能套用照明的五百英尺限制 | 比较两类外部审查，假设场地审批、受体特殊性及关注成立，非10.09例外对象，不裁实际违反
theorem beyondBoundary (p : Bool) :
 reviewStage false true p=(false,true) ∧ reviewStage true true p=(true,true) ↔ p=true := by
 cases p <;> decide

end MA.Incorporation36
#print axioms MA.Incorporation36.fenceGap
#print axioms MA.Incorporation36.sheds
#print axioms MA.Incorporation36.stricterBase
#print axioms MA.Incorporation36.addedStream
#print axioms MA.Incorporation36.receipt
#print axioms MA.Incorporation36.noFreeze
#print axioms MA.Incorporation36.election
#print axioms MA.Incorporation36.multiMinimum
#print axioms MA.Incorporation36.discretion
#print axioms MA.Incorporation36.beyondBoundary
