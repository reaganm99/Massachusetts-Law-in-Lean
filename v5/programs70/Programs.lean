import Std
namespace MA.Programs70.Programs
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21/Section43A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21I/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section14A
-- https://www.mass.gov/regulations/248-CMR-1000-uniform-state-plumbing-code
-- https://www.mass.gov/regulations/248-CMR-500-amendments-to-nfpa-54
-- https://www.mass.gov/regulations/248-CMR-700-large-gas-utilization-equipment
-- https://www.mass.gov/regulations/301-CMR-4100-toxic-or-hazardous-substance-list
-- https://www.mass.gov/regulations/309-CMR-200-introductory-provisions
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1300-adopting-inland-wetland-orders-0
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-1600-site-assignment-regulations-for-solid-waste-facilities
-- https://www.mass.gov/regulations/310-CMR-2200-drinking-water
-- https://www.mass.gov/regulations/310-CMR-2700-underground-injection-control-regulations
-- https://www.mass.gov/regulations/310-CMR-3000-hazardous-waste
-- https://www.mass.gov/regulations/310-CMR-3200-land-application-of-sludge-and-septage-0
-- https://www.mass.gov/regulations/310-CMR-400-timely-action-schedule-and-fee-provisions-0
-- https://www.mass.gov/regulations/310-CMR-4200-certification-and-operation-of-environmental-analysis-laboratories-0
-- https://www.mass.gov/regulations/310-CMR-700-air-pollution-control-0
-- https://www.mass.gov/regulations/310-CMR-7100-industrial-wastewater-regulations-for-photo-processors-and-printers-0
-- https://www.mass.gov/regulations/310-CMR-7700-collection-and-recycling-of-mercury-added-thermostats
-- https://www.mass.gov/regulations/310-CMR-900-waterways
-- https://www.mass.gov/regulations/313-CMR-1100-watershed-protection
-- https://www.mass.gov/regulations/313-CMR-400-interbasin-transfer
-- https://www.mass.gov/regulations/314-CMR-1600-notification-requirements-to-promote-public-awareness-of-sewage-pollution-0
-- https://www.mass.gov/regulations/314-CMR-400-massachusetts-surface-water-quality-standards
-- https://www.mass.gov/regulations/322-CMR-1400-regulation-of-aquaculture-products
-- https://www.mass.gov/regulations/322-CMR-1500-management-of-marine-aquaculture
-- https://www.mass.gov/regulations/322-CMR-1600-shellfish-sanitation-harvest-handling-and-management
-- https://www.mass.gov/regulations/322-CMR-400-fishing-and-shellfish-equipment
-- https://www.mass.gov/regulations/322-CMR-500-northern-shrimp
-- https://www.mass.gov/regulations/322-CMR-600-regulation-of-catches
-- https://www.mass.gov/regulations/330-CMR-1000-prevention-of-the-spread-of-rabies
-- https://www.mass.gov/regulations/330-CMR-1400-manufacture-sale-and-distribution-of-commercial-feed-other-than-pet-food
-- https://www.mass.gov/regulations/330-CMR-1600-horses
-- https://www.mass.gov/regulations/330-CMR-2700-standards-and-sanitation-requirements-for-grade-a-raw-milk
-- https://www.mass.gov/regulations/330-CMR-400-cattle
-- https://www.mass.gov/regulations/330-CMR-800-apiary-inspection-regulations
-- https://www.mass.gov/regulations/333-CMR-1100-rights-of-way-management
-- https://www.mass.gov/regulations/333-CMR-1200-protection-of-groundwater-sources-of-public-drinking-water-supplies-from-non-point-source-pesticide-contamination
-- https://www.mass.gov/regulations/333-CMR-1300-standards-for-application
-- https://www.mass.gov/regulations/333-CMR-400-pesticide-advisory-councils
-- https://www.mass.gov/regulations/345-CMR-100-low-level-radioactive-waste-management-plan
-- https://www.mass.gov/regulations/360-CMR-1000-sewer-use
-- https://www.mass.gov/regulations/950-CMR-3200-public-records-access


--@ 12675 12676 12678 | 自2022年7月6日起，默认最晚通告同时受实际知悉和合理应知后两小时所限 | 仅16.04的计时上界，已属须告事件，无推定或延期；培训等已计入应知，尽快履行仍独立
theorem twoClocks (actual prudent sent : Nat) (inForce : Bool) :
    (inForce ∧ sent > min actual prudent + 120) ↔
    (inForce ∧ (sent > actual + 120 ∨ sent > prudent + 120)) := by grind

--@ 12676 12678 | 合流制仪表信号未能及时确认时，以推定和更早应知中在先者计，普通通告自发信至多四或六小时 | 已收仪表通讯，零时为仪表发送，未更早实知，24小时全周驻员与否，未延期，单位分钟
theorem meteredLimit (allHours : Bool) (prudent sent : Nat) :
    sent ≤ min prudent (if allHours then 120 else 240) + 120 ↔
    sent ≤ prudent + 120 ∧ sent ≤ (if allHours then 240 else 360) := by
  cases allHours <;> simp <;> omega

--@ 12678 | 一般两小时改用获批必要延长期后，改变最迟时限判定恰在原限之后至批准上限且总计不逾24小时 | 假设监测不够及时或可靠，已书面准予必要较长期，从发现起算，不豁免改进
theorem extensionTotal (approved elapsed : Nat) (h : 120 < approved) (cap : approved ≤ 1440) :
    ((elapsed ≤ approved ∧ ¬ elapsed ≤ 120) ↔ 120 < elapsed ∧ elapsed ≤ approved ∧ elapsed ≤ 1440) ∧
    ¬(1441 ≤ approved) := by omega

--@ 12677 12683 | 另受第12章管制的卫生溢流只因故障路径新增通知时，市镇警告义务还取决于收悉，毋须另等两小时 | 已流入本州地表水，故障指泵站或关联压力管致溢流，设计单位加仑每日，高流量路径含容量不足等全要件，市镇直接受影响
theorem overflowThreshold (viaOutlet highFlow failure received : Bool) (design : Nat) :
    (((viaOutlet ∨ highFlow ∨ failure ∧ design ≥ 1000000) ∧ ¬ (viaOutlet ∨ highFlow)) ↔
    (¬viaOutlet ∧ ¬highFlow ∧ failure ∧ 1000000 ≤ design)) ∧
    (((viaOutlet ∨ highFlow ∨ failure ∧ design ≥ 1000000) ∧ received ∧ ¬ (viaOutlet ∨ highFlow)) ↔
    (received ∧ ¬viaOutlet ∧ ¬highFlow ∧ failure ∧ 1000000 ≤ design)) := by grind

--@ 12683 12684 | 对合流或部分处理含混合排放，若误把超时或必要改作两者兼具，恰漏判两类未发警告 | 直接受影响市镇卫生机关已收通告，持续分钟，必要性由机关认定；只论16.10(2)(i)漏发，不自动处罚
theorem warningOmission (minutes : Nat) (necessary sent : Bool) :
    ((120 < minutes ∨ necessary) ∧ ¬sent ∧ ¬(120 < minutes ∧ necessary)) ↔
    (¬sent ∧ ((120 < minutes ∧ ¬necessary) ∨ (minutes ≤ 120 ∧ necessary))) := by grind

--@ 12678 | 首告已经报告终止才免八小时更新，事后在八小时内结束仍须首次更新 | 属16.03，计时从实际首告起，限定八小时节点，持续排放另有后续要求
theorem eightHour (reported endedAtEight : Bool) (consistent : reported → endedAtEight) :
    ((¬reported ∧ endedAtEight) ∨ ¬endedAtEight) ↔ ¬reported := by grind

--@ 12676 12678 12680 12683 | 须加发媒体却未触发合流计划公告翻译与警告译文条款，恰在收入达标而英语不足比例未达标且两大媒体都未专门服务时 | 一个受影响市镇仅一社区，无其他环境正义标准，比例分母均正，固定识别且译文适宜；另有警告
theorem mediaWithoutTranslation (income state limited households : Nat) (first second : Bool) :
    ((100 * income ≤ 65 * state ∨ 100 * limited ≥ 25 * households) ∧
      ¬(first ∨ second) ∧ ¬ (100 * limited ≥ 25 * households)) ↔
      (20 * income ≤ 13 * state ∧ 4 * limited < households ∧ ¬first ∧ ¬second) := by grind

--@ 12676 12678 12684 | 已达到英语门槛且两大媒体均已收到，欠缺指定额外媒体的违规恰在两家都不专门服务且未另送时 | 只一群体，无额外计划收件人，另送限至少一家主要服务该群体的新闻机构
theorem mediaViolation (first second added : Bool) (limited households : Nat)
    (h : 4 * limited ≥ households) :
    ¬ ((4 * limited ≥ households ∧ ¬first ∧ ¬second) → added) ↔
    ¬(first ∨ second ∨ added) := by grind

--@ 12680 | 最终合流方案通常截止日与书面评论期不同，执行令替换提交日并不移动同一公告的评论终日 | 通常截止为2023年1月12日，按提交并同日刊发后顺数30天，日期同轴；只比监管设定的两种提交上限
theorem commentDate (ordinary alternative published elapsed : Nat) (other : Bool) :
    ((published ≤ (if other then alternative else ordinary) ∧ published + elapsed ≤ published + 30) ↔
    ((other → published ≤ alternative) ∧ (¬other → published ≤ ordinary) ∧ elapsed ≤ 30)) := by
  cases other <;> simp <;> omega

--@ 12681 12684 | 上月无合流排放的合流许可人未报零与未按时修正上年资料，是可并存的独立缺报路径 | 在2月15日届满回看，分别为一月零报告及上年须修正资料，按指定格式与系统，后项本月1日前含当日
theorem zeroAndCorrection (zeroFiled needsCorrection correctedByFirst : Bool) :
    ((¬zeroFiled ∨ needsCorrection ∧ ¬correctedByFirst) ↔
    ¬(zeroFiled ∧ (needsCorrection → correctedByFirst))) ∧
    ((zeroFiled ∧ needsCorrection ∧ ¬correctedByFirst) →
    ¬(zeroFiled ∧ (needsCorrection → correctedByFirst))) := by grind

--@ 12682 | 停用出水口不能绕开无重大威胁判断，错误括号会不当地放行的精确域 | 许可人已申请；五年无重大排放与风险均经有权机关判断，书面豁免裁量，非自动权利
theorem waiverGrouping (retired quiet safe : Bool) :
    ((retired ∨ quiet ∧ safe) ∧ ¬((retired ∨ quiet) ∧ safe)) ↔
    retired ∧ ¬safe := by grind


--@ 12675 12682 19771 | 即使无须另加特别条件，只要同时适用州法，书面、五年上限与列明豁免条件仍会筛掉一部分仅通过条例形式检验的方案 | 限双重范围，事前申请且实质条件已定；给定主管机关无更短期限，以整年计，不认定本来无权限
theorem waiverWritten (years : Nat) (written statesTerms : Bool) :
    ((written ∧ 0 < years ∧ years ≤ 5) ∧
    ¬(written ∧ statesTerms ∧ 0 < years ∧ years ≤ 5)) ↔
    (written ∧ 1 ≤ years ∧ years ≤ 5 ∧ ¬statesTerms) := by grind

--@ 12678 12683 | 临时警告牌译文转引若按相邻同类规则修正，会单独增加提供起时及持续时间译文的检查 | 假设310指向悬空即不附加该检查，改读314，信息已知，译文均适宜且涉英语不足社区；排除其他独立缺陷，不擅改法规
theorem signReading (start duration rest : Bool) :
    ((rest ∧ ¬(rest ∧ start ∧ duration)) ↔ rest ∧ (¬start ∨ ¬duration)) ∧
    ((¬rest ∨ (start ∧ duration)) → ((rest ∧ start ∧ duration) ↔ rest)) := by grind


--@ 12649 | 已随机入选者仍须培训并为过去五年两章均无违规出证，只查一章会漏掉第二章违规 | 假定据实出证，限Quabbin受控项目参入，另须指定期间本人使用许可和有效州照；违规仅可能立即撤证
theorem selectedApplicant (course clean131 clean92A permit license : Bool) :
    ((course ∧ clean131 ∧ permit ∧ license) ∧
      ¬(course ∧ clean131 ∧ clean92A ∧ permit ∧ license)) ↔
    (permit ∧ license ∧ course ∧ clean131 ∧ ¬clean92A) := by grind

