import Std
namespace MA.Estate62


--@ 40366 | 两年发现期限仍开而非施诈者五年上限已过的精确条件 | 因程序欺诈受损，对照实施者与非善意购买获益者，排除生前欺诈，整年同日无停表
theorem fraudLimit (discover file : Nat) :
    let author := discover ≤ file ∧ file ≤ discover + 2
    let recipient := author ∧ file ≤ 5
    (author ∧ ¬recipient ↔ 5 < file ∧ file ≤ discover+2 ∧ discover ≤ file) ∧ ((∃ f : Nat, discover ≤ f ∧ f ≤ discover+2 ∧ 5 < f) ↔ 3 < discover) := by
  dsimp only
  constructor
  · omega
  constructor
  · rintro ⟨f, hf⟩; omega
  · intro h; exact ⟨discover + 2, by omega⟩

--@ 40367 | 无音讯满五年且勤查无解释才起死亡推定，较早日期证据只改时点 | 无其他证明或证书且持续失踪，日历周年
theorem presumedEnd (years : Nat) (silent unexplained earlier : Bool) :
    let presume := years ≥ 5 ∧ silent = true ∧ unexplained = true
    let endDate := presume ∧ earlier = false
    presume ∧ ¬endDate ↔ earlier = true ∧ silent = true ∧ unexplained = true ∧ 5 ≤ years := by
  dsimp only
  grind

--@ 40368 40380 | 仅遗嘱性一般指定权经许可可代同意，却不满足现时权力拘束路径 | 正式信托程序，两共有人均被命令约束且欲批准账目，利益全受制，无撤销权及其他代表
theorem allHolders (first second present permission : Bool) :
    let assent := first = true ∧ second = true ∧ (present = true ∨ permission = true)
    let bind := first = true ∧ second = true ∧ present = true
    assent ∧ ¬bind ↔ first = true ∧ second = true ∧ present = false ∧ permission = true := by
  dsimp only
  grind

--@ 40372 40378 | 未成年监护并行管辖不自动导入通常的十四日送达路径 | 地区或少年法院另有进行中程序，排除成年人，仅比规则来源
theorem minorVenue (lead : Nat) (child pending : Bool) :
    let localCourt := child = true ∧ pending = true
    let ordinary := lead ≥ 14
    ((localCourt ∧ ¬ordinary) ↔ child = true ∧ pending = true ∧ lead < 14) ∧ (child = false → ¬localCourt) := by
  dsimp only
  grind

--@ 40378 40377 | 按时书面出庭仍不足，反对宣誓书届期和具体事实独立，拟制宣誓不补实体遗漏 | 普通正式程序，返期当日以午夜起分钟，书面已入卷，无特别规则
theorem opposition (minute days : Nat) (facts : Bool) :
    let timely := minute < 600 ∧ days ≤ 30 ∧ facts = true
    (minute < 600 ∧ ¬timely ↔ minute < 600 ∧ (days > 30 ∨ facts = false)) ∧ (minute = 600 → ¬timely) := by
  dsimp only
  grind

--@ 40379 40380 40381 | 一般监护代理可拘束却仍须双通知并加任特别代理的交集 | 受保护未成年继承人，已有监护人，无其他人代表，以同一监护人为申请人，不自动认定利益冲突，§404(d)优先
theorem minorProtection (conservator conflict applicant signed : Bool) :
    let bind := conservator = false ∧ conflict = false
    let extra := conservator = false ∧ applicant = true
    let onlyWaiver := signed = true ∧ False
    ((bind ∧ extra ∧ ¬onlyWaiver) ↔ conservator = false ∧ conflict = false ∧ applicant = true) ∧ (conservator = true → ¬extra) := by
  dsimp only
  grind

--@ 40392 40393 40459 | 遗孀符合其他无遗嘱条件时，两级外国籍筛选各会造成漏判，旧寡妇产亦无额外份额 | 仅测资格，除住所冲突、特别法及其他失权，不计份额
theorem alienSpouse (qualified alienSelf alienLink : Bool) :
    let legacyFilter := qualified = true ∧ alienSelf = false ∧ alienLink = false
    let bothPaths := qualified = true ∨ False
    bothPaths ∧ ¬legacyFilter ↔ qualified = true ∧ (alienSelf = true ∨ alienLink = true) := by
  dsimp only
  grind

--@ 40370 40431 40436 40440 | 合格亲属的指定受益账户在换为家庭类别时丧失本项替代规则，却不据此推定返还转让人 | 无相反意旨，比较普通具名与仅以family为类别，非联邦计划，不排除其他解释
theorem classGift (kin predecease posterity family : Bool) :
    let named := kin = true ∧ predecease = true ∧ posterity = true
    let eligible := named ∧ family = false
    (named ∧ ¬eligible ↔ family = true ∧ kin = true ∧ predecease = true ∧ posterity = true) ∧ (family = true → ¬eligible) := by
  dsimp only
  grind

--@ 40436 | 同一笔替代请求，通知前付款只释放付款方，通知后缴法院才能循此解除 | 对无权无偿受领人，排除其他免责，比较直接支付与收到合规通知后交法院的独立路线
theorem substituteNotice (payment received : Nat) (courtDeposit : Bool) :
    let clear := (payment < received ∧ courtDeposit = false) ∨ (received < payment ∧ courtDeposit = true)
    (payment ≠ received → (clear ↔ (courtDeposit = true ↔ received < payment))) ∧ (courtDeposit = false → (clear ↔ payment < received)) := by
  dsimp only
  grind


--@ 40436 40437 | 具名受益人在被继承人死后但信托分配时已死亡，只触发未来利益的替代路径 | 合格亲属留有生存后代，文书沉默，无类别赠与，受益人存活定义按超过界日
theorem futureDate (death distribution beneficiary : Nat) :
    let account := beneficiary ≤ death
    let trust := beneficiary ≤ distribution
    (trust ∧ ¬account ↔ death < beneficiary ∧ beneficiary ≤ distribution) ∧ (distribution = death → (trust ↔ account)) := by
  dsimp only
  grind

--@ 40442 40444 | 普通存活共有人不得拒受自身出资对应部分，杀人致分割则存活取得路径消失 | 假设只有两人、全额按出资分配，无§801(h)阻却且按时有效，限存活新增份额
theorem disclaimJoint (own other amount : Nat) (severed : Bool) :
    let right := if severed = true then 0 else (own+other)-own
    ((0 < amount ∧ amount ≤ right) ↔ severed = false ∧ 0 < amount ∧ amount ≤ other) ∧ (0 < own → right < own+other) := by
  dsimp only
  grind

--@ 40369 40444 | 终局定罪路径与未定罪时民事申请路径互斥，未定罪仍可失去无遗嘱份额 | 限故意重罪杀人，优势证明为法院判断，未穷尽上诉的定罪不作结果预测
theorem killer (convicted exhausted petition preponderates : Bool) :
    let conclusive := convicted = true ∧ exhausted = true
    let finding := convicted = false ∧ petition = true ∧ preponderates = true
    let forfeits := conclusive ∨ finding
    (¬(conclusive ∧ finding)) ∧ (forfeits ∧ ¬conclusive ↔ convicted = false ∧ petition = true ∧ preponderates = true) := by
  dsimp only
  grind

--@ 40411 40444 40445 | 复婚后撤销效果改变当且仅当原处分单因离婚而受阻 | 遗嘱明确婚前可单方撤销赠与，离婚含法定撤销婚姻，保留例外合并为一，排除§301，杀害指之后的独立失权
theorem revival (divorce saved killer : Bool) :
    let lostBefore := killer = true ∨ (divorce = true ∧ saved = false)
    let lostAfter := killer = true
    ((lostBefore ↔ lostAfter) ↔ divorce = false ∨ saved = true ∨ killer = true) ∧ (lostAfter → lostBefore) := by
  dsimp only
  grind

--@ 40445 | 只有与离婚当事人仍有亲属关系才阻断该前配偶亲属路径，单纯分居不足 | 限前配偶亲属非配偶本人，事前文书，排除条文例外及其他撤销
theorem kinAfter (statusEnded stillRelated cancel : Bool) :
    let affected := statusEnded = true ∧ stillRelated = false ∧ cancel = true
    (statusEnded = true ∧ cancel = true ∧ ¬affected ↔ statusEnded = true ∧ cancel = true ∧ stillRelated = true) ∧ (statusEnded = false → ¬affected) := by
  dsimp only
  grind

--@ 40420 40378 40491 | 形式上及时反对不排除触发遗嘱中有效制裁，未及时也不自动免除 | 利害人已提出争讼，条款明确覆盖另行撤销非正式裁定程序，设按期出庭，无其他抗辩
theorem contestCost (days : Nat) (specific attack clause : Bool) :
    let timely := days ≤ 30 ∧ specific = true
    let penalty := attack = true ∧ clause = true
    ((penalty ∧ ¬timely) ↔ attack = true ∧ clause = true ∧ (days > 30 ∨ specific = false)) ∧ (days = 30 → specific = true → attack = true → clause = true → timely ∧ penalty) := by
  dsimp only
  grind

--@ 40371 40373 40475 | 仅由同一债权联系两个县时，有无票据掉换适格首诉县，先受理不避免中止移送 | 外州住所，普通自然人债务人在甲，票据若有在乙，两个适格州内财产联系择一，甲先受理，乙为后案
theorem debtVenue (paper fiduciary : Bool) :
    let inA := paper = false
    let inB := paper = true
    let territorial := inA ∨ inB ∨ fiduciary = true
    ((territorial ∧ ¬inA) ↔ inB) ∧ ¬(inA ∧ inB) := by
  dsimp only
  grind

--@ 40373 40475 40479 | 无转移时本县通常独占，近亲任用例外使邻县路径新增，文书仍回本县 | 法官申请为父母遗产代理，住所同县，区分裁量与必要回传
theorem adjoiningJudge (adjacent kin transfer appointed : Bool) :
    let alt := adjacent = true ∧ kin = true
    let possible := transfer = true ∨ alt
    ((possible ∧ transfer = false) ↔ adjacent = true ∧ kin = true ∧ transfer = false) ∧ (alt ∧ appointed = true → possible) := by
  dsimp only
  grind

--@ 40476 40498 | 州外先案可要求本地中止等而不满足遗嘱终局认定的全体通知标准 | 州际住所争端，外案经通知同时待审，后有确定裁判，住所认定和全体抗辩机会另给
theorem foreignFinding (inState foreignCase : Nat) (everyone domicile : Bool) :
    let stayOrAmend := ¬inState < foreignCase
    let recognize := everyone = true ∧ domicile = true
    (stayOrAmend ∧ ¬recognize ↔ foreignCase ≤ inState ∧ (everyone = false ∨ domicile = false)) ∧ (foreignCase < inState → stayOrAmend) := by
  dsimp only
  grind

--@ 40375 40463 40465 40488 | 利害人非正式任用被依法拒收后可另走正式，不能把本案结束当既判 | 仅普通非监督事宜，代理官员获书面入档授权，正式程序无独立阻却
theorem decline (interested designated declined formalBar : Bool) :
    let closed := interested = true ∧ designated = true ∧ declined = true
    let fresh := interested = true ∧ formalBar = false
    ((closed ∧ ¬fresh) ↔ interested = true ∧ designated = true ∧ declined = true ∧ formalBar = true) ∧ (closed → formalBar = false → fresh) := by
  dsimp only
  grind

--@ 40378 40464 40493 | 已知者合规邮寄可独立受拘束，未知住址者另需公告，不因前者已通知而消除 | 正式州内财产，分别仅用指定方式，有效内容，通常日历，无特别命令
theorem noticeScope (mail publish : Nat) :
    let bound := 14 ≤ mail
    let allNotified := bound ∧ 7 ≤ publish
    (bound ∧ ¬allNotified ↔ 14 ≤ mail ∧ publish < 7) ∧ (mail = publish → bound → allNotified) := by
  dsimp only
  grind

--@ 40468 40469 | 法院认为善意公允并未替代未成年受益人之父母加入，外部债权保留 | 已通知并具备其他执行前提，未成年仅由父母代表，另涉不许转让利益，限和解约束范围
theorem compromise (fair goodFaith parents creditorParty : Bool) :
    let minor := fair = true ∧ goodFaith = true ∧ parents = true
    let retained := creditorParty = false
    ((fair = true ∧ goodFaith = true ∧ ¬minor) ↔ fair = true ∧ goodFaith = true ∧ parents = false) ∧ (minor ∧ retained ↔ parents = true ∧ creditorParty = false ∧ fair = true ∧ goodFaith = true) := by
  dsimp only
  grind

--@ 40470 | 全部在外及全体同意才可能获准移交，未证付款时尚欠解除责任条件 | 本州准许遗嘱所设信托，适当申请和对方法律保障等均满足
theorem outbound (inState dissent : Nat) (proved : Bool) :
    let permit := inState = 0 ∧ dissent = 0
    let release := permit ∧ proved = true
    (permit ∧ ¬release ↔ inState+dissent = 0 ∧ proved = false) ∧ (inState > 0 → ¬permit) := by
  dsimp only
  grind

--@ 40477 40504 | 正式任用异议中，费用及豁免之后虽有正余额却不足付普通债权的裁量窗口 | 仅债权人请求绕开通常先后，不含其他任用例外，法院认定的预计额
theorem creditorChoice (estate baseline unsecured : Nat) (petition : Bool) :
    let discretion := petition = true ∧ baseline < estate ∧ estate < baseline+unsecured
    (discretion ↔ petition = true ∧ 0 < estate-baseline ∧ estate-baseline < unsecured) ∧ (unsecured ≤ 1 → ¬discretion) := by
  dsimp only
  grind

--@ 40480 40482 40484 40492 | 缺原件只附遗失说明不能满足非正式原件门槛，正式内容替代也不消灭共同声明要求 | 遗嘱原始认证，无外州核证副本，已说明原件去向，核医学救助寄送声明及三年或迟延授权，仅必要项
theorem missingWill (elapsed : Nat) (notified late original recited : Bool) :
    let common := notified = true ∧ (elapsed ≤ 3 ∨ late = true)
    let informal := common ∧ original = true
    let formal := common ∧ (original = true ∨ recited = true)
    ((formal ∧ ¬informal) ↔ notified = true ∧ (elapsed ≤ 3 ∨ late = true) ∧ original = false ∧ recited = true) ∧ (informal → formal) := by
  dsimp only
  grind

--@ 40485 40487 | 普通任用的遗嘱认证及事前通知均满足，也可逾越事后三十日公告上限 | 已有优先权，遗嘱相关，七日前送达按至少解，无特别命令
theorem informalTwoClocks (lead lag : Nat) (probated special : Bool) :
    let before := lead ≥ 7 ∧ (probated = true ∨ special = true)
    let both := before ∧ lag ≤ 30
    (before ∧ ¬both ↔ lead ≥ 7 ∧ (probated = true ∨ special = true) ∧ lag > 30) ∧ (probated = false → before → special = true) := by
  dsimp only
  grind

--@ 40491 40504 | 分配暂停与一般管理暂停有不同例外，申请确认原任不替代保存财产例外 | 收到两种程序通知，从各条单独判断，未推实际权限冲突
theorem restrain (confirmation preservation courtPermit : Bool) :
    let stopDistribute := confirmation = false
    let stopAct := preservation = false ∧ courtPermit = false
    (stopDistribute ∧ ¬stopAct ↔ confirmation = false ∧ (preservation = true ∨ courtPermit = true)) ∧ (stopAct ∧ ¬stopDistribute ↔ confirmation = true ∧ preservation = false ∧ courtPermit = false) := by
  dsimp only
  grind

--@ 40407 40495 40496 | 非争讼一人宣誓足够，争议中不能替代所需的本州见证人证言；事后自证另看附证书 | 涉必要证明，见证人均合格在州可作证，签署宣誓合法，单人宣誓已有，另验完整自证附件及欺诈
theorem affidavit (oral : Nat) (fullAttachment fraud : Bool) :
    let presumed := fullAttachment = true ∧ fraud = false
    let shortfall := fullAttachment = false ∧ oral < 1
    (shortfall ↔ fullAttachment = false ∧ oral = 0) ∧ (¬presumed ∧ ¬shortfall ∧ oral = 0 ↔ fullAttachment = true ∧ fraud = true ∧ oral = 0) := by
  dsimp only
  grind

--@ 40500 40501 | 两份可并立文书仍可能部分无遗嘱，所需处分与执行人说明并存 | 已证明死亡并满足正式程序其他条件，均有效均获认证时考察命令内容，均提名执行人
theorem twoWills (express entire intestate bothGranted : Bool) :
    let canBoth := express = false ∧ entire = false
    let specify := canBoth ∧ bothGranted = true
    let notePartial := intestate = true ∧ specify
    ((specify ∧ ¬notePartial) ↔ express = false ∧ entire = false ∧ bothGranted = true ∧ intestate = false) ∧ (express = true → ¬canBoth) := by
  dsimp only
  grind

--@ 40500 40502 40503 | 最终令后另遗嘱撤销申请取三项严格较早界，独立正当理由另受可上诉时间限制 | 已任用，结案陈述，另遗嘱原先不知，按月同日，其他理由另证
theorem vacate (file closed longStop : Nat) (orderAppealable cause : Bool) :
    let newWill := file < closed+6 ∧ file < longStop ∧ file < 12
    let other := orderAppealable = true ∧ cause = true
    ((newWill ∧ ¬other) ↔ file < min (closed+6) (min longStop 12) ∧ (orderAppealable = false ∨ cause = false)) ∧ ((closed+6 < 12) ↔ closed < 6) := by
  dsimp only
  cases orderAppealable <;> cases cause <;> simp <;> omega


--@ 40499 40367 | 死亡证书只构成初步证据，与最终认定死亡的组合有四种 | 法院亦可采其他证据，地、时及其他程序无争，否认含驳回或准修正
theorem deathEvidence (certificate rebutted independent : Bool) :
    let proved := (certificate = true ∧ rebutted = false) ∨ independent = true
    ((certificate = true ∧ ¬proved) ↔ certificate = true ∧ rebutted = true ∧ independent = false) ∧ ((certificate = false ∧ proved) ↔ certificate = false ∧ independent = true) := by
  dsimp only
  grind

--@ 40511 40515 | 本人和保证人均已同意管辖，同地址普通邮寄仍不足保证人通知 | 门类仅普通与挂号二选，不以挂号必不属普通邮件作事实判断，任命法院受理，保证人列名、批准担保无特别条款
theorem bondNotice (accepted signed ordinary specialMail : Bool) :
    let power := accepted = true ∧ signed = true
    let targetA := accepted = true ∧ ordinary = true
    let targetB := signed = true ∧ specialMail = true
    power ∧ targetA ∧ ¬targetB ↔ accepted = true ∧ signed = true ∧ ordinary = true ∧ specialMail = false := by
  dsimp only
  grind

--@ 40530 40531 40576 | 迅速分配一般义务不消灭两种独立限制，知有正式挑战与无担保豁免且担心弱者权益分开 | 同一混合遗产的表面无遗嘱财产和另付受托人财产，非监督，已申请待裁，无其他限制
theorem distDelay (challenge waived risk : Bool) :
    let authority := challenge = false
    let canHold := waived = false ∧ risk = true
    ((authority ∧ canHold) ↔ challenge = false ∧ waived = false ∧ risk = true) ∧ (¬authority ∧ ¬canHold ↔ challenge = true ∧ (waived = true ∨ risk = false)) := by
  dsimp only
  grind

--@ 40537 | 因可撤销转让追索时，未担保债缺口与扣优先后净值孰低 | 限代表专属追索，其他财产先计净额，费用另计
theorem recovered (asset liens debt available : Nat) :
    let recover := min (asset-liens) (debt-available)
    (recover > 0 ↔ liens < asset ∧ available < debt) ∧ (recover + available ≥ debt ↔ debt + liens ≤ asset+available ∨ debt ≤ available) := by
  dsimp only
  omega

--@ 40542 | 不附担保的买方票据不满足直接交契列举途径，但可另考察托管 | 正常代表合理履行有效卖地合同，无文书或法院限制，优先次序满足，托管指令合规
theorem performSale (specialRep cash secured escrow : Bool) :
    let direct := specialRep = false ∧ (cash = true ∨ secured = true)
    let indirect := specialRep = false ∧ escrow = true
    (indirect ∧ ¬direct ↔ specialRep = false ∧ cash = false ∧ secured = false ∧ escrow = true) ∧ (specialRep = true → ¬direct ∧ ¬indirect) := by
  dsimp only
  grind

--@ 40578 | 同住近亲年限额对代理人并非替代门槛，已知监护在审另阻断 | 成年无能力继承人，无相反遗嘱，不含法院放宽，同年两笔现金，按(b)末句限制(c)读法
theorem familyReceipt (first nextAmount : Nat) (pending powerOfAttorney : Bool) :
    let family := pending = false ∧ first+nextAmount ≤ 10000
    let agent := pending = false ∧ powerOfAttorney = true
    (agent ∧ ¬family ↔ pending = false ∧ powerOfAttorney = true ∧ 10000 < first+nextAmount) ∧ (first ≤ 10000 → nextAmount ≤ 10000 → pending = false → (¬family ↔ 10000 < first+nextAmount)) := by
  dsimp only
  grind

--@ 40582 40583 40584 | 六十日经过后仍受住处加期或居民债权人禁付通知，允许给付与善意免责分列 | 外州住所代表，权证与声明、无本地案、若需已备案及副送，整日及整月经过
theorem foreignDelivery (days months : Nat) (localNexus stopNotice goodFaith : Bool) :
    let route := days > 60 ∧ (localNexus = false ∨ months ≥ 1) ∧ stopNotice = false
    let release := route ∧ goodFaith = true
    ((60 < days ∧ ¬release) ↔ days > 60 ∧ ((localNexus = true ∧ months = 0) ∨ stopNotice = true ∨ goodFaith = false)) ∧ (release → route) := by
  dsimp only
  grind

--@ 40581 40585 40586 40587 | 外地备案取得本地动产权能不会取得本地身份，后提本地管理申请即阻断一般权能 | 限住所地任命，适格县认证与担保文件完整，无本地任命，法院保全须另许
theorem powerNotOffice (filed laterPetition order : Bool) :
    let usual := filed = true ∧ laterPetition = false
    let preserve := usual ∨ (filed = true ∧ laterPetition = true ∧ order = true)
    let inOffice := False
    ((preserve ∧ ¬usual ∧ ¬inOffice) ↔ filed = true ∧ laterPetition = true ∧ order = true) ∧ (usual → ¬inOffice) := by
  dsimp only
  grind

--@ 40587 40588 40593 | 外州遗产的本州继任代表继受既生义务与既判拘束，第三人另依实际知情前变更地位获保护 | 限本地代表已任、原代表行权发生有效义务且有判决的条件，外州判决有效可执行
theorem successor (rely informed : Nat) (accrued judgment changed : Bool) :
    let both := accrued = true ∧ judgment = true
    let protectedParty := changed = true ∧ rely < informed
    ((both ∧ ¬protectedParty) ↔ accrued = true ∧ judgment = true ∧ (changed = false ∨ informed ≤ rely)) ∧ (rely = informed → ¬protectedParty) := by
  dsimp only
  grind

