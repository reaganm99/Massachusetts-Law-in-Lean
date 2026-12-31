import Std
namespace MA.Resources68.Resources
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section75
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter130/Section82
-- https://www.mass.gov/regulations/310-CMR-3000-hazardous-waste
-- https://www.mass.gov/regulations/310-CMR-4000-massachusetts-contingency-plan
-- https://www.mass.gov/regulations/310-CMR-4300-site-selection-criteria-for-low-level-radioactive-waste-management-facilities
-- https://www.mass.gov/regulations/310-CMR-4400-dep-selection-approval-and-regulation-of-water-pollution-abatement-projects-receiving-financial-assistance-from-the-state-revolving-fund
-- https://www.mass.gov/regulations/310-CMR-4500-dep-selection-approval-and-regulation-of-drinking-water-projects-receiving-financial-assistance-from-the-state-revolving-fund
-- https://www.mass.gov/regulations/310-CMR-900-waterways
-- https://www.mass.gov/regulations/314-CMR-300-surface-water-discharge-permit-program
-- https://www.mass.gov/regulations/314-CMR-400-massachusetts-surface-water-quality-standards
-- https://www.mass.gov/regulations/314-CMR-800-supplemental-requirements-for-hazardous-waste-management-facilities
-- https://www.mass.gov/regulations/320-CMR-200-public-access-facilities
-- https://www.mass.gov/regulations/322-CMR-1000-management-of-moderately-contaminated-shellfish
-- https://www.mass.gov/regulations/322-CMR-1500-management-of-marine-aquaculture
-- https://www.mass.gov/regulations/322-CMR-1600-shellfish-sanitation-harvest-handling-and-management
-- https://www.mass.gov/regulations/322-CMR-400-fishing-and-shellfish-equipment
-- https://www.mass.gov/regulations/322-CMR-500-northern-shrimp
-- https://www.mass.gov/regulations/322-CMR-600-regulation-of-catches
-- https://www.mass.gov/regulations/322-CMR-700-permits
-- https://www.mass.gov/regulations/322-CMR-800-coastal-fisheries-conservation-and-management
-- https://www.mass.gov/regulations/322-CMR-900-management-of-sea-herring


def statutoryMaximum (convictions : Nat) : Nat :=
  if convictions = 0 then 1000 else if convictions = 1 then 2500 else 5000

def statedAmounts (convictions sanctions amount : Nat) : Prop :=
  (convictions = 0 ∧ sanctions < 2 → amount = 1000) ∧
  (convictions = 1 → amount = 2500) ∧ (2 ≤ sanctions → amount = 5000)

--@ 28918 12953 12952 | 同域解读下，主采集人规章保证金三档恰取法定上限，提交有效担保的金额门等价于取上限 | 其他申请条件已过，规定主体已按7.01提交有效保证书，制裁数等同本章相关司法或行政定罪数，金额为整美元，法定上限不自动等于固定额
theorem sameRecord (n amount : Nat) :
    (statedAmounts n n amount ↔ amount = statutoryMaximum n) ∧
    (statedAmounts n n amount → 0 < amount ∧ amount ≤ statutoryMaximum n) := by
  unfold statedAmounts statutoryMaximum
  split
  · omega
  · split <;> omega

--@ 28918 12953 | 允许制裁范围较广时，共同满足规章金额与法定上限无解恰在至少两次制裁而相关定罪不足二次 | 一次定罪也记作一次制裁，规章一项与末档同时满足时均保留，区分事实计数与术语解释
theorem bondGap (convictions sanctions : Nat) :
    (¬∃ amount : Nat, 0 < amount ∧ amount ≤ statutoryMaximum convictions ∧
      statedAmounts convictions sanctions amount) ↔ (convictions < 2 ∧ 2 ≤ sanctions) := by
  unfold statutoryMaximum statedAmounts
  constructor
  · intro h
    apply Classical.byContradiction
    intro he
    apply h
    refine ⟨if convictions = 0 then 1000 else if convictions = 1 then 2500 else 5000, ?_⟩
    split
    · omega
    · split <;> omega
  · rintro h ⟨amount,positive,limit,rule⟩
    split at limit
    · omega
    · split at limit <;> omega

--@ 28918 12953 | 末档优先的另一种解释可消除规章内部重叠，却不消除低定罪数时超过法定上限的问题 | 仅试验假设优先顺位，不声称存在实际超额征收，普通适格主采集申请，无其他法定变动
theorem lastTier (convictions sanctions : Nat) (subset : convictions ≤ sanctions) :
    let demand := if 2 ≤ sanctions then 5000 else if convictions = 1 then 2500 else 1000
    ((statutoryMaximum convictions < demand) ↔ (convictions ≤ 1 ∧ 2 ≤ sanctions)) ∧
    (convictions = 0 ∧ sanctions = 2 → demand - statutoryMaximum convictions = 4000) := by
  unfold statutoryMaximum
  dsimp; split <;> grind

--@ 12953 12851 28922 28918 | 主管已收执法报告与临时暂停对相对人生效不同，少一份送达即仍未满足生效门；听证后撤证另有前提 | §75主采集证，案涉第10编适用违规指控。按7.02(7)收到三文件及8款辨别，回证含加速审理告知，不推已作最终决定
theorem noticePacket (agency report basis order hearing breach : Bool) :
    let interim := agency ∧ report ∧ basis ∧ order
    let finalTrigger := hearing ∧ breach
    ((agency ∧ ¬interim) ↔ (agency ∧ (¬report ∨ ¬basis ∨ ¬order))) ∧
    ((interim ∧ ¬finalTrigger) ↔ (agency ∧ report ∧ basis ∧ order ∧ (¬hearing ∨ ¬breach))) := by grind

--@ 12953 12952 28918 28922 12851 | 前三次分档暂停若被当作唯一终局处分，会与§80听证后须撤证读法分离；第四次撤证可相容 | 仅比较是否撤证，四次以内，正当通知且主管听证后认定违反其规则。假设§80亦及§75许可，裁量表不当然排斥另有撤证依据
theorem revocationOrder (offense : Nat) (scope : 1 ≤ offense ∧ offense ≤ 4)
    (chosen revoked : Bool) :
    let tableIfExclusive := chosen → (revoked ↔ offense = 4)
    let statute := revoked = true
    ((statute ∧ ¬tableIfExclusive) ↔ (revoked ∧ chosen ∧ offense ≤ 3)) ∧
    ((statute ∧ tableIfExclusive) ↔ (revoked ∧ (¬chosen ∨ offense = 4))) := by grind

--@ 12875 12881 12882 28922 | 接受非开放区贝类禁令覆盖零售和批发，先不听证暂停的经销商通道只列批发且须收齐三件 | 固定仅有一种经销身份，不兼商业捕捞者，仅据实际接收非开放区这一项且有合理事由，主管选择行动，书面理由、报告、含加急权命令分别计，16.10留空转引不自行补正
theorem dealerNotice (wholesale report notice order areaOpen : Bool) :
    let receiptProhibited := ¬areaOpen
    let eligible := ¬areaOpen ∧ wholesale ∧ report ∧ notice ∧ order
    ((receiptProhibited ∧ notice ∧ ¬eligible) ↔ (¬areaOpen ∧ notice ∧ (¬wholesale ∨ ¬report ∨ ¬order))) ∧
    (eligible → receiptProhibited ∧ wholesale) := by grind

--@ 28892 12876 12875 12881 | 适格海岸市镇商业关闭与州级关闭各自足以阻断经销商接收，只核州级会漏地方关闭 | 仅法定授权市镇辖区、已核准类别、非特殊项目，按任一主管关闭均生效解释，非将管理权当作卫生状态变更权
theorem localClosure (stateOpen localOpen attempt : Bool) :
    let approvedArea := stateOpen = true
    let prohibited := attempt ∧ (¬approvedArea ∨ ¬localOpen)
    let narrow := attempt ∧ ¬approvedArea
    ((prohibited ∧ ¬narrow) ↔ (attempt ∧ stateOpen ∧ ¬localOpen)) ∧
    (attempt → (¬prohibited ↔ stateOpen ∧ localOpen)) := by grind

--@ 12841 12842 28918 12876 | 受限区州书面开放不当然等于地方开放，地方适用且合法关闭时仍不满足主从许可的区域门 | 仍属适用分类，限地方计划有效且确有权限时，不处理实际地点或状态；地方无权自行改变卫生状态
theorem permitArea (written plan controls localOK : Bool) :
    let localGate := plan ∧ controls
    let areaGate := written ∧ (localGate → localOK)
    ((written ∧ ¬areaGate) ↔ (written ∧ plan ∧ controls ∧ ¬localOK)) ∧
    (¬plan → (areaGate ↔ written)) := by grind

--@ 12842 12843 12847 | 经批准运输代理实际负责监督时，可履行名册义务但不能免除主采集人每日个人记录义务 | 监督覆盖规章所需两环节，运输代理无其他监督任命，当日实际雇用一名下属，主采集人自己未另造监督名册
theorem delegatedList (approved assigned list daily : Bool) :
    let supervisor := approved ∧ assigned
    let exemptList := supervisor ∧ list
    let allEntries := exemptList ∧ daily
    ((exemptList ∧ ¬allEntries) ↔ (approved ∧ assigned ∧ list ∧ ¬daily)) ∧
    (allEntries → approved ∧ daily) := by grind

--@ 12843 12842 | 三名监督人员与两名运输代理分项上限不足以保证把有监督职责的运输代理一并计入时仍合格 | 代理均经批准且不与前列人员重合，按视为监督者也占名额假设，非确立主管口径
theorem roleCaps (regular agents supervising : Nat) (subset : supervising ≤ agents) :
    let separate := regular ≤ 3 ∧ agents ≤ 2
    let counted := regular + supervising ≤ 3 ∧ agents ≤ 2
    (separate ∧ ¬counted) ↔ (agents ≤ 2 ∧ regular ≤ 3 ∧ 4 ≤ regular+supervising ∧ 2 ≤ regular) := by omega

--@ 12847 12850 12851 | 记录办法正面要求用墨，第10.10(23)否定配其他介质的歧义不能取消正面要求；伪造另是独立禁止 | 记录其他要素完整且无不当移页，记录虚假和未用墨分开，罚金仅取可能性与金额范围，非自动罚
theorem inkEntry (ink falsified : Bool) (amount : Nat) :
    let recordOK := ink ∧ ¬falsified
    let fineBranch := ¬recordOK ∧ 50 ≤ amount ∧ amount ≤ 1000
    ((fineBranch ∧ ink) ↔ (ink ∧ falsified ∧ 50 ≤ amount ∧ amount ≤ 1000)) ∧
    (¬ink ∧ 50 ≤ amount ∧ amount ≤ 1000 → fineBranch) := by grind

--@ 12841 12842 12850 28922 | 仅交回普通商业采集证件不消灭州法独立的持证身份排他，另持有效特别交易卡不改变这一结果 | §75主采集人，普通证限§80贝类采集许可，validCard为专用且获核准；分别比较实物在手与法定持证
theorem physicalCard (holder carries validCard : Bool) (consistent : carries → holder) :
    let cardGate := ¬carries ∧ validCard
    let joint := cardGate ∧ ¬holder
    ((cardGate ∧ ¬joint) ↔ (¬carries ∧ validCard ∧ holder)) ∧
    ((validCard ∧ ¬holder) → joint) := by grind

--@ 12878 12875 28923 28924 | 规章去壳扇贝禁令例外不等于经销商可免留标签资料六十日，州法另依污染宣告排除两节 | 湾扇贝且无10.00项目、经销商已收货且非普通承运，declared指州法对应污染宣告，限16.05(2)与§82留存，不是全面豁免
theorem tagException (declared shucked : Bool) (days : Nat) :
    let regulationExclusion := shucked = true
    let retention := ¬declared → 60 ≤ days
    (regulationExclusion ∧ ¬retention) ↔ (shucked ∧ ¬declared ∧ days ≤ 59) := by grind

--@ 12875 12878 | 批发商兼养殖者仍须首购授权与获准计划，不能据自有来源即免逐箱标签禁止 | 仅16.05(2)(c)所列用途与场所，未触发(3)例外；首购身份含批发许可
theorem bulkRecords (wholesale primary plan owner : Bool) (subset : primary → wholesale) :
    let exception := owner ∧ wholesale ∧ primary ∧ plan
    ((wholesale ∧ owner ∧ ¬exception) ↔ (wholesale ∧ owner ∧ (¬primary ∨ ¬plan))) ∧
    ((primary ∧ plan ∧ owner) → exception) := by grind

--@ 12865 12866 12867 12868 | 三级与四级贝类新案须区分地方附条件批准和工程许可申请证据，四级再多第10节申请 | 同类贝类，级别分别已定，其他资料均齐，含微型结构的简化门槛按PGP认定；许可并非只凭提交即可获得
theorem classApplication (town conditional corps pgp sectionTen : Bool) :
    let lower := (town ∨ conditional) ∧ (corps ∨ pgp)
    let upper := lower ∧ sectionTen
    ((lower ∧ ¬upper) ↔ ((town ∨ conditional) ∧ (corps ∨ pgp) ∧ ¬sectionTen)) ∧
    (upper ∧ ¬town → conditional ∧ sectionTen) := by grind

--@ 12866 12868 12869 | 镇发贝类证的新案前置步骤例外不适用于州发新案，续证免资料另以无用途变更为门 | 州证原仍需，例外限镇发申请，不将咨询认定要开会等同必须开会；仅既有许可的年度续期
theorem renewalScope (town newOperation changed : Bool) :
    let preliminary := newOperation ∧ ¬town
    let lightRenewal := ¬newOperation ∧ ¬changed
    (¬preliminary ∧ ¬lightRenewal) ↔ ((newOperation ∧ town) ∨ (¬newOperation ∧ changed)) := by grind

