import Std
namespace MA.Building34

inductive Edition where | ninth | tenth | mixed deriving DecidableEq
def filed (d : Nat) (e : Edition) : Prop :=
  20241011 ≤ d ∧ (e = .tenth ∨ (e = .ninth ∧ d ≤ 20250630))
-- https://www.mass.gov/doc/10th-edition-chapter-1-scope-and-administration-of-amendments/download
--% m780-51-56-130 | 780 CMR §102 Concurrency Period | 双轨内按件选择，切断日后旧版失去通道，混搭全期不可 | 日期为真实申请日，仅自第十版起
theorem cutover (d : Nat) (h : d ≥ 20241011) (calendar : d ≤ 20250630 ∨ d ≥ 20250701) :
    filed d .tenth ∧ ¬filed d .mixed ∧ (filed d .ninth ↔ d < 20250701) := by
  simp [filed,h]; omega

def extension (written cause granted : Bool) (days : Nat) : Prop :=
  written ∧ cause ∧ granted ∧ days ≤ 90
-- https://www.mass.gov/doc/10th-edition-chapter-1-scope-and-administration-of-amendments/download
--% m780-51-56-130 | 780 CMR §105.3.2 | 两个分别合法的申请延期可越过单次九十天上限，单次等长则不可 | 未善意推进且未发证，顺次完整批准，不计算逾期起日
theorem renewals (a b : Nat) (ha : extension true true true a)
    (hb : extension true true true b) (h : 90 < a+b) :
    270 < 180+a+b ∧ 180+a+b ≤ 360 ∧ ¬extension true true true (a+b) := by
  simp [extension] at *; omega

def baseAO (grade : Int) (depth : Option Nat) := grade + Int.ofNat (depth.getD 2)
-- https://www.mass.gov/doc/10th-edition-chapter-2-definitions/download
--% m780-51-57-130 | 780 CMR §202 Base Flood Elevation | 未载图深时把两英尺当最低值，会在明载较浅时高估 | AO 区，同高程基准，整英尺，负高程允许
theorem missingDepth (g : Int) (d : Nat) :
    baseAO g none > baseAO g (some d) ↔ d < 2 := by simp [baseAO]; omega

def rOne (rooms persons : Nat) : Prop := rooms > 5 ∨ persons > 10
def rThree (rooms persons : Nat) : Prop := rooms ≤ 5 ∧ persons ≤ 10
-- https://www.mass.gov/doc/10th-edition-chapter-3-use-and-occupancy-classification/download
--% m780-51-58-130 | 780 CMR §§310.2, 310.4 | 短租两分类互补，房间未超限时第十一人仍可触发 R-1 | 一或二户可供短租住宅，仅这两项
theorem guestSplit (r p : Nat) :
    (rOne r p ↔ ¬rThree r p) ∧ (r ≤ 5 → (rOne r p ↔ p ≥ 11)) := by
  unfold rOne rThree; omega

def sillTest (w h : Nat) : Prop :=
  ((20 ≤ w ∧ 24 ≤ h) ∨ (24 ≤ w ∧ 20 ≤ h)) ∧ 10*w*h ≥ 57*144
-- https://www.mass.gov/doc/10th-edition-chapter-4-special-detailed-requirements-based-on-use-and-occupancy/download
--% m780-51-59-130 | 780 CMR §431.2.1 | 营地睡房窗宽恰二十英寸时高须至少四十二整英寸，二十四远不足 | 矩形净开口，仅尺寸及面积，未判窗台和开启或外门替代
theorem windowArea (h : Nat) : sillTest 20 h ↔ 42 ≤ h := by
  unfold sillTest; omega

-- https://www.mass.gov/doc/10th-edition-chapter-5-general-building-heights-and-areas/download
--% m780-51-60-129 | 780 CMR §508.4.1 | 相同指标下分区各自符合自身门槛仍可能漏掉全楼较严格门槛 | 两独立分类，第九章可比较的同类最低标准
theorem stricter (a b x y : Nat) (ha : a ≤ x) (hb : b ≤ y) (h : a ≤ b) :
    ¬(max a b ≤ x ∧ max a b ≤ y) ↔ a ≤ x ∧ x < b := by omega

