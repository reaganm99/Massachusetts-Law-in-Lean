import Std
namespace MA.Protected68

/-- Only the specifically named services and professional tests in this comparison. -/
def shield (family dysphoria lawful conform : Bool) : Prop :=
  (family = true ∨ dysphoria = true) ∧ lawful = true ∧ conform = true

/-- Each coordinate is an express bar on a proposed response for that reason.
    False leaves other sources, adjudication and discretion open. -/
def bars (after otherDiscipline profileOutside : Bool) (underRule underStat profileScope : Prop) :
    Prop × Prop × Prop × Prop :=
  (underRule ∨ (after = true ∧ underStat),
   underRule ∨ (after = true ∧ otherDiscipline = true ∧ underStat),
   after = true ∧ otherDiscipline = true ∧ underStat,
   after = true ∧ profileOutside = true ∧ profileScope)

--@ 10568 10571 32531 18907 | 若上位法标准在给定事实下蕴含规章标准，执业处分与拒绝首证两栏均不增，反向必要性由处分栏给出 | 分别固定申请人与执业者有同类外州处分，避孕支持或治疗性别焦虑的心理服务，无其他否决事由，旧新措辞分开，不推法律标准恒等
theorem commonProjection (family dysphoria lawful professional conduct : Bool) :
    let r := shield family dysphoria lawful professional
    let s := shield family dysphoria lawful conduct
    let initial := bars false true true r s s
    let later := bars true true true r s s
    ((initial.1 ↔ later.1) ∧ (initial.2.1 ↔ later.2.1)) ↔ (s → r) := by
  dsimp only
  unfold bars <;> grind

--@ 10568 10571 32531 | 外州执照机关终局处分上两栏相同，旧两款未明列的其他申请不利措施与公开个人档案记录在新增三段下同时受阻 | 取同一类合范围服务，两种标准同值，其他措施须非拒绝且非独立纪律；只比较列明禁令，不声称曾允许公布
theorem otherActions (ok : Bool) :
    let initial := bars false true true (ok = true) (ok = true) (ok = true)
    let later := bars true true true (ok = true) (ok = true) (ok = true)
    (initial.1 ↔ later.1) ∧ (initial.2.1 ↔ later.2.1) ∧ ¬initial.2.2.1 ∧ ¬initial.2.2.2 ∧ ((later.2.2.1 ∧ later.2.2.2) ↔ ok = true) := by
  dsimp only
  unfold bars <;> grind

--@ 32531 | 外州执照机构纪律措施不当然为终局，非终局时另类申请措施禁令与档案栏可分 | 执业者因同一服务受外州纪律处分，假定非终局亦属纪律行动，无法院裁判或其他记录，不推一般隐私状态
theorem finalityMatters (action finalRecord service scopeOK : Bool) :
    let state := bars true action finalRecord (service = true) (service = true) (service = true ∧ scopeOK = true)
    state.2.2.1 ∧ ¬state.2.2.2 ↔ action = true ∧ service = true ∧ (finalRecord = false ∨ scopeOK = false) := by
  dsimp only
  unfold bars <;> grind

--@ 10571 18907 | 一般刑事定罪处分事由减去受保护服务后，仅凭定罪会多报处分资格的精确集合 | 个案已持证，仅此定罪且因指定服务，刑事处分指外州事实，依法许可及符合标准独立判定
theorem convictionException (conviction family dysphoria lawful practice : Bool) :
    let initial := conviction = true
    let exceptionBar := shield family dysphoria lawful practice
    let residual := initial ∧ ¬exceptionBar
    initial ∧ ¬residual ↔ conviction = true ∧ (family = true ∨ dysphoria = true) ∧ lawful = true ∧ practice = true := by
  dsimp only
  unfold shield <;> grind

--@ 10560 10567 | 现行许可为自称和业务名称必要条件，持临时证还须在一般监督下按证上名执业 | 无112章257节例外，能力与范围已满足，持证种类已判，无冒名以外的虚假表述
theorem scopeTitle (current provisional sameName supervised : Bool) :
    let named := current = true
    let practice := named ∧ sameName = true ∧ (provisional = true → supervised = true)
    named ∧ ¬practice ↔ current = true ∧ (sameName = false ∨ (provisional = true ∧ supervised = false)) := by
  dsimp only
  grind

--@ 10561 10564 | 临时许可已具应考通知及督导不等于正式许可合格，两者共同年龄与双学位择一 | 品行、签署、材料、规费及一年申请期另齐，硕士与博士均用对应认证标准，限定资格非核发
theorem differentLicense (age : Nat) (masters doctorate examReady supervisor passed : Bool) :
    let shared := 18≤age ∧ (masters = true ∨ doctorate = true)
    let provisional := shared ∧ examReady = true ∧ supervisor = true
    let qualified := shared ∧ passed = true
    provisional ∧ ¬qualified ↔ age≥18 ∧ (masters = true ∨ doctorate = true) ∧ examReady = true ∧ supervisor = true ∧ passed = false := by
  dsimp only
  grind

--@ 10563 | 初考失败后三十日、原二年周年和核发正式证三者先到，完整续期申请不等于获准延期 | 无延期决定，首次不及格书面通知已收，日序，周年日由外给，期满起算同日，非判能否恢复
theorem noInterimLicense (notice anniversary full now filed : Nat) (bothSigned : Bool) :
    let applied := bothSigned = true ∧ notice≤filed ∧ filed≤notice+30
    let expired := min (notice+30) (min anniversary full)≤now
    now<anniversary → now<full → (applied ∧ expired ↔ bothSigned = true ∧ notice≤filed ∧ filed≤notice+30 ∧ notice+30≤now) := by
  dsimp only
  grind

--@ 10565 | 偶年二月到次年一月核发者初次续期门槛25而后50，合计75时不可跨期调剂 | 正式证，核发远离端点，申请于奇年一月底按期，其他条件具备，认可接触时数
theorem noCarry (first second : Nat) :
    first+second=75 → ((25≤first ∧ 50≤second) ↔ first=25 ∧ second=50) := by
  grind

--@ 10565 10566 | 退休和逾期均会阻却执业，仅更新期限不能解除退休，退休后公益纪律权仍可存在 | 正式执照，执业时持退休身份外给，未恢复、处分事由另已成立，未作实罚
theorem twoPracticeBars (retired expired renewed welfare : Bool) :
    let blocked := retired = true ∨ (expired = true ∧ renewed = false)
    let discipline := retired = true ∧ welfare = true
    renewed = true → ((blocked ↔ retired = true) ∧ (blocked ∧ discipline ↔ retired = true ∧ welfare = true)) := by
  dsimp only
  grind

--@ 10569 10572 10574 | 职员代表立案，驳回后忠告信是公开通知但无裁决认定，正式听证后驳回即使有新证也不走本款重开 | 受授权工作人员，已驳回，限一封忠告，不推其他公开豁免，正式听证指801 CMR 1.01
theorem formalAndAdvisory (staff authority letter hearing newProof : Bool) :
    let initiated := staff = true ∧ authority = true
    let publicNotice := initiated ∧ letter = true
    let reopen := newProof = true ∧ hearing = false
    newProof = true → (publicNotice ∧ ¬reopen ↔ staff = true ∧ authority = true ∧ letter = true ∧ hearing = true) := by
  dsimp only
  grind

--@ 10573 | 有书证或宣誓书且严重紧迫和必要时，距下次会议恰48小时不能循主席替代路径 | 执行主任依法提出，两一般条件明示，排特殊严重罪分支，主席有权仍可交全会，不推实发令
theorem chairmanClock (hours : Nat) (affidavits documents threat necessary : Bool) :
    let board := (affidavits = true ∨ documents = true) ∧ threat = true ∧ necessary = true
    let chair := board ∧ 48<hours
    board ∧ ¬chair ↔ (affidavits = true ∨ documents = true) ∧ threat = true ∧ necessary = true ∧ hours≤48 := by
  dsimp only
  grind

--@ 10573 10574 | 暂停后七营业日听证自发令起，迁址无转递拟制收到较晚时，从拟制收日起算会多收迟期 | 无延期，机关已行使视为收到的裁量，未送达系迁址或地址失效，营业日历按日序
theorem deemedAndActual (issue attempt hearing : Nat) (moved badAddress : Bool) :
    let deemed := moved = true ∨ badAddress = true
    let proper := hearing≤issue+7
    let shifted := deemed ∧ hearing≤attempt+7
    issue≤attempt → (shifted ∧ ¬proper ↔ (moved = true ∨ badAddress = true) ∧ issue+8≤hearing ∧ hearing≤attempt+7) := by
  dsimp only
  grind

--@ 10573 | 确认缺任一要件即须撤，确认二者均具即须续，若一项无认定而另一项肯定两者均推不出 | 威胁、必要性各编码0未认定1否2是，排互相矛盾认定；仅比较两终局触发，不认证事实缺漏合法
theorem suspensionOutcomes (threat necessity : Nat) :
    let lift := threat=1 ∨ necessity=1
    let retain := threat=2 ∧ necessity=2
    threat≤2 → necessity≤2 → (¬(lift ∧ retain) ∧ (¬lift ∧ ¬retain ↔ (threat=0 ∧ necessity≠1) ∨ (necessity=0 ∧ threat≠1))) := by
  dsimp only
  grind

--@ 10572 32531 | 本州非惩戒缓行令可属公开记录，外州最终处分在个人档案中另受遮蔽，两结论可并存 | 两个独立对象，前者另案本州命令无其他例外，后者因合规受保护服务，同一人；不推应公开令内敏感信息
theorem twoPublicChannels (stayed exempt finalOutside lawful standards : Bool) :
    let publicOrder := stayed = true ∧ exempt = false
    let profileBlocked := finalOutside = true ∧ lawful = true ∧ standards = true
    stayed = true → finalOutside = true → (¬(publicOrder ∧ profileBlocked) ↔ exempt = true ∨ lawful = false ∨ standards = false) := by
  dsimp only
  grind

--@ 10345 10346 10348 | 助理分析师九学分路径六项所列数恰合八点五，按分项下限解释须另有半分才达到总下限 | 半学分为单位，认可本科，六项分开无重复且各不低于列数，增量落在许可内容，排替代序列和另轨；经验还须证明
theorem bachelorResidual (extra : Nat) (experience : Bool) :
    let units := 1+4+2+2+4+4+extra
    let both := 2*9≤units ∧ experience = true
    (both ↔ 1≤extra ∧ experience = true) ∧ (extra=0 → units<18) := by
  dsimp only
  grind

--@ 10348 | 普通单轨670小时逐周监督达7.5%时总监督至少50小时15分钟，50小时条件不再绑定 | 按分钟精确无取整，互不重叠的周满足比例后求和，分成任意两段完整周，排混合轨，开课、成绩及周10至30小时另足
theorem practicumThreshold (first second firstSuper secondSuper : Nat) :
    first+second=670*60 → 3*first≤40*firstSuper → 3*second≤40*secondSuper → (50*60+15≤firstSuper+secondSuper ∧ 50*60<firstSuper+secondSuper) := by
  grind

--@ 10348 | 三十三周各二十小时加一周十小时可使监督下限恰好，前33周各增一分钟、末周减33分钟保总量但末周不达标 | 申请人单轨，整分钟，无其他短缺，前33周每周同量，按周实际完成
theorem practicumWitness (perWeek last : Nat) :
    let total := 33*perWeek+last
    (33*20+10=670) ∧ (total=3015 → ((40*perWeek≥3*20*60 ∧ 40*last≥3*10*60) ↔ perWeek=90 ∧ last=45)) ∧ (33*91+12=3015 ∧ 40*12<3*10*60) := by
  dsimp only
  grind

--@ 10348 | 州内监督资格三段严格先后文字在两个元旦无匹配 | 只检时间，日按合法年月日八位数，逐日不跨午夜，非声称真实无监管或不合格
theorem transitionGap (day : Nat) :
    let periods := day<20150101 ∨ (20150101<day ∧ day<20180101) ∨ 20180101<day
    ¬periods ↔ day=20150101 ∨ day=20180101 := by
  dsimp only
  grind

--@ 10353 10354 10355 | 实习25加45、学后130共200，即使学后个人75已够，合格心理咨询师身份监督的另75仍至少须5在学后 | 每段恰最低，附加条件均满足，按督导接触时计，同一小时可同时满足个人及督导人资格，非把两个75相加
theorem independentSupervisor (practicum internship post single : Nat) :
    let identity := 75≤practicum+internship+post
    practicum≤25 → internship≤45 → post≤130 → (identity → 5≤post) ∧ ((single≥75 ∧ identity) ↔ 75≤single ∧ 75-(practicum+internship)≤post) := by
  dsimp only
  grind

--@ 10350 10353 10354 10355 | 前两组恰取25与45，按个人与团体最低分别形成区间，另有学后个人要求及合格师资总数不能抵扣 | 合格群组每组不超十人，个人时数为整数，学后总数130，群体与个人分开，其余经验满足
theorem groupRestrictions (pInd iInd postInd qualified : Nat) :
    let fields := pInd≥10 ∧ pInd+5≤25 ∧ iInd≥15 ∧ iInd+15≤45
    let after := postInd≥75 ∧ qualified≥75
    fields ∧ after ↔ 10≤pInd ∧ pInd≤20 ∧ 15≤iInd ∧ iInd≤30 ∧ 75≤min postInd qualified := by
  dsimp only
  grind

