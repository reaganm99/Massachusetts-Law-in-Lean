import Std
namespace MA.Hearings67

--@ 8355 8356 8360 | 无条件驱离与履职例外优先读法只在受规制区域内有在册适格员工纯履职时分离 | 适格含雇主及134许可登记，三种区域合并，排除其他禁入
theorem employeeException (listed area staff duty : Bool) :
    let literal := listed = true ∧ area = true
    let narrowed := literal ∧ ¬(staff = true ∧ duty = true)
    (¬(literal ↔ narrowed)) ↔ listed = true ∧ area = true ∧ staff = true ∧ duty = true := by
  dsimp only
  grind

--@ 8356 8357 | 仅以其他理由提出申请也可过动机栏，但缺联系方式或不适当头饰仍阻签 | 仅133.03(1)至(3)及133.02(5)，其余齐且能理解，脸部可辨
theorem signedApplication (email phone head religious other : Bool) :
    let ok := (email = true ∨ phone = true) ∧ (head = false ∨ religious = true) ∧ other = true
    other = true → (¬ok ↔ (email = false ∧ phone = false) ∨ (head = true ∧ religious = false)) := by
  dsimp only
  grind

--@ 8360 8361 | 未驱离普通在册顾客不必然满足明知或轻率未驱离这一处分事由 | 已在规制区且无履职例外，专论(1)(a)，不判断独立(b)或处分结果
theorem ejectionSanction (failure aware reckless masked : Bool) :
    let ground := failure = true ∧ (aware = true ∨ reckless = true) ∧ masked = false
    failure = true → (¬ground ↔ masked = true ∨ (aware = false ∧ reckless = false)) := by
  dsimp only
  grind

--@ 8360 8361 | 从合规计划的三十日指示推不出一般营销禁令也有三十日宽限 | 禁令取直接发到申请载明地址的特例，通知后日，拟定计划门槛非抗辩
theorem marketingContacts (days : Nat) (direct recorded : Bool) :
    let counted := direct = true ∧ recorded = true
    let late := counted ∧ 30 < days
    (counted ∧ ¬late) ↔ direct = true ∧ recorded = true ∧ days ≤ 30 := by
  dsimp only
  grind

--@ 8360 | 没收书面异议已过期而同日起算的汇款期仍开放恰有三十日差段 | 从没收次日起整数日，假定无中止且两事件同日发生
theorem hearingClock (age : Nat) (written : Bool) :
    written = true → ((¬(written = true ∧ age ≤ 15) ∧ age ≤ 45) ↔ 16 ≤ age ∧ age ≤ 15 + 30) := by
  grind

--@ 8362 8835 | 名册前债务和违反自设限制债务两项不禁止条款各有独有范围 | 两笔债务分属赌场和体育平台，只问各自明示保留，不推其他不可追偿
theorem debtPreservation (debt listed : Nat) (designated breached : Bool) :
    let casino := debt < listed
    let sport := designated = true ∧ breached = true
    (¬(casino ↔ sport)) ↔ (debt < listed ∧ (designated = false ∨ breached = false)) ∨ (listed ≤ debt ∧ designated = true ∧ breached = true) := by
  dsimp only
  grind

--@ 8832 8833 | 放宽单次限额早于累积期放宽的差集要求重申且在两首个营业日之间 | 营业日由日历外给，后者为期间届满后次营业日，不推自动生效
theorem reaffirmation (today next afterExpiry : Nat) (again : Bool) :
    let solo := again = true ∧ next ≤ today
    let period := again = true ∧ afterExpiry ≤ today
    (solo ∧ ¬period) ↔ again = true ∧ next ≤ today ∧ today < afterExpiry := by
  dsimp only
  grind

--@ 8320 8322 8323 8324 | 第一类按纳入工程和清场两项计十成之一，误加购地只在地价为零时无差 | RFA2仅列三项，各按十美元为单位，正当保证金或保函
theorem capitalBase (build clear land : Nat) :
    let deposit := (10*build + 10*clear)/10
    deposit = build + clear ∧ (deposit = (10*build + 10*clear + 10*land)/10 ↔ land = 0) := by
  dsimp only
  omega

--@ 8324 8384 8387 | 三十日内合规提供保函仍不推出达到最后阶段后的解保 | 第一类已按批准或修订进度认证，仅问委员会通过与否
theorem releaseBond (age : Nat) (bond certified accepted : Bool) :
    let filed := age ≤ 30 ∧ bond = true
    let release := filed ∧ certified = true ∧ accepted = true
    filed → certified = true → (¬release ↔ accepted = false) := by
  dsimp only
  grind

--@ 8383 8671 | 同一供应商只符合体育设施小企业定义的差集恰为人数合格且三年总收入逾4500万至1.2亿 | 全年完整三年、合并关联企业、州内总部和税务登记均满足，美元
theorem smallBusiness (workers total : Nat) :
    let gaming := workers ≤ 50 ∧ total ≤ 3*15000000
    let sports := workers ≤ 50 ∧ total ≤ 3*40000000
    (¬(gaming ↔ sports)) ↔ workers ≤ 50 ∧ 45000000 < total ∧ total ≤ 120000000 := by
  dsimp only
  grind

--@ 8404 | 广告提到就业前景时缺相关就业统计会让首年按时报告仍不合 | 已认证学校，按整月周年，其他指标交齐
theorem graduationData (months : Nat) (fed ads stats : Bool) :
    let ok := months ≤ 12 ∧ ((fed = true ∨ ads = true) → stats = true)
    months ≤ 12 → stats = false → (¬ok ↔ fed = true ∨ ads = true) := by
  dsimp only
  grind

--@ 8651 8656 | 最后一日提交通过截止检查仍可因调查费差额逾期被拒 | 有适用截止，初款已付，收到差额通知后首次付清，排除顺延
theorem applicationDates (file due cost delay : Nat) :
    let gate := file ≤ due ∧ (cost ≤ 200000 ∨ delay ≤ 30)
    file = due → (¬gate ↔ 200000 < cost ∧ 31 ≤ delay) := by
  dsimp only
  grind

--@ 8653 8661 8662 | 正式适任路径需全部关联人适任，获准必陈理由，拒绝则以请求为条件 | 排除临时，未判断适任充分性或能否开业
theorem awardReasons (grant allFit asked reasons : Bool) :
    let ok := (grant = true → allFit = true) ∧ ((grant = true ∨ asked = true) → reasons = true)
    reasons = false → (ok ↔ grant = false ∧ asked = false) := by
  dsimp only
  grind

--@ 8662 8668 8669 | 多数表决日获批而后收票，三十日交集以表决为早界，差集只在后收票时可能 | 无另定获批日、分期、提前缴款或抵扣，日期从表决日起且付款不早于收票
theorem feeWindows (invoice paid : Nat) :
    let award := paid ≤ 30
    let billed := paid ≤ invoice+30
    invoice ≤ paid → (((award ∧ billed) ↔ award) ∧ ((billed ∧ ¬award) ↔ 31 ≤ paid ∧ paid ≤ 30 + invoice) ∧ (billed ∧ ¬award → 0 < invoice)) := by
  dsimp only
  grind

--@ 8668 | 此前取得临证和续期费的抵扣使已付与待付之和不变 | 计合格百万美元笔数不超过五，仅计牌照费
theorem temporaryCredit (issued renewed : Nat) :
    issued+renewed ≤ 5 → 1000000*(issued+renewed) + (5000000 - 1000000*issued - 1000000*renewed) = 5000000 := by
  omega

--@ 8672 8676 | 按批准计划达到750万但超过三年，或及时却未按计划，均需特别情况举证来避开所述问责 | 第二类体育牌照，整月，排除其他处分事由
theorem investmentDefense (amount months : Nat) (plan extraordinary : Bool) :
    let trigger := ¬(7500000 ≤ amount ∧ months ≤ 36 ∧ plan = true) ∧ extraordinary = false
    7500000 ≤ amount → (trigger ↔ (36 < months ∨ plan = false) ∧ extraordinary = false) := by
  dsimp only
  grind

--@ 8313 8325 | 拟址跨两市时，甲市书面意见已附也不能省掉乙市另一份意见 | 两市均有书面意见，乙市仅据拟址认定所在地，其余材料均齐
theorem permitChart (locatedA locatedB indexedA indexedB : Bool) :
    let chart := (locatedA = true → indexedA = true) ∧ (locatedB = true → indexedB = true)
    locatedA = true → indexedA = true → (¬chart ↔ locatedB = true ∧ indexedB = false) := by
  dsimp only
  grind

--@ 8655 8658 8659 8660 | 三步中预审答疑、实质咨询、公众会议全做，仍会漏掉会前评论方式或必做实评 | 已行政完备，步骤计数为三种各取一次，不用计数判断资格
theorem meritsMeeting (guidance advice publicMeeting modes evaluated : Bool) :
    let count := (if guidance then 1 else 0) + (if advice then 1 else 0) + (if publicMeeting then 1 else 0)
    let ok := (publicMeeting = true → modes = true) ∧ evaluated = true
    count = 3 → (¬ok ↔ evaluated = false ∨ modes = false) := by
  dsimp only
  grind

--@ 8673 8674 | 十日内交付最终设计包仍需达到可制作招标包的状态 | 第二类设计阶段完成，属于索取的项目记录，不涉现场安全限制
theorem recordsInspection (age : Nat) (requested delivered ready : Bool) :
    let docs := requested = true → delivered = true ∧ age ≤ 10 ∧ ready = true
    requested = true → delivered = true → (¬docs ↔ ready = false ∨ age ≥ 11) := by
  dsimp only
  grind

--@ 8342 8352 | 撤销或不续后合格适任者已获选，换发文件仍须同时有正式编号及防护纸 | 原许可和新许可区分，专看两项形式要件
theorem reaward (revoked nonrenewal chosen serial stock : Bool) :
    let issue := (revoked = true ∨ nonrenewal = true) ∧ chosen = true
    let complete := issue ∧ serial = true ∧ stock = true
    chosen = true → (issue ∧ ¬complete ↔ (revoked = true ∨ nonrenewal = true) ∧ (serial = false ∨ stock = false)) := by
  dsimp only
  grind

--@ 8831 8832 8836 | 三种最低选项缺一时仅提替代建议无用，批准也不是放宽基准的授权 | 账户平台，另两种已提供，专问被替换项，获批包括明示免除，比较单一限制
theorem limitationMenu (offered request approved replacement weaker : Bool) :
    let ok := offered = true ∨ (request = true ∧ approved = true ∧ replacement = true ∧ weaker = false)
    offered = false → request = true → (¬ok ↔ approved = false ∨ replacement = false ∨ weaker = true) := by
  dsimp only
  grind

--@ 8832 8833 | 更严即时；放宽单次或期间限额由次营业日改次日，差集恰为已重申且观察日在两界之间 | 1501与1587版，期间按届满所在日，单次按变更请求日。营业日为后继日或更迟
theorem operatingCalendar (request expires business today : Nat) (single reaffirm tighter : Bool) :
    let refDay := if single then request else expires
    let old := tighter = true ∨ (reaffirm = true ∧ business ≤ today)
    let newer := tighter = true ∨ (reaffirm = true ∧ refDay+1 ≤ today)
    refDay < business → ((¬(old ↔ newer)) ↔ tighter = false ∧ reaffirm = true ∧ refDay < today ∧ today < business) := by
  dsimp only
  grind

--@ 8833 | 晚于或同营业日才重申时两个版本首次同时满足时序条件的日期相同，即使存在休息日 | 固定一次放宽，次日和次营业日均相对于相同参照日，允许当日重申且持续有效
theorem sameWhenReaffirmedLate (base business confirmed : Nat) :
    base < business → (max (base+1) confirmed = max business confirmed ↔ business = base+1 ∨ business ≤ confirmed) := by
  grind

--@ 8833 | 周五后若指定周一为次营业日，周六重申可分离两个版本，若周六算营业日则全时点等价 | 反事实日历，令周五为零，已重申且只考查必要时间门槛
theorem fridayCounterexample (today : Nat) :
    ((1 ≤ today ∧ ¬3 ≤ today) ↔ today=1 ∨ today=2) ∧ ((1 ≤ today) ↔ (0+1 ≤ today)) := by
  grind

--@ 8388 8493 | 第二类已审结工程合规仍受检查机会及监控方案获批的双门槛约束 | 仅开业三项必要条件，不以实际完成检查代替机会
theorem openingBlocks (construction opportunity plan : Bool) :
    let ready := construction = true ∧ opportunity = true ∧ plan = true
    construction = true → (¬ready ↔ opportunity = false ∨ plan = false) := by
  dsimp only
  grind

--@ 8407 8478 8502 | IEB工作人员或其他获指定人员索取股权记录，有储存通知也不能拒绝及时开放 | 限定代表委员会依法请求，未获指定不推一般无权
theorem inspectionActors (bureau delegated asked notified access : Bool) :
    let right := (bureau = true ∨ delegated = true) ∧ asked = true
    let ok := notified = true ∧ (right → access = true)
    notified = true → (¬ok ↔ (bureau = true ∨ delegated = true) ∧ asked = true ∧ access = false) := by
  dsimp only
  grind

--@ 8415 8418 8426 | 配足人员仍可因内控缺次级押运线路或重大事件培训部分失败 | 仅检查这三项，主线路完备，缺至少一项的计数
theorem securityPlan (staff backup training : Bool) :
    let missing := (if backup then 0 else 1)+(if training then 0 else 1)
    let ok := staff = true ∧ backup = true ∧ training = true
    staff = true → (¬ok ↔ missing ≥ 1) := by
  dsimp only
  grind

--@ 8419 8422 | 雇员临时凭证与供应商日证不互替，后者两证中缺政府照片证仍失败 | 固定供应商班次、服务期，员工仅核在册和持证；比较两种申请
theorem credentialTracks (forms : Nat) (current licensed photo : Bool) :
    let staff := current = true ∧ licensed = true
    let vendor := forms ≥ 2 ∧ photo = true
    2 ≤ forms → (staff ∧ ¬vendor ↔ current = true ∧ licensed = true ∧ photo = false) := by
  dsimp only
  grind

--@ 8420 8501 | 同一监控室的两项登记句只在IEB成员且非监控员工时对触发范围分离 | 取室员工和部门员工外延相同，按141.09(2)首句，不推免登记权
theorem roomVisitors (entered monitor bureau : Bool) :
    let prior := entered = true ∧ monitor = false ∧ bureau = false
    let onEntry := entered = true ∧ monitor = false
    (¬(prior ↔ onEntry)) ↔ entered = true ∧ monitor = false ∧ bureau = true := by
  dsimp only
  grind

--@ 8421 8442 | 获批搜查政策在实施时才写入手册已迟，可进入不遵规处分事由 | 仅138.38(1)(a)一项，时间为严格先后，不推实际处分
theorem searchPolicy (written launched : Nat) (approval implemented : Bool) :
    let breach := approval = true ∧ implemented = true ∧ ¬written < launched
    approval = true → (breach ↔ implemented = true ∧ launched ≤ written) := by
  dsimp only
  grind

--@ 8424 | 立即通知驻场机构仍不替代四十八小时内上报总检察长部门 | 无公务等例外，发现、违规及移出同刻，第二通知及时性另审
theorem notificationPair (hours : Nat) (immediate sent : Bool) :
    let pair := immediate = true ∧ sent = true ∧ hours ≤ 48
    immediate = true → (¬pair ↔ sent = false ∨ hours ≥ 49) := by
  dsimp only
  grind

--@ 8423 8452 8474 | 指定计数室与列全设备不能补办计数启动前应取的初步报告 | 仅桌箱计数，时间小于只作必要条件，不充分刻画紧接
theorem countProcess (report start : Nat) (room equipment : Bool) :
    let ok := room = true ∧ equipment = true ∧ report < start
    room = true → equipment = true → (¬ok ↔ start ≤ report) := by
  dsimp only
  grind

--@ 8432 8440 | 以会计游戏日起点作开桌盘点日界，午夜后前六小时属于前日 | 限按分钟、相邻两日，库存起点与游戏日同界是模型假设
theorem gamingBoundary (minute : Nat) :
    minute < 1440 → ((1440+minute < 360+1440 ↔ minute ≤ 359) ∧ (360+1440 ≤ 1440+minute ↔ 360 ≤ minute)) := by
  grind

--@ 8438 | 非关键但有监督职务与无监督的关键雇员都在禁令内，无须同时站两岗 | 受雇场所，顾客小费仅核索取或收受
theorem tipBan (key supervisor ask take : Bool) :
    let ban := (key = true ∨ supervisor = true) ∧ (ask = true ∨ take = true)
    let narrow := key = true ∧ supervisor = true ∧ (ask = true ∨ take = true)
    (ban ∧ ¬narrow) ↔ key ≠ supervisor ∧ (ask = true ∨ take = true) := by
  dsimp only
  grind

--@ 8439 8441 8468 | 分发退回筹码有三部门门槛，盘存内控列出补退步骤仍须点明责任人 | 三部门职能互不相容，限以补退执行，余项齐
theorem fillsAndCredits (departments : Nat) (steps named : Bool) :
    let ok := steps = true ∧ named = true ∧ 3 ≤ departments
    steps = true → (¬ok ↔ named = false ∨ departments ≤ 2) := by
  dsimp only
  grind

--@ 8444 8445 | 列入赎回清单仍不得用普通第三方支票，银行本票和旅行支票保留例外 | 排除政府支票、其他限制另审
theorem thirdParty (listed third cashier traveler : Bool) :
    let useCheck := listed = true ∧ (third = false ∨ cashier = true ∨ traveler = true)
    listed = true → (¬useCheck ↔ third = true ∧ cashier = false ∧ traveler = false) := by
  dsimp only
  grind

