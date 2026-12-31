import Std
namespace MA.Hearing65

--@ 15520 15526 | 改把五百门槛写成严格小于恰放过五百户无豁免无参与且计划现行者 | 固定不自愿参加、守法参与时即让其参与决策，只问领款前提与团队参与
theorem capitalInclusion (units : Nat) (excused currentPlan teamConsulted : Bool) :
    let correct := currentPlan = true ∧ (units ≤ 500 ∧ excused = false → teamConsulted = true)
    let altered := currentPlan = true ∧ (units < 500 ∧ excused = false → teamConsulted = true)
    (altered ∧ ¬correct ↔ units = 500 ∧ excused = false ∧ currentPlan = true ∧ teamConsulted = false) := by
  dsimp only
  grind

--@ 15521 15525 | 设计招选豁免不免指定格式合同，大项目仍要选任及合同双书面同意 | 明确适用招选豁免、聘设计师，其他条件外给
theorem designerExceptions (contractForm major approvedChoice approvedContract : Bool) :
    let validGate := contractForm = true ∧ (major = true → approvedChoice = true ∧ approvedContract = true)
    (¬validGate ↔ contractForm = false ∨ major = true ∧ (approvedChoice = false ∨ approvedContract = false)) ∧ (validGate ∧ approvedChoice = false → major = false) := by
  dsimp only
  grind

--@ 15522 15525 | 即使超预算获准也未必能越过明令拒绝与大项目书面审标两关 | 模型只问投标接受限制，审批含适用团队
theorem bidBarrier (price budget : Nat) (authorization writtenReject largeProject bidApproval : Bool) :
    let reject := (price > budget ∧ authorization = false) ∨ writtenReject = true
    let gate := ¬reject ∧ (largeProject = true → bidApproval = true)
    price > budget → ((gate ↔ authorization = true ∧ writtenReject = false ∧ (largeProject = false ∨ bidApproval = true)) ∧ (¬reject ∧ ¬gate ↔ authorization = true ∧ writtenReject = false ∧ largeProject = true ∧ bidApproval = false)) := by
  dsimp only
  grind

--@ 15523 15524 | 收付两端分别满足分账含息报告与合同官先批，先付后批无法靠补利息报告修复 | 指令要求利息列报、付款日与审批日分离、账目其余准确
theorem capitalBook (approval payment : Nat) (separateAccounts interestShown : Bool) :
    approval ≠ payment → ((separateAccounts = true ∧ interestShown = true ∧ approval < payment ↔ ¬(separateAccounts = false ∨ interestShown = false ∨ payment < approval)) ∧ (payment < approval → ¬(separateAccounts = true ∧ interestShown = true ∧ approval < payment))) := by
  grind

--@ 15527 | 住户组织干部亲属可入选却不得领薪，租户董事亲属仍不可选，余者按较高最低工资一点五倍 | 固定须设协调员、排序合格，两类各自包含本人及直系家庭，以双倍金额表值
theorem coordinatorPay (stateRate federalRate doubleComp : Nat) (tenantBoard householdOfficer : Bool) :
    let rate := if stateRate < federalRate then 3*federalRate else 3*stateRate
    let pay := if householdOfficer then 0 else rate
    0 < stateRate → ((tenantBoard = false ∧ doubleComp = pay ∧ doubleComp = 0 ↔ tenantBoard = false ∧ householdOfficer = true ∧ doubleComp = 0) ∧ (doubleComp = pay ∧ 0 < doubleComp → householdOfficer = false ∧ 3*stateRate ≤ doubleComp ∧ 3*federalRate ≤ doubleComp)) := by
  dsimp only
  grind

--@ 15528 15549 15571 | 三套普通书面豁免可用性对照，另有非成文法强制源时仅现代化项目明确受较宽保留限制 | 固定无法律条文强制、公共利益与各方案其余裁量门槛满足，排特别弱市授权
theorem housingWaivers (otherBinding programAdvances advisable necessary preservesPurpose : Bool) :
    let modern := otherBinding = false ∧ programAdvances = true
    let capital := advisable = true
    let stabilize := necessary = true ∧ preservesPurpose = true
    capital ∧ stabilize ∧ ¬modern ↔ advisable = true ∧ necessary = true ∧ preservesPurpose = true ∧ (otherBinding = true ∨ programAdvances = false) := by
  dsimp only
  grind


--@ 15542 15544 15545 | 地方住房机关在二期可就项目型租助将终止路径申请，混入一期否定门槛会漏判 | 固定仅此资金用途、其余适格，二期为真一期假
theorem cipfPhase (secondRound expired expiring properAuthority : Bool) :
    let useGate := secondRound = true ∧ (expired = true ∨ expiring = true)
    let sponsor := properAuthority = true ∧ secondRound = true
    ((useGate ∧ sponsor) ↔ properAuthority = true ∧ secondRound = true ∧ (expired = true ∨ expiring = true)) ∧ (properAuthority = true ∧ secondRound = false → ¬useGate) := by
  dsimp only
  grind

--@ 15548 15570 15566 | 同为出租住宅，两项目监管认定门槛仅在符合特殊接管维修且未满足监管时分叉 | 固定比较两项拟申请，特殊路的地区、维修必要、命令另行满足
theorem receiverFindings (abandoned distressed nonprofitReceiver regulated : Bool) :
    let special := (abandoned = true ∨ distressed = true) ∧ nonprofitReceiver = true
    let stabilize := special ∨ regulated = true
    let preserve := regulated = true
    (¬(stabilize ↔ preserve) ↔ nonprofitReceiver = true ∧ (abandoned = true ∨ distressed = true) ∧ regulated = false) := by
  dsimp only
  grind

--@ 15547 15569 | 一表同费不能同时满足两套不同指南数额 | 两项目各有单一有效申请费、比较精确费额，无减免
theorem cipfFees (cipf hsf fee : Nat) :
    ((cipf ≠ hsf → ¬(fee = cipf ∧ fee = hsf)) ∧ (cipf=hsf → (fee = cipf ∨ fee = hsf ↔ fee=cipf ∧ fee=hsf))) := by
  omega

--@ 15550 15551 15552 | 集体住宅共享厨房不免独立卧室，四至六期可走拨款且须先取得适用机构批准 | 固定一至六期、非营利、合格对象及其余条件已满足，排旧项目
theorem communityGrant (phase approval filing : Nat) (ownBed kitchen shared : Bool) :
    1 ≤ phase → phase ≤ 6 → (shared = true → kitchen = true) → ((4 ≤ phase ∧ ownBed = true ∧ kitchen = true ∧ approval<filing) ∧ ¬(4 ≤ phase ∧ ownBed = true ∧ kitchen = true ∧ shared = false ∧ approval<filing) ↔ 4 ≤ phase ∧ ownBed = true ∧ shared = true ∧ approval < filing) := by
  grind

--@ 15554 15552 15555 | 免需求认定不免其余适用标准，联邦资金一般调整通道受州利益保护限制 | 仅一项可调FCF要求，无其他豁免，调节确可排障
theorem fcfExclusions (needReview otherMet precludes interests adjustment : Bool) :
    let grantPath := otherMet = true ∨ (precludes = true ∧ interests = true ∧ adjustment = true)
    (grantPath ∧ ¬(needReview = true ∧ otherMet = true) ↔ (needReview = false ∧ otherMet = true) ∨ (otherMet = false ∧ precludes = true ∧ interests = true ∧ adjustment = true)) := by
  dsimp only
  grind

--@ 15556 15550 | 以贷款代全部活动在四至六期仅有新拨款报告且逾期时不会改变按时完整性判断 | 比较完整与漏拨款字段；一至三期无拨款，贷款等其他已联合报
theorem quarterDetail (phase elapsed : Nat) (grantAward included : Bool) :
    1 ≤ phase → phase ≤ 6 → 0 < elapsed → (grantAward = true → 4 ≤ phase) → ((¬((elapsed ≤ 30 ∧ (grantAward = true → included = true)) ↔ elapsed ≤ 30) ↔ 4 ≤ phase ∧ elapsed ≤ 30 ∧ grantAward = true ∧ included = false) ∧ (elapsed>30 → ¬(elapsed≤30 ∧ (grantAward = true → included = true)))) := by
  grind

--@ 15557 15559 | 预留极低收入户数按总量四分一与按实留一半两算，仅超留且极低收入数落入夹层时分叉 | 固定四至七期，假定实留是计算基数，资格口径一致，其他户数要求满足
theorem hifDivergence (phase total reservedUnits extreme : Nat) :
    4 ≤ phase → phase ≤ 7 → extreme ≤ reservedUnits → reservedUnits ≤ total → let minimum := total ≤ 2*reservedUnits ∧ total ≤ 4*extreme
    let entire := total ≤ 2*reservedUnits ∧ reservedUnits ≤ 2*extreme
    (entire → minimum) ∧ (¬(entire ↔ minimum) ↔ total < 2*reservedUnits ∧ total ≤ 4*extreme ∧ 2*extreme < reservedUnits) := by
  dsimp only
  grind

--@ 15559 15566 | 固定八户实留四或六与极低两或三，两计数解释各坐标投影相同而联合恰少六与二 | 固定HIF四期，与HSF四期前期开发援助明示半数基数作比较，其他均满足
theorem hifProjection (reservedUnits extreme : Nat) :
    (reservedUnits=4 ∨ reservedUnits=6) → (extreme=2 ∨ extreme=3) → let actual := 8≤2*reservedUnits ∧ reservedUnits≤2*extreme
    let specified := 8≤2*reservedUnits ∧ 4≤2*extreme
    (specified ∧ ¬actual ↔ reservedUnits=6 ∧ extreme=2) ∧ (8≤2*reservedUnits ∧ reservedUnits≤2*3) ∧ (8≤2*4 ∧ 4≤2*extreme) ∧ specified := by
  dsimp only
  omega

--@ 15559 15561 15562 | 联邦资金还款调整不补足接管令的优先权让与授权及开发商既有州抵押债务清偿 | 固定接管、可获联邦款且仅该偿还障碍、无一般豁免
theorem hifReceivership (assignment currentDebt protectedState modified : Bool) :
    let relief := protectedState = true ∧ modified = true
    let gate := relief ∧ assignment = true ∧ currentDebt = true
    relief ∧ ¬gate ↔ protectedState = true ∧ modified = true ∧ (assignment = false ∨ currentDebt = false) := by
  dsimp only
  grind

--@ 15563 15565 | 合作社与社区开发组织受领明列类别仅第二期不同，五六期按121F进入 | 二者均不兼其他身份，不涉及分包或专门拨款
theorem hsfPhase (phase : Nat) :
    1≤phase → phase≤6 → let coop := phase=2 ∨ phase=3 ∨ phase=4 ∨ (phase=5 ∨ phase=6)
    let chdo := phase=3 ∨ phase=4 ∨ (phase=5 ∨ phase=6)
    (¬(coop ↔ chdo) ↔ phase=2) := by
  dsimp only
  omega

--@ 15566 15567 | 满四十年前预开发援助全项目四分一与通常受助单位四分一不同，前者数量更严 | 固定三期，预开发专款数值门槛独立读，不以通常不可行决定改写专款
theorem hsfQuarters (total assisted extremely : Nat) (infeasible : Bool) :
    extremely≤assisted → assisted≤total → total≤2*assisted → ((total≤4*extremely → (infeasible = true ∨ assisted≤4*extremely)) ∧ ((infeasible = true ∨ assisted≤4*extremely) ∧ 4*extremely<total ↔ 4*extremely<total ∧ (infeasible = true ∨ (assisted≤4*extremely ∧ assisted<total)))) := by
  grind

--@ 15572 | 复杂多源融资与保全既有住房任选其一，发起人清偿是另项要求 | 仅营利或非营利组织项目两项列明标准
theorem hsitfSponsor (multiple preservation currentPayments : Bool) :
    ((multiple = true ∨ preservation = true) ∧ currentPayments = true ∧ ¬(multiple = true ∧ preservation = true ∧ currentPayments = true) ↔ currentPayments = true ∧ multiple ≠ preservation) := by
  grind


--@ 15573 15575 15576 | 生效后非实质变更免听证尚看是否本可审议；实质变更完整件在斯普林菲尔德送规划委员会 | 固定修改手续完备，涵盖须审及可审，不肯定中间状态的实际处置
theorem springfieldChange (today start : Nat) (material deliberable specialCity : Bool) :
    start ≤ today → let automatic := material = false ∧ deliberable = false
    let board := material = true ∧ specialCity = true
    let mayor := material = true ∧ specialCity = false
    ((¬automatic ∧ ¬board ∧ ¬mayor ↔ material = false ∧ deliberable = true) ∧ (board → ¬automatic ∧ ¬mayor)) := by
  dsimp only
  grind

--@ 15576 15577 15580 | 设施延长期内提前终止的候选上界，公益与地方同意不能弥补重复设施或缺书面报告 | 只看新获延期且已入延长期，其他程序与重大不利益外给
theorem amenityExit (years passed : Nat) (reportFiled repeated benefit municipality : Bool) :
    let extension := 1≤years ∧ years≤10 ∧ reportFiled = true ∧ repeated = false
    let early := extension ∧ passed<years ∧ benefit = true ∧ municipality = true
    (early → passed<10 ∧ reportFiled = true ∧ repeated = false) ∧ (reportFiled = true ∧ repeated = false ∧ benefit = true ∧ municipality = true → (early ↔ passed<years ∧ years≤10)) := by
  dsimp only
  grind

