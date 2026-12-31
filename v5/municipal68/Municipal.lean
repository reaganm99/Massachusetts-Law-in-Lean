import Std
namespace MA.Municipal68.Municipal
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23G/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23K/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23K/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12HH
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section12V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BBBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15BBBBBB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15GGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15GGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15GGGGGG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15LLLLL
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15OOOOOO
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15QQQQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15SSSSS
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15VV
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section15WWW
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section27C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter136/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter136/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter136/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter142/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175G/Section7
-- https://www.mass.gov/regulations/225-CMR-1000-energy-management-services-ems-contracts-rfp-process
-- https://www.mass.gov/regulations/225-CMR-1300-doer-co2-budget-trading-program-auction-regulation
-- https://www.mass.gov/regulations/225-CMR-1400-renewable-energy-portfolio-standard-class-i
-- https://www.mass.gov/regulations/225-CMR-1500-renewable-energy-portfolio-standard-class-ii
-- https://www.mass.gov/regulations/225-CMR-1600-alternative-energy-portfolio-standard-aps
-- https://www.mass.gov/regulations/225-CMR-1900-energy-management-services-ems-contracts-requests-for-qualification-process
-- https://www.mass.gov/regulations/225-CMR-2000-solar-massachusetts-renewable-target-smart-program
-- https://www.mass.gov/regulations/225-CMR-2100-clean-peak-energy-portfolio-standard-cps
-- https://www.mass.gov/regulations/225-CMR-2400-municipal-fossil-fuel-free-building-construction-and-renovation-demonstration-project
-- https://www.mass.gov/regulations/225-CMR-2500-participation-in-the-green-communities-program-for-municipalities-served-by-municipal-light-plants
-- https://www.mass.gov/regulations/225-CMR-2600-massachusetts-offers-rebates-for-electric-vehicles-mor-ev-program
-- https://www.mass.gov/regulations/225-CMR-2700-building-energy-reporting
-- https://www.mass.gov/regulations/225-CMR-2800-solar-massachusetts-renewable-target-smart-program-30
-- https://www.mass.gov/regulations/225-CMR-2900-small-clean-energy-infrastructure-facility-siting-and-permitting
-- https://www.mass.gov/regulations/225-CMR-400-residential-conservation-service-program
-- https://www.mass.gov/regulations/225-CMR-900-appliance-energy-efficiency-standards-testing-and-certification-program
-- https://www.mass.gov/regulations/248-CMR-1000-uniform-state-plumbing-code
-- https://www.mass.gov/regulations/248-CMR-1100-education-and-experience-standards-and-requirements-for-licensure
-- https://www.mass.gov/regulations/248-CMR-400-massachusetts-fuel-gas-code
-- https://www.mass.gov/regulations/248-CMR-500-amendments-to-nfpa-54
-- https://www.mass.gov/regulations/248-CMR-800-amendments-to-nfpa-58
-- https://www.mass.gov/regulations/304-CMR-700-management-plans-and-massachusetts-wildlands
-- https://www.mass.gov/regulations/400-CMR-200-expedited-permitting
-- https://www.mass.gov/regulations/400-CMR-300-expedited-state-permitting
-- https://www.mass.gov/regulations/430-CMR-1300-deferral-of-contributions
-- https://www.mass.gov/regulations/430-CMR-500-employer-requirement-series
-- https://www.mass.gov/regulations/453-CMR-300-employment-of-aliens


def byBuilding (a b : Nat) : Prop := a ≤ 150 ∧ b ≤ 150
def byParty (a b : Nat) : Prop := a + b ≤ 150

--@ 20742 9259 9266 | 同一配电公司两栋同日缺报，按栋与按义务人总额两种150美元上限阅读，单栋可选额投影完全相同 | 假定各栋单独构成应报违规且机关已通知、未在收件30日内交计划、无延期或例外；整数美元，零含不罚，总额读法待解释
theorem oneBuildingProjection (v : Nat) :
    ((∃ w, byParty v w) ↔ (∃ w, byBuilding v w)) ∧
    ((∃ w, byParty w v) ↔ (∃ w, byBuilding w v)) := by
  unfold byParty byBuilding
  constructor <;> constructor <;> rintro ⟨w,h⟩ <;> exact ⟨0,by omega⟩

--@ 20742 9266 | 两栋联合罚款的增量恰是各不超150而合计超过150的三角区；分别收76和75美元即分离 | 27.11(1)(c)每栋每日与法条20(h)的假设每日总额上限对照；同一公司同日，非实罚或规则无效判断
theorem jointPenalty (a b : Nat) :
    (byParty a b → byBuilding a b) ∧
    ((byBuilding a b ∧ ¬byParty a b) ↔ (a ≤ 150 ∧ b ≤ 150 ∧ 151 ≤ a+b)) ∧
    (byBuilding 76 75 ∧ ¬byParty 76 75) := by unfold byBuilding byParty; omega

--@ 20742 9259 9266 | 面积恰为5%时既未进法定小租户免罚免转嫁区，也未进规章大租户未答处罚通道 | 一栋正面积大型楼、单租户单单元，已有效书面索取且无回复，两个三十日程序期已满；未列通道不等于允许转嫁
theorem tenantBoundary (part total : Nat) (large : 20000 ≤ total) :
    let protectedUnit := 20*part < total
    let directRoute := total < 20*part
    ((¬protectedUnit ∧ ¬directRoute) ↔ 20*part = total) ∧
    ((¬protectedUnit ∧ ¬directRoute) → 1000 ≤ part) ∧
    ¬(protectedUnit ∧ directRoute) := by omega

--@ 9258 9259 9260 20742 | 未收列入通知不解除业主义务，天灾空置需严格超过半年，恰过一半即改变适用 | 已列且仍为业主，2026合规年所报2025年365日，单一非公用事业直供用量，无其他豁免及另行获准调整
theorem vacantBuilding (vacantDays : Nat) (received : Bool) :
    let exemption := 2 * vacantDays > 365
    let report := ¬exemption
    ((¬received ∧ report) ↔ (¬received ∧ vacantDays ≤ 182)) ∧
    (vacantDays ≥ 183 → ¬report) := by grind

--@ 20742 9259 9262 | 2025年一次性同日申报后，配电公司在5月30日至6月30日之间的缺口，不能靠满足法定最晚日推定符合规章 | 普通配电公司，5月1日为1按历日、5月30日为30、6月30日为61，比较规章明定日；无顺延豁免，申请不等于准延
theorem utilityDates (year day : Nat) (post : 2025 ≤ year) (granted : Bool) :
    let original := if year = 2025 then 61 else 30
    (day ≤ 61 ∧ original < day ∧ ¬granted) ↔
      (2026 ≤ year ∧ 31 ≤ day ∧ day ≤ 61 ∧ ¬granted) := by
  dsimp; split <;> grind

--@ 20742 9259 9266 | 直接计费承租人迟答到6月26日才不影响业主主张该特别免报免罚事由，书面请求及证据仍不可少 | 采用更正后(d)转引(c)，日期按月日序，确为直接订购交付收费、有效请求后才回应；仅租户用量，非免报其他数据
theorem lateReply (sent reply : Nat) (proof : Bool) :
    let protectedOwner := sent ≤ 430 ∧ 625 < reply ∧ proof
    (protectedOwner ∧ reply ≤ 630) ↔
      (sent ≤ 430 ∧ proof ∧ 626 ≤ reply ∧ reply ≤ 630) := by grind

--@ 9259 9266 | 书面通知迟到会使市营单位的计划期与善意推进期先后颠倒，二者在迟到60日时同日届满 | 假定不属2026年市营照明厂豁免，仍缺数据，按收件后30日交计划、发出后90日有善意进展，无展期；不推自动罚款
theorem utilityClocks (lag : Nat) :
    (lag+30 > 90 ↔ lag > 60) ∧
    (lag+30 = 90 ↔ lag = 60) ∧ (lag+30 < 90 ↔ lag < 60) := by omega

--@ 9261 9262 9263 9259 | 地方申报数据复用须向州提交，自证义务不因仅指定代报人而移走；责任主体变更另需任命获准 | 已有波士顿或剑桥有效申报，申请4月30日前双签，业主和代报人角色不同；仅论本通道原业主责任
theorem filingAgent (sent certified reportingOnly ownerChange : Bool)
    (roles : reportingOnly → ¬ownerChange) :
    let adequate := sent ∧ certified
    let retained := ¬ownerChange
    ((reportingOnly ∧ retained ∧ ¬adequate) ↔
      (reportingOnly ∧ (¬sent ∨ ¬certified))) := by grind

--@ 20742 9264 9265 | 年度楼宇信息、地图和综合报告同限10月底公开，汇总许可不能挽救可识别资料泄露 | 无其他例外，数据库含法定搜索排序，三项完成日期按月日序，假设所涉资料确属受保护个人信息
theorem publicAggregate (data report mapDate : Nat) (aggregate identified : Bool) :
    let timely := max data (max report mapDate) ≤ 1031
    let publicationOK := timely ∧ ¬identified
    (aggregate ∧ timely ∧ ¬publicationOK) ↔
      (aggregate ∧ data ≤ 1031 ∧ report ≤ 1031 ∧ mapDate ≤ 1031 ∧ identified) := by grind

--@ 9259 9267 9268 | 按所报年后五个历年审查，若从下一申报年后起算会多算一个尾年，别项失效不移走独立时限 | 固定资料准确性审计，不推另项现场检查或调取权届满；仅假设可分且不相干条款无效，申报年起逐年计
theorem auditCalendar (reported test : Nat) (later : reported + 1 < test) :
    let actual := reported < test ∧ test ≤ reported + 5
    let shifted := reported+1 < test ∧ test ≤ reported + 6
    (shifted ∧ ¬actual) ↔ test = reported+6 := by omega


--@ 9290 9291 20743 | 选择地方合并程序且非40B综合许可，过渡季地方可收而非必须收，自10月起应收 | 仅适格小型清洁能源项目，按2026年月日编码，个别审批与州级独立入口不在内，不表示必须批准
theorem transition (code : Nat) (chosen comprehensive : Bool) :
    let route := chosen ∧ ¬comprehensive
    let available := route ∧ 701 ≤ code
    let mustAccept := route ∧ 1001 ≤ code
    ((available ∧ ¬mustAccept) ↔ (chosen ∧ ¬comprehensive ∧ 701 ≤ code ∧ code < 1001)) ∧
    (mustAccept → available) := by grind

--@ 9292 9293 9294 9295 | 独立光伏不超过25千瓦或占地不超过一英亩可免前置与选址报告，不能免健康安全标准或项目摘要 | 交流额定值，面积按百分之一英亩，法定合并路径，无税抵免或其他例外，比较四项申报门
theorem smallSolar (ac hundredths : Nat) (standards summary checklist score : Bool) :
    let exempt := ac ≤ 25 ∨ hundredths ≤ 100
    let gates := standards ∧ summary ∧ (¬exempt → checklist ∧ score)
    (gates ∧ ¬score) ↔
      (standards ∧ summary ∧ ¬score ∧ (ac ≤ 25 ∨ hundredths ≤ 100)) := by grind