--@ 8447 8448 | 偿付能力足够仍因现场自愿暂停而不能发新信用，转报委员会另限24小时 | 已完成有效签署并及时传信贷部门，暂停中
theorem creditSuspension (amount ability hours : Nat) (active granted : Bool) :
    let ok := (granted = true → amount ≤ ability ∧ active = false) ∧ hours ≤ 24
    amount ≤ ability → active = true → (ok ↔ granted = false ∧ hours ≤ 24) := by
  dsimp only
  grind

--@ 8450 8446 | 票据退回后部分支付并未取消直交会计部与通知催收部程序 | 按期交存后拒付，未全额赎回，副本已附
theorem dishonorRouting (paid face : Nat) (returned direct notified : Bool) :
    let step := returned = true ∧ paid < face
    let ok := step → direct = true ∧ notified = true
    returned = true → (¬ok ↔ paid < face ∧ (direct = false ∨ notified = false)) := by
  dsimp only
  grind

--@ 8451 8507 | ATM退距合格与机器不得收借贷卡并列，最近距离和支付渠道均须审 | 有列明三区，以英尺计，机器排除其他支付例外
theorem cardSeparation (game simul sports : Nat) (debit credit : Bool) :
    let ok := 15 ≤ min game (min simul sports) ∧ debit = false ∧ credit = false
    game ≥ 15 → (¬ok ↔ simul < 15 ∨ sports < 15 ∨ debit = true ∨ credit = true) := by
  dsimp only
  grind

--@ 8453 8455 8510 | 兑换终端须核账、适用修订GLI20、钞箱至少每七日移换，不是自然周打卡 | 每周相邻两个周一到周日编号零至六，各一次，整体七日按连续天数
theorem kioskControls (first second : Nat) (reconcile standard : Bool) :
    let ok := reconcile = true ∧ standard = true ∧ 7+second ≤ first+7
    first ≤ 6 → second ≤ 6 → (ok ↔ reconcile = true ∧ standard = true ∧ second ≤ first) := by
  dsimp only
  grind

--@ 8456 8508 8509 | 设备内控审红利与促销系统，两个版本号同设会遗漏其中至少一项 | 同时具两系统，分别以主次版本十进制代码13与21指代，非数值大小
theorem standardPair (bonus promo : Nat) :
    bonus=promo → ¬(bonus=13 ∧ promo=21) := by
  grind

--@ 8457 8458 8505 | 已含累进机台规则不等于已做跨场参与前提交与控制器访问书面通知 | 固定同时提供累进、多场同网，访问后核通知
theorem progressiveAccess (submit joinDay : Nat) (policies accessed notified : Bool) :
    let ok := policies = true ∧ submit < joinDay ∧ (accessed = true → notified = true)
    policies = true → (¬ok ↔ joinDay ≤ submit ∨ (accessed = true ∧ notified = false)) := by
  dsimp only
  grind

--@ 8459 8460 | 正好75000有故障证据仍触发查验，非自动凭券支付另触发给付程序 | 比较两项内控动作的相反方向，仅问触发
theorem payoutTriggers (value : Nat) (malfunction voucher : Bool) :
    let inspect := 75000 < value ∨ malfunction = true
    let manual := voucher = false
    value = 75000 → ((inspect ∧ ¬manual ↔ malfunction = true ∧ voucher = true) ∧ (manual ∧ ¬inspect ↔ voucher = false ∧ malfunction = false)) := by
  dsimp only
  grind

--@ 8405 8462 | 未来分期支付的年金奖有余额且得主无不同指示才触发遗产给付条款 | 得主已死亡，审内控，不处理遗嘱归属
theorem annuityEstate (promised paid : Nat) (future direction : Bool) :
    let due := future = true ∧ 0 < promised-paid ∧ direction = false
    future = true → (¬due ↔ promised ≤ paid ∨ direction = true) := by
  dsimp only
  grind

--@ 8463 8464 | 储仓无使用不免除收硬币机料斗移出规定，两项全缺时只有两前提全无才过 | 将138.60残句按使用收币机解，限这两触发
theorem hopperPolicies (reserve coins refill removal : Bool) :
    let ok := (reserve = true → refill = true) ∧ (coins = true → removal = true)
    refill = false → removal = false → (ok ↔ reserve = false ∧ coins = false) := by
  dsimp only
  grind

--@ 8467 8518 | 移动电子设备通常需提前五天请求并获批，短期特别批准仅弥补提前量 | 既有批准设备，非(o)且无其它例外，内部移动规范也须满足
theorem deviceMoves (lead : Nat) (policy approved exception : Bool) :
    let ok := policy = true ∧ approved = true ∧ (5 ≤ lead ∨ exception = true)
    lead < 5 → (ok ↔ policy = true ∧ approved = true ∧ exception = true) := by
  dsimp only
  grind

--@ 8470 8498 | 核定桌数未超仍需符合平面图并在改位前通知 | 只看三项必要条件，增桌伴有改位
theorem relocation (old added limit notice moved : Nat) (layout : Bool) :
    let ok := old+added ≤ limit ∧ layout = true ∧ notice < moved
    old ≤ limit → (ok ↔ added ≤ limit-old ∧ layout = true ∧ notice < moved) := by
  dsimp only
  grind

--@ 8440 8471 | 纸质盘点表签名除首字母姓氏外还需清晰证号和职衔指定位置，并入投箱 | 纸签且不适用例外，核三项
theorem handwrittenSlip (name code placed boxed : Bool) :
    let signed := name = true ∧ code = true ∧ placed = true
    let ok := signed ∧ boxed = true
    boxed = true → name = true → (¬ok ↔ code = false ∨ placed = false) := by
  dsimp only
  grind

--@ 8472 | 正常停业时间排除后，天数误差只在过名义周年而未过顺延界时改变失效判断 | 交易债务，一年长度由日历给定，整日停业且已扣除新区间停业
theorem closureTime (elapsed closed yearDays : Nat) :
    closed ≤ elapsed → ((elapsed > yearDays ∧ ¬(elapsed-closed > yearDays)) ↔ yearDays < elapsed ∧ elapsed ≤ yearDays + closed) := by
  grind

--@ 8427 8430 8436 | 计数与收箱各持不同钥匙仍可能违反开启类型上限与日常机手不得核定末数 | 分别核一收箱钥匙和一计数钥匙，其他程序已满足
theorem custodySeparation (dropKinds countKinds : Nat) (sameKey sameWorker : Bool) :
    let ok := sameKey = false ∧ sameWorker = false ∧ dropKinds ≤ 1 ∧ countKinds ≤ 1
    sameKey = false → (¬ok ↔ sameWorker = true ∨ max dropKinds countKinds ≥ 2) := by
  dsimp only
  grind

--@ 8435 | 受理桌券须限等额赔率且内控仍须明确收钞面向 | 同时受理现金和券，是否规定面向与面向选择分开
theorem couponRestriction (defined accept evenOdds : Bool) :
    let gate := defined = true ∧ (accept = true → evenOdds = true)
    accept = true → (¬gate ↔ defined = false ∨ evenOdds = false) := by
  dsimp only
  grind

--@ 8446 8449 | 不因部分支付重置九十日，误重置会将初票上限后的一段日期误作按期 | 未赎回未并票，政策取上限，102.05顺延以外，付款日不晚于交存
theorem partialRedemption (elapsed paid face dayPaid : Nat) :
    paid < face → dayPaid ≤ elapsed → ((elapsed ≤ dayPaid+90 ∧ ¬elapsed ≤ 90) ↔ 91 ≤ elapsed ∧ elapsed ≤ 90+dayPaid) := by
  grind

--@ 8427 8436 8437 | 固定各三人、各有一非安保，收箱两队人数与关键职员门槛等价于共四名安保且两队都有关键员工 | 桌与机队独立，机队非安保为会计，按至少二人，非共同人员合并
theorem dropTeams (tableSec slotSec : Nat) (tableKey machineKey : Bool) :
    tableSec+1 ≤ 3 → slotSec+1 ≤ 3 → ((2 ≤ tableSec ∧ tableKey = true ∧ 2 ≤ slotSec ∧ machineKey = true) ↔ tableSec+slotSec = 4 ∧ tableKey = true ∧ machineKey = true) := by
  grind

--@ 8412 8492 | 双记权责账目受审计，第三人保管相关文件仍须按委员会给定时间提供 | 已授权审计且文件明定相关，完整准确可辨另核
theorem ledgerAccess (provided due : Nat) (external double accrual : Bool) :
    let ok := double = true ∧ accrual = true ∧ (external = true → provided ≤ due)
    external = true → (¬ok ↔ double = false ∨ accrual = false ∨ due < provided) := by
  dsimp only
  grind

--@ 8473 | 仅作场外应急维护留证时，场内明显可见或可闻且有必要才进所列紧急条款分析 | 只问内部计划中的这一路径，非许可充分条件
theorem filmingReach (outside visible audible emergency necessary : Bool) :
    let nexus := outside = false ∨ visible = true ∨ audible = true
    let pathway := nexus ∧ emergency = true ∧ necessary = true
    outside = true → emergency = true → (¬pathway ↔ (visible = false ∧ audible = false) ∨ necessary = false) := by
  dsimp only
  grind

--@ 8465 8506 | 把GLI13第一章三个删除小节作为唯一拒因会在其余标准及核账合格时多拒 | 只问所列删除编号，拟议审核器把其中一节当作独立拒因
theorem monitorStandards (item : Nat) (compared retained : Bool) :
    let deleted := item=1 ∨ item=3 ∨ item=5
    let core := compared = true ∧ retained = true
    let wrong := core ∧ ¬deleted
    item ≤ 5 → item ≥ 1 → (core ∧ ¬wrong ↔ core ∧ item≠2 ∧ item≠4) := by
  dsimp only
  grind

--@ 8428 8433 | 主库独立核对全部银行资产与是否另设总币库分离 | 使用代币或硬币触发后者，不推未使用时不得自设
theorem mainBank (tokens coins house independent : Bool) :
    let needed := tokens = true ∨ coins = true
    let ok := independent = true ∧ (needed → house = true)
    house = false → (ok ↔ independent = true ∧ tokens = false ∧ coins = false) := by
  dsimp only
  grind

--@ 8479 8482 | 公司结构台账可标作保密不取消委员会请求时提供义务 | 仅就商业秘密或公开有害认知，不判断最终公开
theorem corporateDisclosure (secret adverse request production : Bool) :
    let mark := secret = true ∨ adverse = true
    let breach := request = true ∧ production = false
    mark → request = true → ((mark ∧ breach) ↔ production = false) := by
  dsimp only
  grind

--@ 8480 8481 | 按已申报会计年日历合并四季与年度末时，施工招聘季报和雇员年报同日观察仅第四季两项均需清点 | 年终人为共同检查点，非推同一法定截止；持续有施工，无额外指令
theorem filingsCalendar (quarter : Nat) (yearChosen construction employment : Bool) :
    let ready := yearChosen = true ∧ construction = true ∧ (quarter=4 → employment = true)
    yearChosen = true → construction = true → (¬ready ↔ quarter=4 ∧ employment = false) := by
  dsimp only
  grind

--@ 8483 8486 | 季报最低资本支出能力与年度实际支出可分离，取净年收入每二百美元计七美元 | 无批准跨年方案，季报其余内容含双签均满足，收入基数相同
theorem capitalAbility (units capable spent : Nat) :
    let ability := 35*(200*units) ≤ 1000*capable
    let actual := 35*(200*units) ≤ 1000*spent
    (ability ∧ ¬actual) ↔ spent < 7*units ∧ 7*units ≤ capable := by
  dsimp only
  grind

--@ 8484 | 连续两名审计合伙人都须五年内轮换，独立会计师辞任另有二十日报告 | 母、控股及中间公司均未上市，年和日各按完整事件间隔，已辞任
theorem auditorRotation (lead review report : Nat) :
    let regular := max lead review ≤ 5
    let ok := regular ∧ report ≤ 20
    lead ≤ 5 → (¬ok ↔ review ≥ 6 ∨ report > 20) := by
  dsimp only
  grind

--@ 8488 8489 8490 | 相同净赢额两牌照每日应汇差为每百元二十四元，含第二类九元专项 | 单日实收扣发奖，无调整，正值百元整数倍，次日非假日17时前全额汇
theorem dailyDifference (receipts paid units : Nat) :
    receipts=paid+100*units → 40*(receipts-paid)+9*(receipts-paid)=25*(receipts-paid)+100*24*units := by
  grind

--@ 8490 | 次日为法定假日则翌营业日可与按次日汇付读法错开 | 取应汇当日中午，无时刻端点争议，仅比较日期
theorem holidayTiming (nextBusiness observed : Nat) (holiday : Bool) :
    let due := if holiday then nextBusiness else 1
    1 < nextBusiness → (1 < observed ∧ observed ≤ due ↔ holiday = true ∧ 2 ≤ observed ∧ observed ≤ nextBusiness) := by
  dsimp only
  grind

--@ 8495 8496 | 两张桌各有三台可视PTZ，若实际共享一台则不同设备至少五台 | 每台满足变焦读数要求，另有布局覆盖，精确按集合计数
theorem threeViews (first second shared : Nat) :
    first ≥ 3 → second ≥ 3 → shared=1 → 5 ≤ first+second-shared ∧ (first+second-shared=5 ↔ first=3 ∧ second=3) := by
  grind

--@ 8500 8501 | 监控人员跨部门独立仍需规定转岗间隔并限制监控室入口可见性 | 仅计划内容，未推法定具体间隔
theorem independentMonitors (independent period publicVisible gameVisible : Bool) :
    let ok := independent = true ∧ period = true ∧ publicVisible = false ∧ gameVisible = false
    independent = true → period = true → (¬ok ↔ publicVisible = true ∨ gameVisible = true) := by
  dsimp only
  grind

--@ 8511 8514 | 客户服务器GLI21删1.1、1.2、1.4而界面GLI28只明删1.1，误共用清单多删两项 | 只取第一章四个项目的纳入范围，不推技术不合
theorem incorporatedStandards (item : Nat) :
    let client := item ≠ 1 ∧ item ≠ 2 ∧ item ≠ 4
    let ui := item ≠ 1
    (ui ∧ ¬client) ↔ item=2 ∨ item=4 := by
  dsimp only
  grind

--@ 8512 8507 | 电子桌模拟需要员工在终局前介入时不按该定义自动归入机器禁卡路径 | 模拟环节外无其他归类依据，例外不表示允许收卡
theorem electronicTable (intervene debit credit benefit : Bool) :
    let viaSlot := intervene = false ∧ (debit = true ∨ credit = true ∨ benefit = true)
    intervene = false → debit = false → (viaSlot ↔ credit = true ∨ benefit = true) := by
  dsimp only
  grind

--@ 8513 8515 | 年报涉及数据安全方案不取代开放协议获批、完整兼容及供数能力 | 工业标准协议，最佳实践建议不当强制
theorem dataRequirements (plan approved compatible data : Bool) :
    let gate := plan = true ∧ approved = true ∧ compatible = true ∧ data = true
    approved = true → compatible = true → (¬gate ↔ plan = false ∨ data = false) := by
  dsimp only
  grind

--@ 8516 8517 8519 8520 | 已自费送检，报告送达双方，仍须取得认证并通知才能满足交付前置项 | 新设备，一般独立实验室测试，非特别例外
theorem prototypeDelivery (fee reportVendor reportBoard certified notice : Bool) :
    let pre := fee = true ∧ reportVendor = true ∧ reportBoard = true
    let ok := pre ∧ certified = true ∧ notice = true
    pre → (¬ok ↔ certified = false ∨ notice = false) := by
  dsimp only
  grind

--@ 8523 8518 | 州内同经营控制的不同获准地点间运输可免一日书面预告，移位审批通常仍要五日 | 非(o)，同时涉及已批准位置移动，无特批，审批和预告各计提前天数
theorem internalTransport (shipping request : Nat) (same approved : Bool) :
    let move := same = true ∨ 1 ≤ shipping
    let install := approved = true ∧ 5 ≤ request
    shipping=0 → (move ∧ install ↔ same = true ∧ approved = true ∧ request ≥ 5) := by
  dsimp only
  grind

--@ 8585 8586 8587 8588 | 授权且网站登载的桌戏规则仍不能替代中心文本副本和适用的累进押注专位 | 通常桌戏，无146.63及143.02特别安排，非新变体
theorem postedRules (authorized posted copy progressive area : Bool) :
    let playGate := authorized = true ∧ posted = true
    let ok := playGate ∧ copy = true ∧ (progressive = true → area = true)
    playGate → (¬ok ↔ copy = false ∨ (progressive = true ∧ area = false)) := by
  dsimp only
  grind

--@ 8588 8592 | 按转引的半小时通知与单纯变更上下限的随时通知分离仅在不足三十分钟或未报局 | 在营桌，标志已获批且同时公告，比较147.03(3)及(4)文字，不断定两者均适用
theorem ruleOrLimit (minutes : Nat) (sign announce bureau : Bool) :
    let general := sign = true ∧ announce = true ∧ bureau = true ∧ 30 ≤ minutes
    let limit := sign = true ∧ announce = true
    (limit ∧ ¬general) ↔ sign = true ∧ announce = true ∧ (bureau = false ∨ minutes < 30) := by
  dsimp only
  grind

--@ 8591 | 持有和实际使用的禁制在没有实际使用时需要目的及缺少特许 | 仅所列装置和用途，未判断其他规则
theorem deviceIntent (possess intent used permit : Bool) :
    let violation := permit = false ∧ ((possess = true ∧ intent = true) ∨ used = true)
    used = false → (violation ↔ possess = true ∧ intent = true ∧ permit = false) := by
  dsimp only
  grind

