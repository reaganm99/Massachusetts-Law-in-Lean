import Std
namespace MA.Remedies64

--@ 43522 43551 43552 | 指定编号找不到规定名称的部分让位表；以解除取代该表恰在仅具一证时改变核对 | 限已备案§2总包、五户以上、仅审文件，不推放款
theorem waiverLookup (clauseNo : Nat) (signedRelease filedHere accuratePartialReceived : Bool) :
    let release := signedRelease = true ∧ filedHere = true
    let byName := accuratePartialReceived = true
    let literal := clauseNo = 3 ∧ clauseNo = 4 ∧ accuratePartialReceived = true
    ¬literal ∧ ((¬(release ↔ byName)) ↔ (signedRelease = true ∧ filedHere = true ∧ accuratePartialReceived = false) ∨ ((signedRelease = false ∨ filedHere = false) ∧ accuratePartialReceived = true)) := by
  dsimp only
  grind

--@ 43551 43557 43552 | 五户以上与非住宅通过件数范围仍不保证每笔后续预支享有§7让位 | 仅§2通知后实际放款、表准确、期间后追加施工同日，排其他条款
theorem rollingAdvance (units elapsed : Nat) (retained : Bool) :
    let withinScope := ¬(1 ≤ units ∧ units ≤ 4)
    let covered := elapsed ≤ 25 ∧ retained = false
    (withinScope ∧ ¬covered ↔ (units = 0 ∨ units ≥ 5) ∧ (26 ≤ elapsed ∨ retained = true)) ∧ (units = 5 → elapsed = 25 → retained = false → withinScope ∧ covered) := by
  dsimp only
  grind

--@ 43533 43544 43558 | 适用完工及末次劳动双时钟时账单最后日恒比合同通知最后日晚30日 | §2实质完工已报，无终止及租赁，末次给付口径相同，未要求按序等待届满
theorem twoClocks (completionNotice lastLabor filing : Nat) (canOccupy canUse : Bool) :
    let complete := canOccupy = true ∨ canUse = true
    let contractEnd := min (completionNotice + 60) (lastLabor + 90)
    let accountEnd := min (completionNotice + 90) (lastLabor + 120)
    accountEnd = contractEnd + 30 ∧ ((complete ∧ contractEnd < filing ∧ filing ≤ accountEnd) ↔ ((canOccupy = true ∨ canUse = true) ∧ contractEnd < filing ∧ filing ≤ contractEnd + 30)) := by
  dsimp only
  have he : min (completionNotice+90) (lastLabor+120) = min (completionNotice+60) (lastLabor+90) + 30 := by omega
  simp only [he, and_self, iff_self]

--@ 43553 | 分包识别错过三十日时第二上限会否实质压低可保金额取决于两层余额 | 书面识别到达日，固定非直接、非本人劳动、实告，余额分别依备案及实告时点
theorem idTiming (delay primeBalance upstreamBalance claim : Nat) :
    let base := min primeBalance claim
    let capped := if delay ≤ 30 then base else min base upstreamBalance
    capped < base ↔ delay > 30 ∧ upstreamBalance < primeBalance ∧ upstreamBalance < claim := by
  dsimp only
  split <;> omega

--@ 43545 | 终止副本转送直接相对人及书面识别人，漏转保护善意不知第三人 | 固定总包收件、第三人已信赖，检验漏转风险与保护并存
theorem terminationRelay (direct identified goodFaith actualKnowledge : Bool) :
    let relay := direct = true ∨ identified = true
    let protectedTrust := goodFaith = true ∧ actualKnowledge = false
    relay ∧ protectedTrust ∧ ¬(direct = true ∧ identified = true) ↔ (¬(direct = true ↔ identified = true)) ∧ goodFaith = true ∧ actualKnowledge = false := by
  dsimp only
  grind

--@ 43546 43547 43544 | 有证专业人员直约通知及时不自动生成下游权利，须审批及实告 | §2C/D书面约，工程及服务末日相同，同日提交，固定主体合格其余门槛
theorem designChain (substantial lastService recorded : Nat) (licensed writtenApproval actualToOwner : Bool) :
    let top := licensed = true ∧ recorded ≤ substantial + 60 ∧ recorded ≤ lastService + 90
    let sub := top ∧ writtenApproval = true ∧ actualToOwner = true
    (top ∧ ¬sub ↔ (licensed = true ∧ recorded ≤ min (substantial+60) (lastService+90)) ∧ (writtenApproval = false ∨ actualToOwner = false)) := by
  dsimp only
  simp only [Nat.le_min];grind

