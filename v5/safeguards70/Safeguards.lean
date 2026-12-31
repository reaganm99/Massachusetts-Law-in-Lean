import Std
namespace MA.Safeguards70

--@ 1014 1018 1035 1041 33791 | §49假释十八月作为共同必要条件时，教育另列刑满日期不改变两项目可进入审查的联合关系，但预释与安置等级仍分开 | 州内一般定期刑，固定非产业项目、两项均无其他障碍及排除，强制部分服毕，月数为已核至两个节点的非负差，按含界解释，只问筛查
theorem releasePrograms (parole discharge : Nat) (prerelease placed approved outside : Bool) :
    let shared := outside = true ∧ parole≤18
    let job := shared ∧ prerelease = true
    let training := shared ∧ (parole≤18 ∨ discharge≤18) ∧ placed = true ∧ approved = true
    let simplified := shared ∧ placed = true ∧ approved = true
    (training ↔ simplified) ∧ (training ∧ ¬job ↔ outside = true ∧ parole≤18 ∧ placed = true ∧ approved = true ∧ prerelease = false) := by
  dsimp only
  grind

--@ 1035 1041 33791 | 将教育章的另依§49限缩到非时间条件，差集须同时没有十八月内假释、存在十八月内刑满并过其余条件 | 仅解释敏感性，是否有节点外给，前者允许无假释日；不要求假设通常刑满先于假释，排其他绝对禁止
theorem dischargeReading (remaining : Nat) (paroleWindow hasEnd screened : Bool) :
    let broad := screened = true ∧ (paroleWindow = true ∨ (hasEnd = true ∧ remaining≤18))
    let constrained := broad ∧ paroleWindow = true
    broad ∧ ¬constrained ↔ screened = true ∧ paroleWindow = false ∧ hasEnd = true ∧ remaining≤18 := by
  dsimp only
  grind

--@ 1014 1018 1022 33791 | 外出就业达到月数及预释门槛不等于实际获准，缺少签字时从资格直接推出许可会误报 | 普通DOC受刑人，排产业项目、特别罪及所有其他障碍，已具职位与其余审批，本题仅核书面放行该步，参见Negron
theorem outsideDiscretion (months : Nat) (mandatoryDone prerelease industry signed : Bool) :
    let eligible := months≤18 ∧ mandatoryDone = true ∧ prerelease = true ∧ industry = false
    let allowed := eligible ∧ signed = true
    eligible ∧ ¬allowed ↔ months≤18 ∧ mandatoryDone = true ∧ prerelease = true ∧ industry = false ∧ signed = false := by
  dsimp only
  grind

--@ 1033 1052 1034 1053 | 就业章要求备忘录副本入中央档，教育卷写的是附中央档案副本，若严格按两个方向要求，单向交换不足 | 两章各独立其他规定失效，年度审查已完成，备忘录均已送专员，固定卷of与to只作文义敏感性，不指实际负担
theorem fileDirection (toCentral withCentral jobLoss programLoss : Bool) :
    let actual := toCentral = true ∧ withCentral = true
    let loose := (toCentral = true ∨ jobLoss = true) ∧ (toCentral = true ∨ programLoss = true)
    loose ∧ ¬actual ↔ (toCentral = true ∧ withCentral = false) ∨ (toCentral = false ∧ jobLoss = true ∧ programLoss = true) := by
  dsimp only
  grind

--@ 1042 1053 | 教育项目分类建议的口头通知而非末后书面副本启动五工作日，十工作日答复自上诉起算的联合窗口 | 普通机构阶段，反对分类建议，其他条款失效不抹去本条，同日提交及收悉，假定答复钟从收悉起，工作日索引
theorem appealSchedule (oral copy filed response : Nat) (loss : Bool) :
    let duly := oral≤filed ∧ filed≤oral+5 ∧ filed≤response ∧ response≤filed+10
    let lateStart := copy≤filed ∧ filed≤copy+5 ∧ filed≤response ∧ response≤filed+10
    oral≤copy → (loss = true ∧ lateStart ∧ ¬duly ↔ loss = true ∧ oral+5<filed ∧ lateStart) := by
  dsimp only
  grind

--@ 604 612 | 新闻取材须先核来源，州外或联邦在押者还须相应书面许可，旧部门口头放行指令有冲突部分才被撤销 | 只核取材前两项必要条件，旧指令假想允许口头同意，即便无其他禁止也不推最终可采访
theorem newsApproval (news verified federal otherState written : Bool) :
    let special := federal = true ∨ otherState = true
    let clash := news = true ∧ special ∧ written = false
    let oldPass := news = true ∧ verified = true
    let current := oldPass ∧ (special → written = true)
    oldPass ∧ ¬current ↔ verified = true ∧ clash := by
  dsimp only
  grind

--@ 619 620 634 635 | 六分档案维护与评估信息访问两种旧文本均不要求冲突，但后者明列机构文件，部门与机构不能混算 | 按同主题的旧政策分别判断，不涉及州法或司法命令，机构文件不同时为部门文件
theorem recordSupersession (department facility maintaining access : Bool) :
    let oldFile := department = true ∧ maintaining = true
    let oldEvaluation := (department = true ∨ facility = true) ∧ access = true
    oldEvaluation ∧ ¬oldFile ↔ access = true ∧ ((department = true ∧ maintaining = false) ∨ (department = false ∧ facility = true)) := by
  dsimp only
  grind

--@ 627 640 645 | 查阅结果十五工作日内登记并保存于六分档案，书面上诉另起十五工作日答复，同一总时长不能替代分段 | 固定本机构在押人请求、档案按机构保管、决定同日知悉同日上诉，答复形式及存档齐备，整数工作日
theorem fileAndAppeal (first second : Nat) :
    let individual := first≤15 ∧ second≤15
    let pooled := first+second≤30
    pooled ∧ ¬individual ↔ first+second≤30 ∧ ((15<first ∧ second<15) ∨ (15<second ∧ first<15)) := by
  dsimp only
  grind

--@ 634 640 646 | 不用指定表格不能单独阻止查阅，对档案或IMS错误的书面纠正请求逾十五工作日无答复另有转请路径 | 限拒绝依据仅为不用表且其他条件齐，已提出纠正，排已答但不满，观察第十五工作日届满后，不声称章本身创设诉权
theorem correctivePath (elapsed : Nat) (form file database answered : Bool) :
    let eligible := (file = true ∨ database = true) ∧ answered = false ∧ elapsed>15
    let rigid := eligible ∧ form = true
    eligible ∧ ¬rigid ↔ form = false ∧ (file = true ∨ database = true) ∧ answered = false ∧ 16≤elapsed := by
  dsimp only
  grind

--@ 632 633 649 650 | 两类档案年度审查均需备忘录副本；其他条款无效后，文字明列保护的另句与另分句层级有差 | 只查命名层级，155列sentence，157后半不列但有clause，非推定漏列导致失效；各有独立其他裁判
theorem reviewGrain (sentence clause fileCopy evalCopy : Bool) :
    let files := (sentence = true ∨ clause = true) ∧ fileCopy = true
    let evaluation := clause = true ∧ evalCopy = true
    fileCopy = true → evalCopy = true → (files ∧ ¬evaluation ↔ sentence = true ∧ clause = false) := by
  dsimp only
  grind

--@ 662 666 | 委员会收逐月分单位人数与次年一月三十一日前提交建议报告是不同义务，不可用年度合计代替逐月 | 固定完整十二个报告月，计各月合格发布且直送的月份，不重复；一月首日起序数，报告内容齐备
theorem oversightCalendars (months january : Nat) (direct chairs : Bool) :
    let incoming := months=12 ∧ direct = true
    let outgoing := january≤31 ∧ chairs = true
    outgoing ∧ ¬incoming ↔ january≤31 ∧ chairs = true ∧ (months≠12 ∨ direct = false) := by
  dsimp only
  grind

--@ 669 670 834 835 | 限制性安置委员会运作章与安置章均需各自年度审查，合并计两次会错放同一章被审两次的情形 | 两章均另有独立规定失效，保留年度审查条，固定同一年度，各记合格审查次数，不按刑事个案审查计
theorem reviewOversight (committee units : Nat) (committeeLost placementLost : Bool) :
    let valid := 1≤committee ∧ 1≤units
    let loose := (committeeLost = true ∨ 1≤committee) ∧ (placementLost = true ∨ 1≤units)
    committee+units=2 → (loose ∧ ¬valid ↔ (committee=0 ∧ committeeLost = true) ∨ (units=0 ∧ placementLost = true)) := by
  dsimp only
  grind

--@ 672 680 685 | 半年进度报告和规章至少年度审查分别计，旧统一年度研究指令不能放宽前者，公开前另有提前一个月提交 | 固定持续一年外部研究，完整周年及半年，旧部门指令假设仅每十二月汇报，实际两期合格与否按各期输入
theorem researchClocks (lead : Nat) (annual halfOne halfTwo : Bool) :
    let full := annual = true ∧ halfOne = true ∧ halfTwo = true ∧ 1≤lead
    let old := annual = true ∧ halfTwo = true
    old ∧ ¬full ↔ annual = true ∧ halfTwo = true ∧ (halfOne = false ∨ lead=0) := by
  dsimp only
  grind

--@ 1012 1013 1035 1037 | 相同旧部门指令兼及外出工作和培训，分别可分时工作仅冲突部分被取代，教育无需冲突 | 只看两句明示替换，按可区分片段逐一评价，非断言旧文实际存在或其余必有效；工作只取在押人就业，教育与培训均可
theorem workAndTrainingSupersession (inmateJob education training inconsistent : Bool) :
    let canceledJob := inmateJob = true ∧ inconsistent = true
    let canceledStudy := education = true ∨ training = true
    canceledStudy ∧ ¬canceledJob ↔ (education = true ∨ training = true) ∧ (inmateJob = false ∨ inconsistent = false) := by
  dsimp only
  grind

--@ 606 618 674 686 | 新闻和研究两份政策均须分置监狱长档案与在押人图书馆，误删各章会放过各自缺本情形 | 各章另一条独立无效不免保管，固定机关中央档及员工可及；四项分别指每一类所有指定位置齐备
theorem libraryCopies (mediaSuper mediaLibrary researchSuper researchLibrary mediaLoss studyLoss : Bool) :
    let news := mediaSuper = true ∧ mediaLibrary = true
    let study := researchSuper = true ∧ researchLibrary = true
    let proper := news ∧ study
    let dropped := (mediaLoss = true ∨ news) ∧ (studyLoss = true ∨ study)
    dropped ∧ ¬proper ↔ (mediaLoss = true ∧ ¬news ∧ (studyLoss = true ∨ study)) ∨ (studyLoss = true ∧ ¬study ∧ news) := by
  dsimp only
  grind