--@ 8593 8594 8595 | 适格两类赛协遵守安全标准仍不解除关闭赛道前至少三十日书面通知 | 适用赛种由标准种或纯种确定，安全仅作分配必要条件
theorem safetyAndNotice (days : Nat) (standard thorough safe closing written : Bool) :
    let covered := standard = true ∨ thorough = true
    let ok := covered ∧ safe = true ∧ (closing = true → written = true ∧ days ≥ 30)
    covered → safe = true → (¬ok ↔ closing = true ∧ (written = false ∨ days ≤ 29)) := by
  dsimp only
  grind

--@ 8612 8613 8614 | 平面图审批和成功测试均需早于发证，确定生效范围不表示立即可营业 | 只核发证前两项及证书生效日，日期为严格时序
theorem licenseSequence (plan passed issue effective start : Nat) :
    let prelim := plan < issue ∧ passed < issue
    let ok := prelim ∧ effective ≤ start
    ok ↔ max plan passed < issue ∧ effective ≤ start := by
  dsimp only
  grind

--@ 8628 | 行政费不逾当财政年可用余额一成，两个部门分别合格不能担保合格 | 两项均合理，已公议，单位相同，余项为零
theorem adminCap (available staff systems : Nat) :
    10*staff ≤ available → 10*systems ≤ available → (available < 10*(staff+systems) ↔ available-10*staff < 10*systems) := by
  grind

--@ 8640 8641 8643 | 私有赛马公司受益持股者主体界为至少一成，转让界严格超过一成，触发并有新资格人时通常须附书面承诺 | 仅单独持股出售，不兼任高管，排除例外与另准，整百分点
theorem thresholdAsymmetry (held transfer : Nat) (newQualifier undertaking : Bool) :
    let path := held ≥ 10 ∧ transfer > 10 ∧ newQualifier = true
    let miss := path ∧ undertaking = false
    transfer ≤ held → (miss ↔ transfer ≥ 11 ∧ newQualifier = true ∧ undertaking = false) := by
  dsimp only
  grind

--@ 8647 | 非法律硬性要求也须兼具一般认定和与立法目的相符才可豁免 | 200系列，只看明示门槛，不推必准
theorem sportsVariance (statute general purpose : Bool) :
    let pass := statute = false ∧ general = true ∧ purpose = true
    general = true → (¬pass ↔ statute = true ∨ purpose = false) := by
  dsimp only
  grind

--@ 8678 8679 8681 8682 | 锁库旧文公开市场持股恰达一成不能用不足一成例外，审批新资格人和控制变化书面承诺为不同门槛 | 受规制间接股份，无其他例外或特允，正额审查费用；不按印刷转引推受让人费用
theorem securitiesTransfer (holding : Nat) (newQualifier control agreement approval : Bool) :
    let notify := holding ≥ 10
    let fee := notify
    let deficiency := fee ∧ ((newQualifier = true ∧ approval = false) ∨ (control = true ∧ agreement = false))
    holding=10 → approval = true → (deficiency ↔ control = true ∧ agreement = false) := by
  dsimp only
  grind

--@ 8692 | 体育名单转引的两组款次只在第一款相交 | 只问233.05列明的转引范围，未填补固定库133.05残缺
theorem listsByRole (clause : Nat) :
    let custodian := clause=1 ∨ clause=3
    let operator := clause=1 ∨ clause=2
    (custodian ∧ operator ↔ clause=1) ∧ (operator ∧ ¬custodian ↔ clause=2) := by
  dsimp only
  grind

--@ 8776 8777 | 同笔体育业务从实体换线上，税差仅在扣真实赢款及联邦消费税后还有正余额时为正 | 单月无其他调整，不折算实物奖，非负且按税额百分之一美元缩放
theorem digitalMargin (gross prizes federal : Nat) :
    prizes+federal ≤ gross → (20*(gross-prizes-federal) > 15*(gross-prizes-federal) ↔ prizes+federal < gross) := by
  grind

--@ 8776 8779 | 梦幻赛经营者注册与配合授权审计不可替代，登记后尚须应查 | 已开展给定范围梦幻比赛，无人出示授权时不作拒查结论
theorem fantasyAudit (registered authorized asked allow : Bool) :
    let ok := registered = true ∧ (authorized = true ∧ asked = true → allow = true)
    registered = true → (¬ok ↔ authorized = true ∧ asked = true ∧ allow = false) := by
  dsimp only
  grind

--@ 8755 8783 8786 | 外包厂商服务器也属运营设备，合规终端不替代标出远程服务器 | 含第三方远程服务器及自助机，限内控地点栏和对应终端标准
theorem vendorIntegration (remote location terminal standard : Bool) :
    let allOk := (remote = true → location = true) ∧ (terminal = true → standard = true)
    terminal = true → standard = true → (¬allOk ↔ remote = true ∧ location = false) := by
  dsimp only
  grind

--@ 8756 8784 8785 | 用于账户报表的设备纳入变更审查，非关键更新不能仅凭本项推出送检 | 运营商，限关键更新批准前送检路径，排除其他触发
theorem criticalUpdate (reportDevice reviewed critical tested : Bool) :
    let path := reportDevice = true → reviewed = true ∧ (critical = true → tested = true)
    reportDevice = true → tested = false → (path ↔ reviewed = true ∧ critical = false) := by
  dsimp only
  grind

--@ 8788 8789 | 具一般认证仍要委员会授权方能提供体育检测，向独立实验室请求的全费与另加官检费分开 | 一般认证路径，独立检测已申请，官检费用已决定征收或不征
theorem sportLab (privateCost publicCost : Nat) (authority certified charged : Bool) :
    let due := privateCost + if charged then publicCost else 0
    let eligible := certified = true ∧ authority = true
    certified = true → ((eligible ∧ due>privateCost) ↔ authority = true ∧ charged = true ∧ 0 < publicCost) := by
  dsimp only
  grind

--@ 8824 8825 | 体育运营测试已过且已到生效日，仍不覆盖证书范围外或被暂停时段 | 体育运营许可仍在期，排除其他限制
theorem certificateLimit (passed effective today : Nat) (scope suspended : Bool) :
    let gate := passed < today ∧ effective ≤ today ∧ scope = true ∧ suspended = false
    passed < today → effective ≤ today → (¬gate ↔ scope = false ∨ suspended = true) := by
  dsimp only
  grind

--@ 8494 8499 8780 | 体育场所继受现场访问义务，通常办公外传须监管机关专用且加密，另有委员会书面准许路径 | 排除广域奖及门禁，专用包括限定地点，固定监管现场访问
theorem offsiteFeed (onsite exclusive encrypted written : Bool) :
    let ok := onsite = true ∧ ((exclusive = true ∧ encrypted = true) ∨ written = true)
    onsite = true → (¬ok ↔ (exclusive = false ∨ encrypted = false) ∧ written = false) := by
  dsimp only
  grind

--@ 8641 8644 | 转让人须付与双方连带可并存，按已付额扣减同一笔钱不双计 | 新资格人，已发生审查费且须先通知，排内部追偿，撤回不退款
theorem reviewDebtors (amount ownerPaid buyerPaid : Nat) (withdrawn : Bool) :
    let outstanding := amount-ownerPaid-buyerPaid
    let doubled := amount+amount-ownerPaid-buyerPaid
    ownerPaid+buyerPaid≤amount → withdrawn = true → (doubled = outstanding + amount ∧ (outstanding=0 ↔ ownerPaid+buyerPaid=amount)) := by
  dsimp only
  grind

--@ 8624 8625 8627 | 符合年度指南的社区建设或运营影响补偿申请仍须审核决定，获款另签文书 | 限定列入指南的社区和项目，未断言其他申请免审
theorem fundAward (impact eligible reviewed award contract : Bool) :
    let path := impact = true ∧ eligible = true
    let process := path → reviewed = true ∧ (award = true → contract = true)
    impact = true → eligible = true → (¬process ↔ reviewed = false ∨ (award = true ∧ contract = false)) := by
  dsimp only
  grind

--@ 8678 | 公开市场受让后合计权益在10%含至20%不含才改变明示事前通知例外 | 同一体育运营商母公司，无其他例外。基点，锁库与1588版
theorem stockAmendment (prior gain : Nat) :
    prior+gain ≤ 10000 → ((¬(prior+gain < 1000 ↔ prior+gain < 2000)) ↔ 1000 ≤ prior+gain ∧ prior+gain ≤ 1999) := by
  grind

--@ 8678 | 两次受让从零分看均不足一成时，两版第二次事前例外仍可分离，恰为累计达一成 | 同人依次完成无处置，同一公开市场母公司股份，非一揽子协议，基点
theorem twoPurchases (first second : Nat) :
    first < 1000 → second < 1000 → ((first+second < 2000 ∧ ¬first+second < 1000) ↔ 1000 ≤ first+second) ∧ first+second < 2000 := by
  grind

--@ 8678 | 两次各800基点为共同选项，按两次均不需事前通知筛选时只有两次均选在新版新增 | 每次可买零或八百基点，零表示不交易，其他条件同两次受让，不声称等同合法性
theorem twoTranches (first second : Bool) :
    let a := if first then 800 else 0
    let b := if second then 800 else 0
    let old := a < 1000 ∧ a+b < 1000
    let newer := a < 2000 ∧ a+b < 2000
    newer ∧ (¬old ↔ first = true ∧ second = true) ∧ (a < 1000 ∧ b < 1000) := by
  dsimp only
  grind

--@ 8524 8525 | 生产前设计送审并通过后，收货三人检查仍须有会计或审计人员和游戏部门成员 | 第三人为其他非监察必设部门，三人身份分离，批准和收货严格时序
theorem productionReview (approved manufacture count : Nat) (account audit games other : Bool) :
    let gate := approved < manufacture ∧ count ≥ 3 ∧ (account = true ∨ audit = true) ∧ games = true ∧ other = true
    approved < manufacture → count=3 → games = true → other = true → (¬gate ↔ account = false ∧ audit = false) := by
  dsimp only
  grind

--@ 8526 8527 8528 | 普通面值片限于游戏区，无面值片进一步限轮盘及原指定桌 | 排除监管特别授权与专用品，已在场内，面值指任一面标面额
theorem chipLocation (assigned used : Nat) (face roulette : Bool) :
    let gate := face = true ∨ (face = false ∧ roulette = true ∧ assigned=used)
    assigned ≠ used → (gate ↔ face = true) := by
  dsimp only
  grind

--@ 8461 8475 8529 | 两类比赛通知都需五营业日，现场比赛用专用片而机器比赛不得用现金或面值片 | 各一授权比赛，通知提前量同，排除现金等价物等其他形式
theorem tournaments (lead : Nat) (special cash value : Bool) :
    let tableOK := lead ≥ 5 ∧ special = true
    let slotOK := lead ≥ 5 ∧ cash = false ∧ value = false
    (tableOK ∧ ¬slotOK) ↔ lead ≥ 5 ∧ special = true ∧ (cash = true ∨ value = true) := by
  dsimp only
  grind

--@ 8530 | 仅荷官且投箱前才可能用抽成专片置换已收面值片，未用则须留盘存盒 | 限扑克房、其余要求满足
theorem rakeHandling (exchange boxing : Nat) (dealer used retained : Bool) :
    let valid := (used = true → dealer = true ∧ exchange < boxing) ∧ (used = false → retained = true)
    retained = false → (valid ↔ used = true ∧ dealer = true ∧ exchange < boxing) := by
  dsimp only
  grind

--@ 8531 8532 8435 | 若未送券样且桌上非等额赔率，只余片或合面数牌两种材料能通过所列路径 | 非机器授权桌戏，牌其余形材及平行面满足，仅问列举材料
theorem instruments (surfaces : Nat) (chip plaque coupon sample evenOdds : Bool) :
    let ok := chip = true ∨ (plaque = true ∧ 2 ≤ surfaces ∧ surfaces ≤ 6) ∨ (coupon = true ∧ sample = true ∧ evenOdds = true)
    sample = false → evenOdds = false → (¬ok ↔ chip = false ∧ (plaque = false ∨ surfaces ≤ 1 ∨ 7 ≤ surfaces)) := by
  dsimp only
  grind

--@ 8533 8534 8535 | 足三十英寸轮盘和合规非金属球也不得取代开台前合资格人员检查 | 按整英寸和十六分之一英寸，检查事项整体外给
theorem rouletteInspection (wheel ball checked start : Nat) (supervisor security : Bool) :
    let ok := wheel ≥ 30 ∧ 12 ≤ ball ∧ ball ≤ 14 ∧ checked < start ∧ (supervisor = true ∨ security = true)
    wheel ≥ 30 → ball=14 → (¬ok ↔ start ≤ checked ∨ (supervisor = false ∧ security = false)) := by
  dsimp only
  grind

--@ 8536 8551 8557 8582 | 四种桌面赔付印文不能用同一比例，普通及另外两种可共同取三比二却排斥Double Attack的一比一 | 仅看明示印文条款，统一按十分数；不推实际支付
theorem requiredSignage (tenths : Nat) :
    let base := tenths=15 ∨ tenths=12
    let pontoon := tenths=15
    let attack := tenths=10
    let freeBet := tenths=15
    (base ∧ pontoon ∧ freeBet ↔ tenths=15) ∧ ¬(base ∧ attack) := by
  dsimp only
  grind

--@ 8537 8538 8539 | 三牌扑克、西班牙21与切换桌相同设位时，仅两者符合席位上限恰为六位 | 只看玩家座位上限，不计荷官
theorem seatingRange (positions : Nat) :
    let n := (if positions≤9 then 1 else 0)+(if positions≤6 then 1 else 0)+(if positions≤5 then 1 else 0)
    n = 2 ↔ positions=6 := by
  dsimp only
  grind

--@ 8540 | 双方各最多八位且合计十六时满配，普通尺寸可行但迷你不可行区在114英寸以上到168英寸 | 只看侧位和长度
theorem miniLength (one two inches : Nat) :
    one ≤ 8 → two ≤ 8 → one+two=16 → (one=8 ∧ two=8) ∧ ((inches ≤ 14*12 ∧ ¬inches*2 ≤ 19*12) ↔ 115 ≤ inches ∧ inches ≤ 168) := by
  grind

--@ 8541 | 按规定发牌程序的中小桌，每靴换牌只在七至九席改变席位限额结果 | 不判断其他程序、尺寸或附加规定
theorem baccaratException (seats : Nat) :
    let change := seats ≤ 9
    let reuse := seats ≤ 9 ∧ seats ≤ 6
    (change ∧ ¬reuse) ↔ 7 ≤ seats ∧ seats ≤ 9 := by
  dsimp only
  grind

--@ 8542 | 五种面额合计52区，五十四区总数还容纳标记和图案各一，任一误增都得削减他项 | 只核类别数，位置顺序另核
theorem wheelCategories (logo joker : Nat) :
    23+15+8+4+2+logo+joker=54 → logo ≥ 1 → joker ≥ 1 → logo=1 ∧ joker=1 := by
  grind

--@ 8543 8570 | 已装骰的手动骰盅即使桌面灯示装置合格，普通台边锁格也不替代主储区锁格 | 限手动已装骰，分区互异且已上锁，审桌与非使用时存放
theorem shakerStorage (illuminated mainArea pitArea : Bool) :
    let ok := illuminated = true ∧ mainArea = true
    pitArea = true → (pitArea = true → mainArea = false) → (illuminated = true → ¬ok) := by
  dsimp only
  grind

--@ 8544 8562 8565 | 六位三桌的各席分区要求不同，六编号位和高低两区的共用模板仅缺亚洲桌每席中区 | 仅核每席手牌区数，朝向和其他布局另审
theorem handAreas (spaces : Nat) :
    let pai := 2*6 ≤ spaces
    let asia := 3*6 ≤ spaces
    let supreme := 6*2 ≤ spaces
    (pai ∧ supreme ∧ ¬asia) ↔ 12 ≤ spaces ∧ spaces < 18 := by
  dsimp only
  grind

--@ 8545 8575 | 一套牌九三十二牌块扣四张死手区，六席每席若各预留四块则余四 | 仅作材料清点，四块预留为模型假设，非发牌结论
theorem tilesBalance (players : Nat) :
    players ≤ 6 → 4+4*players ≤ 32 ∧ (32-(4+4*players)=4 ↔ players=6) := by
  grind

--@ 8546 8550 8560 | 追花桌固定六席每席四区，另两桌每席三区，合计72区方可在各自上限同时满配 | 按恰好最低分区，一桌各一，不计其他区
theorem areaBudget (ride flop : Nat) :
    ride≤7 → flop≤9 → 6*4+3*ride+3*flop ≤ 72 ∧ (6*4+3*ride+3*flop=72 ↔ ride=7 ∧ flop=9) := by
  grind

--@ 8547 8553 | 特殊扑克奖励触发透明上锁容器，另一战争桌必须公布两种赔率，两项不能互替 | 同时开两桌，限容器及披露，其余符合
theorem sideNotices (bonus clearLock tie war : Bool) :
    let ok := (bonus = true → clearLock = true) ∧ tie = true ∧ war = true
    clearLock = false → tie = true → (ok ↔ bonus = false ∧ war = true) := by
  dsimp only
  grind

--@ 8548 8549 8556 | 满配七位三种桌分别取七区、每位两区、每位五区，每种都按两区会低估十四区 | 只数三条指定基础区，不含附加玩法，前后各一桌，按最低数
theorem zoneMix (budget : Nat) :
    let actual := 7+7*2+7*(1+4)
    let guessed := 3*7*2
    (guessed ≤ budget ∧ ¬actual ≤ budget) ↔ 42 ≤ budget ∧ budget < 42+14 := by
  dsimp only
  grind