--@ 40589 40590 | 单纯收取的财产额限制何时改变管辖覆盖，备案或死者原可受完整管辖会消除差异 | 无其他行为，本案范围若可依原管辖即覆盖全请求，外地代表
theorem jurisdictionCap (claim collected : Nat) (filed prior : Bool) :
    let anyRoute := filed = true ∨ prior = true ∨ claim ≤ collected
    ((anyRoute ∧ collected < claim) ↔ (filed = true ∨ prior = true) ∧ collected < claim) ∧ (¬anyRoute ↔ filed = false ∧ prior = false ∧ collected < claim) := by
  dsimp only
  grind

--@ 40591 40592 | 普通信件仅在挂号等不可用时进入外地代表诉讼及和解路径，仍须至少三十日答复 | 州内财产权，已列当事人，无本地管理，普通或本人签收合规挂号两途，不含其他送达
theorem foreignService (days : Nat) (registered possible ordinary : Bool) :
    let served := registered = true ∨ (possible = false ∧ ordinary = true)
    let compliant := served ∧ 30 ≤ days
    ((compliant ∧ registered = false) ↔ registered = false ∧ possible = false ∧ ordinary = true ∧ 30 ≤ days) ∧ (served ∧ ¬compliant ↔ served ∧ days < 30) := by
  dsimp only
  grind


--@ 40668 40669 40689 | 外国作为州可适用移转却不含登记；旧案仍适用移转而非第二部分 | 成年跨国案件且法院已采选择，比较适用范围，不论实体移转许可
theorem countryTransition (age year : Nat) (treated : Bool) :
    let move := age ≥ 18 ∧ treated = true
    let power := move ∧ year ≥ 2015
    (move ∧ ¬power ↔ age ≥ 18 ∧ treated = true ∧ year < 2015) ∧ (year ≥ 2015 → (power ↔ move)) := by
  dsimp only
  grind

--@ 40670 40671 40672 | 外州在审案请求取证仅授辅助权，事涉排期可免记录；技术副本不得独以最佳证据排除 | 有效协作请求及州间通信，比较实质取证与排期，其他排除理由仅作可能
theorem interstateEvidence (pending schedule digital otherGround : Bool) :
    let help := pending = true
    let mustRecord := schedule = false
    let bestAloneBlocked := digital = true ∧ otherGround = false
    ((help ∧ ¬mustRecord ∧ bestAloneBlocked) ↔ pending = true ∧ schedule = true ∧ digital = true ∧ otherGround = false) ∧ (mustRecord → schedule = false) := by
  dsimp only
  grind

--@ 40673 40674 40675 | 六月主州回溯补位只在无立即主州时增加第一项管辖 | 限成年，已折入临时离开，较早连续区间终点在前六月内，排除其他管辖事由
theorem homeFallback (current former : Nat) (elsewhere : Bool) :
    let instant := current ≥ 6
    let extended := instant ∨ (elsewhere = false ∧ ¬instant ∧ former ≥ 6)
    ((instant ↔ extended) ↔ current ≥ 6 ∨ elsewhere = true ∨ former < 6) ∧ (extended ∧ ¬instant ↔ elsewhere = false ∧ current < 6 ∧ former ≥ 6) := by
  dsimp only
  cases elsewhere <;> simp <;> omega

--@ 40673 40675 40678 | 在外有主州且未退让，缺实质证据不能单凭在场进入重要联系州候补，后发异议改变结果的充要条件 | 另有实质联系，未有其他在审，本州衡量偏好和受虐保护等后独立认定法院适当性
theorem connection (evidence filedLater objection appropriate : Bool) :
    let early := evidence = true ∧ appropriate = true
    let late := evidence = true ∧ filedLater = false ∧ objection = false ∧ appropriate = true
    (early ∧ ¬late ↔ evidence = true ∧ appropriate = true ∧ (filedLater = true ∨ objection = true)) ∧ (filedLater = false → ((early ↔ late) ↔ evidence = false ∨ appropriate = false ∨ objection = false)) := by
  dsimp only
  grind

--@ 40673 40676 40677 | 无权且愿代行者时紧急初任超过九十日需非常情况及确定终期，他州请求仍须驳回 | 限在麻且实质危险、普通管辖皆无、无续展，主州另在，比较届满前亦受特别条款
theorem emergencyEnd (term today : Nat) (alternative extraordinary fixedDate homeDemand : Bool) :
    let initial := alternative = false ∧ (term ≤ 90 ∨ (extraordinary = true ∧ fixedDate = true))
    let openTerm := initial ∧ today < term
    let mayRemain := openTerm ∧ homeDemand = false
    ((openTerm ∧ ¬mayRemain) ↔ openTerm ∧ homeDemand = true) ∧ (90 < term → (mayRemain ↔ alternative = false ∧ extraordinary = true ∧ fixedDate = true ∧ today < term ∧ homeDemand = false)) := by
  dsimp only
  grind

--@ 40678 40679 | 适当法院理由退让后须驳回或中止，不能单因退让向政府当事人课费用 | 已取得管辖且法院已依§206退让，另测请求管辖方不正行为及授权，不含其他权源
theorem declineCosts (dismiss stay misconduct government law : Bool) :
    let proper := dismiss = true ∨ stay = true
    let assess := misconduct = true ∧ (government = false ∨ law = true)
    (proper ∧ ¬assess ↔ (dismiss = true ∨ stay = true) ∧ (misconduct = false ∨ (government = true ∧ law = false))) ∧ (government = true → law = false → ¬assess) := by
  dsimp only
  grind

--@ 40680 40683 | 通常外主州申请与移入通知集合的差异仅在本州集合外，一人一项，同样适用本州方式 | 在州内提交，他州移入与外主州并非必然同一州，对给定收件人比较
theorem noticeUnion (ma home sending : Bool) :
    let original := ma = true ∨ home = true
    let transfer := ma = true ∨ sending = true
    ((original ↔ transfer) ↔ ma = true ∨ (home = true ↔ sending = true)) ∧ (transfer ∧ ¬original ↔ ma = false ∧ home = false ∧ sending = true) := by
  dsimp only
  grind

--@ 40681 | 无本州管辖须中止通信，进一步驳回还需外州管辖且不认为本州更适当 | 排紧急和限本地财产阶段，双案均未撤，时点在发令前
theorem parallelForum (ma other preferred : Bool) :
    let pause := ma = false
    let dismiss := pause ∧ other = true ∧ preferred = false
    (pause ∧ ¬dismiss ↔ ma = false ∧ (other = false ∨ preferred = true)) ∧ (dismiss → pause) := by
  dsimp only
  grind

--@ 40682 40683 | 仅凭重要联系足以补足财产移出的一项要求却不补人身移出；接收另有资格和审查期限 | 假设两地对称采用同文，照护及财产安排充分，对方愿接收，未证有害，无变更命令
theorem transferDelta (review : Nat) (presenceOrMove connection eligible : Bool) :
    let person := presenceOrMove = true
    let propertyOk := presenceOrMove = true ∨ connection = true
    let bothEnds := propertyOk ∧ eligible = true ∧ review ≤ 90
    ((bothEnds ∧ ¬person) ↔ presenceOrMove = false ∧ connection = true ∧ eligible = true ∧ review ≤ 90) ∧ (90 < review → ¬bothEnds) := by
  dsimp only
  grind

--@ 40684 40685 40686 | 同一分庭登记监护与财产令的差集由本地在审种类和地理联系共同决定，不能行使本州禁止的权力 | 已通知原法院，证书和文件合规，两令均授权同一程序行为，外州当事人条件满足
theorem registerPowers (pendingGuardian pendingProperty originalVenue assets prohibited : Bool) :
    let guardian := pendingGuardian = false ∧ originalVenue = true ∧ prohibited = false
    let estate := pendingProperty = false ∧ assets = true ∧ prohibited = false
    ((guardian ∧ ¬estate) ↔ pendingGuardian = false ∧ originalVenue = true ∧ prohibited = false ∧ (pendingProperty = true ∨ assets = false)) ∧ (prohibited = true → (guardian ↔ estate)) := by
  dsimp only
  grind

--@ 40690 40702 | 原文援引与后文独立意义为替代条件，错当同时条件只遗漏单独满足的一类 | 另纸指定的有效非遗嘱合同，原登记证券合同效力另由专条给出，不以另纸当然改变登记
theorem laterWriting (reference independent contract : Bool) :
    let general := reference = true ∨ independent = true
    let narrow := reference = true ∧ independent = true
    let actual := general ∨ contract = true
    let wrong := narrow ∨ contract = true
    ((actual ↔ wrong) ↔ contract = true ∨ (reference = true ↔ independent = true)) ∧ (actual ∧ ¬wrong ↔ contract = false ∧ ¬(reference = true ↔ independent = true)) := by
  dsimp only
  grind

--@ 40694 40695 40697 40698 | 已宣未记股息仍在账户范围，两人按份共有不能靠POD位置正确取得资格 | 仅申报文字位置的列举方式，登记自然人，受益指定在最后死亡
theorem eligibleTOD (count : Nat) (survival positioned allDeath : Bool) :
    let endorsed := positioned = true ∧ allDeath = true
    let form := (count = 1 ∨ (count ≥ 2 ∧ survival = true)) ∧ endorsed
    ((endorsed ∧ count ≥ 2 ∧ ¬form) ↔ positioned = true ∧ allDeath = true ∧ count ≥ 2 ∧ survival = false) ∧ (form → count > 0) := by
  dsimp only
  grind

--@ 40696 40701 | 合同授权推定与登记机构愿否接受分立；遗漏住所州连接点会误判直接授权 | 其他连接点归并为一，均无类似法时假设管辖地并无类似法，推定不等于实现
theorem offerPresumption (other address accepted : Bool) :
    let direct := other = true ∨ address = true
    let presumed := ¬direct
    ((direct ∧ other = false ∧ accepted = false) ↔ other = false ∧ address = true ∧ accepted = false) ∧ (presumed ∧ accepted = true ↔ other = false ∧ address = false ∧ accepted = true) := by
  dsimp only
  grind

--@ 40699 40700 | 最后一人死亡前须所有生存所有人同意变更，死亡后多数生存受益人反按份共有 | 限存活者中表态人数，不计受益人意见，登记有效，未分割无替代，剩余为零时均已死亡
theorem unanimousChange (living yes takers : Nat) :
    let change := living > 0 ∧ yes = living
    let common := living = 0 ∧ takers > 1
    ¬(change ∧ common) ∧ (yes ≤ living → (0 < yes ∧ ¬change ↔ 0 < yes ∧ yes < living)) := by
  dsimp only
  grind

--@ 40700 40701 40703 | 死亡证明和登记条件充分仍可因事先书面异议而失机构免责 | 转登记已作，生存受益人，假设善意依赖其余资料，不涉及权属争议，通知与登记先后可分
theorem entityShield (objection reregister : Nat) (proof conditions written : Bool) :
    let eligible := proof = true ∧ conditions = true
    let shield := eligible ∧ ¬(written = true ∧ objection < reregister)
    (eligible ∧ ¬shield ↔ proof = true ∧ conditions = true ∧ written = true ∧ objection < reregister) ∧ (written = false → (shield ↔ eligible)) := by
  dsimp only
  grind

--@ 40703 40700 40436 | 非祖系近亲且先死的具名受益人有后代，新增LDPS能改变末位归遗产的结果 | 唯一所有人和受益人，无其他替代，后代依住所法确定，假设§706适用且与选择无冲突，不计算内部份额
theorem substituteLDPS (descendants kin ldps : Bool) :
    let estate := ¬(descendants = true ∧ kin = true)
    let revised := ¬(descendants = true ∧ kin = true) ∧ ¬(descendants = true ∧ ldps = true)
    ((estate ↔ revised) ↔ descendants = false ∨ kin = true ∨ ldps = false) ∧ (estate ∧ ¬revised ↔ descendants = true ∧ kin = false ∧ ldps = true) := by
  dsimp only
  grind

--@ 40704 40694 | 债权或法定津贴书面要求之一可开一年内追索，未入账股息恰在净缺口未填平时提高上限 | 唯一受益人全收，证券与股息均归死者，无其他追偿，月同日
theorem accounting (cash dividend shortfall month : Nat) (claim allowance : Bool) :
    let proceed := month ≤ 12 ∧ (claim = true ∨ allowance = true)
    let old := if proceed then min cash shortfall else 0
    let full := if proceed then min (cash+dividend) shortfall else 0
    (old < full ↔ month ≤ 12 ∧ (claim = true ∨ allowance = true) ∧ 0 < dividend ∧ cash < shortfall) := by
  dsimp only
  split <;> grind

--@ 40717 40719 | 两受托人均接受后撤销只需送达其一，免除特定受托人须交给本人 | 书面签字、转让人行为能力足，比较替代行为，非同时生效
theorem custodialTwo (accepted deliveryA deliveryB : Bool) :
    let revoke := accepted = true ∧ (deliveryA = true ∨ deliveryB = true)
    let removeA := accepted = true ∧ deliveryA = true
    (revoke ∧ ¬removeA ↔ accepted = true ∧ deliveryA = false ∧ deliveryB = true) ∧ (removeA → revoke) := by
  dsimp only
  grind

--@ 40718 40719 | 仅推定继承人指定而未获接受不能填补空位，死亡后的余额返遗产与向代表报账均保留 | 生前唯一空位、无前序选择，已承接者跨死亡仍任职，按完整年度计最低频次
theorem custodialEnd (years accounts balance : Nat) (accepted : Bool) :
    let late := accepted = true ∧ accounts < years
    let deliver := accepted = true ∧ 0 < balance
    ((late ∧ ¬deliver) ↔ accepted = true ∧ accounts < years ∧ balance = 0) ∧ (accepted = true → years > 0 → accounts = 0 → late) := by
  dsimp only
  grind


--@ 41007 41022 41080 | 受托人接受后违反义务的不作为可构成违信，预防救济并不要求已经违反 | 固定所涉作为义务应为且向该受益人负担，仅问可用救济
theorem nonfeasance (accepted omitted threatened : Bool) :
    let past := accepted = true ∧ omitted = true
    let remedy := past ∨ (accepted = true ∧ threatened = true)
    (remedy ∧ ¬past ↔ accepted = true ∧ omitted = false ∧ threatened = true) ∧ (past → remedy) := by
  dsimp only
  grind

--@ 41011 | 充分披露的终局账目收讫使六个月界独立于知情三年界，五年替代只在前二款不适用时考虑 | 按月同日，无此前阻断或停表，比较均可适用的前二时限，第三款另给首事件
theorem claimWindows (file receipt knowledge firstEvent : Nat) :
    let account := file ≤ receipt+6
    let discovery := file ≤ knowledge+36
    let fallback := file ≤ firstEvent+60
    ((account ∧ discovery) ↔ file ≤ min (receipt+6) (knowledge+36)) ∧ (account ∧ ¬discovery ↔ knowledge+36 < file ∧ file ≤ receipt+6) ∧ (fallback ∧ ¬account ↔ receipt+6 < file ∧ file ≤ firstEvent+60) := by
  dsimp only
  omega

--@ 41012 41013 41023 | 受托人按文书行事和不知身份变动是两种免责，收到通知或有理由知悉会阻断后者 | 固定自然人无实际知识，损失由身份变动未察引起，文书免责限独立因果
theorem changedStatus (reliance caused diligent notified reason : Bool) :
    let relianceShield := reliance = true ∧ caused = true
    let changeShield := diligent = true ∧ notified = false ∧ reason = false
    ((changeShield ∧ ¬relianceShield) ↔ diligent = true ∧ notified = false ∧ reason = false ∧ (reliance = false ∨ caused = false)) ∧ (notified = true → ¬changeShield) := by
  dsimp only
  grind

--@ 41014 41024 41015 | 文书预先免责无效与事后书面追认不生效可以分离，后者要求知情且未被不当诱导 | 受益人有能力、书面追认，滥用或恶意等为已认定，起草者充分告知仅关乎滥用认定
theorem exculpation (reckless abuse induced uninformed : Bool) :
    let ineffective := reckless = true ∨ abuse = true
    let ratified := induced = false ∧ uninformed = false
    (ineffective ∧ ratified ↔ (reckless = true ∨ abuse = true) ∧ induced = false ∧ uninformed = false) ∧ (¬ineffective ∧ ¬ratified ↔ reckless = false ∧ abuse = false ∧ (induced = true ∨ uninformed = true)) := by
  dsimp only
  grind

--@ 41017 41018 | 普通合伙人路径可凭既存备案补足披露但受亲属持份例外，直接合同条款看合同本身 | 均正当受托行为、入伙后签约，无约定个人责任，比较不同合同各自列举免责
theorem partnerDisclosure (contractDisclosure priorFiling relative : Bool) :
    let direct := contractDisclosure = true
    let partner := (contractDisclosure = true ∨ priorFiling = true) ∧ relative = false
    ((direct ↔ partner) ↔ (contractDisclosure = true ∧ relative = false) ∨ (contractDisclosure = false ∧ (priorFiling = false ∨ relative = true))) ∧ (partner ∧ ¬direct ↔ contractDisclosure = false ∧ priorFiling = true ∧ relative = false) := by
  dsimp only
  grind

--@ 41019 41020 41023 | 无权处分时第三人仅协助无需对价；信托证明依赖另有独立保护，持有副本本身不推知情 | 无受益人、均善意，越权与证明错误为同一事实，除副本外知情事由合并
theorem certificate (assists value reliance aware : Bool) :
    let protectedDeal := (assists = true ∨ value = true) ∧ aware = false
    let protectedCert := reliance = true ∧ aware = false
    ((protectedDeal ↔ protectedCert) ↔ aware = true ∨ ((assists = true ∨ value = true) ↔ reliance = true)) ∧ (protectedCert ∧ ¬protectedDeal ↔ reliance = true ∧ aware = false ∧ assists = false ∧ value = false) := by
  dsimp only
  grind

--@ 41021 41031 | 赠与信托纳入本章仍不必然适用遗嘱解释，生效后修订可改变旧信托的解释门槛 | 赠与明示或等同裁判设立，撤销至死且意在死亡时处分为另项，排明确改法
theorem testamentaryRules (donative decree createdAfter amendedAfter deathDisposal : Bool) :
    let scope := donative = true ∨ decree = true
    let without := scope ∧ createdAfter = true ∧ deathDisposal = true
    let withChange := scope ∧ (createdAfter = true ∨ amendedAfter = true) ∧ deathDisposal = true
    ((withChange ∧ ¬without) ↔ (donative = true ∨ decree = true) ∧ createdAfter = false ∧ amendedAfter = true ∧ deathDisposal = true) ∧ (without → withChange) := by
  dsimp only
  grind

--@ 41027 41028 41029 | 受益人请求可增加通知范围，不能把终止迁移权限的异议权自动扩给非适格请求者 | 受托人迁移通知，已知可达且未放弃，内容齐备，合格人均已通知，异议唯一，日期自发出
theorem transferObjection (lead deadline objectAt : Nat) (qualified requested : Bool) :
    let noticed := qualified = true ∨ requested = true
    let valid := lead ≥ 60 ∧ deadline ≥ 60
    let terminate := qualified = true ∧ objectAt ≤ deadline
    (noticed ∧ valid ∧ ¬terminate ↔ (qualified = true ∨ requested = true) ∧ lead ≥ 60 ∧ deadline ≥ 60 ∧ (qualified = false ∨ deadline < objectAt)) ∧ (qualified = false → requested = true → noticed ∧ ¬terminate) := by
  dsimp only
  grind

--@ 41028 41029 | 经请求列入通知范围的额外人数仅取决于已知可达未放弃且不属适格者 | 限非司法通知，未知及不可合理查明一并成立，选用法定免予发送
theorem requestNotice (qualified requested unknown waived : Bool) :
    let before := qualified = true ∧ unknown = false ∧ waived = false
    let after := (qualified = true ∨ requested = true) ∧ unknown = false ∧ waived = false
    ((before ↔ after) ↔ qualified = true ∨ requested = false ∨ unknown = true ∨ waived = true) ∧ (before → after) := by
  dsimp only
  grind

--@ 41027 41034 41036 | 生前信托默认营业档案地或无该地时住所，与合格指定或迁入本州并非同一条件 | 唯一受托人，任职时在州为连结点，分开默认与另设有效指定在州两种情形
theorem defaultSeat (office maOffice maHome maPart moved : Bool) :
    let initial := (office = true ∧ maOffice = true) ∨ (office = false ∧ maHome = true)
    let expressOk := (office = true ∧ maOffice = true) ∨ maHome = true ∨ maPart = true
    let personal := initial ∨ moved = true
    (initial → expressOk) ∧ (expressOk ∧ ¬personal ↔ (maHome = true ∨ maPart = true) ∧ (office = false ∨ maOffice = false) ∧ (office = true ∨ maHome = false) ∧ moved = false) := by
  dsimp only
  grind

--@ 41033 41035 | 当事人异议对外州信托审理的阻却仅在两项例外均无时改变利害人启动门槛 | 固定对人管辖、外州登记，无另法授权，不推持续监督
theorem foreignTrust (interest objection cannotBind justice : Bool) :
    let blocked := objection = true ∧ cannotBind = false ∧ justice = false
    let hear := interest = true ∧ ¬blocked
    ((hear ↔ interest = true) ↔ interest = false ∨ objection = false ∨ cannotBind = true ∨ justice = true) ∧ (hear ∧ objection = true → cannotBind = true ∨ justice = true) := by
  dsimp only
  grind

--@ 41037 40378 | 满五年即可提请信托分配，法院要求搜寻并不使搜寻完成等同于听证后处分 | 死亡未确定，触发条件系死亡，法院已要求搜寻，指定邮件合法，不替代最终死亡推定
theorem absenteePetition (years noticeLead : Nat) (searched presumption : Bool) :
    let file := years ≥ 5
    let order := file ∧ searched = true ∧ noticeLead ≥ 14 ∧ presumption = true
    (file ∧ ¬order ↔ years ≥ 5 ∧ (searched = false ∨ noticeLead < 14 ∨ presumption = false)) ∧ (order → searched = true) := by
  dsimp only
  grind

--@ 41038 41039 41030 | 经指定权人代理的通知可生效而同意遭及时异议，非诉和解仍须目的与法院可批准性 | 固定一般遗嘱指定权、利益受制且其他人均同意，异议时点相等不算在先
theorem settlement (objectAt effective : Nat) (conflict defeatsPurpose approvable : Bool) :
    let notified := conflict = false
    let consent := notified ∧ ¬objectAt < effective
    let valid := consent ∧ defeatsPurpose = false ∧ approvable = true
    (notified ∧ ¬valid ↔ conflict = false ∧ (objectAt < effective ∨ defeatsPurpose = true ∨ approvable = false)) ∧ (objectAt = effective → (consent ↔ notified)) := by
  dsimp only
  grind

--@ 41040 41041 41042 | 父母路径缺失后方可另用同利害者；虽有代表仍可能因不足聘特别代理 | 未成年，无其他代理来源，已有监护情形由监护人适格性另看，模型固定无监护
theorem representation (parentConflict identical otherConflict inadequate : Bool) :
    let parent := parentConflict = false
    let proxy := ¬parent ∧ identical = true ∧ otherConflict = false
    let gal := ¬(parent ∨ proxy) ∨ inadequate = true
    ¬(parent ∧ proxy) ∧ (gal ↔ inadequate = true ∨ (parentConflict = true ∧ (identical = false ∨ otherConflict = true))) := by
  dsimp only
  grind