--@ 10350 10368 | 三段各十五分钟可构成直接接触的一单位，但最长一段不足45分时不构成督导单位，亦未达继续教育50分 | 仅比较各自计时单位，时长总计45的三个独立片段，不把同一活动跨类折抵，不假定进修可拆
theorem unitsDiffer (first second third : Nat) :
    let longest := max first (max second third)
    first+second+third=45 → (15≤first ∧ 15≤second ∧ 15≤third ↔ first=15 ∧ second=15 ∧ third=15) ∧ (15≤first → 15≤second → 15≤third → longest<45 ∧ longest<50) := by
  dsimp only
  grind

--@ 10349 10351 10353 10354 | 受督导证申请人具备学前现场要求但学后时间不足两年可与正式证资格分离 | 普通初请，排已有受督导证等例外，考试五年内，教育材料等齐，月份按周年，学前其余要求另足
theorem experienceContrast (weeks months scoreMonths : Nat) :
    let preliminary := scoreMonths<60 ∧ weeks≥7
    let full := preliminary ∧ 24≤months ∧ months≤96
    months≤96 → (preliminary ∧ ¬full ↔ scoreMonths<60 ∧ weeks≥7 ∧ months<24) := by
  dsimp only
  grind

--@ 10351 10360 10356 10361 | 外州双证均受保护投诉不代表两项互认申请均有三年良好记录，只有较短记录决定合取 | 心理与婚姻家庭咨询，同一投诉非处分，均有其他不相干原因影响良好期，全套材料另齐，固定服务合两专业标准；不推获准
theorem reciprocalShield (mental family : Nat) (lawful reproductive gender : Bool) :
    let protectedGround := lawful = true ∧ (reproductive = true ∨ gender = true)
    let both := mental≥36 ∧ family≥36
    protectedGround ∧ ¬both ↔ lawful = true ∧ (reproductive = true ∨ gender = true) ∧ min mental family<36 := by
  dsimp only
  grind

--@ 10374 | 持证行为分析助理每月直接个人监督，合计两小时不能弥补其中一月不足，学校要求冲突还须寻求化解并记录 | 连续两个月均执业，分钟，适格督导现场，个案不需更高标准，指定冲突，仅核时长与处理冲突
theorem monthlySupervision (first second : Nat) (conflict effort document : Bool) :
    let compliant := first≥60 ∧ second≥60 ∧ (conflict = true → effort = true ∧ document = true)
    first+second=120 → (¬compliant ↔ first≠second ∨ (conflict = true ∧ (effort = false ∨ document = false))) := by
  dsimp only
  grind

--@ 10368 10370 | 单位连续五十分与证据审计不同，主办方五年档案期和被许可人前两周期可被查区间分别计算 | 已认可一单位，任一合法要求，按整月与期序比，记录保存为期望，非移转责任
theorem sponsorRecords (minutes months period : Nat) :
    let earned := minutes≥50
    let sponsor := months<60
    let audit := 1≤period ∧ period≤2
    earned ∧ sponsor ∧ ¬audit ↔ minutes≥50 ∧ months<60 ∧ (period=0 ∨ 3≤period) := by
  dsimp only
  grind

--@ 9946 9949 | 受保护配药所致外部投诉不得独为拒证理由，独立的岗位授权缺陷不因此消失 | 持证技术员申请续证，只检第8.05(2)资格门槛，排(3)特别禁令，两个独立事件，非拒证充分条件
theorem pharmacyLimits (provision lawful standard supervised approved : Bool) :
    let bar := provision = true ∧ lawful = true ∧ standard = true
    let roleOK := supervised = true ∧ approved = true
    bar ∧ ¬roleOK ↔ provision = true ∧ lawful = true ∧ standard = true ∧ (supervised = false ∨ approved = false) := by
  dsimp only
  grind

--@ 10371 10373 | 伦理文本若宽于州规不能仅凭口头同意放行，获法定例外仍须保证准确 | 咨询师向第三方披露，假想指引允许口头同意，法定保密例外已外判，其他义务齐
theorem writtenConsent (verbal written exceptionOK accurate : Bool) :
    let hypothetical := (verbal = true ∨ written = true ∨ exceptionOK = true) ∧ accurate = true
    let regulation := (written = true ∨ exceptionOK = true) ∧ accurate = true
    (hypothetical ∧ ¬regulation ↔ verbal = true ∧ written = false ∧ exceptionOK = false ∧ accurate = true) ∧ (exceptionOK = true → (regulation ↔ accurate = true)) := by
  dsimp only
  grind

--@ 9451 9453 9465 | 只有局麻的办公室不须场所证，但医生本人BLS义务仍在；院内私诊所不能借院方认可规避其他场所证 | 固定有州牙医执照，sedation指另有受管制服务，排许可医院等其他例外，只看两项必要条件
theorem individualVsFacility (sedation accredited privateOffice bls : Bool) :
    let place := sedation = true ∧ (accredited = false ∨ privateOffice = true)
    let personalFail := bls = false
    accredited = true → ((place ↔ sedation = true ∧ privateOffice = true) ∧ (¬place ∧ personalFail ↔ (sedation = false ∨ privateOffice = false) ∧ bls = false)) := by
  dsimp only
  grind

--@ 9452 9454 9455 | 同为中度权限，D-A持会员资格合格检查证明可替代书面申请，D-B1仍得请求委员会检查 | 分别申报，仅一场所，两类对应的强制资料均另备；会员资格指指定组织可用证明，非一般认可
theorem inspectionDifference (request member inspected moderate : Bool) :
    let a := moderate = true ∧ (request = true ∨ (member = true ∧ inspected = true))
    let b := moderate = true ∧ request = true
    a ∧ ¬b ↔ moderate = true ∧ member = true ∧ inspected = true ∧ request = false := by
  dsimp only
  grind

--@ 9456 9457 9452 | D-B2载明最低级别镇静权限且初申须书面检查请求，D-C只列特定权限，表格省此请求不能交换使用 | 限6.02(c)(d)明确列举的项目，非并用情形；初申记录文件按本类型备妥，排后续检查
theorem minimumPermit (needMinimal request basic emergency : Bool) :
    let bApplication := request = true ∧ basic = true
    let cApplication := basic = true ∧ emergency = true
    let cScope := needMinimal = false
    cApplication ∧ ¬bApplication ∧ ¬cScope ↔ basic = true ∧ emergency = true ∧ request = false ∧ needMinimal = true := by
  dsimp only
  grind

--@ 9452 9458 9459 | 一名流动牙医跨两个独立地点，流动服务及个人证齐不能替代每个主场的D-H | 均由合格牙医提供，两处均非豁免，限流动服务，排医疗麻醉师
theorem travelingPermits (siteFirst siteNext mobile individual : Bool) :
    let provider := mobile = true ∧ individual = true
    let allSites := provider ∧ siteFirst = true ∧ siteNext = true
    provider ∧ siteFirst = true ∧ ¬allSites ↔ siteFirst = true ∧ siteNext = false ∧ mobile = true ∧ individual = true := by
  dsimp only
  grind

--@ 9453 9460 | 个人许可偶年三月末截止不等于场所许可与牙医证同步续，若同次续两者须落在个人截止之前或当日 | 固定双年均在该偶年届满，牙医实际续期日期外给，日序以3月31为331，末日开放，文件齐
theorem renewalCollision (dentist facility personal : Nat) :
    let good := dentist=facility ∧ personal≤331
    facility=personal → (good ↔ dentist=personal ∧ dentist≤331) := by
  dsimp only
  grind

--@ 9461 9462 9463 | 按合格附加人数，深度与中度都要两人，最低只须一人，深度同人兼施另须指定监测者 | 固定各类人员资质均齐，审人头和6.11(2)(c)，不排其他岗位责任，非操作指引
theorem equalStaffDifferentRole (others : Nat) (same designated : Bool) :
    let deep := others+1≥3 ∧ (same = true → designated = true)
    let moderate := others≥2
    let minimal := others≥1
    (moderate ∧ ¬deep ↔ others≥2 ∧ same = true ∧ designated = false) ∧ (minimal ∧ ¬moderate ↔ others=1) := by
  dsimp only
  grind

--@ 9464 9460 | 依高级教育路径可用三种现行证书择一，续证日期独立；只收BLS会误排另两种 | 指定牙医个证，课程另齐，仅核初申请证书和后来续期，排原文between 14的歧义
theorem credentialAndDate (renew : Nat) (basic advanced pediatric : Bool) :
    let basicOnly := basic = true ∧ renew≤331
    let permitted := (basic = true ∨ advanced = true ∨ pediatric = true) ∧ renew≤331
    permitted ∧ ¬basicOnly ↔ basic = false ∧ (advanced = true ∨ pediatric = true) ∧ renew≤331 := by
  dsimp only
  grind

--@ 9465 9466 | 卫生员考试申请须两年内完成35小时且临床12，拿到L仍须直接监督 | 整月同日，学校认可及笔试另满足，个人执照已具，假定时间与时数齐后核发，非由申请推批准
theorem localCredential (months total clinical : Nat) (issued supervised : Bool) :
    let course := months≤24 ∧ total≥35 ∧ clinical≥12
    let practice := issued = true ∧ supervised = true
    course ∧ issued = true ∧ ¬practice ↔ months≤24 ∧ total≥35 ∧ 12≤clinical ∧ issued = true ∧ supervised = false := by
  dsimp only
  grind

--@ 9484 9486 | 外地终局执照处分报告超30自然日可触发一般处分，但无即刻威胁不走紧急直接暂停，严重可先令三营业日答辩 | 只问9.05(2)(b)(c)，已给足支持材料，限定第一次审查，排行政裁量结果
theorem reportingAndEmergency (days : Nat) (serious immediate necessary : Bool) :
    let normal := days>30
    let response := serious = true ∧ necessary = true
    let urgent := response ∧ immediate = true
    normal ∧ response ∧ ¬urgent ↔ 31≤days ∧ serious = true ∧ necessary = true ∧ immediate = false := by
  dsimp only
  grind

--@ 9692 9694 9695 | 本科30学分须跨至少两类且一年经历，另一自修须两年，考试线外给，单一学科在一年半时仍不能借两年路径 | 认可本科，经验按月，排其他学历和军旅替代，未违反考纪，只核初证
theorem healthExam (credits fields months score floor : Nat) (selfStudy : Bool) :
    let first := 30≤credits ∧ 2≤fields ∧ 12≤months
    let other := selfStudy = true ∧ 24≤months
    let issue := (first ∨ other) ∧ floor≤score
    months=18 → (issue ↔ 30≤credits ∧ 2≤fields ∧ floor≤score) := by
  dsimp only
  grind

--@ 9688 9692 9696 | 年终到期次年1月15日普通续期门槛与三年以内补齐各期不同，学习单位还须连续五十分 | 跨过普通期按失效处理，无延期，费用另足，仅余一单位其他已齐，补期端点按周年，排未满期发证讨论
theorem januaryWindow (days threeYears minutes : Nat) (backEvidence : Bool) :
    let ordinary := days≤15 ∧ minutes≥50
    let catchUp := days≤threeYears ∧ backEvidence = true ∧ minutes≥50
    catchUp ∧ ¬ordinary ↔ 16≤days ∧ days≤threeYears ∧ backEvidence = true ∧ minutes≥50 := by
  dsimp only
  grind

--@ 9704 9705 | 五人逐件批准或驳回取三赞成，修订本章需四分之五，同赞成票时只有三票区分 | 全员各就两项投票，排回避缺位，比较议案各自赞成数，非将弃权当反对
theorem boardFractions (yes : Nat) :
    yes≤5 → ((yes≥3 ∧ ¬(5*yes≥4*5)) ↔ yes=3) := by
  grind

--@ 9703 9706 9708 | 相关领域可交评议，但仅凭相关经历不能填考试实务。半年整和1040整各不能单独跨线 | 执照合格学位之后、现场直接监督且多样，监督资历年数，按整月与总小时，两类单位输入外给
theorem relatedPractice (months hours years : Nat) (degree related : Bool) :
    let base := degree = true ∧ years≥10 ∧ related = false
    let eligible := base ∧ (6<months ∨ 1040<hours)
    months=6 → (eligible ↔ degree = true ∧ years≥10 ∧ related = false ∧ 1041≤hours) := by
  dsimp only
  grind

--@ 9702 9703 9704 | 特别会议也公开但无首次例会选职触发，三票且材料与费齐的考试批准关口与会议职责分开 | 会议是当年第一场，实际程序点名，完整仅核两项，无他材料缺，限必要条件
theorem publicRoll (yes : Nat) (special paid support publicMeeting election : Bool) :
    let examGate := 3≤yes ∧ paid = true ∧ support = true
    let meeting := publicMeeting = true ∧ (special = false → election = true)
    election = false → (examGate ∧ meeting ↔ yes≥3 ∧ paid = true ∧ support = true ∧ publicMeeting = true ∧ special = true) := by
  dsimp only
  grind

--@ 9526 9529 9537 | 4.00要求有因豁免并记入纪要后，未满足3.02等级的在岗者仍有499人以下VSS问题 | 非售水机，责任人兼现场监督，仅核VSS且无特殊分类，grade含更高认可证，假定委员会决定豁免4.00某要求
theorem verySmall (population : Nat) (grade cause minutes : Bool) :
    let affected := population<500 ∧ grade = false
    let regular := cause = true ∧ minutes = true
    ((regular ∧ affected) ↔ population≤499 ∧ grade = false ∧ cause = true ∧ minutes = true) ∧ ((cause = true ∧ ¬regular) ↔ cause = true ∧ minutes = false) := by
  dsimp only
  grind