--@ 12650 12651 12652 | 固定潮汐查尔斯河上侧水源，仅转到高潮线下方且不属同镇延伸例外时，提高现率分支才触发 | 目的地同一潮段非等高，地势归属已核，非资本改良，无其他法定例外；仅界定程序范围，增加按法定现率计
theorem tidalReview (elev high proposed existing : Nat) (extended : Bool)
    (noTie : elev ≠ high) :
    ((¬(high < elev) ∧ ¬extended ∧ existing < proposed) ↔
     (elev < high ∧ ¬extended ∧ proposed > existing)) ∧
    ((high < elev ∨ extended) → ¬(elev < high ∧ ¬extended ∧ proposed > existing)) := by grind

--@ 12650 | 即使现率不增加，合理预期会增加调出能力的资本改良仍落入程序 | 已确认跨流域，无其他豁免，仅比两扩大情形，不预断重大性或批准
theorem basinCapital (existing proposed : Nat) (capital foreseeable : Bool) :
    ((proposed > existing ∨ capital ∧ foreseeable) ∧ ¬(proposed > existing)) ↔
    capital ∧ foreseeable ∧ proposed ≤ existing := by grind

--@ 12862 | 养殖鱼片虽可持有不合一般商业捕捞标准的产品，出售环节仍须标签并明示养殖身份 | 限本州也有野捕上岸且受管制的鱼种，非活体，标签含净重等六项，其他条件固定
theorem fishLabels (labelled identified standard : Bool) :
    ((labelled ∧ identified) ∧ ¬(labelled ∧ identified ∧ standard) ↔
      (¬standard ∧ labelled ∧ identified)) ∧
    (¬identified → ¬(labelled ∧ identified)) := by grind

--@ 12863 | 低于野生尺寸的养殖硬壳蛤首购和后续出售检查不能仅凭标签或外运资格之一通过 | 固定合格养殖者或持证雇员、首购买方与基本贝类标签，须达养殖尺寸、附二择一声明、买方具卫生部门州外资质且外售
theorem quahogResale (size raised farmed certified outside : Bool) :
    ((size ∧ (raised ∨ farmed) ∧ certified) ∧ outside) ↔
    ((raised ∧ certified ∧ outside ∧ size) ∨ (farmed ∧ certified ∧ outside ∧ size)) := by grind

--@ 12873 | 未经书面授权的鱼类放回例外同时要求来源合法及立即原址 | 固定海岸水域，来源限定合法捕捞或科研采集，仅考察第1款
theorem promptReturn (written lawful research immediate samePlace : Bool) :
    (¬written ∧ ¬((lawful ∨ research) ∧ immediate ∧ samePlace)) ↔
    (¬written ∧ (¬immediate ∨ ¬samePlace ∨ (¬lawful ∧ ¬research))) := by grind

--@ 12879 | 商业牡蛎上岸记录中仅允许首购买方资料后补，季内各项均齐而买方收货才记恰为严格即填模型的误拒 | 5月19日至10月19日，MMDD有效日期，已携带指定日志，其他栏目上岸即记，相关定义据16.07(3)(d)的明示义务
theorem logAtLanding (date : Nat) (other buyerNow buyerOnReceipt : Bool) :
    ((519 ≤ date ∧ date ≤ 1019 ∧ other ∧ (buyerNow ∨ buyerOnReceipt)) ∧
      ¬(519 ≤ date ∧ date ≤ 1019 ∧ other ∧ buyerNow)) ↔
    (519 ≤ date ∧ date ≤ 1019 ∧ other ∧ ¬buyerNow ∧ buyerOnReceipt) := by grind

--@ 12880 | 同一市镇内部移植免缴，跨镇两来源每蒲式耳一美元，与全量计费相等恰无内部量 | 给定年度结算时已依法纳入项目的三批整蒲式耳，接收镇或其代办向州缴费，年度分配另计
theorem municipalityFee (internal sourceA sourceB : Nat) :
    (sourceA + sourceB = internal + sourceA + sourceB ↔ internal = 0) ∧
    (sourceA + sourceB ≤ internal + sourceA + sourceB) ∧
    ((sourceA + sourceB = 0) ↔ sourceA = 0 ∧ sourceB = 0) := by omega

--@ 12895 | 大波士顿港定区沉网禁用即使持有专项签注仍自5月15日至11月1日含首尾适用 | 固定在4.04(4)(b)线内实际布设，MMDD有效日期，仅合并签注和当季禁令，不据此认定其他时段可作业
theorem harborClosure (date : Nat) (endorsement : Bool) :
    (¬endorsement ∨ (515 ≤ date ∧ date ≤ 1101)) ↔
    ¬(endorsement ∧ (date < 515 ∨ 1101 < date)) := by grind

--@ 12897 | 固定网提前解禁时，1A区活动网原五月窗口损失恰为生效日至15日，损失天数为16减解除日 | 同年五月内解除且依法公告，有CAP及北岸签注，原窗口前提满足，只检验该特别收缩，未认定任何年份实际解除
theorem coupledSeason (lift day : Nat) (h : 1 ≤ lift) :
    ((day ≤ 15 ∧ ¬(day ≤ 15 ∧ ¬(lift < 15 ∧ lift ≤ day))) ↔
    (lift < 15 ∧ lift ≤ day ∧ day ≤ 15)) ∧
    ((if lift < 15 then 16 - lift else 0) + (if lift < 15 then lift - 1 else 15) = 15) := by
  by_cases early : lift < 15 <;> simp [early] <;> omega

--@ 12908 | 捕虾网加固与防磨装置不能并用，各自都可能通过此项检验，合用不通过 | 只验第2款明文互斥，非开捕许可，不推断当前渔季或其他规格
theorem netPair (reinforced cover : Bool) :
    ((reinforced → ¬cover) ↔ (¬reinforced ∧ ¬cover) ∨
      (reinforced ∧ ¬cover) ∨ (¬reinforced ∧ cover)) ∧
    (∃ other : Bool, reinforced → ¬other) ∧
    (∃ other : Bool, other → ¬cover) := by
  exact ⟨by grind, ⟨false, by simp⟩, ⟨false, by simp⟩⟩

--@ 12917 | 对两种列明物种之一的持有、出售或要约禁令适用于任何人，错限许可人会漏掉无证主体 | 限第3款列举行为，物种与持有已按定义认定，未将单独运输或进口名词增列为本款行为
theorem permitPurpose (named holds sells offers licensed : Bool) :
    ((named ∧ (holds ∨ sells ∨ offers)) ∧ ¬(licensed ∧ named ∧ (holds ∨ sells ∨ offers))) ↔
    ¬licensed ∧ named ∧ (holds ∨ sells ∨ offers) := by grind


--@ 13032 | 隔离期间仅有口头许可不能解除限制，行为改变或健康变化要求保管人立即通知四方 | 限第4及7款，动物仍存活，第7款书面授权是必要门槛，不断言足以解除
theorem quarantineNotice (changed ill officeWritten inspectorWritten allFour : Bool) :
    (((changed ∨ ill) → allFour) ∧ (officeWritten ∨ inspectorWritten)) ↔
    (¬(changed ∨ ill) ∨ allFour) ∧ ¬(¬officeWritten ∧ ¬inspectorWritten) := by grind

--@ 13032 13035 | 死亡时隔离本身足以使保管人通知及检查员职责同现，后者还覆盖有特定抓咬史的非隔离死亡 | 只核职责主体触发，抓咬对象限人或其他家养动物，不涉及处置方法
theorem inspectorScope (inQuarantine contact : Bool) :
    ((inQuarantine ∨ contact) ∧ ¬inQuarantine ↔ contact ∧ ¬inQuarantine) ∧
    (inQuarantine → inQuarantine ∧ (inQuarantine ∨ contact)) := by grind

--@ 13068 | 法定提示已充分包含于现有标签时不必重复，单有其他警示不能自动免除 | 限已触发第1款提示义务的饲料，分别检验使用说明及警示，排除辨识不清的分数
theorem labelDuplication (directions caution newDirections newCaution : Bool) :
    ((¬directions → newDirections) ∧ (¬caution → newCaution)) ↔
    (directions ∧ caution ∨ directions ∧ newCaution ∨ newDirections ∧ caution ∨
     newDirections ∧ newCaution) := by grind

--@ 13070 | 两类受管制草籽的每磅上限不可合并；总数104时只有4与100的分配同时达标 | 属第2款售予终端或商业饲料用途筛余物等，已分类，限成品计数
theorem seedBalance (prohibited restricted : Nat) (total : prohibited + restricted = 104) :
    (prohibited ≤ 4 ∧ restricted ≤ 100) ↔
    (prohibited = 4 ∧ restricted = 100) := by omega

--@ 13082 | 马匹满六个月当天展会的超龄条件尚未触发，出售已无幼驹豁免；此前豁免还须随母且母证合格 | 月龄按周年界精确比较，固定本驹无证，分别看(1)(a)与(b)证件要求，非一般准入
theorem equineBoundary (age : Nat) (withDam damProof : Bool) :
    ((¬(age > 6) ∧ ¬(age < 6 ∧ withDam ∧ damProof)) ↔
    (age = 6 ∨ age < 6 ∧ (¬withDam ∨ ¬damProof))) ∧
    ((age = 6) → ¬(age > 6) ∧ ¬(age < 6 ∧ withDam ∧ damProof)) := by grind

--@ 13123 13134 | 同一经营者出售并供给指定厂，奶牛从两头增到三头改变奶场及生产者定义，转发记录给生产者的身份门槛同时改变 | 固定场所自产，销售且供厂，已产生27.13(4)(g)所述结果；不排除其他身份和上位义务
theorem dairyRecord (cows : Nat) (sold supplies : Bool) :
    (((2 < cows + 1 ∧ sold) ∧ supplies) ∧ ¬((2 < cows ∧ sold) ∧ supplies)) ↔
    (cows = 2 ∧ sold ∧ supplies) := by grind

--@ 13124 | 产区失去认可时，州认定与法定期限内全群合格任一可保留加工来源门槛 | 限第1款加工或制造，其他资质不变，时距按两次检查周年比较，只查凭证
theorem dairyAccreditation (lost stateApproved wholePassed : Bool) (gap : Nat) :
    (¬lost ∨ lost ∧ (stateApproved ∨ wholePassed ∧ gap ≤ 12)) ↔
    ¬(lost ∧ ¬stateApproved ∧ (¬wholePassed ∨ 12 < gap)) := by grind

--@ 13126 13127 | 1993年7月起两类A级原奶的体细胞法定上限一致；先前加工档独过的区间恰为逾75万至100万 | 比固定文本中的两处上限，既有每毫升记录，历史仅作旧档假设，不断言旧版零售同期施行
theorem gradeAlignment (count : Nat) (later : Bool) :
    ((count ≤ (if later then 750000 else 1000000) ∧ ¬count ≤ 750000) ↔
    (¬later ∧ 750000 < count ∧ count ≤ 1000000)) ∧
    (later → ((count ≤ (if later then 750000 else 1000000)) ↔ count ≤ 750000)) := by
  cases later <;> simp <;> omega

--@ 13126 13127 13128 13129 | 加工条款引27.07而零售条款印成自引，零售另受27.07直接规定与27.08叠加；只改自引不改变合并结果 | 限A级加工或零售二选一，固定两类自身标准与共同条款，印刷自引按不新增27.07检查处理；假设修正，不认定已修
theorem milkReference (retail own common extra : Bool) :
    (((own ∧ (¬retail → common)) ∧ common ∧ (retail → extra)) ↔
      ((own ∧ common) ∧ common ∧ (retail → extra))) ∧
    (((own ∧ (¬retail → common)) ∧ ¬(own ∧ common)) ↔
    (own ∧ retail ∧ ¬common)) := by grind

--@ 13129 | 从灌装起的通常五日销售上限在主管机关缩短后，只有原上限内的尾段改判 | 给定为消费者利益依法缩短至正数整日，按完整时距比，不换算日历标签
theorem milkDeadline (elapsed shorter : Nat) (h : 0 < shorter) (short : shorter < 5) :
    ((elapsed ≤ 5 ∧ ¬elapsed ≤ shorter) ↔
      (shorter + 1 ≤ elapsed ∧ elapsed ≤ 5)) ∧ (1 ≤ 5 - shorter ∧ 5 - shorter ≤ 4) := by omega