--@ 41043 41044 41046 41024 | 自行宣告指向确定财产和受益人仍受单一合并及公共政策限制，文书不得排除 | 普通私人信托，能力意愿及实际职责具备，仅有一个明确受益人，无指定权等例外
theorem selfTrust (identified merged lawful contrary : Bool) :
    let method := identified = true
    let possible := method ∧ merged = false ∧ lawful = true ∧ contrary = false
    (method ∧ ¬possible ↔ identified = true ∧ (merged = true ∨ lawful = false ∨ contrary = true)) ∧ (possible → merged = false) := by
  dsimp only
  grind

--@ 41045 | 仅受托人营业地或财产所在地法合规也可支撑外国非遗嘱信托 | 其他设立时连结归并，比较删掉后两种连结的反事实，不推遗嘱无效
theorem choiceLaw (byWill other lawTrustee lawProperty : Bool) :
    let strict := byWill = false ∧ other = true
    let broad := byWill = false ∧ (other = true ∨ lawTrustee = true ∨ lawProperty = true)
    ((strict ↔ broad) ↔ byWill = true ∨ other = true ∨ (lawTrustee = false ∧ lawProperty = false)) ∧ (byWill = true → ¬broad) := by
  dsimp only
  grind

--@ 41047 41044 41051 | 慈善信托的目的选择和无确定受益人非慈善信托的执行人指定不可混同 | 模型比较各自法定触发，非慈善目的有效且非动物信托
theorem unknownBeneficiary (charity particular method enforcer : Bool) :
    let selectPurpose := charity = true ∧ particular = false ∧ method = false
    let selectPerson := charity = false ∧ enforcer = false
    ¬(selectPurpose ∧ selectPerson) ∧ (¬selectPurpose ∧ ¬selectPerson ↔ (charity = true ∧ (particular = true ∨ method = true)) ∨ (charity = false ∧ enforcer = true)) := by
  dsimp only
  grind

--@ 41048 41049 41057 | 口头设立及条款已获清楚可信证明仍不足以证明错误更正；被欺诈诱导部分先排除 | 无法定书面要求，仅所涉部分，错误项合并事实或法律错误且影响意图或条款
theorem oralMistake (creation terms induced mistake : Bool) :
    let established := creation = true ∧ terms = true ∧ induced = false
    let reform := established ∧ mistake = true
    (established ∧ ¬reform ↔ creation = true ∧ terms = true ∧ induced = false ∧ mistake = false) ∧ (induced = true → ¬established) := by
  dsimp only
  grind

--@ 41050 41052 | 多只动物信托的默认终止日为最后存活动物死亡日，提前终止仅在更早时改变结果 | 两只均在设立人生前存活，无其他目标或后续失效
theorem lastAnimal (first second specified : Nat) :
    let natural := max first second
    let finalDate := min natural specified
    ((finalDate = natural) ↔ first ≤ specified ∧ second ≤ specified) ∧ ((finalDate < natural) ↔ specified < first ∨ specified < second) := by
  dsimp only
  omega

--@ 41052 41053 41038 | 违反重大目的时须借设立人同意路径，未获全体同意者仍可能获保护替代；不能由设立人代同意 | 有效申请，非慈善不可撤销信托，限修改，受益人同意仅计独立有效者
theorem consentChange (settlor allIndependent protectedMinority materialConflict : Bool) :
    let unanimousRoute := settlor = true ∨ materialConflict = false
    let courtPower := unanimousRoute ∧ (allIndependent = true ∨ protectedMinority = true)
    ((courtPower ∧ allIndependent = false ∧ materialConflict = true) ↔ settlor = true ∧ allIndependent = false ∧ protectedMinority = true ∧ materialConflict = true) ∧ (materialConflict = true → settlor = false → ¬courtPower) := by
  dsimp only
  grind

--@ 41054 41059 | 纯行政低效可容法院行政修改却不单独容实体条款修改，合并另需无损目的与权益 | 仅§412(a)(b)和§417，未预料且促进目的合并为判断，已通知
theorem modifyType (unforeseen waste rightsHarm purposeHarm : Bool) :
    let admin := unforeseen = true ∨ waste = true
    let substantive := unforeseen = true
    let combine := rightsHarm = false ∧ purposeHarm = false
    ((admin ∧ ¬substantive ∧ combine) ↔ unforeseen = false ∧ waste = true ∧ rightsHarm = false ∧ purposeHarm = false) ∧ (substantive → admin) := by
  dsimp only
  grind


--@ 41056 41024 | 价值恰二十万阻断受托人自行终止而不消灭法院途径，保育地役权两途均排除 | 适格通知完成，双方均作成本不足结论，受托人无其他文书限制，均为裁量
theorem uneconomic (value : Nat) (easement notice : Bool) :
    let trustee := easement = false ∧ notice = true ∧ value < 200000
    let court := easement = false
    ((court ∧ ¬trustee) ↔ easement = false ∧ (notice = false ∨ 200000 ≤ value)) ∧ (easement = true → ¬court ∧ ¬trustee) := by
  dsimp only
  grind

--@ 41060 41061 41065 | 在有效双向禁止转让时，逾期强制分配才产生本项例外，裁量中附标准仍不够 | 限2012年7月8日后签立，一般受益人非设立人，款未收，普通债权人无其他路径，逾期由事实另给
theorem overdue (voluntary involuntary required discretion late : Bool) :
    let ordinary := ¬(voluntary = true ∧ involuntary = true)
    let exceptionPath := required = true ∧ discretion = false ∧ late = true
    let reach := ordinary ∨ exceptionPath
    ((reach ↔ ordinary) ↔ voluntary = false ∨ involuntary = false ∨ required = false ∨ discretion = true ∨ late = false) ∧ (reach ∧ voluntary = true ∧ involuntary = true → discretion = false) := by
  dsimp only
  grind

--@ 41064 41024 | 共同设立人债权可及额受可分配额和归属权益双重限制，误计仅有裁量的税款偿还权何时会抬高上限 | 不可撤销、在世，非税分配与误加税额均作独立净额度，债额足够
theorem taxPower (distributable attributable taxOnly : Nat) :
    let correct := min distributable attributable
    let mistaken := min (distributable+taxOnly) attributable
    ((correct = mistaken) ↔ attributable ≤ distributable ∨ taxOnly = 0) ∧ (mistaken - correct = min taxOnly (attributable-distributable)) := by
  dsimp only
  omega

--@ 41025 41064 | 仅以生前可撤销为条件会漏掉特定自益不可撤销信托的普通法死后追索，遗产足额时两模型等价 | 依据DePrins限可自行受益全部、死亡后仅余给付，生前侵权债，排其他来源及优先，无联邦问题
theorem deathClaims (debt probate assets : Nat) (revocable commonLawCase : Bool) :
    let shortfall := min assets (debt-probate)
    let narrow := if revocable = true then shortfall else 0
    let broad := if revocable = true ∨ commonLawCase = true then shortfall else 0
    ((narrow < broad) ↔ revocable = false ∧ commonLawCase = true ∧ probate < debt ∧ assets > 0) ∧ (debt ≤ probate → narrow = broad) := by
  dsimp only
  cases revocable <;> cases commonLawCase <;> simp <;> omega

--@ 41066 41017 | 区分受托人个人债权与受托事务侵权，个人无过错阻断个人责任但不消灭职务起诉 | 资产已识别，信托财产隔离，无替身或自益，个人义务不得触及信托
theorem trusteeDebt (ownDebt administrationTort fault : Bool) :
    let separate := ownDebt = true
    let official := administrationTort = true
    let necessaryFault := administrationTort = true ∧ fault = true
    (official ∧ ¬necessaryFault ∧ separate ↔ ownDebt = true ∧ administrationTort = true ∧ fault = false) ∧ (fault = false → ¬necessaryFault) := by
  dsimp only
  grind

--@ 41068 | 一方行动可撤销共同财产却不足以变更，非共同部分以本人归属为界 | 共同设立可撤销，适用财产性质另给，方式合法，单方有效行使触发通知
theorem spouses (community both attributed : Bool) :
    let revoke := community = true ∨ both = true ∨ attributed = true
    let amend := both = true ∨ (community = false ∧ attributed = true)
    let notify := revoke ∧ both = false
    ((revoke ∧ ¬amend) ↔ community = true ∧ both = false) ∧ (amend ∧ notify ↔ community = false ∧ both = false ∧ attributed = true) := by
  dsimp only
  grind

--@ 41068 41069 | 旧沉默默认改为可撤销的反事实比较中，代理人仍须双重明示授权；独占义务门槛可先改变 | 限生效后、设立人有行为能力、未写撤销或不可撤销且无特定方式，授权限间接代理，另给清楚可信意图
theorem revocationDefault (trustPower mandate intent : Bool) :
    let dutiesChange := True
    let validAgent := trustPower = true ∧ mandate = true ∧ intent = true
    ((dutiesChange ∧ ¬validAgent) ↔ trustPower = false ∨ mandate = false ∨ intent = false) ∧ (trustPower = true → mandate = true → (validAgent ↔ intent = true)) := by
  dsimp only
  grind

--@ 41070 | 受托人与潜在争议者相向通知各有六十日，及时起诉不必然等于分配免责的异议例外 | 固定通知均齐、分配在通知后，无已知未决案，周年截止折为输入日，起诉在两通知后，未断最终责任
theorem contestClocks (suit trusteeMail objectorMail anniversary : Nat) :
    let timely := suit ≤ anniversary ∧ suit ≤ trusteeMail+60
    let exceptionPath := suit ≤ objectorMail+60
    ((timely ∧ ¬exceptionPath) ↔ objectorMail+60 < suit ∧ suit ≤ min anniversary (trusteeMail+60)) ∧ (objectorMail ≥ trusteeMail → timely → exceptionPath) := by
  dsimp only
  omega

--@ 41071 41074 | 约定非排他时履职可补足接受；及时拒任的单独保全行为不必填补空位 | 排除另有接受表示，保全为唯一行为时及时书面拒任，任命已知，合理期满
theorem acceptance (method exclusive conduct preservation : Bool) :
    let accept := method = true ∨ (exclusive = false ∧ conduct = true ∧ preservation = false)
    let vacancy := ¬accept
    ((method = false ∧ ¬vacancy) ↔ method = false ∧ exclusive = false ∧ conduct = true ∧ preservation = false) ∧ (preservation = true → method = false → vacancy) := by
  dsimp only
  grind

--@ 41072 41024 40515 | 遗嘱信托债券与保证人分立，放免保证人不免忠实履职担保，法院必要性命令仍可补足 | 担保未获法院免除，基本条款法定，文书若豁免则比较法院已下令情形
theorem bondChoice (exempt ordered suretyWaived unnecessary : Bool) :
    let bond := exempt = false ∨ ordered = true
    let surety := bond ∧ suretyWaived = false ∧ unnecessary = false
    ((bond ∧ ¬surety) ↔ (exempt = false ∨ ordered = true) ∧ (suretyWaived = true ∨ unnecessary = true)) ∧ (exempt = true → ordered = true → bond) := by
  dsimp only
  grind

--@ 41073 41074 | 一席空缺后余任可多数行事；原总席位分母在偶数转奇数的临界少算新多数 | 限2012年7月8日后签立，有人留任且原无法全体一致，余任均可参加无特别限制，票数有效
theorem voteAfterVacancy (remaining yesVotes : Nat) :
    let old := 2*yesVotes > remaining+1
    let revised := remaining > 0 ∧ 2*yesVotes > remaining
    yesVotes ≤ remaining → ((revised ∧ ¬old) ↔ 2*yesVotes = remaining+1) ∧ (old → revised) := by
  dsimp only
  omega

--@ 41075 41074 41077 | 最后一人辞职后法院补位为末序，获准辞职可以绕开三十日通知但不解除交付责任 | 无同任，最后持财，接受人合格，通知对象按信托性质均正确，无特别任命
theorem resignation (days : Nat) (approved designee agreement : Bool) :
    let exitOk := days ≥ 30 ∨ approved = true
    let courtLast := exitOk ∧ designee = false ∧ agreement = false
    ((courtLast ∧ days < 30) ↔ days < 30 ∧ approved = true ∧ designee = false ∧ agreement = false) ∧ (courtLast → exitOk) := by
  dsimp only
  grind

--@ 41076 | 全部适格者请求仍不能免去法院最有利、目的相容和有人可接任的判断，未终局可先保全 | 限§706(b)(4)，其他事由不成立，法院保护风险另判
theorem removeTrustee (change allAsk best compatible available : Bool) :
    let route := (change = true ∨ allAsk = true) ∧ best = true ∧ compatible = true ∧ available = true
    ((allAsk = true ∧ ¬route) ↔ allAsk = true ∧ (best = false ∨ compatible = false ∨ available = false)) ∧ (route ∧ allAsk = false ↔ change = true ∧ allAsk = false ∧ best = true ∧ compatible = true ∧ available = true) := by
  dsimp only
  grind

--@ 41078 41024 | 约定排除法院调额也不能阻断不合理高低路径；职责变化作为独立路径另列 | 固定指定报酬，按§105(b)(7)狭读仅强制保留高低不合理，未断排除条款最终效力
theorem compensation (different unreasonable restrict : Bool) :
    let ordinary := different = true ∨ unreasonable = true
    let narrowed := (different = true ∧ restrict = false) ∨ unreasonable = true
    ((ordinary ↔ narrowed) ↔ different = false ∨ unreasonable = true ∨ restrict = false) ∧ (unreasonable = true → narrowed) := by
  dsimp only
  grind

--@ 41079 41084 40975 | 仅按管理投资成本适当性拒赔会漏掉防止不当得利的必要额度 | 已确定合理适当且其他合规部分、不当发生部分及避免得利所需上限，利息另计
theorem expenses (proper improper unjust : Nat) :
    let payable := proper + min improper unjust
    (proper < payable ↔ improper > 0 ∧ unjust > 0) ∧ (payable = proper+improper ↔ improper ≤ unjust) := by
  dsimp only
  omega

--@ 41081 41011 41015 | 配偶交易的冲突推定未被推翻，六个月期限与有效书面追认可各自阻却撤销 | 已终止关系且充分披露；受益人有能力无诱导，无其他授权与例外、不涉善意第三人
theorem loyalty (months : Nat) (writing knows : Bool) :
    let voidable := months ≤ 6 ∧ ¬(writing = true ∧ knows = true)
    ((months ≤ 6 ∧ ¬voidable) ↔ months ≤ 6 ∧ writing = true ∧ knows = true) ∧ (knows = false → (voidable ↔ months ≤ 6)) := by
  dsimp only
  grind

--@ 41083 40970 40971 40972 40976 | 把集中投资机械当成不审慎仅在当时整体组合审查支持不分散且其他步骤完备时改变结论 | 投资管理受默认标准约束，技能谨慎、全组合与接受后及时审查实施分别作为事实，无事后评价
theorem portfolio (care portfolioReviewed timely diverse exceptionOk : Bool) :
    let basic := care = true ∧ portfolioReviewed = true ∧ timely = true
    let actual := basic ∧ (diverse = true ∨ exceptionOk = true)
    let crude := basic ∧ diverse = true
    ((actual ∧ ¬crude) ↔ care = true ∧ portfolioReviewed = true ∧ timely = true ∧ diverse = false ∧ exceptionOk = true) ∧ (crude → actual) := by
  dsimp only
  grind

--@ 40968 40969 41024 | 只有法定同义投资措辞未改变默认审慎约束，实质变更也不豁免善意 | 限没有其他修改且明文变更确实免除所测单项审慎义务，测试行为门槛
theorem prudentTerms (standardWords actualChange prudent goodFaith : Bool) :
    let real := goodFaith = true ∧ (actualChange = true ∨ prudent = true)
    let wrong := goodFaith = true ∧ (standardWords = true ∨ actualChange = true ∨ prudent = true)
    ((wrong ∧ ¬real) ↔ standardWords = true ∧ actualChange = false ∧ prudent = false ∧ goodFaith = true) ∧ (goodFaith = false → ¬real) := by
  dsimp only
  grind

--@ 41086 40967 | 投资委托与一般委托在同一三项注意事项上重合；代理人接受带来的管辖不依赖受托人全部合规 | 受本州法管辖，委托本身可审慎作出，已受托方失误，免责仅限该代理行为
theorem delegation (selectAgent terms review accepts : Bool) :
    let prudent := selectAgent = true ∧ terms = true ∧ review = true
    let personal := accepts = true
    let shield := prudent ∧ accepts = true
    (personal ∧ ¬shield ↔ accepts = true ∧ (selectAgent = false ∨ terms = false ∨ review = false)) ∧ (shield → personal) := by
  dsimp only
  grind

--@ 41087 41023 | 享有指令权的第三人发令，明显违反文书与已知严重违义各自解除遵循要求；可撤销设立人另为裁量 | 限两种发令主体，知识含法定应知，无其他限制
theorem direction (revocableSettlor manifest serious knows : Bool) :
    let required := revocableSettlor = false ∧ manifest = false ∧ ¬(serious = true ∧ knows = true)
    ((revocableSettlor = false ∧ ¬required) ↔ revocableSettlor = false ∧ (manifest = true ∨ (serious = true ∧ knows = true))) ∧ (revocableSettlor = true → ¬required) := by
  dsimp only
  grind

--@ 41088 41089 | 两信托合并投资须可分辨权益，不能混入个人财产，保护控制义务另存 | 固定两独立信托合投决议，其余记录充分，控制保护措施另判断
theorem pooling (identified ownMixed secure : Bool) :
    let pool := identified = true
    let compliant := pool ∧ ownMixed = false ∧ secure = true
    (pool ∧ ¬compliant ↔ identified = true ∧ (ownMixed = true ∨ secure = false)) ∧ (compliant → ownMixed = false) := by
  dsimp only
  grind

--@ 41090 41091 41077 | 已交接财产不消除已知前任违信的救济义务，也不消除另行抗辩义务 | 存在针对信托之诉，分别考察接管到期、已知前任违信、抗辩与追偿合理措施
theorem successorDuties (delivered compel knows redress defense : Bool) :
    let allSteps := (delivered = true ∨ compel = true) ∧ (knows = false ∨ redress = true) ∧ defense = true
    ((delivered = true ∧ ¬allSteps) ↔ delivered = true ∧ ((knows = true ∧ redress = false) ∨ defense = false)) ∧ (delivered = false → allSteps → compel = true) := by
  dsimp only
  grind

--@ 41092 41081 | 初始身份通知取任职与不可撤销较迟日，顾问费年报对象又取决于分配资格或请求 | 另有受托投资顾问报酬，受益人均适格、无放免，按已到较迟日算，假设通知合规
theorem annualFee (acceptDay irrevocableDay sent : Nat) (distribute request : Bool) :
    let timely := sent ≤ max acceptDay irrevocableDay + 30
    let annual := distribute = true ∨ request = true
    ((timely ∧ annual ∧ acceptDay+30 < sent) ↔ (distribute = true ∨ request = true) ∧ acceptDay+30 < sent ∧ sent ≤ irrevocableDay+30) ∧ (irrevocableDay ≤ acceptDay → (timely ↔ sent ≤ acceptDay+30)) := by
  dsimp only
  grind

--@ 41022 41093 | 受益受托人无可确定标准的自益裁量或自行清偿扶养责任受限，余任过半可行使，全部受限可请特别受托人 | 排除设立人及(d)两例外，无明示排除，按健康教育扶养维持归类，不豁免善意
theorem limitedTrustee (eligible yesVotes : Nat) (hems support : Bool) :
    let blocked := hems = false ∨ support = true
    let alternate := blocked ∧ eligible > 0 ∧ 2*yesVotes > eligible
    let special := blocked ∧ eligible = 0
    yesVotes ≤ eligible → (¬(special ∧ alternate) ∧ (blocked ∧ ¬special ∧ ¬alternate ↔ (hems = false ∨ support = true) ∧ eligible > 0 ∧ 2*yesVotes ≤ eligible)) := by
  dsimp only
  grind

--@ 41094 41095 41081 | 赊销在一般权限内不阻止利益冲突撤销，法院许可与授权分层 | 限无明示另授或事前合同、文书无冲突许可、时限内未追认，第三人权利另保留
theorem creditSale (restricted personal court : Bool) :
    let general := restricted = false
    let avoid := personal = true ∧ court = false
    ((general ∧ avoid) ↔ restricted = false ∧ personal = true ∧ court = false) ∧ (general ∧ ¬avoid ↔ restricted = false ∧ (personal = false ∨ court = true)) := by
  dsimp only
  grind

--@ 41096 | 终止后超过三十日异议仅在说明权利期限且材料充分时失权，不把可保留准备金等同于争议期间 | 固定有效发出，无更改期限，按决定合理留存的额度计算净额
theorem proposalEnd (day assets reserveAmount : Nat) (warning facts : Bool) :
    let barred := day > 30 ∧ warning = true ∧ facts = true
    let amount := assets-reserveAmount
    ((barred ∧ amount = 0) ↔ 30 < day ∧ warning = true ∧ facts = true ∧ assets ≤ reserveAmount) ∧ (day = 30 → ¬barred) := by
  dsimp only
  grind


--@ 41436 41443 | 后提支持申请的主州门槛对未满六月婴儿从出生算，适用六整月会漏判 | 限需主州联系、与父母共同居住含暂离，外州书状已先提，月龄对齐，异议及时另给
theorem babyForum (ageMonths consecutive filed expires : Nat) (timely fromBirth : Bool) :
    let home := (ageMonths < 6 ∧ fromBirth = true) ∨ (6 ≤ ageMonths ∧ 6 ≤ consecutive)
    let route := filed < expires ∧ timely = true ∧ home
    ((route ∧ consecutive < 6) ↔ filed < expires ∧ timely = true ∧ ageMonths < 6 ∧ fromBirth = true ∧ consecutive < 6) ∧ (filed = expires → ¬route) := by
  dsimp only
  grind

--@ 41438 41455 | 同时允许礼让承认与本章执行不允许把履行探视作为付款条件 | 本章应诉法院，比较既认定应付的州内执行与错误加条件，礼让依据独立外给
theorem visitation (support comity visits : Bool) :
    let enforce := support = true ∨ comity = true
    let conditional := enforce ∧ visits = true
    ((enforce ↔ conditional) ↔ (support = false ∧ comity = false) ∨ visits = true) ∧ (enforce ∧ ¬conditional ↔ (support = true ∨ comity = true) ∧ visits = false) := by
  dsimp only
  grind

--@ 41440 41464 | 非居民同住或在州居住且付产前费用可建立本件管辖；另案送达的参与豁免单看无关行为 | 不以本案参与自动产生其他管辖，限在州参加另一支持案的申请人，同期另案，排其余基础
theorem limitedAppearance (livedWith resided paidPrenatal participating unrelated : Bool) :
    let merits := livedWith = true ∨ (resided = true ∧ paidPrenatal = true)
    let shield := participating = true ∧ unrelated = false
    ((merits ∧ shield ∧ livedWith = false) ↔ resided = true ∧ paidPrenatal = true ∧ participating = true ∧ unrelated = false ∧ livedWith = false) ∧ (unrelated = true → ¬shield) := by
  dsimp only
  grind