--@ 9468 9482 9484 9485 | 麻醉违规与非麻醉的违反委员会命令都可引发执照调查，单凭后者不触发6.18两类许可风险 | 仅核6.18点名许可和9.04听证后终令路径，指控经最终认定且证据充足才进终令模型，排自愿处置与其他路径
theorem sanctionAfterInquiry (anesthesia disobey staff hearing finding : Bool) :
    let charged := (anesthesia = true ∨ disobey = true) ∧ staff = true
    let order := charged ∧ hearing = true ∧ finding = true
    let permits := anesthesia = true
    (order ∧ ¬permits ↔ disobey = true ∧ staff = true ∧ hearing = true ∧ finding = true ∧ anesthesia = false) ∧ (charged ∧ hearing = false → ¬order) := by
  dsimp only
  grind

--@ 9816 9817 9820 | 首轮3.03取证者免20学时，不能因此免已被指定重修的家暴性暴力课程或未豁免费用 | 六月底前普通申请，培训曾完成，指定即须重修，非初次续期不含展期
theorem firstCycle (hours : Nat) (first directed retrained fee waived : Bool) :
    let renewal := (first = true ∨ 20≤hours) ∧ (directed = false ∨ retrained = true) ∧ (fee = true ∨ waived = true)
    hours<20 → (renewal ↔ first = true ∧ (directed = true → retrained = true) ∧ (fee = false → waived = true)) := by
  dsimp only
  grind

--@ 9820 | 一学期学分或一季度学分配研讨分钟数，达到20学时的差异精确落在250至399分钟 | 非豁免续期，已剔除上期余额及同意协议、命令要求的课，研讨连续允许分数
theorem creditConversion (minutes : Nat) :
    let semester := 20*50≤15*50+minutes
    let quarter := 20*50≤12*50+minutes
    semester ∧ ¬quarter ↔ 250≤minutes ∧ minutes≤399 := by
  dsimp only
  grind

--@ 9818 9826 | 退休申请可提出与漏报外辖区刑事指控的处分事由可以并存，退休后仍有公共利益判断 | 只测迟报，准确书面申报，排处分造成申请时已失格，退休已获批时另看公益裁量
theorem retirementExposure (days : Nat) (active permanently publicInterest : Bool) :
    let eligible := active = true ∧ permanently = true
    let action := 30<days ∧ publicInterest = true
    eligible ∧ ¬action ↔ active = true ∧ permanently = true ∧ (days≤30 ∨ publicInterest = false) := by
  dsimp only
  grind

--@ 9833 9834 9844 | 仅毕业时间型证明对两类药物的差集，提交这项证据不等于获证可自称 | 一月一日毕业，排外辖替代，DPA与TPA分别核验，未处理其他用药限制
theorem agentCertificate (year : Nat) (diagnostic therapeutic : Bool) :
    let dpa := 1984<year
    let tpa := 1994<year
    (dpa ∧ ¬tpa ↔ 1985≤year ∧ year≤1994) ∧ ((diagnostic = true ∨ therapeutic = true) ∧ ¬(diagnostic = true ∧ therapeutic = true) ↔ diagnostic≠therapeutic) := by
  dsimp only
  grind

--@ 9835 9843 | 初次配镜后续禁忌仅排除预约，并不免交付前验方 | 首诊结束同日交付，处方材料质量等其余条件具备，自验或直接督导者验
theorem followupLens (contra scheduled self supervised : Bool) :
    let visit := contra = true ∨ scheduled = true
    let dispense := self = true ∨ supervised = true
    visit ∧ ¬dispense ↔ (scheduled = false → contra = true) ∧ self = false ∧ supervised = false := by
  dsimp only
  grind

--@ 9837 9840 | 不向公众开放的厂内眼科可排除光学行业报酬禁令，却仍受无权者直接分费禁令 | 仅员工及家属，非商业店雇员，无另外控制问题，实际收取光学企业报酬
theorem industryFees (publicAccess employees feeSharing : Bool) :
    let site := publicAccess = false ∧ employees = true
    let payBan := publicAccess = true
    let splitBan := feeSharing = true
    site ∧ ¬payBan ∧ splitBan ↔ employees = true ∧ publicAccess = false ∧ feeSharing = true := by
  dsimp only
  grind

--@ 9838 9848 | 再执业前主址通知与地址变更后30日内通知并行，已迟于30日仍可先于再执业 | 变址即暂停，书面列全址，天整数且以变址日为零，通知和复业异日
theorem changeOffice (notice restart : Nat) :
    let before := notice<restart
    let changed := notice≤30
    ((before ∧ ¬changed) ↔ 31≤notice ∧ notice+1≤restart) ∧ (restart≤31 → before → changed) := by
  dsimp only
  grind

--@ 9839 9846 | 分店设备营业时无预告检查与设备完好是两个变量，未预告仍须合作 | 获授权人员核设备，法定检查事由具备，合作不证明器械合规
theorem inspectBranch (business advance cooperation equipment : Bool) :
    let inspect := business = true ∧ (advance = true ∨ advance = false)
    let failure := inspect ∧ cooperation = false
    failure ∧ equipment = true ↔ business = true ∧ equipment = true ∧ cooperation = false := by
  dsimp only
  grind

--@ 9841 9842 9845 | 沿用已退休前任的办公室标识不能替代本人署名、书面通知或广告学位 | 接手诊所，自用登记名合规，执业展示职称替代学位，广告有姓名地址
theorem successorAd (former stopped notices degree : Bool) :
    let useOK := former = false ∨ stopped = true
    let ordinary := useOK ∧ notices = true
    let advertisement := ordinary ∧ degree = true
    ordinary ∧ ¬advertisement ↔ (former = true → stopped = true) ∧ notices = true ∧ degree = false := by
  dsimp only
  grind

--@ 9844 9847 9849 | 雇员漏贴姓名可归责；人数过半且经听证才进普通处分路径，偶尔执业不触发悬证同一要求 | 确有服务，姓名与执照副本两项，本人负责，无弃权缺席，表决分母固定，不推必罚
theorem omissionsVote (votes members : Nat) (named regular displayed hearing : Bool) :
    let breach := named = false ∨ (regular = true ∧ displayed = false)
    let action := breach ∧ hearing = true ∧ members<2*votes
    displayed = false → (action ↔ (named = false ∨ regular = true) ∧ hearing = true ∧ members+1≤2*votes) := by
  dsimp only
  grind

--@ 9810 9814 9815 | 适格自然人与组织区分，合格硕士在三至五月已达本州培训线，外辖区另须每处良好记录及等效培训 | NAB考试，年满18，学位领域认可兼具学士，表格费及品行材料具备，个人外州另已持证，不断言组织可实际报考
theorem administratorPaths (months jurisdictions verified : Nat) (individual passed equivalent : Bool) :
    let master := individual = true ∧ passed = true ∧ 3≤months
    let bachelor := individual = true ∧ passed = true ∧ 6≤months
    let transfer := individual = true ∧ passed = true ∧ equivalent = true ∧ jurisdictions=verified
    verified≤jurisdictions → ((master ∧ ¬bachelor ∧ ¬transfer) ↔ individual = true ∧ passed = true ∧ 3≤months ∧ months≤5 ∧ (equivalent = false ∨ verified<jurisdictions)) := by
  dsimp only
  grind

--@ 9828 9829 | 距例会恰48小时不能走主席特径，迁址无转寄致送达失败时拟收悉日不重置七工作日 | 执行主任提请，材料齐、紧急严重威胁已认定，主席未转全会，无准延期，按签发起算，假定采用拟制
theorem chairService (hours failure hearing : Nat) :
    let chair := 48<hours
    let measured := hearing≤7
    let substitute := hearing≤failure+7
    failure≤hearing → (chair ∧ substitute ∧ ¬measured ↔ 49≤hours ∧ 8≤hearing ∧ hearing-failure≤7) := by
  dsimp only
  grind

--@ 10215 10217 | 工业一二级在4.00转引下双标签恰为四单元以上，三单元时其I与排放II相对 | 两表单元数同，累积分按2.13为1至20，排放单独计，不推两用同一许可或同一分数
theorem industrialClasses (units complexity discharge : Nat) :
    let feeOne := units<3 ∨ complexity≤20
    let feeTwo := 3<units ∨ 20<complexity
    let permitOne := units<3 ∧ discharge≤20
    let permitTwo := 3≤units ∨ 20<discharge
    1≤complexity → complexity≤20 → ((feeOne ∧ feeTwo ↔ 4≤units) ∧ (units=3 → feeOne ∧ ¬feeTwo ∧ ¬permitOne ∧ permitTwo)) := by
  dsimp only
  grind

--@ 10215 10217 | 均衡2、厂内泵3、离心8合13，另加工业碳吸收5合18，两种配置均在2I，后者才越过严格三单元线 | 每表分别按列示对应，三或四单元，无BOD等额外计分及现场改级，只是评分输入例
theorem sharedUnits (carbon : Bool) :
    let units := if carbon = true then 4 else 3
    let score := 2+3+8+(if carbon = true then 5 else 0)
    (8≤score ∧ score≤20) ∧ (units<3 ∨ score≤20) ∧ ((3<units ∨ 20<score) ↔ carbon = true) ∧ (3≤units ∨ 20<score) ∧ ¬(units<3 ∧ score≤20) := by
  dsimp only
  grind

--@ 10217 | 仅文本层误读下排放两类均未命中恰为少于三单元而恰20；两项各至多十且仅一项可达十时不可达 | 独立原始得分，第二部分假定按所列不同类型各算一次，十仅真空过滤，未声称重复设备应怎样计
theorem twentyPointGap (units score first second : Nat) :
    let gap := ¬(units<3 ∧ score<20) ∧ ¬(3≤units ∨ 20<score)
    (gap ↔ units≤2 ∧ score=20) ∧ (first≤10 → second≤8 → score=first+second → ¬gap) := by
  dsimp only
  grind

--@ 10217 11856 | 按WP86及87明指的排放双分类，两费恰一适用，Type II较I差3005；误读抽取层仅在少于三单元且20分有差 | 固定工业地下水新申请，已知需且只需此一常规许可，排减免、续期与年费，横线据PDF
theorem permitPriority (units score : Nat) :
    let low := units<3 ∧ score≤20
    let high := 3≤units ∨ 20<score
    let raw := units<3 ∧ score<20
    let fee := if high then 6190 else 3185
    (low ↔ ¬high) ∧ (fee=3185+3005 ↔ high) ∧ ((low ∧ ¬raw) ↔ units<3 ∧ score=20) := by
  dsimp only
  grind

--@ 10215 10217 11856 | 若把2.13(4)的I标签当优先，工业一二级收费会与专门转引不同恰在三单元起 | 限两表单元数同、两分均至多20、无特别重定、普通新申请，误优先为反事实
theorem industrialDelta (units complexity discharge : Nat) :
    let generic := if units<3 ∨ complexity≤20 then 3185 else 6190
    let listed := if 3≤units ∨ 20<discharge then 6190 else 3185
    1≤complexity → complexity≤20 → discharge≤20 → ((generic=listed ↔ units<3) ∧ (listed=generic+3005 ↔ 3≤units)) := by
  dsimp only
  grind

--@ 10040 10042 10043 | 三封非亲属原信均认识满三年，仍不能用未公证译文交外文材料 | 考试路径，仅核品行信和申请表，最短相识年数外给，无宣誓替代
theorem originalPacket (years : Nat) (form unrelated foreignLanguage approved notarized : Bool) :
    let papers := form = true ∧ unrelated = true ∧ 3≤years
    let translated := foreignLanguage = false ∨ (approved = true ∧ notarized = true)
    papers ∧ ¬translated ↔ form = true ∧ unrelated = true ∧ 3≤years ∧ foreignLanguage = true ∧ (approved = false ∨ notarized = false) := by
  dsimp only
  grind

--@ 10041 | 末日闭门顺延，中途闭门不增日，误算中途闭门在其超过末段顺延天数时有扩张 | 仅2.00指定期间，外给末日后首个开放日距离，首日计算另定，不移用于3.00
theorem calendarEnd (endDay tail interior submission : Nat) :
    let due := endDay+tail
    let mistaken := endDay+interior
    submission≤mistaken ∧ due<submission ↔ tail<interior ∧ endDay+tail+1≤submission ∧ submission≤endDay+interior := by
  dsimp only
  grind

--@ 10043 10044 10045 | 1995年前他州未要求住院或跟师可酌免，仍可能因品行拒绝且缺考没收费用 | 他州当时要求外给，材料获认可，缺考为排定考试，拒绝仅可能，撤件为另一费用路径
theorem waiverFee (year : Nat) (required moral processed withdrawn absent : Bool) :
    let possible := year<1995 ∧ required = false
    let denial := moral = false
    let lost := (processed = true ∧ withdrawn = true) ∨ absent = true
    absent = true → (possible ∧ denial ∧ lost ↔ year≤1994 ∧ required = false ∧ moral = false) := by
  dsimp only
  grind

--@ 10047 | 一年15学分刚好达标时，普通学分占满会漏掉疼痛管理必修一分 | 经认可，无豁免，疼痛与普通分互斥，按整分
theorem painCredits (ordinary pain : Nat) :
    let total := ordinary+pain
    let eligible := 15≤total ∧ 1≤pain
    total=15 → (¬eligible ↔ ordinary=15) := by
  dsimp only
  grind

