import Std
namespace MA.Licensing66

--@ 14654 14655 | 首张转职业执照不能沿用续证五年心电窗，恰在超过一年未逾五年且证明人合格时误放 | 成年首证，恰二名具亲知宣誓者，按整周年，其他检查及申请齐
theorem professionalDebut (ecgYears : Nat) (trainerOne trainerTwo : Bool) :
    let attest := trainerOne = true ∨ trainerTwo = true
    ((attest ∧ ecgYears ≤ 5) ∧ ¬(attest ∧ ecgYears ≤ 1) ↔ (trainerOne = true ∨ trainerTwo = true) ∧ 1 < ecgYears ∧ ecgYears ≤ 5) := by
  dsimp only
  grind

--@ 14656 14662 14663 | 缴保证及证明支付能力仍不排除逾期提交指令资料或虚假资料的裁量拒绝 | 申请表及经验陈述齐，仅测此两拒绝事由
theorem promoterDenial (due delivered : Nat) (bond sufficient truthful : Bool) :
    let fileOK := bond = true ∧ sufficient = true
    let denial := due < delivered ∨ truthful = false
    fileOK ∧ ¬denial ↔ bond = true ∧ sufficient = true ∧ delivered ≤ due ∧ truthful = true := by
  dsimp only
  grind

--@ 14657 14658 14659 | 双重申请中，获授经理牌能替代助手牌，尚在审的经历表不能替代 | 无教练牌，固定经理和普通助手两途均须经历表，未要求到场，不涉及止血
theorem secondLicense (managerHistory managerIssued secondHistory secondIssued : Bool) :
    let path := (managerHistory = true ∧ managerIssued = true) ∨ (secondHistory = true ∧ secondIssued = true)
    managerHistory = true → (path ∧ secondIssued = false ↔ managerIssued = true ∧ secondIssued = false) := by
  dsimp only
  grind

--@ 14660 | 一年内只持比赛牌未参赛并不堵住外州牌路径，医师另须三年 | 固定经验合格、无认证、曾持竞技牌，分别比较裁判与场医资格分项
theorem officialExperience (years : Nat) (fought otherLicense competent goodStanding : Bool) :
    let judge := fought = false ∧ otherLicense = true ∧ competent = true
    let physician := 3 ≤ years ∧ goodStanding = true
    judge ∧ ¬physician ↔ fought = false ∧ otherLicense = true ∧ competent = true ∧ (years < 3 ∨ goodStanding = false) := by
  dsimp only
  grind

--@ 14661 14497 14500 | 推广者亲自安排的例外不放宽另聘配对员的牌照要求，经历清单可取两途 | 可列清单，申请背景齐。只问10.04和10.07及6.09，不及10.11签字
theorem matchmaker (licensed self retained twoYears fiveEvents : Bool) :
    let scope := (self = true ∨ licensed = true) ∧ (retained = true → licensed = true)
    let listGate := twoYears = true ∨ fiveEvents = true
    scope ∧ listGate ∧ licensed = false ↔ self = true ∧ retained = false ∧ licensed = false ∧ (twoYears = true ∨ fiveEvents = true) := by
  dsimp only
  grind

--@ 14664 | 同在未满一年时，六个月停牌可先于撤销届满，拒发同类申请可另定 | 整月，初次申请恢复，停牌无另定，拒发另定时准即时再申
theorem suspensionClock (months : Nat) (special : Bool) :
    months < 12 → (((6 ≤ months ∧ ¬12 ≤ months) ↔ 6 ≤ months) ∧ ((12 ≤ months ∨ special = true) ↔ special = true)) := by
  grind

--@ 14669 14672 | 书面许可只移除贷款障碍，不能容许推广者兼经纪或有管理收益利益 | 持牌推广者实际放贷，固定其余无关联
theorem promoterLoan (permission manager interest : Bool) :
    let ok := permission = true ∧ manager = false ∧ interest = false
    permission = true ∧ ¬ok ↔ permission = true ∧ (manager = true ∨ interest = true) := by
  dsimp only
  grind

--@ 14670 14671 | 特殊允许晚交对阵合同仍须另检转播提前48小时及格式、对手费用 | 完整工作日与小时分别输入，晚交按核准时间，排联邦无效
theorem lateContracts (days hours : Nat) (leave form opponentPay : Bool) :
    let file := (3 ≤ days ∨ leave = true) ∧ 48 ≤ hours
    days < 3 → (file ∧ form = true ∧ opponentPay = false ↔ leave = true ∧ 48 ≤ hours ∧ form = true ∧ opponentPay = false) := by
  dsimp only
  grind

--@ 14673 14505 | 双方均未履行时，运动员可能受纪律处理与推广者无正当理由补偿的文字触发并不互为否定 | 同一已签约场次，两项委员会认定分别给定，非执行结论
theorem absenceCauses (validWriting disability certificate promoterReason : Bool) :
    let discipline := ¬(validWriting = true ∨ disability = true ∧ certificate = true)
    let pay := promoterReason = false
    discipline ∧ pay ↔ validWriting = false ∧ (disability = false ∨ certificate = false) ∧ promoterReason = false := by
  dsimp only
  grind

--@ 14674 14676 | 按令扣留后须如数划出且付余额，未认定无处罚前不能交还 | 固定有效命令，无回扣，合规划款方式，金额非罚款上限
theorem purseHold (purse held paid sent : Nat) (cleared released : Bool) :
    held ≤ purse → (paid + held = purse ∧ sent = held ∧ (released = true → cleared = true) ↔ paid = purse - held ∧ sent = held ∧ (cleared = true ∨ released = false)) := by
  grind

--@ 14675 14501 14503 | 仅一场时两名指定裁判费用可经委员会一次汇总，先缴后签收 | 无他法定价，比赛结束即活动结束，时间按事件节点
theorem officialFees (first second remitted prepay start : Nat) (ack : Bool) :
    let good := remitted = first + second ∧ prepay < start ∧ ack = true
    good → (first ≤ remitted ∧ second ≤ remitted ∧ prepay + 1 ≤ start ∧ (first = remitted ↔ second = 0)) := by
  dsimp only
  grind

--@ 14495 14496 | 两份同日申请分开都提前30天，合办仍受最佳利益，反对合办时较早齐件者优先 | 两件完整且批准时间等其余满足，认定正反二选一，排同时
theorem sameDay (left right : Nat) (best : Bool) :
    let both := 30 ≤ left ∧ 30 ≤ right ∧ best = true
    30 ≤ right → right < left → ((¬both ↔ best = false) ∧ (best = false → left > right ∧ 30 ≤ left)) := by
  dsimp only
  grind

--@ 14495 14504 | 取消另排时，若原定日后才补新申请，即使在转费窗内也赶不上30日，卡片另须十日 | 普通无豁免，排期在原日后，未认定自动转费
theorem reschedule (delay filed card : Nat) :
    let eligible := delay ≤ 30
    eligible ∧ filed + 30 ≤ delay ∧ card + 10 ≤ delay ↔ delay = 30 ∧ filed = 0 ∧ card ≤ 20 := by
  dsimp only
  grind

--@ 14498 14499 | 普通纯项目卡仅在二十至二十七回合且不超32人才由项目不同而分流 | 未另批，仅看总回合和参赛人员数
theorem cardDiscipline (rounds athletes : Nat) :
    let mma := 20 ≤ rounds ∧ athletes ≤ 32
    let boxing := 28 ≤ rounds ∧ athletes ≤ 32
    mma ∧ ¬boxing ↔ 20 ≤ rounds ∧ rounds < 28 ∧ athletes ≤ 32 := by
  dsimp only
  grind

--@ 14502 | 及时异议但时间紧时独任委员不足，可搭首席副手或第二委员 | 固定持证人异议裁判，问两种列明紧急构成
theorem urgentProtest (members : Nat) (deputy : Bool) :
    let panel := (members = 2 ∧ deputy = false) ∨ (members = 1 ∧ deputy = true)
    panel ↔ members + (if deputy then 1 else 0) = 2 := by
  dsimp only
  grind

--@ 14506 | 合格饮具替代许可不移除餐盘三项要求 | 其他饮具依委员会认可，实际均提供
theorem serviceware (alternate lightweight nonflammable nontoxic : Bool) :
    let table := alternate = true ∧ lightweight = true ∧ nonflammable = true ∧ nontoxic = true
    alternate = true → (¬table ↔ lightweight = false ∨ nonflammable = false ∨ nontoxic = false) := by
  dsimp only
  grind

--@ 14507 14511 | 票能过普通检票门槛仍可能不满足受派场官出示专证要求 | 普通受派场官不兼选手或员工，无其他证件，非委员会职员通行
theorem credentialEntry (ticket badge : Bool) :
    let entry := ticket = true ∨ badge = true
    entry ∧ ¬(entry ∧ badge = true) ↔ ticket = true ∧ badge = false := by
  dsimp only
  grind

--@ 14508 14510 14513 14677 | 一张折价票与一张赠票，漏任一折价印章或赠票标识都使百分之四加一合计增加 | 正额票面，仅限价格明列检验通过票，实价严格较低，整分计费放大百倍，非附带演出，无转播
theorem ticketReceipts (face reduced guest : Nat) (front stub freeMark printed : Bool) :
    let base := (if front && stub then reduced else face) + (if freeMark then 0 else guest)
    reduced < face → 0 < guest → (printed = true ∧ 4 * base + base > 5 * reduced ↔ printed = true ∧ (front = false ∨ stub = false ∨ freeMark = false)) := by
  dsimp only
  grind

--@ 14514 14515 | 电子初进扫描且持存根可就座，离场再进另验标记；替代凭证不自动足以就座 | 固定无另标票，证据与手印分开
theorem electronicReentry (scanned stub other stamp : Bool) :
    let seated := scanned = true ∧ stub = true
    let back := (stub = true ∨ other = true) ∧ stamp = true
    ((seated ∧ ¬back ↔ scanned = true ∧ stub = true ∧ stamp = false) ∧ (back ∧ stub = false → ¬seated ∧ other = true)) := by
  dsimp only
  grind

--@ 14664 14600 | 纪律撤销首次书面恢复中一年下界冗余；单用一年恰误放第12至未满24个月，新证不得硬套同一差集 | 整月，自撤销计，固定首次，两个规范并用，仅检这两项期限，不及新证实质许可
theorem revokedFirst (months : Nat) (restore : Bool) :
    let annual := 12 ≤ months
    let special := restore = true → 24 ≤ months
    let both := annual ∧ special
    ((restore = true → (both ↔ 24 ≤ months)) ∧ (annual ∧ ¬both ↔ restore = true ∧ 12 ≤ months ∧ months < 24) ∧ (special ∧ ¬both ↔ restore = false ∧ months < 12)) := by
  dsimp only
  grind

--@ 14664 14600 | 若恢复首次满两年才申且被拒，按随后拒绝起一年重算，旧两年门槛对再申请不再增加约束 | 条件解释6.12(2)后句，假定6.14(2)误引前句，无特别指定，整月
theorem repeatDenial (initial denial retry : Nat) :
    24 ≤ initial → initial ≤ denial → denial ≤ retry → (((24 ≤ retry ∧ denial + 12 ≤ retry) ↔ denial + 12 ≤ retry) ∧ (24 ≤ retry ∧ ¬denial + 12 ≤ retry ↔ retry < denial + 12)) := by
  grind

--@ 14583 14584 | 有因或随机检测下不配合或阳性之外，未立即举报不诚实请求可独立触发纪律事由 | 已持证且受到请求，确实依两路径之一被要求检测，不推必然处罚
theorem separateGrounds (cause random positive cooperative reported : Bool) :
    let drug := (cause = true ∨ random = true) ∧ (positive = true ∨ cooperative = false)
    let report := reported = false
    (cause = true ∨ random = true) → (report ∧ ¬drug ↔ reported = false ∧ positive = false ∧ cooperative = true) := by
  dsimp only
  grind

--@ 14585 14586 14587 | 一般违州法处分的轻微交通例外，不移除另有损信誉或涉道德败坏的逮捕定罪路径 | 固定州法违反，损信誉系独立行为；逮捕定罪均特指该类指控，限裁量事由
theorem trafficException (minor disrepute arrested convicted : Bool) :
    let ordinary := minor = false ∨ disrepute = true
    let suspend := arrested = true ∨ convicted = true
    minor = true → ((ordinary ∨ suspend) ↔ disrepute = true ∨ arrested = true ∨ convicted = true) := by
  dsimp only
  grind

--@ 14588 14589 14590 | 外州停牌应承认条件与本州禁往来分开；本州经纪停牌时给本人全款不能经停牌者分账 | 外州暂停属安全、相同规范或认定损誉之一，本州另发停牌，直接付款无其他扣令
theorem managerUnderBar (due toAthlete toManager : Nat) (medical parallel credit dealing : Bool) :
    let honor := medical = true ∨ parallel = true ∨ credit = true
    let pay := toAthlete = due ∧ toManager = 0 ∧ dealing = false
    honor ∧ toAthlete + toManager = due → (pay ↔ toManager = 0 ∧ dealing = false) ∧ (medical = false ∧ parallel = false → credit = true) := by
  dsimp only
  grind