def noteOne (agg : Nat) : Prop := agg ≥ 12000
def noteTwo (units area stored rate : Nat) : Prop :=
  units ≤ 3 ∧ area < 12000 ∧ stored ≥ rate * 20
-- https://www.mass.gov/doc/10th-edition-chapter-9-fire-protection-systems/download
--% m780-51-64-130 | 780 CMR Table 903.2 Note a(1)-(2) | 全楼面积与防火区面积不可互换，两触发条件可能同时成立 | 全 R 非 R1 非 R2 宿舍，NFPA13D 储水支，未裁定优先
theorem distinctAreas (rate : Nat) :
    noteOne 12000 ∧ noteTwo 3 6000 (20*rate) rate ∧ ¬noteTwo 3 12000 (20*rate) rate := by
  unfold noteOne noteTwo; omega

def unitVideo (n : Nat) (exempt trainedStation : Bool) : Prop :=
  ¬exempt ∧ n ≥ 10 ∧ ¬trainedStation
-- https://www.mass.gov/doc/10th-edition-chapter-10-means-of-egress/download
--% m780-51-65-130 | 780 CMR §1010.2.8 | 防火墙两侧各不足十套，仍可触发逐户视频功能，集中值守例外另判 | 同一公寓楼，功能等价技术计入，值守指满足例外全部条件
theorem joinedUnits (a b : Nat) (ha : a < 10) (hb : b < 10) (hs : a+b ≥ 10) :
    unitVideo (a+b) false false ∧ ¬unitVideo a false false ∧ ¬unitVideo b false false ∧
    ¬unitVideo (a+b) false true := by simp [unitVideo]; omega

def ev (n hi low : Nat) : Prop := 3*hi + low ≥ 3*n
-- https://www.mass.gov/doc/10th-edition-chapter-13-energy-efficiency/download
--% m780-51-68-130 | 780 CMR C405.13 exception 3 | 七至十三车位两名额，一处二级配两处一级不能补足，一级替代数量须凑整 | 适用组新车位，仅合格一级替二级，排除另四项例外
theorem charging (a b : Nat) (h : a+b ≥ 2) :
    ¬ev 2 a b ↔ (a = 0 ∧ b < 6) ∨ (a = 1 ∧ b < 3) := by unfold ev; omega

def seismicBand (catC : Bool) (feet : Nat) : Prop := feet ≤ if catC then 65 else 100
-- https://www.mass.gov/doc/10th-edition-chapter-16-structural-design/download
--% m780-51-71-130 | 780 CMR ASCE 7 Table 12.2-1 H | 同一高度能过 B 却不过 C 的精确区间 | H 系统，仅高度，另需注二连接等
theorem heightRange (feet : Nat) :
    (seismicBand false feet ∧ ¬seismicBand true feet) ↔ 66 ≤ feet ∧ feet ≤ 100 := by
  simp [seismicBand]; omega

def study (screen systematic : Bool) (actual maximum : Nat) : Prop :=
  ¬(screen ∨ (systematic ∧ 100*actual ≥ 93*maximum))
-- https://www.mass.gov/doc/10th-edition-chapter-18-soils-and-foundations/download
--% m780-51-73-130 | 780 CMR §§1806.4.2–3 | 密度达到百分之九十三仍可能须专业研究，单测密度不证明系统压实 | 适用颗粒填土，另筛查为 .1，D1557 密度，研究非液化结论
theorem granular (a m : Nat) (h : 100*a ≥ 93*m) (s c : Bool) :
    study s c a m ↔ s = false ∧ c = false := by cases s <;> cases c <;> simp [study,h]