--@ 9293 9294 | 对未享路权豁免的输配电项目，从20升至21千伏会改变前置时点筛查，恰在未完成先交或完成后超过六十日时导致自动驳回 | 假设无其他豁免，单独按29.08自动无损驳回门比较，交流整千伏，天数同轴
theorem rightOfWayTiming (kv completed submitted : Nat) :
    let rejectAt := fun rating => 20 < rating ∧
      (submitted < completed ∨ completed + 60 < submitted)
    ((rejectAt (kv+1) ∧ ¬rejectAt kv) ↔
      (kv = 20 ∧ ¬(completed ≤ submitted ∧ submitted ≤ completed+60))) := by
  dsimp; omega

--@ 9294 9297 | 社区前置告知十日与两个媒体、两处张贴不可互替，免费咨询也不代签清单 | 非豁免单一市镇，会议与其他内容、场地等均满足，已请求咨询，欠一项时非约束意见不能补齐
theorem twoOutlets (days outlets posts : Nat) (advice signed : Bool) :
    let required := days ≥ 10 ∧ outlets ≥ 2 ∧ posts ≥ 2
    let ready := required ∧ signed
    ((advice ∧ ¬ready ∧ 4 ≤ outlets+posts ∧ days ≥ 10 ∧ signed) ↔
      (advice ∧ signed ∧ days ≥ 10 ∧ 4 ≤ outlets+posts ∧ min outlets posts < 2)) := by grind

--@ 9295 9296 20743 | 无法提交历来反歧视遵守材料时，规章要求说明缘由，不能把当前与持续合规证明视作历史材料 | 仅29.09(2)(l)6、7两项，假设可提供当前材料；说明不代表实际合规或法条(k)(n)不再适用，未实缴全费仍缺积极认定条件
theorem laborHistory (available past explanation ongoing fees : Bool) :
    let disclosure := (if available then past else explanation) ∧ ongoing
    let active := fees ∧ disclosure
    ((active ∧ ¬past) ↔ (fees ∧ ¬available ∧ ¬past ∧ explanation ∧ ongoing)) ∧
    (¬fees → ¬active) := by cases available <;> simp <;> grind

--@ 9295 9296 20743 | 缴费和材料是积极认定条件，三十日届满未定是否完整可使未通过该筛者进入推定完整 | 只检收件后首次完整审查，无前置自动驳回，无补正或重大变更，不把推定完整当批准
theorem silentCompleteness (paid documents determination : Bool) (elapsed : Nat) :
    let regular := paid ∧ documents
    let deemed := 30 ≤ elapsed ∧ ¬determination
    ((deemed ∧ ¬regular) ↔
      (elapsed > 29 ∧ ¬determination ∧ (¬paid ∨ ¬documents))) := by grind

--@ 9288 9296 9298 20743 | 单项拒绝使合并决定应拒，单项本身不阻断十二个月后推定批准触发；必须区分决定义务与实际发出 | 合并完整已收，不属40B，无重启或州接管，按届满时观察。假定无合并决定则看通用条件，单项不能独立复审
theorem missedConsolidation (firstDenies secondDenies finalIssued : Bool) :
    let dutyDeny := firstDenies ∨ secondDenies
    let commonConditions := ¬finalIssued
    let mistaken := ¬(finalIssued ∨ firstDenies ∨ secondDenies)
    ((commonConditions ∧ ¬mistaken) ↔ (dutyDeny ∧ ¬finalIssued)) ∧
    (finalIssued → ¬commonConditions) := by grind

--@ 9296 9298 9300 | 推定批准的通用条件随出售承继，单项修改请求本身不改变约束；社区协议也随之承继 | 单项申请只针对一项通用条件，批准即替换该项，不变更社区协议，出售后无其他处分；不考虑其他解除
theorem obligationsTravel (constructive agreement petition granted : Bool) :
    let originalPermit := constructive ∧ ¬(petition ∧ granted)
    let benefit := agreement = true
    ((constructive ∧ benefit ∧ ¬originalPermit) ↔
      (constructive ∧ agreement ∧ petition ∧ granted)) ∧
    ((constructive ∧ petition ∧ ¬granted) → originalPermit ∧ (benefit ↔ agreement)) := by grind

--@ 9297 9299 20743 | 取得部门正面咨询仍不能以地方示范条例改写法定单项不可独立复审门 | 适格合并案非40B，其他法条与规章冲突单独输入，不推咨询有约束力
theorem modelBylaw (positive allowsIndividual conflict : Bool) :
    let permitted := ¬conflict ∧ ¬allowsIndividual
    (positive ∧ ¬permitted) ↔ (positive ∧ (conflict ∨ allowsIndividual)) := by grind

--@ 9296 9301 20743 | 全州近二十四月样本增加一件推定批准，恰在原样本一半时首次触发六个月内联合报告 | 季末滚动统计，两个样本无退出，分母正数，只取相同口径合并申请。无须把恰半误作已触发
theorem quarterlyTrigger (processed constructive : Nat) (nonzero : 0 < processed) :
    let report := fun total granted => total < 2*granted
    ((¬report processed constructive ∧ report (processed+1) (constructive+1)) ↔
      processed = 2*constructive) ∧
    (processed = 2*constructive → 0 < constructive) := by dsimp; omega

--@ 9290 9296 20743 | 资源不足时地方转交第六十日后才需申请人同意，与终局决定后三十日请求入口可分离 | 假定选择合并且非40B，书面、资格齐备。比较两个可替代轨道的各自起点而非同案并行，退款可另待可行时
theorem requestTracks (fromReceipt fromFinal : Nat) (consent individual : Bool) :
    let localRequest := fromReceipt ≤ 60 ∨ consent
    let proponent := ¬individual ∧ fromFinal ≤ 30
    (proponent ∧ ¬localRequest) ↔
      (¬individual ∧ fromFinal ≤ 30 ∧ fromReceipt ≥ 61 ∧ ¬consent) := by grind


--@ 9141 9143 9144 | 跨州拍卖的资格认定、日历固定与公告至少提前45日，三日分别充分当且仅当最晚事件仍赶得上 | 联合机制与合规已认定，另须不低于州办收益；比较同轴日历日，确定即发布认定，非电邮送达
theorem auctionCalendar (multi solo determination calendar notice event : Nat) :
    let applicable := solo ≤ multi
    let timely := determination+45 ≤ event ∧ calendar+45 ≤ event ∧ notice+45 ≤ event
    (applicable ∧ timely) ↔
      (solo ≤ multi ∧ max determination (max calendar notice) + 45 ≤ event) := by omega

--@ 9142 9143 | 必要调整可改变按季频次而不得全年零场，单一场次也不能提前五年或超过当年总量一半 | 已转入且已通知，调整前提含咨询与必要认定，唯一拟售为一个未来分配年，正数整份，只核三项
theorem singleAuctionYear (advance offered allocation : Nat) (adjusted : Bool) (future : advance > 0) :
    let schedule := if adjusted then 1 else 4
    let lawful := schedule ≤ 1 ∧ advance ≤ 4 ∧ 2*offered ≤ allocation
    lawful ↔ (adjusted ∧ 1 ≤ advance ∧ advance < 5 ∧ offered ≤ allocation / 2) := by
  cases adjusted <;> simp <;> omega

--@ 9144 9145 9146 9147 | 本州企业满足类别资格，仍可因重大变更、未承诺监测数据、逾公告或担保不足不具该次竞价条件 | 本州受管单位所有者，既往已认定，后续场未重办，按公告意向截止，其余满足；不推必然中标
theorem subsequentBid (localUnit otherSelected changed monitoring : Bool)
    (intent deadline bid surety : Nat) (home : localUnit) :
    let category := localUnit ∨ otherSelected
    let candidate := category ∧ ¬changed ∧ monitoring ∧ intent ≤ deadline ∧ bid ≤ surety
    ¬candidate ↔ (changed ∨ ¬monitoring ∨ deadline < intent ∨ surety < bid) := by grind

--@ 9147 9148 9150 | 同价超额两人比例选项下等份分尽偶数余量，结果批准且足额支付才进入转账通知，公开结果非前提 | 两人请求相同且超出余量，已选比例而非随机，均未触限，金额整数。公告作为独立输入
theorem tiedAward (a b half : Nat) (approved paid published : Bool)
    (splitEven : a = b) (allSold : a+b = 2*half) :
    let notify := approved ∧ paid
    ((notify ∧ ¬published) ↔ (approved ∧ paid ∧ ¬published ∧ a = half ∧ b = half)) := by grind

--@ 9146 9149 | 书面请求退担保后未补新担保会失去后场竞价条件；获少量且不愿少购也可进退款路径 | 无当前或待决请求权及没收事由，限拍卖后并已实际退款，另行提交新担保只复原此门
theorem returnedSecurity (unsuccessful fewer unwilling written replacement : Bool) :
    let refund := written ∧ (unsuccessful ∨ (fewer ∧ unwilling))
    let backed := ¬refund ∨ replacement
    ((refund ∧ ¬backed ∧ ¬unsuccessful) ↔
      (written ∧ fewer ∧ unwilling ∧ ¬unsuccessful ∧ ¬replacement)) := by grind

--@ 9231 9232 9235 | 优先社区有效退出开启替补审查，但替补两家分别可容纳不保证能一同加入十地总额 | 历史示范项目，2024年3月1日起，只有及时签署且已收的退出，不假设直接入选，其他优先方均参加
theorem withdrawalSeats (remaining : Nat) (withdrawn : Bool) :
    let one := withdrawn ∧ remaining+1 ≤ 10
    let both := withdrawn ∧ remaining+2 ≤ 10
    (one ∧ ¬both) ↔ (withdrawn ∧ remaining = 9) := by grind

def housingGate (affordable harbor asRight noAge family confirmed : Bool) : Prop :=
  affordable ∨ harbor ∨ (asRight ∧ noAge ∧ family ∧ confirmed)

--@ 9233 9234 9235 | 替补社区按2月11日住房到期规则可先附计划申请；若把第24.06的援引读成提前达标则差集恰是仅附计划而未达三门者 | 2023年11月10日前，其他条件齐；比较两种理解，前者保留后续举证与更新义务，非最终许可
theorem housingAtFiling (affordable harbor zoning noAge family confirmed plan : Bool) :
    let ready := housingGate affordable harbor zoning noAge family confirmed
    let deferred := ready ∨ plan
    (deferred ∧ ¬ready) ↔ (plan ∧ ¬affordable ∧ ¬harbor ∧
      (¬zoning ∨ ¬noAge ∨ ¬family ∨ ¬confirmed)) := by
  simp [housingGate]; grind

--@ 9231 9233 9237 | 非范本条例即使说明差异与理由，漏掉获准医疗设施豁免仍不合条件 | 历史项目，所涉设施仅限卫生部门许可或核准，另有实验室豁免且无其他冲突，非必须照抄范本
theorem medicalCarveout (diff rationale licensed approved exempt : Bool) :
    let explained := diff ∧ rationale
    let valid := explained ∧ ((licensed ∨ approved) → exempt)
    (explained ∧ ¬valid) ↔ (diff ∧ rationale ∧ (licensed ∨ approved) ∧ ¬exempt) := by grind

