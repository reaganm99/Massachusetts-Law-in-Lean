import Std
namespace MA.Environment35

def emergencyRoute (noticeHours finishDay : Nat) (submitted : Bool) :=
  noticeHours ≤ 24 ∧ (finishDay ≤ 21 ∨ submitted)
-- https://devensec.com/rules-regs/decregs406.html
--% m974-38 | 974 CMR 4.06 When Permits are not Required (b) | 紧急工程即使第21日内完工，只免此处申请条件，不免事前或开工后24小时通知；第22日才完工则须满足申请条件 | Mass Development实施或监督、主管认证、时地和理由齐全，事先通知记零，申请须及时，示例中紧急与开工同时
theorem fastCompletion (h d : Nat) :
    (emergencyRoute h d false ↔ h ≤ 24 ∧ d ≤ 21) ∧
    (emergencyRoute h 22 true ↔ h ≤ 24) := by simp [emergencyRoute]

def redeposit (days inches : Nat) (onSite : Bool) :=
  onSite ∧ days ≤ 45 ∧ 48 < inches
-- https://devensec.com/rules-regs/decregs407.html
--% m974-39 | 974 CMR 4.07 Removal near high groundwater | 一般禁止范围内，在场回填恰第45日且最终高出季节性高水位四英尺仍不足；高出49英寸才越过整英寸边界 | 已处于移土限制区，排除基础、公共设施和合规湿地修复等例外，仅测该项限制
theorem gradeBoundary : ¬redeposit 45 48 true ∧ redeposit 45 49 true ∧
    ¬redeposit 46 49 true ∧ ¬redeposit 45 49 false := by unfold redeposit; decide

def seasons (growing other : Nat) := 0 < growing ∧ 0 < other
-- https://devensec.com/rules-regs/decregs408.html
--% m974-40 | 974 CMR 4.08 Constructed Stormwater Wetlands | 建成后三年内每年度恰两次检查，季节覆盖要求使同季两次不足，只有两季各一次符合该读法 | 将twice a year during both理解为每年两次且跨两季。若解释为每季两次则无解；之后仅periodic，不据此定频次
theorem allocation (g n : Nat) (total : g+n=2) :
    (seasons g n ↔ g=1 ∧ n=1) ∧ ¬(2 ≤ g ∧ 2 ≤ n) := by unfold seasons; omega

def changedRegistrant (change filed : Nat) := change ≤ filed ∧ filed ≤ change+30
def closureLetter (filed closed : Nat) := filed+30 ≤ closed
-- https://devensec.com/rules-regs/decregs409.html
--% m974-41 | 974 CMR 4.09 Registration of Hazardous Materials in WRPs, Updating and Facility Closure | 若注册变更与永久关闭相隔不足30日，更新登记与关闭通知无法同日按时完成，恰隔30日只在变更当天重合 | 属需登记且未排除设施，登记期内，变更日起至其后30日，书面通知须提前至少30日；只比日期，不合并手续
theorem compatibleDates (change closed : Nat) :
    (∃ d, changedRegistrant change d ∧ closureLetter d closed) ↔ change+30 ≤ closed := by
  constructor
  · rintro ⟨d, ⟨h,_⟩,k⟩; unfold closureLetter at k; omega
  · intro h; exact ⟨change,⟨Nat.le_refl _,by omega⟩,h⟩

-- Compare literal broad PV category with reading (a) as free-standing only.
def literalPV (openSpace integrated : Bool) := (!openSpace || integrated, openSpace)
def splitPV (openSpace integrated : Bool) := (!openSpace || integrated, openSpace && !integrated)
-- https://devensec.com/rules-regs/decregs410.html
--% m974-42 | 974 CMR 4.10 Permitted uses (a)–(b) | 将(a)的PV按宽口径理解时，建筑一体光伏在开放休闲区同时命中(a)许可排除和(b)许可；若(a)限独立式则交集消失 | 元组分别表示有正面许可与从(a)的许可中排除；排除本身并非明文禁止，不裁定优先关系
theorem solarOverlap (openSpace integrated : Bool) :
    ((literalPV openSpace integrated).1 ∧ (literalPV openSpace integrated).2 ↔
      openSpace ∧ integrated) ∧
    ¬((splitPV openSpace integrated).1 ∧ (splitPV openSpace integrated).2) := by
  cases openSpace <;> cases integrated <;> decide

def ownerLate (notified : Bool) (elapsed : Nat) := notified ∧ 150 < elapsed
def publicRemoval (notified determinedYear : Bool) := ¬notified ∧ determinedYear
-- https://devensec.com/rules-regs/decregs410.html
--% m974-42 | 974 CMR 4.10 Decommissioning (a)–(b) | 按规定通知而逾150天未拆除，与未通知且DEC确认满一年可由公方移除的路径互斥 | 假设停止运营且尚未拆除，计自实际停运；一年为独立认定，不排除其他执法权
theorem removalRoutes (n year : Bool) (d : Nat) :
    ¬(ownerLate n d ∧ publicRemoval n year) := by
  rintro ⟨⟨h,_⟩,⟨k,_⟩⟩; exact k h

def stretch (adt spaces : Nat) :=
  2000 ≤ adt ∨ (1000 ≤ adt ∧ 150 ≤ spaces) ∨ 300 ≤ spaces
-- https://devensec.com/rules-regs/decregs411.html
--% m974-43 | 974 CMR 4.11(2)(b) | 只查2000日均出行或300车位会漏掉恰为1000到1999日均且150到299车位的项目 | 2012年6月网页，按连写generate1,000及construct150作含端点阈值读法；只判引入要求，不解释外部现行建筑法
theorem missingRectangle (a s : Nat) :
    stretch a s ∧ ¬(a≥2000 ∨ s≥300) ↔ 1000≤a ∧ a≤1999 ∧ 150≤s ∧ s≤299 := by
  unfold stretch; omega

def roofPass (area green : Nat) (policy : Bool) := 30*area ≤ 100*green ∧ policy
-- https://devensec.com/rules-regs/decregs411.html
--% m974-43 | 974 CMR 4.11(2)(a)–(c) | 低于全部出行及车位门槛仍可因需空气许可而有屋顶义务，101单位屋顶绿化30单位不足，31单位仍须合政策 | 假定须MassDEP空气许可，整数面积，Level 2会员及标准义务另计
theorem independentRoof : ¬stretch 999 149 ∧ ¬roofPass 101 30 true ∧
    roofPass 101 31 true ∧ ¬roofPass 101 31 false := by unfold stretch roofPass; decide

end MA.Environment35
#print axioms MA.Environment35.fastCompletion
#print axioms MA.Environment35.gradeBoundary
#print axioms MA.Environment35.allocation
#print axioms MA.Environment35.compatibleDates
#print axioms MA.Environment35.solarOverlap
#print axioms MA.Environment35.removalRoutes
#print axioms MA.Environment35.missingRectangle
#print axioms MA.Environment35.independentRoof