--@ 14592 14600 14601 | 不兑付支票被纪律处分时，逐项上限比总额审查更强；受不利决定者仍另有复核途径 | 以两张支票均拒付为事由，已听证书面附纪律处分，另测受不利及30A条件，非撤销决定
theorem checkReview (first second : Nat) (unpaid aggrieved compliant : Bool) :
    let channel := aggrieved = true ∧ compliant = true
    let caps := first ≤ 2000 ∧ second ≤ 2000
    (unpaid = true ∧ channel ∧ first + second ≤ 4000 ∧ ¬caps ↔ unpaid = true ∧ aggrieved = true ∧ compliant = true ∧ first + second ≤ 4000 ∧ (first > 2000 ∨ second > 2000)) ∧ (caps → first + second ≤ 4000) := by
  dsimp only
  grind

--@ 14593 14534 14504 | 受击倒后停赛至少30日，另有健康停牌及12个月六次门槛，短期证明不能抹去最低期 | 明确一次KO计入总数，医生已认定不适，现同一获批检查既能复健证明又能过六次门槛，另定更长期以额外天数给出
theorem parallelSafety (days extra losses : Nat) (cleared : Bool) :
    let ko := 30 + extra ≤ days
    let health := cleared = true
    let history := losses < 6 ∨ cleared = true
    ((ko ∧ health ∧ history ↔ ko ∧ health) ∧ (ko ∧ history ∧ ¬health ↔ 30 + extra ≤ days ∧ losses < 6 ∧ cleared = false)) := by
  dsimp only
  grind

--@ 14595 14596 14554 | 可置信的监管违规投诉启动纪律听证，不自动满足改判听证的附加条件 | 固定持证人被指违反523规章或有损诚信，排另援147章，未因不合作驳回。改判请求书面且有足够错记比分指控
theorem complaintVsScore (ruleViolation integrity plausible discipline testimony : Bool) :
    let complaint := (ruleViolation = true ∨ integrity = true) ∧ plausible = true
    let change := discipline = true ∨ testimony = true
    complaint ∧ ¬change ↔ (ruleViolation = true ∨ integrity = true) ∧ plausible = true ∧ discipline = false ∧ testimony = false := by
  dsimp only
  grind

--@ 14597 14598 | 两种列明通知任选其一，缺席审理仍须通知内容齐及送达认定 | 持牌人缺席，合理期限及投诉人通知齐，排其他可能渠道
theorem absentHearing (recordMail formEmail details finding : Bool) :
    let delivery := recordMail = true ∨ formEmail = true
    let gate := delivery ∧ details = true ∧ finding = true
    delivery ∧ ¬gate ↔ (recordMail = true ∨ formEmail = true) ∧ (details = false ∨ finding = false) := by
  dsimp only
  grind

--@ 14599 14598 | 相关证人可申请传唤并不取代交叉询问与自行举证机会，未开传票也可保留两项 | 仅比程序权限，相关性外给，传票符合30A，有关证人自愿到场亦可
theorem evidenceRights (relevant subpoena cross offered : Bool) :
    let regular := (subpoena = true → relevant = true) ∧ cross = true ∧ (relevant = true → offered = true)
    relevant = true → ((regular ↔ cross = true ∧ offered = true) ∧ (regular ∧ subpoena = false → offered = true)) := by
  dsimp only
  grind

--@ 14602 14605 14608 | 两项目各九级冠军不等于每级另设三人团，两个三人团成员不得交叉 | 默认各级运行，未设置空缺，成员计净人数
theorem separatePanels (overlap distinct titles : Nat) :
    overlap ≤ 3 → distinct + overlap = 3 + 3 → titles = 9 + 9 → ((overlap = 0 ↔ distinct = 6) ∧ titles = 3 * distinct + 3 * overlap) := by
  grind

--@ 14606 14607 14611 | 排名因素禁用经纪身份且须考虑州内活动，初封还需递交建议，委员会调整不能弥补因素遗漏 | 固定冠军作出初封，假定其余因素都考虑并有推荐
theorem rankSubmission (forwarded stateActivity identity adjusted : Bool) :
    let legal := forwarded = true ∧ stateActivity = true ∧ identity = false
    adjusted = true ∧ ¬legal ↔ adjusted = true ∧ (forwarded = false ∨ stateActivity = false ∨ identity = true) := by
  dsimp only
  grind

--@ 14610 | 比较两项文字频率与对手窗，双项目同样完成一次本州赛且第13至22个月遇排名拳手仅满足拳击 | 两种项目按字面同一排名拳手条件作反事实对照，首周期，无伤病例外
theorem rankingRetention (count challenge : Nat) :
    let boxing := 1 ≤ count ∧ challenge ≤ 22
    let mma := 2 ≤ count ∧ challenge ≤ 12
    boxing ∧ ¬mma ↔ 1 ≤ count ∧ challenge ≤ 22 ∧ (count = 1 ∨ 12 < challenge) := by
  dsimp only
  grind

--@ 14611 14612 | 初封称号不等同于已可领腰带，实际胜指定挑战者仍不克服世界头衔及跨级持有禁限 | 只检初封路径，固定被推荐，无世界或国际头衔才通过
theorem titleAndBelt (named other world victory : Bool) :
    let title := named = true ∧ other = false ∧ world = false
    let belt := title ∧ victory = true
    ((title ∧ ¬belt ↔ named = true ∧ other = false ∧ world = false ∧ victory = false) ∧ (world = true → ¬belt)) := by
  dsimp only
  grind

--@ 14613 14544 | 按通常时长职业冠军拳击十轮与综合五轮连同间歇分别39及29分钟；保留最后休息会等差同错 | 固定完整比赛无变更，不含场外停顿，最后轮不休息
theorem titleSchedule (boxing mma : Nat) :
    boxing = 10 * 3 + 9 → mma = 5 * 5 + 4 → (boxing = 39 ∧ mma = 29 ∧ boxing - mma = (10 * 4) - (5 * 6) ∧ boxing ≠ 10 * 4) := by
  grind

--@ 14614 14615 | 按防卫条款解释误引时，另准六十日与九月期限取晚，误取早者的差集恰落两端之间 | 实际获准且无应战，九月到期日和宽限起日已由日历确定；只看继任程序启动时间
theorem defenseGrace (regular grant today : Nat) :
    let grace := grant + 60
    let due := regular < today ∧ grace < today
    let early := regular < today ∨ grace < today
    early ∧ ¬due ↔ regular < today ∧ today ≤ grant + 60 ∨ grant + 60 < today ∧ today ≤ regular := by
  dsimp only
  grind

--@ 14616 14617 | 九月未接受指定挑战的自动降级与另行多数表决除名不同，后者收文三十日可申诉 | 固定已指定，另有违规并书面告知理由，按全体多数假设，不把该申诉自动套前者
theorem challengerAppeals (months votes members days : Nat) :
    let demote := 9 < months
    let review := members < 2 * votes ∧ days ≤ 30
    demote ∧ ¬review ↔ 9 < months ∧ (2 * votes ≤ members ∨ 30 < days) := by
  dsimp only
  grind

--@ 14618 | 获得排名的宣传同意不消除潜在利益或监管关系造成的赞助禁限 | 固定未书面拒绝，宣传属计划事项，监管包括部门
theorem sponsorConsent (ranked champion stake regulated : Bool) :
    let consent := ranked = true ∨ champion = true
    let prohibited := stake = true ∨ regulated = true
    consent ∧ prohibited ∧ regulated = false ↔ (ranked = true ∨ champion = true) ∧ stake = true ∧ regulated = false := by
  dsimp only
  grind

--@ 14499 14650 | 固定十五场记录在案的双人赛，两个可选场次各自可入可不入，联合恰多双入 | 依2026年1月14日纪要34人特许，普通32人，所有人不同、其他许可条件齐，不推实际出场
theorem varianceCard (left right : Bool) :
    let a := if left then 2 else 0
    let b := if right then 2 else 0
    let before := 2 * 15 + a + b ≤ 32
    let after := 2 * 15 + a + b ≤ 34
    ((2 * 15 + a ≤ 32 ∧ 2 * 15 + a ≤ 34) ∧ (2 * 15 + b ≤ 32 ∧ 2 * 15 + b ≤ 34) ∧ after ∧ (after ∧ ¬before ↔ left = true ∧ right = true)) := by
  dsimp only
  grind

--@ 14499 14650 | 固定至多十六场时，余下任意可选场次中普通规则准最多16减基数，变通只添恰满十七场；观察不超剩余普通配额者任一组合可扩张 | 每场两名新选手，基数为其他条件已齐的主卡，假定可自由追加，观察组合以入选数表示，扩张取未观察全不选
theorem varianceFamily (base offered observed selected : Nat) :
    base ≤ 16 → observed ≤ offered → selected ≤ observed → ((2 * (base + selected) ≤ 32 ↔ selected ≤ 16 - base) ∧ (2 * (base + selected) ≤ 34 ∧ ¬2 * (base + selected) ≤ 32 ↔ selected = 17 - base) ∧ (observed ≤ 16 - base → 2 * (base + selected) ≤ 32 ∧ 2 * (base + selected) ≤ 34)) := by
  grind

--@ 14499 14650 14498 | 纯综合节目满足固定20轮下限时，两人一场的32升34人只改十七场；达不到下限或其他资格不齐则不改 | 限两口径都用20轮、无其他变通影响，非对混合卡片普通下限的解释
theorem varianceRedundancy (bouts rounds : Nat) (other : Bool) :
    let feasible := 20 ≤ rounds ∧ other = true
    let same := (feasible ∧ 2 * bouts ≤ 32 ↔ feasible ∧ 2 * bouts ≤ 34)
    same ↔ rounds < 20 ∨ other = false ∨ bouts ≠ 17 := by
  dsimp only
  grind

--@ 14516 14518 14519 | 男女分室各须整垫和废物袋，合计够不保证逐室满足 | 有男女赛事，两间独立各分配一类，门口安保与场边袋及其余急救供应齐
theorem roomProvision (first second : Nat) (bagsOne bagsTwo separated : Bool) :
    let localOK := first ≥ 1 ∧ second ≥ 1 ∧ bagsOne = true ∧ bagsTwo = true ∧ separated = true
    first + second ≥ 2 → (¬localOK ↔ first = 0 ∨ second = 0 ∨ bagsOne = false ∨ bagsTwo = false ∨ separated = false) := by
  dsimp only
  grind

--@ 14523 14524 14620 | 三项绳内边长及外伸下限上限存在交集，但普通拳击与综合规则完整绳数不兼容 | 按项目分别比较而非要求一项赛兼受三规，边长英尺，外伸英寸，只问三项
theorem ringGeometry (side apron ropes : Nat) :
    let box := side = 20 ∧ 18 ≤ apron
    let mma := 20 ≤ side ∧ side ≤ 32 ∧ 18 ≤ apron
    let regional := (side = 18 ∨ side = 20 ∨ side = 24) ∧ 36 ≤ apron ∧ apron ≤ 48
    ((box ∧ mma ∧ regional ↔ side = 20 ∧ 36 ≤ apron ∧ apron ≤ 48) ∧ ¬(box ∧ ropes = 4 ∧ mma ∧ ropes = 5)) := by
  dsimp only
  grind

--@ 14512 14524 14620 | 综合可用围场且必须预留等效席位；东南亚须擂台，单有该项场地豁免不自动改变委员会席位 | 固定两类同场、围场形制合格，问这两项限制和纪要明列的笼赛特许
theorem cageVariance (area needed : Nat) (variance : Bool) :
    let mma := needed ≤ area
    let joint := mma ∧ variance = true
    ((mma ∧ ¬joint ↔ needed ≤ area ∧ variance = false) ∧ (area < needed → ¬joint)) := by
  dsimp only
  grind

--@ 14520 14619 14627 14650 | 业余东南亚非特重级双方同重至少十二，若误套普通踢拳八至十则无解；按定义分开有十二见证 | 须许可且由委员会认可，非冠军无变通。只测重量与定义，不把普通种类上限并入，保留一般送检
theorem gloveScope (left right : Nat) (belowAllowed covered : Bool) :
    let ordinary := belowAllowed = false ∧ 8 ≤ left ∧ left ≤ 10
    let regional := covered = true ∧ belowAllowed = true ∧ 12 ≤ left ∧ left = right
    ((regional → ¬(8 ≤ left ∧ left ≤ 10) ∧ ¬ordinary) ∧ (left = 12 → right = 12 → belowAllowed = true → covered = true → regional)) := by
  dsimp only
  grind

