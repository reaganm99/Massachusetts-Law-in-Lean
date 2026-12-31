import Std
namespace MA.Permits67.Permits
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section1
-- https://www.mass.gov/regulations/310-CMR-100-adjudicatory-proceedings-0
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-2200-drinking-water
-- https://www.mass.gov/regulations/310-CMR-2700-underground-injection-control-regulations
-- https://www.mass.gov/regulations/310-CMR-3200-land-application-of-sludge-and-septage-0
-- https://www.mass.gov/regulations/310-CMR-3300-implementation-of-mgl-c111f-employee-and-community-right-to-know
-- https://www.mass.gov/regulations/310-CMR-4300-site-selection-criteria-for-low-level-radioactive-waste-management-facilities
-- https://www.mass.gov/regulations/310-CMR-4600-certification-of-well-drillers-and-filing-of-well-completion-reports-0
-- https://www.mass.gov/regulations/310-CMR-6000-air-pollution-control-for-mobile-sources-0
-- https://www.mass.gov/regulations/310-CMR-700-air-pollution-control-0
-- https://www.mass.gov/regulations/314-CMR-1200-operation-maintenance-and-pretreatment-standards-for-wastewater-treatment-works-and-indirect-dischargers
-- https://www.mass.gov/regulations/314-CMR-1800-industrial-wastewater-holding-tank-and-container-construction-operation-and-record-keeping-requirements
-- https://www.mass.gov/regulations/314-CMR-1900-oil-spill-prevention-and-response-0
-- https://www.mass.gov/regulations/314-CMR-200-permit-procedures
-- https://www.mass.gov/regulations/314-CMR-2000-reclaimed-water-permit-program-and-standards
-- https://www.mass.gov/regulations/314-CMR-2100-massachusetts-watershed-permit-regulations
-- https://www.mass.gov/regulations/314-CMR-300-surface-water-discharge-permit-program
-- https://www.mass.gov/regulations/314-CMR-500-ground-water-discharge-permit-program
-- https://www.mass.gov/regulations/314-CMR-700-sewer-system-extension-and-connection-permit-program
-- https://www.mass.gov/regulations/314-CMR-900-401-water-quality-certification-for-discharge-of-dredged-or-fill-material-dredging-and-dredged-material-disposal-in-waters-of-the-united-states-within-the-commonwealth
-- https://www.mass.gov/regulations/333-CMR-1000-certification-and-licensing-of-pesticide-applicators
-- https://www.mass.gov/regulations/333-CMR-1100-rights-of-way-management
-- https://www.mass.gov/regulations/333-CMR-1200-protection-of-groundwater-sources-of-public-drinking-water-supplies-from-non-point-source-pesticide-contamination
-- https://www.mass.gov/regulations/333-CMR-1300-standards-for-application
-- https://www.mass.gov/regulations/333-CMR-200-general-information
-- https://www.mass.gov/regulations/333-CMR-300-rules-for-the-conduct-of-board-and-subcommittee-business
-- https://www.mass.gov/regulations/333-CMR-400-pesticide-advisory-councils
-- https://www.mass.gov/regulations/333-CMR-700-experimental-use-permits
-- https://www.mass.gov/regulations/333-CMR-800-registration-of-pesticide-products
-- https://www.mass.gov/regulations/345-CMR-100-low-level-radioactive-waste-management-plan
-- https://www.mass.gov/regulations/345-CMR-300-the-selection-of-operators
-- https://www.mass.gov/regulations/345-CMR-400-low-level-radioactive-waste-management-fund


def process (surface ground sewer reuse : Bool) : Prop :=
  surface ∨ ground ∨ sewer ∨ reuse

--@ 12704 12715 12717 | 四类许可的及时申请和已定申请费是独立门槛，漏付可成为拒发理由而不等于逾期 | 法定须办、无豁免、尚未发证，仅看这两关，及时性已外判
theorem feeAndFiling (s g c r timely paid : Bool) (h : process s g c r) :
    ((process s g c r ∧ ¬timely) ∨ (process s g c r ∧ ¬paid)) ↔
    ¬(timely ∧ paid) := by grind

def priorDraft (individual complete issue reuse : Bool) : Prop :=
  individual ∧ complete ∧ issue ∧ reuse

--@ 12707 12708 12709 | 完备的再生水个案暂拟准许时须备草案与事实表，申请人自费公告，撤回不倒消原触发 | 限新发个案，比较一般覆盖不走本个案分支，不推撤回后继续公示
theorem reuseProcess (one completed yes withdrawn : Bool) :
    let draft := priorDraft one completed yes true
    let sheet := draft ∧ True
    let notice := one ∧ yes ∧ draft
    (sheet ∧ notice ∧ ¬withdrawn) ↔
      (one ∧ completed ∧ yes ∧ ¬withdrawn) := by simp [priorDraft] <;> grind

def workDays (days : Nat) : Nat := days - (if days ≤ 2 then 0 else if days = 3 then 1 else 2)

--@ 12705 12709 12716 | 周三公告且总部工作日均开门，七日交副本至下周五，比假设的八日期限还迟一天 | 首日不计，九日内仅周末两日停工，无另定，八日系对照
theorem copyClock (d : Nat) (window : d ≤ 9) :
    (workDays d ≤ 7 ∧ 8 < d) ↔ d = 9 := by unfold workDays; split <;> (try split) <;> omega

--@ 12709 12710 12711 12712 | 同日发布征评和听证通知，开会及决定间至少留到两种征评底线和听证结束中较晚者 | 已决定举行，完整日偏移，无另延及休假，期满次日决定并公开答复重大意见
theorem decisionFloor (hearing issued answer : Nat) (rcra : Bool) :
    (30 ≤ hearing ∧ (if rcra then 45 else 30) < issued ∧ hearing < issued ∧ answer = issued) ↔
    (30 ≤ hearing ∧ max (if rcra then 45 else 30) hearing < issued ∧ answer = issued) := by omega

def openHearing (generalGround request publicInterest : Bool) : Prop :=
  (request ∧ ¬generalGround) ∨ publicInterest
def applicantAppeal (coverage aggrieved : Bool) (day : Nat) : Prop :=
  ¬coverage ∧ aggrieved ∧ 1 ≤ day ∧ day ≤ 30

--@ 12710 12711 12716 | 申请人请求可触发公众听证而其本人无权就获准覆盖申请裁决听证，地表水一般覆盖给出分离例 | 仅本人受损及时、未另申请个别许可，无公益启动，无第三人，不推一般许可证本身
theorem twoHearings (general ground : Bool) (day : Nat) (timely : 1 ≤ day ∧ day ≤ 30) :
    (openHearing (general && ground) true false ∧ ¬ applicantAppeal general true day) ↔
    (general ∧ ¬ ground) := by simp [openHearing,applicantAppeal,timely] <;> grind

--@ 12711 | EPA共同签发且已争议，整份新排放许可自动中止，其他案仅无争议且可分离部分通知三十日后生效 | 限个别地表许可、终局决定前、通知日不计，无假日调整
theorem severableTerm (fresh contested inseparable : Bool) (fromNotice : Nat) :
    ¬(fresh ∨ contested ∨ inseparable) ∧ 30 ≤ fromNotice ↔
      (¬fresh ∧ ¬contested ∧ ¬inseparable ∧ 30 ≤ fromNotice) := by grind

--@ 12705 12713 | 地下一般覆盖申请者可请求的许可内微调恰落在变更决定定义之外 | 只比修改类别；须受5章允许且不推出机关批准
theorem minorChange (minor allowed : Bool) :
    let requestOK := minor ∧ allowed
    let determination := ¬minor
    (requestOK → ¬determination) ∧ ((¬determination ∧ ¬requestOK) ↔ (minor ∧ ¬allowed)) := by grind

--@ 12714 | 对另索附件，只有非完备所需且提交即主张者通过保密程序入口，申请必需部分不得主张 | 排除许可或排放资料等独立拒绝项，资格非最终保密
theorem attachmentSecrecy (needed claimed : Bool) :
    let deny := needed = true
    let eligible := ¬needed ∧ claimed
    (¬deny ∧ ¬eligible) ↔ (¬needed ∧ ¬claimed) := by grind


--@ 12664 12669 12673 | 仅有明列排除设备的厂不触发工业预处理专门的执法延长，基础监测记录仍保留至少三年 | 假设同时属一般监测记录，其他设施都满足定义，执法在基础期内开始持续，机关未另延
theorem ongoingRecords (onlyExcluded pending : Bool) (years : Nat) :
    let special := ¬onlyExcluded ∧ pending
    ((years < 3 ∨ special) ∧ ¬ years < 3) ↔ (3 ≤ years ∧ ¬onlyExcluded ∧ pending) := by grind

--@ 12665 12670 12672 | 受72章约束的干洗店仍受超批准范围和危害性排放两项限制，71章照相处理者则免本章 | 固定入公有系统，不推其他法规许可；只看12.03(3)、12.08(1)
theorem dryCleaner (photo beyond harmful : Bool) :
    let scope := ¬photo
    let breach := (scope ∧ beyond) ∨ (scope ∧ harmful)
    (¬breach ∧ (beyond ∨ harmful)) ↔ (photo ∧ (beyond ∨ harmful)) := by grind

--@ 12666 | 同日邮戳送日常手册和列明计划，无列明答复时前者独享推定批准的窗口有三十日 | 经完整天数计算，终日届满，12.04(1)与(2)(c)4
theorem reviewGap (d : Nat) : ((90 ≤ d) ∧ ¬120 ≤ d) ↔ (90 ≤ d ∧ d - 90 < 30) := by omega

--@ 12668 12669 12674 | 机关指定方法结果进入必报月报时，逾期与不实提交是独立问题 | 方法由联邦规则或州另准，月报已签交，未另定日期或批准改期，真实含完整准确无误导
theorem signedRecord (federal alternative truthful : Bool) (day : Nat) :
    let accepted := federal ∨ alternative
    let clean := accepted ∧ day ≤ 10 ∧ truthful
    (accepted ∧ ¬clean ∧ truthful) ↔ ((federal ∨ alternative) ∧ truthful ∧ day ≥ 11) := by grind

--@ 12670 12671 | 制定预处理方案或另有工业源干扰或穿透且可能重发时须设特限，不能省略已请求通知者的个别通知及答复机会 | 仅此两款，固定请求者，其他技术条件外置
theorem localProcess (program interfere passThrough recur notify opportunity : Bool) :
    let need := program ∨ ((interfere ∨ passThrough) ∧ recur)
    (need ∧ ¬(notify ∧ opportunity) ∧ ¬recur) ↔
      (program ∧ ¬recur ∧ (¬notify ∨ ¬opportunity)) := by grind


def tankRule (exclusive direct safe carve compliant : Bool) : Prop :=
  exclusive ∧ direct ∧ safe ∧ ¬carve ∧ ¬compliant

--@ 12685 12686 12687 12694 | 仅用容器或移动罐免固定罐一次申报，即使适用本章留档；受另三项标准约束还须实际符合才走整章豁免 | 一般非生活非危险工业废水，专用直送场外，无渗滤液特别规定，排除其余申报例外
theorem noTankFiling (direct safe compliant onlyMobile : Bool) :
    let records := tankRule true direct safe false compliant
    let certify := records ∧ ¬onlyMobile
    (records ∧ ¬certify) ↔ (direct ∧ safe ∧ ¬compliant ∧ onlyMobile) := by
  simp [tankRule] <;> grind

--@ 12688 12690 12691 | 在容器、移动罐、地上固定罐三类中，前后两类同负指定标签义务，移动罐被排出容器定义 | 按互斥分类，非移动可携物为容器，只验18.06(6)、18.07(6)
theorem labelRoute (movable mobile label : Bool) (h : mobile → movable) :
    let container := movable ∧ ¬ mobile
    let above := ¬movable
    ((container → label) ∧ (above → label)) ↔ (mobile ∨ label) := by grind

--@ 12689 | 未接但接壤、容量足、单建筑、无其他例外，250英尺以内且接入成本至少多一半可申请书面豁免 | 新罐同一计量，非自动批准，无其他减轻理由
theorem hookup (feet tank extraCost : Nat) :
    (feet ≤ 250 ∧ 2 * (tank + extraCost) ≥ 3 * tank) ↔
    (feet < 251 ∧ extraCost ≥ (tank + 1) / 2) := by omega

--@ 12688 12692 12695 | 地下罐可申请特定设计豁免的三项要件全部满足也不取消退役后三十日书面通知 | 2002年11月15日起，部分地下即计，其他要求满足，通知内容齐全
theorem separateWaiver (below similar clear equivalent : Bool) (fileDay : Nat) :
    let request := below ∧ similar ∧ clear ∧ equivalent
    let due := below → fileDay ≤ 30
    (request ∧ ¬due) ↔ (below ∧ similar ∧ clear ∧ equivalent ∧ fileDay ≥ 31) := by grind

--@ 12693 12694 | 已完成一次申报的前手使继受人免重报，相关执法持续可使满三年出运档案仍须保存 | 固定罐收购后适用，执法基础期内已起且未决，排除计划批准等其他例外
theorem successorFiles (prior ongoing : Bool) (months : Nat) :
    let fileAgain := ¬prior
    let keep := months < 36 ∨ ongoing
    (¬fileAgain ∧ keep ∧ 36 ≤ months) ↔ (prior ∧ ongoing ∧ months ≥ 36) := by grind

--@ 12688 12694 | 新罐安装及证费收齐是两个六十日钟，均在末日提交且当日收齐时最迟第一百二十日届满可推定核准 | 非免报，2002年11月15日起新装，机关未及时书面通知缺陷
theorem certificateSpan (send receipt : Nat) (same : send = receipt) :
    (send ≤ 60 ↔ receipt + 60 ≤ 120) ∧ (send = 60 ↔ receipt + 60 = 120) := by omega

--@ 12698 12699 12702 | 原文的特别区域护航义务和州派船触发并非同集，自航排除前者，合同日期约束后者 | 仅历史规章条件模型，湾内且属特别区域，未另批、无紧急状况，须另查联邦法和州项目效力
theorem escortContract (barrels : Nat) (ownPower escorted active : Bool) :
    let required := 6000 ≤ barrels ∧ ¬ownPower
    let target := 6000 ≤ barrels ∧ ¬escorted
    (target ∧ active ∧ ¬required) ↔ (barrels ≥ 6000 ∧ ¬escorted ∧ active ∧ ownPower) := by grind

--@ 12700 12701 | 船主可通知和请求州引航，不等同于州承担合理费用，独立法定义务、船员兼任及已有护航均能排除给付 | 仅2010年1月22日起规章文义，固定项目运作、正常可提前、双重通知及正规申请，另查禁令与恢复
theorem pilotCost (barrels lead : Nat) (mandatory crew escort : Bool) :
    let request := barrels ≥ 6000 ∧ lead ≥ 24
    let payment := request ∧ ¬mandatory ∧ ¬crew ∧ ¬escort
    (request ∧ ¬payment) ↔ (barrels ≥ 6000 ∧ lead ≥ 24 ∧ (mandatory ∨ crew ∨ escort)) := by grind