--@ 41441 41444 41445 | 失去持续专属修改权后，既往欠款判决仍可有跨州请求的执行基础 | 原麻令，另令已主导时仅测此前欠款判决，未有另州修改主导麻令，先前已具对人权
theorem continuing (controls resident consent transfer priorArrears : Bool) :
    let modifiable := controls = true ∧ (resident = true ∨ consent = true) ∧ transfer = false
    let enforce := controls = true ∨ (controls = false ∧ priorArrears = true)
    let personal := modifiable ∨ enforce
    ((personal ∧ controls = false) ↔ controls = false ∧ priorArrears = true) ∧ (personal ∧ ¬modifiable ∧ controls = true ↔ controls = true ∧ ((resident = false ∧ consent = false) ∨ transfer = true)) := by
  dsimp only
  grind

--@ 41450 41444 | 全员迁走而未同意继续时，主导子女令与仍存续的配偶令修改权限分离 | 本州分别签发，子女令无另行转移同意，配偶给付按终期前仍存
theorem spouseDuration (today endDay : Nat) (residence consent : Bool) :
    let spouse := today < endDay
    let child := residence = true ∨ consent = true
    ((spouse ∧ ¬child) ↔ today < endDay ∧ residence = false ∧ consent = false) ∧ (today ≥ endDay → child → ¬spouse ∧ child) := by
  dsimp only
  grind

--@ 41446 | 两个既有令构成的三择一中，较老者仅在独占或其为现主州且双方均有持续权时胜出 | 同一儿童，甲先乙后，双方对人管辖齐，主州不是甲即乙或无令；0为新令
theorem controlOrder (olderPower newerPower olderHome : Bool) :
    let outcome := if olderPower = true ∧ (newerPower = false ∨ olderHome = true) then 1 else if newerPower = true then 2 else 0
    ((outcome = 0 ↔ olderPower = false ∧ newerPower = false) ∧ (outcome = 2 ↔ newerPower = true ∧ (olderPower = false ∨ olderHome = false)) ∧ (outcome = 1 ∧ newerPower = true ↔ olderPower = true ∧ newerPower = true ∧ olderHome = true)) := by
  dsimp only
  cases olderPower <;> cases newerPower <;> cases olderHome <;> decide

--@ 41447 41448 | 两权利人令并存可执行，已收款仅同孩同期才扣减另令应付额 | 同义务人且一令外地，另令欠额非负，未计利息和额外返还
theorem creditTwice (due paid : Nat) (child period : Bool) :
    let balance := if child = true ∧ period = true then due-paid else due
    ((balance < due) ↔ child = true ∧ period = true ∧ due > 0 ∧ paid > 0) ∧ (balance = 0 ↔ due = 0 ∨ (child = true ∧ period = true ∧ paid ≥ due)) := by
  dsimp only
  split <;> grind

--@ 41442 41451 41452 41454 | 未成年父母本人或代理代子女可经转送；直接异州提交另需有或可取得对人管辖 | 已有适格转送法院，目标身份不明走信息机构，不把不经转送当唯一程序
theorem minorDirect (parent representative knowsForum personal : Bool) :
    let standing := parent = true ∨ representative = true
    let fallback := standing ∧ knowsForum = false
    let direct := standing ∧ personal = true
    ((fallback ∧ ¬direct) ↔ (parent = true ∨ representative = true) ∧ knowsForum = false ∧ personal = false) ∧ (direct → standing) := by
  dsimp only
  grind

--@ 41454 41455 41453 | 请求时发案法院换为外国货币，应诉执行另换回；汇价变化会打破金额恒等 | 基准额按本州指引另定，两次合规汇率分别1比2与1比3，整最小单位、无舍入，假设最初金额为三倍
theorem currency (units : Nat) :
    let base := 3*units
    let outbound := base*2
    let returned := outbound/3
    (returned = base ↔ units = 0) ∧ base - returned = units := by
  dsimp only
  omega

--@ 41455 41456 41460 | 初收法院错投要告知转送而非仅报入卷，信息机构也可依财产而非住所定位 | 假设州内存在适格地点，州外材料，比较通知事件与仅凭住所定位的缺口
theorem forwarding (obligee obligor propertyHere correct : Bool) :
    let place := obligee = true ∨ obligor = true ∨ propertyHere = true
    let sentNotice := place ∧ correct = false
    let fileNotice := place ∧ correct = true
    ((sentNotice ∧ obligee = false ∧ obligor = false) ↔ obligee = false ∧ obligor = false ∧ propertyHere = true ∧ correct = false) ∧ ¬(sentNotice ∧ fileNotice) := by
  dsimp only
  grind

--@ 41436 41457 41458 | 仅州互惠不会单独触发中央机关强制服务，符合强制服务的拒办与私聘可并存 | 个人已请求，州外国家可签令，中央机关路径，国家资格另含联邦互惠或公约，州检察长已认定迟延或拒绝
theorem centralService (stateResident federal convention agFinding privateLawyer : Bool) :
    let must := stateResident = true ∨ federal = true ∨ convention = true
    let possible := must ∧ agFinding = true
    ((possible ∧ stateResident = false ∧ privateLawyer = true) ↔ (federal = true ∨ convention = true) ∧ agFinding = true ∧ stateResident = false ∧ privateLawyer = true) ∧ (stateResident = false → federal = false → convention = false → ¬must) := by
  dsimp only
  grind

--@ 41461 41462 | 已知住址随申请提交与向对方披露分立，宣誓危险陈述启动封存，听证后仍需司法利益命令 | 无免交令，限当事人或儿童的特定住址，安全评估另给，仅§312限制
theorem protectIdentity (known sworn hearing justice order : Bool) :
    let initial := known = true ∧ sworn = true
    let lifted := initial ∧ hearing = true ∧ justice = true ∧ order = true
    ((initial ∧ ¬lifted) ↔ known = true ∧ sworn = true ∧ (hearing = false ∨ justice = false ∨ order = false)) ∧ (lifted → known = true) := by
  dsimp only
  grind

--@ 41463 | 款项先付扶养义务，费用因主要拖延而裁给仍受余额限制 | 假定仅这两项且拖延已认定，费用令有效，无外法另序
theorem feePriority (pool support fees : Nat) :
    let first := min pool support
    let last := min (pool-first) fees
    ((last = fees) ↔ fees = 0 ∨ support+fees ≤ pool) ∧ (last > 0 → first = support) := by
  dsimp only
  omega

--@ 41465 41470 41471 | 既判亲子身份排除否认抗辩，尚无既判也可凭拒绝检测或检测指向进入临时扶养路径 | 有权应诉法院，无已有扶养令，个人与机构在外择一且对人管辖齐，仅检测两项门槛
theorem temporarySupport (determined tested refusal appropriate : Bool) :
    let defenseBar := determined = true
    let interim := (tested = true ∨ refusal = true) ∧ appropriate = true
    ((interim ∧ ¬defenseBar) ↔ determined = false ∧ (tested = true ∨ refusal = true) ∧ appropriate = true) ∧ (appropriate = false → ¬interim) := by
  dsimp only
  grind

--@ 41449 41466 41468 | 保留通信、电子证据与协查不等于所有州外要求均可强制，十日账单证明和强制协查门槛各异 | 本州对非居民直接行使管辖，通信限法律效果等，账单类型合规，协查对象另看管辖
theorem outOfStateProcedure (lead : Nat) (request personal : Bool) :
    let bill := lead ≥ 10
    let compel := request = true ∧ personal = true
    ((bill ∧ ¬compel) ↔ lead ≥ 10 ∧ (request = false ∨ personal = false)) ∧ (compel ∧ ¬bill ↔ request = true ∧ personal = true ∧ lead < 10) := by
  dsimp only
  grind

--@ 41469 | 收款改道及配套工资扣缴两者联动，漏看子女仍居本州会多触发 | 假设另一州受服务地点已知，有雇主，机关请求另给
theorem paymentReroute (debtorHere creditorHere childHere request : Bool) :
    let proper := debtorHere = false ∧ creditorHere = false ∧ childHere = false ∧ request = true
    let errorRule := debtorHere = false ∧ creditorHere = false ∧ request = true
    ((errorRule ∧ ¬proper) ↔ debtorHere = false ∧ creditorHere = false ∧ childHere = true ∧ request = true) ∧ (proper → errorRule) := by
  dsimp only
  grind

--@ 41472 41473 41475 41476 | 外州令直达即须送副本，合规免责和故意违规处罚两端并不穷尽所有情形 | 表面正规、已收、未经注册，传副本和其余履行合计合规，故意针对未合规，限此二条
theorem directOrder (copied performed willful : Bool) :
    let immune := copied = true ∧ performed = true
    let penalty := ¬immune ∧ willful = true
    ¬(immune ∧ penalty) ∧ (¬immune ∧ ¬penalty ↔ (copied = false ∨ performed = false) ∧ willful = false) := by
  dsimp only
  grind

--@ 41473 41474 | 各笔单独未超主就业州上限仍可联合超额，最小缺口为总额减上限 | 同一雇主同期两份有效不同权利人令，限研究总上界，实际优先分配由就业州法另给
theorem jointWithholding (first second cap : Nat) :
    let individual := first ≤ cap ∧ second ≤ cap
    let joint := first+second ≤ cap
    (individual ∧ ¬joint ↔ max first second ≤ cap ∧ cap < first+second) ∧ (joint → individual) ∧ (individual → first+second-cap ≤ min first second) := by
  dsimp only
  omega

--@ 41473 41474 | 对两张额度单与同一上限，改共享上限为逐人上限不改变个人向下可行区间，却可能改变联合可行集合 | 仅非负整数上界松弛，不是实际法定分配，取单项有效界已分别截断
theorem sameProjection (first second cap : Nat) :
    first ≤ cap → second ≤ cap → ((∀ m : Nat, m ≤ first → ∃ n : Nat, n ≤ second ∧ m+n ≤ cap) ∧ (∀ n : Nat, n ≤ second → ∃ m : Nat, m ≤ first ∧ m+n ≤ cap) ∧ ((∃ m n : Nat, m ≤ first ∧ n ≤ second ∧ cap < m+n) ↔ cap < first+second)) := by
  intro hd ht
  refine ⟨?_, ?_, ?_⟩
  · intro m hm; exact ⟨0, by omega⟩
  · intro n hn; exact ⟨0, by omega⟩
  · constructor
    · rintro ⟨m,n,hm,hn,h⟩; omega
    · exact fun h => ⟨first,second,Nat.le_refl _,Nat.le_refl _,h⟩

--@ 41477 41478 41479 | 义务人直接异议可另循本州方式，机关行政执行遇异议则必须注册，收件方均须通知 | 比较两种独立程序，申请可注册，通知服务机构及指定收款人已送，雇主总数给定
theorem contestRegister (employers notified : Nat) (localMode registered adminContested : Bool) :
    let direct := (localMode = true ∨ registered = true) ∧ employers = notified
    let admin := adminContested = false ∨ registered = true
    ((direct ∧ ¬admin) ↔ localMode = true ∧ registered = false ∧ adminContested = true ∧ employers = notified) ∧ (employers ≠ notified → ¬direct) := by
  dsimp only
  grind


--@ 41480 41481 | 两份含一核证及欠款证明是普通登记文件门槛，入卷时点另定 | 非公约，资料齐备，收件和入卷分离，不认文件瑕疵无害
theorem filedVsComplete (copies certified delivered filed : Nat) (sworn custodian : Bool) :
    let packet := 2 ≤ copies ∧ 1 ≤ certified ∧ (sworn = true ∨ custodian = true)
    let same := delivered = filed
    (packet ∧ ¬same ∧ delivered ≤ filed ↔ copies ≥ 2 ∧ certified > 0 ∧ (sworn = true ∨ custodian = true) ∧ delivered < filed) ∧ (certified = 0 → ¬packet) := by
  dsimp only
  grind

--@ 41482 41485 | 较短期限届满不妨碍按较长期主张扣除已付后的余额 | 登记令同一债期，无其他抗辩，期限折为最后可执行日，排除中止
theorem arrears (age maLimit issuerLimit owed paid : Nat) :
    let defense := age > max maLimit issuerLimit ∨ owed ≤ paid
    (¬defense ∧ maLimit < age ↔ maLimit < age ∧ age ≤ issuerLimit ∧ paid < owed) ∧ ((max maLimit issuerLimit < age) ↔ maLimit < age ∧ issuerLimit < age) := by
  dsimp only
  omega

--@ 41483 41484 41486 | 未按期听审而自动确认，进一步阻却仅及登记时本可提出事项 | 普通令，排其他及时异议和独立复审，简化按通知后日数
theorem ordinaryBar (elapsed : Nat) (knownDefense afterHearing : Bool) :
    let automatic := elapsed > 20
    let bar := (automatic ∨ afterHearing = true) ∧ knownDefense = true
    ((bar ∧ afterHearing = false) ↔ 20 < elapsed ∧ knownDefense = true ∧ afterHearing = false) ∧ (automatic ∧ ¬bar ↔ 20 < elapsed ∧ knownDefense = false) := by
  dsimp only
  grind

--@ 41439 41496 41501 41483 | 公约异议覆盖通常二十日，居美新增二十一至三十日；非居美再延至六十日 | 同日具备提出异议和请求听审的形式，日数已按程序计算，仅适用期限
theorem specialDeadline (day : Nat) (convention abroad : Bool) :
    let cap := if convention = true then (if abroad = true then 60 else 30) else 20
    ((day ≤ cap ∧ 20 < day) ↔ convention = true ∧ 20 < day ∧ (day ≤ 30 ∨ (abroad = true ∧ day ≤ 60))) ∧ ((day ≤ cap ∧ 30 < day) ↔ convention = true ∧ abroad = true ∧ 30 < day ∧ day ≤ 60) := by
  dsimp only
  cases convention <;> cases abroad <;> simp <;> omega

--@ 41487 41488 41489 41491 | 全体在麻与非本州申请人属不同修改路径，已登记令可执行而两门皆闭 | 个人双方，无同意路径，受送达人有对人管辖，注册请求在前或同时，理由已列
theorem changeOrder (registerDay petitionDay : Nat) (allHere childInIssuer noAdultInIssuer petitionerOut : Bool) :
    let plead := registerDay ≤ petitionDay
    let domestic := allHere = true ∧ childInIssuer = false
    let interstate := childInIssuer = false ∧ noAdultInIssuer = true ∧ petitionerOut = true
    let request := plead ∧ (domestic ∨ interstate)
    ((plead ∧ ¬request) ↔ registerDay ≤ petitionDay ∧ (childInIssuer = true ∨ (allHere = false ∧ (noAdultInIssuer = false ∨ petitionerOut = false)))) ∧ (allHere = true → childInIssuer = false → plead → request) := by
  dsimp only
  grind

--@ 41489 41491 | 始发控制令已履行，迁居本州不能仅据较长期限再加义务 | §613管辖已足，无欠款、原期限固定，年龄期限相同单位，比较时长错误
theorem duration (elapsed original maEnd : Nat) :
    let initial := elapsed < original
    let transplanted := elapsed < maEnd
    ((transplanted ∧ ¬initial) ↔ original ≤ elapsed ∧ elapsed < maEnd) ∧ ((∀ n : Nat, n < original ↔ n < maEnd) ↔ original = maEnd) := by
  dsimp only
  constructor
  · omega
  · constructor
    · intro h; have h1 := h original; have h2 := h maEnd; omega
    · intro h n; omega

--@ 41489 41444 | 麻州主导令个人一方居异州另一方境外，特别保留路径比通常修改入口何时有增量 | 排§205(b)(c)(e)，双方均不在麻，另测子女住所和继续同意，限权限来源非专属效果
theorem retained (abroad otherState childHere consent : Bool) :
    let standard := childHere = true ∨ consent = true
    let retainedPower := abroad = true ∧ otherState = true
    let combined := standard ∨ retainedPower
    ((combined ↔ standard) ↔ childHere = true ∨ consent = true ∨ abroad = false ∨ otherState = false) ∧ (combined ∧ ¬standard ↔ abroad = true ∧ otherState = true ∧ childHere = false ∧ consent = false) := by
  dsimp only
  grind

--@ 41490 41492 | 迟送副本不消新令效力，旧麻令追欠按修改前截断，另州新令在麻登记独立 | 设另州对应方适用相同通知文字，或以独立通知合规输入比较，已合规取得修改权限
theorem modNotice (accrual effective lag : Nat) (registered certified : Bool) :
    let old := accrual < effective
    let timely := lag ≤ 30 ∧ certified = true
    let newOrder := registered = true
    ((old ∧ newOrder ∧ ¬timely) ↔ accrual < effective ∧ registered = true ∧ (lag > 30 ∨ certified = false)) ∧ (accrual = effective → ¬old) := by
  dsimp only
  grind

--@ 41493 41505 | 原国拒绝或无权可移除留居限制；仅实体应诉而未及时异议不自动满足拒绝路径 | 均受对人管辖，无明示服从，非决定全部权限
theorem foreignModification (refusal resident defends objected : Bool) :
    let ordinary := refusal = true
    let bar := resident = true ∧ ¬(defends = true ∧ objected = false) ∧ refusal = false
    (ordinary → ¬bar) ∧ (¬bar ∧ ¬ordinary ∧ resident = true ↔ refusal = false ∧ resident = true ∧ defends = true ∧ objected = false) := by
  dsimp only
  grind

--@ 41495 41497 41498 41499 41459 | 直接请求排除部门协助，不排私人代理及同条件免费法律援助；中央机关另有部门义务 | 居住要件及公约令已核，直接承认执行，前国已享及本地同类提供为独立条件
theorem directAssistance (direct foreignAid localAid hired : Bool) :
    let facilitated := direct = false
    let parity := direct = true ∧ foreignAid = true ∧ localAid = true
    let represented := hired = true ∨ parity
    ((represented ∧ ¬facilitated) ↔ direct = true ∧ (hired = true ∨ (foreignAid = true ∧ localAid = true))) ∧ (parity → ¬facilitated) := by
  dsimp only
  grind

--@ 41500 41502 | 缺席且无代理才须送达机会证明，事前通知制与事后救济制有别 | 命令正本或摘要等其他文件齐，兼验§708(b)(9)，非认定实际程序正义
theorem conventionDefault (appeared represented priorSystem priorProof appealProof : Bool) :
    let absent := appeared = false ∧ represented = false
    let proof := (priorSystem = true ∧ priorProof = true) ∨ (priorSystem = false ∧ appealProof = true)
    let complete := ¬absent ∨ proof
    (¬complete ↔ appeared = false ∧ represented = false ∧ ((priorSystem = true ∧ priorProof = false) ∨ (priorSystem = false ∧ appealProof = false))) ∧ (appeared = true → complete) := by
  dsimp only
  grind

--@ 41498 41502 41503 | 仅因无管辖、程序欺诈或缺席通知瑕疵拒绝才触发另立等待，尚可分割部分仍须执行 | 实际采用唯一拒绝理由编号1至10，中央渠道申请另有部门义务，仅指剩余有效部分
theorem reestablish (ground : Nat) (central severable : Bool) :
    let waitNew := ground = 2 ∨ ground = 4 ∨ ground = 9
    let assist := waitNew ∧ central = true
    let enforcePart := severable = true
    (assist ∧ enforcePart ↔ central = true ∧ severable = true ∧ (ground = 2 ∨ ground = 4 ∨ ground = 9)) ∧ (ground = 8 → ¬waitNew) := by
  dsimp only
  grind

--@ 41501 41504 41507 | 外地异议待决时协议承认程序须停，而公约令异议不自动停；非英文另需译本 | 协议全文、可执行证明齐，令的异常情形只排除默认不停，限定分别待决的外庭挑战
theorem agreementPause (pending exceptional original english translated : Bool) :
    let filing := original = true ∧ (english = true ∨ translated = true)
    let halt := pending = true
    let noHalt := pending = true ∧ exceptional = false
    ((filing ∧ halt ∧ noHalt) ↔ pending = true ∧ exceptional = false ∧ original = true ∧ (english = true ∨ translated = true)) ∧ (original = false → ¬filing) := by
  dsimp only
  grind

--@ 41506 41462 41507 | 原文和英文翻译俱备且听证解除保密，公约个人资料目的限制仍独立 | 既有宣誓风险及封存，非英文，解除令已考量安全，限必要条件
theorem translationPurpose (original translated lifted samePurpose : Bool) :
    let documents := original = true ∧ translated = true
    let joint := documents ∧ lifted = true ∧ samePurpose = true
    ((documents ∧ lifted = true ∧ ¬joint) ↔ original = true ∧ translated = true ∧ lifted = true ∧ samePurpose = false) ∧ (lifted = false → ¬joint) := by
  dsimp only
  grind

--@ 41508 41509 | 刑事不扶养引渡不必有逃离事实，若要求前置证明则六十日前已启动或无效用二选一 | 麻州向外州提出，人在该州且已被控，兼容引渡规则，裁量非强制
theorem rendition (elapsed : Nat) (showing initiated futile : Bool) :
    let eligible := showing = false ∨ (initiated = true ∧ 60 ≤ elapsed) ∨ futile = true
    ((¬eligible) ↔ showing = true ∧ (initiated = false ∨ elapsed < 60) ∧ futile = false) ∧ (showing = true → futile = false → initiated = true → (eligible ↔ 60 ≤ elapsed)) := by
  dsimp only
  grind


def pool8 (ageA ageB cutoff : Nat) (issuePR uneconomic : Bool) : Bool :=
  decide (min ageA ageB < cutoff) && (issuePR || !uneconomic)

def actualPair (ageA ageB cutoff : Nat) : Bool × Bool :=
  let joint := pool8 ageA ageB cutoff false false
  (joint, joint)

def independentPair (ageA ageB cutoff : Nat) : Bool × Bool :=
  (decide (ageA < cutoff), decide (ageB < cutoff))

--@ 40733 40734 40735 40738 40739 | 具能力且依法签立并援引时适用签立日版本，年龄明示优先，后代代理不能用不经济例外 | 无配偶两在世子女；仅问本组§8初始集合持有，不处理另条持有、后续给付与终止
theorem statutoryChoice (ageA ageB cutoff : Nat) (capacity executed incorporates named issuePR uneconomic : Bool) :
    let operative := capacity = true ∧ executed = true ∧ incorporates = true
    let age := if named then cutoff else 23
    let result := operative ∧ pool8 ageA ageB age issuePR uneconomic = true
    (result ↔ capacity = true ∧ executed = true ∧ incorporates = true ∧
       (ageA < age ∨ ageB < age) ∧ (issuePR = true ∨ uneconomic = false)) := by
  simp [pool8]
  grind

--@ 40738 40739 | 两名健在子女等份，错以各自年龄独立判入§8信托，当且仅当阈值落于年龄之间产生差异 | 有效援引无配偶，不经济例外不适用，不把§8(c)后续分出份额当初始状态
theorem ageXor (ageA ageB threshold : Nat) :
    actualPair ageA ageB threshold ≠ independentPair ageA ageB threshold ↔
    min ageA ageB < threshold ∧ threshold ≤ max ageA ageB := by
  simp [actualPair, independentPair, pool8]
  omega

--@ 40734 40739 | 将遗嘱年龄条款从默认二十三改成另一值，两人的§8初始结果完全不变的充要条件 | 只改遗嘱指示，非州法修正；两份有效可比遗嘱，其他事实一致
theorem rewriteThreshold (ageA ageB revised : Nat) :
    actualPair ageA ageB 23 = actualPair ageA ageB revised ↔
    min ageA ageB < min 23 revised ∨ max 23 revised ≤ min ageA ageB := by
  simp [actualPair, pool8]
  omega