--@ 14621 14650 | 从未收款及未领职业证仍可能因另一拳类项目官方职业定级被排除业余；缺经历时两端均不过 | 区分定级与持证，限资格分项，不认定实际存在该组合
theorem statusGap (paid licensed otherPro prior experienced : Bool) :
    let amateur := paid = false ∧ licensed = false ∧ otherPro = false
    let pro := prior = true ∧ experienced = true
    paid = false → licensed = false → (¬amateur ∧ ¬pro ↔ otherPro = true ∧ (prior = false ∨ experienced = false)) := by
  dsimp only
  grind

--@ 14578 14579 14580 14582 | 获批组织监督的业余赛须许可、有执照的非选手参与者、规则备案和缴费，委员会自行认可排除19章 | 固定组织获批且监督及规定适用，self 表示改由委员会自身认可，排其他独立规定
theorem amateurScope (self eventLicense officials filed fee : Bool) :
    let org := self = false
    let checks := eventLicense = true ∧ officials = true ∧ filed = true ∧ fee = true
    ¬(org → checks) ↔ self = false ∧ (eventLicense = false ∨ officials = false ∨ filed = false ∨ fee = false) := by
  dsimp only
  grind

--@ 14495 14579 | 同场业余职业合同保额按活动申请列额足以达到组织最低额，但有自付额或未全员覆盖仍不能触发组织接受 | 按两项列额固定，其余39B要求、保费和无利益齐，按覆盖范围比较
theorem insuranceOverlap (medical death deductible : Nat) (allCovered : Bool) :
    medical = 5000 → death = 50000 → (5000 ≤ medical ∧ 50000 ≤ death ∧ (¬(5000 ≤ medical ∧ 50000 ≤ death ∧ deductible = 0 ∧ allCovered = true) ↔ 0 < deductible ∨ allCovered = false)) := by
  grind

--@ 14577 14579 14626 14578 | 批准组织不得要求护胫，两人请求可允许；委员会自行认可的东南亚业余规则要求佩戴获准护胫，特许免该项仍需护肘 | 区分认可主体，组织赛检验无附加指令的普通许可路径，另获指令则不判，不判同一义务冲突，固定护具已批
theorem shinObligor (bothRequest worn elbow variance direction : Bool) :
    let canAllow := bothRequest = true ∧ direction = false
    let ordinary := worn = true ∧ elbow = true
    let changed := (variance = true ∨ worn = true) ∧ elbow = true
    ((changed ∧ ¬ordinary ↔ variance = true ∧ worn = false ∧ elbow = true) ∧ (ordinary ∧ ¬canAllow ↔ worn = true ∧ elbow = true ∧ (bothRequest = false ∨ direction = true))) := by
  dsimp only
  grind

--@ 14525 14543 14544 | 十秒提示不是开轮，合规钟声起算须另到且声响清晰 | 固定铃为开轮、获准提示设备，按秒
theorem audibleClock (warning bell planned : Nat) (clear : Bool) :
    let ready := warning + 10 = planned ∧ bell = planned ∧ clear = true
    ready → warning < bell ∧ bell - warning = 10 ∧ clear = true := by
  dsimp only
  grind

--@ 14533 14532 | 已签约病伤不能出场的检查由请求方分配负担，不产生另收场内紧急处理费的权限 | 该检查已要求且实际进行；另有场内临时处理，排缝合，固定需付检查费
theorem examCharges (fee promoterPaid athletePaid surcharge : Nat) (promoterRequested : Bool) :
    0 < fee → ((promoterPaid = (if promoterRequested then fee else 0) ∧ athletePaid = (if promoterRequested then 0 else fee) ∧ surcharge = 0) → (promoterPaid + athletePaid + surcharge = fee ∧ (promoterPaid > 0 ↔ promoterRequested = true))) := by
  grind

--@ 14530 14555 | 表演赛前后报告合看，赛后申请医疗援助即使无已知伤也入名单，最后时限在离场前 | 限受检者，尽快另计，受伤均已披露，查体为赛后离场前，报告提交无离场前推论
theorem postExam (endTime exam exitTime : Nat) (injury requested : Bool) :
    let timely := endTime < exam ∧ exam < exitTime
    let listed := injury = true ∨ requested = true
    timely ∧ listed ∧ injury = false ↔ endTime < exam ∧ exam < exitTime ∧ injury = false ∧ requested = true := by
  dsimp only
  grind

--@ 14531 | 双方认可仍不越取消门槛，五至不足十磅是业余与职业的分界，复磅一磅内不得科罚 | 按整数磅，原超额决定取消另作解释，不以复磅恢复对赛
theorem weightThreshold (excess recheck : Nat) (agreement withinHour : Bool) :
    let pro := agreement = true ∧ excess < 10
    let amateur := agreement = true ∧ excess < 5
    let cure := withinHour = true ∧ recheck ≤ 1
    pro ∧ ¬amateur ∧ cure ↔ agreement = true ∧ 5 ≤ excess ∧ excess < 10 ∧ withinHour = true ∧ recheck ≤ 1 := by
  dsimp only
  grind

--@ 14535 14540 14541 | 第二场选手也须先于整场首赛报到；其主助手确定可较后，四助手须特批 | 固定第二场，赛事类型允许特殊批准，按时点
theorem chiefBeforeBout (report first name second count : Nat) (authorized : Bool) :
    let good := report < first ∧ name < second ∧ (count ≤ 3 ∨ authorized = true ∧ count ≤ 4)
    first ≤ name → count = 4 → (good ↔ report < first ∧ name < second ∧ authorized = true) := by
  dsimp only
  grind

--@ 14542 14532 | 两名到场不代替场边在座，称重场地不代替称重及赛后两次记录 | 指定医师与表单合格，按每次一份，两次检查，排替代记录
theorem ringsidePrerequisite (doctors forms : Nat) (seated site : Bool) :
    let gate := doctors ≥ 2 ∧ seated = true
    let exams := site = true ∧ forms = 2
    doctors = 2 → site = true → (¬(gate ∧ exams) ↔ seated = false ∨ forms ≠ 2) := by
  dsimp only
  grind

--@ 14539 14570 14613 14574 14553 | 冠军综合五回合三裁判逐轮各卡共十五，平局是列明结果，不应从卡数强推有胜者可宣 | 比赛获所需批准且打满，无无效决议，只看胜和平，宣告仅指宣布胜方
theorem mmaScorecards (cards : Nat) (draw winner : Bool) :
    cards = 3 * 5 → (draw = true ↔ winner = false) → ((cards = 15 ∧ winner = true ↔ draw = false) ∧ (draw = true → cards = 15 ∧ winner = false)) := by
  grind

--@ 14640 14641 14642 | 东南亚最后轮一名评委原判十比十，裁判正式扣一后与仅劝告相差一，不能由评委自行扣 | 固定无其他处罚，warning 不等同 assessed foul，正式裁判判罚或劝告二选一
theorem scoredPenalty (a b : Nat) (assessed : Bool) :
    let adjusted := if assessed then a - 1 else a
    a = 10 → b = 10 → (adjusted < b ↔ assessed = true) ∧ (b - adjusted = (if assessed then 1 else 0)) := by
  dsimp only
  grind

--@ 14629 | 赛前仪式冠军按特别五分钟读，无干扰时才仅靠时限判两制分流 | 未获变通，适用冠军特别文义，仅问时间与干扰失格
theorem ritualLimit (seconds : Nat) (interference : Bool) :
    let ordinary := seconds ≤ 60
    let championship := seconds ≤ 300
    let disqualified := interference = true
    championship ∧ ¬ordinary ∧ ¬disqualified ↔ 60 < seconds ∧ seconds ≤ 300 ∧ interference = false := by
  dsimp only
  grind

--@ 14399 14400 14401 14405 | 公路载客雇用马车的首次许可前每车检查，葬礼除外；首车检查费已含在牌费内 | 固定定义的有轮载人马车，一马一车成对，其余文件具备；问本章许可申请收费与检查
theorem hireScope (pairs checked billed : Nat) (funeral : Bool) :
    let base := 25 + 100 + 50 * (pairs - 1) + 50 * (pairs - 1)
    let duty := funeral = false ∧ pairs > 0
    duty → (((billed = base ∧ checked = pairs) ↔ billed = 25 + 100 * pairs ∧ checked = pairs) ∧ (billed = 25 + 100 * pairs → billed ≠ base + 50)) := by
  dsimp only
  grind

--@ 14400 14402 14407 14410 | 年满18持照受督已可走无能力证学徒例外，未满八十小时或师资未满两年仍不过申证经历关 | 开行中，持牌人雇用且直接监督者为合格师傅，师傅年资按申证条理解
theorem apprenticeSeat (age hours years : Nat) (licensed supervised : Bool) :
    let exception := age ≥ 18 ∧ licensed = true ∧ supervised = true
    let eligible := exception ∧ 80 ≤ hours ∧ 2 ≤ years
    exception ∧ ¬eligible ↔ age ≥ 18 ∧ licensed = true ∧ supervised = true ∧ (hours < 80 ∨ years < 2) := by
  dsimp only
  grind

--@ 14403 14404 14406 | 驾车人随身双证、当月日志可查和车尾牌独立，只有照片识别证不能取代其中任一件 | 普通正式司机，固定均有效，当前已持照片证且车卡齐备
theorem dailyCheck (idBadge driving competency records plate : Bool) :
    let inspect := driving = true ∧ competency = true ∧ records = true ∧ plate = true
    idBadge = true ∧ ¬inspect ↔ idBadge = true ∧ (driving = false ∨ competency = false ∨ records = false ∨ plate = false) := by
  dsimp only
  grind

--@ 14407 14408 | 两次各半小时间隔至少五分，恰满65分钟仅当间隔五分；温度等于18或90仍须排恶劣天气及危险判断 | 整华氏度，只检两次满程和环境门槛；正负温度中限非负
theorem fareWindow (temp breakTime total : Nat) (weather risk : Bool) :
    let climate := 18 ≤ temp ∧ temp ≤ 90 ∧ weather = false ∧ risk = false
    total = 30 + breakTime + 30 → (temp = 18 ∨ temp = 90) → (climate ∧ 5 ≤ breakTime ∧ total ≤ 65 ↔ weather = false ∧ risk = false ∧ breakTime = 5) := by
  dsimp only
  grind

--@ 14409 14403 | 工作日志记载事故不能替代72小时两送及有接触或表观受伤时列兽医 | 已属应报事故，其余签署齐，兽医项含72小时检查
theorem horseReport (office police : Nat) (contact injury vet logged : Bool) :
    let report := office ≤ 72 ∧ police ≤ 72 ∧ ((contact = true ∨ injury = true) → vet = true)
    logged = true ∧ ¬report ↔ logged = true ∧ (office > 72 ∨ police > 72 ∨ (contact = true ∨ injury = true) ∧ vet = false) := by
  dsimp only
  grind

--@ 14401 14410 | 营业证拒发十营业日与撤销十日的差集恰为营业日未逾而普通日已逾 | 同起算日，后者按普通日，法定顺延另排，书面适格且撤销者受不利
theorem carriageRemedy (days business : Nat) (written : Bool) :
    let denied := written = true ∧ business ≤ 10
    let revoked := written = true ∧ days ≤ 10
    business ≤ days → ((revoked → denied) ∧ (denied ∧ ¬revoked ↔ written = true ∧ business ≤ 10 ∧ days > 10)) := by
  dsimp only
  grind

--@ 14706 14707 14708 | 职业参赛者仅有心理损害并不排除基金，误删心理项会漏掉合格的三年居民且近六月未获款者 | 非丧葬，已依法持牌在州内获认可赛事受损，困境因果外给，不判给付，无豁免
theorem psychologicalFund (residence : Nat) (professional mental hardship recent : Bool) :
    let rule := professional = true ∧ mental = true ∧ hardship = true ∧ residence ≥ 36 ∧ recent = false
    professional = true → mental = true → (¬rule ↔ hardship = false ∨ residence < 36 ∨ recent = true) := by
  dsimp only
  grind

--@ 14709 14710 14715 | 免亲到并不免向本人付款须有合格垫款及困难证明，书面困难资料另计 | 豁免仅限到场，垫款事实包括本可授权及证明，排奢侈消费
theorem personalPayment (appeared cause waiver paid hardship : Bool) :
    let hearing := appeared = true ∨ cause = true ∨ waiver = true
    let direct := paid = true ∧ hardship = true
    hearing ∧ ¬direct ∧ appeared = false ↔ (cause = true ∨ waiver = true) ∧ appeared = false ∧ (paid = false ∨ hardship = false) := by
  dsimp only
  grind

--@ 14711 14712 14714 | 申请或听证提供资料任一受信息法约束，书面处理尚非终局时不能只靠书面性走本条上诉 | 固定就申请已作处理，按30A其他条件已满足，受规则约束不等于全部可公开
theorem publicRecord (inApplication inHearing written isFinal : Bool) :
    let governed := inApplication = true ∨ inHearing = true
    let appeal := isFinal = true
    governed ∧ written = true ∧ ¬appeal ∧ inApplication = false ↔ inHearing = true ∧ written = true ∧ isFinal = false ∧ inApplication = false := by
  dsimp only
  grind

