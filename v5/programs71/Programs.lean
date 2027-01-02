import Std
namespace MA.Programs71.Programs
-- https://www.mass.gov/regulations/225-CMR-2400-municipal-fossil-fuel-free-building-construction-and-renovation-demonstration-project
-- https://www.mass.gov/regulations/225-CMR-2500-participation-in-the-green-communities-program-for-municipalities-served-by-municipal-light-plants
-- https://www.mass.gov/regulations/225-CMR-2600-massachusetts-offers-rebates-for-electric-vehicles-mor-ev-program
-- https://www.mass.gov/regulations/225-CMR-2900-small-clean-energy-infrastructure-facility-siting-and-permitting
-- https://www.mass.gov/regulations/301-CMR-1200-areas-of-critical-environmental-concern
-- https://www.mass.gov/regulations/301-CMR-2300-review-and-approval-of-municipal-harbor-plans
-- https://www.mass.gov/regulations/301-CMR-2500-designation-of-port-areas
-- https://www.mass.gov/regulations/301-CMR-2600-coastal-pollutant-remediation-program
-- https://www.mass.gov/regulations/301-CMR-2700-ocean-sanctuaries
-- https://www.mass.gov/regulations/301-CMR-2800-ocean-management-plan
-- https://www.mass.gov/regulations/301-CMR-400-provisions-for-recycling-of-beverage-containers
-- https://www.mass.gov/regulations/301-CMR-500-land-and-parc-programs
-- https://www.mass.gov/regulations/304-CMR-700-management-plans-and-massachusetts-wildlands
-- https://www.mass.gov/regulations/309-CMR-200-introductory-provisions
-- https://www.mass.gov/regulations/310-CMR-1100-general-application-and-administration-environmental-code-title-1
-- https://www.mass.gov/regulations/310-CMR-3600-massachusetts-water-resources-management-program-0
-- https://www.mass.gov/regulations/310-CMR-4000-massachusetts-contingency-plan
-- https://www.mass.gov/regulations/310-CMR-500-administrative-penalty
-- https://www.mass.gov/regulations/310-CMR-5000-toxics-use-reduction-0
-- https://www.mass.gov/regulations/310-CMR-6000-air-pollution-control-for-mobile-sources-0
-- https://www.mass.gov/regulations/310-CMR-700-air-pollution-control-0
-- https://www.mass.gov/regulations/310-CMR-7800-ban-of-covered-products-containing-certain-flame-retardants-0
-- https://www.mass.gov/regulations/310-CMR-800-the-prevention-andor-abatement-of-air-pollution-episode-and-air-pollution-incident-emergencies
-- https://www.mass.gov/regulations/313-CMR-1100-watershed-protection
-- https://www.mass.gov/regulations/323-CMR-200-the-use-of-vessels
-- https://www.mass.gov/regulations/330-CMR-2100-supervision-of-milk-pricing-and-supply
-- https://www.mass.gov/regulations/330-CMR-2700-standards-and-sanitation-requirements-for-grade-a-raw-milk
-- https://www.mass.gov/regulations/330-CMR-2800-milk-and-milk-products
-- https://www.mass.gov/regulations/330-CMR-300-shipment-of-dogs-into-the-commonwealth
-- https://www.mass.gov/regulations/330-CMR-3500-regulations-implementing-the-act-to-prevent-cruelty-to-farm-animals
-- https://www.mass.gov/regulations/333-CMR-1400-protection-of-children-and-families-from-harmful-pesticides
-- https://www.mass.gov/regulations/333-CMR-900-licensing-pesticide-dealers
-- https://www.mass.gov/regulations/400-CMR-900-qualified-data-centers
-- https://www.mass.gov/regulations/425-CMR-200-certification
-- https://www.mass.gov/regulations/430-CMR-1100-procedures-for-non-monetary-redeterminations-under-mgl-c-151a-ss-71
-- https://www.mass.gov/regulations/430-CMR-400-benefit-series
-- https://www.mass.gov/regulations/430-CMR-600-waiver-regulations
-- https://www.mass.gov/regulations/454-CMR-2200-deleading-and-lead-safe-renovation-regulations
-- https://www.mass.gov/regulations/458-CMR-200-family-and-medical-leave


/- A surviving requirement is compared with a counterfactual review that
   discards the entire chapter. Invalidity elsewhere is a hypothetical
   finding. It does not establish that any Massachusetts provision is invalid. -/

/-- Ground preserved under the narrower rule but lost under a hypothetical
    blanket invalidation. The argument available records an express
    independent-operation condition, not a finding that a judgment issued. -/
def saved (invalid available : Bool) (ground : Prop) : Prop :=
  ((invalid = false ∨ available = true) ∧ ground) ∧ ¬ (invalid = false ∧ ground)

--@ 9235 | 无化石燃料建筑项目的替补申请，以少于十个优先市镇参与作唯一受理条件会忽略退出信或弃权两触发 | 固定替补市镇申请完整、生效日期与其他程序条件满足。只比较启动审查，不预判批准，default指已构成法定失权
theorem substituteReview (participating : Nat) (letter defaulted : Bool) :
    (participating < 10 ∧ ¬ (participating < 10 ∧ (letter = true ∨ defaulted = true))) ↔
    participating ≤ 9 ∧ letter = false ∧ defaulted = false := by grind

--@ 9238 9236 | 假设市镇个案限制失效，但独立的双年部门报告可继续。与全章作废相比，区别恰在有到期未报之年 | 固定示范计划仍有参加者，按首次2025年9月30日后的第k个双年期，到期日已过。independent是其余条款可独立执行的前提
theorem reportingCycle (k year : Nat) (invalid independent filed : Bool) :
    saved invalid independent (year ≥ 2025 + 2 * k ∧ filed = false) ↔
    invalid = true ∧ independent = true ∧ 2025 ≤ year ∧ k ≤ (year - 2025) / 2 ∧ filed = false := by
  cases invalid <;> cases independent <;> cases filed <;> simp [saved] <;> omega

--@ 9242 9243 | 市营供电服务只须辖区一处即可进入适用范围。仅服务一个市镇且有投资者电企客户时，允许供电信和物业佐证合用替代征费证明 | 固定市营电厂至少服务一处，投资者客户已缴基金，文件为第5(2)规定格式。只核所列证据路径，非最终绿色社区指定
theorem serviceArea (customers : Nat) (charge letter property : Bool) :
    ((charge = true ∨ (0 < customers ∧ letter = true ∧ property = true)) ∧
      charge = false) ↔
    1 ≤ customers ∧ (charge,letter,property) = (false,true,true) := by grind

--@ 9248 9252 9254 | 外包申请核收不等于外包其他居住证明的核准，参与车商与申请人还各负提供审计信息义务 | 固定个人无麻州驾照、按另一凭证路径、管理人确实承办，且部门对参与双方均要求必要资料，不把第三方当批准机关
theorem alternativeProof (collected approved applicant dealer : Bool) :
    (collected = true ∧ ¬ (collected = true ∧ approved = true ∧
      applicant = true ∧ dealer = true)) ↔
    collected = true ∧ (approved = false ∨ applicant = false ∨ dealer = false) := by grind

--@ 9255 9248 | 假定另项优惠无效，基本居住证明义务能独立履行时，整章失效假设会多放无有效凭证者 | 固定个人申请，驾照和另经核准并收取的居住证明两路；比较未通过此关的人，不裁补贴
theorem survivingResidency (invalid independent license approved collected : Bool) :
    saved invalid independent (¬ (license = true ∨ (approved = true ∧ collected = true))) ↔
    invalid = true ∧ independent = true ∧ license = false ∧ (approved = false ∨ collected = false) := by unfold saved; grind

--@ 9290 9291 | 小型清洁能源项目选择合并申请时，市镇自十月才必须接收。把项目范围当作一律强制接收会多算七至九月 | 固定2026年7至12月，合并流程已被选择，接收不等于批准
theorem localElection (month : Nat) (elected : Bool) :
    (7 ≤ month ∧ elected = true ∧ ¬ (elected = true ∧ 10 ≤ month)) ↔
    elected = true ∧ 7 ≤ month ∧ month ≤ 9 := by grind

--@ 10700 10701 | 环境敏感地区提名资格不等于指定。四组门槛不代替初审通知的补料时钟 | 已满四类、已收到提名，主管要求额外资料。日数同一原点，比较过早认定主管45日书面通知已迟的区间
theorem additionalFile (categories filed supplement reply : Nat) :
    (4 ≤ categories ∧ filed + 45 < reply ∧ reply ≤ max filed supplement + 45) ↔
    categories ≥ 4 ∧ filed < supplement ∧ filed + 45 < reply ∧ reply ≤ supplement + 45 := by omega