--@ 12867 12870 12872 | 四级类别本身足以触发防逸计划，有投喂才另适用指定环境监测，监测确认退化后应有补救计划 | 只比较行政义务，未涉及技术方法，禁将改善措施举例视为强制单选，退化来自所列监测
theorem planDuties (fed fixtures degradation : Bool) :
    let classFour := fed ∨ fixtures
    let monitor := classFour ∧ fed
    let correction := monitor ∧ degradation
    ((classFour ∧ ¬monitor) ↔ (¬fed ∧ fixtures)) ∧
    ((classFour ∧ ¬correction) ↔ ((fed ∧ ¬degradation) ∨ (¬fed ∧ fixtures))) := by grind

--@ 12827 12829 12830 | 非通常用途有组织活动超过七天即不在特别许可时长内，一般许可只对特定公共机关并另核公益和不显著干扰 | 已标示的公共设施、实际活动须获准，连续正整数日，只审主管裁量入口
theorem publicPermit (days : Nat) (agency benefit interference : Bool) :
    let special := days ≤ 7
    let general := 7 < days ∧ agency ∧ benefit ∧ ¬interference
    (¬(special ∧ general)) ∧
    ((¬special ∧ ¬general) ↔ (8 ≤ days ∧ (¬agency ∨ ¬benefit ∨ interference))) := by grind

--@ 12827 12830 12831 | 船艇出入专用车位即使未满十八小时，非预定用途违停仍可进入移置门；恰满十八小时本身不足 | 固定车辆用于载具下水且无其他用途，排除特别许可和遗弃，违停也违反管理措施；水上飞机和两栖车辆各排除
theorem accessParking (hours : Nat) (plane amphibian marked : Bool) :
    let craft := ¬plane ∧ ¬amphibian
    let towing := 18 < hours ∨ ¬(craft ∧ marked)
    ((hours ≤ 18 ∧ towing) ↔ (hours ≤ 18 ∧ (plane ∨ amphibian ∨ ¬marked))) ∧
    (hours = 18 ∧ craft ∧ marked → ¬towing) := by grind


def literalBan (d lo hi : Nat) : Prop := d < lo ∧ hi < d
def outside (d lo hi : Nat) : Prop := d < lo ∨ hi < d

--@ 12910 | 下界不高于上界时，商业第2、5目逐字合取永假，与区间禁令恰在两个单端越界分离 | 非负整数可选任一足够精细的共同单位。只比同一只、同项行为，不预断执法，未称真实软件犯错
theorem connective (d lo hi : Nat) (ordered : lo ≤ hi) :
    ¬literalBan d lo hi ∧
    ((outside d lo hi ∧ ¬literalBan d lo hi) ↔
    ((d < lo ∧ d ≤ hi) ∨ (lo ≤ d ∧ hi < d))) ∧
    (¬outside d lo hi ↔ lo ≤ d ∧ d ≤ hi) := by unfold literalBan outside; omega

--@ 12910 28880 | 加入法定基础下限，二区两读差额低端为104至107，高端169起；六区低端仅余104 | 1/32英寸，两眼同值，商业留存且过即时测量期，不含普通承运、加工、合法处置及其他规则，六区只算纸面分支
theorem stateFloor (d : Nat) :
    let lost := fun lo => 104 ≤ d ∧ ¬literalBan d lo 168 ∧ outside d lo 168
    (lost 108 ↔ (104 ≤ d ∧ d ≤ 107) ∨ 169 ≤ d) ∧
    (lost 105 ↔ d = 104 ∨ 169 ≤ d) ∧ (d = 106 → lost 108 ∧ ¬lost 105) := by
  dsimp [literalBan, outside]; omega

--@ 12910 12940 12954 28880 | 一二区重合区双签注叠加较严标准后，区间读法取108至160，高端分歧消失而低端仍分离 | 固定依7.03(3)(b)非陷具例外两区域均已合法签注，按上下界分别取严，1/32英寸，同一商业留存；逐字模型不另由管理计划或其他依据引入二区独立下限
theorem overlapLimits (d : Nat) :
    let areaOne := 104 ≤ d ∧ ¬outside d 104 160
    ((areaOne ∧ ¬outside d 108 168) ↔ (108 ≤ d ∧ d ≤ 160)) ∧
    ((areaOne ∧ ¬literalBan d 108 168 ∧ outside d 108 168) ↔ (104 ≤ d ∧ d < 108)) := by
  dsimp [literalBan, outside]; omega

--@ 12910 28880 | 固定二区，外部合法区间非空且已含基础下限，两读对所有观测均不改变总结果，当且仅当外部约束已包含两端 | 外部规则用独立闭区间参数，另有同界联邦限制者可代入，或由州法提高下限仅覆盖低端；不主张联邦普遍适用
theorem unchangedBand (lo hi : Nat) (scope : 104 ≤ lo ∧ lo ≤ hi) :
    (∀ d : Nat, ((lo ≤ d ∧ d ≤ hi ∧ ¬literalBan d 108 168) ↔
                   (lo ≤ d ∧ d ≤ hi ∧ ¬outside d 108 168))) ↔ (108 ≤ lo ∧ hi ≤ 168) := by
  unfold literalBan outside
  constructor
  · intro h; have h₁ := h lo; have h₂ := h hi; omega
  · intro h d; omega

--@ 12910 28880 | 经销商从二区商捕者取得的双界标准，较单看经销持有下限多挡两类；低端与高端均有见证 | 持证经销者、整只，按第6目明示双界采用主管表数值，未适用其他限制；1/32英寸
theorem dealerBounds (d : Nat) :
    let stricter := fun k => 104 ≤ k ∧ outside k 108 168
    stricter 106 ∧ stricter 170 ∧
    (stricter d ↔ (104 ≤ d ∧ d < 108) ∨ 168 < d) := by dsimp [outside]; omega

--@ 28880 28814 28884 28885 | 一眼足长即不入短小活体放归支，即使因箱标不合一英寸字长而被扣；仅取较短眼会扩大放归条件 | 本地运输整只活体、两眼无损、已由有权人员查扣，其他标示齐全，字长以1/32计，排除联邦过境；只问§48指定去向
theorem liveRelease (left right minimum lettering : Nat) :
    let short := ¬(minimum ≤ left ∨ minimum ≤ right)
    let seized := lettering < 32 ∨ short
    let release := seized ∧ short
    ((seized ∧ ¬release) ↔ (lettering < 32 ∧ (minimum ≤ left ∨ minimum ≤ right))) ∧
    ((seized ∧ (left < minimum ∨ right < minimum) ∧ ¬release) ↔
      (lettering < 32 ∧ ((left < minimum ∧ minimum ≤ right) ∨ (right < minimum ∧ minimum ≤ left)))) := by omega


--@ 12947 12948 | 三人私船后秋混放，均值逐项比较与另保留绝对船额两读在总数11至15分离，两人时无差别 | 10月15日至12月31日tautog、同一日、无奖杯鱼、均足长；只审船上持有限额，分数不取整，非断言平均可以替代总额
theorem vesselCap (total : Nat) :
    let averaged := fun k : Nat => total ≤ 5*k ∧ total ≤ 10*k
    let absolute := fun k : Nat => total ≤ 5*k ∧ total ≤ 10
    (averaged 2 ↔ absolute 2) ∧
    ((averaged 3 ∧ ¬absolute 3) ↔ (11 ≤ total ∧ total ≤ 15)) := by dsimp; omega

--@ 12947 12948 | 不混放的三人私船，逐人或任意两人投影不显船额，三人合并检查才排除总数超过十的情形 | 同季同日，无奖杯鱼；数字是各人持有数，第三人可持有零，不把持有量当作等概率抽样
theorem pairFeasible (i j k : Nat) :
    let legal := fun p q r : Nat => p ≤ 5 ∧ q ≤ 5 ∧ r ≤ 5 ∧ p+q+r ≤ 10
    ((∃ r, legal i j r) ↔ (i ≤ 5 ∧ j ≤ 5)) ∧
    ((legal i j 0 ∧ legal i 0 k ∧ legal 0 j k ∧ ¬legal i j k) ↔
      (i ≤ 5 ∧ j ≤ 5 ∧ k ≤ 5 ∧ 11 ≤ i+j+k)) := by
  dsimp
  constructor
  · constructor
    · rintro ⟨r,h⟩; omega
    · intro h; exact ⟨0, by omega⟩
  · omega

--@ 12925 12948 | 两人蓝鱼私船，先分人核与混放均值核确切差额是一人超五而合计不超十；改为收费航次后保留差额须另越七 | 对照不同事实下的持有检查，按混放条款实数均值，不论过去捕获行为，收费航次符合法定要件
theorem pooledBlue (i j : Nat) :
    let diff := fun k : Nat => i+j ≤ 2*k ∧ ¬(i ≤ k ∧ j ≤ k)
    (diff 5 ↔ (i+j ≤ 10 ∧ (i ≥ 6 ∨ j ≥ 6))) ∧
    ((diff 5 ∧ diff 7) ↔ (i+j ≤ 10 ∧ (i ≥ 8 ∨ j ≥ 8))) := by dsimp; omega

--@ 12951 12925 12961 12948 | 同一具备收费船许可的具名者，私人出海也受证件覆盖；收费航次改变两种鱼持有上限，任一越过原限即有可能改变合规 | 独立持有、本人非商业、按航次事实选档，私行使用私人船，收费行本人亦为钓鱼者；鲭鱼仅在钓时，不含处罚认定
theorem charterScope (named paid : Bool) (blue mackerel : Nat) :
    let covered := named ∨ paid
    let got := if paid then blue ≤ 7 ∧ mackerel ≤ 50 else blue ≤ 5 ∧ mackerel ≤ 25
    ((covered ∧ got ∧ ¬(blue ≤ 5 ∧ mackerel ≤ 25)) ↔
      (paid ∧ blue ≤ 7 ∧ mackerel ≤ 50 ∧ (6 ≤ blue ∨ 26 ≤ mackerel))) ∧
    (named ∧ ¬paid → covered ∧ (got ↔ blue ≤ 5 ∧ mackerel ≤ 25)) := by grind

--@ 12961 12948 12925 | 载客能力六七人分界改变收费许可证类别，并不改变乘客蓝鱼超七时经营者也可能负责的门槛 | 合规收费船航次、单一乘客可归责、整鱼分放；船主外的实际经营者，无当然归责或必处罚结论
theorem onboard (capacity count : Nat) (attributable : Bool) :
    let charter := capacity ≤ 6
    let head := 7 ≤ capacity
    let mayProceed := attributable ∧ 7 < count
    (¬(charter ∧ head)) ∧
    ((mayProceed ∧ ¬charter) ↔ (head ∧ attributable ∧ 8 ≤ count)) ∧
    (count = 7 → ¬mayProceed) := by grind

--@ 12911 12935 12948 | 九月西缅因湾鳕鱼与黑海鲈鱼片，前者限二片和两英寸皮，后者限四片且皮须完整，统一两英寸会漏验 | 同一天单人未抵住所、每种至少一片，原鱼及其他条件合规，皮长取各自最短整英寸，全皮不推出至少两英寸
theorem skinCheck (cod bass codSkin bassSkin : Nat) (whole : Bool) :
    let count := cod ≤ 2*1 ∧ bass ≤ 2*2
    let unified := count ∧ 2 ≤ codSkin ∧ 2 ≤ bassSkin
    let actual := count ∧ 2 ≤ codSkin ∧ whole
    ((unified ∧ ¬actual) ↔ (cod ≤ 2 ∧ bass ≤ 4 ∧ codSkin ≥ 2 ∧ bassSkin ≥ 2 ∧ ¬whole)) ∧
    ((actual ∧ ¬unified) ↔ (cod ≤ 2 ∧ bass ≤ 4 ∧ codSkin ≥ 2 ∧ whole ∧ bassSkin < 2)) := by grind

--@ 12894 12912 | 授权鱼堰主或获准代取人不受缓冲带一般禁止，但蓝鳍金枪鱼网捕例外仍限附带 | 已获§29授权鱼堰、钵部提取例外，仅看本州蓝鳍金枪鱼网捕例外，未纳入联邦法和其他许可限制
theorem weirException (owner consent incidental : Bool) :
    let localOK := owner ∨ consent
    let incidentalOnly := localOK ∧ incidental
    ((localOK ∧ ¬incidentalOnly) ↔ ((owner ∨ consent) ∧ ¬incidental)) ∧
    ((incidentalOnly ∧ ¬owner) ↔ (consent ∧ incidental ∧ ¬owner)) := by grind

--@ 12949 | 假长鳍鲔和大西洋鲣合计五尾，单种上限的投影正好五，但两个投影相交会多放两种和超五的组合 | 单人持有，两种均足16英寸，固定不在商业鱼堰及机动钓具例外
theorem speciesPair (i j : Nat) :
    (i ≤ 5 ∧ j ≤ 5 ∧ ¬(i + j ≤ 5) ↔ (1 ≤ i ∧ i ≤ 5 ∧ 1 ≤ j ∧ j ≤ 5 ∧ 6 ≤ i+j)) ∧
    ((∃ k : Nat, i+k ≤ 5) ↔ i ≤ 5) := by
  constructor
  · omega
  · constructor
    · rintro ⟨k,h⟩; omega
    · intro h; exact ⟨0, by omega⟩