--@ 688 717 718 | 旧机构财物规则只在与本章不一致处取消，拘押与民事收治人员的资金旧部门规则未见此限 | 两份旧规则各属相应类别；同单位可能同时持款和物，比较明示文本，资金分支限部门制定，不推一般生效
theorem separateAssets (inconsistent property committed confined department : Bool) :
    let physical := property = true ∧ inconsistent = true
    let money := department = true ∧ (committed = true ∨ confined = true)
    money ∧ ¬physical ↔ department = true ∧ (committed = true ∨ confined = true) ∧ (property = false ∨ inconsistent = false) := by
  dsimp only
  grind

--@ 713 754 770 | 监狱长与副专员的财物暂停是否须加签有别，刑期计算和减刑两章联查时该差异不再影响结果 | 限定紧急情形、监狱长或副专员、三份同长度暂停均在明示范围，专员授权统一同真值，不推出全面停权
theorem suspensionActor (hours : Nat) (warden approved : Bool) :
    let property := (warden = true ∧ 48<hours) → approved = true
    let timeRule := 48<hours → approved = true
    let credit := hours≤48 ∨ approved = true
    ((property ∧ timeRule ∧ credit) ↔ timeRule) ∧ (property ∧ ¬timeRule ↔ warden = false ∧ hours>48 ∧ approved = false) := by
  dsimp only
  grind

--@ 738 739 756 757 | 资金与刑期两章年度审查的安排各自有效，若合并一份备忘录只概述资金变动，即便另一条失效也会漏刑期变动 | 两章年度审查主体合格，各有独立条款无效，不论实际是否允许合卷，只审备忘录内容与中央副本
theorem filesForReview (copied funds changes sentenceListed lostElse : Bool) :
    let both := copied = true ∧ funds = true ∧ (changes = true → sentenceListed = true)
    let shortcut := copied = true ∧ funds = true ∧ (lostElse = true ∨ changes = false ∨ sentenceListed = true)
    shortcut ∧ ¬both ↔ copied = true ∧ funds = true ∧ changes = true ∧ sentenceListed = false ∧ lostElse = true := by
  dsimp only
  grind

--@ 741 751 | 刑期沟通按每月预计一百五十日内释放名单，旧一百二十日部门通知的漏列区间可以精确界定 | 仅假想旧通知，该部分不一致，剩余天数按同一月名单制作时已算好，未另行暂停
theorem monthlyRelease (days : Nat) (communication calculated : Bool) :
    let issueList := communication = true ∧ calculated = true ∧ days≤150
    let old := communication = true ∧ calculated = true ∧ days≤120
    issueList ∧ ¬old ↔ communication = true ∧ calculated = true ∧ 121≤days ∧ days≤150 := by
  dsimp only
  grind

--@ 757 773 754 770 | 刑期计算与减刑暂停各查四十八小时，错误地按另一条失效免审批会多放的条件 | 分别由有权人依紧急事由下令，均未有专员加签，只比额外审批条件，无因意外分段重置
theorem relatedEmergency (computation credit : Nat) (invalidTime invalidCredit : Bool) :
    let individually := computation≤48 ∧ credit≤48
    let waived := (invalidTime = true ∨ computation≤48) ∧ (invalidCredit = true ∨ credit≤48)
    waived ∧ ¬individually ↔ ((invalidTime = true ∧ 48<computation) ∨ (invalidCredit = true ∧ 48<credit)) ∧ waived := by
  dsimp only
  grind

--@ 774 775 790 781 | 分类章不额外创设私人诉权不等于没有内部复核，DDU入住满十四日期限与年度复核应分别核，不能恢复旧部门替代安排 | 固定DOC在押人，假设旧安排只需年度审查且有独立其他条款失效；仅审入住与年度两项，排离开前约六十日另项
theorem classificationCycle (days : Nat) (annual ddu existing : Bool) :
    let process := annual = true ∧ (ddu = true → days≤14)
    let right := existing = true
    annual = true ∧ ¬process ∧ ¬right ↔ annual = true ∧ ddu = true ∧ 14<days ∧ existing = false := by
  dsimp only
  grind

--@ 836 838 842 848 | 临床识别较高结构需要与普通人群安全治疗障碍两项均有仍须排紧急介入；另一项失效不复活旧计划 | 限桥水州立医院Phase普通程序，指定行为障碍由临床判断，假设旧部门标准只看身份与识别，非医学建议
theorem bridgewaterScreen (bridge identified behavior urgent unrelated : Bool) :
    let older := bridge = true ∧ identified = true
    let gate := older ∧ behavior = true ∧ urgent = false
    unrelated = true ∧ older ∧ ¬gate ↔ unrelated = true ∧ bridge = true ∧ identified = true ∧ (behavior = false ∨ urgent = true) := by
  dsimp only
  grind

--@ 860 861 856 | 安全治疗单元每七十二小时个人复审和年度规章审查分别计，个人准时不能治愈年度审查漏做 | 待纪律听证或在单元服纪律制裁，固定审查内容已齐及年度主体合格，其他节单独失效，比较最长间隔
theorem separateReviews (gap annual : Nat) (pending serving another : Bool) :
    let applies := pending = true ∨ serving = true
    let caseReview := applies ∧ gap≤72
    let both := caseReview ∧ annual≥1
    another = true ∧ caseReview ∧ ¬both ↔ another = true ∧ applies ∧ gap≤72 ∧ annual=0 := by
  dsimp only
  grind

--@ 862 900 904 917 | 一般纪律程序与治疗中心居民程序对另段无效保留的明列单位不同，后者明列句与款 | 分属两章的DOC在押者与123A居民，只问后半句明列粒度，不把缺词当失效或豁免公平程序
theorem disciplinaryUnits (doc resident subsection sentence clause : Bool) :
    let ordinary := doc = true ∧ clause = true
    let center := resident = true ∧ (subsection = true ∨ sentence = true ∨ clause = true)
    doc = true → resident = true → (center ∧ ¬ordinary ↔ clause = false ∧ (subsection = true ∨ sentence = true)) := by
  dsimp only
  grind

--@ 935 945 951 | 监狱产业工伤前三个工作日全额以后半额，旧部门一律半额办法仅在前三天冲突，另一款无效不改变 | 同一合资格工伤，排故意和非工作原因，标准正工资含适用工龄不含加班，以半日工资计量
theorem industryCompensation (days : Nat) (industry qualifying another : Bool) :
    let eligible := industry = true ∧ qualifying = true
    let current := if eligible then 2*min days 3+(days-3) else 0
    let old := if eligible then days else 0
    another = true → (current>old ↔ eligible ∧ 0<days) ∧ current≤old+3 := by
  dsimp only
  split <;> simp_all <;> omega

--@ 690 713 716 754 | 财物规则三处纸本有缺，其他条款失效不免存放义务，副专员紧急暂停超四十八小时与监狱长的加签门槛不同 | 只问对该存放条款紧急暂停的专员授权附加条件，负责人限副专员或监狱长；刑期章则不限监狱长，其他条件已核
theorem emergencyCopies (hours : Nat) (manual file library authorized warden : Bool) :
    let stock := manual = true ∧ file = true ∧ library = true
    let sentence := hours≤48 ∨ authorized = true
    let propertyGate := warden = false ∨ hours≤48 ∨ authorized = true
    let gap := ¬stock ∧ propertyGate ∧ ¬sentence
    gap ↔ 48<hours ∧ authorized = false ∧ warden = false ∧ (manual = false ∨ file = false ∨ library = false) := by
  dsimp only
  grind

--@ 918 919 926 933 | 预释州立机构新设岗位与原岗六十日内腾缺是独立筛选条件，旧要求同时满足者不因其余规定失效而恢复 | 两岗可分别待审，设不存在原岗时以existing为否，只问州立该类岗位选拔，不推录用
theorem cadreVacancy (remaining : Nat) (stateCadre newPost existing another : Bool) :
    let due := stateCadre = true ∧ (newPost = true ∨ (existing = true ∧ remaining≤60))
    let old := stateCadre = true ∧ newPost = true ∧ existing = true ∧ remaining≤60
    another = true ∧ due ∧ ¬old ↔ another = true ∧ stateCadre = true ∧ ((newPost = true ∧ (existing = false ∨ 60<remaining)) ∨ (newPost = false ∧ existing = true ∧ remaining≤60)) := by
  dsimp only
  grind

--@ 922 950 | 核州立机构内岗位选拔规则的员工及档案可及性，不能以同机构产业章的年度审查备忘录副本取代 | 两项分别审核，固定中央档及监狱长副本均齐，州立机构既有cadre岗又办产业项目，无两身份同一假设
theorem officeAndCadre (staff library memo annual : Bool) :
    let position := staff = true ∧ library = true
    let industry := memo = true ∧ annual = true
    industry ∧ ¬position ↔ memo = true ∧ annual = true ∧ (staff = false ∨ library = false) := by
  dsimp only
  grind

--@ 952 954 959 | 治疗中心转介须民事收治并有未届满刑，旧机构仅凭民事收治放行的冲突区间包括未判刑及已届满 | 固定性危险人、拟往指定设施，限向委员会转介资格，旧指令为反事实，非断言现实转移
theorem domesticTransfer (today expiry : Nat) (civil sentenced : Bool) :
    let old := civil = true
    let refer := civil = true ∧ sentenced = true ∧ today<expiry
    old ∧ ¬refer ↔ civil = true ∧ (sentenced = false ∨ expiry≤today) := by
  dsimp only
  grind

--@ 971 978 985 | 国际移送收到申请后三十日安排分类复核，旧部门指令另允十五日的一段被取代，另一条款无效不延旧期 | 普通有效申请，假定旧四十五天，整数日计，安排不等于完成
theorem homeCountry (receipt scheduled : Nat) (otherLost : Bool) :
    let old := receipt≤scheduled ∧ scheduled≤receipt+45
    let actual := scheduled≤receipt+30
    let revived := old ∧ otherLost = true
    revived ∧ ¬actual ↔ otherLost = true ∧ receipt+31≤scheduled ∧ scheduled≤receipt+45 := by
  dsimp only
  grind

--@ 987 1006 1011 | 临时离院延长须紧急事由且有权人命令，一周内记录；取消的五工作日记录不能移用，旧机构政策也不保留 | 固定两个独立个人均有权人下令、其他条失效且均属此项目，同日记录，过一周可仍在五工作日内，周按七日
theorem furloughException (days business : Nat) (emergency : Bool) :
    let extension := emergency = true ∧ days≤7
    let cancellation := business≤5
    business≤days → (cancellation ∧ ¬extension ↔ business≤5 ∧ (emergency = false ∨ 7<days)) := by
  dsimp only
  grind

--@ 1054 1055 1062 1068 | 宗教服务通常时段与经同意特殊探视并存，仅无另授私人诉权不能抹掉普通管理规则 | 固定目的合理且非常情况，另项无效，旧机构指令仅限通常时段，审批机关为监狱长或指定人，保留裁量与排期要求
theorem clergyVisit (normal head delegate law : Bool) :
    let permitted := normal = true ∨ head = true ∨ delegate = true
    let claim := law = true
    permitted ∧ normal = false ∧ ¬claim ↔ normal = false ∧ law = false ∧ (head = true ∨ delegate = true) := by
  dsimp only
  grind