--@ 13219 13222 | 州主管部门授权联邦检查与持有人书面请求是不同法律路径，后者要求完整权利负担信息 | 限州内饲养场所，固定合格人员且其余信息完整，授权与书面请求独立给定，曾受监督情形须列时地
theorem cattleAuthority (authorized written claims prior dates : Bool) :
    ((authorized ∧ ¬(written ∧ claims ∧ (prior → dates))) ↔
    (authorized ∧ (¬written ∨ ¬claims ∨ (prior ∧ ¬dates)))) ∧
    ((written ∧ claims ∧ ¬prior ∧ ¬authorized) →
    (written ∧ claims ∧ (prior → dates)) ∧ ¬authorized) := by grind

--@ 13218 13223 | 对受指定限制的牲畜，逾72小时仍进入即时屠宰时间定义，须特殊事由加有权人员书面延长，市场价值评估仍须履行 | 直达认可中心等固定，只判法定时间定义与估价，延长须已准且涵盖实际时距，非运输许可
theorem cattleValuation (hours : Nat) (extraordinary approved appraised : Bool) :
    ((72 < hours ∧ (hours ≤ 72 ∨ extraordinary ∧ approved)) ∧ appraised) ↔
    (appraised ∧ extraordinary ∧ approved ∧ 72 < hours) := by grind

--@ 13224 | 两个市镇的备案与显著张贴不能跨镇抵销，若各有一次完成，两镇均欠至少一项 | 假设每镇每项至多一次，法定责任人为各自检查员
theorem eachInspector (fileA fileB postA postB : Nat)
    (f : fileA + fileB = 1) (p : postA + postB = 1) (a : fileA + postA = 1) :
    (fileB + postB = 1) ∧ (fileA = 0 ∨ postA = 0) ∧ (fileB = 0 ∨ postB = 0) := by omega

--@ 13234 13237 | 无所有权的管理者同属养蜂人，知悉指定事件后两日内书面或指定电话任一通知 | 单位小时，依法知悉，固定管理或所有，收件人为首席检查官
theorem managerNotice (owner manager written phone : Bool) (delay : Nat) :
    (((owner ∨ manager) ∧ ¬(delay ≤ 48 ∧ (written ∨ phone))) ∧ ¬owner) ↔
    (manager ∧ ¬owner ∧ (48 < delay ∨ ¬written ∧ ¬phone)) := by grind

--@ 13236 | 新设备与在用蜂群设备是两项例外，处所暴露分支须另具风险 | 仅第2款，固定蜂箱部件范围，未解除第1款一般义务
theorem hiveException (outside openBuilding risk fresh occupied : Bool) :
    ((outside ∨ openBuilding) ∧ risk ∧ ¬(fresh ∨ occupied)) ↔
    ¬(fresh ∨ occupied ∨ ¬risk ∨ ¬outside ∧ ¬openBuilding) := by grind

--@ 13261 | 敏感区退距争议适用最严格值，较窄规则单独合格仍可能不足 | 只论同方向最小距离的两项争议，行政机关另加条件已固定，不给作业许可
theorem disputedSetback (actual first second : Nat) :
    (actual ≥ max first second ↔ (actual ≥ first ∧ actual ≥ second)) ∧
    ((actual ≥ min first second ∧ actual < max first second) ↔
    ((first ≤ actual ∧ actual < second) ∨ (second ≤ actual ∧ actual < first))) := by omega

--@ 13280 | 临公共道路强制告示的撤牌窗口为两项下界较晚者至限制期满后48小时，最短可收缩为一点 | 固定农业用途、法定警示等级及分类且距道路范围内，时距同起点，假设正好于操作结束起算限制期
theorem postedWindow (restriction removal : Nat) :
    ((48 ≤ removal ∧ restriction ≤ removal ∧ removal ≤ restriction + 48) ↔
     (max 48 restriction ≤ removal ∧ removal ≤ restriction + 48)) ∧
    (restriction + 48 - max 48 restriction = min 48 restriction) := by omega

--@ 13283 | 资格可经直接督导满足，签约前的核准消费者资料不能以事后补给替代 | 属本节地下白蚁防治，43类资格，提供人为施作方或其雇主；另行检查其余义务
theorem consumerBulletin (certified supervised approved : Bool) (provided contract : Nat) :
    ((certified ∨ supervised) ∧ approved ∧ provided < contract) ↔
    ¬((¬certified ∧ ¬supervised) ∨ ¬approved ∨ contract ≤ provided) := by grind

--@ 13285 | 花期指定作物的调查义务必须并查名册与已知农业场所，尚未发现蜂场不能免除调查 | 仅第2款有蜂类警示的适用项目，发现范围内蜂场另须提前24小时通知，未断言第1款产品批准状态
theorem apiaryInquiry (roster sites found : Bool) (notice : Nat) :
    ((roster ∧ sites ∧ (found → 24 ≤ notice)) ↔
    ¬(¬roster ∨ ¬sites ∨ found ∧ notice < 24)) ∧
    (¬found → ((roster ∧ sites ∧ (found → 24 ≤ notice)) ↔ roster ∧ sites)) := by grind


--@ 13275 29198 | 已触发的年度报告不报可落入第14条违规民事路径，首次违规即使明知也未达该段刑事门槛 | 333 CMR 12.07，主补给区列名且未豁免，替代地址合法填报视满足；仅一项一次规则违反，无其他违法，第12.08印引13另析
theorem reportingSanction (listed zone exempt filed previous knowing : Bool) :
    let breach := listed ∧ zone ∧ ¬exempt ∧ ¬filed
    (((breach ∧ ¬(breach ∧ previous ∧ knowing)) ↔
    (listed ∧ zone ∧ ¬exempt ∧ ¬filed ∧ (¬previous ∨ ¬knowing))) ∧
    ((breach ∧ ¬previous ∧ knowing) → breach ∧ ¬(breach ∧ previous ∧ knowing))) := by grind

--@ 13276 29197 29198 29199 | 印引13的孤立查找取不到罚款上限，合并直接适用的14及14A后不论是否补正引文，单日民事金额上界相同 | 假设12章规则有效且属本法，单项已证违规，法院路径与可另加的行政路径分开；一年内同种警告已收与否作参数，非必罚
theorem penaltyLink (warning corrected : Bool) :
    let judicial := if corrected then 10000 else 0
    let admin := if warning then 1000 else 0
    (max judicial 10000 + admin = (if warning then 11000 else 10000)) ∧
    ((judicial = 0) ↔ ¬corrected) := by
  cases warning <;> cases corrected <;> decide

--@ 13277 29197 29199 | 对计划决定的听证须限期书面收到，行政罚听证另有送件方式，两项即使同日起算也可能只合一项 | 已属12.09计划处分与14A合法通知；两项均第21日止，第13条允许不超21日；固定同日书面实收，certified 限挂号并要求回执，暂不处理邮递在途
theorem hearingRoutes (elapsed : Nat) (hand certified : Bool) :
    (elapsed ≤ 21 ∧ ¬(elapsed ≤ 21 ∧ (hand ∨ certified))) ↔
    (elapsed ≤ 21 ∧ ¬hand ∧ ¬certified) := by grind

--@ 11854 17341 | 环保厅记录费转用公共记录标准，四小时以内不收工时费，之后按最低胜任费率与25美元中较低者限额 | 限机构可计费工时整小时，每小时分计，已及时合规回应，非免费公开资料，无减免，不计介质和邮费
theorem depRecords (hours cents : Nat) (positive : 0 < cents) :
    (((hours - 4) * min cents 2500 = 0) ↔ hours ≤ 4) ∧
    ((hours - 4) * min cents 2500 ≤ (hours - 4) * 2500) := by
  constructor
  · rw [Nat.mul_eq_zero]
    omega
  · exact Nat.mul_le_mul_left _ (by omega)

--@ 12484 12487 | 没有终端售出仍可因曾分销或要约而须建回收系统，单容器超过25美元的管理费不能以其他免费服务抵销 | 本州含汞温控器制造者，假定仅收一次计划管理费且为条款规定容器，整美元
theorem recyclingFee (distributed offer sold : Bool) (fee : Nat) :
    ((distributed ∨ offer ∨ sold) ∧ fee > 25 ∧ ¬(sold ∧ fee > 25)) ↔
    ((distributed ∨ offer) ∧ ¬sold ∧ 26 ≤ fee) := by grind

--@ 9980 9991 | 两种特殊排水工程都由工程师承担设计且无当然的检查员设计批准义务，前者另须终检前宣誓书 | 只比10.06的so-vent及10.17的虹吸屋面例外所列文字，非排除外部文书义务，其他安装仍受查
theorem roofAffidavit (soVent engineer otherInspection : Bool) (filed finalCheck : Nat) :
    ((engineer ∧ otherInspection) ∧ ¬(engineer ∧ otherInspection ∧
    (soVent → filed < finalCheck))) ↔
    engineer ∧ otherInspection ∧ soVent ∧ finalCheck ≤ filed := by grind

--@ 9981 | 异材连接的本项一般形式限制仅在本节和其他适用节均无专门规定时起作用 | 四种形式合并为合格标志，专门条款另审
theorem specialJoints (unlike here elsewhere listed : Bool) :
    ((unlike ∧ ¬here ∧ ¬elsewhere) → listed) ↔
    (¬unlike ∨ here ∨ elsewhere ∨ listed) := by grind

--@ 9982 | 另设替代端部清扫口时相同可达性与容量须并存，缺一仍不能用原口增装 | 仅10.08增装路径，存在替代口，容量按相同计量基准
theorem substituteAccess (sameAccess : Bool) (oldCap newCap : Nat) :
    ((sameAccess ∨ oldCap = newCap) ∧ ¬(sameAccess ∧ oldCap = newCap)) ↔
    ((sameAccess ∧ (oldCap < newCap ∨ newCap < oldCap)) ∨ (¬sameAccess ∧ oldCap = newCap)) := by grind

--@ 9983 | 委员会替代设计许可不当然解除地方卫生主管机关另行施加的维护监管 | 固定普通设计路径不符而已获特批，主管机关有权且可选择是否另设要求，其他强制规定另计
theorem designAndMaintenance (alternate ordered complied : Bool) :
    (alternate ∧ ¬(alternate ∧ (ordered → complied))) ↔
    (alternate ∧ ordered ∧ ¬complied) := by grind

--@ 9986 | 住宅厨房水槽例外区分洗碗机与便携洗衣机，普通非便携洗衣机不能借前者过关 | 假定厨房水槽、设备仅一类，直径按四分之一英寸，其他给排水条件另计
theorem sinkException (residential dishwasher portable : Bool) (diameter : Nat) :
    ((residential ∧ diameter ≥ 8) ∧ ¬(residential ∧ (dishwasher ∨ portable) ∧ diameter ≥ 8)) ↔
    (residential ∧ ¬dishwasher ∧ ¬portable ∧ 8 ≤ diameter) := by grind

--@ 9988 | 两类交叉连接装置中只要须其一就触发许可前批准函，授权代表出具亦可 | 限10.14的DEP或受托人函，其他文件独立
theorem delegatedApproval (first second agency delegate : Bool) :
    ((first ∨ second) → agency ∨ delegate) ↔
    ((first → agency ∨ delegate) ∧ (second → agency ∨ delegate)) := by grind

--@ 9990 | 改建通气例外不能以事后同意替代事前许可，且须其他途径已排除或不切实 | 限改造或变更的室外路径；同一时间不算事前
theorem earlierPermission (altered exhausted impractical : Bool) (permission work : Nat) :
    ((altered ∧ (exhausted ∨ impractical)) ∧ ¬(altered ∧ (exhausted ∨ impractical) ∧ permission < work)) ↔
    (altered ∧ (exhausted ∨ impractical) ∧ work ≤ permission) := by grind

--@ 9996 | 一般锅炉排水检查中，压力上限合格不能抵消直接接汽或缺少适用的回流保护 | 仅第1款b至d的三个必要筛查，水源连接指排污罐的饮用水连接，PSI整值，不读图推规范
theorem boilerScreen (pressure : Nat) (direct water protectedLine : Bool) :
    ((pressure ≤ 5) ∧ ¬(pressure ≤ 5 ∧ ¬direct ∧ (water → protectedLine))) ↔
    (pressure ≤ 5 ∧ (direct ∨ water ∧ ¬protectedLine)) := by grind