--@ 15177 15178 | 仅实际知情会漏掉应知供州内基础设施的骨料商，预包装混凝土例外阻断二者 | 固定目标供货及制造活动，排认可预制工厂等其他例外，不推免州法全部要求
theorem aggregateScope (actual reasonable packaged : Bool) :
    let rule := packaged = false ∧ (actual = true ∨ reasonable = true)
    let narrow := packaged = false ∧ actual = true
    rule ∧ ¬narrow ↔ packaged = false ∧ actual = false ∧ reasonable = true := by
  dsimp only
  grind

--@ 15177 15190 | 一般余项效力规则与不可分例外并读，独立可分时两种保留条件无差异 | 司法已判一项无效，只论其他项目是否享有保留保障，例外不等于自动失效
theorem severabilityScope (related separable other : Bool) :
    let broad := other = true
    let qualified := other = true ∧ ¬(related = true ∧ separable = false)
    ((broad ∧ ¬qualified ↔ other = true ∧ related = true ∧ separable = false) ∧ (separable = true → (broad ↔ qualified))) := by
  dsimp only
  grind

--@ 15180 15182 15186 | 新开采点同时重大改计划，实施前报计划与六十日内报地质报告时点不同；准时报告不授权先售 | 无延期，两报告时点以同一日历表示，售日与接受日不相等，迟延只构成可撤事由
theorem changedSource (plan start revised accept sale : Nat) :
    let deadlines := plan < start ∧ revised ≤ start + 60
    let breach := start + 60 < revised
    start ≤ revised → revised ≤ accept → sale ≠ accept → (deadlines ∧ ¬(accept < sale) ↔ plan < start ∧ ¬breach ∧ sale < accept) := by
  dsimp only
  grind

--@ 15181 15182 15189 | 合格地质报告与独立取样不授权持证人声称主管机关认定质量或资料真实 | 按常规，合格技术员及地质师另经核实，限明列事实
theorem sourceAccuracy (independent qualified signed quality accuracy : Bool) :
    let paper := independent = true ∧ qualified = true ∧ signed = true
    let misstate := quality = true ∨ accuracy = true
    paper → (¬misstate ↔ independent = true ∧ qualified = true ∧ signed = true ∧ quality = false ∧ accuracy = false) := by
  dsimp only
  grind

--@ 15183 15184 15185 | 一至十月不在同年十一至十二月正常申报窗内，普通线上申请每源一千五百美元 | 首次或续办，按每源一份，晚件另依官网，未断言晚件不受理，至次年三月底
theorem feePeriod (month sources paid : Nat) (portal : Bool) :
    let ordinary := 11 ≤ month ∧ month ≤ 12 ∧ portal = true ∧ paid = 1500 * sources
    0 < month → month ≤ 12 → (¬ordinary ↔ month ≤ 10 ∨ portal = false ∨ paid ≠ 1500 * sources) := by
  dsimp only
  grind

--@ 15184 15185 | 四月年度窗与批准日起周年上限窗，在同一发证年内起点相同才完全重合，必要性由两个起点自身见证 | 无撤销、非多年；假定有效批准在发证年，周年按日历给出，左闭右开，两个起点相同则周年相同，不认定批准等同签发
theorem approvalWindows (apr approval nextApr anniversary : Nat) :
    let cover := (apr ≤ approval ∧ approval < nextApr) ∧ (approval ≤ apr ∧ apr < anniversary)
    apr < nextApr → approval < anniversary → (apr = approval → nextApr = anniversary) → (cover ↔ apr = approval ∧ nextApr = anniversary) := by
  dsimp only
  grind

--@ 15184 15185 | 批准晚于四月始日时，按周年与统一年度比较恰分别多出次年尾段和本年前段 | 同一年度内批准，次年周年更晚，非多年无撤销，不推未批准先行有效
theorem laterApproval (apr approval nextApr anniversary probe : Nat) :
    let fiscal := apr ≤ probe ∧ probe < nextApr
    let rolling := approval ≤ probe ∧ probe < anniversary
    apr < approval → approval < nextApr → nextApr < anniversary → ((fiscal ∧ ¬rolling ↔ apr ≤ probe ∧ probe < approval) ∧ (rolling ∧ ¬fiscal ↔ nextApr ≤ probe ∧ probe < anniversary)) := by
  dsimp only
  grind

--@ 15184 15185 | 一至三月已经批准且翌年周年早于四月，合取上限会从年度窗末段剔除而不会添加日期 | 首次普通年证，按法律批准日计算周年；仅测窗口交集，非作法律效力裁断
theorem earlierApproval (approval apr anniversary nextApr probe : Nat) :
    let fiscal := apr ≤ probe ∧ probe < nextApr
    let limited := fiscal ∧ approval ≤ probe ∧ probe < anniversary
    approval < apr → apr < anniversary → anniversary < nextApr → ((fiscal ∧ ¬limited ↔ anniversary ≤ probe ∧ probe < nextApr) ∧ (limited ↔ apr ≤ probe ∧ probe < anniversary)) := by
  dsimp only
  grind

--@ 15185 15186 15187 | 初审补件三十日与拒证后申诉收文三十日各有起点，分配总六十日不足保证逐个达标 | 两项都实际要求，限补件义务及申诉时点，不把拒绝事由19.10(1)(b)错引创造为必拒；无延期
theorem twoRequests (supplement appeal : Nat) (incomplete : Bool) :
    let timely := supplement ≤ 30 ∧ appeal ≤ 30
    let possible := incomplete = true
    possible → supplement + appeal = 60 → (timely ↔ supplement = 30 ∧ appeal = 30) := by
  dsimp only
  grind

--@ 15187 15186 | 虚假资料可致撤销，延期可救迟交书面申请，不能消除指定日缺席自动驳回 | 已撤销且另获延期，完整提交，未改听期，只问免自动驳回
theorem revocationHearing (elapsed extension : Nat) (falseData attend : Bool) :
    let route := falseData = true ∧ elapsed ≤ 30 + extension ∧ attend = true
    30 < elapsed → (route ↔ falseData = true ∧ elapsed - 30 ≤ extension ∧ attend = true) := by
  dsimp only
  grind

--@ 15188 | 双重经营者销售与单批使用记录各留三十年，晚十个月的批次不能同销毁 | 合规供应给州内适格用途，以月为单位，通常记录期限，无其他保存令
theorem recordsLifetime (sold used disposed : Nat) :
    used = sold + 10 → (sold + 360 ≤ disposed ∧ ¬(used + 360 ≤ disposed) ↔ sold + 360 ≤ disposed ∧ disposed < sold + 370) := by
  grind

--@ 15191 15192 15193 15194 | 利益人完整提修规全文仍可免初审并决定不行动，普通通知可二选一 | 固定已提供修订全文外所有要件，机构已选不行动，未免最终通知
theorem petitionDiscretion (interest draft waived mail email : Bool) :
    let request := interest = true ∧ draft = true
    let withoutReview := waived = true
    let notice := mail = true ∨ email = true
    request ∧ withoutReview ∧ notice ∧ mail = false ↔ interest = true ∧ draft = true ∧ waived = true ∧ email = true ∧ mail = false := by
  dsimp only
  grind

--@ 15195 15197 15199 | 主动制规无申请不免公告登记，完整书面意见仍须提前五个营业日 | 适用30A第3条无听证程序，固定机构自启，公告及登记与单份意见分开
theorem noHearingFiling (lead : Nat) (petition filing announced own : Bool) :
    let rule := (petition = true ∨ own = true) ∧ announced = true ∧ filing = true
    let submission := 5 ≤ lead
    petition = false → (rule ∧ ¬submission ↔ announced = true ∧ filing = true ∧ own = true ∧ lead < 5) := by
  dsimp only
  grind

--@ 15198 15199 | 假设性咨询虽原则不倾向回答，已作出的也须按正常营业时间供查，按请求合理收费复制 | 无具体事实仅表倾向，非禁止；只问已作裁决
theorem advisoryAccess (abstract issued office request copy : Bool) :
    let duties := (issued = true → office = true ∧ (request = true → copy = true))
    abstract = true ∧ ¬duties ↔ abstract = true ∧ issued = true ∧ (office = false ∨ request = true ∧ copy = false) := by
  dsimp only
  grind

--@ 15201 15211 | 经营牌不可转，单牌转让须双方书面签字及预批且均信誉良好；转让不消既欠 | 费已付，仅判单牌转让前提与经营牌不可转的差额
theorem permitTransfer (joint prior bothGood debt enterprise : Bool) :
    let sign := joint = true ∧ prior = true ∧ bothGood = true
    let available := enterprise = false ∧ sign
    ((available ∧ debt = true ↔ enterprise = false ∧ joint = true ∧ prior = true ∧ bothGood = true ∧ debt = true) ∧ (enterprise = true → ¬available)) := by
  dsimp only
  grind

--@ 15202 15203 | 二百面整按低档费，误用高档线会在续证材料齐且按期时造成唯一分歧 | 按现有许可个数，续证保险及税证齐以文件变量给定，十一月末营业日另计，无延期
theorem licenseFee (permits received due : Nat) (insurance taxes : Bool) :
    let other := received ≤ due ∧ insurance = true ∧ taxes = true
    let fee := if permits ≤ 200 then 1000 else 1500
    let changed := if permits < 200 then 1000 else 1500
    other ∧ fee ≠ changed ↔ received ≤ due ∧ insurance = true ∧ taxes = true ∧ permits = 200 := by
  dsimp only
  grind

--@ 15204 15208 15218 | 拒收撤销通知按寄后十日推定，三十日听证收件期限相当于寄后四十，误从寄日计算会提前十日判终局 | 按单牌撤销，寄往登记最新地址，无反证或延长，书面内容齐，排听后终局
theorem undelivered (sent received : Nat) :
    let final := sent + 10 + 30 < received
    ((final ↔ sent + 40 < received) ∧ (sent + 30 < received ∧ ¬final ↔ sent + 31 ≤ received ∧ received ≤ sent + 40)) := by
  dsimp only
  grind

--@ 15205 15206 15207 | 地图六百八十尺内两家不等于商业区五百尺内两家，此外续期仍受视觉影响判断 | 同址新证材料与普通续期分时比较，仅有两项可见独立适格活动，已分区，排街具与柱牌
theorem mapRadius (near far : Nat) (visualHarm : Bool) :
    near ≤ far → far ≤ 680 → ((¬(near ≤ 500 ∧ far ≤ 500 ∧ visualHarm = false)) ↔ 500 < far ∨ visualHarm = true) := by
  grind

--@ 15209 15212 15214 | 既有不符牌不得申请变更或延寿修理，天灾后可能另获许可不能据此擅改 | 已损毁，非普通维护，许可批准不当然变更原许可
theorem signAmendment (legacy nature approved extendsLife : Bool) :
    let amendment := legacy = false ∧ approved = true
    let repair := ¬(legacy = true ∧ extendsLife = true)
    let fresh := legacy = true ∧ nature = true
    fresh → ¬amendment ∧ (repair ↔ extendsLife = false) := by
  dsimp only
  grind

--@ 15210 15216 | 普通轮换与电子静帧均十秒；误把普通三条上限套电子时，四条以上即使亮度达标也会被滤掉 | 单面，地方书面同意、切换、其余条件齐，亮度取环境以上十分之一烛光英尺
theorem rotating (messages seconds brightness : Nat) :
    let normal := messages ≤ 3 ∧ 10 ≤ seconds
    let digital := 10 ≤ seconds ∧ brightness ≤ 3
    ((digital ∧ ¬normal ↔ 3 < messages ∧ 10 ≤ seconds ∧ brightness ≤ 3) ∧ (normal ∧ ¬digital ↔ messages ≤ 3 ∧ 10 ≤ seconds ∧ 3 < brightness)) := by
  dsimp only
  grind

--@ 15213 15201 | 年末原证到期可早于满一年建设期限，全年建设期不替代续期 | 新批准年中签发，未续未撤无延，年末与周年末以包含的末日给出
theorem calendarPermit (yearEnd constructionEnd erected : Nat) :
    yearEnd < constructionEnd → ((erected ≤ constructionEnd ∧ ¬erected ≤ yearEnd) ↔ yearEnd < erected ∧ erected ≤ constructionEnd) ∧ yearEnd + 1 ≤ constructionEnd := by
  grind

--@ 15215 15217 | 地址变化超过十日书面报告，收到书面催告七日内补正可避开额外罚条件，不能抹去原逾期 | 催告在逾期后，以完整书面补报即补正，限罚事由不计罚额
theorem addressCure (change notice filed : Nat) :
    change + 10 < notice → notice ≤ filed → (change + 10 < filed ∧ ((change + 10 < filed ∧ ¬notice + 7 < filed) ↔ filed - notice ≤ 7)) := by
  grind