--@ 15578 15579 | 空权区消除不良影响不能替代征收等待与担保，恰足额仍需待三十日届满 | 固定业主沉默且三十日要约、日末后计点、通知另已办齐，其他方式失败
theorem airSite (elapsed guarantee offer : Nat) (eliminates : Bool) :
    let candidate := eliminates = true ∧ 30<elapsed ∧ offer≤guarantee
    (guarantee=offer → (candidate ↔ eliminates = true ∧ 30<elapsed)) ∧ (eliminates = true ∧ ¬candidate ↔ eliminates = true ∧ (elapsed≤30 ∨ guarantee<offer)) := by
  dsimp only
  grind

--@ 15581 15582 15584 | 旧计划例外之外的121A合法住户搬迁，通知短于四个月仍须合格咨询机构及紧急双方判断 | 固定1998年7月后非联邦征收、完整月份、书面明确日期
theorem newRelocation (months : Nat) (priorApproval qualified reasonable consent : Bool) :
    let route := priorApproval = false ∧ qualified = true ∧ (4≤months ∨ (reasonable = true ∧ consent = true))
    ((route ∧ months<4) ↔ priorApproval = false ∧ qualified = true ∧ reasonable = true ∧ consent = true ∧ months<4) ∧ (priorApproval = true → ¬route) := by
  dsimp only
  grind

--@ 15584 | 初告未定日期需提前三十日续告，已定日期不加该关 | 无紧急情况、初告承诺依法续告，续告给出确定日期
theorem twoNotices (months followupDays : Nat) (specificFirst : Bool) :
    (4≤months ∧ (specificFirst = true ∨ 30≤followupDays)) ∧ ¬(4≤months ∧ 30≤followupDays) ↔ 4≤months ∧ specificFirst = true ∧ followupDays<30 := by
  grind

--@ 15585 15586 15588 | 一般豁免不能借一次合并付款减少商户两次搬迁与两个独立家庭的既有权益 | 假定同一项目三个请求人、商户应机构便利临迁再永久搬迁，两家庭原共宅后分迁，比较足额总数仅为必要
theorem movingFloor (first permanent homeOne homeTwo pool : Nat) :
    0<permanent → pool=first+homeOne+homeTwo → pool<first+permanent+homeOne+homeTwo ∧ ¬(first+permanent+homeOne+homeTwo≤pool) := by
  omega

--@ 15587 15588 | 书面机会须在指南发布前，不能用已说明理由的个案豁免申请替代 | 固定通知过兴趣、合理机会对应完整时间点，个案书面详述
theorem relocationRecord (opportunity issued : Nat) (written detailed : Bool) :
    written = true ∧ detailed = true → ((opportunity < issued ∧ (written = true ∧ detailed = true) ↔ opportunity<issued) ∧ (issued≤opportunity → ¬(opportunity<issued ∧ written = true ∧ detailed = true))) := by
  grind

--@ 15590 15597 15593 15598 | 设定指标及参与测量不替代每年评估与三年实地检查；启动削减还须最终认定、通知听证机会且未纠正 | 既有机构，前三项控制并列；其他整改程序已履行
theorem csbgProcess (visits annualReviews : Nat) (goals participation failure hearingNotice cured : Bool) :
    let monitoring := goals = true ∧ participation = true ∧ 1≤visits ∧ annualReviews=3
    let sanction := failure = true ∧ hearingNotice = true ∧ cured = false
    ((monitoring ∧ ¬sanction) ↔ goals = true ∧ participation = true ∧ visits>0 ∧ annualReviews=3 ∧ (failure = false ∨ hearingNotice = false ∨ cured = true)) ∧ (goals = true ∧ participation = true ∧ visits=0 → ¬monitoring) := by
  dsimp only
  grind



--@ 15591 15592 | 新指定或严重衰退可触发全州重分配，但另一机构也覆盖时原机构不能经营该地项目 | 仅两个重分原因，其他指定面积不变或新增重合
theorem newEntity (newDesignation dislocation ownArea shared : Bool) :
    (ownArea = true ∧ shared = true → newDesignation = true) → let statewide := newDesignation = true ∨ dislocation = true
    let operate := ownArea = true ∧ shared = false
    ((statewide ∧ ¬operate ∧ ownArea = true ↔ ownArea = true ∧ shared = true ∧ newDesignation = true) ∧ (operate ∧ ¬statewide ↔ ownArea = true ∧ shared = false ∧ newDesignation = false ∧ dislocation = false)) := by
  dsimp only
  grind

--@ 15594 15595 | 提前三十一日唯一表决时，同时满足最低席位、培训与交件期限只剩第三十日 | 假设培训常规间隔、拟同日交两件，表决先于递交按整日不同处理
theorem csbgBoard (seats trainingGap approvalLead filingLead : Nat) :
    let baseline := seats≥12 ∧ trainingGap≤2
    let gate := baseline ∧ approvalLead>filingLead ∧ filingLead≥30
    (gate → approvalLead≥31) ∧ (approvalLead=31 → (gate ↔ seats≥12 ∧ trainingGap≤2 ∧ filingLead=30)) ∧ (filingLead=30 ∧ approvalLead=31 → (¬gate ↔ seats<12 ∨ 2<trainingGap)) := by
  dsimp only
  omega

--@ 15614 15628 15520 | 年终前提交与下年开始前提交在最后一日分离；公布还要三处渠道和更新五年资本计划 | 连续财政年度、日点严格先于、单项目、仅检查更新部分和展示
theorem annualAccess (filing last : Nat) (web office site plan : Bool) :
    let visibility := web = true ∧ office = true ∧ site = true
    let later := filing<last+1 ∧ plan = true ∧ visibility
    let strict := filing<last ∧ plan = true ∧ visibility
    later ∧ ¬strict ↔ filing=last ∧ plan = true ∧ web = true ∧ office = true ∧ site = true := by
  dsimp only
  grind

--@ 15615 15616 | 招聘广告与说明最低资格须兼备，通过记录核查也不能接受影响决定的礼物 | 固定新员工资之审批与就任后操守并查，只看所列，排除例外
theorem qualifications (advert job requiredRecordClear gift : Bool) :
    let hire := advert = true ∧ job = true ∧ requiredRecordClear = true
    (hire ∧ ¬(hire ∧ gift = false) ↔ advert = true ∧ job = true ∧ requiredRecordClear = true ∧ gift = true) ∧ (advert = true ∧ job = false ∧ requiredRecordClear = true → ¬hire) := by
  dsimp only
  grind

--@ 15618 15619 15655 | 同一群体较高人口占比给出用工目标，租户明显不足触发更新，候补短缺另触发普通推广 | 固定两年复核点、两项资料同值；重大差距以外给正阈值演示，另无特定目标触发
theorem marketingBranches (municipal metro tenants shortfall waiting expected : Nat) :
    0<shortfall → let benchmark := if municipal<metro then metro else municipal
    let update := tenants+shortfall≤benchmark
    ((update ↔ tenants+shortfall≤municipal ∨ tenants+shortfall≤metro) ∧ ((waiting<expected ∨ update) ∧ ¬(waiting<expected ∧ update) ↔ waiting<expected ∧ benchmark<tenants+shortfall ∨ expected≤waiting ∧ tenants+shortfall≤benchmark)) := by
  dsimp only
  grind

--@ 15620 15621 | 采购反歧视条款遗漏性别认同而被认定过往违规，部门管理的联邦资助申请亦须考虑 | 固定采购合同、现有认定仅此项；不推拒绝
theorem fundingRights (included found stateAid federalAdmin : Bool) :
    let consideration := included = false ∧ found = true ∧ (stateAid = true ∨ federalAdmin = true)
    consideration ∧ ¬(included = false ∧ found = true ∧ stateAid = true) ↔ included = false ∧ found = true ∧ stateAid = false ∧ federalAdmin = true := by
  dsimp only
  grind

--@ 15622 15629 | 先行会议不能补写通知迟延，申请一般豁免本身也不补正 | 固定仅通知条款可豁免，其他判断与书面理由齐备，批准仅在目的相符时
theorem collectiveProcess (notice conference bargaining : Nat) (requested purpose granted : Bool) :
    (granted = true → requested = true ∧ purpose = true) → ((conference<bargaining ∧ (notice<bargaining ∨ granted = true)) ∧ ¬(conference<bargaining ∧ notice<bargaining) ↔ conference<bargaining ∧ bargaining≤notice ∧ requested = true ∧ purpose = true ∧ granted = true) := by
  grind

--@ 15652 15656 | 旧甄选豁免未明示书面续期，合格纸件必须录入并分别标时 | 固定适用旧豁免恰覆该程序且原可有效，两个项目，2019年4月10日起
theorem tenantPaper (renewed accepted entered firstStamp secondStamp : Bool) :
    let regular := accepted = true ∧ entered = true ∧ firstStamp = true ∧ secondStamp = true
    (renewed = false ∧ ¬regular ↔ renewed = false ∧ (accepted = false ∨ entered = false ∨ firstStamp = false ∨ secondStamp = false)) ∧ (renewed = false ∧ accepted = true ∧ entered = true ∧ firstStamp = true ∧ secondStamp = false → ¬regular) := by
  dsimp only
  grind

--@ 15659 | 逐月不少于一半的欠租例外，按两月合并造成误放时必有另一月严格高于一半；仍须考虑减轻 | 固定两个月无力足付、仅因余额驱逐、否则具备再犯损失风险，未达到例外只看审查义务
theorem arrearsProof (incomeOne incomeTwo paidOne paidTwo : Nat) (mitigationReviewed : Bool) :
    let exceptionGate := incomeOne≤2*paidOne ∧ incomeTwo≤2*paidTwo
    let pooled := incomeOne+incomeTwo≤2*(paidOne+paidTwo)
    ((pooled ∧ ¬exceptionGate → (2*paidOne<incomeOne ∧ incomeTwo<2*paidTwo) ∨ (incomeOne<2*paidOne ∧ 2*paidTwo<incomeTwo)) ∧ (pooled ∧ ¬exceptionGate ∧ mitigationReviewed = false → ¬(exceptionGate ∨ mitigationReviewed = true))) := by
  dsimp only
  grind


--@ 15596 15599 | 其他条款失效后，已报拨款申请和咨询合同仍可分别要求查阅 | 固定咨询合同涉及拨款、申请已提交，分别请求
theorem csbgAccess (appAsked contractAsked appOpen contractOpen separateRuleVoid : Bool) :
    let duty := (appAsked = true → appOpen = true) ∧ (contractAsked = true → contractOpen = true)
    let truncated := (separateRuleVoid = false → duty)
    (truncated ∧ ¬duty ↔ separateRuleVoid = true ∧ (appAsked = true ∧ appOpen = false ∨ contractAsked = true ∧ contractOpen = false)) := by
  dsimp only
  grind

--@ 15623 15624 15625 15626 | 受援地转让沿用四十年并加处置程序与部批，未受援转让免部批且开发期限条不含四十年 | 固定现受援与从未受援对照，非市场、无豁免、无州联邦开发融资、有限正年且其余认定齐
theorem surplusRoutes (termYears day : Nat) (disposition transferApproved : Bool) :
    let subjectGate := 40≤termYears ∧ disposition = true ∧ day≤60 ∧ transferApproved = true
    let fresh := 0<termYears ∧ day≤60
    let newRoute := disposition = true ∧ fresh
    (newRoute ∧ ¬subjectGate ↔ disposition = true ∧ 0<termYears ∧ (termYears<40 ∨ transferApproved = false) ∧ day≤60) ∧ (subjectGate → newRoute) := by
  dsimp only
  grind

--@ 15676 15678 | 已生效未必适用2018修正，适用年纳入旧余与退回会使曾超基数的请求可落入年度额度 | 只核2018修正生效后税年与总授权，额度贡献不重计，非捐赠
theorem taxVintage (year allocation ceiling unused returnedUnits : Nat) :
    let newRule := 2019≤year
    ((newRule ∧ allocation≤ceiling+unused+returnedUnits ∧ ceiling<allocation) → 0<unused ∨ 0<returnedUnits) ∧ (year=2018 → ¬newRule) ∧ (year≥2019 ∧ unused=0 ∧ returnedUnits=0 → (newRule ∧ allocation≤ceiling+unused+returnedUnits ↔ allocation≤ceiling)) := by
  dsimp only
  omega

--@ 15679 15680 15689 | 随联邦同表附费、出具资格说明，不足以弥补保全改善或所有权的缺失 | 固定普通联邦申请非债券，申请与拟初配分别看，其他条件另给
theorem preservationRequest (combined paid certificate owns preserves : Bool) :
    let submission := combined = true ∧ paid = true
    let base := submission ∧ certificate = true ∧ owns = true
    let preserve := base ∧ preserves = true
    ((submission ∧ certificate = true ∧ ¬preserve ↔ combined = true ∧ paid = true ∧ certificate = true ∧ (owns = false ∨ preserves = false)) ∧ (base ∧ ¬preserve ↔ combined = true ∧ paid = true ∧ certificate = true ∧ owns = true ∧ preserves = false)) := by
  dsimp only
  grind

--@ 15681 15682 15688 | 合伙人受分授再转普通抵免不须一并转所有权，遗漏分授认证或转让说明仍过不了文件关 | 固定适格双方、尚未抵用、所述文件均适用且分授比例已约定
theorem passThrough (certified statement equity : Bool) :
    let docs := certified = true ∧ statement = true
    (docs ∧ ¬(docs ∧ equity = true) ↔ certified = true ∧ statement = true ∧ equity = false) ∧ (equity = true ∧ certified = false → ¬docs) := by
  dsimp only
  grind