--@ 43521 43525 43556 | 先扣押不能按普通先序抵消私人近九十日内劳动的三十日上限 | 列举公有财产排除；仅本人有约且实际工日已筛选
theorem laborPriority (workDays attachment notice : Nat) (coveredGovernment : Bool) :
    let secured := if coveredGovernment = true then 0 else min workDays 30
    secured ≤ 30 ∧ (0 < secured ↔ coveredGovernment = false ∧ 0 < workDays) ∧ ((0 < secured ∧ attachment < notice) ↔ coveredGovernment = false ∧ workDays > 0 ∧ attachment < notice) := by
  dsimp only
  split <;> grind

--@ 43523 43554 | 从账单日起总时长120以内不能代替90日起诉和30日备案两关 | 限按日差计算且副本合格，无期间调整
theorem stagedAction (toSue toRecord : Nat) :
    (toSue ≤ 90 ∧ toRecord ≤ 30 → toSue + toRecord ≤ 120) ∧ (toSue + toRecord = 120 → (toSue ≤ 90 ∧ toRecord ≤ 30 ↔ toSue = 90)) := by
  omega

--@ 43524 43526 | 替代既有留置权担保较合同前置担保增加诉期恰落收件较迟的增量窗口 | 两种担保各自成立之对照，不追补实体权利
theorem bondFork (statement receipt suit : Nat) :
    let upfront := suit ≤ statement+90
    let release := suit ≤ max statement receipt + 90
    release ∧ ¬upfront ↔ statement < receipt ∧ statement+90 < suit ∧ suit ≤ receipt+90 := by
  dsimp only
  omega

--@ 43527 43528 43531 43532 | 有效挑战申请的服务期不同于无人享权或全部清偿后的解销判决；成立则转拍卖通知 | 限必要当事人可寻、书证齐、法院已认定实体，如未命替代则拍卖依执行通知
theorem meritsAndSale (leadDays : Nat) (verified anyEntitled allPaid alternateNotice : Bool) :
    let heard := verified = true ∧ leadDays ≥ 7
    let dissolve := anyEntitled = false ∨ allPaid = true
    let ordinarySaleNotice := anyEntitled = true ∧ allPaid = false ∧ alternateNotice = false
    (heard ∧ ¬dissolve ∧ alternateNotice = false ↔ verified = true ∧ leadDays ≥ 7 ∧ ordinarySaleNotice) ∧ (leadDays = 6 → ¬heard) := by
  dsimp only
  grind

--@ 43530 43540 43539 | 业主违约阻止完工的比例补偿与有限产权约束可并存；普通诉讼不因留置权排除 | 仅测无己过、因果成立、可诉债权且无抵押，不定合理金额
theorem limitedEstate (ownerPrevents ownFault lesserInterest validLien : Bool) :
    let proportional := ownerPrevents = true ∧ ownFault = false
    let ordinary := proportional
    let limited := lesserInterest = true ∧ validLien = true
    ordinary ∧ ¬limited ↔ ownerPrevents = true ∧ ownFault = false ∧ (lesserInterest = false ∨ validLien = false) := by
  dsimp only
  grind

--@ 43535 43536 | 设计债权获得正款要求扣除法院指定费用和支出后尚超过普通债权 | 已定全部金额，普通优先且设计债权为正，仅论可分配额
theorem lastTier (proceeds officerCost courtCost ordinary : Nat) (fromSaleProceeds : Bool) :
    let cost := if fromSaleProceeds = true then courtCost else 0
    0 < proceeds - officerCost - cost - ordinary ↔ officerCost + cost + ordinary < proceeds := by
  dsimp only
  omega

--@ 43537 43538 | 双方相继死亡，继承方起诉与续诉及原债务人遗产代表应诉依起诉点区分 | 限死亡日不与起诉同日，无另外转让
theorem deathSequence (creditorDeath debtorDeath filed : Nat) :
    let repStarts := creditorDeath < filed
    let debtorRep := filed < debtorDeath
    (repStarts ∧ debtorRep ↔ creditorDeath < filed ∧ filed < debtorDeath) ∧ (debtorDeath ≤ creditorDeath → ¬(repStarts ∧ debtorRep)) ∧ (creditorDeath < filed → filed < debtorDeath → creditorDeath + 2 ≤ debtorDeath) := by
  dsimp only
  omega