--@ 15222 15226 15227 | 拟设州内商业货主完成后承诺铁路运输可走申请主体路径，仍需提供资格及预算资料 | 非公共机构或承运人，按拟设商业货主路径，项目资格及余件另定
theorem railShipper (inState committed evidence budget : Bool) :
    let eligibility := inState = true ∧ committed = true
    let application := evidence = true ∧ budget = true
    eligibility ∧ ¬application ↔ inState = true ∧ committed = true ∧ (evidence = false ∨ budget = false) := by
  dsimp only
  grind

--@ 15223 15227 15228 | 证明项目财务可行仍须满足设定补助额及出资标准，只有申请额合上限不足 | 仅申请者与补助两来源，项目与工程评审其余满足，出资要求已由主管确定
theorem railBudget (cost request cap contribution minimum : Nat) (feasible : Bool) :
    cost = request + contribution → (¬(request ≤ cap ∧ feasible = true ∧ minimum ≤ contribution) ↔ cap < request ∨ feasible = false ∨ request + minimum > cost) := by
  grind

--@ 15224 15229 | 商议发布指引不能替代书面豁免或放宽立法强制项 | 固定获授权发布，另问可用的豁免，目的相符须有认定
theorem railGuidance (consulted issued written required findings : Bool) :
    let guidelines := consulted = true ∧ issued = true
    let waive := written = true ∧ required = false ∧ findings = true
    guidelines ∧ ¬waive ↔ consulted = true ∧ issued = true ∧ (written = false ∨ required = true ∨ findings = false) := by
  dsimp only
  grind

--@ 15349 15350 15351 | 指定专道再标线或标牌择一，双要求恰漏单标无例外停车 | 已采用，停车非站点，服务例外另须无合理替代
theorem markedLane (designated marked posted responding alternative : Bool) :
    let exc := responding = true ∧ alternative = false
    let proper := designated = true ∧ (marked = true ∨ posted = true) ∧ ¬exc
    let strict := designated = true ∧ marked = true ∧ posted = true ∧ ¬exc
    proper ∧ ¬strict ↔ designated = true ∧ marked ≠ posted ∧ (responding = false ∨ alternative = true) := by
  dsimp only
  grind

--@ 15351 15353 | 同次违规另机关先通知，共有人一人付款终结全部，重复通知责任排除不须两人都付款 | 恰二人，足额按期，无其他解决方式及例外
theorem resolvedNotice (earlier paidA paidB : Bool) :
    let disposed := paidA = true ∨ paidB = true
    let excluded := earlier = true ∧ disposed
    let bad := earlier = true ∧ paidA = true ∧ paidB = true
    excluded ∧ ¬bad ↔ earlier = true ∧ paidA ≠ paidB := by
  dsimp only
  grind

--@ 15352 15356 | 机构终身首次无危险必须警告，若只统计警告加罚款两类则年报罚款数恰扣除警告数，还须公平影响与地点 | 只计上一年合格案件，未用其他酌情警告
theorem annualCount (cases firstSafe fines : Nat) (equity locations : Bool) :
    let proper := fines + firstSafe = cases ∧ equity = true ∧ locations = true
    proper → ((fines = cases ↔ firstSafe = 0) ∧ (fines < cases ↔ 0 < firstSafe) ∧ equity = true ∧ locations = true) := by
  dsimp only
  grind

--@ 15349 15352 15353 | 书面争议或请求听证，违规后六十与通知签发后六十的单向差恰在两截止日之间 | 依6.01并入90K第2条，无顺延，在线递交即收文，签发在违规后不超六十日
theorem noticeAppealGap (violation issued response : Nat) :
    let statute := response ≤ violation + 60
    let rule := response ≤ issued + 60
    violation ≤ issued → issued ≤ violation + 60 → issued ≤ response → ((statute → rule) ∧ (rule ∧ ¬statute ↔ violation + 61 ≤ response ∧ response ≤ issued + 60) ∧ (issued = violation → (rule ↔ statute))) := by
  dsimp only
  grind

--@ 15349 15354 15353 | 同通知延迟下，出租人报送和普通车主异议各有同宽差窗，按不同基准加同一偏移恰同时分歧 | 两案分别为完整转报及在线异议，违规为第零日，通知均在45日内
theorem coupledDelays (lag delta : Nat) :
    let rental := 45 + delta ≤ lag + 45 ∧ ¬45 + delta ≤ 45
    let owner := 60 + delta ≤ lag + 60 ∧ ¬60 + delta ≤ 60
    lag ≤ 45 → ((rental ↔ owner) ∧ (owner ↔ 0 < delta ∧ delta ≤ lag) ∧ (lag = 7 → delta = 3 → rental ∧ owner)) := by
  dsimp only
  grind

--@ 15353 15355 | 把未付款或未书面申诉按字面析取会把只付款的第三份计入，恰在两件未处置时跨三件 | 同一机关非承租人，无听证或待决，新增一份足额付且未申诉，只比触发数
theorem paidOmission (openCount : Nat) (paid appealed : Bool) :
    let raw := openCount + (if paid = false ∨ appealed = false then 1 else 0)
    let coherent := openCount + (if paid = false ∧ appealed = false then 1 else 0)
    paid = true → appealed = false → (3 ≤ raw ∧ ¬3 ≤ coherent ↔ openCount = 2) := by
  dsimp only
  grind

--@ 15354 15355 | 及时完整转报由承租人担责，承租人五件与普通三件只有三四件时一边跨线 | 单一机关，两类主体均逾期不付不争，转报符合两套45日起算，只问门槛
theorem tenantThreshold (unsettled days : Nat) (complete : Bool) :
    let rental := days ≤ 45 ∧ complete = true
    rental → ((unsettled ≥ 3 ∧ ¬(rental ∧ unsettled ≥ 5)) ↔ unsettled = 3 ∨ unsettled = 4) := by
  dsimp only
  grind

--@ 15352 15353 | 按期书面异议、寄决定和付罚的总窗口最多九十五日，总日数不能替代逐段核验 | 从签发计按规章，书面收件，决定签寄同日，负责任后选择付罚
theorem receiptClocks (first answer payment : Nat) :
    let ok := first ≤ 60 ∧ answer ≤ 21 ∧ payment ≤ 14
    ((ok → first + answer + payment ≤ 95) ∧ (first + answer + payment = 95 → (ok ↔ first = 60 ∧ answer = 21 ∧ payment = 14))) := by
  dsimp only
  grind

--@ 15366 15377 15375 | 租区未约定适用21章不排承租商户服务非歧视义务；适用时受保护传单申请另有附条件许可 | 固定出租区、满足主任合理认定、已申请，差别限列举特征所致，法律允许范围内，非合宪性审查
theorem airportSpeech (leaseIncludes protectedRight discrimination : Bool) :
    let mustPermit := leaseIncludes = true ∧ protectedRight = true
    let serviceDutyBroken := discrimination = true
    (serviceDutyBroken ∧ ¬mustPermit ↔ discrimination = true ∧ (leaseIncludes = false ∨ protectedRight = false)) ∧ (protectedRight = true → (mustPermit ↔ leaseIncludes = true)) := by
  dsimp only
  grind

--@ 15368 | 邮寄按美国邮戳而非邮资机日期，当面17时后递交顺延，末日关门另延 | 同一书面请求，邮戳与手交日相同，排17时整，输入下一个营业日及已调整末日
theorem postalCutoff (date nextBusiness cutoff minute : Nat) :
    let hand := if minute > 1020 then nextBusiness else date
    date < nextBusiness → minute ≠ 1020 → (date ≤ cutoff ∧ ¬hand ≤ cutoff ↔ minute > 1020 ∧ date ≤ cutoff ∧ cutoff < nextBusiness) := by
  dsimp only
  grind

--@ 15369 15370 | 有解释备忘录不替代六个月内暂停的事先通知或超期成员表决 | 从原暂停通知起算，超期延长须合法且成员投票，月为单位
theorem clarificationOnly (months : Nat) (memo prior vote : Bool) :
    let gate := prior = true ∧ (6 < months → vote = true)
    let interpretOnly := memo = true ∧ ¬gate
    (interpretOnly ∧ prior = true ↔ memo = true ∧ prior = true ∧ 6 < months ∧ vote = false) := by
  dsimp only
  grind

--@ 15371 15383 15513 | 30章明列州警及TSA的书面告票，21章相应推定只明列港务局，功能继任同算 | 仅看本条初步证据效力，非否定其他证据来源，机构权限外给
theorem citationScope (authority statePolice tsa successor written : Bool) :
    let ordinary := written = true ∧ authority = true
    let secure := written = true ∧ (authority = true ∨ statePolice = true ∨ tsa = true ∨ successor = true)
    secure ∧ ¬ordinary ↔ written = true ∧ authority = false ∧ (statePolice = true ∨ tsa = true ∨ successor = true) := by
  dsimp only
  grind

--@ 15379 15381 15400 | 未书面批准改造与另有危险行为各可违规，21章首与次处罚区间仅五十交接 | 指定单次行为独立触发按一项计，不并罚，首选罚非警告，次在十二月内
theorem terminalAlteration (fine : Nat) (approval endanger : Bool) :
    let breach := approval = false ∨ endanger = true
    breach → ((fine ≤ 50 ∧ 50 ≤ fine ∧ fine ≤ 150 ↔ fine = 50) ∧ (approval = true → endanger = true)) := by
  dsimp only
  grind

--@ 15380 15390 | 机场普通事故全体参与者离场前报告，航空器涉伤损事故由飞行员或经营者另报，两列路径不交 | 固定参与者，航空器事故问此条非全部事故法，迅速要求另计
theorem airportAccident (aircraft harm operator : Bool) :
    let police := aircraft = false
    let ops := aircraft = true ∧ harm = true ∧ operator = true
    (¬(police ∧ ops) ∧ (¬police ∧ ¬ops ↔ aircraft = true ∧ (harm = false ∨ operator = false))) := by
  dsimp only
  grind

--@ 15388 15389 | 拒绝按指示移动与恢复航班清障并非都须先拒绝 | 已损飞机停在规定区域，移机必要性已具，指令另给，限两种移机裁量
theorem disabledAircraft (refusal restore direction : Bool) :
    let move := direction = true ∧ refusal = true
    let rescue := move ∨ restore = true
    rescue ∧ ¬move ↔ restore = true ∧ (direction = false ∨ refusal = false) := by
  dsimp only
  grind

--@ 15391 15418 | 新机种紧急降落同时排除危险禁降裁量与新机噪声条款门槛 | 空中紧急降落，危害判断与标准符合独立给出，非其他法源飞行授权
theorem emergencyLanding (emergency dangerous meets : Bool) :
    let possible := dangerous = true ∧ emergency = false
    let noise := emergency = true ∨ meets = true
    ¬possible ∧ noise ↔ emergency = true ∨ dangerous = false ∧ meets = true := by
  dsimp only
  grind

--@ 15419 15423 | 单日超过六次必达当月六次报告数量门槛，反向不成立；七万五千整不属低重可豁免 | 固定全为商业喷气机起降，比较历史数量触发，非历史噪声比例现行断言
theorem monthlyReport (peak monthly weight : Nat) :
    let daily := 6 < peak
    let report := monthly ≥ 6
    let mayRequest := weight < 75000
    peak ≤ monthly → ((daily → report) ∧ (report ∧ ¬daily ∧ ¬mayRequest ↔ 6 ≤ monthly ∧ peak ≤ 6 ∧ 75000 ≤ weight)) := by
  dsimp only
  grind

--@ 15426 15428 15431 15432 | 超过六十座且无获准豁免的商业客运一次起降各算一次，往返落起共四千 | 固定非军方、两次操作，特许须非常公共需要且别场不可容纳，仅本项罚表
theorem hanscomSeat (capacity : Nat) (special alternative granted : Bool) :
    let waiver := special = true ∧ alternative = false ∧ granted = true
    let charge := if 60 < capacity ∧ ¬waiver then 2 * 2000 else 0
    (charge = 4000 ↔ 60 < capacity ∧ (special = false ∨ alternative = true ∨ granted = false)) := by
  dsimp only
  grind

--@ 15427 15430 | 固定翼噪声证书门槛严格超一万二千五百磅，连续起降禁限含等值 | 日间普通情形，排紧急、既有证明及变通，只看两个重量触发
theorem hanscomBoundary (pounds : Nat) :
    let noise := 12500 < pounds
    let restricted := 12500 ≤ pounds
    ((noise → restricted) ∧ (restricted ∧ ¬noise ↔ pounds = 12500)) := by
  dsimp only
  grind

--@ 15433 15434 15435 15437 | 自服豁免，受规乘客处理商须兼货运且不得外包该必需业务，可外包额外业务仍须书面协议及事先通知 | 其余承租人例外排除，非例外时专营旅客处理，门槛只看26章最低标准
theorem handlerSubcontract (self mandatory agreement notice : Bool) :
    let covered := self = false
    let lawful := covered → mandatory = false ∧ agreement = true ∧ notice = true
    ((¬lawful ↔ self = false ∧ (mandatory = true ∨ agreement = false ∨ notice = false)) ∧ (mandatory = true → (lawful ↔ self = true))) := by
  dsimp only
  grind

