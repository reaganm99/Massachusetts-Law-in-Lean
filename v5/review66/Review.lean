import Std
namespace MA.Review66

--@ 864 904 863 903 | 在同一治疗中心，123A居民旧行为规程即使兼容也被全面取代，普通囚犯的兼容旧纪律规则不因430.02而取消 | 限旧规仅属各自领域，普通者无其他排除
theorem centerChoice (committed conflict : Bool) :
    let cancelled := (committed = true ∨ (committed = false ∧ conflict = true))
    ¬cancelled ↔ committed = false ∧ conflict = false := by
  dsimp only
  grind

--@ 867 870 | 自伤直接且完全相关的行为不得发纪律报告，纵超24小时错过非正式分流也不解除禁令 | 限已知自伤，非正式轻微处分假设合理判断和主管批准，另报事件通知心理团队
theorem selfInjury (hours : Nat) (direct whole : Bool) :
    let prohibited := direct = true ∧ whole = true
    ¬prohibited ∧ ¬hours ≤ 24 ↔ 25 ≤ hours ∧ (direct = false ∨ whole = false) := by
  dsimp only
  grind

--@ 878 879 880 889 | 有责书面决定五工作日，收件起第十五日遇休顺延，结案后普通和DDU程序复核十工作日 | 无书面延免，roll为第15日起至首工作日差，普通副监和DDU指定人员分列
theorem appealChain (decision appeal roll ordinary special : Nat) :
    decision ≤ 5 → appeal=15+roll → (appeal>15 ∧ ordinary ≤ 10 ∧ special ≤ 10 ↔ roll>0 ∧ max ordinary special ≤ 10) := by
  grind

--@ 886 887 | 第一类单项电话特权剥夺60至120日与限制住房中最多执行15日分属不同尺度 | 电话，排除电视收音机保留例；不推取消余期
theorem phoneLimit (ordered served : Nat) :
    60 ≤ ordered → ordered ≤ 120 → served ≤ 15 → ordered-served ≥ 45 ∧ (ordered-served = 45 ↔ ordered=60 ∧ served=15) := by
  grind

--@ 890 892 | 医学禁忌不能以72小时精神疾病例外证明代替 | 按430.23明列430.29，合格精神筛查与书面证明内容另满足
theorem screeningLimits (hours : Nat) (medical smi certified : Bool) :
    let allowed := medical = false ∧ (smi = false ∨ (certified = true ∧ hours ≤ 72))
    smi = true → certified = true → (¬allowed ↔ medical = true ∨ hours>72) := by
  dsimp only
  grind

--@ 891 892 | DDU第180天起每90天复核不能替代严重精神疾病者每72小时复核 | 授权日为日零，额外连续复核，固定每24小时一日
theorem separateReviews (k : Nat) :
    let first := 180+90*k
    let next := 180+90*(k+1)
    (next-first)*24=2160 ∧ 72 < (next-first)*24 := by
  dsimp only
  grind

--@ 896 | 临释不足120天时五天内与重大即时威胁二选一，怀孕禁令独立 | 只考察430.35安置限制，受保护身份本身不得作为理由
theorem releaseProtection (release duration : Nat) (threat pregnant : Bool) :
    let gate := pregnant = false ∧ (120 ≤ release ∨ duration ≤ 5 ∨ threat = true)
    release < 120 → (gate ∧ threat = false ↔ pregnant = false ∧ duration ≤ 5 ∧ threat = false) := by
  dsimp only
  grind

--@ 897 898 899 | 机构监督职责不替代超48小时紧急暂停的局长授权和正当理由，也不替代年度审查 | 已由监狱长认定紧急，机构监督亦核，年度审查独立核
theorem emergencyReview (hours : Nat) (authorized cause annual monitored : Bool) :
    let gates := (hours≤48 ∨ (authorized = true ∧ cause = true)) ∧ annual = true ∧ monitored = true
    hours>48 → (gates ∧ authorized = true ↔ annual = true ∧ cause = true ∧ authorized = true ∧ monitored = true) := by
  dsimp only
  grind

--@ 865 905 | 普通规章中央政策档、每馆副本和院长档齐仍可能欠治疗中心分单元副本 | 同一机构，治疗中心院长档、院档与居民馆均另齐；不同单元不重计且危机与最低特权单元分开
theorem copyGap (units stocked : Nat) (central libraries crisis minimum chief : Bool) :
    let ordinary := central = true ∧ libraries = true ∧ chief = true
    let treatment := stocked=units ∧ crisis = true ∧ minimum = true
    stocked≤units → (ordinary ∧ ¬treatment ↔ ordinary ∧ (stocked<units ∨ crisis = false ∨ minimum = false)) := by
  dsimp only
  grind

--@ 868 869 | 最低安全级主任任命需主管职级或职能，纪律员经协商认为可用DDU即应转，主任尚可否决 | 限最低安全级、任命人正确；转送含报告和摘要，主任决定听否
theorem dduPath (rank function possible forwarded decision : Bool) :
    let selected := rank = true ∨ function = true
    let referred := possible = true → forwarded = true
    decision = false → (selected ∧ referred ∧ forwarded = false ↔ selected ∧ possible = false ∧ forwarded = false) := by
  dsimp only
  grind

--@ 866 871 872 | 收件复核和分项后送件各限两工作日，同日复核分项时跨周末或假日日历超过四日仍可合规 | 排除周六日与假日去重，工作日差，固定复核当日分项，无豁免
theorem differentStarts (review service excluded : Nat) :
    review≤2 → service≤2 → (review+service+excluded>4 ↔ excluded>4-(review+service)) ∧ (review+service+excluded=4+excluded ↔ review=2 ∧ service=2) := by
  grind

--@ 888 | 无认定延缓初期上限一年，不妨碍期末有未决指控时延至听证认定后，可超一年 | 同意且期间新生指控，按整月，追加时间为外给，不推违反期限或当然有责
theorem continuedFinding (initial extra : Nat) (unresolved : Bool) :
    let needed := unresolved = true ∧ extra>0
    initial≤12 → (needed ∧ initial+extra>12 ↔ unresolved = true ∧ extra>12-initial) := by
  dsimp only
  grind

--@ 882 883 885 886 | 同一事件第一类逃脱及两项第一类指控各15日均合单项，合计超30，抵扣不能修复判处总量 | 三项独立成立，无特别授权；扣期只算余时
theorem aggregateDetention (first second third credit : Nat) :
    first=15 → second=15 → third=15 → first≤15 ∧ second≤15 ∧ third≤15 ∧ first+second+third>30 ∧ (first+second+third-credit ≤ 30 ↔ credit≥15) := by
  grind

--@ 874 875 876 877 | 沉默外仅有未当面出示线人材料时，缺可靠可信认定、审理人为目击者或未达优势证明均过不了必要项 | 沉默不能单独定责，必须另有线人材料，保密记录与其他程序另核
theorem informantOnly (witness reliable credible burden evidence : Bool) :
    let other := evidence = true ∧ reliable = true ∧ credible = true
    let needed := witness = false ∧ other ∧ burden = true
    ¬needed ↔ witness = true ∨ reliable = false ∨ credible = false ∨ burden = false ∨ evidence = false := by
  dsimp only
  grind

--@ 872 873 | 同时送通知与自动披露时24小时通知线不保证48小时披露线，代表一次改请另有三工作日门槛 | 两项时间分别输入，代表提前书面改请；仅看独立门槛，未断言所有组合可排期
theorem lateDiscovery (lead work : Nat) :
    let notice := lead≥24
    let documents := lead≥48
    let amendment := work≥3
    notice ∧ ¬(documents ∧ amendment) ↔ (lead≥24 ∧ lead<48) ∨ (lead≥48 ∧ work<3) := by
  dsimp only
  grind

--@ 906 909 | 三人小组安保、临床、项目各至少一人必各一人，撤一而不补无法保持配置 | 三类分立全覆盖，院长任命，主席来自组内
theorem boardRoles (security clinical programs : Nat) :
    security+clinical+programs=3 → security≥1 → clinical≥1 → programs≥1 → security=1 ∧ clinical=1 ∧ programs=1 := by
  grind

--@ 907 908 | 拒绝非正式处理时正式报告应在下班前转交，调查中另有限制记事件报告和每日复查 | 限已限制且需正式报告，转交时间同刻不算提前
theorem reportingOrder (sent shiftEnd : Nat) (incident daily : Bool) :
    let checks := sent < shiftEnd ∧ incident = true ∧ daily = true
    sent ≤ shiftEnd → (¬checks ↔ sent=shiftEnd ∨ incident = false ∨ daily = false) := by
  dsimp only
  grind

--@ 911 912 | 逃脱属最高严重级，减轻与加重指南之间，最低特权单元和特权损失分别扩20日 | 仅两维指南，认定已达较大可能，非唯一授权的处分
theorem severityPair (unit loss : Nat) :
    unit≤30 → loss≤80 → (¬(unit≤10 ∧ loss≤60) ↔ unit≥11 ∨ loss≥61) := by
  grind

--@ 884 913 914 | 治疗中心院长明确免除普通程序期限时，非紧急情况下未书面或无充分原因不满足430的一般免除 | 同等假设不同规程；排除430.23所列特项与431紧急暂停，仅测明列要件
theorem waiverDifference (granted writing cause emergency : Bool) :
    let general := granted = true ∧ writing = true ∧ cause = true
    granted = true ∧ emergency = false ∧ ¬general ↔ emergency = false ∧ granted = true ∧ (writing = false ∨ cause = false) := by
  dsimp only
  grind

--@ 925 927 928 | 有申请材料且达最低安全等级和岗位规格者，列举罪或未遂的普利茅斯特别排除才造成地点差 | 仅列举条件；服刑中；未论最终选择
theorem plymouthException (filed minimum qualified named attempt : Bool) :
    let base := filed = true ∧ minimum = true ∧ qualified = true
    base ∧ ¬(base ∧ named = false ∧ attempt = false) ↔ base ∧ (named = true ∨ attempt = true) := by
  dsimp only
  grind

--@ 936 937 949 | 无工业项目机构员工仍在一般范围内，项目主管办公室副本与联合实施要求则以项目存在为前提 | 其余中央院长与馆藏副本另核，限本机构员工
theorem industrySite (employee program office joint : Bool) :
    let checks := employee = true ∧ (program = false ∨ (office = true ∧ joint = true))
    employee = true → office = false → (checks ↔ program = false) := by
  dsimp only
  grind

--@ 943 944 | 日工时少于六小时须主任另定且院长批准，工资晋级不能再以工龄阈值筛退 | 仅两项门槛，绩效足，工龄阈值为反事实
theorem sixHour (minutes tenure threshold : Nat) (director warden : Bool) :
    let shiftOk := minutes≥360 ∨ (director = true ∧ warden = true)
    minutes<360 → (shiftOk ∧ ¬(shiftOk ∧ tenure≥threshold) ↔ director = true ∧ warden = true ∧ tenure<threshold) := by
  dsimp only
  grind

--@ 945 | 工伤前三工作日全额，此后半额，双倍日薪单位计支出与全额差正好为超三日数 | 固定正日薪含年资不含加班，直接工伤且无故意，先交医疗报告
theorem injuryMultiplier (days : Nat) :
    let paid := 2*min days 3+(days-3)
    paid+(days-3)=2*days ∧ (paid=2*days ↔ days≤3) := by
  dsimp only
  grind

--@ 946 948 | 材料领用与工时卡均到位仍不能仅凭两项成本得到含制造间接与行销管理储备的四项总数 | 安全制度工时卡控制与成本表交接均核，非负同单位
theorem costRecord (material labor overhead admin : Nat) (timecard requisition : Bool) :
    let total := material+labor+overhead+admin
    timecard = true ∧ requisition = true ∧ material+labor<total ↔ timecard = true ∧ requisition = true ∧ (overhead>0 ∨ admin>0) := by
  dsimp only
  grind

--@ 915 916 931 932 | 中心院长负责实施监督且可自行年审，干部岗位规章由局长或受托人监督和年审，机构实施不替代备忘送交 | 已落实机构内实施，审阅次数按主管人分列，监督独立输入
theorem annualRoles (centerYears cadreYears : Nat) (centerWatch centralWatch memo : Bool) :
    let center := centerYears≥1 ∧ centerWatch = true
    let cadre := cadreYears≥1 ∧ centralWatch = true ∧ memo = true
    centerYears+cadreYears=2 → center → (¬cadre ↔ centerYears=2 ∨ centralWatch = false ∨ memo = false) := by
  dsimp only
  grind

--@ 923 924 926 | 获批全时岗位新设或距空缺至多60日触发筛选，找不到合适人选转写详细说明 | 预释放机构，按拟设数量与获批准数核，时间只适用既有岗位
theorem postVacancy (days posts limit : Nat) (created candidate full : Bool) :
    let covered := full = true ∧ posts>0 ∧ posts≤limit
    let duty := covered ∧ (created = true ∨ days≤60) ∧ candidate = false
    days>60 → (duty ↔ created = true ∧ full = true ∧ 1≤posts ∧ posts≤limit ∧ candidate = false) := by
  dsimp only
  grind

--@ 929 930 | 经分类最终批准仍待机构选中；当选后无失职时严重违纪有责且受制裁才触及该项复查理由 | 已由院方认为应终止，不推一定终止，批准数量和选中名次为候选号
theorem postSelection (number chosen : Nat) (failure serious guilty sanctioned : Bool) :
    let inPost := 1≤chosen ∧ chosen≤number
    let review := inPost ∧ (failure = true ∨ (serious = true ∧ guilty = true ∧ sanctioned = true))
    failure = false → serious = true → guilty = true → (review ↔ chosen>0 ∧ number≥chosen ∧ sanctioned = true) := by
  dsimp only
  grind

--@ 938 940 941 | 使用在押劳动供出售的商品或服务纳入工业项目，初聘须先筛并经双批列册 | 只比较两类产出与时间条件，目录匹配，双批已核
theorem industryEntry (screen hire : Nat) (goods services labor approved : Bool) :
    let industry := labor = true ∧ (goods = true ∨ services = true)
    let screened := industry ∧ screen<hire ∧ approved = true
    goods = false → labor = true → (screened ↔ services = true ∧ screen<hire ∧ approved = true) := by
  dsimp only
  grind

