import Std
namespace MA.Rights69

--@ 719 720 | 人已离开羁押但有有效账户或仍能交易仍入范围，个案范围与规章公开并不等同 | 只测个人而非部门职员，按本章范围；公开的是规章文本，不推出账户记录公开
theorem fundCoverage (custody active capable website fiscal : Bool) :
    let person := custody = true ∨ active = true ∨ capable = true
    let posted := website = true ∧ fiscal = true
    custody = false → ((person ∧ ¬posted) ↔ (active = true ∨ capable = true) ∧ (website = false ∨ fiscal = false)) := by
  dsimp only
  grind

--@ 721 726 | ADS或工资存入不属维护费交易，已记账款未完成退回及验证仍受账户冻结 | 固定两类中一笔，非邮寄、访客或本人入监携款，无支出请求，尚未进入已知失败须移除路径，排共同收款支票
theorem receiptHold (ads payroll returned verified : Bool) :
    let excluded := ads = true ∨ payroll = true
    let held := ¬(returned = true ∧ verified = true)
    excluded ∧ held ∧ returned = true ↔ (ads = true ∨ payroll = true) ∧ returned = true ∧ verified = false := by
  dsimp only
  grind

--@ 723 724 | 普通机构一级全勤与工作释放最低储蓄的分母不同；工作释放周薪二十九元时最低储蓄与机构一周强制额相等 | 薪级表仅作固定文本，预算足、工作满五天，排Correctional Industries和特批；工作释放按整美元，仅比较25%下界，不纳食宿等扣除
theorem unequalSavings (salary : Nat) :
    let internal := (5*290)*50/100
    let external := salary*25
    (external=internal ↔ salary=29) ∧ (internal<external ↔ 30≤salary) ∧ internal=725 := by
  dsimp only
  grind

--@ 725 733 | 记息时账户活跃与释放时财物已交回是两道不同门槛，已计利息归入释放总额 | 已确认本期已挣应付利息为正且可计，无其他扣款或争议，正式释放，入账先于释放，不推失活必失权
theorem activeInterest (principal earned : Nat) (active property : Bool) :
    let credit := if active then earned else 0
    let payout := if property then principal+credit else 0
    earned>0 → (principal<payout ↔ active = true ∧ property = true) := by
  dsimp only
  grind

--@ 727 733 | 获释时系统无法打印方进手开支票建议路径，现金备用金二百上限与单次五十建议另核 | 实际正式离所、已交财物、未获书面许超额，筹备备用金与手开支票可行性分开，单次建议不等于强制扣留
theorem cashAndManual (fund amount : Nat) (released printer : Bool) :
    let hand := released = true ∧ printer = false
    let poolOK := fund≤200
    let advice := amount≤50
    fund=200 → (hand ∧ poolOK ∧ ¬advice ↔ released = true ∧ printer = false ∧ amount≥51) := by
  dsimp only
  grind

--@ 728 | 实物款是否能证明主管明确授权区分没收及纪律报告、转入储蓄账户 | 实际发现，只有待证授权符合要件；只判断该款要求，不推纪律结论
theorem explicitAuthority (explicit established seized report savings : Bool) :
    let shown := explicit = true ∧ established = true
    let meets := (shown → savings = true) ∧ (¬shown → seized = true ∧ report = true)
    explicit = true → established = false → (meets ↔ seized = true ∧ report = true) := by
  dsimp only
  grind

--@ 729 | 合章程用途不能代替审查和系统入账，代在押他人指定捐给团体受独立限制 | 在押团体收款，不涉合法账间转移及政治筹款，审核及随后入账有序
theorem groupDonation (charter onBehalf vetted posted : Bool) :
    let route := charter = true ∧ onBehalf = false ∧ vetted = true ∧ posted = true
    charter = true → posted = true → (¬route ↔ onBehalf = true ∨ vetted = false) := by
  dsimp only
  grind

--@ 732 736 33851 | 年度移交与超过两年合并时，按失活立即在首年度批次移交的读法多出哪些案件 | 同一州监在押人员正式解除或死亡逃离后账户即失活，此时起连续无人主张，无继承代表收款，以同日周年为界整月，批次为观察点，不断言禁止早转
theorem annualTransfer (months : Nat) (inactive unclaimed ended : Bool) :
    let annual := inactive = true ∧ unclaimed = true
    let elapsed := ended = true ∧ 24<months
    let combined := annual ∧ elapsed
    ended = true → ((annual ∧ ¬combined ↔ inactive = true ∧ unclaimed = true ∧ months≤24) ∧ (24<months → (annual ↔ combined))) := by
  dsimp only
  grind

--@ 732 736 33851 | 严格两年门槛后首年度批次若每年同日，两年周年正逢批次则差额为一年 | 失活未领取、构造合并读法，不推法条允许延迟；用失活后首批为第1至12月同日，比较章内两年与上位法严格超过
theorem batchDelay (first : Nat) :
    let previous := first+12
    let candidate := first+24
    1≤first → first≤12 → (previous≤24 ∧ 24<candidate ∧ candidate≤36 ∧ (previous=24 ↔ candidate=36)) := by
  dsimp only
  grind

--@ 732 33851 | 州库持有转作普通收入的六年从实际收款计，满后主张仍可支付；低于五十美元可走另一路 | 固定实际收款时点、足额证明及合法权利，无重复支付，比较完整月且排除恰满六年瞬间，金额美分，普通收入利用仍属裁量
theorem claimFromTransfer (remit now cents : Nat) :
    let general := remit+72<now
    let simplified := cents<5000
    remit>0 → (72<now ∧ ¬general ∧ simplified ↔ 73≤now ∧ now≤remit+72 ∧ cents≤4999) := by
  dsimp only
  grind

--@ 733 | 正式释放时个人和储蓄合起来不足五十才进补贴裁量，事后到款扣回不得超已发额的比较 | 只取一次补贴且后到款足额，按已发金额一次扣回或不扣；不从文义推补贴必补足
theorem forwarding (personal savings grant incoming : Nat) (deduct : Bool) :
    let trigger := personal+savings<50
    let net := if deduct then incoming-grant else incoming
    grant≤incoming → grant>0 → (trigger ∧ net<incoming ↔ personal+savings≤49 ∧ deduct = true) := by
  dsimp only
  grind

--@ 737 735 | 月报及机构必要程序不能用部门整体监督替代，漏一环即可分开 | 部门负责人已实施监督，固定该机构确需程序，司库应按月提交报告，比较同年十二个不同月份
theorem implementationScope (months : Nat) (supervised localPolicy : Bool) :
    let fulfilled := supervised = true ∧ localPolicy = true ∧ months=12
    months≤12 → supervised = true → (¬fulfilled ↔ localPolicy = false ∨ months≤11) := by
  dsimp only
  grind

--@ 730 731 | 法院明令与纪律赔偿能动用的余额不同，差异仅在未请求获准动用储蓄且个人余额不足、合计足够的区间 | 同额两类命令。request表示请求且程序获准使用全部可用储蓄；排纪律减免和其他授权，法院款无须本人同意，不推实际提款
theorem disciplinaryOrCourt (personal savings due : Nat) (request : Bool) :
    let disciplinary := due≤personal ∨ request = true ∧ due≤personal+savings
    let judicial := due≤personal+savings
    judicial ∧ ¬disciplinary ↔ request = false ∧ personal<due ∧ due-personal≤savings := by
  dsimp only
  grind

--@ 734 735 736 | 司库更替触发审计，月报在先不免账户变动核对与应请求出具个人储蓄双余额 | 本月月报已交，账户活跃，限一账户一变动，核对系统与现金簿，审计人系部门支持服务
theorem eventAudit (changed audited movement reconciled requested statement : Bool) :
    let readiness := (changed = true → audited = true) ∧ (movement = true → reconciled = true) ∧ (requested = true → statement = true)
    ¬readiness ↔ (changed = true ∧ audited = false) ∨ (movement = true ∧ reconciled = false) ∨ requested = true ∧ statement = false := by
  dsimp only
  grind

--@ 955 | 同一存续刑在一般监狱与治疗中心的适用差集由判刑州决定 | 同一非雇员，分别对州县联邦监狱在服刑者和 Bridgewater 中心居民作位置反事实，刑事定罪且无其他在服刑期
theorem residentCoverage (live mass : Bool) :
    let ordinary := live = true ∧ mass = true
    let resident := live = true
    ((ordinary ↔ resident) ↔ (live = false ∨ mass = true)) ∧ (resident ∧ ¬ordinary ↔ live = true ∧ mass = false) := by
  dsimp only
  cases live <;> cases mass <;> decide