--@ 15438 15439 15451 15452 15459 | 机组车、两引导车和两除冰车的五辆下界，不足专用空间或缺证仍不合 | 固定同时经营、车辆用途不兼用、其他设备及监管车另有；只看列出车辆许可与非机坪仓位
theorem fleetAccess (crew escorts deice capacity : Nat) (permits : Bool) :
    let fleet := 1 ≤ crew ∧ 2 ≤ escorts ∧ 2 ≤ deice
    let housed := crew + escorts + deice ≤ capacity ∧ permits = true
    fleet → housed → (5 ≤ capacity ∧ (capacity = 5 → crew = 1 ∧ escorts = 2 ∧ deice = 2) ∧ permits = true) := by
  dsimp only
  grind

--@ 15440 15441 15442 | 共用员工须每项训练、证照与每项配员均满足，非营业时间待命不能替代实际服务时监管人员 | 一名跨岗员工，许可适用，排明示特别标准，待命即时，正在服务
theorem reliefStaff (supervisors : Nat) (trained licensed staffed onCall : Bool) :
    let active := 1 ≤ supervisors ∧ trained = true ∧ licensed = true ∧ staffed = true
    onCall = true ∧ ¬active ↔ onCall = true ∧ (supervisors = 0 ∨ trained = false ∨ licensed = false ∨ staffed = false) := by
  dsimp only
  grind

--@ 15445 15446 15447 | 行李业务承继机坪与货邮设备要求，六辆行李车不能顶替六辆货车及照明 | 按两类车分用，其他最低设备齐，不排合格替代配置
theorem cartsInherited (baggage cargo light : Nat) :
    let ok := 6 ≤ baggage ∧ 6 ≤ cargo ∧ 1 ≤ light
    baggage + cargo = 12 → (ok ↔ baggage = 6 ∧ cargo = 6 ∧ 0 < light) := by
  dsimp only
  grind

--@ 15435 15448 15455 15457 | 乘客处理须含航空器旅客服务、舱内清洁及远机位接送，设备达标不替代临时接送 | 运营商在适用范围，阶梯、垃圾容量及接送的局部门槛，其他项目外给
theorem groundBundle (stairs waste capacity : Nat) (planned emergency : Bool) :
    let service := stairs ≥ 2 ∧ waste ≤ capacity ∧ planned = true ∧ emergency = true
    2 ≤ stairs → waste ≤ capacity → (¬service ↔ planned = false ∨ emergency = false) := by
  dsimp only
  grind

--@ 15440 15453 | 指令触发非承租航司服务前收款，日记账与上缴并不能补正迟收 | 非通航全包商且有收费指令，须实际代收，按时序不另定上缴期限
theorem nonTenantFees (collection service : Nat) (log remit : Bool) :
    let valid := collection < service ∧ log = true ∧ remit = true
    log = true ∧ remit = true ∧ ¬valid ↔ log = true ∧ remit = true ∧ service ≤ collection := by
  dsimp only
  grind

--@ 15435 15454 15460 | 一万五千磅含等值且收到足够保障才有实际搬离义务；及时响应仍须，失履可触发五百到二千罚档 | 通航全包商收到合格请求，未实际搬离，及时响应单计，不含其他罚
theorem planeRemoval (weight fine : Nat) (indemnity responded : Bool) :
    let required := weight ≤ 15000 ∧ indemnity = true
    let band := required ∧ 500 ≤ fine ∧ fine ≤ 2000
    responded = true → ((band → required) ∧ (weight = 15000 → (band ↔ indemnity = true ∧ 500 ≤ fine ∧ fine ≤ 2000))) := by
  dsimp only
  grind

--@ 15441 15458 15460 | 五十人一名客服与监督员分计，一百零一人同场两客服不足且不能靠可见监督员替代，非承租失履首罚上限五百 | 同一处理商同一服务期，客服不兼监督，其他服务齐，假定人员不足构成未提供服务且选择罚款
theorem paxAllocation (passengers reps supervisors fine : Nat) (visible : Bool) :
    let gate := passengers ≤ 50 * reps ∧ supervisors ≥ 1 ∧ visible = true
    let sanction := ¬gate ∧ fine ≤ 500
    passengers = 101 → (sanction ↔ (reps < 3 ∨ supervisors = 0 ∨ visible = false) ∧ fine ≤ 500) := by
  dsimp only
  grind

--@ 15458 | 两航班各分给同一对客服若逐航班检查会漏掉合并超百的边界，两单项各自可容一百 | 额外假设按同一运营者同一同时段总人数计算，固定两名客服、可见主管和其他条件齐，未指定按航班还是运营人分母
theorem passengerBlock (left right : Nat) :
    let one := left ≤ 50 * 2 ∧ right ≤ 50 * 2
    let pool := left + right ≤ 50 * 2
    ((pool → one) ∧ (one ∧ ¬pool ↔ left ≤ 100 ∧ right ≤ 100 ∧ 101 ≤ left + right) ∧ (left = 50 → right = 51 → one ∧ ¬pool)) := by
  dsimp only
  grind

--@ 15488 15507 15489 | 持证人与担保人住址变更通知负共同义务；拒续证后两年内再申须裁量例外，已通知也不能缩短 | 假定已拒续，本人违反30章使双方归责，不把违反当当然拒续
theorem sponsorStatus (elapsed : Nat) (changed notified holderDefault discretionary : Bool) :
    let breach := (changed = true ∧ notified = false) ∨ holderDefault = true
    let gate := 24 ≤ elapsed ∨ discretionary = true
    breach ∧ ¬gate ∧ notified = true ↔ holderDefault = true ∧ elapsed < 24 ∧ discretionary = false ∧ notified = true := by
  dsimp only
  grind

--@ 15509 15510 15511 | 未遂也可构成规章违规，导致机关金钱处罚的足额偿付与另有撤离成本叠加 | 固定法定因果及机关认定，费用无重合，行为完成会违规，问两成本项
theorem liabilityCosts (penalty cost total : Nat) (attempt completed evacuation : Bool) :
    let breach := attempt = true ∨ completed = true
    breach → total = penalty + (if evacuation then cost else 0) → ((total > penalty ↔ evacuation = true ∧ cost > 0) ∧ (completed = false → attempt = true)) := by
  dsimp only
  grind

--@ 15512 15514 15515 | 有风险且收到要求才触发名单义务，未交可构成逐日罚事由；罚后已付不排账户不佳另限证 | 涉规定机场的航班，核名单未交、罚款未付及账户异常分列，其他制裁已履行，均属裁量
theorem manifestSanctions (risk requested missing unpaid standing : Bool) :
    let violation := risk = true ∧ requested = true ∧ missing = true
    let ground := unpaid = true ∨ standing = false
    violation ∧ ground ∧ unpaid = false ↔ risk = true ∧ requested = true ∧ missing = true ∧ unpaid = false ∧ standing = false := by
  dsimp only
  grind

--@ 14678 14686 14685 | 乘员须获操作员授权；十六至十七岁可达到服务员年龄，未达操作员年龄，不能仅靠此人服务身份授权 | 同一个人，非乘员年龄；排其他授权，地点、时段已准，仅问年龄及授权来源
theorem operatorAge (age : Nat) (permitFromWorker : Bool) :
    let attendant := 16 ≤ age
    let operatorGate := 18 ≤ age
    let validSource := operatorGate ∧ permitFromWorker = true
    attendant ∧ permitFromWorker = true ∧ ¬validSource ↔ (age = 16 ∨ age = 17) ∧ permitFromWorker = true := by
  dsimp only
  grind

--@ 14679 14681 | 保险较早届满截断季节证，豁免则访客须书面，未满十八另须家长或监护签 | 无其他失效，截止端点为不再覆盖的时点，获豁免时不以保险截断；只问书面及期限
theorem tramwayInsurance (age insurance december day : Nat) (exempt form guardian : Bool) :
    let term := day < december ∧ (exempt = true ∨ day < insurance)
    let waiver := exempt = true → form = true ∧ (age < 18 → guardian = true)
    insurance ≤ day → (term ∧ waiver ↔ day < december ∧ exempt = true ∧ form = true ∧ (18 ≤ age ∨ guardian = true)) := by
  dsimp only
  grind

--@ 14680 14682 | 五年或五十次可满足检查员资历之一，不替代认证签字和开业前改正核实 | 非其他认证路径，报告已有不合规，改正及宣誓文件均在发证前
theorem inspectionRecord (years prior : Nat) (certified signed corrected affidavit : Bool) :
    let route := years ≥ 5 ∨ prior ≥ 50
    let report := certified = true ∧ signed = true
    route ∧ ¬(report ∧ corrected = true ∧ affidavit = true) ↔ (years ≥ 5 ∨ prior ≥ 50) ∧ (certified = false ∨ signed = false ∨ corrected = false ∨ affidavit = false) := by
  dsimp only
  grind

--@ 14678 14683 14684 14691 | 无厂家材料时工程师三份替代文件分列，拖绳未受七年动态检查不当然免前两份 | 普通持证吊椅与拖绳比较，后者按10.01(2)(d)，其他要求未豁免，前者到期
theorem tramwayRecords (plan manual dynamic : Bool) :
    let tow := plan = true ∧ manual = true
    let chair := tow ∧ dynamic = true
    tow ∧ ¬chair ↔ plan = true ∧ manual = true ∧ dynamic = false := by
  dsimp only
  grind

--@ 14688 14689 14690 | 改造前报批与送件不等于批准，擅改可成听后撤证事由；无听证拒变通可在十日内申请听证 | 已改造，未获变通，受不利者，按日历日，限两种听证阶段
theorem varianceAppeal (lead delay : Nat) (approved : Bool) :
    let risk := approved = false
    let response := delay ≤ 10
    let onSchedule := lead = 21
    (onSchedule ∧ risk ∧ ¬response ↔ lead = 21 ∧ approved = false ∧ 10 < delay) := by
  dsimp only
  grind

--@ 14693 | 规章要求标示的九十日通知文字含实际知悉、合理机会和无实质不利益三项替代；通过通知关仍可超过起诉期 | 限71P直接适用滑雪人身伤，法院已作相应认定，挂号足项，周年由日历给出，排中止
theorem skiNotice (notice suit anniversary : Nat) (knowledge opportunity noPrejudice : Bool) :
    let pass := notice ≤ 90 ∨ knowledge = true ∨ opportunity = true ∨ noPrejudice = true
    let timely := pass ∧ suit ≤ anniversary
    90 < notice → (pass ∧ ¬timely ↔ (knowledge = true ∨ opportunity = true ∨ noPrejudice = true) ∧ anniversary < suit) := by
  dsimp only
  grind

--@ 14694 14695 14701 | 形式上是注册项目持照学徒仍可能因课程未获批而不得计学时；特殊理由裁量须单列 | 同时满足雇用及合法直接监管，不推该裁量取代指定课程要求
theorem apprenticeCredit (registered licensed approved goodCause credited : Bool) :
    let apprentice := registered = true ∧ licensed = true
    let credit := approved = true ∨ goodCause = true ∧ credited = true
    apprentice ∧ ¬credit ↔ registered = true ∧ licensed = true ∧ approved = false ∧ (goodCause = false ∨ credited = false) := by
  dsimp only
  grind

--@ 14695 14696 | 旧申请须署期及收件均早于2026年11月9日，新项只问署期，二者均不命中恰为在途跨日 | 两种技术工普通初申考试文字，按日期序号，未及操作补录、退件、重新申请和豁免
theorem filingGap (dated arrived change : Nat) :
    let before := dated < change ∧ arrived < change
    let after := change ≤ dated
    dated ≤ arrived → ((¬before ∧ ¬after ↔ dated < change ∧ change ≤ arrived) ∧ ¬(before ∧ after)) := by
  dsimp only
  grind

--@ 14695 14696 | 两职业旧条件仅在六千工时且学习250至不足350小时处分流；新450和六千统一后不再有此差 | 按最低学时及工时解释，持证并满足普通形式与核实，制冷有EPA证，未给过渡豁免，比较相同数值非相同课程
theorem trainingSwitch (study hours : Nat) :
    let shortWork := (500 ≤ study ∧ 4000 ≤ hours) ∨ (1000 ≤ study ∧ 2000 ≤ hours)
    let pipe := (350 ≤ study ∧ 6000 ≤ hours) ∨ shortWork
    let cooling := (250 ≤ study ∧ 6000 ≤ hours) ∨ shortWork
    let revised := 450 ≤ study ∧ 6000 ≤ hours
    ((pipe → cooling) ∧ (cooling ∧ ¬pipe ↔ 250 ≤ study ∧ study < 350 ∧ 6000 ≤ hours) ∧ (revised → pipe ∧ cooling)) := by
  dsimp only
  grind