--@ 1067 1177 1178 | 宗教章与志愿管理章均须年度审查，后者另写自生效日起算，按自然年归档可能漏掉周年期 | 同一志愿宗教项目，假设前者按日历年作敏感性对照，两个日历年各审一次，后者另款无效，周年左闭右开、生效日非元旦，时间为同年序数
theorem volunteerYear (first later anniversary : Nat) :
    let cycles := first≥anniversary ∨ later<anniversary
    ¬cycles ↔ first<anniversary ∧ anniversary≤later := by
  dsimp only
  grind

--@ 1072 1084 1085 | 业余活动和州立图书馆服务旧部门政策的废止范围有差，放在馆内并不使所有活动条文无条件失效 | 按一份旧政策可分条款逐一判断，两类主题可重合，位置不等于主题
theorem activityCatalog (activity planning evaluation conflict : Bool) :
    let library := planning = true ∨ evaluation = true
    let superseded := library ∨ (activity = true ∧ conflict = true)
    let broad := library ∨ activity = true
    broad ∧ ¬superseded ↔ planning = false ∧ evaluation = false ∧ activity = true ∧ conflict = false := by
  dsimp only
  grind

--@ 1074 1082 1087 1098 | 业余活动条文中央可及性明列员工与在押人，图书馆章同句仅员工，实物入库不独自满足全部列举条件 | 固定两处实际入库且适格其他条各被宣告无效，按477.05首句自引只验该节，不推在押人可直接进入档案室
theorem fileScope (staff inmates voidAv voidLib : Bool) :
    let activity := staff = true ∧ inmates = true
    let resource := staff = true
    let wrong := (voidAv = true ∨ activity) ∧ (voidLib = true ∨ resource)
    wrong ∧ ¬activity ↔ (staff = true ∧ inmates = false ∧ voidAv = true) ∨ (staff = false ∧ voidAv = true ∧ voidLib = true) := by
  dsimp only
  grind

--@ 1094 1097 | 图书管理员年度清点与专员或指定人审规是不同履行行为，即便同日完成也不当然有权 | 固定图书管理员完成年度清点并另审规，非专员，已提交建议副本条件另核，只论这两标准
theorem annualInventory (inventory review : Nat) (designation copied : Bool) :
    let valid := designation = true ∧ copied = true
    let assumed := inventory=review
    assumed ∧ ¬valid ↔ inventory=review ∧ (designation = false ∨ copied = false) := by
  dsimp only
  grind

--@ 1160 1161 1163 | 志愿者计划服务对象包括在押者，但本身不将志愿者列为员工，旧机构程序也被取代 | 限定书面规则可及义务，中央与本地实物齐备，排另有特殊身份，不判志愿岗位录用
theorem volunteerRecord (staff volunteer program old : Bool) :
    let actual := staff = true
    let legacy := old = true ∧ (volunteer = true ∨ program = true)
    legacy ∧ ¬actual ↔ old = true ∧ staff = false ∧ (volunteer = true ∨ program = true) := by
  dsimp only
  grind

--@ 1113 1124 | 来信拒交须通知在押人且可识别寄件人也须通知；另一项失效不允许只通知任一方 | 普通非特权来信，按481.13拒交，书面理由和上诉权已核，无其他特殊情形
theorem incomingNotice (recipient known sender otherVoid : Bool) :
    let full := recipient = true ∧ (known = true → sender = true)
    let wrong := otherVoid = true ∧ (recipient = true ∨ sender = true)
    wrong ∧ ¬full ↔ otherVoid = true ∧ ((recipient = false ∧ sender = true) ∨ (recipient = true ∧ known = true ∧ sender = false)) := by
  dsimp only
  grind

--@ 1132 1137 1184 1190 | 纪律禁闭中直接联系律师的电话例外与律师面访同意条件不同，其他条无效不能合并为单一开关 | 同一在押人，无另行电话特批，面访限代理或合格访证人且其他条件齐备，不比实际接通
theorem counselChannels (attorney representation witness agrees invalidElse : Bool) :
    let phone := attorney = true
    let visit := attorney = true ∧ (representation = true ∨ witness = true) ∧ agrees = true
    invalidElse = true ∧ phone ∧ ¬visit ↔ invalidElse = true ∧ attorney = true ∧ (agrees = false ∨ (representation = false ∧ witness = false)) := by
  dsimp only
  grind

--@ 1144 1159 | 普通探访每周三个时段还需工作日晚和周末，另项无效不允许仅按总数审查 | 无节假日的一周，排最高戒备及特别群体，三类时段互斥，不按个人访问次数
theorem visitationCalendar (weekday evening weekend : Nat) (otherLost : Bool) :
    let count := 3≤weekday+evening+weekend
    let actual := count ∧ 1≤evening ∧ 1≤weekend
    otherLost = true ∧ count ∧ ¬actual ↔ otherLost = true ∧ count ∧ (evening=0 ∨ weekend=0) := by
  dsimp only
  grind

--@ 1204 1206 1207 1217 | 普通申诉获十工作日延期可达第二十日，不能自动延到第二阶段上诉，另一条失效不消除范围和救济上限 | 仅一般非性侵申诉，排491.13，首步获一次批准，第二步无延期，救济同质可比，两阶段自各自收件起算
theorem grievanceClocks (filed appealed original requested : Nat) (same otherLoss : Bool) :
    let first := filed≤20
    let second := appealed≤10 ∧ same = true ∧ requested≤original
    let pooled := first ∧ appealed≤20
    otherLoss = true ∧ pooled ∧ ¬second ↔ otherLoss = true ∧ filed≤20 ∧ appealed≤20 ∧ (10<appealed ∨ same = false ∨ original<requested) := by
  dsimp only
  grind

--@ 1246 1251 1252 | 转所时已获合格书面膳食处方者原则上连续，接收所医师另定例外；旧部门一律重办会漏自动延续 | 仅人员资格及行政延续，固定有相应需要、原处方有效且开具人雇佣关系合格，文书转送独立
theorem dietContinuity (physician dentist override renewed : Bool) :
    let initial := physician = true ∨ dentist = true
    let kept := initial ∧ override = false
    let old := kept ∧ renewed = true
    kept ∧ ¬old ↔ renewed = false ∧ override = false ∧ (physician = true ∨ dentist = true) := by
  dsimp only
  grind

--@ 956 968 990 1011 | 移送章另列居民图书馆，其他条失效不影响各章保留，若误整章废止则分别漏掉两类缺本组合 | 两类图书馆各一，其他存档齐备，误删仅用于差异检查，不称实际发生
theorem residentAccess (resident inmate lossMove lossLeave : Bool) :
    let transfer := resident = true ∧ inmate = true
    let furlough := inmate = true
    let swept := (lossMove = true ∨ transfer) ∧ (lossLeave = true ∨ furlough)
    swept ∧ ¬(transfer ∧ furlough) ↔ lossMove = true ∧ ((inmate = true ∧ resident = false) ∨ (inmate = false ∧ lossLeave = true)) := by
  dsimp only
  grind

--@ 1253 1258 | 非正式投诉保护中，明知若同时修饰误导与失实，和只修饰失实的差异限不知误导且无其他违纪 | 另条失效不抹除此项，二种语法敏感性，固定传达投诉；例外仅移除本项禁止，不推纪律责任
theorem dietGrievance (aware falsehood misleading violation otherVoid : Bool) :
    let wide := ¬(aware = true ∧ (falsehood = true ∨ misleading = true)) ∧ violation = false
    let narrow := ¬(aware = true ∧ falsehood = true) ∧ misleading = false ∧ violation = false
    let erased := wide ∧ otherVoid = false
    (wide ∧ ¬narrow ↔ aware = false ∧ misleading = true ∧ violation = false) ∧ (otherVoid = true → ¬erased) := by
  dsimp only
  grind

--@ 1219 1234 1244 | 工作人员使用强制力后须立即通报，另有下班前报告义务，延期须经授权并记录，旧部门一般延期和另条失效都不足 | 固定已尽快递交、内容完整，授权人适格，时点为同一班次，只论报告程序
theorem staffReporting (endTime filed : Nat) (immediate authorized logged blanket otherVoid : Bool) :
    let valid := immediate = true ∧ (filed≤endTime ∨ (authorized = true ∧ logged = true))
    let outdated := (blanket = true ∨ otherVoid = true) ∧ immediate = true
    outdated ∧ ¬valid ↔ (blanket = true ∨ otherVoid = true) ∧ immediate = true ∧ endTime<filed ∧ (authorized = false ∨ logged = false) := by
  dsimp only
  grind

--@ 1261 1262 1414 | 县机构程序仍须正式投诉十五及上诉三十工作日处理，不因独立失效裁判或不授新私人诉权而取消 | 两阶段普通非紧急，各自收件起，其他书面和处理要求满足；仅区分行政义务与既有独立诉权
theorem countyRemedy (filed appeal : Nat) (otherInvalid outsideRight : Bool) :
    let process := filed≤15 ∧ appeal≤30
    let erase := process ∨ (otherInvalid = true ∧ outsideRight = false)
    erase ∧ ¬process ↔ otherInvalid = true ∧ outsideRight = false ∧ (15<filed ∨ 30<appeal) := by
  dsimp only
  grind

--@ 1203 1204 1217 | 性侵害特殊申诉不受普通十工作日和非正式穷尽双门槛，另一条失效也不恢复，紧急另须四十八小时答复 | 按紧急且存在迫切重大风险路径，假设有可对照的首次答复日，仅问这两项豁免与答复时限，排其余程序
theorem specialGrievance (elapsed hours : Nat) (resolved otherInvalid : Bool) :
    let general := elapsed≤10 ∧ resolved = true
    let special := hours≤48
    otherInvalid = true ∧ special ∧ ¬general ↔ otherInvalid = true ∧ hours≤48 ∧ (10<elapsed ∨ resolved = false) := by
  dsimp only
  grind

--@ 8116 8117 30702 | 转换三个月的两员工触发与扫码机总量触发按法条异口径会分离，按规章相同口径不会分离 | 同一食品商店或部门，已取得许可并使用普通扫码系统，整数面积，总面积不小于零售不小于杂货销售，按字面独立读，不裁定实测口径
theorem scannerArea (grocery retail total : Nat) (converted : Bool) :
    let staff := converted = true ∧ total>5000
    let devices := converted = true ∧ retail>5000
    let narrow := converted = true ∧ grocery>5000
    grocery≤retail → retail≤total → ((staff ∧ ¬devices ↔ converted = true ∧ retail≤5000 ∧ total>5000) ∧ (devices ∧ ¬narrow ↔ converted = true ∧ grocery≤5000 ∧ retail>5000) ∧ (narrow → staff ∧ devices)) := by
  dsimp only
  grind