--@ 40738 40739 | 正确双人结果像恰为对角线，误写逐人审核后四对皆可，任一坐标单看无差别 | 固定同一阈值大于十八；在不同成年子女年龄事实间取像，不在固定年龄下假造多解
theorem jointImage (cut : Nat) (lo : 18 < cut) (x y : Bool) :
    ((∃ a b : Nat, 18 ≤ a ∧ 18 ≤ b ∧ actualPair a b cut = (x,y)) ↔ x = y) ∧
    (∃ a b : Nat, 18 ≤ a ∧ 18 ≤ b ∧ independentPair a b cut = (x,y)) := by
  constructor
  · constructor
    · rintro ⟨a,b,_,_,h⟩
      simp [actualPair] at h
      exact h.1.symm.trans h.2
    · intro eq
      subst y
      cases x
      · exact ⟨cut,cut,by omega,by omega,by simp [actualPair,pool8]⟩
      · exact ⟨18,18,by omega,by omega,by simp [actualPair,pool8,lo]⟩
  · refine ⟨if x then 18 else cut, if y then 18 else cut, ?_, ?_, ?_⟩
    · split <;> omega
    · split <;> omega
    · cases x <;> cases y <;> simp [independentPair,lo]

--@ 40739 40740 | 二十二岁和二十六岁均初始持有，二十六岁一人的§9年龄路径不触发；第二十三岁生日或受托人独立不经济认定可终止 | 阈值默认、两人均能管理财产、均健在，未提前全额分配，展示§8而非§9
theorem olderChild (elapsed : Nat) (stopEarly : Bool) :
    let thenPool := (22 + elapsed < 23 ∨ 26 + elapsed < 23) ∧ stopEarly = false
    actualPair 22 26 23 = (true,true) ∧ independentPair 22 26 23 = (true,false) ∧
      ¬ 26 + elapsed < 23 ∧ (thenPool ↔ elapsed = 0 ∧ stopEarly = false) := by
  dsimp only
  refine ⟨by decide, by decide, by omega, ?_⟩
  cases stopEarly <;> simp <;> omega


--@ 40726 40738 40739 | 一位年长子女与先亡子女留下的年幼孙辈均可按支分得份额，不能只因后者未满阈值触发全员信托 | 无配偶，两个支各一人，亲属身份已定，非§9个别留置
theorem issueVsChild (childAge grandAge threshold : Nat) :
    let statutory := childAge < threshold
    let allIssue := min childAge grandAge < threshold
    ((allIssue ∧ ¬statutory) ↔ grandAge < threshold ∧ threshold ≤ childAge) ∧ (statutory → allIssue) := by
  dsimp only
  grind

--@ 40739 40734 | 另定遗嘱年龄不会自动平移受托人优先考虑的二十三岁条件 | 分别检验该子女是否触发与优先考虑，另有年幼子女已触发§8，受托人有裁量
theorem agePriority (age cutoff : Nat) (disability : Bool) :
    let trigger := age < cutoff
    let favor := age < 23 ∨ disability = true
    ((trigger ∧ ¬favor) ↔ 23 ≤ age ∧ age < cutoff ∧ disability = false) ∧ (disability = false → (favor ∧ ¬trigger ↔ cutoff ≤ age ∧ age < 23)) := by
  dsimp only
  grind

--@ 40739 | 全额预分后受领人及其后代不得再分，部分预分必扣，按需求给付的可选扣减何时减少余额 | 毛份额正，§8(c)预分不超份额，需求给付仅计可冲抵的部分，结果下限零
theorem advanceCharge (share prior support : Nat) :
    let must := share-prior
    let optionalCut := share-prior-support
    prior ≤ share → (optionalCut < must ↔ prior < share ∧ 0 < support) ∧ (must = 0 ↔ prior = share) := by
  dsimp only
  omega

--@ 40727 40726 | 泛称行使指定权而非逐项指名仍可纳入法定遗嘱财产，越权或条件未满则否 | 限符合章节援引的遗嘱，指定财产不另排，除其他瑕疵
theorem appointmentScope (conditions inside express generalIntent : Bool) :
    let narrow := conditions = true ∧ inside = true ∧ express = true
    let exercise := conditions = true ∧ inside = true ∧ (express = true ∨ generalIntent = true)
    ((exercise ∧ ¬narrow) ↔ conditions = true ∧ inside = true ∧ express = false ∧ generalIntent = true) ∧ (inside = false → ¬exercise) := by
  dsimp only
  grind

--@ 40726 40736 | 分居法令或双签分居协议会排除幸存配偶，配偶本人任代表不得走不经济全额路径 | 有后代、当事人婚姻通常有效、余产足够，无选择权放弃，正额信托，无外法限制
theorem spouseTrust (decree dualSigned spousePR uneconomic : Bool) :
    let spouse := decree = false ∧ dualSigned = false
    let trust := spouse ∧ ¬(spousePR = false ∧ uneconomic = true)
    ((spouse ∧ ¬trust) ↔ decree = false ∧ dualSigned = false ∧ spousePR = false ∧ uneconomic = true) ∧ (spousePR = true → (trust ↔ spouse)) := by
  dsimp only
  grind

--@ 40736 40737 | 配偶直接取得余额半数与三十万之高者，余入信托再等分，非配偶可动用的最高初始本金分段变化 | 已先剔住宅及普通动产，余额以四美元单位给定，至少三十万，无拒受或不经济，配偶健在，无既往动支
theorem spouseReserve (units : Nat) :
    let direct := max 300000 (2*units)
    let fund := 4*units-direct
    let openShare := fund/2
    75000 ≤ units → (openShare = min units (2*units-150000)) ∧ (openShare = units ↔ 150000 ≤ units) ∧ (direct + 2*openShare = 4*units) := by
  dsimp only
  omega

--@ 40729 40731 | 配偶不能行使时成年子女过半可指定后任，仍受遗嘱或法院要求担保制约 | 依本章内文规则，合格继任者，原任辞职，不裁决一般担保规范优先
theorem successorMajority (adults votes : Nat) (spouseActs willBond courtBond : Bool) :
    let children := spouseActs = false ∧ adults < 2*votes
    let free := willBond = false ∧ courtBond = false
    children ∧ ¬free ↔ spouseActs = false ∧ adults < 2*votes ∧ (willBond = true ∨ courtBond = true) := by
  dsimp only
  grind

--@ 40730 40734 | 未有约束力或未正式申报不是兑现书面慈善承诺的单独障碍 | 私人代表判断遗愿为真，限本章权能，文书明示限制优先
theorem pledge (written intended excluded binding presented : Bool) :
    let statutory := written = true ∧ intended = true ∧ excluded = false
    let restrictive := statutory ∧ binding = true ∧ presented = true
    ((statutory ∧ ¬restrictive) ↔ written = true ∧ intended = true ∧ excluded = false ∧ (binding = false ∨ presented = false)) ∧ (excluded = true → ¬statutory) := by
  dsimp only
  grind

--@ 40721 | 有后代时配偶放弃遗嘱所取三分之一，价值超二万五部分限终身收益 | 仅动产净额为三的倍数，书面签字六个月内登记，无延展及§209第36条排除
theorem electiveThird (third month : Nat) :
    let capital := min third 25000
    let lifeBase := third-25000
    ((month ≤ 6 ∧ lifeBase > 0) ↔ month ≤ 6 ∧ 75000 < 3*third) ∧ (capital + lifeBase = third) := by
  dsimp only
  omega

--@ 40752 40753 40754 | 申请义务不保证立即发委任，十日期满、书面优先请求已接任具保、二十年不动单一账户分别制约 | 普通无遗嘱州内县产，无医疗指定，十日后按整日保守表示，排小额特轨
theorem publicLetters (days inactive : Nat) (noLocalHeir acceptedBond soleSavings : Bool) :
    let block := acceptedBond = true ∨ (soleSavings = true ∧ inactive ≥ 20) ∨ days ≤ 10
    let route := noLocalHeir = true ∧ ¬block
    (route ↔ noLocalHeir = true ∧ acceptedBond = false ∧ (soleSavings = false ∨ inactive < 20) ∧ days > 10) ∧ (days = 10 → ¬route) := by
  dsimp only
  grind

--@ 40755 40756 40744 | 取得委任前发现遗嘱可补偿善意费用，取得后证实遗嘱须换任；新任具格后交还令状，结清才交财产 | 比较两个时点，已发传票无医疗指定，善意含最佳利益，遗嘱发现且随后获准
theorem publicSuccession (priorLetters goodFaith successor settled : Bool) :
    let reimbursement := priorLetters = false ∧ goodFaith = true
    let surrender := priorLetters = true ∧ successor = true
    let payOver := surrender ∧ settled = true
    ¬(reimbursement ∧ surrender) ∧ (surrender ∧ ¬payOver ↔ priorLetters = true ∧ successor = true ∧ settled = false) := by
  dsimp only
  grind

--@ 40742 40743 40750 | 尾款应缴经结算通知一个月仍未缴须追担保，年度账目担保条款的法院豁免不自动免缴 | 限公管人已完成且应缴余额明确，按周年月日，比较担保年报与§11独立年报文字
theorem unremitted (balance paid months : Nat) (excused filed : Bool) :
    let debt := paid < balance ∧ months > 1
    let bondReport := excused = true ∨ filed = true
    ((debt ∧ bondReport ∧ filed = false) ↔ paid < balance ∧ months > 1 ∧ excused = true ∧ filed = false) ∧ (balance ≤ paid → ¬debt) := by
  dsimp only
  grind

--@ 40745 40757 40748 | 任满尚应完成旧案，死亡免职辞职后的继任对微额旧余额不能套小额免管 | 辖区内公管人已申请检查回报且具保，未清遗产，无独立任满后免职事件
theorem publicVacancy (value : Nat) (expired removed bond : Bool) :
    let finish := expired = true ∧ removed = false
    let newLetters := removed = true ∧ bond = true
    let smallPrior := value < 700 ∧ newLetters
    ¬(finish ∧ newLetters) ∧ (smallPrior ↔ value < 700 ∧ removed = true ∧ bond = true) := by
  dsimp only
  grind

--@ 40747 40750 | 缺清册满三月与无继承人二年推定有独立起点效果，登记资料可先触发报告 | 欠清册无免责，已得令，推定仅指无人申报时；月数按截止同日
theorem inventory (months : Nat) (noClaim recordShows : Bool) :
    let neglect := 3 < months
    let presumption := 24 < months ∧ noClaim = true
    let report := neglect ∧ recordShows = true
    ((report ∧ ¬presumption) ↔ 3 < months ∧ recordShows = true ∧ (months ≤ 24 ∨ noClaim = false)) ∧ (presumption → neglect) := by
  dsimp only
  grind

--@ 40748 40749 | 七百以下非前任余额才按小额轨，丧葬与合理费用可耗尽余额，免责任限实缴 | 假定有款即依法实缴、宣誓明细，1年内另提请求
theorem smallPublic (gross funeral cost months : Nat) (prior : Bool) :
    let small := gross < 700 ∧ prior = false
    let net := gross-funeral-cost
    let claim := small ∧ net > 0 ∧ months ≤ 12
    ((claim) ↔ gross < 700 ∧ prior = false ∧ funeral+cost < gross ∧ months ≤ 12) ∧ (gross = 700 → ¬claim) := by
  dsimp only
  grind

--@ 40767 40768 | 外来无遗嘱遗产不动产从本州，动产从原居州；早转部分动产不能仅看有原居州代表 | 本地管理，比较有境外代表转送路径，仅部分，早期无害及不损债权分开判断
theorem outStateEstate (realProperty representative debtsPaid noHarm safeCreditors : Bool) :
    let foreignLaw := realProperty = false
    let transmit := foreignLaw ∧ representative = true ∧ (debtsPaid = true ∨ (noHarm = true ∧ safeCreditors = true))
    ((transmit ∧ debtsPaid = false) ↔ realProperty = false ∧ representative = true ∧ debtsPaid = false ∧ noHarm = true ∧ safeCreditors = true) ∧ (realProperty = true → ¬transmit) := by
  dsimp only
  grind


--@ 40834 40846 40851 40854 40855 | 受扶养财产的交还时点分二十一岁和一般成年两路，§7有提名时例外回到二十一 | 本章实施后合法移转，§6无提名，§7可有；一般成年十八，死亡年龄为整岁时点
theorem custodyEnd (deathAge : Nat) (sectionSeven nominee : Bool) :
    let age := if sectionSeven = true ∧ nominee = true then 21 else 18
    let ends := min deathAge age
    ((18 < ends) ↔ sectionSeven = true ∧ nominee = true ∧ 18 < deathAge) ∧ (deathAge ≤ 18 → ends = deathAge) := by
  dsimp only
  split <;> grind

--@ 40845 40847 40848 | 州内联系与旧名称文书的补救路径不自动覆盖旧案延长，已归属权利和延长各可阻断旧案适用 | 比较转让前后两个真实时段，§21(2)用他州指定，§22(b)旧州法形式合格，联系按转让时
theorem transitionGift (post nexus necessary impaired extendsTerm : Bool) :
    let newly := post = true ∧ nexus = true ∧ necessary = true
    let earlier := post = false ∧ impaired = false ∧ extendsTerm = false
    ¬(newly ∧ earlier) ∧ (¬newly ∧ ¬earlier ↔ (post = true ∧ (nexus = false ∨ necessary = false)) ∨ (post = false ∧ (impaired = true ∨ extendsTerm = true))) := by
  dsimp only
  grind

--@ 40835 40852 40857 40836 | 同一未成年人及保管人的两笔不可撤赠与合为一管，移转人自行登记可选而交付路径要求另人或信托公司 | 同种记名证券，登记或交付文件均合规，限单人单笔、保管人其余条件合格
theorem securityGift (registered selfCustodian single sameChild sameAgent : Bool) :
    let ok := single = true ∧ (registered = true ∨ selfCustodian = false)
    let one := ok ∧ sameChild = true ∧ sameAgent = true
    ((one ∧ selfCustodian = true) ↔ single = true ∧ registered = true ∧ selfCustodian = true ∧ sameChild = true ∧ sameAgent = true) ∧ (registered = false → selfCustodian = true → ¬ok) := by
  dsimp only
  grind

--@ 40837 40838 40841 | 善意无知识第三方可免调查，但保管人取得不固定份额或非按份共有仍不满足该投资路径 | 主动购入不可分权益，非原物保留，审慎标准另须满足，不认定赔偿
theorem custodianInterest (common fixed inCapacity goodFaith knows : Bool) :
    let permitted := common = true ∧ fixed = true ∧ inCapacity = true
    let safe := goodFaith = true ∧ knows = false
    (safe ∧ ¬permitted ↔ goodFaith = true ∧ knows = false ∧ (common = false ∨ fixed = false ∨ inCapacity = false)) ∧ (knows = true → ¬safe) := by
  dsimp only
  grind

--@ 40839 40844 40842 | 满十四本人可请求支出及核账，旧案已定责仅挡再次请求分责；保管人无过错负个人侵权责任的条件不成立 | 仍在保管期，旧案未成年人或代表参诉，侵权另有责任基础，未推法院必准
theorem minorPetition (age : Nat) (adjudicated fault : Bool) :
    let standing := 14 ≤ age ∧ age < 21
    let allocate := standing ∧ adjudicated = false
    let shield := fault = false
    ((standing ∧ ¬allocate ∧ shield) ↔ 14 ≤ age ∧ age < 21 ∧ adjudicated = true ∧ fault = false) ∧ (age < 14 → ¬standing) := by
  dsimp only
  grind

--@ 40840 40843 | 赠与人保管可报合理开支但不得选择年度报酬，亦不得作为§18(b)成年继任指定 | 仅普通自然人，非信托公司，另无资格瑕疵，报酬已作当年选择
theorem transferorLimits (expenses compensation : Nat) (donor : Bool) :
    let total := expenses + if donor = true then 0 else compensation
    let eligible := donor = false
    ((total > expenses) ↔ eligible ∧ compensation > 0) ∧ (donor = true → total = expenses) := by
  dsimp only
  split <;> grind

--@ 40851 40853 40843 | 有授权且首名书面辞任时先循有效替补，不能直接跳到代表选任 | 遗嘱或信托两名顺位者，不能任事合并其他失格，转让时已确定
theorem nomineeOrder (authorized declined substitute : Bool) :
    let second := authorized = true ∧ declined = true ∧ substitute = true
    let choose := authorized = true ∧ declined = true ∧ substitute = false
    ((second ∨ choose) ↔ authorized = true ∧ declined = true) ∧ ¬(second ∧ choose) := by
  dsimp only
  grind

--@ 40854 40855 | 一万美元以上法院授权可补足无文书授权代表路径的金额条件，却非普通清算债务人无提名路径的明示例外 | 对照不同身份同额，监护人不存在，受领人为合格成年亲属，代表确认最佳利益且无冲突
theorem thresholdCustody (value : Nat) (authorized : Bool) :
    let representative := value ≤ 10000 ∨ authorized = true
    let debtor := value ≤ 10000
    (representative ∧ ¬debtor ↔ 10000 < value ∧ authorized = true) ∧ (value = 10000 → debtor ∧ representative) := by
  dsimp only
  grind

--@ 40843 40834 | 六十日期限只在保管人死亡且未指定继任、未成年人已满十四时影响自行指定权 | 未死亡前未成年，保管持续至二十一，年龄窗口稳定，法定监护人已愿任，逾期按无有效指定
theorem minorChoice (age day : Nat) :
    let youth := age < 21
    let chooses := youth ∧ 14 ≤ age ∧ day ≤ 60
    let fallback := youth ∧ (age < 14 ∨ 60 < day)
    ((chooses ∨ fallback) ↔ youth) ∧ ¬(chooses ∧ fallback) := by
  dsimp only
  omega

--@ 40881 40914 | 未遗赠不动产先承担动产缺口；遗嘱另序须兼顾债权人，已获合格保证则该出售许可阻断 | 无改变顺序的有效意旨，非遗赠变现价值已扣费用，检验对遗赠不动产的所需净额
theorem assetOrder (personal liabilities undevised : Nat) (bond : Bool) :
    let shortfall := liabilities-personal
    let further := if bond = true then 0 else shortfall-undevised
    ((0 < further) ↔ bond = false ∧ personal+undevised < liabilities) ∧ (further ≤ shortfall) := by
  dsimp only
  split <;> grind

--@ 40920 40918 40919 | 遗嘱另定债务付款即增副本要求；只需卖部分却会严重损余产可申请整体许可 | 立遗嘱，通常清单已足，法院已确认须售部分，非自动准许
theorem petitionFull (debtClause reorder copy harm : Bool) :
    let complete := ¬(debtClause = true ∨ reorder = true) ∨ copy = true
    let whole := complete ∧ harm = true
    ((whole ∧ copy = false) ↔ debtClause = false ∧ reorder = false ∧ copy = false ∧ harm = true) ∧ (debtClause = true → whole → copy = true) := by
  dsimp only
  grind

--@ 40915 40885 40881 | 债务本身可清偿而遗赠等致不足时，出售所需缺口与租金接管门槛分开 | 无配偶子女旧权，已通知，无另行命令，仅考察必要财政条件，§13保证足额
theorem rentVsSale (cash debt extras : Nat) (bond : Bool) :
    let rent := cash < debt ∧ bond = false
    let sale := cash < debt+extras ∧ bond = false
    (sale ∧ ¬rent ↔ bond = false ∧ debt ≤ cash ∧ cash < debt+extras) ∧ (rent → sale) := by
  dsimp only
  grind

--@ 40892 40904 40393 | 旧制第三份扣留依赖旧权可能存在；现代废除后此路径不产生扣留，欺诈土地追索五年另计 | 对照同一可追索土地价值三倍数，旧案须已有许可及潜在权利，非追溯废除既有权
theorem oldDower (years unit : Nat) (historical licensed : Bool) :
    let estateOpen := years ≤ 5
    let held := if estateOpen ∧ historical = true ∧ licensed = true then (3*unit)/3 else 0
    ((held > 0) ↔ years ≤ 5 ∧ historical = true ∧ licensed = true ∧ 0 < unit) ∧ (historical = false → held = 0) := by
  dsimp only
  split <;> grind

--@ 40882 40913 40912 | 个人送达十四日满足通常许可通知，不当然满足最高价终局推定所需的公告 | 无登记异议或已于命令前撤回，命令含标的条件，标价明确，考察法定条件
theorem decreePrice (lead : Nat) (published opposed withdrawn complete : Bool) :
    let permit := (lead ≥ 14 ∨ published = true) ∧ complete = true
    let presume := permit ∧ published = true ∧ (opposed = false ∨ withdrawn = true)
    ((permit ∧ ¬presume) ↔ permit ∧ (published = false ∨ (opposed = true ∧ withdrawn = false))) ∧ (presume → published = true) := by
  dsimp only
  grind

--@ 40886 40887 40888 | 私卖许可仍可转拍卖，三十日张贴与法院令三周公告二择一，证据宣誓书另看身份 | 许可已作，指定地全张贴、连续每周一次或满足令，副本已登记，其他人需法院许可
theorem auctionTransition (lead weeks : Nat) (order representative permitted : Bool) :
    let notice := lead ≥ 30 ∨ (order = true ∧ weeks ≥ 3)
    let evidence := representative = true ∨ permitted = true
    ((notice ∧ evidence ∧ lead < 30) ↔ lead < 30 ∧ order = true ∧ weeks ≥ 3 ∧ (representative = true ∨ permitted = true)) ∧ (order = false → notice → lead ≥ 30) := by
  dsimp only
  grind

--@ 40889 | 获准拍卖同受延期规则，超过一天又不超过十四天才出现一次当场宣告仍不足情形 | 择一延期，整体利益结论已具，有时间条件足以另告，无特别法
theorem adjournment (days : Nat) (announced extraNotice : Bool) :
    let valid := 0 < days ∧ days ≤ 14 ∧ announced = true ∧ (days ≤ 1 ∨ extraNotice = true)
    ((valid ∧ extraNotice = false) ↔ days = 1 ∧ announced = true ∧ extraNotice = false) ∧ (days ≥ 15 → ¬valid) := by
  dsimp only
  grind

--@ 40883 40916 40895 40896 | 监护人还债售产以动产不足为据，维持生活售产另看收入不足与有益认定 | 任命法院，近亲等通知均合格，无独立投资目的，仅比较入口
theorem wardDifferent (personal debts income needs : Nat) (notice beneficial : Bool) :
    let debtSale := personal < debts ∧ notice = true
    let supportSale := income < needs ∧ notice = true ∧ beneficial = true
    ((supportSale ∧ ¬debtSale) ↔ debts ≤ personal ∧ income < needs ∧ notice = true ∧ beneficial = true) ∧ (notice = false → ¬debtSale ∧ ¬supportSale) := by
  dsimp only
  grind

--@ 40897 40898 40899 40900 | 未成年人的投资性出售无监护人时由获权他人投资全额，扶养出售只投资剩余 | 朋友申请、法院授权他人，另与监护人扶养出售比较，管理投资均依命令或最佳判断
theorem investmentBalance (proceeds necessary : Nat) (guardian bond : Bool) :
    let otherInvest := if guardian = false then proceeds else 0
    let maintainInvest := proceeds-necessary
    let handover := guardian = true ∧ bond = true
    ((otherInvest > maintainInvest) ↔ guardian = false ∧ proceeds > 0 ∧ necessary > 0) ∧ (handover → otherInvest = 0) := by
  dsimp only
  split <;> grind