--@ 14695 14696 | 旧转新无变化的充要条件是及时获准沿旧标准，或既无低学时差亦无短工时差 | 比较双时间截面，法定例外要求相关困难且已裁量接受，批准截至2027年5月9日，其他资质全齐
theorem losingPaths (study hours grant endDate : Nat) (pipe hardship accepted : Bool) :
    let low := if pipe then 350 else 250
    let old := (low ≤ study ∧ 6000 ≤ hours) ∨ (500 ≤ study ∧ 4000 ≤ hours) ∨ (1000 ≤ study ∧ 2000 ≤ hours)
    let timely := hardship = true ∧ accepted = true ∧ grant ≤ endDate
    let newGate := (450 ≤ study ∧ 6000 ≤ hours) ∨ (old ∧ timely)
    let gap := (low ≤ study ∧ study < 450 ∧ 6000 ≤ hours) ∨ (500 ≤ study ∧ 4000 ≤ hours ∧ hours < 6000) ∨ (1000 ≤ study ∧ 2000 ≤ hours ∧ hours < 4000)
    ((old ↔ newGate) ↔ timely ∨ ¬gap) := by
  dsimp only
  cases pipe <;> cases hardship <;> cases accepted <;> simp <;> omega

--@ 14695 14696 | 早期学徒牌且在截止前提交只过政策三项门槛，审结若跨过最后可授日则仅看申请日会多算 | 州局公开授权政策，所有旧条件齐，固定委托路径，排另附信说明及特殊延长，批准不自动
theorem delegationDeadline (license cutoff filing last processing : Nat) :
    let cohort := license ≤ cutoff ∧ filing ≤ last
    let grantWindow := cohort ∧ filing + processing ≤ last
    cohort ∧ ¬grantWindow ↔ license ≤ cutoff ∧ filing ≤ last ∧ last - filing < processing := by
  dsimp only
  grind

--@ 14697 | 每年144小时不可用总和替代，即使累计八千工时并通过七成线 | 选学徒期内两年，其余各年足额，合法州内工时及课程已核，试题非空
theorem sprinklerSchool (first second work right questions : Nat) :
    let gate := work ≥ 8000 ∧ 10 * right ≥ 7 * questions
    gate → first + second = 288 → ((first ≥ 144 ∧ second ≥ 144) ↔ first = 144 ∧ second = 144) ∧ (questions = 101 → 71 ≤ right) := by
  dsimp only
  grind

--@ 14699 14700 | 外州资历认可不免无互认时考试，被拒后21日书面异议不能绕开未缴费排除 | 固定类似外州牌，事实反驳齐，考试或发牌拒绝，排单独等同性咨询
theorem credentialsAppeal (elapsed : Nat) (equivalent reciprocal feeDenial : Bool) :
    let exam := reciprocal = false
    let hearing := elapsed ≤ 21 ∧ feeDenial = false
    equivalent = true → (exam ∧ ¬hearing ↔ reciprocal = false ∧ (21 < elapsed ∨ feeDenial = true)) := by
  dsimp only
  grind

--@ 15232 15233 15238 | 2009年11月2日起转交道路桥梁普通许可由MassDOT实施，特别活动也有DCR协调签发路径 | 固定属于转交目录且活动预期影响公众，自时点后，MOU无其他例外，协调路径不是单方签发
theorem transferPermit (listedRoad transferredBridge coordinated organized impact : Bool) :
    let location := listedRoad = true ∨ transferredBridge = true
    let event := organized = true ∧ impact = true
    let dcr := location ∧ event ∧ coordinated = true
    location ∧ event ∧ ¬dcr ↔ (listedRoad = true ∨ transferredBridge = true) ∧ organized = true ∧ impact = true ∧ coordinated = false := by
  dsimp only
  grind

--@ 15236 15237 | 商业特别许可至少向三家征询，获许可后的代行另须明示许可允许 | 合规活动条件和其他考量齐，非独立豁免，计发出征询而非实际回应
theorem vendors (invited replied : Nat) (named transferClause : Bool) :
    let usePermit := invited ≥ 3 ∧ (named = true ∨ transferClause = true)
    replied ≤ invited → (usePermit ∧ replied < 3 ↔ invited ≥ 3 ∧ replied ≤ 2 ∧ (named = true ∨ transferClause = true)) := by
  dsimp only
  grind

--@ 15238 15239 15240 | 监督组织的特别活动需许可并考虑社区及交通，客人违反亦可构成撤销理由，非仅持证人 | 既属需许可且已获证，只检审前因素与一项事后事由，不排任意撤销权
theorem eventReview (organized neighborhood traffic guest holder : Bool) :
    let review := organized = true ∧ neighborhood = true ∧ traffic = true
    let cause := guest = true ∨ holder = true
    review ∧ cause ∧ holder = false ↔ organized = true ∧ neighborhood = true ∧ traffic = true ∧ guest = true ∧ holder = false := by
  dsimp only
  grind

--@ 15240 15242 | 特别许可因客人于园路丢垃圾被撤时超额损害按留款抵扣，首次最高罚款另算 | 确定损害与留款、首次在列处所，假定罚按上限，排重复计算已留金额
theorem retainedAmounts (damage retained total : Nat) :
    total = 1000 + (damage - retained) → ((total = 1000 ↔ damage ≤ retained) ∧ (damage ≥ retained → total + retained = damage + 1000)) := by
  grind

--@ 15243 15244 15245 | 三百尺内DCR巡护另示只明列于行人服从规则，驾驶员的例外依警察，违规罚上限二百 | 同一道路，排巡护同时有警权，假定未按控制设备，驾驶违规才计罚
theorem parkDirection (distance fine : Nat) (ranger police : Bool) :
    let walker := distance ≤ 300 ∧ ranger = false ∧ police = false
    let car := police = false
    distance ≤ 300 → (¬walker ∧ car ∧ fine ≤ 200 ↔ ranger = true ∧ police = false ∧ fine ≤ 200) := by
  dsimp only
  grind

--@ 15247 15248 15249 15250 | 交叉口二十尺内挡坡道无牌也不得停，残障牌不免，代码28可无牌拖车，二十一日后加五元 | 仅此违规，司机已停车，未申听证，无标牌，well beyond 另判不等于任意超二十
theorem accessRamp (distance payment : Nat) (placard : Bool) :
    let offense := distance ≤ 20
    let canTowUnposted := offense
    let amount := if offense then 50 + (if payment > 21 then 5 else 0) else 0
    placard = true → distance ≤ 20 → canTowUnposted ∧ (amount = 55 ↔ payment > 21) := by
  dsimp only
  grind

--@ 15251 15252 15254 | 市镇公共道路设计项目须准备纳入招标的方案并咨询，市规或集体协议相抵部分除外 | 普通设计项目，冲突仅针对该项，非紧急，发包人是市镇
theorem constructionPlan (bylaw bargain solicited consulted : Bool) :
    let govern := bylaw = false ∧ bargain = false
    let plan := solicited = true ∧ consulted = true
    ¬(govern → plan) ↔ bylaw = false ∧ bargain = false ∧ (solicited = false ∨ consulted = false) := by
  dsimp only
  grind

--@ 15255 15256 15257 | 普通高速段分隔许可与预排警员未到的替代路径分开，改用指挥员仍须十八岁及有效认证 | 不属低流量，适宜且安全，不用两类人员例外未启动，假定授权代表可替代，培训简报满足
theorem replacementFlagger (age : Nat) (separated missing certified : Bool) :
    let route := separated = true ∨ missing = true
    let ready := route ∧ 18 ≤ age ∧ certified = true
    ready ∧ separated = false ↔ missing = true ∧ 18 ≤ age ∧ certified = true ∧ separated = false := by
  dsimp only
  grind

--@ 15258 | 州项目市镇加派如被认定无必要或不合方案，市镇负额外补偿 | 无额外涨价请求争议，补偿正数，金额为同费率基准
theorem municipalBill (additional : Nat) (unneeded conflict : Bool) :
    let localBill := if unneeded = true ∨ conflict = true then additional else 0
    0 < additional → (localBill > 0 ↔ unneeded = true ∨ conflict = true) := by
  dsimp only
  grind

--@ 15301 15303 15304 15305 | 城际公交申请包括关联公司，积极行动和线路授权证明与按申请评优、法定合规不可互换 | 促成审查进入授予的组合检查，4.06自引按紧邻4.05协调，不推当然得奖
theorem intercityAward (affiliates affirmative route merit statutory : Bool) :
    let packet := affiliates = true ∧ affirmative = true ∧ route = true
    let decision := merit = true ∧ statutory = true
    decision ∧ ¬packet ↔ merit = true ∧ statutory = true ∧ (affiliates = false ∨ affirmative = false ∨ route = false) := by
  dsimp only
  grind

--@ 15306 | 七年租约即使未满也可先触发三十日交车；满期优先的假设下合取取早 | 固定已认定失履，七周年日历外给，仅问两项均适用时最迟交还日
theorem surrenderBus (finding expiry returned : Nat) :
    let timely := returned ≤ finding + 30 ∧ returned ≤ expiry
    ((timely ↔ returned ≤ min (finding + 30) expiry) ∧ (finding + 30 < expiry → ¬(expiry ≤ finding + 30))) := by
  dsimp only
  grind

--@ 15343 15344 15345 15348 | 运营受托渡轮已付票款却未应要求出示凭证可触发三年首次书面警告，近十二月年报单计 | 排冒用减费卡，已认定首次，警告年龄取完整月且不在十二月边界
theorem ferryProof (months : Nat) (owned contracted paid noProof : Bool) :
    let fleet := owned = true ∨ contracted = true
    let evasion := fleet ∧ paid = false
    let report := fleet ∧ noProof = true ∧ months < 12
    report ∧ ¬evasion ↔ (owned = true ∨ contracted = true) ∧ noProof = true ∧ months < 12 ∧ paid = true := by
  dsimp only
  grind

--@ 15345 15347 | 书面异议不放弃听证权但不会把原到期日改成处理后六十日，等待答复再提可能超时 | 罚单到期为第60日，邮电材料齐并按期收到，决定送达与作出同日，未另改期
theorem fareRequest (appeal review : Nat) :
    appeal ≤ 60 → review ≤ 60 → (appeal + review > 60 ↔ review > 60 - appeal) ∧ (appeal = 60 → review > 0 → 60 < appeal + review) := by
  grind

--@ 15308 15310 15311 | 无人航空器仍是航空器，操作者证照与器物登记独立，免贴花不免本人年登与器证签章 | 固定州内居民、两端均确有登记义务，正式证在期，联邦条件另满足
theorem aircraftRegistrations (unmanned pilot registered stamped signed : Bool) :
    let person := pilot = true
    let vehicle := registered = true ∧ stamped = true ∧ signed = true
    let decalRequired := unmanned = false
    (¬decalRequired ∧ person ∧ ¬vehicle ↔ unmanned = true ∧ pilot = true ∧ (registered = false ∨ stamped = false ∨ signed = false)) := by
  dsimp only
  grind

--@ 15311 | 十二月累计满180日时两段数量条件均未命中，未外州登记的179与181日均命中 | 仅3.02(1)(2)，非排除3.02(7)及州法，固定未在其他州领地登记的适格民机
theorem aircraftDayGap (days : Nat) :
    let trigger := 60 < days ∧ days < 180 ∨ 180 < days
    ((60 < days ∧ ¬trigger ↔ days = 180) ∧ (days = 179 ∨ days = 181 → trigger)) := by
  dsimp only
  grind

--@ 15312 15321 15322 | 私用限制起降点五年定期检查有合理通知及逐年登记，不能用一般无通知权限自动冲抵 | 只比较明示条件，定期与一般检查分列，不论实际检查有效性
theorem privateSiteReview (years : Nat) (reasonable registered : Bool) :
    let periodic := years ≤ 5 ∧ reasonable = true
    let general := years ≤ 5
    general ∧ registered = true ∧ ¬periodic ↔ years ≤ 5 ∧ registered = true ∧ reasonable = false := by
  dsimp only
  grind

--@ 15316 15318 15319 15320 | 新设提前九十天交件不等于已批，获准后改造既要通知又受先批和事实范围限制 | 普通新场址，另有实际变更，未另行申请不能只以原证替代
theorem sitingAmendment (lead : Nat) (initial sameFacts notified amended : Bool) :
    let gate := 90 ≤ lead ∧ initial = true
    let next := notified = true ∧ amended = true ∧ sameFacts = true
    gate ∧ ¬next ↔ 90 ≤ lead ∧ initial = true ∧ (notified = false ∨ amended = false ∨ sameFacts = false) := by
  dsimp only
  grind