--@ 12903 12950 12952 12948 | 撒网向其他渔人售饵即使无另项专项许可仍要商业证和饵商证，特定鲱类配额统计还会使非直接售饵者负有取证日报义务 | 大西洋油鲱，固定商业取饵出售，首售非直接时对象为合格初购者。配额门含常规签注或特别预留，电子预报另计
theorem baitPapers (direct endorsed episodic commercial dealer daily : Bool) :
    let quota := endorsed ∨ episodic
    let usual := commercial ∧ (direct → dealer)
    let all := usual ∧ (quota → dealer ∧ daily)
    ((usual ∧ ¬all) ↔ (commercial ∧ (¬direct ∨ dealer) ∧ quota ∧ (¬dealer ∨ ¬daily))) ∧
    (all ∧ direct → commercial ∧ dealer) ∧
    ((all ∧ ¬dealer) ↔ (commercial ∧ ¬dealer ∧ ¬direct ∧ ¬endorsed ∧ ¬episodic)) := by grind

--@ 12951 | 鲭鱼一般、第一降档、第二降档分别二万、五千和二千五百磅，许可鱼堰豁免只及该堰捕获物 | 限本州水域同次同日，两个降档认定按先后累积，无联邦过境或其他变更，不由许可推定实际来源
theorem remaining (lb : Nat) (first second authorized ownCatch : Bool) (seq : second → first) :
    let cap := if second then 2500 else if first then 5000 else 20000
    let within := (authorized ∧ ownCatch) ∨ lb ≤ cap
    ((within ∧ 20000 < lb) ↔ (authorized ∧ ownCatch ∧ 20000 < lb)) ∧
    ((¬within ∧ lb ≤ 5000) ↔ (second ∧ first ∧ (¬authorized ∨ ¬ownCatch) ∧ 2501 ≤ lb ∧ lb ≤ 5000)) := by grind

--@ 12946 | 鱿鱼限额启动须四项公告条件，在联邦已宣布、已备案而二种告知缺一时，不能仅据默认量断定违反本款 | 商业移动用具，每船24小时整磅，默认2500，排除主管另行调额，限第2款
theorem squidActivation (lb : Nat) (federal filed sent posted : Bool) :
    let early := federal ∧ filed ∧ 2500 < lb
    let triggered := federal ∧ filed ∧ sent ∧ posted ∧ 2500 < lb
    ((early ∧ ¬triggered) ↔ (federal ∧ filed ∧ 2501 ≤ lb ∧ (¬sent ∨ ¬posted))) ∧
    (lb = 2500 → ¬triggered) := by grind


--@ 12934 | 六人船七月逐人不超三十，私人船总限150多挡等量每人26至30；收费船豁免总限，五月六月乘客另有奖励上限 | 等量持有时个人超额分段，另取每人26见证；分别存放、六名乘客或六名普通钓者，无其他鱼数，均足十一英寸
theorem sixAnglers (perPerson : Nat) :
    let privateJuly := perPerson ≤ 30 ∧ 6*perPerson ≤ 150
    let charterJuly := perPerson ≤ 30
    let bonus := perPerson ≤ 40
    ((charterJuly ∧ ¬privateJuly) ↔ (26 ≤ perPerson ∧ perPerson ≤ 30)) ∧
    ((bonus ∧ ¬charterJuly) ↔ (31 ≤ perPerson ∧ perPerson ≤ 40)) ∧
    (perPerson = 26 → 6*perPerson = 156 ∧ ¬privateJuly) := by omega

--@ 12913 12927 | 海扇贝计数抽样十分之一与蛤类逐容器二十分之一的分歧区间，恰等各界仍属容差 | 同数不同物种对照，前者随机整配克抽样、两项直径测法判定相同；后者单箱，无特别许可例外
theorem tolerance (count small pecks : Nat) (scope : small ≤ count ∧ 0 < count) :
    let sampled := 1 ≤ pecks ∧ pecks ≤ 4 ∧ 10*small ≤ count
    let perBox := 20*small ≤ count
    ((sampled ∧ ¬perBox) ↔ (1 ≤ pecks ∧ pecks ≤ 4 ∧ 10*small ≤ count ∧ count < 20*small)) ∧
    (20*small = count → perBox ∧ (sampled ↔ 1 ≤ pecks ∧ pecks ≤ 4)) ∧
    (count = 10*small → 0 < small ∧ ¬perBox) := by omega

--@ 12931 12927 | 同为逐箱5%，两箱各20件时合并通过却逐箱不合格恰有两种分布；海胆即便过比例门仍须立即退回不足者 | 各自同种，海胆按个数解释、刚起获尚待分拣；比例不等于留存权，未定每次罚则
theorem boxCounts (i j returned : Nat) (scope : returned ≤ i+j) :
    let whole := 20*(i+j) ≤ 40
    let separate := 20*i ≤ 20 ∧ 20*j ≤ 20
    ((whole ∧ ¬separate) ↔ ((i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0))) ∧
    ((separate ∧ returned ≠ i+j) ↔ (i ≤ 1 ∧ j ≤ 1 ∧ returned < i+j)) := by omega

--@ 12918 | 湾扇贝年轮不足十毫米可因高度达63.5毫米进入例外，无清晰年轮则高度不补救 | 十分之一毫米，正常本地捕获和持有，无其他例外；只验明文外观门
theorem annualLine (visible : Bool) (rim height : Nat) :
    let entry := visible ∧ (100 ≤ rim ∨ (rim < 100 ∧ 635 ≤ height))
    ((entry ∧ rim < 100) ↔ (visible ∧ rim ≤ 99 ∧ 635 ≤ height)) ∧
    (635 ≤ height → (entry ↔ visible)) ∧ (¬visible → ¬entry) := by grind

--@ 12924 | 河鲱持有可合计两张有效日收据，单张最大量检查会过拦；陪同例外不惠及无证自行捕捞 | 同一开放洄游点，两张有效收据量先只看本人，第二问限本人文件全或全无、现场陪同者和收据覆盖例外，未纳其他证明方式。未指定实际开放地点
theorem runReceipt (i j kept : Nat) (annual receipt presence accounted : Bool) :
    let joint := kept ≤ i+j
    let possession := (annual ∧ receipt) ∨ (¬annual ∧ ¬receipt ∧ presence ∧ accounted)
    let permittedHarvest := annual = true
    ((joint ∧ ¬(kept ≤ i ∨ kept ≤ j)) ↔ (i < kept ∧ j < kept ∧ kept ≤ i+j)) ∧
    ((possession ∧ ¬permittedHarvest) ↔ (¬annual ∧ ¬receipt ∧ presence ∧ accounted)) := by grind

--@ 12924 12900 | 两河美洲西鲱三尾持有上限不消除网捕物的独立持有禁令，其他州内水域连一尾亦不可持 | 限本州所捕，外州合法来源例外不适用，零尾单独处理
theorem shadSource (twoRivers net : Bool) (number : Nat) :
    let riverOK := number = 0 ∨ (twoRivers ∧ number ≤ 3)
    let stockOK := number = 0 ∨ ¬net
    ((riverOK ∧ ¬stockOK) ↔ (twoRivers ∧ net ∧ 1 ≤ number ∧ number ≤ 3)) ∧
    (¬twoRivers → (riverOK ↔ number = 0)) := by grind

--@ 12914 12923 | 大西洋鲑鱼的来源反证或甲板分拣能排除本项推定而不消除附带捕获时放归义务，大西洋鲟持有条款没有七英尺豁免 | 仅比较鲑鱼初步证据和鲟鱼一般持有禁止，固定实际持有，未假定推定等同定罪，长度英寸
theorem salmonEvidence (abroad farm sorting incident : Bool) (length : Nat) :
    let stands := ¬sorting ∧ ¬(abroad ∨ farm)
    let imaginedSturgeon := length < 84
    ((incident ∧ ¬stands) ↔ (incident ∧ (sorting ∨ abroad ∨ farm))) ∧
    ((stands ∧ ¬imaginedSturgeon) ↔ (¬sorting ∧ ¬abroad ∧ ¬farm ∧ 84 ≤ length)) := by grind

--@ 12930 | 胡瓜鱼24小时五十尾并不消除时段和方法禁止，后两者中任一违规均不能由数量合格补正 | 本州海域有捕获且保留，非起讫日，设违法所取者须立即放回，日期端点不作解释
theorem smelt (n : Nat) (closed proper released : Bool) :
    let badTake := 50 < n ∨ closed ∨ ¬proper
    let missedReturn := badTake ∧ ¬released
    ((n ≤ 50 ∧ missedReturn) ↔ (n ≤ 50 ∧ ¬released ∧ (closed ∨ ¬proper))) ∧
    (released → ¬missedReturn) := by grind

--@ 12932 12936 12933 | 商业上岸时段禁令、两地来源禁止和商业许可证分别检查，白昼有证也不能治愈两地捕捞 | 商捕正数龙虾，二月至四月，整点制排除早六点端点；按6.29紧邻两区定义，非6.30另定域，其他限额已过
theorem lateLanding (hour : Nat) (zoneOne zoneTwo licensed : Bool) :
    let timeOK := ¬(hour ≥ 20 ∨ hour < 6)
    let trip := timeOK ∧ licensed ∧ ¬(zoneOne ∨ zoneTwo)
    ((timeOK ∧ licensed ∧ ¬trip) ↔ (6 ≤ hour ∧ hour < 20 ∧ licensed ∧ (zoneOne ∨ zoneTwo))) ∧
    (hour = 20 → ¬trip) := by grind

--@ 12933 | 合规联邦水域六天移动用具附带捕获，每日一百与航次五百并行，六日等量自84起出现只过日额 | 已有规定州证、联邦授权及完整时长记录，每日24小时、无暂存例外，仅核最终上岸数和分日数
theorem sixDays (daily : Nat) :
    let eligible := daily ≤ 100 ∧ 6*daily ≤ 500
    ((daily ≤ 100 ∧ ¬eligible) ↔ (84 ≤ daily ∧ daily ≤ 100)) ∧
    (daily = 83 → eligible ∧ 6*daily = 498) := by omega

--@ 12921 12933 | 近岸存放地域例外仍受外角区刺网身份另外禁止，持有超每日量例外不能消除航次上限和五百总限 | 限州内水域，持有例外仅6.26(2)(b)或(c)1适用人。其他审批、预告、记录与每日量均齐，外角组另受(5)禁止
theorem holdingCar (inshore outer tripOK : Bool) (total : Nat) :
    let location := inshore ∧ ¬outer
    let extra := location ∧ tripOK ∧ total ≤ 500
    ((inshore ∧ ¬extra) ↔ (inshore ∧ (outer ∨ ¬tripOK ∨ 501 ≤ total))) ∧
    (outer → ¬location) := by grind

--@ 12904 12905 12906 12909 | 州登记双证才进入专章列明的海区执法对象，双证不免北方虾业针对受规物种的上岸及超时持有禁令 | 经济专属区、两证在手有效；只看固定版州规则，不由此推出渔季开放或未登记者豁免，另有关闭措施
theorem shrimpReach (base regulated landed overdue : Bool) :
    let registered := base ∧ regulated
    let prohibited := registered ∧ (landed ∨ overdue)
    ((registered ∧ ¬prohibited) ↔ (base ∧ regulated ∧ ¬landed ∧ ¬overdue)) ∧
    (base ∧ ¬registered ↔ base ∧ ¬regulated) ∧
    (prohibited ∧ ¬landed → overdue) := by grind

--@ 12899 12901 | 商业浮标一英寸字号门无法替代潜捕标记三英寸门；用压缩空气瓶时瓶身另查 | 不同许可活动同号规格对照，半英寸为单位，笔划达半英寸，号码正确，不推两活动必能兼做
theorem numberHeight (marker tank : Nat) (scuba : Bool) :
    let buoy := 2 ≤ marker
    let dive := 6 ≤ marker ∧ (scuba → 6 ≤ tank)
    ((buoy ∧ ¬dive) ↔ (2 ≤ marker ∧ (marker < 6 ∨ (scuba ∧ tank < 6)))) ∧
    (dive → buoy) := by grind

--@ 12892 12901 | 商用陷具四取三认定完整并不保证标识条款达标，关闭期水中完整器具仍落残具定义 | 其他三项合格数，标识专取4.13适用浮标，开放或关闭时均在水中；不授权移除
theorem intact (other : Nat) (marked closed : Bool) (scope : other ≤ 3) :
    let complete := 3 ≤ other + (if marked then 1 else 0)
    let debris := ¬complete ∨ closed
    ((¬debris ∧ ¬marked) ↔ (¬closed ∧ ¬marked ∧ other = 3)) ∧
    (closed → debris) := by grind

--@ 12902 12898 | 4.14(5)(a)转引的4.09(2)文字是带饵钩投送禁止，单凭用表层刺网不能推出该款关闭 | 固定岸边，未用竿轮投送时为假；独立终年区域禁令仍在，非解释其他季节性限制
theorem gearReference (bay rods motor compressed remote : Bool) :
    let action := rods ∧ (motor ∨ compressed ∨ remote)
    ((bay ∧ ¬action) ↔ (bay ∧ (¬rods ∨ (¬motor ∧ ¬compressed ∧ ¬remote)))) ∧
    (¬rods → ¬action) := by grind