--@ 965 982 1031 | 三项紧急暂停各自严格超过四十八小时才需署长批准，合计时数不是检验量 | 同一州机构三项独立暂停各有规定授权人判断且授权，时数取整，不分割同一持续暂停
theorem separateSuspensions (release furlough work : Nat) :
    let need := 48 < release ∨ 48 < furlough ∨ 48 < work
    ((¬need ∧ 144 ≤ release+furlough+work) ↔ release=48 ∧ furlough=48 ∧ work=48) ∧ (144 < release+furlough+work → need) := by
  dsimp only
  omega

--@ 966 967 | 同一主管年度监督审查与院长实施、备忘录送达两个受件单位均须分别落实 | 既定年度，主管已审议并列明建议，院长实施含必要规程，副本须给中央档案
theorem annualMonitor (oversight institution memo copy : Bool) :
    let gate := oversight = true ∧ institution = true
    let report := memo = true ∧ copy = true
    oversight = true → memo = true → (¬(gate ∧ report) ↔ institution = false ∨ copy = false) := by
  dsimp only
  grind

--@ 1029 1030 | 研究处年度统计中比较义务与院长尽可能分享的条件相互独立 | 已有基础统计，年度比较相关性与分享可行性外给，限本次可分享的报告，非公众当然取得权
theorem shareReport (relevant possible compared shared : Bool) :
    let analysisOK := relevant = true → compared = true
    let releaseOK := possible = true → shared = true
    compared = false → shared = false → ((analysisOK ∧ ¬releaseOK ↔ relevant = false ∧ possible = true) ∧ (releaseOK ∧ ¬analysisOK ↔ relevant = true ∧ possible = false)) := by
  dsimp only
  grind

--@ 1032 1051 | 同院长实施两项释放方案，工作释放另有必要规程条件，教育培训另有监测要求 | 工作释放已按临床与重返部门指引实施，教育培训当地已实施，部门指派人员履行另计
theorem directedPrograms (needed procedures observing department : Bool) :
    let work := needed = true → procedures = true
    let training := observing = true ∧ department = true
    ¬work ∧ training ↔ needed = true ∧ procedures = false ∧ observing = true ∧ department = true := by
  dsimp only
  grind

--@ 1015 1039 1050 | 工作释放规章员工与馆藏检查通过，仍可能遗漏教育培训规章在押者可访问性及公共事务主任答复 | 两套中央和院长档案已存，员工均可查，同一馆藏状态，申请针对教育培训运行。本题不推公开范围
theorem threeAccessPaths (shelves inmate request answered : Bool) :
    let work := shelves = true
    let education := shelves = true ∧ inmate = true
    let publicReply := request = true → answered = true
    work ∧ ¬education ∧ ¬publicReply ↔ shelves = true ∧ inmate = false ∧ request = true ∧ answered = false := by
  dsimp only
  grind

--@ 821 840 852 | 两类安置规章已分别向公众提供，仍不能替代医院患者法律图书馆及院内文件留备 | 限制性住房、安全治疗两章各机构均已存有副本，部门中央档案齐，医院章员工可查
theorem patientAccess (restrictPub securePub patient ward : Bool) :
    let publicCopies := restrictPub = true ∧ securePub = true
    let hospital := patient = true ∧ ward = true
    ward = true → (publicCopies ∧ ¬hospital ↔ restrictPub = true ∧ securePub = true ∧ patient = false) := by
  dsimp only
  grind

--@ 832 859 | 无安全治疗单元可免对应院长分支，仍须符合限制性住房指令 | 同一受两章相关条款约束的机构，监狱部门副署长两项职责均履行，院内执行监测合为一个输入
theorem localMonitoring (unit complied monitor : Bool) :
    let special := unit = true → monitor = true
    monitor = false → (special ∧ complied = false ↔ unit = false ∧ complied = false) := by
  dsimp only
  grind

--@ 1073 1080 1081 | 项目运行细节监督和必要指引随院内项目存在而触发，生效日起年度审查不以本机构办项目为条件 | 部门所属院内在押者，首完整年度，审查合并代表有权人审毕并送交所需材料
theorem avocationYear (inside program supervised guide annual : Bool) :
    let institution := inside = true ∧ program = true → supervised = true ∧ guide = true
    inside = true → supervised = false → (institution ∧ annual = false ↔ program = false ∧ annual = false) := by
  dsimp only
  grind

--@ 7985 | 大鳕和市售鳕两个区间，含上界解释重合点恰为十磅，若市售取严格上界则消除 | 按固定分级表，仅鳕鱼，正半磅单位；to 的两种取值并列，不推实际双重定级
theorem codBoundary (units : Nat) :
    let large := 20 ≤ units ∧ units ≤ 50
    let market := 5 < units ∧ units ≤ 20
    let strict := 5 < units ∧ units < 20
    (large ∧ market ↔ units=20) ∧ ¬(large ∧ strict) ∧ (market ∧ ¬strict ↔ units=20) := by
  dsimp only
  grind

--@ 8007 | 州内转售且属法定退还车辆才列季度清单，漏新买主地址不能由登记号补足 | 经销商其他要求字段齐，前手姓名、VIN已核，单车已提供记录；仅11.21首句，不延及混入的11.22
theorem dealerQuarter (returned resale address plate : Bool) :
    let due := returned = true ∧ resale = true
    let complete := address = true ∧ plate = true
    plate = true → (due ∧ ¬complete ↔ address = false ∧ returned = true ∧ resale = true) := by
  dsimp only
  grind

--@ 8079 | 两种基底冻结点上限造成十二个整度的单边差集 | 固定规范试验下以零下整华氏度正数表示，仅比较文本冻结点条件，非产品或安全判断
theorem coolingCut (below : Nat) :
    let meth := 46 ≤ below
    let eth := 34 ≤ below
    (eth ∧ ¬meth ↔ 34 ≤ below ∧ below ≤ 45) ∧ (meth → eth) ∧ (45-34+1=12) := by
  dsimp only
  grind

--@ 8080 | 表中上限与更严外部上限择严，只有更严格者才造成通过表格但仍超标 | 同一含硫项目同单位均为最高值，排DEP设备例外与其他特别许可，不估实际限值
theorem sulfurOverlay (table external value : Nat) :
    let controlling := if external < table then external else table
    (value ≤ table ∧ controlling < value ↔ external < value ∧ value ≤ table) ∧ (table ≤ external → controlling=table) := by
  dsimp only
  grind

--@ 8184 | 船供酒业特别规章不取代购售存运的一般酒法；单项适用即可产生遗漏 | 仅检验已识别的相关一般法，otherRule 含其余相关要求，所有特别条件满足，不扩张至无关行业
theorem shipGeneralRules (sales transport saleOK transportOK otherRule : Bool) :
    let combined := (sales = true → saleOK = true) ∧ (transport = true → transportOK = true) ∧ otherRule = true
    otherRule = true → (¬combined ↔ sales = true ∧ saleOK = false ∨ transport = true ∧ transportOK = false) := by
  dsimp only
  grind

--@ 8224 8230 | 调查职责下单个申请人不能仅因使用复数被漏掉；数量变化不改变非空判断 | 205 CMR 105.01(5)其余属人事项已定，仅按102.04缺省数量解释，对照假想只处理复数，排特别声明和明显相反上下文
theorem commonPlural (count : Nat) (override : Bool) :
    let inclusive := override = false ∧ count ≥ 1
    let narrow := override = false ∧ count ≥ 2
    inclusive ∧ ¬narrow ↔ override = false ∧ count=1 := by
  dsimp only
  grind

--@ 8244 | 咨询服务与咨询裁定各有依据，任一路有基础仍须区分裁量行使 | 固定选择单一路径或不行使，仅检列明路径，未将选择权写成申请人的当然请求权
theorem advisoryChoice (service ruling selected exercise : Bool) :
    let supported := if selected then ruling = true else service = true
    let performed := exercise = true ∧ supported
    (service = true ∨ ruling = true) ∧ ¬performed ↔ (service = true ∨ ruling = true) ∧ (exercise = false ∨ selected = true ∧ ruling = false ∨ selected = false ∧ service = false) := by
  dsimp only
  grind