--@ 9231 9236 | 可比市镇也要交六月资料，服务该地的公用事业九月报不因部门两年一报的空年而消失 | 固定项目持续，指定与服务为参数，排除其他参与市镇触发，2025年以后，按225 CMR 24.07原始周期，不推后续法律未变
theorem comparableCycle (n : Nat) (selected served : Bool) :
    let town := selected = true
    let utility := town ∧ served ∧ 2024 ≤ 2025+n
    let agency := n % 2 = 0
    ((town ∧ ¬agency) ↔ (selected ∧ (2025+n) % 2 = 0)) ∧
    ((town ∧ ¬agency ∧ ¬utility) ↔ (selected ∧ (2025+n) % 2 = 0 ∧ ¬served)) := by
  cases selected <;> cases served <;> simp <;> omega

--@ 9240 9242 9243 | 至少一处市营供电时，跨市镇服务区相较单市区增加本地自行采费的通道，其他两种证明可使该变化冗余 | 只论绿色社区项目入口，三种证明各含适用协议或证明信及房产资料，不推已授予称号
theorem utilityTerritory (served : Nat) (plant localFee investor proof : Bool) :
    let single := 1 ≤ served ∧ (plant ∨ (investor ∧ proof))
    let multiple := 1 ≤ served ∧ (plant ∨ localFee ∨ (investor ∧ proof))
    (multiple ∧ ¬single) ↔
      (served > 0 ∧ ¬plant ∧ localFee ∧ (¬investor ∨ ¬proof)) := by grind



--@ 20740 9245 9249 9251 | 初始轻车3500加旧车1000恰达规章4500与法定下限；同获低收入1500时总限是否包含加给决定可否同时满足 | 固定个人、按规章旧车年龄检验登记及日期均过、年度预算有余额且交易价足够。比较两种上限作用域，非实际给付认定
theorem stackedAmounts (base : Nat) (within : 3500 ≤ base ∧ base ≤ 5000) :
    let trade := base + 1000
    let plus := 1500
    let narrow := 4500 ≤ trade ∧ trade ≤ 4500
    let broad := 4500 ≤ trade ∧ trade + plus ≤ 4500
    (narrow ↔ base = 3500) ∧ ¬broad ∧ (narrow → trade + plus = 6000) := by omega

--@ 9245 9249 9250 | 6000至8500磅皮卡在规章定义被排出轻车而落入专门皮卡路径，价差区为55001至80000 | 仅比较2023年规章自身两个新车标准，between按含端点，价为不含注册费等规定MSRP，法定轻卡分类另查
theorem pickupPartition (weight price : Nat) (pickup : Bool) (range : 6000 ≤ weight ∧ weight ≤ 8500) :
    let light := weight ≤ 8500 ∧ ¬(pickup ∧ weight ≥ 6000) ∧ price ≤ 55000
    let special := pickup ∧ 6000 ≤ weight ∧ weight ≤ 10000 ∧ price ≤ 80000
    ¬(light ∧ special) ∧
    ((special ∧ ¬(price ≤ 55000)) ↔ (pickup ∧ 55001 ≤ price ∧ price ≤ 80000)) := by grind

--@ 20740 9245 9249 9251 | 二手轻车可单走购买时的联邦收入阈值，不能仅据此取得低收入加给 | 固定有该联邦标准的历史交易，申请人居民、无24个月内前购、合格自用非皮卡，合格项目输入含证明；不假定联邦现仍有税惠
theorem usedAndPlus (program federal : Bool) (pounds price : Nat) :
    let used := (program ∨ federal) ∧ pounds ≤ 8500 ∧ price ≤ 40000
    let plus := used ∧ program
    (used ∧ ¬plus) ↔
      (federal ∧ ¬program ∧ pounds ≤ 8500 ∧ price ≤ 40000) := by grind

--@ 9248 9250 9251 | 10001磅以上合格中重车若无环境正义区登记，恰半运行可进加给，却仍须满足四年所有期承诺 | 固定已申标准新车且价格未超200万，运行比例按整百分数，非外州或其他豁免，仅看两项
theorem environmentalAdder (registered : Bool) (level months : Nat) :
    let plus := registered ∨ 50 ≤ level
    let shorter := 36 ≤ months
    (plus ∧ ¬registered ∧ shorter ∧ ¬(48 ≤ months)) ↔
      (¬registered ∧ level ≥ 50 ∧ 36 ≤ months ∧ months < 48) := by grind

--@ 9247 9248 9253 9254 | 持有不足可书面举证请求豁免，未获准且实质违规可被追回但不得超实领 | 仅参与项目的申请人，轻车无其他违规，依法作出实质违规认定，单一不可预见事件，未推必须全退
theorem earlyDisposition (months received returned : Nat) (requested granted : Bool)
    (proper : granted → requested) (cap : returned ≤ received) :
    let ground := months < 36 ∧ ¬granted
    (requested ∧ ground → returned ≤ received ∧ ¬granted) ∧
    (months < 36 ∧ ¬ground → requested) := by grind

--@ 9252 9253 9249 | 错过一般九十日申请窗后，及时找受托机构申诉仍须在购后六个月内才有个别准许余地；超价不得因此补正 | 普通新轻车，第三方负责本案申诉，适用于过渡期后，已载事实且非单纯经销商误导，分别输入申诉与审定日期
theorem appealDeadline (contact denial decision cutoff price : Nat) (chronology : denial ≤ contact ∧ contact ≤ decision) :
    let review := contact ≤ denial+90
    let potential := review ∧ decision ≤ cutoff ∧ price ≤ 55000
    ((review ∧ ¬potential) ↔
      (contact ≤ denial+90 ∧ (cutoff < decision ∨ 55000 < price))) ∧
    (cutoff < denial → ¬potential) := by omega


--@ 9154 9156 9167 9169 9180 9182 | 市营供电的三类零售义务随竞争选择豁免而退，但发电单位的身份入口不会一同消失 | 限一个供应主体在所涉范围全享或全不享47A，两类RPS及APS合格设备所有或运营身份分别输入；不推机组合格
theorem sellerAndOwner (choiceExempt first second alternative : Bool) :
    let coveredI := ¬choiceExempt ∨ first
    let coveredII := ¬choiceExempt ∨ second
    let coveredAPS := ¬choiceExempt ∨ alternative
    ((coveredI ∧ coveredII ∧ ¬coveredAPS) ↔
      (choiceExempt ∧ first ∧ second ∧ ¬alternative)) ∧
    (¬choiceExempt → coveredI ∧ coveredII ∧ coveredAPS) := by grind

--@ 9154 9216 9218 9221 | 市营供电离开第一类竞争选择豁免后仍有清洁峰值的独立零售豁免 | 同一州内终端销售、合同2020年后、无资源运营或其他身份，非市营普通商不享这两种豁免
theorem independentSeller (municipal choiceExempt : Bool) (execution : Nat) (recent : execution ≥ 2020) :
    let rps := ¬(municipal ∧ choiceExempt)
    let peak := ¬municipal ∧ 2020 ≤ execution
    ((rps ∧ ¬peak) ↔ (municipal ∧ ¬choiceExempt)) ∧ (peak → rps) := by grind

--@ 9158 9184 | 两套非特殊资格文件同日签发，商业运行落在第25至48月时恰好过通常APS时限却错过第一类时限 | 2009年6月12日以后签发，不属太阳能特例，各无展期，按对应月周年日计算，独立单位对照
theorem operationWindow (commercial : Nat) :
    ((commercial ≤ 48 ∧ ¬commercial ≤ 24) ↔ (25 ≤ commercial ∧ commercial < 49)) ∧
    (commercial < 25 → commercial ≤ 24 ∧ commercial ≤ 48) := by omega

--@ 9171 9220 | 第二类机组与清洁峰值资源分别变更联系资料，次月五日同一截止，不能一律按变更日起五日 | 同一月份两次变更，各由所有人履责，月底后统一通知，按历日计
theorem contactChanges (first second lag length : Nat)
    (dates : first < second ∧ second ≤ length) :
    let correct := lag ≤ 5
    let firstDirect := length+lag ≤ first+5
    let secondDirect := length+lag ≤ second+5
    ((correct ∧ ¬firstDirect ∧ secondDirect) ↔
      (first+5 < length+lag ∧ length+lag ≤ second+5)) ∧
    (lag = 5 → correct ∧ ¬firstDirect) := by omega

--@ 9172 9185 9221 9174 9187 9223 | 定期合同签于2009至2019年且未续展，第二类与替代最低比例入口已开，峰值比例未开且应列为早期合同 | 只比较合同日期，普通零售商；年度备案中列旧约不等于续约后仍豁免
theorem contractWindows (signed extended : Nat) (chron : signed ≤ extended) :
    let ii := 2009 ≤ signed ∨ 2009 ≤ extended
    let aps := 2009 ≤ max signed extended
    let peak := 2020 ≤ signed ∨ 2020 ≤ extended
    let oldPair := signed < 2009
    let peakListed := signed < 2020
    ((ii ∧ aps ∧ ¬peak ∧ ¬oldPair ∧ peakListed) ↔
       (2009 ≤ signed ∧ extended ≤ 2019)) ∧
    (oldPair ∧ 2020 ≤ extended → ii ∧ aps ∧ peak ∧ peakListed) := by omega

--@ 9159 9185 9221 | 同一产品三种最低比例在2025到2026的变化方向不同，仅峰值下降可使原先未全过者全过 | 只比较表列基点、APS逐年加25基点，普通新约，固定销售和各自认可属性，无另行调整、结转替代或双计，其余子项满足
theorem directionChange (renewable alt peak : Nat) :
    let in25 := 2700 ≤ renewable ∧ 625 ≤ alt ∧ 550 ≤ peak
    let in26 := 3000 ≤ renewable ∧ 650 ≤ alt ∧ 400 ≤ peak
    (in26 ∧ ¬in25) ↔ (renewable ≥ 3000 ∧ alt ≥ 650 ∧ 400 ≤ peak ∧ peak < 550) := by omega

--@ 9160 9173 9186 9222 | 各类合格超额的通用两年窗口与30%限额不相互替代，第一类太阳能子项10%另收紧 | 按各自生成年所需量相同作平行比较，前期合规且超额未售未用、已证明；非2014至15废能特例，四项申报其他门均过
theorem bankException (years amount needed : Nat) (future : 1 ≤ years) :
    let classII := years ≤ 2 ∧ amount*100 ≤ needed*30
    let alt := years ≤ 2 ∧ amount*10 ≤ needed*3
    let peak := years ≤ 2 ∧ amount ≤ needed*3/10
    let solar := years ≤ 2 ∧ amount*10 ≤ needed
    (classII ↔ alt) ∧ (alt ↔ peak) ∧
    ((classII ∧ ¬solar) ↔ (1 ≤ years ∧ years ≤ 2 ∧ needed < amount*10 ∧ amount*10 ≤ needed*3)) := by omega

--@ 9161 9162 9174 9175 | 第二类年报条文虽指向第二类申报，却将展示指标写作第一类与两项光伏，第二类结果不由这三个数确定 | 只编码15.10(2)(a)与14.10(2)(a)列举结果，不代表完整报告相同；固定两份年报按期，未擅改条号或认定机关实际做法
theorem mismatchedReport (r s t alternative : Bool) :
    let display := fun a b c (_classII : Bool) => (a,b,c)
    (display r s t alternative = display r s t (!alternative)) ∧
    (r,s,t,alternative) ≠ (r,s,t,!alternative) := by cases alternative <;> decide +revert