--@ 12945 12946 | 两种公告程序都要备案和双渠道，紧急关闭另须理由，鱿鱼限额另须联邦宣布，二者适用分离恰在额外要素异或 | 两个独立程序的形式比较，固定船籍和各自实质活动前提，不由公告推出具体区域、永久限制或实罚
theorem notification (filed mailed web reason federal : Bool) :
    let common := filed ∧ mailed ∧ web
    let emergency := common ∧ reason
    let squid := common ∧ federal
    ((emergency ∧ ¬squid) ∨ (squid ∧ ¬emergency)) ↔
       (common ∧ ((reason ∧ ¬federal) ∨ (federal ∧ ¬reason))) := by grind


--@ 12972 12973 12976 12966 | 二至五月1A冬鲽产卵区域的海鲱专项签注例外，不排除1A关闭上岸两千磅门，商业双证下自用仍计 | 固定州域，inland为1A非1B且在禁区，netPermit为专项双证，自用按商业证捕获，适格附带小规模例外；只比上岸不扩大至捕捞许可
theorem seasonalHerring (pounds : Nat) (commercialUse personal netPermit inland : Bool) :
    let commercial := commercialUse ∨ (personal ∧ netPermit)
    let spawningException := commercial ∧ netPermit
    let capped := inland ∧ commercial ∧ 2000 < pounds
    ((spawningException ∧ capped ∧ ¬commercialUse) ↔
      (¬commercialUse ∧ personal ∧ netPermit ∧ inland ∧ 2001 ≤ pounds)) ∧
    (¬inland → ¬capped) := by grind

--@ 12976 12948 12972 | 1A季配额预计92%与全沿岸95%任一触发，其门槛先于普通百分百；预估不等于已完成公告 | 分母均正，整百分点，两个预测口径分别为9.05(3)口径，只比较触发函数。6.41公告须向适格初购者发传真或邮件，其他步骤另计
theorem forecast (season coast : Nat) (filed mailed posted buyers : Bool) :
    let required := 92 ≤ season ∨ 95 ≤ coast
    let general := 100 ≤ season ∨ 100 ≤ coast
    let notice := filed ∧ mailed ∧ posted ∧ buyers
    ((required ∧ ¬general) ↔ ((92 ≤ season ∨ 95 ≤ coast) ∧ season ≤ 99 ∧ coast ≤ 99)) ∧
    ((required ∧ filed ∧ mailed ∧ posted ∧ ¬notice) ↔
      (required ∧ filed ∧ mailed ∧ posted ∧ ¬buyers)) := by grind

--@ 12967 12966 | 鳕鱼产卵保护期特例又以底层鱼开放为条件；四月下半月与五月北界相同、南界差25分 | 固定8.04区域内、州水域、新罕布什尔州界以内，纬度参数为从赤道起的整分。商业鳕鱼指定作业，不入8.05(9)，排除其他关闭
theorem regionalException (delta : Nat) (qualifying : Bool) :
    let april := qualifying ∧ ¬(42*60 ≤ delta)
    let mayGate := qualifying ∧ ¬(42*60+25 ≤ delta)
    ((mayGate ∧ ¬april) ↔ (qualifying ∧ 2520 ≤ delta ∧ delta < 2545)) ∧
    (delta = 2545 → ¬mayGate) := by grind

--@ 12967 12969 | 两种底层鱼过境例外，一种要求区内无捕捞，鳕鱼保护区还明写全部收妥；同样无捕捞未必都满足 | 假定各自禁期、区外合法捕获鳕鱼、单纯过境。分开两个地域事实，未收妥不当然等于主动捕捞
theorem transitCod (outsideOrigin fishing stowed : Bool) :
    let ground := outsideOrigin ∧ ¬fishing
    let cod := outsideOrigin ∧ stowed
    ((ground ∧ ¬cod) ↔ (outsideOrigin ∧ ¬fishing ∧ ¬stowed)) ∧
    ((cod ∧ ¬fishing) → ground) := by grind

--@ 12971 12931 | Harwich条款不以商业为必要，休闲陷具也可触发；海胆禁令中8.09与产卵区文字指向不一致，不藉此取消独立礁区禁止 | Harwich区内，比较编号解释与未覆盖该点的解释；feb表示二至四月且从事商业海胆捕捞，recreational指休闲龙虾或蟹陷具，buoyed指其他设弃浮线
theorem reefProtection (commercial recreational buoyed feb : Bool) :
    let reef := commercial ∨ recreational ∨ buoyed
    let extraByNumber := commercial ∧ feb
    (reef ∨ extraByNumber ↔ reef) ∧
    (¬commercial ∧ recreational → reef) ∧
    (extraByNumber → reef ∧ commercial) := by grind

--@ 12931 | 海胆法一艘作业船两人各有双证时船证门可例外，随船一人无证仍可能通过船证路径，潜水者本人必须有证 | 仅商业潜水支持船，另一人为非潜水支持者，二人登船，双证含专项签注，不免其他准入
theorem diverTender (boat diver support : Bool) :
    let tender := boat ∨ (diver ∧ support)
    let crew := tender ∧ diver
    ((tender ∧ ¬crew) ↔ (boat ∧ ¬diver)) ∧
    ((crew ∧ ¬support) ↔ (boat ∧ diver ∧ ¬support)) := by grind

--@ 12939 28880 | 整只投入物两眼任一足长和尾重三盎司并行，重达标不能补足双眼或非活体问题 | 批发商、DPH书面批准及主管签注齐全，固定本州整活加工路径，单位用同一长度刻度、重量十分之一盎司，不含进口例外
theorem tailWeight (left right minimum weight : Nat) (alive : Bool) :
    let lengthOK := minimum ≤ left ∨ minimum ≤ right
    let valid := alive ∧ lengthOK ∧ 30 ≤ weight
    ((30 ≤ weight ∧ ¬valid) ↔
       (30 ≤ weight ∧ (¬alive ∨ (left < minimum ∧ right < minimum)))) ∧
    (valid ∧ left < minimum → minimum ≤ right) := by grind

--@ 12915 12900 | 外州合法网捕鲈鱼的本地持有例外，不能代替经销商整鱼销售所需原辖区规格及逐尾标签，也不豁免州内靠岸卸载禁令 | 固定野生外州合法上岸、随附记录齐全；单列网捕和州内船卸事实，无加工、运河区域或其他例外
theorem importedBass (net localOffload validOrigin sizeOK tagged : Bool) :
    let possession := ¬net ∨ validOrigin
    let dealer := validOrigin ∧ sizeOK ∧ tagged
    let handling := ¬(net ∧ localOffload)
    ((validOrigin ∧ possession ∧ ¬(dealer ∧ handling)) ↔
      (validOrigin ∧ (¬sizeOK ∨ ¬tagged ∨ (net ∧ localOffload)))) ∧
    (dealer → possession) := by grind

--@ 12915 | 运河千英尺内数量大于一与长度至少31分别触发，二者同有外地合法捕获且主动运往初购者的例外 | 正整数条，全部同一来源和运送状态，最长一条整英寸，边界距离已固定在内，未评价出售
theorem canalDisjunction (count longest : Nat) (other lawful moving : Bool) :
    let exception := other ∧ lawful ∧ moving
    let size := 31 ≤ longest ∧ ¬exception
    let number := 1 < count ∧ ¬exception
    ((size ∧ ¬number) ↔ (31 ≤ longest ∧ count ≤ 1 ∧ ¬exception)) ∧
    ((number ∧ ¬size) ↔ (longest ≤ 30 ∧ 2 ≤ count ∧ ¬exception)) := by grind

--@ 12916 12918 | 指定疏浚附带湾扇贝，镇证只排除超时持有禁令，不自动排除无清晰年轮禁令 | 州专项证已给，超出立即释放期，整只高度达标，镇证覆盖此种和所在水域；非全面授权
theorem incidentalScallop (town line overdue : Bool) :
    let incidentalGate := ¬overdue ∨ town
    let paired := incidentalGate ∧ line
    ((incidentalGate ∧ overdue ∧ ¬paired) ↔ (overdue ∧ town ∧ ¬line)) ∧
    ((paired ∧ ¬town) ↔ (¬overdue ∧ ¬town ∧ line)) := by grind

--@ 12920 | 二区同船作业不得按持证人数倍增八百船额；逐人均不过二区分配额仍可能合计越界 | 条件例，同船二人各仅二区签注，独立计数，各分配另已核，个人八百为计算附设。假设两人同船且其他限制已过，非授予合并权
theorem trapCrew (p q a b : Nat) (fp : p ≤ a ∧ p ≤ 800) (fq : q ≤ b ∧ q ≤ 800) :
    (800 < p+q → 800 < a+b ∧ p > 0 ∧ q > 0) ∧
    (p = 400 ∧ q = 401 → 800 < p+q ∧ p+q ≤ 2*800) := by omega

--@ 12919 12928 | 龙虾笼附带鱼与螺的重量合计不能超过龙虾，商业用具条件不同不能一律套一千磅限额 | 龙虾笼不是移动用具路径，已具规定证和量具；另行比较同量移动用具CAP下两种螺合重，不作可混用推论
theorem potBycatch (fish conch whelk lobster : Nat) :
    let pots := fish+conch+whelk ≤ lobster
    let mobile := conch+whelk ≤ 1000
    ((mobile ∧ ¬pots) ↔ (conch+whelk ≤ 1000 ∧ lobster < fish+conch+whelk)) ∧
    (pots ∧ ¬mobile → fish+1001 ≤ lobster) ∧
    (lobster ≤ 1000 ∧ pots → mobile) := by omega

--@ 12926 | 附带蟹重量上限是其他物种重量的一半，误用总重的一半会放宽到一倍，即使一千只量限已过 | 刺网或移动用具商业附带捕获，重量同单位，不含合法购入饵蟹，卵蟹禁令另计
theorem denominator (number crab other : Nat) :
    let allowed := number ≤ 1000 ∧ 2*crab ≤ other
    let relaxed := number ≤ 1000 ∧ 2*crab ≤ crab+other
    ((relaxed ∧ ¬allowed) ↔ (number ≤ 1000 ∧ crab ≤ other ∧ other < 2*crab)) ∧
    (allowed → 3*crab ≤ crab+other) := by omega

--@ 12929 12934 | 两种夏季鱼从岸改船的最低长度同时收紧，但一方失格不推出另一方失格 | 固定六月休闲各一尾、非闭季，半英寸，夏鲆与scup。只比较两种场景同一测量值
theorem fromShore (fluke scup : Nat) :
    let shore := fluke ≥ 33 ∧ scup ≥ 19
    let boat := fluke ≥ 35 ∧ scup ≥ 22
    ((shore ∧ ¬boat) ↔ (fluke ≥ 33 ∧ scup ≥ 19 ∧ (fluke ≤ 34 ∨ scup ≤ 21))) ∧
    (fluke = 35 ∧ scup = 21 → shore ∧ ¬boat) ∧
    (fluke = 34 ∧ scup = 22 → shore ∧ ¬boat) := by omega

--@ 12937 12942 | 鳗鱼首购者另须报告且关闭后购买亦禁；棘鲨购买另要求书面授权及电话和书面报告 | 分别比较一笔真实商业购买，授权依物种分别审，未把电话要求扩至鳗鱼，关闭限配额已满且已依公告生效；其他证件和时间表均满足
theorem twoReports (primary reported quota declared written called filed : Bool) :
    let eel := primary ∧ reported ∧ ¬(quota ∧ declared)
    let dogfish := written ∧ called ∧ filed
    ((eel ∧ written ∧ filed ∧ ¬dogfish) ↔
      (primary ∧ reported ∧ (¬quota ∨ ¬declared) ∧ written ∧ filed ∧ ¬called)) ∧
    (primary ∧ reported ∧ quota → (¬eel ↔ declared)) := by grind

--@ 12943 | 地方证路径可不取州签注，但已获签注者漏报逾期与伪造分别足以触发暂停 | 只看硬蛤专项签注，地点和地方证合格，表列期间结束后整数日，未报以不能五日内提供表示
theorem dredgeReport (localPermit endorsed falseForm : Bool) (day : Nat) :
    let entry := localPermit ∨ endorsed
    let suspended := endorsed ∧ (day > 5 ∨ falseForm)
    ((entry ∧ ¬endorsed) ↔ (localPermit ∧ ¬endorsed)) ∧
    ((suspended ∧ day ≤ 5) ↔ (endorsed ∧ falseForm ∧ day ≤ 5)) ∧
    (day ≥ 6 → (suspended ↔ endorsed)) := by grind

--@ 12941 12926 | 两种蟹非商业日额分别六和五十，鲎处于产卵关闭期或用于交易时，即使只持六只也不满足本项 | 不含亚洲种、商业许可、饵蟹购入例外，家庭自用与交易相反；分开两类持有数，非合并配额
theorem crabSeason (horseshoe ordinary : Nat) (closed swap : Bool) :
    let numbers := horseshoe ≤ 6 ∧ ordinary ≤ 50
    let all := numbers ∧ (0 < horseshoe → ¬closed ∧ ¬swap)
    ((numbers ∧ ¬all) ↔ (1 ≤ horseshoe ∧ horseshoe ≤ 6 ∧ ordinary ≤ 50 ∧ (closed ∨ swap))) ∧
    (horseshoe = 0 → (all ↔ ordinary ≤ 50)) := by grind

--@ 12944 | 足七十八英寸的三种锤头鲨仍可能因同时持有其他列明鱼而不得休闲持有；最低长度不能独立决定 | 单尾合格种、叉长英寸，同持金枪鱼、旗鱼类或剑鱼；只问州内这两门，联邦法及其他限制另计
theorem additionalBar (size : Nat) (tuna bill sword : Bool) :
    let standard := 54 ≤ size
    let hammer := 78 ≤ size ∧ ¬(tuna ∨ bill ∨ sword)
    ((standard ∧ ¬hammer) ↔ (54 ≤ size ∧ (size ≤ 77 ∨ tuna ∨ bill ∨ sword))) ∧
    (size = 78 → (hammer ↔ ¬tuna ∧ ¬bill ∧ ¬sword)) := by grind