--@ 8256 | 奖金支出权重三十与比赛日权重十相抵，局部分值不变当且仅当份额反向三倍变化 | 仅固定分配表前两项，份额按同一万分单位且分母非零，申报宣誓完成，排其他分项变化与最终裁量
theorem purseOffset (purse days delta loss : Nat) :
    let prior := 30*purse+10*days
    let revised := 30*(purse+delta)+10*(days-loss)
    loss ≤ days → purse+delta ≤ 10000 → days ≤ 10000 → (prior=revised ↔ loss=3*delta) := by
  dsimp only
  grind

--@ 8994 | 开池时超过四而不超过五个投注利益，恰逢可禁show而不在place可禁条件、同时必禁Twin Trifecta | 同一场次已排定起跑，协会采用一致门槛，委员无另定，仅检数值授权与义务触发，不推裁量已行使
theorem contestWindows (count : Nat) :
    let showMay := count ≤ 5
    let placeMay := count ≤ 4
    let twinMust := count ≤ 5
    (showMay ∧ ¬placeMay ∧ twinMust ↔ count=5) ∧ (6≤count → ¬twinMust) := by
  dsimp only
  grind

--@ 9361 | 书面签名材料及安全与目的两项均通过仍不免执照或许可证 | 属负担过重申请，信息齐，未把申请写成听证权或当然准许。本题取已给予变通且条件已履行
theorem varianceLimit (signed safe purpose required hasPermit : Bool) :
    let application := signed = true ∧ safe = true ∧ purpose = true
    let independent := required = true → hasPermit = true
    application ∧ ¬independent ↔ signed = true ∧ safe = true ∧ purpose = true ∧ required = true ∧ hasPermit = false := by
  dsimp only
  grind

--@ 9118 9119 9120 | 基本层或附属设备费率规则引入联邦规范，另有法定听证时须并查州法和程序规则 | 仅限州厅有现行权限的麻州有线电视费率，排联邦竞争豁免；只测列举两类和依166A第15条实际举行的听证
theorem cableHearing (basic equipment hearing state procedure federal : Bool) :
    let listed := basic = true ∨ equipment = true
    let hearingOK := hearing = true → state = true ∧ procedure = true
    listed ∧ ¬(federal = true ∧ hearingOK) ↔ (basic = true ∨ equipment = true) ∧ (federal = false ∨ hearing = true ∧ (state = false ∨ procedure = false)) := by
  dsimp only
  grind

--@ 8230 8236 8237 8238 | 局已完成三方协调仍须按授权链分派主管；缺失授权仅影响由执行局长指挥的分支 | 各转引均适用的机构职责，三值各含法定协调内容，不代表每一案件都要三方加入。执行局长与主席路径二选一
theorem bureauCoordination (unit division liquor director delegated : Bool) :
    let coordination := unit = true ∧ division = true ∧ liquor = true
    let chain := director = false ∨ delegated = true
    let both := coordination ∧ chain
    coordination ∧ ¬both ↔ unit = true ∧ division = true ∧ liquor = true ∧ director = true ∧ delegated = false := by
  dsimp only
  grind

--@ 32349 9725 9883 | 法条药学博士、五年或等效的单项筛查与两规并用结果恰差两类人 | 同一CDTM药师，T为至迟2017年6月30日曾签相应协议，假定法条等效即药局认可的教育或住院培训，固定其他条件。本题对243资格句按五年实历
theorem dualThreshold (years : Nat) (doctor timely equivalent : Bool) :
    let statute := doctor = true ∨ 5 ≤ years ∨ equivalent = true
    let medicine := doctor = true ∨ 5 ≤ years
    let pharmacy := 5 ≤ years ∨ (doctor = true ∧ timely = true) ∨ equivalent = true
    (statute ∧ ¬(medicine ∧ pharmacy) ↔ years<5 ∧ (doctor = true ∧ timely = false ∧ equivalent = false ∨ doctor = false ∧ equivalent = true)) ∧ (medicine ∧ pharmacy ↔ 5 ≤ years ∨ doctor = true ∧ (timely = true ∨ equivalent = true)) := by
  dsimp only
  grind

--@ 9725 9883 | 将医学规章的五年解释为含药局认可等效，只在不足五年无博士但获等效认可时改变两规合取 | 只替换该短语读法，授权药师定义仍引药局要求，现实中能否作等效认定未假设普遍可行
theorem meaningOfExperience (years : Nat) (doctor timely equivalent : Bool) :
    let pharmacy := 5≤years ∨ (doctor = true ∧ timely = true) ∨ equivalent = true
    let strict := pharmacy ∧ (5≤years ∨ doctor = true)
    let inclusive := pharmacy ∧ (5≤years ∨ doctor = true ∨ equivalent = true)
    (strict → inclusive) ∧ (inclusive ∧ ¬strict ↔ years<5 ∧ doctor = false ∧ equivalent = true) := by
  dsimp only
  grind

--@ 9725 9882 | 社区药房协作管理须分查药师资格、场所与协议，患者十八岁才过该场所另列年龄线 | 固定本州与医师协作的社区零售药房，三类合规作为独立输入，患者有转诊同意；非社区场所不推论；16.01按列举事项，未擅改法条编号
theorem scopeForAdults (age : Nat) (qualified setting agreement : Bool) :
    let common := qualified = true ∧ setting = true ∧ agreement = true
    let community := common ∧ 18 ≤ age
    common ∧ ¬community ↔ qualified = true ∧ setting = true ∧ agreement = true ∧ age<18 := by
  dsimp only
  grind

--@ 9714 | 医学委员会期限仅因末日闭门而顺延，中间闭门日不能叠加 | 243 CMR 2.00期间，首日已经确定；gap为末日起到首次开门的日差，inside为期间内非末日闭门数，二者不重复
theorem calendarClosure (due gap inside filed : Nat) :
    let trueDue := due+gap
    let wrongDue := trueDue+inside
    (filed≤wrongDue ∧ ¬filed≤trueDue ↔ due+gap<filed ∧ filed≤due+gap+inside) ∧ (trueDue=wrongDue ↔ inside=0) := by
  dsimp only
  grind

--@ 9748 | 针灸强制报告定义中轻微行政或迟补记录原因，首次或第二次停权在任一月十个工作日即不再落该除外 | 仅停权或限权，序数从一，取最重月，排书面警告及其他特别规则；不从例外外推出必须报告
theorem minorSanction (nth maximum : Nat) (record minor : Bool) :
    let exempted := (record = true ∨ minor = true) ∧ nth≤2 ∧ maximum<10
    0<nth → ((record = true ∨ minor = true) → (¬exempted ↔ 3≤nth ∨ 10≤maximum)) := by
  dsimp only
  grind

--@ 9755 | 已用可复用针清洁并灭菌与一次性针妥弃不能互代 | 一次使用之后，仅看基本分流；固定获准方式，清洁须在灭菌前，不推任何再用权
theorem needleChoice (single discarded cleaned sterilized : Bool) :
    let required := if single then discarded = true else cleaned = true ∧ sterilized = true
    sterilized = true → discarded = false → (required ↔ single = false ∧ cleaned = true) := by
  dsimp only
  grind

--@ 9954 | 急诊条中禁止替代标记与两种库存互补，品牌和廉价互换品都在库时两个明列偏离路径均不触发 | 固定持药店许可、实际急诊、品牌处方，替代品须符合可互换名单；只算这两路径，不及通用名无指定厂商等情形
theorem replacementRoute (marked brand cheaper signed : Bool) :
    let switch := marked = true ∧ brand = false ∧ cheaper = true
    let original := marked = false ∧ cheaper = false ∧ brand = true
    let documentation := (switch ∨ original) ∧ signed = true
    (brand = true → cheaper = true → ¬(switch ∨ original)) ∧ (documentation ↔ signed = true ∧ (if marked then cheaper = true ∧ brand = false else brand = true ∧ cheaper = false)) := by
  dsimp only
  grind

--@ 9588 | 与遗体接触的床单彻底清洗与消毒均为再用必要条件 | 仅相关床品，检查必要条件，排其他材料及其他要求，不推两项后充分可用
theorem linenReuse (linen washed disinfected reused : Bool) :
    let screen := linen = true ∧ reused = true → washed = true ∧ disinfected = true
    washed = true → (¬screen ↔ linen = true ∧ reused = true ∧ disinfected = false) := by
  dsimp only
  grind

--@ 10177 | 环境卫生师处分授权的多数票与依法听证均独立，半数恰好不能代替多数 | 全员有效投票、无弃权及其他多数口径差异，已具实质法源，只论可处分前提
theorem majorityHearing (yes noVotes : Nat) (hearing : Bool) :
    let gate := hearing = true ∧ 2*yes>yes+noVotes
    let weak := hearing = true ∧ 2*yes≥yes+noVotes
    0<yes+noVotes → (weak ∧ ¬gate ↔ hearing = true ∧ yes=noVotes) := by
  dsimp only
  grind