--@ 10021 | 厂商另加且属于电工许可范围的工作，核验证明蕴含核验已取证；两项审核差别恰在已取证未出示 | 限特殊连接，出示的证明真实有效，仅论必要门槛
theorem electricalEvidence (extraWork electrical obtained shown : Bool) (valid : shown → obtained) :
    (((extraWork ∧ electrical) → shown) → ((extraWork ∧ electrical) → obtained)) ∧
    ((((extraWork ∧ electrical) → obtained) ∧ ¬((extraWork ∧ electrical) → shown)) ↔
    (extraWork ∧ electrical ∧ obtained ∧ ¬shown)) := by grind

--@ 10022 | 小修或小型增补免压力检验仍需检查与认可的连接检验；已检验并批准路径另有永久标记义务 | 比较两种条件命题，未将取得豁免本身算作检验成功
theorem minorWork (minor inspected verified passed approved marked : Bool) :
    (minor ∧ inspected ∧ verified ∧ ((passed ∧ approved) → marked)) ↔
    (minor ∧ inspected ∧ verified ∧ (¬passed ∨ ¬approved ∨ marked)) := by grind

--@ 10023 | 一般产品接受要求获豁免不能代替未列名设备所需的委员会变通许可 | 单独核两明文门槛，不把获变通等同已获产品接受
theorem boardVariance (accepted waived unlisted variance : Bool) :
    ((accepted ∨ waived) ∧ ¬((accepted ∨ waived) ∧ (unlisted → variance))) ↔
    unlisted ∧ ¬variance ∧ (accepted ∨ waived) := by grind

--@ 10024 | 无烟道室内取暖器的消防许可叠加于一般许可，终检还须出示证明 | 限10.23.2，其他上位规范优先，假设安装地点等已合法，不凭旧527条号断言现行完整适用
theorem firePermit (ordinary fire proof : Bool) (authentic : proof → fire) :
    ((ordinary ∧ fire) ∧ ¬(ordinary ∧ proof) ↔ ordinary ∧ fire ∧ ¬proof) ∧
    (ordinary ∧ proof → ordinary ∧ fire) := by grind

--@ 10026 | 非金属指定管路标识的最小字高随管径增长至两英寸封顶，无强制最大字高 | 指定通风、补风或进气用途，百分之一英寸，其他标识要求固定
theorem letterHeight (diameter letters : Nat) :
    (letters ≥ min diameter 200 ↔ (letters ≥ diameter ∨ letters ≥ 200)) ∧
    (diameter ≥ 200 → (letters ≥ min diameter 200 ↔ 200 ≤ letters)) := by omega

--@ 10027 10028 10030 | 每室输入超过40万须专业人员事前查询，百万整起另有提前48小时通知；供应方出席不是通知的替代条件 | 单一燃烧室，统一按每小时BTU理解，许可专业人员，已固定制造商代表及检查员在场，只验两项供应方手续
theorem supplierSteps (input advance : Nat) (checked : Bool) :
    (((400000 < input → checked) ∧ (1000000 ≤ input → 48 ≤ advance)) ↔
      (input ≤ 400000 ∨ (checked ∧ (input < 1000000 ∨ 48 ≤ advance)))) ∧
    (((400000 < input → checked) ∧ ¬(1000000 ≤ input → 48 ≤ advance)) ↔
      (1000000 ≤ input ∧ checked ∧ advance < 48)) := by grind


--@ 10801 20040 20052 | 2026报告年起第18款增列与大用量门槛是两道判断，单一制造加工阈值恰取25,000磅和较低联邦门槛的较小者 | 固定属(18)且假定无其他列名路径，合格使用者、单设施同年、普通类别，无委员会特别调低；仅此项定义
theorem calendarAddition (year federal annual : Nat) :
    ((2026 ≤ year ∧ annual ≥ min 25000 federal) ∧ ¬(2026 ≤ year ∧ annual ≥ 25000)) ↔
    (2026 ≤ year ∧ federal ≤ annual ∧ annual < 25000) := by omega

--@ 10831 | 两项工作分具决策和实务经验不能替代同一岗位同期结合；跨岗位合并误放恰为交错匹配 | 限两职位各同一时段，分别熟练且由委员会认定，不直接授证
theorem experiencePairs (decisionA practiceA decisionB practiceB : Bool) :
    ((decisionA ∨ decisionB) ∧ (practiceA ∨ practiceB) ∧
       ¬((decisionA ∧ practiceA) ∨ (decisionB ∧ practiceB))) ↔
    ((decisionA ∧ ¬practiceA ∧ ¬decisionB ∧ practiceB) ∨
     (¬decisionA ∧ practiceA ∧ decisionB ∧ ¬practiceB)) := by grind

--@ 10904 | 仅因时满视为批准的森林采伐计划不算此农业路径的肯定批准，另有资源区禁止条件 | 限本款指定活动及主管机关，地形水文无变动、装卸点不落湿地和岸，其他要件固定
theorem cuttingSilence (affirmative deemed unchanged clear : Bool) :
    (((affirmative ∨ deemed) ∧ unchanged ∧ clear) ∧ ¬(affirmative ∧ unchanged ∧ clear)) ↔
    (¬affirmative ∧ deemed ∧ unchanged ∧ clear) := by grind

--@ 10975 | 曾疏浚有许可地段宽深长逐项不外扩，改良或回填仍不合维护定义 | 三维为相对原始边界有号增量，同一单位，第13章湿地规范
theorem maintenanceExtent (width depth length : Int) (improve backfill : Bool) :
    (max width (max depth length) ≤ 0 ∧ ¬(improve ∨ backfill)) ↔
    (width ≤ 0 ∧ depth ≤ 0 ∧ length ≤ 0 ∧ ¬improve ∧ ¬backfill) := by
  cases improve <;> cases backfill <;> simp <;> omega

--@ 10998 | 单户住宅超过八个计数房间时推定卧室数向下取半；从奇数再添一间才改变推定 | 限原本已逾八，不计列明排除房间，未设较少卧室契据限制，非实际卧室数
theorem bedroomCount (rooms : Nat) (h : 8 < rooms) :
    ((rooms + 1) / 2 = rooms / 2 + 1 ↔ rooms % 2 = 1) ∧
    (4 ≤ rooms / 2) ∧ (rooms / 2 = 4 ↔ rooms = 9) := by omega

--@ 10998 11067 | 设计流量2000已进入至少每三月检查档，单凭流量移交州厅的界点却为10000 | 固定一般私有设施与压力分配定检设备，无例外或其他移交事由，单位加仑每日，制造商等无更严周期
theorem inspectionAuthority (design : Nat) :
    ((2000 ≤ design ∧ ¬10000 ≤ design) ↔
     ((if design < 2000 then 12 else 3) = 3 ∧ design < 10000)) ∧
    (10000 ≤ design → 2000 ≤ design) := by split <;> omega

--@ 11041 11052 | 重力系统分配箱既须均匀分配，也须满足防水证明两途径之一，厂家规格单独不够 | 限15.232(1)(2)和15.221(1)，第二途径以主体、指定材料及实际防水均合规为参数；构造例外不代替本项
theorem coveredBox (uniform spec warranty treated : Bool) :
    (uniform ∧ ((spec ∧ warranty) ∨ treated)) ↔
    ((uniform ∧ spec ∧ warranty) ∨ (uniform ∧ treated)) := by grind

--@ 11042 | 仅按100英尺间隔审查仍会漏掉交汇、变向或坡度变化三种独立核查点 | 单个建筑下水道候选点，已满足间距，不能以间距通过取代法定设施
theorem junctionReview (joins : Nat) (bend grade covered : Bool) :
    ¬((2 ≤ joins ∨ bend ∨ grade) → covered) ↔
    (¬covered ∧ (1 < joins ∨ bend ∨ grade)) := by grind

--@ 11046 | 特批其他材质的一般路径不能越过金属明禁，且其他材质须书面批准 | 已列四材均非金属；只验证构造材料身份与批准
theorem metalOverride (listed metal written : Bool) (separate : listed → ¬metal) :
    (((listed ∨ written) ∧ ¬metal) ↔ (listed ∨ written ∧ ¬metal)) ∧
    (((listed ∨ written) ∧ ¬((listed ∨ written) ∧ ¬metal)) ↔ metal ∧ written) := by grind

--@ 11047 11048 | 进出两处均受检查可达性约束，设计量超过1000时不能再只验一个口；横向挡板不代替法定三通 | 固定进出两处且无其他可用口，substituted 指以横挡板代三通，每日加仑；只查距地六英寸内及不得替代两项，其他检修条件独立
theorem accessUpgrade (capacity : Nat) (inlet outlet substituted : Bool) :
    ((¬substituted ∧ (inlet ∨ outlet)) ∧
    ¬(¬substituted ∧ (if capacity > 1000 then inlet ∧ outlet else inlet ∨ outlet))) ↔
    (¬substituted ∧ 1000 < capacity ∧ ((inlet ∧ ¬outlet) ∨ (outlet ∧ ¬inlet))) := by
  split <;> grind

--@ 11049 | 单户设计恰四分之一不落小于及大于两列，按其他用途兜底无事前书面批准即禁 | 体积与日设计流量同周期，下档和必要的上档其他技术条件给定；不能由有批准反推合法
theorem quarterBoundary (volume design : Nat) (priorWritten : Bool) :
    ((¬ (4 * volume < design ∨ design < 4 * volume) ∧ ¬priorWritten) ↔
    (4 * volume = design ∧ ¬priorWritten)) ∧
    ((¬(4 * volume < design ∨ design < 4 * volume)) → design % 4 = 0) := by grind

--@ 11051 11053 | 服务两住宅以内的双泵例外不免共用系统虹吸禁令，三户起额外门槛触发 | 既属现场共用且设有投配室，双泵标志含法定覆盖功能，其他要求固定
theorem dwellingException (units : Nat) (siphon twin : Bool) :
    ((¬siphon ∧ (units > 2 → twin)) ↔
    ((units ≤ 2 ∧ ¬siphon) ∨ (twin ∧ ¬siphon))) ∧
    ((units ≤ 2 ∧ siphon) → ¬(¬siphon ∧ (units > 2 → twin))) := by grind

--@ 11055 | 仅部分位于不透水区亦触发专门审查，若误限全部位于其下则遗漏混合用地 | 以正面积分区，无零面积交界争议，考察不合本项通气要求的情形
theorem partialFootprint (covered openArea : Nat) (vent : Bool) :
    ((0 < covered ∧ ¬vent) ∧ ¬(covered = covered + openArea ∧ ¬vent)) ↔
    (0 < covered ∧ 0 < openArea ∧ ¬vent) := by grind

--@ 11056 | 有权机关认定强度超过通常水平仅开放相应下调裁量，表值不自动改变 | 仅第1款，给定合乎比例的较低值，未覆盖例外技术或表内列值
theorem rateDiscretion (ordinary lowered : Nat) (strict : lowered < ordinary)
    (municipal dep elected : Bool) :
    ((if (municipal ∨ dep) ∧ elected then lowered else ordinary) < ordinary) ↔
    ((municipal ∧ elected) ∨ (dep ∧ elected)) := by split <;> grind

--@ 11060 11068 | 准许调距的屏障须在发证前提交竣工图，而取得证书前的场地标记区间仍可能覆盖已发证时点 | 固定要求适用、施工已开始、设计监督及认证均合格，发证与收证分时；不禁止正常整地
theorem certificateInterval (plan issued received now : Nat) (order : issued ≤ received) :
    ((plan < issued ∧ issued ≤ now ∧ now < received) ↔
    (plan < issued ∧ ¬(now < issued) ∧ now < received)) ∧
    (received - issued = 0 ↔ received = issued) := by omega

--@ 11061 | 表层允许织物替代不自动豁免基础骨料，另有书面认可才改变一般规则 | 只审本款明示替代，书面批准限指定路径且已涵盖该要求
theorem coverAlternative (authorized base stone fabric : Bool) :
    ((authorized ∨ base ∧ (stone ∨ fabric)) ↔
      ((authorized ∨ base) ∧ (authorized ∨ stone ∨ fabric))) ∧
    ((fabric ∧ ¬base ∧ ¬authorized) → ¬(authorized ∨ base ∧ (stone ∨ fabric))) := by grind

--@ 11064 | 同尺寸两沟间拟指定备用区时两倍门槛升至三倍，原合格而失格的完整区间 | 只比边墙间距，有效宽深同单位，无其他必要条件变动
theorem reserveStrip (width depth gap : Nat) :
    (gap ≥ 2 * max width depth ∧ ¬gap ≥ 3 * max width depth) ↔
    (gap ≥ 2 * width ∧ gap ≥ 2 * depth ∧ (gap < 3 * width ∨ gap < 3 * depth)) := by omega