--@ 10752 10748 | 另条适用被判无效不吞并港口方案书面决定条件，合格政策评价不能补正未作书面决定 | 假设第23.05节完整独立，实际适用政策外给，比较仅这一审批必要条件与全章作废
theorem harborRemainder (invalid approved written consistent : Bool) :
    saved invalid true (approved = true ∧ ¬ (written = true ∧ consistent = true)) ↔
    invalid = true ∧ approved = true ∧ (written = false ∨ consistent = false) := by unfold saved; grind

--@ 10753 10758 | 只对区内联邦活动核港区目标一致性，会漏掉区外但有影响且不符合港区目标者 | 依25.01港区目标评估，固定属于海岸项目复核的联邦活动，影响与一致性由外部确定
theorem portBoundary (inside impacts consistent : Bool) :
    ((inside = true ∨ impacts = true) ∧ consistent = false ∧
      ¬ (inside = true ∧ consistent = false)) ↔
    (inside,impacts,consistent) = (false,true,false) := by grind

--@ 10766 10767 | 假定其他选择条款经有管辖权法院判无效，市镇获款后的七成五报销上限和四分之一配套仍独立约束 | 已获款且城市和流域等资格满足，固定合格总成本，费用按整数单位。只将配套不足视为缺口，不排除合法额外自筹
theorem municipalGrant (cost reimbursed matching : Nat) (courtInvalid : Bool) :
    saved courtInvalid true (¬ (4 * reimbursed ≤ 3 * cost ∧ cost ≤ 4 * matching)) ↔
    courtInvalid = true ∧ (3 * cost < 4 * reimbursed ∨ 4 * matching < cost) := by unfold saved; grind

--@ 10775 10774 | 海洋保护区其他条款被有管辖权法院判无效后，边界地图拟议修改仍有21日征求意见和附图要求 | 仅比较相关规定独立、公告确实发出，但天数不足或缺图的情形，不评地图效力
theorem mapRevision (courtInvalid map : Bool) (days : Nat) :
    saved courtInvalid true (¬ (days ≥ 21 ∧ map = true)) ↔
    courtInvalid = true ∧ (days ≤ 20 ∨ map = false) := by unfold saved; grind

--@ 10784 10782 | 海洋管理计划单项被有管辖权法院判无效，不免其他三个五年复核对象，单查计划本身会漏项 | 假设三项继续独立有效且计划已及时复核。完整周年过去恰五年按已及时履行处理
theorem oceanPlan (courtInvalid : Bool) (plan baseline law : Nat) :
    saved courtInvalid true (plan ≤ 5 ∧ ¬ (plan ≤ 5 ∧ baseline ≤ 5 ∧ law ≤ 5)) ↔
    courtInvalid = true ∧ plan ≤ 5 ∧ 5 < max baseline law := by unfold saved; grind

--@ 10793 10788 | 其他容器条款失效后，未满两加仑仍有五分退值下限。州际客运用途排除阻却该差异 | 假定有管辖权的法院已作他条无效决定。容积单位美制液量盎司，固定饮料容器，carrier指分销商售给公共承运人作州际客运用途
theorem bottleValue (ounces cents : Nat) (courtInvalid carrier : Bool) :
    saved courtInvalid true (ounces < 2 * 128 ∧ carrier = false ∧ ¬ (5 ≤ cents)) ↔
    courtInvalid = true ∧ ounces ≤ 255 ∧ carrier = false ∧ cents ≤ 4 := by unfold saved; grind

--@ 10815 10811 | 另案某条适用被有管辖权法院判无效，独立的两拨款计划报销九成外限仍生效；全章作废会漏掉超过该界的请求 | 固定合格用途及成本。项目可有更低单独核准率，只测共同上限
theorem recreationLimit (cost claim : Nat) (invalid : Bool) :
    saved invalid true (¬ (10 * claim ≤ 9 * cost)) ↔
    invalid = true ∧ 9 * cost / 10 < claim := by cases invalid <;> simp [saved] <;> omega

--@ 10827 | 官方管理计划的制定修订中，补公众参与仅在资源、用途、分区、行动建议和理事会审议批准都齐备时改变七项合取的结果 | 州立保护区、公园和森林三类范围内的项目，只评七项，比较无参与与有参与，其他程序另核
theorem planningInput (resources use zoning actions review approved : Bool) :
    ((resources = true ∧ use = true ∧ zoning = true ∧ actions = true ∧
      false = true ∧ review = true ∧ approved = true) ≠
     (resources = true ∧ use = true ∧ zoning = true ∧ actions = true ∧
      true = true ∧ review = true ∧ approved = true)) ↔
    (resources,use,zoning,actions,review,approved) = (true,true,true,true,true,true) := by grind

--@ 10832 10830 10831 | 某一人的适用被判无效，其他持牌人仍能独立适用知悉推定；仅提交申请者不由此自动纳入 | 假设另一持牌人的适用能独立生效，只审本规章第2.01(2)的知悉推定，不从未持牌推定实际不知
theorem licensedNotice (invalid other independent licensed applicant : Bool) :
    saved invalid independent (other = true ∧
     ((applicant = true ∨ licensed = true) ≠ (licensed = true))) ↔
    invalid = true ∧ other = true ∧ independent = true ∧
    applicant = true ∧ licensed = false := by unfold saved; grind


/- Paired tokens in this snapshot are used only for exact local clauses
   independently matched under the same heading on the physical PDF. -/

--@ 14066 14067 | 跨州服务中州外仅附带者仍可走本地化路径。收养或寄养与出生同有首十二个月亲子联结事由，要求全程在州内且只认出生会漏掉两类 | 限第2.01(2)(a)和2.02，两地情况固定有州内工作，其他本地化及休假理由排除，月份从1起。仅比较两关
theorem leaveLocal (mixed incidental birth adopted foster : Bool) (month : Nat) :
    ((mixed = false ∨ incidental = true) ∧ 1 ≤ month ∧ month ≤ 12 ∧
      (birth = true ∨ adopted = true ∨ foster = true) ∧ ¬ (mixed = false ∧ birth = true)) ↔
    1 ≤ month ∧ month ≤ 12 ∧
      ((mixed = true ∧ incidental = true ∧ (birth = true ∨ adopted = true ∨ foster = true)) ∨
       (mixed = false ∧ birth = false ∧ (adopted = true ∨ foster = true))) := by grind

--@ 14072 14067 | 离职未满26周且已再就业，新单位获私营计划豁免时，亲子休假事由尚在有效期也不能只交前单位 | 第17页上文固定上述离职和再就业条件，登记仅第18页2.07续文的提交对象。formerOnly表示只交前单位，除此以外只考虑按新单位要求提交的情形
theorem leaveRoute (month : Nat) (exempt formerOnly : Bool) :
    (1 ≤ month ∧ month ≤ 12 ∧ formerOnly = true ∧ ¬ (exempt = true → formerOnly = false)) ↔
    month ≠ 0 ∧ month < 13 ∧ (exempt,formerOnly) = (true,true) := by grind

--@ 14077 14082 | 同期已由信托给付时不得报销。另一项适用被认定无效后，省略终局和法院管辖两关，恰在哪些个案会过早援引本章保留条款拒付 | 固定对别项适用确有无效判定、雇主申请报销。比较第2.17节这一特定推理依据，不从其缺位推得许可或全章无效
theorem leaveSavings (final competent paidSame : Bool) :
    (paidSame = true ∧ ¬ (final = true ∧ competent = true ∧ paidSame = true)) ↔
    paidSame = true ∧ (final = false ∨ competent = false) := by grind

--@ 14077 14082 | 有管辖权法院终局判决别项无效，保留第2.12节比假想全章作废多排除已经同期给付者，异期给付本身无此效果 | 固定别项被判无效，信托与报销各限同一人一个完整计费期，编号相同表示同期。只比较本条禁止的差额
theorem samePeriod (paid requested : Nat) (final competent fromFund : Bool) :
    ((final = true ∧ competent = true) ∧
      ¬ (fromFund = true → paid ≠ requested)) ↔
    (final,competent,fromFund) = (true,true,true) ∧ paid = requested := by grind