def satellitePass (treatment conforms plan agreement : Bool) : Prop :=
  ¬treatment ∧ conforms ∧ plan ∧ agreement

--@ 12718 12719 12723 12724 12727 | 他方产水、无处理设施的分配系统可同时通过免证经营与代销两关，任一批准文件单独不够 | 固定合法用途与本章其他合规，仅卫星系统一路，无其他免证
theorem thirdParty (plan contract : Bool) :
    let exception := satellitePass false true plan contract
    let sale := True ∧ plan ∧ contract
    ((exception ∧ sale) ↔ (plan ∧ contract)) ∧
    ((plan ∨ contract) ∧ ¬exception ↔ plan ≠ contract) := by
  cases plan <;> cases contract <;> simp [satellitePass]

--@ 12720 12726 | 户外受保护区用途的特别保留须和独立水质否决并审，2009年3月20日前地下许可续期适用旧准则亦不排水质关 | 仅20.03(6)(a)已决定沿用或(b)书面路径已认定，无风暴径流，不能推出许可
theorem qualityOverride (oldRenew written waterBreach : Bool) :
    let locationBlock := ¬(oldRenew ∨ written)
    ((oldRenew ∨ written) ∧ (locationBlock ∨ waterBreach)) ↔
      ((oldRenew ∨ written) ∧ waterBreach) := by grind

--@ 12724 12726 | 暴雨径流灌溉缺防护不必然已有接触，免证和禁发之间有缺口 | 无其他法源路径，接触高污染潜势土地利用与暴露防护分判
theorem exposureGap (protectedFrom contact : Bool) (safe : protectedFrom → ¬contact) :
    ¬(protectedFrom ∧ contact) ∧ ((¬protectedFrom ∧ ¬contact) ↔ ¬(protectedFrom ∨ contact)) := by grind

--@ 12721 12722 | 公众可达场地的本地附加语言标志与禁用软管接口各自约束，英文标志不能替代两者 | 英文及其他要求具备，需要另一种当地语言
theorem publicAccess (accessible translated bib : Bool) :
    ((accessible → translated) ∧ (accessible → ¬bib)) ↔
    (¬accessible ∨ (translated ∧ ¬bib)) := by grind

--@ 12725 12734 | A类取得可接触公众的灌溉用途资格不代表持证人已获准用于该地点 | 固定本章许可、其他标准齐；许可范围与批准再用计划均须覆盖，不推免侵权
theorem siteScope (inPermit inPlan : Bool) :
    let authorized := True ∧ inPermit ∧ inPlan
    ((inPermit ∨ inPlan) ∧ ¬authorized) ↔ inPermit ≠ inPlan := by
  cases inPermit <;> cases inPlan <;> decide

--@ 12728 12729 12730 | 第三人灌溉用途需协议及工程报告内拟用分类，通常还需教育方案和年度实施报告安排 | 20章申请，排除经批5章地下吸收；其他内容、签章和通知已备
theorem irrigationPacket (third classStated education annual agreement : Bool) :
    let basic := classStated ∧ (third → agreement)
    let irrigation := basic ∧ education ∧ annual
    (basic ∧ ¬irrigation) ↔
      (classStated ∧ (¬third ∨ agreement) ∧ (¬education ∨ ¬annual)) := by grind

--@ 12727 12728 12733 | 许可证到期前180日完备送件且届满未处置可延续，恰缺需附的供水系统通知副本则不能依此延续 | 限20章续期，II区或临时保护区，无准缓，其他材料齐全
theorem copyContinuance (lead : Nat) (attached acted : Bool) :
    let timely := lead ≥ 180
    let continued := timely ∧ attached ∧ ¬acted
    (timely ∧ ¬acted ∧ ¬continued) ↔ (lead ≥ 180 ∧ ¬acted ∧ ¬attached) := by grind

--@ 12731 12736 | 私营主体事前书面许可承诺与许可证转让简化路径并行，拟议日前30日通知不等于拟议日生效 | 同意及书面承接齐全，机关确已批准，以通知为零日，系统交易严格在批准日后
theorem transferDay (proposed approval : Nat) :
    let advance := proposed ≥ 30
    let effective := approval
    (advance ∧ effective < proposed) ↔ (proposed ≥ max 30 (approval + 1)) := by omega

--@ 12732 12745 | 市镇其他有权签字人可签20章申请，不能仅靠该身份签流域申请，合格书面代理可签后者报告 | 代理含总体责任、授权已提交，申请人有约束权限
theorem signatureRoutes (principal ranked legalOther delegate : Bool) :
    let watershed := principal ∨ ranked
    let reuse := watershed ∨ legalOther
    let report := watershed ∨ delegate
    (reuse ∧ report ∧ ¬watershed) ↔ (¬principal ∧ ¬ranked ∧ legalOther ∧ delegate) := by grind


def EJ (neighIncome minority limited townIncome : Nat) (direct excluded : Bool) : Prop :=
  (neighIncome ≤ 65 ∨ 40 ≤ minority ∨ 25 ≤ limited ∨
    (25 ≤ minority ∧ townIncome ≤ 150) ∨ direct) ∧ ¬excluded

--@ 12739 12741 12749 | 25%至未满40%少数群体且无其余门槛时，市镇收入等于全州中位150%亦须加送专门媒体，151%则否 | 原渠道未专门服务，单一社区，无长官增删，收入及比例按整百分数，适用于许可与微量申请
theorem targetedPress (minority townIncome : Nat) (band : 25 ≤ minority ∧ minority < 40) :
    (EJ 96 minority 12 townIncome false false ∧ True) ↔ townIncome ≤ 150 := by
  simp [EJ] <;> omega

--@ 12739 12741 12749 | 已由专门媒体覆盖只消除加送，仍须翻译。未满足四项人口门槛也能由长官单列触发加送 | 仅对应规则的通知环节，有本地通行的另种语言且有英语能力受限人群，按翻译句独立要求
theorem languageNotChannel (served designated removed translated : Bool) :
    let extra := EJ 96 24 17 123 designated removed ∧ ¬served
    let incomplete := ¬translated ∨ extra
    (incomplete ∧ translated ↔ designated ∧ ¬removed ∧ ¬served ∧ translated) ∧
    (served ∧ ¬translated → incomplete) := by simp [EJ] <;> grind

def deMinimis (total baseline current : Nat) : Prop :=
  baseline * 100 ≤ 3 * total ∧ current * 100 ≤ 3 * total

--@ 12739 12749 | 以同一总量为分母，申请的基准负荷和更新负荷两门相当于对二者最大值设3%上限 | 主管机关证据充足，第1、2款其余条件满足，非批准后持续资格
theorem loadPair (total original revised : Nat) :
    deMinimis total original revised ↔ max original revised ≤ (3 * total) / 100 := by
  unfold deMinimis; omega

def mandatoryEnd (approved assessed : Nat) (sufficient : Bool) : Prop := sufficient ∧ approved < assessed

--@ 12739 12749 | 两条单独负荷门互不蕴含。已批后充分评估确认增加，即便仍低于3%也终止 | 固定总量1000，比较申请阶段与批准后控制措施计入后的不同阶段，无另行终止
theorem ongoingIncrease :
    ¬deMinimis 1000 31 29 ∧ ¬deMinimis 1000 28 31 ∧
    deMinimis 1000 27 28 ∧ deMinimis 1000 27 29 ∧ mandatoryEnd 28 29 true ∧
    ¬mandatoryEnd 28 28 true := by
  unfold deMinimis mandatoryEnd; decide

--@ 12740 12741 12743 | 两地联合申请须有可执行协议；普通公告至少60日而重大修改征评限30日 | 两地同流域、协议涵盖份额与协调资金，修改指期限有实质改变，未作不同认定，无展期
theorem participationWindow (agreement : Bool) (days : Nat) :
    let original := agreement ∧ 60 ≤ days
    let modified := agreement ∧ days = 30
    ((original ∨ modified) ∧ days < 60) ↔ (agreement ∧ days = 30) := by grind

--@ 12741 12743 12748 | 仅在第31至60天寄达意见的受损第三人，普通案可据意见取得申请听证入口，重大修改案则不能 | 普通征评恰60日，修改30日，无证言和不可预见例外，决定后21日内申请，其他资格满足
theorem commentAppeal (comment request : Nat) (positive : comment ≥ 1) :
    let challenge := fun cap : Nat => comment ≤ cap ∧ 1 ≤ request ∧ request ≤ 21
    (challenge 60 ∧ ¬challenge 30) ↔
      (31 ≤ comment ∧ comment ≤ 60 ∧ request ≥ 1 ∧ request ≤ 21) := by omega

--@ 12738 12743 12744 | 旧流域许可仍约束，按时完备申请且无过错延误可续效，尚不满足必要减量则不得批续 | 固定旧证条款一致，已届满、机关未裁且无撤销，持续到裁准驳回为止
theorem continuationNotRenewal (months : Nat) (complete fault adequate : Bool) :
    let continues := months ≥ 6 ∧ complete ∧ ¬fault
    let barred := ¬adequate
    (continues ∧ barred) ↔ (5 < months ∧ complete ∧ ¬fault ∧ ¬adequate) := by grind

--@ 12742 12745 12746 | 流域许可按年监测结果已由有权人签报不免除不实陈述责任，未履监测也独立成违例 | 无另定周期，材料完整性含准确与无误导，仅列三项违反
theorem reportingVariants (monitored filed validSign accurate : Bool) :
    let delivered := filed ∧ validSign
    let breach := ¬monitored ∨ ¬filed ∨ (filed ∧ ¬accurate)
    (delivered ∧ breach) ↔ (filed ∧ validSign ∧ (¬monitored ∨ ¬accurate)) := by grind


--@ 12752 12754 12757 | 正常运输附带船舶污水免证不能外推到海上贮存用途，非豁免排口有证仍要书面核准 | 排除垃圾等另项，同一船舶改作贮存，原运输排放豁免与改后新增排口分别判断，限州规则
theorem vesselAndOutlet (transport otherExclusion permit written : Bool) :
    let vesselExempt := transport ∧ ¬otherExclusion
    let outletApproved := permit ∧ written
    (vesselExempt ∧ permit ∧ ¬outletApproved) ↔ (transport ∧ ¬otherExclusion ∧ permit ∧ ¬written) := by grind

--@ 12755 12758 12788 | 未按期重发的一般许可证下，个人既有地表许可延续规则不替代一般覆盖申请，逾期请求地表与地下均仅有裁量入口 | 新申请无先前覆盖，地下许可行政延续且须其余条件，假设地表另无障碍
theorem lateGeneral (late allTerms writtenSurface grantedGround : Bool) :
    let s := late ∧ writtenSurface
    let g := late ∧ allTerms ∧ grantedGround
    (g ∧ ¬s) ↔ (late ∧ allTerms ∧ grantedGround ∧ ¬writtenSurface) := by grind

--@ 12756 12767 12791 | 地表申请无401证可由豁免排除此门，既有地表和地下许可都不容许违反地表标准 | 须认证案，已认定许可活动造成违反，地表无一般许可特例；不比较独立贡献测试
theorem certificationBoundary (certificate waived breach : Bool) :
    let block := ¬(certificate ∨ waived)
    let postOK := ¬breach
    (¬certificate ∧ ¬block ∧ ¬postOK) ↔ (¬certificate ∧ waived ∧ breach) := by grind

--@ 12759 12761 | 非公有处理系统的温度变通续请在水质标准或指定联邦根据时可迟至征评末，所需资料取决于机关另索 | 原许可申请按时，另索内容均已交或尚缺，不推变通必准
theorem varianceRenewal (standard federal together byClose asked supplied : Bool) :
    let inTime := together ∨ ((standard ∨ federal) ∧ byClose)
    let filing := inTime ∧ (asked → supplied)
    (filing ∧ ¬together ∧ ¬supplied) ↔
      ((standard ∨ federal) ∧ byClose ∧ ¬asked ∧ ¬together ∧ ¬supplied) := by grind

--@ 12762 12787 12802 | 不误最终期限的中间日期改动，121天起超出地表和地下许可微调门，接管条款未设同一上限 | 持证人同意，其余条件满足，限列举微调，不推机关必须准许
theorem deadlineChange (delay : Nat) (consent finalOK : Bool) :
    let sewer := consent ∧ finalOK
    let other := sewer ∧ delay ≤ 120
    (sewer ∧ ¬other) ↔ (consent ∧ finalOK ∧ delay ≥ 121) := by grind

--@ 12763 12787 12803 | 交齐各自书面协议并提前30日通知，接管转让门通过而地表自动和地下简化转让同时失败的条件 | 非特殊设施的个别证，机关已通知拟改地表证、地下明确书面批准各独立，非合一许可
theorem transferMatrix (advance : Nat) (intent groundApproval : Bool) :
    let sewer := 30 ≤ advance
    let surface := sewer ∧ ¬intent
    let ground := sewer ∧ groundApproval
    (sewer ∧ ¬surface ∧ ¬ground) ↔ (30 ≤ advance ∧ intent ∧ ¬groundApproval) := by grind

--@ 12764 12789 12804 | 市镇有权雇员签地下许可申请与接管申请的共同条件比地表宽，非主管非最高民选者还需总体运行责任 | 三者均按申请书，非报告；已授权且有法定签字权与否分别输入
theorem employeeSigner (chief elected authorized overall : Bool) :
    let surface := chief ∨ elected
    let ground := surface ∨ authorized
    let sewer := surface ∨ (authorized ∧ overall)
    (ground ∧ sewer ∧ ¬surface) ↔ (¬chief ∧ ¬elected ∧ authorized ∧ overall) := by grind

--@ 12758 12759 12782 12784 12799 12800 | 相同到期日的三项个别证，完备续请只延续接管证的提前天数恰为90到179 | 均在到期时未处置，无另核迟报，地表非一般许可、地下未另走意向，固定同时报送
theorem renewalVector (advance : Nat) :
    let s := 180 ≤ advance
    let g := 180 ≤ advance
    let c := 90 ≤ advance
    (¬s ∧ ¬g ∧ c) ↔ (90 ≤ advance ∧ advance < 180) := by omega

--@ 12775 12777 12778 12783 12784 12792 | 直接与可合理预见间接地下排放均能触发申请；未获申请前授权又逾期不能用迟交当然补正 | 非豁免新拟活动，5.09(2)及机关另定排除，时限已过，未按时另取得一般覆盖
theorem beforeFiling (direct expected permission timely : Bool) :
    let regulated := direct ∨ expected
    let lateBreach := regulated ∧ ¬timely
    let barredNow := regulated ∧ ¬permission
    (lateBreach ∧ barredNow) ↔ ((direct ∨ expected) ∧ ¬timely ∧ ¬permission) := by grind