--@ 43541 43542 43543 | 疏浚直接与分包均限后续供应，分包另需向业主实告；一般程序仅于适合时移入 | 固定§27原约、两通知同日、供料在实告后或无实告；不自行移入所有期限
theorem dredgeForward (notice supplied : Nat) (actualNotice apt : Bool) :
    let principal := notice < supplied
    let sub := principal ∧ actualNotice = true
    let imported := sub ∧ apt = true
    (principal ∧ ¬imported ↔ notice < supplied ∧ (actualNotice = false ∨ apt = false)) ∧ (notice ≥ supplied → ¬sub) := by
  dsimp only
  grind

--@ 43549 43559 | 有权人按规定见证签署时不另须公司投票，双索引与总额均不可缺 | 明细可不入簿，原件开放，限已具签署证明的法人未注册地产账单
theorem registryRecord (postedTotal grantor grantee itemized vote : Bool) :
    let valid := postedTotal = true ∧ grantor = true ∧ grantee = true
    (valid ∧ ¬(valid ∧ vote = true) ↔ valid ∧ vote = false) ∧ (valid ∧ itemized = false ↔ postedTotal = true ∧ grantor = true ∧ grantee = true ∧ itemized = false) := by
  dsimp only
  grind

--@ 43550 | 破产等专门价款请求纵及时仍可能因公共合同或漏书面通知被挡；先登权另有优先 | 已发生列举事件且有价款，期限按周年之前或当日外给
theorem insolventWork (withinYear written publicInstrument recordedRival : Bool) :
    let route := withinYear = true ∧ written = true ∧ publicInstrument = false
    (withinYear = true ∧ ¬route ↔ withinYear = true ∧ (written = false ∨ publicInstrument = true)) ∧ (route ∧ recordedRival = true → written = true ∧ publicInstrument = false) := by
  dsimp only
  grind

--@ 43555 | 三连续周各一次与首刊提前21日两门槛，连续周未必满足提前期 | 固定合格报纸按周相隔七日、裁判已定§183A/183B金额
theorem condoSale (lead issues : Nat) :
    (lead ≥ 21 ∧ issues = 3 → 14 < lead) ∧ ((14 < lead ∧ lead < 21 ∧ issues = 3) ↔ (15 ≤ lead ∧ lead ≤ 20 ∧ issues = 3)) := by
  omega


--@ 43562 43565 | 未标消费者票据导致费用禁收与推荐两贷归责可单独或并存 | 州内家庭动产赊销及对应贷款，后者仅测(d)视为，排其他归责
theorem consumerDefenses (loans : Nat) (marked fha recommended : Bool) :
    let lost := marked = false ∧ fha = false
    let defenses := recommended = true ∧ loans ≥ 2
    ((lost ∧ ¬defenses) ↔ marked = false ∧ fha = false ∧ (recommended = false ∨ loans ≤ 1)) ∧ ((defenses ∧ ¬lost) ↔ recommended = true ∧ loans ≥ 2 ∧ (marked = true ∨ fha = true)) := by
  dsimp only
  grind

--@ 43566 | 死亡险保额按计划及实际欠款较大值；改较小值误拒区间正好在两者之间 | 个人贷剔除未赚费用，保费另受备案价限制，排特别法
theorem lifeAmount (scheduled actual insured : Nat) :
    insured ≤ max scheduled actual ∧ ¬(insured ≤ min scheduled actual) ↔ (scheduled < insured ∧ insured ≤ actual) ∨ (actual < insured ∧ insured ≤ scheduled) := by
  omega

--@ 43567 | 月欠款收费同时须满90日及不超1.5%，89日再低也不能收正额 | 仅§12H定义签约卡、账单书面通知后，金额同单位
theorem cardDelay (elapsed balance fee : Nat) :
    let allowed := elapsed ≥ 90 ∧ 200*fee ≤ 3*balance
    (allowed ∧ fee > 0 → balance ≥ 67 ∧ elapsed > 89) ∧ (balance = 200 → fee = 3 → (allowed ↔ elapsed ≥ 90)) := by
  dsimp only
  omega