--@ 8116 8117 30702 | 计数与员工同时审核，零售和总面积的门槛已过时另加规章杂货面积两条件不改变矩阵 | 已满三个月，固定总面积≥零售≥杂货，许可转换且普通机器，均核整平方英尺，按每五千或不足部分一台，只论总量及最低人手
theorem scannerCertificates (grocery retail total staff scanners : Nat) :
    let statute := (5000<total → 2≤staff) ∧ (5000<retail → retail≤5000*scanners)
    let regulation := 5000<grocery → 2≤staff ∧ grocery≤5000*scanners
    grocery≤retail → retail≤total → ((statute ∧ regulation) ↔ statute) := by
  dsimp only
  grind

--@ 8163 8164 | 牌照停业可酌情以罚金替代，放弃上诉和司法审查要书面齐全，仍需委员会同意 | 限委员会自行课予停业，其他法定门槛与金额给定，排地方机构自行处分
theorem compromise (imposed written appeal review accepted : Bool) :
    let entry := imposed = true ∧ written = true ∧ appeal = true ∧ review = true
    let actual := entry ∧ accepted = true
    let loose := imposed = true ∧ written = true ∧ appeal = true
    loose ∧ ¬actual ↔ loose ∧ (review = false ∨ accepted = false) := by
  dsimp only
  grind

--@ 8168 8171 | 装瓶商与经销商报告期末各加六十日，另一款无效不能按两者较晚上限统一递交 | 两受规制实体独立报告，固定同日实际提交，附件只取形式符合，整数日无顺延
theorem returnsAtSixty (earlier later filed : Nat) (voidElse : Bool) :
    let both := filed≤earlier+60 ∧ filed≤later+60
    let merged := filed≤later+60
    earlier≤later → later≤filed → (voidElse = true ∧ merged ∧ ¬both ↔ voidElse = true ∧ earlier+61≤filed ∧ filed≤later+60) := by
  dsimp only
  grind

--@ 8182 8186 8196 8201 | 另项无效时船舶供应商和地方特别牌照仍有不同时段排除，周日午间仅前者禁售 | 各自条件独立，普通有效地方时段给定，不考虑边点，排其他日历限制，两类主体非同一销售
theorem supplyHours (hour : Nat) (sunday authorized lostA lostB : Bool) :
    let supplier := sunday = false ∧ 8<hour ∧ hour<23
    let special := authorized = true ∧ ¬(2<hour ∧ hour<8)
    let loose := (lostA = true ∨ supplier) ∧ (lostB = true ∨ special)
    hour=12 → (loose ∧ special ∧ ¬supplier ↔ sunday = true ∧ authorized = true ∧ lostA = true) := by
  dsimp only
  grind

--@ 8190 8193 | 批零付款折扣的十日期限与发票标注并列，其他数量折扣规定失效不将两者变成择一 | 只论本项时限型入口，付款日自交付数，均在有效清单上，无特殊折扣及其他禁止
theorem invoiceDiscount (elapsed : Nat) (printed loss : Bool) :
    let gate := elapsed≤10 ∧ printed = true
    let wrong := loss = true ∧ (elapsed≤10 ∨ printed = true)
    wrong ∧ ¬gate ↔ loss = true ∧ ((10<elapsed ∧ printed = true) ∨ (elapsed≤10 ∧ printed = false)) := by
  dsimp only
  grind

--@ 8202 8205 8206 8209 | 酒桶及时合标退还与逾期退还差额取决于六加仑门槛，容器费两种情形均返还 | 零售桶超过两加仑，原售店，按最低容器费，对照另条无效并假设无再次转售，单位美元
theorem kegRefund (capacity elapsed : Nat) (label otherLost : Bool) :
    let deposit := if capacity<6 then 1 else 10
    let register := if capacity<6 then 4 else 10
    let full := deposit+(if elapsed≤60 ∧ label = true then register else 0)
    2<capacity → otherLost = true → ((full=20 ↔ 6≤capacity ∧ elapsed≤60 ∧ label = true) ∧ (full=deposit ↔ 60<elapsed ∨ label = false)) := by
  dsimp only
  grind

--@ 8310 8312 | 旧犬赛裁判罚款权限与撤销须委员会批准分开，另条失效不会释放四十八小时付款条件 | 仅历史赛犬规章，假定合法时空及已实际判罚，逾时不推自动处分
theorem greyhoundJudges (hours : Nat) (judge approval rescinded otherLost : Bool) :
    let mayUndo := judge = true ∧ approval = true
    let live := judge = true ∧ ¬(rescinded = true ∧ mayUndo)
    live ∧ otherLost = true ∧ 48<hours ↔ judge = true ∧ otherLost = true ∧ 48<hours ∧ (approval = false ∨ rescinded = false) := by
  dsimp only
  grind

--@ 8861 8894 8218 | 轻驾与平地赛马的受罚复审均适用十日期限，误用普通三十日扩出窗口，复审不自动中止 | 按2026年四月卷，同一许可会议任选一制，受影响且不属排除案件，程序齐备，审理官只在有申请时特别批准
theorem racingAppeal (elapsed : Nat) (harness running motion allowed : Bool) :
    let right := harness = true ∨ running = true
    let timely := right ∧ elapsed≤10
    let extra := right ∧ elapsed≤30 ∧ ¬timely
    let stayed := timely ∧ motion = true ∧ allowed = true
    (extra ↔ right ∧ 11≤elapsed ∧ elapsed≤30) ∧ (timely ∧ ¬stayed ↔ timely ∧ (motion = false ∨ allowed = false)) := by
  dsimp only
  grind

--@ 8861 | 轻驾章与被采纳协会规则同一事项相抵时章规优先，仅协会有规则则补入，不能取机械合取 | 仅二元许可且冲突已认定，排其他法源，至少一方有明文
theorem conflictFallback (state stateYes association assocYes : Bool) :
    let chosen := if state = true then stateYes = true else association = true ∧ assocYes = true
    let both := (state = true → stateYes = true) ∧ (association = true → assocYes = true)
    chosen ∧ ¬both ↔ state = true ∧ stateYes = true ∧ association = true ∧ assocYes = false := by
  dsimp only
  grind

--@ 9076 9077 | 法定修订与司法无效两种可分触发均不抹去一般费率上涨预告，网站或录音不足，另须纳入申报 | 固定另项而非通知条失效，消费者服务商法定适用，正提出资费更改，书面已按适格渠道
theorem noticeAfterAmendment (advance : Nat) (statute judicial written copy : Bool) :
    let surviving := 30≤advance ∧ written = true ∧ copy = true
    let omitted := statute = true ∧ judicial = false
    omitted ∧ ¬surviving ↔ statute = true ∧ judicial = false ∧ (advance<30 ∨ written = false ∨ copy = false) := by
  dsimp only
  grind

--@ 9125 9127 | 估损扣免赔额后不足一千五百才可例外，另一人适用无效不取消两工作日指派时限 | 固定口头或书面合格车险请求，假定可适用时保险人实际选用例外，正数美元，排其他特规
theorem adjusterThreshold (damage deductible elapsed : Nat) (otherClaim : Bool) :
    let required := 1500≤damage-deductible
    let breach := required ∧ 2<elapsed
    let gross := damage≥1500 ∧ 2<elapsed
    otherClaim = true ∧ gross ∧ ¬breach ↔ otherClaim = true ∧ 1500≤damage ∧ damage<1500+deductible ∧ 3≤elapsed := by
  dsimp only
  grind

--@ 8144 8134 8174 8177 | 普通现场核交付，船上另限同时持有，误将其他条失效扩大至整章时会额外放过交付已超标或船上合计超标情形 | 分别持证，普通单杯无餐、比较同一交付量，旅客前次有留存，无其他例外，仅检两章该上限
theorem passengerCount (delivered retained : Nat) (shipLost barLost : Bool) :
    let serve := delivered≤2
    let vessel := serve ∧ delivered+retained≤2
    let wrong := (shipLost = true ∨ vessel) ∧ (barLost = true ∨ serve)
    wrong ∧ ¬(serve ∧ vessel) ↔ shipLost = true ∧ ((barLost = true ∧ 2<delivered) ∨ (delivered≤2 ∧ 2<delivered+retained)) := by
  dsimp only
  grind

--@ 8113 8116 30702 | 年费按零售和按杂货销售口径得同额，当且仅当没有跨越一万五千或三万档线；另项无效不删除缴费门槛 | 只比较适格食品机构年费，杂货销售面积是零售子集，另一无关条款无效，年费条保留；不判机关应当收费
theorem scannerFeeBand (grocery retail : Nat) (otherLoss : Bool) :
    let fee := fun n : Nat => if n<15000 then 250 else if n<30000 then 500 else 1000
    let swept := if otherLoss then 0 else fee grocery
    grocery≤retail → ((fee grocery≠fee retail ↔ (grocery<15000 ∧ 15000≤retail) ∨ (grocery<30000 ∧ 30000≤retail)) ∧ (swept<fee grocery ↔ otherLoss = true)) := by
  dsimp only
  grind

--@ 9362 9366 9372 | 其他条款失效后，独立可执行的建筑师年度学时门槛仍分年，合计二十四不能代替每年十二 | 限注册建筑师、无豁免、两年合规课程且有权法院仅否定其他条款，以可分条款明示保留为筛查
theorem architectureHours (first second : Nat) (registered independent : Bool) :
    let safe := registered = true ∧ independent = true
    let both := safe ∧ 12≤first ∧ 12≤second
    let merged := safe ∧ 24≤first+second
    first+second=24 → (merged ∧ ¬both ↔ safe ∧ first≠12) := by
  dsimp only
  grind

--@ 9404 9408 10292 10296 10548 10552 | 三类独立持证场所同日续期，按前两者较早日提交仍可能漏掉按摩场所 | 脊椎治疗十月三十一及理疗按摩各自颁证周年，均在当年可受理窗口且同按自然日顺序编码，无豁免不推同地联营资格
theorem facilityBatch (october physical massage filed : Nat) (chiro therapy bodywork : Bool) :
    let pair := (chiro = true → filed≤october) ∧ (therapy = true → filed≤physical)
    let batch := pair ∧ (bodywork = true → filed≤massage)
    chiro = true → therapy = true → filed=min october physical → (¬batch ↔ bodywork = true ∧ massage<october ∧ massage<physical) := by
  dsimp only
  grind

--@ 9470 9474 | 流动或便携牙科停运时，书面报局和安排移交同为三十日，若先报后转只须查后者期限，书面仍不可略 | 州内持证主体且报局与记录安排内容完备，两个非负停运后日差，不及事前通知
theorem mobileRecords (notice arrange : Nat) (mobile portable writing : Bool) :
    let due := mobile = true ∨ portable = true
    let met := due ∧ writing = true ∧ notice≤30 ∧ arrange≤30
    notice≤arrange → (met ↔ due ∧ writing = true ∧ arrange≤30) := by
  dsimp only
  grind