def plainDetail (resists dowelIntoSupport : Bool) : Prop := ¬resists ∧ dowelIntoSupport
-- https://www.mass.gov/doc/10th-edition-chapter-19-concrete/download
--% m780-51-74-130 | 780 CMR §1905.1.7 items (d),(e) | 素混凝土基脚上支墩已满足插筋仍不能承担侧向地震力 | 适用修订 14.1.4 两项，仅支墩情形
theorem dowelNotWaiver (d : Bool) :
    ¬plainDetail true d ∧ (plainDetail false d ↔ d = true) := by simp [plainDetail]

def bars (catD : Bool) (span gap : Nat) : Prop :=
  gap ≤ (if catD then 48 else 72) ∧ 3*gap ≤ span
-- https://www.mass.gov/doc/10th-edition-chapter-21-masonry/download
--% m780-51-76-130 | 780 CMR §2106.2 TMS 7.5(1) | 水平跨度最多一百四十四英寸时，B/C 和 D 在竖筋间距上没有差别，超出后仍受三分之一限制 | 非参与构件，只比较第一项间距，不免第二项
theorem barDifference (s g : Nat) :
    (bars false s g ∧ ¬bars true s g) ↔ 144 < s ∧ 48 < g ∧ g ≤ 72 ∧ 3*g ≤ s := by
  simp [bars]; omega

def bondSpacing (gap wireGap jointEighths : Nat) (rest : Bool) : Prop :=
  gap ≤ 48 ∨ (gap ≤ 104 ∧ wireGap ≤ 8 ∧ jointEighths ≥ 3 ∧ rest)
-- https://www.mass.gov/doc/10th-edition-chapter-21-masonry/download
--% m780-51-76-130 | 780 CMR §2106.2 TMS 7.3.2.5.2 | 超四十八英寸但未超一百零四，焊网间距刚好八英寸仍须灰缝和其余条件 | 变宽许可，灰缝以八分之一英寸计，其他为焊网型式、钢丝及搭接等
theorem bedJoint (g j : Nat) (hg : g > 48) (h : g ≤ 104) (r : Bool) :
    bondSpacing g 8 j r ↔ j ≥ 3 ∧ r := by simp [bondSpacing,h,Nat.not_le.mpr hg]

def steel (height peak roof floor : Nat) (location riskIV : Bool) : Prop :=
  height ≤ 35 ∧ location ∧ ¬riskIV ∧ peak ≤ 25 ∧ roof+floor ≤ 25
-- https://www.mass.gov/doc/10th-edition-chapter-22-steel/download
--% m780-51-77-130 | 780 CMR §§2211.1.1.3.1, 2211.6.1.1 | 在高度和其余楼层重量临界处，斜屋面单计会漏掉非居住阁楼自重 | 冷弯钢石膏或纤维板剪力墙，合格位置，非风险 IV，psf，英尺
theorem attic (roof floor : Nat) (hr : roof ≤ 25) :
    ¬steel 35 25 roof floor true false ↔ floor > 25 - roof := by simp [steel]; omega

def unstamped (producer registered owner employee buyer rep inspected certified : Bool) : Prop :=
  producer ∧ registered ∧ (owner ∨ employee) ∧ (buyer ∨ rep) ∧ inspected ∧ certified
-- https://www.mass.gov/doc/10th-edition-chapter-23-wood/download
--% m780-51-78-129 | 780 CMR §2303.1.14.2 | 锯木厂雇员直售给建房人授权代表也能走该款，但厂登记与独立认证不可互替 | 本州木材未分级盖章，符合 PS20 尺寸与标准，持证生产者，限住宅情境
theorem lumberSale (reg cert : Bool) :
    unstamped true reg false true false true true cert ↔ reg ∧ cert := by simp [unstamped]

def generatorClause (required stationary backup listed : Bool) : Prop :=
  (required ∧ stationary ∧ backup) → listed