--@ 10255 | 无现行社工资格而执业的转交与持证违规的处分职责不可混作同一条件 | 无执照和持现行执照两组，排豁免、过期及其他执照形态，处分按适当性，不保证结果
theorem referralAndDiscipline (licensed practicing statute rule : Bool) :
    let referral := practicing = true ∧ licensed = false
    let discipline := licensed = true ∧ (statute = true ∨ rule = true)
    ¬(referral ∧ discipline) ∧ (¬referral ∧ ¬discipline ↔ (licensed = true ∧ statute = false ∧ rule = false) ∨ (licensed = false ∧ practicing = false)) := by
  dsimp only
  grind

--@ 10304 | 两种督导均以持证后实务两年且信誉良好为界，按两年持证而无实务的筛法将误放 | 固定专业相匹配的委员会持牌听力学家或语言治疗师，连续执业完整年，暂停年只算持证不算实务
theorem supervisorAndUnits (elapsed pause : Nat) (good : Bool) :
    let nominal := good = true ∧ 2 ≤ elapsed
    let practice := good = true ∧ 2 ≤ elapsed-pause
    pause≤elapsed → (nominal ∧ ¬practice ↔ good = true ∧ 2≤elapsed ∧ elapsed < pause+2) := by
  dsimp only
  grind

--@ 10325 10342 | 呼吸治疗师不得以不知规章排除服务和继续教育双重要求 | 仅持牌人，实际知情与规范视为知悉分离，只核两项，不断言处分结果
theorem therapists (aware service education : Bool) :
    let duties := service = true ∧ education = true
    let mistaken := aware = true → duties
    mistaken ∧ ¬duties ↔ aware = false ∧ (service = false ∨ education = false) := by
  dsimp only
  grind

--@ 8598 8604 | 八月一日行政材料不足的进度风险与明知不提供文件可能制裁的条件各自单独成立 | 仅15.02誓证中列明表件，其他不合作事由均无。是否明知由委员会判断，排州内赛犬，不推拒发或吊销
theorem insufficientIsNotKnowing (sufficient requested omitted knowing : Bool) :
    let risk := sufficient = false
    let conduct := requested = true ∧ omitted = true ∧ knowing = true
    (risk ∧ ¬conduct ↔ sufficient = false ∧ (requested = false ∨ omitted = false ∨ knowing = false)) ∧ (conduct ∧ ¬risk ↔ sufficient = true ∧ requested = true ∧ omitted = true ∧ knowing = true) := by
  dsimp only
  grind

--@ 8605 | 正式决定前书面撤回，在已有相关听证请求或指令时须具正当理由认定与明准 | 一般赛事申请人或资格关联者，排本州赛犬；审批条件另计，15.09(2)自引按前段程序读
theorem withdrawalConsent (request direction approval cause : Bool) :
    let free := request = false ∧ direction = false
    let gate := free ∨ approval = true ∧ cause = true
    ¬gate ↔ (request = true ∨ direction = true) ∧ (approval = false ∨ cause = false) := by
  dsimp only
  grind

--@ 8629 8633 | 已有或拟建场所使市镇成东道地区，只有相邻身份不足以触发当地会议和两周送件 | 单一候选市镇，另一次反馈会已落实；未按218.05合并，送件给指定机关。只检该地要求，不推所有邻镇无参与权
theorem hostMeeting (lead : Nat) (present proposed held : Bool) :
    let host := present = true ∨ proposed = true
    let localDuty := host → held = true ∧ 14≤lead
    ¬localDuty ↔ (present = true ∨ proposed = true) ∧ (held = false ∨ lead≤13) := by
  dsimp only
  grind

--@ 8633 8634 | 可选择合并公众会议和赋某项零权重，均不排除明列财力因素仍应分析 | 限已进入实质评估，聚焦16.06(3)(a)，结合16.05(5)合会裁量；不把误指会议段落当作财力分析的替代
theorem evaluationWeight (merged appropriate examined zero : Bool) :
    let meeting := merged = true → appropriate = true
    let obligations := meeting ∧ examined = true
    let shortcut := meeting ∧ (examined = true ∨ zero = true)
    shortcut ∧ ¬obligations ↔ zero = true ∧ examined = false ∧ (merged = false ∨ appropriate = true) := by
  dsimp only
  grind

--@ 8634 8635 8636 | 实质评估后准许须说明理由，否决取决于申请人请求，延期暂不属该两分支 | 经行政完整和审理，延期有待分析事项，非延期才看批准输入。决议制作备案独立
theorem reasonsAfterDecision (postpone approve requested : Bool) :
    let filing := postpone = false
    let reasons := postpone = false ∧ (approve = true ∨ approve = false ∧ requested = true)
    (filing ∧ ¬reasons ↔ postpone = false ∧ approve = false ∧ requested = false) ∧ (reasons → filing) := by
  dsimp only
  grind

--@ 8636 8637 | 多数赞成即时场址批准仍不替代运营证，通知索取文件另有十日门槛 | 无另定生效，所有成员投票，已索件且按整日计；只排除本条明禁，不推齐证即能经营
theorem operationNotSite (yes noVotes elapsed : Nat) (certificate : Bool) :
    let effective := yes>noVotes
    let blocked := effective ∧ certificate = false
    let timely := elapsed≤10
    effective → (¬blocked ∧ ¬timely ↔ certificate = true ∧ elapsed>10) := by
  dsimp only
  grind

--@ 8630 8632 8638 | 拟建总成本不等于审查成本，获准顾问费用入账突破二万五后才有追加门槛 | 固定已报项目成本，原费缴足，顾问经授权且属本次可计审查，不重复计调查偿付，整美元，自不足通知计日
theorem consultantDeficit (construction base consultant paid days : Nat) :
    let shortfall := base+consultant-25000
    let fail := 0<shortfall ∧ (30<days ∨ paid<shortfall)
    25000<construction → base≤25000 → (fail ↔ 25000<base+consultant ∧ (30<days ∨ paid+25000<base+consultant)) := by
  dsimp only
  grind

--@ 8639 | 已披露并获准的相同要素限制无理扣押批准，但未要求无条件立即核准 | 只按16.11先前依法审批和一致事实，是否无理由外给，仅核本款禁止
theorem consistentElements (disclosed approved consistent withheld rational : Bool) :
    let ban := disclosed = true ∧ approved = true ∧ consistent = true
    let breach := ban ∧ withheld = true ∧ rational = false
    withheld = true → approved = true → (¬breach ↔ disclosed = false ∨ consistent = false ∨ rational = true) := by
  dsimp only
  grind

--@ 8663 8664 | 申请资格三种路径任选且已付初始费才落局长赞成建议，不能把获体育牌照与资格认定合并成双重要求 | 已有效提交，付费按所需一百万全额，建议后委员会仍须决定，非自动发牌
theorem temporaryAdvice (deemed awarded leave paid : Bool) :
    let eligible := deemed = true ∨ awarded = true ∨ leave = true
    let recommend := eligible ∧ paid = true
    let strict := ((deemed = true ∧ awarded = true) ∨ leave = true) ∧ paid = true
    recommend ∧ ¬strict ↔ paid = true ∧ leave = false ∧ deemed≠awarded := by
  dsimp only
  grind

--@ 8666 | 第一二四五次续期请求准许的十至十一月窗口与第三次最迟三个月没有重合，缺费独立触发不妨再申的拒绝 | 只取对应月份周年当日，未获延期或补正。仅核提交时点与费用，不替代准许裁量
theorem timingRenewal (month : Nat) (third paid : Bool) :
    let ordinary := 10≤month ∧ month≤11
    let early := month≤3
    let window := if third then early else ordinary
    let feeDenial := paid = false
    ¬(ordinary ∧ early) ∧ (window ∧ feeDenial ∧ 3<month ↔ third = false ∧ paid = false ∧ (month=10 ∨ month=11)) := by
  dsimp only
  grind