--@ 8552 8554 | 快速桌与科罗拉多桌弃牌位紧邻方向相反，同一个有序坐标模板不能同时满足 | 玩家视角，左右按严格坐标比较，非全部相邻性
theorem discardSide (discard wager : Nat) :
    ¬(wager<discard ∧ discard<wager) ∧ (discard≠wager → (wager<discard ↔ ¬discard<wager)) := by
  grind

--@ 8555 8559 8566 | 波士顿桌要求两次连续向右，另两桌三区均在先注同一侧但相对玩家远近相反 | 统一坐标系，取图面上方远离玩家，模型假设方位约定，三个布局分别验证
theorem anteDirections (ante first second texas stud : Nat) :
    let boston := ante < first ∧ first < second
    let above := ante < texas
    let below := stud < ante
    boston → above → below → stud < texas ∧ ante+2 ≤ second := by
  dsimp only
  grind

--@ 8558 8580 8581 | 四牌赔率可牌面或标牌呈现，另两桌的等号及可选五张奖励区不被标牌替代 | 后两条件分别指Crazy4常设等号和Criss-cross可选项目，每种一桌
theorem optionalDisplay (printed sign equalMark bonus separate : Bool) :
    let ok := (printed = true ∨ sign = true) ∧ equalMark = true ∧ (bonus = true → separate = true)
    sign = true → (¬ok ↔ equalMark = false ∨ (bonus = true ∧ separate = false)) := by
  dsimp only
  grind

--@ 8561 8563 8564 8567 | 四区型两张七位桌和一张六位桌与两区红犬桌，保持总席数时从四区型移一席到红犬恰省两区 | 按最低主分区，移自双张鬼牌桌，预设其有一席且红犬不足七位
theorem seatExchange (joker texas winner red : Nat) :
    0 < joker → joker ≤ 7 → texas ≤ 6 → winner ≤ 7 → red < 7 → 4*(joker+texas+winner)+2*red = 4*(joker-1+texas+winner)+2*(red+1)+2 ∧ 4*(joker+texas+winner)+2*red ≤ 92 := by
  grind

--@ 8583 8584 | Heads Up与High Card的加注区方向不能共用，奖励区需求依后者所选 | 统一同一参考位，前后取相反方向，仅验证方向和一项奖励区门槛
theorem frontAndBack (anchor raisePos : Nat) (bonus area : Bool) :
    let heads := anchor < raisePos
    let flush := raisePos < anchor ∧ (bonus = true → area = true)
    ¬(heads ∧ flush) ∧ (raisePos < anchor → (¬flush ↔ bonus = true ∧ area = false)) := by
  dsimp only
  grind

--@ 8568 | 通常骰与牌九等四种专用骰尺寸区间至少分离107千分之一英寸 | 正方体边长按千分之一英寸，精度外不推
theorem diceIntervals (normal variant : Nat) :
    750 ≤ normal → normal ≤ 775 → 637 ≤ variant → variant ≤ 643 → 107 ≤ normal-variant ∧ normal-variant ≤ 138 := by
  grind

--@ 8569 8571 8572 | 收牌记录按副而非张计，收骰按颗，均需游戏部门加安保或会计 | 普通52张牌，不适用(8)，两位分别在场共同登记
theorem suppliesInventory (decks dice : Nat) (games security accounting : Bool) :
    let team := games = true ∧ (security = true ∨ accounting = true)
    let units := decks+dice
    let pieces := 52*decks+dice
    team → (pieces=units ↔ decks=0) ∧ pieces=units+51*decks := by
  dsimp only
  grind

--@ 8573 8574 8579 | 改由持证供应商预检预洗不能替代仍在库存的洗牌机锁存监控 | 使用及库存分期，使用时按修订GLI29，库存须锁和专门监控
theorem shufflerInventory (licensed own standard locked camera : Bool) :
    let ok := (licensed = true ∨ own = true) ∧ standard = true ∧ locked = true ∧ camera = true
    licensed = true → standard = true → (¬ok ↔ locked = false ∨ camera = false) := by
  dsimp only
  grind

--@ 8577 8578 | 按通常批准原型要求和保留合法试用的读法，差异仅见待批设备处于指定试验且未具通常批准同一性 | 仅比较146.54(1)与146.55(2)，排除其他检测限制
theorem prototypeTrial (same approved pending trial : Bool) :
    let general := same = true ∧ approved = true
    let special := general ∨ (pending = true ∧ trial = true)
    (special ∧ ¬general) ↔ pending = true ∧ trial = true ∧ (same = false ∨ approved = false) := by
  dsimp only
  grind

--@ 8862 8865 8881 | 签署并按规定归档的代理关系要求逐业主申请，代理获许可也不能认领自己驾驶或训练的马 | 单次车赛认领，业主适格，按一申请对应一人，其他代理手续齐
theorem harnessClaim (owners forms : Nat) (filed driven trained : Bool) :
    let authorization := filed = true ∧ owners ≤ forms
    let ok := authorization ∧ driven = false ∧ trained = false
    filed = true → (¬ok ↔ forms < owners ∨ driven = true ∨ trained = true) := by
  dsimp only
  grind

--@ 8863 8872 8893 | 本州规则与USTA不同时州规则优先，审判员补缺裁决二十四小时报告和受罚后可申请复核可并存 | 复核须满足101.02，比较正式处分和报告两个程序，不推自动受理
theorem judgesAndAppeal (hours : Nat) (stateRule associationRule penalized licensed : Bool) :
    let controlling := if stateRule = associationRule then associationRule else stateRule
    let review := penalized = true ∧ licensed = true
    let reported := hours ≤ 24
    stateRule ≠ associationRule → (controlling ≠ associationRule ∧ ((review ∧ ¬reported) ↔ penalized = true ∧ licensed = true ∧ hours ≥ 25)) := by
  dsimp only
  grind

--@ 8864 8866 | 马房名称登记和揭示身份不替代公司向委员会及审判员双方报送人员名单 | 按公司参与身份，其他证明齐
theorem companyStable (registered disclosed corp board judges : Bool) :
    let gate := registered = true ∧ disclosed = true ∧ (corp = true → board = true ∧ judges = true)
    registered = true → disclosed = true → (¬gate ↔ corp = true ∧ (board = false ∨ judges = false)) := by
  dsimp only
  grind

--@ 8867 8903 | 意图欺诈影响赛果的未遂也受禁，故意明知或相信不合资格仍报名另触普通马赛条文 | 车赛与骑赛分案，只看各一禁止路径，不推其他法无禁令
theorem outcomeIntegrity (attempt dishonest enter knows believes : Bool) :
    let interference := attempt = true ∧ dishonest = true
    let badEntry := enter = true ∧ (knows = true ∨ believes = true)
    attempt = true → (badEntry ∧ ¬interference ↔ enter = true ∧ (knows = true ∨ believes = true) ∧ dishonest = false) := by
  dsimp only
  grind

--@ 8868 8890 | 车赛并列第一均按分得金额视作赢家，均需去检验区，异议成立后仅余马当然触发 | 两马平分且均为正式赢家，无额外指令，异议仅针对乙
theorem tiedWinners (purse half : Nat) (objection : Bool) :
    let remaining := if objection then 1 else 2
    purse=2*half → ((remaining=2 ∧ half+half=purse) ↔ objection = false) ∧ (remaining=1 ↔ objection = true) := by
  dsimp only
  grind

--@ 8869 | 视力报告可由验光师签，体检报告要求医师，双请求时不能只拿前者替代 | 审判员提出两项请求，报告均已提交
theorem driverExams (physical physicianEyes optometrist : Bool) :
    let pair := physical = true ∧ (physicianEyes = true ∨ optometrist = true)
    optometrist = true → (¬pair ↔ physical = false) := by
  dsimp only
  grind

--@ 8871 8906 | 两种赛事中先报名与先占用获准马厩都可触发约束，普通租用未占用不代替报名 | 分案同一时间轴，车赛已获准马厩，骑赛未获准亦无其他适用依据
theorem jurisdictionStart (occupied entered today : Nat) :
    let harness := occupied ≤ today ∨ entered ≤ today
    let horse := entered ≤ today
    (harness ∧ ¬horse) ↔ occupied ≤ today ∧ today < entered := by
  dsimp only
  grind

--@ 8874 8875 | 两名配偶各持不足两成仍可双双触发，未十八者的监护宣誓要求另审 | 只比较3.15(1)明示触发，非推出一般业主许可豁免，甲未成年乙成年
theorem spouseGate (one two : Nat) (affidavit : Bool) :
    let separate := one ≥ 20 ∨ two ≥ 20
    let joint := one+two ≥ 20
    one < 20 → two < 20 → ((joint ∧ ¬separate ∧ affidavit = false) ↔ 20 ≤ one+two ∧ affidavit = false) := by
  dsimp only
  grind

--@ 8876 8917 | 车赛与骑赛检录员均须留装备记录，但批准变更的主体不同 | 两独立赛事，均变更且已记录，按各赛是否得到各自批准
theorem tackApprovals (logHarness logHorse judges stewards : Bool) :
    let harness := logHarness = true ∧ judges = true
    let horse := logHorse = true ∧ stewards = true
    logHarness = true → logHorse = true → (¬(harness ↔ horse) ↔ judges ≠ stewards) := by
  dsimp only
  grind

--@ 8880 8929 | 以本人名义在申请待决时上岗，车赛审判员允许与骑赛监管员允许分开，骑赛申请另有年龄线 | 两案均尚未领证且不存在其他禁止事项，仅核骑赛申请年龄
theorem trainerPermission (age : Nat) (own judges stewards : Bool) :
    let harness := own = true ∧ judges = true
    let horse := own = true ∧ stewards = true ∧ 18 ≤ age
    own = true → (harness ∧ ¬horse ↔ judges = true ∧ (stewards = false ∨ age<18)) := by
  dsimp only
  grind

--@ 8883 8884 8889 | 车赛起跑前检查可由委员会官方兽医或协会受聘且向官方负责的赛事兽医实施 | 各已具其他任职资格，检查人为二选一
theorem examinerRoles (exam start : Nat) (official association accountable : Bool) :
    let correct := official = true ∨ (association = true ∧ accountable = true)
    let ok := exam < start ∧ correct
    official = false → (¬ok ↔ start ≤ exam ∨ association = false ∨ accountable = false) := by
  dsimp only
  grind

--@ 8886 8888 8892 | 赛外检测授权不自行证明物质禁制，环境污染正检仅在超阈才越过本项处分门槛 | 只看无认可方法这一禁制依据、检测和超阈，不裁量处分
theorem sampleLimit (reading threshold : Nat) (authorized recognized : Bool) :
    let sample := authorized = true
    let prohibitedBasis := recognized = false
    let thresholdGate := reading > threshold
    (sample ∧ ¬prohibitedBasis ∧ ¬thresholdGate) ↔ authorized = true ∧ recognized = true ∧ reading ≤ threshold := by
  dsimp only
  grind

--@ 8887 8945 | 车赛处分条款首句逐字自指与骑赛明列连续四节的范围在对应前后节不同 | 章节按28至30对应51至53加23，只核引文不更正疑误
theorem classificationScope (sub : Nat) :
    let harness := sub=29
    let horse := 50 ≤ sub+23 ∧ sub+23 ≤ 53
    28 ≤ sub → sub ≤ 30 → ((horse ∧ ¬harness) ↔ sub=28 ∨ sub=30) := by
  dsimp only
  grind

--@ 8895 8897 8919 | 普通马赛用马房名的合伙须登记，成员达两成应领证，低于两成还受真实需要及批准限制 | 成员也有马匹权益，只看4.26，排除其他身份，明示不足线不等于不得申请
theorem partnershipEntry (share : Nat) (registered need approved licensed : Bool) :
    let memberOK := (share ≥ 20 → licensed = true) ∧ (share<20 ∧ licensed = true → need = true ∧ approved = true)
    let ok := registered = true ∧ memberOK
    licensed = true → (ok ↔ registered = true ∧ (share≥20 ∨ need = true ∧ approved = true)) := by
  dsimp only
  grind

--@ 8897 8902 | 骑赛公司马房人员声明送监管员及委员会后，身份变更仍须立即报告并取得批准 | 马房名已登记，其他文书合格
theorem companyIdentities (stewards commission changed now approved : Bool) :
    let ok := stewards = true ∧ commission = true ∧ (changed = true → now = true ∧ approved = true)
    stewards = true → commission = true → changed = true → (¬ok ↔ now = false ∨ approved = false) := by
  dsimp only
  grind

--@ 8898 8899 | 逐业主申执照不改变同一代理一场只能报一宗认领，两名业主各一宗不通过 | 同一已受权人，足额且对应申请，排自产等其他限制
theorem agentClaims (forms : Nat) (first second : Bool) :
    let claims := (if first then 1 else 0)+(if second then 1 else 0)
    let gate := 2 ≤ forms ∧ claims ≤ 1
    2 ≤ forms → (¬gate ↔ first = true ∧ second = true) := by
  dsimp only
  grind

--@ 8904 8937 | 八个以上参赛利益可按规定退出至八，减至七以下含七需准许，报名仍有效为起跑必要条件 | 合格奖金赛，在截止前，抽签已解决，无其他限制
theorem fieldShrink (total withdrawn : Nat) (permission entered : Bool) :
    let allowed := total ≥ withdrawn+8 ∨ permission = true
    let gate := allowed ∧ entered = true
    8 < total → withdrawn ≤ total → permission = false → (gate ↔ 8 ≤ total-withdrawn ∧ entered = true) := by
  dsimp only
  grind

--@ 8907 8924 | 负重赛公告须载开始罚重日期时间或注明无罚，不能替代秘书另张贴已核准名单 | 有需张贴的马匹，秘书兼任配磅人，限定各一项
theorem registryNotices (penalty timing noneDue posted : Bool) :
    let record := if penalty then timing else noneDue
    let ok := record = true ∧ posted = true
    posted = true → (¬ok ↔ (penalty = true ∧ timing = false) ∨ (penalty = false ∧ noneDue = false)) := by
  dsimp only
  grind

--@ 8908 8910 | 从未获骑手执照的初次申请人不能用旧领照例外，成年后仍需三至五年合同及至少一年服务 | 普通隔夜非让磅，考察学徒减磅的部分必要条件，无书面延期，未算减磅额
theorem apprenticeLimits (age years months : Nat) (prior : Bool) :
    let ageGate := 18 ≤ age ∨ prior = true
    let gate := ageGate ∧ prior = false ∧ 3 ≤ years ∧ years ≤ 5 ∧ months ≥ 12
    gate ↔ 18 ≤ age ∧ prior = false ∧ 3 ≤ years ∧ years ≤ 5 ∧ months ≥ 12 := by
  dsimp only
  grind

--@ 8909 8911 | 经准可代理两名骑手一名学徒，雇主自行安排的场次不产生代理报酬且雇主不得分成 | 条件足、已获准，雇主为合同雇主，仅本次场次
theorem agentMoney (jockeys apprentices : Nat) (employerBooked commission share : Bool) :
    let capacity := jockeys ≤ 2 ∧ apprentices ≤ 1
    let money := (employerBooked = true → commission = false) ∧ share = false
    capacity → employerBooked = true → (¬money ↔ commission = true ∨ share = true) := by
  dsimp only
  grind

--@ 8900 8912 | 称重员同时承担赛前赛后称重，要求协助才触发保管员相应义务 | 骑手出赛，两次称重和保管人协助分别判定
theorem scaleAssist (before after request assist : Bool) :
    let ok := before = true ∧ after = true ∧ (request = true → assist = true)
    before = true → assist = false → (¬ok ↔ after = false ∨ request = true) := by
  dsimp only
  grind

--@ 8895 8922 | 节目放弃后隔夜赛须取消，锦标赛可改期，若后者取消须退款 | 隔夜赛按奖金赛别名，排其他权力，仅比较选项，无公布程序判断
theorem abandonedRace (stake cancelled postponed refunded : Bool) :
    let allowed := if stake then (cancelled = true ∧ refunded = true) ∨ postponed = true else cancelled = true
    cancelled = false → (allowed ↔ stake = true ∧ postponed = true) := by
  dsimp only
  grind

--@ 8926 8928 | 非首发令员须同时获首发令员及监管员认可，协会管理层相反指令不覆盖后者 | 普通骑赛，监管员已明确作出赛事指令
theorem starterDeputy (starter chief stewards board : Bool) :
    let actual := starter = true ∨ (chief = true ∧ stewards = true)
    let mistaken := starter = true ∨ (chief = true ∧ board = true)
    (¬(actual ↔ mistaken)) ↔ starter = false ∧ chief = true ∧ stewards ≠ board := by
  dsimp only
  grind

--@ 8927 | 障碍赛修改一般规则的权限不取代两个登记机构择一要求 | 仅适用不一致时按协会规则修正的门槛
theorem jumpingRegistration (consistent amended national jockeyClub : Bool) :
    let adjust := consistent = false ∧ amended = true
    let entry := national = true ∨ jockeyClub = true
    adjust → (¬entry ↔ national = false ∧ jockeyClub = false) := by
  dsimp only
  grind

--@ 8930 8941 | 供应商新制剂报官方兽医批准的程序与该兽医不得接受参赛马主报酬并行 | 供应商也是本州参赛马主，排除其他关系，不涉具体药品
theorem vendorReview (listed newProduct submitted payment : Bool) :
    let gate := listed = true ∧ (newProduct = true → submitted = true) ∧ payment = false
    newProduct = true → listed = true → (¬gate ↔ submitted = false ∨ payment = true) := by
  dsimp only
  grind

