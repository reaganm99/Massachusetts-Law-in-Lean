import Std
namespace MAPrograms

def proposal (business : Nat) (rfp contact : Bool) := decide (15 ≤ business) && rfp && contact
-- @ 9130|地方政府能源管理服务RFP提交州秘书登记前须提前十五工作日向DOER报采购通知，须附RFP|仅提前量、副本及联络资料等节选
theorem rfpNotice : proposal 15 true true = true ∧ proposal 14 true true = false ∧
    proposal 20 false true = false := by decide

def auction (offered own affiliates agents : Nat) := decide (4*(own+affiliates+agents) ≤ offered)
-- @ 9140|单次配额竞拍须合并关联及代理购买，不能单按投标人25%上限核算|offered为不因CCR而增加的分母，份额不重复
theorem auctionLimit (n : Nat) :
    auction (4*n) n 0 0 = true ∧ auction (4*n) n 1 0 = false := by simp [auction]

def hydro (mw : Nat) (post1997Added : Option Nat) (lateDam pumped marine : Bool) :=
  (decide (mw ≤ 30) || post1997Added.any (· ≤ 30)) && !lateDam && !pumped && !marine
-- @ 9157|I类水电铭牌超30MW可另核1997年后新增或效率增量合计，后建坝、抽水蓄能及海洋水动能另排除|只测a至c，新增须真实发生，生态条件另核
theorem uprating :
    hydro 50 (some 30) false false false = true ∧ hydro 50 none false false false = false ∧
    hydro 30 none false true false = false := by decide

def hydroInput (agencyLag replyLag : Nat) := decide (agencyLag ≤ 30 ∧ replyLag ≤ 30)
-- @ 9170|II类水电机关收到意见后通知与申请人收到通知后答复各30日，总日差相同也可能有别|不将送达途中日数计入两个窗口
theorem separateThirty : hydroInput 30 30 = true ∧ hydroInput 29 31 = false := by decide

def flywheel100 (discharged : Nat) := 65*discharged
-- @ 9183|APS飞轮储能季度计量按放电量65%，任意分段相加等于总量后计算|百分之一MWh，未舍入，不计充电
theorem quarterly (x y : Nat) :
    flywheel100 (x+y) = flywheel100 x + flywheel100 y := by unfold flywheel100;omega

def qualification (lag : Nat) (rfq certification contacts : Bool) :=
  decide (lag ≥ 15) && rfq && certification && contacts
-- @ 9194|RFQ向州秘书提交前十五工作日向DOER送审，含副本还须RFQ合规证明|限通知文件所列字段
theorem rfqCompliance : qualification 15 true false true = false ∧ qualification 15 true true true = true := by decide

def solar (loadPct blocks reservedPct : Nat) :=
  (blocks == 16 || decide (0 < blocks ∧ blocks < 16 ∧ loadPct < 5)) && decide (20 ≤ reservedPct ∧ reservedPct ≤ 35)
-- @ 9207|2016负荷不足5%的配电商可选择不足16个等量块，但每块仍须保留20至35%给不超过25kW项目|仅等量块已满足，百分数按整数
theorem smallDistributor : solar 4 10 20 = true ∧ solar 5 10 20 = false ∧ solar 4 10 36 = false := by decide

def peak (inMA municipal : Bool) := inMA && !municipal
-- @ 9219|州内并网若在市政照明厂服务区仍不得产生清洁峰值积分|仅地理条件，不推断非市政资源必获资格
theorem municipalExclusion (localGrid : Bool) : peak localGrid true = false := by simp [peak]

def clean (pelletCentral : Bool) (efficiency pmHundredths : Nat) :=
  pelletCentral && decide (efficiency ≥ 85 ∧ pmHundredths ≤ 8)
def combustion (regulatedFuelUse pelletCentral : Bool) (efficiency pm : Nat) :=
  regulatedFuelUse && !clean pelletCentral efficiency pm
-- @ 9228|低层住宅清洁生物质系统要求HHV效率至少85%且排放不高于0.08，满足者排除于燃烧设备定义|仅指定颗粒中央设备，排放单位0.01磅每MMBtu热输出
theorem biomass :
    combustion true true 85 8 = false ∧ combustion true true 85 9 = true ∧
    combustion true true 84 8 = true := by decide

inductive Envelope where | exempt | comcheck | derating
  deriving DecidableEq
def building (sqFt : Nat) (certifiedPortion : Bool) :=
  if certifiedPortion then Envelope.exempt else if sqFt > 20000 then .derating else .comcheck
-- @ 9229|商业C103.2整栋20000平方英尺仍属COMcheck分支，超过时部分认证不惠及未认证部分|仅C401.2.2指定认证路径，局部分支只测超阈值建筑
theorem partialEnvelope :
    building 20000 false = .comcheck ∧ building 20001 false = .derating ∧ building 20001 true = .exempt := by decide