--@ 607 608 638 | 评估与情报不属CORI，死亡相关CORI的裁量披露入口不能挪到两类材料 | 限单一类材料，不含在逃追查等其他入口，只检媒体发布
theorem protectedRecords (evaluative intelligence death formal : Bool) :
    let cori := formal = true ∧ evaluative = false ∧ intelligence = false
    death = true → formal = true → (¬(cori ∧ death = true) ↔ evaluative = true ∨ intelligence = true) := by
  dsimp only
  grind

--@ 609 610 611 | 许可访问下可行时名单须提前48小时，首90日在押仅为审查因素；停访时即使及时亦禁止面谈 | 院长建议与局长批准一般途径，排除其他安全事由，书面和获准对方付费电话分开
theorem mediaGate (lead : Nat) (recommend approval suspended feasible : Bool) :
    let ordinary := recommend = true ∧ approval = true ∧ (feasible = false ∨ lead≥48)
    ordinary ∧ ¬(ordinary ∧ suspended = false) ↔ recommend = true ∧ approval = true ∧ suspended = true ∧ (lead<48 → feasible = false) := by
  dsimp only
  grind

--@ 611 612 613 | 纪录片可识别照同时要求签署同意和局长预批，联邦或外州服刑人另须所属机关书面批准 | 已核实身份，媒体一般准入满足，雇员另行同意
theorem documentaryConsent (signed prior federal interstate external : Bool) :
    let ordinary := signed = true ∧ prior = true
    let gate := ordinary ∧ ((federal = true ∨ interstate = true) → external = true)
    ordinary ∧ ¬gate ↔ ordinary ∧ (federal = true ∨ interstate = true) ∧ external = false := by
  dsimp only
  grind

--@ 623 627 628 629 | CFI辖外返回须通知转卷及收押令、入所核对和安全保管，齐转两件仍会漏后两项 | 已经通知本州收容机构，材料均取自同一人
theorem outOfState (folder process audited secure : Bool) :
    let complete := folder = true ∧ process = true ∧ audited = true ∧ secure = true
    folder = true ∧ process = true ∧ ¬complete ↔ folder = true ∧ process = true ∧ (audited = false ∨ secure = false) := by
  dsimp only
  grind

--@ 636 638 639 640 644 | 本人自阅时不用表不单独阻却，获批评估资料按请求一份，情报与单独医疗档不得沿用同一路径 | 排除其他保密事由，单独医牙心理档属域外而非当然拒绝，不判费用
theorem personalCopy (copies : Nat) (intel separate approved requested : Bool) :
    let path := intel = false ∧ separate = false ∧ approved = true ∧ requested = true ∧ copies=1
    approved = true → requested = true → copies>0 → (¬path ↔ intel = true ∨ separate = true ∨ copies≥2) := by
  dsimp only
  grind

--@ 642 643 | 个人无同意能力时复归机构仍受必要性限制，刑事司法机关另需法定职责所需且受DCJIS规制 | 同一评估信息两请求，均仅必要门槛，不适用本人自阅
theorem agencyLimits (unable consent needed official dcjis : Bool) :
    let rehab := needed = true ∧ (unable = true ∨ consent = true)
    let judicial := official = true ∧ dcjis = true
    unable = true → (rehab ∧ ¬judicial ↔ needed = true ∧ (official = false ∨ dcjis = false)) := by
  dsimp only
  grind

--@ 640 645 646 647 | 拒阅后对DCJIS的30日与院内书面上诉回复15工作日非同一时钟，更正请求无回复且超15工作日可另求复核 | 未更改指导期限、两书面请求同时收到、无提前答复，天数自然日与工作日分别输入
theorem independentReview (calendar working : Nat) :
    working≤calendar → (calendar≤30 ∧ ¬(working≤15) ↔ 16≤working ∧ working≤calendar ∧ calendar≤30) := by
  grind

--@ 605 608 615 | 员工志愿者合同人员均转公共事务负责人，公共记录途径另有追踪协调 | 只问官方回应路径和追踪，排其他主体，不推披露
theorem mediaRouting (employee contractor volunteer publicRecords tracked : Bool) :
    let actor := employee = true ∨ contractor = true ∨ volunteer = true
    let done := actor ∧ (publicRecords = true → tracked = true)
    employee = false → (actor ∧ ¬done ↔ (contractor = true ∨ volunteer = true) ∧ publicRecords = true ∧ tracked = false) := by
  dsimp only
  grind

--@ 621 624 625 626 | 部门内两类在押者均建档转档，未决羁押用纸夹、已判用六分卷，不能只迁已判档 | 两组互斥且穷尽，收容院与中央档案义务分开，内部转所，无状态转换
theorem transferFolders (sentenced detainees moved : Nat) (department : Bool) :
    let transfer := department = true ∧ moved=sentenced+detainees
    moved=sentenced → (¬transfer ↔ department = false ∨ detainees>0) := by
  dsimp only
  grind

--@ 622 637 648 631 | 155规章机构实施可明文委派且三处存本；157还需囚犯政策手册并列院长实施 | 比对列举主体，不推未明示处不得委派；仅按157.15第二项前半句，避后句105转引
theorem manualAvailability (manual warden delegate centralFile libraries : Bool) :
    let copies := centralFile = true ∧ libraries = true
    let files := copies ∧ (warden = true ∨ delegate = true)
    let evaluation := copies ∧ warden = true ∧ manual = true
    files ∧ ¬evaluation ↔ copies ∧ ((warden = true ∧ manual = false) ∨ (warden = false ∧ delegate = true)) := by
  dsimp only
  grind

--@ 675 677 678 | 无害外部社会访谈普通申请摘要恰一页，至少按三纸一电子提交并先附伦理核准证明 | 只取四项下限，排简化；180.08转180.06与180.07申请清单分读
theorem outsideInterview (abstract hard electronic board submit : Nat) :
    hard+electronic=4 → (abstract=1 ∧ hard≥3 ∧ electronic≥1 ∧ board<submit ↔ hard=3 ∧ electronic=1 ∧ abstract=1 ∧ submit>board) := by
  grind

--@ 681 | 囚犯与员工少量访谈两种简化事由分别按五人，恰十人同时过人数线必各五 | 分别申请，个别审批及执行主任裁量保留，非合并豁免
theorem smallStudy (inmates employees : Nat) (warden divisionHead : Bool) :
    inmates+employees=10 → (inmates≤5 ∧ employees≤5 ∧ warden = true ∧ (warden = true ∨ divisionHead = true) ↔ inmates=5 ∧ employees=5 ∧ warden = true) := by
  grind

--@ 679 682 | 受访囚犯报酬须院长明许，员工领研究者报酬仍可触及违规撤许风险 | 双方均收取正额，外部社会访谈，工作项目法定条件另核，撤许非必然
theorem remuneration (subject employee : Nat) (permission : Bool) :
    let exposed := (subject>0 ∧ permission = false) ∨ employee>0
    subject>0 → (¬exposed ↔ permission = true ∧ employee=0) := by
  dsimp only
  grind

--@ 689 696 697 | 州设施暂住者满30连续日无纪律报告可进入收音机裁量，Bridgewater排除；额外物品两签另计 | 预审在押，额外物品安全和空间足，双签不替代收音机门槛
theorem transientRadio (days : Nat) (hospital clean committee commissioner : Bool) :
    let radio := hospital = false ∧ days≥30 ∧ clean = true
    let extra := hospital = false ∧ committee = true ∧ commissioner = true
    radio ∧ ¬extra ↔ radio ∧ (committee = false ∨ commissioner = false) := by
  dsimp only
  grind

--@ 692 693 694 | 院长任命财产员可入库但不免IMS现行个清和逐人年盘点，另派人员仅特别授权可入 | 非院长非代理，当前清单人数按同一基数且不重复
theorem custodyInventory (housed current annual : Nat) (appointed special : Bool) :
    current≤housed → annual≤housed → ((appointed = true ∨ special = true) ∧ current+annual=2*housed ∧ appointed = false ↔ appointed = false ∧ special = true ∧ current=housed ∧ annual=housed) := by
  grind

--@ 691 695 704 | 转押随车袋中每件须获准且与人同车，食物即使通常可持有仍不能跨机构携运 | 其他标准程序满足，袋内非空，限机构间转移
theorem transferFood (items food approved : Nat) (vehicle : Bool) :
    food≤items → approved≤items → (vehicle = true ∧ approved=items ∧ food=0 ↔ vehicle = true ∧ approved=items+food) := by
  grind

--@ 698 699 | 无法购买的普通物经院长审批和准入单入院仍可因所有权证明及替代证据均缺转违禁 | 非刊物非指定供应商非特殊购入，已受询
theorem ownershipGap (slip approval proof alternate : Bool) :
    let entry := slip = true ∧ approval = true
    entry ∧ ¬(proof = true ∨ alternate = true) ↔ slip = true ∧ approval = true ∧ proof = false ∧ alternate = false := by
  dsimp only
  grind

--@ 701 702 | 普通扣物若可作证据须当班结束前交保管；一周初告与两轮30日不答复处分不替代前项 | 非款票与特别程序，假定证据用途已毕后另判违禁，末告首轮满即发
theorem evidenceBeforeDisposal (handoff duty notice passed : Nat) :
    let gates := handoff≤duty ∧ notice≤7 ∧ passed≥30+30
    passed≥30 → (¬gates ↔ handoff>duty ∨ notice>7 ∨ passed-30<30) := by
  dsimp only
  grind

--@ 703 | 1991年4月12日前持有且此后未升安全级，证明近12月来访直系亲属全无法存放时才中强制批准分支 | 证明人数不重复且非空，不推其他情形必拒
theorem storageHistory (visits unable : Nat) (prior higher : Bool) :
    unable≤visits → visits>0 → prior = true → (¬(prior = true ∧ higher = false ∧ visits=unable) ↔ higher = true ∨ visits-unable≥1) := by
  grind

--@ 700 705 706 | 逃脱超一年转处分的一般程序仍排护照等身份证件；恰满一年与逾年应分开 | 按周年界比较，处分权限与进入后近亲30日通知分开，不断言必须启动
theorem escapeProperty (elapsed anniversary reply : Nat) (passport : Bool) :
    let pathway := anniversary<elapsed ∧ passport = false ∧ reply>30
    anniversary≤elapsed → (¬pathway ↔ elapsed=anniversary ∨ passport = true ∨ reply≤30) := by
  dsimp only
  grind

--@ 696 708 | 无书面许可的法律资料交换例外不容在自己房间保存他人材料，超一立方英尺外储须另核 | 只核自己材料与他人资料两项，超量按整数立方英寸
theorem legalTransfer (own other : Nat) (offsite : Bool) :
    let permitted := other=0 ∧ (own≤1728 ∨ offsite = true)
    own>1728 → (¬permitted ↔ other>0 ∨ offsite = false) := by
  dsimp only
  grind

--@ 712 713 | 年度普通期限可变更不自动授权监狱长紧急暂停逾48小时 | 无其他法律要求，适当情形，紧急情形已判定
theorem exceptionAuthority (hours : Nat) (modified commissioner : Bool) :
    let suspension := hours≤48 ∨ commissioner = true
    modified = true ∧ ¬suspension ↔ modified = true ∧ hours>48 ∧ commissioner = false := by
  dsimp only
  grind

--@ 714 715 | 物业委员会审查与局长或受托人年审在同年合计两次不足替代各一次 | 两组互斥会议，委员会未另受托，局长备忘完成
theorem propertyAnnual (panel chief : Nat) :
    panel+chief=2 → (¬(panel≥1 ∧ chief≥1) ↔ panel=2 ∨ chief=2) := by
  grind

--@ 673 683 684 | 机构与处室联合研究需双方有开工前审看机会，机构落实与部门实施分工不能替代 | 部门管理者和机构范围，双方机会同日，局长审看审批另列
theorem internalOpportunity (review start : Nat) (institution division commissioner localImpl centralImpl : Bool) :
    let timing := (institution = true → review<start) ∧ (division = true → review<start)
    let implementation := centralImpl = true ∧ (institution = true → localImpl = true)
    review≥start → (timing ∧ implementation ∧ commissioner = true ↔ institution = false ∧ division = false ∧ centralImpl = true ∧ commissioner = true) := by
  dsimp only
  grind

--@ 709 710 711 | 全员培训与年度审计均满足且全年四会也不保证各季都有会；若另三季各一次则首季也一次 | 四个季度互不重叠，全员已培训且审计指令与执行完成合并核
theorem quarterlyControls (first second third fourth : Nat) (trained audit : Bool) :
    let compliance := trained = true ∧ audit = true ∧ min first (min second (min third fourth))≥1
    first+second+third+fourth=4 → (compliance ↔ trained = true ∧ audit = true ∧ first=1 ∧ second=1 ∧ third=1 ∧ fourth=1) := by
  dsimp only
  grind

--@ 991 993 | 批准与实休首半年截点不同时，以两者间的申请检验七日门槛，差集恰为超过168小时的组合 | 非预释放，初次无紧急；两次均留足12小时或处于末两周，自然半年度，年度及滚动总量另核
theorem twoClocks (approvalHalf actualHalf atDay used ask : Nat) :
    let gateA := (atDay<approvalHalf → used+ask≤168)
    let gateB := (atDay<actualHalf → used+ask≤168)
    approvalHalf ≤ actualHalf → (gateA ∧ ¬gateB ↔ approvalHalf≤atDay ∧ atDay<actualHalf ∧ used+ask>168) := by
  dsimp only
  grind

--@ 991 993 | 两次各一至六日单独看皆低于七日，合计超过七日时两时钟分流；两次六日仍满足全年十四日与预留 | 第二次在批准首半年之后而实休首半年末两周内，仅两次，无其他申请或休假，限时间核算
theorem jointBudget (first second : Nat) :
    1≤first → first≤6 → 1≤second → second≤6 → 24*first+12≤168 ∧ 24*second≤168 ∧ 24*(first+second)+12≤336 ∧ (24*(first+second)>168 ↔ 8≤first+second) := by
  grind

--@ 992 997 1007 | 普通初次须已过有效日至较早终点一半且距该日三年内，六年以内前者蕴涵后者 | 自然月对齐的同长半程假设，无旧证及特殊罪，含适合与身心能力确认
theorem ordinaryHalf (span served : Nat) (fit verified : Bool) :
    span≤72 → served≤span → ((span≤2*served ∧ span≤served+36 ∧ fit = true ∧ verified = true) ↔ span≤2*served ∧ fit = true ∧ verified = true) := by
  grind