--@ 13292 13293 | 仅凭满足校种就承认教学豁免，可能漏掉无记录的培训及其计划提交缺口 | 固定州资助且获认可的职技学校已主张教学豁免，活动确属培训但记录与提交情形可变。只核豁免的必要条件及计划提交关，未从有记录推定豁免成立
theorem trainingFile (claims trainingRecord submitted : Bool) :
    (claims = true ∧ ¬ ((claims = true ∧ trainingRecord = true) ∨ submitted = true)) ↔
    (claims,trainingRecord,submitted) = (true,false,false) := by grind

--@ 13293 13294 13295 13297 | 校园计划核查中，单查提交会漏掉缺室内或室外部分、校内纸本、五年留存中的任一项 | 普通非豁免校址，五年为完整保管年数，按同一期已届满事后审查，只判列举的必要条件
theorem schoolFile (sent indoor outdoor paper : Bool) (years : Nat) :
    (sent = true ∧ ¬ (sent = true ∧ indoor = true ∧ outdoor = true ∧ paper = true ∧ 5 ≤ years)) ↔
    sent = true ∧ (indoor = false ∨ outdoor = false ∨ paper = false ∨ years ≤ 4) := by grind

--@ 13296 13297 13298 | 室外普通通知按工作日计须在二至七日窗口，三件材料缺一和未取得完整签署日期副本是彼此独立的缺口 | 固定无改期、无豁免、对象及送达合法。前三件分别为核准表、信息公报和特定化学品说明，副本由适格一方事前取得
theorem schoolNotice (days : Nat) (form bulletin fact copy : Bool) :
    (2 ≤ days ∧ ¬ (days ≤ 7 ∧ form = true ∧ bulletin = true ∧ fact = true ∧ copy = true)) ↔
    8 ≤ days ∨ (2 ≤ days ∧ days ≤ 7 ∧
       (form = false ∨ bulletin = false ∨ fact = false ∨ copy = false)) := by grind

--@ 13299 13296 13297 | 应急通知允许必要时紧接事后送达，但不能因此省去完整通知及与计划相同的五年留档 | 只取第7页14.10(3)(c)(d)续文，假定应急适用已获准且非事前送达。complete含核准三件和法定对象，表及事件记录与计划同日起算且完整
theorem urgentNotice (necessary immediate complete : Bool) (plan event : Nat) :
    (necessary = true ∧ immediate = true ∧ complete = true ∧ 5 ≤ plan ∧ 5 ≤ event) ↔
    (necessary,immediate,complete) = (true,true,true) ∧ 4 < min plan event := by grind

--@ 13299 13300 | 即便存在应急记录早销的违规，单核千元上限会放过未先书面通知或未给九十日改正机会的拟处罚 | 假设该项应急记录保管义务已触发且此前未改正，单一违法。机会从发出通知日起，金额美元，只核权限上限和列举程序，不推出必罚
theorem penaltyProcedure (years dollars : Nat) (notice opportunity90 : Bool) :
    (years < 5 ∧ dollars ≤ 1000 ∧ ¬ (notice = true ∧ opportunity90 = true)) ↔
    years ≤ 4 ∧ dollars < 1001 ∧ (notice = false ∨ opportunity90 = false) := by grind

--@ 13340 | 检出残留不能代替主管认定其浓度与持续时间足以导致不合理环境影响，语境例外另行排除 | 限9.02定义，不从检测直接推出损害或处罚。effect为部门按所列因素作出的肯定认定
theorem pollutionFinding (defaultMeaning present effect : Bool) :
    (defaultMeaning = true ∧ present = true ∧ ¬ (present = true ∧ effect = true)) ↔
    (defaultMeaning,present,effect) = (true,true,false) := by grind

--@ 13341 13344 | 各点持证者和证件在场不能取代外勤人员逐人持证。漏核者等于外勤总数减去已持证人数 | 固定适用9.03限制类，外勤持证者按人去重且属于外勤集合，只审各网点、证件和外勤人数三关
theorem separateLicenses (outlets documents : Bool) (agents licensed : Nat) (h : licensed ≤ agents) :
    (outlets = true ∧ documents = true ∧ ¬ (licensed = agents)) ↔
    (outlets,documents) = (true,true) ∧ 0 < agents - licensed := by grind

--@ 13343 13346 | 同日续证及经销记录起算的假例，统一保存三年至未满五年会使学分档案达标而经销记录提前销毁 | 固定两类档案都需本人保管、没有更长外部义务。只取9.05第7项及9.08(2)最低年限
theorem separateArchives (years : Nat) :
    (3 ≤ years ∧ ¬ (3 ≤ years ∧ 5 ≤ years)) ↔ years = 3 ∨ years = 4 := by omega

--@ 13345 13347 | 初查停证最多十日不截短受影响者二十一日内申请裁判听证的窗口 | 固定有效告知及事前听证机会，决定与停证同一日为比较原点，完整经过日数，初查仍在进行，只考期限
theorem suspensionWindow (days : Nat) :
    (days ≤ 21 ∧ ¬ (days ≤ 10)) ↔ 11 ≤ days ∧ days < 22 := by omega

--@ 13345 13347 | 初查停证的事前通知和听证机会不能由事后仍能申请裁判听证替代 | 十日内且同日起算，受影响者拟提出21日内的申请。只审程序必要条件，不判暂停或撤销实体理由
theorem hearingStages (day : Nat) (prior opportunity : Bool) :
    (day ≤ 10 ∧ day ≤ 21 ∧ ¬ (prior = true ∧ opportunity = true)) ↔
    day < 11 ∧ (prior = false ∨ opportunity = false) := by grind

--@ 13346 13348 | 将第9章第10节限于无证经营会遗漏已持证经销者因档案保管或合理索取时未及时提供而进入的罚则适用范围 | 固定经销者本人负担义务，在应保存期间有适格机关合理要求。只证第9章对刑事及民事罚则的转入范围，不判责任或制裁数额
theorem recordsReferral (licensed prompt : Bool) (years : Nat) :
    (licensed = true ∧ ¬ (years ≥ 5 ∧ prompt = true)) ↔
    licensed = true ∧ (years ≤ 4 ∨ prompt = false) := by grind


--@ 10953 10946 | 其他词句无效不吞并本地卫生机关未促成合规的两条认定路径。无书面回报与报告后主管仍认定不足可择一 | 主管已合法书面通知并已给合理期限。sufficient表示收到报告后未作不足认定，未判定后续代行是否妥当
theorem localBoard (invalid reported sufficient : Bool) :
    saved invalid true (reported = false ∨ (reported = true ∧ sufficient = false)) ↔
    invalid = true ∧ (reported,sufficient) ≠ (true,true) := by unfold saved; grind

--@ 11847 11812 | 另项适用失效且登记表仍可独立执行，按季节规律变化的取水量披露与估算指引合规不得相互抵销 | 固定登记人必须估算，其他表格内容满足，只审季节说明和估算方法
theorem withdrawal (invalid independent seasonal described method : Bool) :
    saved invalid independent (¬ ((seasonal = true → described = true) ∧ method = true)) ↔
    invalid = true ∧ independent = true ∧
      (method = false ∨ (seasonal = true ∧ described = false)) := by unfold saved; grind

--@ 12301 12306 | 第5章别项适用无效而送达推定可独立生效时，挂号退回无人认领不等于无效送达，部门采信不可控原因才阻断该推定 | 固定certified mail并要求回执，排除签收路径。persuaded专指部门已信服未领因收件人无法控制，比较推定而非实际知晓
theorem unclaimed (invalid independent returned persuaded : Bool) :
    saved invalid independent (returned = true ∧ ¬ (returned = true ∧ persuaded = true)) ↔
    (invalid,independent,returned,persuaded) = (true,true,true,false) := by unfold saved; grind

--@ 12301 12306 | 普通邮件另一独立推定在第三个工作日应已送达，不随其他个案失效。把它误套无人认领例外会改变何案 | 固定普通邮件，自交邮后工作日计，persuaded表示收件人已说服部门例外，unclaimed仅表示未领，不判实际收件日
theorem mailDay (invalid independent persuaded unclaimed : Bool) (days : Nat) :
    saved invalid independent (3 ≤ days ∧ persuaded = false ∧ ¬ (3 ≤ days ∧ unclaimed = false)) ↔
    (invalid,independent,persuaded,unclaimed) = (true,true,false,true) ∧ 2 < days := by unfold saved; grind