--@ 15683 15684 | 结转分配协议按时仅保项目资格可能性，未全部投入或未达入住门槛仍挡申报 | 固定普通抵免符合联邦结转，适格协议在当年签，最末日点外给
theorem carryAllocation (agreement boundary ready buildings : Nat) (occupancy : Bool) :
    boundary>0 → ready≤buildings → ((agreement<boundary ∧ ¬(ready=buildings ∧ occupancy = true)) ↔ agreement<boundary ∧ (ready<buildings ∨ occupancy = false)) := by
  grind

--@ 15685 15686 | 五年结转不因换手重启，企业最低税额进一步缩减当年可用额 | 固定结转已转出、税不低于最低额、其他上界满足，比较正数请求
theorem transferredCarry (originYear transferYear claimYear due minimumTax : Nat) :
    originYear<transferYear → transferYear<claimYear → minimumTax≤due → ((originYear+5<claimYear ∧ claimYear≤transferYear+5 ∧ minimumTax<due ↔ ¬(claimYear≤originYear+5 ∧ minimumTax<due) ∧ claimYear≤transferYear+5 ∧ minimumTax<due) ∧ (due=minimumTax → ¬(claimYear≤originYear+5 ∧ minimumTax<due))) := by
  omega

--@ 15712 15720 15724 | 被误报为小修的重大变更退回公听，连续两周刊报最后至少提前三日；完整重交六十日遇休顺延 | 固定重大、初报小修、刊告期末开门、州休连段从第六十日算，网站建议另置
theorem hearingChange (lead closed decision : Nat) (consecutive heard voted : Bool) :
    let localStep := consecutive = true ∧ 3≤lead ∧ heard = true ∧ voted = true
    let timely := decision≤60+closed
    (localStep ∧ timely ∧ 60<decision → 0<closed ∧ 3≤lead ∧ consecutive = true) ∧ (lead<3 → ¬(localStep ∧ timely)) := by
  dsimp only
  grind

--@ 15713 15714 15715 | 跨市连续分区内单宗协议履行规划，百分之十五低档与四分之一高档可择其一，也可满足本地纳入条例 | 固定在册分区多市、协议落实规划、户数按80%和110%收入上限分别算
theorem uchAffordable (units low high : Nat) (adjacent inclusion promise : Bool) :
    low≤high → high≤units → let project := adjacent = true ∧ promise = true ∧ (15*units≤100*low ∨ 25*units≤100*high ∨ inclusion = true)
    (project ∧ ¬(adjacent = true ∧ promise = true ∧ (15*units≤100*low ∨ inclusion = true)) ↔ adjacent = true ∧ promise = true ∧ inclusion = false ∧ 100*low<15*units ∧ units≤4*high) := by
  dsimp only
  grind

--@ 15716 15714 | 收入上升越线与未按时交信息各自触发下套房安排和寻求驱逐，后果不可合并计算 | 固定受限出租单位，是否超额独立可证，问条款应载义务，不是驱逐既成
theorem uchLease (income cap : Nat) (timely : Bool) :
    let nextEligible := cap<income
    let seek := timely = false
    ((nextEligible ∧ ¬seek ↔ cap<income ∧ timely = true) ∧ (seek ∧ ¬nextEligible ↔ timely = false ∧ income≤cap) ∧ ((nextEligible ↔ seek) ↔ (income≤cap ↔ timely = true))) := by
  dsimp only
  grind



--@ 15687 15690 | 州特设拟制追缴判断可单独使未领余额失效，仅看实际联邦追缴将漏判 | 比较直接套联邦标准与州明确特别规则，拟制须有部门判断
theorem recaptureChoice (allocated claimed : Nat) (federal stateFinding : Bool) :
    claimed≤allocated → let loss := (federal = true ∨ stateFinding = true) ∧ claimed<allocated
    let defaultOnly := federal = true ∧ claimed<allocated
    (loss ∧ ¬defaultOnly ↔ federal = false ∧ stateFinding = true ∧ claimed<allocated) := by
  dsimp only
  grind

--@ 15721 15723 | 及时交新增房源年报且在完工七年后仍有留档义务，要求争议解决距该检查点少于三年 | 争议解决不晚于检查、检查晚于完工七年、整年周年点，三月一日工作日
theorem uchRetention (completion resolution checkDay filed march : Nat) (unitsReported : Bool) :
    completion+7<checkDay → resolution≤checkDay → let report := filed≤march ∧ unitsReported = true
    let keep := if completion+7<resolution+3 then resolution+3 else completion+7
    (report ∧ checkDay<keep ↔ filed≤march ∧ unitsReported = true ∧ checkDay<resolution+3 ∧ completion+4<resolution) := by
  dsimp only
  grind

--@ 15710 15718 15719 | 全免增值部分且承担约定特别评估，仍必有原值部分税额、有效年限并已签约 | 只看增额正、协议按全免上限且固定税率、原值税额为正，非事后新工程
theorem uchIncrements (baseTax incrementTax years requested : Nat) (signed assessed : Bool) :
    0<baseTax → 0<incrementTax → let gate := signed = true ∧ 1≤years ∧ years≤20 ∧ requested≤incrementTax
    let special := signed = false → assessed = false
    ((gate ∧ special ∧ assessed = true ∧ incrementTax≤requested) ↔ signed = true ∧ assessed = true ∧ 1≤years ∧ years≤20 ∧ requested=incrementTax ∧ requested<baseTax+incrementTax) := by
  dsimp only
  grind

--@ 15720 15725 | 小修认定不足以豁免附加要求，申请成功还要满足无法定强制及书面申请 | 仅一项可豁免程序，目的公益及其他满足，未认定小修不能走小修路线
theorem zoneWaiver (minorFinding statutory requested approved : Bool) :
    let waive := statutory = false ∧ requested = true ∧ approved = true
    let path := minorFinding = true ∧ waive
    ((minorFinding = true ∧ ¬path) ↔ minorFinding = true ∧ (statutory = true ∨ requested = false ∨ approved = false)) := by
  dsimp only
  grind

--@ 15744 15745 15746 | 营利主体三期申请，融资恰覆盖预算不能替代全部受助房预留，二至四期身份条件亦须满足 | 固定仅营利身份、无其他路、其余均合格，预算与其他资金均为预计
theorem cbhGap (phase cost loan other reservedUnits : Nat) (allUnits : Bool) :
    let route := (phase=2 ∨ phase=3 ∨ phase=4) ∧ allUnits = true ∧ loan+other=cost
    ((route ↔ 2≤phase ∧ phase≤4 ∧ allUnits = true ∧ loan+other=cost) ∧ (phase=3 ∧ 0<reservedUnits ∧ allUnits = false ∧ loan+other=cost → ¬route)) := by
  dsimp only
  grind

--@ 15748 15562 | 联邦障碍下两基金特别还款宽免分属不同官员，交换会恰在二者仅一人许可时变动 | 限同一事实作分别申请、受护且障碍成立、无一般宽免；沿原规称谓
theorem repaymentAuthority (mrc dhcd federal stateInterest : Bool) :
    let cbh := mrc = true ∧ federal = true ∧ stateInterest = true
    let hif := dhcd = true ∧ federal = true ∧ stateInterest = true
    ¬(cbh ↔ hif) ↔ mrc ≠ dhcd ∧ federal = true ∧ stateInterest = true := by
  dsimp only
  grind

--@ 15760 15762 15763 | 商业部分成本四百万是两项上限交点，未豁免时宽松指南不能取代规章 | 假定三四期、无更高法冲突、协调失败、无有效豁免；法定事项不可一般豁免
theorem commercialCost (commercial requested guideLimit : Nat) (statutory waiverGranted : Bool) :
    (statutory = true → waiverGranted = false) → (statutory = true ∨ waiverGranted = false) → requested≤guideLimit → let cap := 4*requested≤commercial ∧ requested≤1000000
    ((commercial≤4000000 → (cap ↔ 4*requested≤commercial)) ∧ (4000000≤commercial → (cap ↔ requested≤1000000)) ∧ (¬cap → waiverGranted = false ∧ requested≤guideLimit ∧ (commercial<4*requested ∨ 1000000<requested))) := by
  dsimp only
  grind

--@ 15765 15767 | 一笔五年期五千万额度中协作偏好并不填补可复制性或余额缺口 | 固定某一批授权、地方机构项目，其余创新与资格满足，不汇总多批
theorem phidPilot (used grant : Nat) (replicable collaboration localAuthority : Bool) :
    let base := used+grant≤50000000 ∧ replicable = true ∧ localAuthority = true
    ((collaboration = true ∧ localAuthority = true ∧ ¬base) ↔ collaboration = true ∧ localAuthority = true ∧ (50000000<used+grant ∨ replicable = false)) := by
  dsimp only
  grind

--@ 15768 15770 | 满编四个区域机构，三大一中构型中中型社区数不足十个不能只靠申请豁免补正 | 固定三大机构达标，第四户数严格在250与700间，未获准豁免且无特别法
theorem fourAuthorities (units communities : Nat) (explained granted : Bool) :
    250<units → units<700 → (granted = true → explained = true) → let gate := 10≤communities ∨ granted = true
    ((explained = true ∧ ¬gate ↔ explained = true ∧ communities<10 ∧ granted = false) ∧ (communities<10 ∧ gate → explained = true)) := by
  dsimp only
  grind

--@ 15773 | 两项终止合并预告最晚项目离发信逾三年，必然非间距过长即首项提前超过两年 | 以整月周年点比较，无休假顺延，其他形式满足
theorem noticeBundle (first second : Nat) :
    first≤second → let joined := second≤first+12 ∧ 24≤first
    ((joined ∧ 36<second → 24<first) ∧ (first=24 → (joined ↔ second≤36)) ∧ (24≤second ∧ second≤36 ∧ first<24 → ¬joined)) := by
  dsimp only
  omega

--@ 15774 15775 | 公开选定须考虑公平住房记录，转入尽调后法定材料不能覆盖另列指南补充件 | 固定有效受指定、仅这两阶段义务，考虑记录非要求记录清白
theorem designeeDiligence (considered statute more provided : Bool) :
    let complete := considered = true ∧ statute = true ∧ (more = true → provided = true)
    considered = true ∧ statute = true ∧ ¬complete ↔ considered = true ∧ statute = true ∧ more = true ∧ provided = false := by
  dsimp only
  grind

--@ 15776 15777 15778 | 书面放弃或逾期未出价时，单方可求合规证明不代替特定豁免双申请 | 当事人并列申请方案，二年内第三方出售候选、特定第六条第四项豁免另作比较，其他满足
theorem saleCertificates (elapsedMonths : Nat) (written failed owner third : Bool) :
    let window := (written = true ∨ failed = true) ∧ elapsedMonths≤24
    let cert := owner = true ∨ third = true
    let exempt := owner = true ∧ third = true
    window ∧ cert ∧ ¬exempt ↔ (written = true ∨ failed = true) ∧ elapsedMonths≤24 ∧ owner ≠ third := by
  dsimp only
  grind

--@ 15779 15780 | 豁免书面意见十日或决定前取较长，假设决定早作则可能收进其后意见 | 验证文本窗口非推定必须重开，按整日收件日起、连休顺延，排同日先后不明
theorem commentWindow (comment decision closed : Nat) :
    comment≠decision → let required := comment≤10+closed ∨ comment<decision
    ((required ∧ decision<comment ↔ decision<comment ∧ comment≤10+closed) ∧ (10+closed≤decision → (required ↔ comment<decision))) := by
  dsimp only
  omega


--@ 15757 15713 15761 | 二期社区商业住宅的跨市规划优先与实质符合申请门槛独立，缺乏目标区不等于申请不可考虑 | 固定项目和申请人其余合格，仅查规划成立的几项必要条件，不推批准
theorem transitPriority (adopted adjacent delineated substantial : Bool) :
    let priority := adopted = true ∧ adjacent = true ∧ delineated = true
    ((substantial = true ∧ ¬priority ↔ substantial = true ∧ (adopted = false ∨ adjacent = false ∨ delineated = false)) ∧ (priority ∧ substantial = false → ¬(priority ∧ substantial = true))) := by
  dsimp only
  grind


--@ 15783 15784 15787 | 争议已给过渡住房援助种类，七日内可申请并须保持联系，按时不等于可撤销 | 固定已转介且在上诉中、书面送达机构，实体违法指违反法律或本规
theorem benefitAppeal (elapsed : Nat) (legalError contactUpdated : Bool) :
    0<elapsed → let ready := elapsed≤7 ∧ contactUpdated = true
    ((ready ∧ ¬(ready ∧ legalError = true)) ↔ elapsed≤7 ∧ contactUpdated = true ∧ legalError = false) ∧ (elapsed>7 ∧ legalError = true → ¬ready) := by
  dsimp only
  grind

--@ 15786 15787 | 租助合同由业主或代理搭配机构；受助人非合同当事人，援助听证如邮寄最迟第九日寄出 | 固定本人的额度异议、申请日零、邮寄推定加三日且开庭前三日通知、无例外
theorem sthtScheduling (mailed hearing : Nat) (owner ownerAgent agency : Bool) :
    let signed := (owner = true ∨ ownerAgent = true) ∧ agency = true
    let possible := mailed+3+3≤hearing ∧ hearing≤15
    ((signed ∧ possible → mailed≤9 ∧ agency = true) ∧ (mailed=9 ∧ signed → (possible ↔ hearing=15))) := by
  dsimp only
  grind

--@ 15788 15810 | 未获益申请人直接请求残障合理调整时，EA明列、过渡方案限参与人或管理机构 | 同一人不具有机构身份，固定合法且必要、有正当书面请求、非推定准予
theorem accommodationApplicants (applicant participant recipient : Bool) :
    let ea := applicant = true ∨ recipient = true
    let stht := participant = true
    ((ea ∧ ¬stht ↔ participant = false ∧ (applicant = true ∨ recipient = true)) ∧ (applicant = true ∧ recipient = false → ((ea ↔ stht) ↔ participant = true))) := by
  dsimp only
  grind