-- https://www.mass.gov/doc/10th-edition-chapter-27-electrical/download
--% m780-51-82-130 | 780 CMR §2702.1.1 | 已明确要求的固定备用机组未列 UL2200 即不满足本句，自愿设备不由该句推出相同要求 | 标题写 2701.1.1 而替换正文为 2702.1.1，不推定其他规范豁免
theorem standby (required : Bool) :
    generatorClause required true true false ↔ required = false := by cases required <;> simp [generatorClause]

def airPair (kitchen toilet : Nat) := 25*kitchen + 20*toilet
-- https://www.mass.gov/doc/10th-edition-chapter-28-mechanical-systems/download
--% m780-51-83-130 | 780 CMR §2802 Table 403.3.1.1 | 将两类面积都按二十计，其表列乘积之和每平方英尺厨房少五 | 按补件印刷数字直读，仅算表列乘积，未验证原表列义与脚注，禁作设计值
theorem airflowDelta (k t : Nat) :
    airPair k t = 20*(k+t) + 5*k := by unfold airPair; omega

def bath (room248 applies1210 room1210 equipment248 privateSystem titleV : Bool) : Prop :=
  (room248 ∨ (applies1210 ∧ room1210)) ∧ equipment248 ∧ (privateSystem → titleV)
-- https://www.mass.gov/doc/10th-edition-chapter-29-plumbing-systems/download
--% m780-51-84-130 | 780 CMR §2901.1 | 卫生间走适用的 1210 路径不覆盖设备和私有排污系统的并列义务 | 有相关设备和私有系统，仅查明示的三项，未展开外法
theorem separateSystems (e t : Bool) :
    bath false true true e true t ↔ e ∧ t := by simp [bath]

inductive Route where | specialist | construction | unresolved deriving DecidableEq
def elevator (in524 conflictOrDuplicate chapter30Construction : Bool) : Route :=
  if in524 && conflictOrDuplicate then .specialist
  else if !in524 && chapter30Construction then .construction else .unresolved
-- https://www.mass.gov/doc/10th-edition-chapter-30-elevators-and-conveying-systems/download
--% m780-51-85-130 | 780 CMR §3001.6 | 524 在重叠处优先却不能消灭另一未覆盖的三十章施工要求 | 逐议题，互补而无冲突时留待 3001.3 等判定
theorem issueSpecific (b : Bool) :
    elevator true true b = .specialist ∧ elevator false false true = .construction ∧
    elevator true false b = .unresolved := by cases b <;> decide

def shelterP (alternative : Bool) (days run : Nat) : Prop :=
  days ≤ 52 ∧ run ≤ (if alternative then 14 else 7)
def shelterPS (days run : Nat) : Prop := days ≤ 104 ∧ run ≤ 30
-- https://www.mass.gov/doc/10th-edition-chapter-31-special-construction/download
--% m780-51-86-130 | 780 CMR §3116.6(1)–(2) | P 临时过夜收容所两段授权连续日差异仅在年不超五十二且连续八至十四日 | 有监控联动烟气及一氧化碳报警，地点合规，无两类紧急情形，不自动合并两个分支
theorem shelterAlternative (d r : Nat) :
    (shelterP true d r ∧ ¬shelterP false d r) ↔ d ≤ 52 ∧ 8 ≤ r ∧ r ≤ 14 := by
  simp [shelterP]; omega
-- https://www.mass.gov/doc/10th-edition-chapter-31-special-construction/download
--% m780-51-86-130 | 780 CMR §3116.6(2)–(3) | PS 年限较宽不保证时间测试通过，连续第三十一日即越界 | 仅比较时间，PS 设备文字截断，不作整体许可，无紧急例外
theorem shelterAnnual (d r : Nat) (a : d > 52) (b : d ≤ 104) :
    ¬shelterP true d r ∧ (shelterPS d r ↔ r < 31) := by
  simp [shelterP,shelterPS]; omega

def demoStart (submitted documentsApproved scheduleApproved : Bool) : Prop :=
  submitted ∧ documentsApproved ∧ scheduleApproved