--@ 9488 9506 9515 | 配镜许可申请人走两条指定路径之一且未完成认可两年课程才进入该学徒范围，实际为学徒者也进入职业操守范围 | 以二选一通道申请者全集，身份独立核实，不由申请推出注册及获准执业
theorem opticianTraining (routeB routeC trained apprentice licensed : Bool) :
    let track := (routeB = true ∨ routeC = true) ∧ trained = false
    let conduct := apprentice = true ∨ licensed = true
    track ∧ ¬conduct ↔ trained = false ∧ (routeB = true ∨ routeC = true) ∧ apprentice = false ∧ licensed = false := by
  dsimp only
  grind

--@ 9490 9501 9503 | 在独立可执行的持牌配镜师续证学时规则中总计十二不能补眼镜专题缺额 | 2006年六月起，法院仅否定他项，专科与其余获准时数分开，固定其余课程类别，未从学徒推及许可
theorem glassesHours (glasses other : Nat) (licensed independent : Bool) :
    let base := licensed = true ∧ independent = true ∧ 12≤glasses+other
    let full := base ∧ 6≤glasses
    base ∧ ¬full → 7≤other ∧ glasses<6 := by
  dsimp only
  grind

--@ 9524 9525 9536 | 同一公共供水合格续证在奇数年末到期，相邻两年仅一年触发该到期点 | 政府单位涉及其他无效条款、续证规则可独立执行，比较两张分别观察的有效续证在十二月三十一的年份筛查，不推延展资格
theorem waterRenewal (year : Nat) (publicSupply survives : Bool) :
    let due := fun n : Nat => publicSupply = true ∧ survives = true ∧ n%2=1
    (due year ∨ due (year+1) ↔ publicSupply = true ∧ survives = true) ∧ ¬(due year ∧ due (year+1)) := by
  dsimp only
  cases publicSupply <;> cases survives <;> simp <;> omega

--@ 9812 9819 9820 | 管理人仅续证进入此学时筛查，首周期特定豁免之外不得以跨期和命令学时补二十 | 首次许可、退休与续证互斥，普通本周期与其他时数互不重叠，豁免指按3.03取得执照且首次续证
theorem homeEducation (earned prior ordered : Nat) (renewing first issued : Bool) :
    let due := renewing = true ∧ ¬(first = true ∧ issued = true)
    let counted := due ∧ earned<20 ∧ 20≤earned+prior+ordered
    counted → (first = false ∨ issued = false) ∧ 0<prior+ordered := by
  dsimp only
  grind

--@ 9851 9938 | 批发商域内行为与批照纪律对象不互相替代，交付本身也是适用动作 | 仅处方药批发，行为变量为出售、分销、交付，执照指本局已发可受纪律处分的批发执照，不认定未领照可营业
theorem dealerReach (inState sale distribute deliver license : Bool) :
    let acts := inState = true ∧ (sale = true ∨ distribute = true ∨ deliver = true)
    let dual := acts ∧ license = true
    sale = false → distribute = false → (dual ↔ inState = true ∧ deliver = true ∧ license = true) := by
  dsimp only
  grind

--@ 10132 10134 10367 10369 | 心理学执照与另种咨询执照分别续证时，等时配置的二十到二十九只满足前者总数 | 后者限婚姻家庭治疗，均为一般完整续证期、无豁免；两种分别认可课程恰同小时，不假定一课双算
theorem psychRenew (credit : Nat) (psych marriage : Bool) :
    let one := psych = true ∧ credit≥20
    let two := marriage = true ∧ credit≥30
    marriage = true → (one ∧ ¬two ↔ psych = true ∧ 20≤credit ∧ credit<30) := by
  dsimp only
  grind

--@ 10321 10322 | 言语与听力双证总三十且主项达十时，仅按单证标准会漏掉副项不足五 | 持证超过一年，主副及其他认可课程互斥，总时数已核，限所列总数和分科
theorem hearingFields (major minor rest : Nat) (dual : Bool) :
    let sole := major≥10 ∧ 20≤major+minor+rest
    let combined := major≥10 ∧ minor≥5 ∧ 30≤major+minor+rest
    major+minor+rest=30 → (dual = true ∧ sole ∧ ¬combined ↔ dual = true ∧ 10≤major ∧ minor<5) := by
  dsimp only
  grind

--@ 10326 10331 | 有限证持有人即便在正式治疗师监督下，收到不及格通知也要即时书面报告并停业 | 其余有限证执业范围合格，正式证按3.06核实，报告及停止均指即时
theorem respiratoryLimit (limited supervisor failed written stopped : Bool) :
    let special := limited = true ∧ failed = true
    let supervised := limited = true ∧ supervisor = true
    let breach := special ∧ ¬(written = true ∧ stopped = true)
    supervised → (breach ↔ failed = true ∧ (written = false ∨ stopped = false)) := by
  dsimp only
  grind

--@ 9413 9414 9427 9429 | 偶年三月底前按期续证、另一规定被判无效，均不替代暂停后依令申请恢复 | 固定执业牙医、恢复令明确另须申请，有管辖法院未否定此二项，比较错误整章删除恢复步骤
theorem dentalFiles (sent march : Nat) (renew suspended petition otherLost : Bool) :
    let ordinary := renew = true ∧ sent≤march
    let both := ordinary ∧ (suspended = true → petition = true)
    let wrong := ordinary ∧ (suspended = true → otherLost = true ∨ petition = true)
    wrong ∧ ¬both ↔ renew = true ∧ sent≤march ∧ suspended = true ∧ petition = false ∧ otherLost = true := by
  dsimp only
  grind

--@ 10491 10498 10557 10563 | 灌注师及格申请正式证与遗传咨询师收到不及格书面通知后的临时证失效具有不同时间端点 | 同日起算两名临时证者，后者无延长且未先领证，两年点还至少六十日，不推前者证照效力
theorem provisionalClocks (elapsed endDay : Nat) (passed failed : Bool) :
    let timely := passed = true ∧ elapsed≤60
    let expired := failed = true ∧ min 30 endDay≤elapsed
    60≤endDay → (timely ∧ expired ↔ passed = true ∧ failed = true ∧ 30≤elapsed ∧ elapsed≤60) := by
  dsimp only
  grind

--@ 10598 10600 10607 10611 | 州内社区工作者认证在经验通道延长期才获通过者须至少四千小时且未兼有合格项目毕业，年龄与品格不能被延期豁免 | 核2026年一月普通窗口，对照PDF终止日与局表决延长口径；2.00其他条失效，适用域可独立维持，工作记录覆盖十年内十项，推荐均满足，仅筛不授证
theorem communityExtension (age hours : Nat) (independent good approved completed : Bool) :
    let base := independent = true ∧ 18≤age ∧ good = true
    let trained := approved = true ∧ completed = true ∧ 2000≤hours
    let closed := base ∧ trained
    let extended := base ∧ (trained ∨ 4000≤hours)
    extended ∧ ¬closed ↔ base ∧ 4000≤hours ∧ (approved = false ∨ completed = false) := by
  dsimp only
  grind

--@ 10607 | 只有三位合格推荐人时，美国工作经历两份中一份来自美国主管即可兼抵，要求三位不同美国推荐人会缩小集合 | 直接知情且非家属和客户，评分与资历均已满足，主管推荐同样基于其美国工作，个人不重复
theorem workerReferees (supervisors others overseas : Nat) :
    let ordinary := 1≤supervisors ∧ 2≤supervisors+others
    let disjoint := 1≤supervisors ∧ 3≤supervisors+others
    supervisors+others+overseas=3 → (ordinary ∧ ¬disjoint ↔ overseas=1 ∧ 1≤supervisors) := by
  dsimp only
  grind

--@ 10630 10635 10641 10642 | 续证逾两年分支须简历及逐周期学分，即便提交齐全也不能直接以有效证名义自称 | 曾获自然疗法医生许可，仍受行为规范，完整申请和费用合规；逾期者自届满后未曾尝试，无另一当前证，审查恢复决定与提交区分
theorem lapsedTitle (credit due : Nat) (within vita restored useTitle : Bool) :
    let filing := (within = true ∧ 50≤credit) ∨ (within = false ∧ vita = true ∧ due≤credit)
    let breach := useTitle = true ∧ restored = false
    within = false → (filing ∧ breach ↔ vita = true ∧ due≤credit ∧ useTitle = true ∧ restored = false) := by
  dsimp only
  grind

--@ 10629 10638 10640 | 自然疗法病历的成年后三年在末治未满十四岁时才严格延长最低七年，其他条失效不移除这一保护 | 有权法院只否定他项，持牌医师诊疗，年龄以距同一出生日期完整周年且末治日恰生日，成年为十八岁，排更长保存规则
theorem minorRecord (age : Nat) (otherLoss : Bool) :
    let retain := max (age+7) (18+3)
    let erased := if otherLoss then age+7 else retain
    age<18 → (erased<retain ↔ age<14 ∧ otherLoss = true) := by
  dsimp only
  grind

--@ 10661 10664 10669 | 另项违反上位规范而无效不令临时助产执照可续，改按普通到期点可能提前也可能推迟 | 只问期限，以普通申请公开日为零，临时与通常资格分别适用，假设普通确切奇年八月三十一到期外给，排其他原因终止
theorem midwifeSwitch (ordinary elapsed : Nat) (temporary loss : Bool) :
    let endDay := if temporary then 180 else ordinary
    let wrong := if loss then ordinary else endDay
    let renewable := temporary = false
    ((elapsed<wrong ∧ endDay≤elapsed) ↔ loss = true ∧ ¬renewable ∧ 180≤elapsed ∧ elapsed<ordinary) ∧ ((elapsed<endDay ∧ wrong≤elapsed) ↔ loss = true ∧ ¬renewable ∧ ordinary≤elapsed ∧ elapsed<180) := by
  dsimp only
  grind

--@ 14089 14091 14099 | 证人保护通常申请可委任，紧急费用仍须检三票及合规通知，误把其他条失效当作解除票数会放过两票 | 限因作证面临危险、检方已认定迫切威胁并行动，受托者仅递通常材料，开支合规及其他紧急手续已核，返还额裁量
theorem witnessRequest (votes : Nat) (prosecutor delegated notified otherLost : Bool) :
    let submitted := prosecutor = true ∨ delegated = true
    let emergency := submitted ∧ notified = true ∧ 3≤votes
    let waived := submitted ∧ notified = true ∧ (otherLost = true ∨ 3≤votes)
    waived ∧ ¬emergency ↔ (prosecutor = true ∨ delegated = true) ∧ notified = true ∧ otherLost = true ∧ votes≤2 := by
  dsimp only
  grind