--@ 10049 10050 | 护士遵医嘱给药与学生签发受控物质处方权分开，已告知拒绝权不能补资格 | 药物合理、护士合格，学生被如实介绍且患者未拒绝，其余监督合规，另问是否独立具94C资格
theorem studentScope (directed refusalInfo qualified inScope : Bool) :
    let student := refusalInfo = true
    let nurse := directed = true
    let sign := qualified = true ∧ inScope = true
    student ∧ nurse ∧ ¬sign ↔ directed = true ∧ refusalInfo = true ∧ (qualified = false ∨ inScope = false) := by
  dsimp only
  grind

--@ 10050 10053 | 疗养院无须院医许可，病人仍可拒见学生而只接受执业者 | 患者有能力自行决定，学生身份和拒绝权均告知，固定其余合格
theorem refuseStudent (attending student hospitalConsent : Bool) :
    let directCare := attending = true
    let trainee := attending = true ∧ student = true
    (directCare ∧ ¬trainee ∧ hospitalConsent = false ↔ attending = true ∧ student = false ∧ hospitalConsent = false) ∧ (trainee → directCare) := by
  dsimp only
  grind

--@ 10055 10056 | 非局麻即使由合格麻醉师指导，笑气氧气条款仍以不失去意识为限 | 非局麻足踝法定操作，固定使用该组合，分别看权限条件，不推治疗建议
theorem analgesiaLimit (specialist directed conscious : Bool) :
    let surgery := specialist = true ∨ directed = true
    let analgesia := conscious = true
    surgery ∧ ¬analgesia ↔ (specialist = false → directed = true) ∧ conscious = false := by
  dsimp only
  grind

--@ 10059 10066 | 持证人广告三种禁止属性任一即可；有书面通知无听证仍缺通常执照处分前置 | 执照路径，限6.04(1)，排其他处分权与和解
theorem misleadingAd (falseAd deceptive misleading written heard : Bool) :
    let breach := falseAd = true ∨ deceptive = true ∨ misleading = true
    let path := breach ∧ written = true ∧ heard = true
    written = true → (breach ∧ ¬path ↔ (falseAd = true ∨ deceptive = true ∨ misleading = true) ∧ heard = false) := by
  dsimp only
  grind

--@ 10060 10061 10062 | 仅院内病人无办公室保存义务，不消除机构服务未交文件可能构成严重失当的程序 | 机构有记录请求而未提供，经认定失当才开启，普通办公室为上次就诊周年未满五年且未交病人
theorem facilityDocuments (years : Nat) (office delivered finding agreement opportunity : Bool) :
    let duty := office = true ∧ years<5 ∧ delivered = false
    let discipline := finding = true ∧ (agreement = true ∨ opportunity = true)
    discipline ∧ ¬duty ↔ finding = true ∧ (agreement = false → opportunity = true) ∧ (office = false ∨ 5≤years ∨ delivered = true) := by
  dsimp only
  grind

--@ 10064 10066 | 书面检查通知和另行处分通知各有对象，卫生巡访不自动开通执照处分 | 定期办公室巡访，另已认定违规，处分仅6.04(1)
theorem officesNotSanctions (visitLetter caseLetter hearing : Bool) :
    let visit := visitLetter = true
    let discipline := caseLetter = true ∧ hearing = true
    caseLetter = false → (visit ∧ ¬discipline ↔ visitLetter = true) := by
  dsimp only
  grind

--@ 10067 10069 | 由两人增至三人，同一LLP保险额度失去合格的充要条件，合伙人请求核验权另在 | 单位千美元，不重复算雇员兼合伙人，排隔离基金，核验请求按7.03文字单列不推处罚
theorem llpCoverage (single aggregate : Nat) (partner asked : Bool) :
    let two := 2*50≤single ∨ 2*150≤aggregate
    let three := 3*50≤single ∨ 3*150≤aggregate
    let verify := partner = true ∧ asked = true
    two ∧ ¬three ∧ verify ↔ (100≤single ∨ 300≤aggregate) ∧ single<150 ∧ aggregate<450 ∧ partner = true ∧ asked = true := by
  dsimp only
  grind

--@ 10048 10052 10054 | 病历独证不合必要性认定，开具必要影像检查时助手摄片另须监督 | 病人需X线，固定病历与其他资料的类型分工，非助手为本人，足踝范围
theorem diagnosticOrder (outsideSource ordered assistant supervised : Bool) :
    let necessity := outsideSource = true
    let exam := ordered = true ∧ (assistant = true → supervised = true)
    necessity ∧ ¬exam ↔ outsideSource = true ∧ (ordered = false ∨ (assistant = true ∧ supervised = false)) := by
  dsimp only
  grind

--@ 10170 10173 10174 | 有现证且要求等效的他州申请人，如曾正式处分致执照受限便须满足普通考试 | 教育经历齐，限互认资格与普通考试，百分比及格线按委员会指定输入，不推互认必准
theorem sanitarianExam (correct minimum : Nat) (current equivalent discipline : Bool) :
    let reciprocal := current = true ∧ equivalent = true ∧ discipline = false
    let ordinaryFail := correct<minimum
    current = true → equivalent = true → (¬reciprocal ∧ ordinaryFail ↔ discipline = true ∧ correct<minimum) := by
  dsimp only
  grind

--@ 10172 | 补齐资料九十日从申请人收到书面通知算，迁址另从变更十日 | 同日收到通知及变址，说明资料与地址同日送达，逾期均按末日开放
theorem deficiencies (day : Nat) :
    let denied := 90<day
    let addressLate := 10<day
    addressLate ∧ ¬denied ↔ 11≤day ∧ day≤90 := by
  dsimp only
  grind

--@ 10175 10176 | 年终到期普通申请逾期后，三年内补正须补各漏期学分、费用；超过三年另走新考 | 整年周年，当前续期已齐，排迟收费未清，逐期互不抵销，固定一月普通期已过
theorem missingPeriods (january years missed study fees : Nat) :
    let late := 15<january
    let revival := years≤3 ∧ missed≤study ∧ missed≤fees
    let restart := 3<years
    ((late ∧ ¬restart ∧ ¬revival) ↔ 16≤january ∧ years≤3 ∧ (study<missed ∨ fees<missed)) ∧ (restart → ¬revival) := by
  dsimp only
  grind

--@ 10179 10180 | 著书首发12学时与章节首发5学时组合，恰好四年前的活动仍可要求核验 | 公共卫生作品，各自独立，距上次续期实足周年，排员工内部培训；假设均在适用期内
theorem publicationAudit (books chapters newsletters age : Nat) :
    let earned := 12*books+5*chapters+newsletters
    let verify := age≤4
    books=1 → chapters=1 → (verify ∧ 18≤earned ↔ age≤4 ∧ 1≤newsletters) := by
  dsimp only
  grind

--@ 10192 10193 | 上次接触后未满四年，欠费不能拒给所请档案，药方信息发药店或书面交客户可以择一 | 两项均请求，所有人为客户，执照有效，拷贝费用与欠款分开，本题仅检验保管期内交付
theorem recordAndDispense (years : Nat) (debt copies pharmacy writing : Bool) :
    let good := copies = true ∧ (pharmacy = true ∨ writing = true)
    let hold := (debt = true ∨ copies = true) ∧ (pharmacy = true ∨ writing = true)
    years<4 → (hold ∧ ¬good ↔ debt = true ∧ copies = false ∧ (pharmacy = true ∨ writing = true)) := by
  dsimp only
  grind

--@ 10193 10195 | 无既有医患关系时急救给药不得超即需量，危险药品处置仍独立 | 兽医合格，救生或缓解痛苦，给药量正，药品属危险品，其他法律条件另满足
theorem emergencyDose (amount minimum : Nat) (life suffering safe : Bool) :
    let urgent := (life = true ∨ suffering = true) ∧ amount≤minimum
    let combined := urgent ∧ safe = true
    life = true → (¬combined ↔ minimum<amount ∨ safe = false) := by
  dsimp only
  grind

--@ 10247 | 少于50分钟实际教学的单场活动不能补一整单位，休息不计 | 持证社工只缺一整学时，获认可课程且无其他认定方式，排例外与课程总数
theorem socialHours (total breaks : Nat) (approved : Bool) :
    let credit := approved = true ∧ breaks+50≤total
    breaks≤total → (¬credit ↔ approved = false ∨ total-breaks<50) := by
  dsimp only
  grind

--@ 10328 10330 10331 | 在校未毕业者不能循普通考试取得正式证，有限证获发仍需受监督且已完成相应课程 | 满18品行好，考试路径其余齐全，排3.05及他途，不由在读推已获证，仅测服务许可
theorem traineePractice (age : Nat) (completed passed issued supervised course : Bool) :
    let exam := 18≤age ∧ completed = true ∧ passed = true
    let limited := issued = true ∧ supervised = true ∧ course = true
    completed = false → (¬exam ∧ (limited ↔ ¬(issued = false ∨ supervised = false ∨ course = false))) := by
  dsimp only
  grind

--@ 10331 10332 | 有限证不可续，转正、获不及格通知、毕业一年三项取先，在毕业周年前已失效恰由前两项 | 三时点按同一日序且确会发生，周年日已按日历给出；只测原证，不否定正式证后资格
theorem endLimited (initial fail anniversary now : Nat) :
    let stop := min initial (min fail anniversary)
    now<anniversary → (stop≤now ↔ initial≤now ∨ fail≤now) ∧ min stop anniversary=stop := by
  dsimp only
  grind

--@ 10331 10335 | 未完课退学且同时接获不及格通知，主任五日内和本人立即报告可一合一失 | 事发同日，学生已具有限证，主任持证，立即限同刻，日序仅核主任
theorem twoReports (days : Nat) (studentNow directorSigned enrolled graduated : Bool) :
    let school := enrolled = false ∧ graduated = false
    let filed := directorSigned = true ∧ days≤5
    school ∧ filed ∧ studentNow = false ↔ enrolled = false ∧ graduated = false ∧ directorSigned = true ∧ days<6 ∧ studentNow = false := by
  dsimp only
  grind

--@ 10332 10333 10338 10339 | 退休执业和偶年逾期未续执业均构成处分入口，已采取的执照行动默认及于续期 | 只考察(1)(i)，不从事由推出已处分，退休后委员会已另认公益条件，排新证
theorem retirementRenewal (year : Nat) (retired overdue practices taken overrideTerm : Bool) :
    let breach := practices = true ∧ (retired = true ∨ (year%2=0 ∧ overdue = true))
    let renewal := taken = true ∧ overrideTerm = false
    year%2=1 → (breach ∧ ¬renewal ↔ retired = true ∧ practices = true ∧ (taken = false ∨ overrideTerm = true)) := by
  dsimp only
  grind

--@ 10334 10338 10398 | 呼吸治疗师及医师助理分别基于诊断或性别认同拒绝均触发禁令；只查诊断会遗漏的精确双人集合 | 各有拒绝，动机分别可并存且已证实，限执业准则及呼吸治疗师4.03(f)处分事由
theorem jointRefusals (respDiagnosis respGender paDiagnosis paGender : Bool) :
    let two := (respDiagnosis = true ∨ respGender = true) ∧ (paDiagnosis = true ∨ paGender = true)
    let narrow := respDiagnosis = true ∧ paDiagnosis = true
    two ∧ ¬narrow ↔ (respDiagnosis = false ∧ respGender = true ∧ (paDiagnosis = true ∨ paGender = true)) ∨ (paDiagnosis = false ∧ paGender = true ∧ respDiagnosis = true) := by
  dsimp only
  grind

--@ 10336 10340 10341 | 调查立案不等同主席权限；主席回避且会期超48小时，次资深委员可代行三营业日答辩路径 | 授权职员、执行主任提出，材料及严重性必要性齐，非立即威胁，不推必签
theorem conflictChair (hours reply : Nat) (staff chairConflict appearance : Bool) :
    let delegation := chairConflict = true ∨ appearance = true
    let substituted := staff = true ∧ 48<hours ∧ delegation
    substituted ∧ 3<reply ↔ staff = true ∧ 49≤hours ∧ (chairConflict = false → appearance = true) ∧ 4≤reply := by
  dsimp only
  grind

--@ 10344 | 重认证临床模拟四学时及围产儿科两学时相加，RRT不能再加CRT重证 | 三项各一次，CRT取原笔试项，其他学时另给，核计分不推总达标
theorem rrtHours (other : Nat) (rrt : Bool) :
    let naive := other+2+4+2
    let valid := other+4+2+(if rrt = true then 0 else 2)
    (valid=naive ↔ rrt = false) ∧ (rrt = true → valid+2=naive) := by
  dsimp only
  grind

--@ 10377 10396 | 一般医师监督不能代替透视季审，临时委托须有马州无限制完整执照及合资格 | 授权PA，原监督医师已签指南，其他条件、持续指导已齐，受托人按243另认定
theorem delegatedReview (primary deputy : Nat) (licensed delegation full qualified : Bool) :
    let generalGate := licensed = true
    let review := primary≤3 ∨ (delegation = true ∧ full = true ∧ qualified = true ∧ deputy≤3)
    3<primary → (generalGate ∧ ¬review ↔ licensed = true ∧ (delegation = false ∨ full = false ∨ qualified = false ∨ 3<deputy)) := by
  dsimp only
  grind