--@ 43576 43577 | 第三次通知后补救使再违约无需再通知，不能免除和平及入内当时同意义务 | 固定实质欠付、有担保消费贷款、无暴力，普通路线已过补救日
theorem selfHelp (cures sent cureDate : Nat) (peaceful enters consent : Bool) :
    let cure := cures ≥ 3 ∨ (10 ≤ sent ∧ sent + 21 ≤ cureDate)
    let peace := peaceful = true ∧ (enters = false ∨ consent = true)
    (cures ≤ 2 → cure → cureDate ≥ 31) ∧ (cures ≥ 3 → (cure ∧ ¬peace ↔ peaceful = false ∨ (enters = true ∧ consent = false))) := by
  dsimp only
  grind

--@ 43578 | 课程未开五日内行政费为零，之后须同时满足五十美元与百分之五限额 | 仅适用私校或舞室、真实合理并列明，邮寄日为终止
theorem schoolRefund (mailed price cost : Nat) :
    let allowed := (mailed > 5 ∧ cost ≤ 50 ∧ 20*cost ≤ price) ∨ cost = 0
    allowed ∧ cost > 0 ↔ mailed ≥ 6 ∧ cost > 0 ∧ cost ≤ 50 ∧ price ≥ 20*cost := by
  dsimp only
  omega

--@ 43579 | 提前清偿就近到期日遇等距无严格胜者；少于一美元免退不能伸至整元 | 排特别法规，非首期前、非到期日；金额为已核美分
theorem earlyPay (before afterDue credit : Nat) :
    (¬(before < afterDue) ∧ ¬(afterDue < before) ↔ afterDue = before) ∧ (credit ≥ 100 ∧ ¬(credit > 100) ↔ credit = 100) := by
  omega

--@ 43580 43581 43586 | 四十尺及以下船舶劳务与保管并存，清偿不足按劳动比例高三分之一计算可精确分完 | 两同额债权仅此两项，余款7份可整分且劳动未超额，无船员工资和联邦障碍
theorem boatRate (lengthFeet unit debt labor storage : Nat) :
    (lengthFeet ≤ 40 ∧ 0 < unit ∧ 4*unit ≤ debt ∧ labor+storage = 7*unit ∧ 3*labor = 4*storage) → (labor = 4*unit ∧ storage = 3*unit ∧ labor ≤ debt ∧ storage < debt ∧ labor > storage) := by
  omega

--@ 43582 43584 43588 | 离港后三十日内报债仍受海事专属管辖排除；外国船独立留置权不随此失效 | 已适用州债权，普通属地合格，独立权利由外部另行确认
theorem portLien (delay : Nat) (maritime federalExclusive foreignIndependent : Bool) :
    let state := delay ≤ 30 ∧ ¬(maritime = true ∧ federalExclusive = true)
    (foreignIndependent = true ∧ ¬state ↔ foreignIndependent = true ∧ (delay > 30 ∨ (maritime = true ∧ federalExclusive = true))) ∧ (delay ≤ 30 → federalExclusive = false → state) := by
  dsimp only
  grind

--@ 43587 | 已有劳动留置权且承揽人不当拒付时，船主代偿等价追偿不必先有判决 | 限建修下水、原约主体，普通给付不代替特定代偿
theorem shipRecourse (unreasonable coveredLabor paid judgment : Bool) :
    let substitute := unreasonable = true ∧ coveredLabor = true ∧ paid = true
    substitute ∧ ¬(substitute ∧ judgment = true) ↔ unreasonable = true ∧ coveredLabor = true ∧ paid = true ∧ judgment = false := by
  dsimp only
  grind

--@ 43590 43591 43592 43593 43602 | 同意保管的动物、车库车辆及活动房十日组与公共机场六十日组仅在中段分流 | 依§26书面催告后已过完整期间，限各自法定设施与未清正当费用
theorem storageTerms (days : Nat) (animal garage home airport consent : Bool) :
    let quick := (animal = true ∨ garage = true ∨ home = true) ∧ consent = true ∧ days ≥ 10
    let normal := airport = true ∧ consent = true ∧ days ≥ 60
    (airport = true ∧ quick ∧ ¬normal ↔ airport = true ∧ consent = true ∧ (animal = true ∨ garage = true ∨ home = true) ∧ 10 ≤ days ∧ days < 60) := by
  dsimp only
  grind