--@ 11066 11067 | 压力分配设备检查的季度门槛已到，井盖加强门槛未到，交集仅设计量2000 | 给定两个条文均适用的设施，单位加仑每日，只查第15.253(3)加严与第15.254(2)(d)频率，不豁免每单元基本检查盖
theorem coverBoundary (flow : Nat) :
    ((2000 ≤ flow ∧ ¬2000 < flow) ↔ flow = 2000) ∧
    ((2000 < flow) → (if flow < 2000 then 12 else 3) = 3) := by
  split <;> omega

--@ 11114 | 潜在私人供水资格按较早文件时点，后续规划批准不会倒补先前状态 | 适用环境通知表，地块满足分区、供水能力、无公共供水要求，唯一市级批准路径且持续有效
theorem earliestFiling (notice assignment approval : Nat) :
    ((approval ≤ max notice assignment ∧ ¬approval ≤ min notice assignment) ↔
    ((notice < approval ∧ approval ≤ assignment) ∨ (assignment < approval ∧ approval ≤ notice))) := by omega


--@ 11254 11258 11261 11279 | 社区供水氟特别通知区间严格超过次级2且不超过主限4，常住接入或常住人数任一可定社区类别 | 既为公共系统，接入限定常住，人数为经常服务常住者，末次合法判定值以毫克每升的十分之一计；仅特殊通告
theorem communityFluoride (connections residents value : Nat) :
    ((connections ≥ 15 ∨ residents ≥ 25) ∧ value > 20 ∧ value ≤ 40) ↔
    ¬((connections < 15 ∧ residents < 25) ∨ value ≤ 20 ∨ 40 < value) := by omega

--@ 11261 11279 | 对氟特别通知，因提前消除而误准提前撤牌，恰在超过2但不超过4且未满七日的对应情形 | 社区系统按合规末样十分之一毫克每升，超标结束和撤牌按张贴后完整日，已走张贴方式，未另定；高于4另论
theorem fluoridePosting (over ended posted : Nat) :
    (((20 < over ∧ over ≤ 40) → ended ≤ posted) ∧
    ¬((20 < over ∧ over ≤ 40) → max ended 7 ≤ posted)) ↔
    (20 < over ∧ over ≤ 40 ∧ ended ≤ posted ∧ posted < 7) := by omega

--@ 11254 11257 11259 | 收集触发评估后五日与首次获悉钠结果后三十日分开，通知州厅不自动满足地方及公共卫生厅送达 | 两独立法定事件，日历日，固定直接书面邮寄，前项另须尽快，比较同一拟通知日的最晚界
theorem distinctReports (collection learned proposed : Nat) (town health : Bool) :
    ((proposed ≤ collection + 5 ∧ proposed ≤ learned + 30 ∧ town ∧ health) ↔
    (proposed ≤ min (collection + 5) (learned + 30) ∧ town ∧ health)) ∧
    (collection + 5 ≤ learned + 30 ↔ collection ≤ learned + 25) := by
  cases town <;> cases health <;> simp <;> omega

--@ 11262 11263 11264 | 三条跨系统合并服务人数上限同为3300，误把A和C读成严格小于仅在恰3300且其余条件齐备时改变三项并审结果 | 固定同一服务人数和各自相同的合并项数，三项分别核有权机关批准，其他条件已符；印页第102、111、114页
theorem printedThreshold (persons entries : Nat) (a b c : Bool) :
    (((persons ≤ 3300 ∧ entries ≤ 5 ∧ a) ∧ (persons ≤ 3300 ∧ entries ≤ 5 ∧ b) ∧
        (persons ≤ 3300 ∧ entries ≤ 5 ∧ c)) ∧
      ¬((persons < 3300 ∧ entries ≤ 5 ∧ a) ∧ (persons ≤ 3300 ∧ entries ≤ 5 ∧ b) ∧
        (persons < 3300 ∧ entries ≤ 5 ∧ c))) ↔
    (persons = 3300 ∧ entries ≤ 5 ∧ a ∧ b ∧ c) := by grind

--@ 11262 11263 | 前一期的A豁免不能代替本期申请，B类初期完成且无检出时即使新申请也不能获四年期限 | 两类均适用系统，已在上一期获两项批准；fresh指重新申请，years指B类拟准完整年数，只检查列明必要条件
theorem waiverRenewal (freshA freshB initial clear : Bool) (years : Nat) :
    (((freshB ∧ initial ∧ clear ∧ 0 < years) ∧
      ¬(freshA ∧ freshB ∧ initial ∧ clear ∧ 0 < years ∧ years ≤ 3)) ↔
    (freshB ∧ initial ∧ clear ∧ 0 < years ∧ (¬freshA ∨ 4 ≤ years))) ∧
    (years = 4 → ¬(freshB ∧ initial ∧ clear ∧ 0 < years ∧ years ≤ 3)) := by grind

--@ 11265 | 次级标准超标与不可接受风险认定须同时成立，合并风险也算，另须书面告知拟采取行动 | 已有部门研究标准办公室评估，单独及合并风险均指厅认定，只判书面通知路径
theorem combinedRisk (above alone joint written : Bool) :
    ((above ∧ (alone ∨ joint) ∧ ¬written) ∧ ¬(above ∧ alone ∧ ¬written)) ↔
      above ∧ joint ∧ ¬alone ∧ ¬written := by grind

--@ 11266 11267 | 固定非暂住非社区系统自身用指定方式，2004年起两制度一般适用差异在不足一万人，2002至03年则无此差 | 固定地表水与非紫外化学方式，自用非单纯接收；比较E生效分档与F范围条件，F仅作静态对照不倒推历史实施
theorem historicalPopulation (year people : Nat) (later : 2002 ≤ year) :
    (((if people ≥ 10000 then 2002 else 2004) ≤ year ∧ ¬people ≥ 10000) ↔
      (2004 ≤ year ∧ people < 10000)) ∧
    (people ≥ 10000 → (if people ≥ 10000 then 2002 else 2004) ≤ year) := by split <;> omega

--@ 11268 11270 11273 | 非社区配水系统不论人数均属极小档；一般PFAS范围内却不属社区放射性上限的恰为非暂住非社区类 | 公共系统，暂住型仅排除一般第3至17款全套，仍有2022年9月30日特别报告及指定转引，非全面豁免
theorem classExceptions (community transient : Bool) (population : Nat) :
    (((community ∨ (¬community ∧ ¬transient)) ∧ ¬community) ↔
      ¬community ∧ ¬transient) ∧
    (((¬community ∨ population ≤ 500) ∧ 500 < population) ↔
      (¬community ∧ 500 < population)) ∧
    ((¬community ∧ ¬transient) → (¬community ∨ population ≤ 500)) := by grind

--@ 11269 | 浊度公众通知的月均与连续两日均值为替代触发，第二条独起作用的准确条件 | 系统已属22.08(4)，月均及两日值均以十分之一单位记，月均视为依规确定，不从两天重构整月
theorem turbidityAdvisory (monthly first second : Nat) :
    ((10 < monthly ∨ 100 < first + second) ∧ ¬10 < monthly) ↔
    monthly ≤ 10 ∧ 100 < first + second := by omega

--@ 11288 | 历史书面报告要求同时检验水源、列举处理和列举回用，单有指定水源不足 | 限2003年12月8日已适用的系统，八位YYYYMMDD日期，排除现时新建项目补报问题
theorem recycleFiling (surface influenced covered reuse : Bool) (filed : Nat) :
    (((surface ∨ influenced) ∧ covered ∧ reuse) ∧ ¬filed ≤ 20031208) ↔
    ((surface ∨ influenced) ∧ covered ∧ reuse ∧ 20031209 ≤ filed) := by grind

--@ 11290 | 指定监管报告按月提交且须核准表式与格式，连续三月总量足额不抵空月 | 限第23款适用主体，计数为各月符合要求的提交数，只议记录程序
theorem monthlySubmissions (jan feb mar : Nat) (total : jan + feb + mar = 3) :
    ((jan > 0 ∧ feb > 0 ∧ mar > 0) ↔ jan = 1 ∧ feb = 1 ∧ mar = 1) ∧
    ((jan ≥ 2 ∨ feb ≥ 2 ∨ mar ≥ 2) ↔ jan = 0 ∨ feb = 0 ∨ mar = 0) := by omega

--@ 11291 | 公共供水源替换与上线均要求事前书准，替换后才取得不能消除先前时序缺失 | 同一审批涵盖两项，固定州厅书面批准及管区，未把指南或申请视为批准
theorem priorWell (replaced online authorized : Nat) (seq : replaced < online) :
    ((authorized < replaced ∧ authorized < online) ↔ authorized < replaced) ∧
    ((authorized < online ∧ ¬authorized < replaced) ↔ replaced ≤ authorized ∧ authorized < online) := by omega


--@ 11308 11309 | 对井有流体引入且前四类均排除时，余类归第五类 | 一般定义路径，四类均按法定完整条件给出；不论作业合法性
theorem residualWell (introduced one two three four : Bool) :
    (introduced ∧ ¬(one ∨ two ∨ three ∨ four)) ↔
    (introduced ∧ ¬one ∧ ¬two ∧ ¬three ∧ ¬four) := by grind

--@ 12398 | 联邦可执行限制排放地位拟准含附条件时，三十日评论和全期上网均必需 | 限资料完整后7.02(9)(g)2，拟准与迳行否决分开，另行送达EPA等未省略，按完整天数
theorem restrictedComment (proposal conditional : Bool) (window online : Nat) :
    (((proposal ∨ conditional) → (window = 30 ∧ online ≥ window)) ↔
      ((¬proposal ∧ ¬conditional) ∨ (window = 30 ∧ 30 ≤ online))) := by grind

--@ 12399 | 滚动十二月三项危险污染物各低于十吨仍可总量超限，处于整数上限时至多超总阈值两吨 | 仅7.03(1)(d)指定路径，排除附录C，自始至终只有三项，吨取整数，阈值均严格
theorem combinedAir (first second third : Nat)
    (h : first < 10 ∧ second < 10 ∧ third < 10) :
    (¬first + second + third < 25 ↔
      first + second + third = 25 ∨ first + second + third = 26 ∨ first + second + third = 27) := by omega

--@ 12400 | 已向州厅证明仅作应急备用的设备无须再凭另外两类证明取得本项排除 | 限7.04(7)(a)至(c)时间表路径，三项均以法定证明已满足为准，其他义务不变
theorem fossilSchedule (compliance standby fuel schedule : Bool) :
    ((¬(compliance ∨ standby ∨ fuel) → schedule) ∧
    ¬(¬(compliance ∨ fuel) → schedule)) ↔
    (standby ∧ ¬compliance ∧ ¬fuel ∧ ¬schedule) := by grind

--@ 12401 | 仅州与联邦批准仍可能漏掉附条件时申请人书面同意 | 7.05(1)(b)3等效排放方案，州批书面，已申请且未被撤销，仅比较措置生效所需条件
theorem fuelApproval (state federal conditions agreed : Bool) :
    ((state ∧ federal) ∧ ¬(state ∧ federal ∧ (conditions → agreed))) ↔
    (state ∧ federal ∧ conditions ∧ ¬agreed) := by grind

--@ 12402 | 五工作日书面通知可依申请获准缩短，时限合格不等于实体豁免已经准予 | 限7.06(1)(c)1.g指定活动，书面内容完整，缩短后时限已满足，分别建模缩期与实质批准
theorem noticeAndRelief (days : Nat) (shortened allowed : Bool) :
    (((days ≥ 5 ∨ shortened) ∧ allowed) ∧ ¬(days ≥ 5 ∧ allowed)) ↔
    (days < 5 ∧ shortened ∧ allowed) := by grind

--@ 12403 | 恶劣气象加已公告可截断季节例外，Boston即便气象门槛通过也在列明禁止城市内 | 仅7.07(3)(e)，日期和行为已符，列名市镇含Boston，排除其他地方通知及额外限制，不给操作许可
theorem municipalExclusion (listed weather notified : Bool) :
    ((¬listed ∧ ¬(weather ∧ notified)) ↔
    ((¬weather ∧ ¬listed) ∨ (¬notified ∧ ¬listed))) ∧
    (listed → ¬(¬listed ∧ ¬(weather ∧ notified))) := by grind