--@ 994 995 997 | 恰18岁且非员工、非假释者仍不能弥补机构小组人数过多或缺赞助核验 | 固定机构与院长均批准、角色齐备，核初次提交
theorem sponsorPanel (age members : Nat) (employee parole checked : Bool) :
    let valid := age≥18 ∧ employee = false ∧ parole = false ∧ members≥3 ∧ members≤5 ∧ checked = true
    age=18 → employee = false → parole = false → members≥3 → (¬valid ↔ members>5 ∨ checked = false) := by
  dsimp only
  grind

--@ 998 1000 1005 | 后次成功完成首次才可申请，协调员既应转交更新报告又要将适用文件入卷 | 限报告已收到的持续正状态，案卷分设
theorem repeatFile (initial forwarded filed separate : Bool) :
    let complete := initial = true ∧ forwarded = true ∧ filed = true ∧ separate = true
    initial = true → forwarded = true → (¬complete ↔ filed = false ∨ separate = false) := by
  dsimp only
  grind

--@ 1002 1003 1004 | 逾令定时点返院触发报告，两小时规则更窄，不能把未达后者当成守时 | 仅比较一个迟归事由，排除提前命返与其他事由及裁量，无延期，分钟差
theorem lateIncident (actual due : Nat) :
    let breach := due<actual
    let declaration := due+120<actual
    breach ∧ ¬declaration ↔ 1≤actual-due ∧ actual-due≤120 := by
  dsimp only
  grind

--@ 1006 | 紧急延长与事前取消的理由归档分别限一周和五工作日，两者可在相同日差上分流 | 有权机关已命令；分别假设相同时间跨度
theorem extensionFile (days work : Nat) :
    work≤days → (days>7 ∧ work≤5 ↔ days≥8 ∧ work≤5 ∧ days-work≥3) := by
  grind

--@ 996 999 | 紧急离院情形许可单转送不超过一周，另须电话后立即书面补告，不能套用普通提前七日单轨 | 紧急已核实，普通通知相对日差给定；初次相片义务另核
theorem emergencyNotice (forward lead : Nat) (phone immediate : Bool) :
    let urgent := forward≤7 ∧ phone = true ∧ immediate = true
    let usual := lead≥7
    usual ∧ ¬urgent ↔ lead≥7 ∧ (forward>7 ∨ phone = false ∨ immediate = false) := by
  dsimp only
  grind

--@ 1001 1004 | 初次须先读签注明日期，全程携双方签字证本不能弥补在出发一刻才补签 | 证本已列规则与条件，时间按序号，已读
theorem passbook (sign depart : Nat) (dated warden carried : Bool) :
    let initial := sign<depart ∧ dated = true
    let continuous := sign≤depart ∧ warden = true ∧ carried = true
    dated = true → (continuous ∧ ¬initial ↔ sign=depart ∧ warden = true ∧ carried = true) := by
  dsimp only
  grind

--@ 744 745 746 | 逃脱返回列入收押，登记机关先分流，返回画面录入后州法院刑期IMS有错须人工更正和中央清单 | 限已判本州法院，返回画面、人工计算勾选与登记员核查前置
theorem returnReview (auto manual entered : Nat) (classified returned listed : Bool) :
    let compliant := classified = true ∧ returned = true ∧ (auto≠manual → entered=manual ∧ listed = true)
    auto≠manual → classified = true → returned = true → (¬compliant ↔ entered≠manual ∨ listed = false) := by
  dsimp only
  grind

--@ 747 749 | 机构转入时未盖核查章或未计入均通知；新增刑期资料须送，可能临释要求立即通知 | 两项同时发生，已转交文件，身份核对正常
theorem extraDocument (lag : Nat) (stamp accounted imminent : Bool) :
    let notify := stamp = false ∨ accounted = false
    notify ∧ ¬(imminent = true → lag=0) ↔ (stamp = false ∨ accounted = false) ∧ imminent = true ∧ lag>0 := by
  dsimp only
  grind

--@ 750 886 | 第一类扣善时单事件合计360日上限，任何一级驳回仍阻止扣除 | 固定依法仍享旧制善时，建议已作；上级输入为潜在同意，驳回即终
theorem forfeitureReview (one two : Nat) (warden deputy commissioner : Bool) :
    let within := one+two≤360
    let ok := within ∧ warden = true ∧ deputy = true ∧ commissioner = true
    one≤360 → two≤360 → warden = true → commissioner = true → (¬ok ↔ one+two>360 ∨ deputy = false) := by
  dsimp only
  grind

--@ 752 753 | 值班主管在非办公或档案负责人及代理缺位时负责放行；操作手册可查不能替代专门培训 | 限岗位和准备工作，实际释放命令另计
theorem releaseCoordinator (business absent manual trained : Bool) :
    let duty := business = false ∨ absent = true
    manual = true ∧ duty ∧ trained = false ↔ manual = true ∧ trained = false ∧ (business = true → absent = true) := by
  dsimp only
  grind

--@ 713 754 | 副局长启动超48小时暂停，刑期计算一般加批条款比财产规则仅对监狱长命令写明的范围更宽 | 比较局长额外授权字面门槛，不免其他要求，两种规则共同有紧急事由
theorem suspensionContrast (hours : Nat) (superintendent authorized : Bool) :
    let compute := hours≤48 ∨ authorized = true
    let property := superintendent = false ∨ compute
    property ∧ ¬compute ↔ superintendent = false ∧ authorized = false ∧ hours>48 := by
  dsimp only
  grind

--@ 957 958 964 | 有实体转移事由与州内转移审批分开；实际转移后收容院规则适用，治疗中心专规仅按460保留 | 仅安全危险或过去六月临床失败事由，排自愿，其余手续及实际转入给定
theorem transferStatus (clinical danger approved inState retained : Bool) :
    let transferred := (clinical = true ∨ danger = true) ∧ approved = true ∧ inState = true
    transferred ∧ retained = false ∧ clinical = false ↔ danger = true ∧ approved = true ∧ inState = true ∧ retained = false ∧ clinical = false := by
  dsimp only
  grind

--@ 960 961 963 | 居民每半年可书面请求与临床主任年审可同时存在，年审不补提前再请求的时间门槛 | 按距前次整月，未豁免或已豁免两路，仅问时间，排除职权转介
theorem reviewAccess (months annual : Nat) (waived : Bool) :
    let request := months≥6 ∨ waived = true
    annual≥1 ∧ ¬request ↔ annual>0 ∧ months≤5 ∧ waived = false := by
  dsimp only
  grind

--@ 960 962 | 转回须经后续程序获批或刑期届满且民事收容未解除，居民提交负担未达不排后一路 | 无其他转介，未达时不进入居民请求的批准路径，仅必要门槛
theorem returnAlternative (burden approval expired discharged : Bool) :
    let gate := (burden = true ∧ approval = true) ∨ (expired = true ∧ discharged = false)
    burden = false → (gate ↔ expired = true ∧ discharged = false) := by
  dsimp only
  grind

--@ 1016 1017 1019 | 获批志愿活动也在工作外出范围，三人分类小组和转预释放后14日建议另核 | 仅此活动，法定资格已满足，建议非最终许可
theorem volunteerRoute (members days : Nat) (approved paid : Bool) :
    let included := paid = true ∨ approved = true
    paid = false → (included ∧ members=3 ∧ days≤14 ↔ approved = true ∧ members=3 ∧ days<15) := by
  dsimp only
  grind

--@ 1020 1021 1022 | 非旧参加雇主仅电话访谈不足，即使已核地点工时和联系人也不能绕过罢工地点禁令 | 聘用前已告知、真实岗位、雇主正当，访谈方式仅现场或电话
theorem employerCheck (past phone strike verified : Bool) :
    let screen := (phone = false ∨ past = true) ∧ strike = false ∧ verified = true
    phone = true → verified = true → (¬screen ↔ past = false ∨ strike = true) := by
  dsimp only
  grind

--@ 1025 1026 | 辞职已先讨论并提前两周通知仍不替代到期前因病停工的出发前通知 | 雇主要求两周且已照病假程序另告雇主
theorem absenceResignation (weeks notice departure : Nat) (discussed : Bool) :
    let resign := discussed = true ∧ weeks≥2
    resign ∧ ¬notice<departure ↔ discussed = true ∧ weeks≥2 ∧ departure≤notice := by
  dsimp only
  grind

--@ 1028 1046 1048 | 工作项目按月至少一次实地核查，教育IMS站可免交名册仍须登记实地及电话核查 | 同机构两个项目，限核查记录及名册，记录数按全部不同事件计
theorem rosterDifference (work calls visits logged : Nat) (ims submitted : Bool) :
    let joint := work≥1 ∧ calls+visits=logged ∧ (ims = true ∨ submitted = true)
    submitted = false → (joint ↔ ims = true ∧ work>0 ∧ logged=calls+visits) := by
  dsimp only
  grind

--@ 1040 1042 | 教育组三人至少一人负主要安保；口头通知起五工作日内申诉，受理后十工作日回覆，合计十五不足替代两段 | 同日收到，工作日差，假设答复起点为收申诉
theorem securityAppeal (members security filing reply : Nat) :
    members=3 → security≥1 → filing+reply=15 → ((members=3 ∧ security>0 ∧ filing≤5 ∧ reply≤10) ↔ filing=5 ∧ reply=10) := by
  grind

--@ 1049 | 年内用过的项目另有管理综审，一次内部年评不能抵充两项 | 只计两种独立评价，持续性评价另核
theorem annualProgram (internal external : Nat) (used : Bool) :
    let needed := internal≥1 ∧ (used = true → external≥1)
    internal+external=1 → (needed ↔ internal=1 ∧ used = false) := by
  dsimp only
  grind

--@ 748 | 并行刑外州先届满时转引连续刑，距外州释放一年内至少按季取数 | 限连续刑或并行转引，整月且已到完整季，无其他转引；比较季度取数与全年仅一次
theorem jurisdictionClock (other state untilEnd currentQuarter year : Nat) (consecutive : Bool) :
    let needs := (consecutive = true ∨ other<state) ∧ untilEnd≤12
    consecutive = false → (needs ∧ currentQuarter=0 ∧ year≥1 ↔ other<state ∧ untilEnd≤12 ∧ currentQuarter<1 ∧ year>0) := by
  dsimp only
  grind

--@ 1023 1024 | 加班延长须先核后准，工资扣款变动即报，制服费须另有院长预批 | 仅自愿工作扣款，排税款及法院扣押；批准分别计
theorem wageChanges (checked approval work payApproval deduction : Nat) (reported : Bool) :
    let overtime := checked<approval ∧ approval<work
    let payroll := reported = true ∧ payApproval<deduction
    checked<approval → (overtime ∧ ¬payroll ↔ approval<work ∧ (reported = false ∨ deduction≤payApproval)) := by
  dsimp only
  grind

--@ 1043 1044 1045 | 成人基础或英语课程也需已准个别计划，借款双批与当日既准活动仅改时例外分开 | 列举课程，已告知出借人，IMS活动获批，仅改时
theorem academicLoan (plan warden deputy today adult english : Bool) :
    let course := adult = true ∨ english = true
    let financed := course ∧ plan = true ∧ warden = true ∧ deputy = true
    let shortcut := course ∧ plan = true ∧ today = true
    english = false → (shortcut ∧ ¬financed ↔ adult = true ∧ plan = true ∧ today = true ∧ (warden = false ∨ deputy = false)) := by
  dsimp only
  grind

--@ 1060 1061 1063 1171 | 纯礼拜免院牧的活动申请项，另设志愿项目仍须项目主任授权，宗教志愿者仍转介审查 | 礼拜或宗教教学，有社区志愿者，分别核院牧职责与项目实施
theorem worshipScope (pure newProgram chaplainForm director screened : Bool) :
    let ordinary := (pure = true ∨ chaplainForm = true) ∧ screened = true
    let gate := ordinary ∧ (newProgram = true → director = true)
    pure = true → (ordinary ∧ ¬gate ↔ screened = true ∧ newProgram = true ∧ director = false) := by
  dsimp only
  grind

--@ 1062 1064 | 外访教士集体会见经院牧核实与院长批准，志愿院牧仍限宗教项目需要 | 同时具备两身份，正常访问时间，核实良好及通知合并
theorem groupVisit (attendees : Nat) (verified approved needed : Bool) :
    let groupGate := attendees≤1 ∨ (verified = true ∧ approved = true)
    groupGate ∧ ¬(groupGate ∧ needed = true) ∧ attendees>1 ↔ attendees≥2 ∧ verified = true ∧ approved = true ∧ needed = false := by
  dsimp only
  grind

--@ 1065 1066 923 | 预释放中心设全时干部岗另须特别安排，季报和年报均纳入监测仍不能替代 | 一处中心，干部岗按453.06；不把社区时间建议升级为强制
theorem cadreWorship (positions quarters : Nat) (annual special : Bool) :
    let reports := quarters=4 ∧ annual = true
    reports ∧ ¬(positions>0 → special = true) ↔ quarters=4 ∧ annual = true ∧ positions≥1 ∧ special = false := by
  dsimp only
  grind

--@ 1069 897 | 超48小时宗教暂停须局长批准，纪律暂停另明列正当理由 | 限双方已有紧急判断，比较明文要求，不推实体授权
theorem emergencyReasons (hours : Nat) (commissioner cause : Bool) :
    let religious := hours≤48 ∨ commissioner = true
    let discipline := hours≤48 ∨ (commissioner = true ∧ cause = true)
    religious ∧ ¬discipline ↔ hours>48 ∧ commissioner = true ∧ cause = false := by
  dsimp only
  grind

--@ 1075 1077 1078 | 已批活动和场地及个人经营许可、产品销售授权不能放行在押人之间转让经营项目 | 只看经营主体和产品两条禁限，材料处置另核
theorem avocationSale (authorized premises request sale transfer : Bool) :
    let eligible := authorized = true ∧ premises = true ∧ request = true
    eligible ∧ sale = true ∧ ¬(eligible ∧ transfer = false) ↔ authorized = true ∧ premises = true ∧ request = true ∧ sale = true ∧ transfer = true := by
  dsimp only
  grind

--@ 1089 1093 | 基础读写、事先培训与考试均过仍不能由馆员提供法律意见；复印须表附原件且获批合理量免费 | 比较任用资格与馆员服务边界，非诉讼结论
theorem legalClerk (fee : Nat) (literate trained passed attached advice : Bool) :
    let clerk := literate = true ∧ trained = true ∧ passed = true
    let service := attached = true ∧ advice = false ∧ fee=0
    clerk → attached = true → (¬service ↔ advice = true ∨ fee>0) := by
  dsimp only
  grind