--@ 12497 12493 | 别案失效后独立存档规则仍保护电子档方式，收到部门要求不交付却仍有缺口 | 固定受管制生产商或零售商，记录本身足以证明合规，比较整章失效和仅保留该节时新增的失败情形
theorem recordFormats (invalid independent paper digital requested supplied : Bool) :
    saved invalid independent (¬ ((paper = true ∨ digital = true) ∧ (requested = true → supplied = true))) ↔
    invalid = true ∧ independent = true ∧ ((paper,digital) = (false,false) ∨
      (requested,supplied) = (true,false)) := by unfold saved; grind

--@ 12509 12503 | 其他句子无效后，原级标准不再满足而事件条件仍在，保留规则会要求降一级，直接宣告终止不能替代 | 固定已宣布且存在下一级，条件是否仍存在外给。只核第8.06(1)切换与(2)消除条件后二者差别，未算空气指标
theorem episodeStep (invalid stillLevel stillEpisode lowered : Bool) :
    saved invalid true (stillEpisode = true ∧ ¬ (stillLevel = false → lowered = true)) ↔
    (invalid,stillLevel,stillEpisode,lowered) = (true,false,true,false) := by unfold saved; grind

--@ 12647 12643 | 别条适用无效后，新图仍受向两院书记员备案九十日不得生效的限制，遗漏市镇副本本身不另设这一阻却 | 新图经咨询听证及采用，两院同日备案，比较只由这两项可推出的不能生效，不由届满直接推出生效
theorem watershedMap (invalid municipalCopy : Bool) (days : Nat) :
    saved invalid true ((days < 90 ∨ municipalCopy = false) ∧ ¬ (days < 90)) ↔
    invalid = true ∧ municipalCopy = false ∧ 89 < days := by unfold saved; grind

--@ 12997 12988 | 他项适用无效，仍可独立执行的书面报告门槛对仅财损与普通受伤两类不同。只核五百元在低损伤人事故漏报 | 固定机动船、无死亡失踪亦无死亡或重伤的加急事由，injury指一般受伤，按完整美元，过五日未报
theorem ordinaryReport (invalid independent injury : Bool) (damage days : Nat) :
    saved invalid independent ((injury = true ∨ damage ≥ 500) ∧ days > 5 ∧
      ¬ (damage ≥ 500 ∧ days > 5)) ↔
    (invalid,independent,injury) = (true,true,true) ∧ damage ≤ 499 ∧ 6 ≤ days := by unfold saved; grind

--@ 12997 12988 | 在保留的事故报告义务下，死伤加急分支既有已发生也有可能发生，不能一律适用五日期限 | 有明确须报情形且已交，urgent仅指死亡或重伤已发生或可能发生。固定五日按连续120小时比较，未处理特殊计时规则
theorem urgentReport (invalid independent urgent : Bool) (hours : Nat) :
    saved invalid independent (hours ≤ 5 * 24 ∧ ¬ (urgent = true → hours ≤ 48)) ↔
    (invalid,independent,urgent) = (true,true,true) ∧ 49 ≤ hours ∧ hours ≤ 120 := by unfold saved; grind

--@ 13102 13099 | 促销规则别款失效后仍可行的范围内，足三十日未交价格分析仍有缺漏，提前量不足也不能靠内容补救 | 固定牛奶经销商拟发券且其他通知内容齐备。价格分析为活动前后价与活动成本齐全。仅证可行时的保留
theorem couponReview (invalid practicable before after cost : Bool) (lead : Nat) :
    saved invalid practicable (¬ (30 ≤ lead ∧ before = true ∧ after = true ∧ cost = true)) ↔
    invalid = true ∧ practicable = true ∧
      (lead ≤ 29 ∨ (before,after,cost) ≠ (true,true,true)) := by unfold saved; grind

--@ 13141 13140 | 他条无效不撤销外州A级液态奶入市的双评分要求。合计一百八十分仍可能有一项不到九成 | 具备登记、等同规范、惯常监督和其他条件，两项为适格官员评定的整数百分数，只核两项独立下限
theorem ratingPair (invalid : Bool) (compliance enforcement : Nat) :
    saved invalid true (180 ≤ compliance + enforcement ∧ ¬ (90 ≤ compliance ∧ 90 ≤ enforcement)) ↔
    invalid = true ∧ 180 ≤ compliance + enforcement ∧ min compliance enforcement ≤ 89 := by unfold saved; grind

--@ 13154 13147 | 他项无效时，所有权变更后四十八小时与更名或迁址前三十日是两个不同窗口，满足后者不补前者 | 固定持证场所，两种变更均有，所有权变更后及更名迁址前各有一次通知。另需及时申请及书面材料，本命题只审两次通知
theorem plantChanges (invalid : Bool) (lagHours leadDays : Nat) :
    saved invalid true (¬ (lagHours ≤ 48 ∧ 30 ≤ leadDays)) ↔
    invalid = true ∧ (49 ≤ lagHours ∨ leadDays ≤ 29) := by unfold saved; grind

--@ 13217 13214 | 甲的个案适用无效不影响同一条对乙的适用。乙有一项产品达标仍不能把未达标的另一项包在总认证内 | 固定35.05(1)或(2)适格认证者恰有两产品，按交易时法定与规章要求均达标。只比较同条另一主体的总认证范围
theorem blanketCertificate (invalid distinct first second : Bool) :
    saved invalid distinct ((first = true ∨ second = true) ∧ ¬ (first = true ∧ second = true)) ↔
    invalid = true ∧ distinct = true ∧ first ≠ second := by unfold saved; grind

--@ 13217 13214 | 假定仅对甲的适用失效。乙收到未来依赖者、既往依赖者或法定机关任一要求仍应出示认证，若只受理机关要求会漏两类 | 固定乙为不同主体，已有认证且收到有效请求。申请人可能同时符合多类，agency仅指总检察长办公室或本部门
theorem relianceDemand (invalid agency past future : Bool) :
    saved invalid true ((agency = true ∨ past = true ∨ future = true) ∧ ¬ (agency = true)) ↔
    invalid = true ∧ agency = false ∧ (past,future) ≠ (false,false) := by unfold saved; grind


/- 310 CMR 40.1099, Form 1075, Note (printed PDF page 286), expressly
   refers to 40.1074(5) (physical page 271). The early clock below is a
   hypothetical reading; no finding about actual administrative practice. -/
def copyFiled (grantor grantee : Bool) : Prop := grantor = true ∨ grantee = true

--@ 12161 12152 12153 | 非CERCLA场地用1075表，文书纳入与登记异日。把三十日从较早的纳入日算，会过早排除登记后仍及时的提交 | 限受限制产权以记载通知引用的契据转移且已登记，时间同一原点，假设两种起点并固定仅一人递交合格副本。依法从登记计，非两套并行规则
theorem deedClock (incorporated recorded submitted : Nat) (h : incorporated ≤ recorded) (r : recorded ≤ submitted) :
    (submitted ≤ recorded + 30 ∧ ¬ (submitted ≤ incorporated + 30)) ↔
    incorporated < recorded ∧ 30 < submitted - incorporated ∧ submitted - recorded ≤ 30 := by omega

--@ 12161 12152 | 把记录产权契据的递交义务分成双方各交一次，将多排除且仅多排除恰有一方及时递交的安排 | 受限制产权转移，表注的递交事项已触发。记录是否提交以及各自递交绝对日，未交以第31日作逾期哨值，义务双方各负但可由任一人履行
theorem duplicateCopy (grantor grantee : Bool) (recorded first second : Nat) :
    let left := if grantor then first else recorded + 31
    let right := if grantee then second else recorded + 31
    (((grantor = true ∧ first ≤ recorded + 30) ∨ (grantee = true ∧ second ≤ recorded + 30)) ∧
      ¬ (grantor = true ∧ first ≤ recorded + 30 ∧ grantee = true ∧ second ≤ recorded + 30)) ↔
    min left right ≤ recorded + 30 ∧ recorded + 30 < max left right := by
  cases grantor <;> cases grantee <;> simp <;> omega

--@ 12161 12152 | 对同一份应交的契据副本，单独固定任一方交或不交，都可找到合规的另一方行为。与完全不查提交的模型有相同单人投影 | 仅比较两人实际提交行为的可行集合，非义务归属或执法几率。假定双方均能及时取得该副本
theorem deedProjections (action : Bool) :
    (∃ b : Bool, copyFiled action b) ∧ (∃ a : Bool, copyFiled a action) := by
  exact ⟨⟨true,Or.inr rfl⟩,⟨true,Or.inl rfl⟩⟩

