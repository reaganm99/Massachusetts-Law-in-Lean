import Std
namespace MA.Procedure61

--@ 43235 43282 | 抚养令执行既免担保又锁定签令法院，普通超千元案仅投原法院仍缺担保 | c.208 §36A途径，另案为非例外私人原告诉因，法院要求额取最低，有效担保另含背书
theorem supportRoute (ask bond : Nat) (support issuer approved : Bool) :
    let ready := (support = true ∨ ask ≤ 1000 ∨ (250 ≤ bond ∧ approved = true)) ∧ (support = true → issuer = true)
    (ready ∧ issuer = false ↔ support = false ∧ issuer = false ∧ (ask ≤ 1000 ∨ (250 ≤ bond ∧ approved = true))) ∧
    (1000 < ask → bond < 250 → (ready ↔ support = true ∧ issuer = true)) := by
  dsimp only
  grind

--@ 43246 43259 | 同县受托人定初始地，不保证排除移送；一方在当地即封闭§3路径 | 高院开案使用，主当事人有合格异地法院，预审前被告动议且法院认定借此选地，无强制移送
theorem venueShift (allHere plHere dfHere device motion : Bool) :
    let first := allHere = true
    let move := first ∧ device = true ∧ motion = true ∧ plHere = false ∧ dfHere = false
    first ∧ ¬move ↔ allHere = true ∧ (device = false ∨ motion = false ∨ plHere = true ∨ dfHere = true) := by
  dsimp only
  grind

--@ 43270 43281 | 地区法院中专因受托人可定案地且一方动议可移送，同时本人离县至判决仍可免负担 | 有其他合格地区，排除c.218 §54，仅审两个独立法定条件
theorem districtVenue (back judgment : Nat) (sole motion absent : Bool) :
    let shift := sole = true ∧ motion = true
    let escape := absent = true ∧ ¬back < judgment
    (escape ∧ shift ↔ sole = true ∧ motion = true ∧ absent = true ∧ judgment ≤ back) ∧
    (back < judgment → ¬escape) := by
  dsimp only
  grind

--@ 43235 43283 43294 | 外州公司为雇员被传，负有支付工资义务的代理人路径不能免除本州营业地和规则审批期限 | 民诉4.2(c)普通送达非(f)，无§§38–39另途，以命令后司法计日
theorem employerAgent (day : Nat) (place pays order : Bool) :
    let serve := place = true ∧ pays = true ∧ order = true ∧ day ≤ 30
    (pays = true ∧ ¬serve ↔ pays = true ∧ (place = false ∨ order = false ∨ day > 30)) := by
  dsimp only
  grind

--@ 43305 43316 43321 | 正确列明合伙且一人收件虽足，晚于被告诉讼送达仍触发再送；全解除后不阻已送达案继续 | 一名合伙人确收，比较已具备继续诉讼的§9前提与再送义务
theorem repeatedService (defDay firmDay : Nat) (named servedAgain defendantServed allReleased : Bool) :
    let needs := defendantServed = true ∧ defDay < firmDay
    let pass := named = true ∧ (needs → servedAgain = true)
    let proceed := defendantServed = true ∧ allReleased = true
    (proceed ∧ named = true ∧ ¬pass ↔ defendantServed = true ∧ allReleased = true ∧ named = true ∧ defDay < firmDay ∧ servedAgain = false) := by
  dsimp only
  grind

--@ 43236 43237 43238 | 答复首份传票和回答书面问询同日提交时，七日窗是否更紧恰由两起点相距十三日决定 | §§10–12，均签名，原答宣誓或具伪证罚声明，问询已宣誓，无法院改期；固定计日无假日修正
theorem disclosureClocks (notice filed : Nat) (oath perjury : Bool) :
    let ok := filed ≤ 20 ∧ (oath = true ∨ perjury = true) ∧ filed ≤ notice+7
    (ok ↔ (oath = true ∨ perjury = true) ∧ filed ≤ min 20 (notice+7)) ∧
    (notice+7 < 20 ↔ notice < 13) := by
  dsimp only
  grind

--@ 43239 43240 | 主张手中无财产并请法院判定的受托人，可提交宣誓说明与法定解除条件可重合 | §§13、14，认可有财产与空手互斥，原告不问或经问证实两个解除路径
theorem emptyStatement (holds requests declines verified : Bool) :
    let write := holds = true ∨ requests = true
    let release := holds = false ∧ (declines = true ∨ verified = true)
    (write ∧ release ↔ holds = false ∧ requests = true ∧ (declines = true ∨ verified = true)) := by
  dsimp only
  grind

--@ 43241 43245 | 合资格公司代理人宣誓答复归入公司，不抹去明知且故意虚誓时的个人全额本息责任 | 仅合资格代理出面宣誓，胜诉判决金额与利息外给，不推定虚假
theorem officerLiability (principal interest : Nat) (appointed listed falseOath knowing willful : Bool) :
    let received := listed = true ∨ appointed = true
    let personal := if received ∧ falseOath = true ∧ knowing = true ∧ willful = true then principal+interest else 0
    principal < personal ↔ (listed = true ∨ appointed = true) ∧ falseOath = true ∧ knowing = true ∧ willful = true ∧ interest > 0 := by
  dsimp only
  grind

--@ 43242 43243 43263 | 双方与到场第三人可补未述未否的关键事实，陪审路径另要提交决定，未出庭仅有可发通知 | 就已具争议且有实质性的附加事实，法院指示证言方式外给；不推定通知已发
theorem additionalTrial (stated denied appears jury : Bool) :
    let original := stated = false ∧ denied = false
    let claimantJury := appears = true ∧ original ∧ jury = true
    (original ∧ ¬claimantJury ↔ stated = false ∧ denied = false ∧ (appears = false ∨ jury = false)) := by
  dsimp only
  grind

--@ 43244 43264 | 缺席判受托人且已按原执行令付款时，异议人只能追余额；足付后余量归零 | 经合法传唤怠于出庭答辩，已付仅取依法可扣财产，按非负余额表示
theorem defaultResidue (fund paid : Nat) (served neglected : Bool) :
    let cap := if served = true ∧ neglected = true then fund-paid else fund
    (cap < fund ↔ served = true ∧ neglected = true ∧ fund > 0 ∧ paid > 0) ∧
    (fund ≤ paid → served = true → neglected = true → cap = 0) := by
  dsimp only
  grind


--@ 43247 | 工资专户排除扣押与规避意图可罚并存，100与1000两端均可取，不排斥并处 | 仅法定列示刑事范围，监禁按正整数月，非工资账户假设普通可扣存款；不判定有罪
theorem payrollEvasion (fine months : Nat) (payroll intent : Bool) :
    let range := (fine = 0 ∨ (100 ≤ fine ∧ fine ≤ 1000)) ∧ months ≤ 3 ∧ 0 < fine+months
    let evasion := payroll = true ∧ intent = true ∧ range
    (evasion ∧ months = 3 ↔ payroll = true ∧ intent = true ∧ months = 3 ∧ (fine = 0 ∨ (100 ≤ fine ∧ fine ≤ 1000))) ∧
    (evasion → payroll ≠ false) := by
  dsimp only
  grind

--@ 43248 43250 | 工资豁免在已宣派破产分红前后仍可排除分红扣押，跨州追工资另须目的及双方受辖 | 同一原工资本受保护，居民债务人及其雇主受辖，§20A两种规避方式；§22取雇主破产分红，不将两阶段等同
theorem wageReach (exempt transfer suit intent jurisdiction declared : Bool) :
    let barred := (transfer = true ∨ suit = true) ∧ intent = true ∧ jurisdiction = true
    let dividend := declared = true ∧ exempt = false
    (¬dividend ∧ ¬barred ↔ (exempt = true ∨ declared = false) ∧ ((transfer = false ∧ suit = false) ∨ intent = false ∨ jurisdiction = false)) := by
  dsimp only
  grind

--@ 43251 43252 43262 | 接管人分配令已下、债权绝对但约定支付未到的扣押窗口非空，恰须令早于到期 | 仅在分配令后及合同有效债务，按事件序号，§32第四项排除附条件，非扶养执行
theorem notPayable (orderTime due : Nat) (absolute : Bool) :
    let possible := ∃ now : Nat, orderTime ≤ now ∧ now < due ∧ absolute = true
    possible ↔ orderTime < due ∧ absolute = true := by
  dsimp only
  constructor
  · rintro ⟨n,h1,h2,h3⟩; exact ⟨by omega,h3⟩
  · exact fun h => ⟨orderTime, Nat.le_refl _, h⟩

--@ 43253 43254 43255 | 对债权人无效的转让仍可涉扣，送达后知情前善意支付和可抵确定债权合计可耗尽余额 | 仅以无效转让作为判定路径且成立时已判受托，原告无需证明被告可诉；时间严格先后，排除未确定侵权抵销，不及其他第三人请求
theorem netCredit (assets debt paid service knowledge payment : Nat) (good voidTitle : Bool) :
    let credit := if service < payment ∧ payment < knowledge ∧ good = true then paid else 0
    let balance := if voidTitle = true then assets - debt - credit else 0
    balance = 0 ↔ voidTitle = false ∨ assets ≤ debt ∨ (service < payment ∧ payment < knowledge ∧ good = true ∧ assets ≤ debt+paid) := by
  dsimp only
  grind

--@ 43256 | 一周应付毛工资留存额为实际应付封顶的较大门槛，正余额必须同时超过两个最低工资的五十倍 | 普通有判决债，工资全欠；整数同单位以百分之一单位运算，排除扶养、养老金及另法上限
theorem wageCap (gross federal state : Nat) :
    let keep := min (100*gross) (max (85*gross) (5000*max federal state))
    (keep < 100*gross ↔ 50*federal < gross ∧ 50*state < gross) ∧
    (keep = 85*gross ↔ gross=0 ∨ 5000*max federal state ≤ 85*gross) := by
  dsimp only
  omega

--@ 43256 | 提高州最低时薪后留存额不变的三种且仅三种情形 | 保持毛工资与联邦数，单周非扶养，比较州法留存算式，分别为联邦覆盖、原已全保、85%覆盖新门槛
theorem rateInvariance (gross fed old newRate : Nat) (h : old < newRate) :
    let f := fun n : Nat => min (100*gross) (max (85*gross) (5000*max fed n))
    f old = f newRate ↔ newRate ≤ fed ∨ gross ≤ 50*max fed old ∨ 5000*newRate ≤ 85*gross := by
  dsimp only
  omega

--@ 43256 43262 43282 | 同一合格扶养执行同时排除通常留存和判后工资许可段，仍由签令法院且转联邦限额 | 仅§36A，普通取已满足非豁免工资及授权审批的假设，普通书面通知可由裁判缩免
theorem supportExclusion (days : Nat) (support issuer waiver : Bool) :
    let ordinaryNotice := 10 ≤ days ∨ waiver = true
    let passes := if support = true then issuer = true else ordinaryNotice
    let stateReserve := support = false
    (passes ∧ ¬stateReserve ∧ ¬ordinaryNotice ↔ support = true ∧ issuer = true ∧ days < 10 ∧ waiver = false) := by
  dsimp only
  grind

--@ 43257 | 两个账户逐户封顶会超出同一人的同时总额，恰在两户均有钱且总和超2500 | 同一自然人每户一次，州内合格机构，比较总量上界与孤立计算，不推定首答即掌握他行数据
theorem jointExemption (first second : Nat) :
    let separate := min 2500 first + min 2500 second
    let total := min 2500 (first+second)
    (separate > total ↔ 0 < first ∧ 0 < second ∧ first+second > 2500) ∧
    separate ≤ total+2500 := by
  dsimp only
  omega

--@ 43257 43261 | 银行即使可申请进一步扣押，身份疑义下的赔偿担保仍为另一裁量 | 已被判受托的储蓄银行，额外扣押申请须认证记录及违规或耗用，免额是否耗用为外给事实
theorem bankRemedies (certified invalid used doubtful : Bool) :
    let more := certified = true ∧ (invalid = true ∨ used = true)
    let indemnity := doubtful = true
    (indemnity ∧ ¬more ↔ doubtful = true ∧ (certified = false ∨ invalid = false ∧ used = false)) := by
  dsimp only
  grind

--@ 43258 | 工资扣押后判额恰等于要约也仅余立案和送达费用；超要约仍可能因缺席受限 | 有效要约，依法可计费用总量另给；条件达成只列两项
theorem offerLimit (offer award entry service more : Nat) (defaulted accepted : Bool) :
    let costs := entry+service+(if defaulted = true ∨ accepted = true ∨ ¬award>offer then 0 else more)
    (costs > entry+service ↔ more>0 ∧ award>offer ∧ accepted = false ∧ defaulted = false) := by
  dsimp only
  grind

--@ 43260 43256 | 全受保护周工资被故意违法拖延扣押时，协助路径也受申告及50元上限约束 | 非扶养，工资正且全欠，触发人或合法代诉投诉，故意目的已固定；限法定最高罚额
theorem unlawfulDelay (gross rate proposed : Nat) (direct aid complaint : Bool) :
    let applies := gross ≤ 50*rate ∧ (direct = true ∨ aid = true) ∧ complaint = true
    (applies ∧ ¬proposed ≤ 50 ↔ gross ≤ 50*rate ∧ (direct = true ∨ aid = true) ∧ complaint = true ∧ 50 < proposed) := by
  dsimp only
  grind


--@ 43265 43266 43267 43268 | 反诉同样区分原判前已被扣付和原判后仍受执行两条路径，前者冲减本金保留费用 | §38原告因反诉被传，§35准续定额，按原判前实际付款和是否留判分流，限定同一笔债
theorem counterclaimLedger (debt costs paid : Nat) (counter alreadyPaid continued executable : Bool) :
    let before := counter = true ∧ alreadyPaid = true
    let shield := counter = true ∧ continued = false ∧ executable = true
    let due := if before then costs+(debt-paid) else costs+debt
    (due < costs+debt ∧ shield ↔ counter = true ∧ alreadyPaid = true ∧ continued = false ∧ executable = true ∧ debt > 0 ∧ paid > 0) ∧ costs ≤ due := by
  dsimp only
  grind

--@ 43271 43272 43273 | 执行需求过三十日虽开放另行扣押，仍无第二扣押、被告未诉未领时有效替代需求仍可拘束 | 执行员未能在州内找到，住所留执行副本且签注指令，假设此前从无需求；§54另计
theorem lateDemand (days : Nat) (copySigned second sued delivered : Bool) :
    let openAgain := 30 < days
    let demand := copySigned = true ∧ (days ≤ 30 ∨ (second = false ∧ sued = false ∧ delivered = false))
    (openAgain ∧ demand ↔ days > 30 ∧ copySigned = true ∧ second = false ∧ sued = false ∧ delivered = false) := by
  dsimp only
  grind

--@ 43274 43275 | 仅被解除不挡同一请求，判受托且已交付或报账部分才获免 | 只测§§43–44的判断效力，互斥判决分类，财产可分割且无重算
theorem effectOfJudgment (held delivered accounted : Nat) (charged : Bool) :
    let exposed := if charged = true then held-(delivered+accounted) else held
    (exposed = 0 ↔ held = 0 ∨ charged = true ∧ held ≤ delivered+accounted) ∧
    (charged = false → exposed = held) := by
  dsimp only
  grind

--@ 43276 43280 | 执行不足再诉须过原判三十日，送达末端依原判日是否到期转为原判后两年或到期后一年 | 执行要求未满足，另无清偿；两周年与一周年按日历输入，不用固定365天近似
theorem servingWindow (file serve secondAnniv dueAnniv : Nat) (deferred : Bool) :
    let endTime := if deferred = true then dueAnniv else secondAnniv
    let good := 30 < file ∧ file ≤ serve ∧ serve ≤ endTime
    (good → 30 < endTime) ∧
    (good ∧ secondAnniv < serve ↔ deferred = true ∧ 30 < file ∧ file ≤ serve ∧ secondAnniv < serve ∧ serve ≤ dueAnniv) := by
  dsimp only
  grind

--@ 43277 43278 43279 | 再诉缺席时原答或受询使给付上限下降恰在余物不足；如出庭原受询者须另令方可再询 | §45再诉已有效送达，比较缺席与到庭答复两种分支，不推定法院下令
theorem secondAppearance (balance goods : Nat) (answered examined order : Bool) :
    let onDefault := if answered = true ∨ examined = true then min balance goods else balance
    let canExamine := examined = false ∨ order = true
    (onDefault < balance ∧ ¬canExamine ↔ goods < balance ∧ examined = true ∧ order = false) ∧
    (onDefault < balance ↔ goods < balance ∧ (answered = true ∨ examined = true)) := by
  dsimp only
  grind

--@ 43284 43285 43286 43287 | 判前或判后去世均有未付时转§45路径，判前遗产代表已到庭不再走§52缺席路线 | 个人名义被传，清偿前死亡，§51自愿或传唤后出庭，§53限定拒付；判前未自愿付款视作拒付的子集
theorem estateTransfer (death judgment satisfied : Nat) (appears refuses : Bool) :
    let bound := death < satisfied
    let before := bound ∧ death < judgment ∧ appears = false ∧ refuses = true
    let afterJ := bound ∧ judgment < death ∧ refuses = true
    (before ∨ afterJ) ↔ death < satisfied ∧ refuses = true ∧ death ≠ judgment ∧ (appears = false ∨ judgment < death) := by
  dsimp only
  grind

--@ 43288 43271 | 判后三十日届满已死亡可从委任日起重计，扩张段恰为原窗后且新窗内 | 执行已发，委任在死亡之后，死亡日指当日起已非在世；日历调整忽略
theorem estateDemand (dies appointment seek : Nat) :
    let standard := seek ≤ 30
    let byRep := dies ≤ 30 ∧ appointment ≤ seek ∧ seek ≤ appointment+30
    ((standard ∨ byRep) ∧ ¬standard ↔ dies ≤ 30 ∧ max 31 appointment ≤ seek ∧ seek ≤ appointment+30) := by
  dsimp only
  omega

--@ 43289 43290 | 受托遗产代表不得被直接执行自有财产，定额终判不付仍可走浪费遗产或管理担保救济 | 仅代表身份，替位权利以被告本可享有者为限，不扩张个人赔偿
theorem administratorJudgment (own unpaid fixed waste bond : Bool) :
    let direct := own = false
    let alternative := fixed = true ∧ unpaid = true ∧ (waste = true ∨ bond = true)
    (¬direct ∧ alternative ↔ own = true ∧ fixed = true ∧ unpaid = true ∧ ¬ (waste = false ∧ bond = false)) := by
  dsimp only
  grind

--@ 43291 43292 43293 | 特定动产合同到期原地交付时先判受托会改变可交付对象，估价裁量还要求申请及在诉 | 州内确定时间地点，判受托时按§57向执行人员交付足量，未先判时保留依约交付；仅§58诉中估价
theorem tenderClock (timeDue ruling : Nat) (asked pendingOriginal pendingSecond : Bool) :
    let contractual := ¬ruling < timeDue
    let officer := ruling < timeDue
    let valuation := asked = true ∧ (pendingOriginal = true ∨ pendingSecond = true)
    (¬(contractual ∧ officer)) ∧ (valuation ∧ ¬contractual ↔ officer ∧ asked = true ∧ (pendingOriginal = true ∨ pendingSecond = true)) := by
  dsimp only
  grind

--@ 43295 43296 43297 | 金钱赎回的本息偿还与其他履行的补偿分流，替代履行危及他人时只剩金钱担保途径 | 法院已准并实际履行，出售足额，非金钱分支补偿数外给，不把单纯要约当实际支出
theorem redemptionSale (price interest cost : Nat) (monetary unharmed : Bool) :
    let deliver := monetary = true ∨ (monetary = false ∧ unharmed = true)
    let refund := if monetary = true then price+interest else cost
    (deliver ∧ refund > cost ↔ monetary = true ∧ price+interest > cost) ∧
    (deliver ∧ unharmed = false → refund = price+interest) := by
  dsimp only
  grind

--@ 43298 43299 | 有效先售保护在清偿或提存时截止，届时仍持有却拒交仅就留置额以外有正余值 | 两阶段比较，假设相对被告出售本有效、§60合法要求、拒交、足额未付判债，无其他抗辩
theorem lienDeduction (sale tender value lien : Nat) :
    let prior := sale < tender
    let liability := value - lien
    (¬prior ∧ liability > 0 ↔ tender ≤ sale ∧ lien < value) ∧ liability ≤ value := by
  dsimp only
  omega

--@ 43300 | 无共谋欺诈的公共承运人未交货免责仅延续至解除扣押与解除受托较早者 | 民事扣押运交被告货物，排除c.108相异规定；仅测其保护期，期后不自动判责
theorem carrierEnd (now lift release : Nat) (fraud colludes : Bool) :
    let shield := fraud = false ∧ colludes = false ∧ now < lift ∧ now < release
    (¬shield ↔ fraud = true ∨ colludes = true ∨ min lift release ≤ now) := by
  dsimp only
  grind

--@ 43301 43302 | 判前有利害者可就部分标的具保，具保覆盖部分交还后免对原告负责与具保诉六年窗分开 | 书面核准、通知备案、担保给付条件含判后三十日已固定；按担保书日期、同月同日周年格点，交付仅在备案后
theorem bondExit (penalty claim years : Nat) (before filed delivered : Bool) :
    let valid := penalty ≤ claim ∧ before = true ∧ filed = true
    let clear := valid ∧ delivered = true
    let action := valid ∧ years ≤ 6
    (clear ∧ ¬action ↔ penalty ≤ claim ∧ before = true ∧ filed = true ∧ delivered = true ∧ 6 < years) := by
  dsimp only
  grind

--@ 43303 43304 43306 | 判受托时依法费用先扣，余额执行和反向补费不能同时为正；直接解除时原告承担全费 | 高院已答、无另行事实争点，律师等仅取获准额，余值均净算
theorem trusteeCosts (stock travel term extra : Nat) (held : Bool) :
    let costs := travel+term+extra
    let execution := if held = true then stock-costs else 0
    let owed := if held = true then costs-stock else costs
    (0 < execution → owed = 0) ∧ (owed = costs ↔ held = false ∨ costs = 0 ∨ stock = 0) := by
  dsimp only
  grind

--@ 43307 43308 | 州外送达者返后超过十日才出庭答辩，仍可依无县内住居营业地取得费用 | 原案或§45出庭答复，时点假设无其他期间调整
theorem returnAllowance (days : Nat) (outState resident business : Bool) :
    let early := outState = true ∧ days ≤ 10
    let distant := resident = false ∧ business = false
    ((early ∨ distant) ∧ days>10 ↔ days>10 ∧ resident = false ∧ business = false) ∧
    (outState = true → days ≤ 10 → early ∨ distant) := by
  dsimp only
  grind

--@ 43309 43310 43311 | 多名本县无理由迟答者费用未清且回证明载须联合再执行，三人一人多付的余二只分超额 | 原告胜诉未另得费，送达追费未付且回证落实，另两人同责；以二分之一币值单位免舍入
theorem costContribution (paid share : Nat) (late excuse reported : Bool) :
    let joint := late = true ∧ excuse = false ∧ reported = true
    let doubledEach := if joint then paid-share else 0
    (0 < doubledEach ↔ late = true ∧ excuse = false ∧ reported = true ∧ share < paid) ∧
    (joint → share ≤ paid → doubledEach+doubledEach = 2*(paid-share)) := by
  dsimp only
  grind