--@ 10399 10400 10402 | 未正式立案且证据不足可结案，调查询问材料对调查对象与他人仍可异处 | 限调查收到资料，非投诉终局决定，无其他披露源，普通第三人，令是否已发单列
theorem confidentialClosure (docket insufficient target showCause finalAction : Bool) :
    let close := docket = false ∧ insufficient = true
    let secret := target = false ∧ showCause = false ∧ finalAction = false
    close ∧ ¬secret ↔ docket = false ∧ insufficient = true ∧ (target = true ∨ showCause = true ∨ finalAction = true) := by
  dsimp only
  grind

--@ 10400 10401 10404 | 迁址无转寄拟送达后，签字回复虽距实际知悉未逾21日却超过法定起算可成独立处分事由 | 已采用拟制，无法定豁免，调查中已书面要求，排内容不完整等事由
theorem responseGround (attempt learned reply : Nat) (signature : Bool) :
    let timely := signature = true ∧ reply≤attempt+21
    attempt≤learned → learned≤reply → (¬timely ∧ reply≤learned+21 ∧ signature = true ↔ signature = true ∧ attempt+22≤reply ∧ reply≤learned+21) := by
  dsimp only
  grind

--@ 10401 10400 | 外州受保护处分不作执照处分事由时，独立违反书面答复义务仍须分开审查 | 外州处分唯一服务原因，合规性外给；有权要求答复，排特权、延期与其他法律保护，非借故变相处分
theorem protectedResponse (days : Nat) (eligible lawful proper signedResponse : Bool) :
    let bar := eligible = true ∧ lawful = true ∧ proper = true
    let procedural := 21<days ∨ signedResponse = false
    bar ∧ procedural ↔ eligible = true ∧ lawful = true ∧ proper = true ∧ (days≤21 → signedResponse = false) := by
  dsimp only
  grind

--@ 10427 | 三频均15分贝的单耳门槛不同于逐频择耳，交错满足会误触发告知 | 仅核500、1000、2000赫兹，第三频两耳固定达标，差额输入为非负，未推治疗
theorem splitEars (leftLow rightLow leftMid rightMid : Nat) :
    let mixed := 15≤max leftLow rightLow ∧ 15≤max leftMid rightMid
    let ear := (15≤leftLow ∧ 15≤leftMid) ∨ (15≤rightLow ∧ 15≤rightMid)
    mixed ∧ ¬ear ↔ (15≤leftLow ∧ rightLow<15 ∧ leftMid<15 ∧ 15≤rightMid) ∨ (leftLow<15 ∧ 15≤rightLow ∧ 15≤leftMid ∧ rightMid<15) := by
  dsimp only
  grind

--@ 10501 10507 | 灌注服务仅循协议路径，协议每年更新也不能替代授权调阅时即时提交 | 协议开发主体、内容与机构批准均具，明确有权请求，未遵循即触及一般规章事由，不推处分
theorem protocolBreak (updated requested available : Bool) :
    let compliant := updated = true ∧ (requested = true → available = true)
    let ground := ¬compliant
    updated = true → (ground ↔ requested = true ∧ available = false) := by
  dsimp only
  grind

--@ 10505 10506 10508 10510 | 获授权职员调查后，证据不足、未立正式案件可结案兼发无认定忠告；另获新证可重开 | 已选结案和忠告，单一证据不足事由，先于立案，不套正式审理后的重开例外
theorem preDocketLetter (staff docket lacking chosen fresh : Bool) :
    let closed := staff = true ∧ docket = false ∧ lacking = true
    let notice := closed ∧ chosen = true
    let reopen := closed ∧ fresh = true
    notice ∧ ¬reopen ↔ staff = true ∧ docket = false ∧ lacking = true ∧ chosen = true ∧ fresh = false := by
  dsimp only
  grind

--@ 10520 10521 10522 | 政府课程仍须切合职业能力，文件齐而学分不足与文件不足各可妨碍续证，书面困难请求本身不豁免 | 营养执照，仅剩一门，政府主办，不符无其他认可，抽核已请求，不能按期者已满足困难事由，无批准展期
theorem dietCourse (relevant government records writing granted : Bool) :
    let credit := relevant = true ∧ government = true
    let relief := writing = true ∧ granted = true
    let risk := ¬relief ∧ (¬credit ∨ records = false)
    writing = true → granted = false → government = true → (risk ↔ relevant = false ∨ records = false) := by
  dsimp only
  grind

--@ 10534 10536 | 处分年日前60日通常考虑申请，答复期自寄出算，同日行动欲兼顾两者先取较早上限 | 周年距发信≥60日，无特殊约定，假定普通会议可排且书面申请当日即议，限必要时点
theorem twoSubmissions (anniversary mail actionTime : Nat) :
    let meeting := actionTime+60≤anniversary
    let response := actionTime≤mail+30
    60≤anniversary → (meeting ∧ response ↔ actionTime≤min (anniversary-60) (mail+30)) := by
  dsimp only
  grind

--@ 10535 10533 | 性相关犯罪不争辩答辩在品行认定中亦算定罪，只看终局裁判会漏 | 同一罪型分别看初申请品行和续期新事件，续证对定罪用同一词义作解释前提，排其他认罪
theorem pleas (judgment plea noContest sinceFirst : Bool) :
    let conduct := judgment = true ∨ plea = true ∨ noContest = true
    let renewalFail := sinceFirst = true ∧ conduct
    renewalFail ∧ judgment = false ↔ sinceFirst = true ∧ (plea = true ∨ noContest = true) ∧ judgment = false := by
  dsimp only
  grind

--@ 10541 10542 | 两期内可抽审，已批准课程的内容或授课人修改未事先报送触发撤课 | 期间1或2为此前两个期间，修改在开课前已知，排其他违规；撤课程与个人学分另论
theorem courseAudit (period : Nat) (changedTopic changedTeacher prior : Bool) :
    let audit := 1≤period ∧ period≤2
    let revoke := (changedTopic = true ∨ changedTeacher = true) ∧ prior = false
    audit ∧ revoke ↔ (period=1 ∨ period=2) ∧ (changedTopic = false → changedTeacher = true) ∧ prior = false := by
  dsimp only
  grind

--@ 10543 10544 | 原一期间豁免到期后另可连请一次，否决后21日内上诉不自动取得继续执业许可 | 符合困难条件，届满已获连续豁免次数，信函与请求分别提出，许可另裁，收悉日零
theorem appealPractice (prior days : Nat) (request allowance : Bool) :
    let eligible := prior=1
    let timely := days≤21
    let interim := timely ∧ request = true ∧ allowance = true
    eligible ∧ timely ∧ ¬interim ↔ prior=1 ∧ days<22 ∧ (request = false ∨ allowance = false) := by
  dsimp only
  grind

--@ 10545 10546 | 监护人书面放弃陪同不代替事先书面准许或继续尊重客户拒绝 | 仅未满18，其他知情同意已具，陪同为负责成人，放弃限书面
theorem minorConsent (age : Nat) (permission adult waiver refusal : Bool) :
    let allowed := permission = true ∧ (adult = true ∨ waiver = true) ∧ refusal = false
    age<18 → waiver = true → (¬allowed ↔ permission = false ∨ refusal = true) := by
  dsimp only
  grind

--@ 10550 10552 | 同址两人联合开业，独立实体例外影响多师执照，周年以后续期转补办 | 非流动营业及无其他例外，现有多师证、业权地点不变，过期仅可请求恢复
theorem jointOffice (therapists day anniversary : Nat) (separate : Bool) :
    let multiple := 2≤therapists ∧ separate = false
    let renewal := day≤anniversary
    multiple ∧ ¬renewal ↔ 1<therapists ∧ separate = false ∧ anniversary+1≤day := by
  dsimp only
  grind

--@ 10553 10546 | 末次就诊未成年人均受书面许可要求，其中未满11岁者需保留超过七年 | 末次接诊恰生日，18岁与7周年比，保留至较晚者，不涉及泄露
theorem minorityArchive (age : Nat) :
    let retention := max 7 (18-age)
    let minor := age<18
    (minor ∧ 7<retention ↔ age<11) ∧ (11≤age → retention=7) := by
  dsimp only
  grind

--@ 10554 10555 10556 | 纯外出营业的登记地仍可无预告检查，立即开放档案与另索副本区分，阻挠可及机构 | 营业时间检查合规，合规官已指定，已请求查阅，仅在构成阻挠有另行认定时计该事由
theorem mobileRecords (business access requested copies obstruct : Bool) :
    let deficient := business = true ∧ (access = false ∨ (requested = true ∧ copies = false))
    let ground := deficient ∧ obstruct = true
    access = true → (ground ↔ business = true ∧ requested = true ∧ copies = false ∧ obstruct = true) := by
  dsimp only
  grind

--@ 10533 10539 | 生日月28日同日交续证申请不合事前，初次申请费及许可费均不退，误退其中一项可低估既付金额 | 后续年同月，无提交送达差，正额两项前付，不断言续期另收逾费
theorem birthdayFee (day application basic : Nat) :
    let timely := day<28
    let actual := application+basic
    let refundMistake := basic
    application>0 → (¬timely ∧ day≤28 ∧ actual>refundMistake ↔ day=28) ∧ actual-refundMistake=application := by
  dsimp only
  grind

--@ 10601 10602 10604 | 证书足以通过称谓门槛，不能跨入另需专业执照服务，请求查验证件另生义务 | 当前证、核准称号，除此外无其他证与例外，按专业服务确需执照输入
theorem chwBoundaries (certificate professional inspection proof : Bool) :
    let title := certificate = true
    let service := title ∧ professional = false
    let fail := certificate = true ∧ inspection = true ∧ proof = false
    title ∧ ¬service ∧ fail ↔ certificate = true ∧ professional = true ∧ inspection = true ∧ proof = false := by
  dsimp only
  grind

--@ 10607 10612 | 从五周年翌日至明列终止日期，四千小时但无认可培训才会区分两个时间读法 | 取2018年6月29后至2023年底，日期编码YYYYMMDD，十年内十能力具足，5.02仅限培训路线，非裁判
theorem cutoffWindow (date hours : Nat) (completed approved : Bool) :
    let regular := completed = true ∧ approved = true ∧ 2000≤hours
    let literal := regular ∨ (date≤20230731 ∧ 4000≤hours)
    let shortTerm := regular ∨ (date≤20230629 ∧ 4000≤hours)
    literal ∧ ¬shortTerm ↔ 20230629<date ∧ date≤20230731 ∧ 4000≤hours ∧ (completed = false ∨ approved = false) := by
  dsimp only
  grind

--@ 10607 | 若后句按每项须三人肯定读，相较至少一人读法，精确增量是两项均有人但至少一项不满三 | 恰三名无亲属或客户关系的合格推荐人，各肯定前八项，末两项胜任者人数输入
theorem perCompetency (ninth tenth : Nat) :
    let cover := 1≤ninth ∧ 1≤tenth
    let strict := 3≤ninth ∧ 3≤tenth
    ninth≤3 → tenth≤3 → (cover ∧ ¬strict ↔ 0<ninth ∧ 0<tenth ∧ ninth+tenth≤5) := by
  dsimp only
  grind

--@ 10609 10617 | 首周期培训距发证12月内免15小时，不补不完整表；超过12月则不能据此免 | 培训完成在发证前，按周年日整月，最近24月合格时数，当前证书，排期间争议
theorem firstRenewal (delay hours : Nat) (first completeForm : Bool) :
    let education := hours≥15 ∨ (first = true ∧ delay≤12)
    let processable := education ∧ completeForm = true
    hours<15 → (processable ↔ completeForm = true ∧ first = true ∧ delay≤12) := by
  dsimp only
  grind

--@ 10610 10623 10624 | 退休证书接受与永久交回的法律后果不同，退休仍自称并按认证身份执业可构成独立事由 | 认证退休已准，为非处分，另一分支委员会已接受永久交回解决投诉，排同时发生
theorem retiredCertificate (retired practice title surrender : Bool) :
    let misconduct := retired = true ∧ practice = true
    let improper := retired = true ∧ title = true
    let discipline := surrender = true
    misconduct ∧ improper ∧ ¬discipline ↔ retired = true ∧ practice = true ∧ title = true ∧ surrender = false := by
  dsimp only
  grind

--@ 10612 10614 10615 | 十月一日未按时提交、无因无延期可警告；警告满一年整尚不足撤回，但法院认定歧视可独立触发 | 已实际分配警告，以通知中生效日计足月同日，复评不符，司法认定主体适格，排其余理由
theorem warningWithdrawal (months : Nat) (late cause deferred discrimination : Bool) :
    let warning := late = true ∧ cause = false ∧ deferred = false
    let withdraw := 12<months ∨ discrimination = true
    months=12 → (warning ∧ withdraw ↔ late = true ∧ cause = false ∧ deferred = false ∧ discrimination = true) := by
  dsimp only
  grind

--@ 10622 10623 10626 | 拟制收悉后迟交签名回复与无因不答处分条件分开，不能只按时间推出处分 | 已请求答复，实际逾时，非豁免，委员会采失址拟制，限未及时答复且无因这一事由，排文件遗漏
theorem causeInDelay (attempt response : Nat) (badAddress cause : Bool) :
    let late := badAddress = true ∧ attempt+21<response
    let ground := late ∧ cause = false
    late ∧ ¬ground ↔ badAddress = true ∧ attempt+22≤response ∧ cause = true := by
  dsimp only
  grind