--@ 8597 8600 | 资格关联者潜在不适格通知发出后至最终认定前，内部复核申请不自行消除迅速撤离职务要求 | 局已作合理原因通知，现任未获中止令，资格者或申请人提出内部申请，复核不当作最终认定。排州内赛犬
theorem qualifierRemoval (notified finalDay now : Nat) (qualifier review : Bool) :
    let due := qualifier = true ∧ notified ≤ now ∧ now < finalDay
    let mistaken := due ∧ review = false
    notified < finalDay → (due ∧ ¬mistaken ↔ qualifier = true ∧ review = true ∧ notified ≤ now ∧ now+1≤finalDay) := by
  dsimp only
  grind

--@ 9072 9075 9076 | 寄件与部门收件横跨三十日边界时须查提早生效请求，顾客涨价提前通知仍可独立满足 | 受管普通承运人零售价上调，收件定申报日，假设申请缩短且获准与否另定。书面通知方式有效并附本，不计末日特殊规则
theorem acceleratedTariff (sent received notice effective : Nat) :
    let expedited := effective < received+30
    let customers := notice+30 ≤ effective
    sent≤received → received≤effective → (sent+30≤effective ∧ expedited ∧ customers ↔ sent+30≤effective ∧ effective<received+30 ∧ notice≤effective-30) := by
  dsimp only
  grind

--@ 9760 9761 | 注册护士符合委托相关教育经历及转引规则，也不解除对本人护理品质的最终责任 | 已获批准院校毕业且现持注册护士证，委托事项合适，3.05完整审查外给；不把本人品质责任外推为他人过错归责
theorem nurseDelegation (current trained standards delegates accepts : Bool) :
    let eligible := current = true ∧ trained = true ∧ standards = true
    let retained := current = true → accepts = true
    eligible ∧ delegates = true ∧ ¬retained ↔ current = true ∧ trained = true ∧ standards = true ∧ delegates = true ∧ accepts = false := by
  dsimp only
  grind

--@ 9689 9690 | 卫生官条中男性代词不排除另一性别，漏查预算程序在两性同样可见 | 只按规则用语的两性读法，固定卫生官已履行管理和评估，其余当地职责不展开
theorem inclusiveOfficer (masculine plans budget directs : Bool) :
    let included := masculine = true ∨ masculine = false
    let gap := included ∧ ¬(plans = true ∧ budget = true ∧ directs = true)
    plans = true → directs = true → (gap ↔ budget = false) := by
  dsimp only
  grind

--@ 9723 | 督导书面指引两年审签与委员会索取既往审查文件不是同一事项，前者合规仍可能有纪律事由 | 只按固定版本适用督导及书面指引的APRN关系，不推及独立执业者，无豁免。委员会已索取实际审查文件，不等于作出处分
theorem supervisingFiles (year : Nat) (filed reviewed executed produced : Bool) :
    let guidelines := year≤2 ∧ filed = true ∧ reviewed = true ∧ executed = true
    let ground := produced = false
    year=2 → reviewed = true → (guidelines ∧ ground ↔ filed = true ∧ executed = true ∧ produced = false) := by
  dsimp only
  grind

--@ 10065 32202 | 学校认证触发批准证书义务，若实际书面拒绝并被及时呈请复审，通知后三十日经过不足以使拒绝生效 | 指定认证是否满足外给，不自行订正机构名称。即使应发而实际被拒也可分别测试。书面通知日起，适格学校向Suffolk高院依法提出，排特殊时限
theorem approvalReview (petition elapsed : Nat) (accredited refused decree : Bool) :
    let certificate := accredited = true
    let contested := petition≤30
    let bar := refused = true ∧ (elapsed<30 ∨ contested ∧ decree = false)
    petition≤elapsed → 30<elapsed → (certificate ∧ bar ↔ accredited = true ∧ refused = true ∧ petition≤30 ∧ decree = false) := by
  dsimp only
  grind

--@ 10038 10057 | 足医无实际知悉不消灭推定通知，制定照护标准则限有需要 | 固定州内足医，应否制定由需要判断外给；预期遵行与可处分性另计
theorem podiatryNotice (podiatrist read needed made : Bool) :
    let presumed := podiatrist = true
    let rulemaking := needed = true → made = true
    let divergence := presumed ∧ read = false ∧ ¬rulemaking
    divergence ↔ podiatrist = true ∧ read = false ∧ needed = true ∧ made = false := by
  dsimp only
  grind

--@ 10246 10255 | 持证社工须入名册，继续教育只在续证环节作为这里的门槛，录入不能抵扣 | 只取在册现行持照且非例外、无按比例减免的个人，达标为获批项目和学时综合输入
theorem educationAndRoster (current renew listed education : Bool) :
    let roster := current = true → listed = true
    let renewal := current = true ∧ renew = true → education = true
    roster ∧ ¬renewal ↔ current = true ∧ renew = true ∧ listed = true ∧ education = false := by
  dsimp only
  grind

--@ 10364 10365 | 行为已属可处分事由，仍要分辨第163至172条许可持有人与其他人 | 固定精神健康及人类服务专业委员会，单一证照按法律依据编号互斥，仅处分对象门槛，不推必处分
theorem licenseeConduct (basis : Nat) (issued misconduct : Bool) :
    let licensee := issued = true ∧ 163≤basis ∧ basis≤172
    let gate := licensee ∧ misconduct = true
    issued = true → misconduct = true → (¬gate ↔ basis≤162 ∨ 173≤basis) := by
  dsimp only
  grind

--@ 10376 10380 10390 | 医师助理的执照续期规则与工作设置的非穷尽列举分开，合格者不会仅因设置未列而被本章默示禁止 | 实际已合法完成续证，仍满足执业和监督实质边界，其他明文禁令作独立输入。未列也不代表获授权
theorem omittedPractice (renewed practice listed prohibition : Bool) :
    let clear := renewed = true ∧ practice = true ∧ prohibition = false
    let exhaustive := clear ∧ listed = true
    clear ∧ ¬exhaustive ↔ renewed = true ∧ practice = true ∧ listed = false ∧ prohibition = false := by
  dsimp only
  grind

--@ 10603 10619 10621 | 社区卫生工作者行为准则通过仍可能遗漏委员会通告和政策，职员受权调查与启动正式投诉另计 | 已获该局认证，法条、规章和规则齐，职员以局名义且其他程序成立；不推未守通告必构成处分事由
theorem workerAdvisories (certified conduct advisories policies staff : Bool) :
    let duty := certified = true ∧ conduct = true
    let incomplete := duty ∧ (advisories = false ∨ policies = false)
    let investigation := staff = true ∧ certified = true
    incomplete ∧ investigation ↔ certified = true ∧ staff = true ∧ conduct = true ∧ ¬(advisories = true ∧ policies = true) := by
  dsimp only
  grind

--@ 10410 10514 | 两专业纪律后复证各有一般指引与个别合意途径，缺指引时两案各需自己的个别依据 | 两案分别仅核程序依据来源，排委员会决定命令。不把一专业合意用于另一专业，也不等于当然复证
theorem pairedReinstatement (firstRule firstOrder secondRule secondOrder : Bool) :
    let firstPath := firstRule = true ∨ firstOrder = true
    let secondPath := secondRule = true ∨ secondOrder = true
    firstRule = false → secondRule = false → (firstPath ∧ secondPath ↔ firstOrder = true ∧ secondOrder = true) := by
  dsimp only
  grind

--@ 9072 9073 9074 | 传送函与说明合并或分送均可，提早生效另附费和理由，不能代替公司印制并提供查阅 | 固定提早请求，日期和标识齐。合并代表两函内容齐，否则分别核传送和说明；印制与办公室查阅合并为一输入
theorem filingAndPosting (combined sent explained grounds available : Bool) :
    let letters := combined = true ∨ sent = true ∧ explained = true
    let request := letters ∧ grounds = true
    request ∧ available = false ↔ grounds = true ∧ available = false ∧ (combined = true ∨ sent = true ∧ explained = true) := by
  dsimp only
  grind

--@ 9762 9763 | 实务护士资格与个别基础评估所需经验及教育不能互补，持证失效也不能由经验替代 | 考察本州批准项目毕业者持证与指派基础状态评估情况，其他监督和步骤已定，不推独立诊断
theorem practicalAssessment (graduate license educated experienced assigned : Bool) :
    let designation := graduate = true ∧ license = true
    let capacity := educated = true ∧ experienced = true
    let gap := assigned = true ∧ ¬(designation ∧ capacity)
    educated = true → graduate = true → (gap ↔ assigned = true ∧ (license = false ∨ experienced = false)) := by
  dsimp only
  grind