--@ 1167 1168 | 有前科专业志愿人出院满六月仍需离访客卡满年，无新定罪并在监管时另有支持信 | 仅考虑资格、资格证照任选已满足；犯罪记录查验另检
theorem volunteerHistory (releaseMonths cardMonths : Nat) (conviction supervised letter checked : Bool) :
    let gate := releaseMonths≥6 ∧ cardMonths≥12 ∧ conviction = false ∧ (supervised = true → letter = true) ∧ checked = true
    releaseMonths≥6 → conviction = false → checked = true → (¬gate ↔ cardMonths<12 ∨ supervised = true ∧ letter = false) := by
  dsimp only
  grind

--@ 1172 1165 1176 | 常任年度再认证的问卷与部门汇成单一报告和逐项目年评有不同计量单位 | 各项按已交人员、已评项目分别不重复计；问卷不推同一份
theorem surveySeparation (persons returned programs evaluated reports : Nat) :
    returned≤persons → evaluated≤programs → ((reports=1 ∧ returned+evaluated=persons+programs) ↔ reports=1 ∧ returned=persons ∧ evaluated=programs) := by
  grind

--@ 1167 1174 1175 | 若全量引入申请复议，院长亲自撤销时院长收件路径相对专条新增，受托人撤销时两者相同 | 个人志愿者，经安全建议审后撤销，比较单次书面请求首收件人集合，不假定独占
theorem routedReview (warden recommendation addressedToWarden : Bool) :
    let direct := (warden = true ∧ addressedToWarden = false) ∨ (warden = false ∧ addressedToWarden = true)
    let extra := recommendation = true ∧ addressedToWarden = true
    ((direct ∨ extra) ∧ ¬direct) ↔ recommendation = true ∧ warden = true ∧ addressedToWarden = true := by
  dsimp only
  grind

--@ 1167 1171 1175 | 普通个人拒绝后复议与项目拒绝后复议可同交院长，后者转主任终决，院长撤销后专条直接向主任请求 | 仅比较正式书面路径，固定无追加撤销，首收人与规则所列复议机关配对
theorem determinationRoles (directorInbox directorReview : Bool) :
    let individual := directorInbox = false ∧ directorReview = false
    let project := directorInbox = false ∧ directorReview = true
    let revoked := directorInbox = true ∧ directorReview = true
    (individual ∨ project ∨ revoked) ↔ (directorInbox = true → directorReview = true) := by
  dsimp only
  grind

--@ 1247 1248 689 | Bridgewater民事收容患者计入治疗膳食规章可及范围，财物规章排除 | 仅两规适用对象，其他州设施为普通在押者
theorem bridgewaterRights (hospital ordinary : Nat) :
    let dietary := hospital+ordinary
    let property := ordinary
    (dietary>property ↔ hospital>0) ∧ dietary-property=hospital := by
  dsimp only
  grind

--@ 1250 1251 | 治疗膳食菜单至少半年检查且重大变更另触发，个人处方最长120日复核，两时点不能互代 | 检查到期提示，重大变更当时检查，月和天分别计
theorem menuAndOrder (months days : Nat) (majorChange : Bool) :
    let menu := months≥6 ∨ majorChange = true
    let individual := days≥120
    (menu ∧ ¬individual) ↔ days≤119 ∧ (months<6 → majorChange = true) := by
  dsimp only
  grind

--@ 1252 | 转所默认续餐与封闭期间紧急无法接触例外相叠，宣告紧急本身不够 | 接收所医生未另定，尽力满足关键需求另在
theorem relocationDiet (different emergency inaccessible : Bool) :
    let transfer := different = false
    let during := transfer ∧ ¬(emergency = true ∧ inaccessible = true)
    transfer ∧ emergency = true → (¬during ↔ inaccessible = true) := by
  dsimp only
  grind

--@ 1249 1253 | 膳食书诉回复五工作日，收到后上诉十日，混用两种日历会误判 | 扣双休和州或联邦假日，上诉按自然日；限不满意且收到决定
theorem mealAppeal (reply excluded appeal : Nat) :
    excluded≤reply → ((reply-excluded≤5 ∧ appeal≤10) ∧ ¬(reply≤5 ∧ appeal≤10) ↔ 5<reply ∧ reply≤5+excluded ∧ appeal≤10) := by
  grind

--@ 1254 | 拒签拒疗表两见证至少一名医务专业人员，恰两名非医务不能满足 | 持续拒食，规定处置已做或尝试，仅计部门及承包方合格人员
theorem witnessesMedical (medical other : Nat) :
    medical+other=2 → (medical≥1 ↔ other≤1) ∧ (medical=0 ↔ other=2) := by
  grind

--@ 1090 1095 | 年度预算双报与赠品及采购书共同选材政策分别核，后者属建议 | 仅预算送达次数，建议对赠与和购买同口径适用，不推必须接受
theorem selectionPolicy (warden director : Nat) (gifts bought : Bool) :
    let required := warden≥1 ∧ director≥1
    let recommended := gifts = true ∧ bought = true
    warden+director=2 → (required ∧ ¬recommended ↔ warden=1 ∧ (gifts = false ∨ bought = false)) := by
  dsimp only
  grind

--@ 1079 1077 1078 | 自备工具材料，采购须支票且两处留档，各类不超总笔数时合计足额即各自齐备 | 分别按已留档的不同自购材料计数，排重复
theorem materialPurchases (total checks site central : Nat) (ownTools : Bool) :
    checks≤total → site≤total → central≤total → (ownTools = true ∧ checks+site+central=3*total ↔ ownTools = true ∧ checks=total ∧ site=total ∧ central=total) := by
  grind

--@ 1088 1089 1092 1094 | 全职馆员须硕士及专业认证，无合格全职者转治疗主任与指定员工，排期与张贴另核 | 仅一全职候选人，不排其他法定安排，已批准排期
theorem librarian (masters certified both posted scheduled : Bool) :
    let staffed := masters = true ∧ certified = true
    let duties := (staffed ∨ both = true) ∧ posted = true ∧ scheduled = true
    both = false → (¬duties ↔ masters = false ∨ certified = false ∨ posted = false ∨ scheduled = false) := by
  dsimp only
  grind

--@ 1169 1173 | 临时讲者每机构每历年最多两次，合计三次仍可满足数额，登记须先于出示证件 | 恰两院同年，已预查及全程陪同
theorem temporaryVisitors (first second register photo : Nat) :
    first+second=3 → (first≤2 ∧ second≤2 ∧ register<photo ↔ 1≤first ∧ first≤2 ∧ photo≥register+1) := by
  grind

--@ 1253 1254 | 善意投诉与仅不遵膳食均不独立触发处分，另有转赠饭菜的程序不同，七餐咨询非处罚线 | 21餐完整，七餐按达到门槛；其他独立事由仅转赠，虚假指明知，不推有责
theorem independentAct (missed : Nat) (gave falseClaim : Bool) :
    let consult := missed≥7
    let protectedCase := gave = false ∧ falseClaim = false
    missed≤21 → (consult ∧ ¬protectedCase ∧ falseClaim = false ↔ 7≤missed ∧ gave = true ∧ falseClaim = false) := by
  dsimp only
  grind

--@ 1255 1256 | 食品与医疗实施职责分路，餐饮专项在职培训不能只以全员基础培训代替 | 只检食品、医疗实施与专项在职课，有权代理等同
theorem specializedTraining (food clinical basic special : Bool) :
    let staffed := food = true ∧ clinical = true
    let training := basic = true ∧ special = true
    staffed ∧ basic = true ∧ ¬training ↔ food = true ∧ clinical = true ∧ basic = true ∧ special = false := by
  dsimp only
  grind

--@ 1266 1267 1270 | 县警长控制且非短暂到庭前拘留场所内员工均可查，囚犯须适当且适用 | 只看900至979规章可得性，不用州监替代
theorem countyScope (sheriff lockup proper applicable : Bool) :
    let staff := sheriff = true ∧ lockup = false
    let inmates := staff ∧ proper = true ∧ applicable = true
    staff ∧ ¬inmates ↔ sheriff = true ∧ lockup = false ∧ (proper = false ∨ applicable = false) := by
  dsimp only
  grind

--@ 1264 1265 1413 | 县自定岗位标准不得与平等条款冲突，按宗教或残障差别待遇即使不报复申救也不过关 | 已认定按该身份歧视的指派，其他适用法均合，独立禁止报复
theorem equalityLimit (religion disability reprisal : Bool) :
    let localOk := ¬(religion = true ∨ disability = true ∨ reprisal = true)
    reprisal = false → (¬localOk ↔ religion = true ∨ disability = true) := by
  dsimp only
  grind

--@ 1268 1269 1271 | 县级日常监督不抵局长半年巡视，年度审查时协会请求须附立场书 | 固定有效期回顾，适当委任，巡视到期按月差
theorem inspectionReview (gap annual : Nat) (system facility request included : Bool) :
    let ordinary := system = true ∧ facility = true ∧ annual≥1
    let stateCheck := gap≤6 ∧ (request = true → included = true)
    ordinary ∧ ¬stateCheck ↔ ordinary ∧ (gap≥7 ∨ (request = true ∧ included = false)) := by
  dsimp only
  grind

--@ 1272 1281 | 34个必需标准分三类，不能把有效豁免误记直接符合或不符合 | 固定每项恰一类，假设有有效豁免；不判何种标准可获豁免
theorem auditTriad (pass fail waived : Nat) :
    pass+fail+waived=34 → (pass+fail<34 ↔ waived>0) ∧ (pass+waived=34 ↔ fail=0) := by
  grind

--@ 1273 1274 | 拟建机构不能用既有设施一般豁免申请，却可走人口增加路径，仍须说明变通方案 | 申请人为县警长，列标准与理由已备；人数增加可能妨碍合规，批准另判
theorem waiverContrast (existing growth alternative harm compensate : Bool) :
    let general := existing = true ∧ alternative = true ∧ harm = false ∧ compensate = true
    let population := growth = true ∧ alternative = true
    existing = false → (population ∧ ¬general ↔ growth = true ∧ alternative = true) := by
  dsimp only
  grind

--@ 1279 1280 | 县警长办公室雇员经局长批准可任审计员，若非部门人员不入标准管理员来源 | 只核两类人选池，非当然任命
theorem auditorRoles (department county consent : Bool) :
    let audit := department = true ∨ (county = true ∧ consent = true)
    audit ∧ department = false ↔ county = true ∧ consent = true ∧ department = false := by
  dsimp only
  grind

--@ 1282 1285 1288 | 预付邮资送列条通知，县方先逐项陈述且通知留卷，证言录音或速记择一 | 有证言，陈述数为覆盖通知内不同事项，其他材料齐
theorem hearingRecord (items presented : Nat) (mailed filed tape steno : Bool) :
    let record := mailed = true ∧ filed = true ∧ (tape = true ∨ steno = true)
    presented≤items → (record ∧ presented=items ∧ tape = false ↔ mailed = true ∧ filed = true ∧ steno = true ∧ tape = false ∧ presented≥items) := by
  dsimp only
  grind

--@ 1286 1287 1288 | 部门专门技术事实即使非司法认知对象也可走行政认知，法庭礼仪仍适用，证言记录不停 | 限有证言且礼仪遵守，记录方式二选一
theorem noticeMatters (judicial technical decorum tape steno : Bool) :
    let checks := (judicial = true ∨ technical = true) ∧ decorum = true ∧ (tape = true ∨ steno = true)
    judicial = false → tape = false → (checks ↔ technical = true ∧ decorum = true ∧ steno = true) := by
  dsimp only
  grind

--@ 1290 1291 | 听证后30天书面认定报告与局长应发书面命令各自必要，无听证发令仅裁量 | 材料已审，计明示义务，迟交不判当然失效
theorem finalAuthority (days : Nat) (hearing report order : Bool) :
    let mandatory := hearing = true → (report = true ∧ days≤30 ∧ order = true)
    ¬mandatory ↔ hearing = true ∧ (days>30 ∨ report = false ∨ order = false) := by
  dsimp only
  grind

--@ 1292 1293 | 及时书面申请后获准延长，届满判断推迟，起诉另需总检察长许可和提前五天通知 | 有正当理由且已获延长，持续不合规；日期按期末后比较，不推起诉义务
theorem petitionClock (filed oldEnd newEnd petition notice : Nat) (ag : Bool) :
    filed<oldEnd → oldEnd<newEnd → notice+5=petition → ag = true → ((oldEnd<petition ∧ ag = true ∧ ¬newEnd<petition) ↔ oldEnd<notice+5 ∧ notice+5≤newEnd) := by
  grind

--@ 1297 1298 1299 | 小额翻修不触及20万元审批门槛仍在技术协助范围，补助计划以可行为门槛 | 既有机构翻修，不推具体补助获奖
theorem technicalSupport (cost : Nat) (renovation feasible : Bool) :
    let review := renovation = true ∧ cost≥200000
    let help := renovation = true
    let plan := renovation = true ∧ feasible = true
    help ∧ ¬review ∧ ¬plan ↔ renovation = true ∧ cost<200000 ∧ feasible = false := by
  dsimp only
  grind

--@ 1305 1339 | 公开放映可识别影像无隐私签署应删，普通信息另看法定授权或书面同意，二者不可混同 | 同一人，两份独立文件；不推仅有授权即可公开
theorem mediaPrivacy (identified waiver law consent : Bool) :
    let publicFilm := identified = false ∨ waiver = true
    let ordinary := law = true ∨ consent = true
    ordinary ∧ ¬publicFilm ↔ identified = true ∧ waiver = false ∧ (law = true ∨ consent = true) := by
  dsimp only
  grind

--@ 1307 1316 1319 | 人事册含利益冲突与薪酬分类且新员工获解释，不替代政策册两类赠礼条款 | 只检清单，两册可为同一文本
theorem orientation (conflict pay informed inmateGifts vendorGifts : Bool) :
    let personnel := conflict = true ∧ pay = true ∧ informed = true
    let policy := conflict = true ∧ inmateGifts = true ∧ vendorGifts = true
    personnel ∧ ¬policy ↔ personnel ∧ (inmateGifts = false ∨ vendorGifts = false) := by
  dsimp only
  grind