--@ 10607 | 加逐项至少一名胜任者后，任意两行均能扩展，但三行同漏第九项不能；若前两人同漏第九则第三人必评该项 | 恰三位合格推荐人，各肯定前八，末两项各为胜任或未评价；只看前两句，排后句强读，三行可置换
theorem pairProjection (aNine aTen bNine bTen : Bool) :
    let good := fun (cNine cTen : Bool) => (aNine = true ∨ bNine = true ∨ cNine = true) ∧ (aTen = true ∨ bTen = true ∨ cTen = true)
    (∃ cNine cTen, good cNine cTen) ∧ ((∀ cNine cTen, good cNine cTen → cNine = true) ↔ aNine = false ∧ bNine = false) := by
  dsimp only
  exact ⟨⟨true, true, by simp⟩, by simp [Bool.forall_bool] <;> grind⟩

--@ 10631 10639 | 其他持证人依法在原范围内从事某行为，不等于可使用ND称谓或依自然疗法证引针灸 | 只有他证，无自然疗法证，排联邦受雇等其他例外，针灸是否在他证范围外给
theorem differentProfession (other inScope namedND acupuncture : Bool) :
    let excepted := other = true ∧ inScope = true
    let titleViolation := namedND = true
    let beyond := acupuncture = true
    excepted ∧ titleViolation ∧ beyond ↔ acupuncture = true ∧ namedND = true ∧ ¬(other = false ∨ inScope = false) := by
  dsimp only
  grind

--@ 10632 10633 | 认可本土项目临床满1200且通过考试，授权核实与正式学历记录仍是独立门槛 | 满18品行及学士合格，临床为毕业前，申请其余材料齐，NPLEX为指定考试，排境外替代
theorem nplexProof (clinical : Nat) (passed authorization transcript : Bool) :
    let merit := 1200≤clinical ∧ passed = true
    let packet := authorization = true ∧ transcript = true
    merit ∧ ¬packet ↔ 1199<clinical ∧ passed = true ∧ (authorization = false ∨ transcript = false) := by
  dsimp only
  grind

--@ 10635 10646 10647 | 失效两年内恢复所需50学分，只靠录播与文献不能凑足，至少另25分 | 核准额度全给，整分，无重复，证明含签字及必填项，排费用、豁免和非学分条件
theorem expireEducation (videos articles other : Nat) (signedByProvider : Bool) :
    let ceiling := min 20 videos+min 5 articles
    let valid := signedByProvider = true ∧ 50≤ceiling+other
    (valid → 25≤other) ∧ (other=25 → (valid ↔ signedByProvider = true ∧ 20≤videos ∧ 5≤articles)) := by
  dsimp only
  grind

--@ 10643 10648 10649 | 失能恰一年不能单靠列明残障例外；仅提出豁免未批准不替代续证学分 | 按月周年，只有该理由，已查有学分不足证据，未获修改，其他学分及佐证另核
theorem disabilityWaiver (months : Nat) (written granted lacking : Bool) :
    let candidate := written = true ∧ 12<months
    let deficit := lacking = true ∧ ¬(candidate ∧ granted = true)
    let notification := deficit
    lacking = true → (notification ↔ written = false ∨ months≤12 ∨ granted = false) := by
  dsimp only
  grind

--@ 10636 10652 | 虽有永久退出意向但尚受纪律条件约束仍不能申请退休，获准退休后执业又是处分事由 | 区分申请时与后续状态，公共利益另审，排交回、暂停撤销
theorem retirementRestrictions (intent conditions granted practicing : Bool) :
    let petition := intent = true ∧ conditions = false
    let exposure := granted = true ∧ practicing = true
    (intent = true ∧ ¬petition ↔ intent = true ∧ conditions = true) ∧ (granted = true → (exposure ↔ practicing = true)) := by
  dsimp only
  grind

--@ 10654 10655 | 一等邮件加24小时送件与命令收悉生效并行，不从寄出日自动停业 | 选私人可比递送作为第二路，委员会选择以记录地址实际投递拟收悉，排更早收悉、失败及解除
theorem orderReceipt (delivery issue arrival review : Nat) (firstClass : Bool) :
    let sending := firstClass = true ∧ delivery≤24
    let effective := arrival≤review
    issue≤review → (sending ∧ ¬effective ↔ firstClass = true ∧ delivery≤24 ∧ issue≤review ∧ review<arrival) := by
  dsimp only
  grind

--@ 10650 10652 10653 | 职员登记案件与终局命令分开，漏必要记录与篡改任一可形成听证认定 | 仅普通正式程序，已认定事实为变量，授权职员路径，排非纪律处理
theorem recordFinding (staff altered omitted hearing adopted : Bool) :
    let entry := staff = true ∧ (altered = true ∨ omitted = true)
    let finalGate := entry ∧ hearing = true ∧ adopted = true
    hearing = true → (entry ∧ ¬finalGate ↔ staff = true ∧ (altered = false → omitted = true) ∧ adopted = false) := by
  dsimp only
  grind

--@ 10637 10660 | 永久离州通知三十日与同日不争辩答辩报告一周并行；另有医院权限限制上诉中仍按三十日 | 同日发生，均向委员会同日按要求报，排4.03(3)更早期限，按七自然日
theorem twoReportsOnMove (days : Nat) (appeal : Bool) :
    let move := days≤30
    let plea := days≤7
    let privileges := days≤30
    appeal = true → (move ∧ privileges ∧ ¬plea ↔ 8≤days ∧ days≤30) := by
  dsimp only
  grind

--@ 10657 | 残障人士受虐合理怀疑触发立即口头与48小时书面，书面不能补迟报口头 | 已核法定身份、合理怀疑及正确收件机关，口头可令他人为之
theorem immediateReports (hours : Nat) (direct caused : Bool) :
    let verbal := direct = true ∨ caused = true
    let written := hours≤48
    (written ∧ ¬verbal ↔ hours<49 ∧ direct = false ∧ caused = false) ∧ (verbal ∧ ¬written → 49≤hours) := by
  dsimp only
  grind

--@ 10659 | 院内产并立即入院与院外产未立即入院，二至十日同日提交时只有后一时限通过 | 分开医院负责人和出生地书记官，排移送措辞争议，仅整数日同钟点，限已合法参与记录报告
theorem birthReport (days : Nat) :
    let inpatient := days*24≤24
    let home := days≤10
    home ∧ ¬inpatient ↔ 2≤days ∧ days<11 := by
  dsimp only
  grind

--@ 8082 8083 8084 8085 | 预包消费品仅在外侧标明不足，非消费品的外侧标识不受同一主面平行要求，不单售内衬排除 | 销售前已装为适售单元，个人正常消费定义符合与否外给，身份无歧义，仅比3.04和3.05
theorem panelDifferences (inner consumer exterior principal parallel : Bool) :
    let scopeGate := inner = false
    let plain := scopeGate ∧ exterior = true
    let precise := plain ∧ (consumer = true → principal = true ∧ parallel = true)
    plain ∧ ¬precise ↔ inner = false ∧ consumer = true ∧ exterior = true ∧ (principal = false ∨ parallel = false) := by
  dsimp only
  grind

--@ 8086 8088 8090 | 异地售非消费包装可依准确充分的既成习惯单位标量，但地址和清晰英文要求并存 | 标签开发早于1968年7月或邮编已具，目录含街址时可省，外侧标量，排其他豁免
theorem tradeUnits (usual traditional directory street english : Bool) :
    let label := (usual = true ∨ traditional = true) ∧ (directory = true ∨ street = true) ∧ english = true
    usual = false → street = false → (label ↔ traditional = true ∧ directory = true ∧ english = true) := by
  dsimp only
  grind

--@ 8089 8092 | 零售时随机重包装的三项信息合列可免底部30%定位；只列单价不够 | 非圆柱，所有声明显著，主面区域按自底部最高点百分比录入，不涉及异地包装前阶段
theorem randomPackage (highest : Nat) (netWeight unitPrice totalPrice : Bool) :
    let small := netWeight = true ∧ unitPrice = true ∧ totalPrice = true
    let ordinary := highest≤30
    let allowed := small ∨ ordinary
    30<highest → unitPrice = true → (allowed ↔ netWeight = true ∧ totalPrice = true) := by
  dsimp only
  grind

--@ 8091 8093 | 按指示可排出的推进剂计入净重，单件短缺不合理时另一件盈余不能补救 | 同批两件同宣告量，误差仅不可避免的包装偏差，第二件无短缺，判断是否不合理外给
theorem pairedQuantity (declared base propellant second : Nat) (unreasonable : Bool) :
    let first := base+propellant
    let average := 2*declared≤first+second
    let allowed := average ∧ unreasonable = false
    second≥declared → (average ∧ ¬allowed ↔ 2*declared≤base+propellant+second ∧ unreasonable = true) := by
  dsimp only
  grind

--@ 8103 8104 | 已过对应公务员考试有文件方可酌免资格考试，补件超90日停止考虑 | 只缺公务员证明，通知收悉起，限申请补件处理与考试例外
theorem civilService (days : Nat) (passed evidence : Bool) :
    let complete := evidence = true ∧ days≤90
    let exceptionGate := passed = true ∧ complete
    passed = true → (¬exceptionGate ↔ evidence = false ∨ 91≤days) := by
  dsimp only
  grind

--@ 8105 8106 | 1999年特定在职受训者的过渡期限取较晚，普通新人从事前须获认证，听证及多数另核 | 5月14日同周年，资格证与专项分开；不在过渡期限内套用提前违规推定
theorem earlierInspectors (qualification certified firstWork yes members : Nat) (heard : Bool) :
    let timely := certified≤max (qualification+1) 2002
    let precondition := certified<firstWork
    let vote := heard = true ∧ members<2*yes
    timely ∧ ¬precondition ∧ vote ↔ firstWork≤certified ∧ (certified≤qualification+1 ∨ certified≤2002) ∧ heard = true ∧ members<2*yes := by
  dsimp only
  grind

--@ 8107 8108 | 初次出版一书一章各9、5学时，另6至15学时时恰区分两档，正好十年两句均未指派 | 双年周期合格独立出版，整年经验，不外推十年时实务标准
theorem chapterThreshold (years other : Nat) :
    let hours := 9+5+other
    let early := years<10
    let senior := 10<years
    ((20≤hours ∧ hours<30) ↔ 6≤other ∧ other≤15) ∧ (¬early ∧ ¬senior ↔ years=10) := by
  dsimp only
  grind

--@ 8107 8109 | 机构保留不足四年不能认课，善意学员另有一年补正和补课后60日证明双限 | 委员会已因机构记录不足否课，善意且替代课认可；周年末日外给，补课和举证日共用决定日原点
theorem failedCredit (years replacement deadline proof : Nat) :
    let defect := years<4
    let cures := replacement≤deadline ∧ proof≤replacement+60
    replacement≤proof → (defect ∧ ¬cures ↔ years≤3 ∧ (deadline<replacement ∨ 60<proof-replacement)) := by
  dsimp only
  grind

--@ 8101 8110 | 对公众可用面积恰3000即走大店，误计私用仓库仅在有秤小店跨线时改变张贴种类 | 普通商店非商场，小店面积也按销售面积，统一形制，客服区或无客服时出口张贴为一类
theorem salesArea (sales storage devices : Nat) :
    let actual := 3000≤sales ∨ devices=0
    let gross := 3000≤sales+storage ∨ devices=0
    gross ∧ ¬actual ↔ sales<3000 ∧ 3000≤sales+storage ∧ 0<devices := by
  dsimp only
  grind

--@ 8110 8111 8112 | 商场出口一处漏贴可同时涉及两商户，店内各自足额不能替代，个别获豁免可分离风险 | 两店各自独立，消费者可见，只有商场共同缺口，假定主管部门充分认定并已给特定店有效豁免，不推均罚
theorem sharedMall (exits posted : Nat) (waiveA waiveB : Bool) :
    let first := posted<exits ∧ waiveA = false
    let second := posted<exits ∧ waiveB = false
    (first ∧ ¬second ↔ posted<exits ∧ waiveA = false ∧ waiveB = true) ∧ (waiveA=waiveB → (first ↔ second)) := by
  dsimp only
  grind

--@ 8110 8111 | 普通大店无客服时出口覆盖不全，百元以上至五百仅在再犯罚款分支落入上限 | 不含商场、替代方案与民事传票；按有效合规出口去重，不推裁量金额
theorem exitFines (exits posted amount prior : Nat) :
    let violation := posted<exits
    let ceiling := if prior=0 then 100 else 500
    100<amount → (violation ∧ amount≤ceiling ↔ posted<exits ∧ 0<prior ∧ amount≤500) := by
  dsimp only
  grind

--@ 8222 8249 | 允许的东道市镇实物捐赠虽独立于政治捐款定义，阶段二仍须兼报委员会及书记官 | 编码YYYYMMDD，处在申请人同一阶段二受理日期前至当日，市镇雇员资格及许可已核，限首报
theorem contributionsWindow (date filed : Nat) (host municipal allowed : Bool) :
    let community := municipal = true ∧ allowed = true
    let both := community ∧ host = true ∧ 20130115≤date ∧ date≤filed
    date≤filed → (community ∧ ¬both ↔ municipal = true ∧ allowed = true ∧ (host = false ∨ date≤20130114)) := by
  dsimp only
  grind