--@ 12957 12919 | 有限准入转让中活跃年限例外与受让经验路径独立，黑海鲈渔业签注与普通鱼笼签注分列 | 近五年经营记录由主管核定，普通转让、关系良好，无酌免、捆绑等例外。商业年按整全时当量，受让者无混合经历
theorem transferYears (active potYears otherYears : Nat) :
    let general := 4 ≤ active ∧ (1 ≤ potYears ∨ 2 ≤ otherYears)
    let bass := 2 ≤ active ∧ (1 ≤ potYears ∨ 1 ≤ otherYears)
    ((bass ∧ ¬general) ↔ (2 ≤ active ∧ (1 ≤ potYears ∨ 1 ≤ otherYears) ∧
      (active ≤ 3 ∨ (potYears = 0 ∧ otherYears = 1)))) ∧
    (general → bass) := by omega


--@ 12968 12902 | 南部与北部年初禁用的两段时限不同，9至10月另一区域连存放亦禁，不能只检查实际作业 | 依各条确认地理事实，非重合假设下作三域对照，排除终年、临时及其他关闭。m为月份、d为该月有效日
theorem closedCalendar (m d : Nat) (stored active : Bool) :
    let south := (m < 5 ∨ (m = 5 ∧ d ≤ 15)) ∧ active
    let north := m ≤ 5 ∧ active
    let other := (m = 9 ∨ m = 10) ∧ (stored ∨ active)
    ((north ∧ ¬south) ↔ (m = 5 ∧ d > 15 ∧ active)) ∧
    ((other ∧ ¬active) ↔ ((m = 9 ∨ m = 10) ∧ stored ∧ ¬active)) ∧
    (other → ¬north ∧ ¬south) := by grind

--@ 12957 | 亲属转让酌免双项与残障酌免活跃年数不同，均不自动豁免资产转让与主管批准 | 普通四年档且无其他特例，残障路线事前四年及医生证明等已验，参数取主管已准豁免，非自动
theorem waiverPaths (activity experience family hardship assets approval : Bool) :
    let conditions := (activity ∨ family ∨ hardship) ∧ (experience ∨ family)
    let complete := conditions ∧ assets ∧ approval
    ((complete ∧ ¬experience) ↔ (family ∧ assets ∧ approval ∧ ¬experience)) ∧
    ((complete ∧ ¬family ∧ ¬activity) ↔
      (¬family ∧ ¬activity ∧ hardship ∧ experience ∧ assets ∧ approval)) := by grind

--@ 12947 | 往年标签终端销售例外不当然越过经销商二月底的额外截止，读为累积条件时三月起即分离 | 同一清晰往年签，单问经销商销售，不解终端购入者当事地位和跨州手续；按现年月份
theorem lastTag (month : Nat) (consumer : Bool) :
    let oldSale := consumer = true
    let joint := oldSale ∧ month ≤ 2
    ((oldSale ∧ ¬joint) ↔ (consumer ∧ 3 ≤ month)) ∧
    (consumer ∧ month = 2 → joint) := by grind

--@ 12934 12935 12948 | scup鱼片条文指6.28，而scup袋额在6.27。按本种三十与错套另一鱼四尾分别计算，九至六十片分离 | 六月私人休闲单人全皮，假设按物种修正或机械代入黑海鲈两种解释，不认定官方允许六十或要求八片
theorem crossFillets (pieces : Nat) :
    let named := pieces ≤ 2*30
    let wrongSpecies := pieces ≤ 2*4
    ((named ∧ ¬wrongSpecies) ↔ (9 ≤ pieces ∧ pieces ≤ 60)) ∧
    (wrongSpecies → named) := by omega


--@ 12243 12264 | 公共水源第三区标题写超十万，正文写至少十万。若第二区已独立排除则临界差消失；十五千英尺指导非当然认定为二区 | 每日核准加仑整数，无其他排除；未批第二区的上游系统是否建议估算与最终归区分开，距离不在边界
theorem zoneHeading (rate feet : Nat) (zoneII zoneIII approved : Bool) :
    let heading := zoneII ∨ (zoneIII ∧ 100000 < rate)
    let body := zoneII ∨ (zoneIII ∧ 100000 ≤ rate)
    let review := feet < 15000 ∧ ¬approved
    ((body ∧ ¬heading) ↔ (¬zoneII ∧ zoneIII ∧ rate = 100000)) ∧
    ((review ∧ ¬body) ↔ (feet < 15000 ∧ ¬approved ∧ ¬zoneII ∧ (¬zoneIII ∨ rate < 100000))) := by grind

--@ 12243 12267 | 潜在含水层未获不合格决定时，指引建议排除的集合比限于报告前已确认合格且未获地带例外更宽 | 同一潜在水源，合格与不合格互斥，指定时点前状态稳定。仅比较43.20(1)(c)和43.71(1)的独立词句，指引非强制
theorem aquiferStage (qualified disqualified outsideBoth : Bool) (consistent : qualified → ¬disqualified) :
    let exclusion := qualified ∧ ¬outsideBoth
    let recommendation := ¬disqualified
    (exclusion → recommendation) ∧
    ((recommendation ∧ ¬exclusion) ↔ (¬disqualified ∧ (¬qualified ∨ outsideBoth))) := by grind

--@ 12247 12252 | 住宅条件可由取得土地与禁止再居住共同满足，但不能以此消除邻近敏感人群的独立排除，州不能取产权亦独立阻断 | 固定住宅风险门已触发，敏感位置另核。无开发替代方案，限规定期间，未决定具体地点
theorem residential (buyable secured barred sensitive exceeds highRisk : Bool) :
    let mitigation := secured ∧ barred
    let barredSite := ¬buyable ∨ (sensitive ∧ (exceeds ∨ highRisk))
    ((mitigation ∧ ¬barredSite) ↔
     (secured ∧ barred ∧ buyable ∧ (¬sensitive ∨ (¬exceeds ∧ ¬highRisk)))) ∧
    (sensitive ∧ highRisk → barredSite) := by grind

--@ 12242 12245 12246 | 能充分建模是基础条件，三英里外地震史偏好不能补足这一门或平均坡度超过20%的排除 | 同一个符合年代和强度条件的震中，比较对象在三英里内。整英里、整百分数，其他构造影响和表层过程均不触发
theorem sitingPreference (miles slope : Nat) (adequate : Bool) :
    let preferred := 3 < miles
    let excluded := ¬adequate ∨ 20 < slope
    ((preferred ∧ ¬excluded) ↔ (4 ≤ miles ∧ adequate ∧ slope ≤ 20)) ∧
    (slope = 20 ∧ preferred → (excluded ↔ ¬adequate)) ∧
    (miles = 3 → ¬preferred) := by grind

--@ 12244 12251 | 运输线路可在开工前补足的附条件考量，不能替代A级水源流域与百年洪泛区两个独立排除 | 固定其他地质、湿地、安全和拥堵条件均已满足。只比较资格层次，非审批结论
theorem qualifyingTransport (route upgrade watershed flood : Bool) :
    let mode := route ∨ upgrade
    let gate := mode ∧ ¬watershed ∧ ¬flood
    ((gate ∧ ¬route) ↔ (¬route ∧ upgrade ∧ ¬watershed ∧ ¬flood)) ∧
    ((mode ∧ ¬gate) ↔ ((route ∨ upgrade) ∧ (watershed ∨ flood))) := by grind

--@ 12808 12809 | 州排放证豁免者不经本编设施路径，已发证还须同址同主体且不接外来物，设施定义不替代运营许可 | 固定属于8.03(2)的处理设施，非制造过程组成部分等其他排除；限314 CMR 8，非免除其他法律
theorem stateScope (sameSite samePerson wasteFromAway permit compliance : Bool) :
    let facility := sameSite ∧ samePerson ∧ ¬wasteFromAway ∧ permit
    let operation := facility ∧ compliance
    ((permit ∧ ¬facility) ↔ (permit ∧ (¬sameSite ∨ ¬samePerson ∨ wasteFromAway))) ∧
    ((facility ∧ ¬operation) ↔ (sameSite ∧ samePerson ∧ ¬wasteFromAway ∧ permit ∧ ¬compliance)) := by grind

--@ 12807 12809 12810 12811 12813 | 符合既有定义的设施在指定日期前后两套标准恰选其一，取得3.00许可的废水处理单元另受8.05 | 已在1983年10月15日后、许可有效且适用日给定，既有须1980年11月19日前含当日已营运或动工且联邦手续完备；不判断具体设施
theorem shiftStandards (operating started papers unit : Bool) (now due : Nat) :
    let existing := (operating ∨ started) ∧ papers
    let interim := existing ∧ ¬unit ∧ now < due
    let ordinary := ¬unit ∧ ¬interim
    (existing → ((ordinary ↔ ¬unit ∧ due ≤ now) ∧ (¬(interim ∨ ordinary) ↔ unit))) ∧
    (interim → papers ∧ ¬ordinary ∧ ¬unit) ∧
    (existing ∧ now = due ∧ ¬unit → ordinary) := by grind

--@ 12806 12810 | 交叉引用锁定1984年11月9日前含当日印本，不能以现行版自动回填，8.05手册截止则更早 | 仅限8.00指向310 CMR 7或30，日期编码年月日，固定适用的处理单元及另两类设施各自转引，比较出版与提交两时钟
theorem cutoffVersion (publication submission : Nat) :
    let cited := publication ≤ 19841109
    let timely := submission ≤ 19840416
    ((cited ∧ ¬timely ∧ publication = submission) ↔
      (publication = submission ∧ 19840417 ≤ submission ∧ submission ≤ 19841109)) ∧
    (publication > 19841109 → ¬cited) := by omega

--@ 12809 12808 | 定义与运营一般条款用两证择一，另项特别授权用并列，若机械双证化则仅一证者分离 | 固定非临时、非受3.00许可处理单元、其他手续均齐。比较适用许可中有明确授权与两类皆须有的两读，不认定机构实务
theorem permitReading (surface ground : Bool) :
    let applicable := surface ∨ ground
    let both := surface ∧ ground
    ((applicable ∧ ¬both) ↔ ((surface ∧ ¬ground) ∨ (ground ∧ ¬surface))) ∧
    (both → applicable) := by grind

--@ 12765 | 冷水养殖分类排除两类设施，若误读为两项同时低才排除，恰在年排放至少三十日且仅一项低于门槛时扩大 | 限3.16所列设施，年重和最大月量整千克，两列排除按分别列举读；不推是否必须发证
theorem twoExclusions (days production peak : Nat) :
    let listed := 30 ≤ days ∧ ¬(production < 9090 ∨ peak < 2272)
    let merged := 30 ≤ days ∧ ¬(production < 9090 ∧ peak < 2272)
    ((merged ∧ ¬listed) ↔
      (30 ≤ days ∧ ((production < 9090 ∧ 2272 ≤ peak) ∨ (9090 ≤ production ∧ peak < 2272)))) ∧
    (listed → merged) := by omega

--@ 12772 12770 | 仅照顾指定用途、忽略既存用途会错误放宽替代标准的入口，单有本段保护仍不能替代相邻或下游保护 | 固定相邻和下游分别有适用用途，许可为个别排放；条件满足也只到机关裁量
theorem existingUses (existing designated adjacent downstream : Bool) :
    let alternative := existing ∧ designated
    let permit := alternative ∧ adjacent ∧ downstream
    ((designated ∧ ¬alternative) ↔ (designated ∧ ¬existing)) ∧
    ((alternative ∧ ¬permit) ↔ (existing ∧ designated ∧ (¬adjacent ∨ ¬downstream))) := by grind

--@ 12770 | 合规日程典型路径的两个生效日比较均为严格在后，重新发证或修改时不能合规和信息不足为并列理由 | 取4.03(1)(b)通常目的，不将目的条款解释为全部可能情形的必要条件。具体任务有日期且最早可行日另核
theorem scheduleWindow (initial revised : Nat) (unable uncertain : Bool) :
    let eligible := initial < revised ∧ 19770701 < revised ∧ (unable ∨ uncertain)
    ((eligible ∧ ¬unable) ↔ (max initial 19770701 < revised ∧ ¬unable ∧ uncertain)) ∧
    (revised = initial ∨ revised = 19770701 → ¬eligible) := by
  cases unable <;> cases uncertain <;> simp <;> omega

--@ 12602 | 水岸既有构筑物历史宽限，1996年申请截止与1984年连续使用基准并行，临时批准还要独户住宅附属 | 固定原未获许可且一直使用，除未获准重大变更外其他门均过，收件日等同申报日；不复活历史申请机会
theorem amnesty (used received : Nat) (altered accessory : Bool) :
    let eligible := used ≤ 19840101 ∧ received ≤ 19961004 ∧ ¬altered
    let interim := eligible ∧ accessory
    ((eligible ∧ ¬interim) ↔
      (used ≤ 19840101 ∧ received ≤ 19961004 ∧ ¬altered ∧ ¬accessory)) ∧
    (used = 19840101 ∧ received = 19961004 → (interim ↔ ¬altered ∧ accessory)) := by grind