--@ 43595 43597 | §29法院出售有净剩余且物主请求才触发返还，其他合法处分不推同条效果 | 已有有效权利，所有费用并计，不推法院必须令售
theorem ownerBalance (price debt costs : Nat) (courtSale requested : Bool) :
    let payable := courtSale = true ∧ requested = true ∧ price-debt-costs > 0
    (payable ↔ courtSale = true ∧ requested = true ∧ debt+costs < price) ∧ (courtSale = false → ¬payable) := by
  dsimp only
  grind

--@ 43598 43599 | 同主已交还加工物欠款可及手中物，十日未付仍需最后刊登和已知地址挂号各提前五日 | 限列举行业无书面放弃，连续两周刊登，现件无独立欠款
theorem millSale (overdue published mailed : Nat) (sameOwner knownAddress : Bool) :
    let sale := sameOwner = true ∧ overdue ≥ 10 ∧ published ≥ 5 ∧ (knownAddress = false ∨ mailed ≥ 5)
    (sameOwner = true ∧ overdue ≥ 10 ∧ ¬sale ↔ sameOwner = true ∧ overdue ≥ 10 ∧ (published < 5 ∨ (knownAddress = true ∧ mailed < 5))) := by
  dsimp only
  grind

--@ 43600 43603 43601 | 自收件满年不等于钟表或照片自完工满年，衣物完工九十日可先达到催告门槛 | 三件同收同完工，无仓储，已具各自收据且未付，周年日期外算
theorem repairReceipt (receiptAnniversary done doneAnniversary today : Nat) :
    receiptAnniversary ≤ today → today < doneAnniversary → done + 90 ≤ today → (¬(doneAnniversary ≤ today) ∧ done + 90 ≤ today ∧ receiptAnniversary < doneAnniversary ∧ done + 90 < doneAnniversary) := by
  omega

--@ 43604 | 三十日内缺陷书面通知与因缺陷退货须兼有，仅一项及时不触发排除 | 客户模具仍占有、未清欠款、两行为均发生
theorem molderDefect (defectLetter returned : Nat) :
    ((defectLetter ≤ 30 ∨ returned ≤ 30) ∧ ¬(defectLetter ≤ 30 ∧ returned ≤ 30)) ↔ min defectLetter returned ≤ 30 ∧ 30 < max defectLetter returned := by
  omega

--@ 43605 43606 43607 | 二十美元以上且价款确定时双倍保证可在起诉前生效，区别普通诉后保证 | 仅§32列举物，未售，合格保证人，时序与金额门槛
theorem baileeBond (value claim bond : Nat) (established filed : Bool) :
    let special := value > 20 ∧ established = true ∧ bond = 2*claim
    let ordinaryWindow := filed = true
    special ∧ ¬ordinaryWindow ↔ value ≥ 21 ∧ established = true ∧ bond = claim+claim ∧ filed = false := by
  dsimp only
  grind

--@ 43608 | 无实际知情且价值超二十时违约后交付与九十日内书面请求并存阻断优先 | 限有偿保管及列举卖方或出租方争执
theorem bailmentPriority (value demandDelay : Nat) (actualKnowledge afterBreach : Bool) :
    let rank := value > 20 ∧ actualKnowledge = false ∧ ¬(afterBreach = true ∧ demandDelay ≤ 90)
    value > 20 → actualKnowledge = false → (rank ↔ afterBreach = false ∨ demandDelay ≥ 91) := by
  dsimp only
  grind

--@ 43609 43610 43611 43612 | 超二十无书面总价的取物令仍需交付前担保，认有留置权时超索使费用方向反转 | 限有权取回、有合式担保或批准、无其他占有权，实际费用不超应付款
theorem goodsProcess (value asserted due costs : Nat) (writtenAggregate bondBefore consentOrApproval : Bool) :
    let delivery := value > 20 ∧ writtenAggregate = false ∧ bondBefore = true ∧ consentOrApproval = true
    let net := if asserted ≤ due then due+costs else due-costs
    delivery → 0 < costs → costs ≤ due → ((net < due ↔ asserted > due) ∧ (net > due ↔ asserted ≤ due)) := by
  dsimp only
  intro _;split <;> omega