--@ 9187 9188 9223 9224 | APS与峰值同日交年报仍可能只有一份符合证明门，两种合规摘要义务不能替代各自签证 | 普通零售商当年两份都须提交，7月1日开门，代理权限姓名地址均齐，参数为各报签证
theorem certifications (date : Nat) (aps cps : Bool) :
    let timely := date ≤ 701
    let f := timely ∧ aps
    let g := timely ∧ cps
    ((f ∨ g) ∧ ¬(f ∧ g)) ↔ (timely ∧ aps ≠ cps) := by grind

--@ 9163 9176 9189 9225 | 四套审计列举的通知对象组合不能以一个统一名单替代，纯代理与纯合格生物质供应者的覆盖不同 | 比较明列角色，另无业主运营者或零售身份。各文件有关且已合理通知，21章代理限合格峰值资源，未排其他依据
theorem auditAddressees (agent fuel : Bool) :
    let first := agent ∨ fuel
    let second := fuel = true
    let aps := fuel = true
    let peak := agent = true
    ((first ∧ ¬second ∧ ¬aps) ↔ (agent ∧ ¬fuel)) ∧
    ((first ∧ second ∧ aps ∧ ¬peak) ↔ (fuel ∧ ¬agent)) ∧
    (first ↔ (second ∨ peak)) := by grind

--@ 9164 9177 9190 9226 | 仅APS欠缺也能触发第一类章的跨类担保收款门；峰值欠缺另查自身规则，不由前者吸收 | 当年最低义务未过且截至9月1日仍未清偿，三年改进计划与担保付款区分，fullPlan指9月1日前核准的全额替代计划，非重复收款
theorem crossSecurity (first second alt peak fullPlan : Bool) :
    let main := (first ∨ second ∨ alt) ∧ ¬fullPlan
    let secondDemand := second ∧ ¬fullPlan
    let peakDemand := peak ∧ ¬fullPlan
    let apsPlan := alt = true
    ((main ∧ ¬first ∧ ¬secondDemand ∧ ¬peakDemand) ↔
      (¬first ∧ ¬second ∧ alt ∧ ¬peak ∧ ¬fullPlan)) ∧
    (alt ∧ fullPlan → apsPlan ∧ ¬main) := by grind


--@ 9129 9193 | 两类节能合同的20年期限一致，投标响应文件却分别要求提案和资格说明 | 地方机关分别采取RFP、RFQ，均已通过能力诚信财力判断，按整月，投标文件符合性分开输入
theorem procurementForms (months : Nat) (proposal qualification : Bool) :
    let rfp := months ≤ 240 ∧ proposal
    let rfq := months ≤ 240 ∧ qualification
    ((rfp ∧ ¬rfq) ∨ (rfq ∧ ¬rfp)) ↔ (months ≤ 240 ∧ proposal ≠ qualification) := by grind

--@ 9304 9306 9314 | 住宅节能建议方法常规三年提请核准与州计划修改前征评相独立，同年触发时仅交方法仍有遗漏 | 固定最迟三年届满、未提前要求，州欲改计划；区分管理人提交、机关审查与公众意见机会
theorem programReview (submitted reviewed comments : Bool) (months : Nat) :
    let methodology := months ≤ 36 ∧ submitted ∧ reviewed
    let allSteps := methodology ∧ comments
    ((methodology ∧ ¬allSteps) ↔
      (months ≤ 36 ∧ submitted ∧ reviewed ∧ ¬comments)) := by grind

--@ 9305 9306 9311 | 住宅有商业供暖设备仍覆盖，合同商的安装投诉可并行第三方检查和两类调解，单纯融资投诉不能类推安装检查 | 仅住宅客户，管理人属220 CMR 7，供应商与其有约，施工人即该供应商，二择一
theorem customerComplaint (installation commercialHeating : Bool) :
    let inspection := installation = true
    let vendorConference := installation = true
    let agencyConference := installation ∨ ¬installation
    ((commercialHeating ∧ agencyConference ∧ ¬(inspection ∧ vendorConference)) ↔
       (commercialHeating ∧ ¬installation)) := by grind

--@ 9306 9307 9309 9310 | 联合行动计划要有成效评估，未参加的市营单位须另交计划且不能漏交统一季度成效与逐户记录 | 两路径分别适用；市营可联合其他市营单位，未获豁免，规定成效含安装所增效率
theorem coalitionReporting (pooled evaluation municipal outcomes records : Bool) :
    let planOK := if pooled then evaluation else municipal
    let quarter := outcomes ∧ records
    (planOK ∧ ¬quarter) ↔
      (((pooled ∧ evaluation) ∨ (¬pooled ∧ municipal)) ∧ (¬outcomes ∨ ¬records)) := by
  cases pooled <;> simp <;> grind

--@ 9308 9312 9313 | 供暖商可凭成本贡献和证明全州标准分别进入管理人和供应商路径，仅一个成立时角色不可互代 | 成本贡献按4.10认定，用户数与供热量两因素所需记录分开输入，不推权重和自动任命
theorem heatingRoles (participates vendorStandard customers volume : Bool) :
    let ready := participates ∧ customers ∧ volume
    let dual := ready ∧ vendorStandard
    (vendorStandard ∧ ¬dual) ↔ (vendorStandard ∧ (¬participates ∨ ¬customers ∨ ¬volume)) := by grind

--@ 9310 9312 | 市营预算按总零售收入0.25%足额仍可能不足实施而可请豁免，豁免不免评摊 | 按公式恰取额度且整分，无其他豁免，限是否具备申请前提，不算两因素评摊额
theorem budgetGap (gross budget cost : Nat) (formula : budget*400 = gross) :
    let assessmentSurvives := True
    let maySeek := budget < cost
    (maySeek ∧ assessmentSurvives) ↔ gross < 400*cost := by simp; omega

--@ 9315 9317 9318 9319 | 受规制新品型号列证不能代替品牌标示，包装有认证型号而机身无制造者或品牌仍缺一门 | 已过适用日期，非管道法规覆盖，制造者已按适用标准测试，未另索信息，认证型号足以判定
theorem modelCertification (tested certified carton manufacturer brand : Bool) :
    let offer := tested ∧ certified
    let marked := carton ∧ (manufacturer ∨ brand)
    (offer ∧ carton ∧ ¬marked) ↔
      (tested ∧ certified ∧ carton ∧ ¬manufacturer ∧ ¬brand) := by grind

--@ 9317 9318 9320 | 已认证仍可重验；未达最低效率则制造者付费，仅证已暂停才另须再认证 | 明定数值越高越优的机型，标准外部输入，单台被抽测，无特别指南
theorem testingCosts (observed standard : Nat) (suspended : Bool) :
    let statePays := standard ≤ observed
    let makerPays := ¬statePays
    let recertify := makerPays ∧ suspended
    ((makerPays ∧ ¬recertify) ↔ (observed < standard ∧ ¬suspended)) ∧
    (observed = standard → statePays ∧ ¬recertify) := by grind

def inQuarterText (md : Nat) : Prop :=
  (101 ≤ md ∧ md ≤ 331) ∨ (401 ≤ md ∧ md ≤ 613) ∨
  (701 ≤ md ∧ md ≤ 913) ∨ (1001 ≤ md ∧ md ≤ 1231)
def inStatute (md : Nat) : Prop :=
  (101 ≤ md ∧ md ≤ 331) ∨ (401 ≤ md ∧ md ≤ 630) ∨
  (701 ≤ md ∧ md ≤ 930) ∨ (1001 ≤ md ∧ md ≤ 1231)

--@ 35458 13651 | 暂缓缴纳规章定义的六月与九月十三日对读法定三十日，缺口恰为两个月各第14至30日 | 有效月日取100乘月加日，between两端计入，仅比较文字覆盖，不推实际丧失资格或不计工资
theorem twoMissingTails (md : Nat) :
    (inStatute md ∧ ¬inQuarterText md) ↔
      ((614 ≤ md ∧ md ≤ 630) ∨ (914 ≤ md ∧ md ≤ 930)) := by
  unfold inStatute inQuarterText; omega

--@ 35458 13651 13654 13738 | 可随时支取的六月十四日入账依法可落第二季，若只在相容时回引一般规则，孤立用十三日表会漏掉 | 已属缴费雇主，普通州内工资，非破产特殊项；是否相容为解释输入，不裁规章能否排除法定定义
theorem gapAndFallback (unrestricted compatible : Bool) :
    let deemedPaid := unrestricted = true
    let byAct := deemedPaid ∧ inStatute 614
    let byTable := deemedPaid ∧ inQuarterText 614
    let fallback := byTable ∨ (compatible ∧ byAct)
    (byAct ∧ ¬fallback) ↔ (unrestricted ∧ ¬compatible) := by
  cases unrestricted <;> cases compatible <;> simp [inStatute, inQuarterText]

--@ 13651 13653 | 首季暂缓额同时适用三分之一与34%时，后项不改变可选集合，只看34%在300美元基数会多容纳两美元 | 普通可缓部分，已按时全报且付清不可缓金额，整美元，字面上限与行政概述分开，不推实操
theorem redundantPercent (amount due : Nat) :
    ((3*amount ≤ due ∧ 100*amount ≤ 34*due) ↔ 3*amount ≤ due) ∧
    ((3*amount > 300 ∧ 100*amount ≤ 34*300) ↔ (amount = 101 ∨ amount = 102)) := by omega

--@ 13651 13653 13738 | 首季先缓至7月31日与第二季另缓至10月31日，第一笔的次季到期不因第二笔存在而自动延长 | 仅13.04(1)(c)逐笔原期限与合格次笔，截止日不顺延，不推滚动再缓合法性或实际罚金
theorem deferralDates (q1 q2 : Nat) :
    let sequential := q1 ≤ 731 ∧ q2 ≤ 1031
    let pooled := q1 ≤ 1031 ∧ q2 ≤ 1031
    (pooled ∧ ¬sequential) ↔ (731 < q1 ∧ q1 ≤ 1031 ∧ q2 ≤ 1031) := by omega

--@ 13775 13776 13777 35149 | 旧文本下代理雇主与直接雇主都受知情要件和善意查询抗辩约束，期待报酬与实际先收款不同 | 州境内仅旧条文对读，假设无工作授权且落入法列类别，查询已按规定完成留存，未处理联邦优先或现行用工指导
theorem paidExpectation (employer agent expects knows inquiry : Bool) :
    let engaged := (employer ∨ agent) ∧ expects
    let exposure := engaged ∧ knows ∧ ¬inquiry
    (¬employer ∧ engaged ∧ ¬exposure) ↔
      (¬employer ∧ agent ∧ expects ∧ (¬knows ∨ inquiry)) := by grind


--@ 9203 9206 9213 9269 9272 9285 | 两代自愿加入后业主均负合规责任，新制把主安装人列入一般适用范围，专条通知名单却未添此独立身份 | 参与者中的身份可重合；部门已对具体适用义务认定不合规，无其他法源补充。不说未列名者免责
theorem installerScope (owner installer distributor agent : Bool) :
    let legacy := owner ∨ distributor
    let current := owner ∨ distributor ∨ installer ∨ agent
    let notice := distributor ∨ owner ∨ agent
    ((current ∧ ¬legacy) ↔ ((agent ∨ installer) ∧ ¬owner ∧ ¬distributor)) ∧
    ((current ∧ ¬notice) ↔ (installer ∧ ¬owner ∧ ¬distributor ∧ ¬agent)) ∧
    (owner → legacy ∧ current ∧ notice) := by grind