--@ 12161 12152 | 将两个单人可行集合直接相乘，新增且只新增双方都未及时交副本的组合 | 限同一登记后递交事项，比较的是假想审核器，不指称实际业务误放
theorem deedJoint (grantor grantee : Bool) :
    ((∃ b : Bool, copyFiled grantor b) ∧ (∃ a : Bool, copyFiled a grantee) ∧
      ¬ copyFiled grantor grantee) ↔
    (grantor,grantee) = (false,false) := by
  have hl := (deedProjections grantor).1
  have hr := (deedProjections grantee).2
  simp only [hl,hr,true_and]
  unfold copyFiled
  grind

--@ 12161 12152 | 1075表注中租约和契据都须纳入通知，但租约未因此触发产权契据副本的三十日递交。只查副本会漏掉未纳入的租约 | 限同一受限制物业，只有产权契据与普通租约。deed为真时系已登记产权契据。纳入可用全文或引用，两者均缺才失败
theorem leaseNotice (deed full reference timely : Bool) :
    ((deed = true → timely = true) ∧
      ¬ ((full = true ∨ reference = true) ∧ (deed = true → timely = true))) ↔
    full = false ∧ reference = false ∧ (deed = false ∨ timely = true) := by grind

--@ 12392 | 新车首次在麻州登记的豁免排除拼装套件车，专用电力仍是独立豁免。忽略套件例外会漏掉七日排放检查逾期的非电动车 | 固定首次售予最终买受人、未受其他豁免或延期、已完成所需目视等检查，kit车为须接受排放测试的配置。electric指仅用电力
theorem kitInspection (kit electric : Bool) (day : Nat) :
    (¬ (kit = false ∨ electric = true) ∧ ¬ (day ≤ 7)) ↔
    (kit,electric) = (true,false) ∧ 8 ≤ day := by grind

--@ 12392 | 检验分款失效时，独立的豁免申请前提仍在。仅凭复检未过会漏核是否由登记技师实施适当修理 | 固定第17款独立、相关故障代码及其他条件，申请权限不同于豁免批准
theorem inspectionWaiver (invalid failed adequate registered : Bool) :
    saved invalid true (failed = true ∧ ¬ (failed = true ∧ adequate = true ∧ registered = true)) ↔
    invalid = true ∧ failed = true ∧ (adequate = false ∨ registered = false) := by unfold saved; grind

--@ 12426 | 清洁交通项目采用本州定义，四分之三按不同普查街区组而非资格次数计算。对贫困、弱势、部落分类重复相加的误放区间 | 固定非所有权交通服务与实施主体合格，无争议认定，total为正。extra是各组命中第一类以后额外命中数，三类最多多算两次
theorem mobilityCount (total covered extra : Nat) (h : 0 < total) (u : covered ≤ total) (k : extra ≤ 2 * covered) :
    (3 * total ≤ 4 * (covered + extra) ∧ ¬ (3 * total ≤ 4 * covered)) ↔
    0 < covered ∧ 0 < extra ∧ covered < total ∧ covered < (3 * total + 3) / 4 ∧
    (3 * total + 3) / 4 ≤ covered + extra := by omega

--@ 12426 | 固定项目有四组，其中两组已符合且第四组不符合，第三组仅可能依少数族裔占比及市镇收入组合获认。把组合条件简为只看四成会漏哪些组 | 固定邻里与第三街区组对应，排除其他认定路径、语言、低收入、部落及特别指定或排除。少数族裔与市镇收入相对州收入均用整数百分数
theorem mobilityCommunity (minority median : Nat) :
    ((40 ≤ minority ∨ (25 ≤ minority ∧ median ≤ 150)) ∧
     ¬ (3 * 4 ≤ 4 * (2 + if 40 ≤ minority then 1 else 0))) ↔
    25 ≤ minority ∧ minority ≤ 39 ∧ median ≤ 150 := by split <;> omega

--@ 12426 | 非联邦承认部落仍可依部落社区路径参与。公共机构或非营利机构的支持信要求不能施加给部落政府与社区组织 | 固定交通与覆盖比例均达标。community与tribal分别是社区组织和原住民部落政府，publicBody仅指限定机构，support已核来源资格
theorem mobilityImplementer (community tribal publicBody support : Bool) :
    ((community = true ∨ tribal = true ∨ (publicBody = true ∧ support = true)) ∧
      ¬ ((community = true ∨ tribal = true ∨ publicBody = true) ∧ support = true)) ↔
    support = false ∧ (community = true ∨ tribal = true) := by grind

--@ 12426 | 厂商在十日内请求听证且必要性获确认，纠正行动以收到听证决定后三十日为限。从原命令送达算会误报哪些迟延 | 固定必要性确认、应启动行动已经加州机关批准且本州规则适用，以收到原命令为第0日。仅审时限与起算点
theorem correctionClock (request decision action : Nat) (h : request ≤ decision) (r : decision ≤ action) :
    (request ≤ 10 ∧ action ≤ decision + 30 ∧ ¬ (action ≤ 30)) ↔
    request < 11 ∧ request ≤ action ∧ decision > 0 ∧ 31 ≤ action ∧ action - decision ≤ 30 := by omega

--@ 12438 | 限制用途的制造商可用不含禁物或适用豁免两类证据。单看实质豁免会漏五年留档和应要求提供 | 只用第514页7.76(8)。固定已达生效日、涉表列用途且入麻州商业流通，豁免与不含均指记录能证成。应要求提供限保管期间
theorem productRecords (clear exempt request produced : Bool) (years : Nat) :
    ((clear = true ∨ exempt = true) ∧
      ¬ (5 ≤ years ∧ (request = true → produced = true))) ↔
    (clear,exempt) ≠ (false,false) ∧ (years ≤ 4 ∨ (request,produced) = (true,false)) := by grind


--@ 13162 13164 13166 | 州农业资源部下属单位是可收通知者。把联邦同名机关当作州单位，在仅通知联邦机关时会误判履行 | 固定普通接收人、无适格证明，排除其他例外。federalControl表示联邦实际管理而第3.02节不适用，联邦收信本身不等于其管理。只测未被排除且须通知时的收件对象
theorem noticeRecipient (inspector state federal federalControl : Bool) :
    (federalControl = false ∧ (inspector = true ∨ state = true ∨ federal = true) ∧
      ¬ (inspector = true ∨ state = true)) ↔
    (inspector,state,federal,federalControl) = (false,false,true,false) := by grind

--@ 13162 13164 | 同一接收人完成通知不等于收到州主任命令。将通知与主管准许合并会误放无命令的移出 | 固定普通个人接收且缺证明，排除运输公司和代理人以及其他例外。只核行政权限，不判实体安全条件
theorem directorOrder (inspector division director : Bool) :
    ((inspector = true ∨ division = true) ∧ ¬ ((inspector = true ∨ division = true) ∧ director = true)) ↔
    director = false ∧ (inspector,division) ≠ (false,false) := by grind

/- Scope notes are tested against an expressly different stage or an express
   extension. No purpose statement is treated as an independent entitlement. -/

--@ 13688 13689 13691 13638 | 第4.16节列第39(b)听证，第11.07节另将翻译保障引入事实调查访谈。只按听证分流会漏掉两种语言障碍之一即可满足的访谈 | hearing与interview表示同一人可能进入的不同阶段。speak指不能以英语有效表达，understand指不能理解英语。听证中有效沟通能力依4.17另判，只比较享有翻译权的阶段
theorem interpreterStages (hearing interview limited speak understand : Bool) :
    (((hearing = true ∧ limited = true) ∨ (interview = true ∧ (speak = true ∨ understand = true))) ∧
      ¬ (hearing = true ∧ limited = true)) ↔
    interview = true ∧ (speak,understand) ≠ (false,false) ∧
      (hearing = false ∨ limited = false) := by grind

--@ 13688 13689 13691 | 第39(b)听证中先前未表示需求或曾选择无翻译继续，均不能取消之后取得翻译的权利 | 固定不能以英语有效沟通且现要求翻译而现场没有翻译的申请人。只比较取得翻译的暂停权，不推访谈也有相同暂停程序
theorem hearingNonwaiver (hearing indicated continued : Bool) :
    (hearing = true ∧ ¬ (hearing = true ∧ indicated = true ∧ continued = false)) ↔
    hearing = true ∧ (indicated = false ∨ continued = true) := by grind