--@ 43613 | 车祸车辆首次通知沉默21日继续保管不能缩减自入库60日和二次通知21日 | 车主全程未认领，仅检查期间届满的必要条件
theorem crashStorage (firstReceived secondNotice sale : Nat) :
    (0 + 60 ≤ secondNotice ∧ secondNotice + 21 ≤ sale → sale ≥ 81) ∧ (firstReceived + 21 < 60 → firstReceived + 21 < 81) := by
  omega

--@ 43616 | 跨两登记区作物权利转让仅一地登记无从满足第三人对抗门槛 | 当事人之间除外，限不动产相关文书
theorem cropsRecording (interPartes firstDistrict secondDistrict : Bool) :
    (interPartes = true ∨ (firstDistrict = true ∧ secondDistrict = true)) ∧ ¬(firstDistrict = true ∧ secondDistrict = true) ↔ interPartes = true ∧ (firstDistrict = false ∨ secondDistrict = false) := by
  grind


--@ 43525 43521 | 按先扣押可优先财产范围，先于普通通知时才可能覆盖正值，个人劳动例外不受先扣押阻断 | 固定有效权利与开工时价值、劳务及普通§2两分类，非同日
theorem attachmentScope (attached recorded initialValue : Nat) (personalLabor : Bool) :
    let priorityValue := if (attached < recorded ∧ personalLabor = false) then initialValue else 0
    (priorityValue > 0 ↔ attached < recorded ∧ personalLabor = false ∧ initialValue > 0) ∧ (personalLabor = true → priorityValue = 0) := by
  dsimp only
  split <;> grind

--@ 43540 43523 | 留置权须在九十日内起诉，逾期不凭本章封堵其他独立可诉请求 | 只比较本章程序清障，不把金额误记保护扩至故意明知超索，不判普通诉时效
theorem preservedSuit (elapsed : Nat) (independentBasis overclaimed wilful knowing : Bool) :
    let preserved := independentBasis = true
    let safeError := ¬(overclaimed = true ∧ wilful = true ∧ knowing = true)
    let lienGates := elapsed ≤ 90 ∧ safeError
    preserved ∧ ¬lienGates ↔ independentBasis = true ∧ (elapsed > 90 ∨ (overclaimed = true ∧ wilful = true ∧ knowing = true)) := by
  dsimp only
  grind

--@ 43550 | 私人破产工程已通知的比例留置权仅在先登记权未耗尽价款时有正值可分 | 假定唯一普通劳务人、有足额请求且在周年内起诉，不断破产法
theorem priorFunds (funds earlierLien claimed : Nat) (notified : Bool) :
    let share := if notified = true then min claimed (funds-earlierLien) else 0
    share > 0 ↔ notified = true ∧ claimed > 0 ∧ funds > earlierLien := by
  dsimp only
  split <;> grind

--@ 43609 43610 43611 43612 | 取物令交付前担保与清偿返还担保是两关；超索部分不并入返还门槛 | 已证明留置而无其他占有权、债务大于费用，具体裁判额按加扣成本
theorem goodsReturn (value claimed owing costs paid : Nat) (specified bondReady approved : Bool) :
    let ready := value > 20 ∧ specified = false ∧ bondReady = true ∧ approved = true
    let due := if claimed ≤ owing then owing+costs else owing-costs
    let release := ready ∧ paid ≥ due
    ready → claimed > owing → owing > costs → ((release ∧ paid < owing) ↔ owing-costs ≤ paid ∧ paid < owing) := by
  dsimp only
  intro _ _ _;grind


--@ 43401 43408 43412 | 书面有效约与州内约定地点共同形成§16管辖路径；否认存在时须先查明 | 集体协议与撤销事由排除、拒绝履行且否认存在，排其他独立管辖
theorem arbitrationForum (written collective here found : Bool) :
    let covered := written = true ∧ collective = false
    let forum := covered ∧ here = true
    let direct := forum ∧ found = true
    forum ∧ ¬direct ↔ written = true ∧ collective = false ∧ here = true ∧ found = false := by
  dsimp only
  grind