--@ 8932 8935 | 独走隔夜赛正奖半额进入奖金累计，不能将普通二三名奖金也计入 | 已完成独走，无另由马主缴的低名次奖，金额取偶数正奖
theorem walkoverLedger (half second third : Nat) :
    let valid := 2*half/2
    let wrong := valid+second+third
    (wrong=half ↔ second=0 ∧ third=0) ∧ valid=half := by
  dsimp only
  omega

--@ 8939 8917 | 检录员许免列队不代替逐马核验且应引至起点 | 限定免列队后引领方案，核可行路径而不推出准假义务
theorem paradeExcuse (permission led identified : Bool) :
    let route := permission = true ∧ led = true ∧ identified = true
    permission = true → (route ↔ led = true ∧ identified = true) := by
  dsimp only
  grind

--@ 8941 8942 | 赛事兽医须按划弃前时点待命，官方兽医仅紧急、事故或受伤可突破直接治疗禁令 | 已履行其余职责，检查两名兽医不同义务
theorem veterinarySeparation (available cutoff : Nat) (treated emergency accident injury : Bool) :
    let ok := available < cutoff ∧ (treated = true → emergency = true ∨ accident = true ∨ injury = true)
    treated = true → available < cutoff → (¬ok ↔ emergency = false ∧ accident = false ∧ injury = false) := by
  dsimp only
  grind

--@ 8948 | 正式赢家和两机构之一指令均能独立要求送检，误作并且会漏单触发 | 依官方兽医决定，排额外随机抽查
theorem testBarn (winner commission stewards : Bool) :
    let ordered := commission = true ∨ stewards = true
    let due := winner = true ∨ ordered
    (due ∧ ¬(winner = true ∧ ordered)) ↔ (winner = true ∧ commission = false ∧ stewards = false) ∨ (winner = false ∧ ordered) := by
  dsimp only
  grind

--@ 8950 | 他州执照可获认可作为能力证据但不能免除十八岁要求 | 裁量已认可，能力外给，未排其他条件
theorem horseshoer (age : Nat) (other accepted competent : Bool) :
    let possible := 18 ≤ age ∧ competent = true
    other = true → accepted = true → competent = true → (¬possible ↔ age ≤ 17) := by
  dsimp only
  grind

--@ 8891 8949 | 两项遗体检查均要求留蹄铁，普通骑赛另明示保留腿部装备 | 均有权且已决定检查，除蹄铁外另有护腿，只比两款明示范围
theorem postmortem (grounds training ordered shoes equipment : Bool) :
    let basis := (grounds = true ∨ training = true) ∧ ordered = true
    let harness := basis → shoes = true
    let horse := basis → shoes = true ∧ equipment = true
    (harness ∧ ¬horse) ↔ (grounds = true ∨ training = true) ∧ ordered = true ∧ shoes = true ∧ equipment = false := by
  dsimp only
  grind

--@ 8900 8901 8915 | 改报骑手不能用仅经准许的临时换色替代，各项批准、公布和宣布分别检查 | 两类变更同场，已及时记录并告知官员，名单最初按期
theorem programChanges (colors rider notice announce : Bool) :
    let approved := colors = true ∧ rider = true
    let complete := approved ∧ notice = true ∧ announce = true
    notice = true → (¬complete ↔ colors = false ∨ rider = false ∨ announce = false) := by
  dsimp only
  grind

--@ 8921 | 仅记展示的四名，参赛完成数多于四时即使三位裁判在场也不合完整记录要求 | 至少四匹完成，恰按最低展示数，全序无并列，三人为裁判席要求
theorem placingBoard (horses judges : Nat) :
    let gate := judges=3 ∧ horses=4
    horses≥4 → (¬gate ↔ judges ≠ 3 ∨ horses>4) := by
  dsimp only
  grind

--@ 8874 8879 8914 | 车赛马厩雇员与普通马赛马厩雇员的到期读法在同年四月至十二月分离 | 马夫一月首次核发，三月三十一按同年，两项不同业务，未续，已分别随表缴费
theorem occupationLicense (month : Nat) (printed fee : Bool) :
    let harness := printed = true ∧ fee = true ∧ month ≤ 3
    let horse := printed = true ∧ fee = true ∧ month ≤ 12
    1 ≤ month → (horse ∧ ¬harness ↔ printed = true ∧ fee = true ∧ 4 ≤ month ∧ month ≤ 12) := by
  dsimp only
  grind

--@ 8936 8938 8896 | 州县展会赛季终后十日与五百美元为并列上限，超一项仍有委员会复核申请路径 | 获许可展会，监管员有权处分，101.02另审，限专门条文
theorem fairAppeal (afterSeason dollars : Nat) (fair disciplined : Bool) :
    let limits := afterSeason ≤ 10 ∧ dollars ≤ 500
    let review := fair = true ∧ disciplined = true
    fair = true → ((review ∧ ¬limits) ↔ disciplined = true ∧ (afterSeason ≥ 11 ∨ dollars ≥ 501)) := by
  dsimp only
  grind

--@ 8944 8946 8951 | 仅有赛外采样正检和危险性不够，已证实污染时仍须超阈才进入本项处分并考虑减轻的路径 | 限适用监管阈值，危险性为场内独立禁制依据，污染以前证优势判断，未决定处分
theorem contamination (reading threshold : Nat) (sample danger evidence : Bool) :
    let path := sample = true ∧ danger = true ∧ threshold < reading
    let mitigable := path ∧ evidence = true
    sample = true → evidence = true → (¬mitigable ↔ danger = false ∨ reading ≤ threshold) := by
  dsimp only
  grind

--@ 8877 8878 8920 8923 | 车赛巡场员为列明官员，须按要求书写观察记录，骑赛无回放须配置，有充分回放时可选 | 只比较无回放与充分回放，无视频不足灰区。已用仍须报告
theorem patrolRules (requested written used goodVideo reported : Bool) :
    let harness := requested = true → written = true
    let horse := (goodVideo = false → used = true) ∧ (used = true → reported = true)
    written = false → reported = false → (harness ∧ horse ↔ requested = false ∧ used = false ∧ goodVideo = true) := by
  dsimp only
  grind

--@ 8882 8885 | 受监管的车赛兽医遇应报告疾病或异常传染病情形均须及时报告 | 持委员会许可在辖区执业，只审监督和报告触发
theorem veterinaryScope (permit practice reportable unusual notified : Bool) :
    let covered := permit = true ∧ practice = true
    let breach := covered ∧ (reportable = true ∨ unusual = true) ∧ notified = false
    permit = true → notified = false → (breach ↔ practice = true ∧ (reportable = true ∨ unusual = true)) := by
  dsimp only
  grind

--@ 8940 8943 8947 | 普通执业受监督且申请附执业证副本仍不能替代指定身份和起跑前检查 | 普通骑赛，仅两类检查员，起跑时序按事件序号
theorem practiceIsNotInspection (exam start : Nat) (copy supervised official racing : Bool) :
    let ordinary := copy = true ∧ supervised = true
    let inspection := (official = true ∨ racing = true) ∧ exam < start
    ordinary → (¬inspection ↔ (official = false ∧ racing = false) ∨ start ≤ exam) := by
  dsimp only
  grind

--@ 8980 8983 8996 | 在截止前且售方合格仍不能让未成年人交易或穿指定制服者进入 | 现场、赛服骑师或着彩车手，严格早于代表封盘，不论服装外其他资格
theorem accessAndClose (issued close : Nat) (licensed minor uniform : Bool) :
    let gate := licensed = true ∧ issued < close ∧ minor = false ∧ uniform = false
    licensed = true → issued < close → (¬gate ↔ minor = true ∨ uniform = true) := by
  dsimp only
  grind

--@ 8981 8999 | 规定保存期内有完整交易记录仍不能限制监管取得且不等同必须公开 | 监管依法进入，仅问记录、接触、被要求时的公开
theorem recordsRetention (age duration : Nat) (complete access publish publicOrder : Bool) :
    let ok := (age ≤ duration → complete = true ∧ access = true) ∧ (publicOrder = true → publish = true)
    age ≤ duration → complete = true → (¬ok ↔ access = false ∨ publicOrder = true ∧ publish = false) := by
  dsimp only
  grind

--@ 8982 8989 8990 | 取消或无效赛事触发有效票退款，正常继续的场次仍可因只剩一个利益触发整池退款 | 普通头名池，持有效票且已交回，排其他退还
theorem refundBranches (interests : Nat) (cancelled voided : Bool) :
    let race := cancelled = true ∨ voided = true
    let refund := race ∨ interests<2
    (refund ∧ ¬race) ↔ cancelled = false ∧ voided = false ∧ interests ≤ 1 := by
  dsimp only
  grind

--@ 8984 9033 | 系统接受不能代替普通联播提前超过三十六小时的书面准许 | 适用两章，非特别赛事，只审提前门槛
theorem advanceLimit (hours : Nat) (system written : Bool) :
    let gate := system = true ∧ (hours≤36 ∨ written = true)
    (system = true ∧ ¬gate) ↔ system = true ∧ 37≤hours ∧ written = false := by
  dsimp only
  grind

--@ 8986 9010 | 负池法定每元105分使不足额可用金额与应给付总额之间差额可精确算出 | 每元计分，已扣所有其他调整，专审对账缺额，不推收费权限
theorem negativePool (gross fee breakage units : Nat) :
    fee+breakage ≤ gross → gross < fee+breakage+105*units → gross+(fee+breakage+105*units-gross)=fee+breakage+105*units ∧ 0 < fee+breakage+105*units-gross := by
  grind

--@ 8987 8988 8995 | 新形式书面报准和节目说明不取代可见公示，指定赔率更新另有六十秒上限 | 同场也提供既有Win池，公示含规则和相应显示，排其他要求
theorem publicRules (gap : Nat) (written summary visible : Bool) :
    let ok := written = true ∧ summary = true ∧ visible = true ∧ gap≤60
    summary = true → written = true → (¬ok ↔ visible = false ∨ gap≥61) := by
  dsimp only
  grind

--@ 8990 8991 | 两匹联名加两匹独立时四匹只算三个利益，触发Show池少于四的全退线 | 按开池后缩减至该阵容，未把自愿取消当全退
theorem countingInterests (coupled singles : Nat) :
    2 ≤ coupled → singles+1=3 → (singles+1<4 ∧ ¬coupled+singles<4) ∧ ¬singles+1<3 := by
  grind

--@ 8992 8993 | 纯种与车赛的双四连禁止门槛仅在七个预定利益时分离 | 无另定，按同一场次计划比较不同赛种，不把未触发当可售
theorem runnerThreshold (scheduled : Nat) :
    let thorough := scheduled ≤ 7
    let harness := scheduled ≤ 6
    (¬(thorough ↔ harness)) ↔ scheduled=7 := by
  dsimp only
  grind

--@ 8997 8998 9000 | 投诉、已知异常及未涵盖紧急情况同时发生，两份四十八小时报告不替代立即通报 | 同刻触发，主体分别为协会、持证人和经理，其他通报均齐
theorem complaintEmergency (complaint emergency : Nat) (immediate : Bool) :
    let sent := max complaint emergency ≤ 48
    let allOK := complaint ≤ 48 ∧ emergency ≤ 48 ∧ immediate = true
    (sent ∧ ¬allOK) ↔ sent ∧ immediate = false := by
  dsimp only
  grind

--@ 9001 9002 9008 | 长期账户远程服务的获准外包不能补足交易记录系统不可用，短期账户不能走此路径 | 只比较电话受理，直接经营或获准且持证服务商
theorem remoteRecord (direct approved license longTerm recording : Bool) :
    let provider := direct = true ∨ approved = true ∧ license = true
    let ok := provider ∧ longTerm = true ∧ recording = true
    direct = false → approved = true → (ok ↔ license = true ∧ longTerm = true ∧ recording = true) := by
  dsimp only
  grind

--@ 9003 9004 9006 | 资料齐且初始金额至少25元也不得为法定禁入者开立或保留 | 普通长短账户，除两种替代身份号外资料齐，不推强制开户
theorem accountOpening (balance : Nat) (ssn federal banned : Bool) :
    let initial := balance ≥ 25 ∧ (ssn = true ∨ federal = true)
    let gate := initial ∧ banned = false
    federal = true → (¬gate ↔ balance < 25 ∨ banned = true) := by
  dsimp only
  grind

--@ 9005 9006 9007 | 已记退款计入可用余额，尚待银行清算的支票若误计恰扩大一段受理区间 | 已开户，所有应记款均更新，处于协议等待期，检查不得透支一项
theorem fundsPosted (balance refund held proposed : Nat) :
    let available := balance+refund
    let inflated := available+held
    (proposed ≤ inflated ∧ ¬proposed ≤ available) ↔ balance+refund < proposed ∧ proposed ≤ balance+refund+held ∧ held>0 := by
  dsimp only
  grind

--@ 9007 9009 | 经申请关闭后五工作日内退款独立于余额争议送审须书面并有证据 | 已实际关闭且争议未解决，排三年不动产款，工作日
theorem closeAndDispute (days : Nat) (request written evidence : Bool) :
    let timely := request = true ∧ days ≤ 5
    let review := written = true ∧ evidence = true
    request = true → (timely ∧ ¬review ↔ days < 6 ∧ (written = false ∨ evidence = false)) := by
  dsimp only
  grind

--@ 9011 9012 9013 | 等额可分余额按一、二、三个胜出利益分别划分时每份为六、三、二单位且总额守恒 | 各独立结算，余额六的倍数，正池，无并列、保底、取整和无人中选
theorem allocationBase (units : Nat) :
    let net := 6*units
    let place := net/2
    let showPart := net/3
    place*2=net ∧ showPart*3=net ∧ (place=showPart ↔ units=0) := by
  dsimp only
  omega

--@ 9014 9015 9016 9017 | 前两场均中第一、第三场第二时，两场定义满足，三场首位定义不满足而三场前二定义满足 | 各按定义层，指定n为三，无并列，无取消，不推实际兑奖
theorem legDefinitions (rOne rTwo rThree : Nat) :
    let double := rOne=1 ∧ rTwo=1
    let triple := double ∧ rThree=1
    let pick := rOne=1 ∧ rTwo=1 ∧ rThree=1
    let placed := rOne≤2 ∧ rTwo≤2 ∧ rThree≤2
    0<rThree → (double ∧ placed ∧ ¬triple ∧ ¬pick ↔ double ∧ rThree=2) := by
  dsimp only
  grind

--@ 9018 9019 9020 | 双场无序均命中而首场有序未中，首场必为反序 | 两场无并列，输入为所选的实际名次，仅定义，不论结算
theorem orderSensitivity (aOne aTwo bOne bTwo : Nat) :
    let exact := aOne=1 ∧ aTwo=2
    let quin := exact ∨ (aOne=2 ∧ aTwo=1)
    let second := (bOne=1 ∧ bTwo=2) ∨ (bOne=2 ∧ bTwo=1)
    (quin ∧ second ∧ ¬exact) ↔ aOne=2 ∧ aTwo=1 ∧ second := by
  dsimp only
  grind

--@ 9021 9022 9027 | 按前三、前四、前五顺序完全匹配定义，恰两个定义满足等价于顺序匹配前缀长四 | 同一五项记录取不同前缀，非候补分配或实际中奖
theorem prefixResolution (matched : Nat) :
    let n := (if matched≥3 then 1 else 0)+(if matched≥4 then 1 else 0)+(if matched≥5 then 1 else 0)
    n=2 ↔ matched=4 := by
  dsimp only
  grind

--@ 9023 9024 9026 | 三种双程票第一程获胜后兑换与现金给付分开，后两种各有给付，三者均有第二程换票要求 | 每种一张首程胜票，均已在有人窗口处理，排候补
theorem exchangeAccounting (quin tri superTime nextTime : Nat) :
    let allEligible := quin < nextTime ∧ tri < nextTime ∧ superTime < nextTime
    let moneyOnlyOK := tri < nextTime ∧ superTime < nextTime
    (moneyOnlyOK ∧ ¬allEligible) ↔ max tri superTime < nextTime ∧ nextTime ≤ quin := by
  dsimp only
  grind

--@ 9025 9026 | 二程同为前四且按时换票时，三转四与双四定义差异仅在首程恰三项顺序吻合 | 共同前缀模型，检查已换票及匹配条件，不是兑付公式
theorem secondHalf (firstLeg secondLeg : Nat) (exchanged : Bool) :
    let tri := firstLeg≥3 ∧ secondLeg≥4 ∧ exchanged = true
    let twin := firstLeg≥4 ∧ secondLeg≥4 ∧ exchanged = true
    (tri ∧ ¬twin) ↔ firstLeg=3 ∧ secondLeg≥4 ∧ exchanged = true := by
  dsimp only
  grind

--@ 9028 9029 9030 9031 | 客场转播接收获批与书面预告不替代主场信号中时间赛号场名 | 州内普通转播，非特场无另准，至少七日读法，客场播外场实况
theorem simulcastNotice (lead : Nat) (approved time venue race : Bool) :
    let receive := approved = true ∧ lead≥7
    let display := time = true ∧ venue = true ∧ race = true
    receive → (¬display ↔ time = false ∨ venue = false ∨ race = false) := by
  dsimp only
  grind