--@ 13632 13633 13634 13637 13698 13700 13701 | 地方办公室的39(a)非金额重定与专员的39(b)决定再考虑处于不同阶段。把后三十日下限移入前者会推迟部分新证访谈 | 限有新资料表明原决定因错误准驳，无当事人放弃。localOffice表示11.01辖内程序，original指39(a)初决定，排除单方和金额问题。假设误用后阶段原决定交邮日起算，未断言必须当天访谈
theorem reviewStages (localOffice original monetary single : Bool) (day : Nat) :
    ((localOffice = true ∧ original = true ∧ monetary = false ∧ single = false) ∧
      ¬ (localOffice = true ∧ original = true ∧ monetary = false ∧ single = false ∧ 30 ≤ day)) ↔
    (localOffice,original,monetary,single) = (true,true,false,false) ∧ day ≤ 29 := by grind

--@ 13698 13701 13702 | 同一专员再考虑程序中，第4.33(1)请求和4.34(1)审查各列不同的排除性复核申请。固定没有第12节申请后，两处文字测试一真一假恰在两标志异值 | 固定第39(b)决定，标志仅为按条文列举的申请标签。两标志能否独立成立需按上位法审查，不等同相反裁判或现实救济权
theorem reviewCitations (under12 under39b under40 : Bool) :
    ((¬ (under12 = true ∨ under40 = true)) ≠ (¬ (under12 = true ∨ under39b = true))) ↔
    under12 = false ∧ under39b ≠ under40 := by grind

--@ 13698 13701 | 专员依职权再考虑不受当事人请求的三十日下限。以二十日回应期代替该请求下限会提早放行十日 | 第4.33节通知与回应程序另立，本例同日寄出作时钟比较；固定当事人请求其他要件及年上限满足。主动程序只审三十日障碍
theorem reviewInitiator (ownMotion : Bool) (days : Nat) :
    ((ownMotion = true ∨ 20 ≤ days) ∧ ¬ (ownMotion = true ∨ 30 ≤ days)) ↔
    ownMotion = false ∧ 20 ≤ days ∧ days ≤ 29 := by grind

--@ 13692 13693 13694 13695 13753 13763 | 第4.21节的利息和6.01的追收豁免属于不同对象。终局后收到豁免申请可暂停追收而利息不因此停止 | 固定过付款未按期还且符合4.22至4.23知情错误或遗漏，原决定已终局，已启动追收后收到请求，未取消欠款。只审申请待决期间，不算利率
theorem interestDuringPause (finalDate received day : Nat) (decided : Bool) (h : finalDate ≤ received) :
    ((finalDate + 1 ≤ day ∧ received ≤ day ∧ decided = false) ∧
     ¬ (finalDate + 1 ≤ day ∧ ¬ (received ≤ day ∧ decided = false))) ↔
    decided = false ∧ received ≤ day ∧ (received ≠ finalDate ∨ received < day) := by grind

--@ 13753 13764 13765 | 对追收抵用是否正确的复核与重开实体过付争议不同。把所有争议都当该类申请会扩大停止追收的范围 | 固定第6.14节允许已经开始的抵销、已收申请且尚未作出决定。只有实体异议与抵用异议两种，可以同时存在
theorem collectionIssue (substantive application pending : Bool) :
    (((substantive = true ∨ application = true) ∧ pending = true) ∧
      ¬ (application = true ∧ pending = true)) ↔
    (substantive,application,pending) = (true,false,true) := by grind

--@ 13714 13715 13716 13719 | 第4.71节宗旨所指副业若被当作穷尽范围，会漏掉给付年度内新取得且不与全职同时的兼职离职。适用推定扣减而非当然全部失格 | 固定合格请求，给付年度内因第25(e)所述原因离职，只审第4.76(1)(a)2。新工作雇主不同，兼职及同时就业依4.73定义，八周门按各周收入均达标，固定无期限约定且未再任兼职。未核扣减数额
theorem partTimeScope (subsidiary newlyObtained duringYear : Bool) (qualifyingWeeks : Nat) :
    ((subsidiary = true ∨ newlyObtained = true) ∧ duringYear = true ∧ qualifyingWeeks < 8 ∧
      ¬ (subsidiary = true ∧ duringYear = true ∧ qualifyingWeeks < 8)) ↔
    (subsidiary,newlyObtained,duringYear) = (false,true,true) ∧ qualifyingWeeks ≤ 7 := by grind


--@ 13599 13601 13602 | 第9.01节概称业主与运营者。误要求申请人兼具两身份，会漏单一身份的完整申请在六十个工作日内未获准驳的视为批准 | 判定在完整申请收件后已过第60个工作日。只核9.03(1)任选主体和9.04(2)沉默分支，不推购买时自动免税
theorem dataCenterSilence (owner operator decided : Bool) (days : Nat) :
    ((owner = true ∨ operator = true) ∧ 60 < days ∧ decided = false ∧
      ¬ (owner = true ∧ operator = true ∧ 60 < days ∧ decided = false)) ↔
    owner ≠ operator ∧ 61 ≤ days ∧ decided = false := by grind

--@ 13599 13601 13602 13604 | 对已有认证的转让，原申请的六十日沉默规则不能单独证明受让方已获转让准许。新业主或新运营者均须核剩余期限 | 限资格期内发生转让、附加条件已满足，尚有完整月份。比较一般申请已实际获准与所需的专门转让批准，未从沉默推定转让驳回
theorem transferApproval (owner operator original assigned : Bool) (duration elapsed : Nat) :
    ((owner = true ∨ operator = true) ∧ elapsed < duration ∧ original = true ∧
      ¬ (assigned = true ∧ 0 < duration - elapsed)) ↔
    (owner,operator) ≠ (false,false) ∧ (original,assigned) = (true,false) ∧
    elapsed + 1 ≤ duration := by grind

--@ 13602 | 数据中心认证不替代获准采购者在购买时向卖方出示免税凭证。若只在采购后补交仍缺该时点条件 | 固定采购者及支出适格，收到认证后购买，只有一次实际出示凭证。三个日期以同一原点计，仅审9.04(5)出示时点，对其他补救不作断言
theorem purchaseCertificate (certified purchased presented : Nat) (h : certified ≤ purchased) :
    (purchased ≤ presented ∧ ¬ (certified ≤ purchased ∧ presented = purchased)) ↔
    certified < presented ∧ 0 < presented - purchased := by omega

--@ 13608 13609 | 第2.01节所称SDO认证程序覆盖经核准第三方处理的情形，但有SDO拒绝决定不当然有其内部上诉。第三方和禁入事由是不同排除 | 固定收到该机关拒绝且申请人拟向指定上诉委员会递交申请，按收到后工作日计。只比较这一上诉途径，不宣称无其他救济
theorem certificationAppeal (sdo approvedThird debarment : Bool) (days : Nat) :
    (sdo = true ∧ days ≤ 10 ∧
      ¬ (sdo = true ∧ approvedThird = false ∧ debarment = false ∧ days ≤ 10)) ↔
    sdo = true ∧ days < 11 ∧ (approvedThird = true ∨ debarment = true) := by grind

--@ 13609 | 非营利组织董事会和有表决权会员各自须达百分之五十一，无表决会员仅省去后一个检查，合计达标不保证分别达标 | 政策规定的合格人按人数计算。董事会非空，会员零表示无此类会员。固定税务、良好状态、控制权与独立性条件，分别计两组角色
theorem nonprofitVotes (directors eligibleD members eligibleM : Nat)
    (d : 0 < directors) (m : eligibleM ≤ members) (e : eligibleD ≤ directors) :
    ((51 * directors ≤ 100 * eligibleD) ∧ (members = 0 ∨ 51 * members ≤ 100 * eligibleM)) ↔
    0 < eligibleD ∧ eligibleD ≤ directors ∧ (51 * directors + 99) / 100 ≤ eligibleD ∧
    (members = 0 → eligibleM = 0) ∧ (51 * members + 99) / 100 ≤ eligibleM := by omega

--@ 13609 | 董事与会员合并计数蒙混过关的准确范围，是一组的富余至少补上另一组正缺口。空会员组不可能产生该差额 | 按两个群体中的角色计数，允许本人兼任，不将合计规则视为现行标准
theorem separateVotes (directors eligibleD members eligibleM : Nat)
    (m : eligibleM ≤ members) :
    ((51 * (directors + members) ≤ 100 * (eligibleD + eligibleM)) ∧
      ¬ (51 * directors ≤ 100 * eligibleD ∧ (members = 0 ∨ 51 * members ≤ 100 * eligibleM))) ↔
    0 < members ∧ ((100 * eligibleD < 51 * directors ∧
      51 * directors - 100 * eligibleD ≤ 100 * eligibleM - 51 * members) ∨
      (100 * eligibleM < 51 * members ∧
      51 * members - 100 * eligibleM ≤ 100 * eligibleD - 51 * directors)) := by omega