--@ 43407 43409 | 首次申请已开庭以实际县取代原定县，另约通知可改变送达默认要求 | 限本州两县、首次向高等法院申请
theorem initialVenue (chosen actual countyAlready : Nat) (held differentService : Bool) :
    let venue := if held = true then actual else chosen
    let standard := differentService = false
    chosen ≠ actual → ((countyAlready = venue ∧ countyAlready ≠ chosen ∧ standard) ↔ held = true ∧ countyAlready = actual ∧ differentService = false) := by
  dsimp only
  split <;> grind

--@ 43413 43414 | 两案任命机制相同但机制失灵可同时触发合并申请与法院补选 | 限均提出申请，拒绝合并、原定方法存在且非特别工程，不判合并结果
theorem failedMethod (sameMethod failed unable replacement : Bool) :
    let appoint := failed = true ∨ (unable = true ∧ replacement = false)
    sameMethod = true ∧ appoint ∧ failed = false ↔ sameMethod = true ∧ unable = true ∧ replacement = false ∧ failed = false := by
  dsimp only
  grind

--@ 43415 43416 43419 | 过半同意且同意者签名不能替代全员主持听证 | 限无另约或中途退出，签名人即同意者，主持者为同一仲裁庭成员
theorem panelVotes (panel votes hearing signed : Nat) :
    (2*votes > panel ∧ signed = votes ∧ votes ≤ hearing ∧ hearing < panel) → (2*signed > panel ∧ panel ≥ 3 ∧ hearing ≠ panel) := by
  omega

--@ 43416 43417 | 出席可补听证前五日通知缺陷，事前放弃不能剥夺律师代理 | 固定默认亲交且一方曾事前放弃，比较错误地双重失权
theorem noticeCounsel (lead : Nat) (appears advanceWaiver : Bool) :
    let notice := lead ≥ 5 ∨ appears = true
    let mistaken := notice ∧ advanceWaiver = false
    notice ∧ lead < 5 ∧ ¬mistaken ↔ lead < 5 ∧ appears = true ∧ advanceWaiver = true := by
  dsimp only
  grind

--@ 43418 | 无法传唤或不能到场任一即可过证言笔录申请的证人条件，兼具式漏掉两种情形 | 限当事人向仲裁员申请作为证据，仍属裁量
theorem evidenceRoutes (requested canSummon canAttend : Bool) :
    let available := requested = true ∧ (canSummon = false ∨ canAttend = false)
    let strict := requested = true ∧ canSummon = false ∧ canAttend = false
    available ∧ ¬strict ↔ requested = true ∧ ¬(canSummon = true ↔ canAttend = true) := by
  dsimp only
  grind

--@ 43419 43420 | 迟延裁决异议须早于交付；交付之日起二十日内仍可请求澄清且对方另有十日 | 限实际超期且无另延，澄清当日立即通知，异议通知与澄清为不同程序
theorem awardTiming (delivery objection clarify response : Nat) :
    let waived := objection ≥ delivery
    let timely := delivery ≤ clarify ∧ clarify ≤ delivery+20 ∧ clarify ≤ response ∧ response ≤ clarify+10
    (objection = clarify → timely → waived ∧ response ≤ delivery+30) ∧ (timely → response = delivery+30 → clarify = delivery+20) := by
  dsimp only
  omega

--@ 43406 43410 | 独立拒绝确认及撤销不命重审可以上诉但不属§14须入判决三类 | 限互斥五类裁令及本章列举路径，重审仅与撤销组合
theorem judgmentAppeal (order : Nat) (rehearing : Bool) :
    let judgment := order ≤ 2
    let appeal := judgment ∨ order = 3 ∨ (order = 4 ∧ rehearing = false)
    appeal ∧ ¬judgment ↔ order = 3 ∨ (order = 4 ∧ rehearing = false) := by
  dsimp only
  grind

--@ 43402 43406 | 仲裁默认费用排律师费，司法申请费用是否给付另由法院裁量 | 无特别约定且仲裁费已核，法院给或不给整项申请费
theorem feeBuckets (tribunal counsel application : Nat) (granted : Bool) :
    let fees := tribunal + if granted = true then application else 0
    ((fees = tribunal+counsel+application) ↔ counsel = 0 ∧ (granted = true ∨ application = 0)) := by
  dsimp only
  split <;> grind