--@ 8952 28699 | 2010年起法定禁止优先于州内涉赌赛犬旧赛事条件，调旧表也不改变禁令 | 固定取2010至2026整年，本州按犬只速度或能力投注。未评无投注、异地赛或转播；不将旧规当现行许可
theorem localBan (year : Nat) (localMeet betting conditions : Bool) :
    let prohibited := 2010≤year ∧ localMeet = true ∧ betting = true
    let available := conditions = true ∧ ¬prohibited
    2010≤year → year<2027 → localMeet = true → betting = true → ¬available := by
  dsimp only
  grind

--@ 8310 8311 | 历史罚金四十八小时与十日申诉各计，第三日可出现申诉仍及时但付款已迟 | 历史12章，已自有权裁判受罚，无撤销、改判或法院命令，书面签名附理由，真实逾期停赛仍裁量
theorem penaltyAndAppeal (elapsedHours dayIndex : Nat) (filed : Bool) :
    let late := 48<elapsedHours
    let timely := dayIndex≤10 ∧ filed = true
    dayIndex=3 → elapsedHours=72 → filed = true → late ∧ timely := by
  dsimp only
  grind

--@ 8954 8952 | 历史裁判申诉十日与委员会终局决定通知收悉后三十日司法复审可出现累积逾三十日而均及时 | 限历史持证人，先申诉后收悉委员会终局通知，其他要求满足，起算差已含中间等待，本题不推现代程序
theorem reviewClock (appeal waitTime court : Nat) :
    let both := appeal≤10 ∧ court≤30
    let elapsed := appeal+waitTime+court
    both → (elapsed>waitTime+30 ↔ 30<appeal+court) ∧ (elapsed=waitTime+40 ↔ appeal=10 ∧ court=30) := by
  dsimp only
  grind

--@ 8966 8977 8954 | 历史业主及训练员等作为参与人受裁判决定约束，同时保留向委员会申诉的路径 | 本州历史获许可赛会，固定已受罚的牌照持有人，书面形式和时限具备。原决定尚未被另行变更，法院中止令另列
theorem appealWithoutStay (owner trainer employee pending courtOrder : Bool) :
    let covered := owner = true ∨ trainer = true ∨ employee = true
    let continuing := covered ∧ pending = true ∧ courtOrder = false
    pending = true → (covered ∧ ¬continuing ↔ covered ∧ courtOrder = true) := by
  dsimp only
  grind

--@ 8953 8961 8968 | 历史前一日抽签退赛，距开赛三十分钟不能替代距抽签三十分钟 | 历史奖金赛，已在开赛前一日安排抽签，秘书未另定，已由有权人提交，时间点按同一轴分钟
theorem declarationClock (filed draw race : Nat) :
    let declaration := filed+30≤draw
    let mistaken := filed+30≤race
    draw+30≤race → filed≤draw → (mistaken ∧ ¬declaration ↔ draw<filed+30) := by
  dsimp only
  grind

--@ 8955 8962 | 历史训练员兼业主报名，季注册及缴费可用犬舍名，但训练员本身持证仍须本名 | 历史业主有牌照、身份披露及注册手续其他条件齐，报名只取书面或电报立即书面确认
theorem tradeName (registered paid legalName written telegram : Bool) :
    let entry := registered = true ∧ paid = true ∧ (written = true ∨ telegram = true)
    let pairedOK := entry ∧ legalName = true
    entry ∧ ¬pairedOK ↔ registered = true ∧ paid = true ∧ legalName = false ∧ (written = true ∨ telegram = true) := by
  dsimp only
  grind

--@ 8956 8972 | 历史分代理任命须特别书面授权并立即书面通知两处，秘书收到与掌握违规后报告是两道要求 | 历史持牌代理，秘书已知须报告的相关违规。任命其他条件及报告方式齐，分别核验
theorem subagentNotices (authorization secretary commission reported : Bool) :
    let appointment := authorization = true ∧ secretary = true ∧ commission = true
    let duties := secretary = true ∧ reported = true
    duties → (¬appointment ↔ authorization = false ∨ commission = false) := by
  dsimp only
  grind

--@ 8957 8969 | 历史节目单的异地成绩例外须同时检查期限与两次成绩，两章形容词异读仅在两职权标签不同才有差 | 历史无足够本场成绩，recognized和qualified外给；两句按允许替代路径比较，不断言其法定内涵不同
theorem pastPerformance (age runs : Nat) (recognized qualified : Bool) :
    let first := age≤10 ∧ 2≤runs ∧ recognized = true
    let next := age≤10 ∧ 2≤runs ∧ qualified = true
    ¬(first ↔ next) ↔ age≤10 ∧ 2≤runs ∧ recognized≠qualified := by
  dsimp only
  grind

--@ 8958 8975 | 历史赛前封秤提前十至二十日与首赛前一小时称重，排定同一日不能替代两基准 | 历史正式训练在开赛前，按相同钟点整天，裁判未另要求封秤，称重按正好一小时前读，首赛距当日午夜至少一小时
theorem sealAndWeigh (lead gap minutes : Nat) :
    let span := lead+gap
    let sealedOK := 10≤lead ∧ lead≤20
    let weighing := minutes=60
    sealedOK ∧ weighing ↔ 10+gap≤span ∧ span≤20+gap ∧ minutes=60 := by
  dsimp only
  grind

--@ 8959 8964 8971 | 历史三名裁判与赛会人员名单提前期、涉违规犬只取消资格期间上限并查 | 历史赛会，裁判名单全列且一名已指定主持，已决定取消且按要求报告；不假定一定处分
theorem disqualificationPanel (panel lead duration ban : Nat) :
    let staffing := panel=3 ∧ 30≤lead
    let sanction := ban≤duration
    lead=30 → ban=duration+1 → (staffing ∧ ¬sanction ↔ panel=3) := by
  dsimp only
  grind

--@ 8960 | 历史并列首名可分奖金均分，不可分奖项无协议才需裁判在场抽签 | 限两人同列，钱总数按偶数，另有不可分奖杯，无其他参与人
theorem dividedPrizes (half amount : Nat) (agree judge : Bool) :
    let evenSplit := amount+amount=2*half
    let awardGate := agree = true ∨ judge = true
    evenSplit ∧ ¬awardGate ↔ amount=half ∧ agree = false ∧ judge = false := by
  dsimp only
  grind

--@ 8965 8970 8974 | 历史非训练赛由指定带领者引出、起箱装备和开门启动各自必须 | 已排除带领例外和特殊口套，设备符合其他要求，开门只核不得早于，不推实际起跑成绩
theorem launchSequence (start doors : Nat) (designated muzzle blanket : Bool) :
    let before := designated = true ∧ muzzle = true ∧ blanket = true
    let proper := before ∧ doors≤start
    before ∧ ¬proper ↔ designated = true ∧ muzzle = true ∧ blanket = true ∧ start<doors := by
  dsimp only
  grind

--@ 8967 8973 | 历史协会注册是报名训练前提，起跑另须确认身份并比对索引 | 历史训练赛，其他身份标记要求满足，单看这些必要条件
theorem entryCheck (registered confirmed matched : Bool) :
    let start := registered = true ∧ confirmed = true ∧ matched = true
    (start → registered = true) ∧ (registered = true ∧ ¬start ↔ registered = true ∧ (confirmed = false ∨ matched = false)) := by
  dsimp only
  grind

--@ 8976 | 历史公司人数上限与名册中任一人停权牵及全部公司所有犬只是不同层面 | 历史公司已有名册，均登记且受益；人数仅测业主发牌必要条件，不推超额时已发牌自动撤销
theorem corporationSpread (members suspended dogs : Nat) :
    let eligible := members≤10
    let affected := if 0<suspended then dogs else 0
    suspended≤members → dogs>0 → (eligible ∧ affected=dogs ↔ members≤10 ∧ 1≤suspended) := by
  dsimp only
  grind

--@ 8978 8979 | 历史未满十六岁不得在场内外受雇，训练员测试不及格请求重考与就业年龄分离 | 历史训练员申请，假定低于七十分为不及格，受雇范围限赛事场地附近。可重考不推合格或可雇
theorem ageAndRetest (age score : Nat) (request : Bool) :
    let barred := age<16
    let retake := score<70 ∧ request = true
    request = true → score<70 → (retake ∧ barred ↔ age≤15) := by
  dsimp only
  grind

--@ 8300 8304 | 历史运动区随时提供饮用水与器具每日清洗消毒相互独立 | 历史赛犬照护，固定日内无其他需要加频的情形，水碗仍须无异物
theorem drinkingWater (potable cleaned disinfected cleanBowl : Bool) :
    let water := potable = true
    let storage := cleaned = true ∧ disinfected = true ∧ cleanBowl = true
    disinfected = true → cleanBowl = true → (¬(water ↔ storage) ↔ potable≠cleaned) := by
  dsimp only
  grind