--@ 15800 15802 15803 | 孕妇无被抚养子女与有未满二十一岁被抚养人择一，两路同受核实和拨款约束 | 固定有一个受抚养子女或无受抚养子女的孕妇，其他要件满足
theorem eaThreshold (age : Nat) (child pregnant verified appropriated : Bool) :
    let scope := (child = true ∧ age<21) ∨ (child = false ∧ pregnant = true)
    let route := scope ∧ verified = true ∧ appropriated = true
    (route ∧ 21≤age ↔ child = false ∧ pregnant = true ∧ verified = true ∧ appropriated = true ∧ age≥21) ∧ (route ∧ child = true → age≤20) := by
  dsimp only
  grind

--@ 15804 15806 | 丧失住所风险或紧急庇护获批均足以转介，额外信息服务还须书面加口头 | 固定EA适格、两类信息与转介服务均合宜，信息非转介前提
theorem eaReferral (risk approved written oral : Bool) :
    let refer := risk = true ∨ approved = true
    let information := written = true ∧ oral = true
    ((refer ∧ ¬(risk = true ∧ approved = true) ↔ risk ≠ approved) ∧ (refer ∧ ¬information ↔ (risk = true ∨ approved = true) ∧ (written = false ∨ oral = false))) := by
  dsimp only
  grind

--@ 15807 15809 | 普通表格七日可及、紧急少于七日；声明满额时不得依表推出超额安置 | 固定申请与核验通知同日，声明有效且满额另给；只比较未被特规取代的七日基准
theorem shelterTiming (verification service : Nat) (serious active capacity : Bool) :
    let cap := active = true ∧ capacity = true
    let ordinary := verification≤2 ∧ service≤7 ∧ ¬cap
    let specific := ordinary ∧ (serious = true → service<7)
    (ordinary ∧ ¬specific ↔ verification≤2 ∧ service=7 ∧ serious = true ∧ (active = false ∨ capacity = false)) ∧ (cap → ¬specific) := by
  dsimp only
  grind

--@ 15809 | 容量声明初期加一次续期最多二百四十日，初贴指引评论三十日窗口可越初期边界 | 固定连续首延、声明发日零，评论截止只算初贴后日历点，不推优先序
theorem eaRenewal (extension posted comment : Nat) :
    extension≤120 → posted≤120 → ((comment≤120+extension → comment≤240) ∧ (posted<comment ∧ comment≤posted+30 ∧ 120<comment → 90<posted) ∧ (extension=120 ∧ posted=120 → (posted<comment ∧ comment≤posted+30 ∧ comment≤120+extension ↔ 121≤comment ∧ comment≤150))) := by
  omega

--@ 15808 | 终止申诉二十一日收件门槛与十日待决救助门槛恰在第十一至二十一日分开 | 固定正常终止、送出通知日零、无迁移、未提前撤销、无外部延展；期限仅是必要程序条件
theorem appealAndAid (received : Nat) :
    0<received → let filing := received≤21
    let continuing := filing ∧ received≤10
    ((filing ∧ ¬continuing ↔ 11≤received ∧ received≤21) ∧ (continuing → filing) ∧ (21<received → ¬filing)) := by
  dsimp only
  omega

--@ 15808 15810 | 将一般依法必要的残障调整权限扩及绝对收件期限，与不豁免读法仅在迟收且具权限条件并实际书面准予时出现程序差异 | 假设性两种解释比较，未证实实际有权豁免，不推出留在原处
theorem eaNoWaiver (received : Nat) (writtenRequest legallyRequired writtenGrant shelterConsent : Bool) :
    let accommodated := writtenRequest = true ∧ legallyRequired = true ∧ writtenGrant = true
    let deadline := received≤21
    let modified := deadline ∨ accommodated
    ((modified ∧ ¬deadline ↔ 21<received ∧ writtenRequest = true ∧ legallyRequired = true ∧ writtenGrant = true) ∧ (received≤10 ∧ shelterConsent = false → modified ∧ ¬(modified ∧ shelterConsent = true))) := by
  dsimp only
  grind

--@ 15808 | 第三次不遵守导致终止，先前未及时申诉的通知仍可争但负优势证据责任，已上诉维持者排除 | 固定本次有效上诉、早先通知适格、无其他程序障碍
theorem noticeReview (days : Nat) (previouslyUpheld priorRequest : Bool) :
    let reviewable := previouslyUpheld = false
    let burden := reviewable ∧ ¬(priorRequest = true ∧ days≤21)
    ((burden ↔ previouslyUpheld = false ∧ (priorRequest = false ∨ 21<days)) ∧ (reviewable ∧ ¬burden ↔ previouslyUpheld = false ∧ priorRequest = true ∧ days≤21)) := by
  dsimp only
  grind

--@ 15790 15792 15793 15795 | 跨市连片且有需求证据和区划批准后，有条件认证可过授予项目门槛，最终认证另挡实际主张 | 固定协议有效、未中止撤销、仅检查申请至权利主张阶段门槛，不推配给
theorem hdEligibility (adjacent evidence zone conditionalCert finalCert : Bool) :
    let award := adjacent = true ∧ evidence = true ∧ zone = true ∧ conditionalCert = true
    let claim := award ∧ finalCert = true
    award ∧ ¬claim ↔ adjacent = true ∧ evidence = true ∧ zone = true ∧ conditionalCert = true ∧ finalCert = false := by
  dsimp only
  grind

--@ 15789 15794 15796 15718 | 既批地方增值协议纳入规划免修订，HD与UCH两地方工具百分比在百分之一至九时区分下限 | 固定整数、仅作同一数值可用性比较；免修订指纯纳入，州抵免另计
theorem hdPercentage (percentage : Nat) (pureIncorporation : Bool) :
    let hd := 10≤percentage ∧ percentage≤100
    let uch := 1≤percentage ∧ percentage≤100
    let amend := pureIncorporation = false
    ((uch ∧ ¬hd ∧ ¬amend ↔ 1≤percentage ∧ percentage≤9 ∧ pureIncorporation = true) ∧ (hd → uch)) := by
  dsimp only
  grind

--@ 15797 15798 15799 | 八月报告检查不能取代保留变更申请，其他非法定事项的书面豁免不及法定保留项 | 固定报告载足增值免税资料，争议后未满三年；保留项法定与否为显式输入
theorem zoneArchives (filed august yearsAfterResolution : Nat) (kept statutory writtenWaiver : Bool) :
    let retention := kept = true ∨ (statutory = false ∧ writtenWaiver = true)
    (filed≤august ∧ yearsAfterResolution<3 ∧ ¬retention ↔ filed≤august ∧ yearsAfterResolution<3 ∧ kept = false ∧ (statutory = true ∨ writtenWaiver = false)) := by
  dsimp only
  grind


--@ 15860 15862 15867 | 迷你屋全年协议须每十二月不少于十月；无期限限制不等于永久且与可负担限制并存要从属 | 固定社区持有、无临时离开例外、无三十年豁免、约定已登记并执行
theorem tinyHouse (months elapsed : Nat) (affordable subordinate : Bool) :
    let active := months≥10 ∧ months≤12 ∧ elapsed<30
    let valid := active ∧ (affordable = true → subordinate = true)
    (active ∧ ¬valid ↔ 10≤months ∧ months≤12 ∧ elapsed<30 ∧ affordable = true ∧ subordinate = false) ∧ (30≤elapsed → ¬valid) := by
  dsimp only
  grind

--@ 15863 15870 | 两年撤销事由自生效或本地接受较晚者，已撤后留信托最多至创立五年或期满较早者 | 固定始终未采所需区划、已实际撤销、信托初设同本地接受、无续期或宽免；整月
theorem seasonalRevocation (effective acceptance termLength now trustees : Nat) :
    let ground := effective+24<now ∧ acceptance+24<now
    let stay := now<acceptance+termLength ∧ now<acceptance+60 ∧ 5≤trustees
    ((ground ∧ stay) → effective<acceptance+36 ∧ 24<termLength ∧ 5≤trustees) ∧ (60≤termLength → (stay ↔ now<acceptance+60 ∧ 5≤trustees)) := by
  dsimp only
  omega

--@ 15864 15865 | 公共雇员优先及艺术家住房双用途，卧室数与设计记录各有一项，公平住房投诉十日通知分别起算 | 固定同日分别报、两类项目各有投诉、其他资料已齐
theorem seasonalRights (employeeTrigger artistTrigger filing : Nat) (bedrooms design : Bool) :
    employeeTrigger≤filing → artistTrigger≤filing → let employee := bedrooms = true ∧ filing≤employeeTrigger+10
    let artist := design = true ∧ filing≤artistTrigger+10
    (employee ∧ ¬artist ∧ design = true ↔ bedrooms = true ∧ design = true ∧ filing≤employeeTrigger+10 ∧ artistTrigger+10<filing ∧ artistTrigger<employeeTrigger) := by
  dsimp only
  grind

--@ 15866 15869 | 每年两次的第三次评估不因提交详细豁免申请即获准，给水排污因素仍要检查 | 仅假设可免频率，按自然年次数，无其他豁免
theorem assessmentLimit (prior : Nat) (waterSewer facts approved : Bool) :
    (approved = true → facts = true) → let route := (prior<2 ∨ approved = true) ∧ waterSewer = true
    ((route ∧ 2≤prior ↔ 2≤prior ∧ approved = true ∧ facts = true ∧ waterSewer = true) ∧ (2≤prior ∧ facts = true ∧ approved = false → ¬route)) := by
  dsimp only
  grind

--@ 15868 | 自撤季节性身份后不得再以新上限保留超过普通上限的优惠 | 固定已采纳且其他程序满足、普通上限外给、当前利益处于适用期间
theorem seasonalTax (exempt average ordinary : Nat) (withdrawn : Bool) :
    let cap := 2*exempt≤average
    let fits := (withdrawn = false ∧ cap) ∨ (withdrawn = true ∧ exempt≤ordinary)
    cap ∧ ¬fits ↔ 2*exempt≤average ∧ withdrawn = true ∧ ordinary<exempt := by
  dsimp only
  grind

--@ 15871 15872 15874 | 每英亩有效密度与最低安全条件共同决定数值禁限，指定卧室数是另一独立排除项 | 固定一英亩依法为住房转让，用单一容量刻画最低安全与地方限制的组合可建套数
theorem surplusDensity (density safe localCount : Nat) (bedroomConstraint : Bool) :
    let blocked := density≤safe ∧ localCount<density
    let bad := blocked ∨ bedroomConstraint = true
    ((bad ∧ bedroomConstraint = false ↔ density≤safe ∧ localCount<density ∧ bedroomConstraint = false) ∧ (density≤localCount → (bad ↔ bedroomConstraint = true))) := by
  dsimp only
  grind

--@ 17848 17850 17851 | 非大批但可按身份常规检索的一份个人数据即触发指定责任人，犯罪记录除外 | 财政机关库、无其他排除、大批与否由外部评价
theorem personalIndex (substantial anyPersonal retrievable criminal designated : Bool) :
    (substantial = true → anyPersonal = true) → let systemGate := criminal = false ∧ (substantial = true ∨ retrievable = true ∧ anyPersonal = true)
    (substantial = false ∧ systemGate ∧ designated = false ↔ substantial = false ∧ anyPersonal = true ∧ retrievable = true ∧ criminal = false ∧ designated = false) := by
  dsimp only
  grind

--@ 17852 17853 17874 | 外包不免机关受理投诉，财政长或代表监督也不由承包商代替 | 固定外包、合同义务另足、指定负责人接收投诉
theorem retainedMonitoring (agencyReceived contractorReceived treasurer delegate : Bool) :
    let actual := agencyReceived = true ∧ (treasurer = true ∨ delegate = true)
    (contractorReceived = true ∧ ¬actual ↔ contractorReceived = true ∧ (agencyReceived = false ∨ treasurer = false ∧ delegate = false)) ∧ (actual ∧ treasurer = false → delegate = true) := by
  dsimp only
  grind

--@ 17854 17855 17856 | 最低副本数量仍要采取防灾措施并告知参与设计员工规则和民事救济 | 固定有副本、实际下限外给、员工参与设计且其他防护已满足
theorem duplicateData (copies minimumCount : Nat) (disaster rules remedies : Bool) :
    minimumCount≤copies → let ok := copies≤minimumCount ∧ disaster = true ∧ rules = true ∧ remedies = true
    ((¬ok ↔ minimumCount<copies ∨ disaster = false ∨ rules = false ∨ remedies = false) ∧ (copies=minimumCount ∧ rules = true ∧ remedies = false → ¬ok)) := by
  dsimp only
  grind

--@ 17857 17858 | 部分转为电子存储触发性质变更报备和逐次披露对象用途完整轨迹 | 假设已有系统仅此次自动化构成变更、手工部分最大可行性另判，实际有披露
theorem partialElectronic (electronic total : Nat) (reportFiled identity intentions : Bool) :
    electronic≤total → let ok := 0<electronic → reportFiled = true ∧ identity = true ∧ intentions = true
    0<electronic → electronic<total → (¬ok ↔ reportFiled = false ∨ identity = false ∨ intentions = false) := by
  dsimp only
  grind

--@ 17859 17860 | 常规披露有法源授权可绕同意路径，否则经核身电话同意并记录可补足书面欠缺 | 固定机关批准、无紧急、无其他限制，仅测本规授权和记录合规
theorem telephoneConsent (authority writing telephone verified noted : Bool) :
    let passGate := authority = true ∨ (verified = true ∧ (writing = true ∨ telephone = true ∧ noted = true))
    (passGate ∧ ¬(authority = true ∨ verified = true ∧ writing = true) ↔ authority = false ∧ writing = false ∧ telephone = true ∧ verified = true ∧ noted = true) := by
  dsimp only
  grind