--@ 12404 | 特别或模块式焚化器销售分销除设计及程序书面批准外还有向交易对方出具证明的独立要求 | 区内安装或使用，固定属于销售或为销售而分销
theorem incineratorCertificate (special modular design procedure furnished : Bool) :
    (((special ∨ modular) ∧ (¬(design ∧ procedure) ∨ ¬furnished)) ∧
      ¬((special ∨ modular) ∧ ¬(design ∧ procedure))) ↔
    (design ∧ procedure ∧ (special ∨ modular) ∧ ¬furnished) := by grind

--@ 12411 | 默认届满视受理与开工前十工作日是两项不同判断，差异恰在十日历日已满而办公日不足 | 7.15(6)完整含费无书面缺陷通知，无豁免或紧急路径，完整经过日数，工作日按厅实际办公
theorem agencyDays (calendar openDays : Nat) (h : openDays ≤ calendar) :
    ((calendar ≥ 10 ∧ ¬openDays ≥ 10) ↔
     (10 ≤ calendar ∧ calendar - 10 < calendar - openDays)) ∧
    (openDays ≥ 10 → calendar ≥ 10) := by omega

--@ 12412 | 未达25%目标且接书面通知可同时有补救说明义务和免受执法的保护，少减一辆即能发生 | 固定属报告范围雇主及同一通勤总数，首次应达到期，(2)至(4)对应减量等于未调整目标，diligent 含善意、及时勤勉实施
theorem commuterProtection (base actual : Nat) (notice diligent maintained : Bool) :
    ((((4 * actual > 3 * base) ∧ notice) ∧ (diligent ∧ maintained)) ↔
    (3 * base / 4 < actual ∧ notice ∧ diligent ∧ maintained)) ∧
    ((base = 100 ∧ actual = 76 ∧ notice ∧ diligent ∧ maintained) →
      (4 * actual > 3 * base ∧ notice) ∧ (diligent ∧ maintained)) := by grind

--@ 12413 | 一般挥发物定义扩及卤代物，第30款不自动借入扩大定义 | 固定承担责任主体，只比较7.18(1)(b)词义，不断言第30款无其他覆盖
theorem scopeVocabulary (basic halogen thirtieth : Bool) :
    (((basic ∨ halogen) ∧ ¬(basic ∨ (halogen ∧ ¬thirtieth))) ↔
    (halogen ∧ ¬basic ∧ thirtieth)) ∧ (basic → basic ∨ (halogen ∧ ¬thirtieth)) := by grind

--@ 12414 | 曾适用且1989年后有实际年排放达50吨的设施，不能因目前潜在排放已降而忘记持续义务 | 排除(1)(c)各项例外，潜在量为控制前，过去最大值仅取1990年起法定年度
theorem continuingAir (prior : Bool) (peak potential : Nat) :
    ((50 ≤ potential ∨ prior ∧ 50 ≤ peak) ∧ ¬(50 ≤ potential)) ↔
    (prior ∧ 50 ≤ peak ∧ potential ≤ 49) := by grind

--@ 12415 | 指定储罐豁免与拟检验提前通知结合，恰416000加仑不落容量豁免 | 限7.24(1)(k)(l)拟进行指定测试，排除独立重质原油等豁免，固定规定用途；州厅可选择见证
theorem storageNotice (capacity advance : Nat) (qualifying : Bool) :
    (¬(capacity < 416000 ∧ qualifying) ∧ ¬(advance ≥ 30)) ↔
    (advance < 30 ∧ (416000 ≤ capacity ∨ ¬qualifying)) := by grind

--@ 12417 | 商用室外供暖器退界变通不能缩短对非服务已住住宅的300英尺距离，申请前另须分对象通知 | 自2008年12月26日，限7.26(52)(a)3；固定一相邻镇及一住宅，500内按含界，费用及认证邮件在内，未裁断准否
theorem separateNotices (dwelling neighbor : Nat) (resident host adjacent : Bool) :
    ((dwelling ≥ 300 ∧ host ∧ (dwelling ≤ 500 → resident) ∧ (neighbor ≤ 500 → adjacent)) ↔
    ¬(dwelling < 300 ∨ ¬host ∨ (dwelling ≤ 500 ∧ ¬resident) ∨
       (neighbor ≤ 500 ∧ ¬adjacent))) := by grind

--@ 12418 | 固定其他设备条件，1997至99两污染物须同年越线，分年各有峰值会误纳；指定二氧化碳两项在2008年后又退出 | 两个峰值按同年度配对，1999年未过线，阈上均作严格超过，未扩及其他标准
theorem powerYears (s97 n97 s98 n98 : Nat) (emissionYear : Nat) :
    ((2008 ≥ emissionYear ∧ max s97 s98 > 500 ∧ max n97 n98 > 500 ∧
      ¬((s97 > 500 ∧ n97 > 500) ∨ (s98 > 500 ∧ n98 > 500))) ↔
    (emissionYear ≤ 2008 ∧ ((s97 > 500 ∧ n97 ≤ 500 ∧ s98 ≤ 500 ∧ n98 > 500) ∨
      (s98 > 500 ∧ n98 ≤ 500 ∧ s97 ≤ 500 ∧ n97 > 500)))) := by omega

--@ 12422 | 臭氧季为五月至九月，列名机组在2018年3月9日后永久退役仍保留两项要求 | 月日有效，仅比较仍运行与已在该日之后永久退役两种状态；report、record 分别表示(4)(d)和(6)(c)已履行
theorem ozonePeriod (month day : Nat) (retired report record : Bool)
    (valid : 1 ≤ day ∧ day ≤ 31) (sep : month = 9 → day ≤ 30) :
    ((501 ≤ 100 * month + day ∧ 100 * month + day ≤ 930 ∧ ¬retired) ↔
    (5 ≤ month ∧ month ≤ 9 ∧ ¬retired)) ∧
    ((retired ∧ ¬(retired → report ∧ record)) ↔
    (retired ∧ (¬report ∨ ¬record))) := by grind

--@ 12430 | 两项污染物中仅一项所在地区未达标，按整设施豁免会多免恰一项 | 固定重大改动、大型燃烧单元实质改建，均处一般要求内；不因此免除其他审查
theorem pollutantAreas (nonattainA nonattainB : Bool) :
    ((nonattainA ∨ nonattainB) ∧ (¬nonattainA ∨ ¬nonattainB)) ↔
    nonattainA ≠ nonattainB := by grind

--@ 12433 | 曾申报者本期只有5000短吨仍可能继续报告，低排放批准不阻挡当期独立路径重启 | 限7.71(3)(a)(b)，prior指过往曾触发前两项，exemption指获批且未先失效，appendix含上年有排放
theorem greenhouseCarry (appendix prior exemption : Bool) (total : Nat) :
    ((appendix ∨ total > 5000 ∨ prior ∧ ¬exemption) ∧ ¬(total > 5000)) ↔
    total ≤ 5000 ∧ (appendix ∨ prior ∧ ¬exemption) := by grind

--@ 12433 | 低排放请求同时要求现期两路径均不触发、未来不大可能触发、至少一份低量报告 | 表格与申请主体已符，仅申请条件，历史报告参数为已提交合格报告中最低值；非当然获批
theorem lowPetition (appendix unlikely : Bool) (total minimum : Nat) :
    (¬(appendix ∨ total > 5000) ∧ unlikely ∧ minimum ≤ 5000) ↔
    (unlikely ∧ ¬appendix ∧ max total minimum ≤ 5000) := by
  cases appendix <;> cases unlikely <;> simp <;> omega

--@ 12435 | 额外甲烷配额请求的4月15日截止与收件60日书面裁量期相互独立，补件后可能依法延长 | 上一日历年合格请求，签署认证及所需年报齐备，补件延长天数已实际核准，否则零
theorem methanePetition (filed april15 review extension : Nat) :
    ((filed ≤ april15 ∧ review ≤ 60 + extension) ∧ ¬(filed ≤ april15 ∧ review ≤ 60)) ↔
    (filed ≤ april15 ∧ 60 < review ∧ review - 60 ≤ extension) := by omega

--@ 12436 12437 | 同一主体兼发电与非市营零售两身份，在同一提交日可只满足后者的截止而不能只满足前者 | 两义务均适用，合规年2018至2050，次年三月一日与七月一日或后续工作日按适用规则给定，后者严格在后
theorem dualEnergyFiling (march july filed : Nat) (order : march < july) :
    ((filed ≤ july ∧ ¬filed ≤ march) ↔ march < filed ∧ filed ≤ july) ∧
    ¬(filed ≤ march ∧ ¬filed ≤ july) ∧
    (∃ day : Nat, day ≤ july ∧ ¬day ≤ march) := by
  exact ⟨by omega, by omega, july, by omega⟩

--@ 12448 | 冲印或印刷企业向地表及地下两路径须逐一配证， onsite 排放不因持双证免禁 | 仅71.06(1)所列工业废水，不替代其他许可
theorem distinctPermits (ground surface site groundwaterPermit surfacePermit : Bool) :
    ((ground → groundwaterPermit) ∧ (surface → surfacePermit) ∧ ¬site) ↔
    ¬(site ∨ (ground ∧ ¬groundwaterPermit) ∨ (surface ∧ ¬surfacePermit)) := by grind

--@ 13366 | 处置方法列举带来的只是可满足要求的推定，有许可和实质能力的未列方法不因未列被排除 | 固定实际可检索与监测已核，排除第3款明禁；不涉及具体方法
theorem nonexclusiveList (licensed retrievable monitored banned listed : Bool) :
    ((licensed ∧ retrievable ∧ monitored ∧ ¬banned) ∧
    ¬(listed ∧ licensed ∧ retrievable ∧ monitored ∧ ¬banned)) ↔
    ¬listed ∧ ¬banned ∧ licensed ∧ retrievable ∧ monitored := by grind

--@ 13444 13445 | 合流区工地排水即使获得双许可，Clinton区附录C单独禁项仍会截断该路径 | 固定地点属Clinton，附录C类别与前四项分离，仅比较10.023(1)例外与10.024(1)(b)5；不假定现实存在特定合流区
theorem sewerCombination (combined authority town appendix : Bool) :
    (((combined ∧ authority ∧ town) ∧ ¬(combined ∧ authority ∧ town ∧ ¬appendix)) ↔
    appendix ∧ combined ∧ authority ∧ town) ∧
    (appendix → ¬(combined ∧ authority ∧ town ∧ ¬appendix)) := by grind


--@ 11427 11429 11639 | 两类危险废物代码各自足以落入填埋禁令，逐件要求同时标两码会漏判 | 已由有权者认定特性，D001与D003非互斥，不提供鉴定方法，不据此放行其他代码
theorem categoricalCodes (ignitable reactive : Bool) :
    ((ignitable ∨ reactive) ∧ ¬(ignitable ∧ reactive)) ↔
    (if ignitable then ¬reactive else reactive) := by
  cases ignitable <;> cases reactive <;> decide

--@ 11430 | 表中已标注量化限高于计算限时，以较高者替代会在两个门槛间改变限值判读 | 限表注3，数值抽象为同尺度整数，只比较达到监管水平，不推导检测或处置方法
theorem quantitationNote (computed limit recorded : Nat) (h : computed < limit) :
    (((computed ≤ recorded) ∧ ¬limit ≤ recorded) ↔
      computed ≤ recorded ∧ recorded + 1 ≤ limit) ∧
    (∃ v : Nat, computed ≤ v ∧ ¬limit ≤ v) := by
  exact ⟨by omega, computed, by omega⟩

--@ 11626 | 停用不足六个月但已修堤的复用检验仍需在复用前取得独立专业工程师证明 | 限第4款c，两时点同轴，停用月数按周年，固定证明内容和人员合格
theorem renewedCertificate (months obtained resumed : Nat) (repaired : Bool) :
    (((repaired ∨ 6 ≤ months) ∧ ¬obtained < resumed) ∧
     ¬(6 ≤ months ∧ ¬obtained < resumed)) ↔
    repaired ∧ months < 6 ∧ resumed ≤ obtained := by grind

--@ 11628 11650 11661 | 第30.136特定废物在地表蓄池、堆场与土地处理设施分属不同禁令行为，单查储存会漏掉另两类 | 仅对应放置、堆存或处理、土地处理或处置，未进入特定类别不等于其他活动合法
theorem acuteActivities (special pond pileStore pileTreat landTreat landDisposal : Bool) :
    ((special ∧ (pond ∨ (pileStore ∨ pileTreat) ∨ (landTreat ∨ landDisposal))) ∧
    ¬(special ∧ pileStore)) ↔
    special ∧ ¬pileStore ∧ (pond ∨ pileTreat ∨ landTreat ∨ landDisposal) := by grind