--@ 1308 1309 1310 1313 | 预算参与与拨支记录、款项管控皆合格时，小卖部另缺独立审计仅在设部时形成缺项 | 内部会计与独立审计分开，其他控制满足
theorem canteenAccounting (participation ledger control canteen independent : Bool) :
    let common := participation = true ∧ ledger = true ∧ control = true
    let complete := common ∧ (canteen = true → independent = true)
    common ∧ ¬complete ↔ common ∧ canteen = true ∧ independent = false := by
  dsimp only
  grind

--@ 1318 1321 | 六至十二月试用期终书评有异议可书面附档，人事档另须纠错渠道 | 已提交异议，程序另核，无报复
theorem evaluationResponse (months : Nat) (attached challenge : Bool) :
    let valid := 6≤months ∧ months≤12
    valid ∧ attached = true ∧ ¬challenge = true ↔ 5<months ∧ months<13 ∧ attached = true ∧ challenge = false := by
  dsimp only
  grind

--@ 1320 | 混合收押时两性员工须同时在岗，两班各两人同一性别轮流值班虽总数均衡仍不足 | 仅按文本两类、两班等长且不交叠，班内满员
theorem twoShifts (firstMale secondMale : Nat) :
    firstMale≤2 → secondMale≤2 → firstMale+secondMale=2 → ((firstMale≥1 ∧ 2-firstMale≥1 ∧ secondMale≥1 ∧ 2-secondMale≥1) ↔ firstMale=1) ∧ (firstMale=2 → secondMale=0) := by
  grind

--@ 1322 1323 1325 | 培训委员会季会和书面活动季报均完成仍须核新员工正式上岗前熟悉紧急计划 | 四季按不同季度计数，限有权限知悉的计划
theorem quarterTraining (meetings reports familiar assigned : Nat) :
    meetings≤4 → reports≤4 → ((meetings+reports=8 ∧ familiar<assigned) ↔ meetings=4 ∧ reports=4 ∧ familiar<assigned) := by
  grind

--@ 1331 1333 1334 1335 | 案卷研究识别权与公布不同，经授权可接触不许可发布可识别姓名或线索 | 无害自愿且已解释，特权隐私保护到位，其他研究审查另计
theorem researchPrivacy (authorized privacy name clue : Bool) :
    let consult := authorized = true ∧ privacy = true
    let publish := consult ∧ name = false ∧ clue = false
    consult ∧ ¬publish ↔ authorized = true ∧ privacy = true ∧ (name = true ∨ clue = true) := by
  dsimp only
  grind

--@ 1295 1296 1297 | 翻修列十一项中可省未受影响项，达20万元仍须审查，初步阶段之后每套交两份 | 既有改建，已核明受影响项均列，美元，副本总数按各套齐交
theorem renovation (dollars affected included sets copies : Nat) :
    let description := affected≤included
    copies=2*sets → (description ∧ included<11 ∧ dollars≥200000 ∧ copies≥4 ↔ affected≤included ∧ included≤10 ∧ dollars≥200000 ∧ sets≥2) := by
  dsimp only
  grind

--@ 1326 1327 | 监管人员岗前40小时首年120两栏即使均满足，进修资助仍须预算与劳约条件 | 只查表列两栏，不合计小时；专业会议获批，资助并非必给
theorem leaveTraining (before first : Nat) (budget agreement : Bool) :
    let trained := before≥40 ∧ first≥120
    let funding := budget = true ∧ agreement = true
    trained ∧ ¬funding ↔ min (3*before) first≥120 ∧ (budget = false ∨ agreement = false) := by
  dsimp only
  grind

--@ 1328 1330 1336 1338 | 接收入册、个案卷与出入令认证副本分别覆盖，内部移动入统计不产生第二个新犯 | 日历与人头一一，同批每人一次收押一次释放各一令，无外部移入；计不同记录
theorem countAndFiles (calendar internal events files orders : Nat) :
    events=2*calendar+internal → files=calendar → orders=2*calendar → (events>orders ↔ internal>0) ∧ (orders=2*files) := by
  grind

--@ 1300 1302 1304 1306 | 物理分离设施季报与使命和组织图年审并存，行政首长月会两种对象任选而不能双缺 | 核单月与年度的不同义务，主管另开下属会议和双向沟通已满足
theorem reportingLayers (mission chart quarters : Nat) (separate heads allStaff : Bool) :
    let annual := mission≥1 ∧ chart≥1
    let meetings := heads = true ∨ allStaff = true
    let controls := annual ∧ (separate = true → quarters=4) ∧ meetings
    separate = true → heads = false → (controls ↔ min mission chart≥1 ∧ quarters=4 ∧ allStaff = true) := by
  dsimp only
  grind

--@ 1285 1286 1289 | 书面意见在另准补交期尚可，不能代替第三人证据的及时介入及理性依赖要求 | 介入以听证当场或此前为准，按日比较且末日为听证日；排行政认知，听取仍裁量
theorem intervention (filing hearing extensionEnd : Nat) (reliable : Bool) :
    let brief := filing≤extensionEnd
    let evidence := filing≤hearing ∧ reliable = true
    extensionEnd≥hearing → (brief ∧ ¬evidence ↔ (hearing<filing ∧ filing≤extensionEnd) ∨ (filing≤hearing ∧ reliable = false)) := by
  dsimp only
  grind

--@ 1402 | 将恰200人补到低档或高档，两种假想规则的周次数筛查仅在恰200人且三或四日不同 | 周内固定人口，安排在拘留地点的替代服务另保留；不推真实补法
theorem lowerOrUpper (population days : Nat) :
    let low := (population≤200 → days≥3) ∧ (population>200 → days≥5)
    let high := (population<200 → days≥3) ∧ (population≥200 → days≥5)
    (low ∧ ¬high ↔ population=200 ∧ (days=3 ∨ days=4)) ∧ (high → low) := by
  dsimp only
  grind

--@ 1263 1340 1341 1342 | 县物理设施标准中建筑与消防属两项明确必需，礼堂达50人双出口，建筑符合文件独立 | 新建非社区释放，均受法定规则且无安全冲突，固定一处非住房集会所；仅核文件与数量
theorem buildingCodes (capacity exits : Nat) (conflict documented : Bool) :
    let building := conflict = true ∨ documented = true
    let fire := capacity<50 ∨ exits≥2
    conflict = false → (building ∧ ¬fire ↔ documented = true ∧ capacity≥50 ∧ exits<2) := by
  dsimp only
  grind

--@ 1344 1354 | 社区释放点免列举收押区分项，不消除一般个人财物安全存放标准 | 按推荐设施条文分看，管理区域安全另核
theorem bookingProperty (community intake generalStore : Bool) :
    let standard := (community = true ∨ intake = true) ∧ generalStore = true
    intake = false → (standard ↔ community = true ∧ generalStore = true) := by
  dsimp only
  grind

--@ 1347 | 最低或中等多人居室扣正常睡眠后超过十小时才叠加每人35总面积线，25净面积不够推出前者 | 净面积按至少计算，2至64人，其他设施、安全分级、筛查另足
theorem areaSwitch (n hours free total : Nat) :
    2≤n → n≤64 → 25*n≤free → free≤total → (¬(hours>10 → total≥35*n) ↔ hours≥11 ∧ 25*n≤total ∧ total<35*n) := by
  grind

--@ 1349 | 独立合格文件三年、桌照20、昼噪70夜噪45，同样声级若两时段一致由夜线控制 | 勒克斯未换算，照明用英尺烛光，其他环境要素达标
theorem environmentWindow (months desk noise : Nat) :
    let allTests := months≤36 ∧ desk≥20 ∧ noise≤70 ∧ noise≤45
    allTests ↔ months≤36 ∧ desk≥20 ∧ noise≤45 := by
  dsimp only
  grind

--@ 1351 1413 1419 | 一般图书空间和服务仍需，律师援助可满足法律项目替代路径但不能替代普通馆 | 适用其他法的最低标准给定，协调人合格，法律藏书与供给合并
theorem generalAndLegal (space services lawyer collection : Bool) :
    let general := space = true ∧ services = true
    let legal := lawyer = true ∨ collection = true
    collection = false → (legal ∧ ¬general ↔ lawyer = true ∧ (space = false ∨ services = false)) := by
  dsimp only
  grind

--@ 1352 1356 1415 | 重大安全风险影响非正式会见区标准，但不抹去特殊便利申请程序及公众区域无障碍标准 | 新建有公众区域，按文字并行，仅检程序而非批准特定调整
theorem accessibleVisits (risk informal accessible requests : Bool) :
    let gate := (risk = true ∨ informal = true) ∧ accessible = true ∧ requests = true
    informal = false → (gate ↔ risk = true ∧ accessible = true ∧ requests = true) := by
  dsimp only
  grind

--@ 1357 1359 | 专门机械设备空间限扩建新建，洗衣场地随是否委外分流 | 限两类推荐空间，未外包要求设备足
theorem facilityAdditions (added fresh outsourced utility laundry : Bool) :
    let plant := (added = true ∨ fresh = true) → utility = true
    let clean := outsourced = true ∨ laundry = true
    utility = false → laundry = false → (plant ∧ clean ↔ added = false ∧ fresh = false ∧ outsourced = true) := by
  dsimp only
  grind

--@ 1358 1313 | 流动福利社可替代场地要求，实际设店仍须独立审计 | 食品卫生合规另计，限定店由设施经营；不推外部服务商免审
theorem mobileService (space mobile established audit : Bool) :
    let premises := space = true ∨ mobile = true
    let accounts := established = true → audit = true
    space = false → (premises ∧ ¬accounts ↔ mobile = true ∧ established = true ∧ audit = false) := by
  dsimp only
  grind

--@ 1385 1386 1387 1388 | 年度膳食核审与提前一周备查并行，宗教预批和医牙处方分别核，同一菜单兼具两种性质须各核 | 特定信仰要求，医牙处方已另有审改制度，按推荐标准逐项
theorem specialMenus (reviews lead : Nat) (clergy prescription : Bool) :
    let common := reviews≥1 ∧ lead≥7
    let religion := common ∧ clergy = true
    let medical := common ∧ prescription = true
    religion ∧ ¬medical ↔ reviews≥1 ∧ lead≥7 ∧ clergy = true ∧ prescription = false := by
  dsimp only
  grind

--@ 1394 1396 | 非医生主管时终局医疗判断留本州执照医生，且无全职合格人员时协调者须双重监督 | 仅查主管与监督结构，协调者已受医疗培训
theorem nonPhysician (doctor fullTime finalDoctor health sheriff : Bool) :
    let control := (doctor = true ∨ finalDoctor = true) ∧ (fullTime = true ∨ (health = true ∧ sheriff = true))
    doctor = false → fullTime = false → (control ↔ finalDoctor = true ∧ health = true ∧ sheriff = true) := by
  dsimp only
  grind

--@ 1395 1399 1411 | 到达筛查不以满48小时为前提，分档明确超过48小时单独病历且须配安全空间 | 按持续拘留小时，独立病历另法可能更早，不把未超者视作免筛
theorem intakeRecords (hours : Nat) (screen record space : Bool) :
    let steps := screen = true ∧ space = true ∧ (hours>48 → record = true)
    record = false → (steps ↔ screen = true ∧ space = true ∧ hours≤48) := by
  dsimp only
  grind

--@ 1397 1398 | 实习补充人力直接督导与负责监护者防自杀培训按角色分别触发 | 同批不同岗位，防治方案已由合格人员认可
theorem staffProtection (interns supervised custodial trained : Nat) :
    supervised≤interns → trained≤custodial → (interns-supervised+custodial-trained=0 ↔ interns=supervised ∧ custodial=trained) := by
  grind

--@ 1403 1404 | 医院协议覆盖急症或获推荐入院，书面急救计划另需24小时能力，非邻近时备值班医牙服务 | 仅核急症能力时长和条款，入院实况另计
theorem emergencyReferral (hours : Nat) (urgent referral near onCall : Bool) :
    let planned := hours≥24 ∧ (near = true ∨ onCall = true)
    let route := urgent = true ∨ referral = true
    near = false → (route ∧ ¬planned ↔ (urgent = true ∨ referral = true) ∧ (hours<24 ∨ onCall = false)) := by
  dsimp only
  grind

--@ 1405 1411 | 满30天牙科保障的人群已过单独病历48小时线，反向不成立 | 整日按24小时，限持续拘留和触发，不断言每人治疗
theorem dentalTiming (days : Nat) :
    ((days*24>48 ∧ ¬days≥30) ↔ days≥3 ∧ days≤29) ∧ (days≥30 → days*24>48) := by
  grind

--@ 1406 1407 1411 | 已诊断精神疾病转所前需会商及评估人或记录，未尽病历转后72小时补件不可替代事前项 | 常规转所，转时病历未能合理完成部分，其他随送要求已足
theorem transferCare (consult evaluate move delay : Nat) (person records : Bool) :
    let before := consult<move ∧ evaluate<move ∧ (person = true ∨ records = true)
    let complete := before ∧ delay≤72
    delay≤72 → person = false → (¬complete ↔ max consult evaluate≥move ∨ records = false) := by
  dsimp only
  grind

--@ 1408 1409 | 续方前重新评估，发药人需受训及医生督导并留核准记录 | 只核职责与时间，依法处方及调剂另核
theorem distributionRoles (review renewed : Nat) (trained supervised record : Bool) :
    let checks := review<renewed ∧ trained = true ∧ supervised = true ∧ record = true
    trained = true → (¬checks ↔ review≥renewed ∨ supervised = false ∨ record = false) := by
  dsimp only
  grind

--@ 1410 | 重伤通知预先许可按可行性，死亡后另需近亲和认证人通知两项 | 仅两份程序的必要内容，不等同死亡通知须预许可
theorem noticeDeath (possible permission kin certified : Bool) :
    let injury := possible = true → permission = true
    let death := kin = true ∧ certified = true
    permission = false → (injury ∧ ¬death ↔ possible = false ∧ (kin = false ∨ certified = false)) := by
  dsimp only
  grind

--@ 1353 1383 1384 | 餐饮委外或社区释放可免指定管理人项，备餐团餐区域和工人两次体检条件不由此消去 | 实际食品服务人员且重病后复岗，核初次上岗与复工前检查，备餐用餐两区合并
theorem foodStaff (excepted manager preparation dining firstExam returnExam : Bool) :
    let needed := (excepted = true ∨ manager = true) ∧ preparation = true ∧ dining = true ∧ firstExam = true ∧ returnExam = true
    excepted = true → manager = false → firstExam = true → (¬needed ↔ preparation = false ∨ dining = false ∨ returnExam = false) := by
  dsimp only
  grind