--@ 12269 12281 | 两项年度计划均把已拨或次年六月底前拟拨列为条件，按准备度看十月十五日，饮用水社区系统另须至少十五个住宅连接 | 比较清洁水市镇与饮用水社区系统，均为合格项目且优先级足够，排除其他贷款条件。日期按目标年度月日数
theorem iupEligibility (funded : Bool) (scheduled ready connections : Nat) :
    let clean := (funded ∨ scheduled ≤ 630) ∧ ready ≤ 1015
    let drinking := clean ∧ connections ≥ 15
    ((clean ∧ ¬drinking) ↔ ((funded ∨ scheduled ≤ 630) ∧ ready ≤ 1015 ∧ connections ≤ 14)) ∧
    ((drinking ∧ ¬funded) ↔
      (¬funded ∧ scheduled ≤ 630 ∧ ready ≤ 1015 ∧ connections ≥ 15)) := by grind

--@ 12269 12281 | 同一基金两项目逐项预算都能放入，合计排除恰在次项目超过剩余额时，若每个备选成本总和已不超则加合计门不变 | 两项目都过其他前置，其他项目占用已扣，单位相同，年度资金不能互跨两基金拼用；预算可行不等于获批
theorem iupPair (i j funds : Nat) :
    let individually := i ≤ funds ∧ j ≤ funds
    let joint := i+j ≤ funds
    ((individually ∧ ¬joint) ↔ (i ≤ funds ∧ funds-i < j ∧ j ≤ funds)) ∧
    ((∀ p q : Nat, p ≤ i → q ≤ j → p+q ≤ funds) ↔ joint) := by
  constructor
  · omega
  · constructor
    · intro h; exact h i j (by omega) (by omega)
    · intro h p q hp hq; omega

--@ 12269 12281 | 两基金2026年度实交和一般列入准备度并非同一日期测试，齐件与提交为同一日时分离十三个日期 | 只比较目标年十月，固定六月底已拨及其他门已过，10月2日来自年度正式IUP，10月15日来自规章，非一般延期规则
theorem annualEarlier (day : Nat) :
    let listing := day ≤ 15
    let actual := day ≤ 2
    ((listing ∧ ¬actual) ↔ (3 ≤ day ∧ day ≤ 15)) ∧
    (actual → listing) ∧ (15-2 = (13 : Nat)) := by omega

--@ 12215 | 项目不合规调查后的未用部分选项与另认定款项用途不合规时的全额债务，差额恰为已用部分 | 40.1462(5)与(6)独立判定。固定主管在前者选择只要未用本金，后者全部；不相加、利息另计
theorem projectRecovery (total spent : Nat) (scope : spent ≤ total) :
    let selected := total-spent
    let mandatory := total
    (mandatory-selected = spent) ∧
    ((selected = mandatory) ↔ spent = 0) ∧
    (0 < spent ∧ spent < total → 0 < selected ∧ selected < mandatory) := by omega

--@ 12215 | 两项年率百分之十二的起算规则，认定同日收件时相差五日；收件延迟使差额逐日扩大 | 仅比较40.1462(5)违约与(6)用途认定两种路径，假定调查认定同日、持续未付，无复利和实际日数惯例结论
theorem interestClocks (decision receipt now : Nat) (later : decision ≤ receipt) :
    let five := receipt+5
    ((decision ≤ now ∧ now < five) ↔ (decision ≤ now ∧ now ≤ receipt+4)) ∧
    (now ≥ five → (now-decision) - (now-five) = (receipt-decision)+5) ∧
    (receipt = decision → five-decision = 5) := by omega

--@ 12215 | 冲突方报酬需充分披露并获各方同意，另有利益外观时书面披露后遇异议还须提议解除一端关系 | 固定部分受助合同及实质外观，只有受助人与另一委托人。约定披露充分且书面，解除提议可二择一，不推已经解除
theorem grantConflict (writing client other object relationship engagement : Bool) :
    let pay := writing ∧ client ∧ other
    let response := writing ∧ (object → relationship ∨ engagement)
    ((response ∧ ¬pay) ↔
      (writing ∧ (¬object ∨ relationship ∨ engagement) ∧ (¬client ∨ ¬other))) ∧
    ((pay ∧ ¬response) ↔ (pay ∧ object ∧ ¬relationship ∧ ¬engagement)) := by grind


--@ 12273 12285 12269 12281 | 仅按两计划共同日期与排名过筛，仍会漏掉清洁水项目的利弊比较，饮用水其他资金承诺也不能一概抹去 | 固定公方主体、排名和10月15日准备度合格。比较两计划的指定要件，非全部条件，资金承诺限45.05(2)(b)2
theorem netBenefits (localFunding timetable commitment outweigh : Bool) :
    let common := localFunding ∨ timetable
    let clean := common ∧ outweigh
    let drinking := common ∨ commitment
    ((drinking ∧ ¬clean) ↔
      ((common ∧ ¬outweigh) ∨ (¬localFunding ∧ ¬timetable ∧ commitment))) ∧
    (clean → drinking) := by grind

--@ 12079 12080 12095 | 两项中仅一项复归背景可省该项而非整体，若全场背景例外与所有受规场地独立安全评价并读，分歧只在全背景 | 仅两项均为响应减至背景或仍超，response表示本已受规。分别试验40.0901(3)及40.0941(2)作用顺序，不推场地确无危险
theorem background (one two response : Bool) :
    let complete := one ∧ two
    let broadSafety := response ∧ ¬complete
    let separateSafety := response = true
    ((separateSafety ∧ ¬broadSafety) ↔ (response ∧ one ∧ two)) ∧
    ((broadSafety ∧ (one ∨ two)) ↔ (response ∧ ((one ∧ ¬two) ∨ (two ∧ ¬one)))) := by grind

--@ 12081 12082 12083 12089 | 基础场地刻画和保守暴露估计不能取代代表数据与技术论证，四项中漏后两项之一即不合本组文档门 | 40.0903和40.0904，40.0920和40.0926，固定一般风险评估且无取代证据例外。保守性和充分性由专业事实输入
theorem dataJustification (site cautious representative justified : Bool) :
    let first := site ∧ cautious
    let all := first ∧ representative ∧ justified
    ((first ∧ ¬all) ↔ (site ∧ cautious ∧ (¬representative ∨ ¬justified))) ∧
    ((all ∧ ¬(representative ∧ justified)) ↔ False) := by grind

--@ 12084 12085 | 已列普通人群与一般生境，还须另列高敏感亚群及已知或可能出现的特别物种，不可仅据笼统覆盖 | 固定确有一般受体；亚群已认定可能增险，物种为关切、受威胁或濒危，未把例举的所有种类视为必列
theorem receptors (sensitive known likely groupListed specialListed : Bool) :
    let documented := (sensitive → groupListed) ∧ ((known ∨ likely) → specialListed)
    ((¬documented ∧ groupListed) ↔ (groupListed ∧ (known ∨ likely) ∧ ¬specialListed)) ∧
    ((¬documented ∧ specialListed) ↔ (specialListed ∧ sensitive ∧ ¬groupListed)) := by grind

--@ 12086 12087 12088 12106 | 土地与地下水用途需独立识别，逐点各有一条路径不足以证明全部受体与暴露点组合已记录 | 方法一，现有土地与可预见地下水使用各一点，两组受体各在两点均有确定应记录路径。布尔表示该组与该点所需项目均齐
theorem pathMatrix (a b c d : Bool) :
    let marginals := (a ∨ b) ∧ (c ∨ d) ∧ (a ∨ c) ∧ (b ∨ d)
    let grid := a ∧ b ∧ c ∧ d
    ((marginals ∧ ¬grid) ↔ (((a ∧ d) ∨ (b ∧ c)) ∧ (¬a ∨ ¬b ∨ ¬c ∨ ¬d))) ∧
    (a ∧ d ∧ ¬b ∧ ¬c → marginals ∧ ¬grid) := by grind

--@ 12091 12093 12105 12107 12108 | 一体积只选一个土类行，多地下水类分别取严。改变土类只改变土壤列验算，不能解除独立地下水限值 | 方法一，两种地下水类别，同时已具备适用数值，直接与未修正代表数比较。非总石油烃，已固定S1或S2
theorem categoryMatrix (water soil wa wb sa sb ta tb : Nat) (s1 : Bool) :
    let w := water ≤ min wa wb
    let s := if s1 then soil ≤ min sa sb else soil ≤ min ta tb
    ((w ∧ s) ↔ (water ≤ wa ∧ water ≤ wb ∧
      ((s1 ∧ soil ≤ sa ∧ soil ≤ sb) ∨ (¬s1 ∧ soil ≤ ta ∧ soil ≤ tb)))) ∧
    (wb < water → ¬(w ∧ s)) := by
  cases s1 <;> simp <;> omega

--@ 12095 12096 12104 12110 | 第三种介质出现时，单独方法一二受限，主途径证明仅能开放联合路径，不排除方法三 | 限40.0942(1)(b)和(2)一类媒介外溢，已有全部标准、无其他特殊条件，固定已做独立安全评价，健康之外交方法三
theorem combinedMethod (extra predominant healthStandards otherMethodThree : Bool) :
    let solo := ¬extra ∧ healthStandards
    let hybrid := extra ∧ predominant ∧ healthStandards ∧ otherMethodThree
    ((healthStandards ∧ ¬solo ∧ ¬hybrid) ↔
      (healthStandards ∧ extra ∧ (¬predominant ∨ ¬otherMethodThree))) ∧
    (hybrid → ¬solo ∧ otherMethodThree) := by grind

--@ 12096 12111 12112 12113 | 地下水与土壤标准仅缺一种时，方法一单独路径失效，方法二必须补足缺失介质的本场背景论证，缺两项时须两项背景 | 两介质都在，其他限制已处理，固定采用补足路径。仅比较缺项与背景识别条件，不表示有背景即能核发
theorem missingStandard (water soil waterBackground soilBackground : Bool) :
    let solo := water ∧ soil
    let supplement := (water ∨ waterBackground) ∧ (soil ∨ soilBackground)
    ((supplement ∧ ¬solo ∧ water) ↔ (water ∧ ¬soil ∧ soilBackground)) ∧
    ((supplement ∧ ¬solo ∧ soil) ↔ (soil ∧ ¬water ∧ waterBackground)) ∧
    (¬water ∧ ¬soil → (supplement ↔ waterBackground ∧ soilBackground)) := by grind

--@ 12111 12114 12115 12116 | 方法二处理既有标准时，直接接触和GW1不能改；渗滤、GW2、GW3三种拟改各需独立根据 | 固定仅测试可改范围及科学文档门，非完成安全判定。三种支持含各自适用、论证与记录，未改变其他条件
theorem adjustment (changeDirect changeFirst leach second third : Bool)
    (ld sd td : Bool) :
    let record := (leach → ld) ∧ (second → sd) ∧ (third → td)
    let candidate := ¬changeDirect ∧ ¬changeFirst ∧ record
    ((record ∧ ¬candidate) ↔ (record ∧ (changeDirect ∨ changeFirst))) ∧
    (leach ∧ second ∧ third ∧ candidate → ld ∧ sd ∧ td) := by grind

--@ 12106 12117 12124 | 方法一二与三的总石油烃超标例外，都不能由芳香或脂肪任一组达标独自触发 | 固定仅总量项目超过适用限值，各组分别汇总其全部适用比较，未声称三方法数值相同；不判安全与最终处置
theorem fractions (a b c d : Nat) :
    let all := a ≤ c ∧ b ≤ d
    let partialPass := a ≤ c ∨ b ≤ d
    ((partialPass ∧ ¬all) ↔
      ((a ≤ c ∧ d < b) ∨ (c < a ∧ b ≤ d))) ∧
    (a = c → (all ↔ b ≤ d)) := by omega

--@ 12117 12110 12095 12102 | 方法二40.0988(2)列有安全，但独立身体伤害测试仍须做，数值过关与无身体危险可能分离 | 在范围内且无背景免除，当前或可预见未来威胁已实质判定，比较仅据浓度的读法与合读。未作实测判断
theorem safetySeparate (numeric now future : Bool) :
    let independent := ¬now ∧ ¬future
    let both := numeric ∧ independent
    ((numeric ∧ ¬both) ↔ (numeric ∧ (now ∨ future))) ∧
    ((¬now ∧ numeric ∧ ¬both) ↔ (¬now ∧ numeric ∧ future)) := by grind

--@ 12098 12099 12100 12102 | 迫近危害安全分支限已经或即将发生的危险，较远可预见威胁仍影响一般安全判断但不独自触发本分支通知 | 安全分支为唯一依据且经规定评价，其他通知义务不在内。按现状、即将、更远可预见三个互不替代事实
theorem immediate (now next later : Bool) :
    let notice := now ∨ next
    let safety := ¬now ∧ ¬next ∧ ¬later
    ((¬notice ∧ ¬safety) ↔ (¬now ∧ ¬next ∧ later)) ∧
    (notice → ¬safety) := by grind

--@ 12099 12101 | 迫近评价默认五年可缩，实质危害健康评价至少为通知以来时长再加五年；两者同窗只可能恰好五年且同日通知 | 完整年离散比较，两种评价另已触发，无定量豁免，短期缩短另须适当事实，不推实质评价总需进行
theorem horizon (elapsed imminent substantial : Nat)
    (bounds : imminent ≤ 5 ∧ elapsed+5 ≤ substantial) :
    (imminent = substantial ↔ elapsed = 0 ∧ imminent = 5 ∧ substantial = 5) ∧
    (0 < elapsed → imminent < substantial) := by omega