/- Collective ranges below are used at an operative exception or
   priority clause. They do not create a stand-alone cause of action. -/

--@ 11858 12171 12172 | 自然资源损害的总排除把40.1200条群留作例外。例外不使所有损害自动进入州应对费用追收，具体费用仍须进40.1201的门 | 固定州主张自然资源相关金额、1993年10月1日后发生且无特殊法定通道，responseCost指已独立认定的应对费用。仅检验条群程序，不否定州其他追索权
theorem recoveryScope (responseCost paid coveredPeriod acting : Bool) :
    (¬ (responseCost = true ∧ ¬ (paid = true ∧ coveredPeriod = true ∧ acting = true))) ↔
    responseCost = false ∨ (paid,coveredPeriod,acting) = (true,true,true) := by grind

--@ 11858 12171 12172 12174 | 将40.1200只解作同号一句会把40.1220排除在例外外。对独立属于应对费用的项目，费期内足额缴费且在场履行者不在该追收程序 | 仅比较40.0002(5)范围保留与40.1201(4)组合，不据例外把纯损害归类为费用。固定适格州请求及RP、日期条件满足、费用期间吻合，查询超过单倍至三倍的区间，实际可否加倍另核州法
theorem costCeiling (paid acting : Bool) (base claim : Nat) :
    ((¬ (paid = true ∧ acting = true)) ∧ base < claim ∧ claim ≤ 3 * base) ↔
    (paid = false ∨ acting = false) ∧ 0 < base ∧ 1 ≤ claim - base ∧ claim - base ≤ 2 * base := by grind

--@ 12176 12180 12181 12182 | 留置权听证按40.1250条群的特殊规则优先。在期限内整体书面反对不等于逐项明示否认，部门仅就后者承担合理可能性证明 | 固定有权的业主、应从签发日起算的通知，其他手续均合格，按部门收件计。general表示所需整体异议，specific表示明确争议的特定事实，只审该举证门
theorem lienBurden (general specific : Bool) (received : Nat) :
    ((general = true ∧ received ≤ 21) ∧
      ¬ (general = true ∧ received ≤ 21 ∧ specific = true)) ↔
    (general,specific) = (true,false) ∧ received < 22 := by grind

--@ 12176 12181 12182 | 40.1256(1)冲突时回指40.1250条群，保留40.1255特别收件时钟。即使假设普通规则只看寄出，临界差异仍完全可刻画 | 普通寄出规则是假设测试，非对30A或310 CMR 1.00的断言。适格申请书、起点同日，特别期限为21日
theorem lienFiling (sent received : Nat) :
    (sent ≤ 21 ∧ ¬ (received ≤ 21)) ↔
    received - sent > 21 - sent ∧ sent < 22 := by omega

--@ 11897 12184 12185 12187 | 将普通听证的二十一日误用于第10(b)令费用申请会截短法定九十日申请窗口。40.0050(8)(j)对40.1260条群的决定另排裁判听证 | 固定已完成命令，本例起点均假设为合规完成日，order表示书面明示该令。争责任或主张抗辩及限责任选其一，只证误用的边界
theorem reimbursementReview (order dispute defense limitation : Bool) (days : Nat) :
    ((order = true ∧ (dispute = true ∨ defense = true ∨ limitation = true) ∧ days ≤ 90) ∧
      ¬ (order = true ∧ (dispute = true ∨ defense = true ∨ limitation = true) ∧ days ≤ 21)) ↔
    order = true ∧ (dispute,defense,limitation) ≠ (false,false,false) ∧ 22 ≤ days ∧ days ≤ 90 := by grind

--@ 11897 12184 12189 | 对部分或全部拒绝，40.0050(8)(j)按条群排除与40.1265明确排除并行。删掉条群引入何时改变排除结果 | 限第40.1260项下申请决定，排除其他法源，只比较这两个不予裁判听证依据。无拒绝不推得可听证
theorem reimbursementExclusion (withinRange partialDenial totalDenial : Bool) :
    ((withinRange = true ∨ partialDenial = true ∨ totalDenial = true) ≠
      (partialDenial = true ∨ totalDenial = true)) ↔
    (withinRange,partialDenial,totalDenial) = (true,false,false) := by grind

--@ 12185 12187 12188 | 费用申请九十日内递交与准许分开。即使已提出抗辩仍须主管信服其成立，并信服费用合理、善意 | 固定适格书面令，已按令履行，只有抗辩这一路且已提出。proof指部门认可抗辩，费用全为履行发生，只核裁量前提不宣称必准
theorem costDefense (proof reasonable goodFaith : Bool) (days : Nat) :
    (days ≤ 90 ∧ ¬ (days ≤ 90 ∧ proof = true ∧ reasonable = true ∧ goodFaith = true)) ↔
    days ≤ 90 ∧ (proof,reasonable,goodFaith) ≠ (true,true,true) := by grind


--@ 12022 12026 12205 | 技术援助地块资格转引40.0500条群，按40.0520(4)不满足一级标准须另排默认类方能由此归入二级。已交有效永久解决或豁免完成声明者另有签约限制 | 只审二级入口，默认类判定外给，不判断它能否走其他资格通道。声明均由适格行动方提交，仅测所列条款
theorem grantClassification (defaultTag meetsI permanent waiver : Bool) :
    (meetsI = false ∧ ¬ (defaultTag = false ∧ meetsI = false ∧ permanent = false ∧ waiver = false)) ↔
    meetsI = false ∧ (defaultTag = true ∨ permanent = true ∨ waiver = true) := by grind

--@ 12022 12027 | 第40.0500条群内原二级地块重分类的六十日时钟须审2014年6月20日前的三项过渡条件，忽略例外会在哪些案件误报逾期 | 固定符合第40.0520(2)(c)(d)所列条件且无其他触发，日数从知悉满足一级标准起。三个布尔分别为该日前已归二级、已知及已在应对
theorem tierClock (learned filed : Nat) (earlyTier earlyKnowledge earlyResponse : Bool) :
    (learned + 60 < filed ∧
      ¬ (¬ (earlyTier = true ∧ earlyKnowledge = true ∧ earlyResponse = true) ∧ learned + 60 < filed)) ↔
    (earlyTier,earlyKnowledge,earlyResponse) = (true,true,true) ∧ 61 ≤ filed - learned := by grind

--@ 12339 12340 12345 | 第50.30条群内少于十人可以免报告不当然免留存；50.36(2)要求在场保存主张依据。误删整组义务会多放哪些设施 | 固定确有免报主张，其他申报条件满足。order表示主管依第50.31(3)要求报告，只看这一路及其佐证
theorem exemptionRecords (workers : Nat) (priority order documentation : Bool) :
    (workers < 10 ∧ ¬ (priority = true ∧ order = true) ∧
      ¬ (workers < 10 ∧ ¬ (priority = true ∧ order = true) ∧ documentation = true)) ↔
    workers ≤ 9 ∧ (priority = false ∨ order = false) ∧ documentation = false := by grind

--@ 12339 12346 12348 12362 | 第50.56(1)要求独立专业判断计划满足50.40。条群中的50.42把到期同日报告的物质及生产单元都传入计划，缺其一不能只凭善意签认 | 固定减量计划路径、规划师对此两项有准确认知、其他内容及善意合理努力达标。只比较来自同日报告的新增检查
theorem planCarryover (sameDate substance unit includedS includedU : Bool) :
    (¬ (((sameDate = true ∧ substance = true) → includedS = true) ∧
        ((sameDate = true ∧ unit = true) → includedU = true))) ↔
    sameDate = true ∧ ((substance,includedS) = (true,false) ∨ (unit,includedU) = (true,false)) := by grind

--@ 12356 12361 12364 12365 | 规划师按时申请续证时，属于50.50条群的50.55(6)所限多雇主情形即使已作严重疏忽认定，也不等于已有最终停证或撤证 | 固定两单位均实际工作，一个定期发薪，另一为定期雇用或独立承包二选一。以多个雇主为仅有违例，主管已认定如有违例属重大过失，排除其他终止事由
theorem plannerExtension (contractor finalDenial finalSanction : Bool) (received expiry : Nat) :
    ((received < expiry ∧ ¬ (finalDenial = true ∨ finalSanction = true)) ∧
      ¬ (received < expiry ∧ contractor = true ∧ ¬ (finalDenial = true ∨ finalSanction = true))) ↔
    received + 1 ≤ expiry ∧ (contractor,finalDenial,finalSanction) = (false,false,false) := by grind