--@ 12777 12779 | 同量设计实收在1万至未满1.5万间，只在普通地区出现运行维护免证但新建不免的分离 | 仅5.05(1)(a)(b)，Title 5全部合规，敏感区或A区合并，排除1.5万端点
theorem existingOnly (d : Nat) (sensitive : Bool) (bound : d < 15000) :
    let construct := d < 10000
    let operate := construct ∨ (10000 ≤ d ∧ d < 15000 ∧ ¬sensitive)
    (operate ∧ ¬construct) ↔ (d ≥ 10000 ∧ ¬sensitive) := by grind

--@ 12776 12780 12790 | II区含工业废水的私营设施，单一责任实体和申请证明确已具备仍遇禁发；合规公营仅免该项 | 固定两类设施均在区内，公有已实施联邦认可方案为参数，其他禁发不在结论内
theorem noCure (privatePlant pretreatment single certified : Bool) :
    let bar := privatePlant ∨ (¬privatePlant ∧ ¬pretreatment)
    let dossier := privatePlant → single ∧ certified
    (bar ∧ dossier ∧ pretreatment) ↔ (privatePlant ∧ pretreatment ∧ single ∧ certified) := by grind

--@ 12781 12782 12788 | 地下旧个别许可改走一般覆盖，另被令改报且误新期限则不续效，新覆盖本身也不含个别证的再生水特别授权 | 意向书原先完备及时，到期未另处置，固定许可范围齐全，分开比较原证续效与后来覆盖范围
theorem redirectedCoverage (ordered timelyReplacement generalLater : Bool) :
    let originalContinues := ordered → timelyReplacement
    let reuseByLater := ¬generalLater
    (¬originalContinues ∧ ¬reuseByLater) ↔ (ordered ∧ ¬timelyReplacement ∧ generalLater) := by grind

--@ 12786 | 2009年3月20日前第三类地下水的既有授权未必挡住更严要求，超过旧量即出现裁量入口 | 固定无其他变化，仅比较原授权与增量，未涵其他裁量路径
theorem priorClass (prior : Bool) (amount cap : Nat) :
    let discretion := ¬prior ∨ cap < amount
    (¬discretion ↔ (prior ∧ amount ≤ cap)) ∧
      (prior ∧ discretion ↔ prior ∧ amount ≥ cap + 1) := by grind

--@ 12794 12795 12796 12805 | SIC 2000至3999制造业，非EPA认可预处理公有厂日量大于25000，既有证并不当然免续 | 固定2014年4月25日已有证，地方许可合规及12章合规合并，按(h)但书适用该类，机关另行要求优先
theorem grandfatherSewer (flow : Nat) (approved localOK changed overrideOrder : Bool) :
    let classTrigger := 25000 < flow ∧ ¬approved
    let excused := classTrigger ∧ localOK ∧ ¬changed ∧ ¬overrideOrder
    (classTrigger ∧ ¬excused) ↔
      (flow ≥ 25001 ∧ ¬approved ∧ (¬localOK ∨ changed ∨ overrideOrder)) := by grind

--@ 12797 12798 | 总量和工业量均不超且无未批新增源可免另申请，仍不得导致未经许可的溢流 | 无证上另定，其他连接条件满足，比较许可范围和系统所有者禁令
theorem withinFlow (used extraFlow capacity : Nat) (industrialOK newSource overflow : Bool) :
    let noFiling := used + extraFlow ≤ capacity ∧ industrialOK ∧ ¬newSource
    (noFiling ∧ overflow) ↔ (used ≤ capacity ∧ extraFlow ≤ capacity - used ∧ industrialOK ∧ ¬newSource ∧ overflow) := by grind



--@ 12814 12816 12817 | 一般联邦许可范围内，湿地损失5000平方英尺整未过面积门，但特殊资源水域可独立触发 | 非试验，生态恢复例外已完整外判，填挖仅限本州美国水域和相应州法，其余触发均无
theorem independentLoss (loss : Nat) (restoration special : Bool) :
    let byArea := 5000 < loss ∧ ¬restoration
    let mustFile := byArea ∨ special
    (loss ≤ 5000 ∧ mustFile) ↔ (loss ≤ 5000 ∧ special) := by grind

def affected (differentKind differentExtent protectedInterest : Bool) :=
  (differentKind ∨ differentExtent) ∧ protectedInterest

--@ 12815 12818 12822 12823 | 及时书面评论者会获副本，但个人仅受与公众同质同量影响时评论和及时申诉不足以确立其受损资格 | 固定非业主非申请人，不用团体路径，均在公告21日评论期内，决定后依法付费挂号
theorem copyWithoutStanding (kind degree interest : Bool) (postmark : Nat) (day : 1 ≤ postmark ∧ postmark ≤ 21) :
    let standing := affected kind degree interest
    let heard := standing ∧ 1 ≤ postmark ∧ postmark ≤ 21
    (¬heard ↔ ((¬kind ∧ ¬degree) ∨ ¬interest)) := by simp [affected] <;> grind

--@ 12818 12823 | 十人组一名成员及时书面评论即足该关；未评者须有公告时不显见的重大范围或影响变化所生新实质问题 | 至少十名可选含评论者十人，其他程序具备；仅比较评论与例外门
theorem tenCitizens (members responses : Nat) (newIssue changed unseen : Bool) :
    let qualified := 10 ≤ members ∧ (0 < responses ∨ (newIssue ∧ changed ∧ unseen))
    (qualified ∧ responses = 0) ↔
      (members ≥ 10 ∧ responses = 0 ∧ newIssue ∧ changed ∧ unseen) := by grind

--@ 12819 12821 12822 | 可行且影响更低并无其他重大后果的替代方案会阻却通常认证，压倒公益或防无偿征收仍需已提全部合理措施才入变通 | 单一替代，推定及反证已处理，机关有裁量；不证明获准
theorem varianceWindow (feasible lower otherHarm measures compelling taking : Bool) :
    let block := feasible ∧ lower ∧ ¬otherHarm
    let possible := measures ∧ (compelling ∨ taking)
    (block ∧ possible ∧ ¬compelling) ↔
      (feasible ∧ lower ∧ ¬otherHarm ∧ measures ∧ taking ∧ ¬compelling) := by grind

--@ 12822 12824 | 合并文件中401与湿地令、91章审批三选二时，非依水用途不可能仅后两项，故违反其中401仍进执法条款 | 已发含两种批准，91章限依水；不评价独立文书执法
theorem combinedScope (cert wetlands waterways waterUse : Bool)
    (pair : (cert ∧ wetlands) ∨ (cert ∧ waterways) ∨ (wetlands ∧ waterways))
    (restriction : waterways → waterUse) (dry : ¬waterUse) :
    cert ∧ wetlands ∧ ¬waterways := by grind

--@ 12825 | 通常紧急通道已有机关事前同意亦不得在未书面批准延长时越过30日，其他许可仍独立 | 限9.12(2)非即时响应，紧迫威胁及必要性已认定，延长已覆盖计划日
theorem emergencyCeiling (days : Nat) (prior extension otherOK : Bool) :
    (prior ∧ otherOK ∧ (days ≤ 30 ∨ extension) ∧ days > 30) ↔
    (prior ∧ otherOK ∧ extension ∧ days ≥ 31) := by grind

--@ 12826 | 分割项目1995年3月1日前提出意向并获最终令，规划机关两种处理都可通往1983实体标准而不带入修订9.06至9.10 | 固定实质吻合方案，未触发时须再看2008年1月2日申请分界
theorem subdivision (early finalOrder approved noNeed before2008 : Bool) :
    let special := early ∧ finalOrder ∧ (approved ∨ noNeed)
    let regularOld := ¬special ∧ before2008
    (¬special ∧ ¬regularOld) ↔ (¬before2008 ∧ (¬early ∨ ¬finalOrder ∨ (¬approved ∧ ¬noNeed))) := by grind


def ordinary (quorum attending yes : Nat) : Prop :=
  quorum ≤ attending ∧ attending < 2 * yes

def ruleVote (occupied attending yes : Nat) : Prop :=
  7 ≤ attending ∧ occupied < 2 * yes

--@ 13306 13310 13311 | 满编十三人的委员会，普通案过而制订规章未过，恰为到会足七且赞成过出席半数但至多六 | 全体在职，表决可弃权，正式集会议而非现场视察；既有记录和唱名要求已履行
theorem majorityGap (present yes : Nat) (seats : present ≤ 13) :
    (ordinary 7 present yes ∧ ¬ruleVote 13 present yes) ↔
    (present ≥ 7 ∧ yes ≥ 4 ∧ yes ≤ 6 ∧ 2 * yes > present ∧ present ≤ 11) := by
  unfold ordinary ruleVote; omega

--@ 13310 13311 | 固定赞成票和原出席人数，多一名弃权者可使普通案失去多数却绝不改变已足额会议的规章门 | 委员会，新增者原已在职，七人起到会，现场计人，非小组
theorem extraAbstention (present yes total : Nat) (q : 7 ≤ present) :
    ((ordinary 7 present yes ∧ ¬ordinary 7 (present+1) yes) ↔ 2 * yes = present + 1) ∧
    (ruleVote total present yes ↔ ruleVote total (present+1) yes) := by
  unfold ordinary ruleVote; omega

--@ 13307 13308 13312 13313 | 授权担任主席并不当然授权委员代表委员会，更不移走听证程序的终局责任 | 农业主管指定委员，提名有效且未暂止；分别看一般或明示职责、正式对外许可及可转授事项
theorem mandateLimits (general explicitTask finalDecision authorized : Bool) :
    let remit := general ∨ explicitTask
    let canAssign := remit ∧ ¬finalDecision
    (remit ∧ ¬canAssign ∧ ¬authorized) ↔
      ((general ∨ explicitTask) ∧ finalDecision ∧ ¬authorized) := by grind

--@ 13304 | 咨询申请收件后90日应答是否愿出意见，及时答应而后撤回不等于已有意见副本可索 | 限合格申请，第三人已请求并付合理费，未出具前撤回；不存在意见拘束力
theorem advisoryResponse (d : Nat) (promised rescinded issued : Bool) (h : rescinded → ¬issued) :
    let timely := d ≤ 90
    (timely ∧ promised ∧ rescinded → ¬issued) ∧
    (timely ∧ promised ∧ issued → d < 91 ∧ ¬rescinded) := by grind

--@ 13303 13315 13316 13318 13268 | 同人数路权顾问小组成员请求可触发而经销商顾问会未触发，缺持照成员或书面要件 | 比较两组同人数请求人，路权组均为成员，前者另查两名依法受任的持照者，按通常定义；无主席召集和部门请求，后者年度会已开，仅按条文明示，排除另订程序
theorem writtenCouncil (members : Nat) (licensedAppointees written : Bool) :
    let council := members ≥ 2 ∧ licensedAppointees ∧ written
    let panel := members ≥ 2
    (panel ∧ ¬council) ↔ (2 ≤ members ∧ (¬licensedAppointees ∨ ¬written)) := by grind

--@ 13243 13247 | 一般用途的定义保留其他限制，受雇用在双方均无权属控制的地块时未认证者仍入执照门 | 固定有偿使用或监督，依10.06判本项，不推其余场景免照
theorem controlledLand (owned controlled employerOwned employerControls : Bool) :
    let self := owned ∨ controlled
    let firm := employerOwned ∨ employerControls
    (¬self ∧ ¬firm) ↔ (¬owned ∧ ¬controlled ∧ ¬employerOwned ∧ ¬employerControls) := by grind

--@ 13244 13245 13249 | 商业类别认证同时看考试日年龄、经历或准替代、笔试和必要时实测 | 本州普通初证，单一受限类别，笔试按通用及分项标准，其他条件满足，仅必要条件
theorem commercialGate (age experience : Nat) (alternate theory practicalNeeded performance : Bool) :
    let exam := theory ∧ (practicalNeeded → performance)
    let prerequisites := age ≥ 18 ∧ (experience ≥ 2 ∨ alternate) ∧ exam
    (prerequisites ∧ experience < 2 ∧ ¬performance) ↔
      (age ≥ 18 ∧ experience < 2 ∧ alternate ∧ theory ∧ ¬practicalNeeded ∧ ¬performance) := by grind

--@ 13246 13255 | 私人农业生产者在他人地仅互换劳务仍入认证范围，三年档案与重大事件知悉后48小时上限并行 | 依法已经认证，受限类别、符合记录事件，立即报告不得拖至上限；费用输入只区分额外报酬
theorem exchangeServices (extra : Bool) (months hours : Nat) :
    let withinClass := ¬extra
    let retain := months < 36
    (withinClass ∧ retain ∧ ¬(hours ≤ 48)) ↔ (¬extra ∧ months ≤ 35 ∧ hours ≥ 49) := by grind

--@ 13249 13252 13253 | 联邦及外州认可均须标准不低，外州另看互惠、证明和非考试要件；认可均属裁量 | 分别假定合格联邦雇员及有效外州证，同标准输入，未获联邦路径仍可循普通程序
theorem reciprocity (standard reciprocityOK documentation fees : Bool) :
    let federal := standard = true
    let outOfState := standard ∧ reciprocityOK ∧ documentation ∧ fees
    (federal ∧ ¬outOfState) ↔ (standard ∧ (¬reciprocityOK ∨ ¬documentation ∨ ¬fees)) := by grind

--@ 13249 13250 13251 | 原证有效时已付费续办，续效至届满90日或机关通知之早者；并未免除暂停期间的资格限制 | 经过天数，通知日为相对届满后日期，无其他变更；仅旧证且须携证
theorem carryThrough (d decision : Nat) (suspended carried : Bool) :
    let continuing := d < min 90 decision
    let usable := continuing ∧ ¬suspended ∧ carried
    (continuing ∧ ¬usable) ↔ (d < 90 ∧ d < decision ∧ (suspended ∨ ¬carried)) := by grind

--@ 13251 13254 | 雇主净资产整百万不能走资产裁量豁免，保障缺额仍可触发听证后措施 | 非政府雇员，州代理及两份书面材料已备，无其他豁免，已通知并给机会，许可非自动处分
theorem liabilityThreshold (assets : Nat) (waived deficient : Bool) (valid : waived → 1000000 < assets) :
    let cause := deficient ∧ ¬waived
    (assets ≤ 1000000 ∧ cause) ↔ (assets ≤ 1000000 ∧ deficient) := by grind

--@ 13255 13257 | 重大事故漏即时报告且逾48小时，即使年度汇总和保存记录已完成仍在处罚规范射程内 | 固定已知悉的法定重大事件，仅认违反，不推出犯罪或具体处罚
theorem missedReport (hours : Nat) (annual records : Bool) :
    let violation := hours > 48 ∨ ¬annual ∨ ¬records
    (annual ∧ records ∧ violation) ↔ (hours ≥ 49 ∧ annual ∧ records) := by grind