def housing (affordable safeHarbor byRight noAge children evidence : Bool) :=
  affordable || safeHarbor || (byRight && noAge && children && evidence)
def submitHousing (already priorityOrSubstitute explanation timelyPlan : Bool) :=
  already || (priorityOrSubstitute && explanation && timelyPlan)
-- @ 9233 9234|示范项目优先或替补市镇可凭现状说明与按期计划先申请，但不自动满足住房门槛|截至2024年2月11日，三路径含10%可负担、认证安全港或合规多户分区，未核自治请愿
theorem prequalification :
    housing false false true false true true = false ∧ submitHousing false true true true = true ∧
    submitHousing false false true true = false := by decide

def green (served single investorCustomers charge : Bool) :=
  served && single && !investorCustomers && charge
-- @ 9243|单市镇市政电厂且无投资者所有配电公司客户，25.05(1)路径仍须已采纳可再生能源费|仅该路径，不排除其他路径
theorem renewableCharge : green true true false false = false ∧ green true true false true = true := by decide

def ownership (weight months : Nat) := decide ((if weight ≤ 10000 then 36 else 48) ≤ months)
-- @ 9248|MOR-EV新旧车购租后连续保有期限10000和10001磅GVWR两侧差集为36至47月|按整磅整月，违背后退费属裁量
theorem gvwr (m : Nat) :
    (ownership 10000 m && !ownership 10001 m) = true ↔ 36 ≤ m ∧ m < 48 := by simp [ownership]

def large (area : Nat) := decide (area ≥ 20000)
-- @ 9256 9229|同一面积口径下大型建筑定义已满足且商业未认证部分仍走COMcheck的交集恰为20000平方英尺|假设两个制度均适用且面积相同，不认定两制度冲突
theorem exactArea (n : Nat) :
    (large n = true ∧ building n false = .comcheck) ↔ n = 20000 := by
  unfold large building
  by_cases h : n > 20000 <;> simp [h] <;> omega

def unitilBounds (block assigned : Nat) := decide (block ≤ 100*assigned ∧ assigned ≤ 10)
-- @ 9273|若同一Unitil分配同时适用全体1%下限与10MW上限，可满足这两个约束当且仅当容量块不超1000MW|以整数MW只测两约束，未建模负荷比例及特别条款优先
theorem unitilThreshold (block : Nat) :
    (∃ x, unitilBounds block x = true) ↔ block ≤ 1000 := by
  simp only [unitilBounds,decide_eq_true_eq]
  constructor
  · rintro ⟨x,h,k⟩;omega
  · intro h;exact ⟨10,h,by decide⟩
-- @ 9273|2025明定900MW下这两项边界本身容许Unitil分配9或10MW|不推断实际容量配置
theorem initialYear (x : Nat) : unitilBounds 900 x = true ↔ x = 9 ∨ x = 10 := by simp [unitilBounds];omega

def abutter (owner road common across : Bool) (feet : Nat) :=
  owner && !road && (common || across || decide (feet ≤ 300))
-- @ 9288|场址足迹300英尺内产权边界可独立成立邻地，隔路正对亦可，道路本身除外|common含共同角点，限小型清洁能源设施
theorem nearby :
    abutter true false false false 300 = true ∧ abutter true false false true 400 = true ∧
    abutter true true true false 0 = false := by decide

def ancillary (residential education technical info requiresVisit : Bool) :=
  residential && (education || technical || info) && !requiresVisit
-- @ 9303|RCS面向住宅客户的信息服务无需上门可构成附属服务，强制上门不在此定义|只测定义，不保证后续审计
theorem remoteInformation :
    ancillary true false false true false = true ∧ ancillary true true true true true = false := by decide

def central (selfContained heatedAir : Bool) (ductInches : Nat) :=
  selfContained && heatedAir && decide (10 < ductInches)
-- @ 9316|独立供暖器经管道送热风时，中央炉定义要求管道严格超过10英寸|只测产品分类，长度整英寸
theorem furnace : central true true 10 = false ∧ central true true 11 = true := by decide
end MAPrograms

#print axioms MAPrograms.rfpNotice
#print axioms MAPrograms.auctionLimit
#print axioms MAPrograms.uprating
#print axioms MAPrograms.separateThirty
#print axioms MAPrograms.quarterly
#print axioms MAPrograms.rfqCompliance
#print axioms MAPrograms.smallDistributor
#print axioms MAPrograms.municipalExclusion
#print axioms MAPrograms.biomass
#print axioms MAPrograms.partialEnvelope
#print axioms MAPrograms.prequalification
#print axioms MAPrograms.renewableCharge
#print axioms MAPrograms.gvwr
#print axioms MAPrograms.exactArea
#print axioms MAPrograms.unitilThreshold
#print axioms MAPrograms.initialYear
#print axioms MAPrograms.nearby
#print axioms MAPrograms.remoteInformation
#print axioms MAPrograms.furnace