--@ 11633 11646 19770 | 填埋及废物堆两设施排入州水域的情形须分别满足有效许可，不能互借 | 固定均有收集物且各自排放属污染物，第30.640(4)不适用，许可分别仅覆盖己方，其他义务另计
theorem independentOutlets (landfill pile firstPermit secondPermit : Bool) :
    (((landfill ∨ pile) → firstPermit ∨ secondPermit) ∧
    ¬((landfill → firstPermit) ∧ (pile → secondPermit))) ↔
    ((landfill ∧ ¬firstPermit ∧ secondPermit) ∨ (pile ∧ ¬secondPermit ∧ firstPermit)) := by grind

--@ 11638 | 常用设备故障后24小时内未备替代设备须停收，直到设备可用；停收时间随迟延变化 | 已作备用安排，可用与到位同刻，小时整数，仅计算从期限届满至恢复的缺口
theorem standbyGap (ready now : Nat) :
    (((24 < ready ∧ 24 < now ∧ now < ready) ↔
      (24 < now ∧ now - 24 < ready - 24))) ∧
    ((ready - 24 = 0) ↔ ready ≤ 24) := by omega

--@ 11640 11641 | 两种独立禁令并存，液态身份与特定套装容器任一已足，是否加吸附剂不改变前一法律分类下的结论 | 固定30.156既成分类，已分别认定是否属于第630(5)，限填埋禁令，不给处理办法
theorem landfillExclusions (liquid drum treated : Bool) :
    (((liquid ∧ treated) ∨ (liquid ∧ ¬treated) ∨ drum) ↔
      (liquid ∨ drum)) ∧
    ((¬liquid ∧ ((liquid ∧ treated) ∨ (liquid ∧ ¬treated) ∨ drum)) ↔ ¬liquid ∧ drum) := by grind

--@ 11651 | 堆场现存同堆关系与既往基底关系要分开，满足第一项不免第二项 | 第1、3款，固定皆为法定不相容，两个法定例外分别作为外部合规事实，不描述具体处理
theorem successiveUse (together earlier sameExc oldExc : Bool) :
    ((together → sameExc) ∧ ¬((together → sameExc) ∧ (earlier → oldExc))) ↔
    (earlier ∧ ¬oldExc ∧ (¬together ∨ sameExc)) := by grind

--@ 11671 11672 | 表号按邻表校正与按悬空转引不补限值两种假设，对已有第667条相同独立检查的许可不再改变合并结果 | 第668正文印Table 30.688，邻表及第667(1)(b)指30.668；固定表列、背景较低、无替代限的许可分支，非认定法律缺口
theorem groundwaterReference (background table reading : Nat) (lower : background < table)
    (independent : Bool) :
    let byPermit := independent → reading ≤ table
    let localClause := reading ≤ table
    (byPermit ∧ ¬(byPermit ∧ localClause) ↔ ¬independent ∧ table < reading) ∧
    (reading ≤ background → byPermit ∧ localClause) := by grind

--@ 11677 | 给定判据，负统计量的一般分支不判显著，而双尾指定指标可判显著下降，边界取等 | 固定合法取得的同尺度统计量及双尾临界值，未复原缺失公式或计算检验
theorem signedComparison (signed critical : Int) (negative : signed < 0) (positive : critical > 0) :
    (signed < critical) ∧ ((critical ≤ -signed) ↔ signed ≤ -critical) := by omega

--@ 11678 | 科德角区域并非一律适用第2款估值路径，出现不适用情形时须另行判断 | 已属指定砂砾地，明确列出低透层或无年度规律，其余可行性独立给定，非估值操作
theorem geographicAvailability (cape low irregular feasible : Bool) :
    ((cape ∧ feasible) ∧ ¬(cape ∧ feasible ∧ ¬low ∧ ¬irregular)) ↔
    cape ∧ feasible ∧ (low ∨ irregular) := by grind

--@ 11686 11687 11697 | 特定物质容器和储罐的应急计划项目分别检查，容器存在还排除第687(3)项豁免 | 固定两类各自是否适用，第687其余例外条件合并，计划标志含各自法定事项，其他许可要求另核
theorem pairedPlans (container tank cPlan tPlan other : Bool) :
    (((container → cPlan) ∧ (tank → tPlan) ∧ (¬container ∧ other)) ↔
      (¬container ∧ other ∧ (¬tank ∨ tPlan))) ∧
    ((container ∧ tank) → (((container → cPlan) ∧ (tank → tPlan)) ↔ cPlan ∧ tPlan)) := by grind

--@ 11708 | 州内采纳修改后通用废物经手人或运输人须另满足州规范，不能凭身份直接免除两条义务 | 只论采纳文本268.1(f)所指268.7与268.50，不判断联邦法独立适用；合规指30.1000
theorem incorporatedRelief (handler transporter compliant : Bool) :
    (((handler ∨ transporter) ∧ compliant) ↔
     (handler ∧ compliant) ∨ (transporter ∧ compliant)) ∧
    ((handler ∧ transporter ∧ ¬compliant) → ¬((handler ∨ transporter) ∧ compliant)) := by grind

--@ 11771 11778 | 实际控制而不具法律所有权者亦可进入第二或第三类申请门槛，已知地点决定先行咨询对象 | 已符合第1款c前提，咨询针对接收地，未知时才转设施地，非自动豁免，第一类及septage排除
theorem approvalStanding (controls title operator known target origin : Bool) :
    (((controls ∨ title ∨ operator) ∧ (if known then target else origin)) ∧
      ¬((title ∨ operator) ∧ (if known then target else origin))) ↔
    (controls ∧ ¬title ∧ ¬operator ∧ ((known ∧ target) ∨ (¬known ∧ origin))) := by
  split <;> grind

--@ 11778 11796 11797 | 最低要求与追加要求的等效书面认可按不同附录分别审查，只持最低路径认可在须追加时不足 | 固定两路径均采用非列举替代且等效证据合格，非豁免，追加条件给定为第1款b任一情形；不推其他条件
theorem differentAppendices (required basicApproval furtherApproval : Bool) :
    ((basicApproval ∧ ¬(basicApproval ∧ (required → furtherApproval))) ↔
      (required ∧ basicApproval ∧ ¬furtherApproval)) ∧
    (¬basicApproval → ¬(basicApproval ∧ (required → furtherApproval))) := by grind

--@ 11782 11783 | 坡度书准与公共供水井保护区专批不相互替代，即使双批仍受内层禁令 | 第二或第三类污泥或化粪池污物，坡度以百分点、距离英尺，排除400和2500端点，固定其余条件，不涉及其他水源
theorem twoApprovals (slope distance : Nat) (slopeApproval wellApproval : Bool)
    (inner : distance ≠ 400) (outer : distance ≠ 2500) :
    ((slope > 8 → slopeApproval) ∧ (distance < 2500 → wellApproval ∧ 400 ≤ distance)) ↔
    (distance > 400 ∧ (distance > 2500 ∨ wellApproval) ∧
    (slope ≤ 8 ∨ slopeApproval)) := by grind

--@ 11784 | 公共接触可能性两个分支各自触发围栏或标示要求，仅作一般管制不足 | 在第3款有管制义务的期间且无指定稳定化例外，可能常访或意外接触均已依法评估
theorem accessSigns (frequent accidental fence signs : Bool) :
    ¬((frequent ∨ accidental) → (fence ∨ signs)) ↔
    ((frequent ∧ ¬fence ∧ ¬signs) ∨ (accidental ∧ ¬fence ∧ ¬signs)) := by grind

--@ 11785 11795 | 获准调整监管频度后仍须向申请人与地方卫生机构书面通知期限，依法提交的结果另须揭示适用方法偏离 | 给定监管变更及报告均发生，适用引文已给，限有关记录完整性；不描述试验方法
theorem changeDocumentation (applicant town duration deviation disclosed : Bool) :
    (applicant ∧ town ∧ duration ∧ (deviation → disclosed)) ↔
    ¬(¬applicant ∨ ¬town ∨ ¬duration ∨ deviation ∧ ¬disclosed) := by grind

--@ 12219 12223 | 发现不足后九十日内改正并递交资料分别必要；技术上可靠的数据不当然满足可举证性定义 | 独立检查数据定义及主管机关报告程序，资料指完成整改文件，发行日起算，不由此直接吊证
theorem deficiencies (fixed documented : Nat) (sound defensible : Bool) :
    ((fixed ≤ 90 ∧ documented ≤ 90) ↔ max fixed documented ≤ 90) ∧
    ((fixed ≤ 90 ∧ sound ∧ ¬(max fixed documented ≤ 90 ∧ sound ∧ defensible)) ↔
     (fixed ≤ 90 ∧ sound ∧ (90 < documented ∨ ¬defensible))) := by grind

--@ 12221 12236 | 饮用水挥发物类别含氯乙烯，但其单项认证另以第3款所列认证为必要条件 | 仅该单项行政资质依赖，固定其余条件，类别名不等于具体授权
theorem certificationDependency (classOnly underlying other : Bool) :
    ((classOnly ∧ other) ∧ ¬(other ∧ underlying)) ↔
    classOnly ∧ other ∧ ¬underlying := by grind

--@ 12224 | 生效日已持证且严格履行造成过重困难又无助立法目的才进入人员条件例外，超过一年须续 | 行政机关认定且已授予，续期指实际覆盖核查日，不将一年机械折为365天
theorem personnelExemption (existing hardship useless renewed : Bool) (months : Nat) :
    (existing ∧ hardship ∧ useless ∧ (months ≤ 12 ∨ renewed)) ↔
    ¬(¬existing ∨ ¬hardship ∨ ¬useless ∨ (12 < months ∧ ¬renewed)) := by grind


--@ 12434 | 仅看目前联邦申报状态会漏掉曾负申报义务且现已无需申报者，差异只及第5至7款 | 依7.72(2)(3)，固定在州内使用，owner已排除两种单纯临时占有，申报限指定联邦分部，只判各款适用
theorem formerReporter (owner former current : Bool) (part : Nat) :
    ((owner ∧ 1 ≤ part ∧ part ≤ 9 ∧ (former ∨ current ∨ part ≤ 4 ∨ 8 ≤ part)) ∧
    ¬(owner ∧ 1 ≤ part ∧ part ≤ 9 ∧ (current ∨ part ≤ 4 ∨ 8 ≤ part))) ↔
    (owner ∧ former ∧ ¬current ∧ 5 ≤ part ∧ part ≤ 7) := by grind

--@ 12621 | Clippership Wharf 替代标准两项面积门槛的单项投影分别是至多12500和任意值，丢掉对应关系后恰误放公众空间较少的组合 | 9.57(2)(a)表一，平方英尺整数抽象，私人面积恰为原禁范围且占本应公众使用的部分，合格艺术家使用，其他条件与抵销另核
theorem wharfProjection (privateArea sharedArea : Nat) :
    ((∃ s : Nat, privateArea ≤ 12500 ∧ privateArea ≤ s) ↔ privateArea ≤ 12500) ∧
    (∃ p : Nat, p ≤ 12500 ∧ p ≤ sharedArea) ∧
    ((privateArea ≤ 12500 ∧ ¬(privateArea ≤ 12500 ∧ privateArea ≤ sharedArea)) ↔
      sharedArea < privateArea ∧ privateArea ≤ 12500) := by
  refine ⟨⟨?_, ?_⟩, ⟨0, by omega⟩, by omega⟩
  · rintro ⟨_, h, _⟩
    exact h
  · exact fun h => ⟨privateArea, h, Nat.le_refl _⟩

--@ 12621 | 两个拟议方案仅对换公众可用面积时，两方案从各自合格变成一项未过，虽然两类面积逐项合计和备选值不变 | 仅前述Clippership Wharf两项门槛，基线两类面积分别相等，新旧均不假定获许可，面积为正整数
theorem wharfSwap (small large : Nat) (pos : 0 < small) (lt : small < large)
    (cap : large ≤ 12500) :
    ((small ≤ 12500 ∧ small ≤ small) ∧ (large ≤ 12500 ∧ large ≤ large)) ∧
    ((small ≤ 12500 ∧ small ≤ large) ∧ ¬(large ≤ 12500 ∧ large ≤ small)) ∧
    small + large = large + small ∧ 1 ≤ small := by omega