--@ 13256 13277 13328 13337 29197 | 听证21日用决定日起算或收件日起算，若晚收，相同申请日在两种文义下恰差一个平移区间 | 12.09决定日起书面到达、8.08收决定起，10.15和7.10未明起算；法定上限且未另缩短，非同一决定
theorem receiptShift (lag filed : Nat) (after : lag < filed) :
    let fromDecision := filed ≤ 21
    let fromReceipt := filed - lag ≤ 21
    (fromReceipt ∧ ¬fromDecision) ↔ (max lag 21 < filed ∧ filed ≤ lag + 21) := by omega


--@ 13259 13260 13262 13263 | 五年总计划及附随湿地界定有效不替代当年获准的年度计划，前者期满亦不能仅凭后者继续 | 已有总计划和对应界定，无修改撤销，以完整年经过，年度内容及主体另审
theorem planContinuity (elapsed : Nat) (yearly : Bool) :
    let plan := elapsed < 5
    let boundary := plan
    let documents := boundary ∧ plan ∧ yearly
    (boundary ∧ ¬documents ↔ elapsed ≤ 4 ∧ ¬yearly) ∧
    (elapsed ≥ 5 → ¬documents) := by grind

--@ 13263 13264 | 征评从刊登且各市镇收件后开始；合并通知有21日提前量仍可能未满45日征评窗口 | YOP已足90日提前报送，最迟收件与刊登之较迟日为起算，原案无修改且已选定日期，尚须审批，报纸另计
theorem concurrentNotice (publication lastReceipt proposed : Nat) :
    let both := max publication lastReceipt
    (publication + 21 ≤ proposed ∧ proposed < both + 45) ↔
      (publication + 21 ≤ proposed ∧ (proposed < publication + 45 ∨ proposed < lastReceipt + 45)) := by omega

--@ 13260 13264 13265 13267 | YOP书面暂停即阻断旧批准路径，21日内未请求听证且有认定事由只开启后续裁量 | 书面已向双方送达，拟继续按原批准实施，其他通知包括报纸已满足，不断言具体刑罚
theorem suspendFirst (days : Nat) (suspended challenge cause : Bool) :
    let blocked := suspended = true
    let further := blocked ∧ days > 21 ∧ ¬challenge ∧ cause
    (blocked ∧ ¬further) ↔ (suspended ∧ (days ≤ 21 ∨ challenge ∨ ¬cause)) := by grind

--@ 13270 13271 13275 13278 | 1992年1月1日起，主补给区名录活动的年度报告例外须兼有室内标示与专属室内事实 | 已核名录非其他排除，已有II区核定，地址清单替代不消灭年度报告
theorem annualReturn (year : Nat) (inside labelled exclusiveUse : Bool) :
    let listedScope := 1992 ≤ year ∧ inside
    let required := listedScope ∧ ¬(labelled ∧ exclusiveUse)
    (required ∧ labelled) ↔ (1992 ≤ year ∧ inside ∧ labelled ∧ ¬exclusiveUse) := by grind

--@ 13273 13274 13277 | 计划变更或续期须送审，材料虚假可致书面撤改，受损人书面听证请求看决定后21日收件 | 已准旧计划，依12.04提供的材料已认定，假设实际作出不利决定，排除其他事由
theorem revisedPlan (renew amend falsehood written : Bool) (delay : Nat) :
    let submitted := renew ∨ amend
    let ground := submitted ∧ falsehood
    let window := written ∧ delay ≤ 21
    (ground ∧ ¬window) ↔ ((renew ∨ amend) ∧ falsehood ∧ (¬written ∨ delay ≥ 22)) := by grind

--@ 13279 13282 13288 | 非农业公共滋扰空中项目属广域，合同采购人在邻地公告环节与申请人的广域公告并行，时间窗可以相交也可错开 | 分别报纸及主体等条件另核，均提前2至10日，比较两拟定日期能否共用刊登日
theorem newspapers (first second : Nat) (prior : 10 ≤ first) (ordered : first ≤ second) :
    (∃ pub : Nat, pub+2 ≤ first ∧ first ≤ pub+10 ∧ pub+2 ≤ second ∧ second ≤ pub+10) ↔
    second ≤ first + 8 := by
  constructor
  · rintro ⟨p,h⟩; omega
  · intro h; exact ⟨first-2,by omega⟩

--@ 13279 13284 13287 | 同次住宅草坪与临界树木合同续订，两项书面说明均须事先，草坪另在续订时提供请求预告机会 | 商业合同同一采购人，邻人通知的建议不等于此处有直接通知令
theorem contractDisclosures (turfLetter treeLetter opportunity : Bool) :
    let before := turfLetter ∧ treeLetter
    let renewal := turfLetter ∧ opportunity ∧ treeLetter
    (before ∧ ¬renewal) ↔ (turfLetter ∧ treeLetter ∧ ¬opportunity) := by grind

--@ 13286 13289 | 学校室内项目，2000年11月1日起儿童保护规定与按请求预通知的普通条款分别核查 | 非13.08(1)(b)排除，合法可进入者请求，另项更严要求不减损；比较48至168小时窗
theorem schoolRequest (hours : Nat) (specialOK requested : Bool) :
    let ordinaryOK := requested → (48 ≤ hours ∧ hours ≤ 168)
    (specialOK ∧ ¬ordinaryOK) ↔ (specialOK ∧ requested ∧ (hours < 48 ∨ hours > 168)) := by grind

--@ 13321 13330 13332 | 完全符合第7章的用途可排出8.01的一般登记禁止，仍能触发8.03个别审查 | 固定已核州许可用途并有登记审查案件，区分禁止和行政审查，非操作授权
theorem reviewVersusBan (ordinaryRegistration approvedExperiment separateGround : Bool) :
    let ban := ¬ordinaryRegistration ∧ ¬approvedExperiment
    let review := separateGround ∨ approvedExperiment
    (¬ordinaryRegistration ∧ ¬ban ∧ review) ↔ (¬ordinaryRegistration ∧ approvedExperiment) := by grind

--@ 13322 13324 13325 | 认定环境风险或不胜任任一即须拒，90日作决定和收件30日纠正为相继时钟，不是发证时限 | 限列明拒绝，材料程序已过，决定当日收件、已指明纠正项；证件尚须验证
theorem denialClock (risk unqualified : Bool) (decision response : Nat) :
    let mandatory := risk ∨ unqualified
    let onTime := decision ≤ 90 ∧ response ≤ decision + 30
    (mandatory ∧ onTime → response ≤ 120) ∧
    (mandatory ∧ onTime ∧ response = 120 → decision = 90) := by grind

--@ 13326 13328 | 调查中暂停上限10日不等于受损者听证请求21日，届满仍在申请窗口 | 同起日，假定仅临时暂停，未另行撤改，另核起算与机关
theorem interimWindow (d : Nat) :
    (¬d ≤ 10 ∧ d ≤ 21) ↔ (11 ≤ d ∧ d - 11 ≤ 10) := by omega

--@ 13320 13327 13329 | 已获证申请人六个月内交终报仍不能补足不利迹象立即报告，两种遗漏均可进入责任规范 | 结束与到期同日、已知迹象，单位月，立即性独立输入，非判具体处罚
theorem dualReport (months : Nat) (immediate : Bool) :
    let complied := months ≤ 6 ∧ immediate
    let breach := months > 6 ∨ ¬immediate
    (breach ↔ ¬complied) ∧ ((breach ∧ months ≤ 6) ↔ (¬immediate ∧ months ≤ 6)) := by grind

--@ 13331 13333 13335 | 已获联邦非限制登记的项目，州申请欠缺退回尚非拒登；正式拒登进入公开名单并排除通常一般分类 | 单独审查，未另归限制或州限，只有最终拒登与完整审查阶段对比
theorem registryVisibility (complete denied reclassified : Bool) (h : denied → complete) :
    let returned := ¬complete
    let publishDenied := denied = true
    let ordinaryClass := complete ∧ ¬denied ∧ ¬reclassified
    (returned → ¬publishDenied) ∧
    (complete ∧ ¬ordinaryClass ∧ ¬publishDenied ↔ complete ∧ ¬denied ∧ reclassified) := by grind

--@ 13330 13335 13338 | 名单公开联邦准而州拒的项目不产生购买许可，违反州登记禁令仍进入处罚条款 | 普通成品、非实验，固定完成购买，罚额及主观要件未判
theorem listedRefusal (epa ma refused : Bool) (consistent : refused → ¬ma) :
    let posted := epa ∧ refused
    let violation := epa ∧ ¬ma
    (posted → violation) ∧ (violation ∧ ¬posted ↔ epa ∧ ¬ma ∧ ¬refused) := by grind

--@ 13336 13337 29197 | 注册暂停后第8至21日，向小组提交七日说明请求已过时，向委员会申请裁决仍落在规章窗口 | 同日收件，注册人为受损人，法定通知未缩期，不判断穷尽或停止执行
theorem twoForums (day : Nat) :
    let committee := 1 ≤ day ∧ day ≤ 7
    let board := 1 ≤ day ∧ day ≤ 21
    (board ∧ ¬committee) ↔ (day ≥ 8 ∧ day < 22) := by omega

--@ 13336 13337 | 注册人第7日请求小组听取说明，该小组再有7日提供机会，最迟日仍早于委员会请求末日一周 | 以请求日即收件，均为自然日且无假日调整，未假设暂停或另行起算
theorem forumSlack (sent heard : Nat) (r : sent ≤ 7) (s : heard ≤ sent + 7) :
    7 ≤ 21 - heard ∧ (21 - heard = 7 ↔ sent = 7 ∧ heard = 14) := by omega


def dphName (after exercised contrary namedDuty : Bool) : Prop :=
  after ∧ exercised ∧ ¬contrary ∧ namedDuty

--@ 31987 13350 13351 | 原管理委员会法名仍在定义中，2002年第184章199节使旧规划职权文书转指卫生部，但有明确反意者不在默认承继内 | 限生效前即行使且名称关联该职责；撤销另定，不推未转移即恢复旧机关
theorem succession (after exercised contrary : Bool) :
    let statuteRef := dphName after exercised contrary true
    let ruleRef := dphName after exercised contrary true
    ((statuteRef ∧ ruleRef) ↔ (after ∧ exercised ∧ ¬contrary)) ∧
    (contrary → ¬ruleRef) := by simp [dphName] <;> grind

--@ 13352 13353 13388 | 通过旧管理计划年度复核不能免修改前听证，实施研究同时属申请人提交材料时另有公开条文 | 历史规则，排除公共记录保密例外，研究已交，年审完成，咨询意见均可行
theorem annualVersusAmend (amend repeal heard studyDisclosed involvement : Bool) :
    let amendmentOK := (amend ∨ repeal) → heard
    let transparency := studyDisclosed ∧ involvement
    (transparency ∧ ¬amendmentOK) ↔
      (studyDisclosed ∧ involvement ∧ (amend ∨ repeal) ∧ ¬heard) := by grind

--@ 13354 13355 | 旧许可证变更申请的计划一致性门与一般豁免的四项合取不同，选址标准不因满足四项可豁免 | 历史持证日1987年12月8日已满足，未实授任何豁免，限申请和裁量门
theorem noGeneralOverride (consistent safe publicInterest replacement lawful criteria : Bool) :
    let eligible := consistent = true
    let waivable := ¬criteria ∧ safe ∧ publicInterest ∧ replacement ∧ lawful
    (eligible ∧ ¬waivable) ↔
      (consistent ∧ (criteria ∨ ¬safe ∨ ¬publicInterest ∨ ¬replacement ∨ ¬lawful)) := by grind

--@ 13368 13369 13371 13372 | 旧计划未来十年需求可过需求前置，但集中贮存仍须另有不满意认定，处置分支另比较规模选项 | 贮存需求参数化并特列旧认定，处置已有需求，计划通过和其他规章均备，复核限州内外长短期路径，选项比较为输入，非现行票数或事实
theorem capacityReview (reviewed finding storageChoices disposalChoices present nextDecade : Bool) :
    let need := reviewed ∧ (present ∨ nextDecade)
    let storage := need ∧ finding ∧ storageChoices
    let disposal := reviewed ∧ disposalChoices
    ((disposal ∧ ¬storage) ↔ (reviewed ∧ disposalChoices ∧
      ((¬present ∧ ¬nextDecade) ∨ ¬finding ∨ ¬storageChoices))) ∧
    ((¬present ∧ nextDecade ∧ storage) ↔
      (¬present ∧ nextDecade ∧ reviewed ∧ finding ∧ storageChoices)) := by grind

--@ 13372 13373 13374 13375 | 启动通知含自愿参与机会，入选可能地点的社区须再获通知及资助信息，两份报告会议至少两次 | 历史程序，单一地点，分别召开且无合并；会议的地理条件另审，不推自动获拨款
theorem invitedTwice (first second grants : Bool) (screening locations : Nat) :
    let compliant := first ∧ second ∧ grants ∧ 1 ≤ screening ∧ 1 ≤ locations
    (compliant → screening + locations ≥ 2) ∧
    ((compliant ∧ screening + locations = 2) ↔
      (first ∧ second ∧ grants ∧ screening = 1 ∧ locations = 1)) := by grind

--@ 13377 | 旧详细报告60日书面意见对75至90日表决的排序取决于公告迟延，不必然预留15日 | 以报告发出为零，取最早表决；秘书最迟75日，严格先后按不同日
theorem commentLag (pubLag vote : Nat) (window : 75 ≤ vote ∧ vote ≤ 90) :
    (pubLag + 60 < vote ↔ pubLag < vote - 60) ∧
    (pubLag ≤ 14 → pubLag + 60 < vote) ∧
    (30 ≤ pubLag → ¬ pubLag + 60 < vote) := by omega

--@ 13378 13379 | 有无裁决申请改变两个起算点，邻地任命满21日的后备动作均先于办事处期限九日 | 历史程序，最终决定批准、请求同日到达、任命未履，按期满点计，不要求机关恰当天行动
theorem nineDayOffset (petition : Bool) (finalApproval : Nat) :
    let invitation := if petition then finalApproval else 30
    let office := if petition then finalApproval + 30 else 60
    office = invitation + 21 + 9 := by cases petition <;> simp <;> omega

def district (feet : Nat) (added : Bool) : Prop :=
  feet ≤ 2640 ∨ (added ∧ feet ≤ 5280)

--@ 13350 13380 | 地块任一部分在半英里内即入保证区，一英里以内外圈则可能随裁量改变 | 历史模型，最近点按英尺，边界计入，已选优址；不推已到赔款时点
theorem optionalRing (feet : Nat) :
    (district feet true ∧ ¬district feet false) ↔ (2641 ≤ feet ∧ feet ≤ 5280) := by
  simp [district] <;> omega

def compensation (counterfactual actual : Nat) (licensed deed previous : Bool) (months : Nat) :=
  if licensed && deed && !previous && decide (months ≤ 60) then counterfactual - actual else 0