-- https://www.mass.gov/doc/10th-edition-chapter-33-safeguards-during-construction/download
--% m780-51-88-130 | 780 CMR §3303.1 | 拆除文件和排期均已提交、文件获批仍须等待排期批准 | 仅此开工前置条件，不推论一般施工同一门槛
theorem demolition (a : Bool) : demoStart true true a ↔ a := by simp [demoStart]

def parapetException (top anchor sheathing thickness : Nat) : Prop :=
  2 * (top - min anchor sheathing) ≤ 5 * thickness
-- https://www.mass.gov/doc/10th-edition-chapter-34-existing-building-code-amendments/download
--% m780-51-89-130 | 780 CMR §§302.6,503.9,906.6 | 若拉锚点低于屋面，只按屋面起算可误判女儿墙支撑例外，给出精确误判区间 | 未支撑无筋砌体女儿墙，正厚度，同一标高基准，仅例外，不判是否必须支撑
theorem lowerDatum (t a s w : Nat) (ht : t ≥ s) (ha : a < s) (_hw : 0 < w) :
    (2*(t-s) ≤ 5*w ∧ ¬parapetException t a s w) ↔
     5*w + 2*a < 2*t ∧ 2*t ≤ 5*w + 2*s := by
  unfold parapetException; omega


structure Roof where
  permit : Bool
  risk : Nat
  percentFiveYears : Nat
  speed : Nat
  whole : Bool
  edition5 : Bool
  asce : Bool
def rawWind (f : Roof) : Prop :=
  (f.risk = 3 ∨ f.risk = 4) ∧ f.percentFiveYears > 50 ∧ f.speed > 130 ∧ ¬f.edition5
def p503 (f : Roof) : Prop := f.permit ∧ rawWind f
def gate302 (f : Roof) : Prop := f.whole ∧ f.speed > 145 ∧ f.risk = 4 ∧ ¬f.asce
def readTogether (f : Roof) : Prop := p503 f ∧ gate302 f
-- https://www.mass.gov/doc/10th-edition-chapter-34-existing-building-code-amendments/download
--% m780-51-89-130 | 780 CMR §§302.7(2),503.12 | 须许可时，单读五年面积规则与叠加总则门槛产生差异的精确条件 | 将总则例外理解为免要求而非解除门槛，同一屋面同一风速，比较解释而不裁定优先
theorem windDifference (f : Roof) (h : p503 f) :
    ¬readTogether f ↔ ¬f.whole ∨ f.speed ≤ 145 ∨ f.risk = 3 ∨ f.asce := by
  have r := h.2.1
  simp only [readTogether,h,true_and,gate302]
  cases f.whole <;> cases f.asce <;> simp <;> omega

-- https://www.mass.gov/doc/10th-edition-chapter-34-existing-building-code-amendments/download
--% m780-51-89-130 | 780 CMR §§503.12,706.3.2 | 仅比较两个具体段原句，评估触发的差异恰在前者明列换顶许可前提 | 已满足面积、风速、类别且无第五版例外，仅文字差异，不断言无许可项目在方法章节适用
theorem permitLanguage (f : Roof) (h : rawWind f) : ¬p503 f ↔ f.permit = false := by
  simp [p503,h]

def wholeRoof (speed : Nat) : Roof := ⟨true,4,100,speed,true,false,false⟩
-- https://www.mass.gov/doc/10th-edition-chapter-34-existing-building-code-amendments/download
--% m780-51-89-130 | 780 CMR §§302.7(2),503.12,706.3.2 | 整面风险 IV 无例外时即使排除面积歧义仍有十五个整数风速点使两读分离 | 只比同一设计风速参数，不断言真实城镇取值，两具体节为不同方法分支
theorem mphBand (v : Nat) :
    (p503 (wholeRoof v) ∧ rawWind (wholeRoof v) ∧ ¬readTogether (wholeRoof v)) ↔
      131 ≤ v ∧ v ≤ 145 := by
  simp [p503,rawWind,wholeRoof,readTogether,gate302]; omega