--@ 14100 14102 14118 14122 | 同一机构收回现役证与发退休证可以同时触发，后者还须符合退休资格 | 限一般参加机构的在职人员离开，机关与退休来源相同，排州警特例，停职及其他原因按另一个触发输入，不推其他权限
theorem retireCard (retired qualified other demand issue : Bool) :
    let activeReturn := retired = true ∨ other = true
    let retiredIssue := retired = true ∧ qualified = true
    let compliant := (activeReturn → demand = true) ∧ (retiredIssue → issue = true)
    activeReturn ∧ demand = true → (¬compliant ↔ retired = true ∧ qualified = true ∧ issue = false) := by
  dsimp only
  grind

--@ 14172 14174 14177 14178 | 同时核设备及操作员时，共同日期字段齐全不能弥补设备序列或姓名缺失，操作员认证记录保管另归州警实验室酒测办公室 | 限本州酒驾逮捕后常规测试，设备型号、认证有效期间、其他要求已核，查文书必要字段与保管动作，不推证据可采
theorem breathReports (dateDevice dateWorker serial name oatMaintains : Bool) :
    let equipment := serial = true ∧ dateDevice = true
    let operatorOK := name = true ∧ dateWorker = true
    let both := equipment ∧ operatorOK ∧ oatMaintains = true
    dateDevice = true → dateWorker = true → (¬both ↔ serial = false ∨ name = false ∨ oatMaintains = false) := by
  dsimp only
  grind

--@ 14272 | 每次事件的免赔额按获批时设施数分级，二至三家增加二千五百，已满三家再增不变 | 所有人名下至少一家，固定一次事件及获批时点，美元，不适用多次扣减也不推净额
theorem tankDeductible (facilities : Nat) :
    let amount := fun n : Nat => if 3≤n then 10000 else if n=2 then 7500 else 5000
    0<facilities → ((amount facilities = amount (facilities+1) ↔ 3≤facilities) ∧ (facilities≤2 → amount (facilities+1) = amount facilities + 2500)) := by
  dsimp only
  grind

--@ 14320 14321 | 海葬审查人同时是签约医师和医学调查员的可能性不产生两人要求，护士不能按受雇医师认定 | 仅已获指定的医师或护士，签约涵局方委托服务，已完个人调查，仍须无进一步检查和司法调查必要，不推准予
theorem seaReview (doctor contract employed examination judicial : Bool) :
    let district := doctor = true ∧ contract = true
    let investigator := contract = true
    let examiner := doctor = true ∧ employed = true
    let clearance := (district ∨ investigator ∨ examiner) ∧ examination = false ∧ judicial = false
    clearance ↔ (contract = true ∨ (doctor = true ∧ employed = true)) ∧ examination = false ∧ judicial = false := by
  dsimp only
  grind

--@ 14844 14845 14846 | 消防车辆先排除，其余合格车辆的材料齐备核查不等于登记官三十日内具备豁免理由 | 限本已满足适用门槛的承包场景，非消防无其他排除，资料包括指明具体要求及理由和登记处申请；仅问明示时间窗内能否进入实质裁量
theorem equipmentReview (elapsed : Nat) (firefighting complete design operation safety : Bool) :
    let checklist := firefighting = false ∧ complete = true
    let merits := checklist ∧ elapsed≤30 ∧ (design = true ∨ operation = true ∨ safety = true)
    checklist → (¬merits ↔ 30<elapsed ∨ (design = false ∧ operation = false ∧ safety = false)) := by
  dsimp only
  grind

--@ 14847 | 前次零次与已有一次时仅五百以上至一千的罚金额区分两档 | 按该条列明罚款上限，已确定可罚且分次，无裁量最低额推断，金额美元
theorem equipmentPenalty (prior fine : Nat) :
    let permissible := if prior=0 then fine≤500 else fine≤1000
    (¬permissible ∧ fine≤1000) ↔ prior=0 ∧ 500<fine ∧ fine≤1000 := by
  dsimp only
  grind

--@ 14993 14996 14995 14998 | 预付无线服务提供者包括批发及零售，年更新与月报告不能合为同一项，只有批发业务者也可能漏报 | 2009年七月后具增强服务能力、全年经营未退出，每月一次按不同月份计，企业年更新必要条件，不核具体费率
theorem prepaidReporting (months : Nat) (wholesale retail capable annual : Bool) :
    let due := capable = true ∧ (wholesale = true ∨ retail = true)
    let missed := due ∧ (annual = false ∨ months<12)
    retail = false → annual = true → (missed ↔ capable = true ∧ wholesale = true ∧ months<12) := by
  dsimp only
  grind

--@ 15002 15005 15008 | 多线系统既有新建和实质翻修两类入口，场外设备可行时不能用手动地点取代自动报告 | 固定2022年二月十六后、州内多线且无其他例外，其他服务达标，手动或增强替代均指合格地点，限设备地点子项
theorem offPremises (fresh renovated feasible automatic alternate : Bool) :
    let scope := fresh = true ∨ renovated = true
    let strict := scope ∧ ((feasible = true ∧ automatic = true) ∨ (feasible = false ∧ alternate = true))
    let loose := scope ∧ (automatic = true ∨ alternate = true)
    feasible = true → (loose ∧ ¬strict ↔ scope ∧ alternate = true ∧ automatic = false) := by
  dsimp only
  grind

--@ 15011 15014 15016 | 本州急救调度中心可以对接外部资源，若唯一在场者仅缺复苏证，现场路径受阻但外部路径独立 | 限2012年七月后主要接警点，外部指已安排认证资源，复苏、调度及增强证均有效才计现场资格，不处理个别通话例外
theorem dispatcherChannels (inState arranged communicator cpr emd : Bool) :
    let worker := communicator = true ∧ cpr = true ∧ emd = true
    let covered := inState = true ∧ (worker ∨ arranged = true)
    communicator = true → emd = true → cpr = false → (covered ↔ inState = true ∧ arranged = true) := by
  dsimp only
  grind

--@ 15093 15099 | 居家服务协议或州款任一路均可进入治理范围，暂离超九十日还要正当理由和记录 | 临时离家服务对象，排除后续永久终止，比较已选择暂停和延长时的合规文书，不从理由推出必须延长
theorem elderPause (days : Nat) (agreement funds cause documented : Bool) :
    let scope := agreement = true ∨ funds = true
    let supported := scope ∧ (days≤90 ∨ (cause = true ∧ documented = true))
    scope ∧ ¬supported ↔ (agreement = true ∨ funds = true) ∧ 90<days ∧ (cause = false ∨ documented = false) := by
  dsimp only
  grind

--@ 15101 15103 15106 | 州补午餐另约项目可直签或经地方机构，获批协议不能免除捐款至少每周入账 | 限原项目不能续约，另一本地第三编丙项目按核准表签约且每周有现金，不涉及需更频繁情形；按是否覆盖各周而非次数
theorem mealDeposits (covered weeks : Nat) (direct area approved : Bool) :
    let channel := approved = true ∧ (direct = true ∨ area = true)
    let met := channel ∧ covered=weeks
    covered≤weeks → (channel ∧ ¬met ↔ approved = true ∧ (direct = true ∨ area = true) ∧ covered<weeks) := by
  dsimp only
  grind

--@ 15221 15225 15230 | 新增货运服务的土地权益项目即使具成长性也须二十年寿命并排除运营费，误将远处条款失效扩张才会略过筛查 | 限采购关联土地、具公共目的与独立功效、经济增长已核，另一条款被判无效但本条独立，运营费为使用项目资金拟承担的金额
theorem freightDurability (years running : Nat) (related unrelatedVoid : Bool) :
    let screened := related = true ∧ 20≤years ∧ running=0
    let wrong := related = true ∧ (unrelatedVoid = true ∨ (20≤years ∧ running=0))
    wrong ∧ ¬screened ↔ related = true ∧ unrelatedVoid = true ∧ (years<20 ∨ 0<running) := by
  dsimp only
  grind

--@ 16068 16069 16071 | 直接标识、蓄意合并识别、可联系信息均须保密，仅剔姓名等直接项不足 | 适用州机构人口统计且已被请求，非个人部分可依法披露，无特别禁令，合并识别指机构意图，联系含线下或线上，按单字段拆分不强制发布网站
theorem contactPrivacy (agency direct linkage physical online : Bool) :
    let idInfo := direct = true ∨ linkage = true ∨ physical = true ∨ online = true
    let proper := agency = true ∧ ¬idInfo
    let crude := agency = true ∧ direct = false
    crude ∧ ¬proper ↔ agency = true ∧ direct = false ∧ (linkage = true ∨ physical = true ∨ online = true) := by
  dsimp only
  grind

--@ 16071 16072 | 可公开数据应请求提供、年更新与鼓励网上发布分层，以上网替代年更新会同时误拒与误放 | 同属指定表收集且可提供、已满整年且有请求，保密材料单独剔除；年内已更新指至少一次，不论载体
theorem demographicUpdate (updates : Nat) (answered web : Bool) :
    let mandatory := answered = true ∧ updates≥1
    let substitute := answered = true ∧ web = true
    (mandatory ∧ ¬substitute ↔ answered = true ∧ 0<updates ∧ web = false) ∧ (substitute ∧ ¬mandatory ↔ answered = true ∧ web = true ∧ updates=0) := by
  dsimp only
  grind

--@ 21307 16073 | 人口统计豁免的法定事由到规章首款只差一般过重且不显著并无另项，首款再到全称如实声明又差非显著而有另项 | 2026年起机构申请，显著蕴含超过，同一范围时点，证据和文件均备，真实且可证明，隐私是报告方式已无法保护；仅比较明文筛查不裁法规效力
theorem waiverTwoFilters (conflict burden significant privacy : Bool) :
    let statute := conflict = true ∨ burden = true ∨ privacy = true
    let rule := conflict = true ∨ significant = true ∨ privacy = true
    let packet := rule ∧ significant = true
    (significant = true → burden = true) → ((packet ↔ significant = true) ∧ (packet → rule) ∧ (rule → statute) ∧ (statute ∧ ¬rule ↔ burden = true ∧ significant = false ∧ conflict = false ∧ privacy = false) ∧ (rule ∧ ¬packet ↔ significant = false ∧ (conflict = true ∨ privacy = true))) := by
  dsimp only
  grind

--@ 16073 | 不改变真实可提交包的充要条件是每种事实下冲突或隐私理由均伴随显著负担 | 同一项目两项事实组合，假定其他材料均齐并接受如实负担说明；比较仅主张负担时声明与所有申请均声明，不推获批
theorem waiverEffect (otherFirst heavyFirst otherSecond heavySecond : Bool) :
    let eitherFirst := otherFirst = true ∨ heavyFirst = true
    let eitherSecond := otherSecond = true ∨ heavySecond = true
    let firstOK := eitherFirst ∧ heavyFirst = true
    let secondOK := eitherSecond ∧ heavySecond = true
    ((eitherFirst ↔ firstOK) ∧ (eitherSecond ↔ secondOK)) ↔ ((otherFirst = true → heavyFirst = true) ∧ (otherSecond = true → heavySecond = true)) := by
  dsimp only
  grind

