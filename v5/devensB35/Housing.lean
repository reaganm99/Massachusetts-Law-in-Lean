import Std
namespace MA.Housing35

def minLot (units : Nat) := 15000+2500*(units-2)
def lot (gross easement setback excluded units : Nat) :=
  units ≤ 8 ∧ minLot units ≤ gross-(easement-setback)-excluded
-- https://devensec.com/rules-regs/decregs501.html
--% m974-44 | 974 CMR 5.01 RDP General Requirements (c), Lot Sizes | 八户建筑总地块三万一千平方英尺，公用地役权两千，其中至少一千在规定退界内才够最低地块要求；第九户不能靠扩大地块弥补 | 常规多户路径，交叉部分已量明，示例无其他排除，非创新开发，面积均平方英尺
theorem easementLot (inside extra : Nat) (h : inside ≤ 2000) :
    (lot 31000 2000 inside 0 8 ↔ 1000 ≤ inside) ∧ ¬lot (31000+extra) 0 0 0 9 := by
  unfold lot minLot; omega

def exactShare (allUnits moderate : Nat) := 100*moderate = 22*allUnits
def floorShare (allUnits moderate : Nat) := 100*moderate ≥ 22*allUnits
-- https://devensec.com/rules-regs/decregs502.html
--% m974-45 | 974 CMR 5.02(1)(j)1.a,c | 若项目22%按精确比例，整数户数可行当且仅当总数是50的倍数；把三市价加一中等收入申请批次当全项目，按下限可行而精确读法不可行 | 2013年11月IRD R1，纯比较两读法，批次不等于项目；未推定舍入规则，售价分布等另判
theorem exactProject (n : Nat) :
    ((∃ m, exactShare n m) ↔ n%50=0) ∧ floorShare 4 1 ∧ ¬exactShare 4 1 := by
  refine ⟨?_,by unfold floorShare; decide,by unfold exactShare; decide⟩
  constructor
  · rintro ⟨m,h⟩;unfold exactShare at h; omega
  · intro h; exact ⟨11*(n/50),by unfold exactShare; omega⟩

def park (acreHundredths continuous : Nat) :=
  acreHundredths ≤ 700 ∨ continuous ≥ 50
def near (feet : Nat) (perpetual accessible : Bool) (sixths : Nat) :=
  feet ≤ 1320 ∧ perpetual ∧ accessible ∧ 1 ≤ sixths
-- https://devensec.com/rules-regs/decregs502.html
--% m974-45 | 974 CMR 5.02(1)(k)2.a–c | 多户免按户最低开放面积不免距离要求。恰7英亩无园地门槛仍可因相距1321英尺不合，7.01英亩相邻合格开放地也不能代半英亩连续园地 | IRD R1，距离从前门至最近边界，两例均无区内园地，面积分百分之一及六分之一英亩
theorem openSpace : park 700 0 ∧ ¬near 1321 true true 1 ∧
    ¬park 701 0 ∧ near 1320 true true 1 := by unfold park near; decide

def yardSale (offered : Nat) := offered > 5
def repeatSale (earlier later : Nat) := yardSale earlier ∧ yardSale later
-- https://devensec.com/rules-regs/decregs503.html
--% m974-46 | 974 CMR 5.03 Yard sales | 同一住户同月两次公开出售，物品数合计即使超过十件，仍可能只有一次构成规则所称庭院售卖 | 住宅区同月仅两次独立公开要约，按每次物品数，室内也算；异地标志禁令独立
theorem notCumulative : (5:Nat)+6>10 ∧ ¬repeatSale 5 6 ∧ repeatSale 6 6 := by
  unfold repeatSale yardSale; decide

def homeArea (dwelling work stored : Nat) :=
  4*(work+stored) ≤ dwelling ∧ work+stored ≤ 400
-- https://devensec.com/rules-regs/decregs504.html
--% m974-47 | 974 CMR 5.04 Home Occupations and Home Businesses | 只计室内经营而漏计获准附属储藏时，误放恰在经营面积原合规且储藏超过两项上限较小者的剩余额 | 按整平方英尺，住宅内经营，附属仅限经主任许可的储藏，非许可全部要件
theorem storage (d w s : Nat) :
    (homeArea d w 0 ∧ ¬homeArea d w s) ↔
    w ≤ min (d/4) 400 ∧ min (d/4) 400 - w < s := by unfold homeArea; omega

def approvalAlive (months : Nat) (newOwner extensionGranted : Bool) :=
  !newOwner && (decide (months < 36) || extensionGranted)
-- https://devensec.com/rules-regs/decregs504.html
--% m974-47 | 974 CMR 5.04 Approvals | 核准第三年内如产权变更，余下期限和已获延期均不能维持旧许可 | 只论原许可，周年到期，延期表示已生效且尚未到期，未推定申请必准
theorem transfer (m : Nat) (h : m<36) (sale extended : Bool) :
    approvalAlive m sale extended ↔ ¬sale := by simp [approvalAlive,h]

def pathway (detached : Bool) (principal apartment : Nat) :=
  if 4*apartment ≤ principal then some (if detached then 2 else 1 : Nat) else none
-- https://devensec.com/rules-regs/decregs505.html
--% m974-48 | 974 CMR 5.05 | 把主屋与附属公寓之和误作分母，会将公寓面积大于主屋四分之一且不超过三分之一的独立项目误纳入二级路径 | 2012年6月页，单户外观保留，主屋面积独立给定，非后续州法效力判断
theorem denominator (p a : Nat) :
    (pathway true p a = none ∧ pathway true (p+a) a = some 2) ↔
    p < 4*a ∧ 3*a ≤ p := by
  by_cases h : 4*a ≤ p <;> by_cases k : 4*a ≤ p+a <;> simp [pathway,h,k] <;> omega

def shedOnly (area rear : Nat) :=
  area ≤ 120 ∧ 5*area ≤ rear
-- https://devensec.com/rules-regs/decregs506.html
--% m974-49 | 974 CMR 5.06 Historic District (b), Residential Districts | 两项规定同时适用地块的唯一棚屋若达120平方英尺，后院不足600平方英尺不能同时满足覆盖率 | 符合两段适用范围的住宅地；无永久地基、隐蔽、位置退距达标，无其他附属建筑，免MHC审批仍由DEC裁量
theorem shedLimit (rear : Nat) : shedOnly 120 rear ↔ rear ≥ 600 := by unfold shedOnly; omega

-- Structural consequence of 5.07. An independent ground is supplied, never synthesized.
def refusal (a b : Bool) := a || b
-- https://devensec.com/rules-regs/decregs507.html
--% m974-50 | 974 CMR 5.07 Severability（网页标题误作5.06） | 一项住宅管理依据失效后，在仅有两项独立充分理由的模型中，原拒绝结果逆转恰在失效理由原成立而另一理由不成立 | 行政行为无效也不传染独立条款；独立性和充分性均为前提，不裁定具体许可。页尾授权标1.00
theorem independentGround (a b : Bool) :
    (refusal a b ∧ ¬refusal false b) ↔ a ∧ ¬b := by cases a <;> cases b <;> decide

end MA.Housing35
#print axioms MA.Housing35.easementLot
#print axioms MA.Housing35.exactProject
#print axioms MA.Housing35.openSpace
#print axioms MA.Housing35.notCumulative
#print axioms MA.Housing35.storage
#print axioms MA.Housing35.transfer
#print axioms MA.Housing35.denominator
#print axioms MA.Housing35.shedLimit
#print axioms MA.Housing35.independentGround