--@ 43312 43319 | 另案追财与本案异议人入案的费用裁量不相互替代 | 原案在诉，同一利害人可能两阶段，允许裁量不表示必给费用
theorem claimantExpenses (start endTime : Nat) (later joined : Bool) :
    let second := later = true ∧ start < endTime
    let original := joined = true
    (¬second ∧ original ↔ joined = true ∧ (later = false ∨ endTime ≤ start)) := by
  dsimp only
  grind

--@ 43313 43314 43315 43317 | 本县原缺席者本人费用与原案费同责合为一令，全额交付或正当阻却均排除§77负担 | 已提§45，全交须法院认定；仅§78明禁自己求费，避免推断§79一定获准
theorem combinedExecution (full prevented original : Bool) :
    let personal := ¬(full = true ∨ prevented = true)
    let single := personal ∧ original = true
    (¬single ∧ original = true ↔ original = true ∧ (full = true ∨ prevented = true)) ∧
    (single → full = false ∧ prevented = false) := by
  dsimp only
  grind

--@ 43318 43320 | 分诉不得比合诉多取，净损害不超十元时该上界进一步降为零 | 多受托人§45分诉成本上界和原告获费十元总闸分层计算，若两者均适用；前诉费用排除
theorem costCeiling (gross oldCosts separate joint : Nat) :
    let award := if gross-oldCosts ≤ 10 then 0 else min separate joint
    (award > 0 ↔ oldCosts+10 < gross ∧ separate > 0 ∧ joint > 0) ∧ award ≤ joint := by
  dsimp only
  grind


--@ 41699 41917 | 地区与高院两金额门若分别否定超过、不过线的合理可能，同时不通过恰在两侧均有合理可能 | 分别输入两个法院的合理可能性判断，均为普通单倍非简易收回，非认定两种事实必能并存或无法起诉
theorem complementTrap (likelyAbove likelyAtMost : Bool) :
    let district := likelyAbove = false
    let superior := likelyAtMost = false
    (¬district ∧ ¬superior ↔ likelyAbove = true ∧ likelyAtMost = true) ∧
    (district ∧ superior ↔ likelyAbove = false ∧ likelyAtMost = false) ∧
    ((district ↔ ¬superior) ↔ likelyAbove ≠ likelyAtMost) := by
  dsimp only
  grind

--@ 41699 41917 | 以给定非空合理可能回收上下界重算，2020调额保持两个程序门不变当且仅当上下端都未落入迁移带 | 上下界均可达是模型，保持同一事实；裁量另计，不含简易程序或其他特例。25000开50000闭
theorem courtSwitch (lo hi : Nat) (consistent : lo ≤ hi) :
    let lowStable := (hi ≤ 25000 ↔ hi ≤ 50000)
    let highStable := (25000 < lo ↔ 50000 < lo)
    (lowStable ∧ highStable ↔ hi ≤ 25000 ∨ 50000 < lo ∨ (lo ≤ 25000 ∧ 50000 < hi)) ∧
    (hi ≤ 50000 ∧ 25000 < lo → ¬hi ≤ 25000 ∧ ¬50000 < lo) := by
  dsimp only
  omega

--@ 41917 41920 | 误用三倍赔偿作程序门槛会错失§19诉讼及§19C随附权限，简易收回案不受同一误算影响 | 2020起普通单一可能回收模型，§19C限该案审理处分的衡平及宣告权，不否定其它管辖基础
theorem singleDamages (single : Nat) (summary : Bool) :
    let eqPower := summary = true ∨ single ≤ 50000
    let mistaken := summary = true ∨ 3*single ≤ 50000
    (eqPower ∧ ¬mistaken ↔ summary = false ∧ single ≥ 16667 ∧ single ≤ 50000) := by
  dsimp only
  grind

--@ 41701 | 金额不符撤案救济虽上诉，原起诉及时的另诉窗口按收到单审结果重起，原时效更晚时不缩短 | 无上诉时decision设原通知日，原起诉为日零，日数已司法调整，同案改向适当法院，§3A(d)
theorem superiorRestart (expiry notice decision refiling : Nat) (appeal : Bool) :
    let start := if appeal = true then decision else notice
    let extended := expiry ≤ start+30
    let ok := if extended then refiling ≤ start+30 else refiling ≤ expiry
    (ok ↔ refiling ≤ max expiry (start+30)) ∧
    (ok ∧ refiling > expiry ↔ expiry < refiling ∧ refiling ≤ start+30) := by
  dsimp only
  grind

--@ 41701 | 七日上诉和三日书面理由自不同收件起，第三日理由及时不能补迟上诉 | 已依不合额程序无偏见撤诉，上诉日即法官收日，实际送达分离不适用
theorem dismissalTiming (appeal reasons : Nat) :
    let onTime := appeal ≤ 7 ∧ appeal ≤ reasons ∧ reasons ≤ appeal+3
    (onTime → reasons ≤ 10) ∧
    (appeal ≤ reasons → reasons ≤ 10 → (¬onTime ↔ 7 < appeal ∨ appeal+3 < reasons)) := by
  dsimp only
  omega

--@ 41923 42477 | 地区法院原执行退回未足额的遗产债，浪费可定额时按定额，无法确定走原判加息 | 原判法院地区法院，满足§10其余条件并已证浪费；限定可求个人责任金额
theorem executorForum (ascertained amount interest : Nat) (unsatisfied measurable : Bool) :
    let claim := if unsatisfied = true then (if measurable = true then ascertained else amount+interest) else 0
    (claim > amount ↔ unsatisfied = true ∧ ((measurable = true ∧ amount < ascertained) ∨ (measurable = false ∧ interest > 0))) := by
  dsimp only
  grind

--@ 41924 41925 43982 | 500元以上普通小额案首、末两段附加费后结果不等，支付额差10、60或110元 | 固定普通有偿申请，500以上避开首段for less错字，无减免，整美元。末段与州法院登记表一致；不主张并收
theorem feeFork (amount : Nat) :
    let opening := 30+10
    let later := (if amount ≤ 2000 then 40 else if amount ≤ 5000 then 90 else 140) + 10
    (500 < amount ∧ amount ≤ 7000 → opening ≠ later ∧
     (later-opening = 10 ↔ amount ≤ 2000) ∧
     (later-opening = 60 ↔ 2000 < amount ∧ amount ≤ 5000) ∧
     (later-opening = 110 ↔ 5000 < amount)) := by
  dsimp only
  grind

--@ 41925 43982 | 固定预算核对两张收费表，在首额至新额左闭右开区间改变可负担性，区间外结论不变 | 同为500元以上有偿小额案，首段按字面，末段按2010增段，比较有足够前置费用的判定，不研究贫困救济
theorem budgetFilter (initial budget : Nat) :
    let second := (if initial ≤ 2000 then 40 else if initial ≤ 5000 then 90 else 140) + 10
    ((30+10 ≤ budget ↔ second ≤ budget) ↔ budget < 40 ∨ second ≤ budget) ∧
    ((30+10 ≤ budget ∧ ¬second ≤ budget) ↔ 40 ≤ budget ∧ budget < second) := by
  dsimp only
  grind

--@ 41924 43982 | 把普通民事附加费错套小额件会多五元；市镇税款请求和机动车财损可越15000 | 限合格合同侵权非诽谤，§35动产欠税，市镇其他案上界15000；假设普通件另有案号和初费
theorem filingSurcharge (amount base : Nat) (town tax auto : Bool) :
    let small := amount ≤ 7000 ∨ (town = true ∧ (amount ≤ 15000 ∨ tax = true)) ∨ auto = true
    let total := base + (if small then 10 else 15)
    (amount > 15000 → (base+15 = total+5 ↔ town = true ∧ tax = true ∨ auto = true)) ∧
    (7000 < amount → amount ≤ 15000 → (total = base+10 ↔ town = true ∨ auto = true)) := by
  dsimp only
  grind

--@ 41924 41935 | 住宅出租相关诉房东的专用附加地点会把原本须弃权才能就地处分的错地案变成合地点 | 统一固定§21事实，§2A普通错地案与小额错地规则同向，忽略其他特别地点，转地仍须动议和裁量
theorem rentalVenue (regular residential propertyDistrict waived motion : Bool) :
    let special := regular = true ∨ (residential = true ∧ propertyDistrict = true)
    let stay := special ∨ waived = true
    let shift := regular = false ∧ waived = false ∧ motion = true
    (stay ∧ shift ↔ regular = false ∧ waived = false ∧ motion = true ∧ residential = true ∧ propertyDistrict = true) := by
  dsimp only
  grind

--@ 41925 41926 | 十日内被告提六人陪审并完备宣誓时原告重获请求该陪审机会，六人陪审不能由书记审理 | 限被告诉请六人陪审，费用担保及其他要件均满足，原告选择跟进，法官独任上诉另计
theorem juryGate (days : Nat) (requested affidavit plaintiff clerk : Bool) :
    let revive := days ≤ 10 ∧ requested = true ∧ affidavit = true
    let trial := revive ∧ plaintiff = true ∧ clerk = false
    (revive ∧ ¬trial ↔ days ≤ 10 ∧ requested = true ∧ affidavit = true ∧ (plaintiff = false ∨ clerk = true)) := by
  dsimp only
  grind

--@ 41926 | 一百元普通担保的强制豁免须同时资金不足和非轻率，法定本免情形无须兼有 | 不取住宅押金特殊担保或其他贫困程序，法定本免如合格汽车责任保险案；不计登记费
theorem appealSecurity (automatic insufficient frivolous : Bool) :
    let required := automatic = false ∧ ¬(insufficient = true ∧ frivolous = false)
    (¬required ∧ frivolous = true ↔ automatic = true ∧ frivolous = true) ∧
    (required ∧ insufficient = true ↔ automatic = false ∧ insufficient = true ∧ frivolous = true) := by
  dsimp only
  grind

--@ 41927 41928 | 合小额条件案件走普通案卷有原始普通起诉、裁量转入两途，前者胜诉成本可另减 | 只取按传票起诉的§25明确路径，不排除§24转案附条件，不认定转案定有减费
theorem regularDocket (smallOrigin transferred eligible won reduce : Bool) :
    let regular := smallOrigin = false ∨ transferred = true
    let costs := smallOrigin = false ∧ eligible = true ∧ won = true ∧ reduce = true
    (regular ∧ ¬costs ↔ (smallOrigin = true ∧ transferred = true) ∨ (smallOrigin = false ∧ (eligible = false ∨ won = false ∨ reduce = false))) := by
  dsimp only
  grind

--@ 41975 43270 | §54中央分庭特例依合格被告或起诉时请求受托扣押的合格受托人，切尔西与里维尔被明确排除 | §19金额案，唯一地点联系，资格均指Suffolk郡内扣除二地，§4仅测试受托人跨郡答复地点限制
theorem centralTrustee (defendant start trustee outCounty : Bool) :
    let special := defendant = true ∨ (start = true ∧ trustee = true)
    let bar := outCounty = true ∧ ¬special
    (outCounty = true ∧ ¬bar ∧ defendant = false ↔ outCounty = true ∧ defendant = false ∧ start = true ∧ trustee = true) := by
  dsimp only
  grind


--@ 41906 41922 41936 | Suffolk郡海岛并行审判路径一般剩余地域与四分庭刑事特别范围并非同一集合 | 先用§1划区作输入，§2不含Chelsea划区且受§3约束，§3限指定四庭，East Boston例外；不判断岛的实际归属
theorem islandScope (assigned chelsea four east : Bool) :
    let residual := assigned = false ∧ chelsea = false
    let criminal := four = true ∧ east = false
    (criminal ∧ ¬residual ↔ four = true ∧ east = false ∧ (assigned = true ∨ chelsea = true)) := by
  dsimp only
  grind

--@ 41907 41909 | 一般受薪助理书记按人口门槛，替岗超过年假原须扣，病假积累可屏蔽扣除且六年封顶180 | §10排除另列地区与旧制，受薪资格为前提，按全国普查，§11临时替岗日薪已定，已获人事核准
theorem assistantAbsence (population days vacation sick : Nat) (ill : Bool) :
    let covered := ill = true ∧ days ≤ min sick 180
    let reduced := if covered then 0 else days-vacation
    (60000 ≤ population ∧ days > vacation ∧ reduced=0 ↔ population ≥ 60000 ∧ ill = true ∧ vacation < days ∧ days ≤ sick ∧ days ≤ 180) := by
  dsimp only
  grind

--@ 41908 41910 41911 | 代理助理获授宣誓权限不替代保管电子记录的监管批准 | 非中央分庭，§12书记保管且到庭记录， §10A以办公人员已被指定为条件，§13仅看指定电子系统或合格库房
theorem deputyLimits (employee appointed supervisor system vault : Bool) :
    let oath := employee = true ∧ appointed = true
    let records := supervisor = true ∧ (system = true ∨ vault = true)
    (oath ∧ ¬records ↔ employee = true ∧ appointed = true ∧ (supervisor = false ∨ system = false ∧ vault = false)) := by
  dsimp only
  grind

--@ 41912 41949 41961 | 一般文书须加法院印及法定署名，§14仿签授权不延至搜查、逮捕或收监文书 | 鉴别§14明授仿签路径，§44电子条款另存；书记或助理所制刑事文书，法官为当事人或空缺取替代署名
theorem processSignature (sealedByClerk vacancy senior specialProcess : Bool) :
    let common := sealedByClerk = true ∧ (vacancy = true ↔ senior = true)
    let facsimile := common ∧ specialProcess = false
    (common ∧ ¬facsimile ↔ sealedByClerk = true ∧ vacancy = senior ∧ specialProcess = true) := by
  dsimp only
  grind

--@ 41913 41916 | 常定办公外仍有命令开门或正开庭时，书记收保释附加费禁令仍及 | 仅会期内或须开门时办理在押人保释一支，另有制作保释文书禁收费支；不据此允许其他收费
theorem bailFees (normal ordered session paperwork : Bool) :
    let openNow := normal = true ∨ ordered = true
    let blocked := paperwork = true ∨ session = true ∨ openNow
    (blocked ∧ normal = false ↔ normal = false ∧ (ordered = true ∨ session = true ∨ paperwork = true)) := by
  dsimp only
  grind

--@ 41914 | 担保既须就职前首次提交又须间隔不超过一年，数额批准不消灭五千元下限 | 合格担保公司、任职连续，按周年日同日为界；缺陷只属足以免职事由
theorem clerkSurety (amount gapMonths : Nat) (initial approved : Bool) :
    let compliant := initial = true ∧ approved = true ∧ 5000 ≤ amount ∧ gapMonths ≤ 12
    (approved = true ∧ ¬compliant ↔ approved = true ∧ (initial = false ∨ amount < 5000 ∨ 12 < gapMonths)) := by
  dsimp only
  grind

--@ 41915 41943 | 签发后证据前提出异议可排除该法官，已逾时仍可因明知合伙人代理而回避 | 在管辖范围，已听证后本人签发产生本案的控诉或搜查令；另按合伙人直接或间接受聘
theorem disqualification (objection firstEvidence : Nat) (issued knows retained : Bool) :
    let challenge := issued = true ∧ objection < firstEvidence
    let conflict := knows = true ∧ retained = true
    ((challenge ∨ conflict) ∧ objection ≥ firstEvidence ↔ firstEvidence ≤ objection ∧ knows = true ∧ retained = true) ∧
    ((challenge ∨ conflict) ∧ ¬conflict → issued = true ∧ objection < firstEvidence) := by
  dsimp only
  grind

--@ 41919 41930 | 同样未提出书面选项，民事一方失陪审请求而刑事仍默认六人；民事排入陪审日程和刑事接受放弃均须完成庭前步骤 | 仅各§首段普通案，刑事由律师代表、解释证明等其余条件齐，民事适格议题及时送达并备案，排除多被告与其他规则变通
theorem differentJuryDefaults (civilDemand criminalWaiver pretrial discovery : Bool) :
    let stage := pretrial = true ∧ discovery = true
    let civilReady := civilDemand = true ∧ stage
    let criminalJury := ¬(criminalWaiver = true ∧ stage)
    (¬criminalJury ∧ ¬civilReady ↔ criminalWaiver = true ∧ stage ∧ civilDemand = false) ∧
    (civilDemand = false → criminalWaiver = false → ¬civilReady ∧ criminalJury) := by
  dsimp only
  grind

--@ 41920 41921 | 简易收回与房屋卫生强制案均有相应衡平权限，但住房专员指定任务另限待决239章案件 | 专员已宣誓具资格，任用看拨款和批准，后者范围仅限§19D明授权，§19C卫生案权限受必要性限制
theorem housingAppointment (summary sanitary funded approval necessary : Bool) :
    let equity := summary = true ∨ sanitary = true ∧ necessary = true
    let assign := summary = true ∧ funded = true ∧ approval = true
    (assign → equity) ∧ (equity ∧ ¬assign ∧ summary = false ↔ sanitary = true ∧ necessary = true ∧ summary = false) := by
  dsimp only
  grind

--@ 41929 41931 41937 | 一般重罪五年临界改变是否必须移送，列名例外使界限两侧均可留审，但地区庭不能判州监 | 成人，罪证达到§30程度，地点适格，按州监最高年数，排除单独转介，量刑权限仅就州监种类
theorem trialDoesNotMeanPrison (years : Nat) (enumerated statePrison : Bool) :
    let finalCourt := years ≤ 5 ∨ enumerated = true
    let mustTransfer := ¬finalCourt
    let sentenceOK := finalCourt ∧ statePrison = false
    (mustTransfer ↔ 5 < years ∧ enumerated = false) ∧
    (5 < years → (¬mustTransfer ∧ ¬sentenceOK ↔ enumerated = true ∧ statePrison = true)) := by
  dsimp only
  grind

--@ 41929 41932 41933 | 市镇条例在刑事管辖内可设陪审庭，但不得据§28另责行为担保；普通非例外罪超过一年也越限 | 固定Suffolk原审及BMC可承接的§26罪，§28以终局管辖并已判有罪为前提，另排卫生和道路
theorem municipalLimit (months : Nat) (municipal health highway suffolk : Bool) :
    let bmc := suffolk = true
    let recognizance := ¬(municipal = true ∨ health = true ∨ highway = true) ∧ months ≤ 12
    (bmc ∧ ¬recognizance ↔ suffolk = true ∧ (municipal = true ∨ health = true ∨ highway = true ∨ months > 12)) := by
  dsimp only
  grind

--@ 41939 41941 41942 | 县内发现或本地犯罪后外逃可走合资格签发，已无证逮捕并带庭或准保则另有免发路径 | 仅地区法院§§32–34条件，签发者为法官或所列书记，法院免发时另须警员背书，非自动免除
theorem warrantRoutes (found fled issuer warrantless broughtOrBail : Bool) :
    let issue := (found = true ∨ fled = true) ∧ issuer = true
    let skip := warrantless = true ∧ broughtOrBail = true
    (issue ∧ ¬skip ↔ (found = true ∨ fled = true) ∧ issuer = true ∧ (warrantless = false ∨ broughtOrBail = false)) := by
  dsimp only
  grind

--@ 41944 | 未被捕且无紧迫危险时，执法者请求的重罪控诉同轻罪须给陈述机会，私人重罪保留裁量 | 三种紧迫风险由记录等查明，另行通知与相当理由独立；执法者未请求不纳入明文必给
theorem felonyOpportunity (misdemeanor official request arrested immediate : Bool) :
    let safe := arrested = false ∧ immediate = false
    let must := safe ∧ (misdemeanor = true ∨ (official = true ∧ request = true))
    let may := safe ∧ misdemeanor = false ∧ official = false
    (¬(must ∧ may)) ∧
    (safe ∧ ¬must ∧ ¬may ↔ safe ∧ misdemeanor = false ∧ official = true ∧ request = false) := by
  dsimp only
  grind

--@ 41943 41944 | 90C传票只影响另行通知，90章20C申请才在另段排除一年销毁 | 仅已被拒控诉申请且本有陈述机会，两种标志按各法独立输入，周年已至；不可从传票推出豁免销毁
theorem noticeAndFiles (citation parking extension : Bool) :
    let notify := citation = false
    let destroy := parking = false ∧ extension = false
    (¬notify ∧ destroy ↔ citation = true ∧ parking = false ∧ extension = false) ∧
    (notify ∧ ¬destroy ↔ citation = false ∧ (parking = true ∨ extension = true)) := by
  dsimp only
  grind

--@ 41945 | 司法区内一镇即使有本地治安法官和请愿，书记同镇居住会排除专门委任 | 州长会同行政会议，三个其他条件已明示，非实际获任
theorem townBail (petition resident clerkLives council : Bool) :
    let possible := petition = true ∧ resident = true ∧ clerkLives = false ∧ council = true
    (petition = true ∧ resident = true ∧ ¬possible ↔ petition = true ∧ resident = true ∧ (clerkLives = true ∨ council = false)) := by
  dsimp only
  grind

--@ 41946 41967 | 具刑事送达资格的人员在两种程序都可有资格，证人传票另可指向本院专员且须交付执行人 | 藐视程序取具资格官员路径，刑事证人程序取本院法院或缓刑专员或合格执行者，范围全州
theorem serviceScope (qualified officer homeOfficer delivered : Bool) :
    let contempt := qualified = true ∧ officer = true
    let witness := (homeOfficer = true ∨ qualified = true) ∧ delivered = true
    (contempt ∧ delivered = true → witness) ∧
    (witness ∧ qualified = false ↔ homeOfficer = true ∧ delivered = true ∧ qualified = false) := by
  dsimp only
  grind

--@ 41913 41947 | 无法定开庭时刻时依首席法官排期，另受限制之重罪留档不因当日为庭日而放开 | 取§38刑事留档的一般禁止，另法特例外，排期不等于办公时间
theorem sittingAndFiling (setByLaw scheduled felony formerConv formerFile : Bool) :
    let dayOK := setByLaw = true ∨ scheduled = true
    let block := felony = true ∧ (formerConv = true ∨ formerFile = true)
    (dayOK ∧ block ∧ setByLaw = false ↔ scheduled = true ∧ setByLaw = false ∧ felony = true ∧ (formerConv = true ∨ formerFile = true)) := by
  dsimp only
  grind

--@ 41948 | 外郡无郡法库的其他法律书采购以最近国调严格超过十二万及批准为界 | 非Suffolk，书记所需书，仅算§39增授路径
theorem booksThreshold (population : Nat) (library approved : Bool) :
    let enough := population > 120000
    let buy := enough ∧ library = false ∧ approved = true
    (120000 ≤ population ∧ ¬buy ↔ 120000 ≤ population ∧ (population = 120000 ∨ library = true ∨ approved = false)) := by
  dsimp only
  grind


--@ 41917 41918 | 可合理期待超额并给书面回应机会、应请求听证后，地区法院遇及时适当异议须驳回 | Sperounes 449 Mass. 800，普通金钱诉，无异议仅依职权可选；程序性不推无管辖
theorem objectionMatters (likely written requested heard timely : Bool) :
    let process := written = true ∧ (requested = false ∨ heard = true)
    let mustDismiss := likely = true ∧ process ∧ timely = true
    let discretionary := likely = true ∧ process ∧ timely = false
    (mustDismiss ∨ discretionary ↔ likely = true ∧ process) ∧
    (¬(mustDismiss ∧ discretionary)) ∧ (requested = true → heard = false → ¬mustDismiss) := by
  dsimp only
  grind