--@ 15314 15324 15323 | 机场经理持牌后，航空器或机场违规两条停令均可能引后续许可制裁 | 已满21、有同等学历、已获牌，问接获合法停令后不遵守与请求听证时处分门槛，不推必撤
theorem airportManager (aircraftOrder facilityOrder disobey asked hearing : Bool) :
    let breach := (aircraftOrder = true ∨ facilityOrder = true) ∧ disobey = true
    let gate := breach ∧ (asked = true → hearing = true)
    breach ∧ ¬gate ↔ (aircraftOrder = true ∨ facilityOrder = true) ∧ disobey = true ∧ asked = true ∧ hearing = false := by
  dsimp only
  grind

--@ 15323 | 只允许美国公民报名会漏合格常住外籍人士，笔试通过是后续许可要件 | 固定无其他障碍，不推已发证
theorem airportExam (age : Nat) (citizen resident education passed : Bool) :
    let exam := (citizen = true ∨ resident = true) ∧ age ≥ 21 ∧ education = true
    let gate := exam ∧ passed = true
    gate ∧ citizen = false ↔ resident = true ∧ citizen = false ∧ age ≥ 21 ∧ education = true ∧ passed = true := by
  dsimp only
  grind

--@ 15338 15339 15340 | 自主制规两种程序同有五营业日门槛，一边是意向书附完整材料，一边是具名书面件；后补不回填及时意向 | 对同一份书面意见，已具名，不论是否仍受理发言，无其他规定
theorem publicTestimony (days : Nat) (intent copy own : Bool) :
    let heard := own = true ∧ days ≥ 5 ∧ intent = true ∧ copy = true
    let paper := own = true ∧ days ≥ 5
    paper ∧ ¬heard ↔ own = true ∧ days ≥ 5 ∧ (intent = false ∨ copy = false) := by
  dsimp only
  grind

--@ 15334 15336 15337 15341 15342 | 合规请示可免初审而作咨询或不行动，二者均通知请示人，仅作出咨询须供查 | 固定机构作出其一决定，无具体事实仅不倾向，不据此强制不答，限这两路径
theorem advisoryChoice (waived initial notified issued publicView : Bool) :
    let common := (initial = true ∨ waived = true) ∧ notified = true
    let regular := common ∧ (issued = true → publicView = true)
    initial = false → ((regular ∧ publicView = false ↔ waived = true ∧ notified = true ∧ issued = false ∧ publicView = false) ∧ (regular → waived = true)) := by
  dsimp only
  grind

--@ 15407 15408 15411 15412 | 洛根商业地运中郊区计程车有牌照与无牌照虽审批路径不同，接客均需在先可核实预约 | 限定两类郊区车，后者按23.05(2)(d)转非定班豪车，实际接客，排其他例外
theorem suburbanReservations (atLogan commercial medallion reserved : Bool) :
    let scope := atLogan = true ∧ commercial = true
    let ownRule := scope ∧ medallion = true
    let imported := scope ∧ medallion = false
    ((ownRule ∨ imported) ∧ reserved = false ↔ scope ∧ reserved = false) ∧ ¬(ownRule ∧ imported) := by
  dsimp only
  grind

--@ 15410 15416 | 波士顿出租免营运协议及车辆许可，机械套两缺件罚表会多列合计七十五；费争议独立触发收据 | 在适用范围内，争议或乘客请求，收据字段齐，非罚款裁定
theorem taxiReceipt (request dispute agreement receipt vehiclePermit : Bool) :
    let obliged := request = true ∨ dispute = true
    let raw := (if agreement then 0 else 50) + (if vehiclePermit then 0 else 25)
    raw = 75 ∧ obliged ∧ request = false ∧ receipt = false ↔ agreement = false ∧ vehiclePermit = false ∧ dispute = true ∧ request = false ∧ receipt = false := by
  dsimp only
  grind

--@ 15413 15412 | 定班豪车及定班巴士只到批准站点，包车巴士另核合法包车与全员行李就绪或主管指示 | 限接客及包车离等候区，非其他行程要求
theorem routeStops (stop charter people bags directed : Bool) :
    let scheduled := stop = true
    let chartered := charter = true ∧ ((people = true ∧ bags = true) ∨ directed = true)
    scheduled ∧ ¬chartered ↔ stop = true ∧ (charter = false ∨ ((people = false ∨ bags = false) ∧ directed = false)) := by
  dsimp only
  grind

--@ 15414 15415 15408 | 合同接驳与服务送货皆可用发放贴花替许可，前者仍须专门租车协议才可招揽，后者只送服务店家 | 固定两辆各自受定义覆盖且均已发贴花，实际招揽及送货
theorem contractDelivery (courtesyVisible deliveryVisible agreement served : Bool) :
    let transport := courtesyVisible = true ∧ agreement = true
    let goods := deliveryVisible = true ∧ served = true
    courtesyVisible = true ∧ deliveryVisible = true → (¬(transport ∧ goods) ↔ agreement = false ∨ served = false) := by
  dsimp only
  grind

end MA.Licensing66
#print axioms MA.Licensing66.professionalDebut
#print axioms MA.Licensing66.promoterDenial
#print axioms MA.Licensing66.secondLicense
#print axioms MA.Licensing66.officialExperience
#print axioms MA.Licensing66.matchmaker
#print axioms MA.Licensing66.suspensionClock
#print axioms MA.Licensing66.promoterLoan
#print axioms MA.Licensing66.lateContracts
#print axioms MA.Licensing66.absenceCauses
#print axioms MA.Licensing66.purseHold
#print axioms MA.Licensing66.officialFees
#print axioms MA.Licensing66.sameDay
#print axioms MA.Licensing66.reschedule
#print axioms MA.Licensing66.cardDiscipline
#print axioms MA.Licensing66.urgentProtest
#print axioms MA.Licensing66.serviceware
#print axioms MA.Licensing66.credentialEntry
#print axioms MA.Licensing66.ticketReceipts
#print axioms MA.Licensing66.electronicReentry
#print axioms MA.Licensing66.revokedFirst
#print axioms MA.Licensing66.repeatDenial
#print axioms MA.Licensing66.separateGrounds
#print axioms MA.Licensing66.trafficException
#print axioms MA.Licensing66.managerUnderBar
#print axioms MA.Licensing66.checkReview
#print axioms MA.Licensing66.parallelSafety
#print axioms MA.Licensing66.complaintVsScore
#print axioms MA.Licensing66.absentHearing
#print axioms MA.Licensing66.evidenceRights
#print axioms MA.Licensing66.separatePanels
#print axioms MA.Licensing66.rankSubmission
#print axioms MA.Licensing66.rankingRetention
#print axioms MA.Licensing66.titleAndBelt
#print axioms MA.Licensing66.titleSchedule
#print axioms MA.Licensing66.defenseGrace
#print axioms MA.Licensing66.challengerAppeals
#print axioms MA.Licensing66.sponsorConsent
#print axioms MA.Licensing66.varianceCard
#print axioms MA.Licensing66.varianceFamily
#print axioms MA.Licensing66.varianceRedundancy
#print axioms MA.Licensing66.roomProvision
#print axioms MA.Licensing66.ringGeometry
#print axioms MA.Licensing66.cageVariance
#print axioms MA.Licensing66.gloveScope
#print axioms MA.Licensing66.statusGap
#print axioms MA.Licensing66.amateurScope
#print axioms MA.Licensing66.insuranceOverlap
#print axioms MA.Licensing66.shinObligor
#print axioms MA.Licensing66.audibleClock
#print axioms MA.Licensing66.examCharges
#print axioms MA.Licensing66.postExam
#print axioms MA.Licensing66.weightThreshold
#print axioms MA.Licensing66.chiefBeforeBout
#print axioms MA.Licensing66.ringsidePrerequisite
#print axioms MA.Licensing66.mmaScorecards
#print axioms MA.Licensing66.scoredPenalty
#print axioms MA.Licensing66.ritualLimit
#print axioms MA.Licensing66.hireScope
#print axioms MA.Licensing66.apprenticeSeat
#print axioms MA.Licensing66.dailyCheck
#print axioms MA.Licensing66.fareWindow
#print axioms MA.Licensing66.horseReport
#print axioms MA.Licensing66.carriageRemedy
#print axioms MA.Licensing66.psychologicalFund
#print axioms MA.Licensing66.personalPayment
#print axioms MA.Licensing66.publicRecord
#print axioms MA.Licensing66.aggregateScope
#print axioms MA.Licensing66.severabilityScope
#print axioms MA.Licensing66.changedSource
#print axioms MA.Licensing66.sourceAccuracy
#print axioms MA.Licensing66.feePeriod
#print axioms MA.Licensing66.approvalWindows
#print axioms MA.Licensing66.laterApproval
#print axioms MA.Licensing66.earlierApproval
#print axioms MA.Licensing66.twoRequests
#print axioms MA.Licensing66.revocationHearing
#print axioms MA.Licensing66.recordsLifetime
#print axioms MA.Licensing66.petitionDiscretion
#print axioms MA.Licensing66.noHearingFiling
#print axioms MA.Licensing66.advisoryAccess
#print axioms MA.Licensing66.permitTransfer
#print axioms MA.Licensing66.licenseFee
#print axioms MA.Licensing66.undelivered
#print axioms MA.Licensing66.mapRadius
#print axioms MA.Licensing66.signAmendment
#print axioms MA.Licensing66.rotating
#print axioms MA.Licensing66.calendarPermit
#print axioms MA.Licensing66.addressCure
#print axioms MA.Licensing66.railShipper
#print axioms MA.Licensing66.railBudget
#print axioms MA.Licensing66.railGuidance
#print axioms MA.Licensing66.markedLane
#print axioms MA.Licensing66.resolvedNotice
#print axioms MA.Licensing66.annualCount
#print axioms MA.Licensing66.noticeAppealGap
#print axioms MA.Licensing66.coupledDelays
#print axioms MA.Licensing66.paidOmission
#print axioms MA.Licensing66.tenantThreshold
#print axioms MA.Licensing66.receiptClocks
#print axioms MA.Licensing66.airportSpeech
#print axioms MA.Licensing66.postalCutoff
#print axioms MA.Licensing66.clarificationOnly
#print axioms MA.Licensing66.citationScope
#print axioms MA.Licensing66.terminalAlteration
#print axioms MA.Licensing66.airportAccident
#print axioms MA.Licensing66.disabledAircraft
#print axioms MA.Licensing66.emergencyLanding
#print axioms MA.Licensing66.monthlyReport
#print axioms MA.Licensing66.hanscomSeat
#print axioms MA.Licensing66.hanscomBoundary
#print axioms MA.Licensing66.handlerSubcontract
#print axioms MA.Licensing66.fleetAccess
#print axioms MA.Licensing66.reliefStaff
#print axioms MA.Licensing66.cartsInherited
#print axioms MA.Licensing66.groundBundle
#print axioms MA.Licensing66.nonTenantFees
#print axioms MA.Licensing66.planeRemoval
#print axioms MA.Licensing66.paxAllocation
#print axioms MA.Licensing66.passengerBlock
#print axioms MA.Licensing66.sponsorStatus
#print axioms MA.Licensing66.liabilityCosts
#print axioms MA.Licensing66.manifestSanctions
#print axioms MA.Licensing66.operatorAge
#print axioms MA.Licensing66.tramwayInsurance
#print axioms MA.Licensing66.inspectionRecord
#print axioms MA.Licensing66.tramwayRecords
#print axioms MA.Licensing66.varianceAppeal
#print axioms MA.Licensing66.skiNotice
#print axioms MA.Licensing66.apprenticeCredit
#print axioms MA.Licensing66.filingGap
#print axioms MA.Licensing66.trainingSwitch
#print axioms MA.Licensing66.losingPaths
#print axioms MA.Licensing66.delegationDeadline
#print axioms MA.Licensing66.sprinklerSchool
#print axioms MA.Licensing66.credentialsAppeal
#print axioms MA.Licensing66.transferPermit
#print axioms MA.Licensing66.vendors
#print axioms MA.Licensing66.eventReview
#print axioms MA.Licensing66.retainedAmounts
#print axioms MA.Licensing66.parkDirection
#print axioms MA.Licensing66.accessRamp
#print axioms MA.Licensing66.constructionPlan
#print axioms MA.Licensing66.replacementFlagger
#print axioms MA.Licensing66.municipalBill
#print axioms MA.Licensing66.intercityAward
#print axioms MA.Licensing66.surrenderBus
#print axioms MA.Licensing66.ferryProof
#print axioms MA.Licensing66.fareRequest
#print axioms MA.Licensing66.aircraftRegistrations
#print axioms MA.Licensing66.aircraftDayGap
#print axioms MA.Licensing66.privateSiteReview
#print axioms MA.Licensing66.sitingAmendment
#print axioms MA.Licensing66.airportManager
#print axioms MA.Licensing66.airportExam
#print axioms MA.Licensing66.publicTestimony
#print axioms MA.Licensing66.advisoryChoice
#print axioms MA.Licensing66.suburbanReservations
#print axioms MA.Licensing66.taxiReceipt
#print axioms MA.Licensing66.routeStops
#print axioms MA.Licensing66.contractDelivery