--@ 17861 17862 17863 | 只按隐私侵害拒绝将错放被人事信息独立排除的求职评价材料 | 固定请求、无授权无同意，隐私侵害结果外给，比较规章文字排除
theorem resumeRecord (requested personnel invasion statutoryExempt : Bool) :
    let release := requested = true ∧ personnel = false ∧ invasion = false ∧ statutoryExempt = false
    let naive := requested = true ∧ invasion = false ∧ statutoryExempt = false
    naive ∧ ¬release ↔ requested = true ∧ personnel = true ∧ invasion = false ∧ statutoryExempt = false := by
  dsimp only
  grind

--@ 17865 17866 17867 | 未知持有者的定位回复与普通准入均为二十日，书面拒绝仅十日 | 固定索引数据、定位已书面请求且合理努力、准入除法禁外应予，拒绝附理由与救济
theorem accessTrack (elapsed : Nat) (barred : Bool) :
    let locate := elapsed≤20
    let action := (barred = true ∧ elapsed≤10) ∨ (barred = false ∧ elapsed≤20)
    (locate ∧ ¬action ↔ barred = true ∧ 10<elapsed ∧ elapsed≤20) := by
  dsimp only
  grind

--@ 17868 17869 17870 | 准确性异议两分支分别更正或附异议，书面通知与上诉各三十日不会自动合成单一六十日 | 假定同日收到已调查通知、数据主体仍反对并书面上诉
theorem accuracyAppeal (notified filed : Nat) (merit correction response : Bool) :
    notified≤filed → let cure := (merit = true ∧ correction = true) ∨ (merit = false ∧ response = true)
    let steps := notified≤30 ∧ filed≤notified+30
    ((cure ∧ steps → filed≤60) ∧ (filed=60 ∧ cure → (steps ↔ notified=30)) ∧ (cure ∧ filed≤60 ∧ 30<notified → ¬steps)) := by
  dsimp only
  grind

--@ 17871 17872 17873 | 逾期可视拒绝不当然生损害赔偿，机关违法造成个人损害与总检察长制止两条可并行 | 假设违法输入指相应66A违反、无相反协议时本阶段可进一步上诉；2.26错引按2.27与214章校读
theorem treasuryRemedy (elapsed deadline : Nat) (agreement violation injury : Bool) :
    let deemed := deadline<elapsed ∧ agreement = false
    let damages := violation = true ∧ injury = true
    let injunction := violation = true
    ((deemed ∧ ¬damages ↔ deadline<elapsed ∧ agreement = false ∧ (violation = false ∨ injury = false)) ∧ (injunction ∧ ¬damages ↔ violation = true ∧ injury = false)) := by
  dsimp only
  grind


--@ 17876 17877 17879 | 监督委员会三席无报酬不排必要报销，利息支出另需计划管理人同意及全体利益 | 固定委员会已认为妥当，无独立收费
theorem lockbox (members pay expenses : Nat) (benefit manager : Bool) :
    let panel := members=3 ∧ pay=0
    let spend := panel ∧ benefit = true ∧ manager = true
    ((panel ∧ expenses>0 ∧ ¬spend ↔ members=3 ∧ pay=0 ∧ 0<expenses ∧ (benefit = false ∨ manager = false)) ∧ (spend → pay=0)) := by
  dsimp only
  grind

--@ 17878 17881 17882 | 拒保或取消寿险后在新选择前留存资金，换同计划选项仍受合约限制 | 固定最初投资前须征标；合同明确允许才考察此转选，未推定强制释放
theorem lifeFunds (bid initial : Nat) (refused cancelled reelected contractAllows : Bool) :
    let retained := (refused = true ∨ cancelled = true) ∧ reelected = false
    let switch := bid<initial ∧ reelected = true ∧ contractAllows = true
    ((retained → ¬switch) ∧ ((refused = true ∨ cancelled = true) ∧ bid<initial ∧ ¬retained ∧ ¬switch ↔ (refused = true ∨ cancelled = true) ∧ bid<initial ∧ reelected = true ∧ contractAllows = false)) := by
  dsimp only
  grind

--@ 17884 17887 | 先前支付保管费是活动，不使日后依法交付的混合内容免分包或可替换 | 假设另已达到交付条件，原样、分类及合规包材并查
theorem safeContents (payment approved splitPackages converted : Bool) :
    let pack := approved = true ∧ splitPackages = true ∧ converted = false
    (payment = true ∧ ¬pack ↔ payment = true ∧ (approved = false ∨ splitPackages = false ∨ converted = true)) ∧ (payment = true ∧ converted = true → ¬pack) := by
  dsimp only
  grind

--@ 17889 17891 | 延期收件较晚推迟六年界点，虚假或不充分报告免该界；先前一般指示不再支配 | 固定已报且获延期、排保留审计指南变动，日历周年点，失效指示假设更短
theorem auditPeriod (due received audit oldLimit : Nat) (defective : Bool) :
    due<received → oldLimit≤due+6 → let scope := audit≤received+6 ∨ defective = true
    ((scope ∧ due+6<audit ∧ defective = false ↔ due+6<audit ∧ audit≤received+6 ∧ defective = false ∧ oldLimit<audit) ∧ (received+6<audit → (scope ↔ defective = true))) := by
  dsimp only
  grind

--@ 17890 | 2001赦免申请十一月三日邮戳含当日，五月六日前含当日发送审计函便受阻，不能改算收信日 | 固定当年五月六日为零日、无诉讼、函件构成合格审计通知、其他满足，非现有窗口
theorem amnestyScreen (postmark sent received : Nat) :
    sent≤received → (postmark≤181 ∧ 0<received ∧ ¬(postmark≤181 ∧ 0<sent) ↔ postmark≤181 ∧ sent=0 ∧ received>0) := by
  omega

--@ 17898 17901 | 共有人去世由其遗产代表与生存者签，五百以上公证与一万以上加批不是同一关 | 两共有人一亡、金额整美元、其他审查完备
theorem checkBrackets (amount : Nat) (estate survivor notarized deputy : Bool) :
    let process := estate = true ∧ survivor = true ∧ (500<amount → notarized = true) ∧ (10000<amount → deputy = true)
    (process ∧ deputy = false ∧ amount>500 ↔ estate = true ∧ survivor = true ∧ notarized = true ∧ deputy = false ∧ 500<amount ∧ amount≤10000) ∧ (estate = true ∧ survivor = true ∧ amount=500 → process) := by
  dsimp only
  grind

--@ 17903 | 六月底移转须已存一年且事前通知至少六十日，适龄仍可缺通知 | 固定无申领、名义周年点，不推迟发通知自行免移转
theorem turnoverDates (years days : Nat) :
    let ready := 1≤years ∧ 60≤days
    ((1≤years ∧ ¬ready ↔ 0<years ∧ days<60) ∧ (ready ∧ years≤1 → years=1)) := by
  dsimp only
  omega

--@ 17904 17905 17906 | 发起人委托管理不等于以参与雇主身份书面加入，CORE规则也不及其他计划 | 固定问发起人雇员、日期已过，其他计划仅论本规适用
theorem coreParticipation (corePlan delegated adoption accepted : Bool) :
    let employment := corePlan = true ∧ adoption = true ∧ accepted = true
    ((corePlan = true ∧ delegated = true ∧ ¬employment ↔ corePlan = true ∧ delegated = true ∧ (adoption = false ∨ accepted = false)) ∧ (corePlan = false → ¬employment)) := by
  dsimp only
  grind

--@ 17911 17913 17914 17915 | 仅国民警卫队全时非训练可属服役但不满足现役，特定身份退役裁量不能替代现役与住所证明 | 固定已退役、非荣誉仅因列明事由、六个月州籍另证、补件请求与履行另给，不推应发
theorem bonusEligibility (months : Nat) (guardOnly qualifyingDischarge furtherRequested furnished : Bool) :
    let service := guardOnly = false
    let relief := service ∧ qualifyingDischarge = true ∧ 6≤months ∧ (furtherRequested = true → furnished = true)
    ((guardOnly = true → ¬relief) ∧ (guardOnly = false ∧ qualifyingDischarge = true ∧ 6≤months ∧ ¬relief ↔ guardOnly = false ∧ qualifyingDischarge = true ∧ 6≤months ∧ furtherRequested = true ∧ furnished = false)) := by
  dsimp only
  grind

--@ 17916 17917 17918 | 六十日内电邮上诉可行，通知听证仍须邮寄，超过三年上诉档案仍永久保存 | 固定驳回、完整书面电邮上诉，正常已排听证；仅比较固定档期不指处置
theorem bonusProcess (elapsed years : Nat) (postal preserved appealKept : Bool) :
    let application := years<3 → preserved = true
    let complete := elapsed≤60 ∧ postal = true ∧ application ∧ appealKept = true
    (3<years → (complete ↔ elapsed≤60 ∧ postal = true ∧ appealKept = true)) ∧ (complete → postal = true ∧ appealKept = true) := by
  dsimp only
  grind


--@ 17894 17895 17896 17886 | 无遗嘱的法院任命管理人可有两种领款身份，原主核验例外不能从无主财产直接移给未付票据 | 固定管理人、非显然无效票据、无主财产仅合报例外，申请人本人另已核实
theorem estateChecks (intestate appointed obviousError aggregate ownerVerified : Bool) :
    let interest := intestate = true ∧ appointed = true
    let upcf := interest ∧ obviousError = false ∧ ownerVerified = true
    let abandoned := interest ∧ (aggregate = true ∨ ownerVerified = true)
    (abandoned ∧ ¬upcf ∧ obviousError = false ↔ intestate = true ∧ appointed = true ∧ obviousError = false ∧ aggregate = true ∧ ownerVerified = false) := by
  dsimp only
  grind

--@ 15978 15979 15981 15982 | 两笔租用即使各不超上限也应合计审附带例外，征询潜在投标人不免竞争 | 固定普通授权租用、无其他例外，限额外给
theorem purchasingSplit (first second limit : Nat) (consulted : Bool) :
    let splitOK := first≤limit ∧ second≤limit
    let compete := limit<first+second
    ((splitOK ∧ compete ∧ consulted = true) → 0<first ∧ 0<second ∧ first+second≤2*limit) ∧ (first+second=limit → splitOK ∧ ¬compete) := by
  dsimp only
  grind

--@ 15983 15984 15978 | 征求文件沉默时不能靠接受交付扩范围或改价；授权资金是另关 | 固定正常签约无紧急、标的已交付
theorem bidScope (accepted extended priceChanged authorized : Bool) :
    let withinScope := extended = false ∧ priceChanged = false
    let funded := accepted = true ∧ authorized = true
    funded ∧ ¬(funded ∧ withinScope) ↔ accepted = true ∧ authorized = true ∧ (extended = true ∨ priceChanged = true) := by
  dsimp only
  grind

--@ 15991 | 单一灾变满足四项地方条件任意二项即可触发评估，州长宣布必须再请求才独立触发 | 固定无快速评估推荐及多事件，数字为已达标条目数
theorem assessmentTriggers (signals : Nat) (governor requested : Bool) :
    signals≤4 → let required := governor = true ∧ requested = true ∨ 2≤signals
    (required ∧ ¬(governor = true ∧ requested = true) ↔ 2≤signals ∧ (governor = false ∨ requested = false)) ∧ (governor = true ∧ requested = false → (required ↔ 2≤signals)) := by
  dsimp only
  grind

--@ 15990 15992 15993 | 本州经营企业有责任且未重赔，另定评估期限替换三十日时可改变参与结论 | 固定其他资格用途满足，合法另定更长期限
theorem reliefCost (participated deadline : Nat) (inState responsible duplicate : Bool) :
    30<deadline → let costs := inState = true ∧ responsible = true ∧ duplicate = false
    ((costs ∧ participated≤deadline) ∧ ¬(costs ∧ participated≤30) ↔ inState = true ∧ responsible = true ∧ duplicate = false ∧ 30<participated ∧ participated≤deadline) := by
  dsimp only
  grind

--@ 15994 15995 | 两获款人各自不越年度初额四分之一，合计可能越同一事件上限；特别必要性可消此差 | 固定同灾变仅两人，未计其他支出，分配方法另给
theorem disasterJoint (fund first second : Nat) (exceptionalNeed : Bool) :
    let single := 4*first≤fund ∧ 4*second≤fund
    let event := 4*(first+second)≤fund ∨ exceptionalNeed = true
    ((single ∧ ¬event → 0<first ∧ 0<second ∧ exceptionalNeed = false) ∧ (fund=100 ∧ first=20 ∧ second=10 → single ∧ (event ↔ exceptionalNeed = true))) := by
  dsimp only
  grind

--@ 15988 15995 15996 | 受助方不必全部遭拒，金额争议亦可申请；基金管理须咨询MEMA而复核可咨询其他专家 | 固定部分批准已通知及普通拨款程序，咨询项外其余满足
theorem reliefReview (dispute initialMema reviewMema expert : Bool) :
    let review := dispute = true ∧ initialMema = true ∧ (reviewMema = true ∨ expert = true)
    review ∧ reviewMema = false ↔ dispute = true ∧ initialMema = true ∧ reviewMema = false ∧ expert = true := by
  dsimp only
  grind