--@ 41701 41918 | 按各自不合额程序驳回，向下重诉免费，向上抵已付；若上级费较高则两路径累计相等 | 原费均保留，同一案在另一庭及时重提不含额外附加费，无减免，§3普通金钱案件
theorem twoWayFees (districtFee superiorFee : Nat) :
    let down := superiorFee + 0
    let up := districtFee + (superiorFee-districtFee)
    (down = up ↔ districtFee ≤ superiorFee) ∧ up = max superiorFee districtFee := by
  dsimp only
  omega

--@ 41925 41926 | 即便一方申请，调解仍要双方同意；初由法官审并已放弃重审者不走被告十日请求路径 | §22与§23、Rule 10及标准8:00分阶段考虑，假设无调解结案及其他手续齐全；不混同请求调解与解决
theorem mediationAndAppeal (days : Nat) (asks plaintiff defendant waived : Bool) :
    let eligible := asks = true ∧ plaintiff = true ∧ defendant = true
    let appeal := waived = false ∧ days ≤ 10
    (asks = true ∧ ¬eligible ∧ appeal ↔ asks = true ∧ (plaintiff = false ∨ defendant = false) ∧ waived = false ∧ days ≤ 10) := by
  dsimp only
  grind

--@ 41926 | 普通一百元担保书面强制免除与仅可免读法的可选结果差集恰为条件全具仍不免 | 资金不足与非轻率均为法院确信，排除本已豁免或押金案；Rule 10用语对照，不主张实际双规则或拒免合法
theorem waiverWording (insufficient frivolous waived : Bool) :
    let trigger := insufficient = true ∧ frivolous = false
    let must := waived = true ↔ trigger
    let permission := waived = true → trigger
    (permission ∧ ¬must ↔ insufficient = true ∧ frivolous = false ∧ waived = false) := by
  dsimp only
  grind

--@ 41966 | 跨州判决受保护医疗活动关联阻却登记，联邦要求仅排该项；债权人寄送证明可补书记未寄，不补三十日窗 | §4A，合格认证和适当地点，无停止执行，无管辖判决另诉抗辩独立
theorem foreignEnforcement (days : Nat) (care federal clerk filed : Bool) :
    let record := care = false ∨ federal = true
    let writ := record ∧ (clerk = true ∨ filed = true) ∧ 30 ≤ days
    (writ ∧ care = true ∧ clerk = false ↔ federal = true ∧ care = true ∧ filed = true ∧ clerk = false ∧ days ≥ 30) := by
  dsimp only
  grind

--@ 41906 41986 | 2025年七月Winchendon镇案归北Worcester第一庭，Gardner不变，两地每庭首段基础席位合计从二变一 | 仅两镇普通地域且无其他地点事由，§6仅第一段基数，不推实际人事变动；排除少年案件
theorem districtTransition (newLaw winchendon juvenile : Bool) :
    let gardner := juvenile = false ∧ (winchendon = false ∨ newLaw = true)
    let former := juvenile = false ∧ winchendon = true ∧ newLaw = false
    let seats := (1:Nat) + (if newLaw = true then 0 else 1)
    (gardner ∨ former ↔ juvenile = false) ∧ ¬(gardner ∧ former) ∧
    (gardner ∧ winchendon = true ↔ juvenile = false ∧ winchendon = true ∧ seats = 1) := by
  dsimp only
  grind

--@ 41907 42006 | 东诺福克2025增设专庭第一助理指定仅在实际指定及拨款下开启特别付款路径 | §80普通首助手83.5%与助理77%，§10新岗另按分类计划输入，不强推适用哪一档；千分之一薪资单位
theorem specialtySalary (clerk plan : Nat) (newLaw designated funds : Bool) :
    let newPath := newLaw = true ∧ designated = true ∧ funds = true
    let old := 770*clerk
    let viaPlan := if newPath then plan else old
    (viaPlan ≠ old ↔ newLaw = true ∧ designated = true ∧ funds = true ∧ plan ≠ old) ∧
    (clerk > 0 → old < 835*clerk) := by
  dsimp only
  grind

--@ 41950 41951 41993 | 尚未依历史全职证明转任者，普通地区民事新案须授权，曾审事项仍可续作裁判 | §6A限1976在职且已提交证明者，依有效日划分；§40排除中央、岛县和列举案件，§41已合法听审
theorem partTimeAuthority (now effective : Nat) (permission prior : Bool) :
    let first := effective ≤ now ∨ permission = true
    let follow := prior = true
    (¬first ∧ follow ↔ now < effective ∧ permission = false ∧ prior = true) := by
  dsimp only
  grind

--@ 41596 41953 41954 | 地区法院首席与副行政官共享部门职责不涵盖书记处人事任命，明授首席的事项不能分给副职 | 仅§10明文分工边界，非司法人员任命依§8、§10A另核；纪律、争议及集体协议不在此判定
theorem allocationBarrier (deputy reserved appointment clerkOffice : Bool) :
    let allocate := (deputy = false ∨ reserved = false) ∧ ¬(appointment = true ∧ clerkOffice = true)
    (¬allocate ↔ deputy = true ∧ reserved = true ∨ appointment = true ∧ clerkOffice = true) := by
  dsimp only
  grind

--@ 41953 41955 41956 41957 41968 | 地区诉讼规则不适用于波士顿市庭，后者另需双批准；制式表格义务不同于授权异地开庭 | §§42A、43–43B、50，仅无法律明定事项，已由相应首席提出；不改c.276 §101A，非规则实际通过
theorem departmentRules (boston sjc trialChief expedite authorized : Bool) :
    let adopt := sjc = true ∧ (boston = false ∨ trialChief = true)
    let officialForms := boston = false
    let relocate := officialForms ∧ expedite = true ∧ authorized = true
    (adopt ∧ trialChief = false ↔ sjc = true ∧ officialForms ∧ trialChief = false) ∧
    (officialForms ∧ ¬relocate ↔ boston = false ∧ (expedite = false ∨ authorized = false)) := by
  dsimp only
  grind

--@ 41960 | 五名无偿委员与一名有薪协调员分列，拨款不会扩张委员人数 | 委员均具经验，协调员薪由首席定，模型计算按明文职务槽位非必然实际人数
theorem mediatorBoard (board paid : Nat) (appropriated : Bool) :
    let count := board+paid
    let valid := board = 5 ∧ paid = (if appropriated = true then 1 else 0)
    (valid ∧ count=6 ↔ board=5 ∧ paid=1 ∧ appropriated=true) ∧ (valid → count≤6) := by
  dsimp only
  grind

--@ 41963 41965 41977 | 地区书记证人费月预支基础200、特批另200，市庭本条100；第十日报前月余额尚及时但市庭预支结算已迟 | §§47、49、56，手中不足、书面申请，市庭取非中央分庭，随月结算节点单独比较
theorem monthlySettlement (amount day : Nat) (supplement : Bool) :
    let dcMax := 200 + (if supplement = true then 200 else 0)
    let district := amount ≤ dcMax
    let municipal := amount ≤ 100
    (district ∧ ¬municipal ↔ 100 < amount ∧ (amount ≤ 200 ∨ supplement = true ∧ amount ≤ 400)) ∧
    (day ≤ 10 ∧ ¬day < 10 ↔ day = 10) := by
  dsimp only
  grind

--@ 41931 41964 | 市庭特别列举Deer Island地点须已有地方监禁或不缴罚金收监权，不能由此跨至州监 | 只形式化历史文本的地点授权，绝不据此推现实设施仍在或可执行
theorem custodyKinds (house jail nonpayment state : Bool) :
    let place := house = true ∨ jail = true ∨ nonpayment = true
    let route := place ∧ state = false
    (¬route ↔ state = true ∨ (house = false ∧ jail = false ∧ nonpayment = false)) := by
  dsimp only
  grind

--@ 41970 41971 | BMC首席任命首席分庭长须审判庭批准，另加开庭可经缺位时代行者，外调特别法官须原部门同意 | 固定适任性与司法事务需要，代行限法定不能任事情形，案件调度不等于五年任命
theorem appointedSession (approval absent senior request assent : Bool) :
    let appoint := approval = true ∧ absent = false
    let addSession := request = true ∧ assent = true ∧ (senior = true ↔ absent = true)
    (addSession ∧ appoint ↔ request = true ∧ assent = true ∧ approval = true ∧ absent = false ∧ senior = false) := by
  dsimp only
  grind

--@ 41972 41973 41974 42005 | 民事职位空缺后中央庭合为一书记，助理职位缺位的临时替代与长期任命适用不同批准 | 在职任命由州长及议事会；有薪助理缺位，临时截至回任或补实；不臆测实际空缺日
theorem centralClerk (today returns filled : Nat) (vacant chief admin : Bool) :
    let clerkCount := if vacant = true then 1 else 2
    let temp := chief = true ∧ today < min returns filled
    let ordinary := admin = true
    (clerkCount = 1 ∧ temp ∧ ¬ordinary ↔ vacant = true ∧ chief = true ∧ today < returns ∧ today < filled ∧ admin = false) := by
  dsimp only
  grind

--@ 41976 | BMC刑事医疗服务设备年度共享15000，分两笔各在限内仍可超出 | 已获所需核准及凭证，整美元，非速记或录音支出
theorem medicalCeiling (medical equipment : Nat) :
    let line := medical ≤ 15000 ∧ equipment ≤ 15000
    (line ∧ ¬medical+equipment ≤ 15000 ↔ medical ≤ 15000 ∧ equipment ≤ 15000 ∧ equipment > 15000-medical) := by
  dsimp only
  omega

--@ 41978 41985 41987 | Suffolk中央辖区的儿童忽视案排地区与市庭，不排119章衡平案与高院同权 | 固定§57地域，分别考察少年庭对两组法院的关系；不按旧§60单以十七岁作现行全部标准
theorem juvenileAllocation (central neglect equity119 equity210 : Bool) :
    let exclusive := central = true ∧ neglect = true
    let concurrent := central = true ∧ (equity119 = true ∨ equity210 = true)
    (exclusive ∧ concurrent ↔ central = true ∧ neglect = true ∧ (equity119 = true ∨ equity210 = true)) ∧
    (exclusive ∧ ¬concurrent ↔ central = true ∧ neglect = true ∧ equity119 = false ∧ equity210 = false) := by
  dsimp only
  grind

--@ 41979 41980 41970 | 少年庭首席和副行政官授权及BMC副职授权都保留书记处内部行政，法院表格另由少年庭首席统一 | 仅明示的人员和档案与表格权限，跨部门表格限地区庭少年席，不推其余事项禁止
theorem internalOffices (juvenile bmc districtYouth staff records : Bool) :
    let internal := (juvenile = true ∨ bmc = true) ∧ (staff = true ∨ records = true)
    let forms := juvenile = true ∨ districtYouth = true
    (internal ∧ ¬forms ↔ bmc = true ∧ juvenile = false ∧ districtYouth = false ∧ (staff = true ∨ records = true)) := by
  dsimp only
  grind

--@ 41983 41984 | 1976基准日在任的波士顿特别法官有转任证明途径，日后就任者直接负全时禁业义务 | 仅旧制衔接，新任日与基准用有序日号；在任者证明已有效且不迟于1979年7月1日
theorem juvenileService (start cutoff : Nat) (inOffice effective : Bool) :
    let cert := start ≤ cutoff ∧ inOffice=true ∧ effective=true
    let automatic := cutoff < start
    ¬(cert ∧ automatic) ∧ (¬(cert ∨ automatic) ↔ start ≤ cutoff ∧ (inOffice = false ∨ effective = false)) := by
  dsimp only
  grind

--@ 41968 41989 | 30名陪席法官都在位且构成全部表决者时，多数委任信使至少十六票，十五票即使出席者多数也不足 | 限定分母假设，不排另经认定须计其他司法人员，不声称法定人数规则
theorem messengerVote (yes present : Nat) :
    let full := (30:Nat)
    (2*yes > full ↔ 16 ≤ yes) ∧
    (yes = 15 → present < full → (2*yes > present ∧ ¬2*yes > full)) := by
  dsimp only
  omega

--@ 41990 41991 | 东波士顿意大利语译员十五工作日带薪假可形成不可用时段，替代通译与获查索酬立即解职独立 | 假定该职位属正式通译且休假期间无其他可用者，替代为许可，索取或收受均指与案件有关
theorem unavailableInterpreter (day : Nat) (requested received found : Bool) :
    let absence := day < 15
    let remove := found = true ∧ (requested = true ∨ received = true)
    (absence ∧ remove ∧ received = false ↔ day ≤ 14 ∧ found = true ∧ requested = true ∧ received = false) := by
  dsimp only
  grind

--@ 41992 41995 | 地区、市、少年三部门各自批准文书经费，仅看合计会漏掉单部门超额 | 每年每部门一书记，核对已批准额度；不推可调剂或真实超支
theorem clericalBudgets (dCap bCap jCap excess reserve : Nat) :
    let district := dCap + excess
    let boston := bCap - reserve
    let juvenile := jCap - reserve
    let overall := district + boston + juvenile ≤ dCap + bCap + jCap
    (overall ∧ dCap < district ↔ 0 < excess ∧ excess ≤ min bCap reserve + min jCap reserve) := by
  dsimp only
  omega

--@ 41910 41994 | 法官可庭外主持助理书记就职宣誓，依法庭外不解除立即附日期报备 | 无明文例外，院内法官或特别法官；用有序时间点同刻代表即时，非现实分钟容差
theorem oathReturn (sworn sent : Nat) (outside judge dated : Bool) :
    let valid := judge = true
    let proper := valid ∧ dated = true ∧ sent = sworn
    (outside = true ∧ valid ∧ ¬proper ↔ outside = true ∧ judge = true ∧ (dated = false ∨ sent ≠ sworn)) := by
  dsimp only
  grind

--@ 41973 41999 42004 42006 | 两庭书记均按首席8157基点，首助与普通助理差为书记薪的6.5%，跨庭差额只在两首席薪同值时相等 | 普通职位且有拨款，无舍入，统一以首席薪千万分之一为输出；特殊岗位不并入
theorem parallelPayScales (districtChief bmcChief : Nat) :
    let district := 8157*districtChief
    let bmc := 8157*bmcChief
    let gap := fun n : Nat => 835*n - 770*n
    gap district = 65*district ∧ gap bmc = 65*bmc ∧
    (gap district = gap bmc ↔ districtChief = bmcChief) := by
  dsimp only
  omega

--@ 41997 42012 42013 | 临时书记逐日计且公薪职位不得双领，法官分月支付；日薪分母同时排周日和法定假重合 | 固定法官完整年度、地区书记章定薪，日历已分互斥四类；只计频率及口径不推金额
theorem payCalendars (regular sunday holiday both monthly : Nat) (publicJob doublePay : Bool) :
    let calendar := regular+sunday+holiday+both
    let divisor := calendar-(sunday+both)-(holiday+both)+both
    let valid := monthly=12 ∧ ¬(publicJob=true ∧ doublePay=true)
    (valid ∧ doublePay=true ↔ monthly=12 ∧ publicJob=false ∧ doublePay=true) ∧
    (both ≤ regular → divisor = regular) := by
  dsimp only
  grind

--@ 42008 | 同分庭跨镇出庭按住处与主办公地两途取短，跨分庭按令并认证才有季度报销路径 | 住所在本区，排除两岛县法官大陆往返特例；只比较计距，不定费率
theorem shortestMileage (office home : Nat) (ordered certified : Bool) :
    let route := min office home
    let quarterly := ordered = true ∧ certified = true
    (route < office ∧ ¬quarterly ↔ home < office ∧ (ordered = false ∨ certified = false)) := by
  dsimp only
  grind


--@ 43836 | 两机构分别可合规上报不自动满足全州总计与不可识别要求，转移等量可保总计掩盖机构错列 | c.258F §4 仅认证完成件，已按期向指定主体报告两阶段并公开，拒签及申请人数另计，重新识别是实质检查输入
theorem aggregateIdentity (aForms bForms delta : Nat) (pii identifiable : Bool) :
    let clean := pii = false ∧ identifiable = false
    let published := aForms+delta+(bForms-delta)
    (clean ∧ published = aForms+bForms ∧ aForms+delta ≠ aForms ↔ pii = false ∧ identifiable = false ∧ 0<delta ∧ delta≤bForms) := by
  dsimp only
  grind

--@ 43844 43856 43889 | 一般开放互账从最后证明项算六年，若本属加封合同走二十年，差别只在两限间 | §6只用于互账路径，对照加封债务同日起算，非人伤、判决等，不计其他特别法
theorem openAccount (last filing : Nat) (sealedContract : Bool) :
    let ordinary := filing ≤ last+6
    let survives := if sealedContract = true then filing ≤ last+20 else ordinary
    (survives ∧ ¬ordinary ↔ sealedContract = true ∧ last+6 < filing ∧ filing ≤ last+20) := by
  dsimp only
  grind

--@ 43856 43857 | 联邦或州记录法院判决债不走六年合同限制，二十年届满产生清偿推定 | 仅判决债对照普通六年合同，不把推定当强制消灭
theorem judgmentPresumption (elapsed : Nat) (judgment : Bool) :
    let sixBar := judgment=false ∧ elapsed>6
    let presumption := judgment=true ∧ 20 ≤ elapsed
    (¬sixBar ∧ ¬presumption ∧ elapsed>6 ↔ judgment=true ∧ 6<elapsed ∧ elapsed<20) := by
  dsimp only
  grind

--@ 43845 | 权利人死亡在原期间内或期后三十日内，代表发现后三年可晚于原期及具保后两年 | 可存续诉因，由代表起诉，不取对代表诉；比较原期限、具保两周年、应知三周年三路径而非裁断优先
theorem estateSavings (died expiry bondLimit discoveryLimit filed : Nat) :
    let earlier := filed ≤ max expiry bondLimit
    let later := filed ≤ discoveryLimit
    (died ≤ expiry+30 ∧ later ∧ ¬earlier ↔ died ≤ expiry+30 ∧ expiry < filed ∧ bondLimit < filed ∧ filed ≤ discoveryLimit) := by
  dsimp only
  omega

--@ 43846 43853 43854 | 代表行为一年与受托行为两年仅适用非豁免请求，州原告在§11排除后仍须查其余一般和特别期间 | 限定代表身份互斥，非遗嘱认证担保、遗产、受益人或受监护人请求，特别期间与本章不一致时先用特别值
theorem specialFiduciary (ordinary special : Nat) (state trustee inconsistent : Bool) :
    let route := if state = true then ordinary else if trustee = true then 2 else 1
    let deadline := if inconsistent = true then special else route
    (deadline ≠ route ↔ inconsistent = true ∧ special ≠ route) ∧
    (inconsistent = false → state = false → (deadline=2 ↔ trustee=true)) := by
  dsimp only
  grind

--@ 43847 43856 | 欺诈隐瞒至发现的排除期使一般合同请求越过六年原界，差集宽度就是被排期间 | 普通个人合同诉，隐瞒和起算同时发生，发现后无其他中止，不用于绝对期限
theorem concealedBasis (discovery filing : Nat) (fraud : Bool) :
    let endTime := 6+(if fraud=true then discovery else 0)
    (filing ≤ endTime ∧ filing > 6 ↔ fraud=true ∧ 6 < filing ∧ filing ≤ discovery+6) := by
  dsimp only
  grind

--@ 43848 43849 43850 43851 | 一债务人签署承认或独立证实付款不自动影响共同人，只有债权人付款批注不能补证，共同被告可分判 | 两人原皆逾期，其余恢复和实体要件另已具备，第二人唯一潜在独立行为为签署承认；只判§§13–16证据分配
theorem jointPromises (signed paid memo otherSigned : Bool) :
    let first := signed=true ∨ paid=true
    let second := otherSigned=true
    (first ∧ ¬second ↔ (signed=true ∨ paid=true) ∧ otherSigned=false) ∧
    (memo=true → signed=false → paid=false → ¬first) ∧
    (¬first ∧ second ↔ signed=false ∧ paid=false ∧ otherSigned=true) := by
  dsimp only
  grind

--@ 43852 43873 | 已证遗漏被告时效届满即阻该项驳回，若独立形式原因驳回，及时原案可走一年重诉 | 同一诉因，形式原因认定外给，不假定错误遗漏必属可补形式
theorem nonjoinderAndSaving (days anniversary : Nat) (barred timely form : Bool) :
    let shielded := barred=true
    let saving := timely=true ∧ form=true ∧ days≤anniversary
    (shielded ∧ ¬saving ↔ barred=true ∧ (timely=false ∨ form=false ∨ anniversary<days)) := by
  dsimp only
  grind

--@ 43855 | 被替换币或ECU可按约币或合法折欧履约，不因第三币同样被替换而开放 | 限§19A(b)–(d)，无欧元专约，排除货币其他变更，汇率合规另给
theorem currencyAlternatives (replaced ecu named euro proper : Bool) :
    let covered := replaced=true ∨ ecu=true
    let allowed := covered ∧ (named=true ∨ euro=true ∧ proper=true)
    (covered ∧ ¬allowed ↔ covered ∧ named=false ∧ (euro=false ∨ proper=false)) := by
  dsimp only
  grind

--@ 43861 43871 | 州追复一般土地两条二十年路径并列，仅凭进入而占有不足一年且未及时起诉不能取第二路径 | 非公共目的、非特别水地；入地作为唯一后续占有依据，依§28其余条件满足才视为成立
theorem landClaim (title possession suit : Nat) (continued timelyEntryAction : Bool) :
    let viaEntry := (continued=true ∨ timelyEntryAction=true) ∧ suit ≤ possession+20
    let ordinary := suit ≤ title+20
    ((ordinary ∨ viaEntry) ∧ ¬ordinary ↔ title+20 < suit ∧ suit ≤ possession+20 ∧ (continued=true ∨ timelyEntryAction=true)) := by
  dsimp only
  grind

--@ 43862 43870 | 限嗣权利人期间内死亡不重开可阻断后续权利的期限，原权已受阻时期待权益随之受阻 | 仅可由原权利人处分阻断的权益，死前已否受限按原到期时点
theorem estateTail (death limitDay entry : Nat) :
    let lateDeath := limitDay < death
    let sameEnd := death ≤ limitDay ∧ limitDay < entry
    (lateDeath ∨ sameEnd ↔ limitDay < max death entry) := by
  dsimp only
  omega

--@ 43864 | 公共工程绝对六年可能被官方验收或承包商接受最终估算提前触发，三年发生期可使遗漏两项无影响 | 明确属公共机构工程，全部事件发生，完工占有为两者均成日期，非公共比较器仅代入同组开放/完工日
theorem publicProject (opening completed acceptance estimate accrual : Nat) :
    let base := min (accrual+3) (min opening completed + 6)
    let actual := min (accrual+3) (min (min opening completed) (min acceptance estimate) + 6)
    (actual = base ↔ base ≤ acceptance+6 ∧ base ≤ estimate+6) ∧ actual ≤ base := by
  dsimp only
  omega

--@ 42643 43865 | 故意含重大过失，作者自有或占有例外外，发现后一年使超过发生后二年者仍可及时 | 合格艺术品实际物理毁损、固定例外外，作者所有或占有其所创作品按一个标志；期限周年格点
theorem artDamage (accrue discover file : Nat) (author deliberate gross : Bool) :
    let act := author=false ∧ (deliberate=true ∨ gross=true)
    let timely := file ≤ max (accrue+2) (discover+1)
    (act ∧ timely ∧ accrue+2 < file ↔ author=false ∧ (deliberate=true ∨ gross=true) ∧ accrue+2 < file ∧ file ≤ discover+1) := by
  dsimp only
  grind