--@ 8301 8302 | 历史犬舍有灭火器不代替温度或烟雾警报和喷淋要求 | 2003年七月一日起禁赛前文本假设；属持牌者所有或合约园区，每栋至少一具有效灭火器，警报按二者可兼有或任一读
theorem fireProtection (buildings equipped : Nat) (smoke heat spray : Bool) :
    let alarms := smoke = true ∨ heat = true
    let compound := alarms ∧ spray = true
    let units := buildings=equipped
    0<buildings → units → (¬compound ↔ spray = false ∨ smoke = false ∧ heat = false) := by
  dsimp only
  grind

--@ 8303 8305 | 历史每箱单只、二十四小时至少五次出箱仍不保证每次放风全程有人看护 | 每次均在放风区，时间足够，按整次统计，箱体合规。一次遗漏即计该次未全程看护
theorem releaseAndTurnout (count exits attended : Nat) :
    let kennel := count≤1 ∧ exits≥5
    let watch := attended=exits
    attended≤exits → count=1 → (kennel ∧ ¬watch ↔ 5≤exits ∧ attended<exits) := by
  dsimp only
  grind

--@ 8306 8308 | 历史跑道均匀洒水和地下加热不能代替冷却区四处合格用水点 | 限历史赛场及其配套设施，只有配管且能降温清洁者计数，其他安全检查另计
theorem venueConditions (taps good : Nat) (heated uniformWater : Bool) :
    let track := heated = true ∧ uniformWater = true
    let paddock := good≥4
    good≤taps → (track ∧ taps≥4 ∧ ¬paddock ↔ heated = true ∧ uniformWater = true ∧ taps≥4 ∧ good≤3) := by
  dsimp only
  grind

--@ 8309 | 历史运输车辆属检查范围，发现病弱、照护不当或需纠正任一项即可进入复查裁量 | 固定赛犬运输车辆，已初查，无事前预告亦在范围。复查与移交求助另判
theorem inspectionRepeat (sick poorly measures notified : Bool) :
    let repeatGate := sick = true ∨ poorly = true ∨ measures = true
    let limited := repeatGate ∧ notified = true
    measures = false → (repeatGate ∧ ¬limited ↔ notified = false ∧ (sick = true ∨ poorly = true)) := by
  dsimp only
  grind

--@ 9042 9043 9044 | 历史出州参赛名册、犬舍标识簿、州处置记录有不同信息需求，单有姓名可过犬舍身份项但不能代替双耳编号 | 曾本州参赛且去外州参加真正锦标赛后已处置，州名册其他字段齐，登记姓名有效。只检指定栏位，不推现行跨州合法性
theorem recordsNotFungible (name leftEar rightEar location status : Bool) :
    let kennel := name = true ∨ leftEar = true ∧ rightEar = true
    let stakes := name = true ∧ location = true ∧ status = true
    let state := name = true ∧ leftEar = true ∧ rightEar = true
    kennel ∧ stakes ∧ ¬state ↔ name = true ∧ location = true ∧ status = true ∧ (leftEar = false ∨ rightEar = false) := by
  dsimp only
  grind

--@ 9039 9046 | 历史州内持牌人处置的人道要求与委员会保存处置资料七年按不同主体判断 | 固定有死亡处置记录，按完整周年，未满七年不得提前销毁；不推七年即准销毁或其他授权
theorem stateDuties (years : Nat) (license inState humane destroyed : Bool) :
    let handling := license = true ∧ inState = true → humane = true
    let archive := years<7 → destroyed = false
    license = true → inState = true → destroyed = true → (handling ∧ ¬archive ↔ humane = true ∧ years≤6) := by
  dsimp only
  grind

--@ 9041 9045 | 历史赛犬登记证明不能仅凭处置表送交而发还，签字者身份与指定代表见证不可互替 | 固定适用处置规则，训练员或犬舍经营者已交表，具结满足。只检业主训练员经营者三种签署路径和指定见证，不推满足即必发还
theorem dispositionWitness (owner trainer operator witnessed designated : Bool) :
    let signer := owner = true ∨ trainer = true ∨ operator = true
    let bar := ¬(signer ∧ witnessed = true ∧ designated = true)
    witnessed = true → (bar ↔ (owner = false ∧ trainer = false ∧ operator = false) ∨ designated = false) := by
  dsimp only
  grind

--@ 9047 9048 9049 | 历史州内训练赛伤情须由协会雇用兽医记录，检查员可见证，不能替代向委员会兽医送交 | 固定训练中发生，考察签署人是否为持牌协会雇用兽医，已具结，完整包括估计恢复期，送交须及时，不涉临床判断
theorem injurySubmission (employed complete sent commissionVet inspector : Bool) :
    let report := employed = true ∧ complete = true
    let witnessed := commissionVet = true ∨ inspector = true
    let filing := report ∧ witnessed ∧ sent = true
    commissionVet = false → (report ∧ witnessed ∧ ¬filing ↔ employed = true ∧ complete = true ∧ inspector = true ∧ sent = false) := by
  dsimp only
  grind

--@ 10140 10142 | 沿用旧表只认BEC，与过渡条允许新学科替换相比，新增者须三核心齐备、失去旧分且有替代分 | 2024年元旦有BEC学分，假设仍有效或在2025年六月三十日后失效。按同一观察点合法可用学分，核心含过渡替代，不推可同时报多科
theorem fourthSection (audit financial regulation lost replacement : Bool) :
    let core := audit = true ∧ financial = true ∧ regulation = true
    let oldTitle := core ∧ lost = false
    let transition := core ∧ (lost = false ∨ (lost = true ∧ replacement = true))
    (oldTitle → transition) ∧ (transition ∧ ¬oldTitle ↔ core ∧ lost = true ∧ replacement = true) := by
  dsimp only
  grind

--@ 10140 10142 | 旧第四科失效后的替代义务，任取两门都可能不选，但三门都不选不可行 | 固定旧三科均有有效对应、新制只取恰一门的最小满足组合，不假设额外报考许可。对照把逐门可省错误合成全部可省
theorem distinctDisciplineProjections (first second third : Bool) :
    let picks := fun a b c : Bool => (if a then 1 else 0)+(if b then 1 else 0)+(if c then 1 else 0)
    picks true false false=1 ∧ picks false true false=1 ∧ picks false false true=1 ∧ (picks first second third=1 → ¬(first = false ∧ second = false ∧ third = false)) := by
  dsimp only
  cases first <;> cases second <;> cases third <;> decide

--@ 9411 9431 9432 | 牙科、口腔卫生和助理执业的持证行为规范并不穷尽负责运营者的遵守义务 | 本州实际牙科业务，三类执业聚合为直接持证输入，运营者样本限业主或间接主管，其余方式排除，无豁免。只问覆盖，不推无证经营许可
theorem dentalOversight (licensed clinical owner director : Bool) :
    let professional := licensed = true ∧ clinical = true
    let operation := owner = true ∨ director = true
    operation ∧ ¬professional ↔ (owner = true ∨ director = true) ∧ (licensed = false ∨ clinical = false) := by
  dsimp only
  grind

--@ 9805 9807 | 全体执照护士属准则范围，具体知悉义务另有从事实践门槛 | 只有州局持证者，护士身份外给；仅检首句州法及相关联邦法认知，不推暂未执业免受所有纪律
theorem nursingKnowledge (licensed practicing state federal : Bool) :
    let scope := licensed = true
    let gap := scope ∧ practicing = true ∧ ¬(state = true ∧ federal = true)
    scope → state = true → (gap ↔ practicing = true ∧ federal = false) := by
  dsimp only
  grind

--@ 10656 10657 10660 | 自然疗法医师向长者事务机关与向本局报告有不同目的地和期限，执业权限限制上诉未决不延后三十日 | 同一医师同时具两独立申报事实，口头长者报告立即完成，书面按小时，机构已限制权限且正上诉，按日。只核时限与指定受件人
theorem reportDestinations (hours days : Nat) (agency board : Bool) :
    let elder := agency = true ∧ hours≤48
    let privileges := board = true ∧ days≤30
    hours≤48 → days≤30 → (¬(elder ∧ privileges) ↔ agency = false ∨ board = false) := by
  dsimp only
  grind