--@ 42672 42680 42677 | 其他给付请求被拒不妨同案宣告，仍须土地法院既有管辖和诉状载明现实争议 | 限土地法院、诉状已提出宣告请求，允许而非必给
theorem landDeclaration (jurisdiction controversy pleaded consequentialGranted : Bool) :
    let gate := jurisdiction = true ∧ controversy = true ∧ pleaded = true
    let tooStrict := gate ∧ consequentialGranted = true
    (gate ∧ ¬tooStrict ↔ jurisdiction = true ∧ controversy = true ∧ pleaded = true ∧ consequentialGranted = false) ∧ (jurisdiction = false → ¬gate) := by
  dsimp only
  grind

--@ 42673 42676 | 先前违法宣告后原案外受害人可就同机关相似做法请求藐视救济，不要求做法完全相同 | 限高等法院§2惯常反复违法，非排除机关，裁后继续并已有宣告
theorem agencyPractice (usual repeated sameAgency samePractice similarOnly : Bool) :
    let original := usual = true ∧ repeated = true
    let later := original ∧ sameAgency = true ∧ (samePractice = true ∨ similarOnly = true)
    later ∧ samePractice = false ↔ usual = true ∧ repeated = true ∧ sameAgency = true ∧ samePractice = false ∧ similarOnly = true := by
  dsimp only
  grind

--@ 42675 42678 | 宣告遭拒仍走普通审查路径；费用完全裁量只在单求宣告时依§7出现 | 仅审类别，不判受理、金额或上诉期限
theorem reviewAndCosts (refused consequential : Bool) :
    let reviewCategory := refused = true ∨ refused = false
    let discretion := consequential = false
    reviewCategory ∧ refused = true ∧ ¬discretion ↔ refused = true ∧ consequential = true := by
  dsimp only
  grind

end MA.Remedies64
#print axioms MA.Remedies64.waiverLookup
#print axioms MA.Remedies64.rollingAdvance
#print axioms MA.Remedies64.twoClocks
#print axioms MA.Remedies64.idTiming
#print axioms MA.Remedies64.terminationRelay
#print axioms MA.Remedies64.designChain
#print axioms MA.Remedies64.laborPriority
#print axioms MA.Remedies64.stagedAction
#print axioms MA.Remedies64.bondFork
#print axioms MA.Remedies64.meritsAndSale
#print axioms MA.Remedies64.limitedEstate
#print axioms MA.Remedies64.lastTier
#print axioms MA.Remedies64.deathSequence
#print axioms MA.Remedies64.dredgeForward
#print axioms MA.Remedies64.registryRecord
#print axioms MA.Remedies64.insolventWork
#print axioms MA.Remedies64.condoSale
#print axioms MA.Remedies64.consumerDefenses
#print axioms MA.Remedies64.lifeAmount
#print axioms MA.Remedies64.cardDelay
#print axioms MA.Remedies64.selfHelp
#print axioms MA.Remedies64.schoolRefund
#print axioms MA.Remedies64.earlyPay
#print axioms MA.Remedies64.boatRate
#print axioms MA.Remedies64.portLien
#print axioms MA.Remedies64.shipRecourse
#print axioms MA.Remedies64.storageTerms
#print axioms MA.Remedies64.ownerBalance
#print axioms MA.Remedies64.millSale
#print axioms MA.Remedies64.repairReceipt
#print axioms MA.Remedies64.molderDefect
#print axioms MA.Remedies64.baileeBond
#print axioms MA.Remedies64.bailmentPriority
#print axioms MA.Remedies64.goodsProcess
#print axioms MA.Remedies64.crashStorage
#print axioms MA.Remedies64.cropsRecording
#print axioms MA.Remedies64.attachmentScope
#print axioms MA.Remedies64.preservedSuit
#print axioms MA.Remedies64.priorFunds
#print axioms MA.Remedies64.goodsReturn
#print axioms MA.Remedies64.arbitrationForum
#print axioms MA.Remedies64.initialVenue
#print axioms MA.Remedies64.failedMethod
#print axioms MA.Remedies64.panelVotes
#print axioms MA.Remedies64.noticeCounsel
#print axioms MA.Remedies64.evidenceRoutes
#print axioms MA.Remedies64.awardTiming
#print axioms MA.Remedies64.judgmentAppeal
#print axioms MA.Remedies64.feeBuckets
#print axioms MA.Remedies64.landDeclaration
#print axioms MA.Remedies64.agencyPractice
#print axioms MA.Remedies64.reviewAndCosts