--@ 15998 15999 16000 | 负责人可兼两库，非公开非情报个人数据跨机构按同意路径仍需本人有查阅权 | 固定所属机关、无外部授权或禁令，指定同一员工为负责人
theorem crossAgencyConsent (publicRecord intelligence consent accessRight designated : Bool) :
    let applies := publicRecord = false ∧ intelligence = false
    let gate := applies ∧ consent = true ∧ accessRight = true ∧ designated = true
    applies ∧ consent = true ∧ designated = true ∧ ¬gate ↔ publicRecord = false ∧ intelligence = false ∧ consent = true ∧ accessRight = false ∧ designated = true := by
  dsimp only
  grind

--@ 16002 16003 | 其他独立条款无效不阻止已威胁但未起诉的职务争议个人数据在书面请求且有关联时提供 | 固定本人数据、总检察办公室请求、无更高限制
theorem attorneyRequest (filed threatened relevant written unrelatedInvalid : Bool) :
    let allowed := (filed = true ∨ threatened = true) ∧ relevant = true ∧ written = true
    (filed = false ∧ unrelatedInvalid = true ∧ allowed ↔ filed = false ∧ threatened = true ∧ relevant = true ∧ written = true ∧ unrelatedInvalid = true) := by
  dsimp only
  grind

--@ 16005 16006 16012 | 当年总额部分转配后A与F及受转方分别公布未配额，不能把转配额再当州剩余 | 固定仅一个受转方，州已分配不含转配，受转方部分已分配，另应公布期限
theorem assignedCeiling (annual directly assigned onward : Nat) (expiry : Bool) :
    directly+assigned≤annual → onward≤assigned → let reported := (annual-(directly+assigned)) + (assigned-onward)
    ((reported = annual-(directly+onward)) ∧ (reported = annual-directly ↔ onward=0) ∧ (expiry = false → ¬(reported=annual-(directly+onward) ∧ expiry = true))) := by
  dsimp only
  grind

--@ 16007 16008 | 固废债同时需事前书面申请与专项准备度考察，未完成公听不足以表明已具该项证据 | 限列明评估资料，非批准判据
theorem solidWasteRequest (request planned : Nat) (written preliminary hearing : Bool) :
    let general := request<planned ∧ written = true
    let ready := preliminary = true ∧ hearing = true
    general ∧ ¬(general ∧ ready) ↔ request<planned ∧ written = true ∧ (preliminary = false ∨ hearing = false) := by
  dsimp only
  grind

--@ 16010 16011 | 十一月一日起可分结转，常规额度最长到三十日，两个日期条件同满足跨度三十天 | 以十月三十一日为零、联邦合格闲置额度、普通额度无另批、比较不同金额
theorem allocationDates (day : Nat) :
    let roll := 1≤day
    let latest := day≤30
    ((roll ∧ latest ↔ 0<day ∧ day<31) ∧ (30<day → roll ∧ ¬latest)) := by
  dsimp only
  omega

--@ 16015 | 私用办公室表首四档若双端含，十、二十、三十岁落双档 | 固定整年，无联邦奖助，未决定边界应适费率
theorem ageBands (age : Nat) :
    let first := 1≤age ∧ age≤10
    let second := 10≤age ∧ age≤20
    let third := 20≤age ∧ age≤30
    let fourth := 30≤age ∧ age≤50
    ((first ∧ second) ∨ (second ∧ third) ∨ (third ∧ fourth)) ↔ age=10 ∨ age=20 ∨ age=30 := by
  dsimp only
  omega

--@ 16018 | 退票手续费正文覆盖其他原因，按标题限余额不足将漏收一笔十五元 | 固定一张应付州票据，其他原因与余额不足分开
theorem handlingCharge (fee : Nat) (insufficient other : Bool) :
    ¬(insufficient = true ∧ other = true) → (((insufficient = true ∨ other = true) ∧ fee=15) ∧ ¬(insufficient = true ∧ fee=15) ↔ other = true ∧ fee=15) := by
  grind


--@ 15980 15986 15987 | 另指定州合同采购部门并遇单条无效，仅能省该项，外部附加要求和其他有效条款继续 | 固定指定有效、单项瑕疵与采购主体无关、有外部要求
theorem statewideDuties (designated externalMet otherMet invalid performed : Bool) :
    let correct := designated = true ∧ externalMet = true ∧ otherMet = true ∧ (invalid = true ∨ performed = true)
    let unchanged := designated = true ∧ externalMet = true ∧ otherMet = true ∧ performed = true
    correct ∧ ¬unchanged ↔ designated = true ∧ externalMet = true ∧ otherMet = true ∧ invalid = true ∧ performed = false := by
  dsimp only
  grind

--@ 16019 16020 16021 16022 | 行政部门可支用信托不必限名为声明，合格协议草案载任命与会计且陈明拟任人亦可 | 独立公共机构排除，仅审材料片段，协议与声明作两种可选标题
theorem trustForm (independent declaration agreement appointment accounting : Bool) :
    let filing := independent = false ∧ (declaration = true ∨ agreement = true) ∧ appointment = true ∧ accounting = true
    filing ∧ ¬(independent = false ∧ declaration = true ∧ appointment = true ∧ accounting = true) ↔ independent = false ∧ declaration = false ∧ agreement = true ∧ appointment = true ∧ accounting = true := by
  dsimp only
  grind

--@ 16027 16028 | 双项经济困难优先不能仅凭失业率，非成文门槛虽可免但不排拒绝 | 固定过去十二月均率判定外给、此两项不获免，另有一个非法定标准
theorem projectPriority (unemployment income criterion waiver rejection : Bool) :
    let ranking := unemployment = true ∧ income = true ∧ (criterion = true ∨ waiver = true)
    (ranking ∧ rejection = true ∧ criterion = false ↔ unemployment = true ∧ income = true ∧ criterion = false ∧ waiver = true ∧ rejection = true) ∧ (unemployment = true ∧ income = false → ¬ranking) := by
  dsimp only
  grind

--@ 16029 16030 | 初件随支票提交后，三十日内会议时拒绝才涉及该时点返费 | 以初件到达日为零，只看此路径，不排其他退款
theorem earlyReturn (meeting : Nat) (paid rejected refunded : Bool) :
    let timely := meeting≤30
    let refundDue := paid = true ∧ rejected = true
    timely ∧ ¬(refundDue → refunded = true) ↔ meeting≤30 ∧ paid = true ∧ rejected = true ∧ refunded = false := by
  dsimp only
  grind

--@ 16031 16032 16033 16035 | 预批准条件修订后，市镇加条件须明列且最终件反映，不能一律锁定原初件 | 以单项内容数值代表三个阶段，初函载条件及引分析、送市件附分析，其余手续齐备
theorem revisedFiling (initial municipal finalRequired finalFiled : Nat) (prelimPackage explicitChange : Bool) :
    let gate := prelimPackage = true ∧ explicitChange = true ∧ finalRequired=finalFiled
    initial≠municipal → municipal≠finalRequired → ((gate ∧ finalFiled=initial ↔ prelimPackage = true ∧ explicitChange = true ∧ initial=finalRequired ∧ finalFiled=initial) ∧ (gate → finalFiled≠municipal)) := by
  dsimp only
  grind

--@ 16034 16036 16038 | 开发商与市镇共同交件及后续行动各六十天，在第一百二十日才要求补充则交件只能第六十日 | 以市镇批准为零日、共同完整件当日收讫、要求信息属首次行动，能提供才须迅速给
theorem twoSixties (filed action : Nat) (joint available responded : Bool) :
    let valid := joint = true ∧ filed≤60 ∧ filed≤action ∧ action≤filed+60 ∧ (available = true → responded = true)
    ((valid → action≤120) ∧ (action=120 → (valid ↔ joint = true ∧ filed=60 ∧ (available = false ∨ responded = true)))) := by
  dsimp only
  grind

--@ 16037 16039 16040 | 第一期证明不足以直接办理第二期，第二期证明具备也要求发债前四方协议 | 固定分期、两期资料可分，审批条件只查本期与同项目协议，其他步骤已满足
theorem phaseSequence (execution bond : Nat) (firstProof secondProof signed : Bool) :
    let gate := secondProof = true ∧ signed = true ∧ execution<bond
    ((firstProof = true ∧ ¬gate ↔ firstProof = true ∧ (secondProof = false ∨ signed = false ∨ bond≤execution)) ∧ (gate ∧ firstProof = false → secondProof = true ∧ execution<bond)) := by
  dsimp only
  grind

--@ 16042 16044 16045 16046 | 再变更免重复接受但不免两工作日通知和全员收齐后三工作日电邮，先收件人不可提前截断 | 固定两名代表完整通知、首日零、同日交付、以工作日序号测，三十日协商另按日历
theorem benefitsRepeat (first last emailDay : Nat) (acceptedEarlier : Bool) :
    first≤last → let gate := acceptedEarlier = true ∧ last≤2 ∧ last≤emailDay ∧ emailDay≤last+3
    ((gate → emailDay≤5) ∧ (gate ∧ first+3<emailDay → first<last) ∧ (gate ∧ emailDay=5 → last=2)) := by
  dsimp only
  grind

--@ 16045 16047 16048 | 复核小组决定前书面达成协议并依法结束复核，签后第三十日才给用户通知则实施只剩第九十日 | 固定第22条、双方无年中负担另议、非转入委员会、其余时间可行，签署日零
theorem benefitWindow (notice implementation : Nat) (beforePanel jointWriting : Bool) :
    let feasible := beforePanel = true ∧ jointWriting = true ∧ notice+60≤implementation ∧ implementation≤90
    ((feasible → notice≤30) ∧ (notice=30 → (feasible ↔ beforePanel = true ∧ jointWriting = true ∧ implementation=90)) ∧ (beforePanel = true ∧ jointWriting = true ∧ notice≤30 → notice+60≤90)) := by
  dsimp only
  grind

--@ 16050 16052 | 交通局与运输部的适用范围不同，前者高管因故免职不得补偿，无故最多三月 | 固定两机构择一，现金按整月工资；范围外不推可付
theorem mbtaSeverance (months : Nat) (mbta cause : Bool) :
    let barred := mbta = true ∧ ((cause = true ∧ 0<months) ∨ (cause = false ∧ 3<months))
    (barred ↔ mbta = true ∧ (3<months ∨ cause = true ∧ 0<months)) ∧ (mbta = true ∧ months=3 → (barred ↔ cause = true)) := by
  dsimp only
  grind

--@ 16049 16053 | 参加州制度的法定机构每三年内重估且清偿不慢于州时间表，提前清偿不能补晚评估 | 固定有州单一期限、适格机构状态外给、年点、非金额
theorem authorityLiability (gap maturity commonwealthTerm : Nat) (covered retirement group : Bool) :
    let duty := covered = true ∧ (retirement = true ∨ group = true)
    let compliance := duty → gap≤3 ∧ maturity≤commonwealthTerm
    ((maturity<commonwealthTerm ∧ ¬compliance) ↔ covered = true ∧ (retirement = true ∨ group = true) ∧ maturity<commonwealthTerm ∧ 3<gap) := by
  dsimp only
  grind

--@ 16055 16058 16059 | 非营利医院或中心先交卫生部门，需补正时首审三十天及补正三十天分别起算 | 固定需补正、初审当日通知，初交日零，不推最终批复时间
theorem communityReview (review response financial : Nat) (hospital center : Bool) :
    let valid := (hospital = true ∨ center = true) ∧ review≤30 ∧ review≤response ∧ response≤review+30 ∧ 0<financial
    ((valid → response≤60) ∧ (response=60 → (valid ↔ (hospital = true ∨ center = true) ∧ review=30 ∧ 0<financial))) := by
  dsimp only
  grind

--@ 16060 16061 16062 16063 | 卫生初准和完整融资件取较迟者，机构书面评估随即交财务部门则首行动最晚再加三十日 | 固定评估完成同日提交、行动为补资料请求，额外信息可得时及时答复
theorem agencyClocks (approved received agencyReview financialAction : Nat) (assessment available responded : Bool) :
    let anchor := if approved<received then received else approved
    let ok := assessment = true ∧ anchor≤agencyReview ∧ agencyReview≤anchor+60 ∧ agencyReview≤financialAction ∧ financialAction≤agencyReview+30 ∧ (available = true → responded = true)
    (ok → financialAction≤anchor+90) ∧ (ok ∧ financialAction=anchor+90 → agencyReview=anchor+60 ∧ (available = false ∨ responded = true)) := by
  dsimp only
  grind

--@ 16057 16064 | 非法定标准因重大理由获免仍不能替代已承诺买方 | 固定其他全部达标、已获项目批准，仅看欠缺一个本可豁免标准
theorem financeWaiver (statutory compelling waived buyer : Bool) :
    let cured := statutory = false ∧ compelling = true ∧ waived = true
    let issue := cured ∧ buyer = true
    ((cured ∧ ¬issue) ↔ statutory = false ∧ compelling = true ∧ waived = true ∧ buyer = false) ∧ (statutory = true → ¬issue) := by
  dsimp only
  grind

--@ 16065 16066 16067 | 借款违约通知与储备补足转款未偿拦截是两条路线，按未来两年较大本息补足后的满六个月前后者未成熟 | 仅两年余额不足，假设证载额已全拨、合同要求六个月、未还，第一路受托人已书面通知
theorem reserveAndDefault (yearOne yearTwo reserve months : Nat) (principal interest : Bool) :
    let peak := if yearOne<yearTwo then yearTwo else yearOne
    let defaulted := principal = true ∨ interest = true
    let intercept := reserve<peak ∧ 6<months
    ((intercept ∧ ¬defaulted ↔ (reserve<yearOne ∨ reserve<yearTwo) ∧ 6<months ∧ principal = false ∧ interest = false) ∧ (months≤6 ∧ defaulted → ¬intercept)) := by
  dsimp only
  grind