--@ 40902 40903 40905 40906 | 按揭令须定金额及利率，租赁令须定期限及金额；必要或适宜不替代遗产利益判断 | 已通知听审，遗产处分目的为清旧抵押，监护另有必要性，申请文件齐备
theorem instrument (amount rate term benefit necessary : Bool) :
    let decedent := amount = true ∧ rate = true ∧ benefit = true
    let wardMortgage := amount = true ∧ rate = true ∧ necessary = true
    let lease := amount = true ∧ term = true ∧ necessary = true
    (wardMortgage ∧ ¬decedent ↔ amount = true ∧ rate = true ∧ necessary = true ∧ benefit = false) ∧ (lease ∧ ¬wardMortgage ↔ amount = true ∧ term = true ∧ necessary = true ∧ rate = false) := by
  dsimp only
  grind

--@ 40907 | 一九九七年起死亡免税务证明，不免六个月届满要求 | 非州居民且无本地管理，外地任命文件、担保、通知及无害均满足，其他税务事项排除
theorem foreignExecutor (year months : Nat) (certificate : Bool) :
    let gate := 6 ≤ months ∧ (1997 ≤ year ∨ certificate = true)
    ((gate ∧ certificate = false) ↔ 1997 ≤ year ∧ 6 ≤ months ∧ certificate = false) ∧ (months < 6 → ¬gate) := by
  dsimp only
  grind

--@ 40901 40908 40909 | 本州监护可请求移交外地管理者时，不能同时称无本地任命以外州身份办证；外地担保认证只免另保 | 州外住所且有当地任用，本地财产，已提交认证任命，移交另需通知裁令
theorem guardianAbroad (domestic foreignBond authenticated newBond : Bool) :
    let outgoing := domestic = true
    let incoming := domestic = false ∧ ((foreignBond = true ∧ authenticated = true) ∨ newBond = true)
    ¬(outgoing ∧ incoming) ∧ (incoming ∧ newBond = false ↔ domestic = false ∧ foreignBond = true ∧ authenticated = true ∧ newBond = false) := by
  dsimp only
  grind


--@ 40999 40982 | 同一正额租金，文书要求全归本金且未授裁量时，平列执行§3(a)(1)与(3)字面析取会使收入数额无解 | 限普通§14租金非押金，不走营业另账、调整或特别授权；测试平列模型，非法院结论
theorem rentCommands (rent : Nat) (different discretion : Bool) :
    let invokeChapter := different = false ∨ discretion = false
    ((∃ income : Nat, (different = true → income = 0) ∧ (invokeChapter → income = rent)) ↔ different = false ∨ discretion = true ∨ rent = 0) := by
  dsimp only
  constructor
  · rintro ⟨income,h1,h2⟩; grind
  · intro h; refine ⟨if different then 0 else rent, ?_⟩; split <;> grind

--@ 40999 40982 | 不改析取而优先文书，和把默认门改合取在有文书无裁量时均恢复文书效果，但在无不同规则有裁量时后者漏明文兜底 | 比较两种形式化选择，不主张修法；裁量未行使，非押金，金额正，收入不超租金
theorem rentRepair (rent : Nat) (different discretion : Bool) :
    let guarded := different = false ∧ (different = false ∨ discretion = false)
    let changed := different = false ∧ discretion = false
    ((guarded ↔ changed) ↔ different = true ∨ discretion = false) ∧ ((∃ income : Nat, income ≤ rent ∧ (different = true → income = 0) ∧ (changed → income = rent) ∧ income ≠ (if different = true then 0 else rent)) ↔ different = false ∧ discretion = true ∧ 0 < rent) := by
  dsimp only
  constructor
  · grind
  · constructor
    · rintro ⟨income,h1,h2,h3,h4⟩; split at h4 <;> grind
    · intro h; refine ⟨0, ?_⟩; split <;> grind

--@ 40986 | 定额强制且为全部可得的未定性款项会同时满足前句十分之一与后句全归本金条件 | 限§18(b)，以十倍最小单位，非行使提取权，无婚姻扣除调整、§19或§17，仅两句并列读法
theorem finalPayment (units : Nat) (required entire : Bool) :
    let tenPercent := required = true
    let allCapital := required = false ∨ entire = true
    ((∃ income : Nat, (tenPercent → income = (10*units)/10) ∧ (allCapital → income = 0)) ↔ required = false ∨ entire = false ∨ units = 0) := by
  dsimp only
  constructor
  · rintro ⟨n,h1,h2⟩; grind
  · intro h; refine ⟨if required then units else 0, ?_⟩; split <;> grind

--@ 40986 | 优先全额清结句与优先强制部分句，仅在全额且正额强制支付时相异 | 无定性、无调整，输入为十倍单位，比较局部解释
theorem finalPriority (requiredUnits : Nat) (entire : Bool) :
    let specific := if entire = true then 0 else requiredUnits
    let requiredFirst := if 0 < requiredUnits then requiredUnits else 0
    ((specific = requiredFirst) ↔ entire = false ∨ requiredUnits = 0) ∧ ((specific < requiredFirst) ↔ entire = true ∧ requiredUnits > 0) := by
  dsimp only
  split <;> split <;> grind

--@ 40985 40989 41000 | 非微量特许费九成归本金，余一成改全本的轻微推定有两个独立比例，涉及改变固定年金另限 | 假设法定推定未反驳并采纳，无其他§4(c)事由，特许费额十倍最小单位，净收入为正
theorem smallRoyalty (units netIncome asset fund : Nat) (annuityChange : Bool) :
    let assumed := 10*units < netIncome ∨ 10*asset < fund
    let mayMove := assumed ∧ annuityChange = false
    let moved := if mayMove then 10*units else 9*units
    ((9*units < moved) ↔ 0 < units ∧ annuityChange = false ∧ (10*units < netIncome ∨ 10*asset < fund)) ∧ (10*units = netIncome → 10*asset = fund → moved = 9*units) := by
  dsimp only
  split <;> grind

--@ 40988 40993 40983 | 同一资产担保证券全部清算按一期或跨期给付，收入由零变十分之一；改会计年界的影响恰在跨期状态翻转时 | 两笔均不含标识收益，非首尾短期、无微小调整，总额十倍，单一候选边界归后期，§15排除§24
theorem assetPeriods (first lastDay oldBoundary newBoundary units : Nat) :
    let old := if first < oldBoundary ∧ oldBoundary ≤ lastDay then units else 0
    let revised := if first < newBoundary ∧ newBoundary ≤ lastDay then units else 0
    ((old ≠ revised) ↔ 0 < units ∧ ¬((first < oldBoundary ∧ oldBoundary ≤ lastDay) ↔ (first < newBoundary ∧ newBoundary ≤ lastDay))) := by
  dsimp only
  split <;> split <;> omega

--@ 40978 40979 | 信托购买投资实体权益的现金分配按实体规则，部分清算不能仅凭收益标签归收入 | 非§24证券、无换回，资本利得股息限法定实体，不影响其他普通非购入信托分配
theorem entityReturn (money : Nat) (purchased liquidation capitalGain labeledIncome : Bool) :
    let entity := if liquidation = true ∨ capitalGain = true then 0 else money
    let passthrough := if labeledIncome = true then money else 0
    let lawful := if purchased = true then entity else passthrough
    ((lawful < passthrough) ↔ purchased = true ∧ (liquidation = true ∨ capitalGain = true) ∧ labeledIncome = true ∧ money > 0) := by
  dsimp only
  split <;> split <;> grind

--@ 40980 40982 40996 | 普通租金可分收益不能包含仍可退押金；合规另账后不得再走§27折旧 | 保证金义务未清，非营业另账时按§14、§27；非遗产管理，折旧额已判合理
theorem rentalBooks (rent deposit : Nat) (separate residence : Bool) :
    let ordinary := separate = false
    let depreciation := separate = false ∧ residence = false
    (ordinary ∧ rent+deposit > rent ∧ ¬depreciation ↔ separate = false ∧ deposit > 0 ∧ residence = true) ∧ (separate = true → ¬depreciation) := by
  dsimp only
  grind

--@ 40981 40991 40992 | 低收益本身不把出售所得改成收入，期权权利金也归本金，婚姻保障要求另有条件 | 普通本金资产出售加交割型期权授予，无其他收益分配规则，比较扣除资格与不足条件
theorem disposition (sale premium : Nat) (deduction insufficient : Bool) :
    let special := deduction = true ∧ insufficient = true
    let principal := sale+premium
    ((¬special ∧ principal > sale) ↔ (deduction = false ∨ insufficient = false) ∧ 0 < premium) ∧ (deduction = false → ¬special) := by
  dsimp only
  grind

--@ 40984 40994 40995 | 保单红利跟随保费来源，收入损失赔款独立归收入；定期承保本金损失保费从收益付 | 保险费按§25、26确定，非§12营业，赔款仅两类，红利非赔款
theorem premiumReturn (dividend proceeds : Nat) (incomePremium incomeLoss : Bool) :
    let lawful := (if incomePremium = true then dividend else 0) + (if incomeLoss = true then proceeds else 0)
    let wrong := if incomePremium = true then dividend+proceeds else 0
    ((lawful = wrong) ↔ (incomePremium = true ↔ incomeLoss = true) ∨ proceeds = 0) := by
  dsimp only
  cases incomePremium <;> cases incomeLoss <;> simp <;> omega

--@ 40990 | 先扣合理耗竭，生长量边界只对非立木产生收益差异 | 标准方法，强制收益期间，未行使轻微重分类，不含租约
theorem timberSale (gross depletion removed growth : Nat) (standing : Bool) :
    let income := if standing = false ∧ removed ≤ growth then gross-depletion else 0
    ((income > 0) ↔ standing = false ∧ removed ≤ growth ∧ depletion < gross) ∧ (removed = growth → standing = false → income = gross-depletion) := by
  dsimp only
  split <;> grind

--@ 40994 40995 40997 | 非经常大额修缮先垫本金并回补，管理费两边分配合计不受暂垫影响 | 普通维修属收益支出，异常金额，仅期末已足额返还，不含直接偿债
theorem advanceRepayment (fee toIncome repair advance : Nat) :
    toIncome ≤ fee → advance ≤ repair → let firstIncome := toIncome + (repair-advance)
    let firstPrincipal := fee-toIncome+advance
    firstIncome+firstPrincipal = fee+repair ∧ firstIncome+advance = toIncome+repair ∧ firstPrincipal-advance = fee-toIncome := by
  intro h1 h2
  dsimp only
  omega

--@ 40998 40978 | 仅本金性质实体收款产生的税，即使名为所得税仍由本金承担，误按名称仅正额时改变分摊 | 限§29(a)(b)直接基于收款非穿透税，给定税额和现金普通收益或非现金本金
theorem taxLabel (tax : Nat) (cash incomeLabel : Bool) :
    let fromIncome := if cash = true then tax else 0
    let byName := if incomeLabel = true then tax else 0
    ((fromIncome = byName) ↔ tax = 0 ∨ (cash = true ↔ incomeLabel = true)) := by
  dsimp only
  cases cash <;> cases incomeLabel <;> simp <;> omega

--@ 41002 41003 | 先付定额受赠利息后按分配前未分本金比例分净收益，专赠不增加余产分母 | 两余产人按一比二，净额及利息三倍单位，分别扣专赠，§6(4)异常转引见说明
theorem netIncome (units interestUnits : Nat) :
    let first := (3*units - 3*interestUnits)/3
    let second := (3*units - 3*interestUnits)*2/3
    (first + second = 3*units - 3*interestUnits) ∧ (first > 0 ↔ interestUnits < units) ∧ (units < interestUnits → first = 0) := by
  dsimp only
  omega

--@ 41004 41005 | 遗嘱信托死亡次日起，即使管理未毕，定期到期收入与遗产死亡日分界恰一致 | 无另定日期、无专赠，对比生前同日移转会在当天不同
theorem postDeathDue (death due : Nat) :
    let testamentary := death + 1 ≤ due
    let estate := death < due
    let lifetime := death ≤ due
    (testamentary ↔ estate) ∧ ((lifetime ∧ ¬testamentary) ↔ due = death) := by
  dsimp only
  omega

--@ 41006 | 撤销权恰百分之五不触发未分收益转本，超过后只转权利对应的部分 | 强制收入权益终止，受益人仍生存，文书未另处分，金额按已有归属分列
theorem revocationFraction (percent subject otherIncome : Nat) :
    let payout := if percent > 5 then otherIncome else subject+otherIncome
    ((payout < subject+otherIncome) ↔ percent > 5 ∧ 0 < subject) ∧ (percent = 5 → payout = subject+otherIncome) := by
  dsimp only
  split <;> omega


--@ 40922 40941 40968 | 合资格异地机构以名义人登记证券的明示限制与共同基金投资的一般禁止并不等同 | 文书或命令仅默示排除共同基金，法定投资套语单独不算禁止，其他条件已具
theorem nominee (expressLimit impliedFund fundBar : Bool) :
    let mayNominee := expressLimit = false
    let mayPool := fundBar = false ∧ impliedFund = false
    ((mayNominee ∧ ¬mayPool) ↔ expressLimit = false ∧ (impliedFund = true ∨ fundBar = true)) ∧ (impliedFund = true → ¬mayPool) := by
  dsimp only
  grind

--@ 40933 40729 | 遗漏必要受托人经通知法院可补，法定遗嘱无适任备用时授权代表另行任用 | 普通遗嘱与有效援引遗嘱两种途径，不预断优先性
theorem omittedTrustee (necessary notice statutory alternate : Bool) :
    let court := necessary = true ∧ notice = true
    let representative := statutory = true ∧ alternate = false
    (court ∧ ¬representative ↔ necessary = true ∧ notice = true ∧ (statutory = false ∨ alternate = true)) ∧ (representative ∧ ¬court ↔ statutory = true ∧ alternate = false ∧ (necessary = false ∨ notice = false)) := by
  dsimp only
  grind

--@ 40934 40935 | 善意保全变现仍需书面双多数，单计头数误多纳入金额不过半的组合 | 历史转引c.216，排担保和优先债务，财产全转、通知存档和其他要件已合，限文字
theorem creditorVote (assenting total amount value : Nat) (care : Bool) :
    let byCount := care = true ∧ 2*assenting > total
    let protectedAct := byCount ∧ 2*amount > value
    ((byCount ∧ ¬protectedAct) ↔ care = true ∧ total < 2*assenting ∧ 2*amount ≤ value) ∧ (2*amount = value → ¬protectedAct) := by
  dsimp only
  grind

--@ 40935 | 资产负债任一超五千触发特定声明，非同意者仅在债权超三百时入列 | 条款要求，分配前整日，依原文不评价破产优先
theorem statementThreshold (assets debts claim lead : Nat) (assent : Bool) :
    let required := (5000 < assets ∨ 5000 < debts) ∧ (assent = true ∨ 300 < claim)
    ((required ∧ lead < 15 ∧ assent = false) ↔ max assets debts > 5000 ∧ claim > 300 ∧ lead < 15 ∧ assent = false) ∧ (claim = 300 → required → assent = true) := by
  dsimp only
  grind

--@ 40936 | 债权人信托解除入口要求文书早于听证六年以上，不能用启动日替代 | 立契后整月同日，外人债务已清或满意安排且证实，愿结清，通知和法院前提另具
theorem trustEnd (filing hearing : Nat) (certified willing : Bool) :
    let actual := 72 < hearing ∧ certified = true ∧ willing = true
    let early := 72 < filing ∧ certified = true ∧ willing = true
    ((actual ∧ ¬early) ↔ filing ≤ 72 ∧ 72 < hearing ∧ certified = true ∧ willing = true) ∧ (hearing = 72 → ¬actual) := by
  dsimp only
  grind

--@ 40937 40938 | 连续前三年逐年超二万五与三年平均超额的差集，须在有偿本州客户签署前披露 | 已知即将签署且属信托业务，年毛酬，非无偿
theorem feeDisclosure (yearA yearB yearC : Nat) (inScope : Bool) :
    let actual := inScope = true ∧ 25000 < min yearA (min yearB yearC)
    let averaged := inScope = true ∧ 75000 < yearA+yearB+yearC
    (actual → averaged) ∧ ((averaged ∧ ¬actual) ↔ averaged ∧ (yearA ≤ 25000 ∨ yearB ≤ 25000 ∨ yearC ≤ 25000)) := by
  dsimp only
  grind

--@ 40948 40961 40965 | 二万以上代无能力人移转须获准，合格后依法按无能力管理，原受其扶养者可列考虑 | 无财产监护人或另指定，合格近亲或信托公司，受托已接受，支用仍为裁量
theorem incapacityTrust (amount : Nat) (approved wasDependent : Bool) :
    let transfer := amount ≤ 20000 ∨ approved = true
    let eligible := transfer ∧ wasDependent = true
    ((eligible ∧ amount > 20000) ↔ approved = true ∧ wasDependent = true ∧ amount > 20000) ∧ (wasDependent = false → ¬eligible) := by
  dsimp only
  grind

--@ 40956 40958 40957 | 本人受益须另人作受托人，自我宣告不得仅为自身；有州内营业主地的联系在迁走后保留 | 原时点有州内联系，交付或登记按§18(a)(1)格式，宣告按§2(b)另合格
theorem createCustody (transfer selfBenefit delivered recorded nexus : Bool) :
    let creation := (transfer = true ∧ (delivered = true ∨ recorded = true)) ∨ (transfer = false ∧ selfBenefit = false)
    let governed := creation ∧ nexus = true
    ((governed ∧ selfBenefit = true) ↔ nexus = true ∧ transfer = true ∧ selfBenefit = true ∧ (delivered = true ∨ recorded = true)) ∧ (transfer = false → selfBenefit = true → ¬governed) := by
  dsimp only
  grind

--@ 40959 40960 40963 | 未来事件到来仍不替代受托接受，未丧失能力的受益人可作有约束管理指令 | 书面指定，所列顺位受让人，未按§10拟制无能力，有效受托指令
theorem beneficiaryControl (event express implied incapacitated : Bool) :
    let obligations := event = true ∧ (express = true ∨ implied = true)
    let follow := obligations ∧ incapacitated = false
    ((follow ∧ express = false) ↔ event = true ∧ express = false ∧ implied = true ∧ incapacitated = false) ∧ (obligations ∧ ¬follow ↔ obligations ∧ incapacitated = true) := by
  dsimp only
  grind

--@ 40962 40955 | 共同受益有独立等份，死亡时有效末份指令先于存活取得，后者先于文书一般指定 | 两位，存活者有能力，婚姻推定未推翻，无法定另设且无持续令
theorem lastDirection (lastWriting spouses expressSurvival designated : Bool) :
    let survivor := lastWriting = false ∧ (spouses = true ∨ expressSurvival = true)
    let residue := lastWriting = false ∧ ¬survivor ∧ designated = false
    ((residue) ↔ lastWriting = false ∧ spouses = false ∧ expressSurvival = false ∧ designated = false) ∧ (lastWriting = true → ¬survivor) := by
  dsimp only
  grind

--@ 40949 40950 40842 | 两种保管合同均披露身份并指明账户可避本项个人责任例外，缺一时否定语义可能分叉 | 正当订约，§201A(17)把fails辖于并列整体与分别否定仅作文义敏感性，§203B第三人调查豁免另算
theorem capacityDisclosure (reveal identify goodFaith knows : Bool) :
    let strict := reveal = true ∧ identify = true
    let relaxed := reveal = true ∨ identify = true
    let third := goodFaith = true ∧ knows = false
    ((relaxed ∧ ¬strict ∧ third) ↔ ¬(reveal = true ↔ identify = true) ∧ goodFaith = true ∧ knows = false) ∧ (strict → relaxed) := by
  dsimp only
  grind

--@ 40954 40953 | 充分披露最终账后两年与无充分披露终止后三年取不同起点，终账欺诈另五年 | 受益人始终成年有能力且在世，无既判或先行阻断，终止后月数
theorem finalReport (file receipt : Nat) :
    let disclosed := file ≤ receipt+24
    let absent := file ≤ 36
    let fraud := file ≤ 60
    ((disclosed ∧ ¬absent) ↔ 36 < file ∧ file ≤ receipt+24) ∧ (receipt ≤ 12 → disclosed → absent) ∧ (absent → fraud) := by
  dsimp only
  omega

--@ 41097 41103 | 人死亡未履行书面让与与遗嘱指定同意人死亡是不同途径，后者要求全体同意 | 比较同一土地的替代事由，不从衡平管辖推具体履行
theorem conveyDeath (written deadSeller deadConsenter allAgree : Bool) :
    let equity := written = true ∧ deadSeller = true
    let privateSale := deadConsenter = true ∧ allAgree = true
    ((equity ∧ deadConsenter = true ∧ ¬privateSale) ↔ written = true ∧ deadSeller = true ∧ deadConsenter = true ∧ allAgree = false) ∧ (privateSale → allAgree = true) := by
  dsimp only
  grind

--@ 41100 41124 | 信托墓地可申请最高法院命令，代表处分墓地地段另需全部利害人通知 | 比较专门列举的管辖请求，非排他
theorem cemetery (trustLot estateLot petitioner noticeAll : Bool) :
    let high := trustLot = true ∧ petitioner = true
    let probate := estateLot = true ∧ noticeAll = true
    ((high ∧ estateLot = true ∧ ¬probate) ↔ trustLot = true ∧ estateLot = true ∧ petitioner = true ∧ noticeAll = false) ∧ (estateLot = false → ¬probate) := by
  dsimp only
  grind

--@ 41104 41106 | 逆权来源质疑受管辖与契据要件制约，继受人追索另有五年，自监护终止算可迟于出售 | 从监护出售日起按整月，无失能或州外例外，债务许可效力另按§21
theorem soldTitle (endAt action : Nat) (licensed deed adverse : Bool) :
    let shield := licensed = true ∧ deed = true ∧ adverse = true
    let inTime := adverse = false ∧ action ≤ endAt+60
    ¬(shield ∧ inTime) ∧ ((inTime ∧ 60 < action) ↔ adverse = false ∧ 60 < action ∧ action ≤ endAt+60) := by
  dsimp only
  grind

--@ 41107 41108 41109 | 任命无效仍须报账；补证不能突破原先权限，另一路衡平法院可撤销或确认不当然优先 | 当事人有适格请求，程序瑕疵致原任命确实无效，相关资产已接手
theorem ratification (amount : Nat) (notice originalPower affected : Bool) :
    let ordinary := notice = true ∧ originalPower = true ∧ affected = true
    let equity := affected = true
    let duty := amount > 0
    (equity ∧ ¬ordinary ∧ duty ↔ affected = true ∧ (notice = false ∨ originalPower = false) ∧ amount > 0) ∧ (originalPower = false → ¬ordinary) := by
  dsimp only
  grind

--@ 41110 | 遗漏出售通知宣誓书且无法取得，仍须实际通知并经公告听审方可补作裁定 | 有利害关系及合式申请，不推法院必须补救
theorem missingProof (missing impossible hearing actuallyGiven : Bool) :
    let start := missing = true ∧ impossible = true
    let cure := start ∧ hearing = true ∧ actuallyGiven = true
    ((start ∧ ¬cure) ↔ missing = true ∧ impossible = true ∧ (hearing = false ∨ actuallyGiven = false)) ∧ (actuallyGiven = false → ¬cure) := by
  dsimp only
  grind