--@ 9032 9036 9037 | 已获准跨州合池不等于可以合并审计，改变抽取率另须预准且在州限内 | 相同费率路径，非不同费率公式，已事前提交合同
theorem interstateRecords (rate cap : Nat) (combined separate prior : Bool) :
    let ok := combined = true ∧ separate = true ∧ prior = true ∧ rate ≤ cap
    combined = true → (¬ok ↔ separate = false ∨ prior = false ∨ cap < rate) := by
  dsimp only
  grind

--@ 8996 9034 | 当地比赛同时联播时代表封盘与会计监督两项并列，事后售票仍不通过 | 同场两章均适用，按严格时序，只验三项
theorem closingActors (sale closing : Nat) (representative accountant : Bool) :
    let ok := representative = true ∧ accountant = true ∧ sale < closing
    sale < closing → (¬ok ↔ representative = false ∨ accountant = false) := by
  dsimp only
  grind

--@ 17920 | 奖金营运恰在最低最高边界时余四成，但两限制本身不推出余额下限 | 仅本节百元归一，收入分尽，非现时预算
theorem localAidFloor (prize cost aid : Nat) :
    prize+cost+aid=100 → prize≥45 → cost≤15 → ((aid<40 ↔ 60<prize+cost) ∧ (prize=45 ∧ cost=15 → aid=40)) := by
  grind

--@ 17921 17945 17951 | 特设产品须在行政公报截止前销售，抽取方法合法不补迟售 | 属于2.30非排除项目，程序按主任公报
theorem bulletinScope (sale cutoff : Nat) (methods : Bool) :
    let ok := sale < cutoff ∧ methods = true
    methods = true → (¬ok ↔ cutoff ≤ sale) := by
  dsimp only
  grind

--@ 17923 17925 17950 | 经授权发售不消除主任公报对客户组的数量限制 | 已合法设组总限，两个代理为同一组同时办理，合并口径假设
theorem salesLimit (first second cap : Nat) (commission director : Bool) :
    let valid := (commission = true ∨ director = true) ∧ first+second ≤ cap
    director = true → first ≤ cap → (¬valid ↔ cap-first < second) := by
  dsimp only
  grind

--@ 17947 17956 17961 | 另设产品默认适用一般规则，修订生效仍需合法，其他条款无效不波及 | 未另排除的一般修订程序，非追溯
theorem lotteryVariation (sponsored excepted compliance elsewhere : Bool) :
    let applies := sponsored = true ∧ excepted = false ∧ compliance = true
    elsewhere = true → sponsored = true → (¬applies ↔ excepted = true ∨ compliance = false) := by
  dsimp only
  grind

--@ 17946 17966 17984 | 二百美元正好落在九十日等待一边，即开票一般失票禁付不随之解除 | Numbers与TAP或快开券分别按所列路径，不适用主任另决，满期不推必付
theorem lostTickets (amount days yearDays : Nat) (instant : Bool) :
    let delay := if amount ≤ 200 then 90 else yearDays
    let pass := instant = false ∧ delay ≤ days
    90 ≤ days → days < yearDays → (pass ↔ instant = false ∧ amount ≤ 200) := by
  dsimp only
  grind

--@ 17960 17967 | 线上数据解决交易内容不符，核奖后可依申领信息处理持票内容差异，两项可共存 | MEGABUCKS，资格另核，三项分别编码，后项可选择依赖
theorem gameDataVsClaim (printed accepted claim : Nat) (validated : Bool) :
    let betMismatch := printed ≠ accepted
    let mayRely := validated = true ∧ printed ≠ claim
    accepted=claim → betMismatch → (mayRely ↔ validated = true) := by
  dsimp only
  grind

--@ 17963 17964 17969 | 日常两抽，延期核公共利益判断，改变形式另须委员会批准 | MASS CASH，2025变更后，延期至确日并公示，不推有权不经许可另改抽取形式
theorem scheduleChanges (sessions : Nat) (publicInterest approved : Bool) :
    let defer := sessions=2 ∧ publicInterest = true
    let format := sessions=2 ∧ approved = true
    (defer ∧ ¬format) ↔ sessions=2 ∧ publicInterest = true ∧ approved = false := by
  dsimp only
  grind

--@ 17968 17975 | 已付款未注册不使MASS MILLIONS季票生效，CASH WinFall已登记季票取消仅退对应期款 | 两项分别按历史规则，每期假定等额二单位，仅第一案未登记
theorem seasonTicket (paid cancelled units : Nat) (registered issued : Bool) :
    let first := registered = true ∧ issued = true
    let refund := cancelled*2
    paid=units*2 → cancelled≤units → registered = false → (¬first ∧ refund ≤ paid ∧ (refund=paid ↔ cancelled=units)) := by
  dsimp only
  grind

--@ 17970 | 准售资格不取代每组25元及以上奖档公示 | 两组各一面额，其他要求满足
theorem pullTabNotice (first second : Nat) (firstListed secondListed : Bool) :
    let ok := (25 ≤ first → firstListed = true) ∧ (25 ≤ second → secondListed = true)
    firstListed = true → secondListed = false → (ok ↔ second < 25) := by
  dsimp only
  grind

--@ 17972 17981 | Keno和Wheel明列连续期数交集恰为二、五、十、二十 | 只对明列数值作封闭选择，不推销售
theorem consecutiveWindows (quantity : Nat) :
    let keno := quantity=2 ∨ quantity=3 ∨ quantity=4 ∨ quantity=5 ∨ quantity=10 ∨ quantity=20
    let wheel := quantity=1 ∨ quantity=2 ∨ quantity=5 ∨ quantity=10 ∨ quantity=15 ∨ quantity=20 ∨ quantity=25 ∨ quantity=30
    (keno ∧ wheel) ↔ quantity=2 ∨ quantity=5 ∨ quantity=10 ∨ quantity=20 := by
  dsimp only
  grind

--@ 17973 17977 17978 | 一年内申领不等于六十日内选现金，两个六十日条款若权利取得迟于开奖还会分离 | 同一假设时间轴比较三游戏，不推取得实际可迟延，购买时未选
theorem twoClocks (entitlement elapsed yearDays : Nat) :
    let claim := elapsed≤yearDays
    let power := elapsed ≤ entitlement+60
    let lucky := elapsed ≤ 60
    entitlement ≤ elapsed → (claim ∧ power ∧ ¬lucky ↔ 61 ≤ elapsed ∧ elapsed ≤ min yearDays (entitlement+60)) := by
  dsimp only
  grind

--@ 17974 | 细节可调整仍须每年至少一次，跨年度合计两次不能替代 | 两个完整日历年，问最低次数
theorem cleanupFrequency (first second : Nat) :
    first+second=2 → (1≤first ∧ 1≤second ↔ first=1 ∧ second=1) := by
  grind

--@ 17976 17979 17980 17981 | 停办后条款延续一年，另一游戏开售时旧条款仍在不等于旧产品继续发售 | 按年月日八位数，假设最后一期为终止日，比较两组日期，不推替代关系
theorem sunsetTiming (stamp : Nat) :
    let daily := 20130611 < stamp ∧ stamp < 20140611
    let poker := 20130617 ≤ stamp ∧ stamp < 20160630
    let nothing := 20230105 < stamp ∧ stamp < 20240105
    let wheel := 20230119 ≤ stamp
    ((daily ∧ poker) ∨ (nothing ∧ wheel)) ↔ (20130617 ≤ stamp ∧ stamp < 20140611) ∨ (20230119 ≤ stamp ∧ stamp < 20240105) := by
  dsimp only
  grind

--@ 17978 17982 | Lucky末次开奖与Millionaire开售日相邻，有新票可售而旧文仍在的日期区间 | 二月二十一日开奖日为零，排除下一周年日，非同游戏
theorem lifeTransition (day : Nat) :
    let old := 0<day ∧ day<365
    let newSale := 1≤day
    (old ∧ newSale) ↔ 1 ≤ day ∧ day ≤ 364 := by
  dsimp only
  grind

--@ 17985 17986 17993 | 两制均扣税奖和合理必要开支，Beano净额须全作合法用途 | 同账本独立核算，不把Beano归抽奖
theorem charityNet (gross taxes prizes costs charity : Nat) :
    let raffle := gross-(taxes+prizes+costs)
    let beano := gross-taxes-prizes-costs
    taxes+prizes+costs ≤ gross → (raffle=beano ∧ (charity=beano ↔ charity+taxes+prizes+costs=gross)) := by
  dsimp only
  omega

--@ 17988 17989 | 负责人负责每个获准日报告，实际停办一天不会去掉该日十日期限 | 两日相隔gap，分别填写，同一送达日不早于第二日
theorem cancelledEvent (gap day : Nat) :
    gap≤day → ((day≤gap+10 ∧ day>10) ↔ 11≤day ∧ day≤10+gap ∧ 0<gap) := by
  grind

--@ 17990 | 收请求起十日内听证且普通双寄提前五日，最迟寄出日为第五日 | 未裁量缩短，同日双寄，合格书面请求，排节假日
theorem hearingFeasible (sent : Nat) :
    ((∃ heard : Nat, sent+5 ≤ heard ∧ heard ≤ 10) ↔ sent ≤ 5) := by
  constructor
  · rintro ⟨h, low, high⟩
    omega
  · intro hs
    exact ⟨10, by omega, by omega⟩

--@ 17990 17991 | 老年组织编号拒绝或撤销的主任书面申诉，和持牌组织向委员会申诉的触发不同 | 年龄宗旨合格，两个独立程序，不推无司法救济
theorem appealChannels (denied revoked written licensed aggrieved : Bool) :
    let senior := (denied = true ∨ revoked = true) ∧ written = true
    let ordinary := licensed = true ∧ aggrieved = true
    written = true → licensed = true → (senior ∧ ¬ordinary ↔ (denied = true ∨ revoked = true) ∧ aggrieved = false) := by
  dsimp only
  grind

--@ 17994 | 申请沉默三十日后十日审查窗与撤销停证收通知后二十日窗起算不同 | 前者申请列名人、后者受损人，通知恰在另一案申请后第三十日，排节假日
theorem remedyClocks (elapsed : Nat) :
    let silence := 30 < elapsed ∧ elapsed ≤ 30+10
    let revoked := 30 < elapsed ∧ elapsed ≤ 30+20
    (revoked ∧ ¬silence) ↔ elapsed≥41 ∧ elapsed≤50 := by
  dsimp only
  grind

--@ 793 794 795 | 州矫正机关隔离新文本替换旧指示但保留420章，机构还须维持图书室副本 | 只核适用的州设施，旧文本为列举指示，非此条外废止权
theorem preservedPolicy (state old exception library : Bool) :
    let cancelled := state = true ∧ old = true ∧ exception = false
    let missing := state = true ∧ library = false
    state = true → old = true → (¬cancelled ∧ missing ↔ exception = true ∧ library = false) := by
  dsimp only
  grind

--@ 796 802 | 三人委员中主席被异议须由未被质疑其余成员决定，余一人仍符合成员数量用语 | 仅分别异议一或二人，认定理由是否充分，非处理结果
theorem boardChallenge (others : Nat) :
    others ≤ 1 → ((3-(1+others)=1 ↔ others=1) ∧ 3-(1+others) ≥ 1) := by
  grind

--@ 797 799 | 已认定并制裁特定违规不替代独立行政性严重威胁条件 | 转介有合理依据、安置有实质证据分开，只核威胁与动机，不证明具体认定
theorem referralIsNotPunishment (adjudicated disciplinary safety property operation : Bool) :
    let threat := safety = true ∨ property = true ∨ operation = true
    let gate := adjudicated = true ∧ disciplinary = false ∧ threat
    adjudicated = true → (¬gate ↔ disciplinary = true ∨ (safety = false ∧ property = false ∧ operation = false)) := by
  dsimp only
  grind

--@ 796 798 | 候决拘束即使延至三十日仍未取消十五日复查 | 有处分调查或指控且已准延期，排特殊再延和临时代替正式安置
theorem reviewAtFifteen (duration : Nat) (investigated charged extended review : Bool) :
    let ceiling := if (investigated = true ∨ charged = true) ∧ extended = true then 30 else 15
    let ok := duration≤ceiling ∧ (15≤duration → review = true)
    15<duration → duration≤30 → (ok ↔ (investigated = true ∨ charged = true) ∧ extended = true ∧ review = true) := by
  dsimp only
  grind

--@ 800 801 | 提前七十二小时给听证通知不同时证明证人变更及首次延期请求符合各自提前线 | 普通情形、变更由代表提出、延期书面有正当理由，工作日历外给
theorem preHearing (noticeHours amendWeekdays delayHours : Nat) :
    let ok := noticeHours ≥ 72 ∧ amendWeekdays ≥ 1 ∧ delayHours ≥ 24
    72≤noticeHours → (¬ok ↔ amendWeekdays=0 ∨ delayHours≤23) := by
  dsimp only
  grind

--@ 803 804 805 | 不在当事人在场时给线人证据须记录可靠、可信及风险认定并载于书面决定 | 仅线人路径，假设个人知识和理由等另项满足，非所有缺席程序
theorem missingInformantFindings (used reliable credible danger written : Bool) :
    let ok := used = true → reliable = true ∧ credible = true ∧ danger = true ∧ written = true
    used = true → reliable = true → credible = true → (¬ok ↔ danger = false ∨ written = false) := by
  dsimp only
  grind

--@ 805 806 807 | 两工作日内送达、收后五至十工作日副职处理、再五工作日内终审，累计最长十七工作日 | 以听证日为零，送达即收，同工作日日历，无另行延期，不将五个自然日异议混算
theorem reviewOutsideBound (service deputy chief : Nat) :
    service≤2 → service+5 ≤ deputy → deputy ≤ service+10 → deputy≤chief → chief≤deputy+5 → chief ≤ 17 ∧ (chief=17 ↔ service=2 ∧ deputy=12 ∧ chief=deputy+5) := by
  grind

--@ 805 806 | 最早副职复核日与异议末日之间的自然日差恰为中间非工作日数量 | 周内工作日不计周末，按收件日起不含当日，附件义务针对及时异议，排节假顺延
theorem firstObjection (skipped filed : Nat) :
    let deputy := 5+skipped
    let due := 5
    (due ≤ deputy ∧ (due=deputy ↔ skipped=0)) ∧ ((filed≤deputy ∧ ¬filed≤due) ↔ 6≤filed ∧ filed≤5+skipped) := by
  dsimp only
  grind

--@ 808 809 | 入区簿登记的第一次九十日复核与下一次相隔九十日，不能拿连续三个月固定代替 | 按入区当天为零，未中止，给定三个月总天数作比较
theorem intervalLog (entry months : Nat) :
    let first := entry+90
    let next := first+90
    (first = entry+months ↔ months=90) ∧ next=entry+180 := by
  dsimp only
  grind

--@ 810 811 | 运行程序三十日内制定不免转入者取两节副本，项目相同另有安全例外 | 限一般项目与副本，非无条件提供个别项目
theorem operatingCopies (days : Nat) (copy same security : Bool) :
    let ok := days≤30 ∧ copy = true ∧ (security = false → same = true)
    days≤30 → same = false → (ok ↔ copy = true ∧ security = true) := by
  dsimp only
  grind

--@ 812 814 815 | 临时只暂停月报条款不影响年度审查备忘，月报通常次月十五日前送达含十五日 | 确有紧急、已明令暂停所选部分，非从紧急本身推定停用
theorem suspensionExtent (day : Nat) (paused annual memo : Bool) :
    let compliance := (paused = true ∨ day≤15) ∧ (annual = true → memo = true)
    15 < day → annual = true → (compliance ↔ paused = true ∧ memo = true) := by
  dsimp only
  grind

--@ 1014 1027 | 就业许可逾期未到时两小时内到岗或回机构任一路可排除该项强制认定，但证据裁量独立 | 限刑罚在押合格者，非工业计划，分钟，不判断逃脱罪
theorem lateArrival (job returnTime : Nat) (industry evidence : Bool) :
    let must := industry = false ∧ job>120 ∧ returnTime>120
    let may := industry = false ∧ evidence = true
    industry = false → ((may ∧ ¬must) ↔ evidence = true ∧ min job returnTime ≤ 120) := by
  dsimp only
  grind

--@ 1038 1047 | 教育许可条文末尾的并列连词读为合取时，单纯超时不够，改析取会扩大触发 | 一级机构、合同无另约，按文字比较两种程序解释，不推实际刑责
theorem trainingList (minutes : Nat) (exception left refused evidence : Bool) :
    let allReq := exception = false ∧ left = true ∧ refused = true ∧ minutes>120 ∧ evidence = true
    let anyReq := exception = false ∧ (left = true ∨ refused = true ∨ minutes>120 ∨ evidence = true)
    minutes>120 → (anyReq ∧ ¬allReq ↔ exception = false ∧ (left = false ∨ refused = false ∨ evidence = false)) := by
  dsimp only
  grind

--@ 1224 1225 1229 | 降低冲突手段不可能或失败也不突破必要、比例及不得惩罚限制 | 固定列举合法目的，仅问部分必要条件，失败含已尝试
theorem forceThreshold (impossible failed necessary proportional punish : Bool) :
    let gate := (impossible = true ∨ failed = true) ∧ necessary = true ∧ proportional = true ∧ punish = false
    failed = true → (¬gate ↔ necessary = false ∨ proportional = false ∨ punish = true) := by
  dsimp only
  grind

--@ 1226 1229 1234 | 目睹过度使用但无法有效介入，仍有报告义务，即时通报和班末书面报告分别要求 | 观察者确实合理相信，报告对象与内容齐，未另延，无有效介入可能
theorem witnessIntervention (report endShift : Nat) (possible stopped fastest : Bool) :
    let ok := (possible = true → stopped = true) ∧ fastest = true ∧ report ≤ endShift
    possible = false → (¬ok ↔ fastest = false ∨ report > endShift) := by
  dsimp only
  grind