--@ 16522 16523 16524 | 机会型奖品抽奖票数上限可售前书面另告，超卖仍须另通知每人并提供撤回 | 固定有上限且无其余变化，奖品由购票人随机产生
theorem raffleChange (sold cap : Nat) (randomPrize printed advance told rescind : Bool) :
    let disclosed := printed = true ∨ advance = true
    let compliant := disclosed ∧ (cap<sold → told = true ∧ rescind = true)
    randomPrize = true ∧ disclosed ∧ ¬compliant ↔ randomPrize = true ∧ (printed = true ∨ advance = true) ∧ cap<sold ∧ (told = false ∨ rescind = false) := by
  dsimp only
  grind

--@ 16524 16526 16527 | 别项失效不免未完成亦未按期给奖的全退责任，逾期或短退均触及违规后果 | 分支法律定性由外部裁定，假设通知及时、非单纯改期
theorem refundExposure (elapsed proceeds returnedFunds : Nat) (otherInvalid : Bool) :
    let failGate := 30<elapsed ∨ returnedFunds<proceeds
    returnedFunds≤proceeds → ((otherInvalid = true ∧ failGate ↔ otherInvalid = true ∧ ¬(elapsed≤30 ∧ returnedFunds=proceeds)) ∧ (otherInvalid = true ∧ elapsed=30 → (failGate ↔ returnedFunds<proceeds))) := by
  dsimp only
  grind

--@ 16528 16529 16530 | 会员名册标明类型不足以证明主持资格，满两年仍排除器材商关系 | 固定活跃且其他许可满足，年限按连续整月
theorem bazaarMember (months : Nat) (listed connected : Bool) :
    let candidate := months≥24 ∧ connected = false
    (listed = true ∧ ¬candidate ↔ listed = true ∧ (months<24 ∨ connected = true)) ∧ (months=24 → (candidate ↔ connected = false)) := by
  dsimp only
  grind

--@ 16531 16532 16533 | 场内年龄、同场现金筹码与公平器材并查，既可自有也可合格书面租赁 | 固定无赊账无支票、场内同次、只测列举条件
theorem gameAccess (age : Nat) (owned lease fair onsiteCash : Bool) :
    let conduct := (owned = true ∨ lease = true) ∧ fair = true
    let wager := 18≤age ∧ onsiteCash = true
    conduct ∧ wager ∧ owned = false ↔ lease = true ∧ fair = true ∧ 18≤age ∧ onsiteCash = true ∧ owned = false := by
  dsimp only
  grind

--@ 16534 16537 | 可选其他充分安保措施，但若聘当地警员则报酬不能超市价，违反仍触发规章双择性质 | 假定仅此缺陷，未实际裁定不当行为或资金滥用
theorem bazaarSecurity (pay localRate : Nat) (officer adequateOther : Bool) :
    let proper := (officer = true ∨ adequateOther = true) ∧ (officer = true → pay≤localRate)
    (¬proper ↔ (officer = false ∧ adequateOther = false) ∨ (officer = true ∧ localRate<pay)) ∧ (adequateOther = true ∧ ¬proper → officer = true) := by
  dsimp only
  grind

--@ 16536 16538 | 单案无效不免他人按自然年末起留档，按活动日四年可能过早销毁 | 固定其他组织活动日与年末整月相差给定，四年内比较
theorem recordsYear (gap elapsed : Nat) (unrelatedInvalid : Bool) :
    gap≤11 → ((unrelatedInvalid = true ∧ 48≤elapsed ∧ elapsed<gap+48 → 0<gap ∧ elapsed≤58) ∧ (gap=0 → (elapsed<48 ↔ elapsed<gap+48))) := by
  grind

--@ 16578 16579 16581 16582 | 员工日期时长理由签字证明齐备后，补充核实仍须合理且无过度负担，留存至少两年 | 已要求且及时提交，日期和理由外给，时长与签名、请求及保管分别核对
theorem familyLeave (kept : Nat) (signed duration reasonable burdensome : Bool) :
    let cert := signed = true ∧ duration = true
    let proper := reasonable = true ∧ burdensome = false ∧ 2≤kept
    cert ∧ ¬proper ↔ signed = true ∧ duration = true ∧ (reasonable = false ∨ burdensome = true ∨ kept<2) := by
  dsimp only
  grind

--@ 8211 8213 8214 | 萨福克赛场旧援助中，经济需要或收入损失有一即可纳入考量，资产说明可明确为无 | 固定病致困难、合格雇员或家属与其余费用材料齐，按原件历史规则
theorem hardshipProof (suffolk need lost resources noAssets : Bool) :
    let proof := suffolk = true ∧ (need = true ∨ lost = true) ∧ (resources = true ∨ noAssets = true)
    proof ∧ resources = false ∧ lost = false ↔ suffolk = true ∧ need = true ∧ lost = false ∧ resources = false ∧ noAssets = true := by
  dsimp only
  grind

--@ 8215 8216 | 获批住房支出可代付给实体，仍受资金与核计约束 | 固定旧案，金额按已核且不超可用余额，未推实获
theorem hardshipPayment (award available : Nat) (direct entity verifiable : Bool) :
    let paid := (direct = true ∨ entity = true) ∧ award≤available ∧ verifiable = true
    ((paid ∧ direct = false ↔ entity = true ∧ direct = false ∧ award≤available ∧ verifiable = true) ∧ (entity = true ∧ available<award → ¬paid)) := by
  dsimp only
  grind

--@ 8217 8220 | 请求正式规则获允仍不排委员会特别规定，和解须联合签署通报 | 固定全会合意处分、双方签名各含代理、一般规则未另要求时亦然
theorem informalSettlement (request granted joint one two : Bool) :
    let signed := joint = true ∧ one = true ∧ two = true
    let formal := request = true ∧ granted = true
    (formal ∧ ¬signed ↔ request = true ∧ granted = true ∧ (joint = false ∨ one = false ∨ two = false)) ∧ (signed → joint = true) := by
  dsimp only
  grind

--@ 8218 8233 8234 | 局普通命令三十日与23K民事罚款二十一日不同，及时请求也不自动停止执行 | 固定同日决定并通知、非法定全会保留案件，停执须另动议获准
theorem reviewDifferences (delay : Nat) (motion approved : Bool) :
    let order := delay≤30
    let penalty := delay≤21
    let stayed := order ∧ motion = true ∧ approved = true
    ((order ∧ ¬penalty ↔ 22≤delay ∧ delay≤30) ∧ (penalty ∧ motion = false → order ∧ ¬stayed)) := by
  dsimp only
  grind

--@ 8231 8232 8239 | 经直接或机构聘用的调查员可送达传票，要求宣誓证词仍需特别指定 | 假设资格采购均满足、处调查程序且传票合法
theorem contractWitness (direct agency designated : Bool) :
    let server := direct = true ∨ agency = true
    let oath := server ∧ designated = true
    ((server ∧ ¬oath ↔ designated = false ∧ (direct = true ∨ agency = true)) ∧ (oath ∧ direct = false → agency = true)) := by
  dsimp only
  grind

--@ 8240 8241 8243 | 送至委员的普通收件与规章请愿须签交本部不同，官网地址更新不代表委员即本部 | 不走网站例外，其他内容齐全
theorem petitionLocation (websiteUpdated mainOffice commissioner petitioner attorney : Bool) :
    let received := mainOffice = true ∨ commissioner = true
    let petition := mainOffice = true ∧ (petitioner = true ∨ attorney = true)
    websiteUpdated = true ∧ received ∧ ¬petition ↔ websiteUpdated = true ∧ ((mainOffice = false ∧ commissioner = true) ∨ (mainOffice = true ∧ petitioner = false ∧ attorney = false)) := by
  dsimp only
  grind

--@ 8245 8247 | 律师代拟文件也属执业；签字通常视为出庭，文件另述可排除 | 拟稿或签署均受职业标准，及时另报代理义务不省
theorem appearance (drafted signed disclaimer : Bool) :
    let practice := drafted = true ∨ signed = true
    let appearanceBySignature := signed = true ∧ disclaimer = false
    practice ∧ ¬appearanceBySignature ↔ (drafted = true ∧ signed = false) ∨ (signed = true ∧ disclaimer = true) := by
  dsimp only
  grind

--@ 8253 8254 8255 | 布里斯托尔两执照合并最低额，四季获准最低分发后恰达年度四十万，年账须列已发 | 固定仅两人获许可且资金足、仅发最低数，单位万美元，旧赛马规不推现付
theorem purseAccounts (quarters paid : Nat) (reported : Bool) :
    quarters≤4 → paid=10*quarters → ((paid≥40 ∧ reported = true ↔ quarters=4 ∧ reported = true) ∧ (paid<2*40) ∧ (quarters≤3 → paid+10≤40)) := by
  grind

--@ 8258 8259 8268 | 两类第一期征集依次发布，补瑕延期须申请及费均先于截止，先缴还要附证明 | 固定只查普通补瑕路径，不推批准，形式金额均合规
theorem initialFiling (categoryTwo categoryOne filed paid deadline : Nat) (certificate : Bool) :
    let route := categoryTwo<categoryOne ∧ categoryOne≤filed ∧ paid≤filed ∧ filed<deadline ∧ paid<deadline ∧ (paid<filed → certificate = true)
    ((route ∧ certificate = false → paid=filed) ∧ (route → categoryTwo<deadline) ∧ (filed=deadline → ¬route)) := by
  dsimp only
  grind

--@ 8260 8261 8262 8273 | 一家主体一名受审人三份指定表件齐仍可补件；缺补表不能以个人表替代 | 固定三表均适用、仅核载体和初审两结果，不推必过
theorem phaseForms (entity personal supplement sufficient additional : Bool) :
    let filing := entity = true ∧ personal = true ∧ supplement = true
    let disposition := sufficient = true ∨ additional = true
    ((filing ∧ disposition ∧ sufficient = false ↔ entity = true ∧ personal = true ∧ supplement = true ∧ sufficient = false ∧ additional = true) ∧ (entity = true ∧ personal = true ∧ supplement = false → ¬filing)) := by
  dsimp only
  grind

--@ 8264 8266 | 行政齐备后迟交追加件仅为裁量拒绝事由，明知重大误导则有强制回应 | 固定申请阶段、已请求、明知及重大性为机关认定
theorem additionalReview (complete late knowing material : Bool) :
    let denialGround := complete = true ∧ late = true
    let mandatory := knowing = true ∧ material = true
    ((denialGround ∧ ¬mandatory ↔ complete = true ∧ late = true ∧ (knowing = false ∨ material = false)) ∧ (mandatory ∧ late = false → ¬denialGround)) := by
  dsimp only
  grind

--@ 8228 8272 8274 8275 | 调查书面报告后副本与裁决启动程序不授权委转最终认定，财务稳定与受审人适格或豁免另须满足 | 固定一名受审人、两类第一期、三者程序齐备为一输入，未推准许
theorem phaseAuthority (reportSteps delegatedFinal finance suitable waived : Bool) :
    let gate := reportSteps = true ∧ delegatedFinal = false ∧ finance = true ∧ (suitable = true ∨ waived = true)
    (gate ∧ suitable = false ↔ reportSteps = true ∧ delegatedFinal = false ∧ finance = true ∧ suitable = false ∧ waived = true) ∧ (delegatedFinal = true → ¬gate) := by
  dsimp only
  grind


--@ 8267 8270 8271 | 直接与间接成本共超四十万，申请撤回仍须补足差额，继续申请者还面临三十日逾期拒绝 | 固定应收总额、通知日零、单次追加、无利息其他收费，逾期拒绝不对应已撤申请
theorem feeDeficit (direct indirect extra delay : Nat) (withdrawn : Bool) :
    let shortfall := 400000+extra<direct+indirect
    let rejectGate := withdrawn = false ∧ 30<delay ∧ shortfall
    ((withdrawn = true ∧ shortfall → ¬rejectGate ∧ 400000<direct+indirect) ∧ (direct≤400000 ∧ rejectGate → 0<indirect ∧ withdrawn = false) ∧ (withdrawn = false ∧ delay=31 → (rejectGate ↔ 400000+extra<direct+indirect))) := by
  dsimp only
  grind

--@ 17864 | 传票即时报负责人仍需让本人有申请撤销的合理时间 | 固定强制取数、合理准备期外给、无其他法定例外
theorem compulsoryData (notice production reasonable : Nat) (notifiedOfficer : Bool) :
    notice≤production → ((notifiedOfficer = true ∧ ¬(notifiedOfficer = true ∧ notice+reasonable≤production)) ↔ notifiedOfficer = true ∧ production<notice+reasonable) := by
  grind

--@ 16045 16048 | 提前发通知不可能把最早有效时间移到书面约定前，即使允许协议日生效也不能在不足六十日时实施 | 只证下界，不假设早通知实际继续有效、无中期例外
theorem prematureNotice (sent signed effective implement : Nat) :
    sent<signed → signed≤effective → effective+60≤implement → (sent+60<implement ∧ signed+60≤implement ∧ (effective>signed+30 → signed+90<implement)) := by
  omega


--@ 16622 16623 16624 | 跨州收费牙科折扣在州内电话推广，口头说明先于招揽且书面说明先于入会，附带保险折扣排除 | 固定无州内办公室、非公助非病人准入、书面始于初次口头后
theorem telephonePlan (oral solicitation written enrollment : Nat) (insured : Bool) :
    oral<written → let gate := insured = false ∧ oral<solicitation ∧ written<enrollment
    ((gate → oral<enrollment) ∧ (insured = false ∧ ¬gate ↔ insured = false ∧ (solicitation≤oral ∨ enrollment≤written))) := by
  dsimp only
  grind