--@ 12356 12361 12364 | 第50.50条群中同时受雇上限按定期受薪组织计，独立承包客户误计为雇主，会让哪些仍在续证有效期的规划师被误判 | 定期雇主和独立承包客户分开计，申请及时、排除拒绝续证，仅有终局停撤决定能终止本例延续
theorem employerCount (employers contracts : Nat) (suspended revoked : Bool) :
    (¬ (suspended = true ∨ revoked = true) ∧ employers ≤ 1 ∧ ¬ (employers + contracts ≤ 1)) ↔
    (suspended,revoked) = (false,false) ∧
    ((employers = 1 ∧ 1 ≤ contracts) ∨ (employers = 0 ∧ 2 ≤ contracts)) := by grind

--@ 12370 12336 12371 | 第50.10节引入第50.70条群。五户下限按不同使用者计算，用五个生产单元代替，纵然产品和工序相似仍可能多认一组 | 假定拟划分群组只欠数量与相似性核查，extra为各户首单元以外的单元数，不直接推出主管划分
theorem userSegment (users extra : Nat) (products processes : Bool) :
    ((products = true ∧ processes = true ∧ 5 ≤ users + extra) ∧
      ¬ (products = true ∧ processes = true ∧ 5 ≤ users)) ↔
    (products,processes) = (true,true) ∧ users ≤ 4 ∧ 5 - users ≤ extra := by grind


--@ 13798 13803 | 附录一路中，只凭目视通过即视为满足撤牌条件，会在哪类地点过早判断。第22.11另列法定替代路径 | 固定适用22.11(9)(h)，校核22.91的室内外触发差异。仅考附录程序中警示牌事项，其余要求已满足，appendixRoute表示适用附录且未改走替代路径，未判定场所实际安全
theorem renovationSign (appendixRoute interior visual fullCheck : Bool) :
    (appendixRoute = true ∧ visual = true ∧
      ¬ ((interior = true ∧ visual = true ∧ fullCheck = true) ∨
        (interior = false ∧ visual = true))) ↔
    (appendixRoute,interior,visual,fullCheck) = (true,true,true,false) := by grind

--@ 13798 13800 13803 | 室内附录查验与法定替代查验择一。合法改走替代路径不能据此免记录和三十日内分别向委托人与业主交报告 | 固定以替代路径为例，alternative表示该路查验已合法完成且通过。委托人与业主不同，提供报告的日期均以工作结束为零点。只证附录查验未履行时的替代分支文书必要条件
theorem renovationReport (visual fullCheck alternative retained : Bool) (client owner : Nat) :
    (¬ (visual = true ∧ fullCheck = true) ∧ alternative = true ∧
      ¬ (retained = true ∧ client ≤ 30 ∧ owner ≤ 30)) ↔
    (visual,fullCheck) ≠ (true,true) ∧ alternative = true ∧
    (retained = false ∨ 31 ≤ max client owner) := by grind


end MA.Programs71.Programs
#print axioms MA.Programs71.Programs.substituteReview
#print axioms MA.Programs71.Programs.reportingCycle
#print axioms MA.Programs71.Programs.serviceArea
#print axioms MA.Programs71.Programs.alternativeProof
#print axioms MA.Programs71.Programs.survivingResidency
#print axioms MA.Programs71.Programs.localElection
#print axioms MA.Programs71.Programs.additionalFile
#print axioms MA.Programs71.Programs.harborRemainder
#print axioms MA.Programs71.Programs.portBoundary
#print axioms MA.Programs71.Programs.municipalGrant
#print axioms MA.Programs71.Programs.mapRevision
#print axioms MA.Programs71.Programs.oceanPlan
#print axioms MA.Programs71.Programs.bottleValue
#print axioms MA.Programs71.Programs.recreationLimit
#print axioms MA.Programs71.Programs.planningInput
#print axioms MA.Programs71.Programs.licensedNotice
#print axioms MA.Programs71.Programs.leaveLocal
#print axioms MA.Programs71.Programs.leaveRoute
#print axioms MA.Programs71.Programs.leaveSavings
#print axioms MA.Programs71.Programs.samePeriod
#print axioms MA.Programs71.Programs.trainingFile
#print axioms MA.Programs71.Programs.schoolFile
#print axioms MA.Programs71.Programs.schoolNotice
#print axioms MA.Programs71.Programs.urgentNotice
#print axioms MA.Programs71.Programs.penaltyProcedure
#print axioms MA.Programs71.Programs.pollutionFinding
#print axioms MA.Programs71.Programs.separateLicenses
#print axioms MA.Programs71.Programs.separateArchives
#print axioms MA.Programs71.Programs.suspensionWindow
#print axioms MA.Programs71.Programs.hearingStages
#print axioms MA.Programs71.Programs.recordsReferral
#print axioms MA.Programs71.Programs.localBoard
#print axioms MA.Programs71.Programs.withdrawal
#print axioms MA.Programs71.Programs.unclaimed
#print axioms MA.Programs71.Programs.mailDay
#print axioms MA.Programs71.Programs.recordFormats
#print axioms MA.Programs71.Programs.episodeStep
#print axioms MA.Programs71.Programs.watershedMap
#print axioms MA.Programs71.Programs.ordinaryReport
#print axioms MA.Programs71.Programs.urgentReport
#print axioms MA.Programs71.Programs.couponReview
#print axioms MA.Programs71.Programs.ratingPair
#print axioms MA.Programs71.Programs.plantChanges
#print axioms MA.Programs71.Programs.blanketCertificate
#print axioms MA.Programs71.Programs.relianceDemand
#print axioms MA.Programs71.Programs.deedClock
#print axioms MA.Programs71.Programs.duplicateCopy
#print axioms MA.Programs71.Programs.deedProjections
#print axioms MA.Programs71.Programs.deedJoint
#print axioms MA.Programs71.Programs.leaseNotice
#print axioms MA.Programs71.Programs.kitInspection
#print axioms MA.Programs71.Programs.inspectionWaiver
#print axioms MA.Programs71.Programs.mobilityCount
#print axioms MA.Programs71.Programs.mobilityCommunity
#print axioms MA.Programs71.Programs.mobilityImplementer
#print axioms MA.Programs71.Programs.correctionClock
#print axioms MA.Programs71.Programs.productRecords
#print axioms MA.Programs71.Programs.noticeRecipient
#print axioms MA.Programs71.Programs.directorOrder
#print axioms MA.Programs71.Programs.interpreterStages
#print axioms MA.Programs71.Programs.hearingNonwaiver
#print axioms MA.Programs71.Programs.reviewStages
#print axioms MA.Programs71.Programs.reviewCitations
#print axioms MA.Programs71.Programs.reviewInitiator
#print axioms MA.Programs71.Programs.interestDuringPause
#print axioms MA.Programs71.Programs.collectionIssue
#print axioms MA.Programs71.Programs.partTimeScope
#print axioms MA.Programs71.Programs.dataCenterSilence
#print axioms MA.Programs71.Programs.transferApproval
#print axioms MA.Programs71.Programs.purchaseCertificate
#print axioms MA.Programs71.Programs.certificationAppeal
#print axioms MA.Programs71.Programs.nonprofitVotes
#print axioms MA.Programs71.Programs.separateVotes
#print axioms MA.Programs71.Programs.recoveryScope
#print axioms MA.Programs71.Programs.costCeiling
#print axioms MA.Programs71.Programs.lienBurden
#print axioms MA.Programs71.Programs.lienFiling
#print axioms MA.Programs71.Programs.reimbursementReview
#print axioms MA.Programs71.Programs.reimbursementExclusion
#print axioms MA.Programs71.Programs.costDefense
#print axioms MA.Programs71.Programs.grantClassification
#print axioms MA.Programs71.Programs.tierClock
#print axioms MA.Programs71.Programs.exemptionRecords
#print axioms MA.Programs71.Programs.planCarryover
#print axioms MA.Programs71.Programs.plannerExtension
#print axioms MA.Programs71.Programs.employerCount
#print axioms MA.Programs71.Programs.userSegment
#print axioms MA.Programs71.Programs.renovationSign
#print axioms MA.Programs71.Programs.renovationReport