--@ 21307 16069 16071 16073 | 单个样本可在线联系不等于无保护报告可作，存在充分汇总路径且无另两事由时不能仅据原表含联系方式申请 | 样本线上联系项，已验证汇总足以避免再识别且许可报告，固定无州联邦冲突，显著蕴含超过；不假定每个项目能聚合
theorem waiverSeparation (contact safeAggregate burden significant impossible : Bool) :
    let lawful := burden = true ∨ impossible = true
    let eligible := significant = true ∨ impossible = true
    let shortcut := contact = true ∨ eligible
    (safeAggregate = true → impossible = false) → (significant = true → burden = true) → safeAggregate = true → burden = false → (shortcut ∧ ¬lawful ∧ ¬eligible ↔ contact = true) := by
  dsimp only
  grind

--@ 16024 16026 16034 16041 | 市与开发商向两机关六十日内联送仍需可持续性证明，旧址再用单一偏好不能代替整体审查 | 限市已批准且适用该融资机制，材料齐备，整体一致由审核者独立判断，不称个别倡议系必要条件
theorem developmentPlan (office agency : Nat) (reuse consistent developer municipality : Bool) :
    let timely := developer = true ∧ municipality = true ∧ max office agency≤60
    let real := timely ∧ consistent = true
    let shortcut := timely ∧ reuse = true
    shortcut ∧ ¬real ↔ developer = true ∧ municipality = true ∧ office≤60 ∧ agency≤60 ∧ reuse = true ∧ consistent = false := by
  dsimp only
  grind

--@ 16054 16056 | 非营利医院或中心过债券合计上限与其他债主许可不排除部长驳回，部分驳回与全准须区分 | 限该融资计划，金额为合并后百万整美元，交易交割前另需在途信贷书面同意，假定其余均满足，驳回含部分，不推出实际拒绝
theorem healthCenterBonds (principal : Nat) (hospital center creditors consent rejection : Bool) :
    let scope := hospital = true ∨ center = true
    let ready := scope ∧ principal≤250 ∧ (creditors = true → consent = true)
    let intact := ready ∧ rejection = false
    ready ∧ ¬intact ↔ scope ∧ principal≤250 ∧ (creditors = false ∨ consent = true) ∧ rejection = true := by
  dsimp only
  grind

--@ 16122 16125 | 经销商及代理履行记录系统使用义务并不自动获得程序化接口权限，不能以另款无效代替明示书面同意 | 仅合规查核，排另有具体法定授权、其余条款无效但此项可独立执行；接口或自动任一即需同意，未授予任何访问能力
theorem transactionConsent (uses interface automated writing otherLoss : Bool) :
    let ordinary := uses = true ∧ ((interface = true ∨ automated = true) → writing = true)
    let swept := uses = true ∧ (otherLoss = true ∨ ordinary)
    swept ∧ ¬ordinary ↔ uses = true ∧ otherLoss = true ∧ writing = false ∧ (interface = true ∨ automated = true) := by
  dsimp only
  grind

--@ 16323 16326 | 旧规认证须分开两机关肯定与在场多数决定范围，恰半不能代替过半 | 仅按806旧制历史文字、为判断公开利益明显胜出而审；两机关均已同意接触方可议范围，假定每人一票、全体在场均投
theorem jointScope (yes present : Nat) (council board : Bool) :
    let allowed := council = true ∧ board = true
    let approved := allowed ∧ present<2*yes
    let weak := allowed ∧ present≤2*yes
    weak ∧ ¬approved ↔ council = true ∧ board = true ∧ present=2*yes := by
  dsimp only
  grind

--@ 16326 | 旧制联席会议至少迟三日，推荐后一个月内与送交后三月上限都须容纳首个可行日 | 806历史时窗，已先行开会且推荐已送，限同日推荐；月份截止日按对应日期事先给定，三月句作最迟解释，非固定九十日
theorem jointWindow (meeting afterReferral afterRecommendation : Nat) :
    let first := meeting+3
    let last := min afterReferral afterRecommendation
    first≤last ↔ meeting+3≤afterReferral ∧ meeting+3≤afterRecommendation := by
  dsimp only
  grind

--@ 16414 | 纸件与电子件前提相同，其他介质虽获审计长同意仍须守适用法律和档案条件 | 州各部门指定财政记录正本，三类载体择一，审批仅就其他介质，不推纸电无其他法要求
theorem officeRecords (paper electronic approval lawful recordRules : Bool) :
    let allowed := (paper = true ∨ electronic = true ∨ approval = true) ∧ lawful = true ∧ recordRules = true
    let careless := (paper = true ∨ electronic = true) ∧ lawful = true ∧ recordRules = true ∨ approval = true
    careless ∧ ¬allowed ↔ approval = true ∧ (lawful = false ∨ recordRules = false) := by
  dsimp only
  grind

--@ 16433 16434 | 信托目的相关不足以支付和解或判决，专门授权与用途相符均不可缺 | 只检经立法授权的信托资金用途，款项与判决或已正式缔结的和解相关，非诉讼启动依赖项
theorem settlementTrust (judgment settlement related specific : Bool) :
    let claim := judgment = true ∨ settlement = true
    let purposeOnly := claim ∧ related = true
    let legal := purposeOnly ∧ specific = true
    purposeOnly ∧ ¬legal ↔ related = true ∧ specific = false ∧ (judgment = true ∨ settlement = true) := by
  dsimp only
  grind

--@ 16442 16447 16448 | 部门结算费超实际且无特别法时触及费率指引，异议善意解决期受五月三十而非单纯三十天约束，另一项失效不移除 | 同一合法服务的部门间协议或扣账，非自身补贴，争议始于五月三十前，其他条失效仅免其他条，未推强行扣款或必然解决
theorem costDispute (charge cost untilMay elapsed : Nat) (special otherLost : Bool) :
    let over := cost<charge ∧ special = false
    let inWindow := elapsed≤min 30 untilMay
    let mistaken := elapsed≤30 ∨ otherLost = true
    over ∧ mistaken ∧ ¬inWindow ↔ cost<charge ∧ special = false ∧ (elapsed≤30 ∨ otherLost = true) ∧ (untilMay<elapsed ∨ 30<elapsed) := by
  dsimp only
  grind

--@ 16449 16455 | 采用州财务系统的适格部门绩效合同计量争议，初审通知十五日与后两段十日不能合并 | 限授权计划，已订合同和适格受害方，初审从完成资料及回应审核算，另两段分别从决定及上诉算，按日差
theorem contingencyReview (initial appeal decision : Nat) (system : Bool) :
    let good := system = true ∧ initial≤15 ∧ appeal≤10 ∧ decision≤10
    let sumOK := system = true ∧ initial+appeal+decision≤35
    sumOK ∧ ¬good ↔ system = true ∧ initial+appeal+decision≤35 ∧ (15<initial ∨ 10<appeal ∨ 10<decision) := by
  dsimp only
  grind

--@ 16568 16572 16574 | 电力零售未披露重大信息，误要求实际误导会漏掉仅有倾向者，另一人适用失效不撤本案消费者保护连接 | 限本州零售卖方19.05首款、合理消费者与重大性，排其他事由；只推93A第二节列明违反，不推损害赔偿或诉权
theorem powerCapacity (omitted tendency effect otherLoss : Bool) :
    let unfair := omitted = true ∧ (tendency = true ∨ effect = true)
    let actualOnly := omitted = true ∧ effect = true
    let swept := actualOnly ∧ otherLoss = false
    unfair ∧ ¬swept ↔ omitted = true ∧ ((tendency = true ∧ effect = false) ∨ (effect = true ∧ otherLoss = true)) := by
  dsimp only
  grind

--@ 16660 16661 16665 | 非法且无监管的博彩诱导可伪装合法商家或声称合法销售，误绑二者漏掉单一路径，另一人失效不外溢 | 固定不属明示获准活动且非法无监管事实另核，诱导已成，只有章首该项93A评价，不推刑责
theorem shamInducement (outside induced posing claiming otherLost : Bool) :
    let defect := outside = true ∧ induced = true ∧ (posing = true ∨ claiming = true)
    let both := outside = true ∧ induced = true ∧ posing = true ∧ claiming = true
    let ignored := both ∧ otherLost = false
    defect ∧ ¬ignored ↔ outside = true ∧ induced = true ∧ (posing = true ∨ claiming = true) ∧ (posing = false ∨ claiming = false ∨ otherLost = true) := by
  dsimp only
  grind

--@ 16714 16716 16717 | 个人家用易货和租赁也进入总价展示检查，双通道各有披露但不同时仍缺同步条件 | 固定州内定向面向自然人的合法产品、双通道广告，两渠道各有一次瞬时展示，其他显著与豁免已核，不推法人适用
theorem simultaneousPrice (audio visual : Nat) (barter lease personal : Bool) :
    let included := personal = true ∧ (barter = true ∨ lease = true)
    let simultaneous := included ∧ audio=visual
    included ∧ ¬simultaneous ↔ personal = true ∧ (barter = true ∨ lease = true) ∧ (audio<visual ∨ visual<audio) := by
  dsimp only
  grind

--@ 16736 16740 | 辅助生活住所月租与一次入住所需初评费分账，清退通知中把初评费加到月租上恰在费额正时超出纯租范围 | 初评费为单列入住所需、排食宿和持续服务，固定通知只涉及该月全部租金与这笔费，排其他争点，不论原费是否合法
theorem intakeDemand (rent intake : Nat) :
    let demand := rent+intake
    let onlyRent := demand=rent
    ¬onlyRent ↔ 0<intake ∧ rent<demand := by
  dsimp only
  grind

--@ 17494 17496 | 即使本期只有市镇选举，地方登记协调人空缺仍须十五工作日内补任，书记员可自任 | 限书记员办公室有登记职责的合格人选，三类选举均覆盖；比较假想只为联邦与州服务者，日数从空缺计
theorem clerkVacancy (days : Nat) (municipal federal state self eligible : Bool) :
    let covered := municipal = true ∨ federal = true ∨ state = true
    let appoint := covered ∧ eligible = true ∧ days≤15
    let narrow := (federal = true ∨ state = true) ∧ eligible = true ∧ days≤15 ∧ self = false
    appoint ∧ ¬narrow ↔ covered ∧ eligible = true ∧ days≤15 ∧ ((federal = false ∧ state = false) ∨ self = true) := by
  dsimp only
  grind