--@ 1389 1392 1393 | 小园与大规模生产的检验核准主体分流，每日厨余处置和储藏检查分别核 | 限选取一来源，七天逐日，频次足够另计
theorem produceHandling (removed inspected : Nat) (small qualified government : Bool) :
    let valid := (small = true ∧ qualified = true) ∨ (small = false ∧ government = true)
    removed≤7 → inspected≤7 → government = false → (valid ∧ removed+inspected=14 ↔ small = true ∧ qualified = true ∧ min removed inspected=7) := by
  dsimp only
  grind

--@ 1391 1393 | 货架45至80与冷藏最高45的文字数值仅交于45，日检记录不足不能以周均替代 | 仅比较七日连续相同读数，按华氏整数，不作现实储存指导
theorem storageThreshold (temp inspections : Nat) :
    inspections≤7 → (45≤temp ∧ temp≤80 ∧ temp≤45 ∧ inspections≥7 ↔ temp=45 ∧ inspections=7) := by
  grind

--@ 1401 1402 1272 | 推荐门诊频次数量分档恰在200人未命中，强制每日处理、持续响应与受限者原地服务分别检 | 固定同周人数，932.09非Required；标志只决定审计分栏，其他医疗规定另核
theorem sickCallGap (population sessions : Nat) (daily continuous blocked onSite : Bool) :
    let short := population<200 ∧ sessions<3
    let large := population>200 ∧ sessions<5
    let required := daily = true
    let recommended := continuous = true ∧ (blocked = true → onSite = true) ∧ ¬(short ∨ large)
    sessions<3 → blocked = true → (required ∧ recommended ↔ daily = true ∧ continuous = true ∧ onSite = true ∧ population=200) := by
  dsimp only
  grind

--@ 1347 1348 1350 | 超过十小时两人居室总面积线与新建两人日间室各70平方英尺，特别管理单人间70，三者不可抵补 | 同一新建非社区设施，睡眠八小时另扣，两名合格普通住户且同时两人用日间室；仅量总面积
theorem floorCategories (hours multi specialRoom dayroom : Nat) :
    let joint := (hours>10 → multi≥35*2 ∧ specialRoom≥70) ∧ dayroom≥35*2
    hours>10 → multi+specialRoom+dayroom=210 → (joint ↔ multi=70 ∧ specialRoom=70 ∧ dayroom=70) := by
  dsimp only
  grind

--@ 1416 1421 | 强制工作与基础教育等例外不取消宗教服务自愿性，宗教限制仅限维护秩序安全所需 | 仅比较普通拒绝选项，排除法定强制宗教活动，记录拒绝不作以后不利
theorem religionChoice (work basic statute restriction necessary : Bool) :
    let secular := work = false ∧ basic = false ∧ statute = false
    let religion := restriction = false ∨ necessary = true
    restriction = true → (religion ∧ ¬secular ↔ necessary = true ∧ (work = true ∨ basic = true ∨ statute = true)) := by
  dsimp only
  grind

--@ 1420 1350 | 新建设施恶劣天气室内场地60乘100净高22，室外天气条件不暂停每日一小时出室机会 | 非社区点，场地长宽方向给定，恶劣天气；不推实际参加
theorem dailyExercise (width length height minutes : Nat) :
    let place := width≥60 ∧ length≥100 ∧ height≥22
    place ∧ ¬minutes≥60 ↔ width≥60 ∧ length≥100 ∧ height≥22 ∧ minutes≤59 := by
  dsimp only
  grind

--@ 1418 1422 1431 | 新入所一周内社会服务说明、本人通晓语言口书任选与多人语言纪律规则翻译分列 | 假设由社工同场说明，签名日期齐，翻译为向显著人数使用语言提供
theorem languageAccess (day : Nat) (spoken written widespread translated : Bool) :
    let individual := day≤7 ∧ (spoken = true ∨ written = true)
    let rules := widespread = true → translated = true
    individual ∧ ¬rules ↔ day≤7 ∧ (spoken = true ∨ written = true) ∧ widespread = true ∧ translated = false := by
  dsimp only
  grind

--@ 1424 1461 | 按期释放与适用的临时外出同为14日电话加邮寄，临时项目条款有羁押所例外 | 同为认证对象，排紧急和未排期，比较文字，不推其他法免除
theorem releaseNotices (phone mail : Nat) (jail : Bool) :
    let regular := phone≥14 ∧ mail≥14
    let temporary := jail = true ∨ regular
    temporary ∧ ¬regular ↔ jail = true ∧ min phone mail<14 := by
  dsimp only
  grind

--@ 1428 1430 | 已判超过30天的听证至少三人含安保一人，书面放弃48小时通知不降低构成要求 | 限听证构成与提前通知，其他触发另核
theorem classificationThreshold (days members security hours : Nat) (waiver : Bool) :
    let seats := members≥3 ∧ security≥1
    let notice := hours≥48 ∨ waiver = true
    days>30 → hours<48 → (seats ∧ notice ↔ waiver = true ∧ members>2 ∧ security>0) := by
  dsimp only
  grind

--@ 1428 | 状态变化后整组20日复核，正式告知十工作日，危险可隐理由不取消告知 | 两项各依相应起点；只测威胁例外与时限
theorem reviewReasons (review notice : Nat) (danger withheld : Bool) :
    let timely := review≤20 ∧ notice≤10
    let reasons := withheld = true → danger = true
    withheld = true → (timely ∧ reasons ↔ review≤20 ∧ notice≤10 ∧ danger = true) := by
  dsimp only
  grind

--@ 1432 1434 1436 | 一名纪律协调官不替代正式中立审理官，非正式须本人选择和主管批准，房禁最多72小时 | 假设案件本可简办且无善时扣减，不推每案可自选或岗位互斥
theorem decisionMaker (officers hours : Nat) (choice supervisor impartial : Bool) :
    let simple := choice = true ∧ supervisor = true ∧ hours≤72
    let formal := officers=1 ∧ impartial = true
    officers=1 → (simple ∧ ¬formal ↔ choice = true ∧ supervisor = true ∧ hours≤72 ∧ impartial = false) := by
  dsimp only
  grind

--@ 1435 | 听证时间提前24小时可书面缩短，指控说明另定24小时；同送且短于24时时两者分流 | 限分项文义，未推书面同意能否扩张至指控说明
theorem separateNotices (charge time : Nat) (consent : Bool) :
    let statement := charge≥24
    let hearing := time≥24 ∨ consent = true
    charge=time → (hearing ∧ ¬statement ↔ consent = true ∧ time<24) := by
  dsimp only
  grind

--@ 1436 1437 | 听证后决定并交付48小时，收件后上诉七日、受理后五日决定再24小时通知，合计15天只是必要线 | 每自然日24小时，无送达时差，排其他延免
theorem countyDecision (copy appeal response notice : Nat) :
    copy≤48 → appeal≤7 → response≤5 → notice≤24 → (copy+24*appeal+24*response+notice≤360 ∧ (copy+24*appeal+24*response+notice=360 ↔ copy=48 ∧ appeal=7 ∧ response=5 ∧ notice=24)) := by
  grind

--@ 1436 | 文盲、非英语或争点复杂任一触发指定人员协助，三者误并取漏掉一至两项 | 只查本条听证协助触发，非律师帮助
theorem assistanceOr (illiterate nonEnglish complex : Bool) :
    let correctly := illiterate = true ∨ nonEnglish = true ∨ complex = true
    let allThree := illiterate = true ∧ nonEnglish = true ∧ complex = true
    let hits := (if illiterate then 1 else 0)+(if nonEnglish then 1 else 0)+(if complex then 1 else 0)
    correctly ∧ ¬allThree ↔ hits=1 ∨ hits=2 := by
  dsimp only
  grind

--@ 1453 | 每部电话旁须张贴监控通知，另有紧急来电响应，不能用张贴总数代替覆盖 | 统计已覆盖的不同电话，允许一机多张
theorem monitoringNotices (phones postings covered : Nat) (urgent : Bool) :
    covered≤phones → covered≤postings → postings≥phones → (urgent = true ∧ ¬covered=phones ↔ urgent = true ∧ phones-covered≥1) := by
  grind

--@ 1460 627 | 县访客记录转所按接收方请求移交，州外返回本州的CFI案卷不以此为条件 | 比较两类不同管辖对象；州方另通知与移送收押令，县方卡或打印件
theorem visitFile (request card printout file : Bool) :
    let county := request = true → card = true ∨ printout = true
    let state := file = true
    card = false → printout = false → (county ∧ ¬state ↔ request = false ∧ file = false) := by
  dsimp only
  grind

--@ 1462 | 雇主净额直交，县方扣生活费、实际必要费用及法定或协议款后正余额入账待终释 | 法定抚养罚费合并，志愿款另列，净额已扣税，不推不足时顺序
theorem countyEarnings (net county travel mandatory voluntary : Nat) :
    let balance := net-(county+travel+mandatory+voluntary)
    (balance>0 ↔ county+travel+mandatory+voluntary<net) ∧ (balance=net ↔ net=0 ∨ county+travel+mandatory+voluntary=0) := by
  dsimp only
  grind

--@ 1425 1426 1427 1416 | 分类计划列年龄性别及申诉并实行男女分开安置，不能据此减损同所男女项目机会平等 | 只考察题列计划必要项，固定成年人混收，分开且不互见合并，平等为已审查的机会输入
theorem separateButEqual (age sex appeal housed equal : Bool) :
    let classification := age = true ∧ sex = true ∧ appeal = true ∧ housed = true
    let full := classification ∧ equal = true
    age = true → sex = true → (classification ∧ ¬full ↔ appeal = true ∧ housed = true ∧ equal = false) := by
  dsimp only
  grind

--@ 1441 1442 1443 | 工业项目有三段质控和周月年分层检查，获批奖励才触发纳入计划要求 | 县设施，单元按层计已完成的不同质控或检查，分别最多三类，核一项奖励
theorem industryQuality (stages inspections : Nat) (approved listed : Bool) :
    stages≤3 → inspections≤3 → listed = false → (stages+inspections=6 ∧ (approved = true → listed = true) ↔ stages=3 ∧ inspections=3 ∧ approved = false) := by
  grind

--@ 1438 1439 | 同事件三项均未超十日则合计不超30；跨事件同量连续执行超30需另审准且超过三日需通知 | 限两个事件各三项，每项同日数；仅验通知与审准两项
theorem countyDetention (days : Nat) (notified reviewed : Bool) :
    let gates := (6*days>3 → notified = true) ∧ (6*days>30 → reviewed = true)
    days≤10 → days≥6 → 3*days≤30 ∧ (gates ↔ notified = true ∧ reviewed = true) := by
  dsimp only
  grind

--@ 16467 16468 16476 | 外州律师一般须个案许可及本州律师提出动议，另有小额任择代理人书面授权加许可条款 | 外州律师无本州准入且实际执业，仅比较两组明示条件，不推任择代理可绕过律师准入
theorem taxAppearance (practicing localMotion affidavit permission written : Bool) :
    let special := practicing = true ∧ localMotion = true ∧ affidavit = true ∧ permission = true
    let selected := written = true ∧ permission = true
    practicing = true → (selected ∧ ¬special ↔ written = true ∧ permission = true ∧ (localMotion = false ∨ affidavit = false)) := by
  dsimp only
  grind

--@ 16469 16472 16474 16478 | 正式申请和非正式声明均原件加两副本，不因可电子签就可仅邮件起案，编号后文件均须案号 | 仅第一类邮件或递交纸本，排其他递送；后件已提交
theorem electronicDistinction (original copies : Nat) (emailOnly electronic docket : Bool) :
    let filing := original=1 ∧ copies=2 ∧ emailOnly = false
    let both := filing ∧ docket = true
    electronic = true → original=1 → copies=2 → (¬both ↔ emailOnly = true ∨ docket = false) := by
  dsimp only
  grind

--@ 16471 16473 | 同年度多地块正式与非正式均须请求许可，正式跨年不得合为一件 | 争点限财产税，两年以上不问地块是否相同；提出申请不等于准合并
theorem propertyJoinder (years parcels : Nat) (requested : Bool) :
    let parcelGate := parcels<2 ∨ requested = true
    let formal := years=1 ∧ parcelGate
    years≥1 → (parcelGate ∧ ¬formal ↔ years≥2 ∧ (parcels≤1 ∨ requested = true)) := by
  dsimp only
  grind

--@ 16472 16476 | 按纳税年度分别不超过25000，合计超过仍可能通过小额移送金额线；须双方共同请求及委员会同意 | 税务专员争议，两年度本金分别计，非仅利息罚款，其他资格另核
theorem transferAmount (one two : Nat) (appellant appellee board : Bool) :
    let possible := one≤25000 ∧ two≤25000 ∧ appellant = true ∧ appellee = true ∧ board = true
    one=25000 → (possible ∧ one+two>25000 ↔ 1≤two ∧ two≤25000 ∧ appellant = true ∧ appellee = true ∧ board = true) := by
  dsimp only
  grind

--@ 16477 16470 | 合法定期限的美国邮戳可使迟到件视作及时，入册本身不豁免逾期 | 正确地址、清晰邮戳，排私人承运与推定；截止日已先算好，案件法定管辖期限
theorem timelyMail (mark due actual : Nat) (docket : Bool) :
    let delivered := if actual>due ∧ mark≤due then mark else actual
    mark≤actual → docket = true → (delivered≤due ↔ mark≤due) := by
  dsimp only
  grind

--@ 16479 16480 | 对方同意或委员会许可修改，修正后送达再算30日，不能沿用原送达日判迟 | 已实际修正，排无需答辩的高估或分类单争点、替代动议及延长，末日均工作日
theorem amendedAnswer (first amended answer : Nat) (opponent board : Bool) :
    let revised := opponent = true ∨ board = true
    first≤amended → (revised ∧ answer≤amended+30 ∧ answer>first+30 ↔ revised ∧ first+31≤answer ∧ answer≤amended+30 ∧ first<amended) := by
  dsimp only
  grind