--@ 9213 9285 | 旧有内容能满足新书面通知的充要补件在必要补救措施，新规另明许因未完成指定补救而停资格或加给 | 仅通知内容与裁量入口，业主已收通知，后段在后续复核时点，未视为应停
theorem remedyNotice (requirement period details cure currentBreach : Bool) :
    let oldOK := requirement ∧ period
    let newOK := oldOK ∧ details
    let maySuspend := currentBreach ∨ (newOK ∧ ¬cure)
    ((oldOK ∧ ¬newOK) ↔ (requirement ∧ period ∧ ¬details)) ∧
    ((maySuspend ∧ ¬currentBreach) ↔ (requirement ∧ period ∧ details ∧ ¬cure ∧ ¬currentBreach)) := by grind

--@ 9212 9284 | 纯行政需要能否单独支持文件请求在两版列明理由不同；两版现场审查仍须合理通知 | 仅比较列明监测合规、执法及行政理由，监测另计入行政；资料持有人为业主，非其他调查授权
theorem solarAudit (monitor enforcement otherAdmin reasonable : Bool) :
    let earlier := monitor ∨ enforcement
    let later := monitor ∨ otherAdmin ∨ enforcement
    let visit := reasonable = true
    (later ∧ ¬earlier ∧ ¬visit) ↔
      (otherAdmin ∧ ¬monitor ∧ ¬enforcement ∧ ¬reasonable) := by grind

--@ 9211 9283 | 旧独立管理人可被准许沿用，但仅获沿用许可不足以阻止因履职欠佳而被要求更换 | 旧案确有服务合同，现需独立管理人；新决定为许可和可要求更换，未推法定必换
theorem reuseAdministrator (former approved unsatisfactory requireNew : Bool)
    (exercise : requireNew → unsatisfactory) :
    let canContinue := former ∧ approved ∧ ¬requireNew
    ((former ∧ approved ∧ ¬canContinue) ↔
      (former ∧ approved ∧ unsatisfactory ∧ requireNew)) ∧
    (former ∧ approved ∧ ¬unsatisfactory → canContinue) := by grind

--@ 9204 9209 9270 9275 9281 | 同一激励起点下旧小机组与新普通机组相差十年，新分期并网的整体终点另加首期至全容量间隔 | 分别按各自合格规则作反事实；以周年整数计，不早于商业运行，分期已举证并获修订资格，无暂停撤销
theorem termLengths (kw start delay : Nat) :
    let oldEnd := if kw ≤ 25 then start+10 else start+20
    let revisedEnd := start+delay+20
    ((oldEnd = revisedEnd) ↔ (25 < kw ∧ delay = 0)) ∧
    ((oldEnd + 10 + delay = revisedEnd) ↔ kw ≤ 25) ∧
    (revisedEnd - start = 20 + delay) := by dsimp; split <;> omega

--@ 9273 9281 9282 | 小机组年定平价前值为每度3至5美分时，1美分变动额主导，旧获证单价不随新年价格变化 | 单机普通无加给无混合，整美分比较明文下限与封顶，不推评估后必定采用该价
theorem fixedTariff (prior next : Nat) (small : 3 ≤ prior ∧ prior ≤ 5) :
    let annual := 1 ≤ next ∧ 5*next ≤ 5*prior + max prior 5 ∧ 5*prior ≤ 5*next + max prior 5
    let oldUnit := prior
    (annual ∧ oldUnit ≠ next) ↔ (next+1 = prior ∨ next = prior+1) := by omega

--@ 9210 | 旧制表后两种计量公式按文字的单位电值差只取决于三项现行费之和，三年基础平均价消去 | 固定同一估值日，费率非负同一单位，按百分之一放大，未采用缺括号的末行排式
theorem meterDifference (fees average : Nat) :
    let net := 100 * (fees + average)
    let other := 65 * (fees + average) + 35 * average
    (net = other ↔ fees = 0) ∧ net - other = 35 * fees := by omega

--@ 9276 9277 | 旧申请且指定升级及时备案能把森林排除线推至25%，从而在10%以上至25%之间保留准入同时仍触发缓解费规范 | 整数百分比与年月日，地面项目全未开发无位置加给，未及核心栖地与其他排除，upgrade含获批且接入相关变电站或线路
theorem forestException (kw pct submitted filed : Nat) (upgrade : Bool)
    (calendar : filed ≤ 20251231 ∨ 20260101 ≤ filed) :
    let special := submitted < 20250924 ∧ upgrade ∧ filed < 20260101
    let feeScope := 250 < kw
    let ordinaryBar := feeScope ∧ 10 < pct
    let bar := feeScope ∧ (if special then 25 else 10) < pct
    (ordinaryBar ∧ ¬bar ∧ feeScope) ↔
      (250 < kw ∧ 11 ≤ pct ∧ pct ≤ 25 ∧ submitted ≤ 20250923 ∧ upgrade ∧ filed ≤ 20251231) := by
  dsimp; split <;> grind

--@ 9274 | 合格候补首位容不下时不能跳到小机组，若首位已能容纳却拒绝或十工作日内无回应则后位可接 | 同年释放容量，队列仅两名且次位容量不大于首位，拒绝或期满未答为外部事实，无其他退出
theorem strictQueue (available first second : Nat) (lost : Bool) (order : second ≤ first) :
    let canSkip := second ≤ available
    let offerSecond := first ≤ available ∧ lost ∧ canSkip
    ((canSkip ∧ ¬offerSecond) ↔
      (second ≤ available ∧ (available < first ∨ ¬lost))) ∧
    (lost → (offerSecond ↔ first ≤ available)) := by grind

--@ 9208 9278 | 两版变更后月末五日未动，新版答复部门十工作日门不能取代变更通知 | 业主已变更联系信息且收到必要联络，按各自起算单独计日，只比较最迟日
theorem twoSolarClocks (calendar business : Nat) :
    let oldChange := calendar ≤ 5
    let newChange := calendar ≤ 5
    let reply := business ≤ 10
    ((reply ∧ ¬oldChange) ↔ (reply ∧ ¬newChange)) ∧
    ((oldChange ∧ ¬(newChange ∧ reply)) ↔ (calendar ≤ 5 ∧ business ≥ 11)) := by omega

--@ 9279 9280 | 共享太阳能新增客户事先披露即使完备也未必满足年底更新及90%分配证明 | 固定合格共享项目有一新客户，整单位且分母正，申报期末按表证载，无其他报告缺失
theorem subscriptionDisclosure (total eligible : Nat) (prior update allocation : Bool)
    (positive : total > 0) :
    let december := update ∧ allocation ∧ 10*eligible ≥ 9*total
    ((prior ∧ ¬december) ↔ (prior ∧ (¬update ∨ ¬allocation ∨ 10*eligible < 9*total))) ∧
    (eligible = 0 → ¬december) := by grind

--@ 9270 9272 9280 | 第三方持有并分包时两份合同均须提供，普通客户的直接合同不足以补一份缺失或主安装人无证 | 不超过25千瓦，假定特殊合同替代一般合同，其他合同项目齐备，营业执照与电工执照分开，后者已核
theorem contractorRoute (licensed sub ordinary installer customer : Bool) :
    let forms := if sub then installer ∧ customer else ordinary = true
    let passes := licensed ∧ forms
    (ordinary ∧ ¬passes) ↔ (ordinary ∧ (¬licensed ∨ (sub ∧ (¬installer ∨ ¬customer)))) := by
  cases sub <;> simp <;> grind


--@ 9999 34513 | 合格退役军人考试各卷七十分线，按满分加五点与按实得分加百分之五的通过差恰在最低卷65或66分 | 整数百分制，DD-214含入伍离伍日期，资格定义已核，不取整。两种形式解释对比，不断言主管机关实际算法
theorem veteranCredit (first second : Nat) :
    let fixed := 70 ≤ first + 5 ∧ 70 ≤ second + 5
    let scaled := 7000 ≤ 105*first ∧ 7000 ≤ 105*second
    (scaled → fixed) ∧
    ((fixed ∧ ¬scaled) ↔ (min first second = 65 ∨ min first second = 66)) := by omega

--@ 9999 | 不计加分的两部分考试只检平均会把一部分不及格者错放，低分卷有书面付费申请复核通道 | 已具资格，各卷整数满分100，恰有两部分，申请不等于准许，复核不得有陪同
theorem partialFailure (lo hi : Nat) (order : lo ≤ hi) (cap : hi ≤ 100) :
    let aggregate := lo+hi ≥ 140
    let valid := lo ≥ 70 ∧ hi ≥ 70
    ((aggregate ∧ ¬valid) ↔ (40 ≤ lo ∧ lo < 70 ∧ 140-lo ≤ hi)) ∧
    (aggregate ∧ ¬valid → hi > 70) := by omega

--@ 9997 9998 10002 | 学徒首两级同年修完比一般年度165学时多55小时，其后三年恰一整级可达550；三年即满总学时仍不过四年门 | 对照执照水管工学徒常规教育，例外2按首两级可全计，开课不迟于发照后九个月、技术学校抵扣等另排；仅检教育容量与时长下限
theorem apprenticeTime (a b c : Nat) :
    let duration := 4 ≤ 1+3
    let capped := a ≤ 165 ∧ b ≤ 165 ∧ c ≤ 165
    let short := 2*110+a+b ≥ 550
    let target := 5*110
    (2*110 - 165 = 55) ∧
    ((capped ∧ short) ↔ (a = 165 ∧ b = 165 ∧ c ≤ 165)) ∧
    ¬(short ∧ 4 ≤ 1+2) ∧
    (a = 110 ∧ b = 110 ∧ c = 110 → capped ∧ duration ∧ 220+a+b+c = target) := by omega

--@ 9997 10000 10001 | 双年续证同一教员每日课堂三至六学时，六学时燃气课一日可完，十二学时水管课最少两日 | 单一资质在职非首证、不兼任、不豁免，无重复，足额合格面授，不论线上
theorem instructorDays (days hours : Nat) (within : 3*days ≤ hours ∧ hours ≤ 6*days) :
    (12 ≤ hours → 2 ≤ days) ∧
    ((days = 1 ∧ hours ≥ 6) ↔ (days = 1 ∧ hours = 6)) ∧
    ((days = 2 ∧ hours ≥ 12) ↔ (days = 2 ∧ hours = 12)) := by omega

--@ 10000 10001 | 双方各留三换证周期不抵教方五工作日传证义务；两方留存期相加足六也不能合并判定 | 合格结课已发证，审视两方各自最短保证周期及结课申报，不合并另行周期出勤报送
theorem recordCycles (teacher learner days : Nat) :
    let timely := days ≤ 5
    let independent := teacher ≥ 3 ∧ learner ≥ 3 ∧ timely
    ((teacher + learner = 6 ∧ ¬independent) ↔
      (teacher + learner = 6 ∧ (teacher ≠ 3 ∨ 5 < days))) := by omega