-- Applies the building-code Chapter 34 interpretations above at Table 1604.11 values.
def cityRiskIV (v : Nat) : Prop := p503 (wholeRoof v) ∧ ¬readTogether (wholeRoof v)
-- https://www.mass.gov/doc/10th-edition-chapter-16-structural-design/download
--% m780-51-71-130 | 780 CMR Table 1604.11, n.4, §1609.3 + ch.34 | 波士顿和剑桥的风险 IV 表值 133 都落在分歧带，Brewster 的 145 仍在，Chatham 的 146 已不在 | 整面换顶须许可，无例外，无特殊风区及场址调整，沿用本文件第34章解释
theorem riskIVExamples : cityRiskIV 133 ∧ cityRiskIV 145 ∧ ¬cityRiskIV 146 := by
  simp [cityRiskIV,p503,rawWind,wholeRoof,readTogether,gate302]

def replaceOrStrengthen (f : Roof) (capacity demand : Nat) : Prop :=
  readTogether f ∧ 100 * capacity < 75 * demand
-- https://www.mass.gov/doc/10th-edition-chapter-34-existing-building-code-amendments/download
--% m780-51-89-130 | 780 CMR §503.12 | 达到四分之三承载力仅解除该更换或加固触发，不免评估 | 已通过两个门槛，同量纲，未推断加固设计标准
theorem stillEvaluate (f : Roof) (h : readTogether f) (d : Nat) (hd : d > 0) :
    p503 f ∧ ¬replaceOrStrengthen f (3*d) (4*d) ∧ replaceOrStrengthen f (3*d-1) (4*d) := by
  refine ⟨h.1, ?_⟩
  simp only [replaceOrStrengthen,h,true_and]
  omega

inductive Revision where | swap | remove | untouched deriving DecidableEq
def oldBlocked (revision : Revision) (thisSection : Bool) : Prop :=
  revision = .remove ∨ (revision = .swap ∧ thisSection)
-- https://www.mass.gov/doc/10th-edition-chapter-35-referenced-standards/download
--% m780-51-90-130 | 780 CMR 35.00 introductory paragraph | 引用被替换或移除对本节旧标准后果相同，对他节禁用措辞范围不同 | 按 as part of 780 CMR 字面比较，未断言其他独立引用必失效
theorem referenceScope (same : Bool) :
    (oldBlocked .remove same ∧ ¬oldBlocked .swap same) ↔ same = false := by
  cases same <;> simp [oldBlocked]

end MA.Building34
#print axioms MA.Building34.cutover
#print axioms MA.Building34.renewals
#print axioms MA.Building34.missingDepth
#print axioms MA.Building34.guestSplit
#print axioms MA.Building34.windowArea
#print axioms MA.Building34.stricter
#print axioms MA.Building34.distinctAreas
#print axioms MA.Building34.joinedUnits
#print axioms MA.Building34.charging
#print axioms MA.Building34.heightRange
#print axioms MA.Building34.granular
#print axioms MA.Building34.dowelNotWaiver
#print axioms MA.Building34.barDifference
#print axioms MA.Building34.bedJoint
#print axioms MA.Building34.attic
#print axioms MA.Building34.lumberSale
#print axioms MA.Building34.standby
#print axioms MA.Building34.airflowDelta
#print axioms MA.Building34.separateSystems
#print axioms MA.Building34.issueSpecific
#print axioms MA.Building34.shelterAlternative
#print axioms MA.Building34.shelterAnnual
#print axioms MA.Building34.demolition
#print axioms MA.Building34.lowerDatum
#print axioms MA.Building34.windDifference
#print axioms MA.Building34.permitLanguage
#print axioms MA.Building34.mphBand
#print axioms MA.Building34.riskIVExamples
#print axioms MA.Building34.stillEvaluate
#print axioms MA.Building34.referenceScope