--@ 43866 | 公共业主知材料存在和危险或损害两要件齐时起六年，不能只按首次知悉存在 | 有列名主体及其楼内补救费，危害和损害分别给知悉年
theorem asbestosKnowledge (presence hazard damage suit : Nat) :
    let start := max presence (min hazard damage)
    (suit > presence+6 ∧ suit ≤ start+6 ↔ presence+6 < suit ∧ suit ≤ hazard+6 ∧ suit ≤ damage+6) := by
  dsimp only
  omega

--@ 43867 43868 | 两类历史特别起诉窗同有生效后六月保底，另一端分别取特定认证后十二月与章内正常到期 | 两项分别按各自生效日起算的局部算式，截止日均设在生效后同日月格点，无实体交叉或可诉性判断
theorem statutoryFloors (certificate original : Nat) :
    let shield := max (certificate+12) 6
    let opioid := max original 6
    (shield = certificate+12) ∧ (opioid > original ↔ original < 6) ∧
    (6 < original → opioid = original) := by
  dsimp only
  omega

--@ 43872 | 1955年前适用地权，1964截止前两种保留路径；1957年界点以后进入新增证书要件 | 权利形成早于1955年1月2日，诉在1964年1月1日后，除州，破约及占有、宣誓登记分别按截至日满足；其他时效仍独立
theorem historicReverter (entry : Nat) (breachHeld certificate sworn : Bool) :
    let route := breachHeld=true ∧ (entry≤19570101 ∨ certificate=true)
    let retained := route ∨ sworn=true
    (retained ∧ sworn=false ∧ certificate=false ↔ breachHeld=true ∧ entry≤19570101 ∧ certificate=false ∧ sworn=false) := by
  dsimp only
  grind

--@ 43874 43875 43876 | 设有到期日的抵押续期须原期满前登记，分属两地两业主的一份文件不能仅因同一抵押覆盖两地 | 仅业主签署的延期书，识别及未清声明合规，非持有人宣誓路径；给定登记与第二业主签名，两地均核签署
theorem mortgageExtension (maturity filed : Nat) (firstOwner secondOwner inSecond : Bool) :
    let first := filed < maturity+5 ∧ firstOwner=true
    let second := filed < maturity+5 ∧ secondOwner=true ∧ inSecond=true
    (first ∧ ¬second ↔ filed < maturity+5 ∧ firstOwner=true ∧ (secondOwner=false ∨ inSecond=false)) := by
  dsimp only
  grind

--@ 43874 | 忽略抵押文件所写基础债到期日会将五年窗误换成登记起三十五年，债到期在第三十周年才等长 | Deutsche Bank解释，年格点，文件明确写明基础债到期日，未展期且无其他无效事由
theorem debtDate (recorded maturity : Nat) :
    (maturity+5 = recorded+35 ↔ maturity=recorded+30) ∧
    (maturity+5 < recorded+35 ↔ maturity < recorded+30) := by
  omega

--@ 43877 | 时效已届的同一交易反诉仍可抵原告主张部分，正超额不可仅靠该例外回收 | 以原告起诉时评估时效，时效内则本条不截短，州原告同规则
theorem staleCounter (plaintiff counter filed expiry : Nat) (same : Bool) :
    let amount := if filed ≤ expiry then counter else if same=true then min plaintiff counter else 0
    (amount < counter ↔ expiry < filed ∧ (plaintiff < counter ∨ same=false ∧ 0 < counter)) := by
  dsimp only
  grind

--@ 43878 43882 43883 | 直接与监管侵权同现三十五年及发现七年字样，2014过渡条使仅直接路径及时的差集可明确刻画 | 依2014 c.145 §8，单次未成年行为、同因果发现，成年日到发现及起诉的周年数，监管含§3A转引，不判定基础责任
theorem retroactiveAsymmetry (discovery suit : Nat) (afterAct : Bool) :
    let direct := suit ≤ max 35 (discovery+7)
    let supervisor := (afterAct=true ∧ suit≤35) ∨ suit≤discovery+7
    (direct ∧ ¬supervisor ↔ afterAct=false ∧ discovery+7 < suit ∧ suit≤35) ∧
    (supervisor → direct) := by
  dsimp only
  grind

--@ 43878 43883 | 公共雇主一般三年规则被取代后，至少发现七年路径独立存在，旧行为不能自动套三十五年 | 假定普通起算、发现均在年零成年日，§4C½(ii)过渡，排除终局判决、免疫等；§3A普通窗仅对照
theorem commonwealthReferral (years : Nat) (covered afterAct : Bool) :
    let period := if covered=true then (if afterAct=true then 35 else 7) else 3
    (years>3 ∧ years≤period ↔ years>3 ∧ covered=true ∧ (years≤7 ∨ (afterAct=true ∧ years≤35))) := by
  dsimp only
  grind

--@ 43879 | 医疗过错中遗留异物排除七年终限，仍有发生后三年窗，两种判定差集须发生迟于行为四年 | 成人，无其他中止，以有效起算时点为输入，不作实际发现判断
theorem foreignObject (act accrual suit : Nat) (object : Bool) :
    let ordinary := suit ≤ accrual+3 ∧ suit≤act+7
    let special := suit ≤ accrual+3 ∧ (object=true ∨ suit≤act+7)
    (special ∧ ¬ordinary ↔ object=true ∧ act+7<suit ∧ suit≤accrual+3) ∧
    (special → ¬ordinary → act+4<accrual) := by
  dsimp only
  grind

--@ 43880 | 司法解释相异或推翻旧解任一即可启动特殊一年窗，单以推翻为准会漏相异但未明示推翻者 | 同一州或联邦法条、补发工资请求基于该新解，另法特别期间排除
theorem backPayRule (start filed : Nat) (differs overrules : Bool) :
    let timely := filed≤start+1
    let sufficient := (differs=true ∨ overrules=true) ∧ timely
    (sufficient ∧ overrules=false ↔ differs=true ∧ overrules=false ∧ filed≤start+1) := by
  dsimp only
  grind

--@ 43881 | 事故三年封顶，第三十个月以后才知身份所得余窗短于六月，两处书面通知都须三十日内 | 司机未表明本人或车主、时间地点事实完整；起诉在知悉后且单位月，通知单位日
theorem unnamedDriver (learn suit police registrar : Nat) :
    let endTime := min (learn+6) 36
    let timely := max police registrar ≤ 30 ∧ learn≤suit ∧ suit≤endTime
    (endTime < learn+6 ↔ 30 < learn) ∧
    (timely → police≤30 ∧ registrar≤30 ∧ learn≤36) := by
  dsimp only
  omega

--@ 43884 | 被贩运者未成年时起算取十八岁，成年受害者取解脱，威胁致逾期可排除时效抗辩 | 成年日和解脱日同历纪年，合格因果威胁外给，无另外失能，能否主张非实体胜诉
theorem traffickingDefense (age18 freed suit : Nat) (child duress : Bool) :
    let start := if child=true then age18 else freed
    let defense := start+3 < suit ∧ duress=false
    (defense ∧ suit ≤ freed+3 ↔ child=true ∧ duress=false ∧ age18+3<suit ∧ suit≤freed+3) := by
  dsimp only
  grind

--@ 43886 43887 | 消费者罚则走四年例外，普通罚没私人一年或州两年；同日起算时州与私人差集集中于第二年 | 假设罚没分别归合格起诉方，§5A包括总检察长，日历同年同日起算
theorem consumerPenalties (elapsed : Nat) (state consumer : Bool) :
    let limitN := if consumer=true then 4 else if state=true then 2 else 1
    (elapsed≤limitN ∧ elapsed>2 ↔ consumer=true ∧ 2<elapsed ∧ elapsed≤4) ∧
    (consumer=false → elapsed=2 → (elapsed≤limitN ↔ state=true)) := by
  dsimp only
  grind

--@ 43888 43890 43854 | 一般民权三年期在起算时未成年或因精神疾病无能力可从障碍消除日起算，冲突特别规定另行 | 无其他专门行政前置；不以本条改写151B申诉期限；法定能力判断外给
theorem disabledCivilClaim (removed filed alternate : Nat) (minor incapacitated specialRule : Bool) :
    let usual := if minor=true ∨ incapacitated=true then removed+3 else 3
    let deadline := if specialRule=true then alternate else usual
    (specialRule=false ∧ filed>3 ∧ filed≤deadline ↔ specialRule=false ∧ (minor=true ∨ incapacitated=true) ∧ 3<filed ∧ filed≤removed+3) := by
  dsimp only
  grind

--@ 43891 43892 | 战时因敌国身份不能诉的期间与被告州外居住可计排除期分开，只要始终可送达，不能仅凭州外居住再加时 | Wilcox，设两种期间不重叠，外州借用阻却不适用，身份须确实致无法起诉，期限同单位
theorem excludedTime (base war abroad : Nat) (wartime alwaysServable : Bool) :
    let allowed := base+(if wartime=true then war else 0)+(if alwaysServable=true then 0 else abroad)
    (allowed = base ↔ (wartime=false ∨ war=0) ∧ (alwaysServable=true ∨ abroad=0)) := by
  dsimp only
  grind


--@ 43344 43356 | 民事中间程序依法可拘属通常例外，过高不合理保额重开路径且按重定合理数缴付才释 | 仅欠保被拘，无刑罪定罪等他项，过高性与合理金额由法院独立认定
theorem civilBail (paid chosen : Nat) (excess : Bool) :
    let right := ¬(excess=false)
    let release := excess=true ∧ chosen≤paid
    (right ∧ ¬release ↔ excess=true ∧ paid<chosen) ∧ (release → right) := by
  dsimp only
  grind

--@ 43344 43361 | 重罪明确列因阻普通当然路径但不当然堵上级法院裁量，依刑事定罪拘押独立排除 | 只对比§1与§25首段，排除传证和出庭目的，不能以此否定其他救济
theorem discretionLimits (felony expressed convicted political : Bool) :
    let asRight := convicted=false ∧ ¬(felony=true ∧ expressed=true)
    let discretion := convicted=false ∧ political=false
    (discretion ∧ ¬asRight ↔ convicted=false ∧ political=false ∧ felony=true ∧ expressed=true) := by
  dsimp only
  grind

--@ 43355 43377 43380 | 跨郡签发不改变法定返送对象，在庭签署人与非在庭签署人不同 | §§2、4、6文字指定列名法院、SJC或其法官受理返送，通常在庭由书记，否则签发司法官；送达者合格
theorem issuingAndReturn (court sitting clerk sjc otherCounty : Bool) :
    let issue := court=true ∧ (sitting=clerk)
    let complete := issue ∧ sjc=true
    (complete ∧ otherCounty=true ∧ clerk=false ↔ court=true ∧ sitting=false ∧ clerk=false ∧ sjc=true ∧ otherCounty=true) := by
  dsimp only
  grind

--@ 43366 43381 43382 | 被拘人不知名须可识别描述，保管者姓名职务不明可用假名；申请书不知名仍须描述 | 书面签署宣誓等已具备，固定两方均不知姓名、保管职务不明，假名仅在令状层
theorem unknownNames (described whoHeld fictitious served : Bool) :
    let petition := described=true ∧ whoHeld=true
    let writ := described=true ∧ fictitious=true ∧ served=true
    (writ ∧ ¬petition ↔ described=true ∧ fictitious=true ∧ served=true ∧ whoHeld=false) := by
  dsimp only
  grind

--@ 43366 43362 | 副本已要求且遭拒可不附申请，缴费六小时不交才达到本题二百元罚没节点 | 限明拒且持续未交，§3另有足由未能要求路径；§26合格官员按持续拒绝分支测
theorem refusalClock (hours : Nat) (refused excused tender : Bool) :
    let exceptCopy := refused=true ∨ excused=true
    let penalty := if refused=true ∧ tender=true ∧ hours≥6 then 200 else 0
    (exceptCopy ∧ penalty=0 ↔ (refused=true ∨ excused=true) ∧ (refused=false ∨ tender=false ∨ hours<6)) := by
  dsimp only
  grind

--@ 43379 43383 | 非郡警副警或狱吏的民职看管人也可能同时适用专用令式与运输费预付条件 | 民职人员身份独立输入，监内另算；只判费用要件，不判其他抗命事由
theorem transportAndForm (listed jail civil paid tendered : Bool) :
    let alternate := listed=false
    let feeDefense := (jail=true ∨ civil=true) ∧ ¬(paid=true ∨ tendered=true)
    (alternate ∧ feeDefense ∧ jail=false ↔ listed=false ∧ jail=false ∧ civil=true ∧ paid=false ∧ tendered=false) := by
  dsimp only
  grind

--@ 43346 43347 43348 | 在押者因病转移危险经证实可改地检查，不消除书面陈述及非特免者宣誓 | §11签名及押因副本另具，危险已在陈述列明并确实妨碍到庭；审查变通由法官选择
theorem infirmPrisoner (official capacity illness proved sworn : Bool) :
    let oathOK := (official=true ∧ capacity=true) ∨ sworn=true
    let produce := illness=false
    let alternative := illness=true ∧ proved=true
    (alternative ∧ oathOK ∧ sworn=false ↔ official=true ∧ capacity=true ∧ illness=true ∧ proved=true ∧ sworn=false) ∧
    (alternative → ¬produce) := by
  dsimp only
  grind

--@ 43349 43350 43353 | 法院不在庭须向法官返送，在庭可转法院，不论是否延期判前临时看管与迅速审查分开 | 只判向法官返送路径，及时简审已启动，延期不推自动延长拘押
theorem returnForum (sitting judge returned finalOrder adjourned : Bool) :
    let proper := returned=true ∧ (sitting=true ∨ judge=true)
    let canAdjourn := proper ∧ adjourned=true
    let interim := proper ∧ finalOrder=false
    (canAdjourn ∧ ¬interim ∧ sitting=false ↔ returned=true ∧ judge=true ∧ adjourned=true ∧ finalOrder=true ∧ sitting=false) := by
  dsimp only
  grind

--@ 43351 43352 43359 | 未示合法拘束原因时仍须分别检查在州利害关系人通知与刑事控诉时州代理人通知 | 利害关系人与代理人均州内或均州外，外州未另令，已完成实体审查
theorem releaseNotices (cause inState interestedNotice criminal prosecutionNotice : Bool) :
    let ready := cause=false ∧ (inState=false ∨ interestedNotice=true) ∧ (criminal=false ∨ prosecutionNotice=true)
    (cause=false ∧ ¬ready ↔ cause=false ∧ ((inState=true ∧ interestedNotice=false) ∨ criminal=true ∧ prosecutionNotice=false)) := by
  dsimp only
  grind

--@ 43354 43357 43358 | 合法拘押下不可保与可保但担保不足都会还押，仅后者须列保额和出庭法院，必要带庭可另签令 | 刑事欠保，§21合资格法官，排除违法羁押释放及其他保释法例外
theorem bailReturn (bailable sufficient necessary : Bool) :
    let formal := bailable=true ∧ sufficient=false
    let remand := bailable=false ∨ formal
    let writ := necessary=true ∧ bailable=true
    (remand ↔ ¬(bailable=true ∧ sufficient=true)) ∧
    (remand ∧ writ ↔ formal ∧ necessary=true) := by
  dsimp only
  grind

--@ 43360 | 原刑事释放因证据或拘押重大瑕疵时再捕须充分证据和合法程序；起诉等另为例外 | 仅同一原因，另项概括起诉、定罪或有管辖记录法院欠保收押；例外排除禁令不创拘押权
theorem recommitment (priorDefect sufficient legal other : Bool) :
    let barred := ¬(other=true ∨ priorDefect=true ∧ sufficient=true ∧ legal=true)
    (barred ∧ priorDefect=true ↔ other=false ∧ priorDefect=true ∧ (sufficient=false ∨ legal=false)) := by
  dsimp only
  grind

--@ 43363 43364 43365 | 无充分理由拒执时强制遵令与另发提人令可并行，郡警按此收押另限外郡 | §§27–29固定拒执和发令权限，另发提人令为裁量；只看郡警或副职
theorem custodianOrder (home jail : Nat) (failure excuse : Bool) :
    let compel := failure=true ∧ excuse=false
    let precept := failure=true
    let otherCounty := home ≠ jail
    (precept ∧ ¬(compel ∧ otherCounty) ↔ failure=true ∧ (excuse=true ∨ home=jail)) := by
  dsimp only
  grind

--@ 43367 43368 43369 | 意图规避而转移可早于发令触发四百元，送达抗拒或已送违令另涉藐视 | 分列各路径，不叠加罚没；普通法权利实体条件另给，本题仅算同时无抗命与无收执拒绝时的规避路径
theorem evasionStages (evade moved refusal resisted disobeyed : Bool) :
    let avoidance := if evade=true ∧ moved=true then 400 else 0
    let refusePenalty := if refusal=true then 400 else 0
    let contempt := resisted=true ∨ disobeyed=true
    (avoidance>refusePenalty ∧ ¬contempt ↔ evade=true ∧ moved=true ∧ refusal=false ∧ resisted=false ∧ disobeyed=false) := by
  dsimp only
  grind

--@ 43371 | 联邦执法官合法充分司法程序看管排除直接提走，不抹去保留的效力审查文字 | 仅州章授权文字，实际联邦优先和审查权限外给，非州法院可命联邦机关放人
theorem marshalCustody (marshal valid competent reviewAllowed : Bool) :
    let barred := marshal=true ∧ valid=true ∧ competent=true
    (barred ∧ reviewAllowed=true → ¬(valid=false ∨ competent=false)) ∧
    (marshal=true ∧ ¬barred ↔ marshal=true ∧ (valid=false ∨ competent=false)) := by
  dsimp only
  grind

--@ 43372 43373 43374 | 本人意愿之外未成年人合法监护方异议也可触发无程序拘押路径，宣誓申请后应通知全体已知看管者 | 申请人有理由相信，排除合法定罪服刑，适当遗嘱认证法院事实完整，非必然释放
theorem probatePetition (minor personal custodian due petition : Bool) :
    let wrong := due=false ∧ (personal=true ∨ minor=true ∧ custodian=true)
    let notify := wrong ∧ petition=true
    (notify ∧ personal=false ↔ due=false ∧ minor=true ∧ custodian=true ∧ petition=true ∧ personal=false) := by
  dsimp only
  grind

--@ 43375 43376 43378 | 调查不能获得满意信息、确定争点或提供救济之一即须通知地区检察官，证人等费用州付还需无力及批准 | §38听审中判令救济难以提供为输入；批准含法院或检察官，后者另诉为可选
theorem examinationRelief (information determination relief inability approved : Bool) :
    let notify := information=false ∨ determination=false ∨ relief=false
    let pay := inability=true ∧ approved=true
    (¬notify ∧ pay ↔ information=true ∧ determination=true ∧ relief=true ∧ inability=true ∧ approved=true) := by
  dsimp only
  grind


--@ 43370 43879 | 取得章内罚没赔偿不封普通法非法监禁诉权，也不因取得时间更晚就重置三年 | 无其他中止，原诉因发生至今整周年，罚没已获且晚于发生；仅测试法定时效与不阻却
theorem falseImprisonment (accrual recovery filing : Nat) (h : accrual ≤ recovery) :
    let timely := filing ≤ accrual+3
    let mistaken := filing ≤ recovery+3
    (mistaken ∧ ¬timely ↔ accrual+3<filing ∧ filing≤recovery+3) ∧ (timely → mistaken) := by
  dsimp only
  omega

--@ 43375 43376 | 在有意修改既有通信或会面令时须先通知各方；未能提供适当救济也须另通知检察官 | 以已有令且已履行其他调查为前提，适当性外给，检察官是否提起诉讼独立
theorem probateModification (notice modify adequate da : Bool) :
    let good := (modify=true → notice=true) ∧ (adequate=false → da=true)
    (good ∧ modify=true ∧ da=false ↔ modify=true ∧ notice=true ∧ adequate=true ∧ da=false) := by
  dsimp only
  grind


--@ 43894 43904 | 单因破产答辩而退诉的零费用不能支持同因未付费用中止；有可执行未清额时仅属裁量 | §2单因即退与普通已判费退诉对照，后诉同因；非已经实体裁判阻却
theorem priorCosts (cost paid : Nat) (bankruptcy : Bool) :
    let payable := if bankruptcy=true then 0 else cost
    let stay := paid < payable
    (stay ↔ bankruptcy=false ∧ paid<cost) ∧ (paid≥cost → ¬stay) := by
  dsimp only
  grind

--@ 43895 43929 | 双方分胜各得本项证据费，双倍费用仍仅倍增其余项目；一概加倍多计恰等本项证据费 | 分别胜负、费用可分，争点仅证据相关支出和其他可加倍费用，无重复计取
theorem splitCounts (wonLost wonWon other : Nat) :
    let taxed := wonWon+2*other
    let wrong := 2*(wonWon+wonLost+other)
    wrong-taxed = wonWon+2*wonLost ∧ (wrong=taxed ↔ wonWon=0 ∧ wonLost=0) := by
  dsimp only
  omega

--@ 43897 43902 | 无明文费用的普通裁量以上例法定同类额为限，不否定法院可令动议者缴费作为准许条件 | 费用额度与是否附条件分别测，未推定条件性费用脱离上限或必准动议
theorem residualCosts (amount analog : Nat) (condition paid : Bool) :
    let amountOK := amount≤analog
    let passes := amountOK ∧ (condition=false ∨ paid=true)
    (amountOK ∧ ¬passes ↔ amount≤analog ∧ condition=true ∧ paid=false) := by
  dsimp only
  grind

--@ 43898 43899 43900 43901 | 以州名义为私人利益起诉时费用回归私人；州本身败诉按假想胜诉收款方确定支出官，州胜诉排律师差旅 | 有见证副本；收款方假设州或郡，胜诉端仅测律师旅费排除
theorem stateParty (other travel : Nat) (privateUse loses county : Bool) :
    let countyPays := privateUse=false ∧ loses=true ∧ county=true
    let statePays := privateUse=false ∧ loses=true ∧ county=false
    let allowed := if privateUse=false ∧ loses=false then other else other+travel
    ((countyPays ∨ statePays) ↔ privateUse=false ∧ loses=true) ∧
    (allowed<other+travel ↔ privateUse=false ∧ loses=false ∧ travel>0) := by
  dsimp only
  grind

--@ 43903 43905 43906 | 申请到场可由律师通知或记入案卷，承担费用方提起异议后对方预先执行须等额获批担保 | 及时书面要求且可上诉，按书记核费后向原庭异议，担保人及返还条件齐备
theorem costAppeal (cost bond : Nat) (written docket notified approved : Bool) :
    let taxedProperly := ¬(written=true ∨ docket=true) ∨ notified=true
    let execute := taxedProperly ∧ cost=bond ∧ approved=true
    (execute ∧ notified=false ↔ written=false ∧ docket=false ∧ notified=false ∧ bond=cost ∧ approved=true) := by
  dsimp only
  grind

--@ 43906 43907 | 上诉后返还未准部分，若上诉费用另判给对方并从本案额扣，结余仅在核准额覆盖时不为负 | 已凭担保预取，未准额及扣费均不超相应额；不计独立执行选择
theorem disallowedCosts (original allowed appeal : Nat) (h : allowed ≤ original) :
    let refund := original-allowed
    let remainder := original-refund-appeal
    (remainder=allowed-appeal) ∧ (remainder=0 ↔ allowed≤appeal) := by
  dsimp only
  omega