--@ 12101 12098 | 公共供水现况排除须全套适用要求和主管附加条件，鱼类消费另须有政府公告且公众充分知情 | 两个独立评估输入，限当前供水和实质危害健康评价。不知情不自动证明发生危害
theorem waterAndAdvisory (code additional state federal informed : Bool) :
    let water := code ∧ additional
    let fish := (state ∨ federal) ∧ informed
    ((water ∧ ¬fish) ↔ (code ∧ additional ∧ ((¬state ∧ ¬federal) ∨ ¬informed))) ∧
    ((fish ∧ ¬water) ↔ ((state ∨ federal) ∧ informed ∧ (¬code ∨ ¬additional))) := by grind


--@ 12119 12120 12121 12122 12123 | 方法三分列健康、公共福利、环境并另评安全。只列健康标准会漏社区影响或生态分阶段审查 | 各门输入为合格文档含当下及合理可预见用途。健康标准不含方法一替代标准，生态门包含需要时的二阶审查
theorem fourFiles (health welfare ecological safety : Bool) :
    let three := health ∧ welfare ∧ ecological
    let complete := three ∧ safety
    ((health ∧ safety ∧ ¬complete) ↔ (health ∧ safety ∧ (¬welfare ∨ ¬ecological))) ∧
    ((three ∧ ¬complete) ↔ (health ∧ welfare ∧ ecological ∧ ¬safety)) := by grind

--@ 12124 | 全场平均恰好合格时，热点独立比较仍会影响将来的公共福利与环境判断，不能仅凭全场平均省去热点 | 两个等权单元，其中一个为唯一已认定热点，方法三同一项目，排除40.0996(5)(6)例外。只检上限门
theorem ceilingAverage (hot other cap : Nat) (avg : hot+other = 2*cap) :
    let whole := hot+other ≤ 2*cap
    let joint := whole ∧ hot ≤ cap
    ((whole ∧ ¬joint) ↔ other < cap) ∧
    ((joint ∧ other ≤ cap) ↔ (other = cap ∧ hot = cap)) := by omega

--@ 12124 12125 12126 | 超方法三上限与可见煤焦油将来判定均要求独立前提，前者永久固定化选项不能自动代替后者的深度或合格屏障 | 同一地点，同一已确认可见沉积，其他条件全满足，已实施必要用途限制。仅判断规定路径，深度整英尺，普通覆盖非合格屏障
theorem currentFuture (depth : Nat) (immobilized barrier covered : Bool) :
    let current := 3 ≤ depth ∨ covered
    let tar := 15 < depth ∨ barrier
    let exceededSoil := immobilized ∨ 15 < depth ∨ barrier
    ((exceededSoil ∧ ¬tar) ↔ (immobilized ∧ depth ≤ 15 ∧ ¬barrier)) ∧
    ((current ∧ ¬tar) ↔ ((3 ≤ depth ∨ covered) ∧ depth ≤ 15 ∧ ¬barrier)) ∧
    (depth = 15 ∧ ¬barrier → current ∧ ¬tar) := by grind

--@ 12126 | 公共机关的特定协议可替代通用财力证明，但永久方案另需第三阶段无可行替代结论 | 限州机关与普通私人对照，不延伸协议主体至市镇有疑之处，工程和持续维护其他要求均齐
theorem assurance (publicBody agreement standard evaluated alternative : Bool) :
    let funding := standard ∨ (publicBody ∧ agreement)
    let eligible := funding ∧ evaluated ∧ ¬alternative
    ((eligible ∧ ¬standard) ↔
      (publicBody ∧ agreement ∧ ¬standard ∧ evaluated ∧ ¬alternative)) ∧
    ((funding ∧ ¬eligible) ↔ (funding ∧ (¬evaluated ∨ alternative))) := by grind

--@ 11665 11673 11666 | 多单元场地按外周界判管理区外推定，不能只看一单元外；检测点触发合规监测还须规定的显著发现 | 已适用30.660，固定多单元及主管认定其他来源为唯一反驳。使用联合外周，指定项目、许可点与统计判定作为输入
theorem unitBoundary (oneOut allOut otherOrigin atPoint significant : Bool)
    (nested : allOut → oneOut) :
    let presumed := allOut ∧ ¬otherOrigin
    let narrow := oneOut ∧ ¬otherOrigin
    let monitoring := atPoint ∧ significant ∧ ¬otherOrigin
    ((narrow ∧ ¬presumed) ↔ (oneOut ∧ ¬allOut ∧ ¬otherOrigin)) ∧
    (presumed → narrow) ∧ (monitoring → ¬otherOrigin) := by grind

--@ 11666 11670 11673 | 清单给定后，合规点检出和独立标准不合可并触发监测与纠正，其他来源认定只排两项明文分支 | 指定物质已选或被酌情移除，合规点和下游边界已依许可确定。主管他源认定仅指两检测；独立不合另有依据
theorem parallelPrograms (listed found breach downstream other : Bool) :
    let monitor := listed ∧ found ∧ ¬other
    let correct := breach ∨ (listed ∧ downstream ∧ ¬other)
    let ordinary := ¬monitor ∧ ¬correct
    (other → ((correct ↔ breach) ∧ (ordinary ↔ ¬breach))) ∧
    ((monitor ∧ correct) ↔ (listed ∧ found ∧ ¬other ∧ (breach ∨ downstream))) := by grind

--@ 11670 11667 | 名单酌除要件与背景资料例外皆是双门，只有未检出不能酌除，只有代表性不能满足另一路条件 | 固定两张引用清单交集内且预期存在，主管判断已作为输入。另项限背景用非通常资料的行政前置，不认可具体检测
theorem recordDiscretion (unstable detected unclear reliable : Bool) :
    let omission := unstable ∧ ¬detected
    let alternate := unclear ∧ reliable
    ((¬detected ∧ reliable ∧ ¬(omission ∧ alternate)) ↔
      (¬detected ∧ reliable ∧ (¬unstable ∨ ¬unclear))) ∧
    (omission ∧ alternate → unstable ∧ unclear) := by grind

--@ 11668 11675 | 两阶段均有七日书面告知，超限合规阶段还须即时报，变更申请按已有可研事实分别90或180日 | 分别对应30.664(7)与30.671(8)，无反证替代程序。申请只指后者，已有可研按主管认可事实，保留转引疑点
theorem twoNotices (written filed : Nat) (immediateReport study : Bool) :
    let detectionNotice := written ≤ 7
    let complianceNotice := immediateReport ∧ written ≤ 7
    let application := filed ≤ (if study then 90 else 180)
    ((detectionNotice ∧ ¬complianceNotice) ↔ (written ≤ 7 ∧ ¬immediateReport)) ∧
    ((filed ≤ 180 ∧ ¬application) ↔ (study ∧ 91 ≤ filed ∧ filed ≤ 180)) := by grind

--@ 11674 11665 | 纠正分支的合规期不短于含许可前的活动期及关闭期，期满另要连续三年和书面确认，清除并不当然排除 | 限30.661(3)(b)持续适用，合规监测起算，整数年。固定期外无其他延长，末期需已说服主管。启动60日门另计
theorem endPeriod (prior active closing elapsed streak : Nat) (written : Bool) :
    let base := elapsed ≥ prior+active+closing
    let endGate := base ∧ written ∧ 3 ≤ streak
    ((base ∧ ¬endGate) ↔ (base ∧ (¬written ∨ streak ≤ 2))) ∧
    (elapsed = active+closing ∧ prior > 0 → ¬endGate) := by grind

--@ 11676 11675 | 纠正启动六十日与许可变更申请期限并行，申请在90日内也不能挽救第61日起启动 | 限30.672特定不合检出分支，非主管其后另认定路径，两个起算事实恰同日并按整日差，其他审查和持续半年报另计
theorem actions (application start : Nat) (study : Bool) :
    let due := if study then 90 else 180
    let both := application ≤ due ∧ start ≤ 60
    (application ≤ 90 → (¬both ↔ 61 ≤ start)) ∧
    ((both ∧ application > 90) ↔
      (¬study ∧ 91 ≤ application ∧ application ≤ 180 ∧ start ≤ 60)) := by grind

--@ 11637 11644 11660 | 处置单元基准点图与内容记录不替代关闭后保护，土地处理还另须去向与监测记录 | 同场分设两类单元，已过处置单元关闭且在后管期，地块有实际移出，其他记录完备；只问所列资料
theorem closingRecords (map contents protectedMarks destination monitoring : Bool) :
    let log := map ∧ contents
    let land := destination ∧ monitoring
    let all := log ∧ protectedMarks ∧ land
    ((log ∧ ¬all) ↔
      (map ∧ contents ∧ (¬protectedMarks ∨ ¬destination ∨ ¬monitoring))) ∧
    (log ∧ land → (all ↔ protectedMarks)) := by grind

--@ 11690 11693 11698 | 30.694新设备的使用前要求仅在指定范围内适用，不能把该条例外直接等同于免除30.699(3)备用关闭计划 | 限新案，(6)例外不触发，不含一般许可豁免。按30.699(3)以客观未达标为条件的严格读法，不裁另一体系解释
theorem exemptionScope (noLiquid building floor collection conform : Bool) :
    let exempt := (noLiquid ∧ building ∧ floor) ∨ collection
    let violation := ¬exempt ∧ ¬conform
    let contingent := ¬conform
    ((contingent ∧ ¬violation) ↔
      (¬conform ∧ ((noLiquid ∧ building ∧ floor) ∨ collection))) ∧
    (violation → contingent) := by grind

--@ 11698 | 备用关闭费用更高时财力证明需随上调，低值情况下合并相加会重复计算 | 仅30.699(3)按较大估算数解释，单位同为整美元，未计其他独立义务
theorem closureCost (expected contingency : Nat) :
    let cost := if expected < contingency then contingency else expected
    (cost = max expected contingency) ∧
    (expected+contingency-cost = min expected contingency) ∧
    (cost > expected ↔ expected < contingency) := by split <;> omega

--@ 11691 11692 11695 | 既有无合格二次遏制的书面评估留档和新案独立专业认证不同，日常检查记录不被任一取代 | 1989年6月1日既有期限仅作历史模型，新案按相应申报时点。两个制度均在运营检查义务内，人员资质作为事实
theorem engineerRecords (newSystem certified independent archive inspections : Bool) :
    let assessment := if newSystem then certified ∧ independent else certified ∧ archive
    let documents := assessment ∧ inspections
    ((documents ∧ ¬archive) ↔ (newSystem ∧ certified ∧ independent ∧ inspections ∧ ¬archive)) ∧
    (documents ∧ ¬independent → ¬newSystem ∧ archive) := by grind

--@ 11694 11696 11695 | 发生环境释放后的七日书面报告与平常检查记录分立；缺后续数据不延首报，数据可用时另须交 | 已触发30.697(4)(d)，无其他特别替代，首报必需部分齐全。按第七日后数据已可得的时点核，消防和即时报告另计
theorem recordsAfter (delay : Nat) (daily followUp : Bool) :
    let reported := delay ≤ 7
    let complete := daily ∧ reported ∧ followUp
    ((reported ∧ ¬complete) ↔ (delay ≤ 7 ∧ (¬daily ∨ ¬followUp))) ∧
    (delay = 8 → ¬complete) := by grind

--@ 11681 11684 11694 | 容器与储罐均有内容和危险文字、规定标识及一般关闭义务，作业时例外不消除标记门 | 仅适用储存期间，排除依法通气等特殊要求，文字及危险信息按各自条款分别判定
theorem storageLabel (identity hazard legend closed working : Bool) :
    let labels := identity ∧ hazard ∧ legend
    let compliant := labels ∧ (closed ∨ working)
    ((compliant ∧ ¬closed) ↔ (identity ∧ hazard ∧ legend ∧ ¬closed ∧ working)) ∧
    (working ∧ ¬legend → ¬compliant) := by grind

--@ 11701 11707 | A或SA流域内地下新设或替换个案纵有无替代认定，也不能免除重大环境区域或相邻资源受损的独立禁止 | 固定有关许可需适用两款，州划定区域，与地表设施禁令分开，无其他例外
theorem locationRule (watershed noAlt inside adjacent harm : Bool) :
    let first := ¬watershed ∨ noAlt
    let overall := first ∧ ¬inside ∧ ¬(adjacent ∧ harm)
    ((watershed ∧ first ∧ ¬overall) ↔ (watershed ∧ noAlt ∧ (inside ∨ (adjacent ∧ harm)))) ∧
    (inside → ¬overall) := by grind


--@ 11702 11703 11704 | 两类井保护门不得混用，非公共井供替代水或买水权的例外不消除公共井保护或二百英尺边界要求 | 新建填埋，公共井无另划Zone 2，非公共井仅处于千英尺外二十年水流条件已触发的假设。距离整英尺不取2640临界
theorem wellExceptions (publicDistance propertyDistance : Nat)
    (replacement rights : Bool) :
    let privateGate := replacement ∨ rights
    let gate := privateGate ∧ 2640 ≤ publicDistance ∧ 200 ≤ propertyDistance
    ((privateGate ∧ ¬gate) ↔ ((replacement ∨ rights) ∧
      (publicDistance < 2640 ∨ propertyDistance < 200))) ∧
    (propertyDistance = 200 ∧ gate → 2640 ≤ publicDistance) := by grind

--@ 11700 11704 | 百年洪泛区官方资料推定仅在可信、专业、足以说服三条件齐备时可推翻，补证不替代申请人交区位资料 | 有可用官方资料、接受场外物的新建普通储存设施，不属第六七款类别，专业条件按有资格的外部专业人员计；未断言补证后可批准
theorem mapEvidence (credible expert persuasive locationData : Bool) :
    let rebuttal := credible ∧ expert ∧ persuasive
    let packet := rebuttal ∧ locationData
    ((expert ∧ locationData ∧ ¬packet) ↔
      (expert ∧ locationData ∧ (¬credible ∨ ¬persuasive))) ∧
    (rebuttal ∧ ¬locationData → ¬packet) := by grind