--@ 13380 | 价差赔偿为正必须有执照、已交过户及登记证据、未重复赔且五年内过户，并有正值损失 | 历史条件，区域及两份估价确认、适用的优先购买文书均齐，过户在发证后整月，非成交价相减
theorem paymentNotGuarantee (expected actual months : Nat) (licensed deed prior : Bool) :
    compensation expected actual licensed deed prior months > 0 ↔
      licensed ∧ deed ∧ ¬prior ∧ months ≤ 60 ∧ actual < expected := by
  unfold compensation; split <;> simp_all <;> grind

--@ 13381 13385 | 申请财力须覆盖保险要求，实际保额低于已定核责任额度须等额托管差额，补齐也不代替另项保证金 | 仅历史处置项目，额度及可得性外定，尽力义务已履行，不推当然获认
theorem insuranceGap (needed available escrow : Nat) (bond : Bool) (shortfall : available ≤ needed) :
    ((escrow = needed - available ∧ bond) ↔ (escrow + available = needed ∧ bond)) ∧
    (available < needed → 0 < needed - available) := by grind

--@ 13383 13384 13386 13387 | 单项技术评审及财务条件均过，若共同控制的关联企业存在持续违规，管理标准仍不过 | 历史认证，非其他关联身份，无其他不合格，持续记录已查明，技术许可标准外判
theorem affiliates (ownership control continuing apparent : Bool) :
    let connected := ownership ∨ control
    let eligible := apparent ∧ ¬(connected ∧ continuing)
    (apparent ∧ ¬eligible) ↔ (apparent ∧ continuing ∧ (ownership ∨ control)) := by grind

--@ 13385 | 有形净值同时受千万及六倍成本额约束，成本达到1666667美元时六倍开始更严 | 历史认证，整美元，其他资本要求独立已满足
theorem capitalFloor (cost worth : Nat) :
    (worth ≥ max 10000000 (6 * cost) ↔ worth ≥ 10000000 ∧ worth ≥ 6 * cost) ∧
    (10000000 < 6 * cost ↔ cost ≥ 1666667) := by omega

abbrev ratioYear (a b c : Bool) : Prop := (a ∧ b) ∨ (b ∧ c) ∨ (a ∧ c)

--@ 13385 | 过去五年逐年三项过二可通过而没有任何一项连续五年均过 | 三种年度组合轮换，阈值先独立判断，不推完整财力合规
theorem rotatingRatios :
    let annual := fun i : Nat => ratioYear (decide (i ≠ 1)) (decide (i ≠ 2)) (decide (i ≠ 3))
    (∀ i : Fin 5, annual i.val) ∧
    ¬ (∀ i : Fin 5, i.val ≠ 1) ∧ ¬ (∀ i : Fin 5, i.val ≠ 2) ∧ ¬ (∀ i : Fin 5, i.val ≠ 3) := by
  decide

--@ 13389 13390 | 启动后60日招标，响应最迟120日、再60日总检察长报告，三段总上界240日且达到上界须全取末日 | 历史，发布约定日与实际相同，响应截止为当期统一截止，均无顺延
theorem responseReport (issue response report : Nat)
    (a : issue ≤ 60) (b : response ≤ issue + 120) (c : report ≤ response + 60) :
    report ≤ 240 ∧ (report = 240 ↔ issue = 60 ∧ response = 180 ∧ report = 240) := by omega

--@ 13391 | 前一日历年支出的两种排除额不同，26至49美元的合格公务餐可不列而同值非邀宣传品超25元例外 | 旧年度报告，整美元，未获对价，均与法定对象关联，非现金礼券，比较假定符合品类
theorem ethicsBands (value : Nat) :
    let promo := value ≤ 25
    let eventMeal := value < 50
    (eventMeal ∧ ¬promo) ↔ (26 ≤ value ∧ value ≤ 49) := by omega

--@ 13379 13393 13394 | 候选报告草稿后45日社区不行动与90日订顾问合同同锚，接受后11个月意向声明另起算 | 历史程序，日和月分列，满45日后仍无行动且未另组委员会，顾问合同尚在法定窗
theorem differentAnchors (sinceDraft sinceAcceptanceMonths : Nat) :
    (sinceDraft > 45 ∧ sinceDraft ≤ 90 ∧ sinceAcceptanceMonths ≤ 11) ↔
      (46 ≤ sinceDraft ∧ sinceDraft < 91 ∧ sinceAcceptanceMonths < 12) := by omega

--@ 13394 13395 13396 | 受访合格者的60日书面答复机会与社区60至90日选定窗口至多共用第60日 | 旧程序，地点同一，首尾按含端点；书面答复是机会，不是获选前提
theorem interviewBoundary (d : Nat) :
    (d ≤ 60 ∧ 60 ≤ d ∧ d ≤ 90) ↔ d = 60 := by omega

--@ 13396 13397 13399 | 无需按列举一般采购程序遴选仍受替换程序约束，合同与保证任缺一项即须撤销，替换窗30日另起 | 历史，已有效选定，无裁量延期，保证期限按原合同期限届满，未计其余救济
theorem replacement (signed bonded : Bool) (day : Nat) :
    let setAside := ¬signed ∨ ¬bonded
    (setAside ∧ 60 < day ∧ day ≤ 60+30) ↔ (¬(signed ∧ bonded) ∧ 61 ≤ day ∧ day ≤ 90) := by grind

def siteBase (v : Nat) := if v < 100000 then 240000 else if v < 200000 then 320000 else 400000
def neighborBase (v : Nat) := if v < 100000 then 60000 else if v < 200000 then 80000 else 100000

--@ 13398 | 三个档位中所在地与邻地的年度基础款恒为四比一，与档位及收入是否触底无关 | 旧经营合同，非首年，有邻地，未加另项和税费，金额按美分算、营收整美元
theorem communityInvariant (v gross : Nat) :
    max (4*gross) (100 * siteBase v) = 4 * max gross (100 * neighborBase v) := by
  unfold siteBase neighborBase; split <;> (try split) <;> omega

--@ 13398 | 非首年第一档上跳至第二档，同一收入下两类基础款的联合金额完全不变当且仅当年毛收入至少八百万美元 | 旧规则，限定有邻地，各方分配前，金额美分，排除其他加给
theorem grossThreshold (gross : Nat) :
    ((max (4*gross) (100 * siteBase 99999), max gross (100 * neighborBase 99999)) =
      (max (4*gross) (100 * siteBase 100000), max gross (100 * neighborBase 100000))) ↔
      8000000 ≤ gross := by simp [siteBase,neighborBase] <;> omega

--@ 13400 13401 13403 | 表决日适格持证人，1993年6月30日后征费须先送预算委员会90日，违反通知的书面听证21日遇关闭顺延 | 仅旧规则，固定非注册人，其他应征要件齐，无正当理由欠缴，关闭天数自末日起连续
theorem assessmentHearing (licensed : Bool) (lead filing closed : Nat) :
    let subject := licensed ∧ 90 ≤ lead
    let preserved := 1 ≤ filing ∧ filing ≤ 21 + closed
    (subject ∧ preserved ∧ 21 < filing) ↔
      (licensed ∧ 90 ≤ lead ∧ 22 ≤ filing ∧ filing - 21 ≤ closed) := by grind


--@ 10900 | 七语提示与口译暂停有不同触发，同一启动文书已附提示不能使无双语沟通者的程序继续 | 适用30A且无替代规则，已入程序并收可启动程序文书，限1.03(5)；非译完全文
theorem languageAccess (allSeven limited interpreter : Bool) :
    let noticeOK := allSeven = true
    let mayProceedHere := limited → interpreter
    (noticeOK ∧ ¬mayProceedHere) ↔ (allSeven ∧ limited ∧ ¬interpreter) := by grind

--@ 10900 | 申请回避而主持人不退时须入卷，入卷又能单独移除单方提交这一项禁令，无须全员同时在场 | 及时充分有宣誓书，提交涉及争议并由当事人作出，不含内务商谈，非实体采纳
theorem recordException (withdraw recorded allPresent : Bool) :
    let motionOK := ¬withdraw → recorded
    let forbidden := ¬(recorded ∨ allPresent)
    (motionOK ∧ forbidden) ↔ (withdraw ∧ ¬recorded ∧ ¬allPresent) := by grind

--@ 10901 10915 10917 10931 | 同一项目改变海岸区特定洄游水道下土地及内陆河岸，公共程序之外两套标准叠加 | 固定属保护法，考察该海岸类别，无其他海岸要素，内陆作业独立
theorem wetlandOverlap (inZone run inlandBank coastalOK inlandOK : Bool) :
    let coast := inZone ∧ run
    let both := (coast → coastalOK) ∧ (inlandBank → inlandOK)
    (coast ∧ inlandBank ∧ ¬both) ↔
      (inZone ∧ run ∧ inlandBank ∧ (¬coastalOK ∨ ¬inlandOK)) := by grind

--@ 10931 10937 | 邻水洪泛边界的推定允许注册工程师以外的合格专业证据，可信度仍不可省 | 资料可得，按规定资料定界，只有证据入口，不判当然推翻
theorem professionalEvidence (engineer competent credible : Bool) :
    let gate := (engineer ∨ competent) ∧ credible
    (gate ∧ ¬engineer) ↔ (competent ∧ credible ∧ ¬engineer) := by grind

--@ 11019 | 至少每季度一次不等价于全年至少四次，另邀机关代表也不替代公民席 | 四个季度与既有法定团体代表，受邀人员仅具机关身份
theorem residentSeat (q1 q2 q3 q4 : Nat) (citizen extra : Bool) :
    let valid := q1 > 0 ∧ q2 > 0 ∧ q3 > 0 ∧ q4 > 0 ∧ citizen
    (valid → 4 ≤ q1+q2+q3+q4) ∧
    (extra ∧ ¬citizen → ¬valid) ∧ (4 ≤ q1 ∧ q2 = 0 → ¬valid) := by grind

--@ 11037 12740 12749 | 微量申请额外社区媒体通知不会因15.215(c)3后句仅点名意向及许可申请而漏掉，21.12独立补足 | 指定区内及时合格申请，普通媒体不专门服务环境正义社区，比较申请人三种文件且仅其一
theorem noticeCoverage (intent permit small : Bool) :
    let titleFive := intent ∨ permit
    let ownProvision := small = true
    ((titleFive ∨ ownProvision) ∧ ¬titleFive) ↔ (small ∧ ¬intent ∧ ¬permit) := by grind

--@ 11037 12743 12749 | 流域许可或微量豁免被终止后既有系统升级取原期满后五年与终止后两年较晚者，终止日推迟一年不改变期限恰至第2年 | 2023年7月7日及以后依15.214(1)(b)指定的敏感区，原申请期满后按整年，无延长或个别例外
theorem lateTermination (endDate afterEnd : Nat) :
    let deadline := fun gap : Nat => max (endDate+5) (endDate+gap+2)
    (deadline afterEnd = deadline (afterEnd+1) ↔ afterEnd ≤ 2) ∧
    (3 ≤ afterEnd → deadline (afterEnd+1) = deadline afterEnd + 1) := by
  dsimp; omega

--@ 11037 12738 | 旧流域许可涵盖且合规可保既有系统五年暂停，不当然通过新建未来负荷抵消门 | 旧证仍在效，新建已过六个月，现行指定区，固定无其他申请或豁免，无另延；只看许可路径
theorem grandfatherAsymmetry (compliant offset expressSuspension : Bool) :
    let oldGate := compliant = true
    let newGate := compliant ∧ offset ∧ expressSuspension
    (oldGate ∧ ¬newGate) ↔ (compliant ∧ (¬offset ∨ ¬expressSuspension)) := by grind

--@ 11037 11038 11039 | 供水保护区适用汇总计划时额度按合格面积合计，另有法定达标例外时增加土地不再改变本项结果 | 仅15.214(1)(a)新建，整英亩，合并计划已批且信用地未重复，例外含批准系统或5章证，排除其他放宽
theorem creditLand (area extra flow : Nat) (exception : Bool) :
    let meets := fun acres : Nat => flow ≤ 440 * acres ∨ exception
    (meets (area + extra) ∧ ¬meets area) ↔
      (¬exception ∧ 440 * area < flow ∧ flow ≤ 440 * (area + extra)) := by grind

--@ 10997 11037 12779 | 1万至未满1.5万的适用既有设施落在氮敏感区，既遇独立升级义务又不享地下排放旧营运豁免 | Title 5与5.05(1)(b)合读，实收等于设计、非A区、同一敏感指定、其余合规，限所列路径
theorem mixedScope (flow : Nat) (sensitive : Bool) (range : 10000 ≤ flow ∧ flow < 15000) :
    let upgrade := 10000 ≤ flow ∧ flow < 15000 ∧ sensitive
    let exception := 10000 ≤ flow ∧ flow < 15000 ∧ ¬sensitive
    (upgrade ↔ ¬exception) ∧ ¬(upgrade ∧ exception) := by grind

--@ 11043 11044 11045 | 串联代替分隔只在两个单元且各满足参照标准才有批准入口，非独户不因低于一千而豁免 | 仅计行政批准的单元数与适用性，设计合规由外部认定
theorem alternateDesign (single meets : Bool) (flow count : Nat) (series : 2 ≤ count) :
    let required := ¬single ∨ 1000 ≤ flow
    let alternative := count ≤ 2 ∧ meets
    (required ∧ alternative ∧ flow < 1000) ↔ (¬single ∧ flow < 1000 ∧ count = 2 ∧ meets) := by grind

--@ 11057 11059 11062 11063 11065 | 指定质地两侧分级虽不同，慢速区床式方案均限既有无增量升级且仍受单床上限约束 | 固定砂质黏壤、严格处于60与90之间，审批设计外判，预留地义务只比较非新建增量触发
theorem projectType (clay flow : Nat) (upgrade increased reserve : Bool) :
    let restricted := clay < 27 ∨ 27 ≤ clay
    let reserveOK := increased → reserve
    let eligible := (restricted → upgrade ∧ ¬increased) ∧ flow < 5000 ∧ reserveOK
    (eligible ↔ upgrade ∧ ¬increased ∧ flow ≤ 4999) ∧
    (increased → (reserveOK ↔ reserve) ∧ ¬eligible) := by grind

--@ 11069 | 季节住宅修复特批以一年至多六个月为界，获准仍需在合规证前登记用途和流量双重限制 | 既有失效系统且已批准，转让后续准是裁量，非其他例外
theorem seasonalDeed (months : Nat) (useRestriction flowRestriction : Bool) :
    let seasonal := months ≤ 6
    let deedOK := useRestriction ∧ flowRestriction
    (seasonal ∧ ¬deedOK) ↔ (months < 7 ∧ (¬useRestriction ∨ ¬flowRestriction)) := by grind