--@ 10000 10002 | 能因特别知识获准教授初始课程不等于教满该换证周期的继续教育豁免，新领高级执照的熟练工亦不当然免 | 仅核初始课程认可与11.04(3)(a)1、4，原持证者，排除公务雇员利益冲突及其他豁免
theorem instructorExemption (special initialApproval authorized allCourses first promoted : Bool) :
    let initial := special ∧ initialApproval
    let exempt := (authorized ∧ allCourses) ∨ (first ∧ ¬promoted)
    (initial ∧ ¬exempt) ↔
      (special ∧ initialApproval ∧ (¬authorized ∨ ¬allCourses) ∧ (¬first ∨ promoted)) := by grind

--@ 9975 9977 9978 | 既有排水改造开工前须由现持熟练或高级执照者勘查受直接影响的各部分；两处仅勘一处不够 | 两个既有卫生排水部分均直接受影响，同一勘查人于开工前实施，无其他合格勘查
theorem alterationSurvey (journey master first second : Bool) :
    let credential := journey ∨ master
    let oneLook := credential ∧ (first ∨ second)
    let both := credential ∧ first ∧ second
    (oneLook ∧ ¬both) ↔ ((journey ∨ master) ∧ first ≠ second) := by grind

--@ 9976 9984 | 高校宿舍四名学生折一单位再按每十单位进一，与人数直接每四十进一相同 | 专取宿舍共用洗衣机连接，整人数，先对折算单位向上取整，排除一般多户及老年住房特别制
theorem dormitoryUnits (residents : Nat) :
    let units := (residents + 3) / 4
    let count := (units + 9) / 10
    (count = (residents + 39) / 40) ∧
    ((count = 2) ↔ (41 ≤ residents ∧ residents ≤ 80)) := by omega

--@ 9984 | 同为20名雇员且无顾客的一般营业场所，分设例外与员工一室面积门恰在2000平方英尺分离 | 非住宅非工业，core表示有同层400英尺内可合理到达的公共设施；只比较10.10两款数字，不推性别使用规则
theorem restroomBoundary (area : Nat) (core : Bool) :
    let separateException := area ≤ 2000
    let employeeRoom := area < 2000 ∨ ¬core
    (separateException ∧ ¬employeeRoom) ↔ (area = 2000 ∧ core) := by grind

--@ 9976 9993 | 有卫生设施的人居拖车一般同址年合计30日，工地例外仅在项目继续时排除超期障碍 | 按10.19明引原则25协调解读，整日，同址两段无重合，工地拖车只计项目全期内，不推免除许可或全章
theorem temporaryTrailer (beforeNow laterDays : Nat) (project : Bool) :
    let oneByOne := beforeNow ≤ 30 ∧ laterDays ≤ 30
    let materialException := beforeNow + laterDays ≤ 30 ∨ project
    (oneByOne ∧ ¬materialException) ↔
      (¬project ∧ beforeNow ≤ 30 ∧ laterDays ≤ 30 ∧ 31 ≤ beforeNow+laterDays) := by grind

--@ 9994 | 不收单独泳池费的酒店与普通家庭招待客人不同，含在主服务对价即可触发半公共泳池书面事前审批 | 固定新建一般游泳池，酒店无公开入场、非主要经营泳池、非会员制；不含医疗或特殊用途
theorem hotelPool (general hotel bundled written : Bool) :
    let publicPool := general = true
    let semiPublic := hotel ∧ bundled
    let missing := (publicPool ∨ semiPublic) ∧ ¬written
    (missing ∧ ¬general) ↔ (hotel ∧ bundled ∧ ¬written ∧ ¬general) := by grind

--@ 9975 9978 9992 9995 | 医院既有真空排水改造即使按厂家要求且有本州工程师设计仍须勘查和环境要求 | 确属既有直接受影响部分，一般医院，其他规范合格，工程师设计为可选，限行政合规
theorem hospitalReview (engineer instructions surveyed dep : Bool) :
    let approvedSlice := instructions ∧ surveyed ∧ dep
    (engineer ∧ instructions ∧ ¬approvedSlice) ↔ (engineer ∧ instructions ∧ (¬surveyed ∨ ¬dep)) := by grind

--@ 10010 10011 10013 10015 10031 | 两编管理事项均回引第4编，若有明确冲突第4编优先，其次在仅余两被纳入标准间54优先于58 | 限州内燃料用途安装，NFPA54为2012、58为2011含勘误，排除其他高位适用者；主体标记4、54、58、0无，非操作指导
theorem priorityCode (four fiftyFour fiftyEight : Bool) :
    let rank : Nat := if four then 4 else if fiftyFour then 54 else if fiftyEight then 58 else 0
    ((rank = 58) ↔ (¬four ∧ ¬fiftyFour ∧ fiftyEight)) ∧
    ((rank = 54) ↔ (¬four ∧ fiftyFour)) ∧ (four → rank = 4) := by
  cases four <;> cases fiftyFour <;> cases fiftyEight <;> decide

--@ 10013 10014 10017 10018 | 修改后的管辖机关包括检查员，但未具体规定的替代方案由委员会接受并要求佐证，单有该身份且满足通常工艺门不足 | 仅抽象比较机关权限，假定需提交佐证的安全主张存在，无其他特别批准路径
theorem alternativeBoard (inspector other board proof practice : Bool) :
    let authority := inspector ∨ other ∨ board
    let alternative := board ∧ proof ∧ practice
    ((authority ∧ practice ∧ ¬alternative) ↔
      (practice ∧ ((¬board ∧ (inspector ∨ other)) ∨ (board ∧ ¬proof)))) := by grind

--@ 10011 10034 10035 10036 10037 | 2011版58中第4与7至14章整章未采，5和6指定小节排除，15章无修改；机械把整章名单当全部排除会漏两类 | 仅以4至15章各取固定条号作投影，5取5.1、6取6.2，比较引入文字不推实务效力
theorem adoptionSlice (chapter : Nat) (scope : 4 ≤ chapter ∧ chapter ≤ 15) :
    let excluded := chapter = 4 ∨ (7 ≤ chapter ∧ chapter ≤ 14)
    let dropped := excluded ∨ chapter = 5 ∨ chapter = 6
    ((¬excluded ∧ dropped) ↔ (chapter = 5 ∨ chapter = 6)) ∧
    (¬dropped ↔ chapter = 15) := by omega


def suffolkDate (md : Nat) : Prop := md = 317 ∨ md = 617
def closeOffice (county : Bool) (md : Nat) (openDoor : Bool) : Prop :=
  county ∧ suffolkDate md → ¬openDoor
def publicAccess (county : Bool) (md : Nat) (openDoor staffed : Bool) : Prop :=
  county ∧ suffolkDate md → openDoor ∧ staffed

--@ 33881 18697 | 两项原日日历门的共同履行无解当且仅当萨福克郡3月17或6月17，两日任一开放状态都不能同时满足 | 同一普通州办事处，两日在工作日，忽略优先顺位，非替代日，其他办公日规则另计；只证文字层
theorem suffolkCollision (county : Bool) (md : Nat) :
    (¬∃ opened staffed : Bool, closeOffice county md opened ∧ publicAccess county md opened staffed) ↔
      (county ∧ (md = 317 ∨ md = 617)) := by
  unfold closeOffice publicAccess suffolkDate
  constructor
  · intro h
    apply Classical.byContradiction
    intro absent
    exact h ⟨false,false,fun d => False.elim (absent d),fun d => False.elim (absent d)⟩
  · rintro d ⟨_,_,shut,run⟩
    exact shut d (run d).1

--@ 33881 18697 22197 | 两日仍是郡内法定假日；采用后增开放配员条款优先时，开放和适当配员都不可少，但最后期限顺延并不随之消失 | 同一州部门办公室，日期固定为2011年3月17日，常规周四，到场办理，未另定专门期限，其他工时规则另计
theorem doorsAndDeadline (opened staffed : Bool) :
    let adoptLater := publicAccess true 317 opened staffed
    let deleteHoliday := opened = true
    let nextDay := suffolkDate 317
    (adoptLater ↔ opened ∧ staffed) ∧ nextDay ∧
    ((deleteHoliday ∧ ¬adoptLater) ↔ opened ∧ ¬staffed) := by
  cases opened <;> cases staffed <;> simp [publicAccess,suffolkDate]

--@ 21888 18697 | 萨福克市镇负担案中审计意见不等于豁免令，市镇自行申请与十名应税居民集体申请为替代入口 | 对照2011年里维尔市解释路径，固定新增直接成本且未获补偿、未地方接受、非因判决；只证诉权门与意见不等于法院命令
theorem localMandate (town opinion order : Bool) (taxpayers : Nat) :
    let petition := town ∨ taxpayers ≥ 10
    let ongoingByOpinion := opinion ∧ ¬order
    ((ongoingByOpinion ∧ ¬petition) ↔
      (opinion ∧ ¬order ∧ ¬town ∧ taxpayers ≤ 9)) ∧
    (opinion ∧ town ∧ ¬order → petition ∧ ongoingByOpinion) := by grind

--@ 18697 35245 35246 | 2010年对工厂假日强制上工罚则排除从三月扩至两日，新增差异恰为六月非双重例外；补班超时禁令另存 | 萨福克郡同一工厂，两个原日均工作日，被要求上工；合法周日工作与绝对必要分别输入；补班另有超限并为弥补假日损失
theorem factoryRevision (md : Nat) (necessary lawful makeup : Bool) :
    let oldFine := suffolkDate md ∧ md ≠ 317 ∧ ¬(necessary ∧ lawful)
    let revisedFine := suffolkDate md ∧ ¬suffolkDate md ∧ ¬(necessary ∧ lawful)
    let overLimit := suffolkDate md ∧ makeup
    ((oldFine ∧ ¬revisedFine) ↔ (md = 617 ∧ (¬necessary ∨ ¬lawful))) ∧
    ((overLimit ∧ ¬revisedFine) ↔ (makeup ∧ (md = 317 ∨ md = 617))) := by
  unfold suffolkDate; grind

--@ 20865 20849 18697 27044 | 州长按两条要求公告后，即使萨福克郡外两日并非法定假日，天晴非上课日的学校仍有室外展示旗帜要求 | 原日非周日，无总统等其他公告，假定已发并属于特别纪念；storm表示风暴不宜室外，限该句，不处理宣誓或处罚
theorem specialDisplay (md : Nat) (county storm : Bool) :
    let announced := md = 317 ∨ md = 617
    let holiday := county ∧ suffolkDate md
    let outdoor := ¬storm ∧ (holiday ∨ announced)
    (outdoor ∧ ¬holiday) ↔ ((md = 317 ∨ md = 617) ∧ ¬county ∧ ¬storm) := by
  unfold suffolkDate; grind

--@ 20863 20887 20883 18697 18700 | 四月十九日公告日与四月第三个星期一可分，二月第三个与十月第二个星期一公告则与法定假日重合 | 三个日期仅比较普通末日能否因周日或法定假日顺延，四月首个周一为1至7日；无特定当日履行或其他例外
theorem patriotsDate (firstMonday : Nat) (calendar : 1 ≤ firstMonday ∧ firstMonday ≤ 7) :
    let shift := fun (m d first : Nat) =>
      (m = 4 ∧ (d+1 = first+14 ∨ d = first+14)) ∨
      (m = 2 ∧ d = first+14) ∨ (m = 10 ∧ d = first+7)
    ((shift 4 19 firstMonday) ↔ firstMonday = 5 ∨ firstMonday = 6) ∧
    (∀ first : Nat, shift 2 (first+14) first ∧ shift 10 (first+7) first) := by
  dsimp; constructor
  · omega
  · intro first; omega