--@ 16482 16486 16487 | 取证动议虽经努力未开协商会也须证明努力，组织证言至少一名同意证人；强制补答时另核原问答入卷 | 正式程序；假定同有强制补答，不将会议证明视为准许证言
theorem discoveryConference (witnesses : Nat) (held details efforts answers : Bool) :
    let certificate := (held = true ∧ details = true) ∨ (held = false ∧ efforts = true)
    let gate := certificate ∧ witnesses≥1 ∧ answers = true
    held = false → (gate ↔ efforts = true ∧ witnesses>0 ∧ answers = true) := by
  dsimp only
  grind

--@ 16483 16488 16493 | 简易裁判动议恰早30天、反对意见送达后第21天，距听证尚九日，合意事实与普通证件七日线仍余两天 | 同日动议送达，均无例外及假日尾日调整，非弹劾证据
theorem judgmentSequence (motion opposition hearing papers : Nat) :
    motion+30=hearing → opposition=motion+21 → (papers=opposition+2 ↔ papers+7=hearing) ∧ hearing-opposition=9 := by
  grind

--@ 16490 | 连续三年双方无动作标记不活跃，通知后30日内任何一方联系均排除该项驳回 | 两次联系均实际发生，按首次通知后日差，法定末日无顺延
theorem dormantDocket (years appellant appellee : Nat) :
    let dismissal := years≥3 ∧ appellant>30 ∧ appellee>30
    years≥3 → (¬dismissal ↔ min appellant appellee≤30) := by
  dsimp only
  grind

--@ 16495 16502 | 速记请求五日的中间周末节假日须扣，数字副本十四日的中间休息日不扣 | 按规则36计算，起算不含，端点均工作日，无许可迟提
theorem shortNotice (lead intervening afterDays : Nat) :
    intervening≤lead → (lead≥5 ∧ lead-intervening<5 ∧ afterDays≤14 ↔ 5≤lead ∧ lead<5+intervening ∧ afterDays≤14) := by
  grind

--@ 16496 16497 | 获准不经听证也可被要求交书状，默认邮件提交并送对方 | 委员会已命书状，无送达方式变更
theorem noHearingBrief (permission instructed filed served : Bool) :
    let ok := permission = true ∧ (instructed = true → filed = true ∧ served = true)
    permission = true → served = false → (ok ↔ instructed = false) := by
  dsimp only
  grind

--@ 16498 | 正式不超50万或50至75万含上端并双方书面同意，非正式未满100万；差集随同意收缩 | 估价机关案件，已选择且可用各流程，仅单人决定权限，不排提交全体
theorem singleMember (amount : Nat) (one two : Bool) :
    let formal := amount≤500000 ∨ (amount≤750000 ∧ one = true ∧ two = true)
    let informal := amount<1000000
    (informal ∧ ¬formal) ↔ 500000<amount ∧ amount<1000000 ∧ (amount>750000 ∨ one = false ∨ two = false) := by
  dsimp only
  grind

--@ 16499 16500 16501 | 核算减免额命令非重审，最终正式决定后十日内请事实认定才按公布日改上诉起点 | 正式无认定，已作金额终决，届日工作日且请求形式足，公布确在决定后
theorem findingsClock (compute decision request publication : Nat) :
    let entry := if request≤decision+10 then publication else decision
    compute<decision → decision≤request → decision<publication → (entry>decision ↔ request-decision≤10) ∧ entry>compute := by
  dsimp only
  grind

--@ 16470 16484 16494 | 入册不补法定管辖，双方同意仍需先定管辖，调解文件排除一般公开查阅 | 固定已入册及普通文件，限定同时作调解材料的普通查阅分流，其他保密另核
theorem taxMediation (jurisdiction meeting : Nat) (docket both mediation : Bool) :
    let proceed := docket = true ∧ jurisdiction<meeting ∧ both = true
    let openFile := docket = true ∧ mediation = false
    docket = true → (proceed ∧ ¬openFile ↔ jurisdiction<meeting ∧ both = true ∧ mediation = true) := by
  dsimp only
  grind

--@ 16485 16489 | 状态会议三种媒介均可，续庭另须书面及委员会准许，双方不合意时须动议 | 只比较媒体选项与另案程序条件，不推媒介请求拘束书记；已沟通
theorem conferenceChoices (video phone inPerson agreed written motion allowed : Bool) :
    let mode := video = true ∨ phone = true ∨ inPerson = true
    let gate := written = true ∧ allowed = true ∧ (agreed = true ∨ motion = true)
    video = false → phone = false → motion = false → (mode ∧ gate ↔ inPerson = true ∧ written = true ∧ allowed = true ∧ agreed = true) := by
  dsimp only
  grind

--@ 16491 16492 16503 | 主席签发的相关材料传票与特权保护可同时出现；正式例外不是保留既有异议的额外要件 | 限已就特权提异议，排弃权；仅核明示项目，不判能否强制交出或复核胜诉
theorem evidenceException (signed relevant privilege objection formal : Bool) :
    let subpoena := signed = true ∧ relevant = true
    let disputed := subpoena ∧ privilege = true ∧ objection = true
    let overstrict := disputed ∧ formal = true
    subpoena → (disputed ∧ ¬overstrict ↔ privilege = true ∧ objection = true ∧ formal = false) := by
  dsimp only
  grind

--@ 16471 16481 16482 | 申诉人死亡提出书面替换动议须交件送达，若仅被诉方公职更替则不需替换 | 只列两个事由，死亡时确定提庭外动议，准否裁量，比较把公职更替也强制列入的错误规则
theorem substitution (officerChange death filed served : Bool) :
    let proper := death = true → filed = true ∧ served = true
    let overstrict := (officerChange = true ∨ death = true) → filed = true ∧ served = true
    proper ∧ ¬overstrict ↔ officerChange = true ∧ death = false ∧ (filed = false ∨ served = false) := by
  dsimp only
  grind

--@ 1464 1465 1468 | 警报系统缺项可用获批合理整改计划走审批，疏散计划审批和年审仍独立 | 设施有缺陷，仅审批准与整改计划列项，保留实际报警能力义务
theorem planApproval (reviews : Nat) (alarm action approved evacuation : Bool) :
    let remedy := action = true ∧ approved = true
    let gates := (alarm = true ∨ remedy) ∧ evacuation = true ∧ reviews≥1
    alarm = false → (gates ↔ action = true ∧ approved = true ∧ evacuation = true ∧ reviews>0) := by
  dsimp only
  grind

--@ 1466 1467 1471 | 替代测试频率批准只改变季度设备测试项，月度综合查、周查及全员培训不随之取消 | 完整年度，按不同合格月份、季度计，周检全且年度主管部门检查合格
theorem inspectionException (quarters months : Nat) (alternate approved trained : Bool) :
    let tests := (approved = true ∧ alternate = true) ∨ (approved = false ∧ quarters=4)
    let controls := tests ∧ months=12 ∧ trained = true
    quarters<4 → (controls ↔ approved = true ∧ alternate = true ∧ months=12 ∧ trained = true) := by
  dsimp only
  grind

--@ 1469 1483 | 防火采购规格与标准床品独立，两条床单和两条浴巾不能以任意四件互抵 | 标准配给均清洁，床垫等另足，核经批准采购规格
theorem furnishingLine (sheets towels : Nat) (specs : Bool) :
    sheets+towels=4 → (specs = true ∧ sheets≥2 ∧ towels≥2 ↔ specs = true ∧ towels=2) := by
  grind

--@ 1474 1475 1476 1477 | 公卫规则合规和指定环境官不能替代每日保洁计划，月查和半年度查也非互代 | 检查按完整年不同月份和半年达标计，周查、公卫年查已完成且有记录
theorem sanitationReview (monthly halves : Nat) (dph officer plan : Bool) :
    let common := dph = true ∧ officer = true ∧ plan = true
    let checked := monthly≥12 ∧ halves≥2
    monthly=12 → (common ∧ ¬checked ↔ common ∧ halves≤1) := by
  dsimp only
  grind

--@ 1478 1479 1480 | 室外维护与废弃物预防虫害计划不会替代已有害虫的持照无害处理 | 按程序内容比对，假定有合格计划；非具体处理建议
theorem pestDifference (grounds waste pests licensed safe : Bool) :
    let prevent := grounds = true ∧ waste = true
    let response := pests = true → licensed = true ∧ safe = true
    prevent ∧ ¬response ↔ prevent ∧ pests = true ∧ (licensed = false ∨ safe = false) := by
  dsimp only
  grind

--@ 1482 1483 1359 | 洗衣委外只影响自有洗衣设施条款，衣物及床品每周洗或换分别检 | 已委外，核服务可得流程，不论实际使用
theorem distinctLaundry (contracted washClothes swapClothes washLinen swapLinen : Bool) :
    let supplied := (washClothes = true ∨ swapClothes = true) ∧ (washLinen = true ∨ swapLinen = true)
    contracted = true → washClothes = false → (supplied ↔ swapClothes = true ∧ (washLinen = true ∨ swapLinen = true)) := by
  dsimp only
  grind

--@ 18058 | 指定存款机构类单次报销超过50美元进入披露，通常100美元上限，不依规留证的个人用途推定另可反驳 | 用美分，排法定例外，30日按支出日起，迟报不等同个人用途既定
theorem campaignExpense (cents delay : Nat) (itemized : Bool) :
    let permitted := cents≤10000
    let report := cents>5000 → delay≤30 ∧ itemized = true
    delay>30 → (permitted ∧ ¬report ↔ cents>5000 ∧ cents≤10000) := by
  dsimp only
  grind

--@ 18059 18060 | 一般联合费用按合理预期受益，候选与政党混合筹款按预期捐款比例且不得用共同代理，两个基准何时一致 | 两方、正百单位成本，分别假设百分比整值，非把两种事件等同
theorem allocationMethods (benefit expected costA costB : Nat) (agent : Bool) :
    costA+costB=100 → costA=benefit → (agent = false ∧ costA=expected ∧ costB=100-expected ↔ agent = false ∧ benefit=expected) := by
  grind

--@ 18060 18087 | 两候选委员会联合筹款默认均归及双人签票默认均分各压缩一个自由度，双边总额相同仍不能确定逐人对逐委矩阵 | 无改分约定或验证卡，合格同类委员会用代理；两种默认只检边际，不推交叉表法定可行
theorem equalSplit (aa ab ba bb half : Nat) :
    aa+ab=half → ba+bb=half → aa+ba=half → ab+bb=half → aa=bb ∧ ab=ba ∧ (aa=ab ↔ 2*aa=half) := by
  grind

--@ 18063 | 选民服务开放时竞选活动须空间区隔且清楚标明，州已报销开支不由此节授权 | 仅此节授权边界，不推其余费用可支付
theorem districtOffice (hours separated marked reimbursed : Bool) :
    let permitted := (hours = true → separated = true ∧ marked = true) ∧ reimbursed = false
    hours = true → separated = true → (¬permitted ↔ marked = false ∨ reimbursed = true) := by
  dsimp only
  grind

--@ 18082 18085 18088 | 初选公费候选须获选票及竞争认证、同意限额并达合格捐款最低数，按时申报不同意不等于同意 | 州级初选，提名截止日闭端，已认定合格额，其他申报已齐
theorem primaryEligibility (filed due gifts minimum : Nat) (agrees opposed : Bool) :
    let declared := filed≤due
    let eligible := declared ∧ agrees = true ∧ opposed = true ∧ gifts≥minimum
    opposed = true → declared → (¬eligible ↔ agrees = false ∨ gifts<minimum) := by
  dsimp only
  grind

--@ 18083 18085 | 补交合格捐款说明迟于周五17时无司法令仍收录但不处理，限额声明保密另按同组齐交或首工作日较早者 | 两个文件分开；同一人，分钟自零点计，限额声明对同职同组，日期已外算
theorem recordVsRelease (minute completed business nowDay : Nat) (court : Bool) :
    let act := minute≤1020 ∨ court = true
    let releasable := min completed business≤nowDay
    ¬act ∧ releasable ↔ minute>1020 ∧ court = false ∧ (completed≤nowDay ∨ business≤nowDay) := by
  dsimp only
  grind

--@ 18093 18094 18095 | 单人候选受限额触发开支报告，收公款另触发余额报告，查账书请30日不依是否收款 | 有书面调账，排副州长搭档；只核触发和期限，不推强制传唤
theorem financeAudit (delay : Nat) (funds cap : Bool) :
    let surplus := funds = true
    let spending := cap = true
    let accounts := delay≤30
    spending ∧ ¬surplus ∧ ¬accounts ↔ cap = true ∧ funds = false ∧ delay≥31 := by
  dsimp only
  grind

--@ 18054 18055 18056 | 政治目的支出且主要供允许用途的物品，寿命超过一年可折旧且成本或价值达千元时，正收入处置仍要披露 | 排公费候选人，竞选目的和主要使用分别核，其他限制另计
theorem assetThreshold (months cost value : Nat) (depreciable primary disposed political : Bool) :
    let asset := months>12 ∧ depreciable = true ∧ (cost≥1000 ∨ value≥1000)
    let report := asset ∧ disposed = true
    let ordinary := primary = true ∧ political = true
    cost<1000 → (ordinary ∧ report ↔ months≥13 ∧ depreciable = true ∧ value≥1000 ∧ disposed = true ∧ primary = true ∧ political = true) := by
  dsimp only
  grind

--@ 18088 18089 18090 | 获初选资格且提交保证时，提高保证金额不改变数量上界当且仅当旧保证不小于其余最小限额 | 严格增加，账户、余额和法定最大额固定，资格含竞争、限额和捐款认证；不推实发
theorem bondFlat (fund balance maximum bond larger : Nat) (qualified filed : Bool) :
    let rest := min fund (min balance maximum)
    let old := if qualified = true ∧ filed = true then min rest bond else 0
    let proposed := if qualified = true ∧ filed = true then min rest larger else 0
    larger>bond → (old=proposed ↔ qualified = false ∨ filed = false ∨ rest≤bond) := by
  dsimp only
  grind

--@ 18092 18093 | 初选大选共用且无客观明细时均分，有可证明替代方案也只在份额不等才改变金额 | 账簿义务另存，偶数同单位总额，非资本品特殊分类
theorem campaignSplit (half primary general : Nat) (accounts objective : Bool) :
    let useAlt := accounts = true ∧ objective = true
    let charged := if useAlt then primary else half
    primary+general=2*half → (charged≠half ↔ useAlt ∧ primary≠general) := by
  dsimp only
  grind