--@ 43908 43912 | 高院按是否成争点、地区法院原告按被告是否到庭定列示律师费，两金额不同恰在标志相异 | 仅法定可核项目，美分，不等于市场律师费；不含开庭费等
theorem taxedCounsel (joined appearance : Bool) :
    let upper := if joined=true then 250 else 125
    let lower := if appearance=true then 250 else 125
    (upper ≠ lower ↔ joined ≠ appearance) ∧ (lower<upper ↔ joined=true ∧ appearance=false) := by
  dsimp only
  grind

--@ 43911 | 必要且实际使用的图件等一般上限五百，无特别令时终判前宣誓申请缺一即失路径 | 胜方，展示常规最高值，不保证足额获给
theorem trialMaterials (expense filed judgment : Nat) (needed used : Bool) :
    let cap := if needed=true ∧ used=true ∧ filed<judgment then min 500 expense else 0
    (cap=500 ↔ expense≥500 ∧ needed=true ∧ used=true ∧ filed<judgment) ∧ cap≤expense := by
  dsimp only
  grind

--@ 43914 43915 43916 | 常规费用即时准予按三项贫困依据取任一，恰125%包含在内，额外费用不走该自动路径 | 非在押人，开案时法定宣誓式完整；公共福利和必要生活压力各为独立输入，不含律师费
theorem initialIndigence (income floor : Nat) (benefits hardship extra regular : Bool) :
    let low := 100*income ≤ 125*floor
    let automatic := regular=true ∧ extra=false ∧ (benefits=true ∨ low ∨ hardship=true)
    (regular=true ∧ extra=false ∧ ¬automatic ↔ regular=true ∧ extra=false ∧ benefits=false ∧ hardship=false ∧ 4*income>5*floor) := by
  dsimp only
  grind

--@ 43915 43916 | 原宣誓及上诉均拒付时五日窗按较晚计算，补充申请另须在案且未曾获准 | 随起诉递交，延长期按绝对日输入，无上诉以同日占位；假设补充申请人现已贫困
theorem conditionalFiling (denial appeal extension pay : Nat) (pending granted : Bool) :
    let endTime := max extension (max (denial+5) (appeal+5))
    let supplement := pending=true ∧ granted=false
    (pay≤endTime ∧ denial+5<pay ∧ supplement ↔ denial+5<pay ∧ (pay≤extension ∨ pay≤appeal+5) ∧ pending=true ∧ granted=false) := by
  dsimp only
  grind

--@ 43916 43919 | 额外费用已认定合理必要时不得径拒，仍可用实质等价且不损权的低价替代，分担另须听审 | 不把替代、部分支付、拒绝混同，假设贫困已认定，原额为正
theorem alternativeExpense (original substitute : Nat) (same harm hearing capable : Bool) :
    let replacement := substitute<original ∧ same=true ∧ harm=false
    let share := capable=true ∧ hearing=true
    (replacement ∧ ¬share ↔ substitute<original ∧ same=true ∧ harm=false ∧ (capable=false ∨ hearing=false)) := by
  dsimp only
  grind

--@ 43918 43919 | 同额回收下，较便宜等效替代可能反而触发三倍门槛，差集为新额三倍开至旧额三倍闭 | 州确已按新额支付，替代获准无权利损害，无其他免收，分别比较两种完整场景
theorem repaymentInversion (original alternative proceeds : Nat) :
    let full := 3*original < proceeds
    let reduced := 3*alternative < proceeds
    (reduced ∧ ¬full ↔ 3*alternative<proceeds ∧ proceeds≤3*original) ∧
    (reduced → ¬full → alternative<original) ∧
    (alternative≤original → full → reduced) := by
  dsimp only
  omega

--@ 43918 43920 | 两同额负担人应均分应缴费用；通知或各自满三十日后放余额，均入管理付款回收记录 | 总应缴为偶数，超过三倍的裁判，一人已接通知另一人未接，按日满三十后计，台账记录完整
theorem paymentRecord (half daysA daysB : Nat) (noticeA noticeB : Bool) :
    let aReady := noticeA=true ∨ 30≤daysA
    let bReady := noticeB=true ∨ 30≤daysB
    (aReady ∧ ¬bReady ↔ (noticeA=true ∨ 30≤daysA) ∧ noticeB=false ∧ daysB<30) ∧
    (half+half=2*half) := by
  dsimp only
  grind

--@ 43914 43922 43344 | 对机关的在押人免收申请须看§29程序，§248第1条可认知请求排除；行政负担免发分付令不等于无支付能力 | 适格在押人对州县机关，非人身保护分支程序齐，贫困基础另成立，排除项按可认知性而非名称
theorem inmateScope (writ incapable burden : Bool) :
    let order := writ=false ∧ incapable=false ∧ burden=false
    let eligible := writ=false ∧ incapable=true
    (writ=false ∧ ¬order ∧ ¬eligible ↔ writ=false ∧ incapable=false ∧ burden=true) ∧
    (writ=true → ¬order) := by
  dsimp only
  grind

--@ 43922 | 同一平均余额下首付达十元而月扣未达恰在五十至不足百元 | 适用分付令，无不足支付或过重行政负担，两个不同平均期人为保持等值，欠费足，无舍入
theorem inmatePlan (balance : Nat) :
    let initial := 20*balance ≥ 1000
    let monthly := 10*balance ≥ 1000
    (initial ∧ ¬monthly ↔ 50≤balance ∧ balance<100) ∧ (monthly → initial) := by
  dsimp only
  omega

--@ 43925 43926 | 动产返还案原告获胜不随判赔额排除费用，交存清偿要约前已生费另受保障 | 取原告为胜方与否及法定全额交存要约，不重复给付，比较有权主张的前后两个时间段
theorem replevinOffer (prior later : Nat) (offer winner : Bool) :
    let costs := (if offer=true ∨ winner=true then prior else 0)+(if winner=true then later else 0)
    (costs<prior+later ↔ winner=false ∧ (later>0 ∨ offer=false ∧ prior>0)) := by
  dsimp only
  grind

--@ 43927 43928 | 本可合并而分诉通常只取一案费用，同时审理裁减有单案地板，等额时两界相合 | 两案等额均由原告胜，无法院听后另令，限共同适用和同一费用项目
theorem joinedCharges (ordinary granted : Nat) :
    let ceiling := granted≤ordinary
    let lower := ordinary≤granted
    (ceiling ∧ lower ↔ granted=ordinary) ∧ (ordinary>0 → ¬(2*ordinary≤ordinary)) := by
  dsimp only
  omega


--@ 43920 | 付款凭证转送须附令核本，年报十二月一日前含当天，二者不能相互代替 | 已发州付款令，仅计凭证与令核本及年报时点金额用途，不涵盖其他记录内容
theorem administratorReport (month day : Nat) (voucher certified content : Bool) :
    let ontime := month<12 ∨ month=12 ∧ day≤1
    let handoff := voucher=true ∧ certified=true
    (ontime ∧ content=true ∧ ¬handoff ↔ ontime ∧ content=true ∧ (voucher=false ∨ certified=false)) := by
  dsimp only
  grind

--@ 43905 43906 | 双方都可向原庭或其法官提核费异议，但仅上诉方承担费用时被上诉方才走§21预先执行 | 假设单方提起，具足批准担保，费用仅一方应负
theorem bothSidesAppeal (plAppeals plOwes pendingCourt itsJustice : Bool) :
    let forum := pendingCourt=true ∨ itsJustice=true
    let execute := forum ∧ (plAppeals=plOwes)
    (forum ∧ ¬execute ↔ forum ∧ ((plAppeals=true ∧ plOwes=false) ∨ plAppeals=false ∧ plOwes=true)) := by
  dsimp only
  grind


--@ 41542 41550 41554 | 单法官可主持陪审庭，若四人以上到场即具全庭权限，七人足额时门槛等于严格多数 | 仅法定一首六陪编制及§20现场权限，非一般审判及投票法定人数
theorem singleAndFull (present : Nat) :
    let complement := (1:Nat)+6
    (present≥4 ↔ 2*present>complement) ∧ (1≤present ∧ ¬present≥4 ↔ present=1 ∨ present=2 ∨ present=3) := by
  dsimp only
  omega

--@ 41543 41584 43895 | 轻率等上诉两院列双费用和年息十二，证据费只收一次；中院另列获准异议 | 仅比较各条明示范围和选择全给的一整年，非当然处罚，假定证据和其他费已分
theorem appealPenalty (debt single other : Nat) (appeal exceptions abusive : Bool) :
    let sjc := abusive=true ∧ appeal=true
    let appealsCourt := abusive=true ∧ (appeal=true ∨ exceptions=true)
    let maximum := 100*(single+2*other)+12*debt
    (appealsCourt ∧ ¬sjc ↔ abusive=true ∧ exceptions=true ∧ appeal=false) ∧
    maximum = 100*(single+other)+100*other+12*debt := by
  dsimp only
  grind

--@ 41545 41547 41551 41552 | 两岛郡全庭案件按Bristol庭处理，Taunton或New Bedford在公务需要时可移Fall River | 按通常规则既定期次，§14另郡权限保留，不等于任何案件均自动移送；仅§18特别路径
theorem islandSitting (dukes nantucket taunton newBedford need : Bool) :
    let routed := dukes=true ∨ nantucket=true
    let move := routed ∧ (taunton=true ∨ newBedford=true) ∧ need=true
    (routed ∧ ¬move ↔ routed ∧ (need=false ∨ (taunton=false ∧ newBedford=false))) := by
  dsimp only
  grind

--@ 41548 41549 | 适格刑事异议可由主审命全州期开庭，非列举郡另有拖延等或需加速认定时强制认证 | 历史异议文字，排除c.278特别程序，限定SJC或高院主审，不作现今可用性推断
theorem criminalExceptions (named frivolous speed order : Bool) :
    let mandatory := named=false ∧ (frivolous=true ∨ speed=true)
    let authorized := order=true
    (authorized ∧ ¬mandatory ↔ order=true ∧ (named=true ∨ frivolous=false ∧ speed=false)) := by
  dsimp only
  grind

--@ 41555 41556 41542 | 七席法定薪额合计固定，年度职务支出凭证与全庭审账不替代 | 仅按第22条版本列薪基数，全部满年且无休假或其他调薪，费用同时属于审账类；非当期实发
theorem certifiedExpenses (expenses : Nat) (certified audited : Bool) :
    let salary := 232101+6*226187
    let payable := salary + (if certified=true ∧ audited=true then expenses else 0)
    salary=1589223 ∧ (salary<payable ↔ certified=true ∧ audited=true ∧ expenses>0) := by
  dsimp only
  grind

--@ 41558 41585 | 两级退休再任各次九十日上限相同，SJC全庭另有临时缺位要求 | 各自列册、在资格期且本人同意，比较本院任务；不以单次上限推出累计上限
theorem retiredDuties (first second : Nat) (vacancy full : Bool) :
    let upper := first≤90 ∧ (full=false ∨ vacancy=true)
    let lower := first≤90
    (lower ∧ ¬upper ↔ first≤90 ∧ full=true ∧ vacancy=false) ∧
    (first=90 → second=90 → first+second>90 ∧ second≤90) := by
  dsimp only
  grind

--@ 41559 | 残障法律援助项目拨款与合同目标或其他服务衡量指标并列，任缺一类影响支持路径 | 合格援助组织和列名联邦福利，私人律师份额如适用另已具备；不推个人给付
theorem disabilityProject (funded goals measures disability : Bool) :
    let support := funded=true ∧ disability=true ∧ (goals=true ∨ measures=true)
    (support ∧ goals=false ↔ funded=true ∧ disability=true ∧ measures=true ∧ goals=false) := by
  dsimp only
  grind

--@ 41560 41561 41562 | 绩效保密问卷最低二十五份，四年界两周期只交于十八个月，未达标且未完成计划另涉纪律程序 | 法官在职至少一年，均为按期匿名回收有效问卷，区分进入改进计划与未完成
theorem evaluationCalendar (months responses : Nat) (passed completed : Bool) :
    let early := 25≤responses ∧ 12≤months ∧ months≤18
    let senior := 25≤responses ∧ 18≤months ∧ months≤36
    let discipline := passed=false ∧ completed=false
    (early ∧ senior ↔ responses≥25 ∧ months=18) ∧
    (early ∧ senior ∧ discipline ↔ 25≤responses ∧ months=18 ∧ passed=false ∧ completed=false) := by
  dsimp only
  grind

--@ 41563 41568 | 受邀律师可纳入法官会议，不能由此自动推满足针对法官培训规则 | 会议有规则或专令，培训资格取已另订批准和宣誓核证要求的制度；仅区分主体和手续
theorem conferenceTraining (judge invited rule approved sworn : Bool) :
    let meeting := judge=true ∨ invited=true
    let compliance := judge=true ∧ rule=true ∧ approved=true ∧ sworn=true
    (meeting ∧ ¬compliance ↔ meeting ∧ (judge=false ∨ rule=false ∨ approved=false ∨ sworn=false)) := by
  dsimp only
  grind

--@ 41564 41586 | 两院假期至多一年、复任再隔七年；两院满足相同时间条件时中院另受最高院首席批准 | 固定已达第七服务年，距退休逾一年，第二次合适目的无薪假，期限按同日月数
theorem leaveParity (duration sinceReturn : Nat) (approved : Bool) :
    let calendar := duration≤12 ∧ 84≤sinceReturn
    let appellate := calendar ∧ approved=true
    (calendar ∧ ¬appellate ↔ duration≤12 ∧ sinceReturn≥84 ∧ approved=false) ∧
    (appellate → duration+72≤sinceReturn) := by
  dsimp only
  grind

--@ 41565 41592 41583 | 中院年度估算应呈SJC首席，首席缺位由资深者代行，SJC是否采用不改变必须呈送及薪资项目 | 限年度估算含薪金和收入，其余项目齐全；首席不能履职含空缺生病或缺席
theorem estimateProtocol (absent senior sent salaries used : Bool) :
    let valid := senior=absent ∧ sent=true ∧ salaries=true
    (valid ∧ used=false ∧ absent=true ↔ senior=true ∧ absent=true ∧ sent=true ∧ salaries=true ∧ used=false) := by
  dsimp only
  grind

--@ 41557 41567 | 可因需要设置年度文书协助，不替代行政助理需经任用且任期随法院意愿 | 年度辅助人员与专任行政助理两类，假设已获必要资源，不表明有任期保障
theorem staffRoles (needed appointed retained : Bool) :
    let annual := needed=true
    let serving := appointed=true ∧ retained=true
    (annual ∧ ¬serving ↔ needed=true ∧ (appointed=false ∨ retained=false)) := by
  dsimp only
  grind

--@ 41566 | 无其他明示救济的监督纠错不自动容许越过成文法，仍需案内违宪判断 | 取监督权限文本门槛，另有充分实际救济、裁量及程序限制外给，不推准予
theorem supervisoryLimit (remedy caseJur unconstitutional : Bool) :
    let supervision := remedy=false
    let supersede := caseJur=true ∧ unconstitutional=true
    (supervision ∧ ¬supersede ↔ remedy=false ∧ (caseJur=false ∨ unconstitutional=false)) := by
  dsimp only
  grind

--@ 41571 41542 | 七名在位者免地区书记须多数、公共利益和充分理由并有申诉，较本院书记的明文门槛多两项 | 只取列举两种一般路径，未判实体理由与其他程序
theorem removalComplaint (votes : Nat) (publicGood cause complaint : Bool) :
    let own := 2*votes>7 ∧ publicGood=true
    let other := own ∧ cause=true ∧ complaint=true
    (own ∧ ¬other ↔ votes≥4 ∧ publicGood=true ∧ (cause=false ∨ complaint=false)) := by
  dsimp only
  grind

--@ 41572 41581 | 已获直接审查仍可能转回中院，另由中院报告时未先决定可退回，先前已由中院决定或§4A明文禁止的不能仅依§12转回 | 只取§12向下交办，待决，禁转例如对SJC原判求救济；另案由下级单审程序区分
theorem remandBarrier (previous exception4A direct report significant : Bool) :
    let available := previous=false ∧ exception4A=false
    let mayRemand := report=true ∧ significant=true ∧ previous=false
    (direct=true ∧ ¬available ↔ direct=true ∧ (previous=true ∨ exception4A=true)) ∧
    (mayRemand ∧ ¬available ↔ report=true ∧ significant=true ∧ previous=false ∧ exception4A=true) := by
  dsimp only
  grind

--@ 41573 41574 41576 41594 | 保留并报告的法律问题由全庭决定，理由简令和后续命令是替代形式；中院适当时可省理由 | 仅保留问题路线，记录与说明均齐，判后命令和简令为替代；不据此免除其他裁判要求
theorem reportedCases (reserved reported order reasons appropriate : Bool) :
    let full := reserved=true ∧ reported=true
    let finalStep := full ∧ (order=true ∨ reasons=true)
    let terse := appropriate=true ∧ order=true ∧ reasons=false
    (finalStep ∧ terse ↔ full ∧ appropriate=true ∧ order=true ∧ reasons=false) ∧
    (full ∧ ¬finalStep ↔ full ∧ order=false ∧ reasons=false) := by
  dsimp only
  grind

--@ 41575 | 刑案通常先于民案，未届十日不强制准备不妨碍一方自愿就绪 | 无另令，民案已轮到且无更早民案；不从十日届满推必强制
theorem argumentOrder (days : Nat) (pendingCriminal leftReady rightReady : Bool) :
    let voluntary := pendingCriminal=false ∧ (leftReady=true ∨ rightReady=true)
    (voluntary ∧ days≤10 ∧ leftReady=false ↔ pendingCriminal=false ∧ days≤10 ∧ leftReady=false ∧ rightReady=true) := by
  dsimp only
  grind

--@ 41578 41579 41580 | 两名SJC法官可走直接审查命令路径却不足进一步许可的三名，25名中院全员多数须13 | 固定上诉适格、直接和进一步各自理由均足，隔开判前与判后，排除选案合议庭另证；票数为同数假设
theorem reviewLevels (judges appeals : Nat) :
    let direct := judges≥2
    let further := judges≥3 ∨ 2*appeals>1+24
    (direct ∧ ¬further ↔ judges=2 ∧ appeals≤12) ∧
    (2*appeals>25 ↔ appeals≥13) := by
  dsimp only
  omega

--@ 41580 41581 | 只检查SJC许可会漏过合议庭多数证明，未作中院内部复审不阻进一步审查，报告亦可早于终判 | 审查许可为排除法定禁止的路径，固定适当实质理由，全院另证除外；报告要件独立
theorem nonexclusiveReview (panel votes high : Nat) (decided significant : Bool) :
    let certificate := 2*votes>panel
    let further := decided=true ∧ (certificate ∨ high≥3)
    let report := significant=true
    (further ∧ high<3 ↔ decided=true ∧ 2*votes>panel ∧ high≤2) ∧
    (report ∧ decided=false → ¬further) := by
  dsimp only
  grind

--@ 41582 | 受批准的中院规则可要求合理份数的可读复制件，仍不得强制印刷 | 仅§13形式限制，电子提交政策另计
theorem printRule (approved legible reasonable printing : Bool) :
    let copies := approved=true ∧ legible=true ∧ reasonable=true
    let proper := copies ∧ printing=false
    (copies ∧ ¬proper ↔ approved=true ∧ legible=true ∧ reasonable=true ∧ printing=true) := by
  dsimp only
  grind

--@ 41589 41591 41593 | 外地获批开庭须书记或助理到场，同时多处分庭不能超过任期内可到岗人数 | 五年书记、三年第一助理及四助理同时任职，无续任且每人同刻仅赴一处；地点及期次均已获准
theorem clerkSessions (years sessions : Nat) (boston approved : Bool) :
    let capacity := (if years<5 then 1 else 0)+(if years<3 then 5 else 0)
    let staffed := (boston=true ∨ approved=true) ∧ sessions≤capacity
    (staffed ∧ sessions>1 ∧ boston=false ↔ boston=false ∧ approved=true ∧ years<3 ∧ sessions>1 ∧ sessions≤6) := by
  dsimp only
  grind

--@ 41590 | 劳动关系最终命令的原始审查路径须命令终局且出自所列条之一 | 仅按法条旧机关名，实际继受机关及具体上诉另核
theorem laborFinalOrder (finalDecision firstAct secondAct : Bool) :
    let original := finalDecision=true ∧ (firstAct=true ∨ secondAct=true)
    (original ∧ firstAct=false ↔ finalDecision=true ∧ firstAct=false ∧ secondAct=true) := by
  dsimp only
  grind


--@ 41671 41686 41700 41751 | 普通初审通常一人，列名劳动程序需三人；八十二席全在位时同期二十七组合议后仅余一名 | 固定全部席位可派、同刻不兼、只比较明文编制与席数，非实际排期或审理能力
theorem parallelPanels (single panels : Nat) :
    let feasible := single+3*panels≤82
    (feasible → panels≤27) ∧
    (panels=27 → (feasible ↔ single≤1)) ∧
    (panels=0 → (feasible ↔ single≤82)) := by
  dsimp only
  omega

--@ 41674 41675 41703 | 依法上诉漏登后对方控请可致维持，事故所致且一年内请准补登可另得裁量，不复活担保 | 向高院民事上诉，原可依法受理，漏登且未推进；补登与原裁判维持均只测门槛
theorem missedEntry (elapsed anniversary : Nat) (lawful complaint accident : Bool) :
    let affirm := lawful=true ∧ complaint=true
    let restore := lawful=true ∧ accident=true ∧ elapsed≤anniversary
    (affirm ∧ ¬restore ↔ lawful=true ∧ complaint=true ∧ (accident=false ∨ anniversary<elapsed)) := by
  dsimp only
  grind

--@ 41676 41677 41683 | 常设开庭地点和书记常设办公室各有法源，变更庭期登记后通常十五日内张贴，另有指示例外 | Bristol列三地，跨地点延期不改变法定常设地，办公室另需指定
theorem annualPlaces (days : Nat) (listed designated recorded alternate : Bool) :
    let notice := recorded=true ∧ (days≤15 ∨ alternate=true)
    let regular := listed=true
    let office := designated=true
    (regular ∧ ¬office ∧ notice ∧ days>15 ↔ listed=true ∧ designated=false ∧ recorded=true ∧ alternate=true ∧ 15<days) := by
  dsimp only
  grind

--@ 41684 | 特别审查官五年任内可因故免职，其命令可上诉并须立即听审 | 限法院指定时间地点内案件排期等中间事项，年数自任命，未重任
theorem masterAppeal (elapsed : Nat) (removedForCause appealed : Bool) :
    let active := elapsed<5 ∧ removedForCause=false
    let immediate := active ∧ appealed=true
    (appealed=true ∧ ¬immediate ↔ appealed=true ∧ (elapsed≥5 ∨ removedForCause=true)) := by
  dsimp only
  grind