--@ 11634 11649 | 许可申请证明资料的可选渠道不同，1983年10月15日后安装的堆存衬层不能单凭历史或文献材料满足指定门 | 比较填埋和堆存两条的文档种类，各输入含条文所需主管认可和充分性，仅识别许可前置，不作操作指导
theorem fileRoutes (installed : Nat) (testing history literature : Bool) :
    let landfill := testing ∨ history ∨ literature
    let pile := 19831015 < installed → testing
    ((landfill ∧ ¬pile) ↔
      (installed > 19831015 ∧ ¬testing ∧ (history ∨ literature))) ∧
    (installed = 19831015 → pile) := by grind

--@ 11635 11636 11648 11658 | 三类运行设施均规定每周与风暴后检查；填埋和堆存另明示立即，填埋工程师报告的十五日时钟独立 | 固定本周发生风暴，另有同周工程师到访，不将普通检查与工程师检查混同。只测试四项明文要求，不推迟延必合法
theorem separateInspections (weekly after immediate log : Bool) (filed : Nat)
    (within : immediate → after) :
    let landTreatment := weekly ∧ after
    let pile := weekly ∧ immediate
    let landfill := pile ∧ log ∧ filed ≤ 15
    (landfill → landTreatment) ∧
    ((landTreatment ∧ ¬pile) ↔ (weekly ∧ after ∧ ¬immediate)) ∧
    ((pile ∧ ¬landfill) ↔ (weekly ∧ immediate ∧ (¬log ∨ 16 ≤ filed))) := by grind

--@ 11647 11648 | 堆存例行检查完成不等于异常后的最快告知、七日书面和独立确认已齐 | 触发异常为已识别现有或可能泄露状况，固定每周和风暴后即时检查两项；未把确认期限说成七日
theorem eventReports (week storm anomaly prompt independent : Bool) (delay : Nat) :
    let inspected := week ∧ storm
    let response := anomaly → prompt ∧ delay ≤ 7 ∧ independent
    ((inspected ∧ ¬response) ↔
      (week ∧ storm ∧ anomaly ∧ (¬prompt ∨ 8 ≤ delay ∨ ¬independent))) ∧
    (delay = 7 ∧ prompt ∧ independent → response) := by grind

--@ 11642 11643 | 可替代性审查的必要选项与计划获准成为许可条件分开，不能把递交等同认可 | 固定申请含指定计划且资料齐备。前项按30.631末句列举的两种可能，仅测试必要性，无其他禁止优先
theorem submission (alternative cannotEliminate submitted approved : Bool)
    (consistent : approved → submitted) :
    let entry := ¬alternative ∨ cannotEliminate
    let condition := submitted ∧ approved
    ((condition ∧ ¬entry) ↔ (approved ∧ alternative ∧ ¬cannotEliminate)) ∧
    (entry ∧ submitted ∧ ¬approved → ¬condition) := by grind

--@ 11653 11698 | 堆存关闭估算按预期与备用并计可去重，有别于储罐取大者。两者只在一项被完全包含时数值相同 | 仅各自已触发备用估算，统一按交叠都去重且两方案成本同口径；两类不跨设施抵扣
theorem contingencyCost (planned reserve shared : Nat)
    (overlap : shared ≤ planned ∧ shared ≤ reserve) :
    let added := planned+reserve-shared
    let larger := max planned reserve
    (larger ≤ added) ∧
    ((added = larger) ↔ (shared = planned ∨ shared = reserve)) ∧
    ((larger < added) ↔ (shared < planned ∧ shared < reserve)) := by omega

--@ 11656 11657 11662 | 土地处理申请证明以主管许可在先，论证数据九十日内交或获延后，不取消三类限制资料 | 限申请与示证顺序和数据提交，不将前置示证许可视为投入使用许可，延后参数含获批且遵守新日
theorem programFile (licensed beforeUse rate single capacity extension : Bool) (delay : Nat) :
    let demonstration := licensed ∧ beforeUse ∧ (delay ≤ 90 ∨ extension)
    let dossier := demonstration ∧ rate ∧ single ∧ capacity
    ((dossier ∧ 90 < delay) ↔
       (licensed ∧ beforeUse ∧ rate ∧ single ∧ capacity ∧ extension ∧ delay > 90)) ∧
    (demonstration ∧ ¬dossier → ¬rate ∨ ¬single ∨ ¬capacity) := by grind

--@ 11659 11663 11658 | 土地处理关闭期监测中仅特定子项到末次后九十日才可终止，食物链作物禁令延续 | 固定关闭期间，未取得另行豁免。只看停止资格及禁止，不涉及检测实务
theorem aftercare (days : Nat) (soil liquid crop : Bool) :
    let duties := soil ∧ (days < 90 → liquid) ∧ ¬crop
    ((duties ∧ ¬liquid) ↔ (soil ∧ ¬liquid ∧ 90 ≤ days ∧ ¬crop)) ∧
    (crop ∨ ¬soil → ¬duties) := by grind

--@ 11682 11683 11684 | 容器状况不良或开始漏损任一触发响应，另一合规处置路径与更换合规容器分开，一般可检查性仍须单验 | 固定仍处于容器储存规则适用期，替代方案由主管标准认定，未列处置方法
theorem storageResponse (poor leaking alternative good compatible accessible : Bool) :
    let trigger := poor ∨ leaking
    let response := trigger → alternative ∨ (good ∧ compatible)
    let check := response ∧ accessible
    ((trigger ∧ accessible ∧ ¬check) ↔ (trigger ∧ accessible ∧ ¬alternative ∧ (¬good ∨ ¬compatible))) ∧
    (check ∧ trigger ∧ ¬good → alternative) := by grind

end MA.Resources68.Resources
#print axioms MA.Resources68.Resources.sameRecord
#print axioms MA.Resources68.Resources.bondGap
#print axioms MA.Resources68.Resources.lastTier
#print axioms MA.Resources68.Resources.noticePacket
#print axioms MA.Resources68.Resources.revocationOrder
#print axioms MA.Resources68.Resources.dealerNotice
#print axioms MA.Resources68.Resources.localClosure
#print axioms MA.Resources68.Resources.permitArea
#print axioms MA.Resources68.Resources.delegatedList
#print axioms MA.Resources68.Resources.roleCaps
#print axioms MA.Resources68.Resources.inkEntry
#print axioms MA.Resources68.Resources.physicalCard
#print axioms MA.Resources68.Resources.tagException
#print axioms MA.Resources68.Resources.bulkRecords
#print axioms MA.Resources68.Resources.classApplication
#print axioms MA.Resources68.Resources.renewalScope
#print axioms MA.Resources68.Resources.planDuties
#print axioms MA.Resources68.Resources.publicPermit
#print axioms MA.Resources68.Resources.accessParking
#print axioms MA.Resources68.Resources.connective
#print axioms MA.Resources68.Resources.stateFloor
#print axioms MA.Resources68.Resources.overlapLimits
#print axioms MA.Resources68.Resources.unchangedBand
#print axioms MA.Resources68.Resources.dealerBounds
#print axioms MA.Resources68.Resources.liveRelease
#print axioms MA.Resources68.Resources.vesselCap
#print axioms MA.Resources68.Resources.pairFeasible
#print axioms MA.Resources68.Resources.pooledBlue
#print axioms MA.Resources68.Resources.charterScope
#print axioms MA.Resources68.Resources.onboard
#print axioms MA.Resources68.Resources.skinCheck
#print axioms MA.Resources68.Resources.weirException
#print axioms MA.Resources68.Resources.speciesPair
#print axioms MA.Resources68.Resources.baitPapers
#print axioms MA.Resources68.Resources.remaining
#print axioms MA.Resources68.Resources.squidActivation
#print axioms MA.Resources68.Resources.sixAnglers
#print axioms MA.Resources68.Resources.tolerance
#print axioms MA.Resources68.Resources.boxCounts
#print axioms MA.Resources68.Resources.annualLine
#print axioms MA.Resources68.Resources.runReceipt
#print axioms MA.Resources68.Resources.shadSource
#print axioms MA.Resources68.Resources.salmonEvidence
#print axioms MA.Resources68.Resources.smelt
#print axioms MA.Resources68.Resources.lateLanding
#print axioms MA.Resources68.Resources.sixDays
#print axioms MA.Resources68.Resources.holdingCar
#print axioms MA.Resources68.Resources.shrimpReach
#print axioms MA.Resources68.Resources.numberHeight
#print axioms MA.Resources68.Resources.intact
#print axioms MA.Resources68.Resources.gearReference
#print axioms MA.Resources68.Resources.notification
#print axioms MA.Resources68.Resources.seasonalHerring
#print axioms MA.Resources68.Resources.forecast
#print axioms MA.Resources68.Resources.regionalException
#print axioms MA.Resources68.Resources.transitCod
#print axioms MA.Resources68.Resources.reefProtection
#print axioms MA.Resources68.Resources.diverTender
#print axioms MA.Resources68.Resources.tailWeight
#print axioms MA.Resources68.Resources.importedBass
#print axioms MA.Resources68.Resources.canalDisjunction
#print axioms MA.Resources68.Resources.incidentalScallop
#print axioms MA.Resources68.Resources.trapCrew
#print axioms MA.Resources68.Resources.potBycatch
#print axioms MA.Resources68.Resources.denominator
#print axioms MA.Resources68.Resources.fromShore
#print axioms MA.Resources68.Resources.twoReports
#print axioms MA.Resources68.Resources.dredgeReport
#print axioms MA.Resources68.Resources.crabSeason
#print axioms MA.Resources68.Resources.additionalBar
#print axioms MA.Resources68.Resources.transferYears
#print axioms MA.Resources68.Resources.closedCalendar
#print axioms MA.Resources68.Resources.waiverPaths
#print axioms MA.Resources68.Resources.lastTag
#print axioms MA.Resources68.Resources.crossFillets
#print axioms MA.Resources68.Resources.zoneHeading
#print axioms MA.Resources68.Resources.aquiferStage
#print axioms MA.Resources68.Resources.residential
#print axioms MA.Resources68.Resources.sitingPreference
#print axioms MA.Resources68.Resources.qualifyingTransport
#print axioms MA.Resources68.Resources.stateScope
#print axioms MA.Resources68.Resources.shiftStandards
#print axioms MA.Resources68.Resources.cutoffVersion
#print axioms MA.Resources68.Resources.permitReading
#print axioms MA.Resources68.Resources.twoExclusions
#print axioms MA.Resources68.Resources.existingUses
#print axioms MA.Resources68.Resources.scheduleWindow
#print axioms MA.Resources68.Resources.amnesty
#print axioms MA.Resources68.Resources.iupEligibility
#print axioms MA.Resources68.Resources.iupPair
#print axioms MA.Resources68.Resources.annualEarlier
#print axioms MA.Resources68.Resources.projectRecovery
#print axioms MA.Resources68.Resources.interestClocks
#print axioms MA.Resources68.Resources.grantConflict
#print axioms MA.Resources68.Resources.netBenefits
#print axioms MA.Resources68.Resources.background
#print axioms MA.Resources68.Resources.dataJustification
#print axioms MA.Resources68.Resources.receptors
#print axioms MA.Resources68.Resources.pathMatrix
#print axioms MA.Resources68.Resources.categoryMatrix
#print axioms MA.Resources68.Resources.combinedMethod
#print axioms MA.Resources68.Resources.missingStandard
#print axioms MA.Resources68.Resources.adjustment
#print axioms MA.Resources68.Resources.fractions
#print axioms MA.Resources68.Resources.safetySeparate
#print axioms MA.Resources68.Resources.immediate
#print axioms MA.Resources68.Resources.horizon
#print axioms MA.Resources68.Resources.waterAndAdvisory
#print axioms MA.Resources68.Resources.fourFiles
#print axioms MA.Resources68.Resources.ceilingAverage
#print axioms MA.Resources68.Resources.currentFuture
#print axioms MA.Resources68.Resources.assurance
#print axioms MA.Resources68.Resources.unitBoundary
#print axioms MA.Resources68.Resources.parallelPrograms
#print axioms MA.Resources68.Resources.recordDiscretion
#print axioms MA.Resources68.Resources.twoNotices
#print axioms MA.Resources68.Resources.endPeriod
#print axioms MA.Resources68.Resources.actions
#print axioms MA.Resources68.Resources.closingRecords
#print axioms MA.Resources68.Resources.exemptionScope
#print axioms MA.Resources68.Resources.closureCost
#print axioms MA.Resources68.Resources.engineerRecords
#print axioms MA.Resources68.Resources.recordsAfter
#print axioms MA.Resources68.Resources.storageLabel
#print axioms MA.Resources68.Resources.locationRule
#print axioms MA.Resources68.Resources.wellExceptions
#print axioms MA.Resources68.Resources.mapEvidence
#print axioms MA.Resources68.Resources.fileRoutes
#print axioms MA.Resources68.Resources.separateInspections
#print axioms MA.Resources68.Resources.eventReports
#print axioms MA.Resources68.Resources.submission
#print axioms MA.Resources68.Resources.contingencyCost
#print axioms MA.Resources68.Resources.programFile
#print axioms MA.Resources68.Resources.aftercare
#print axioms MA.Resources68.Resources.storageResponse