--@ 17640 17641 17642 17644 | 普通最低保险组合可以汇合两份计划的门诊范围，误要求单一计划全包会排除二者互补，同一规则对他人失效不移除门槛 | 同一州居民、有两类互斥穷尽门诊场景，不论提供地点；固定其余门槛及排除特殊视同计划，误删只作敏感性检查，不推罚款
theorem outpatientCoverage (firstA firstB secondA secondB elsewhere : Bool) :
    let combined := (firstA = true ∨ secondA = true) ∧ (firstB = true ∨ secondB = true)
    let single := (firstA = true ∧ firstB = true) ∨ (secondA = true ∧ secondB = true)
    let shortcut := single ∨ elsewhere = true
    combined ∧ ¬shortcut ↔ elsewhere = false ∧ ((firstA = true ∧ secondB = true ∧ firstB = false ∧ secondA = false) ∨ (firstB = true ∧ secondA = true ∧ firstA = false ∧ secondB = false)) := by
  dsimp only
  grind

--@ 17646 17651 17652 17655 | 未购医保且通常可负担者仍可就潜在罚款申诉，欠租刚三十日遇驱逐通知仍有应考量事项，另一案失效不移除 | 限适格及时申诉、未无家可归、无按揭拖欠及其他列举事项，仅问住房因素，未推实际困难或免罚
theorem hardshipFactors (arrears : Nat) (affordable uninsured eviction invalidOther : Bool) :
    let penaltyScreen := affordable = true ∧ uninsured = true
    let consider := penaltyScreen ∧ (30<arrears ∨ eviction = true)
    let narrow := penaltyScreen ∧ 30<arrears ∧ invalidOther = false
    consider ∧ ¬narrow ↔ penaltyScreen ∧ ((30<arrears ∧ invalidOther = true) ∨ (arrears≤30 ∧ eviction = true)) := by
  dsimp only
  grind

--@ 17675 17680 17692 | 绩效改进通知四十五日内三种提交任选，不解除独立法定义务，他人适用失效不能自动免除本案 | 收件同日起算且三种选项若选均已齐件同日，外部义务另经确认，无延长或特别豁免
theorem planAndLaw (days : Nat) (proposal waiver extension external otherInvalid : Bool) :
    let filed := days≤45 ∧ (proposal = true ∨ waiver = true ∨ extension = true)
    let compliant := filed ∧ external = true
    let shortcut := filed ∨ otherInvalid = true
    shortcut ∧ ¬compliant ↔ (filed ∧ external = false) ∨ (¬filed ∧ otherInvalid = true) := by
  dsimp only
  grind

--@ 17828 17830 17831 17840 | 州营获准重症单元也入域，单人最多两名患者不禁止一位患者对应两名护士，他案失效不改变上限 | 只论总数上限，两名注册当班护士各有患者且都照护同一人，另计各自其他患者，病情与配置合规另审
theorem nursePartners (first second : Nat) (licensed state authorized elsewhere : Bool) :
    let scope := licensed = true ∨ (state = true ∧ authorized = true)
    let numerical := scope ∧ first+1≤2 ∧ second+1≤2
    let loose := scope ∧ (elsewhere = true ∨ numerical)
    loose ∧ ¬numerical ↔ scope ∧ elsewhere = true ∧ (1<first ∨ 1<second) := by
  dsimp only
  grind

--@ 17841 17843 17844 17846 | 市营医院免分摊不当然免同市另两类实体，个案适用失效不得扩大成类豁免 | 比较一个急性医院、同市是否另有门诊手术中心或按176Y持证管理人，经营与地点分开，问至少一笔分摊对象不计数额
theorem cityHospital (municipal surgical manager licensed elsewhere : Bool) :
    let assessment := municipal = false ∨ surgical = true ∨ (manager = true ∧ licensed = true)
    let overbroad := assessment ∧ elsewhere = false
    municipal = true → (assessment ∧ ¬overbroad ↔ elsewhere = true ∧ (surgical = true ∨ (manager = true ∧ licensed = true))) := by
  dsimp only
  grind

--@ 17445 17450 17451 | 警署指定继任人也能签证明，仅让警长本人签将遗漏隐匿登记宣誓书与投票名单仅列编号两项检查 | 提交合格§24C证明且身份已核，无其他保护路径，限定警长或其指定的第二负责人，未申请转公开；只核拒公示登记宣誓书及现场表末仅编号，不推资格
theorem registrationFiles (chief successor designated affidavitPrivate numberOnly : Bool) :
    let qualified := chief = true ∨ (successor = true ∧ designated = true)
    let complete := affidavitPrivate = true ∧ numberOnly = true
    let required := qualified → complete
    let limited := chief = true → complete
    limited ∧ ¬required ↔ chief = false ∧ successor = true ∧ designated = true ∧ (affidavitPrivate = false ∨ numberOnly = false) := by
  dsimp only
  grind

end MA.Safeguards70
#print axioms MA.Safeguards70.releasePrograms
#print axioms MA.Safeguards70.dischargeReading
#print axioms MA.Safeguards70.outsideDiscretion
#print axioms MA.Safeguards70.fileDirection
#print axioms MA.Safeguards70.appealSchedule
#print axioms MA.Safeguards70.newsApproval
#print axioms MA.Safeguards70.recordSupersession
#print axioms MA.Safeguards70.fileAndAppeal
#print axioms MA.Safeguards70.correctivePath
#print axioms MA.Safeguards70.reviewGrain
#print axioms MA.Safeguards70.oversightCalendars
#print axioms MA.Safeguards70.reviewOversight
#print axioms MA.Safeguards70.researchClocks
#print axioms MA.Safeguards70.workAndTrainingSupersession
#print axioms MA.Safeguards70.libraryCopies
#print axioms MA.Safeguards70.separateAssets
#print axioms MA.Safeguards70.suspensionActor
#print axioms MA.Safeguards70.filesForReview
#print axioms MA.Safeguards70.monthlyRelease
#print axioms MA.Safeguards70.relatedEmergency
#print axioms MA.Safeguards70.classificationCycle
#print axioms MA.Safeguards70.bridgewaterScreen
#print axioms MA.Safeguards70.separateReviews
#print axioms MA.Safeguards70.disciplinaryUnits
#print axioms MA.Safeguards70.industryCompensation
#print axioms MA.Safeguards70.emergencyCopies
#print axioms MA.Safeguards70.cadreVacancy
#print axioms MA.Safeguards70.officeAndCadre
#print axioms MA.Safeguards70.domesticTransfer
#print axioms MA.Safeguards70.homeCountry
#print axioms MA.Safeguards70.furloughException
#print axioms MA.Safeguards70.clergyVisit
#print axioms MA.Safeguards70.volunteerYear
#print axioms MA.Safeguards70.activityCatalog
#print axioms MA.Safeguards70.fileScope
#print axioms MA.Safeguards70.annualInventory
#print axioms MA.Safeguards70.volunteerRecord
#print axioms MA.Safeguards70.incomingNotice
#print axioms MA.Safeguards70.counselChannels
#print axioms MA.Safeguards70.visitationCalendar
#print axioms MA.Safeguards70.grievanceClocks
#print axioms MA.Safeguards70.dietContinuity
#print axioms MA.Safeguards70.residentAccess
#print axioms MA.Safeguards70.dietGrievance
#print axioms MA.Safeguards70.staffReporting
#print axioms MA.Safeguards70.countyRemedy
#print axioms MA.Safeguards70.specialGrievance
#print axioms MA.Safeguards70.scannerArea
#print axioms MA.Safeguards70.scannerCertificates
#print axioms MA.Safeguards70.compromise
#print axioms MA.Safeguards70.returnsAtSixty
#print axioms MA.Safeguards70.supplyHours
#print axioms MA.Safeguards70.invoiceDiscount
#print axioms MA.Safeguards70.kegRefund
#print axioms MA.Safeguards70.greyhoundJudges
#print axioms MA.Safeguards70.racingAppeal
#print axioms MA.Safeguards70.conflictFallback
#print axioms MA.Safeguards70.noticeAfterAmendment
#print axioms MA.Safeguards70.adjusterThreshold
#print axioms MA.Safeguards70.passengerCount
#print axioms MA.Safeguards70.scannerFeeBand
#print axioms MA.Safeguards70.architectureHours
#print axioms MA.Safeguards70.facilityBatch
#print axioms MA.Safeguards70.mobileRecords
#print axioms MA.Safeguards70.opticianTraining
#print axioms MA.Safeguards70.glassesHours
#print axioms MA.Safeguards70.waterRenewal
#print axioms MA.Safeguards70.homeEducation
#print axioms MA.Safeguards70.dealerReach
#print axioms MA.Safeguards70.psychRenew
#print axioms MA.Safeguards70.hearingFields
#print axioms MA.Safeguards70.respiratoryLimit
#print axioms MA.Safeguards70.dentalFiles
#print axioms MA.Safeguards70.provisionalClocks
#print axioms MA.Safeguards70.communityExtension
#print axioms MA.Safeguards70.workerReferees
#print axioms MA.Safeguards70.lapsedTitle
#print axioms MA.Safeguards70.minorRecord
#print axioms MA.Safeguards70.midwifeSwitch
#print axioms MA.Safeguards70.witnessRequest
#print axioms MA.Safeguards70.retireCard
#print axioms MA.Safeguards70.breathReports
#print axioms MA.Safeguards70.tankDeductible
#print axioms MA.Safeguards70.seaReview
#print axioms MA.Safeguards70.equipmentReview
#print axioms MA.Safeguards70.equipmentPenalty
#print axioms MA.Safeguards70.prepaidReporting
#print axioms MA.Safeguards70.offPremises
#print axioms MA.Safeguards70.dispatcherChannels
#print axioms MA.Safeguards70.elderPause
#print axioms MA.Safeguards70.mealDeposits
#print axioms MA.Safeguards70.freightDurability
#print axioms MA.Safeguards70.contactPrivacy
#print axioms MA.Safeguards70.demographicUpdate
#print axioms MA.Safeguards70.waiverTwoFilters
#print axioms MA.Safeguards70.waiverEffect
#print axioms MA.Safeguards70.waiverSeparation
#print axioms MA.Safeguards70.developmentPlan
#print axioms MA.Safeguards70.healthCenterBonds
#print axioms MA.Safeguards70.transactionConsent
#print axioms MA.Safeguards70.jointScope
#print axioms MA.Safeguards70.jointWindow
#print axioms MA.Safeguards70.officeRecords
#print axioms MA.Safeguards70.settlementTrust
#print axioms MA.Safeguards70.costDispute
#print axioms MA.Safeguards70.contingencyReview
#print axioms MA.Safeguards70.powerCapacity
#print axioms MA.Safeguards70.shamInducement
#print axioms MA.Safeguards70.simultaneousPrice
#print axioms MA.Safeguards70.intakeDemand
#print axioms MA.Safeguards70.clerkVacancy
#print axioms MA.Safeguards70.outpatientCoverage
#print axioms MA.Safeguards70.hardshipFactors
#print axioms MA.Safeguards70.planAndLaw
#print axioms MA.Safeguards70.nursePartners
#print axioms MA.Safeguards70.cityHospital
#print axioms MA.Safeguards70.registrationFiles