--@ 41685 41671 41596 | 高院行政副职不能据共管职责任意承接首席明授的庭内法官调派，调至他庭且有不服才有此申诉 | 本部门法官调派，必要性和事前步骤均具，限§10(ii)向审判庭首席路径
theorem assigningJudge (chief sameDepartment otherCourt aggrieved : Bool) :
    let transfer := chief=true ∧ sameDepartment=true
    let review := transfer ∧ otherCourt=true ∧ aggrieved=true
    (transfer ∧ ¬review ↔ chief=true ∧ sameDepartment=true ∧ (otherCourt=false ∨ aggrieved=false)) := by
  dsimp only
  grind

--@ 41687 41688 41693 | 多庭同时可集中陪审员并依法跨类使用，不开放把民案换到刑事席审，末日已开审可续 | 分别设民刑庭，普通§20排§29，§20A中央池与跨用令，§25续审为裁量
theorem jurorPool (sessions officers : Nat) (order wrongCase underway : Bool) :
    let swap := sessions>1 ∧ officers≤3 ∧ order=true
    let trial := wrongCase=false
    let extend := trial ∧ underway=true
    (swap ∧ ¬extend ↔ sessions>1 ∧ officers≤3 ∧ order=true ∧ (wrongCase=true ∨ underway=false)) := by
  dsimp only
  grind

--@ 41689 41691 | 书面命郡警召特别刑事陪审或大陪审团，不替代特别庭对具结者的书记书面传唤 | 仅§21特别庭及§23大陪审团召集命令的形式，普通庭到场义务另定
theorem specialSittings (written grand clerkSummons : Bool) :
    let assembly := written=true
    let appearance := written=true ∧ grand=false ∧ clerkSummons=true
    (assembly ∧ ¬appearance ↔ written=true ∧ (grand=true ∨ clerkSummons=false)) := by
  dsimp only
  grind

--@ 41692 | 待审实押通常先于人身保护，后者在列举顺序后于119先于138；检察官动议仍须获令才能越序 | 刑事业务庭期，适格第248章请求与普通类别，例以138案获特别优先
theorem custodyPriority (motion granted : Bool) :
    let rank138 := if motion=true ∧ granted=true then 0 else 4
    let held := (1:Nat)
    let juvenile := (2:Nat)
    let habeas := (3:Nat)
    held < juvenile ∧ juvenile < habeas ∧ (rank138<habeas ↔ motion=true ∧ granted=true) := by
  dsimp only
  grind

--@ 41695 | 土地权益民案弃陪审并经一方请求才可移土地庭，移后登记完成才触发受移庭管辖 | 已下移送令，比较实际先后为必要条件，不取代立即全送及登记义务
theorem landDocket (orderTime transmit entry : Nat) (land waived request : Bool) :
    let can := land=true ∧ waived=true ∧ request=true
    let transferred := can ∧ orderTime≤transmit ∧ transmit≤entry
    (can ∧ ¬transferred ↔ can ∧ (transmit<orderTime ∨ entry<transmit)) ∧
    (transferred → orderTime≤entry) := by
  dsimp only
  grind

--@ 41694 41707 | SJC对高院待决案的命令须入卷，Suffolk移入记录按民刑归不同书记，电子介质不免 | 限定转移入高院且有SJC命令，民事或刑事书记互斥，判决依令处分另核
theorem suffolkOrders (civil civilKeeper entered electronic : Bool) :
    let proper := civil=civilKeeper ∧ entered=true
    (electronic=true ∧ ¬proper ↔ electronic=true ∧ (civil≠civilKeeper ∨ entered=false)) := by
  dsimp only
  grind

--@ 41698 41687 | 同一起诉拘押多人必须全体加入才走民事庭期处理刑案例外，检方同意也不能独自补缺 | 仅普通适格候审者、本人已获通知，所在郡未开刑庭，已适当通知检方，法院仍可延期
theorem jointPetition (held joined : Nat) (consent civil : Bool) (h : joined ≤ held) :
    let grantable := civil=true ∧ consent=true ∧ (held<2 ∨ joined=held)
    (held≥2 → (civil=true ∧ consent=true ∧ ¬grantable ↔ civil=true ∧ consent=true ∧ joined<held)) := by
  dsimp only
  grind

--@ 41704 | Scituate指定地段和Charles河盆三市特定区域的双郡组合不同 | 仅§6两地理特例，郡号依次1 Norfolk、2 Plymouth、3 Middlesex、4 Suffolk，固定犯罪发生地，不推普通地点规则
theorem straddlingDistrict (scituate basin : Bool) (forum : Nat) :
    let inScope := (scituate=true ∧ (forum=1 ∨ forum=2)) ∨ (basin=true ∧ (forum=3 ∨ forum=4))
    (inScope ∧ forum≤2 ↔ scituate=true ∧ (forum=1 ∨ forum=2)) ∧
    (inScope ∧ 2<forum ↔ basin=true ∧ (forum=3 ∨ forum=4)) := by
  dsimp only
  grind

--@ 41706 41707 | 有效上诉后的保全延续至依送达令登记判决，SJC命令已入卷不能替代判决节点 | 无其他解保或失效，序号区分命令与依令判决，保全仅考察§8延续期
theorem rescriptTiming (order judgment now : Nat) :
    let recorded := order≤now
    let stands := now<judgment
    (recorded ∧ stands ↔ order≤now ∧ now<judgment) ∧
    (∃ n : Nat, order≤n ∧ n<judgment) ↔ order<judgment := by
  dsimp only
  constructor
  · rintro ⟨_,n,hn,hm⟩; omega
  · intro h; exact ⟨Iff.rfl,order,Nat.le_refl _,h⟩

--@ 41725 41740 41700 | 通常衡平原始并行权限在劳动争议禁令案改为高院专属且三法官，纯法定另依授予 | §2默认无另规，普通衡平、劳动禁令与另行法定事项区分；不处理并案
theorem laborException (labor statutory grantSuperior : Bool) :
    let superior := labor=true ∨ statutory=false ∨ grantSuperior=true
    let sjc := labor=false ∧ (statutory=false ∨ grantSuperior=false)
    let panel := if labor=true then 3 else 1
    (panel=3 ↔ labor=true) ∧
    (superior ∧ sjc ↔ labor=false ∧ statutory=false) := by
  dsimp only
  grind

--@ 41726 41732 41745 | 可在普通移地诉允许郡起诉亦可用另定地点，波士顿跨郡动议仍须合理通知 | 限定确有必要且便利时段，原郡非Suffolk，书记入卷另计
theorem equityVenue (transitory special convenient necessary notice : Bool) :
    let fileOK := transitory=true ∨ special=true
    let motion := fileOK ∧ convenient=true ∧ necessary=true ∧ notice=true
    (fileOK ∧ ¬motion ↔ fileOK ∧ (convenient=false ∨ necessary=false ∨ notice=false)) := by
  dsimp only
  grind

--@ 41728 | 近似原则案不强制加入并不当然免通知，二十年整仍不足以启用一般慈善意图例外 | 赠与人已故；仅看未加入承继人，书面意图须法院明认；次要条款合理偏离另计
theorem charitableDeviation (years : Nat) (special writtenFinding deviation : Bool) :
    let notice := deviation=false ∧ special=false ∧ ¬(20<years ∧ writtenFinding=true)
    (notice ↔ deviation=false ∧ special=false ∧ (years≤20 ∨ writtenFinding=false)) ∧
    (years=20 → special=false → deviation=false → notice) := by
  dsimp only
  grind

--@ 41729 41730 41731 | 衡平陪审地点本郡可依一方请求，SJC移外郡须全体；三个月内无常庭可另召陪审 | 实体请求和事实争点已形成，普通高院仅取§13明列路径，不推其他授权
theorem equityFactIssues (nextMonths : Nat) (sjc one allParties : Bool) :
    let other := sjc=true ∧ allParties=true
    let home := one=true ∨ allParties=true
    let summon := sjc=true ∧ 3<nextMonths
    (home ∧ summon ∧ ¬other ↔ sjc=true ∧ nextMonths>3 ∧ one=true ∧ allParties=false) := by
  dsimp only
  grind

--@ 41733 41734 41744 | 必要民事令状与适当执行可以并存，不取消两法院互不干预禁令的特别限制 | c.231 §§115、117、118例外输入，未逐一断适用，执行限自己授权范围
theorem equityProcess (necessary appropriate other exceptionApplies : Bool) :
    let blocked := other=true ∧ exceptionApplies=false
    let enforcement := necessary=true ∧ appropriate=true
    (enforcement ∧ ¬blocked ↔ necessary=true ∧ appropriate=true ∧ (other=false ∨ exceptionApplies=true)) := by
  dsimp only
  grind

--@ 41736 41752 | 非实体审理的程序行为在外地亦按庭上，律师取原卷仍须用途与备忘收据 | 记录代理人，备忘及收据均含简述，§9不推实体审理必非庭上
theorem originalPapers (merits purpose memo receipt : Bool) :
    let deemed := merits=false
    let papers := purpose=true ∧ memo=true ∧ receipt=true
    (deemed ∧ ¬papers ↔ merits=false ∧ (purpose=false ∨ memo=false ∨ receipt=false)) := by
  dsimp only
  grind

--@ 41741 | 同时须分摊者至少二人才满足列举的分担路径，返还动产可独立进入共同权限 | 仅§3首两项，责任同时存在按两名主体重叠区间测试，右端除外
theorem contribution (startA endA startB endB : Nat) (chattel : Bool) :
    let common := max startA startB < min endA endB
    ((common ∨ chattel=true) ∧ ¬common ↔ chattel=true ∧ (endA≤startA ∨ endA≤startB ∨ endB≤startA ∨ endB≤startB)) := by
  dsimp only
  grind

--@ 41742 | 职业摄影者本店样片继续展示在书面反对前后待遇不同，明知违法仅开启三倍裁量 | 固定州内广告使用、无书面同意且有实际损害，排除商品和创作者例外、新闻用途及其他抗辩
theorem portraitDisplay (objected display : Nat) (professional knows : Bool) :
    let claim := professional=false ∨ objected<display
    let treble := claim ∧ knows=true
    (treble ∧ professional=true ↔ professional=true ∧ objected<display ∧ knows=true) ∧
    (¬claim → ¬treble) := by
  dsimp only
  grind

--@ 41746 41747 | 分工争议自愿仲裁的特殊临时救济要求违反程序或裁决并有共同行动，单有罢工不够 | §6A限法定分工争议，对方遵守程序和裁决或雇主愿遵守，不推最终发令；普通§6另看无充分法律救济
theorem concertedAction (arbitration procedureBreach awardBreach collective remedy : Bool) :
    let special := arbitration=true ∧ (procedureBreach=true ∨ awardBreach=true) ∧ collective=true
    let regular := remedy=false
    (special ∧ ¬regular ↔ arbitration=true ∧ collective=true ∧ remedy=true ∧ (procedureBreach=true ∨ awardBreach=true)) := by
  dsimp only
  grind

--@ 41746 | 劳动争议紧急禁令名义无通知仍须提前告知代表或尽合理努力，单邮寄无收据不满足，五日不得续 | 其余不可免损害、宣誓、担保、记录条件具备，合理努力无法完成路径不以单纯邮寄构成
theorem shortOrder (days : Nat) (informed tried mailOnly receipt renew : Bool) :
    let evidence := (informed=true ∨ tried=true) ∧ (mailOnly=false ∨ receipt=true)
    let within := evidence ∧ days≤5 ∧ renew=false
    (within ∧ mailOnly=true ↔ (informed=true ∨ tried=true) ∧ mailOnly=true ∧ receipt=true ∧ days≤5 ∧ renew=false) := by
  dsimp only
  grind

--@ 41748 | 未全代表可继续送达至全受代表或已指派诉讼监护，三周连续刊登不自动补足代表 | 依遗嘱解释案已命登报，取首次起相邻三个周号，是否充分代表另给
theorem willNotice (first second third : Nat) (represented guardian : Bool) :
    let published := second=first+1 ∧ third=second+1
    let more := represented=false ∧ guardian=false
    (published ∧ more ↔ second=first+1 ∧ third=first+2 ∧ represented=false ∧ guardian=false) := by
  dsimp only
  grind

--@ 41749 | 十名州内住所原告或州内政治分支可提特定环境救济，紧急获免仅替代二十一日书面通知 | 非微小实际或可能损害、主旨环保法令违反及地点适格，紧急不可弥补须法院免除，履行计划抗辩独立
theorem residentsAndNotice (domiciled days : Nat) (town certified emergency waived : Bool) :
    let standing := domiciled≥10 ∨ town=true
    let timely := days≥21 ∧ certified=true
    let proceed := standing ∧ (timely ∨ emergency=true ∧ waived=true)
    (proceed ∧ days<21 ∧ domiciled<10 ↔ town=true ∧ emergency=true ∧ waived=true ∧ days<21 ∧ domiciled<10) := by
  dsimp only
  grind

--@ 41750 | 原建时噪声合规保留豁免也不解除夜间运营限制，迁址要同时满足地块和合规条件 | 依法要求迁址，地块所有时点已核，按整点且避开22与8边点；地方许可输入，非安全指引
theorem rangeHours (hour : Nat) (original parcel maintains allowed : Bool) :
    let immunity := original=true ∧ parcel=true ∧ maintains=true
    let closed := (22<hour ∨ hour<8) ∧ allowed=false
    (immunity ∧ ¬closed ∧ hour<8 ↔ immunity ∧ hour<8 ∧ allowed=true) ∧
    (closed → 8≤hour → hour>22) := by
  dsimp only
  grind


--@ 41739 35606 | 兼可诉的骚扰请求须及时提行政控诉，九十日等待可书面提前，不能突破三年界 | 固定151B可诉雇佣案件且无其他停止，期间均已计入，行政终裁及小雇主独立请求除外
theorem harassmentClock (mcad suit anniversary : Nat) (timely written : Bool) :
    let allowed := timely=true ∧ mcad≤suit ∧ (mcad+90≤suit ∨ written=true) ∧ suit≤anniversary
    (allowed ∧ suit<mcad+90 ↔ timely=true ∧ written=true ∧ mcad≤suit ∧ suit<mcad+90 ∧ suit≤anniversary) ∧
    (mcad+90>anniversary → allowed → written=true) := by
  dsimp only
  grind

--@ 41739 35606 | 及时提出行政控诉的重叠请求，预留等待期不足九十日且无书面同意时没有可用诉日 | 固定行政控诉日起至三年外限为非负日数，不裁判衡平停止及个案适当期间
theorem waitingGap (remaining : Nat) (written : Bool) :
    (∃ day : Nat, day ≤ remaining ∧ (90 ≤ day ∨ written=true)) ↔ 90≤remaining ∨ written=true := by
  constructor
  · rintro ⟨day,h,h1⟩; exact Or.imp_left (fun t => Nat.le_trans t h) h1
  · exact fun h => ⟨remaining,Nat.le_refl _,h⟩


--@ 41595 41671 41968 41981 | 高院、波士顿市庭与少年庭Suffolk及Middlesex四组按列示席位占125，审判庭其余上界268 | 普通及特别共393，选定四组不交叉，数为明文席位未扣空缺或计算其他续列编制
theorem seatBudget (other : Nat) :
    let known := (82:Nat)+30+7+6
    known=125 ∧ (known+other≤393 ↔ other≤268) := by
  dsimp only
  omega

--@ 41597 41599 | 首席一般管理不接管书记办公室人员和记录，即使有争议仍可走提交副行政官途径 | 仅§10A特定内部事项，书记法定权力不因监督责任移转，争议不推实际受理或胜负
theorem clerkAutonomy (personnel records disputed statutory : Bool) :
    let internal := personnel=true ∨ records=true
    let reserved := internal ∧ statutory=true
    let refer := internal ∧ disputed=true
    (reserved ∧ ¬refer ↔ statutory=true ∧ disputed=false ∧ (personnel=true ∨ records=true)) := by
  dsimp only
  grind

--@ 41623 41624 | 同一书记处§8标准解释争议，不涉遴选任用，对方是分庭首席且由书记书面呈送时两项三十日文字范围重叠；仅副行政官对书记则只落后一项 | §9(xxi)和§9A(xvii)按普通并读，前者有多余and，按听证计日读；未确定最终优先路径
theorem concurrentReferrals (first deputy clerkOffice written : Bool) :
    let judicial := first=true ∧ clerkOffice=true ∧ written=true
    let administrative := (first=true ∨ deputy=true) ∧ clerkOffice=true ∧ written=true
    (judicial → administrative) ∧
    (administrative ∧ ¬judicial ↔ first=false ∧ deputy=true ∧ clerkOffice=true ∧ written=true) := by
  dsimp only
  grind

--@ 41623 41624 41602 | 双受理和双终局约束假设下，共同可履行的二值处置存在当且仅当两决定一致，上级争议解决另有前提 | §12只及两主管讨论协作后仍未决争议。此二择一模型排除分阶段、复核、撤回与上级介入，非判定实际法律矛盾
theorem bindingCompatibility (judicial administrative discussion unresolved : Bool) :
    let together := ∃ result : Bool, result=judicial ∧ result=administrative
    let escalate := discussion=true ∧ unresolved=true
    (together ↔ judicial=administrative) ∧
    (¬together ∧ ¬escalate ↔ judicial≠administrative ∧ (discussion=false ∨ unresolved=false)) := by
  dsimp only
  have he : (∃ r : Bool, r=judicial ∧ r=administrative) ↔ judicial=administrative := by simp
  rw [he]
  grind

--@ 41597 41624 | 先经副主管处理再上诉的决定时钟与直接书面提交听证的时钟即使同为三十日也未必同日到期 | §10A以接获上诉为模型起算点，§9A有明文收件起点；比较同日完成会否及时，不合并法定路径
theorem appealClock (written appeal result : Nat) :
    let hearing := result≤written+30
    let appealed := result≤appeal+30
    (appealed ∧ ¬hearing ↔ written+30<result ∧ result≤appeal+30) ∧
    (appealed → ¬hearing → written<appeal) := by
  dsimp only
  omega

--@ 41600 | 初任法警通过笔试、最低资格及调查面试才可考虑推荐，联系推荐人不等于已可考虑其推荐，聘用后内部通信排除公开 | 只看§10D一般项，普通外部书面推荐与内部区分，不推任用；合法参考联系为既定事实
theorem references (exam minimum interview hired internal : Bool) :
    let eligible := exam=true ∧ minimum=true ∧ interview=true
    let disclose := hired=true ∧ internal=false
    (eligible ∧ hired=true ∧ ¬disclose ↔ eligible ∧ hired=true ∧ internal=true) ∧
    (exam=true ∧ ¬eligible ↔ exam=true ∧ (minimum=false ∨ interview=false)) := by
  dsimp only
  grind

--@ 41602 41618 41620 41615 | 审判首席与行政主管同为最高院多数任命且明文同薪，两人的法官身份条件互斥 | §6B和§12重述同一职位，不计两职，§4按固定文本年薪，非实际现发
theorem twoChiefs (votes total : Nat) (judge experienced : Bool) :
    let elected := 2*votes>total
    let chief := elected ∧ judge=true
    let admin := elected ∧ judge=false ∧ experienced=true
    (¬(chief ∧ admin)) ∧
    (experienced=true → (chief ∨ admin ↔ elected)) ∧ (220160+220160:Nat)=440320 := by
  dsimp only
  grind

--@ 41603 41624 | 首席缺位由部门首席编分庭明细，交付部门不会替代系统行政估算，各级薪资均须各列 | 只验初始职责选择和薪资必列项，非最终预算核定
theorem departmentEstimate (firstJustice preparedByFirst divisionSalary totalSalary : Bool) :
    let division := preparedByFirst=firstJustice ∧ divisionSalary=true
    let statewide := totalSalary=true
    (division ∧ ¬statewide ∧ firstJustice=false ↔ firstJustice=false ∧ preparedByFirst=false ∧ divisionSalary=true ∧ totalSalary=false) := by
  dsimp only
  grind

--@ 41604 41614 | 退休法官单次调任九十日和在任跨部门权限分离，超过上限不能仅以同岗推权限 | 退休列册、资格期等已具，退任按指定事项，在任按合法跨庭指派，不比较任职资格
theorem temporaryPowers (days : Nat) (retired willing assigned designated : Bool) :
    let acts := assigned=true ∧ (retired=false ∨ (willing=true ∧ days≤90 ∧ designated=true))
    (assigned=true ∧ ¬acts ↔ assigned=true ∧ retired=true ∧ (willing=false ∨ days>90 ∨ designated=false)) := by
  dsimp only
  grind

--@ 41606 41625 | 司法培训机构一般范围覆盖更广，暴力议题专条至少明确五部门适当人员，包括法官和书记 | 明列最低范围，不排除扩大，频率biannually未定量，人员类别非穷尽
theorem trainingReach (trial appeals sjc listed appropriate : Bool) :
    let general := trial=true ∨ appeals=true ∨ sjc=true
    let named := trial=true ∧ listed=true ∧ appropriate=true
    (named → general) ∧
    (general ∧ ¬named ∧ trial=true ↔ trial=true ∧ (listed=false ∨ appropriate=false)) := by
  dsimp only
  grind

--@ 41609 | 三郡指定民事试点十二月内筛选，强制参与规则仍不能单方令结果拘束 | 合同等明列争议，参与规则须SJC批准和拨款，自愿选拘束仲裁另计
theorem referralNotBinding (months : Nat) (pilot approved appropriation consent : Bool) :
    let missed := pilot=true ∧ months>12
    let program := approved=true ∧ appropriation=true
    (missed ∧ program ∧ consent=false ↔ pilot=true ∧ months≥13 ∧ approved=true ∧ appropriation=true ∧ consent=false) := by
  dsimp only
  grind

--@ 41611 41615 | 任初教育假比通常教育假多五天，另种无薪学习假第七服务年前不得核准 | 年数为所处服务年序，必要同意与退休间隔等其余条件固定，教育假不计为§20另假
theorem leaveTypes (year months : Nat) :
    let education := if year=1 then 20 else 15
    let unpaid := year≥7 ∧ months≤12
    (education>15 ↔ year=1) ∧ (unpaid → education=15) ∧ (education>15 → ¬unpaid) := by
  dsimp only
  grind

--@ 41612 | 表头自称当地印刷、出版或当地流通任一即可，漏当地流通路径会排除表头不载当地的法律报 | 限依法令等需报刊公告，双方均已属报纸含法律报；内容时限问题另行
theorem legalNewspaper (printed published circulation legal : Bool) :
    let title := printed=true ∨ published=true
    let qualified := title ∨ circulation=true
    (qualified ∧ ¬title ∧ legal=true ↔ legal=true ∧ circulation=true ∧ printed=false ∧ published=false) := by
  dsimp only
  grind

--@ 41616 41617 41621 | 正职通常五年而副职与正职同期，临时代任另受六个月或原任复职较早者限制 | 正职起算，副职可后任，无续任，比较临时和固定职位月数，临时任用分别适用§5和§5A，排除提前免职
theorem deputyTerms (months startDeputy returns : Nat) :
    let chief := months<60
    let deputy := startDeputy≤months ∧ months<60
    let temporary := months<min 6 returns
    (deputy → chief) ∧ (temporary → chief) ∧
    (deputy ∧ ¬temporary ↔ startDeputy≤months ∧ months<60 ∧ (6≤months ∨ returns≤months)) := by
  dsimp only
  omega

--@ 41619 41622 41595 | 顾问会两当然加十任命共十二，人事标准委员会按七部门共十三，只有任命顾问明列三年最多两届 | 按列名职务而非自然人去重，不把执行秘书另算席位；无空缺
theorem twoCommittees (terms : Nat) :
    let advisory := (2:Nat)+10
    let personnel := (1:Nat)+7+1+1+3
    (personnel=advisory+1) ∧ (terms≤2 ↔ 3*terms≤6) := by
  dsimp only
  omega