--@ 16624 16625 | 说明并非保险不犯用词限制，但另称健康计划未前缀折扣仍触犯 | 固定单份广告、保险仅法定说明或独立免责或违规，其他充分
theorem discountLabel (statement insuranceMention disclaimer healthLabel qualified : Bool) :
    (statement = true → insuranceMention = true) → let misuse := insuranceMention = true ∧ disclaimer = false ∧ statement = false
    let violation := statement = false ∨ misuse ∨ (healthLabel = true ∧ qualified = false)
    ((statement = true ∧ violation ↔ statement = true ∧ healthLabel = true ∧ qualified = false) ∧ (statement = true → ¬misuse)) := by
  dsimp only
  grind

--@ 16647 16654 | 引荐返利还清书款与虚假学校背书可分别进入两项禁例，单看背书不足 | 固定图书推销、同一承诺传下、无独立隐瞒，学校确未背书
theorem bookSelling (referral payoff endorsement : Bool) :
    let scheme := referral = true ∧ payoff = true
    let bad := scheme ∨ endorsement = true
    ((bad ∧ endorsement = false ↔ referral = true ∧ payoff = true ∧ endorsement = false) ∧ (endorsement = true ∧ ¬scheme ↔ endorsement = true ∧ (referral = false ∨ payoff = false))) := by
  dsimp only
  grind

--@ 16657 16659 | 起租危险违法或不宜居均独立触发，租期通知后未补救另看归责，他案无效不当然改变 | 固定后期危险违法持续未改，因果指住户或合法入内者，问本条类型
theorem rentInception (dangerous unfit notified occupantCause otherCaseInvalid : Bool) :
    let start := dangerous = true ∨ unfit = true
    let later := notified = true ∧ occupantCause = false
    let bad := start ∨ later
    otherCaseInvalid = true → ((bad ∧ ¬start ↔ dangerous = false ∧ unfit = false ∧ notified = true ∧ occupantCause = false) ∧ (occupantCause = true ∧ start → bad ∧ ¬later)) := by
  dsimp only
  grind

--@ 16662 16663 16664 | 混合销售须综合考察兑用与招牌等，顾客有博彩动机不等于交易中该目的占主导 | 固定有对价、商品加机会、无特别许可，两个因素只查是否考察，主导性外给
theorem mixedPromotion (customerMotive predominates redemption signage : Bool) :
    let examined := redemption = true ∧ signage = true
    let ground := examined ∧ predominates = true
    ((examined ∧ customerMotive = true ∧ ¬ground ↔ redemption = true ∧ signage = true ∧ customerMotive = true ∧ predominates = false) ∧ (ground → redemption = true ∧ signage = true)) := by
  dsimp only
  grind

--@ 16667 16669 16671 | 受规管学校跨州网课对州居民招生，匿名广告本身可触发，即便未证明另有虚假或误导倾向 | 固定校方广告、无其他违法、学校符合定义
theorem onlineCourse (resident remote anonymous misleading : Bool) :
    let scope := resident = true ∧ remote = true
    let bad := scope ∧ (anonymous = true ∨ misleading = true)
    bad ∧ ¬(scope ∧ misleading = true) ↔ resident = true ∧ remote = true ∧ anonymous = true ∧ misleading = false := by
  dsimp only
  grind

--@ 16670 | 职训招录提及就业与接受公助且须维持就业统计两路择一，写成交集恰漏单路且未满七十二小时者 | 固定规定告知已作且其余形式完备，问签约前时距
theorem careerDisclosure (hours : Nat) (funded required promotion : Bool) :
    let aid := funded = true ∧ required = true
    let due := (aid ∨ promotion = true) ∧ hours<72
    let wrong := aid ∧ promotion = true ∧ hours<72
    due ∧ ¬wrong ↔ hours<72 ∧ ((funded = true ∧ required = true ∧ promotion = false) ∨ ((funded = false ∨ required = false) ∧ promotion = true)) := by
  dsimp only
  grind

--@ 16670 16672 16673 | 校贷或联邦Title-IV学校已提前七十二小时告知，不排另行限制自选贷款方；独立条款无效不改变 | 固定其他条无效、财务告知其余合规，仅查明示限制和仅因未列名而劝阻
theorem schoolLoans (hours : Nat) (federal schoolLoan denied discouraged listed : Bool) :
    let notified := (federal = true ∨ schoolLoan = true) ∧ 72≤hours
    let abuse := denied = true ∨ (discouraged = true ∧ listed = false)
    notified ∧ abuse ∧ denied = false ↔ (federal = true ∨ schoolLoan = true) ∧ 72≤hours ∧ denied = false ∧ discouraged = true ∧ listed = false := by
  dsimp only
  grind



--@ 15557 15559 | 总套数为四的正倍数时两算法可行投影相同却总有联合差异，极低户数不动可改配总预留数 | 固定HIF四期、一户一人，仅比较数值门槛，排最少三套裁量
theorem hifAnySize (quarter reservedCount extreme : Nat) :
    let common := fun r e : Nat => e≤r ∧ r≤4*quarter ∧ 4*quarter≤2*r
    let totalGate := fun r e => common r e ∧ 4*quarter≤4*e
    let actualGate := fun r e => common r e ∧ r≤2*e
    let adjusted := if reservedCount≤2*extreme then reservedCount else 2*quarter
    0<quarter → ((actualGate reservedCount extreme → totalGate reservedCount extreme) ∧ (totalGate reservedCount extreme → actualGate reservedCount reservedCount ∧ actualGate adjusted extreme) ∧ totalGate (2*quarter+1) quarter ∧ ¬actualGate (2*quarter+1) quarter) := by
  dsimp only
  split <;> omega

end MA.Hearing65
#print axioms MA.Hearing65.capitalInclusion
#print axioms MA.Hearing65.designerExceptions
#print axioms MA.Hearing65.bidBarrier
#print axioms MA.Hearing65.capitalBook
#print axioms MA.Hearing65.coordinatorPay
#print axioms MA.Hearing65.housingWaivers
#print axioms MA.Hearing65.cipfPhase
#print axioms MA.Hearing65.receiverFindings
#print axioms MA.Hearing65.cipfFees
#print axioms MA.Hearing65.communityGrant
#print axioms MA.Hearing65.fcfExclusions
#print axioms MA.Hearing65.quarterDetail
#print axioms MA.Hearing65.hifDivergence
#print axioms MA.Hearing65.hifProjection
#print axioms MA.Hearing65.hifReceivership
#print axioms MA.Hearing65.hsfPhase
#print axioms MA.Hearing65.hsfQuarters
#print axioms MA.Hearing65.hsitfSponsor
#print axioms MA.Hearing65.springfieldChange
#print axioms MA.Hearing65.amenityExit
#print axioms MA.Hearing65.airSite
#print axioms MA.Hearing65.newRelocation
#print axioms MA.Hearing65.twoNotices
#print axioms MA.Hearing65.movingFloor
#print axioms MA.Hearing65.relocationRecord
#print axioms MA.Hearing65.csbgProcess
#print axioms MA.Hearing65.newEntity
#print axioms MA.Hearing65.csbgBoard
#print axioms MA.Hearing65.annualAccess
#print axioms MA.Hearing65.qualifications
#print axioms MA.Hearing65.marketingBranches
#print axioms MA.Hearing65.fundingRights
#print axioms MA.Hearing65.collectiveProcess
#print axioms MA.Hearing65.tenantPaper
#print axioms MA.Hearing65.arrearsProof
#print axioms MA.Hearing65.csbgAccess
#print axioms MA.Hearing65.surplusRoutes
#print axioms MA.Hearing65.taxVintage
#print axioms MA.Hearing65.preservationRequest
#print axioms MA.Hearing65.passThrough
#print axioms MA.Hearing65.carryAllocation
#print axioms MA.Hearing65.transferredCarry
#print axioms MA.Hearing65.hearingChange
#print axioms MA.Hearing65.uchAffordable
#print axioms MA.Hearing65.uchLease
#print axioms MA.Hearing65.recaptureChoice
#print axioms MA.Hearing65.uchRetention
#print axioms MA.Hearing65.uchIncrements
#print axioms MA.Hearing65.zoneWaiver
#print axioms MA.Hearing65.cbhGap
#print axioms MA.Hearing65.repaymentAuthority
#print axioms MA.Hearing65.commercialCost
#print axioms MA.Hearing65.phidPilot
#print axioms MA.Hearing65.fourAuthorities
#print axioms MA.Hearing65.noticeBundle
#print axioms MA.Hearing65.designeeDiligence
#print axioms MA.Hearing65.saleCertificates
#print axioms MA.Hearing65.commentWindow
#print axioms MA.Hearing65.transitPriority
#print axioms MA.Hearing65.benefitAppeal
#print axioms MA.Hearing65.sthtScheduling
#print axioms MA.Hearing65.accommodationApplicants
#print axioms MA.Hearing65.eaThreshold
#print axioms MA.Hearing65.eaReferral
#print axioms MA.Hearing65.shelterTiming
#print axioms MA.Hearing65.eaRenewal
#print axioms MA.Hearing65.appealAndAid
#print axioms MA.Hearing65.eaNoWaiver
#print axioms MA.Hearing65.noticeReview
#print axioms MA.Hearing65.hdEligibility
#print axioms MA.Hearing65.hdPercentage
#print axioms MA.Hearing65.zoneArchives
#print axioms MA.Hearing65.tinyHouse
#print axioms MA.Hearing65.seasonalRevocation
#print axioms MA.Hearing65.seasonalRights
#print axioms MA.Hearing65.assessmentLimit
#print axioms MA.Hearing65.seasonalTax
#print axioms MA.Hearing65.surplusDensity
#print axioms MA.Hearing65.personalIndex
#print axioms MA.Hearing65.retainedMonitoring
#print axioms MA.Hearing65.duplicateData
#print axioms MA.Hearing65.partialElectronic
#print axioms MA.Hearing65.telephoneConsent
#print axioms MA.Hearing65.resumeRecord
#print axioms MA.Hearing65.accessTrack
#print axioms MA.Hearing65.accuracyAppeal
#print axioms MA.Hearing65.treasuryRemedy
#print axioms MA.Hearing65.lockbox
#print axioms MA.Hearing65.lifeFunds
#print axioms MA.Hearing65.safeContents
#print axioms MA.Hearing65.auditPeriod
#print axioms MA.Hearing65.amnestyScreen
#print axioms MA.Hearing65.checkBrackets
#print axioms MA.Hearing65.turnoverDates
#print axioms MA.Hearing65.coreParticipation
#print axioms MA.Hearing65.bonusEligibility
#print axioms MA.Hearing65.bonusProcess
#print axioms MA.Hearing65.estateChecks
#print axioms MA.Hearing65.purchasingSplit
#print axioms MA.Hearing65.bidScope
#print axioms MA.Hearing65.assessmentTriggers
#print axioms MA.Hearing65.reliefCost
#print axioms MA.Hearing65.disasterJoint
#print axioms MA.Hearing65.reliefReview
#print axioms MA.Hearing65.crossAgencyConsent
#print axioms MA.Hearing65.attorneyRequest
#print axioms MA.Hearing65.assignedCeiling
#print axioms MA.Hearing65.solidWasteRequest
#print axioms MA.Hearing65.allocationDates
#print axioms MA.Hearing65.ageBands
#print axioms MA.Hearing65.handlingCharge
#print axioms MA.Hearing65.statewideDuties
#print axioms MA.Hearing65.trustForm
#print axioms MA.Hearing65.projectPriority
#print axioms MA.Hearing65.earlyReturn
#print axioms MA.Hearing65.revisedFiling
#print axioms MA.Hearing65.twoSixties
#print axioms MA.Hearing65.phaseSequence
#print axioms MA.Hearing65.benefitsRepeat
#print axioms MA.Hearing65.benefitWindow
#print axioms MA.Hearing65.mbtaSeverance
#print axioms MA.Hearing65.authorityLiability
#print axioms MA.Hearing65.communityReview
#print axioms MA.Hearing65.agencyClocks
#print axioms MA.Hearing65.financeWaiver
#print axioms MA.Hearing65.reserveAndDefault
#print axioms MA.Hearing65.raffleChange
#print axioms MA.Hearing65.refundExposure
#print axioms MA.Hearing65.bazaarMember
#print axioms MA.Hearing65.gameAccess
#print axioms MA.Hearing65.bazaarSecurity
#print axioms MA.Hearing65.recordsYear
#print axioms MA.Hearing65.familyLeave
#print axioms MA.Hearing65.hardshipProof
#print axioms MA.Hearing65.hardshipPayment
#print axioms MA.Hearing65.informalSettlement
#print axioms MA.Hearing65.reviewDifferences
#print axioms MA.Hearing65.contractWitness
#print axioms MA.Hearing65.petitionLocation
#print axioms MA.Hearing65.appearance
#print axioms MA.Hearing65.purseAccounts
#print axioms MA.Hearing65.initialFiling
#print axioms MA.Hearing65.phaseForms
#print axioms MA.Hearing65.additionalReview
#print axioms MA.Hearing65.phaseAuthority
#print axioms MA.Hearing65.feeDeficit
#print axioms MA.Hearing65.compulsoryData
#print axioms MA.Hearing65.prematureNotice
#print axioms MA.Hearing65.telephonePlan
#print axioms MA.Hearing65.discountLabel
#print axioms MA.Hearing65.bookSelling
#print axioms MA.Hearing65.rentInception
#print axioms MA.Hearing65.mixedPromotion
#print axioms MA.Hearing65.onlineCourse
#print axioms MA.Hearing65.careerDisclosure
#print axioms MA.Hearing65.schoolLoans
#print axioms MA.Hearing65.hifAnySize
