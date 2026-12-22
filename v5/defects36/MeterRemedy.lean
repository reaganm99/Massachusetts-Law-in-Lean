import Std
namespace MA.MeterRemedy36

-- One printed band, normal inspection, n=125.
-- actual is the factual acceptance flag; rejectFloor is an obligation, not a record of a decision.
-- criticalAction means a reserved rejection right has actually been exercised, not mere discovery.
def criticalAction (found acted : Bool) := found && acted
def consistent (b : Nat) (found acted actual : Bool) :=
  b ≤ 125 ∧ (actual → b ≤ 6 ∧ ¬criticalAction found acted)
def rejectFloor (b : Nat) := 8 ≤ b
def wholeLotDuty (actual : Bool) := ¬actual
def narrowTrigger (b : Nat) (found acted : Bool) :=
  rejectFloor b ∨ criticalAction found acted

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.05,36.08(6)(a)–(c),(7) 125台样本 | 按表列接受上限为必要条件且已有二值结论，七件必未获接受。按未接受触发整批义务与等到强制拒收阈值或严重缺陷拒收才触发，差异恰在未行使特别拒收时 | 后者仅为对照。未结案不默认未接受；严重缺陷权利已行使视为另行拒收
theorem seven (found acted actual : Bool) (h : consistent 7 found acted actual) :
    wholeLotDuty actual ∧ ¬rejectFloor 7 ∧
    ((wholeLotDuty actual ∧ ¬narrowTrigger 7 found acted) ↔ ¬criticalAction found acted) := by
  have hn : ¬actual := fun ha => by have t := (h.2 ha).1; omega
  simp [wholeLotDuty, narrowTrigger, rejectFloor, hn]

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.05,36.08(6)(c),(7) | 七件在无特别拒收时，两种程序触发器分离；如已就严重缺陷行使拒收权，表列数值未变而程序路径会合 | 125台样本，有严重缺陷且结果未接受。特别拒绝权非一经发现即自动行使
theorem sevenWithAction :
    consistent 7 true false false ∧ consistent 7 true true false ∧
    ¬narrowTrigger 7 true false ∧ narrowTrigger 7 true true ∧ wholeLotDuty false := by
  unfold consistent narrowTrigger rejectFloor wholeLotDuty criticalAction; decide

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(6)(c),(7) 特别拒绝 | 普通计数仅六件、样本含严重缺陷时，不能以数值达标保证接受；行使拒收权后不能同时记接受 | 只查表和特别权两个限制，未行使不代表必须批准，严重缺陷状态从外部输入
theorem critical (acted : Bool) :
    consistent 6 true acted true ↔ ¬acted := by cases acted <;> unfold consistent <;> decide

-- Each flag records an event or action for one meter, not technical work instructions.
structure File where
  flagged : Bool
  returned : Bool
  departmentTest : Bool
  adjusted : Bool
  departmentRetest : Bool

def corrected (f : File) := f.adjusted && f.departmentRetest
def acceptedLotRule (f : File) := f.flagged → corrected f
def failedLotRule (f : File) :=
  f.returned ∨ (f.departmentTest ∧ (f.flagged → corrected f))
def applies (actual : Bool) (f : File) :=
  if actual then acceptedLotRule f else failedLotRule f

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.04–36.05,36.08(6)(b) | 七件时批次未获接受，未被标记的非样本表同样必须走退厂或主管检验。若误按接受批处理，同一表两项均未做也会被放过 | 参数flagged指已被拒或有缺陷；对未被标记者，未将主管初检与复检合并。只查本两条
theorem untested (found acted actual : Bool) (h : consistent 7 found acted actual)
    (f : File) (ok : f.flagged = false) :
    (applies actual f ↔ f.returned ∨ f.departmentTest) ∧ applies true f := by
  have hn : ¬actual := (seven found acted actual h).1
  simp [applies,hn,failedLotRule,acceptedLotRule,ok]

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.04–36.05 | 对已被拒或有缺陷的表，若不退厂，未接受批义务蕴含接受批的校正复检要求；反向仅在已有校正复检但缺主管初检时失效 | 批内逐台模型。主管复检按36.03(2)要求另核，不将退厂当作接受批法定替代
theorem individual (f : File) (bad : f.flagged = true) (stay : f.returned = false) :
    (failedLotRule f → acceptedLotRule f) ∧
    ((acceptedLotRule f ∧ ¬failedLotRule f) ↔ corrected f ∧ ¬f.departmentTest) := by
  simp [acceptedLotRule, failedLotRule,bad,stay]; grind

def resubmitGate (allReviewed badRemovedOrCorrected : Bool) :=
  allReviewed && badRemovedOrCorrected
-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.05,36.08(6)(d) | 整批退厂可以满足36.05第一步，但未逐台重新检查且处理全部缺陷前，不能仅凭退厂通过再次提交门槛 | 仅限已被认定不可接受且拟重交的批，保留主管对常规或加严及复检范围的决定权
theorem returnedOnly :
    failedLotRule ⟨true,true,false,false,false⟩ ∧ ¬resubmitGate false true ∧
    ¬resubmitGate true false := by unfold failedLotRule resubmitGate; decide

end MA.MeterRemedy36
#print axioms MA.MeterRemedy36.seven
#print axioms MA.MeterRemedy36.sevenWithAction
#print axioms MA.MeterRemedy36.critical
#print axioms MA.MeterRemedy36.untested
#print axioms MA.MeterRemedy36.individual
#print axioms MA.MeterRemedy36.returnedOnly