--@ 8248 8249 | 同时作为需披露者与受限人的候选人向本人竞选捐助，不触及本条禁付仍有披露门槛 | 已确属政治捐助，受领人是本州候选人，阶段一当日或此前，排其他法和后续披露，禁止主体另已判
theorem campaignSelf (date filed : Nat) (ownCandidate qualifying : Bool) :
    let ban := ownCandidate = false
    let report := qualifying = true ∧ 20111122≤date ∧ date≤filed
    report ∧ ¬ban ↔ ownCandidate = true ∧ qualifying = true ∧ date≤filed ∧ 20111121<date := by
  dsimp only
  grind

--@ 8297 8298 | RFA第二阶段新公司尚无历史不能据此省控制实体五年交易独立审计资料；纸本两份不代电子本 | 单一主要控制运营人且无独立事业单位，审计历史按既往表现解释，份数恰依列明提交，其他附件齐
theorem newEntityAudit (paper digital : Nat) (newCompany parentAudit : Bool) :
    let copies := paper=2 ∧ digital=1
    let history := newCompany = true → parentAudit = true
    copies ∧ ¬history ↔ paper=2 ∧ digital=1 ∧ newCompany = true ∧ parentAudit = false := by
  dsimp only
  grind

--@ 8466 | 具固定递增率且特定结果派奖的桌面累积奖只需存在一个即要求内控制度另列规定协议 | 只统计同时符合两项的奖，分两桌，排其他设备因素
theorem progressiveControl (first second : Nat) (protocol : Bool) :
    let added := 1≤first+second
    let missing := added ∧ protocol = false
    missing ↔ (0<first ∨ 0<second) ∧ protocol = false := by
  dsimp only
  grind

--@ 14249 14251 14258 | 非水储罐总量严格超一万加仑，提前三十日申请仍不能代替安装前许可 | 合规地上罐，排开放式例外，另列油水分离器；罚则仅风险
theorem installationTiming (capacity lead : Nat) (water separator permit : Bool) :
    let coverage := 10000<capacity ∧ water = false ∧ separator = false
    let early := 30≤lead
    let exposure := coverage ∧ permit = false
    early ∧ exposure ↔ 10001≤capacity ∧ 30≤lead ∧ water = false ∧ separator = false ∧ permit = false := by
  dsimp only
  grind

--@ 14250 14253 | 停用整60个月尚未达废弃定义，即时书面报告仍可由发现重大环境风险触发 | 罐仍属规章，已知危险情况，消防主管与州官判定分别输入，不从风险推两人已决定
theorem idleTank (months : Nat) (chief marshal life environment : Bool) :
    let abandoned := 60<months ∧ chief = true ∧ marshal = true
    let report := life = true ∨ environment = true
    environment = true → (report ∧ ¬abandoned ↔ months≤60 ∨ chief = false ∨ marshal = false) := by
  dsimp only
  grind

--@ 14252 14254 | 拆除后五年内仍须存档，另持许可证的运营者在通常营业时视为同意查阅，异址须可及时取阅 | 同设施另有在用罐，现场或异址二选一，合规检查，完整周年，不推五年后可销毁
theorem inspectionFile (years : Nat) (onSite readily regular : Bool) :
    let keep := years<5
    let entry := regular = true
    let location := onSite = true ∨ readily = true
    entry ∧ keep ∧ ¬location ↔ regular = true ∧ years≤4 ∧ onSite = false ∧ readily = false := by
  dsimp only
  grind

--@ 14255 14256 | 监管义务不合规可进入通常暂停，另有紧急先停，两种收悉后申请听证均以十四日为限 | 普通联邦州法中的相关适用规定确属本条义务，紧急另案有合理即时威胁，两案均已暂停并书面请求
theorem permitHearing (ordinary emergency : Nat) (violation danger : Bool) :
    let first := violation = true ∧ ordinary≤14
    let second := danger = true ∧ emergency≤14
    violation = true → danger = true → (first ∧ ¬second ↔ ordinary<15 ∧ 15≤emergency) := by
  dsimp only
  grind

--@ 14348 14350 | 跨库交换的州法一致认定与联邦备忘录不能替代机构查阅书面协定和个人获授权 | 限机构计算机直接查阅，机构已具资格，联邦州法其余满足，授权签署另判
theorem distinctChannels (consistent memo written agencySign directorSign : Bool) :
    let exchange := consistent = true ∧ memo = true
    let agreement := written = true ∧ agencySign = true ∧ directorSign = true
    exchange ∧ ¬agreement ↔ consistent = true ∧ memo = true ∧ (written = false ∨ agencySign = false ∨ directorSign = false) := by
  dsimp only
  grind

--@ 14350 | 被告就被控案件的辩护查阅与质量控制的去标识要求不能混同 | 仅两种披露路径，其他州和联邦条件齐，不扩至他案及全面开放数据库
theorem caseDefense (defendant sameCase removed quality : Bool) :
    let defense := defendant = true ∧ sameCase = true
    let research := removed = true ∧ quality = true
    defense ∧ ¬research ∧ quality = true ↔ defendant = true ∧ sameCase = true ∧ removed = false ∧ quality = true := by
  dsimp only
  grind

--@ 14344 14345 14346 | 州库定罪资料必须进入已定罪人索引，法证索引依案件来源和政策可选，不入后者不是同一种遗漏 | 分别两条，前者额外要求22E第三节适格，第二条仅含现场资料，排其他类型
theorem offenderVsForensic (convicted eligible crimeScene policy stored : Bool) :
    let mandated := convicted = true ∧ eligible = true
    let optional := crimeScene = true ∧ policy = true
    mandated ∧ ¬optional ∧ stored = false ↔ convicted = true ∧ eligible = true ∧ stored = false ∧ (crimeScene = false ∨ policy = false) := by
  dsimp only
  grind

--@ 14161 14165 14169 | 本州两方普通买卖均须七日内报告，一人及时仍可能另一遗漏；已在旧系统登记交易另排 | 只看19章交易报告，排明文豁免，自交易日计延迟，已存档指该笔交易不是物
theorem bothParties (first second : Nat) (inState priorRecord : Bool) :
    let covered := inState = true ∧ priorRecord = false
    let breach := covered ∧ 7<max first second
    covered ∧ min first second≤7 ∧ breach ↔ inState = true ∧ priorRecord = false ∧ ((first≤7 ∧ 7<second) ∨ (second≤7 ∧ 7<first)) := by
  dsimp only
  grind

--@ 14166 14170 | 误从遗失日而非知悉日起七日可多报逾期风险，完全未报告触发另向法条转引 | 所有人依法适用，已报告者仅比较期限，不作刑责定性，法条适用另核
theorem ownerKnowledge (lost learned report : Nat) (filed : Bool) :
    let timely := filed = true ∧ report≤learned+7
    let mistaken := filed = true ∧ report≤lost+7
    let omission := filed = false
    lost≤learned → learned≤report → ((timely ∧ ¬mistaken ↔ filed = true ∧ lost+8≤report ∧ report≤learned+7) ∧ (omission → ¬timely)) := by
  dsimp only
  grind

--@ 14192 14203 | 本州既有编号在履行记录与登记条件时免再申请，不能将编号反推免登记 | 固定合法持有且无其余除外，按20.12(7)正文条件，异号转引不自动修正
theorem separateScope (inState existing recorded registered : Bool) :
    let process := inState = true ∧ ¬(existing = true ∧ recorded = true ∧ registered = true)
    inState = true → existing = true → (process ↔ recorded = false ∨ registered = false) := by
  dsimp only
  grind

--@ 14359 | 州警或第五谈判单位州雇员的私人律师费才在该身份范围，民权侵犯指控与故意侵权是替代事由 | 已满足258章9A其他前提，限适用域，不推当然支付
theorem privateCosts (police unitFive tort civilRights privateFee : Bool) :
    let scopeGate := (police = true ∨ unitFive = true) ∧ (tort = true ∨ civilRights = true) ∧ privateFee = true
    tort = false → police = false → (scopeGate ↔ unitFive = true ∧ civilRights = true ∧ privateFee = true) := by
  dsimp only
  grind

--@ 14163 14167 14168 | 具设备网络、账号、接受条款仍不能替代声明和姓名、地址资料 | 单人登记两项身份信息取已备数，其他法定资料齐，声明含资格及非禁止身份
theorem registerAccess (identity : Nat) (network device account terms sworn : Bool) :
    let technical := network = true ∧ device = true
    let formal := account = true ∧ terms = true ∧ sworn = true ∧ identity=2
    technical ∧ ¬formal ↔ network = true ∧ device = true ∧ (account = false ∨ terms = false ∨ sworn = false ∨ identity≠2) := by
  dsimp only
  grind

--@ 14371 14372 | 通过后发资格卡且转副本原机构，未通过须双通知；未配退休证或已过12月不全 | 限指定教官和州格式，按完整月龄，同日周年端点另定，非联邦法独立结论
theorem dualCredential (age : Nat) (passed copyReady colonel agency retirementCard : Bool) :
    let report := (passed = true ∧ copyReady = true) ∨ (passed = false ∧ colonel = true ∧ agency = true)
    let pairing := passed = true ∧ retirementCard = true ∧ age<12
    report ∧ ¬pairing ↔ (passed = true ∧ copyReady = true ∧ (retirementCard = false ∨ age≥12)) ∨ (passed = false ∧ colonel = true ∧ agency = true) := by
  dsimp only
  grind

--@ 14229 14230 14231 | 名单纳入请求自新一版取代旧版时90日，误从旧版算会缩窄，按时收件后45日通知，两段共至多135日 | 限列入申请，有明确证据且仅竞赛用途，书面齐，收件与申请同日，通知认证邮件，实际出版日各外给
theorem publicationPetition (previous current filed answered : Nat) (exclusive proven : Bool) :
    let target := exclusive = true ∧ proven = true
    let gate := target ∧ filed≤current+90 ∧ answered≤filed+45
    let obsolete := filed≤previous+90
    previous<current → current≤filed → filed≤answered → ((gate → answered≤current+135) ∧ (gate ∧ ¬obsolete ↔ target ∧ previous+91≤filed ∧ filed≤current+90 ∧ answered≤filed+45)) := by
  dsimp only
  grind

--@ 14101 14102 14104 | 任职不足十年的因公失能者经本机关认定且已过试用期，仍可要求原单位发退休证；未取得前不得进入该教官资格路径 | 仅州卡文本，合格定义其他条件含近期标准皆已满足，无其他合格前雇主，排联邦另途
theorem retiredBadge (years : Nat) (probation disability delivered goodStanding relevantAgency : Bool) :
    let qualify := goodStanding = true ∧ (years≥10 ∨ (probation = true ∧ disability = true))
    let issue := qualify ∧ relevantAgency = true
    let instructor := issue ∧ delivered = true
    years<10 → (issue ∧ ¬instructor ↔ goodStanding = true ∧ probation = true ∧ disability = true ∧ relevantAgency = true ∧ delivered = false) := by
  dsimp only
  grind

--@ 14194 14195 14197 14198 | 提交与核验分离，网络账户齐备不等于证照状态已验证，核发亦非合法性判断 | 限行政记录，三类现行资格均由机关电子核实，20.05已遵守，排其他资格，不涉及制作、使用或技术细节
theorem portalNotification (connection device account ltc fid dealer : Bool) :
    let access := connection = true ∧ device = true ∧ account = true
    let verified := ltc = true ∨ fid = true ∨ dealer = true
    let notified := access ∧ verified
    access ∧ ¬notified ↔ connection = true ∧ device = true ∧ account = true ∧ ltc = false ∧ fid = false ∧ dealer = false := by
  dsimp only
  grind

--@ 14235 14236 14237 | 大学警务亦须保存每位获授权人员两项政策收阅记录，个人书面确认与机关保存可不同 | 两名获授权大学警察执勤，POST等资质另齐，已制定两政策，按人且逐政策去重
theorem receiptMatrix (force device officers : Nat) (university : Bool) :
    let complete := force=2 ∧ device=2
    let individual := university = true ∧ officers=2
    force≤2 → device≤2 → (individual ∧ ¬complete ↔ university = true ∧ officers=2 ∧ force+device<4) := by
  dsimp only
  grind

--@ 14521 14522 14536 | 可不用缠带不免主助手备纱布与备用护齿，赛者另须个人适配护齿 | 只比已备指定物与有缠带时见证，排其他器材条件，亲自见证可由对方放弃
theorem optionalWrap (bandages witnessed gauze extra fitted : Bool) :
    let wrapGate := bandages = false ∨ witnessed = true
    let kit := gauze = true ∧ extra = true
    let personal := fitted = true
    bandages = false → (wrapGate ∧ kit ∧ personal ↔ gauze = true ∧ extra = true ∧ fitted = true) := by
  dsimp only
  grind

--@ 14526 14527 14528 | 称重命令下拳击与综合项目同名蝇量级重叠在108磅以上至112磅 | 仅按整磅表核名，奉命称重或指定医师检查，不涉及准赛裁量
theorem classificationOrder (pounds : Nat) (weigh doctor : Bool) :
    let appearance := weigh = true ∨ doctor = true
    let boxing := 108<pounds ∧ pounds≤112
    let mixed := pounds≤125
    appearance ∧ boxing ∧ mixed ↔ (weigh = false → doctor = true) ∧ 109≤pounds ∧ pounds≤112 := by
  dsimp only
  grind