--@ 41111 41112 41117 | 指定权可部分释放，一般禁让不独自阻止，书面已送达仍未必可对抗本州土地第三人 | 非遗嘱创设，未明禁，非释放人，记录含公证和适当登记，未采用独立普通法方式
theorem releaseLand (consideration underSeal delivered recorded actual : Bool) :
    let valid := (consideration = true ∨ underSeal = true) ∧ delivered = true
    let bind := valid ∧ (recorded = true ∨ actual = true)
    (valid ∧ ¬bind ↔ (consideration = true ∨ underSeal = true) ∧ delivered = true ∧ recorded = false ∧ actual = false) ∧ (bind → valid) := by
  dsimp only
  grind

--@ 41113 41115 41116 | 一位受权人书面承诺仅在范围内行使也算部分释放，默认不减少另一人的权能 | 有效交付登记，双方原有权，文书明定联动时仅模拟相同范围限制
theorem jointPower (limited outside linkage : Bool) :
    let firstBlocked := limited = true ∧ outside = true
    let secondBlocked := firstBlocked ∧ linkage = true
    ((firstBlocked ↔ secondBlocked) ↔ limited = false ∨ outside = false ∨ linkage = true) ∧ (secondBlocked → firstBlocked) := by
  dsimp only
  grind

--@ 41125 40905 | 按揭授权令定利率和金额，抵押书须载许可及日期，出售权无替代作用 | 盖印及其他形式完备
theorem mortgageDecree (amount rate licensed dateIncluded sale : Bool) :
    let decree := amount = true ∧ rate = true
    let recitals := licensed = true ∧ dateIncluded = true
    ((decree ∧ sale = true ∧ ¬recitals) ↔ amount = true ∧ rate = true ∧ sale = true ∧ (licensed = false ∨ dateIncluded = false)) ∧ (dateIncluded = false → ¬recitals) := by
  dsimp only
  grind

--@ 41126 40908 | 外地监护可在有产县首档，首档后出售程序地点固定而标的可在另县 | 两县均有不动产，无同日争先，无本地监护
theorem foreignCounty (fileA fileB : Nat) (proceedA assetA : Bool) :
    let venue := (fileA < fileB ∧ proceedA = true) ∨ (fileB < fileA ∧ proceedA = false)
    let wrong := (proceedA = true ↔ assetA = true)
    fileA < fileB → ((venue ↔ wrong) ↔ assetA = true) := by
  dsimp only
  grind

--@ 41128 40758 40767 | 外来无遗嘱人的本州土地售后余额仍按不动产归属，公管人一般分配还受具保一年限制 | 无§10例外，费用债务已扣，同月周年，终结已具，非真实分割裁定
theorem saleSurplus (gross expense debt months : Nat) :
    let surplus := gross-expense-debt
    let distribute := months > 12 ∧ surplus > 0
    ((distribute) ↔ 12 < months ∧ expense+debt < gross) ∧ (months = 12 → ¬distribute) := by
  dsimp only
  omega


--@ 40363 40365 40451 | 普通法永续限制受明文排除，另有未排除原则可补充；后法能调和时对未排除部分适用补充而非默示废止 | 以待评原则是否旧永续规则、是否存在其他排除为输入，只测§105反废止保障
theorem supplement (oldRule otherOverride harmonizable : Bool) :
    let fills := oldRule = false ∧ otherOverride = false
    let preserved := fills ∧ harmonizable = true
    ((otherOverride = false ∧ harmonizable = true ∧ ¬preserved) ↔ oldRule = true ∧ otherOverride = false ∧ harmonizable = true) ∧ (preserved → oldRule = false) := by
  dsimp only
  grind

--@ 40668 40688 40689 | 旧案过渡仍保留联邦通知例外，电子可检索不足以推出获准电子送达 | 比较错误地从记录定义推授权时遇到的保留项，限§103(b)清单及本章授权
theorem electronicRecord (year : Nat) (retrievable listed : Bool) :
    let mistaken := retrievable = true
    let unexcluded := retrievable = true ∧ listed = false
    let old := year < 2015
    ((mistaken ∧ ¬unexcluded ∧ old) ↔ year < 2015 ∧ retrievable = true ∧ listed = true) ∧ (listed = true → ¬unexcluded) := by
  dsimp only
  grind

--@ 41082 40973 41085 | 漏看因技能陈述任用而非确有技能时，何种受托人即使忠实且公正仍违反使用义务 | 审慎投资另核，技能义务不推能力有无或损害
theorem investorDuties (count : Nat) (loyal impartial skilled relied used : Bool) :
    let basic := loyal = true ∧ (count < 2 ∨ impartial = true)
    let strict := basic ∧ ((skilled = false ∧ relied = false) ∨ used = true)
    let narrow := basic ∧ (skilled = false ∨ used = true)
    ((narrow ∧ ¬strict) ↔ loyal = true ∧ (count < 2 ∨ impartial = true) ∧ skilled = false ∧ relied = true ∧ used = false) ∧ (strict → narrow) := by
  dsimp only
  grind

--@ 41000 41001 40999 | 把法官另有偏好误当滥用的增量，限实体调整门槛齐备、仅有裁判偏好且无滥用认定 | 受托人认定必要，按收入定给付，公允困难和§4(c)阻却另给，仅问干预门槛
theorem abuseReview (prudent unable barred disagree abuse : Bool) :
    let gate := prudent = true ∧ unable = true ∧ barred = false
    let actual := gate ∧ abuse = true
    let novice := gate ∧ (disagree = true ∨ abuse = true)
    ((novice ∧ ¬actual) ↔ prudent = true ∧ unable = true ∧ barred = false ∧ disagree = true ∧ abuse = false) ∧ (actual → novice) := by
  dsimp only
  grind

--@ 40951 40953 | 无既定继任时受益人无能力或九十天未行动转财管人，继任者可申请前任核账 | 固定原任辞职，财产管理人存在且愿任，以受益人首次拟指定日为准
theorem successorTrustee (day : Nat) (incapacitated : Bool) :
    let choice := incapacitated = false ∧ day ≤ 90
    let conservator := incapacitated = true ∨ 90 < day
    ¬(choice ∧ conservator) ∧ (choice ∨ conservator) ∧ (day = 90 → (choice ↔ incapacitated = false)) := by
  dsimp only
  grind

--@ 41098 41099 | 法院认为申请或异议不合理可裁费用，均合理不妨碍利害人要求出售权人宣誓答复 | 已有许可，异议人已出庭并败诉，胜方主张费用，另有利害人要求说明
theorem objectorCosts (petitionBad challengeBad accountingAsked : Bool) :
    let costs := petitionBad = true ∨ challengeBad = true
    let oath := accountingAsked = true
    ((oath ∧ ¬costs) ↔ petitionBad = false ∧ challengeBad = false ∧ accountingAsked = true) ∧ (petitionBad = true → challengeBad = false → costs) := by
  dsimp only
  grind

--@ 41317 41327 | 旧契据选择切换新法须书面经公证登记，仅在非债务人主要住宅场景触及新法执行阻却 | 一九八〇年二月十一日前与其后，书面含双方签名卷页，必要品例外排除，不推旧法执行
theorem entiretyElection (old signed notarized recorded nonDebtorHome : Bool) :
    let elected := old = true ∧ signed = true ∧ notarized = true ∧ recorded = true
    let protectedByNew := (old = false ∨ elected) ∧ nonDebtorHome = true
    ((protectedByNew ∧ old = true) ↔ old = true ∧ signed = true ∧ notarized = true ∧ recorded = true ∧ nonDebtorHome = true) ∧ (old = false → (protectedByNew ↔ nonDebtorHome = true)) := by
  dsimp only
  grind

--@ 41317 41354 | 两种必要品文句按独立金额上限读时，正债权差异恰在超过一百或欠资格 | 家庭必要品、夫方单笔负债，固定共同财产语境，妻方未直接订约；仅比较字面责任范围，不主张实际适用
theorem necessaries (debt property : Nat) (knowledge consent : Bool) :
    let newer := debt
    let older := if 2000 ≤ property ∧ (knowledge = true ∨ consent = true) then min 100 debt else 0
    ((older < newer) ↔ 0 < debt ∧ (100 < debt ∨ property < 2000 ∨ (knowledge = false ∧ consent = false))) ∧ older ≤ newer := by
  dsimp only
  split <;> grind

--@ 41321 41322 41323 | 一方释放家宅与出让自有权益两途都可保护价款，未成年子女明文保护限家宅 | 已有相应许可并联署，依原文人物范围，保护方式为协议获准或无协议法院命令
theorem homesteadJoin (release convey agreement approved order : Bool) :
    let secured := (release = true ∨ convey = true) ∧ ((agreement = true ∧ approved = true) ∨ (agreement = false ∧ order = true))
    let children := release = true ∧ secured
    (secured ∧ ¬children ↔ release = false ∧ convey = true ∧ ((agreement = true ∧ approved = true) ∨ (agreement = false ∧ order = true))) ∧ (agreement = true → approved = false → ¬secured) := by
  dsimp only
  grind

--@ 41324 40911 | 普通共同或按份分割与夫妻整体产权处分两途不得串用，后者须另一方书面同意 | 分割限§17女性一方地产及相应代理，整体产权出售授权独立，不推现实性别限制
theorem partitionForm (entirety otherJoint consent : Bool) :
    let partition := entirety = false ∧ otherJoint = true
    let sale := entirety = true ∧ consent = true
    ¬(partition ∧ sale) ∧ (¬partition ∧ ¬sale ↔ (entirety = true ∧ consent = false) ∨ (entirety = false ∧ otherJoint = false)) := by
  dsimp only
  grind

--@ 41325 41329 41331 | 代理人参加特许释放的五年窗口，法院认定须保留时一半给付，申请地与登记地分开 | 配偶为本州人按居住县，命令有效，土地另县均登记，结论非登记效力，款为偶数
theorem homesteadReserve (months halfFunds : Nat) (residenceFiled needed allRecorded : Bool) :
    let route := residenceFiled = true ∧ months ≤ 60
    let reserved := if route ∧ needed = true then (2*halfFunds)/2 else 0
    ((reserved > 0 ∧ allRecorded = false) ↔ residenceFiled = true ∧ months ≤ 60 ∧ needed = true ∧ halfFunds > 0 ∧ allRecorded = false) ∧ (route → needed = true → reserved = halfFunds) := by
  dsimp only
  split <;> grind

--@ 41332 41333 | 结婚前有效书面财产限制，逾九十日未登记对外失效，对当事人等仍有保留 | 独立法律审查已通过，仅动产，清单充分，登记于婚后适当处，不推公平性
theorem marriageContract (lag : Nat) (priorWriting marriage registered insider : Bool) :
    let attached := priorWriting = true ∧ marriage = true
    let external := attached ∧ registered = true ∧ lag ≤ 90
    let effect := external ∨ (attached ∧ insider = true)
    (effect ∧ ¬external ↔ priorWriting = true ∧ marriage = true ∧ insider = true ∧ (registered = false ∨ lag > 90)) ∧ (marriage = false → ¬effect) := by
  dsimp only
  grind

--@ 41335 41336 | 外州夫妇分时迁入时共同居住起点取较迟日，先前取得财产不因迁入或配偶间有效转让而当然混同 | 依条文特定人物，后到即共同居住，比较本章一般转让权和§29共同居住起点
theorem relocation (firstDate secondDate saleDay : Nat) :
    let both := max firstDate secondDate ≤ saleDay
    let present := firstDate ≤ saleDay
    (present ∧ ¬both ↔ firstDate ≤ saleDay ∧ saleDay < secondDate) ∧ (both ↔ firstDate ≤ saleDay ∧ secondDate ≤ saleDay) := by
  dsimp only
  omega

--@ 41328 41353 41352 | 口头合同也可进入夫妻间契约诉讼明文授权，受托任职不要求配偶同意 | 假定妻为受托人，合同其他要件均具，§6不作为其他诉因之绝对禁止
theorem marriedCapacity (oral written between assent : Bool) :
    let action := (oral = true ∨ written = true) ∧ between = true
    let extraCondition := action ∧ assent = true
    (action ∧ ¬extraCondition ↔ (oral = true ∨ written = true) ∧ between = true ∧ assent = false) ∧ (between = false → ¬action) := by
  dsimp only
  grind

--@ 41355 41356 | 婚前起因与妻经营合同可并行排除夫方责任，已判决又增独立排除 | 不含另行保证、必要品、财产混同等，限条文列举排除
theorem oldDebt (cause marriage : Nat) (trade judgment : Bool) :
    let old := cause < marriage ∨ judgment = true
    let business := trade = true
    ((business ∧ ¬old) ↔ trade = true ∧ marriage ≤ cause ∧ judgment = false) ∧ (cause < marriage → old) := by
  dsimp only
  grind

--@ 41338 41339 | 弃养时州外自有地产经许可一年内出售与遗留对方财产处分入口不同 | 妻为州外居民，自有本州土地，弃养和手续均具，前同住地已离，另一案程序在审或单独申请
theorem abandoned (months : Nat) (insufficient ownDecree pending separatePetition : Bool) :
    let own := insufficient = true ∧ ownDecree = true ∧ months ≤ 12
    let other := insufficient = true ∧ (pending = true ∨ separatePetition = true)
    (other ∧ ¬own ↔ insufficient = true ∧ (pending = true ∨ separatePetition = true) ∧ (ownDecree = false ∨ months > 12)) ∧ (insufficient = false → ¬other) := by
  dsimp only
  grind

--@ 41340 41346 41348 40721 | 无正当理由不扶养可单独开启§32投诉，不自动导致§36配偶选择权丧失，原同住县有留居例外 | 充分事由另给，提出§36并获判才计失权，离开方改在本县起诉，无外法另行安排
theorem separateAward (failure desert justified judgment oldCountyOnly : Bool) :
    let support := failure = true ∨ desert = true ∨ justified = true
    let bar := (desert = true ∨ justified = true) ∧ judgment = true
    let filedHere := support ∧ oldCountyOnly = false
    ((filedHere ∧ ¬bar) ↔ (failure = true ∨ desert = true ∨ justified = true) ∧ oldCountyOnly = false ∧ ((desert = false ∧ justified = false) ∨ judgment = false)) ∧ (failure = true → desert = false → justified = false → ¬bar) := by
  dsimp only
  grind

--@ 41342 | 财产已保全不等于所有权已经移转，判决逾三月未履行且核证登记才有替代效果 | 已取得命令，衡平权利通知另满足，不推迟延自愿履行后果
theorem supportTitle (months : Nat) (complied registered attached : Bool) :
    let vest := months > 3 ∧ complied = false ∧ registered = true
    ((attached = true ∧ ¬vest) ↔ attached = true ∧ (months ≤ 3 ∨ complied = true ∨ registered = false)) ∧ (vest → registered = true) := by
  dsimp only
  grind

--@ 41344 41471 | 支持并行管辖不产生亲子身份管辖，不能凭本地扶养资格自动成为跨州亲子应诉法院 | 非同一案件，比较权限基础，排其他独立授权
theorem supportForum (existing district authorized : Bool) :
    let support := existing = false
    let parentage := district = false ∧ authorized = true
    ((support ∧ ¬parentage) ↔ existing = false ∧ (district = true ∨ authorized = false)) ∧ (district = true → ¬parentage) := by
  dsimp only
  grind

--@ 41349 | 可负担五百分点与不得认定私保合理的低收入或受助例外，重叠恰在费用合格且例外命中时 | 本州分居未离婚父母，费用收入同期间，子女在公保，§37私保令其他利益和无困难条件已具，例外优先读法
theorem privateHealth (cost income poverty miles : Nat) (massHealth : Bool) :
    let general := 20*cost ≤ income
    let excepted := 2*income ≤ 3*poverty ∨ massHealth = true
    let privateOk := general ∧ miles ≤ 15 ∧ ¬excepted
    ((general ∧ miles ≤ 15 ∧ ¬privateOk) ↔ 20*cost ≤ income ∧ miles ≤ 15 ∧ (2*income ≤ 3*poverty ∨ massHealth = true)) ∧ (2*income = 3*poverty → ¬privateOk) := by
  dsimp only
  grind

--@ 41350 | 独立证明严重一次与反复虐待均触发监护推定；探视同意条件不替代反证 | 已有谋杀另一方一级定罪时探视另读为独立条件，对照不同案件，§209A单方令不能单独作虐待证明
theorem violence (pattern serious rebutted age assent : Bool) :
    let presumption := (pattern = true ∨ serious = true) ∧ rebutted = false
    let visitationGate := age = true ∧ assent = true
    ((presumption ∧ visitationGate) ↔ (pattern = true ∨ serious = true) ∧ rebutted = false ∧ age = true ∧ assent = true) ∧ (rebutted = true → ¬presumption) := by
  dsimp only
  grind


--@ 40963 40964 | 本条受托权不涵盖非信义行使，遵守本人有效指令义务不因具有权能而免除 | §4已接受，未遵守有效指令为违反§7(b)，不推具体赔偿
theorem ownerPower (fiduciary capable complied agentOnly : Bool) :
    let power := fiduciary = true
    let disobey := capable = true ∧ agentOnly = false ∧ complied = false
    (power ∧ disobey ↔ fiduciary = true ∧ capable = true ∧ complied = false ∧ agentOnly = false) ∧ (capable = false ∧ agentOnly = true → ¬disobey) ∧ (fiduciary = false → ¬power) := by
  dsimp only
  grind

--@ 40917 40908 40910 | 同一有地县非任命地，外来监护备案后可依§33申请，境内§6明确授权另看任命；§35仍需通知时间地点 | 固定合格州外监护无本地任命，比较另一境内监护，已具其他出售要件，无特别例外
theorem foreignForum (appointedHere filed localLand noticeTime noticePlace : Bool) :
    let foreignGate := filed = true ∧ localLand = true
    let after := foreignGate ∧ noticeTime = true ∧ noticePlace = true
    ((after ∧ appointedHere = false) ↔ appointedHere = false ∧ filed = true ∧ localLand = true ∧ noticeTime = true ∧ noticePlace = true) ∧ (appointedHere = true ∧ ¬foreignGate ↔ appointedHere = true ∧ (filed = false ∨ localLand = false)) ∧ (foreignGate ∧ ¬after ↔ foreignGate ∧ (noticeTime = false ∨ noticePlace = false)) := by
  dsimp only
  grind

--@ 41345 41342 | 即使扶养判令已代替契据，不当然打开可支配工资的专门第三人扣押程序 | 已有分居扶养程序，普通财产保全条件另具，扣工资只测§36A专门诉状，逾期按完整月份观察且仍未履行
theorem ancillaryProcess (months : Nat) (recorded specialFiled : Bool) :
    let title := 3 < months ∧ recorded = true
    ((title ∧ specialFiled = false) ↔ 4 ≤ months ∧ specialFiled = false ∧ recorded = true) ∧ ((specialFiled = true ∧ ¬title) ↔ specialFiled = true ∧ (months ≤ 3 ∨ recorded = false)) := by
  dsimp only
  grind


--@ 40772 40778 40781 40780 | 通知财政长为当事人不能取代公告；出庭陈述不改变驳回与任命分支的费用分担 | 失踪人行踪不明、有形资产，申请合格，通知已载明必要信息，听审后两途互斥且费用仅指通知成本
theorem showCause (cost : Nat) (treasurer notices appointment : Bool) :
    let ok := treasurer = true ∧ notices = true
    let payer := if appointment = true then 0 else cost
    let receiver := if appointment = true then cost else 0
    (treasurer = true ∧ ¬ok ↔ treasurer = true ∧ notices = false) ∧ (payer + receiver = cost) ∧ (payer = receiver ↔ cost = 0) := by
  dsimp only
  split <;> grind

--@ 40781 40782 40783 40784 | 只存储蓄十年不动时公管人不得受任，私人受任的具保接管与另请增收不被同一限制阻断 | 无有形财产，唯一存款合格，其他人资格、授权催收、法院裁量有利，另取得财产后需增收授权
theorem absentDebt (idleMonths : Nat) (govt approved additional : Bool) :
    let capacity := govt = false ∨ idleMonths < 120
    let inventory := capacity ∧ approved = true
    let extra := inventory ∧ additional = true
    (inventory ∧ ¬extra ↔ (govt = false ∨ idleMonths < 120) ∧ approved = true ∧ additional = false) ∧ (120 ≤ idleMonths ∧ extra → govt = false) := by
  dsimp only
  grind

--@ 40785 40773 40775 | 失踪人及时主张后仅返余值，扶养和受托费用并扣；有动产一般出售权不替代土地出售程序 | 已占有、不属易腐等，动产缺省权未排除，土地需为已准支用筹款，申请与通知独立，已准支出且足额
theorem absenteeNet (gross upkeep fee : Nat) (realEstate petition notified : Bool) :
    let route := realEstate = false ∨ (petition = true ∧ notified = true)
    ((¬route) ↔ realEstate = true ∧ (petition = false ∨ notified = false)) ∧ (upkeep + fee ≤ gross → gross - upkeep - fee + (upkeep + fee) = gross ∧ (gross - upkeep - fee = gross ↔ upkeep = 0 ∧ fee = 0)) := by
  dsimp only
  grind

--@ 40776 40775 | 原定七年与迟任命后一年取较晚者；到期后裁令前之请求仍与裁令后分配未毕不同 | 失踪日起完整月数，任命、裁令、分完、主张分时，余额未结算，排同日，不估税额或推死亡
theorem absentClock (appointed ordered finished appearDate : Nat) :
    let due := if appointed ≤ 72 then 84 else appointed + 12
    (due = max 84 (appointed + 12)) ∧ (due > 84 ↔ appointed > 72) ∧ (due ≤ ordered ∧ ordered < finished ∧ due ≤ appearDate ∧ appearDate < finished ∧ appearDate ≠ ordered → ((appearDate < ordered ∨ (ordered < appearDate ∧ appearDate < finished)) ∧ ¬(appearDate < ordered ∧ ordered < appearDate))) := by
  dsimp only
  split <;> omega


--@ 40791 40818 40822 17888 | 已过应交日起二十四月且书面费用合格仍可能处于实收起二十四月不可执行期 | 普通持有人十一月一日为零，实际迟报与交付同日收讫，拟约时在后，整月同日，确认文式、未另延长，不推实体胜诉
theorem finderTime (delay agreement original fee : Nat) :
    let timelyReceipt := delay < agreement ∧ agreement ≤ delay + 24
    let facial := 24 < agreement ∧ 10 * fee ≤ original
    ((timelyReceipt ∧ facial) ↔ max delay 24 < agreement ∧ agreement ≤ delay + 24 ∧ 10 * fee ≤ original) ∧ (timelyReceipt ∧ facial → 0 < delay) ∧ (delay = 2 ∧ agreement = 25 ∧ original = 100 ∧ fee = 10 → timelyReceipt ∧ facial) := by
  dsimp only
  omega

--@ 17888 | 一万元担保仍不消除持有人前期调查利益冲突，代表申请须业主或法定代表直接接触，款只给业主 | 固定已按表登记的其他条件，观察三项必要条件，代表非所有人
theorem finderAgency (bond : Nat) (conflict direct toAgent : Bool) :
    let allowed := 10000 ≤ bond ∧ conflict = false
    let send := allowed ∧ direct = true
    let pay := send ∧ toAgent = false
    ((10000 ≤ bond ∧ ¬send) ↔ 10000 ≤ bond ∧ (conflict = true ∨ direct = false)) ∧ (pay → toAgent = false ∧ conflict = false) := by
  dsimp only
  grind