--@ 11255 11278 11293 | 临时瓶装水获准不抵销法定合规标准，原违反仍有报告义务，遵守同意令亦需另核 | 已有适用违反，不涉特别短期或其他报告期；比较48小时通常上限与命令中间要求
theorem interimSupply (approvedBottles obeyed : Bool) (elapsed : Nat) :
    let reportOK := elapsed ≤ 48
    let remaining := ¬reportOK ∨ ¬obeyed
    (approvedBottles ∧ obeyed ∧ remaining) ↔ (approvedBottles ∧ obeyed ∧ elapsed ≥ 49) := by grind

--@ 11256 11283 11292 | 新社区系统核准的一般能力、配水材料识别报告与年度用户通知分别过关 | 相关22.19和22.22已适用且年度要求已到期，其他要求已满足，只论这三项缺口，非自动核准
theorem threeDuties (technical managed financed listed reported informed : Bool) :
    let capacity := technical ∧ managed ∧ financed
    let distribution := listed ∧ reported ∧ informed
    (capacity ∧ ¬distribution ∧ listed) ↔
     (technical ∧ managed ∧ financed ∧ listed ∧ (¬reported ∨ ¬informed)) := by grind

--@ 11271 11272 11274 | 获准替代方法不替代实验室资质或自动减低监测频率，联接供水系统另依书面计划 | 一般须获证分析，除去控制性测量等例外；变更理由已认可，其他行政要求已满足
theorem methodAndProgram (methodApproval certified writtenRequest approvedSchedule : Bool) :
    let testing := methodApproval ∧ certified
    let reduced := writtenRequest ∧ approvedSchedule
    (testing ∧ ¬reduced) ↔ (methodApproval ∧ certified ∧ (¬writtenRequest ∨ ¬approvedSchedule)) := by grind

def smallRoute (total : Nat) (administrator : Bool) : Prop :=
  total ≤ 3300 ∨ (3300 < total ∧ total < 10000 ∧ administrator)

--@ 11274 11276 | 联接系统人数计入后，管理员同意是否改变小系统变通规模门恰取决于总人数3301至9999 | 两个互不重复的服务群体，限可变通事项；联接日常监测调整另核，未推必给
theorem downstreamCount (direct customers : Nat) :
    (smallRoute (direct+customers) true ∧ ¬smallRoute (direct+customers) false) ↔
      (3301 ≤ direct+customers ∧ direct+customers ≤ 9999) := by
  simp [smallRoute] <;> omega

--@ 11276 | 不超过3300人且管理员有异议，州拟准后90日与实际逐项答复或按建议修改取较迟 | 仅最早时间，不含给付，其他条件独立已满足
theorem agencyObjection (elapsed resolution : Nat) :
    (elapsed ≥ max 90 resolution ∧ elapsed < 91) ↔
    (elapsed = 90 ∧ resolution ≤ 90) := by omega

--@ 11275 11277 | 普通变通的公众听证机会与豁免初拒后申请人书面补充程序不同，豁免两段各30日不能压成一个总30日 | 各为相应合格申请；普通变通已负担费用等，豁免同日收件，考虑有补件分支
theorem hearingVersusSupplement (opportunity : Bool) (extra decision : Nat) (sent : extra ≤ decision) :
    let special := extra ≤ 30 ∧ decision ≤ extra + 30
    (opportunity ∧ special ∧ 30 < decision) ↔
       (opportunity ∧ extra ≤ 30 ∧ 31 ≤ decision ∧ decision - extra ≤ 30) := by grind

--@ 11278 11280 | 年度用户报告资料可按具体书面约定另日转交，下游用户年报期限不随该约定当然顺延，法定检测报告另有较短截止 | 2001年后稳定运行，普通检测非机关自测无特别时限，比较收件月末与监测期末，日期输入为日序
theorem separateCalendars (monthEnd periodEnd contractDate julyFirst : Nat) :
    let routine := min (monthEnd+10) (periodEnd+10)
    ((routine = monthEnd+10) ∧ contractDate > julyFirst) ↔
      (monthEnd ≤ periodEnd ∧ julyFirst < contractDate) := by omega

--@ 11282 11319 | 供水场所无令进入不以已有违法证据为前提；第V类记录复制另看是否必存和时间合理 | 受权人员，同址两章均适用，仅看各自法定路径，不裁宪法搜查问题
theorem independentAccess (shown evidence residential reasonable record : Bool) :
    let enter := shown ∧ ¬residential
    let copyRecords := reasonable ∧ record
    (enter ∧ ¬evidence ∧ ¬copyRecords) ↔
      (shown ∧ ¬residential ∧ ¬evidence ∧ (¬reasonable ∨ ¬record)) := by grind

--@ 11284 11287 11289 | 直接影响水源等既属基础规则的系统万人整不落较小系统组，2002至2004年附加分组尚不穷尽 | 仅按各节通常起算，水源门及其他要求已具，不推之前无独立义务
theorem phasedGroups (year size : Nat) (start : 2002 ≤ year) :
    let large := year ≥ 2002 ∧ size ≥ 10000
    let small := year ≥ 2005 ∧ size < 10000
    ¬(large ∧ small) ∧ (¬large ∧ ¬small ↔ year < 2005 ∧ size ≤ 9999) := by omega

--@ 11256 11285 11286 | 地表水源B级未筑坝成取水库的河流或获准应急源可排出分区限制，仍不能单凭该点免新水源事前书面批准 | 公共系统新源、区域相应，其他独立限制另判
theorem independentSource (classB impounded emergency authorized : Bool) :
    let zoning := ¬((classB ∧ ¬impounded) ∨ emergency)
    let newSourceOK := authorized = true
    (¬zoning ∧ ¬newSourceOK) ↔ ((classB ∨ emergency) ∧ (¬impounded ∨ emergency) ∧ ¬authorized) := by grind

--@ 11294 11295 | 停用后应急保留因获准处分或弃用解除，若日常或应急供水能力受重大影响则不能仅凭处分计划解除 | 固定获准停用，后续申请处分时条件另判，处分涉及相应水源用地，独立土地保护义务另审
theorem emergencyReserve (normal emergency disposition abandonment : Bool)
    (priorApproval : disposition → normal ∧ emergency) :
    let maintain := ¬(disposition ∨ abandonment)
    ((¬normal ∨ ¬emergency) ∧ ¬maintain) ↔ ((¬normal ∨ ¬emergency) ∧ abandonment) := by grind

--@ 11313 11314 11315 11320 | 指定V类一般登记迟报责任取决于5章许可是否已经取得，机关仅要求申请不等同于已领证 | 排除单户等别项，依法应报时业主经营者共同申报，时限外判，免登记不免其他义务
theorem permitBeforeRegistration (ordered obtained timely : Bool) :
    let register := ¬obtained
    let breach := register ∧ ¬timely
    (ordered ∧ ¬timely ∧ ¬breach) ↔ (ordered ∧ obtained ∧ ¬timely) := by grind

--@ 11314 | 依法完整申报遭机关逾期不处理可视为批准，单纯提交未届处理期限不具有该效力 | 27.08(1)(b)(c)，无明示有条件准或驳回，4章时钟已按适用规则计算
theorem silenceGate (complete explicitOK : Bool) (elapsed limit : Nat) :
    let approved := explicitOK ∨ (complete ∧ elapsed > limit)
    (approved ∧ elapsed ≤ limit) ↔ (explicitOK ∧ elapsed ≤ limit) := by grind

--@ 11310 11311 11312 11318 | 取得列明修复法律依据仅排除一般禁止的一项障碍；仍危及饮水来源会另生不合规与可令关闭事由 | IV类法律审查，危险性由机关外部认定，未把裁量当自动关停
theorem independentAuthority (response federal endangers : Bool) :
    let recognized := response ∨ federal
    let complies := recognized ∧ ¬endangers
    (recognized ∧ ¬complies) ↔ ((response ∨ federal) ∧ endangers) := by grind

--@ 11316 11318 | 业主及经营者已被责令关闭，修复例外文件30日上限与一般关闭后7日要求不同 | 仅完工后文件，已事前履行其他手续，适用27.10(2)(e)为参数
theorem closureDates (remedial : Bool) (filed : Nat) :
    (filed ≤ (if remedial then 30 else 7) ∧ 7 < filed) ↔
      (remedial ∧ 8 ≤ filed ∧ filed ≤ 30) := by cases remedial <;> simp <;> omega


--@ 11772 12716 | 同为七日且周三触发，32章按日历日计到下周三，314许可程序按工作日至下周五 | 无假日闭门除周末，前者为假设机关决定指定七日，后者可为公告副本期限，首日均不计
theorem seventhDay (d : Nat) (h : d ≤ 9) :
    (workDays d ≤ 7 ∧ ¬d ≤ 7) ↔ (d = 8 ∨ d = 9) := by
  unfold workDays; split <;> (try split) <;> omega

--@ 11773 11774 11794 | 记录永久保存例外独立于必报文书期限，按期报送不能消除留存记录不完整的违规 | 所列32.60(4)(5)档案为参数，档案和报送文书真实，未另定期限
theorem dualArchive (years : Nat) (permanent timely complete : Bool) :
    let retain := years < 3 ∨ permanent
    (timely ∧ retain ∧ ¬complete ∧ 3 ≤ years) ↔
      (timely ∧ permanent ∧ ¬complete ∧ 3 ≤ years) := by grind

--@ 11775 11776 11777 11792 11793 | 州内合格用途要约中，第一类免另审场址却不免有效批准，第二三类另核受让方证书与数量 | 固定原料与分级合法，限列明证件，量在销售前核；不含标签及额外限制
theorem recipientDocument (typeOne valid certificate quantity : Bool) :
    let seller := valid ∧ (typeOne ∨ (certificate ∧ quantity))
    (seller ∧ ¬(certificate ∧ quantity)) ↔ (typeOne ∧ valid ∧ (¬certificate ∨ ¬quantity)) := by grind

--@ 11772 11779 11780 | 第一类续期需地方书面同意材料，地方35日未反对视同意和完整续件付费45日未动作推准独立计时 | 假定地方同意可据前次合格通知形成并有效入件，两个起点不同，无闭门，不合并为固定总期限
theorem dualSilence (municipal departmental : Nat) :
    ((municipal ≥ 35 ∧ departmental ≥ 45) → municipal + departmental ≥ 80) ∧
    (municipal + departmental = 80 → ((municipal ≥ 35 ∧ departmental ≥ 45) ↔ municipal = 35)) := by omega

--@ 11776 11781 11787 | 第三类土地登记取合同过户或出租之前与证书届满后30日的早者，二类不因32.20而直接负同登记义务 | 固定任何部分交易均在期满后、整日且终日开门，非无证立即登记；提出者与所有人均受约束
theorem deedDeadline (third : Bool) (transaction filed : Nat) (future : 0 < transaction) :
    let deadline := min (transaction-1) 30
    ((third → filed ≤ deadline) ↔ (¬third ∨ (filed < transaction ∧ filed ≤ 30))) := by grind

--@ 11788 11789 11790 | 六个月内超过42日的原厂场内特例只解除地方事先批准，州计划和储运妨害禁令仍须遵守 | 合格持证厂全量自产，固定发生运输，普通储运其他要求已满足
theorem storageException (days : Nat) (onsite localVote statePlan storageThreat transitThreat : Bool) :
    let basic := ¬storageThreat ∧ ¬transitThreat
    let approvals := days ≤ 42 ∨ ((onsite ∨ localVote) ∧ statePlan)
    (basic ∧ approvals ∧ 42 < days ∧ ¬localVote) ↔
      (¬storageThreat ∧ ¬transitThreat ∧ 43 ≤ days ∧ onsite ∧ statePlan ∧ ¬localVote) := by grind

--@ 11799 11800 11803 | 正职缺席且代理已书面任命时，居民调查申请可由代理承接，已被删名者失去该项组内披露资格 | 1985年4月1日后，同城涉案工作场所，居民有理由相信存在公共风险，其余形式要件已满足
theorem localStanding (resident workplace absent designated struck : Bool) :
    let represented := resident ∧ workplace ∧ absent ∧ designated
    let shared := resident ∧ workplace ∧ ¬struck
    (represented ∧ ¬shared) ↔ (resident ∧ workplace ∧ absent ∧ designated ∧ struck) := by grind

--@ 11800 11801 11805 | 机关地区办公室已备案不替代市镇书面要求后的四工作日义务，消费品地方豁免须三个条件同过 | 固定其他非豁免同一资料场景，另列消费品33.04的例外，未推其他独立立法豁免
theorem twoOffices (days : Nat) (filed listed label comparable : Bool) :
    let exempt := ¬listed ∧ ¬label ∧ comparable
    let covered := ¬exempt
    (filed ∧ covered ∧ ¬(days ≤ 4)) ↔
      (filed ∧ (listed ∨ label ∨ ¬comparable) ∧ 5 ≤ days) := by grind

--@ 11799 11800 11802 | 市镇协调员向其他本市官员紧急提供资料要求即时访问属关键，超过24小时仍可能因危机持续而在定义内 | 限紧迫威胁已认定，非一般文秘通道；事后5工作日书面说明和防泄露义务仍在
theorem emergencyDisclosure (hours work : Nat) (ongoing critical : Bool) :
    let disclosure := critical ∧ (hours ≤ 24 ∨ ongoing)
    (disclosure ∧ 24 < hours ∧ work ≤ 5) ↔
      (ongoing ∧ critical ∧ hours ≥ 25 ∧ work < 6) := by grind

--@ 11803 | 合并两份请愿的统一反馈仍从首份起算，误从末份计算多出的窗口恰等于间隔 | 同主题同雇主，通知和分送各自满足，未退回；按工作日，调查有十日增量
theorem consolidated (investigate : Bool) (gap answer : Nat) :
    let limit := if investigate then 25 else 15
    ((answer ≤ gap + limit ∧ ¬answer ≤ limit) ↔
      (1 ≤ answer - limit ∧ answer - limit ≤ gap)) := by omega

--@ 11803 11804 | 居民程序不行动不消灭独立执法途径，错误不履行自知悉起120日调查入口可晚于行为日计算窗 | 已有理由相信构成相应违反，日历日，居民反馈未处置，非推定时效或必调查
theorem laterDiscovery (knowledge start : Nat) (known : knowledge ≤ start) :
    (start ≤ knowledge + 120 ∧ start > 120) ↔
    (start - knowledge ≤ 120 ∧ 121 ≤ start) := by omega


--@ 12239 12240 12241 12254 12255 | 同一合理预期的不利影响须先达到显著性，列名联邦资源才触发本项硬排除；一般邻近保护区只触发条件审查 | 仅章111H适用场景，按联邦相容与保护原则解释，排除直接落在法定禁区及其他单独排除
theorem protectedEffect (inScope listed injury significant : Bool) :
    let adverse := injury ∧ significant
    let barred := inScope ∧ listed ∧ adverse
    let nearbyConcern := inScope ∧ adverse
    (nearbyConcern ∧ ¬barred) ↔ (inScope ∧ ¬listed ∧ injury ∧ significant) := by grind