--@ 12769 12771 | 非指定且不损指定用途的最后实现日期恰为1975年11月28日时，错将起日排除会漏检既有用途及必要水质保护；污染物吸纳或运送除外 | YYYYMMDD有效，既有用途经事实认定，日期取所有实现日中最晚日；仅4.04(1)，其余保护独立
theorem existingUse (lastDate : Nat) (assimilation transport useKept qualityKept : Bool) :
    (((19751128 < lastDate ∧ ¬assimilation ∧ ¬transport) → useKept ∧ qualityKept) ∧
    ¬((19751128 ≤ lastDate ∧ ¬assimilation ∧ ¬transport) → useKept ∧ qualityKept)) ↔
    (lastDate = 19751128 ∧ ¬assimilation ∧ ¬transport ∧ (¬useKept ∨ ¬qualityKept)) := by grind

--@ 12769 12771 | 对已在初次生效前开始的排放，增加符合有效许可证时不因增加本身进入新增或增加排放审查，依法应持而无证另走独立分支 | 限突出资源水体，排除疏浚填充，形成例外还须主管部门认定专门目的、授予批准及管控方同意，不由定义推出允许
theorem increasedReview (unpermitted increase conforms purpose approval concur : Bool)
    (valid : conforms → ¬unpermitted) :
    (((unpermitted ∨ increase ∧ ¬conforms) ∧ ¬(purpose ∧ approval ∧ concur)) ↔
    ((unpermitted ∨ increase) ∧ ¬conforms ∧ (¬purpose ∨ ¬approval ∨ ¬concur))) := by grind

--@ 13358 | 表中两项带星类别仅供跟踪，把全表项数当作低放类别统计造成的超计恰为这两项之和 | 限1.13A表及其注，按条目不重计，对照行限已确认为低放的类别，计件，不涉及类别技术判定
theorem trackedOnly (ordinary gtcc gtccH : Nat) :
    ((ordinary + gtcc + gtccH = ordinary) ↔ gtcc = 0 ∧ gtccH = 0) ∧
    (ordinary + gtcc + gtccH - ordinary = gtcc + gtccH) ∧
    (ordinary < ordinary + gtcc + gtccH ↔ 0 < gtcc ∨ 0 < gtccH) := by omega


--@ 10980 10995 | 现场查界申请表的申请人另列姓名栏仅在申请人不同于所有人时需填，一概要求会误拒及时或有正当理由的本人申请完整件 | 持有权益资格已核，通知及听证记录关闭后，按关卷后日数，proper已满足其余栏和送址；令后豁免指已示正当理由；不免联系约期
theorem delineationForm (afterOrder cause proper different named : Bool) (days : Nat) :
    let timely := cause ∨ (¬afterOrder ∧ days ≤ 14)
    ((timely ∧ proper ∧ (different → named)) ∧ ¬(timely ∧ proper ∧ named)) ↔
      ((cause ∨ (¬afterOrder ∧ days ≤ 14)) ∧ proper ∧ ¬different ∧ ¬named) := by grind

--@ 13314 13318 | 向咨询委员会征询意见与委员会审阅建议是两道要求，把征询一律等同于必须审阅会误拒未审阅的单纯拟议规章事项 | 限4.01所列政策制定或拟议修规程序，分别核查是否征询，排除其他项目；审阅含建议，4.05(4)一般咨询职责独立已履行
theorem advisoryRoles (policy proposal sought reviewed : Bool) :
    (((((policy ∨ proposal) → sought) ∧ (policy → reviewed)) ∧
      ¬(((policy ∨ proposal) → sought) ∧ ((policy ∨ proposal) → reviewed))) ↔
    (proposal ∧ ¬policy ∧ sought ∧ ¬reviewed)) ∧
    ((policy ∧ ¬sought) → ¬((policy ∨ proposal) → sought)) := by grind

end MA.Programs70.Programs
#print axioms MA.Programs70.Programs.twoClocks
#print axioms MA.Programs70.Programs.meteredLimit
#print axioms MA.Programs70.Programs.extensionTotal
#print axioms MA.Programs70.Programs.overflowThreshold
#print axioms MA.Programs70.Programs.warningOmission
#print axioms MA.Programs70.Programs.eightHour
#print axioms MA.Programs70.Programs.mediaWithoutTranslation
#print axioms MA.Programs70.Programs.mediaViolation
#print axioms MA.Programs70.Programs.commentDate
#print axioms MA.Programs70.Programs.zeroAndCorrection
#print axioms MA.Programs70.Programs.waiverGrouping
#print axioms MA.Programs70.Programs.waiverWritten
#print axioms MA.Programs70.Programs.signReading
#print axioms MA.Programs70.Programs.selectedApplicant
#print axioms MA.Programs70.Programs.tidalReview
#print axioms MA.Programs70.Programs.basinCapital
#print axioms MA.Programs70.Programs.fishLabels
#print axioms MA.Programs70.Programs.quahogResale
#print axioms MA.Programs70.Programs.promptReturn
#print axioms MA.Programs70.Programs.logAtLanding
#print axioms MA.Programs70.Programs.municipalityFee
#print axioms MA.Programs70.Programs.harborClosure
#print axioms MA.Programs70.Programs.coupledSeason
#print axioms MA.Programs70.Programs.netPair
#print axioms MA.Programs70.Programs.permitPurpose
#print axioms MA.Programs70.Programs.quarantineNotice
#print axioms MA.Programs70.Programs.inspectorScope
#print axioms MA.Programs70.Programs.labelDuplication
#print axioms MA.Programs70.Programs.seedBalance
#print axioms MA.Programs70.Programs.equineBoundary
#print axioms MA.Programs70.Programs.dairyRecord
#print axioms MA.Programs70.Programs.dairyAccreditation
#print axioms MA.Programs70.Programs.gradeAlignment
#print axioms MA.Programs70.Programs.milkReference
#print axioms MA.Programs70.Programs.milkDeadline
#print axioms MA.Programs70.Programs.cattleAuthority
#print axioms MA.Programs70.Programs.cattleValuation
#print axioms MA.Programs70.Programs.eachInspector
#print axioms MA.Programs70.Programs.managerNotice
#print axioms MA.Programs70.Programs.hiveException
#print axioms MA.Programs70.Programs.disputedSetback
#print axioms MA.Programs70.Programs.postedWindow
#print axioms MA.Programs70.Programs.consumerBulletin
#print axioms MA.Programs70.Programs.apiaryInquiry
#print axioms MA.Programs70.Programs.reportingSanction
#print axioms MA.Programs70.Programs.penaltyLink
#print axioms MA.Programs70.Programs.hearingRoutes
#print axioms MA.Programs70.Programs.depRecords
#print axioms MA.Programs70.Programs.recyclingFee
#print axioms MA.Programs70.Programs.roofAffidavit
#print axioms MA.Programs70.Programs.specialJoints
#print axioms MA.Programs70.Programs.substituteAccess
#print axioms MA.Programs70.Programs.designAndMaintenance
#print axioms MA.Programs70.Programs.sinkException
#print axioms MA.Programs70.Programs.delegatedApproval
#print axioms MA.Programs70.Programs.earlierPermission
#print axioms MA.Programs70.Programs.boilerScreen
#print axioms MA.Programs70.Programs.electricalEvidence
#print axioms MA.Programs70.Programs.minorWork
#print axioms MA.Programs70.Programs.boardVariance
#print axioms MA.Programs70.Programs.firePermit
#print axioms MA.Programs70.Programs.letterHeight
#print axioms MA.Programs70.Programs.supplierSteps
#print axioms MA.Programs70.Programs.calendarAddition
#print axioms MA.Programs70.Programs.experiencePairs
#print axioms MA.Programs70.Programs.cuttingSilence
#print axioms MA.Programs70.Programs.maintenanceExtent
#print axioms MA.Programs70.Programs.bedroomCount
#print axioms MA.Programs70.Programs.inspectionAuthority
#print axioms MA.Programs70.Programs.coveredBox
#print axioms MA.Programs70.Programs.junctionReview
#print axioms MA.Programs70.Programs.metalOverride
#print axioms MA.Programs70.Programs.accessUpgrade
#print axioms MA.Programs70.Programs.quarterBoundary
#print axioms MA.Programs70.Programs.dwellingException
#print axioms MA.Programs70.Programs.partialFootprint
#print axioms MA.Programs70.Programs.rateDiscretion
#print axioms MA.Programs70.Programs.certificateInterval
#print axioms MA.Programs70.Programs.coverAlternative
#print axioms MA.Programs70.Programs.reserveStrip
#print axioms MA.Programs70.Programs.coverBoundary
#print axioms MA.Programs70.Programs.earliestFiling
#print axioms MA.Programs70.Programs.communityFluoride
#print axioms MA.Programs70.Programs.fluoridePosting
#print axioms MA.Programs70.Programs.distinctReports
#print axioms MA.Programs70.Programs.printedThreshold
#print axioms MA.Programs70.Programs.waiverRenewal
#print axioms MA.Programs70.Programs.combinedRisk
#print axioms MA.Programs70.Programs.historicalPopulation
#print axioms MA.Programs70.Programs.classExceptions
#print axioms MA.Programs70.Programs.turbidityAdvisory
#print axioms MA.Programs70.Programs.recycleFiling
#print axioms MA.Programs70.Programs.monthlySubmissions
#print axioms MA.Programs70.Programs.priorWell
#print axioms MA.Programs70.Programs.residualWell
#print axioms MA.Programs70.Programs.restrictedComment
#print axioms MA.Programs70.Programs.combinedAir
#print axioms MA.Programs70.Programs.fossilSchedule
#print axioms MA.Programs70.Programs.fuelApproval
#print axioms MA.Programs70.Programs.noticeAndRelief
#print axioms MA.Programs70.Programs.municipalExclusion
#print axioms MA.Programs70.Programs.incineratorCertificate
#print axioms MA.Programs70.Programs.agencyDays
#print axioms MA.Programs70.Programs.commuterProtection
#print axioms MA.Programs70.Programs.scopeVocabulary
#print axioms MA.Programs70.Programs.continuingAir
#print axioms MA.Programs70.Programs.storageNotice
#print axioms MA.Programs70.Programs.separateNotices
#print axioms MA.Programs70.Programs.powerYears
#print axioms MA.Programs70.Programs.ozonePeriod
#print axioms MA.Programs70.Programs.pollutantAreas
#print axioms MA.Programs70.Programs.greenhouseCarry
#print axioms MA.Programs70.Programs.lowPetition
#print axioms MA.Programs70.Programs.methanePetition
#print axioms MA.Programs70.Programs.dualEnergyFiling
#print axioms MA.Programs70.Programs.distinctPermits
#print axioms MA.Programs70.Programs.nonexclusiveList
#print axioms MA.Programs70.Programs.sewerCombination
#print axioms MA.Programs70.Programs.categoricalCodes
#print axioms MA.Programs70.Programs.quantitationNote
#print axioms MA.Programs70.Programs.renewedCertificate
#print axioms MA.Programs70.Programs.acuteActivities
#print axioms MA.Programs70.Programs.independentOutlets
#print axioms MA.Programs70.Programs.standbyGap
#print axioms MA.Programs70.Programs.landfillExclusions
#print axioms MA.Programs70.Programs.successiveUse
#print axioms MA.Programs70.Programs.groundwaterReference
#print axioms MA.Programs70.Programs.signedComparison
#print axioms MA.Programs70.Programs.geographicAvailability
#print axioms MA.Programs70.Programs.pairedPlans
#print axioms MA.Programs70.Programs.incorporatedRelief
#print axioms MA.Programs70.Programs.approvalStanding
#print axioms MA.Programs70.Programs.differentAppendices
#print axioms MA.Programs70.Programs.twoApprovals
#print axioms MA.Programs70.Programs.accessSigns
#print axioms MA.Programs70.Programs.changeDocumentation
#print axioms MA.Programs70.Programs.deficiencies
#print axioms MA.Programs70.Programs.certificationDependency
#print axioms MA.Programs70.Programs.personnelExemption
#print axioms MA.Programs70.Programs.formerReporter
#print axioms MA.Programs70.Programs.wharfProjection
#print axioms MA.Programs70.Programs.wharfSwap
#print axioms MA.Programs70.Programs.existingUse
#print axioms MA.Programs70.Programs.increasedReview
#print axioms MA.Programs70.Programs.trackedOnly
#print axioms MA.Programs70.Programs.delineationForm
#print axioms MA.Programs70.Programs.advisoryRoles