--@ 1227 1228 | 计划性行动中一般中立人员谈话与精神健康特别谈话可重叠，专业人员在场时不能只靠后备 | 安全、适用特别监护、事前中立谈话已成，专业人员可用性另定
theorem specialInterview (neutral available professional : Bool) :
    let general := neutral = true
    let special := professional = true ∨ (available = false ∧ neutral = true)
    (general ∧ ¬special) ↔ neutral = true ∧ available = true ∧ professional = false := by
  dsimp only
  grind

--@ 1230 1231 1233 1242 | 三种触发中任一可成立即须入库，单用无须力的约束不靠此项入库 | 限列明成功适用、须用力约束、警犬实际控制，假设无其他触发
theorem forceRecording (listed restraint needed canine database : Bool) :
    let forceUsed := listed = true ∨ (restraint = true ∧ needed = true) ∨ canine = true
    let ok := forceUsed → database = true
    restraint = true → needed = false → (¬ok ↔ (listed = true ∨ canine = true) ∧ database = false) := by
  dsimp only
  grind

--@ 1233 1237 | 警犬巡逻组事前获准不得剥夺投诉，投诉调查含参与者及在押见证人访谈 | 已提出相关投诉，两类人员存在，列举必要程序
theorem complaintSurvives (permission complaint participants witnesses : Bool) :
    let duty := complaint = true → participants = true ∧ witnesses = true
    permission = true → (¬duty ↔ complaint = true ∧ (participants = false ∨ witnesses = false)) := by
  dsimp only
  grind

--@ 1235 1238 | 获准延迟的总结会仍要在呈送包前完成，包须二十工作日内送达 | 按营业日序，假定会议与呈送不同日，紧急理由及授权已记录
theorem debriefWindow (meeting packageDay : Nat) :
    meeting < packageDay → packageDay ≤ 20 → meeting ≤ 19 ∧ (meeting=19 → packageDay=20) := by
  grind

--@ 1223 1236 | 重大死亡风险、可能严重永久毁容或丧失长期功能受损任一路径触发伤亡专项通知 | 用力致伤，合并器官肢体等类别，死亡另列，未把法医事实交求解器
theorem seriousInjury (risk disfigure impairment death : Bool) :
    let severe := risk = true ∨ disfigure = true ∨ impairment = true
    let notify := severe ∨ death = true
    risk = false → death = false → (notify ↔ disfigure = true ∨ impairment = true) := by
  dsimp only
  grind

--@ 1242 1243 | 专项使用记录分析以署长请求触发，规章年度审查另行发生 | 全年度审查已届，备忘与分析分开，其他审批未建模
theorem analysisRequest (request analysis annual memo : Bool) :
    let ok := (request = true → analysis = true) ∧ annual = true ∧ memo = true
    analysis = false → (ok ↔ request = false ∧ annual = true ∧ memo = true) := by
  dsimp only
  grind

--@ 1220 1221 1241 | 在适用机关中政策可查和全员培训不替代看管雇员额外培训 | 州惩教，医院及中心任一均排除，不推除外机构无其他义务，副本兼可查
theorem custodyTraining (excluded library custody basic added : Bool) :
    let applies := excluded = false
    let ok := applies → library = true ∧ basic = true ∧ (custody = true → added = true)
    basic = true → (¬ok ↔ excluded = false ∧ (library = false ∨ custody = true ∧ added = false)) := by
  dsimp only
  grind

--@ 1239 1240 | 员工漏附伤照、可行时未避开涉事人员或违反另引政策，均可能进入纪律问责 | 已检查未拒，限定列明路径，不推必然处分
theorem medicalFile (injury photo feasible alone other : Bool) :
    let breach := ¬((injury = true → photo = true) ∧ (feasible = true → alone = true))
    let liable := breach ∨ other = true
    injury = true → photo = true → (liable ↔ feasible = true ∧ alone = false ∨ other = true) := by
  dsimp only
  grind

--@ 1232 1233 1234 | 非警犬致命力事件点名505.17但一般报告直接适用，错误只按警犬情形分派会漏班末逾期 | 不改引文，枪械实际使用或警犬实际控制，目击书报无授权延迟
theorem numberingMismatch (report endShift : Nat) (firearm canine witness : Bool) :
    let general := (firearm = true ∨ canine = true) ∧ witness = true ∧ endShift<report
    let routed := canine = true ∧ witness = true ∧ endShift<report
    (general ∧ ¬routed) ↔ firearm = true ∧ canine = false ∧ witness = true ∧ report>endShift := by
  dsimp only
  grind

--@ 1311 1368 1372 | 年度普通财产清点不替代秩序通信设备及约束设备的季度检查 | 同一年度，逐季检查以满足季度数表示，无上位另定期间
theorem inspectionFrequency (inventory equipment restraints : Nat) :
    equipment≤4 → restraints≤4 → inventory ≥ 1 → ((inventory ≥ 1 ∧ equipment=4 ∧ restraints=4) ↔ equipment+restraints=8) := by
  grind

--@ 1314 939 947 | 州工业计划不得以利润优先于安全，供应可按时按规不推出本部门负责强制采购；县内另有产销监管 | 只看州安全优先和无强制执行职责，与县设计划时的监管独立，不裁定采购法
theorem industrialMandates (profitFirst available enforce countyPlan report : Bool) :
    let state := profitFirst = false ∧ (available = true → enforce = false)
    let county := countyPlan = true → report = true
    available = true → countyPlan = true → (state ∧ county ↔ profitFirst = false ∧ enforce = false ∧ report = true) := by
  dsimp only
  grind

--@ 1343 1378 | 社区释放设施不适用县界防护条和特别管理首条，两项排除不延伸到其他县规 | 只核920.04与926.01，不推机构其他责任
theorem communityLimits (community perimeter special privileges : Bool) :
    let normal := perimeter = true ∧ (special = true → privileges = true)
    let actual := community = false → normal
    (actual ∧ ¬normal) ↔ community = true ∧ (perimeter = false ∨ special = true ∧ privileges = false) := by
  dsimp only
  grind

--@ 1345 1361 | 电子监控仅补充人员，二十四小时控制中心值守不能把同段重复人时算作完整覆盖 | 两班覆盖同一整日，时数及重叠按整数，电子仅辅助
theorem controlHours (early late overlap : Nat) :
    early+late=24 → overlap≤early → (24 ≤ early+late-overlap ↔ overlap=0) := by
  grind

--@ 1360 1376 | 已实施应急检修计划不代替一线每日检查和管理层至少每周巡视 | 一整周七日，日数去重，管理层各岗均已完成的周次为一
theorem preventiveChecks (days rounds : Nat) (plant : Bool) :
    let ok := plant = true ∧ days≥7 ∧ rounds≥1
    plant = true → (¬ok ↔ days≤6 ∨ rounds=0) := by
  dsimp only
  grind

--@ 1363 1366 | 搜查政策供在押者和公众查阅，岗位指令人员年度签读后若修订仍需再签 | 限一份兼岗责的搜查政策，方法细节不纳入，已履行年度审查
theorem policyAccess (inmates publicAccess revised signedAgain : Bool) :
    let ok := inmates = true ∧ publicAccess = true ∧ (revised = true → signedAgain = true)
    revised = true → publicAccess = true → (¬ok ↔ inmates = false ∨ signedAgain = false) := by
  dsimp only
  grind

--@ 1365 1376 | 每日记录在押数需把暂离者核清，工作教育和休假均属点名问责范围 | 假设三个互斥非在场类别，合计核对非物理在场报告
theorem approvedAbsence (present work education furlough total : Nat) :
    total=present+work+education+furlough → (present=total ↔ work=0 ∧ education=0 ∧ furlough=0) := by
  grind

--@ 1367 1369 | 核准种类与事先批准是两件事，均不取消使用时的力量归类 | 限924.09(3)列明器材，已使用不推使用合法
theorem authorizedType (listed prior used : Bool) :
    let issue := listed = true ∧ prior = true
    let forceStatus := used = true
    listed = true → (forceStatus ∧ ¬issue ↔ used = true ∧ prior = false) := by
  dsimp only
  grind

--@ 1370 1371 | 县制度禁止提人出室用犬，人受伤仍需及时医护和记录，未因违规而消灭 | 在场实际受伤且未拒绝医疗，其他义务另审
theorem canineCare (extraction harmed timely documented : Bool) :
    let forbidden := extraction = true
    let medical := harmed = true → timely = true ∧ documented = true
    forbidden → harmed = true → (¬medical ↔ timely = false ∨ documented = false) := by
  dsimp only
  grind

--@ 1372 | 十五分钟间隔只检验评估后观察，不能替代评估前持续直接观察 | 适用条文列明特殊情形且已在约束中，按分钟
theorem observationMode (gap : Nat) (before continuous : Bool) :
    let ok := if before then continuous = true else gap≤15
    gap≤15 → (¬ok ↔ before = true ∧ continuous = false) := by
  dsimp only
  grind

--@ 1373 1374 | 钥匙全天发放可排除每日实点，不免遗失即报，工具领还另须有记录 | 同时审一把受发放管理钥匙和一件工具，失钥未归还工具已归
theorem dailyEquipment (allDay counted reported toolLog : Bool) :
    let ok := (allDay = false → counted = true) ∧ reported = true ∧ toolLog = true
    counted = false → (ok ↔ allDay = true ∧ reported = true ∧ toolLog = true) := by
  dsimp only
  grind

--@ 1375 1377 33642 | 孕中晚期就医用私人车辆，即使特许且保险齐，安全带及分娩开始时禁戒具仍独立 | 县设施无本地成文也受924.17，已由专业人员确认产程，非医疗性约束
theorem maternityTransport (authorized insurance belts labor restraint : Bool) :
    let vehicle := authorized = true ∧ insurance = true
    let ok := vehicle ∧ belts = true ∧ (labor = true → restraint = false)
    vehicle → labor = true → (¬ok ↔ belts = false ∨ restraint = true) := by
  dsimp only
  grind

--@ 1377 33642 | 把产后总体例外条件和运输种类上限并用时，规章孤立读法接受的普通前铐或特别较强约束各可能被排除 | 产后恢复就医交通，代码1前铐、2更强非腿腰、0无，排医嘱，其他前提满足
theorem recoveryIntersection (kind : Nat) (extra : Bool) :
    let rule := kind=0 ∨ kind=1 ∨ (kind=2 ∧ extra = true)
    let law := kind≤1 ∧ (kind>0 → extra = true)
    (rule ∧ ¬law) ↔ (kind=1 ∧ extra = false) ∨ (kind=2 ∧ extra = true) := by
  dsimp only
  grind

--@ 1377 33642 | 院内产后非常情况须个别认定，仍须无医疗禁忌且不得有医护要求立即解除 | 主管批准、最低必要、记录完备，非医院为医疗安全采取的约束，逃离风险不可替代控制
theorem medicalOverride (harm escape approved clear removal : Bool) :
    let special := harm = true ∨ escape = true
    let keep := special ∧ approved = true ∧ clear = true ∧ removal = false
    approved = true → special → (¬keep ↔ clear = false ∨ removal = true) := by
  dsimp only
  grind

--@ 1378 1379 1381 | 分散安置不当然取消特别管理的每日探视与每周三次洗浴机会 | 一般监区单间，按926.01转引，完整七日，无撤项例外或更频医疗需要，非社区释放
theorem servicesOutsideUnit (health custody showers : Nat) (special : Bool) :
    let ok := special = true → health=7 ∧ custody=7 ∧ showers≥3
    health≤7 → custody≤7 → (¬ok ↔ special = true ∧ (min health custody < 7 ∨ showers < 3)) := by
  dsimp only
  grind

--@ 1382 1484 | 有饮水合规证明也不替代餐饮外包的年度书面核验 | 县设施，对书面凭证分别审查，未知实际水质
theorem outsourcedVerification (water outside annual written : Bool) :
    let ok := water = true ∧ (outside = true → annual = true ∧ written = true)
    outside = true → annual = true → (¬ok ↔ water = false ∨ written = false) := by
  dsimp only
  grind

--@ 676 1412 | 医疗研究州路径列两项审批仍不推出县实验合法，个别罕见疗法例外按非实验治疗另分 | 比较两地规则，州项目其余法律和联邦审查均满足，无权利或诉因推论
theorem experimentJurisdiction (trial deputy board individual : Bool) :
    let statePath := trial = true ∧ deputy = true ∧ board = true
    let countyTreatment := individual = true ∧ trial = false
    statePath → ¬countyTreatment ∧ trial = true := by
  dsimp only
  grind

--@ 1162 1166 1486 1488 | 州招募跨人群，县志愿计划另有岗前培训与监狱除外 | 州矫正机构志愿者与县机构分案，跨群体含文化和经济社会，jail按县条文原词
theorem volunteerScope (training assignment : Nat) (stateReach countyReach jail : Bool) :
    let county := jail = false → countyReach = true ∧ training < assignment
    let both := stateReach = true ∧ county
    stateReach = true → (¬both ↔ jail = false ∧ (countyReach = false ∨ assignment≤training)) := by
  dsimp only
  grind

--@ 616 617 | 传播与公共事务两部门负责人实施监督和各机构主管落实不能替代生效周年复审及备忘 | 适用年度，无特别调整，责任人已获授权
theorem mediaReview (outreach publicAffairs superintendent reviewed memo : Bool) :
    let implementation := outreach = true ∧ publicAffairs = true ∧ superintendent = true
    let ok := implementation ∧ reviewed = true ∧ memo = true
    reviewed = true → memo = true → (¬ok ↔ outreach = false ∨ publicAffairs = false ∨ superintendent = false) := by
  dsimp only
  grind

--@ 653 654 667 668 | 委员会成员为适用对象不等于仅成员存档，县层监督与地方存本仍受紧急部分暂停范围控制 | 仅问县警长职务与署长监测，暂停专指已正当下令暂停存本一项
theorem oversightCopies (member oversight suspended copies : Bool) :
    let county := oversight = true ∧ (suspended = false → copies = true)
    member = false → (¬county ↔ oversight = false ∨ (suspended = false ∧ copies = false)) := by
  dsimp only
  grind

--@ 839 841 843 844 | Bridgewater特别治疗的每日接触和洗浴机会不能只按工作日排，周评估另审 | 普通完整七天，五工作日无假，非紧急，仅比较目录安排不推实体请求权
theorem dailyVsBusiness (contacts offers reports : Nat) :
    let schedule := contacts≥7 ∧ offers≥7 ∧ reports≥1
    let shortWeek := contacts≥5 ∧ offers≥5 ∧ reports≥1
    (shortWeek ∧ ¬schedule) ↔ reports≥1 ∧ 5 ≤ min contacts offers ∧ min contacts offers < 7 := by
  dsimp only
  grind

--@ 845 846 847 | 排定年度复审的目录性时间不同于经认定紧急后已暂缓该项 | 按周年间隔，比较进度标志，不推失权；未将建议备忘录强作义务
theorem directoryReview (months : Nat) (emergency ordered : Bool) :
    let stayed := emergency = true ∧ ordered = true
    let behind := months>12 ∧ ¬stayed
    ordered = true → (behind ↔ 12<months ∧ emergency = false) := by
  dsimp only
  grind

--@ 988 1008 1009 1010 | 收押州服刑人的县机构落实休假项目，四季及年度评价与年度规章复审不互代 | 职责监测和项目评价程序分别核，按完整年度，机构执行外给
theorem furloughReview (quarters : Nat) (statePrisoners implementation yearly review : Bool) :
    let gate := statePrisoners = true → implementation = true ∧ quarters=4 ∧ yearly = true ∧ review = true
    quarters=4 → implementation = true → (¬gate ↔ statePrisoners = true ∧ (yearly = false ∨ review = false)) := by
  dsimp only
  grind

--@ 1355 1485 | 记录库和人员行政办公空间即使属于私人办公室仍不免公共建筑禁烟 | 县公共建筑，记录存放及行政空间均核，按私人办公室错误豁免作对照
theorem privateOffice (space records publicBuilding privateOffice smoking : Bool) :
    let plant := space = true ∧ records = true
    let rule := publicBuilding = true → smoking = false
    let mistaken := publicBuilding = true ∧ privateOffice = false → smoking = false
    (plant ∧ mistaken ∧ ¬rule) ↔ plant ∧ publicBuilding = true ∧ privateOffice = true ∧ smoking = true := by
  dsimp only
  grind

--@ 1470 1473 | 可燃工作材料须有监督和合规储存，锁闭区又须立即释放主备手段 | 限锁闭作业区三个必要条件，非设施安全结论
theorem contingencySafety (means : Nat) (supervised storage : Bool) :
    let ok := means ≥ 2 ∧ supervised = true ∧ storage = true
    storage = true → (¬ok ↔ means≤1 ∨ supervised = false) := by
  dsimp only
  grind

--@ 742 743 755 1086 1091 | 州设施图书馆设备建议不宜升为机构实施刑期规章的硬性条件 | 州矫正机构职员和服刑人，410章机构实施、中央及图书馆副本，478章设备只是建议
theorem libraryStatus (covered implementation central library equipment : Bool) :
    let required := implementation = true ∧ central = true ∧ library = true
    let essential := covered = true → required
    let strict := covered = true → required ∧ equipment = true
    (essential ∧ ¬strict) ↔ covered = true ∧ implementation = true ∧ central = true ∧ library = true ∧ equipment = false := by
  dsimp only
  grind