--@ 9809 9822 9824 9825 9826 | 持证养老院主管的行为准则、局职员调查授权与处分事由分开，口头资料亦可提交，违反局令独立于准则合规 | 固定本州实际执业的持牌主管，组织提出具体线索，调查身份看是否代表委员会，排其他处分事由。只核职员权限和处分事由，不推自动调查或必须处分
theorem administratorComplaints (licensed practice official oral written standards order : Bool) :
    let covered := licensed = true ∧ practice = true
    let submitted := oral = true ∨ written = true
    let inquiry := covered ∧ submitted ∧ official = true
    let grounds := standards = false ∨ order = false
    written = false → standards = true → (inquiry ∧ grounds ↔ licensed = true ∧ practice = true ∧ oral = true ∧ official = true ∧ order = false) := by
  dsimp only
  grind

--@ 1056 1057 | 州机构宗教规章适及员工与在押人，员工均可查仍不能替代各院长档案及各在押者图书馆副本 | 仅州惩教机构，部门中央档案已齐，副本两个输入各代表全部指定地点，不推个别持有副本权利
theorem custodyPolicies (staff inmate access archives shelves : Bool) :
    let affected := staff = true ∨ inmate = true
    let gap := affected ∧ ¬(access = true ∧ archives = true ∧ shelves = true)
    access = true → (gap ↔ (staff = true ∨ inmate = true) ∧ (archives = false ∨ shelves = false)) := by
  dsimp only
  grind

--@ 1259 1278 | 县羁押标准覆盖职权可委派，另雇人手以认为需要为条件，非委派前提 | 仅本组900至979章执行职权，县机构收押人员，其他人事法和实际授权另核
theorem countyDelegation (chapter : Nat) (county deemed : Bool) :
    let within := county = true ∧ 900≤chapter ∧ chapter≤979
    let employment := within ∧ deemed = true
    within ∧ ¬employment ↔ county = true ∧ 900≤chapter ∧ chapter<980 ∧ deemed = false := by
  dsimp only
  grind

--@ 777 780 782 | 部门审查委员会适用初次分类程序时，规章上网并不替代提前四十八小时书面通知或本人书面放弃 | 只取依法适用420.07下(c) Notice of Hearing的分类听证，排重分类特则和延期，记录已齐。互联网仅为规章取阅渠道，无强制数字送达推论
theorem classificationNotice (hours : Nat) (web written waiver library : Bool) :
    let access := web = true ∧ library = true
    let notice := waiver = true ∨ written = true ∧ 48≤hours
    access ∧ ¬notice ↔ web = true ∧ library = true ∧ waiver = false ∧ (written = false ∨ hours≤47) := by
  dsimp only
  grind

--@ 901 | 固定规则对应基础制裁仍可因加重或减轻情节调整，两类同时存在不承诺抵消 | 限定本章治疗中心纪律说明，只刻画可调整前提；不推实际制裁金额、方向和法定听证结论
theorem adjustableSanction (mitigation aggravation chosen : Bool) :
    let possible := mitigation = true ∨ aggravation = true
    let actual := possible ∧ chosen = true
    mitigation = true → aggravation = true → (possible ∧ ¬actual ↔ chosen = false) := by
  dsimp only
  grind

end MA.Rights69
#print axioms MA.Rights69.fundCoverage
#print axioms MA.Rights69.receiptHold
#print axioms MA.Rights69.unequalSavings
#print axioms MA.Rights69.activeInterest
#print axioms MA.Rights69.cashAndManual
#print axioms MA.Rights69.explicitAuthority
#print axioms MA.Rights69.groupDonation
#print axioms MA.Rights69.annualTransfer
#print axioms MA.Rights69.batchDelay
#print axioms MA.Rights69.claimFromTransfer
#print axioms MA.Rights69.forwarding
#print axioms MA.Rights69.implementationScope
#print axioms MA.Rights69.disciplinaryOrCourt
#print axioms MA.Rights69.eventAudit
#print axioms MA.Rights69.residentCoverage
#print axioms MA.Rights69.separateSuspensions
#print axioms MA.Rights69.annualMonitor
#print axioms MA.Rights69.shareReport
#print axioms MA.Rights69.directedPrograms
#print axioms MA.Rights69.threeAccessPaths
#print axioms MA.Rights69.patientAccess
#print axioms MA.Rights69.localMonitoring
#print axioms MA.Rights69.avocationYear
#print axioms MA.Rights69.codBoundary
#print axioms MA.Rights69.dealerQuarter
#print axioms MA.Rights69.coolingCut
#print axioms MA.Rights69.sulfurOverlay
#print axioms MA.Rights69.shipGeneralRules
#print axioms MA.Rights69.commonPlural
#print axioms MA.Rights69.advisoryChoice
#print axioms MA.Rights69.purseOffset
#print axioms MA.Rights69.contestWindows
#print axioms MA.Rights69.varianceLimit
#print axioms MA.Rights69.cableHearing
#print axioms MA.Rights69.bureauCoordination
#print axioms MA.Rights69.dualThreshold
#print axioms MA.Rights69.meaningOfExperience
#print axioms MA.Rights69.scopeForAdults
#print axioms MA.Rights69.calendarClosure
#print axioms MA.Rights69.minorSanction
#print axioms MA.Rights69.needleChoice
#print axioms MA.Rights69.replacementRoute
#print axioms MA.Rights69.linenReuse
#print axioms MA.Rights69.majorityHearing
#print axioms MA.Rights69.referralAndDiscipline
#print axioms MA.Rights69.supervisorAndUnits
#print axioms MA.Rights69.therapists
#print axioms MA.Rights69.insufficientIsNotKnowing
#print axioms MA.Rights69.withdrawalConsent
#print axioms MA.Rights69.hostMeeting
#print axioms MA.Rights69.evaluationWeight
#print axioms MA.Rights69.reasonsAfterDecision
#print axioms MA.Rights69.operationNotSite
#print axioms MA.Rights69.consultantDeficit
#print axioms MA.Rights69.consistentElements
#print axioms MA.Rights69.temporaryAdvice
#print axioms MA.Rights69.timingRenewal
#print axioms MA.Rights69.qualifierRemoval
#print axioms MA.Rights69.acceleratedTariff
#print axioms MA.Rights69.nurseDelegation
#print axioms MA.Rights69.inclusiveOfficer
#print axioms MA.Rights69.supervisingFiles
#print axioms MA.Rights69.approvalReview
#print axioms MA.Rights69.podiatryNotice
#print axioms MA.Rights69.educationAndRoster
#print axioms MA.Rights69.licenseeConduct
#print axioms MA.Rights69.omittedPractice
#print axioms MA.Rights69.workerAdvisories
#print axioms MA.Rights69.pairedReinstatement
#print axioms MA.Rights69.filingAndPosting
#print axioms MA.Rights69.practicalAssessment
#print axioms MA.Rights69.localBan
#print axioms MA.Rights69.penaltyAndAppeal
#print axioms MA.Rights69.reviewClock
#print axioms MA.Rights69.appealWithoutStay
#print axioms MA.Rights69.declarationClock
#print axioms MA.Rights69.tradeName
#print axioms MA.Rights69.subagentNotices
#print axioms MA.Rights69.pastPerformance
#print axioms MA.Rights69.sealAndWeigh
#print axioms MA.Rights69.disqualificationPanel
#print axioms MA.Rights69.dividedPrizes
#print axioms MA.Rights69.launchSequence
#print axioms MA.Rights69.entryCheck
#print axioms MA.Rights69.corporationSpread
#print axioms MA.Rights69.ageAndRetest
#print axioms MA.Rights69.drinkingWater
#print axioms MA.Rights69.fireProtection
#print axioms MA.Rights69.releaseAndTurnout
#print axioms MA.Rights69.venueConditions
#print axioms MA.Rights69.inspectionRepeat
#print axioms MA.Rights69.recordsNotFungible
#print axioms MA.Rights69.stateDuties
#print axioms MA.Rights69.dispositionWitness
#print axioms MA.Rights69.injurySubmission
#print axioms MA.Rights69.fourthSection
#print axioms MA.Rights69.distinctDisciplineProjections
#print axioms MA.Rights69.dentalOversight
#print axioms MA.Rights69.nursingKnowledge
#print axioms MA.Rights69.reportDestinations
#print axioms MA.Rights69.administratorComplaints
#print axioms MA.Rights69.custodyPolicies
#print axioms MA.Rights69.countyDelegation
#print axioms MA.Rights69.classificationNotice
#print axioms MA.Rights69.adjustableSanction