--@ 776 778 784 786 | 州已判者转外州或联邦仍属转移，但复审改从收容地程序；本州县收容的可选分支不一般化 | 已获批、普通转所适用461，保留§97A权限，县设施假定州规所需资源足
theorem crossedJurisdiction (outside county host state reviewed : Bool) :
    let intake := reviewed = true ∧ (outside = true ∨ county = true)
    let rule := (outside = true → host = true) ∧ (county = true → host = true ∨ state = true)
    host = false → (intake ∧ rule ↔ reviewed = true ∧ county = true ∧ outside = false ∧ state = true) := by
  dsimp only
  grind

--@ 778 781 783 | 分类前转所通常20工作日，延迟听证排期仍列90自然日；第20工作日后不等于一定已过外限 | 排除授权豁免，待调查情况成立；只核最迟线不推等到限期合理
theorem classificationDelay (elapsed skipped : Nat) (waived pending : Bool) :
    let work := elapsed-skipped
    let window := work>20 ∧ elapsed≤90 ∧ pending = true ∧ waived = false
    skipped≤elapsed → (window ↔ skipped+21≤elapsed ∧ elapsed≤90 ∧ pending = true ∧ waived = false) := by
  dsimp only
  grind

--@ 781 1019 | 转入预释放状态的14日安排同时有内部分类复查与是否适合外出工作建议，先做一项不会停止另一项 | 假设状态转换与入所同日，无延迟或豁免，工作计划适用
theorem releaseDoubleReview (check advice : Nat) :
    let both := check≤14 ∧ advice≤14
    min check advice≤14 → (¬both ↔ (check≤14 ∧ 14<advice) ∨ (advice≤14 ∧ 14<check)) := by
  dsimp only
  grind

--@ 779 785 788 789 | 中央与地方质控下的定期系统审计至少核四项；年度文字审查不能补漏申诉和个别方案 | 固定已审改判率、IMS日期、年度规章备忘，机关与机构监督分别给定
theorem classificationOversight (annual : Nat) (appeal plan agency site : Bool) :
    let controls := agency = true ∧ site = true ∧ annual≥1
    let audited := appeal = true ∧ plan = true
    controls ∧ ¬audited ↔ agency = true ∧ site = true ∧ annual>0 ∧ (appeal = false ∨ plan = false) := by
  dsimp only
  grind

--@ 787 783 | 临时医疗障碍消失后必须尽快复查；分类规则暂停超过48小时另需局长批准，不能把个案延迟当整体暂停 | 只剩医疗许可一项障碍，紧急情形另认定，内部年度复查仍在职责内
theorem placementPause (hours : Nat) (waiting reviewed commissioner : Bool) :
    let individual := waiting = true ∨ reviewed = true
    let systemic := hours≤48 ∨ commissioner = true
    hours>48 → waiting = false → (individual ∧ ¬systemic ↔ reviewed = true ∧ commissioner = false) := by
  dsimp only
  grind

--@ 991 993 | 两次均选两日或四日，按实休日读法只排除四四，配上两日仍实现各自全部档位；按批准读法全过 | 年度两次，第二次在批准第二半与实休第一半末两周交集，首半预留已足；属假设比较
theorem unchangedMarginals (first second : Nat) :
    (first=2 ∨ first=4) → (second=2 ∨ second=4) → 24*first+12≤168 ∧ 24*second+12≤168 ∧ 24*(first+second)+12≤336 ∧ 24*(first+2)≤168 ∧ 24*(2+second)≤168 ∧ (24*(first+second)>168 ↔ first=4 ∧ second=4) := by
  grind

--@ 991 993 | 两档休假中两种读法各档单独均能实现且联合只少高高，恰需高档加低档至多七天且高档至少四天 | 非预释放，正整日且高档不超六天，次休在批准后半与实休上半末两周内，年度及余项另核
theorem halfYearProjection (low high : Nat) :
    let allButHigh := 24*(low+low)≤168 ∧ 24*(low+high)≤168 ∧ 24*(high+low)≤168 ∧ 24*(high+high)>168
    low<high → high≤6 → (allButHigh ↔ low+high≤7 ∧ high≥4) := by
  dsimp only
  grind

--@ 26547 18090 18089 | 仅按候选人另定条款看，低于记账额仍覆盖拟付数的保证会多过一关；加回法定等额立即剔除 | 州级初选，拟付数满足余额和法定限，非合法选额结论；合格签署已交
theorem primaryBondChoice (credit elected payment balance maximum : Nat) :
    let permissive := payment≤elected ∧ payment≤balance ∧ payment≤maximum
    let statutory := permissive ∧ elected=credit
    elected≤credit → payment≤balance → payment≤maximum → (permissive ∧ ¬statutory ↔ payment≤elected ∧ elected<credit) := by
  dsimp only
  grind

--@ 26547 18090 | 同时要求两份保证都合法定记账额时，同一记账额下不存在严格增加的两种合格选择 | 同一初选、同一候选人、同一账户时点；金额为完整法定保证面额
theorem statutoryBondDomain (credit first second : Nat) :
    let bond := fun n => n=credit
    bond first → bond second → ¬first<second ∧ first=second := by
  dsimp only
  grind

end MA.Review66
#print axioms MA.Review66.centerChoice
#print axioms MA.Review66.selfInjury
#print axioms MA.Review66.appealChain
#print axioms MA.Review66.phoneLimit
#print axioms MA.Review66.screeningLimits
#print axioms MA.Review66.separateReviews
#print axioms MA.Review66.releaseProtection
#print axioms MA.Review66.emergencyReview
#print axioms MA.Review66.copyGap
#print axioms MA.Review66.dduPath
#print axioms MA.Review66.differentStarts
#print axioms MA.Review66.continuedFinding
#print axioms MA.Review66.aggregateDetention
#print axioms MA.Review66.informantOnly
#print axioms MA.Review66.lateDiscovery
#print axioms MA.Review66.boardRoles
#print axioms MA.Review66.reportingOrder
#print axioms MA.Review66.severityPair
#print axioms MA.Review66.waiverDifference
#print axioms MA.Review66.plymouthException
#print axioms MA.Review66.industrySite
#print axioms MA.Review66.sixHour
#print axioms MA.Review66.injuryMultiplier
#print axioms MA.Review66.costRecord
#print axioms MA.Review66.annualRoles
#print axioms MA.Review66.postVacancy
#print axioms MA.Review66.postSelection
#print axioms MA.Review66.industryEntry
#print axioms MA.Review66.protectedRecords
#print axioms MA.Review66.mediaGate
#print axioms MA.Review66.documentaryConsent
#print axioms MA.Review66.outOfState
#print axioms MA.Review66.personalCopy
#print axioms MA.Review66.agencyLimits
#print axioms MA.Review66.independentReview
#print axioms MA.Review66.mediaRouting
#print axioms MA.Review66.transferFolders
#print axioms MA.Review66.manualAvailability
#print axioms MA.Review66.outsideInterview
#print axioms MA.Review66.smallStudy
#print axioms MA.Review66.remuneration
#print axioms MA.Review66.transientRadio
#print axioms MA.Review66.custodyInventory
#print axioms MA.Review66.transferFood
#print axioms MA.Review66.ownershipGap
#print axioms MA.Review66.evidenceBeforeDisposal
#print axioms MA.Review66.storageHistory
#print axioms MA.Review66.escapeProperty
#print axioms MA.Review66.legalTransfer
#print axioms MA.Review66.exceptionAuthority
#print axioms MA.Review66.propertyAnnual
#print axioms MA.Review66.internalOpportunity
#print axioms MA.Review66.quarterlyControls
#print axioms MA.Review66.twoClocks
#print axioms MA.Review66.jointBudget
#print axioms MA.Review66.ordinaryHalf
#print axioms MA.Review66.sponsorPanel
#print axioms MA.Review66.repeatFile
#print axioms MA.Review66.lateIncident
#print axioms MA.Review66.extensionFile
#print axioms MA.Review66.emergencyNotice
#print axioms MA.Review66.passbook
#print axioms MA.Review66.returnReview
#print axioms MA.Review66.extraDocument
#print axioms MA.Review66.forfeitureReview
#print axioms MA.Review66.releaseCoordinator
#print axioms MA.Review66.suspensionContrast
#print axioms MA.Review66.transferStatus
#print axioms MA.Review66.reviewAccess
#print axioms MA.Review66.returnAlternative
#print axioms MA.Review66.volunteerRoute
#print axioms MA.Review66.employerCheck
#print axioms MA.Review66.absenceResignation
#print axioms MA.Review66.rosterDifference
#print axioms MA.Review66.securityAppeal
#print axioms MA.Review66.annualProgram
#print axioms MA.Review66.jurisdictionClock
#print axioms MA.Review66.wageChanges
#print axioms MA.Review66.academicLoan
#print axioms MA.Review66.worshipScope
#print axioms MA.Review66.groupVisit
#print axioms MA.Review66.cadreWorship
#print axioms MA.Review66.emergencyReasons
#print axioms MA.Review66.avocationSale
#print axioms MA.Review66.legalClerk
#print axioms MA.Review66.volunteerHistory
#print axioms MA.Review66.surveySeparation
#print axioms MA.Review66.routedReview
#print axioms MA.Review66.determinationRoles
#print axioms MA.Review66.bridgewaterRights
#print axioms MA.Review66.menuAndOrder
#print axioms MA.Review66.relocationDiet
#print axioms MA.Review66.mealAppeal
#print axioms MA.Review66.witnessesMedical
#print axioms MA.Review66.selectionPolicy
#print axioms MA.Review66.materialPurchases
#print axioms MA.Review66.librarian
#print axioms MA.Review66.temporaryVisitors
#print axioms MA.Review66.independentAct
#print axioms MA.Review66.specializedTraining
#print axioms MA.Review66.countyScope
#print axioms MA.Review66.equalityLimit
#print axioms MA.Review66.inspectionReview
#print axioms MA.Review66.auditTriad
#print axioms MA.Review66.waiverContrast
#print axioms MA.Review66.auditorRoles
#print axioms MA.Review66.hearingRecord
#print axioms MA.Review66.noticeMatters
#print axioms MA.Review66.finalAuthority
#print axioms MA.Review66.petitionClock
#print axioms MA.Review66.technicalSupport
#print axioms MA.Review66.mediaPrivacy
#print axioms MA.Review66.orientation
#print axioms MA.Review66.canteenAccounting
#print axioms MA.Review66.evaluationResponse
#print axioms MA.Review66.twoShifts
#print axioms MA.Review66.quarterTraining
#print axioms MA.Review66.researchPrivacy
#print axioms MA.Review66.renovation
#print axioms MA.Review66.leaveTraining
#print axioms MA.Review66.countAndFiles
#print axioms MA.Review66.reportingLayers
#print axioms MA.Review66.intervention
#print axioms MA.Review66.lowerOrUpper
#print axioms MA.Review66.buildingCodes
#print axioms MA.Review66.bookingProperty
#print axioms MA.Review66.areaSwitch
#print axioms MA.Review66.environmentWindow
#print axioms MA.Review66.generalAndLegal
#print axioms MA.Review66.accessibleVisits
#print axioms MA.Review66.facilityAdditions
#print axioms MA.Review66.mobileService
#print axioms MA.Review66.specialMenus
#print axioms MA.Review66.nonPhysician
#print axioms MA.Review66.intakeRecords
#print axioms MA.Review66.staffProtection
#print axioms MA.Review66.emergencyReferral
#print axioms MA.Review66.dentalTiming
#print axioms MA.Review66.transferCare
#print axioms MA.Review66.distributionRoles
#print axioms MA.Review66.noticeDeath
#print axioms MA.Review66.foodStaff
#print axioms MA.Review66.produceHandling
#print axioms MA.Review66.storageThreshold
#print axioms MA.Review66.sickCallGap
#print axioms MA.Review66.floorCategories
#print axioms MA.Review66.religionChoice
#print axioms MA.Review66.dailyExercise
#print axioms MA.Review66.languageAccess
#print axioms MA.Review66.releaseNotices
#print axioms MA.Review66.classificationThreshold
#print axioms MA.Review66.reviewReasons
#print axioms MA.Review66.decisionMaker
#print axioms MA.Review66.separateNotices
#print axioms MA.Review66.countyDecision
#print axioms MA.Review66.assistanceOr
#print axioms MA.Review66.monitoringNotices
#print axioms MA.Review66.visitFile
#print axioms MA.Review66.countyEarnings
#print axioms MA.Review66.separateButEqual
#print axioms MA.Review66.industryQuality
#print axioms MA.Review66.countyDetention
#print axioms MA.Review66.taxAppearance
#print axioms MA.Review66.electronicDistinction
#print axioms MA.Review66.propertyJoinder
#print axioms MA.Review66.transferAmount
#print axioms MA.Review66.timelyMail
#print axioms MA.Review66.amendedAnswer
#print axioms MA.Review66.discoveryConference
#print axioms MA.Review66.judgmentSequence
#print axioms MA.Review66.dormantDocket
#print axioms MA.Review66.shortNotice
#print axioms MA.Review66.noHearingBrief
#print axioms MA.Review66.singleMember
#print axioms MA.Review66.findingsClock
#print axioms MA.Review66.taxMediation
#print axioms MA.Review66.conferenceChoices
#print axioms MA.Review66.evidenceException
#print axioms MA.Review66.substitution
#print axioms MA.Review66.planApproval
#print axioms MA.Review66.inspectionException
#print axioms MA.Review66.furnishingLine
#print axioms MA.Review66.sanitationReview
#print axioms MA.Review66.pestDifference
#print axioms MA.Review66.distinctLaundry
#print axioms MA.Review66.campaignExpense
#print axioms MA.Review66.allocationMethods
#print axioms MA.Review66.equalSplit
#print axioms MA.Review66.districtOffice
#print axioms MA.Review66.primaryEligibility
#print axioms MA.Review66.recordVsRelease
#print axioms MA.Review66.financeAudit
#print axioms MA.Review66.assetThreshold
#print axioms MA.Review66.bondFlat
#print axioms MA.Review66.campaignSplit
#print axioms MA.Review66.crossedJurisdiction
#print axioms MA.Review66.classificationDelay
#print axioms MA.Review66.releaseDoubleReview
#print axioms MA.Review66.classificationOversight
#print axioms MA.Review66.placementPause
#print axioms MA.Review66.unchangedMarginals
#print axioms MA.Review66.halfYearProjection
#print axioms MA.Review66.primaryBondChoice
#print axioms MA.Review66.statutoryBondDomain