--@ 881 895 | 驳回和不成立的纪律报告可专用于培训，但用此材料不自动满足指定人员培训标准 | DDU矫正员，排研究统计和执法调取，保留目的固定为仅培训，标准和216号规范均需满足
theorem trainingRecords (dismissed cleared solelyTraining standards policy : Bool) :
    let retention := (dismissed = true ∨ cleared = true) ∧ solelyTraining = true
    let trained := standards = true ∧ policy = true
    solelyTraining = true → ((retention ∧ ¬trained) ↔ (dismissed = true ∨ cleared = true) ∧ (standards = false ∨ policy = false)) := by
  dsimp only
  grind

--@ 1369 1364 | 骚乱和绝食均须有预案，单有预案不使惩罚性或过度用力合规 | 只测制止骚乱，不含其他合法目的
theorem disturbanceResponse (riotPlan hungerPlan riot punitive excessive : Bool) :
    let prepared := riotPlan = true ∧ hungerPlan = true
    let allowedBasis := riot = true ∧ punitive = false ∧ excessive = false
    (prepared ∧ ¬allowedBasis) ↔ prepared ∧ (riot = false ∨ punitive = true ∨ excessive = true) := by
  dsimp only
  grind

--@ 8678 8682 | 公开市场例外变动也能改变先通知所引审查成本路径，撤回或拒绝本身不免该费 | 同一母公司，固定正额已发生，假设无其他审查依据，比较两版，不判断其他收费
theorem transferReviewCosts (holding fee : Nat) (withdrawn : Bool) :
    let oldCharge := if 1000≤holding then fee else 0
    let newCharge := if 2000≤holding then fee else 0
    withdrawn = true → ((oldCharge > newCharge) ↔ fee>0 ∧ 1000≤holding ∧ holding<2000) := by
  dsimp only
  grind

--@ 8678 | 两个各为八个百分点的选择在两制分别可单独实现，免事前通知的联合结果在旧版不能同时都选 | 分开的公开市场受让，无处置且无其他协议，零表示不交易
theorem jointProjections (choice : Bool) :
    let n := if choice then 800 else 0
    (n+0 < 1000 ∧ 0+n < 1000 ∧ n+0<2000 ∧ 0+n<2000) ∧ (¬(n+n < 1000) ↔ choice = true) := by
  dsimp only
  grind

--@ 8833 | 每日营业时两版对所有观察时刻等价，无须假定一定重申 | 固定一次放宽，基日为请求或累积期末，取每日营业且按经营日读法
theorem dailyPlatform (base business today : Nat) (reaffirmed : Bool) :
    business=base+1 → ((business ≤ today ∧ reaffirmed = true) ↔ (base+1 ≤ today ∧ reaffirmed = true)) := by
  grind

--@ 8833 | 首期提醒如将月度固定为注册日对应的每月同日，增加每三十日选项恰在首月不等于三十日时新增选择 | 未设限，月度按相同月内日期理解，只比首期允许日期，排月末调整和自愿额外信息
theorem reminderWindows (interval elapsed : Nat) :
    let old := elapsed=interval
    let newDates := elapsed=interval ∨ elapsed=30
    (newDates ∧ ¬old) ↔ elapsed=30 ∧ interval≠30 := by
  dsimp only
  grind

--@ 8833 | 连续两期累计恰六十日不能保证提醒安排完全相同 | 假定两条路径各按固定节奏，比较有序日期向量，不解释新文月度锚点
theorem reminderPhase (first second : Nat) :
    first+second=60 → ((first=30 ∧ first+second=2*30) ↔ first=second) := by
  grind

--@ 1377 33642 | 医护提出医疗理由时解除义务不因个别危险而被豁免，院内纯医疗安全措施另行排除 | 只检普通戒护措施，护士或医师合格，产后适用范围另定，取明确妊娠在院
theorem dutyToRemove (nurse clinician reason danger hospital : Bool) :
    let request := reason = true ∧ (nurse = true ∨ clinician = true)
    let release := request ∧ hospital = false
    danger = true → hospital = false → (¬release ↔ reason = false ∨ nurse = false ∧ clinician = false) := by
  dsimp only
  grind

--@ 8356 8360 8361 | 履职例外若成立，在岗允许与直接营销禁令可并存，不能由准入推出可直接营销 | 已在册、纯履职例外优先，直接地址来自本人表格，排执行争议
theorem employeeScope (credential job address marketing : Bool) :
    let duty := credential = true ∧ job = true
    let marketBar := address = true ∧ marketing = true
    (duty ∧ marketBar) ↔ (credential = true ∧ address = true) ∧ (job = true ∧ marketing = true) := by
  dsimp only
  grind

end MA.Hearings67
#print axioms MA.Hearings67.employeeException
#print axioms MA.Hearings67.signedApplication
#print axioms MA.Hearings67.ejectionSanction
#print axioms MA.Hearings67.marketingContacts
#print axioms MA.Hearings67.hearingClock
#print axioms MA.Hearings67.debtPreservation
#print axioms MA.Hearings67.reaffirmation
#print axioms MA.Hearings67.capitalBase
#print axioms MA.Hearings67.releaseBond
#print axioms MA.Hearings67.smallBusiness
#print axioms MA.Hearings67.graduationData
#print axioms MA.Hearings67.applicationDates
#print axioms MA.Hearings67.awardReasons
#print axioms MA.Hearings67.feeWindows
#print axioms MA.Hearings67.temporaryCredit
#print axioms MA.Hearings67.investmentDefense
#print axioms MA.Hearings67.permitChart
#print axioms MA.Hearings67.meritsMeeting
#print axioms MA.Hearings67.recordsInspection
#print axioms MA.Hearings67.reaward
#print axioms MA.Hearings67.limitationMenu
#print axioms MA.Hearings67.operatingCalendar
#print axioms MA.Hearings67.sameWhenReaffirmedLate
#print axioms MA.Hearings67.fridayCounterexample
#print axioms MA.Hearings67.openingBlocks
#print axioms MA.Hearings67.inspectionActors
#print axioms MA.Hearings67.securityPlan
#print axioms MA.Hearings67.credentialTracks
#print axioms MA.Hearings67.roomVisitors
#print axioms MA.Hearings67.searchPolicy
#print axioms MA.Hearings67.notificationPair
#print axioms MA.Hearings67.countProcess
#print axioms MA.Hearings67.gamingBoundary
#print axioms MA.Hearings67.tipBan
#print axioms MA.Hearings67.fillsAndCredits
#print axioms MA.Hearings67.thirdParty
#print axioms MA.Hearings67.creditSuspension
#print axioms MA.Hearings67.dishonorRouting
#print axioms MA.Hearings67.cardSeparation
#print axioms MA.Hearings67.kioskControls
#print axioms MA.Hearings67.standardPair
#print axioms MA.Hearings67.progressiveAccess
#print axioms MA.Hearings67.payoutTriggers
#print axioms MA.Hearings67.annuityEstate
#print axioms MA.Hearings67.hopperPolicies
#print axioms MA.Hearings67.deviceMoves
#print axioms MA.Hearings67.relocation
#print axioms MA.Hearings67.handwrittenSlip
#print axioms MA.Hearings67.closureTime
#print axioms MA.Hearings67.custodySeparation
#print axioms MA.Hearings67.couponRestriction
#print axioms MA.Hearings67.partialRedemption
#print axioms MA.Hearings67.dropTeams
#print axioms MA.Hearings67.ledgerAccess
#print axioms MA.Hearings67.filmingReach
#print axioms MA.Hearings67.monitorStandards
#print axioms MA.Hearings67.mainBank
#print axioms MA.Hearings67.corporateDisclosure
#print axioms MA.Hearings67.filingsCalendar
#print axioms MA.Hearings67.capitalAbility
#print axioms MA.Hearings67.auditorRotation
#print axioms MA.Hearings67.dailyDifference
#print axioms MA.Hearings67.holidayTiming
#print axioms MA.Hearings67.threeViews
#print axioms MA.Hearings67.independentMonitors
#print axioms MA.Hearings67.incorporatedStandards
#print axioms MA.Hearings67.electronicTable
#print axioms MA.Hearings67.dataRequirements
#print axioms MA.Hearings67.prototypeDelivery
#print axioms MA.Hearings67.internalTransport
#print axioms MA.Hearings67.postedRules
#print axioms MA.Hearings67.ruleOrLimit
#print axioms MA.Hearings67.deviceIntent
#print axioms MA.Hearings67.safetyAndNotice
#print axioms MA.Hearings67.licenseSequence
#print axioms MA.Hearings67.adminCap
#print axioms MA.Hearings67.thresholdAsymmetry
#print axioms MA.Hearings67.sportsVariance
#print axioms MA.Hearings67.securitiesTransfer
#print axioms MA.Hearings67.listsByRole
#print axioms MA.Hearings67.digitalMargin
#print axioms MA.Hearings67.fantasyAudit
#print axioms MA.Hearings67.vendorIntegration
#print axioms MA.Hearings67.criticalUpdate
#print axioms MA.Hearings67.sportLab
#print axioms MA.Hearings67.certificateLimit
#print axioms MA.Hearings67.offsiteFeed
#print axioms MA.Hearings67.reviewDebtors
#print axioms MA.Hearings67.fundAward
#print axioms MA.Hearings67.stockAmendment
#print axioms MA.Hearings67.twoPurchases
#print axioms MA.Hearings67.twoTranches
#print axioms MA.Hearings67.productionReview
#print axioms MA.Hearings67.chipLocation
#print axioms MA.Hearings67.tournaments
#print axioms MA.Hearings67.rakeHandling
#print axioms MA.Hearings67.instruments
#print axioms MA.Hearings67.rouletteInspection
#print axioms MA.Hearings67.requiredSignage
#print axioms MA.Hearings67.seatingRange
#print axioms MA.Hearings67.miniLength
#print axioms MA.Hearings67.baccaratException
#print axioms MA.Hearings67.wheelCategories
#print axioms MA.Hearings67.shakerStorage
#print axioms MA.Hearings67.handAreas
#print axioms MA.Hearings67.tilesBalance
#print axioms MA.Hearings67.areaBudget
#print axioms MA.Hearings67.sideNotices
#print axioms MA.Hearings67.zoneMix
#print axioms MA.Hearings67.discardSide
#print axioms MA.Hearings67.anteDirections
#print axioms MA.Hearings67.optionalDisplay
#print axioms MA.Hearings67.seatExchange
#print axioms MA.Hearings67.frontAndBack
#print axioms MA.Hearings67.diceIntervals
#print axioms MA.Hearings67.suppliesInventory
#print axioms MA.Hearings67.shufflerInventory
#print axioms MA.Hearings67.prototypeTrial
#print axioms MA.Hearings67.harnessClaim
#print axioms MA.Hearings67.judgesAndAppeal
#print axioms MA.Hearings67.companyStable
#print axioms MA.Hearings67.outcomeIntegrity
#print axioms MA.Hearings67.tiedWinners
#print axioms MA.Hearings67.driverExams
#print axioms MA.Hearings67.jurisdictionStart
#print axioms MA.Hearings67.spouseGate
#print axioms MA.Hearings67.tackApprovals
#print axioms MA.Hearings67.trainerPermission
#print axioms MA.Hearings67.examinerRoles
#print axioms MA.Hearings67.sampleLimit
#print axioms MA.Hearings67.classificationScope
#print axioms MA.Hearings67.partnershipEntry
#print axioms MA.Hearings67.companyIdentities
#print axioms MA.Hearings67.agentClaims
#print axioms MA.Hearings67.fieldShrink
#print axioms MA.Hearings67.registryNotices
#print axioms MA.Hearings67.apprenticeLimits
#print axioms MA.Hearings67.agentMoney
#print axioms MA.Hearings67.scaleAssist
#print axioms MA.Hearings67.abandonedRace
#print axioms MA.Hearings67.starterDeputy
#print axioms MA.Hearings67.jumpingRegistration
#print axioms MA.Hearings67.vendorReview
#print axioms MA.Hearings67.walkoverLedger
#print axioms MA.Hearings67.paradeExcuse
#print axioms MA.Hearings67.veterinarySeparation
#print axioms MA.Hearings67.testBarn
#print axioms MA.Hearings67.horseshoer
#print axioms MA.Hearings67.postmortem
#print axioms MA.Hearings67.programChanges
#print axioms MA.Hearings67.placingBoard
#print axioms MA.Hearings67.occupationLicense
#print axioms MA.Hearings67.fairAppeal
#print axioms MA.Hearings67.contamination
#print axioms MA.Hearings67.patrolRules
#print axioms MA.Hearings67.veterinaryScope
#print axioms MA.Hearings67.practiceIsNotInspection
#print axioms MA.Hearings67.accessAndClose
#print axioms MA.Hearings67.recordsRetention
#print axioms MA.Hearings67.refundBranches
#print axioms MA.Hearings67.advanceLimit
#print axioms MA.Hearings67.negativePool
#print axioms MA.Hearings67.publicRules
#print axioms MA.Hearings67.countingInterests
#print axioms MA.Hearings67.runnerThreshold
#print axioms MA.Hearings67.complaintEmergency
#print axioms MA.Hearings67.remoteRecord
#print axioms MA.Hearings67.accountOpening
#print axioms MA.Hearings67.fundsPosted
#print axioms MA.Hearings67.closeAndDispute
#print axioms MA.Hearings67.allocationBase
#print axioms MA.Hearings67.legDefinitions
#print axioms MA.Hearings67.orderSensitivity
#print axioms MA.Hearings67.prefixResolution
#print axioms MA.Hearings67.exchangeAccounting
#print axioms MA.Hearings67.secondHalf
#print axioms MA.Hearings67.simulcastNotice
#print axioms MA.Hearings67.interstateRecords
#print axioms MA.Hearings67.closingActors
#print axioms MA.Hearings67.localAidFloor
#print axioms MA.Hearings67.bulletinScope
#print axioms MA.Hearings67.salesLimit
#print axioms MA.Hearings67.lotteryVariation
#print axioms MA.Hearings67.lostTickets
#print axioms MA.Hearings67.gameDataVsClaim
#print axioms MA.Hearings67.scheduleChanges
#print axioms MA.Hearings67.seasonTicket
#print axioms MA.Hearings67.pullTabNotice
#print axioms MA.Hearings67.consecutiveWindows
#print axioms MA.Hearings67.twoClocks
#print axioms MA.Hearings67.cleanupFrequency
#print axioms MA.Hearings67.sunsetTiming
#print axioms MA.Hearings67.lifeTransition
#print axioms MA.Hearings67.charityNet
#print axioms MA.Hearings67.cancelledEvent
#print axioms MA.Hearings67.hearingFeasible
#print axioms MA.Hearings67.appealChannels
#print axioms MA.Hearings67.remedyClocks
#print axioms MA.Hearings67.preservedPolicy
#print axioms MA.Hearings67.boardChallenge
#print axioms MA.Hearings67.referralIsNotPunishment
#print axioms MA.Hearings67.reviewAtFifteen
#print axioms MA.Hearings67.preHearing
#print axioms MA.Hearings67.missingInformantFindings
#print axioms MA.Hearings67.reviewOutsideBound
#print axioms MA.Hearings67.firstObjection
#print axioms MA.Hearings67.intervalLog
#print axioms MA.Hearings67.operatingCopies
#print axioms MA.Hearings67.suspensionExtent
#print axioms MA.Hearings67.lateArrival
#print axioms MA.Hearings67.trainingList
#print axioms MA.Hearings67.forceThreshold
#print axioms MA.Hearings67.witnessIntervention
#print axioms MA.Hearings67.specialInterview
#print axioms MA.Hearings67.forceRecording
#print axioms MA.Hearings67.complaintSurvives
#print axioms MA.Hearings67.debriefWindow
#print axioms MA.Hearings67.seriousInjury
#print axioms MA.Hearings67.analysisRequest
#print axioms MA.Hearings67.custodyTraining
#print axioms MA.Hearings67.medicalFile
#print axioms MA.Hearings67.numberingMismatch
#print axioms MA.Hearings67.inspectionFrequency
#print axioms MA.Hearings67.industrialMandates
#print axioms MA.Hearings67.communityLimits
#print axioms MA.Hearings67.controlHours
#print axioms MA.Hearings67.preventiveChecks
#print axioms MA.Hearings67.policyAccess
#print axioms MA.Hearings67.approvedAbsence
#print axioms MA.Hearings67.authorizedType
#print axioms MA.Hearings67.canineCare
#print axioms MA.Hearings67.observationMode
#print axioms MA.Hearings67.dailyEquipment
#print axioms MA.Hearings67.maternityTransport
#print axioms MA.Hearings67.recoveryIntersection
#print axioms MA.Hearings67.medicalOverride
#print axioms MA.Hearings67.servicesOutsideUnit
#print axioms MA.Hearings67.outsourcedVerification
#print axioms MA.Hearings67.experimentJurisdiction
#print axioms MA.Hearings67.volunteerScope
#print axioms MA.Hearings67.mediaReview
#print axioms MA.Hearings67.oversightCopies
#print axioms MA.Hearings67.dailyVsBusiness
#print axioms MA.Hearings67.directoryReview
#print axioms MA.Hearings67.furloughReview
#print axioms MA.Hearings67.privateOffice
#print axioms MA.Hearings67.contingencySafety
#print axioms MA.Hearings67.libraryStatus
#print axioms MA.Hearings67.trainingRecords
#print axioms MA.Hearings67.disturbanceResponse
#print axioms MA.Hearings67.transferReviewCosts
#print axioms MA.Hearings67.jointProjections
#print axioms MA.Hearings67.dailyPlatform
#print axioms MA.Hearings67.reminderWindows
#print axioms MA.Hearings67.reminderPhase
#print axioms MA.Hearings67.dutyToRemove
#print axioms MA.Hearings67.employeeScope