--@ 40818 40822 40793 40821 | 申报同时缴交，寿险的五月一日单看缴交上限合格却不满足严格提前申报；普通类截止当日则可，公告另顺延同月数 | 寿险与普通持有人，不含重组款，比各自起点的整月，已依书面请求准予同时整月顺延或无展期，假设保持不等号，不推豁免
theorem sameDayTurnover (extension filing publication : Nat) (life : Bool) :
    let report := if life = true then filing < extension else filing ≤ extension
    let joined := report ∧ filing ≤ extension
    extension ≤ 2 → ((filing ≤ extension ∧ ¬joined ↔ life = true ∧ filing = extension) ∧ (publication ≤ extension ∧ 0 < publication → publication ≤ 2 ∧ 0 < extension)) := by
  dsimp only
  split <;> grind

--@ 40818 40819 40821 | 逐项未达百元但合计百元时，合报不触发逐人六十日持有人通知，财政长有公共利益路径 | 两人各一项普通非票据，同一县可识别地址，公告只问低额例外，非误址
theorem noticeUnclaimed (first second leadDays : Nat) (interest : Bool) :
    let aggregate := first < 100 ∧ second < 100
    let post := (first ≥ 100 ∨ second ≥ 100) ∧ leadDays ≥ 60
    let publishFirst := first ≥ 100 ∨ interest = true
    aggregate ∧ first + second ≥ 100 → ¬post ∧ (publishFirst ↔ interest = true) ∧ 0 < first ∧ 0 < second := by
  dsimp only
  grind

--@ 40787 40788 40824 | 三年内申请未售应暂停，若此前已依法提前售则取市值与所得较高；处置前孳息另记 | §5B股票，售与申请不同月，实际清算完成时间为输入，孳息单列，比较时不重复计入
theorem unclaimedStock (file sale income market dividendDate : Nat) :
    let pause := file < sale
    let credited := dividendDate ≤ sale
    file < 36 ∧ file ≠ sale → ((¬pause ↔ sale < file ∧ sale < 36) ∧ (sale < file → (max income market > income ↔ market > income)) ∧ (dividendDate ≤ file ∧ pause → credited)) := by
  dsimp only
  omega

--@ 40787 40825 | 地方已接受替代程序且权属不清的十日通知与州重审后三十日决定不同，收件后均二十日上诉 | 固定地方已隔离款，州听证在先，比较相同长度的各段延迟，不把起点合并，非后续上诉
theorem cashAppeals (firstDelay appealDelay : Nat) :
    let town := firstDelay ≤ 10 ∧ appealDelay ≤ 20
    let state := firstDelay ≤ 30 ∧ appealDelay ≤ 20
    (town → state) ∧ (state ∧ ¬town ↔ 10 < firstDelay ∧ firstDelay ≤ 30 ∧ appealDelay ≤ 20) := by
  dsimp only
  omega

--@ 40789 40823 | 书面跨州追偿中票据看实际购买地，九十日审查；反向委托报酬按净值，不能扣业主份额 | 先看§8B(a)(3)票据且他州法接收，再对比§11(c)本州反向追偿，同样金额，不把两程序合一
theorem otherState (days recovered costs fee : Nat) (boughtThere addressThere : Bool) :
    let ticket := boughtThere = true ∧ days ≤ 90
    let cap := 10 * fee ≤ recovered - costs
    ((ticket ∧ addressThere = false) ↔ boughtThere = true ∧ addressThere = false ∧ days ≤ 90) ∧ (costs ≤ recovered → (cap ↔ 10 * fee + costs ≤ recovered) ∧ (cap ∧ fee > 0 → recovered - fee < recovered)) := by
  dsimp only
  grind

--@ 40790 40815 40820 | 票据适用§6C五年记录与逐日五百，非普通§7B留存；两日故意漏留的名义额超单次§12(c)报告处罚上限 | 报后期间、故意天数给定，另案漏报，善意只在后者，不含利息和检查费，仅法条缺省
theorem recordExposure (months days : Nat) (ticket goodFaith : Bool) :
    let special := ticket = true ∧ months < 60
    let ordinary := ticket = false ∧ months < 60
    let cap := if goodFaith = true then 0 else 500
    (¬(special ∧ ordinary)) ∧ (special → ((days * 500 > cap) ↔ days ≥ 2 ∨ (goodFaith = true ∧ days ≥ 1))) := by
  dsimp only
  split <;> grind

--@ 40796 40799 | 将双重否定限于现金的释放条与书面通知后州承担抗辩补偿分开 | 财产已交且第三人事后主张，合理遵章与弃置依据具备，§15A残句只作字面读法
theorem cashIndemnity (cash breach substandard written : Bool) :
    let defend := breach = false ∧ substandard = false ∧ written = true
    ((cash = true ∧ ¬defend) ↔ cash = true ∧ (breach = true ∨ substandard = true ∨ written = false)) ∧ (defend ∧ cash = false ↔ cash = false ∧ breach = false ∧ substandard = false ∧ written = true) := by
  dsimp only
  grind

--@ 40797 40809 | 只有寄出记录而无未退记录不能取得§5B(d)兴趣推定，影响交付副证要求 | 有证股权，连续超三年无其他行为，地点未知与否另给，持有人发证，排其他弃置
theorem evidenceStock (sent unreturned unknown : Bool) :
    let duplicateDue := unknown = true ∧ ¬(sent = true ∧ unreturned = true)
    ((duplicateDue ∧ sent = true) ↔ unknown = true ∧ sent = true ∧ unreturned = false) ∧ ((unknown = true ∧ ¬duplicateDue) ↔ unknown = true ∧ sent = true ∧ unreturned = true) := by
  dsimp only
  grind

--@ 40798 40814 | 旅行支票十五年后弃置处理费上限一元，无合同约定不能支持未兑付收费；存款另需事先通知 | 直接债务人，本州购买，无其他联系，对比同样有效约定及不豁免政策，§15C与§6B费用独立
theorem instrumentFee (months cents : Nat) (contract waiver prior : Bool) :
    let processCap := 180 < months ∧ cents ≤ 100
    let checkFee := contract = true ∧ waiver = false
    let depositFee := checkFee ∧ prior = true
    (checkFee ∧ ¬depositFee ↔ contract = true ∧ waiver = false ∧ prior = false) ∧ (months > 180 ∧ checkFee ∧ ¬processCap ↔ 180 < months ∧ contract = true ∧ waiver = false ∧ cents > 100) := by
  dsimp only
  grind


--@ 40803 40812 | 遗嘱设失效后处置，阻却遗赠本项；改存法院无请求时由存入时间控制，已提各项待结清 | 遗赠与法院存款分项比较，不判§2(b)，跨过完整三年观察，死亡到存款间隔，余额无主张
theorem bequestCourt (elapsed deposit settled : Nat) (remainder : Bool) :
    let gift := 36 < elapsed ∧ remainder = false
    let court := deposit + 36 < elapsed ∧ settled < elapsed
    ((court ∧ ¬gift) ↔ deposit + 36 < elapsed ∧ settled < elapsed ∧ remainder = true) ∧ ((gift ∧ ¬court) ↔ 36 < elapsed ∧ remainder = false ∧ elapsed ≤ max (deposit+36) settled) := by
  dsimp only
  grind

--@ 40804 40805 | 自动展期取最后有证同意的届满点，另一项活跃存款需约定地址书面联系才使不动推定失效 | 申报基准日自首期届满累计整月，近三年无§3其他动作，展期同意系雇员备忘证实，观察点避开周年
theorem renewConsent (elapsed extra : Nat) (consented other notice : Bool) :
    let plain := 36 < elapsed ∧ ¬(other = true ∧ notice = true)
    let actual := (if consented = true then extra else 0) + 36 < elapsed ∧ ¬(other = true ∧ notice = true)
    (actual → plain) ∧ (plain ∧ ¬actual ↔ plain ∧ consented = true ∧ elapsed ≤ extra + 36) := by
  dsimp only
  split <;> grind

--@ 40786 40807 40806 40813 | 一般债权取首次可请求，履约押金取返还事由，清算从最终分配只需一年；统一三年会漏列 | 固定§1A联系，非金融中介，独立三项均无主张，商户间结余例外仅属一般项，周年后观测
theorem differentStart (now demand refund finalDay : Nat) (commercial : Bool) :
    let ordinary := demand + 36 < now ∧ commercial = false
    let deposit := refund + 36 < now
    let liquid := finalDay + 12 < now
    (liquid ∧ ¬deposit ∧ ¬ordinary ↔ finalDay + 12 < now ∧ now ≤ refund + 36 ∧ (now ≤ demand + 36 ∨ commercial = true)) ∧ (liquid ∧ now ≤ finalDay + 36 → now - finalDay ≤ 36 ∧ now - finalDay > 12) := by
  dsimp only
  grind

--@ 40810 40816 | 同为分配款，保险改组取三日期最早且须寻找认定，可早于福利信托本身到期后三年 | 两笔均到期，福利无人领取无书信，其他表示有记录另给，改组无主，账户活动已依法识别，排联邦优先结论
theorem benefitClocks (now due contact activity : Nat) (effort recordInterest : Bool) :
    let insurance := min due (min contact activity) + 36 ≤ now ∧ effort = true
    let benefit := due + 36 ≤ now ∧ recordInterest = false
    ((insurance ∧ now < due + 36) ↔ effort = true ∧ min contact activity + 36 ≤ now ∧ now < due + 36) ∧ (benefit ∧ effort = true → insurance) := by
  dsimp only
  grind

--@ 40811 | 可充值卡五美元与不可充值百分之九十触发差异，原值五十美元时全域等价 | 部分已用仍有正余额，单位分，合法在期，充值卡假设未实际充值
theorem giftBalances (face left : Nat) :
    0 < left ∧ left < face → ((10 * left ≤ face ∧ ¬left ≤ 500 ↔ 500 < left ∧ 10 * left ≤ face) ∧ (face = 5000 → (left ≤ 500 ↔ 10 * left ≤ face)) ∧ (left ≤ 500 ∧ face < 10*left → face < 5000)) := by
  omega

--@ 40817 | 首期逾三年未领连及基础权和随后产生款，独立逐笔计龄错漏区间 | 仅两期同一权利、后者较晚且尚未推定，款均无主张，整月测点
theorem mineralLink (firstAge nextAge : Nat) :
    nextAge < firstAge → ((36 < firstAge ∧ ¬36 < nextAge) ↔ nextAge ≤ 36 ∧ 37 ≤ firstAge) ∧ (36 < nextAge → 36 < firstAge) := by
  omega

--@ 40795 40824 | 清算净款超五十万转普通基金，若仅看划转前余额会漏判预支条件 | 立法会期，均属已准或法院命令给付，余额已扣成本，单次先转后评估，授权非义务
theorem fundSweep (balance allowed ordered : Nat) :
    let available := min balance 500000
    ((balance ≥ allowed + ordered ∧ available < allowed + ordered) ↔ 500000 < allowed + ordered ∧ allowed + ordered ≤ balance) ∧ available + (balance - 500000) = balance := by
  dsimp only
  omega

end MA.Estate62
#print axioms MA.Estate62.fraudLimit
#print axioms MA.Estate62.presumedEnd
#print axioms MA.Estate62.allHolders
#print axioms MA.Estate62.minorVenue
#print axioms MA.Estate62.opposition
#print axioms MA.Estate62.minorProtection
#print axioms MA.Estate62.alienSpouse
#print axioms MA.Estate62.classGift
#print axioms MA.Estate62.substituteNotice
#print axioms MA.Estate62.futureDate
#print axioms MA.Estate62.disclaimJoint
#print axioms MA.Estate62.killer
#print axioms MA.Estate62.revival
#print axioms MA.Estate62.kinAfter
#print axioms MA.Estate62.contestCost
#print axioms MA.Estate62.debtVenue
#print axioms MA.Estate62.adjoiningJudge
#print axioms MA.Estate62.foreignFinding
#print axioms MA.Estate62.decline
#print axioms MA.Estate62.noticeScope
#print axioms MA.Estate62.compromise
#print axioms MA.Estate62.outbound
#print axioms MA.Estate62.creditorChoice
#print axioms MA.Estate62.missingWill
#print axioms MA.Estate62.informalTwoClocks
#print axioms MA.Estate62.restrain
#print axioms MA.Estate62.affidavit
#print axioms MA.Estate62.twoWills
#print axioms MA.Estate62.vacate
#print axioms MA.Estate62.deathEvidence
#print axioms MA.Estate62.bondNotice
#print axioms MA.Estate62.distDelay
#print axioms MA.Estate62.recovered
#print axioms MA.Estate62.performSale
#print axioms MA.Estate62.familyReceipt
#print axioms MA.Estate62.foreignDelivery
#print axioms MA.Estate62.powerNotOffice
#print axioms MA.Estate62.successor
#print axioms MA.Estate62.jurisdictionCap
#print axioms MA.Estate62.foreignService
#print axioms MA.Estate62.countryTransition
#print axioms MA.Estate62.interstateEvidence
#print axioms MA.Estate62.homeFallback
#print axioms MA.Estate62.connection
#print axioms MA.Estate62.emergencyEnd
#print axioms MA.Estate62.declineCosts
#print axioms MA.Estate62.noticeUnion
#print axioms MA.Estate62.parallelForum
#print axioms MA.Estate62.transferDelta
#print axioms MA.Estate62.registerPowers
#print axioms MA.Estate62.laterWriting
#print axioms MA.Estate62.eligibleTOD
#print axioms MA.Estate62.offerPresumption
#print axioms MA.Estate62.unanimousChange
#print axioms MA.Estate62.entityShield
#print axioms MA.Estate62.substituteLDPS
#print axioms MA.Estate62.accounting
#print axioms MA.Estate62.custodialTwo
#print axioms MA.Estate62.custodialEnd
#print axioms MA.Estate62.nonfeasance
#print axioms MA.Estate62.claimWindows
#print axioms MA.Estate62.changedStatus
#print axioms MA.Estate62.exculpation
#print axioms MA.Estate62.partnerDisclosure
#print axioms MA.Estate62.certificate
#print axioms MA.Estate62.testamentaryRules
#print axioms MA.Estate62.transferObjection
#print axioms MA.Estate62.requestNotice
#print axioms MA.Estate62.defaultSeat
#print axioms MA.Estate62.foreignTrust
#print axioms MA.Estate62.absenteePetition
#print axioms MA.Estate62.settlement
#print axioms MA.Estate62.representation
#print axioms MA.Estate62.selfTrust
#print axioms MA.Estate62.choiceLaw
#print axioms MA.Estate62.unknownBeneficiary
#print axioms MA.Estate62.oralMistake
#print axioms MA.Estate62.lastAnimal
#print axioms MA.Estate62.consentChange
#print axioms MA.Estate62.modifyType
#print axioms MA.Estate62.uneconomic
#print axioms MA.Estate62.overdue
#print axioms MA.Estate62.taxPower
#print axioms MA.Estate62.deathClaims
#print axioms MA.Estate62.trusteeDebt
#print axioms MA.Estate62.spouses
#print axioms MA.Estate62.revocationDefault
#print axioms MA.Estate62.contestClocks
#print axioms MA.Estate62.acceptance
#print axioms MA.Estate62.bondChoice
#print axioms MA.Estate62.voteAfterVacancy
#print axioms MA.Estate62.resignation
#print axioms MA.Estate62.removeTrustee
#print axioms MA.Estate62.compensation
#print axioms MA.Estate62.expenses
#print axioms MA.Estate62.loyalty
#print axioms MA.Estate62.portfolio
#print axioms MA.Estate62.prudentTerms
#print axioms MA.Estate62.delegation
#print axioms MA.Estate62.direction
#print axioms MA.Estate62.pooling
#print axioms MA.Estate62.successorDuties
#print axioms MA.Estate62.annualFee
#print axioms MA.Estate62.limitedTrustee
#print axioms MA.Estate62.creditSale
#print axioms MA.Estate62.proposalEnd
#print axioms MA.Estate62.babyForum
#print axioms MA.Estate62.visitation
#print axioms MA.Estate62.limitedAppearance
#print axioms MA.Estate62.continuing
#print axioms MA.Estate62.spouseDuration
#print axioms MA.Estate62.controlOrder
#print axioms MA.Estate62.creditTwice
#print axioms MA.Estate62.minorDirect
#print axioms MA.Estate62.currency
#print axioms MA.Estate62.forwarding
#print axioms MA.Estate62.centralService
#print axioms MA.Estate62.protectIdentity
#print axioms MA.Estate62.feePriority
#print axioms MA.Estate62.temporarySupport
#print axioms MA.Estate62.outOfStateProcedure
#print axioms MA.Estate62.paymentReroute
#print axioms MA.Estate62.directOrder
#print axioms MA.Estate62.jointWithholding
#print axioms MA.Estate62.sameProjection
#print axioms MA.Estate62.contestRegister
#print axioms MA.Estate62.filedVsComplete
#print axioms MA.Estate62.arrears
#print axioms MA.Estate62.ordinaryBar
#print axioms MA.Estate62.specialDeadline
#print axioms MA.Estate62.changeOrder
#print axioms MA.Estate62.duration
#print axioms MA.Estate62.retained
#print axioms MA.Estate62.modNotice
#print axioms MA.Estate62.foreignModification
#print axioms MA.Estate62.directAssistance
#print axioms MA.Estate62.conventionDefault
#print axioms MA.Estate62.reestablish
#print axioms MA.Estate62.agreementPause
#print axioms MA.Estate62.translationPurpose
#print axioms MA.Estate62.rendition
#print axioms MA.Estate62.statutoryChoice
#print axioms MA.Estate62.ageXor
#print axioms MA.Estate62.rewriteThreshold
#print axioms MA.Estate62.jointImage
#print axioms MA.Estate62.olderChild
#print axioms MA.Estate62.issueVsChild
#print axioms MA.Estate62.agePriority
#print axioms MA.Estate62.advanceCharge
#print axioms MA.Estate62.appointmentScope
#print axioms MA.Estate62.spouseTrust
#print axioms MA.Estate62.spouseReserve
#print axioms MA.Estate62.successorMajority
#print axioms MA.Estate62.pledge
#print axioms MA.Estate62.electiveThird
#print axioms MA.Estate62.publicLetters
#print axioms MA.Estate62.publicSuccession
#print axioms MA.Estate62.unremitted
#print axioms MA.Estate62.publicVacancy
#print axioms MA.Estate62.inventory
#print axioms MA.Estate62.smallPublic
#print axioms MA.Estate62.outStateEstate
#print axioms MA.Estate62.custodyEnd
#print axioms MA.Estate62.transitionGift
#print axioms MA.Estate62.securityGift
#print axioms MA.Estate62.custodianInterest
#print axioms MA.Estate62.minorPetition
#print axioms MA.Estate62.transferorLimits
#print axioms MA.Estate62.nomineeOrder
#print axioms MA.Estate62.thresholdCustody
#print axioms MA.Estate62.minorChoice
#print axioms MA.Estate62.assetOrder
#print axioms MA.Estate62.petitionFull
#print axioms MA.Estate62.rentVsSale
#print axioms MA.Estate62.oldDower
#print axioms MA.Estate62.decreePrice
#print axioms MA.Estate62.auctionTransition
#print axioms MA.Estate62.adjournment
#print axioms MA.Estate62.wardDifferent
#print axioms MA.Estate62.investmentBalance
#print axioms MA.Estate62.instrument
#print axioms MA.Estate62.foreignExecutor
#print axioms MA.Estate62.guardianAbroad
#print axioms MA.Estate62.rentCommands
#print axioms MA.Estate62.rentRepair
#print axioms MA.Estate62.finalPayment
#print axioms MA.Estate62.finalPriority
#print axioms MA.Estate62.smallRoyalty
#print axioms MA.Estate62.assetPeriods
#print axioms MA.Estate62.entityReturn
#print axioms MA.Estate62.rentalBooks
#print axioms MA.Estate62.disposition
#print axioms MA.Estate62.premiumReturn
#print axioms MA.Estate62.timberSale
#print axioms MA.Estate62.advanceRepayment
#print axioms MA.Estate62.taxLabel
#print axioms MA.Estate62.netIncome
#print axioms MA.Estate62.postDeathDue
#print axioms MA.Estate62.revocationFraction
#print axioms MA.Estate62.nominee
#print axioms MA.Estate62.omittedTrustee
#print axioms MA.Estate62.creditorVote
#print axioms MA.Estate62.statementThreshold
#print axioms MA.Estate62.trustEnd
#print axioms MA.Estate62.feeDisclosure
#print axioms MA.Estate62.incapacityTrust
#print axioms MA.Estate62.createCustody
#print axioms MA.Estate62.beneficiaryControl
#print axioms MA.Estate62.lastDirection
#print axioms MA.Estate62.capacityDisclosure
#print axioms MA.Estate62.finalReport
#print axioms MA.Estate62.conveyDeath
#print axioms MA.Estate62.cemetery
#print axioms MA.Estate62.soldTitle
#print axioms MA.Estate62.ratification
#print axioms MA.Estate62.missingProof
#print axioms MA.Estate62.releaseLand
#print axioms MA.Estate62.jointPower
#print axioms MA.Estate62.mortgageDecree
#print axioms MA.Estate62.foreignCounty
#print axioms MA.Estate62.saleSurplus
#print axioms MA.Estate62.supplement
#print axioms MA.Estate62.electronicRecord
#print axioms MA.Estate62.investorDuties
#print axioms MA.Estate62.abuseReview
#print axioms MA.Estate62.successorTrustee
#print axioms MA.Estate62.objectorCosts
#print axioms MA.Estate62.entiretyElection
#print axioms MA.Estate62.necessaries
#print axioms MA.Estate62.homesteadJoin
#print axioms MA.Estate62.partitionForm
#print axioms MA.Estate62.homesteadReserve
#print axioms MA.Estate62.marriageContract
#print axioms MA.Estate62.relocation
#print axioms MA.Estate62.marriedCapacity
#print axioms MA.Estate62.oldDebt
#print axioms MA.Estate62.abandoned
#print axioms MA.Estate62.separateAward
#print axioms MA.Estate62.supportTitle
#print axioms MA.Estate62.supportForum
#print axioms MA.Estate62.privateHealth
#print axioms MA.Estate62.violence
#print axioms MA.Estate62.ownerPower
#print axioms MA.Estate62.foreignForum
#print axioms MA.Estate62.ancillaryProcess
#print axioms MA.Estate62.showCause
#print axioms MA.Estate62.absentDebt
#print axioms MA.Estate62.absenteeNet
#print axioms MA.Estate62.absentClock
#print axioms MA.Estate62.finderTime
#print axioms MA.Estate62.finderAgency
#print axioms MA.Estate62.sameDayTurnover
#print axioms MA.Estate62.noticeUnclaimed
#print axioms MA.Estate62.unclaimedStock
#print axioms MA.Estate62.cashAppeals
#print axioms MA.Estate62.otherState
#print axioms MA.Estate62.recordExposure
#print axioms MA.Estate62.cashIndemnity
#print axioms MA.Estate62.evidenceStock
#print axioms MA.Estate62.instrumentFee
#print axioms MA.Estate62.bequestCourt
#print axioms MA.Estate62.renewConsent
#print axioms MA.Estate62.differentStart
#print axioms MA.Estate62.benefitClocks
#print axioms MA.Estate62.giftBalances
#print axioms MA.Estate62.mineralLink
#print axioms MA.Estate62.fundSweep