--@ 12248 12249 12250 12253 12255 12256 | 气象与空气两项比较优势不能挽回面积任一硬缺失或绩效门失败，反之优势并非最低资格所需 | 旧程序实体标准，完整评估已作，面积按法定和机关最低两项，绩效兼含合理可能及最终达标，其余条件均过
theorem preferencesCannotCure (components minimum likely proven weather cleanAir : Bool) :
    let excluded := ¬components ∨ ¬minimum ∨ ¬likely
    let qualifies := ¬excluded ∧ proven
    let preferred := weather ∧ cleanAir
    ((preferred ∧ ¬qualifies) ↔
      (weather ∧ cleanAir ∧ (¬components ∨ ¬minimum ∨ ¬likely ∨ ¬proven))) ∧
    (components ∧ minimum ∧ likely ∧ proven ∧ ¬weather ∧ ¬cleanAir → qualifies) := by grind

--@ 12255 12256 12261 | 初筛因可能补足而入选未必达到最终门槛，最终条件审查另有专项分析独立路径 | 一项条件性因素，结果可随阶段改变，排除标准和绩效均过；前项指机关已认定值得继续，非强制列入
theorem stagedFinding (advisable now likelyByConstruction analysis : Bool) :
    let finalGate := now ∨ likelyByConstruction ∨ analysis
    ((advisable ∧ ¬finalGate) ↔ (advisable ∧ ¬now ∧ ¬likelyByConstruction ∧ ¬analysis)) ∧
    (¬now ∧ ¬likelyByConstruction → (finalGate ↔ analysis)) := by grind

--@ 12255 12263 | 候选报告目标二至五处，拟采用偏好比较的办法须早于草案日，单以册内数量无法判断程序是否合格 | 数量只建建议目标，日期为整日且同日未先行采用；不要求按偏好决定
theorem comparisonAdoption (sites adoption draft : Nat) (compareSites : Bool) :
    let target := 2 ≤ sites ∧ sites ≤ 5
    let timing := compareSites → adoption < draft
    ((target ∧ ¬timing) ↔ (sites > 1 ∧ sites < 6 ∧ compareSites ∧ draft ≤ adoption)) ∧
    (target ∧ adoption < draft → timing) := by grind

--@ 12257 12258 12266 | 最终报告建议遵循的同一联邦指引，在质量保证环节弃用也需认定和文件；等效替代可独立成立 | 只限NRC或DOE指引，无法定特别排除，合格数据和特定不适用性均由专业认定输入；不决定最终许可
theorem federalDeparture (found recorded localMismatch sufficient equivalent : Bool) :
    let skip := found ∧ recorded ∧ ((localMismatch ∧ sufficient) ∨ equivalent)
    (skip ∧ ¬localMismatch) ↔ (found ∧ recorded ∧ equivalent ∧ ¬localMismatch) := by grind

--@ 12256 12258 12265 12268 | 候选与详报均建议独立复核，漏做任一不足单独否决，须再有重大违规或阻却质量保证的实证判断 | 仅考虑该程序瑕疵，重大违规限当时有效被引规章；例外只解除以此为据的禁止，非强制否决
theorem reportDeviation (candidate detailed significant evidenceBlocked : Bool) :
    let departure := ¬candidate ∨ ¬detailed
    let exceptionApplies := significant ∨ evidenceBlocked
    ((departure ∧ ¬exceptionApplies) ↔
      (¬(candidate ∧ detailed) ∧ ¬significant ∧ ¬evidenceBlocked)) ∧
    (¬candidate ∧ detailed → (departure ∧ exceptionApplies ↔ significant ∨ evidenceBlocked)) := by grind

--@ 12259 12261 12262 | 资料不全不应导致忽略可得资料，后阶段未来社区水源即便未获准，适当文件已呈也能触发排除指引 | 就两报告可得资料和指定保护范围，按43.41(3)区分建议与最终否决，未核实不等于资料不可得
theorem sourcePending (available uniform zone approved submitted : Bool) :
    let overlooked := available ∧ ¬uniform
    let avoid := zone ∧ (approved ∨ submitted)
    (overlooked ∧ avoid ∧ ¬approved) ↔
      (available ∧ ¬uniform ∧ zone ∧ submitted ∧ ¬approved) := by grind

--@ 12293 12295 12296 | 未收费但广告招徕已属营业定义；无证者提供雇用服务或有证广告缺标识均可触发相应处理 | 本州，无旧注册替代；广告本身构成招徕，姓名号码为两项，其他事由排除，只判处理入口
theorem advertisedHire (fee advert certified name number : Bool) :
    let business := fee ∨ advert
    let offerViolation := ¬certified ∧ advert
    let adViolation := certified ∧ advert ∧ ¬(name ∧ number)
    (¬fee ∧ business ∧ (offerViolation ∨ adViolation)) ↔
      (¬fee ∧ advert ∧ (¬certified ∨ ¬name ∨ ¬number)) := by grind

--@ 12295 12296 12297 | 续办迟交与收件加倍费非同一边界，即使另一条款被单独判无效，迟交仍可触发处理 | 送达当日即提交，距起点整数天，费率为正，假设仅广告规定被判无效，续费和处分条款仍有效
theorem lateRenewal (day expiry fee : Nat) (positive : 0 < fee) :
    let breach := ¬(day+30 ≤ expiry)
    let total := if expiry < day then fee*2 else fee
    (breach ∧ total = fee) ↔ (day ≤ expiry ∧ expiry < day+30) := by
  dsimp; split <;> omega

--@ 12293 12295 12296 | 多观测井一般按组一份，市镇另要求逐井时，三十日内仅一份仍触发缺报处理 | 同日完工，监督人签字且已分送州及含卫生部门在内的地方机关，单份内容完整
theorem municipalReports (wells d : Nat) (several : 1 < wells) (individual : Bool) :
    let expected := if individual then wells else 1
    let complete := expected ≤ 1 ∧ d ≤ 30
    (¬complete ∧ d ≤ 30) ↔ (individual ∧ d ≤ 30) := by cases individual <;> simp <;> omega


def fleetOK (ed eea hhs ps dot : Nat) : Prop :=
  ed ≤ 401 ∧ eea ≤ 445 ∧ hhs ≤ 1081 ∧ ps ≤ 1319 ∧ dot ≤ 2421

--@ 12396 | 2025年起原定五项逐部门上限合用时，更紧的总量检验5667即可蕴含表六5668，且5667为最小充分总量上限 | 五部门均经确认达到30辆门槛，限乘用车原表、未获修改或排除，吨为非负整公吨；不推可交易
theorem redundantFleetLimit (limit : Nat) :
    (∀ ed eea hhs ps dot, fleetOK ed eea hhs ps dot → ed + eea + hhs + ps + dot ≤ limit) ↔
    5667 ≤ limit := by
  constructor
  · intro h
    exact h 401 445 1081 1319 2421 (by unfold fleetOK; decide)
  · intro lower ed eea hhs ps dot cap
    unfold fleetOK at cap
    omega

--@ 12396 | 表六总量上限比五项之和大一吨，教育部门增一吨的假设通过总量却不过分项，减小总量一吨仍有同类反例 | 2025年起相同原表，先固定其余上限，再让第二部门退一吨；观测排放量仅作假设
theorem fleetReverse :
    (401 + 445 + 1081 + 1319 + 2421 = 5668 - 1) ∧
    (402 + 445 + 1081 + 1319 + 2421 ≤ 5668 ∧ ¬fleetOK 402 445 1081 1319 2421) ∧
    (402 + 444 + 1081 + 1319 + 2421 ≤ 5667 ∧ ¬fleetOK 402 444 1081 1319 2421) := by unfold fleetOK; decide

--@ 12396 12391 | 追加分配书面申请的六十日、签证与储备边界不能靠其一补足，内容真而不全仍违法 | 一项明确符合增车理由，年末后整日，既有已批与本次拟足额分配为全部，签证符合60.01和60.06；非应批准或审限
theorem reservePetition (used request d : Nat) (certified complete : Bool) :
    let accurate := complete = true
    let possible := d ≤ 60 ∧ certified ∧ accurate ∧ used + request ≤ 31734
    (possible ∧ 31734 ≤ used + request) ↔
      (d ≤ 60 ∧ certified ∧ complete ∧ used + request = 31734) := by grind

--@ 12395 | 交通项目规划中既有用地政策一致与有据可信的未来承诺系独立路径，仅落实前者的编码会漏一整类 | 固定MPO与MassDOT已分别咨询、同项目且其余决议前要求完成；未建既往限额报表
theorem planningCommitment (consistent documented credible : Bool) :
    ((consistent ∨ (documented ∧ credible)) ∧ ¬consistent) ↔
      (documented ∧ credible ∧ ¬consistent) := by grind

--@ 12394 | 剑桥获EPA批准后的超基准许可，恰有13452个现位时不能再以少于基准的证明替代获准报告 | 新许可使总数超线，仅60.04(4)(b)，本市且须正在减排；批准前81位限制另算
theorem cambridgeSupply (existing added : Nat) (offset approved certification : Bool)
    (excess : 13452 < existing + added) :
    let extra := 13452 < existing + added
    let permitted := extra ∧ offset ∧ (approved ∨ (certification ∧ existing < 13452))
    ((permitted ∧ ¬approved) ↔
      (offset ∧ ¬approved ∧ certification ∧ existing < 13452)) ∧
    (existing = 13452 → (permitted ↔ offset ∧ approved)) := by grind

--@ 12427 | 2022年私营车队的收入与数量门互不要求，恰五千万美元时仅四十辆以上可凭两项之一进入 | 同控本州设点，非经纪派车、学校、政府，仅计在州运行且超过8500磅并排除豁免的车，无其他重车，收入为全美合并整美元
theorem fleetScope (revenue count : Nat) :
    let financial := 50000000 < revenue ∧ 0 < count
    let volume := 40 ≤ count
    let covered := financial ∨ volume
    ((covered ∧ ¬(financial ∧ volume)) ↔
      ((50000000 < revenue ∧ 1 ≤ count ∧ count ≤ 39) ∨
       (revenue ≤ 50000000 ∧ 40 ≤ count))) ∧
    (revenue = 50000000 → (covered ↔ volume)) := by omega

--@ 12419 12420 | 东区既核车位租期超过五年且双通知才发生此项永久转换，两区增减相抵 | 原东区经核Park and Fly，Massport仅以租赁起始，排除另购、代名人及其他变动；只论原转换时点和永久性，非总额核准
theorem permanentInventory (leaseMonths converted east airport : Nat) (stateNotice cityNotice : Bool)
    (enough : converted ≤ east) :
    let changed := 60 < leaseMonths ∧ stateNotice ∧ cityNotice
    let afterEast := if changed then east-converted else east
    let afterLogan := if changed then airport+converted else airport
    (afterEast + afterLogan = east + airport) ∧
    ((afterEast < east) ↔ (0 < converted ∧ 61 ≤ leaseMonths ∧ stateNotice ∧ cityNotice)) := by
  dsimp; split <;> grind

--@ 12419 12420 12421 | 完全出售使洛根一般地块转入东区，南区同类出售则改变管理主体而不改变区域；Robie另有租赁即转区规则 | 分属三个地块且转让有效，同一完全出售变量，无回租、代名人或特定车位变动；Robie另假定未买
theorem freezeTransfer (sold robieLeased : Bool) :
    let eastForLogan := sold = true
    let massportSouth := ¬sold
    let leaveEastRobie := robieLeased = true
    ((eastForLogan ∧ ¬massportSouth ∧ ¬leaveEastRobie) ↔ (sold ∧ ¬robieLeased)) ∧
    (eastForLogan ↔ ¬massportSouth) := by grind

--@ 12419 | 无第五款额外转换时员工2448的上限已由总额与商业下限推出，若按例外增至26790则两项本身推不出 | 普通库存分类，假如仅放宽总额，反例不主张真实获准转换可违反员工上限
theorem airportCap (employees commercial : Nat) :
    (employees + commercial ≤ 26088 ∧ 23640 ≤ commercial → employees ≤ 2448) ∧
    ((2449 + 23640 : Nat) ≤ 26790 ∧ 2448 < 2449) := by omega

--@ 12419 | 7月1日已用七日时再用足四天计划目标仍会超过十天，须关注全年余额及额外报告 | 只计算实际使用；至7月1日已用超过六日触发比较，预测超限另看，非四天许可
theorem specialUse (before later : Nat) (trigger : 6 < before) (target : later ≤ 4) :
    (before + later ≤ 10 ↔ before ≤ 10 ∧ later ≤ 10 - before) ∧
    (later = 4 → 10 < before + later) ∧
    (before + later ≤ 10 → later < 4) := by omega


--@ 12397 12428 | 违规命令的十日提示若从签发起算，末日会比明引程序的送达起算早，提前天数等于送达间隔 | 只作两种字面比较，优先参(3)(d)(e)，签发日为零，终日开门，机关已收合格书面请求，非罚款和普通决定
theorem orderClocks (service receipt : Nat) (afterService : service ≤ receipt) :
    let summary := 1 ≤ receipt ∧ receipt ≤ 10
    let process := service < receipt ∧ receipt ≤ service + 10
    ((process ∧ ¬summary) ↔
      (service < receipt ∧ 11 ≤ receipt ∧ receipt ≤ service + 10)) ∧
    ((service + 10) - 10 = service) ∧
    (service = 0 → (summary ↔ process)) := by omega

--@ 12397 12428 | 同日启动合法替代送达的电邮与普通邮寄，机关第十二日收件只过后者 | 符合紧急等事由，星期二发，十日为周五、十三日为周一均开门，按(3)日历日，不主张公告或亲递
theorem serviceChange (received : Nat) (after : 3 < received) :
    let email := received ≤ 10
    let mail := received ≤ 3+10
    ((mail ∧ ¬email) ↔ (11 ≤ received ∧ received ≤ 13)) ∧
    (received = 12 → mail ∧ ¬email) := by omega

--@ 12409 12410 12428 | 协议审批与直接或公告监测要求可同时发生而均不进入7.51(1)通常申请听证 | 2018年3月9日后，机关已认定测试必要，固定同一指定类别业主，申请人资格及时限均齐，非独立执法令
theorem monitoringOutside (protocol direct publication : Bool) :
    let periodic := direct ∨ publication
    let special := protocol ∨ periodic
    let ordinaryHearing := ¬special
    ((protocol ∧ periodic ∧ ¬ordinaryHearing) ↔
      (protocol ∧ (direct ∨ publication))) ∧
    (ordinaryHearing → ¬protocol ∧ ¬direct ∧ ¬publication) := by grind

--@ 12425 12428 | 1991年起特区公路隧道通风认证与普通申请救济分流，另有联邦标准并不自动返回普通申请门 | 起工年，拟建于大波士顿区，是否属于须向高院申诉的该类认证作独立输入；不判区外适用或实际申诉期限
theorem tunnelTrack (year : Nat) (district federal highCourt : Bool) :
    let certification := district ∧ 1991 ≤ year
    let excluded := certification ∧ highCourt
    let federalStill := certification ∧ federal
    ((federalStill ∧ excluded) ↔ (district ∧ year > 1990 ∧ federal ∧ highCourt)) ∧
    (certification → (excluded ↔ highCourt)) := by grind