--@ 14536 14537 | 两套服装单看均合格仍可因同色且未获同意受阻，禁饰品独立 | 只比较颜色和饰品，颜色编号相同意即同色，排其他规则
theorem jointColors (one two : Nat) (approved jewelryA jewelryB : Bool) :
    let individual := jewelryA = false ∧ jewelryB = false
    let joint := individual ∧ (one≠two ∨ approved = true)
    individual ∧ ¬joint ↔ one=two ∧ approved = false ∧ jewelryA = false ∧ jewelryB = false := by
  dsimp only
  grind

--@ 14545 14548 14549 14559 | 拳击场内未经许可者进入或一方有严重受伤风险可停，双方均有则必停 | 裁判负责伤情停赛判断，非其他人命令，排一边倒与其他强制停止事由，未决定比赛结果
theorem mandatoryStop (intruder first second referee : Bool) :
    let power := referee = true ∧ (intruder = true ∨ first = true ∨ second = true)
    let duty := referee = true ∧ first = true ∧ second = true
    power ∧ ¬duty ↔ referee = true ∧ ((intruder = true ∧ first = false ∧ second = false) ∨ first≠second) := by
  dsimp only
  grind

--@ 14546 14547 14560 14562 | 故意犯规致伤仍能继续时拳击专款与通则均扣二，综合项目仅扣一，拳击不得后轮补扣 | 职业赛，情节已由裁判认定，限继续比赛而未取消资格，排一般非伤情扣分
theorem deductionConsistency (current charged points : Nat) (boxing : Bool) :
    let ordinary := points=(if boxing = true then 2 else 1)
    let specific := points=2 ∧ charged=current
    ordinary ∧ ¬specific ↔ (boxing = false ∧ points=1) ∨ (boxing = true ∧ points=2 ∧ charged≠current) := by
  dsimp only
  grind

--@ 14546 14561 | 一般职业赛与拳击条款在职业拳击犯规的酌扣出场费上重合，最终处置属于委员会 | 仅比较犯规与项目、职业范围，非职业拳击不推确有报酬，不推实际扣款
theorem purseOverlap (pro boxing foul : Bool) :
    let common := pro = true ∧ foul = true
    let special := boxing = true ∧ foul = true
    boxing = true → (common ∧ special ↔ pro = true ∧ foul = true) ∧ (special ∧ ¬common ↔ pro = false ∧ foul = true) := by
  dsimp only
  grind

--@ 14552 | 落绳外且越台沿20秒和仅在台面绳外10秒导致的时间差，受助亦有不同 | 按裁判实际计时，不含暂停；仅限非助手非经纪人的外援
theorem edgeTiming (seconds : Nat) (help : Bool) :
    let overEdge := seconds≤20
    let platform := seconds≤10 ∧ help = false
    overEdge ∧ ¬platform ↔ seconds≤20 ∧ (11≤seconds ∨ help = true) := by
  dsimp only
  grind

--@ 14557 14558 14559 | 符合目标区域仍会因终场铃后行为或对手倒地构成须警告犯规 | 固定拳套部位满足，只比区域定义与两项独立时机禁令，排其他犯规
theorem legalAreaFoul (head torso afterBell down : Bool) :
    let geometry := head = true ∨ torso = true
    let foul := afterBell = true ∨ down = true
    geometry ∧ foul ↔ (head = false → torso = true) ∧ (down = false → afterBell = true) := by
  dsimp only
  grind

--@ 14563 | 意外犯规当轮立即终止，预定六轮与八轮结果分支差集恰第四轮 | 比较双方前六轮，排后续加重，评分路径须含终止轮；不决定胜方
theorem accidentalFourth (roundNum : Nat) :
    let shortNo := roundNum≤3
    let longNo := roundNum≤4
    1≤roundNum → roundNum≤6 → ((longNo ∧ ¬shortNo ↔ roundNum=4) ∧ (shortNo → longNo)) := by
  dsimp only
  grind

--@ 14564 14565 14566 14568 | 非足着地倒地，十前站起未被击又立刻倒下须接计；八前即使手套已擦仍不可复赛 | 裁判官方间隔，排回合结束，复赛仅核最低读秒和擦手套条件，非判可继续
theorem resumedCount (prior added : Nat) (floor wiped : Bool) :
    let count := prior+added
    let resumption := 8≤count ∧ wiped = true
    floor = true → prior<10 → count<10 → wiped = true → (¬resumption ↔ prior+added≤7) ∧ (8≤count → count=8 ∨ count=9) := by
  dsimp only
  grind

--@ 14550 14551 14567 | 拒绝响铃复赛通常判上轮技术击倒，委员会认为需调查时暂不决定；不诚实参赛被停仍需核TKO类型 | 已拒绝，不诚实由裁判另行认定停赛；非计分且非数足十才触发有胜者的强制TKO分类，排其他终结
theorem noDecision (investigation punitive dishonest scored counted : Bool) :
    let tko := investigation = false ∧ punitive = false
    let mayBar := dishonest = true
    let reserved := investigation = true ∨ punitive = true
    let mandatoryClass := tko ∧ scored = false ∧ counted = false
    (tko ↔ ¬reserved) ∧ (mayBar ∧ ¬tko ↔ dishonest = true ∧ (investigation = true ∨ punitive = true)) ∧ (tko → (mandatoryClass ↔ scored = false ∧ counted = false)) := by
  dsimp only
  grind

end MA.Protected68
#print axioms MA.Protected68.commonProjection
#print axioms MA.Protected68.otherActions
#print axioms MA.Protected68.finalityMatters
#print axioms MA.Protected68.convictionException
#print axioms MA.Protected68.scopeTitle
#print axioms MA.Protected68.differentLicense
#print axioms MA.Protected68.noInterimLicense
#print axioms MA.Protected68.noCarry
#print axioms MA.Protected68.twoPracticeBars
#print axioms MA.Protected68.formalAndAdvisory
#print axioms MA.Protected68.chairmanClock
#print axioms MA.Protected68.deemedAndActual
#print axioms MA.Protected68.suspensionOutcomes
#print axioms MA.Protected68.twoPublicChannels
#print axioms MA.Protected68.bachelorResidual
#print axioms MA.Protected68.practicumThreshold
#print axioms MA.Protected68.practicumWitness
#print axioms MA.Protected68.transitionGap
#print axioms MA.Protected68.independentSupervisor
#print axioms MA.Protected68.groupRestrictions
#print axioms MA.Protected68.unitsDiffer
#print axioms MA.Protected68.experienceContrast
#print axioms MA.Protected68.reciprocalShield
#print axioms MA.Protected68.monthlySupervision
#print axioms MA.Protected68.sponsorRecords
#print axioms MA.Protected68.pharmacyLimits
#print axioms MA.Protected68.writtenConsent
#print axioms MA.Protected68.individualVsFacility
#print axioms MA.Protected68.inspectionDifference
#print axioms MA.Protected68.minimumPermit
#print axioms MA.Protected68.travelingPermits
#print axioms MA.Protected68.renewalCollision
#print axioms MA.Protected68.equalStaffDifferentRole
#print axioms MA.Protected68.credentialAndDate
#print axioms MA.Protected68.localCredential
#print axioms MA.Protected68.reportingAndEmergency
#print axioms MA.Protected68.healthExam
#print axioms MA.Protected68.januaryWindow
#print axioms MA.Protected68.boardFractions
#print axioms MA.Protected68.relatedPractice
#print axioms MA.Protected68.publicRoll
#print axioms MA.Protected68.verySmall
#print axioms MA.Protected68.sanctionAfterInquiry
#print axioms MA.Protected68.firstCycle
#print axioms MA.Protected68.creditConversion
#print axioms MA.Protected68.retirementExposure
#print axioms MA.Protected68.agentCertificate
#print axioms MA.Protected68.followupLens
#print axioms MA.Protected68.industryFees
#print axioms MA.Protected68.changeOffice
#print axioms MA.Protected68.inspectBranch
#print axioms MA.Protected68.successorAd
#print axioms MA.Protected68.omissionsVote
#print axioms MA.Protected68.administratorPaths
#print axioms MA.Protected68.chairService
#print axioms MA.Protected68.industrialClasses
#print axioms MA.Protected68.sharedUnits
#print axioms MA.Protected68.twentyPointGap
#print axioms MA.Protected68.permitPriority
#print axioms MA.Protected68.industrialDelta
#print axioms MA.Protected68.originalPacket
#print axioms MA.Protected68.calendarEnd
#print axioms MA.Protected68.waiverFee
#print axioms MA.Protected68.painCredits
#print axioms MA.Protected68.studentScope
#print axioms MA.Protected68.refuseStudent
#print axioms MA.Protected68.analgesiaLimit
#print axioms MA.Protected68.misleadingAd
#print axioms MA.Protected68.facilityDocuments
#print axioms MA.Protected68.officesNotSanctions
#print axioms MA.Protected68.llpCoverage
#print axioms MA.Protected68.diagnosticOrder
#print axioms MA.Protected68.sanitarianExam
#print axioms MA.Protected68.deficiencies
#print axioms MA.Protected68.missingPeriods
#print axioms MA.Protected68.publicationAudit
#print axioms MA.Protected68.recordAndDispense
#print axioms MA.Protected68.emergencyDose
#print axioms MA.Protected68.socialHours
#print axioms MA.Protected68.traineePractice
#print axioms MA.Protected68.endLimited
#print axioms MA.Protected68.twoReports
#print axioms MA.Protected68.retirementRenewal
#print axioms MA.Protected68.jointRefusals
#print axioms MA.Protected68.conflictChair
#print axioms MA.Protected68.rrtHours
#print axioms MA.Protected68.delegatedReview
#print axioms MA.Protected68.confidentialClosure
#print axioms MA.Protected68.responseGround
#print axioms MA.Protected68.protectedResponse
#print axioms MA.Protected68.splitEars
#print axioms MA.Protected68.protocolBreak
#print axioms MA.Protected68.preDocketLetter
#print axioms MA.Protected68.dietCourse
#print axioms MA.Protected68.twoSubmissions
#print axioms MA.Protected68.pleas
#print axioms MA.Protected68.courseAudit
#print axioms MA.Protected68.appealPractice
#print axioms MA.Protected68.minorConsent
#print axioms MA.Protected68.jointOffice
#print axioms MA.Protected68.minorityArchive
#print axioms MA.Protected68.mobileRecords
#print axioms MA.Protected68.birthdayFee
#print axioms MA.Protected68.chwBoundaries
#print axioms MA.Protected68.cutoffWindow
#print axioms MA.Protected68.perCompetency
#print axioms MA.Protected68.firstRenewal
#print axioms MA.Protected68.retiredCertificate
#print axioms MA.Protected68.warningWithdrawal
#print axioms MA.Protected68.causeInDelay
#print axioms MA.Protected68.pairProjection
#print axioms MA.Protected68.differentProfession
#print axioms MA.Protected68.nplexProof
#print axioms MA.Protected68.expireEducation
#print axioms MA.Protected68.disabilityWaiver
#print axioms MA.Protected68.retirementRestrictions
#print axioms MA.Protected68.orderReceipt
#print axioms MA.Protected68.recordFinding
#print axioms MA.Protected68.twoReportsOnMove
#print axioms MA.Protected68.immediateReports
#print axioms MA.Protected68.birthReport
#print axioms MA.Protected68.panelDifferences
#print axioms MA.Protected68.tradeUnits
#print axioms MA.Protected68.randomPackage
#print axioms MA.Protected68.pairedQuantity
#print axioms MA.Protected68.civilService
#print axioms MA.Protected68.earlierInspectors
#print axioms MA.Protected68.chapterThreshold
#print axioms MA.Protected68.failedCredit
#print axioms MA.Protected68.salesArea
#print axioms MA.Protected68.sharedMall
#print axioms MA.Protected68.exitFines
#print axioms MA.Protected68.contributionsWindow
#print axioms MA.Protected68.campaignSelf
#print axioms MA.Protected68.newEntityAudit
#print axioms MA.Protected68.progressiveControl
#print axioms MA.Protected68.installationTiming
#print axioms MA.Protected68.idleTank
#print axioms MA.Protected68.inspectionFile
#print axioms MA.Protected68.permitHearing
#print axioms MA.Protected68.distinctChannels
#print axioms MA.Protected68.caseDefense
#print axioms MA.Protected68.offenderVsForensic
#print axioms MA.Protected68.bothParties
#print axioms MA.Protected68.ownerKnowledge
#print axioms MA.Protected68.separateScope
#print axioms MA.Protected68.privateCosts
#print axioms MA.Protected68.registerAccess
#print axioms MA.Protected68.dualCredential
#print axioms MA.Protected68.publicationPetition
#print axioms MA.Protected68.retiredBadge
#print axioms MA.Protected68.portalNotification
#print axioms MA.Protected68.receiptMatrix
#print axioms MA.Protected68.optionalWrap
#print axioms MA.Protected68.classificationOrder
#print axioms MA.Protected68.jointColors
#print axioms MA.Protected68.mandatoryStop
#print axioms MA.Protected68.deductionConsistency
#print axioms MA.Protected68.purseOverlap
#print axioms MA.Protected68.edgeTiming
#print axioms MA.Protected68.legalAreaFoul
#print axioms MA.Protected68.accidentalFourth
#print axioms MA.Protected68.resumedCount
#print axioms MA.Protected68.noDecision