--@ 41622 | 被免职人未请求仍须委员会审查认可才终局，满三年者另有亲自到场权 | 按前句请求时批准与后句每次审核并读，限定依标准任命且非恣意，保障机会而非强制出席
theorem reviewRegardless (years : Nat) (asked approval opportunity : Bool) :
    let first := asked=false ∨ approval=true
    let complete := first ∧ approval=true ∧ (years<3 ∨ opportunity=true)
    (first ∧ ¬complete ↔ (asked=false ∧ approval=false) ∨ (approval=true ∧ years≥3 ∧ opportunity=false)) := by
  dsimp only
  grind

--@ 41624 | 员工临调九十日可连续三次展九十，三百六十日恰可达且远距仍须同意 | 每次向两院委员会合格通知，有合理事前告知，连续整段上界为容量而非必须天数
theorem temporaryTransfer (extensions days : Nat) (far consent : Bool) :
    let valid := extensions≤3 ∧ days≤90+90*extensions ∧ (far=false ∨ consent=true)
    (valid → days≤360) ∧
    (valid ∧ days=360 ↔ extensions=3 ∧ days=360 ∧ (far=false ∨ consent=true)) := by
  dsimp only
  grind


--@ 41598 41623 41624 | §10B选任专条除(b)合规案外直交行政主管，禁止转委且听审和决定都受时限，区别一般条仅写听证时限 | 选任争议限部门首席或分庭首席与书记；§10B(d)旧转引保留，另期须双方同意并合理；只比较两程序字面必要条件
theorem specificDispute (hearing decision alternative : Nat) (agreed referred : Bool) :
    let standard := hearing≤30
    let cutoff := if agreed=true then alternative else 30
    let particular := referred=false ∧ hearing≤cutoff ∧ decision≤cutoff
    (standard ∧ ¬particular ∧ agreed=false ↔ hearing≤30 ∧ agreed=false ∧ (referred=true ∨ decision>30)) ∧
    (particular → decision>30 → agreed=true) := by
  dsimp only
  grind

--@ 41598 41622 | 普通标准十四日否决时点与指定助理书记二十一日默示批准节点相差七日 | 起算日同为完整通知及证明到达，按特别规定优先检验时点，人员标准范围仍须另核
theorem appointmentDeadlines (rejection : Nat) :
    (¬rejection≤14 ∧ rejection≤21 ↔ 15≤rejection ∧ rejection≤21) ∧
    (rejection>21 → rejection>14) := by
  omega

--@ 42642 | 商家主张盗窃民事赔偿，附加金额三档文义恰把五十和二百五十两个精确值留在档外 | 满足§85R½适用事实，按分，实际损害、责任与附加额上界分离，未定档不代表零赔偿或允许任意金额
theorem missingBrackets (cents : Nat) :
    let low := cents < 5000
    let mid := 5000 < cents ∧ cents < 25000
    let high := 25000 < cents
    (¬(low ∨ mid ∨ high) ↔ cents=5000 ∨ cents=25000) ∧
    ¬(low ∧ mid ∨ mid ∧ high ∨ low ∧ high) := by
  dsimp only
  omega

--@ 42642 | 把两个临界各归低档或高档，仅在临界且附加请求处在两种上限之间才会改变超额判断 | 两套假想补文，数均为分；附加请求与实际损害分离，不主张法院或立法者已采任一补法
theorem twoCompletions (value extra : Nat) :
    let left := if value≤5000 then 5000 else if value≤25000 then 25000 else 50000
    let right := if value<5000 then 5000 else if value<25000 then 25000 else 50000
    (left≤right) ∧
    ((extra>left ∧ extra≤right) ↔ (value=5000 ∧ 5000<extra ∧ extra≤25000) ∨ (value=25000 ∧ 25000<extra ∧ extra≤50000)) := by
  dsimp only
  grind

--@ 42642 41924 | 标的超过250美元时附加五百上界与普通小额七千上界并看，实际损害过六千五百后两界交集缩短 | 固定使用普通小额路径，限起始主张按实际加独立附加额计入的假设，排除法定倍数、特殊主体和汽车例外；非认定专条扩大金额
theorem merchantFiling (actual extra : Nat) :
    let ordinary := actual+extra≤7000
    let allowed := extra≤500 ∧ ordinary
    (allowed ∧ actual>6500 → extra<500) ∧ (actual≤6500 → (allowed ↔ extra≤500)) := by
  dsimp only
  omega

--@ 42530 42531 | 公司特别授权代理人签署或宣誓不足以拘束卷外后手，实质影响仍需通知和陈述机会 | 后手扣押债权人或买受人不在原案，文书依法须签名，其他修改要件已定
theorem corporatePapers (authorized officer agent notice heard : Bool) :
    let signed := authorized=true ∧ (officer=true ∨ agent=true)
    let both := signed ∧ notice=true ∧ heard=true
    (signed ∧ ¬both ↔ signed ∧ (notice=false ∨ heard=false)) := by
  dsimp only
  grind

--@ 42541 42542 42548 | 土地庭特别实物或混合案答辩前置抗辩被驳或致原告修正时须按令答实体，一般答辩提交即成争点 | 排除适用民诉规则案件，已选择一般答辩，令定日期按序日
theorem landPlea (due filed now : Nat) (overruled amended : Bool) :
    let must := overruled=true ∨ amended=true
    let issue := filed≤now
    (must ∧ issue ∧ ¬filed≤due ↔ (overruled=true ∨ amended=true) ∧ due<filed ∧ filed≤now) := by
  dsimp only
  grind

--@ 42544 42546 | 地区被告须指向完全无条件救济；不走民诉规则的原告回覆还可单凭衡平排除抗辩 | 只比较两种主张门槛而非实体胜诉，二者事实分别评估
theorem equityReplies (avoid plaintiffRelief defenseRelief : Bool) :
    let reply := avoid=true ∨ plaintiffRelief=true
    (reply ∧ plaintiffRelief=false ∧ defenseRelief=false ↔ avoid=true ∧ plaintiffRelief=false ∧ defenseRelief=false) := by
  dsimp only
  grind

--@ 42573 | 遗产获准让与未偿债权，受让人起诉的特别列名披露规则仅在两类民诉规则都不适用时开启 | 有遗嘱认证法院许可，成本仅归原告而非遗产代表，抗辩保留；只检列名披露
theorem soldClaim (civil municipal assignee sale : Bool) :
    let trigger := civil=false ∧ municipal=false
    let failure := trigger ∧ ¬(assignee=true ∧ sale=true)
    (failure ↔ civil=false ∧ municipal=false ∧ (assignee=false ∨ sale=false)) := by
  dsimp only
  grind

--@ 42615 42617 | 法庭可叙证言及法律但不得就事实指示，官方速记中另有人为记笔记中断问询受限 | 陪审庭，事实性指示与叙述证言区分，固定中断目的为笔记
theorem juryEvidence (facts official interrupts : Bool) :
    let clean := facts=false ∧ ¬(official=true ∧ interrupts=true)
    (¬clean ∧ facts=false ↔ facts=false ∧ official=true ∧ interrupts=true) := by
  dsimp only
  grind

--@ 42616 42619 | 同一事项二案跨郡可并审，不当然允许已指定郡治的单一案件列入同郡另一地庭期 | 分别测试既定合格高院案件与已作指定案件两项授权，排除改变原指定的新令
theorem jointTrialVenue (actions towns : Nat) (common fixed agreed : Bool) :
    let joint := actions≥2 ∧ common=true
    let block := towns≥2 ∧ fixed=true ∧ agreed=false
    (joint ∧ block ↔ min actions towns≥2 ∧ common=true ∧ fixed=true ∧ agreed=false) := by
  dsimp only
  grind

--@ 42621 42623 42625 | 登记所有人责任初证与后果损害推定均取事故时登记，保险追索另推同意，主张免除须答辩并证明 | 分三类合格案件的独立证据门，未穷尽保险和推定反证规则；抗辩均仅取提出和证明两步
theorem motorProof (registered consequential insurer pleaded proved : Bool) :
    let prima := registered=true ∧ consequential=false
    let presumed := registered=true ∧ consequential=true
    let consent := insurer=true
    ((prima ∨ presumed) ↔ registered=true) ∧
    (consent ∧ ¬(prima ∨ presumed) ∧ ¬(pleaded=true ∧ proved=true) ↔ insurer=true ∧ registered=false ∧ (pleaded=false ∨ proved=false)) := by
  dsimp only
  grind

--@ 42622 | 搜救志愿者注册支与其他人监督支都要直接指挥和依计划，严重不当行为排除 | 失踪人员搜救；严重指故意、恣意或鲁莽，非所有失误
theorem rescueVolunteer (registered supervised directed compliant serious : Bool) :
    let immunity := (registered=true ∨ supervised=true) ∧ directed=true ∧ compliant=true ∧ serious=false
    (immunity ∧ registered=false ↔ registered=false ∧ supervised=true ∧ directed=true ∧ compliant=true ∧ serious=false) := by
  dsimp only
  grind

--@ 42624 | 执法人员虚报工时获付或明知制作导致支付的重大虚假记录可走三倍罚金或至多两年监禁 | 限直接实施者，排除另列共谋，明知和付款因果已固定；比较法定两选择不裁量量刑
theorem fraudulentHours (wage fine months : Nat) (claim material : Bool) :
    let charged := claim=true ∨ material=true
    let listed := charged ∧ ((fine=3*wage ∧ months=0) ∨ (fine=0 ∧ 0<months ∧ months≤24))
    (listed ∧ fine>0 ↔ charged ∧ wage>0 ∧ fine=3*wage ∧ months=0) ∧ (listed → months≤24) := by
  dsimp only
  grind

--@ 42627 42635 | 收费车库告示或票据免责对登记车主无效，不能经担保权人起诉路径恢复该抗辩 | 固定车辆损害及担保权人名义诉，§85E仅传递本可对车主成立抗辩，其他抗辩单列
theorem garageDisclaimer (paid sign ticket other : Bool) :
    let voided := paid=true ∧ (sign=true ∨ ticket=true)
    let transfer := other=true ∨ ((sign=true ∨ ticket=true) ∧ ¬voided)
    (paid=true → (transfer ↔ other=true)) ∧
    (transfer ∧ other=false → paid=false) := by
  dsimp only
  grind

--@ 42630 | 租赁动产不归还的三十日推定须合格送达，挂号未限本人收件不可单凭该路径 | 非列举车马，专员亲交或挂号回执限收，已书面终止且未归还
theorem conversionClock (days : Nat) (hand registered receipt restricted : Bool) :
    let presumption := days>30 ∧ (hand=true ∨ registered=true ∧ receipt=true ∧ restricted=true)
    (presumption ∧ restricted=false ↔ days>30 ∧ hand=true ∧ restricted=false) := by
  dsimp only
  grind

--@ 42631 | 合格滑雪巡护者善意紧急处置和转运免责，医院费用另须紧急情境下促成收治 | 已登记且事故现场适合用专门装备救援，限定§85I免责
theorem skiAssistance (good care transport hospital : Bool) :
    let rescue := good=true ∧ (care=true ∨ transport=true)
    let expenses := good=true ∧ hospital=true
    (rescue ∧ ¬expenses ↔ good=true ∧ (care=true ∨ transport=true) ∧ hospital=false) := by
  dsimp only
  grind

--@ 42632 43887 | 欺诈出售动产对应三倍实损，另行合格消费保护之诉受四年期限；后者时效不替代前者 | 固定同次销售，分别比较请求，不合并给付，不推§85J自身受§5A
theorem saleDeceit (loss years : Nat) (fraud consumer : Bool) :
    let triple := if fraud=true then 3*loss else 0
    let timely := consumer=true ∧ years≤4
    (loss<triple ∧ ¬timely ↔ loss>0 ∧ fraud=true ∧ (consumer=false ∨ years>4)) := by
  dsimp only
  grind

--@ 42634 | 尽合理注意的乘客对驾驶员只需证明一般过失致损，不能额外要求重大过失 | 本条文字门槛，已证明因果和损害，不含相对过失分摊
theorem passengerClaim (dueCare negligent gross bodily property consequential : Bool) :
    let harm := bodily=true ∨ property=true ∨ consequential=true
    let actual := dueCare=true ∧ negligent=true ∧ harm
    (actual ∧ ¬(actual ∧ gross=true) ↔ dueCare=true ∧ negligent=true ∧ gross=false ∧ harm) ∧
    (actual ∧ bodily=false ∧ property=false → consequential=true) := by
  dsimp only
  grind

--@ 42636 | 专业委员会与单一医疗学会会员的非营利组织履职都要求善意及合理确信 | 固定种类和授权资格，范围内行为，合理性依全部事实另给
theorem peerReview (committee nonprofit soleSociety good reasonable : Bool) :
    let protectedRole := committee=true ∨ nonprofit=true ∧ soleSociety=true
    let immune := protectedRole ∧ good=true ∧ reasonable=true
    (immune ∧ committee=false ↔ committee=false ∧ nonprofit=true ∧ soleSociety=true ∧ good=true ∧ reasonable=true) := by
  dsimp only
  grind

--@ 42639 | 儿童演艺合同批准撤销后隐私及公开权回转，版权商标另须雇主欺诈或误述才不落禁止 | 限明文转让且已由法院撤销，例外只去除禁令，不推必然一同回转
theorem childContract (revoked fraud misrepresentation : Bool) :
    let privacy := revoked=true
    let ipBlocked := revoked=true ∧ ¬(fraud=true ∨ misrepresentation=true)
    (privacy ∧ ¬ipBlocked ↔ revoked=true ∧ (fraud=true ∨ misrepresentation=true)) := by
  dsimp only
  grind

--@ 42640 | 儿童闯入土地人工危险的五项要件须合取，已知风险与损害不足以替代儿童因幼不知危险和未尽保护 | 限定实际人身损害，地点可预知、严重风险、儿童未察、风险比较、照护欠缺分别输入
theorem artificialRisk (likely risk youth slight failed : Bool) :
    let liable := likely=true ∧ risk=true ∧ youth=true ∧ slight=true ∧ failed=true
    (likely=true ∧ risk=true ∧ slight=true ∧ ¬liable ↔ likely=true ∧ risk=true ∧ slight=true ∧ (youth=false ∨ failed=false)) := by
  dsimp only
  grind

--@ 42641 42646 | 帆船赛事与非营利项目免责可重叠，项目交通除外不自动否定独立赛事路径 | 仅同一有资格双重身份，是否属于赛事所生另给；无报酬、无商业、无场地维护，区分重大过失致害与鲁莽
theorem sailImmunities (race serious transport gross harmful : Bool) :
    let raceDefense := race=true ∧ serious=false
    let program := transport=false ∧ gross=false ∧ harmful=false
    (raceDefense ∧ ¬program ↔ race=true ∧ serious=false ∧ (transport=true ∨ gross=true ∨ harmful=true)) := by
  dsimp only
  grind

--@ 42644 | 持证或依法无须许可的附带经营者，醉酒者自伤且无故意恣意鲁莽才落本条阻却 | 仅过失供酒且原告正为该醉酒者，本条阻却落空不等于成立赔偿
theorem selfInjury (licensed incidental selfInjury reckless : Bool) :
    let bar := (licensed=true ∨ incidental=true) ∧ selfInjury=true ∧ reckless=false
    (bar ∧ licensed=false ↔ incidental=true ∧ selfInjury=true ∧ reckless=false ∧ licensed=false) := by
  dsimp only
  grind

--@ 42645 | 合法居住人在内且合理相信本人或同屋合法者面临法定严重危险，仍须手段合理，退避非额外条件 | 仅§85U民事对非法居住者的损害索赔，不判个案合理性或其他行为合法性
theorem occupancyDefense (present selfRisk otherRisk reasonable retreated : Bool) :
    let defense := present=true ∧ (selfRisk=true ∨ otherRisk=true) ∧ reasonable=true
    (defense ∧ ¬(defense ∧ retreated=true) ↔ present=true ∧ (selfRisk=true ∨ otherRisk=true) ∧ reasonable=true ∧ retreated=false) := by
  dsimp only
  grind

--@ 42647 | 非营利慈善机构无偿额五百以内不计实际费用报销，按现金总收会错排部分职务行为 | 只取§85W，非85V，限纯履职且无故意、重大过失致害、商业或驾驶情形
theorem volunteerLimit (comp reimbursement : Nat) :
    let pass := comp≤500
    let wrong := comp+reimbursement≤500
    (pass ∧ ¬wrong ↔ comp≤500 ∧ reimbursement>500-comp) ∧ (wrong → pass) := by
  dsimp only
  omega

--@ 42648 42649 | 他营托儿场所产权人须自身或代理等过错致害方不受本条屏蔽，父母关系损害另须严重伤害和法律责任 | 固定未成年人且他营，§85Y例外非独立责任，因果、法律责任均外给，租约及其他独立请求排除
theorem childCareLoss (owner agent responsible serious : Bool) :
    let ownerOpen := owner=true ∨ agent=true
    let parent := serious=true ∧ responsible=true
    (parent ∧ ¬ownerOpen ↔ serious=true ∧ responsible=true ∧ owner=false ∧ agent=false) := by
  dsimp only
  grind

--@ 42650 | 扶养藐视后向个人明知无公平对价转移，单次年额越百元赔偿全值，超额法会少计百元 | 适格已裁藐视人，年内仅此一笔，等值财物或清偿善意旧债排除
theorem transferValue (amount : Nat) (equal debt : Bool) :
    let exempt := equal=true ∨ debt=true ∨ amount≤100
    let liability := if exempt then 0 else amount
    (liability>amount-100 ↔ equal=false ∧ debt=false ∧ amount>100) ∧ (0<liability → liability=amount) := by
  dsimp only
  grind


--@ 42655 42542 | 土地庭普通争点可纳入原有阻却事项，现属不法占有时取得方式不能独立抗辩 | 土地年期权益，非民诉规则，固定已提出普通争点；不法占有另行证明
theorem possessionMerits (wrongful lawfulEntry barAvailable : Bool) :
    let defense := barAvailable=true ∨ (wrongful=false ∧ lawfulEntry=true)
    (wrongful=true → (defense ↔ barAvailable=true)) ∧
    (defense ∧ barAvailable=false → wrongful=false ∧ lawfulEntry=true) := by
  dsimp only
  grind

--@ 42657 42660 42662 | 真实内容的文字抗辩与其他陈述证明恶意分层，异义陈述须一般诋毁计划及足期通知，合理怀疑可反驳恶意 | 仅成文私事诽谤，至少提前十四日且无更早令，原告提出状外其他陈述；宪法限制和证明标准外给
theorem truthAndMalice (days : Nat) (truth malice scheme suspicion : Bool) :
    let justification := truth=true ∧ malice=false
    let other := scheme=true ∧ 14≤days
    let rebut := suspicion=true
    (justification ∧ ¬other ∧ rebut ↔ truth=true ∧ malice=false ∧ (scheme=false ∨ days<14) ∧ suspicion=true) := by
  dsimp only
  grind

--@ 42658 42659 | 播出方无法依法控制的节目与购货人向贷款银行善意陈述各有保护，向一般第三人不满足后一条 | 独立比较两类主体，不推同一案共被告，银行贷款用于购买且卖方起诉
theorem speakerDefenses (federalControl loan good bankAgent employee : Bool) :
    let station := federalControl=false
    let buyer := loan=true ∧ good=true ∧ (bankAgent=true ∨ employee=true)
    (station ∧ ¬buyer ↔ federalControl=false ∧ (loan=false ∨ good=false ∨ (bankAgent=false ∧ employee=false))) := by
  dsimp only
  grind

--@ 42661 42662 | 合理更正获拒且善意无恶意证明未被推翻时限实损，同类既诉亦可减损但不能加罚 | 及时书面附稿、期限内刊登、更正未接受且善意无恶意已有证据，另项同类赔偿可举；只看上界
theorem libelRetraction (actual award punitive : Nat) (rebutted prior : Bool) :
    let cap := rebutted=false ∧ award≤actual ∧ punitive=0
    let mitigation := prior=true
    (cap ∧ mitigation ∧ award≥actual ↔ rebutted=false ∧ award=actual ∧ punitive=0 ∧ prior=true) := by
  dsimp only
  grind

--@ 42663 42664 42665 | 有权拘捕者的当场轻罪相当理由抗辩不等同商家和记录保管人询问抗辩，后二者另需合理方式及期间 | 各分支地点、行为人已合格，分别给当场轻罪、商家列举行为及c.266 §145的合理根据；不认定具体拘束合法
theorem detentionDefenses (present reasonable timeOK store record : Bool) :
    let arrest := present=true
    let inquiry := reasonable=true ∧ timeOK=true ∧ (store=true ∨ record=true)
    (arrest ∧ ¬inquiry ↔ present=true ∧ (reasonable=false ∨ timeOK=false ∨ store=false ∧ record=false)) ∧
    (inquiry ∧ store=false → record=true) := by
  dsimp only
  grind

--@ 42666 42667 | 不知缺席判决后六年内遭诉可求举原有清偿或欺诈抗辩，原扣押持续另看胜方三十日内获解及后判 | 各走不同救济，§95所提均原可主张，§96原本有担保且已撤判；不推六年内必撤判
theorem vacatedDefaults (years days : Nat) (fraud paid prevailing laterJudgment : Bool) :
    let possible := years≤6 ∧ (fraud=true ∨ paid=true)
    let continuation := days≤30 ∧ prevailing=true ∧ laterJudgment=true
    (possible ∧ ¬continuation ↔ possible ∧ (30<days ∨ prevailing=false ∨ laterJudgment=false)) := by
  dsimp only
  grind

--@ 42669 42670 42671 | 一般地区民事上诉六日与保全六日分开，保全展期只补迟保，不补迟诉；可存款替代 | 限法定仍有向高院重审路径，排除§19金钱、简易收回、公共主体等；无一致书面放弃，展期仅保全
theorem appealAndSecurity (appeal secured extended : Nat) (bond deposit : Bool) :
    let basic := appeal≤6
    let security := secured≤max 6 extended ∧ (bond=true ∨ deposit=true)
    (basic ∧ security ∧ 6<secured ↔ appeal≤6 ∧ 6<secured ∧ secured≤extended ∧ (bond=true ∨ deposit=true)) ∧
    (6<appeal → ¬(basic ∧ security)) := by
  dsimp only
  grind

--@ 42492 42493 42671 | 地区至高院上诉卷移交和具存款回执不替代案卷登记成本金额 | 当事人姓名案性经过终局均已录，假设确已另存款，诉状附件及证明随卷
theorem enteringAppeal (assessed listed : Nat) (papers deposit receipt : Bool) :
    let package := papers=true ∧ deposit=true ∧ receipt=true
    let whole := package ∧ assessed=listed
    (package ∧ ¬whole ↔ papers=true ∧ deposit=true ∧ receipt=true ∧ listed≠assessed) := by
  dsimp only
  grind

--@ 42496 42498 | 未超两万五分支如符合重审通道，三十日缴费具保仍不当然保住原主张陪审，须另核十日坚持声明 | 仅§104末段转§102C的文字路径，先行审理、合资格且已主张陪审，现行适用另看单审制；不是调整五万门槛
theorem retransferDates (amount fees insist : Nat) :
    let route := amount≤25000 ∧ fees≤30
    let jury := route ∧ insist≤10
    (route ∧ ¬jury ↔ amount≤25000 ∧ fees≤30 ∧ insist>10) := by
  dsimp only
  grind