--@ 20845 21058 20961 18697 22198 | 11月11日两种纪念与6月19日公告不决定调休数量；原日为周日则法定日顺至周一，周六特别路径不触发 | c.30普通州雇员无列举身份，固定周六例休，单一法定日不按公告重复发，优先审查前一周五休息门
theorem weekendAllocation (november sat sun possible : Bool) (calendar : ¬(sat ∧ sun)) :
    let count : Nat := if november then 2 else 1
    let named : Nat := if november then 1111 else 619
    let legal := if sun then named+1 else named
    let friday := legal = named ∧ sat ∧ possible
    (0 < count) ∧ ((legal ≠ named) ↔ sun) ∧ (friday ↔ sat ∧ possible) ∧
    (count = 2 → named = 1111) := by
  dsimp; split <;> split <;> grind

--@ 20887 20845 21058 33882 | 按十月中午或十一月一点分别判断零售例外，拒绝工作受到惩罚的时段差为六十分钟，两个公告同指十一月十一日不产生第二个门 | 只取非周日原日，整数分钟，按严格after；仅据本免除时不得强制或报复拒绝，其他例外另计
theorem retailHours (minute : Nat) (refusal penalty : Bool) :
    let october := 720 < minute
    let november := 780 < minute
    let retaliation := fun (gate : Prop) => gate ∧ refusal ∧ penalty
    (retaliation october ∧ ¬retaliation november) ↔
      (721 ≤ minute ∧ minute ≤ 780 ∧ refusal ∧ penalty) := by grind

--@ 20866 20854 20994 18697 33885 | 九月劳动周不额外给假；随后祖辈日落周日，可单独触发零售开门，而紧接的周一无该日历入口 | 固定第一周一为原点，阿尔茨海默周按其后周一起七日；仅算§16零售日门，商品合法非酒，不推其他工作日不营业
theorem septemberCalendar (offset : Nat) (within : offset ≤ 13) :
    let labor := offset = 0
    let grandparents := offset = 6
    let awareness := 7 ≤ offset ∧ offset ≤ 13
    let section16 := labor ∨ offset % 7 = 6
    ((section16 ∧ ¬labor) ↔ (grandparents ∨ offset = 13)) ∧
    ((awareness ∧ section16) ↔ offset = 13) ∧
    (offset = 7 → ¬section16) := by omega

--@ 20881 20859 21083 21022 18697 | 三个法定纪念日与两个同涉肯尼迪的公告分支，五月总统日能覆盖同日时间槽，十一月的肯尼迪日不能替代 | 只比日期是否覆盖，非公告内容等同；十一月最后一个星期日为24至30，日期标为100乘月加日
theorem commemorationSlot (md lastSun : Nat) (within : 24 ≤ lastSun ∧ lastSun ≤ 30) :
    let listed := md = 315 ∨ md = 520 ∨ md = 529
    let wrong := md = 315 ∨ md = 520 ∨ md = 1100+lastSun
    ((listed ∧ ¬wrong) ↔ md = 529) ∧
    ((wrong ∧ ¬listed) ↔ md = 1100+lastSun) := by omega

--@ 20925 21045 21068 27044 | 六月十四日三项公告中任选一项已发就可触发同一学校旗帜门，却不能由此推知三项内容都已履行 | 只看三项公告内容，不要求各单独成文。天晴非上课日无其他法定假日或特别公告，三项均属特别纪念，排除宣誓
theorem proclamationLoss (flag army birthday : Bool) :
    let display := flag ∨ army ∨ birthday
    let contents := flag ∧ army ∧ birthday
    (display ∧ ¬contents) ↔ (flag ≠ army ∨ army ≠ birthday) := by grind

--@ 21026 20860 20939 20936 | 残障史月要求公校设项目，不可由三份仅对学校活动作建议的公告替代 | 固定乡郊公立小学，州长按规定分别作建议，分开活动举办与学校项目义务，其他课程法另计
theorem disabilityEducation (liberty arbor memorial program : Bool) :
    let suggestions := liberty ∧ arbor ∧ memorial
    let mandatory := program = true
    (suggestions ≠ mandatory) ↔
      ((liberty ∧ arbor ∧ memorial ∧ ¬program) ∨
       (program ∧ (¬liberty ∨ ¬arbor ∨ ¬memorial))) := by grind

--@ 20962 20997 21068 | 每一节号各有两部增订法，仅取末段会漏检三项独立内容，志愿者日改至其他周四另需联邦志愿周条件 | 六项公告同号分三对，后段均满足，前两段变量包括表扬内容，常规日期以外也固定周四，不解释任一增订默示废止另一
theorem cumulativeClauses (school maple secondThursday federal : Bool) :
    let allFirst := school ∧ maple ∧ (secondThursday ∨ federal)
    ¬allFirst ↔
      (¬school ∨ ¬maple ∨ (¬secondThursday ∧ ¬federal)) := by grind

--@ 20995 21055 21089 | 每种族裔贡献例示分别以前置咨询为条件，合并为任一咨询会错放，三处均不要求必须列举 | 三份公告与建议已具备，固定葡裔及苏格兰裔详列而波兰裔未详列，只比较三个明文咨询条件，裁量未等于义务
theorem consultationScope (portuguese scottish polish : Bool) :
    let required := portuguese ∧ scottish
    let any := portuguese ∨ scottish ∨ polish
    ((any ∧ ¬required) ↔
      (portuguese ≠ scottish ∨ (polish ∧ ¬portuguese ∧ ¬scottish))) ∧
    (required → any) := by grind

--@ 20958 | 国民警卫队周的州秘书须向州内两类单位逐一送副本，合并重叠单位可以少于两个分类总数 | 两类名册可能交叠，按收件单位去重，一单位一份已足，公告已发；不假定实际有交叠
theorem addressees (army guard shared : Nat) (valid : shared ≤ min army guard) :
    let recipients := army + guard - shared
    (recipients ≥ max army guard) ∧ ((recipients = max army guard) ↔ shared = min army guard) ∧
    ((recipients < army + guard) ↔ 0 < shared) := by omega

--@ 20861 20951 27044 | 两项周公告内另指定周三，不能以整周公告当然替代特别纪念日的展示旗帜门 | 固定相应五月第三周与四月最后完整周，各自周三天晴非上课非假期，只有明示日公告算特别纪念；秘书日采用同一公告指定的假设
theorem embeddedWednesday (mayWeek aprilWeek mayNamed aprilNamed : Bool) :
    let may := mayWeek ∧ mayNamed
    let april := aprilWeek ∧ aprilNamed
    ((mayWeek ∧ aprilWeek ∧ ¬(may ∧ april)) ↔
      (mayWeek ∧ aprilWeek ∧ (¬mayNamed ∨ ¬aprilNamed))) ∧
    (may ∧ april → mayNamed ∧ aprilNamed) := by grind


--@ 19349 | 15与16岁特殊需求较大儿童的项目可获额外年龄空间，私立教育系统必须以此类服务为主才能排除该机构障碍 | 定期分组监督、无共同家长、计划时段等均过，非公校及列举其他排除；私校参数指属于有组织私教系统，不推发证
theorem schoolAge (age : Nat) (special privateSchool primary : Bool) :
    let institution := ¬privateSchool ∨ primary
    let general := age ≤ 14 ∧ institution
    let extended := (age ≤ 14 ∨ (age ≤ 16 ∧ special)) ∧ institution
    (extended ∧ ¬general) ↔
      ((age = 15 ∨ age = 16) ∧ special ∧ (privateSchool → primary)) := by grind

--@ 20454 | 微型企业营收门槛依法上调对资格无影响恰在雇员或利润超标、营收过低或仍过高 | 总部在州内，非负年度净利与收入，比较两个合法参数而非认定实际标准
theorem microBusiness (low high staff profit revenue : Nat) (lawful : 250000 ≤ low ∧ low ≤ high) :
    let recognized := fun cap => staff ≤ 10 ∧ profit ≤ 250000 ∧ revenue ≤ cap
    ((recognized low ↔ recognized high) ↔
      (staff > 10 ∨ profit > 250000 ∨ revenue ≤ low ∨ high < revenue)) ∧
    (revenue ≤ 250000 → (recognized low ↔ recognized high)) := by omega

--@ 20619 20620 | 部落联邦承认并非持续评估的前置条件，却关系咨询委员会部落席；评估建议须达州长和联席主席 | 固定州内一个部落，其他任命条件外定，席位只审部落资格，建议内容含是否谈判，不推出谈判义务
theorem tribalAdvice (federal governor house senate : Bool) :
    let sent := governor ∧ house ∧ senate
    let seat := federal = true
    ((sent ∧ ¬seat) ↔ (¬federal ∧ governor ∧ house ∧ senate)) ∧
    ((seat ∧ governor ∧ ¬sent) ↔ (federal ∧ governor ∧ (¬house ∨ ¬senate))) := by grind

--@ 20620 | 地区委员会一名东道市镇、一规划机构及四名州任即到六人，却无人可由周边市镇任命席选出担任联络代表 | 已选择设委员会，各席分人，按每方一席及仅列举席，规划机构恰一，年度选举不代行委任，不指实际地区
theorem surroundingSeat (neighbours : Nat) :
    let members := 1 + neighbours + 1 + 4
    let available := 0 < neighbours
    ((6 ≤ members ∧ ¬available) ↔ members = 6) ∧
    (available ↔ 7 ≤ members) := by omega

--@ 38995 | 保险监管命令已签名归档可供查阅并不满足法院简易听审强制执行的全部条件 | 固定萨福克高等法院，同一命令，另需主管提出申诉、简易听审及命令合法，受害方另寻复审不合并
theorem enforcementGate (signed filed complaint hearing lawful : Bool) :
    let record := signed ∧ filed
    let enforcement := complaint ∧ hearing ∧ lawful
    (record ∧ ¬enforcement) ↔
      (signed ∧ filed ∧ (¬complaint ∨ ¬hearing ∨ ¬lawful)) := by grind

--@ 35330 | 风险施工管理历史复核和呈报限期分别控制，单检报告会漏过复核延误或两院书记员漏送 | 固定已据完成的复核制成报告且已送委员会，day以同一起点的历日，anniversary是生效五周年，oct是2009年10月1日
theorem reportTiming (review submission anniversary oct : Nat) (house senate : Bool)
    (order : review ≤ submission) :
    let compliance := review ≤ anniversary ∧ submission ≤ oct ∧ house ∧ senate
    ((submission ≤ oct ∧ ¬compliance) ↔
      (submission ≤ oct ∧ (anniversary < review ∨ ¬house ∨ ¬senate))) ∧
    (oct ≤ anniversary ∧ submission ≤ oct → (compliance ↔ house ∧ senate)) := by grind

--@ 13551 13567 | 两个加速许可制的制定权限不同，43E实施规章另有能源环境主管同意门，43D这句未列 | 固定两编所署机关各自行动，两文本比较，不同名机关重组另查，仅比较本句授权不推无需其他核准
theorem expeditedAuthority (localOffice stateOffice concurrence : Bool) :
    let localGate := localOffice = true
    let stateGate := stateOffice ∧ concurrence
    ((localGate ∧ stateOffice ∧ ¬stateGate) ↔ (localOffice ∧ stateOffice ∧ ¬concurrence)) ∧
    (stateGate ∧ ¬localGate → stateOffice ∧ ¬localOffice) := by grind

