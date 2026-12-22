import Std
namespace MA.Site35

-- Distances from mapped SRA in whole feet; do not infer a mapped SRA from slope alone.
def bufferTest (feet : Nat) (innerException report finding : Bool) :=
  if feet ≤ 15 then innerException else if feet ≤ 15+35 then report && finding else true
-- https://devensec.com/rules-regs/decregs306.html
--% m974-30 | 974 CMR 3.06 General Requirements (a)–(c) | 把外缓冲35英尺从资源区边界直接起算，漏掉的审查区间为大于35至50英尺，报告或DEC认定不齐才造成该项误放 | 按连续带外缘计入，整英尺、已绘制资源区，径流和植被要求独立，不推论50英尺外免审
theorem outerBand (d : Nat) (report finding : Bool) (h : 15 < d) :
    (35 < d ∧ ¬bufferTest d false report finding) ↔
    36 ≤ d ∧ d ≤ 50 ∧ (¬report ∨ ¬finding) := by
  cases report <;> cases finding <;> by_cases k : d ≤ 50 <;>
    simp [bufferTest,show ¬d≤15 by omega,k] <;> omega

def clearSight (minimal removesRoot approvedPlan : Bool) :=
  minimal && (!removesRoot || approvedPlan)
-- https://devensec.com/rules-regs/decregs306.html
--% m974-30 | 974 CMR 3.06 General Requirements (a)2 | 保障视线仅移除必要最少树木，若同时移除根部仍须主管批准稳定性计划；即使获批也不扩张最低数量条件 | 限该除树例外，非步道及原生植物复植分支
theorem roots (approved root : Bool) :
    clearSight true true approved = approved ∧ ¬clearSight false root true := by
  cases approved <;> cases root <;> decide

inductive Species | redMaple | norwayMaple | amurMaple | unlisted deriving DecidableEq
def appendixIV (s : Species) := s == .norwayMaple || s == .amurMaple
def blocked (s : Species) (additionalIPANE : Bool) := appendixIV s || additionalIPANE
-- https://devensec.com/rules-regs/decregs307.html
--% m974-31 | 974 CMR 3.07(1),(4) List I, List IV | 同属槭属不能整体推断可种，挪威槭和茶条槭有明文禁种；部分表外种即使不在本页仍可能受完整名单限制 | 红槭在原生表；仅检本页禁种条款，外部名单命中由事实输入，未肯定个别种可获准
theorem partialList (atlas : Bool) :
    blocked .norwayMaple atlas ∧ blocked .amurMaple atlas ∧
    ¬appendixIV .redMaple ∧ blocked .unlisted atlas = atlas := by
  cases atlas <;> decide

-- Appendix B p. 3-46, physical page 2. "Length" in (b) is along the aisle.
def bothIslands (aisle width : Nat) := 180 < aisle ∨ 180 < width
def intermediateDiagram (aisle : Nat) := aisle ≤ 180
-- https://devensec.com/rules-regs/Appendix_B_Figures.PDF
--% m974-32 | 974 CMR 3.08 Appendix B (2) Figure B(a)–(b), p.3-46 | 图B两段可同时命中，恰在沿车道长不超过180英尺但横向超过180英尺时；只按车道长选择会漏掉分隔岛要求 | 原PDF第2页已目视核对，图(b)未明禁分隔岛；是重叠非必然矛盾，不推定图例强制性
theorem overlap (aisle width : Nat) :
    bothIslands aisle width ∧ intermediateDiagram aisle ↔
    aisle ≤ 180 ∧ 180 < width := by unfold bothIslands intermediateDiagram; omega

def referral (issued required : Bool) := !issued && required
def localPossible (issued required : Bool) := !issued && (!required || (required && !issued))
-- https://devensec.com/rules-regs/decregs402.html
--% m974-34 | 974 CMR 4.02 Complaint & Enforcement Process (b) | 尚未领州证而经协商确认需要时，移送州机关与本地可定缓解措施并存；无需州证时仍可本地处理 | 限投诉后未发证路径，不推定必须采用缓解措施或适用(c)时限
theorem parallel (issued needed : Bool) :
    (referral issued needed ∧ localPossible issued needed ↔ ¬issued ∧ needed) ∧
    localPossible false false := by cases issued <;> cases needed <;> decide

def internalDevice (device significant : Bool) := device && significant
def externalDevice (device significant outside : Bool) := device && significant && outside
-- https://devensec.com/rules-regs/decregs403.html
--% m974-35 | 974 CMR 4.03(3)(a)–(b) | 受显著影响的区外设备可同时落入专条内部与外部受体，按地点互斥分类恰会漏掉该组内部受体 | 按本条设备定义，不外推4.01一般居民分类，不判干扰成立
theorem dualDevice (d s o : Bool) :
    (internalDevice d s ∧ externalDevice d s o) ↔ o ∧ d ∧ s := by
  cases d <;> cases s <;> cases o <;> decide

def maintainedCap (actual target : Nat) := 4*actual ≤ 5*target
-- https://devensec.com/rules-regs/decregs404.html
--% m974-36 | 974 CMR 4.04 Illumination Standards – Internal Impacts (e) | 把照度目标当作绝对上限会误拒超过目标但超幅不大于四分之一的数值，包括恰超四分之一 | 按正目标及相同精度单位，仅检本项上界，不推断下界，外部手册数值从输入给出
theorem headroom (actual target : Nat) :
    target < actual ∧ maintainedCap actual target ↔
    target < actual ∧ 4*(actual-target) ≤ target := by unfold maintainedCap; omega

def residentialLimit (weekdayDay holiday : Bool) (background : Nat) :=
  min (background+5) (if weekdayDay && !holiday then 55 else 45)
-- https://devensec.com/rules-regs/decregs405.html
--% m974-37 | 974 CMR 4.05 Noise Limits and Standards (a)–(b) | 相同背景声下，工作日白天把当天改为法定假日，住宅宽带声上限严格下降恰在背景超过40 dBA | 非端点时刻，假日优先，按相对和绝对双上限，非负整dBA；纯音、脉冲另判
theorem holiday (b : Nat) :
    residentialLimit true true b < residentialLimit true false b ↔ b > 40 := by
  simp [residentialLimit]; omega

end MA.Site35
#print axioms MA.Site35.outerBand
#print axioms MA.Site35.roots
#print axioms MA.Site35.partialList
#print axioms MA.Site35.overlap
#print axioms MA.Site35.parallel
#print axioms MA.Site35.dualDevice
#print axioms MA.Site35.headroom
#print axioms MA.Site35.holiday