--@ 42497 42498 42499 | 非239案强制反诉逾两万五，五日自准提期间届满算，分判可仅指定部分当事人 | 仅规定的传统转案分支，非一般当前可用性；两人以上且可分判，费用担保足，时点均在基准后
theorem limitedRemoval (claim afterExpiry named total : Nat) (summary : Bool) :
    let request := summary=false ∧ claim>25000 ∧ afterExpiry≤5
    let stays := request ∧ 0<named ∧ named<total
    (stays ↔ summary=false ∧ 25000<claim ∧ afterExpiry<6 ∧ 1≤named ∧ named<total) := by
  dsimp only
  grind

--@ 42498 42501 42502 | 百元具保可用百元存款替代，法定免者或有因通知后裁定可免，单有理由不足 | §104、106、107文字，适格转案，其他期限及核准均已满足
theorem depositSubstitute (bond deposit : Nat) (automatic cause notice order : Bool) :
    let ok := automatic=true ∨ (cause=true ∧ notice=true ∧ order=true) ∨ bond=100 ∨ deposit=100
    (ok ∧ bond≠100 ∧ deposit≠100 ∧ notice=false ↔ automatic=true ∧ bond≠100 ∧ deposit≠100 ∧ notice=false) := by
  dsimp only
  grind

--@ 42504 42505 | 无实质损害的程序误差不据此重审，局部受害可分判；终局后的三十日另自通知起算 | 仅程序或证据瑕疵，限定有终局裁判的独立上诉时钟，不把部分判决自动视为终局
theorem partialNewTrial (days : Nat) (harm part final : Bool) :
    let split := harm=true ∧ part=true
    let appeal := final=true ∧ days≤30
    (split ∧ ¬appeal ↔ harm=true ∧ part=true ∧ (final=false ∨ days>30)) := by
  dsimp only
  grind


--@ 41637 41643 | 服务委员会十五席不支报酬但报实付出席费，Roxbury顾问会连报销也不付 | 固定适格任命，无重复身份，仅出席会议实际费用
theorem committeeReimbursement (expenses : Nat) :
    let seats := (2:Nat)+2+2+9
    let committee := expenses
    let advisory := (0:Nat)
    seats=15 ∧ (committee=advisory ↔ expenses=0) ∧ ((9:Nat)*2>seats) := by
  dsimp only
  grind

--@ 41646 41652 41644 | 依法需律师且贫困致不能取得者，经书面能力报告分派；登记分类及后续上诉另有贫困者服务制度 | §2减额者分类不自动等于无法聘请，§16只测试制度覆盖，不判个案指派
theorem appointmentScope (indigent unable required report registry : Bool) :
    let ordinary := required=true ∧ indigent=true ∧ unable=true ∧ report=true
    let special := registry=true ∧ indigent=true
    (special ∧ ¬ordinary ↔ registry=true ∧ indigent=true ∧ (required=false ∨ unable=false ∨ report=false)) := by
  dsimp only
  grind

--@ 41649 | 轻罪等在案无监禁声明阻初次指派；正当理由在案撤销并任命后律师请求可得延期 | 动议、同一法院及其他手续均具备，后续撤销为裁量，延期供必要发现及准备
theorem revocationDiscovery (record good revoked assigned requested sameCourt : Bool) :
    let reversal := record=true ∧ good=true ∧ revoked=true ∧ sameCourt=true
    let continuation := reversal ∧ assigned=true ∧ requested=true
    (reversal ∧ ¬continuation ↔ reversal ∧ (assigned=false ∨ requested=false)) ∧
    (continuation → sameCourt=true ∧ record=true) := by
  dsimp only
  grind

--@ 41653 41657 | 同一事件两名合格谋杀被告各自可由公辩或私人部门承接，联合安排唯独双公辩被人数规则排除 | 不同被告，各案均获相关法官同意、无其他冲突且无书面人手不足认定，模型仅检查部门不判断具体律师
theorem jointDefense (first second : Bool) :
    let feasible := fun p q : Bool => ¬(p=true ∧ q=true)
    (∃ q : Bool, feasible first q) ∧ (∃ p : Bool, feasible p second) ∧
    (¬feasible first second ↔ first=true ∧ second=true) := by
  dsimp only
  exact ⟨⟨false,by simp⟩,⟨false,by simp⟩,by simp⟩

--@ 41653 41654 | 家事计划受命代理贫困者与认证私人律师承接过半兼容，余量不足半数 | 按每案一种代表、全案均已任命抽象，判私人多数的计数，不强加个案指定，不推实际分配
theorem familyCounsel (publicCases privateCases : Nat) :
    let allCases := publicCases+privateCases
    (2*privateCases>allCases ↔ 2*publicCases<allCases) ∧
    (privateCases=publicCases → ¬2*privateCases>allCases) := by
  dsimp only
  grind

--@ 41653 41641 41650 | 一般可与团体缔约不等于所聘外部成员获州雇员身份，§6(b)第四句人员排除于§13的258章归类 | staff为初步名单，排除所列签约团体参与人，无独立州职位
theorem outsideCounselStatus (contract participant staff : Bool) :
    let excluded := contract=true ∧ participant=true
    let publicStaff := staff=true ∧ ¬excluded
    (staff=true ∧ ¬publicStaff ↔ staff=true ∧ contract=true ∧ participant=true) ∧ (excluded → ¬publicStaff) := by
  dsimp only
  grind

--@ 41639 | 2025与2026八月两次调整命案、高院非命案、地区案三类均每小时各加十，固定工时下差值同为总时数十倍 | 三阶段均有拨款；同额工时假设，分别比较法定率表，非跨期账单适用认定
theorem rateSchedule (homicide superior district : Nat) :
    let old := 120*homicide+85*superior+65*district
    let middle := 130*homicide+95*superior+75*district
    let later := 140*homicide+105*superior+85*district
    middle-old=10*(homicide+superior+district) ∧ later-middle=middle-old ∧
    (later=middle ↔ homicide+superior+district=0) := by
  dsimp only
  omega

--@ 41640 | 律师账单三十日内、迟交减一成区间、超过六十日三者字面惟漏第六十日 | 非跨财年，结案起计，提交即收到，无审计和不可控特殊情形；仅比较文字分段，不推付款权
theorem sixtiethDay (days : Nat) :
    let timely := days≤30
    let reduced := 30<days ∧ days<60
    let late := 60<days
    (¬(timely ∨ reduced ∨ late) ↔ days=60) ∧ (reduced ↔ 31≤days ∧ days≤59) := by
  dsimp only
  omega

--@ 41645 | 儿童家事基金指定收入、联邦报销、利息结余不回流，另须十一月一日内报告 | 按全年合法支出，报告收件主体及项目齐备，月日编码为有效月日
theorem trustCarry (designated federal interest spent day : Nat) :
    let credited := designated+federal+interest
    let carry := credited-spent
    (carry>0 ∧ day>1101 ↔ spent<credited ∧ 1101<day) ∧ carry≤credited := by
  dsimp only
  omega

--@ 41651 41658 41638 | 公私两部基础刑审培训有能力例外，不撤销持续培训、当事人投诉与听案法官评价程序 | 只看制度必要条件，能力层级由主管认定，另有任职前培训等义务
theorem trainingAndReviews (skilled completed ongoing complaints judgeFeedback : Bool) :
    let basic := skilled=true ∨ completed=true
    let system := ongoing=true ∧ complaints=true ∧ judgeFeedback=true
    (basic ∧ system ∧ completed=false ↔ skilled=true ∧ completed=false ∧ ongoing=true ∧ complaints=true ∧ judgeFeedback=true) := by
  dsimp only
  grind


--@ 41640 | 律师账单按机构指引若六十日仍减一成，则与严格小于六十的文字分支差集仅一日 | 仅比较扣减支而非失权，非跨财年结案，同一提交与收件日，指引within按含当日，非司法认定
theorem billingDate (days fee : Nat) :
    let textual := 30<days ∧ days<60
    let guidance := 30<days ∧ days≤60
    let reduced := 90*fee
    (guidance ∧ ¬textual ↔ days=60) ∧
    (guidance ∧ ¬textual ∧ reduced<100*fee ↔ days=60 ∧ fee>0) := by
  dsimp only
  omega

--@ 41637 | 任满延任直至继任已任命且具格；任内空缺六十日补缺与延任并非同一时钟 | 分开比较届满与其他任内空缺，继任时间用日序号，原任命机关填补剩余期
theorem committeeVacancy (appointed qualified now : Nat) :
    let holdover := ¬(appointed≤now ∧ qualified≤now)
    (holdover ↔ now<max appointed qualified) ∧
    (appointed≤60 → qualified>60 → appointed≤60 ∧ ¬(appointed≤60 ∧ qualified≤60)) := by
  dsimp only
  omega

end MA.Procedure61
#print axioms MA.Procedure61.supportRoute
#print axioms MA.Procedure61.venueShift
#print axioms MA.Procedure61.districtVenue
#print axioms MA.Procedure61.employerAgent
#print axioms MA.Procedure61.repeatedService
#print axioms MA.Procedure61.disclosureClocks
#print axioms MA.Procedure61.emptyStatement
#print axioms MA.Procedure61.officerLiability
#print axioms MA.Procedure61.additionalTrial
#print axioms MA.Procedure61.defaultResidue
#print axioms MA.Procedure61.payrollEvasion
#print axioms MA.Procedure61.wageReach
#print axioms MA.Procedure61.notPayable
#print axioms MA.Procedure61.netCredit
#print axioms MA.Procedure61.wageCap
#print axioms MA.Procedure61.rateInvariance
#print axioms MA.Procedure61.supportExclusion
#print axioms MA.Procedure61.jointExemption
#print axioms MA.Procedure61.bankRemedies
#print axioms MA.Procedure61.offerLimit
#print axioms MA.Procedure61.unlawfulDelay
#print axioms MA.Procedure61.counterclaimLedger
#print axioms MA.Procedure61.lateDemand
#print axioms MA.Procedure61.effectOfJudgment
#print axioms MA.Procedure61.servingWindow
#print axioms MA.Procedure61.secondAppearance
#print axioms MA.Procedure61.estateTransfer
#print axioms MA.Procedure61.estateDemand
#print axioms MA.Procedure61.administratorJudgment
#print axioms MA.Procedure61.tenderClock
#print axioms MA.Procedure61.redemptionSale
#print axioms MA.Procedure61.lienDeduction
#print axioms MA.Procedure61.carrierEnd
#print axioms MA.Procedure61.bondExit
#print axioms MA.Procedure61.trusteeCosts
#print axioms MA.Procedure61.returnAllowance
#print axioms MA.Procedure61.costContribution
#print axioms MA.Procedure61.claimantExpenses
#print axioms MA.Procedure61.combinedExecution
#print axioms MA.Procedure61.costCeiling
#print axioms MA.Procedure61.complementTrap
#print axioms MA.Procedure61.courtSwitch
#print axioms MA.Procedure61.singleDamages
#print axioms MA.Procedure61.superiorRestart
#print axioms MA.Procedure61.dismissalTiming
#print axioms MA.Procedure61.executorForum
#print axioms MA.Procedure61.feeFork
#print axioms MA.Procedure61.budgetFilter
#print axioms MA.Procedure61.filingSurcharge
#print axioms MA.Procedure61.rentalVenue
#print axioms MA.Procedure61.juryGate
#print axioms MA.Procedure61.appealSecurity
#print axioms MA.Procedure61.regularDocket
#print axioms MA.Procedure61.centralTrustee
#print axioms MA.Procedure61.islandScope
#print axioms MA.Procedure61.assistantAbsence
#print axioms MA.Procedure61.deputyLimits
#print axioms MA.Procedure61.processSignature
#print axioms MA.Procedure61.bailFees
#print axioms MA.Procedure61.clerkSurety
#print axioms MA.Procedure61.disqualification
#print axioms MA.Procedure61.differentJuryDefaults
#print axioms MA.Procedure61.housingAppointment
#print axioms MA.Procedure61.trialDoesNotMeanPrison
#print axioms MA.Procedure61.municipalLimit
#print axioms MA.Procedure61.warrantRoutes
#print axioms MA.Procedure61.felonyOpportunity
#print axioms MA.Procedure61.noticeAndFiles
#print axioms MA.Procedure61.townBail
#print axioms MA.Procedure61.serviceScope
#print axioms MA.Procedure61.sittingAndFiling
#print axioms MA.Procedure61.booksThreshold
#print axioms MA.Procedure61.objectionMatters
#print axioms MA.Procedure61.twoWayFees
#print axioms MA.Procedure61.mediationAndAppeal
#print axioms MA.Procedure61.waiverWording
#print axioms MA.Procedure61.foreignEnforcement
#print axioms MA.Procedure61.districtTransition
#print axioms MA.Procedure61.specialtySalary
#print axioms MA.Procedure61.partTimeAuthority
#print axioms MA.Procedure61.allocationBarrier
#print axioms MA.Procedure61.departmentRules
#print axioms MA.Procedure61.mediatorBoard
#print axioms MA.Procedure61.monthlySettlement
#print axioms MA.Procedure61.custodyKinds
#print axioms MA.Procedure61.appointedSession
#print axioms MA.Procedure61.centralClerk
#print axioms MA.Procedure61.medicalCeiling
#print axioms MA.Procedure61.juvenileAllocation
#print axioms MA.Procedure61.internalOffices
#print axioms MA.Procedure61.juvenileService
#print axioms MA.Procedure61.messengerVote
#print axioms MA.Procedure61.unavailableInterpreter
#print axioms MA.Procedure61.clericalBudgets
#print axioms MA.Procedure61.oathReturn
#print axioms MA.Procedure61.parallelPayScales
#print axioms MA.Procedure61.payCalendars
#print axioms MA.Procedure61.shortestMileage
#print axioms MA.Procedure61.aggregateIdentity
#print axioms MA.Procedure61.openAccount
#print axioms MA.Procedure61.judgmentPresumption
#print axioms MA.Procedure61.estateSavings
#print axioms MA.Procedure61.specialFiduciary
#print axioms MA.Procedure61.concealedBasis
#print axioms MA.Procedure61.jointPromises
#print axioms MA.Procedure61.nonjoinderAndSaving
#print axioms MA.Procedure61.currencyAlternatives
#print axioms MA.Procedure61.landClaim
#print axioms MA.Procedure61.estateTail
#print axioms MA.Procedure61.publicProject
#print axioms MA.Procedure61.artDamage
#print axioms MA.Procedure61.asbestosKnowledge
#print axioms MA.Procedure61.statutoryFloors
#print axioms MA.Procedure61.historicReverter
#print axioms MA.Procedure61.mortgageExtension
#print axioms MA.Procedure61.debtDate
#print axioms MA.Procedure61.staleCounter
#print axioms MA.Procedure61.retroactiveAsymmetry
#print axioms MA.Procedure61.commonwealthReferral
#print axioms MA.Procedure61.foreignObject
#print axioms MA.Procedure61.backPayRule
#print axioms MA.Procedure61.unnamedDriver
#print axioms MA.Procedure61.traffickingDefense
#print axioms MA.Procedure61.consumerPenalties
#print axioms MA.Procedure61.disabledCivilClaim
#print axioms MA.Procedure61.excludedTime
#print axioms MA.Procedure61.civilBail
#print axioms MA.Procedure61.discretionLimits
#print axioms MA.Procedure61.issuingAndReturn
#print axioms MA.Procedure61.unknownNames
#print axioms MA.Procedure61.refusalClock
#print axioms MA.Procedure61.transportAndForm
#print axioms MA.Procedure61.infirmPrisoner
#print axioms MA.Procedure61.returnForum
#print axioms MA.Procedure61.releaseNotices
#print axioms MA.Procedure61.bailReturn
#print axioms MA.Procedure61.recommitment
#print axioms MA.Procedure61.custodianOrder
#print axioms MA.Procedure61.evasionStages
#print axioms MA.Procedure61.marshalCustody
#print axioms MA.Procedure61.probatePetition
#print axioms MA.Procedure61.examinationRelief
#print axioms MA.Procedure61.falseImprisonment
#print axioms MA.Procedure61.probateModification
#print axioms MA.Procedure61.priorCosts
#print axioms MA.Procedure61.splitCounts
#print axioms MA.Procedure61.residualCosts
#print axioms MA.Procedure61.stateParty
#print axioms MA.Procedure61.costAppeal
#print axioms MA.Procedure61.disallowedCosts
#print axioms MA.Procedure61.taxedCounsel
#print axioms MA.Procedure61.trialMaterials
#print axioms MA.Procedure61.initialIndigence
#print axioms MA.Procedure61.conditionalFiling
#print axioms MA.Procedure61.alternativeExpense
#print axioms MA.Procedure61.repaymentInversion
#print axioms MA.Procedure61.paymentRecord
#print axioms MA.Procedure61.inmateScope
#print axioms MA.Procedure61.inmatePlan
#print axioms MA.Procedure61.replevinOffer
#print axioms MA.Procedure61.joinedCharges
#print axioms MA.Procedure61.administratorReport
#print axioms MA.Procedure61.bothSidesAppeal
#print axioms MA.Procedure61.singleAndFull
#print axioms MA.Procedure61.appealPenalty
#print axioms MA.Procedure61.islandSitting
#print axioms MA.Procedure61.criminalExceptions
#print axioms MA.Procedure61.certifiedExpenses
#print axioms MA.Procedure61.retiredDuties
#print axioms MA.Procedure61.disabilityProject
#print axioms MA.Procedure61.evaluationCalendar
#print axioms MA.Procedure61.conferenceTraining
#print axioms MA.Procedure61.leaveParity
#print axioms MA.Procedure61.estimateProtocol
#print axioms MA.Procedure61.staffRoles
#print axioms MA.Procedure61.supervisoryLimit
#print axioms MA.Procedure61.removalComplaint
#print axioms MA.Procedure61.remandBarrier
#print axioms MA.Procedure61.reportedCases
#print axioms MA.Procedure61.argumentOrder
#print axioms MA.Procedure61.reviewLevels
#print axioms MA.Procedure61.nonexclusiveReview
#print axioms MA.Procedure61.printRule
#print axioms MA.Procedure61.clerkSessions
#print axioms MA.Procedure61.laborFinalOrder
#print axioms MA.Procedure61.parallelPanels
#print axioms MA.Procedure61.missedEntry
#print axioms MA.Procedure61.annualPlaces
#print axioms MA.Procedure61.masterAppeal
#print axioms MA.Procedure61.assigningJudge
#print axioms MA.Procedure61.jurorPool
#print axioms MA.Procedure61.specialSittings
#print axioms MA.Procedure61.custodyPriority
#print axioms MA.Procedure61.landDocket
#print axioms MA.Procedure61.suffolkOrders
#print axioms MA.Procedure61.jointPetition
#print axioms MA.Procedure61.straddlingDistrict
#print axioms MA.Procedure61.rescriptTiming
#print axioms MA.Procedure61.laborException
#print axioms MA.Procedure61.equityVenue
#print axioms MA.Procedure61.charitableDeviation
#print axioms MA.Procedure61.equityFactIssues
#print axioms MA.Procedure61.equityProcess
#print axioms MA.Procedure61.originalPapers
#print axioms MA.Procedure61.contribution
#print axioms MA.Procedure61.portraitDisplay
#print axioms MA.Procedure61.concertedAction
#print axioms MA.Procedure61.shortOrder
#print axioms MA.Procedure61.willNotice
#print axioms MA.Procedure61.residentsAndNotice
#print axioms MA.Procedure61.rangeHours
#print axioms MA.Procedure61.harassmentClock
#print axioms MA.Procedure61.waitingGap
#print axioms MA.Procedure61.seatBudget
#print axioms MA.Procedure61.clerkAutonomy
#print axioms MA.Procedure61.concurrentReferrals
#print axioms MA.Procedure61.bindingCompatibility
#print axioms MA.Procedure61.appealClock
#print axioms MA.Procedure61.references
#print axioms MA.Procedure61.twoChiefs
#print axioms MA.Procedure61.departmentEstimate
#print axioms MA.Procedure61.temporaryPowers
#print axioms MA.Procedure61.trainingReach
#print axioms MA.Procedure61.referralNotBinding
#print axioms MA.Procedure61.leaveTypes
#print axioms MA.Procedure61.legalNewspaper
#print axioms MA.Procedure61.deputyTerms
#print axioms MA.Procedure61.twoCommittees
#print axioms MA.Procedure61.reviewRegardless
#print axioms MA.Procedure61.temporaryTransfer
#print axioms MA.Procedure61.specificDispute
#print axioms MA.Procedure61.appointmentDeadlines
#print axioms MA.Procedure61.missingBrackets
#print axioms MA.Procedure61.twoCompletions
#print axioms MA.Procedure61.merchantFiling
#print axioms MA.Procedure61.corporatePapers
#print axioms MA.Procedure61.landPlea
#print axioms MA.Procedure61.equityReplies
#print axioms MA.Procedure61.soldClaim
#print axioms MA.Procedure61.juryEvidence
#print axioms MA.Procedure61.jointTrialVenue
#print axioms MA.Procedure61.motorProof
#print axioms MA.Procedure61.rescueVolunteer
#print axioms MA.Procedure61.fraudulentHours
#print axioms MA.Procedure61.garageDisclaimer
#print axioms MA.Procedure61.conversionClock
#print axioms MA.Procedure61.skiAssistance
#print axioms MA.Procedure61.saleDeceit
#print axioms MA.Procedure61.passengerClaim
#print axioms MA.Procedure61.peerReview
#print axioms MA.Procedure61.childContract
#print axioms MA.Procedure61.artificialRisk
#print axioms MA.Procedure61.sailImmunities
#print axioms MA.Procedure61.selfInjury
#print axioms MA.Procedure61.occupancyDefense
#print axioms MA.Procedure61.volunteerLimit
#print axioms MA.Procedure61.childCareLoss
#print axioms MA.Procedure61.transferValue
#print axioms MA.Procedure61.possessionMerits
#print axioms MA.Procedure61.truthAndMalice
#print axioms MA.Procedure61.speakerDefenses
#print axioms MA.Procedure61.libelRetraction
#print axioms MA.Procedure61.detentionDefenses
#print axioms MA.Procedure61.vacatedDefaults
#print axioms MA.Procedure61.appealAndSecurity
#print axioms MA.Procedure61.enteringAppeal
#print axioms MA.Procedure61.retransferDates
#print axioms MA.Procedure61.limitedRemoval
#print axioms MA.Procedure61.depositSubstitute
#print axioms MA.Procedure61.partialNewTrial
#print axioms MA.Procedure61.committeeReimbursement
#print axioms MA.Procedure61.appointmentScope
#print axioms MA.Procedure61.revocationDiscovery
#print axioms MA.Procedure61.jointDefense
#print axioms MA.Procedure61.familyCounsel
#print axioms MA.Procedure61.outsideCounselStatus
#print axioms MA.Procedure61.rateSchedule
#print axioms MA.Procedure61.sixtiethDay
#print axioms MA.Procedure61.trustCarry
#print axioms MA.Procedure61.trainingAndReviews
#print axioms MA.Procedure61.billingDate
#print axioms MA.Procedure61.committeeVacancy