--@ 10827 10828 | 州立公园治理计划公众参与和理事会核准不替代野地管理摘要的地图与已有及拟议研究说明 | 固定四项计划要素齐，已编摘要且程序政策等齐；指定为代表性自然区或腹地，非仅被提名，非主张必须制作每份摘要
theorem wildlands (representative backcountry participation approval maps studies : Bool) :
    let wild := representative ∨ backcountry
    let plan := participation ∧ approval
    let summaryContent := maps ∧ studies
    ((wild ∧ plan ∧ ¬summaryContent) ↔
      ((representative ∨ backcountry) ∧ participation ∧ approval ∧ (¬maps ∨ ¬studies))) ∧
    (maps ∧ studies ∧ ¬participation → summaryContent ∧ ¬plan) := by grind


--@ 18697 33881 22197 18700 | 周日后的替代日仍在关闭句中，若开放但书仅按原日则周一不冲突，若随法定日则仍冲突；两读不改变州办公室延期门 | 萨福克郡两种纪念日任一恰在周日，只看紧邻周一，普通州部门到场事项且未另定，假设两读均保留法定假日
theorem observedMonday (follow observedOpen staffed : Bool) :
    let closed := ¬observedOpen
    let office := follow → observedOpen ∧ staffed
    let extendByStatute := True
    ((closed ∧ office ∧ extendByStatute) ↔ (¬observedOpen ∧ ¬follow)) ∧
    (follow ∧ office → ¬closed ∧ staffed) := by grind

--@ 18697 22197 22198 | 仅第二句列入的郡假日仍可使州部门事项顺延，却不触发限第一句的州雇员额外补休条款 | 固定三个普通工作日3月17、6月17及6月19日，工作地点在郡内、普通州雇员被要求工作，无其他休假权源
theorem holidayRights (md : Nat) :
    let firstSentence := md = 619
    let bothSentences := firstSentence ∨ suffolkDate md
    ((bothSentences ∧ ¬firstSentence) ↔ (md = 317 ∨ md = 617)) ∧
    (firstSentence → bothSentences) := by
  unfold suffolkDate; grind

--@ 20742 9259 9266 | 把两楼错当一申报单位的数值影响取决于第二栋是否另有缺报；即使均有缺报仍须满足未交计划或未善意推进路径 | 两栋确实分列且不合并，配电公司逐栋有账户，数据持续缺失，均获同一通知，首栋已缺，两个期限届满，未延期，非实罚
theorem combinedUnit (secondMissing plan progress : Bool) :
    let mayFine := ¬plan ∨ ¬progress
    let combined := if mayFine then 150 else 0
    let units := if mayFine then if secondMissing then 300 else 150 else 0
    ((combined < units) ↔ (secondMissing ∧ (¬plan ∨ ¬progress))) ∧
    (units ≤ combined + 150) := by
  cases secondMissing <;> cases plan <;> cases progress <;> decide

--@ 20742 9266 | 同一租户由一改租两单元，每处小于5%而合计超过5%时，法条逐单元与规章按租户合计的假设口径分离 | 固定20000平方英尺整楼，同租户各占一处，整平方英尺，第二处不重叠，租户合计系解释参数，非实际罚款或转嫁
theorem multipleLeases (left right : Nat) :
    let protectedUnits := 20*left < 20000 ∧ 20*right < 20000
    let together := 20000 < 20*(left+right)
    ((protectedUnits ∧ together) ↔
      (2 ≤ left ∧ left ≤ 999 ∧ 1001-left ≤ right ∧ right ≤ 999)) ∧
    (left = 500 ∧ right = 501 → protectedUnits ∧ together) := by omega

end MA.Municipal68.Municipal
#print axioms MA.Municipal68.Municipal.oneBuildingProjection
#print axioms MA.Municipal68.Municipal.jointPenalty
#print axioms MA.Municipal68.Municipal.tenantBoundary
#print axioms MA.Municipal68.Municipal.vacantBuilding
#print axioms MA.Municipal68.Municipal.utilityDates
#print axioms MA.Municipal68.Municipal.lateReply
#print axioms MA.Municipal68.Municipal.utilityClocks
#print axioms MA.Municipal68.Municipal.filingAgent
#print axioms MA.Municipal68.Municipal.publicAggregate
#print axioms MA.Municipal68.Municipal.auditCalendar
#print axioms MA.Municipal68.Municipal.transition
#print axioms MA.Municipal68.Municipal.smallSolar
#print axioms MA.Municipal68.Municipal.rightOfWayTiming
#print axioms MA.Municipal68.Municipal.twoOutlets
#print axioms MA.Municipal68.Municipal.laborHistory
#print axioms MA.Municipal68.Municipal.silentCompleteness
#print axioms MA.Municipal68.Municipal.missedConsolidation
#print axioms MA.Municipal68.Municipal.obligationsTravel
#print axioms MA.Municipal68.Municipal.modelBylaw
#print axioms MA.Municipal68.Municipal.quarterlyTrigger
#print axioms MA.Municipal68.Municipal.requestTracks
#print axioms MA.Municipal68.Municipal.auctionCalendar
#print axioms MA.Municipal68.Municipal.singleAuctionYear
#print axioms MA.Municipal68.Municipal.subsequentBid
#print axioms MA.Municipal68.Municipal.tiedAward
#print axioms MA.Municipal68.Municipal.returnedSecurity
#print axioms MA.Municipal68.Municipal.withdrawalSeats
#print axioms MA.Municipal68.Municipal.housingAtFiling
#print axioms MA.Municipal68.Municipal.medicalCarveout
#print axioms MA.Municipal68.Municipal.comparableCycle
#print axioms MA.Municipal68.Municipal.utilityTerritory
#print axioms MA.Municipal68.Municipal.stackedAmounts
#print axioms MA.Municipal68.Municipal.pickupPartition
#print axioms MA.Municipal68.Municipal.usedAndPlus
#print axioms MA.Municipal68.Municipal.environmentalAdder
#print axioms MA.Municipal68.Municipal.earlyDisposition
#print axioms MA.Municipal68.Municipal.appealDeadline
#print axioms MA.Municipal68.Municipal.sellerAndOwner
#print axioms MA.Municipal68.Municipal.independentSeller
#print axioms MA.Municipal68.Municipal.operationWindow
#print axioms MA.Municipal68.Municipal.contactChanges
#print axioms MA.Municipal68.Municipal.contractWindows
#print axioms MA.Municipal68.Municipal.directionChange
#print axioms MA.Municipal68.Municipal.bankException
#print axioms MA.Municipal68.Municipal.mismatchedReport
#print axioms MA.Municipal68.Municipal.certifications
#print axioms MA.Municipal68.Municipal.auditAddressees
#print axioms MA.Municipal68.Municipal.crossSecurity
#print axioms MA.Municipal68.Municipal.procurementForms
#print axioms MA.Municipal68.Municipal.programReview
#print axioms MA.Municipal68.Municipal.customerComplaint
#print axioms MA.Municipal68.Municipal.coalitionReporting
#print axioms MA.Municipal68.Municipal.heatingRoles
#print axioms MA.Municipal68.Municipal.budgetGap
#print axioms MA.Municipal68.Municipal.modelCertification
#print axioms MA.Municipal68.Municipal.testingCosts
#print axioms MA.Municipal68.Municipal.twoMissingTails
#print axioms MA.Municipal68.Municipal.gapAndFallback
#print axioms MA.Municipal68.Municipal.redundantPercent
#print axioms MA.Municipal68.Municipal.deferralDates
#print axioms MA.Municipal68.Municipal.paidExpectation
#print axioms MA.Municipal68.Municipal.installerScope
#print axioms MA.Municipal68.Municipal.remedyNotice
#print axioms MA.Municipal68.Municipal.solarAudit
#print axioms MA.Municipal68.Municipal.reuseAdministrator
#print axioms MA.Municipal68.Municipal.termLengths
#print axioms MA.Municipal68.Municipal.fixedTariff
#print axioms MA.Municipal68.Municipal.meterDifference
#print axioms MA.Municipal68.Municipal.forestException
#print axioms MA.Municipal68.Municipal.strictQueue
#print axioms MA.Municipal68.Municipal.twoSolarClocks
#print axioms MA.Municipal68.Municipal.subscriptionDisclosure
#print axioms MA.Municipal68.Municipal.contractorRoute
#print axioms MA.Municipal68.Municipal.veteranCredit
#print axioms MA.Municipal68.Municipal.partialFailure
#print axioms MA.Municipal68.Municipal.apprenticeTime
#print axioms MA.Municipal68.Municipal.instructorDays
#print axioms MA.Municipal68.Municipal.recordCycles
#print axioms MA.Municipal68.Municipal.instructorExemption
#print axioms MA.Municipal68.Municipal.alterationSurvey
#print axioms MA.Municipal68.Municipal.dormitoryUnits
#print axioms MA.Municipal68.Municipal.restroomBoundary
#print axioms MA.Municipal68.Municipal.temporaryTrailer
#print axioms MA.Municipal68.Municipal.hotelPool
#print axioms MA.Municipal68.Municipal.hospitalReview
#print axioms MA.Municipal68.Municipal.priorityCode
#print axioms MA.Municipal68.Municipal.alternativeBoard
#print axioms MA.Municipal68.Municipal.adoptionSlice
#print axioms MA.Municipal68.Municipal.suffolkCollision
#print axioms MA.Municipal68.Municipal.doorsAndDeadline
#print axioms MA.Municipal68.Municipal.localMandate
#print axioms MA.Municipal68.Municipal.factoryRevision
#print axioms MA.Municipal68.Municipal.specialDisplay
#print axioms MA.Municipal68.Municipal.patriotsDate
#print axioms MA.Municipal68.Municipal.weekendAllocation
#print axioms MA.Municipal68.Municipal.retailHours
#print axioms MA.Municipal68.Municipal.septemberCalendar
#print axioms MA.Municipal68.Municipal.commemorationSlot
#print axioms MA.Municipal68.Municipal.proclamationLoss
#print axioms MA.Municipal68.Municipal.disabilityEducation
#print axioms MA.Municipal68.Municipal.cumulativeClauses
#print axioms MA.Municipal68.Municipal.consultationScope
#print axioms MA.Municipal68.Municipal.addressees
#print axioms MA.Municipal68.Municipal.embeddedWednesday
#print axioms MA.Municipal68.Municipal.schoolAge
#print axioms MA.Municipal68.Municipal.microBusiness
#print axioms MA.Municipal68.Municipal.tribalAdvice
#print axioms MA.Municipal68.Municipal.surroundingSeat
#print axioms MA.Municipal68.Municipal.enforcementGate
#print axioms MA.Municipal68.Municipal.reportTiming
#print axioms MA.Municipal68.Municipal.expeditedAuthority
#print axioms MA.Municipal68.Municipal.wildlands
#print axioms MA.Municipal68.Municipal.observedMonday
#print axioms MA.Municipal68.Municipal.holidayRights
#print axioms MA.Municipal68.Municipal.combinedUnit
#print axioms MA.Municipal68.Municipal.multipleLeases