--@ 12405 12428 12429 | 住宅20户起的施工拆除十工作日预告，在紧急必要拆除时豁免提前期；地方授权执法与申请听证分开 | 普通材料、无其他触发，单纯通知无决定是目标分支，警方在辖区，紧急指防公众健康安全之需，不给操作意见
theorem advanceNotice (units lead : Nat) (necessaryEmergency jurisdiction hasDecision : Bool) :
    let scope := 20 ≤ units
    let missed := scope ∧ ¬necessaryEmergency ∧ lead < 10
    let localRoute := jurisdiction ∧ missed
    let ordinaryDecision := scope ∧ hasDecision
    (localRoute ∧ ¬ordinaryDecision) ↔
      (jurisdiction ∧ 19 < units ∧ lead ≤ 9 ∧ ¬necessaryEmergency ∧ ¬hasDecision) := by grind

--@ 12406 12429 12431 | 跨城噪声排除有证游行豁免但不扩张警察属地权限，另条款个别无效不波及此项 | 固定非必要且过错要件全满足，非救援等其余豁免，假设仅家用设备时段句失效，限7.52授权
theorem paradeReach (licensed crossTown inArea : Bool) :
    let offense := ¬(licensed ∧ ¬crossTown)
    let localPower := offense ∧ inArea
    (licensed ∧ offense ∧ ¬localPower) ↔ (licensed ∧ crossTown ∧ ¬inArea) := by grind

--@ 12407 12429 | 汽车与柴油机车同分钟停机怠速，警方本项执法对应差异带为6至30分钟 | 三指定区内，同一辖地、连续可预见且不必要、无维修等任一可能例外，不及其他法源
theorem idleIntervals (minutes : Nat) (localOfficer : Bool) :
    let auto := localOfficer ∧ 5 < minutes
    let rail := localOfficer ∧ 30 < minutes
    (auto ∧ ¬rail) ↔ (localOfficer ∧ 6 ≤ minutes ∧ minutes ≤ 30) := by grind

--@ 12408 | 指定7.26设施即使过一般适用门，仍只在机关要求或上一年实际排放触线才须源登记 | 旧批件不是独立触发，此处普通触发仅取上年附录C；铅按十分之一吨，其余整吨，不判断另行首次通知
theorem registrationOverride (lead nox voc : Nat) (special asked appendix : Bool) :
    let threshold := 5 ≤ lead ∨ 25 ≤ nox ∨ 25 ≤ voc
    let scope := appendix ∨ asked ∨ threshold
    let filing := scope ∧ (special → asked ∨ threshold)
    (scope ∧ ¬filing) ↔ (appendix ∧ special ∧ ¬asked ∧ lead ≤ 4 ∧ nox ≤ 24 ∧ voc ≤ 24) := by grind

--@ 12423 | 替代交通项目的两媒公告与五处资料开放均要提前三十日，单看报纸会遗漏最晚节点 | 固定适用的公开会议，latestCopy为四市政厅和州交通图书馆最迟日，整日，结束后书面回应另论
theorem substitutionMeeting (paper monitor latestCopy hearing : Nat) :
    let joint := paper + 30 ≤ hearing ∧ monitor + 30 ≤ hearing ∧ latestCopy + 30 ≤ hearing
    ((joint ↔ max paper (max monitor latestCopy) + 30 ≤ hearing)) ∧
    ((paper + 30 ≤ hearing ∧ ¬joint) ↔
      (paper + 30 ≤ hearing ∧ hearing < max monitor latestCopy + 30)) := by omega

--@ 12424 | 通用高乘载车道表现两项均需，替代方案即使吞吐达标仍须短期和长期空气改善，受六十日答复要求 | 固定提议其余前提，里程正整数、时间整数分钟，不推自动通过
theorem substitutePerformance (miles hov other volume days : Nat) (quality near far : Bool) :
    let basic := quality ∧ hov+miles ≤ other
    let proposed := 400 ≤ volume ∧ near ∧ far
    ((basic ∧ ¬proposed ∧ 400 ≤ volume) ↔
      (quality ∧ hov+miles ≤ other ∧ 400 ≤ volume ∧ (¬near ∨ ¬far))) ∧
    (days > 60 → ¬(proposed ∧ days ≤ 60)) := by grind

end MA.Permits67.Permits
#print axioms MA.Permits67.Permits.feeAndFiling
#print axioms MA.Permits67.Permits.reuseProcess
#print axioms MA.Permits67.Permits.copyClock
#print axioms MA.Permits67.Permits.decisionFloor
#print axioms MA.Permits67.Permits.twoHearings
#print axioms MA.Permits67.Permits.severableTerm
#print axioms MA.Permits67.Permits.minorChange
#print axioms MA.Permits67.Permits.attachmentSecrecy
#print axioms MA.Permits67.Permits.ongoingRecords
#print axioms MA.Permits67.Permits.dryCleaner
#print axioms MA.Permits67.Permits.reviewGap
#print axioms MA.Permits67.Permits.signedRecord
#print axioms MA.Permits67.Permits.localProcess
#print axioms MA.Permits67.Permits.noTankFiling
#print axioms MA.Permits67.Permits.labelRoute
#print axioms MA.Permits67.Permits.hookup
#print axioms MA.Permits67.Permits.separateWaiver
#print axioms MA.Permits67.Permits.successorFiles
#print axioms MA.Permits67.Permits.certificateSpan
#print axioms MA.Permits67.Permits.escortContract
#print axioms MA.Permits67.Permits.pilotCost
#print axioms MA.Permits67.Permits.thirdParty
#print axioms MA.Permits67.Permits.qualityOverride
#print axioms MA.Permits67.Permits.exposureGap
#print axioms MA.Permits67.Permits.publicAccess
#print axioms MA.Permits67.Permits.siteScope
#print axioms MA.Permits67.Permits.irrigationPacket
#print axioms MA.Permits67.Permits.copyContinuance
#print axioms MA.Permits67.Permits.transferDay
#print axioms MA.Permits67.Permits.signatureRoutes
#print axioms MA.Permits67.Permits.targetedPress
#print axioms MA.Permits67.Permits.languageNotChannel
#print axioms MA.Permits67.Permits.loadPair
#print axioms MA.Permits67.Permits.ongoingIncrease
#print axioms MA.Permits67.Permits.participationWindow
#print axioms MA.Permits67.Permits.commentAppeal
#print axioms MA.Permits67.Permits.continuationNotRenewal
#print axioms MA.Permits67.Permits.reportingVariants
#print axioms MA.Permits67.Permits.vesselAndOutlet
#print axioms MA.Permits67.Permits.lateGeneral
#print axioms MA.Permits67.Permits.certificationBoundary
#print axioms MA.Permits67.Permits.varianceRenewal
#print axioms MA.Permits67.Permits.deadlineChange
#print axioms MA.Permits67.Permits.transferMatrix
#print axioms MA.Permits67.Permits.employeeSigner
#print axioms MA.Permits67.Permits.renewalVector
#print axioms MA.Permits67.Permits.beforeFiling
#print axioms MA.Permits67.Permits.existingOnly
#print axioms MA.Permits67.Permits.noCure
#print axioms MA.Permits67.Permits.redirectedCoverage
#print axioms MA.Permits67.Permits.priorClass
#print axioms MA.Permits67.Permits.grandfatherSewer
#print axioms MA.Permits67.Permits.withinFlow
#print axioms MA.Permits67.Permits.independentLoss
#print axioms MA.Permits67.Permits.copyWithoutStanding
#print axioms MA.Permits67.Permits.tenCitizens
#print axioms MA.Permits67.Permits.varianceWindow
#print axioms MA.Permits67.Permits.combinedScope
#print axioms MA.Permits67.Permits.emergencyCeiling
#print axioms MA.Permits67.Permits.subdivision
#print axioms MA.Permits67.Permits.majorityGap
#print axioms MA.Permits67.Permits.extraAbstention
#print axioms MA.Permits67.Permits.mandateLimits
#print axioms MA.Permits67.Permits.advisoryResponse
#print axioms MA.Permits67.Permits.writtenCouncil
#print axioms MA.Permits67.Permits.controlledLand
#print axioms MA.Permits67.Permits.commercialGate
#print axioms MA.Permits67.Permits.exchangeServices
#print axioms MA.Permits67.Permits.reciprocity
#print axioms MA.Permits67.Permits.carryThrough
#print axioms MA.Permits67.Permits.liabilityThreshold
#print axioms MA.Permits67.Permits.missedReport
#print axioms MA.Permits67.Permits.receiptShift
#print axioms MA.Permits67.Permits.planContinuity
#print axioms MA.Permits67.Permits.concurrentNotice
#print axioms MA.Permits67.Permits.suspendFirst
#print axioms MA.Permits67.Permits.annualReturn
#print axioms MA.Permits67.Permits.revisedPlan
#print axioms MA.Permits67.Permits.newspapers
#print axioms MA.Permits67.Permits.contractDisclosures
#print axioms MA.Permits67.Permits.schoolRequest
#print axioms MA.Permits67.Permits.reviewVersusBan
#print axioms MA.Permits67.Permits.denialClock
#print axioms MA.Permits67.Permits.interimWindow
#print axioms MA.Permits67.Permits.dualReport
#print axioms MA.Permits67.Permits.registryVisibility
#print axioms MA.Permits67.Permits.listedRefusal
#print axioms MA.Permits67.Permits.twoForums
#print axioms MA.Permits67.Permits.forumSlack
#print axioms MA.Permits67.Permits.succession
#print axioms MA.Permits67.Permits.annualVersusAmend
#print axioms MA.Permits67.Permits.noGeneralOverride
#print axioms MA.Permits67.Permits.capacityReview
#print axioms MA.Permits67.Permits.invitedTwice
#print axioms MA.Permits67.Permits.commentLag
#print axioms MA.Permits67.Permits.nineDayOffset
#print axioms MA.Permits67.Permits.optionalRing
#print axioms MA.Permits67.Permits.paymentNotGuarantee
#print axioms MA.Permits67.Permits.insuranceGap
#print axioms MA.Permits67.Permits.affiliates
#print axioms MA.Permits67.Permits.capitalFloor
#print axioms MA.Permits67.Permits.rotatingRatios
#print axioms MA.Permits67.Permits.responseReport
#print axioms MA.Permits67.Permits.ethicsBands
#print axioms MA.Permits67.Permits.differentAnchors
#print axioms MA.Permits67.Permits.interviewBoundary
#print axioms MA.Permits67.Permits.replacement
#print axioms MA.Permits67.Permits.communityInvariant
#print axioms MA.Permits67.Permits.grossThreshold
#print axioms MA.Permits67.Permits.assessmentHearing
#print axioms MA.Permits67.Permits.languageAccess
#print axioms MA.Permits67.Permits.recordException
#print axioms MA.Permits67.Permits.wetlandOverlap
#print axioms MA.Permits67.Permits.professionalEvidence
#print axioms MA.Permits67.Permits.residentSeat
#print axioms MA.Permits67.Permits.noticeCoverage
#print axioms MA.Permits67.Permits.lateTermination
#print axioms MA.Permits67.Permits.grandfatherAsymmetry
#print axioms MA.Permits67.Permits.creditLand
#print axioms MA.Permits67.Permits.mixedScope
#print axioms MA.Permits67.Permits.alternateDesign
#print axioms MA.Permits67.Permits.projectType
#print axioms MA.Permits67.Permits.seasonalDeed
#print axioms MA.Permits67.Permits.interimSupply
#print axioms MA.Permits67.Permits.threeDuties
#print axioms MA.Permits67.Permits.methodAndProgram
#print axioms MA.Permits67.Permits.downstreamCount
#print axioms MA.Permits67.Permits.agencyObjection
#print axioms MA.Permits67.Permits.hearingVersusSupplement
#print axioms MA.Permits67.Permits.separateCalendars
#print axioms MA.Permits67.Permits.independentAccess
#print axioms MA.Permits67.Permits.phasedGroups
#print axioms MA.Permits67.Permits.independentSource
#print axioms MA.Permits67.Permits.emergencyReserve
#print axioms MA.Permits67.Permits.permitBeforeRegistration
#print axioms MA.Permits67.Permits.silenceGate
#print axioms MA.Permits67.Permits.independentAuthority
#print axioms MA.Permits67.Permits.closureDates
#print axioms MA.Permits67.Permits.seventhDay
#print axioms MA.Permits67.Permits.dualArchive
#print axioms MA.Permits67.Permits.recipientDocument
#print axioms MA.Permits67.Permits.dualSilence
#print axioms MA.Permits67.Permits.deedDeadline
#print axioms MA.Permits67.Permits.storageException
#print axioms MA.Permits67.Permits.localStanding
#print axioms MA.Permits67.Permits.twoOffices
#print axioms MA.Permits67.Permits.emergencyDisclosure
#print axioms MA.Permits67.Permits.consolidated
#print axioms MA.Permits67.Permits.laterDiscovery
#print axioms MA.Permits67.Permits.protectedEffect
#print axioms MA.Permits67.Permits.preferencesCannotCure
#print axioms MA.Permits67.Permits.stagedFinding
#print axioms MA.Permits67.Permits.comparisonAdoption
#print axioms MA.Permits67.Permits.federalDeparture
#print axioms MA.Permits67.Permits.reportDeviation
#print axioms MA.Permits67.Permits.sourcePending
#print axioms MA.Permits67.Permits.advertisedHire
#print axioms MA.Permits67.Permits.lateRenewal
#print axioms MA.Permits67.Permits.municipalReports
#print axioms MA.Permits67.Permits.redundantFleetLimit
#print axioms MA.Permits67.Permits.fleetReverse
#print axioms MA.Permits67.Permits.reservePetition
#print axioms MA.Permits67.Permits.planningCommitment
#print axioms MA.Permits67.Permits.cambridgeSupply
#print axioms MA.Permits67.Permits.fleetScope
#print axioms MA.Permits67.Permits.permanentInventory
#print axioms MA.Permits67.Permits.freezeTransfer
#print axioms MA.Permits67.Permits.airportCap
#print axioms MA.Permits67.Permits.specialUse
#print axioms MA.Permits67.Permits.orderClocks
#print axioms MA.Permits67.Permits.serviceChange
#print axioms MA.Permits67.Permits.monitoringOutside
#print axioms MA.Permits67.Permits.tunnelTrack
#print axioms MA.Permits67.Permits.advanceNotice
#print axioms MA.Permits67.Permits.paradeReach
#print axioms MA.Permits67.Permits.idleIntervals
#print axioms MA.Permits67.Permits.registrationOverride
#print axioms MA.Permits67.Permits.substitutionMeeting
#print axioms MA.Permits67.Permits.substitutePerformance
