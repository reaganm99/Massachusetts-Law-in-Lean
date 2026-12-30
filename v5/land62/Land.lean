import Std
namespace MA.Land62

--@ 40142 40148 | 无自身过失的登记利益被剥夺者有其他返还救济须先穷尽，违反信托和不当行使按揭出售权独立排除 | 假定他人登记、欺诈或列举错误及因果成立，专属基金之诉，非仅有损失
theorem assuranceEligibility (negligent other exhausted breach badSale : Bool) :
    let core := negligent = false ∧ (other = false ∨ exhausted = true)
    let allowed := core ∧ breach = false ∧ badSale = false
    ((core ∧ ¬allowed) ↔ core ∧ (breach = true ∨ badSale = true)) ∧ ((allowed ∧ exhausted = false) ↔ negligent = false ∧ other = false ∧ exhausted = false ∧ breach = false ∧ badSale = false) := by
  dsimp only
  grind

--@ 40143 40144 | 合并起诉不保证判决仍须合并，外部败诉者已被执行所得只在相应路径冲减基金 | 仅一外部人，财政长败诉，法官在对外不能判时已判单独，执行不足经认证，款不超判额
theorem partyAndRecovery (award collected : Nat) (outside canEnter : Bool) :
    let joint := outside = true ∧ canEnter = true
    let charge := if joint then award - collected else award
    collected ≤ award → ((outside = true ∧ ¬joint ↔ outside = true ∧ canEnter = false) ∧ (charge < award ↔ outside = true ∧ canEnter = true ∧ collected > 0) ∧ (charge + (if joint then collected else 0) = award)) := by
  dsimp only
  split <;> grind

--@ 40144 40145 40146 | §103认证支付后发生代位追偿，随后先补库款垫付，不足、恰足、盈余三种净结果算术统一 | 初始基金给定，库款足额，首笔收入为代位追偿，无利息或其他收支
theorem recoverySweep (due fund recovered : Nat) :
    let advance := due - fund
    let transfer := min recovered advance
    let retained := recovered - transfer
    (transfer + retained = recovered) ∧ (0 < retained ↔ advance < recovered) ∧ (advance - transfer = due - (fund + recovered)) := by
  dsimp only
  omega

--@ 40265 40141 40147 | 初登土地按最近估价、单独地役权按法院价值千分之一转库投资，临界点二十万的收益改抵管理费 | 估值单位千元，基金余额与利息单位元，限增加后不超过临界，费用足额，排§104垫款
theorem contributionRoute (prior assessed found interest : Nat) (easement : Bool) :
    let paid := if easement = true then found else assessed
    let base := prior + paid
    let reinvest := if base = 200000 then 0 else interest
    base ≤ 200000 → ((reinvest < interest ↔ base = 200000 ∧ 0 < interest) ∧ (easement = true ∧ assessed ≠ found → base ≠ prior+assessed)) := by
  dsimp only
  split <;> grind

--@ 40148 40150 | 取不满三年但非空的估价证据子集有六种，且估价本身不取代损失时市价上限 | 另人登记导致损失，分项在税册单列，缺一不可按此路径，损失额给定
theorem valuationProof (loss market : Nat) (first second third : Bool) :
    let years := (if first = true then 1 else 0) + (if second = true then 1 else 0) + (if third = true then 1 else 0)
    ((years = 0 ∨ years = 3) ↔ first = second ∧ second = third) ∧ (min loss market < loss ↔ market < loss) := by
  dsimp only
  cases first <;> cases second <;> cases third <;> simp <;> omega

--@ 40149 | 第102条字面是被告配置，若据此不开放延长，与给返还原告终结后一年入口的读法差集 | 专问§108期限，不擅将反常转引改成§101，起诉在终结后，始终遵从§102被告配置，整月周年
theorem misdirectedReference (ended filed : Nat) (recoveryPlaintiff : Bool) :
    let narrow := filed ≤ 72
    let broad := narrow ∨ (recoveryPlaintiff = true ∧ filed ≤ ended + 12)
    ended < filed → ((broad ∧ ¬narrow ↔ recoveryPlaintiff = true ∧ 72 < filed ∧ filed ≤ ended + 12) ∧ (ended ≤ 60 → (broad ↔ narrow))) := by
  dsimp only
  grind

--@ 40151 | 地区登记官兼任助理有发证权不替代技术员任免限制，撤县时州秘书也可受十四日内书面反对阻却 | 固定本区已登记，任用批准已具，被测解职者二选一，其余适用法许可
theorem assistantHierarchy (day : Nat) (secretary abolished objected : Bool) :
    let actor := secretary = false ∨ abolished = true
    let block := objected = true ∧ day ≤ 14
    let permitted := actor ∧ ¬block
    ((secretary = true ∧ permitted) ↔ secretary = true ∧ abolished = true ∧ (objected = false ∨ 14 < day)) ∧ (secretary = false ∧ ¬permitted ↔ secretary = false ∧ objected = true ∧ day ≤ 14) := by
  dsimp only
  grind

--@ 40152 40141 | 收款合计扣公告与治安官支出后季付，基金款另有全额转交规则，若再按独立外加会重复计算 | 基金已含季付普通总账，限定本季完结且款全转，现金充足
theorem quarterFunds (fees notice sheriff fundPart : Nat) :
    notice + sheriff + fundPart ≤ fees → (fees - notice - sheriff = fees - (notice + sheriff + fundPart) + fundPart) ∧ (fees - notice - sheriff + fundPart > fees - notice - sheriff ↔ 0 < fundPart) := by
  omega

--@ 40153 40157 | 委托书撤销的登记与已认证记载改正互不替代，损及善意有偿持证人时还要书面同意 | 代理委托已有效，撤销已确认并提交，助理已认定文书错误且不重开原判，只问本章
theorem authorityChange (registered ordered approved harm consent : Bool) :
    let corrected := (ordered = true ∨ approved = true) ∧ (harm = false ∨ consent = true)
    (registered = true ∧ ¬corrected ↔ registered = true ∧ ((ordered = false ∧ approved = false) ∨ (harm = true ∧ consent = false))) ∧ (corrected ∧ ordered = false → approved = true) := by
  dsimp only
  grind

--@ 40155 40173 40158 | 逆权登记需初登后发生且无专门登记途径，及时审理动议归原案，注销并不必然触发双倍费用 | 书面完整且宣誓，利害人已按原案提出，通知听审完成，双倍仅许可，普通费用依高院
theorem adverseCosts (baseCost : Nat) (after other invalid frivolous original : Bool) :
    let caseReady := after = true ∧ other = false ∧ original = true
    let cancel := caseReady ∧ invalid = true
    let special := caseReady ∧ frivolous = true
    ((cancel ∧ ¬special) ↔ after = true ∧ other = false ∧ original = true ∧ invalid = true ∧ frivolous = false) ∧ (special → (2*baseCost = baseCost ↔ baseCost = 0)) := by
  dsimp only
  grind

--@ 40159 40158 | 原案动议抬头与送达条件独立，特别追加送达时仅寄登记地址不再充分 | 初登以后，书记官普通邮寄，追加未替代，不含证明效力争议
theorem postService (original certificate instrument further doneExtra : Bool) :
    let mailed := certificate = true ∨ instrument = true
    let valid := original = true ∧ mailed ∧ (further = false ∨ doneExtra = true)
    (original = true ∧ mailed ∧ ¬valid ↔ original = true ∧ mailed ∧ further = true ∧ doneExtra = false) ∧ (valid ∧ certificate = false → instrument = true) := by
  dsimp only
  grind

--@ 40161 | 付款同时披露仍不在法定事前窗口，州监上限与县监上限之间相差两年 | 卖并让与已注册地，知道有效负担且有诈意，单一披露，完整月只作名义上限
theorem fraudConvey (paid disclosed termMonths : Nat) :
    let omitted := ¬ disclosed < paid
    ((omitted ∧ termMonths ≤ 36 ∧ ¬ termMonths ≤ 12) ↔ paid ≤ disclosed ∧ 12 < termMonths ∧ termMonths ≤ 36) ∧ (paid = disclosed → omitted) := by
  dsimp only
  omega


/-- Numeric date is an already validated local YYYYMMDD.
    Treat each observation as a fresh case, not a pending docket. -/
def threshold (units floor : Nat) : Bool :=
  decide (25 ≤ units ∨ 25000 ≤ floor)

def temporary (whenFiled : Nat) : Bool :=
  decide (20260301 ≤ whenFiled ∧ whenFiled < 20270301)

def permitSession (whenFiled units floor : Nat) (qualifying classOne storage : Bool) : Bool :=
  qualifying && (threshold units floor || (temporary whenFiled && (classOne || storage)))

--@ 40197 | 三版许可专庭门槛，只有处在临时版本内且两规模门槛均未达、能源至少一项合格的适类民案改变 | 仅第三段(a)至(d)初始入口，能源指法定建设或改建，不含其他法庭、过渡中在审案件或其他授予
theorem temporaryReach (filed units floor : Nat) (qualifying classOne storage : Bool) :
    permitSession filed units floor qualifying classOne storage ≠
      (qualifying && threshold units floor) ↔
    qualifying = true ∧ 20260301 ≤ filed ∧ filed < 20270301 ∧
      units < 25 ∧ floor < 25000 ∧ (classOne = true ∨ storage = true) := by
  unfold permitSession temporary threshold
  grind

--@ 40197 | 临时增列首日与回切首日反差，两个远端版本对任意同一事实等价，见证例只走储能路径 | 严格限固定表三版，不据此断言未来不会再修，单位户与平方英尺
theorem sunset (units floor : Nat) (claim renewable battery : Bool) :
    permitSession 20260228 units floor claim renewable battery =
      permitSession 20270301 units floor claim renewable battery ∧
    permitSession 20260301 0 24000 true false true = true ∧
    permitSession 20270228 0 24000 true false true = true ∧
    permitSession 20270301 0 24000 true false true = false := by
  simp [permitSession, temporary, threshold]

--@ 40197 20727 | 改建水电项目临时独增入口恰需容量上限、标准和禁项均通过，恰三十兆瓦与三十一的一步反例 | 既有水电只取1997年末后净增容量，规模均未达、在临时段、适类无储能，批准备案等余项齐备
theorem hydroRoute (mw : Nat) (increment standards pumped laterDam : Bool) :
    let eligible := increment && standards && !pumped && !laterDam && decide (0 < mw ∧ mw ≤ 30)
    (permitSession 20261215 0 2000 true eligible false = true ↔
       1 ≤ mw ∧ mw < 31 ∧ increment = true ∧ standards = true ∧ pumped = false ∧ laterDam = false) ∧
    (increment = true ∧ standards = true ∧ pumped = false ∧ laterDam = false →
      (mw = 30 → eligible = true) ∧ (mw = 31 → eligible = false)) := by
  simp only [permitSession, threshold, temporary]
  grind

--@ 40197 40178 | 符合专庭且适法主张陪审时须移高院，与土地法院自身不办陪审相容；能源扩大未必增加这类移送 | 限此专庭移送路径，分别假设在符合门槛时已进入、权利有效，未进入时不观察其他移送
theorem juryIncrement (units floor : Nat) (energy jury : Bool) :
    let before := permitSession 20260227 units floor true energy false
    let during := permitSession 20260303 units floor true energy false
    let transfer (covered : Bool) := covered && jury
    ((transfer before ≠ transfer during) ↔
      energy = true ∧ jury = true ∧ units < 25 ∧ floor < 25000) ∧
    (during = true → ¬(jury = true ∧ transfer during = false)) := by
  unfold permitSession threshold temporary
  grind


--@ 40157 | 旧制先有法院命令，新制增列助理认可的登记簿文误且获首席或其指定者批准，损及善意有偿持证人时书面同意仍独立必要 | 2025年二月二日改制，文误参数含助理已认定且限登记簿；其他程序均具，不重开初判，不改契据
theorem clericalChange (ordered clerical approval impair written : Bool) :
    let safe := impair = false ∨ written = true
    let old := ordered = true ∧ safe
    let amended := (ordered = true ∨ (clerical = true ∧ approval = true)) ∧ safe
    (old → amended) ∧ ((amended ∧ ¬old) ↔ ordered = false ∧ clerical = true ∧ approval = true ∧ safe) ∧ (impair = true ∧ written = false → ¬old ∧ ¬amended) := by
  dsimp only
  grind

--@ 40162 40165 | 记录员缺席时两档代理人法定本薪对等，均较助理书记多记录员薪的六点五个百分点，缺席与否不改变本薪 | 书面指定，副记录员职位未空或缺席，首席审查员可履职，任命和拨款已具，仅基础薪，工资按200万分单位
theorem deputyParity (chiefUnits : Nat) (recAbsent deputyAbsent : Bool) :
    let recorder := 200 * 8157 * chiefUnits
    let acting := if recAbsent = true then 167 * 8157 * chiefUnits else recorder
    let chiefExam := recAbsent = true ∧ deputyAbsent = true
    let deputy := recAbsent = true ∧ deputyAbsent = false
    ((chiefExam ∨ deputy) ↔ recAbsent = true) ∧ ¬(chiefExam ∧ deputy) ∧ (recAbsent = true → acting = 154 * 8157 * chiefUnits + 13 * 8157 * chiefUnits) := by
  dsimp only
  split <;> grind

--@ 40163 40179 40198 | 萨福克两名出庭人员的送达地域有界，指定副治安官不受本项地域限，均不得替代签章 | 具法官见证文，比较出庭人员和受指副治安官，域外排除其他授权
theorem serviceOfficer (suffolk deputy signed sealedPaper : Bool) :
    let attendance := if suffolk = true then 2 else 1
    let canServe := (suffolk = true ∨ deputy = true) ∧ signed = true ∧ sealedPaper = true
    ((canServe ∧ attendance = 1) ↔ suffolk = false ∧ deputy = true ∧ signed = true ∧ sealedPaper = true) ∧ (attendance = 2 ∧ ¬canServe ↔ suffolk = true ∧ (signed = false ∨ sealedPaper = false)) := by
  dsimp only
  split <;> grind

--@ 40164 40152 | 记录员必须另具保，速记员的认证付费不以记录员担保为条件 | 固定二者均已宣誓、前者有记录，后者有事实审理任命，出席及指示笔录按无固定薪高院标准给定，问本项支付
theorem swornRoles (attendance transcript : Nat) (bond certified requested : Bool) :
    let owed := if certified = true then attendance + (if requested = true then transcript else 0) else 0
    ((bond = false ∧ owed > 0) ↔ bond = false ∧ certified = true ∧ (0 < attendance ∨ (requested = true ∧ 0 < transcript))) ∧ (requested = false → owed ≤ attendance) := by
  dsimp only
  split <;> grind

--@ 40166 40168 | 判后无通知补救以宣判起三十日为共同上限，不能把普通请求后转送时限机械相加 | 已受不利裁判宣誓满足挂号未收、签名非本人亦未授权、未实际知情，比较普通非民诉规则原告十日窗，不含c.237
theorem jurorWindows (appeal entry ordinaryClaim : Nat) (knowledge : Bool) :
    let late := knowledge = false ∧ appeal ≤ 30 ∧ appeal ≤ entry ∧ entry ≤ 30
    let stack := knowledge = false ∧ appeal ≤ 30 ∧ appeal ≤ entry ∧ entry ≤ appeal + 30
    let normal := ordinaryClaim ≤ 10 ∧ entry ≤ 40
    ((stack ∧ ¬late) ↔ stack ∧ entry > 30) ∧ (late ∧ ordinaryClaim ≤ appeal ∧ appeal ≤ 10 → normal) := by
  dsimp only
  grind

--@ 40166 40169 40178 | 高院只审移送争点并核证拘束，土地法院可听其他重要事实并在权限内施禁令，不得自行组成陪审 | 已按时适法移送且核证，重要事实分列，禁令实体准许独立
theorem jurySplit (framed material equity : Bool) :
    let binding := framed = true ∧ material = true
    let residual := framed = false ∧ material = true
    ((binding ∨ residual) ↔ material = true) ∧ ¬(binding ∧ residual) ∧ (equity = true ∧ ¬binding ↔ equity = true ∧ (framed = false ∨ material = false)) := by
  dsimp only
  grind

--@ 40171 40186 40197 | 七名含首席各主持一庭时，两地同时开庭共享七席，分地各七的误放区间 | 固定无支援法官、无替换的许可专庭、普通庭与之并行，一人同一时刻只能主持一庭，非实际排期要求
theorem calendarLimit (permits ordinary : Nat) :
    let separate := permits ≤ 7 ∧ ordinary ≤ 7
    let combined := permits + ordinary ≤ 7
    (combined → separate) ∧ (separate ∧ ¬combined ↔ permits ≤ 7 ∧ 7-permits < ordinary ∧ ordinary ≤ 7) ∧ (combined → (permits = 7 → ordinary = 0)) := by
  dsimp only
  omega

--@ 40175 40176 40182 | 一区收件不抵两区皆需初登备忘及最终文件索引，移送书记官另有义务 | 跨区单地、已由甲区收件且索引，裁判与执行文件均存在，各布尔取完成与否，排电子特别规则
theorem filingDistrict (transmit memoA memoB endA endB : Bool) :
    let entry := transmit = true ∧ memoA = true ∧ memoB = true
    let finalIndexed := endA = true ∧ endB = true
    ((entry ∧ ¬finalIndexed) ↔ transmit = true ∧ memoA = true ∧ memoB = true ∧ (endA = false ∨ endB = false)) ∧ (transmit = true ∧ memoA = true ∧ endA = true ∧ ¬(entry ∧ finalIndexed) ↔ transmit = true ∧ memoA = true ∧ endA = true ∧ (memoB = false ∨ endB = false)) := by
  dsimp only
  grind

--@ 40139 40180 40181 | 法人董事会通过可走两种土地法院入口，只有公司表决按两条第四项文字仅够不登记确认 | 仅本州完全所有权，适格官员，董事会即治理机关，假设未获董事投票的公司表决独立有效，非其他申诉人类别
theorem corporateVote (directors corporate officer : Bool) :
    let register := directors = true ∧ officer = true
    let confirm := (directors = true ∨ corporate = true) ∧ officer = true
    (register → confirm) ∧ ((confirm ∧ ¬register) ↔ directors = false ∧ corporate = true ∧ officer = true) := by
  dsimp only
  grind

--@ 40180 40187 | 未同意仍可负担按揭登记，执行后止新证；经同意的既登记按揭及超七年租赁触发另行副本 | 既有登记按揭与租赁并存，按揭人提起，法院已要求，未同意按揭依法描述，签发新证其他条件齐
theorem mortgageConsent (leaseYears : Nat) (consent foreclosure : Bool) :
    let blocked := consent = false ∧ foreclosure = true
    let copy := consent = true ∨ 7 < leaseYears
    ((blocked ∧ copy) ↔ consent = false ∧ foreclosure = true ∧ 8 ≤ leaseYears) ∧ (consent = false ∧ ¬copy ∧ ¬blocked ↔ consent = false ∧ leaseYears ≤ 7 ∧ foreclosure = false) := by
  dsimp only
  grind

--@ 40183 40184 40189 40191 | 修订仍须签誓，未知邻人必须说明查访，临路并须陈述范围及定界意愿，一般规则可加资料 | 已附法定核心资料及被要求的其他事实，临路，路内范围或未主张已述，仅查列项完整性
theorem complaintDetail (sworn known search lineChoice extraPapers : Bool) :
    let ordinary := sworn = true ∧ (known = true ∨ search = true) ∧ lineChoice = true
    ((ordinary ∧ ¬(ordinary ∧ extraPapers = true)) ↔ sworn = true ∧ (known = true ∨ search = true) ∧ lineChoice = true ∧ extraPapers = false) ∧ (ordinary ∧ known = false → search = true ∧ lineChoice = true) := by
  dsimp only
  grind

--@ 40188 | 两地块分别均满份，能否合并还需两原告在两地权益相同 | 同一登记区，连续或同一标题下整体；每块两人共百等份且均非零，法院另可分离
theorem joinderPair (first second : Nat) (adjacent unified : Bool) :
    let compatible := first = second ∧ 100-first = 100-second
    let joinBoth := (adjacent = true ∨ unified = true) ∧ compatible
    0 < first ∧ first < 100 ∧ 0 < second ∧ second < 100 → ((¬joinBoth ↔ (adjacent = false ∧ unified = false) ∨ first ≠ second) ∧ (compatible ↔ 100-first = 100-second)) := by
  dsimp only
  grind

--@ 40190 40192 | 非居民代理人死亡未补可致驳回，驳回并不当然使原权据可取回 | 仅问§33两途，排其他规则，已备案原件、无独立撤诉，法院同意与否另给
theorem papersAfterDismiss (replaced dismissed consent otherLand certified : Bool) :
    let mayDismiss := replaced = false
    let withdraw := (dismissed = true ∧ consent = true) ∨ (otherLand = true ∧ certified = true)
    ((mayDismiss ∧ dismissed = true ∧ ¬withdraw) ↔ replaced = false ∧ dismissed = true ∧ consent = false ∧ (otherLand = false ∨ certified = false)) ∧ (withdraw ∧ dismissed = false → otherLand = true ∧ certified = true) := by
  dsimp only
  grind

--@ 40177 40194 40195 40202 | 即时登记审查通知起十四日内撤回可阻通常公告，出庭后另作主审查人须另有移交 | 退件无其他通知、公告前已实际撤回或拟逾期撤回，出庭答辩须公告且由非撤回案件观察，指定报告事项合格
theorem examinerTiming (reportNotice withdrawal : Nat) (actuallyWithdraws answer referred : Bool) :
    let publish := ¬(actuallyWithdraws = true ∧ reportNotice ≤ withdrawal ∧ withdrawal ≤ reportNotice + 14)
    let master := publish ∧ actuallyWithdraws = false ∧ answer = true ∧ referred = true
    reportNotice ≤ withdrawal → ((publish ∧ actuallyWithdraws = true ↔ actuallyWithdraws = true ∧ reportNotice + 14 < withdrawal) ∧ (master ↔ actuallyWithdraws = false ∧ answer = true ∧ referred = true)) := by
  dsimp only
  grind

--@ 40184 40196 40199 | 二十日最短回期迫使张贴最迟第六日；公告后七天寄送与公路定界追加通知分别影响特别代理人入口 | 已命令全部通知，普通市道非县公路且请求定界，已知地址，未成年人有潜在利益，回证和其他证明齐，日零为签发
theorem noticeClock (returnDay publish mailed posted : Nat) (cityNotice : Bool) :
    let service := 20 ≤ returnDay ∧ returnDay ≤ 60 ∧ publish ≤ mailed ∧ mailed ≤ publish + 7 ∧ posted + 14 ≤ returnDay
    let app := service ∧ cityNotice = true
    (app ∧ returnDay = 20 → posted ≤ 6) ∧ (service ∧ ¬app ↔ service ∧ cityNotice = false) ∧ (app → posted ≤ 46) := by
  dsimp only
  grind

--@ 40200 40201 40202 | 一人因获延长而按期答辩会将全体缺席入口改成仅余非应诉人缺席并开庭 | 仅一人出庭可能，已具结，原告两种动议按对应案均提，无反对理由，延长天数由法官给定
theorem defaultSwitch (returnDay extension filed : Nat) :
    let before := filed ≤ returnDay
    let after := filed ≤ returnDay + extension
    ((¬before ∧ after) ↔ returnDay < filed ∧ filed - returnDay ≤ extension) ∧ (¬after → ¬before) ∧ (after ∧ ¬before → extension > 0) := by
  dsimp only
  omega

--@ 40203 | 受审事实的约束力，驳回默认为有、终判前撤诉要看约定，二者不同的充要条件 | 固定同一争点已审定与否，处分限制针对该争点，法院准许撤诉条件已具
theorem dismissAndWithdraw (tried withoutPrejudice stipulates : Bool) :
    let dismissed := tried = true ∧ withoutPrejudice = false
    let withdrawn := tried = true ∧ stipulates = true
    ((dismissed ↔ withdrawn) ↔ tried = false ∨ (withoutPrejudice = true ∧ stipulates = false) ∨ (withoutPrejudice = false ∧ stipulates = true)) ∧ (withdrawn ∧ ¬dismissed ↔ tried = true ∧ withoutPrejudice = true ∧ stipulates = true) := by
  dsimp only
  grind


--@ 40204 40225 | 原始欺诈判决一年内且无善意有偿者可求复审，后续伪造或假冒特定公司代表的登记无效另判 | 原判导致利益丧失，无效仅观察直接伪造登记，不及后手关系，不排欺诈人责任；月份为同日
theorem fraudRoutes (months : Nat) (innocent later forged impersonation : Bool) :
    let openOrigin := months ≤ 12 ∧ innocent = false
    let voidEntry := later = true ∧ (forged = true ∨ impersonation = true)
    ((openOrigin ∧ ¬voidEntry) ↔ months ≤ 12 ∧ innocent = false ∧ (later = false ∨ (forged = false ∧ impersonation = false))) ∧ (voidEntry ∧ innocent = true → ¬openOrigin) := by
  dsimp only
  grind

--@ 40205 40217 40218 40265 | 不逾七年租约同时命中持证无负担例外和自愿文书例外，不登记确认也保留该负担却无千分之一基金 | 只测已有有效租约，未注明且无其他保留，排实际知情等另法，估值单位千元
theorem shortLease (years value : Nat) (register : Bool) :
    let keep := years ≤ 7
    let mustFile := 7 < years
    let fee := if register = true then value else 0
    (keep ↔ ¬mustFile) ∧ (keep ∧ fee = 0 ↔ years ≤ 7 ∧ (register = false ∨ value = 0)) ∧ (fee > 0 → register = true) := by
  dsimp only
  split <;> grind

--@ 40193 40206 40207 40208 | 判决签录与抄录异时，土地转登记簿和初证生效看抄录，误按判决提前的全部窗口 | 仅该土地的文书，公示和有效性前提具备，比较不同日期同一时刻，判决按分钟载时
theorem firstTranscription (filing judgment transcript observed : Nat) :
    let ordinary := filing ≤ observed ∧ observed < transcript
    let wrong := judgment ≤ observed
    filing ≤ judgment ∧ judgment ≤ transcript → ((ordinary ∧ wrong ↔ judgment ≤ observed ∧ observed < transcript) ∧ (transcript ≤ observed → wrong) ∧ (judgment = transcript → ¬(ordinary ∧ wrong))) := by
  dsimp only
  omega

--@ 40211 40227 40228 40229 | 一部转让已核分割图发证，余地漏换证不能单独使受让证无效，未同时解除的簿载负担需转列 | 已有效让与，受让证其他事项均符，余地和受让地均有该负担，漏列影响不论
theorem splitCertificate (whole granted remainder : Nat) (verified issuedRest charge released : Bool) :
    let complete := verified = true ∧ issuedRest = true
    let transferee := verified = true
    let mustCarry := charge = true ∧ released = false
    0 < granted ∧ 0 < remainder ∧ granted + remainder = whole → ((transferee ∧ ¬complete ∧ mustCarry) ↔ verified = true ∧ issuedRest = false ∧ charge = true ∧ released = false) ∧ (verified = true ∧ issuedRest = false → whole - granted = remainder ∧ granted < whole) := by
  dsimp only
  grind

--@ 40212 | 适时异议本身不消灭核准义务，可能使无异议分支明列的三十日限期不再直接适用 | 私有完整申请，单一适格利害人已送达，观察实际提交异议，正当理由有法院认定，排展期
theorem withdrawalObjection (objectionDay approvalDelay : Nat) (goodCause : Bool) :
    let must := objectionDay > 30 ∨ goodCause = false
    let late := objectionDay > 30 ∧ approvalDelay > 30
    ((must ∧ ¬(objectionDay > 30)) ↔ objectionDay ≤ 30 ∧ goodCause = false) ∧ (late → must) ∧ (objectionDay = 30 → (must ↔ goodCause = false)) := by
  dsimp only
  grind

--@ 40212 40205 40213 | 退出登记不抹去既记或早已递交的负担，§46道路保留依界线有无确定，不能以登记期间逆占创设之 | 既有合法公共道路且与其他例外无涉，以过户日和手续时点分离，另案登记后才开始逆占
theorem withdrawalSurvival (filing noted : Nat) (onCert boundary adverseOnly : Bool) :
    let survive := (adverseOnly = false ∧ (boundary = false ∨ onCert = true ∨ filing < noted))
    ((survive ∧ boundary = true ∧ onCert = false) ↔ adverseOnly = false ∧ boundary = true ∧ onCert = false ∧ filing < noted) ∧ (adverseOnly = true → ¬survive) := by
  dsimp only
  grind

--@ 40214 40215 40255 | 二位共有人均列与证据副本签章是两个条件，授权电子签名可替手签而不替印章 | 记录官核证副本，排例外，未论名字遗漏的实体效果
theorem copyEvidence (bothNames hand electronic stamp : Bool) :
    let proof := (hand = true ∨ electronic = true) ∧ stamp = true
    ((proof ∧ hand = false ∧ bothNames = true) ↔ bothNames = true ∧ hand = false ∧ electronic = true ∧ stamp = true) ∧ (proof ∧ bothNames = false ↔ bothNames = false ∧ stamp = true ∧ (hand = true ∨ electronic = true)) := by
  dsimp only
  grind

--@ 40216 40221 40233 | 电子保管不免编号和分类索引；与首席的管理争议提交后三十日内由审判法院首席决定 | 仅办公室管理，非任免或选聘，不主张排他，案件属登记判决文件
theorem indexDispute (delay : Nat) (numbered indexed classified submitted : Bool) :
    let recordOk := numbered = true ∧ indexed = true ∧ classified = true
    let overdue := submitted = true ∧ delay > 30
    ((numbered = true ∧ indexed = true ∧ ¬recordOk ∧ overdue) ↔ numbered = true ∧ indexed = true ∧ classified = false ∧ submitted = true ∧ 31 ≤ delay) ∧ (submitted = false → ¬overdue) := by
  dsimp only
  grind

--@ 40219 40226 40230 40231 | 登记簿记收件时点同时控制本项公示与按揭效力，后补签注迟延不改变已按时受理的时点 | 已有效受理，后续备忘和卷页注记全合规，只比较同日不同分钟，无拒收、欺诈等
theorem mortgageMinute (executed received annotated examined : Nat) :
    executed ≤ received ∧ received ≤ annotated → (((received ≤ examined ∧ ¬annotated ≤ examined) ↔ received ≤ examined ∧ examined < annotated) ∧ (annotated ≤ examined → received ≤ examined) ∧ ((executed ≤ examined ∧ ¬received ≤ examined) → examined < annotated)) := by
  omega

--@ 40220 40222 | 本人簿上解除须见证，较低权益不换证；就自愿文书备忘格式一方异议足引转裁 | 两步，后续自愿文书另生有限权益，依§60已由助理或利害人适式提报，听证和通知另具
theorem memoRatherThanCertificate (attested doubt disagreement filed memo : Bool) :
    let referral := doubt = true ∨ disagreement = true
    let ready := filed = true ∧ memo = true
    ((referral ∧ doubt = false ∧ ready) ↔ doubt = false ∧ disagreement = true ∧ filed = true ∧ memo = true) ∧ (ready ∧ attested = false → ¬(ready ∧ attested = true)) := by
  dsimp only
  grind

--@ 40223 40224 | 文件页边缺物业地址不独影响有效性，受让人地址变更则须宣誓后签注 | 适用页边要求，文书其余有效，原地址已载，实际变更
theorem addressOmission (margin sworn endorsed : Bool) :
    let changeMissing := sworn = true ∧ endorsed = false
    let defect := margin = false ∨ changeMissing
    ((defect ∧ ¬changeMissing) ↔ margin = false ∧ (sworn = false ∨ endorsed = true)) ∧ (margin = true ∧ defect → sworn = true ∧ endorsed = false) := by
  dsimp only
  grind

--@ 40234 40250 | 法院指示出售上诉期满与执行出售赎回期满为不同申请点，期间满后到换证前仍有法条保留的质疑窗口 | 各案证书同一时序假设，非混同期限，完整日，未裁判其他撤销权
theorem certificateDefenses (appeal redemption newDay observed : Nat) :
    let first := appeal < observed ∧ observed < newDay
    let second := redemption < observed ∧ observed < newDay
    ((first ∧ second) ↔ max appeal redemption < observed ∧ observed < newDay) ∧ ((first ∧ ¬second) ↔ appeal < observed ∧ observed ≤ redemption ∧ observed < newDay) := by
  dsimp only
  omega

--@ 40236 40237 40240 | 受托人可申请初登并不意味着日后处分可登记，明授或有利解释令至少其一，簿上简注另需编号 | 信托无争议、认证令提交充分，是否禁初登独立，非把处分权细节悉载
theorem trustDealing (prohibited explicit favorable numbered : Bool) :
    let dispose := explicit = true ∨ favorable = true
    let complete := numbered = true ∧ dispose
    ((prohibited = false ∧ ¬complete) ↔ prohibited = false ∧ (numbered = false ∨ (explicit = false ∧ favorable = false))) ∧ (complete ∧ explicit = false → favorable = true) := by
  dsimp only
  grind

--@ 40238 40239 | 适格法院新任受托人持核证令可入新证，另主张推定信托未登记不得影响此前善意有偿取得 | 登记地，记录官跨县权限，核证令已交助理，另一权利仅测时间保护
theorem newTrustee (purchase filing : Nat) (registered decree : Bool) :
    let newEntry := registered = true ∧ decree = true
    ((newEntry ∧ purchase < filing) ↔ registered = true ∧ decree = true ∧ filing > purchase) ∧ (newEntry ∧ ¬purchase < filing → filing ≤ purchase ∧ registered = true) := by
  dsimp only
  grind

--@ 40241 40242 40245 40246 | 普通一部诉中扣押仍须在助理处登记并足以识别部分，儿童扶养释放另有登记替代例外 | 普通扣押卷页等已齐，比较另案c.119A释放，不推例外即无需公示
theorem registeredAttachment (portion described filed supportRelease : Bool) :
    let initial := filed = true ∧ (portion = false ∨ described = true)
    let releaseRoute := supportRelease = false
    ((filed = true ∧ ¬initial) ↔ filed = true ∧ portion = true ∧ described = false) ∧ (initial ∧ ¬releaseRoute ↔ filed = true ∧ (portion = false ∨ described = true) ∧ supportRelease = true) := by
  dsimp only
  grind

--@ 40247 40248 | 代理终止以原告提交登记书面通知为准，法院变更扣押的核证另须印章 | 令状已背书，适格法院、书记证明及提交合规，独立两种文件
theorem attachmentCounsel (written filed certified sealedPaper : Bool) :
    let deemed := ¬(written = true ∧ filed = true)
    let registrable := certified = true ∧ sealedPaper = true
    ((deemed ∧ written = true ∧ registrable) ↔ written = true ∧ filed = false ∧ certified = true ∧ sealedPaper = true) ∧ (¬deemed ∧ sealedPaper = false → filed = true ∧ ¬registrable) := by
  dsimp only
  grind

--@ 40249 40250 40251 | 执行征收不受诉讼通知条束缚，另有登记、证上备忘和赎回届满后换证请求 | 执行出售已生效，所列文件原须记录，赎期后申请，普通诉讼另按已登记通知六十日充分条件
theorem levyEntry (elapsed redemption : Nat) (filed memo : Bool) :
    let formal := filed = true ∧ memo = true
    let petition := formal ∧ redemption < elapsed
    ((petition ∧ 60 < elapsed) ↔ formal ∧ max redemption 60 < elapsed) ∧ (elapsed ≤ 60 ∧ redemption ≥ 60 → ¬petition) := by
  dsimp only
  grind

--@ 40252 40253 40205 | 租约恰七年属于不逾七年保留却不在判决登记少于七年的排除内，胜诉方决定证明文件 | 已登记诉讼备忘，非驱逐，分别考察c.239原告与终局胜诉被告，限文字门槛，不推实际可受理
theorem sevenYearBoundary (years : Nat) (plaintiff : Bool) :
    let preserved := years ≤ 7
    let grant := plaintiff = true ∧ ¬years < 7
    let defense := plaintiff = false
    ((preserved ∧ grant) ↔ plaintiff = true ∧ years = 7) ∧ ((¬grant ∧ ¬defense) ↔ plaintiff = true ∧ years < 7) := by
  dsimp only
  grind

--@ 40254 40256 40257 | 不动产返还执行三月内且退回前登记，损害土地返还判决只另有负担登记，衡平判令可要求执行文书 | 对比c.237完全产权给付、浪费之诉与衡平令独立途径，按同日完整月，非废止寡妇产
theorem realJudgment (file returnMonth : Nat) (wasteRecovery request : Bool) :
    let feeRoute := file ≤ 3 ∧ file < returnMonth
    ((wasteRecovery = true ∧ ¬feeRoute) ↔ wasteRecovery = true ∧ (3 < file ∨ returnMonth ≤ file)) ∧ (request = true ∧ feeRoute → file ≤ 3 ∧ returnMonth > 0) := by
  dsimp only
  grind

--@ 40258 40259 | 原物分割与出售换证路径分离；已登记的特定租约在原物分割须再交，不能只换所有人证书 | 分割终判和分割报告核准已交，原物分支租约存续；出售分支不判租约
theorem partitionLease (setOff deed existing presented : Bool) :
    let entitlement := setOff = true ∨ (setOff = false ∧ deed = true)
    let gap := setOff = true ∧ existing = true ∧ presented = false
    (gap → entitlement) ∧ (entitlement ∧ deed = false ∧ ¬gap ↔ setOff = true ∧ deed = false ∧ (existing = false ∨ presented = true)) := by
  dsimp only
  grind

--@ 40260 40261 | 已有破产受托人证书时撤销令可使债务人换回；和解清偿还需回转命令 | 通知已登记，相关核证文书均有效并提交，仅看文本，排联邦冲突
theorem returnCertificate (priorCertified vacate discharge reconvey : Bool) :
    let release := vacate = true ∨ (discharge = true ∧ reconvey = true)
    let surrender := priorCertified = true ∧ release
    (priorCertified = true ∧ discharge = true ∧ ¬surrender ↔ priorCertified = true ∧ discharge = true ∧ vacate = false ∧ reconvey = false) ∧ (surrender ∧ vacate = false → discharge = true ∧ reconvey = true) := by
  dsimp only
  grind

--@ 40262 40263 40264 | 继承申请另等三十日或上诉回令；公用地回转和许可处分买方两途不以该三十日为门槛 | 初次授书后天数，继承文件已齐；分案核定法定回转及听审、依许可取得契据；非同一地冲突
theorem estateCertificate (days : Nat) (appeal rescript reverted noticed licensed : Bool) :
    let heir := (appeal = false ∧ 30 < days) ∨ (appeal = true ∧ rescript = true)
    let alternate := reverted = true ∧ noticed = true ∨ licensed = true
    days ≤ 30 → ((alternate ∧ ¬heir) ↔ ((reverted = true ∧ noticed = true) ∨ licensed = true) ∧ (appeal = false ∨ rescript = false)) ∧ (heir → appeal = true) := by
  dsimp only
  grind


--@ 40140 40244 40232 | 记录官可跨县办理不扩张助理本区权限，抵押权人亲自解除仍须助理见证 | 假定已登记，主记录官跨县职权限§8一般登记，不推替代见证
theorem recorderDistrict (sameDistrict deputy attested : Bool) :
    let regular := sameDistrict = true ∨ deputy = true
    let discharge := sameDistrict = true ∧ attested = true
    ((regular ∧ ¬discharge) ↔ (sameDistrict = true ∧ attested = false) ∨ (sameDistrict = false ∧ deputy = true)) ∧ (sameDistrict = false ∧ attested = true → ¬discharge) := by
  dsimp only
  grind

--@ 40266 40283 40287 | 布鲁克莱恩划东区，不随诺福克其他市镇入南区；东区每周两县各一与东北区各二，对两名常设法官负担下限有别 | 东区萨福克和米德尔塞克斯，南区诺福克和普利茅斯，东北埃塞克斯和米德尔塞克斯，假设每庭一人且每名当周仅办一庭
theorem divisionVenue (countyOne countyTwo circuits : Nat) (brookline : Bool) :
    let eastOrSouth := 1 ≤ countyOne ∧ 1 ≤ countyTwo
    let northeast := 2 ≤ countyOne ∧ 2 ≤ countyTwo
    ((northeast ∧ countyOne + countyTwo ≤ 2 + circuits) → 2 ≤ circuits) ∧ ((eastOrSouth ∧ ¬northeast) ↔ eastOrSouth ∧ (countyOne = 1 ∨ countyTwo = 1)) ∧ ((brookline = true ∧ eastOrSouth) ∨ (brookline = false ∧ eastOrSouth) ↔ eastOrSouth) := by
  dsimp only
  grind

--@ 40266 40283 | 按县代替市镇分区，对布鲁克莱恩会把东区周开庭地点误套南区；两套地点单独合规的差集 | 只比较最低开庭次数，非个案实际所在地，其他诺福克市镇归南区
theorem countyError (suffolk middlesex norfolk plymouth : Nat) (brookline : Bool) :
    let east := 1 ≤ suffolk ∧ 1 ≤ middlesex
    let south := 1 ≤ norfolk ∧ 1 ≤ plymouth
    let choose := (brookline = true ∧ east) ∨ (brookline = false ∧ south)
    ((choose ∧ ¬south) ↔ brookline = true ∧ east ∧ (norfolk = 0 ∨ plymouth = 0)) ∧ ((south ∧ ¬choose) ↔ brookline = true ∧ south ∧ (suffolk = 0 ∨ middlesex = 0)) := by
  dsimp only
  grind

--@ 40267 40269 40270 40272 | 临时书记员须宣誓且保证金至少五千续期不超一年，普通法警千元不足；复职后代理终止 | 原缺席任命和担保机构已准，到职前及续保时比较，首次用零月
theorem temporaryOfficer (bond months : Nat) (sworn resumed : Bool) :
    let ok := sworn = true ∧ resumed = false ∧ 5000 ≤ bond ∧ months ≤ 12
    ((sworn = true ∧ resumed = false ∧ ¬ok) ↔ sworn = true ∧ resumed = false ∧ (bond ≤ 4999 ∨ 12 < months)) ∧ (bond = 1000 ∨ resumed = true → ¬ok) := by
  dsimp only
  grind

--@ 40268 40271 40277 40285 | 助理出席可满足书记一方到场，令状还要有权签署、首席见证及印章，电子印可替代 | 仅助理任职出席并记录，他人缺席，需印章，权限无其他排除
theorem assistantWrit (limited signed teste physical electronic : Bool) :
    let writ := limited = false ∧ signed = true ∧ teste = true ∧ (physical = true ∨ electronic = true)
    ((writ ∧ physical = false) ↔ limited = false ∧ signed = true ∧ teste = true ∧ physical = false ∧ electronic = true) ∧ (limited = true ∧ signed = true ∧ teste = true ∧ physical = true → ¬writ) := by
  dsimp only
  grind

--@ 40273 40274 40291 | 住房专员获准到职后的本州出庭代理禁令与助理书记更广执业禁令差异 | 专员任用另具专业条件，比较本州诉讼受雇外其他执业，本项未禁不等于许可
theorem specialistBar (funded approved sworn representation otherPractice : Bool) :
    let ready := funded = true ∧ approved = true ∧ sworn = true
    let specialist := ready ∧ representation = true
    let clerk := representation = true ∨ otherPractice = true
    ready → (specialist → clerk) ∧ (clerk ∧ ¬specialist ↔ representation = false ∧ otherPractice = true) := by
  dsimp only
  grind

--@ 40275 40279 | 陪审要求与录音经费认证独立，有合格检查报告可为初步证据而不改变陪审触发 | 事实审判，限被告宪法权未放弃，不裁民事原告独立权利与旧法转引
theorem housingTrial (required waived certified report : Bool) :
    let jury := required = true ∧ waived = false
    ((jury ∧ certified = false ∧ report = true) ↔ required = true ∧ waived = false ∧ certified = false ∧ report = true) ∧ ((certified = true ∧ ¬jury) ↔ certified = true ∧ (required = false ∨ waived = true)) := by
  dsimp only
  grind

--@ 40276 40282 | 民事普通立案与临时禁令签发收费分开，公主体两项明免，第三人申诉费无同句明免 | 仅§19列项，管辖内且已签发，排简易、减免、其他附加费，第三人件数按文本窄读
theorem housingCharges (thirdClaims : Nat) (government issued : Bool) :
    let standard := 120 + (if issued = true then 90 else 0)
    let bill := 120 * thirdClaims + (if government = true then 0 else standard)
    (bill = 0 ↔ government = true ∧ thirdClaims = 0) ∧ (government = false ∧ issued = true → bill = 120 * thirdClaims + 210) ∧ (government = true ∧ thirdClaims > 0 → bill > 0) := by
  dsimp only
  cases government <;> cases issued <;> simp <;> omega

--@ 40276 40286 | 依申诉启动也可能非刑事无缓刑记录，一般程序和简易程序不得据此跳过最高司法法院批准 | 文本非刑判定按四因素均否解释，另比较一般程序规则单名法官批准与简易特别规则明文
theorem housingRules (aggravated repeated finding court single : Bool) :
    let civilFinding := finding = true ∧ aggravated = false ∧ repeated = false
    let generalRule := court = true ∨ single = true
    let summaryRule := court = true
    ((civilFinding ∧ generalRule ∧ ¬summaryRule) ↔ finding = true ∧ aggravated = false ∧ repeated = false ∧ court = false ∧ single = true) ∧ (repeated = true → ¬civilFinding) := by
  dsimp only
  grind

--@ 40278 40282 40197 | 同一住宅关联两案可动议移送不等于任一案件均可由一方径转住房法院；重大许可上诉另需先核管辖 | 西区c.40A普通与Skawski类两个场景，限制主张住宅管辖，其他法院在审，关联案法院移转未假定可克服管辖
theorem forumTransfer (actions : Nat) (major related motion : Bool) :
    let direct := major = false
    let motionRoute := 2 ≤ actions ∧ related = true ∧ motion = true
    ((motionRoute ∧ ¬direct) ↔ 2 ≤ actions ∧ major = true ∧ related = true ∧ motion = true) ∧ (actions = 1 ∧ direct → ¬motionRoute) := by
  dsimp only
  grind

--@ 40281 40282 | 接管人保证金诉讼为专属，普通对应民事案为并行；利害人执行须获授权且通知财政长 | 固定住房法院任命，保证金归州，普通民案另符合西区§3，无特殊优先
theorem bondForum (bondCase treasurer interest authorization notice : Bool) :
    let claimant := treasurer = true ∨ (interest = true ∧ authorization = true ∧ notice = true)
    let exclusivePath := bondCase = true ∧ claimant
    ((exclusivePath ∧ treasurer = false) ↔ bondCase = true ∧ treasurer = false ∧ interest = true ∧ authorization = true ∧ notice = true) ∧ (claimant ∧ ¬exclusivePath ↔ claimant ∧ bondCase = false) := by
  dsimp only
  grind

--@ 40284 40139 | 住房紧急事务在周末假日可有例外，土地法院周六便利条款不含法定假日 | 仅两条列明的非常规办事，排c.220等另法，周六以外只测周日，便利已获相应指示
theorem weekendUrgency (saturday holiday convenience urgent : Bool) :
    let land := saturday = true ∧ holiday = false ∧ convenience = true
    let housing := land ∨ urgent = true
    ((housing ∧ ¬land) ↔ urgent = true ∧ (saturday = false ∨ holiday = true ∨ convenience = false)) ∧ (holiday = true → (housing ↔ urgent = true)) := by
  dsimp only
  grind

--@ 40290 40221 | 住房办公室管理争议三十日内咨询兼听决与土地法院同期限决定的不同明文条件 | 两案均已适式提交给审判法院首席，限办公室日常管理，非选聘，其他一般规定另核
theorem hearingContrast (delay : Nat) (hearing consultation determination : Bool) :
    let recorder := delay ≤ 30 ∧ determination = true
    let housing := recorder ∧ hearing = true ∧ consultation = true
    (recorder ∧ ¬housing ↔ delay ≤ 30 ∧ determination = true ∧ (hearing = false ∨ consultation = false)) ∧ (housing → delay < 31) := by
  dsimp only
  grind


--@ 39963 | 社区差别待遇以武断或缺合理风险支持为双触发，误用合取漏掉恰一项，扩大供应专项例外可屏蔽差异 | 本州本人部分自住、合理服务区、确有地域差别，限定第一句，两门槛作为可独立评估的事实，不主张已有误码
theorem redliningRisk (households : Nat) (arbitrary unsupported program : Bool) :
    let scope := 1 ≤ households ∧ households ≤ 4 ∧ program = false
    let statute := scope ∧ (arbitrary = true ∨ unsupported = true)
    let wrong := scope ∧ arbitrary = true ∧ unsupported = true
    (wrong → statute) ∧ (statute ∧ ¬wrong ↔ scope ∧ arbitrary ≠ unsupported) := by
  dsimp only
  cases arbitrary <;> cases unsupported <;> grind

--@ 39963 | 实践或效果歧视与风险缺陷要交叉满足，统一缺资拒绝与合理统一收费保留不能消除另有任意劝退语句 | 仅比较第二句政策与独立口头劝退，保留仅对应所涉政策，劝退已确影响合理人且属任意
theorem redliningPractice (practice effect riskFault safePractice discourages : Bool) :
    let policy := (practice = true ∨ effect = true) ∧ riskFault = true ∧ safePractice = false
    ((safePractice = true ∧ (policy ∨ discourages = true)) ↔ safePractice = true ∧ discourages = true) ∧ ((policy ∧ practice = false) ↔ practice = false ∧ effect = true ∧ riskFault = true ∧ safePractice = false) := by
  dsimp only
  grind

--@ 39963 | 不利行为须书面理由，地点或状况即使仅为部分原因仍须追加估值与标准 | 不利行为已确定，限两项增列义务，未将合理估价披露免诉扩大
theorem collateralNotice (adverse location condition value standards : Bool) :
    let extra := adverse = true ∧ (location = true ∨ condition = true)
    let defect := extra ∧ (value = false ∨ standards = false)
    ((defect ∧ location = false) ↔ adverse = true ∧ location = false ∧ condition = true ∧ (value = false ∨ standards = false)) ∧ (defect ∧ value = true → standards = false) := by
  dsimp only
  grind

--@ 39963 | 若选择较高金额，二千五百下限不改变任何计算，债权方五百路径独立要求虚假或滥诉认定 | 管理救济已穷尽且法院认定违反，裁量若判按较高额文字，另一方向另案比较，不推必赔
theorem mortgageFloor (loss lenderLoss : Nat) (misrep frivolous : Bool) :
    let damages := max loss 5000
    let adverse := if misrep = true ∨ frivolous = true then max lenderLoss 500 else 0
    (max 2500 damages = damages) ∧ (adverse > 0 ↔ misrep = true ∨ frivolous = true) ∧ (adverse > damages ↔ (misrep = true ∨ frivolous = true) ∧ lenderLoss > damages) := by
  dsimp only
  split <;> grind

--@ 39968 | 即使保额和年初本金相等，要求家财或低于五千免赔额仍禁止；自愿扩保另论 | 一至四户普通首按，主体合格，不处理其他贷款并列上限及联邦优先
theorem floodScope (limit balance deductible : Nat) (contents required : Bool) :
    let blocked := required = true ∧ (balance < limit ∨ contents = true ∨ deductible < 5000)
    ((blocked ∧ limit ≤ balance) ↔ required = true ∧ limit ≤ balance ∧ (contents = true ∨ deductible ≤ 4999)) ∧ (limit = balance ∧ deductible = 5000 → (blocked ↔ contents = true ∧ required = true)) := by
  dsimp only
  grind

--@ 39967 39968 | 不吸储机构获豁免特定附款，不等于另任保险生产人时免同时通知 | 贷款人兼持证生产人，住宅一至四单元，要求洪保，给付法定清晰通知，时点为序次
theorem producerNotice (requirement creditor producer : Nat) (deposits : Bool) :
    let timely := creditor = requirement ∧ producer = requirement
    ((deposits = false ∧ ¬timely) ↔ deposits = false ∧ (creditor ≠ requirement ∨ producer ≠ requirement)) ∧ (timely → creditor = producer) := by
  dsimp only
  grind

--@ 39966 39957 | 短票续期权的交易笔数和工具期间不套用于反向抵押，反向另需符合两条 | 一至四户本州自有自住，第一案为购买融资分期不足摊清个人贷款，同一控制已合并且调息通知另具，次案反向
theorem renewalScope (loans loanMonths mortgageMonths : Nat) (secSeven secSevenA : Bool) :
    let automatic := 5 < loans ∧ loanMonths < mortgageMonths
    let reverseAllowed := secSeven = true ∧ secSevenA = true
    ((reverseAllowed ∧ ¬automatic) ↔ secSeven = true ∧ secSevenA = true ∧ (loans ≤ 5 ∨ mortgageMonths ≤ loanMonths)) ∧ (loans = 5 → ¬automatic) := by
  dsimp only
  grind

--@ 39961 | 原担保额与余额加三期取较大值，欠付调整后超过部分在特别补救时从后；利率不得提高 | 原一至四户自住房主请求，通知后为补救，非另法增额，三期同额，其他要件合格
theorem paymentRevision (secured due installment advanced : Nat) (rateRaised : Bool) :
    let cap := max secured (due + 3*installment)
    let junior := due + advanced - cap
    ((junior > 0) ↔ secured < due + advanced ∧ 3*installment < advanced) ∧ ((rateRaised = false ∧ junior = 0) ↔ rateRaised = false ∧ (due + advanced ≤ secured ∨ advanced ≤ 3*installment)) := by
  dsimp only
  grind

--@ 39944 39948 | 善意可依签名授权扫描件，指定还款日不超三十天；仅邮址普通信五工作日内盖戳可早于收件 | 请求日和回执已折成各自天数，非隔夜，其他方式有完整必要联系方式
theorem payoffLetter (specified postmark arrival : Nat) (signed onlyMail : Bool) :
    let route := signed = true ∧ specified ≤ 30 ∧ ((onlyMail = true ∧ postmark ≤ 5) ∨ (onlyMail = false ∧ arrival ≤ 5))
    ((route ∧ arrival > 5) ↔ signed = true ∧ specified ≤ 30 ∧ onlyMail = true ∧ postmark ≤ 5 ∧ arrival > 5) ∧ (arrival ≤ 5 ∧ postmark ≤ arrival ∧ signed = true ∧ specified ≤ 30 → route) := by
  dsimp only
  grind

--@ 39946 39949 | 已有合格签署并经公证无需再表决，四十五日内寄送登记证明而无登记信息仍不满足登记加副本路线 | 符合§55(b)，债已全清，仅§55(a)(1)两途，不论其他传递义务
theorem dischargeVote (elapsed : Nat) (notarized authorized recorded info original : Bool) :
    let ok := notarized = true ∧ authorized = true ∧ elapsed ≤ 45 ∧ ((recorded = true ∧ info = true) ∨ original = true)
    (ok ∧ original = false → recorded = true ∧ info = true) ∧ (recorded = true ∧ info = false ∧ original = false → ¬ok) ∧ (ok ∧ recorded = false → original = true) := by
  dsimp only
  grind

--@ 39947 | 一至四户缺辅助文件时替代所有人宣誓至少须持有超过一年，与律师函三十天且无及时书面异议合并 | 仅(a)(3)(i)(B)路径，排原抵押人证明，律师已核付款和催告，其他善意及登记条件满足
theorem missingDischarge (months days : Nat) (objection : Bool) :
    let pass := 12 < months ∧ 30 ≤ days ∧ objection = false
    (pass ∧ months ≤ 13 ∧ days ≤ 30 ↔ months = 13 ∧ days = 30 ∧ objection = false) ∧ (months = 12 ∨ objection = true → ¬pass) := by
  dsimp only
  grind

--@ 39954 39955 40087 | 亲属关系具结证据与澄清权源律师证明可并存，单凭已录一般声明不等于诉讼待决通知 | 原告与继受人外第三人、未登记土地，非扣押，律师已确认助益，另有实际知悉或合式待决备忘另给
theorem affidavitLimits (kinship knowledge lawyer actual memorandum : Bool) :
    let affidavits := kinship = true ∧ knowledge = true ∧ lawyer = true
    let notice := actual = true ∨ memorandum = true
    ((affidavits ∧ ¬notice) ↔ kinship = true ∧ knowledge = true ∧ lawyer = true ∧ actual = false ∧ memorandum = false) ∧ (actual = false ∧ notice → memorandum = true) := by
  dsimp only
  grind

--@ 39974 39975 39912 | 法定式非唯一，1913界线按签立或交付；可仅用转让词 | 只测§28适用的时点与形式，文书仅用assign，非主张先前文书无效，其他法定形式合法
theorem formFreedom (executedLater deliveredLater statutory lawfulOther : Bool) :
    let form := statutory = true ∨ lawfulOther = true
    let rule := executedLater = true ∨ deliveredLater = true
    ((form ∧ rule ∧ executedLater = false ∧ statutory = false) ↔ executedLater = false ∧ deliveredLater = true ∧ statutory = false ∧ lawfulOther = true) ∧ (rule ∧ deliveredLater = false → executedLater = true) := by
  dsimp only
  grind

--@ 39896 39903 40081 | 让与可及范围不因前手外国籍缩小，信托用语与未声明时默认受让人用益区分 | 足以按买卖契据让与，法定时间，只有明示信托或未声明两类，外国籍为唯一疑点
theorem quitclaimUse (extent : Nat) (trustWords foreignPrior : Bool) :
    let grant := if trustWords = true then 0 else extent
    let mistaken := if foreignPrior = true then 0 else grant
    ((grant ≠ mistaken) ↔ foreignPrior = true ∧ trustWords = false ∧ extent > 0) ∧ (trustWords = true → grant = 0) := by
  dsimp only
  cases trustWords <;> cases foreignPrior <;> simp <;> omega

--@ 39900 39901 39904 39910 | 法定式含无负担担保和先按履行及提前两天递交续保单，默认收益保有仅至违约 | 固定实际续保义务及其余履行，无特约、无补正，针对未披露负担造成的担保违反，逾期不判断占有后果
theorem standardMortgage (leadDays : Nat) (encumbrance priorOK rentClause : Bool) :
    let intact := encumbrance = false ∧ priorOK = true ∧ 2 ≤ leadDays
    let rents := intact ∧ rentClause = false
    (rents → priorOK = true ∧ encumbrance = false) ∧ (priorOK = true ∧ encumbrance = false ∧ ¬rents ↔ priorOK = true ∧ encumbrance = false ∧ (leadDays ≤ 1 ∨ rentClause = true)) := by
  dsimp only
  grind

--@ 39906 39907 39908 | 合作银行式月缴超过四月不付与其他违约是独立出售权条件，第四月其他违约不受等待 | 逾期整月仍欠，非提前清偿，其他法定出售程序独立，不推已可拍卖
theorem cooperativeSale (months : Nat) (arrears other : Bool) :
    let power := (arrears = true ∧ 4 < months) ∨ other = true
    ((power ∧ months ≤ 4) ↔ other = true ∧ months ≤ 4) ∧ ((power ∧ other = false) ↔ arrears = true ∧ 5 ≤ months ∧ other = false) := by
  dsimp only
  grind

--@ 39934 39935 39936 39937 40082 40083 | 限嗣地产例外可破一般期待保护，占有者单独或余留权人与终身权人共同处分，衡平取得者要请求才有明文转法律权路径 | 合式普通契据，余留权既得，仅本章例外，未另授权
theorem tailOverride (remainder holderSigns lifeSigns equitable requested : Bool) :
    let barred := holderSigns = true ∧ (remainder = false ∨ lifeSigns = true)
    let compel := barred ∧ equitable = true ∧ requested = true
    ((compel ∧ lifeSigns = false) ↔ remainder = false ∧ holderSigns = true ∧ lifeSigns = false ∧ equitable = true ∧ requested = true) ∧ (remainder = true ∧ lifeSigns = false → ¬barred) ∧ (barred ∧ ¬compel ↔ barred ∧ (equitable = false ∨ requested = false)) := by
  dsimp only
  grind

--@ 39938 39940 39941 | 对未生利害人代表义务不能以出售必要或便利取代，受托执行另须具保 | 限列举后续权益、适格申请、法院有利裁量，通知包括可能生育相关后代者，原利益归属固定
theorem futureInterests (necessary expedient notice representative bonded : Bool) :
    let front := (necessary = true ∨ expedient = true) ∧ notice = true ∧ representative = true
    let act := front ∧ bonded = true
    ((act ∧ necessary = false) ↔ necessary = false ∧ expedient = true ∧ notice = true ∧ representative = true ∧ bonded = true) ∧ (front ∧ ¬act → bonded = false) := by
  dsimp only
  grind

--@ 39942 | 定额或年金负担下解除出售需保全付款，可购买年金；若用指定受托人还须担保 | 通知听审已具，三种法院认可方式可并列，判令依明示选择
theorem chargedLand (annuity trustee bond other : Bool) :
    let secure := annuity = true ∨ trustee = true ∨ other = true
    let ok := secure ∧ (trustee = false ∨ bond = true)
    ((secure ∧ ¬ok) ↔ trustee = true ∧ bond = false) ∧ (annuity = true ∧ trustee = false → ok) := by
  dsimp only
  grind


--@ 39919 39931 | 已婚者不必隔离询问且可依法用其他格式，仅允示范并要求单独询问漏列两类 | 确认官员与本人签署均有效，实质合法其他格式已独立核实，非替代自愿
theorem acknowledgementChoice (model other lawful separate : Bool) :
    let proper := model = true ∨ (other = true ∧ lawful = true)
    let narrow := model = true ∧ separate = true
    (narrow → proper) ∧ (proper ∧ ¬narrow ↔ (model = true ∧ separate = false) ∨ (model = false ∧ other = true ∧ lawful = true)) := by
  dsimp only
  grind

--@ 40074 40075 | 还款能力推定恰半数也可成立但不能弥补缺咨询证明所致的不可执行 | 固定已核月毛收入、全部还款按适当指数计，剩余充足另给，无§17补救，电话咨询可符
theorem counselPayment (income debt : Nat) (adequate certificate evidence : Bool) :
    let presumed := 2*debt ≤ income ∧ adequate = true
    let counseling := certificate = true ∧ evidence = true
    (presumed ∧ ¬counseling ↔ 2*debt ≤ income ∧ adequate = true ∧ (certificate = false ∨ evidence = false)) ∧ (income = 2*debt ∧ adequate = true → presumed) := by
  dsimp only
  grind

--@ 40063 40065 40079 | 两期提前合并不触发以上限，前三期平均的两倍可取等号，季节调整不豁免负摊还 | 高成本贷款，以前三期合计为基数检验第四期，合并款源于贷款款项，未审其他期
theorem paymentDesign (sum previousCount nextPayment : Nat) (seasonal negative : Bool) :
    let schedule := seasonal = true ∨ 3*nextPayment ≤ 2*sum
    let allOk := schedule ∧ previousCount ≤ 2 ∧ negative = false
    ((schedule ∧ ¬allOk) ↔ schedule ∧ (2 < previousCount ∨ negative = true)) ∧ (3*nextPayment = 2*sum ∧ previousCount = 2 → (allOk ↔ negative = false)) := by
  dsimp only
  grind

--@ 40064 40076 39961 | 普通自住房重订百分之一上限内的正费仍触及高成本修订禁费，提前还款约款独立禁止 | 固定交易同时属于两章贷款且非新发，按较高余额，排报告行政费，从严合并测试
theorem feeOverlay (base fee : Nat) (highCost prepay : Bool) :
    let regular := 100*fee ≤ base
    let joint := regular ∧ (highCost = false ∨ (fee = 0 ∧ prepay = false))
    (regular ∧ ¬joint ↔ regular ∧ highCost = true ∧ (0 < fee ∨ prepay = true)) ∧ (joint ∧ highCost = true → fee = 0) := by
  dsimp only
  grind

--@ 40066 40071 | 选新场所无额外花费仍可能因拖延或限制抗辩而无效；成立本章违反连带触发第93A章 | 固定可在本州法院提起，高成本放贷人加入争议条款，未补救，是否受损另给
theorem forumDefense (inconvenient costly delayed restricts aggrieved : Bool) :
    let void := inconvenient = true ∨ costly = true ∨ delayed = true ∨ restricts = true
    let borrowerRoute := void ∧ aggrieved = true
    ((borrowerRoute ∧ inconvenient = false ∧ costly = false) ↔ inconvenient = false ∧ costly = false ∧ (delayed = true ∨ restricts = true) ∧ aggrieved = true) ∧ (void ∧ ¬borrowerRoute → aggrieved = false) := by
  dsimp only
  grind

--@ 40067 | 承包商单收票据不在直付路径，托管须借款人选择且三方在付款前书面签署 | 限法定高成本住房改良支出，直付仅借款人抬头或共同，托管途径独立
theorem contractorEscrow (signed paid : Nat) (borrower joint escrow election : Bool) :
    let direct := borrower = true ∨ joint = true
    let allowed := direct ∨ (escrow = true ∧ election = true ∧ signed < paid)
    ((allowed ∧ ¬direct) ↔ borrower = false ∧ joint = false ∧ escrow = true ∧ election = true ∧ signed < paid) ∧ (paid = signed → (allowed ↔ direct)) := by
  dsimp only
  grind

--@ 40068 | 禁收政策、合同保证与合理抽查合并才开(a)例外；五年外无追收仍可有(b)(2)逾六十日途径 | 在贷款期间，个人上限诉，排加速及其他列项，满足独立借款人请求，防御性另读，不等于撤销
theorem assigneeTwoPaths (months overdue : Nat) (policy warranty sampling : Bool) :
    let exclusion := policy = true ∧ warranty = true ∧ sampling = true
    let later := 60 < months ∧ 60 ≤ overdue
    ((exclusion ∧ later) ↔ policy = true ∧ warranty = true ∧ sampling = true ∧ months ≥ 61 ∧ 60 ≤ overdue) ∧ (months = 61 ∧ overdue = 60 → later) := by
  dsimp only
  grind

--@ 40069 40078 40080 | 合规浮息变动不授权提前催收，书面通知补救机会仍需违约；鼓励再融资前违约独立禁止 | 合规合同浮息，是否由违约或加速触发给定，无其他担保危害，欺诈项非诱导，机会含书面接触
theorem defaultBehavior (trigger fraud missed opportunity encourage : Bool) :
    let demand := fraud = true ∨ (missed = true ∧ opportunity = true)
    let otherOk := trigger = false ∧ encourage = false
    ((otherOk ∧ ¬demand) ↔ trigger = false ∧ encourage = false ∧ fraud = false ∧ (missed = false ∨ opportunity = false)) ∧ (demand ∧ fraud = false → missed = true ∧ opportunity = true) := by
  dsimp only
  grind

--@ 40070 | 交割三十日外仍可由发现后六十日善意错误补救，但法律判断不能走第二路 | 早于起诉，第二路亦早于书面通知，已全额返还调整、告知并按借款人选择，非故意且预防程序具备
theorem cureClock (discovered cured : Nat) (legalError : Bool) :
    let early := cured ≤ 30
    let rescue := legalError = false ∧ cured ≤ discovered + 60
    discovered ≤ cured → (((early ∨ rescue) ∧ ¬early ↔ 30 < cured ∧ legalError = false ∧ cured ≤ discovered+60) ∧ (legalError = true → ((early ∨ rescue) ↔ early))) := by
  dsimp only
  grind

--@ 40084 40086 40120 | 首受让人为终身权人，终止后合理期可取附着物，不由此取得再次采伐权 | 死后给其继承人完全产权，首人受让人操作，法院已令首伐，无另约；再次采伐路径另需许可
theorem lifeFixtures (lifeContinues reasonable override permission : Bool) :
    let remove := (lifeContinues = true ∨ reasonable = true) ∧ override = false
    ((remove ∧ lifeContinues = false) ↔ lifeContinues = false ∧ reasonable = true ∧ override = false) ∧ (lifeContinues = true ∧ remove ∧ permission = false ↔ lifeContinues = true ∧ override = false ∧ permission = false) := by
  dsimp only
  grind

--@ 40088 40089 | 终局驳回可按需取结案证；普通扣押可为待决通知而开启判决六十日路径 | 另项1892年后普通不动产判决，与撤案对比，未登记土地，只问明示充分条件
theorem recordJudgment (day : Nat) (dismissed demand pending attachment : Bool) :
    let close := dismissed = true ∧ demand = true
    let timely := dismissed = false ∧ (pending = true ∨ attachment = true) ∧ day ≤ 60
    ¬(close ∧ timely) ∧ (timely ∧ pending = false ↔ dismissed = false ∧ pending = false ∧ attachment = true ∧ day ≤ 60) := by
  dsimp only
  grind

--@ 40095 40097 | 继承不独消灭返还权，证书三十日内记录还需两见证且满三年后才有初步证据 | 现代非抵押明示条件违背及时进入，c.260未阻断，见证人具结，法定继承人适格，时点取整月
theorem entryProof (witnesses recording months : Nat) :
    let prima := 2 ≤ witnesses ∧ recording ≤ 30 ∧ 36 < months
    (prima ∧ witnesses ≤ 2 ∧ recording ≥ 30 ↔ witnesses = 2 ∧ recording = 30 ∧ 37 ≤ months) ∧ (months = 36 → ¬prima) := by
  dsimp only
  omega

--@ 40096 40111 40122 | 期待权可附条件转让且不因前权终止独自失效，继承人类别另按享有事件时点判断 | 1916年后有效设权，假设早逝将由继承人完全继承，事件在永续期限内，无相反意旨，继承人身份区间外给
theorem contingencyDeath (transferred eventDay joins leaves : Nat) :
    let eligible := joins ≤ eventDay ∧ eventDay < leaves
    let earlier := joins ≤ transferred ∧ transferred < leaves
    transferred < eventDay → ((eligible ∧ ¬earlier ↔ transferred < joins ∧ joins ≤ eventDay ∧ eventDay < leaves) ∧ (earlier ∧ ¬eligible ↔ joins ≤ transferred ∧ transferred < leaves ∧ leaves ≤ eventDay)) := by
  dsimp only
  omega

--@ 40121 40122 | 不留后代默认按生前或死时而非无限世代，继承人类别默认事件时，明示相反可分别切换 | 一八八八年四月三十日之后文书，两约款独立，死亡前已无后代另给，后世失败只作字面对照
theorem issueClass (death eventDay : Nat) (absent oppositeIssue oppositeClass : Bool) :
    let atDeath := absent = true ∧ oppositeIssue = false
    let shifted := oppositeClass = false ∧ death ≠ eventDay
    ((atDeath ∧ ¬shifted) ↔ absent = true ∧ oppositeIssue = false ∧ (oppositeClass = true ∨ death = eventDay)) ∧ (shifted → ¬death = eventDay) := by
  dsimp only
  grind

--@ 40113 40114 40115 | 保护开放空间的慈善持有者在有市经理城市须经理、市议会及环境批准，地块索引不能代替任何一项 | §31所列禁建约定，慈善宗旨吻合，限欠合同关系抗辩排除，地图标识充分
theorem conservationIndex (manager council stateApproval indexed : Bool) :
    let defense := manager = true ∧ council = true ∧ stateApproval = true
    ((indexed = true ∧ ¬defense) ↔ indexed = true ∧ (manager = false ∨ council = false ∨ stateApproval = false)) ∧ (defense ∧ indexed = false → stateApproval = true) := by
  dsimp only
  grind

--@ 40119 39935 | 限嗣剩余不经本项执行转完全产权，但终身人与既得剩余人仍可共同转 | 仅债务执行完结和自愿处分分案，普通契据，执行不含其他根据
theorem tailDebts (remainder executed bothSign : Bool) :
    let debt := remainder = false ∧ executed = true
    let voluntary := remainder = true ∧ bothSign = true
    ¬(debt ∧ voluntary) ∧ (executed = true ∧ ¬debt ∧ voluntary ↔ remainder = true ∧ executed = true ∧ bothSign = true) := by
  dsimp only
  grind

--@ 40132 40133 40134 | 旧有效限制保留仍排除第三十年未触发而绝对化的首句，不论法律或衡平 | 适用本章无其他排除，以占有起完整月，选定占有后发生条件；§7第二句另核
theorem absoluteLimit (createdToPossess elapsed : Nat) (validOld equitable : Bool) :
    let mature := 360 < elapsed
    let premature := 360 < createdToPossess + elapsed
    (mature → premature) ∧ ((validOld = true ∧ premature ∧ ¬mature) ↔ validOld = true ∧ elapsed ≤ 360 ∧ 360 < createdToPossess+elapsed) ∧ (equitable = true ∧ elapsed = 361 → mature) := by
  dsimp only
  grind

--@ 40136 40137 | 援引可选财产管理权不自带残障留存权，符合配偶扣除的给付另限为直接或为其利益支用 | 可撤销时设立人要求购置，另给受领人无能力已认定，扣除只作既定资格
theorem fiduciaryPowers (optional revocable requested disability spouseException : Bool) :
    let buy := optional = true ∧ revocable = true ∧ requested = true
    let retain := disability = true ∧ spouseException = false
    ((buy ∧ ¬retain) ↔ optional = true ∧ revocable = true ∧ requested = true ∧ (disability = false ∨ spouseException = true)) ∧ (spouseException = true → ¬retain) := by
  dsimp only
  grind


/-- Only the monetary ceiling in c.188 §5(d). Each input is a candidate amount
    in whole dollars, bounded by the relevant equity in that person's home. -/
def twoHomes (cap first second x y : Nat) : Prop :=
  x ≤ first ∧ y ≤ second ∧ x + y ≤ cap

def leftImage (cap first second x : Nat) : Prop := ∃ y, twoHomes cap first second x y
def rightImage (cap first second y : Nat) : Prop := ∃ x, twoHomes cap first second x y

--@ 40345 40355 | 增额前后每位配偶的单项可通过金额集合均不变，当且仅当各自备选净值都没有超过旧限 | 仅检验两处分别有效普通申报的总额限制，费用债权和执行分配不在模型内，非负整美元
theorem unchangedCoordinates (first second : Nat) :
    (((∀ x, leftImage 500000 first second x ↔ leftImage 1000000 first second x) ∧
      (∀ y, rightImage 500000 first second y ↔ rightImage 1000000 first second y)) ↔
       first ≤ 500000 ∧ second ≤ 500000) := by
  have L (cap x : Nat) : leftImage cap first second x ↔ x ≤ first ∧ x ≤ cap := by
    constructor
    · rintro ⟨y,h1,_,h2⟩; omega
    · rintro ⟨a,b⟩; exact ⟨0,a,Nat.zero_le _,by omega⟩
  have R (cap y : Nat) : rightImage cap first second y ↔ y ≤ second ∧ y ≤ cap := by
    constructor
    · rintro ⟨x,_,h1,h2⟩; omega
    · rintro ⟨a,b⟩; exact ⟨0,Nat.zero_le _,a,by omega⟩
  simp only [L,R]
  constructor
  · rintro ⟨h,g⟩
    specialize h 500001
    specialize g 500001
    omega
  · rintro ⟨a,b⟩
    constructor <;> intro n <;> omega

--@ 40345 40355 | 增额能改变至少一组双人金额通过与否，当且仅当两房备选上界合计超过五十万 | 同一事实下只改法定金额参数，两处分别有效§3普通申报，排老年与残障特别路径
theorem pairChanges (first second : Nat) :
    (∃ x y, twoHomes 1000000 first second x y ∧ ¬twoHomes 500000 first second x y)
      ↔ 500000 < first + second := by
  unfold twoHomes
  constructor
  · rintro ⟨x,y,h,k⟩; omega
  · intro h
    refine ⟨min first 500001, 500001 - min first 500001, ?_⟩
    omega

--@ 40345 40355 | 两处备选上界各三十五万时，个人投影完全相同且两个满额同列从超限变为未超限 | 夫妻分别有一主居所，双申报均合法；不证明具体执行金额或任何分配顺序
theorem twoHomesExample :
    (∀ x, leftImage 500000 350000 350000 x ↔ leftImage 1000000 350000 350000 x) ∧
    (∀ y, rightImage 500000 350000 350000 y ↔ rightImage 1000000 350000 350000 y) ∧
    twoHomes 1000000 350000 350000 350000 350000 ∧
    ¬twoHomes 500000 350000 350000 350000 350000 := by
  have h := (unchangedCoordinates 350000 350000).mpr (by omega)
  exact ⟨h.1,h.2,by unfold twoHomes; omega,by unfold twoHomes; omega⟩


--@ 40339 40340 | 开窗本身不能形成阻建光气权，直接日照仍可独立由明授、契约或许可取得 | 已具相邻土地，三途分别有效，排其他来源，不把量度条款当必要
theorem solarAccess (windows grant covenant permit : Bool) :
    let right := grant = true ∨ covenant = true ∨ permit = true
    ((windows = true ∨ right) ∧ ¬right ↔ windows = true ∧ grant = false ∧ covenant = false ∧ permit = false) ∧ (right ∧ grant = false ∧ covenant = false → permit = true) := by
  dsimp only
  grind

--@ 40342 40343 | 连贴六日或个人送达即扰动可诉；三月内随附登记证书为终局证据另加条件，胜诉名义赔偿仍全费 | 指定人，履行送达或张贴者均合格，证书形式合式，登记月自完成算
theorem stopUse (days recordMonth : Nat) (served prevailed : Bool) :
    let disturbed := 6 ≤ days ∨ served = true
    let conclusive := disturbed ∧ recordMonth ≤ 3
    let costs := disturbed ∧ prevailed = true
    ((costs ∧ ¬conclusive) ↔ prevailed = true ∧ (days ≥ 6 ∨ served = true) ∧ recordMonth ≥ 4) ∧ (served = false ∧ conclusive → 6 ≤ days) := by
  dsimp only
  grind

--@ 40344 | 排水列于自建设施，授权公司进入条列未明列；未接入业主不得被该公司加收 | 固定邻接、契据进出权、合规和不妨碍他人，比较水与排水两种，限明示列举，不推默示禁止
theorem utilityWay (obstruct overlaps sewer connected : Bool) :
    let build := obstruct = false ∧ overlaps = false
    let company := build ∧ sewer = false
    ((build ∧ ¬company) ↔ obstruct = false ∧ overlaps = false ∧ sewer = true) ∧ (company ∧ connected = false → sewer = false ∧ obstruct = false) := by
  dsimp only
  grind

--@ 40345 40353 40355 40346 | 夫妻均按份共有两房、各只居一处且分别有效申报，按居民人数计算时各房分母为一，后申报不凭自身取消先申报者权利 | 先甲后乙，二人均有产权且家属范围仅二人，甲不住也不拟居乙屋，乙原不享甲屋权利；不推资格自动成立
theorem marriedHomes (limit : Nat) (firstLivingSecond secondLivingFirst : Bool) :
    let countFirst := 1 + (if secondLivingFirst = true then 1 else 0)
    let countSecond := 1 + (if firstLivingSecond = true then 1 else 0)
    let cancelFirst := firstLivingSecond = true
    firstLivingSecond = false ∧ secondLivingFirst = false → limit / countFirst = limit ∧ limit / countSecond = limit ∧ ¬cancelFirst := by
  dsimp only
  intro h; simp [h.1, h.2]

--@ 40354 40355 | 自动保护在随后申报被判无效后回到原产生时点；同屋无间断的随后申报回到最早备案，两日未必相等 | 已同一家庭、受益人适格、满足§5(d)，比较替代情形，不推金额倒溯
theorem relationBack (creation firstRecord laterRecord : Nat) :
    creation ≤ firstRecord ∧ firstRecord < laterRecord → (((creation ≠ firstRecord) ↔ 0 < firstRecord-creation) ∧ (creation = firstRecord → laterRecord - creation = laterRecord - firstRecord) ∧ (firstRecord < laterRecord ∧ creation < firstRecord → laterRecord - firstRecord < laterRecord - creation)) := by
  omega

--@ 40354 40360 | 非产权配偶未签不妨碍全体业主按揭优先，却阻断无记录文件新贷款特别从属路径 | 仅自动保护，固定该配偶一人、豁免140D、粗体声明内容全、无其他例外，金额整元
theorem subordination (principal font : Nat) (owners spouse : Bool) :
    let loan := principal ≤ 20000 ∧ 12 ≤ font ∧ owners = true ∧ spouse = true
    ((owners = true ∧ ¬loan) ↔ owners = true ∧ (20000 < principal ∨ font < 12 ∨ spouse = false)) ∧ (loan → owners = true) ∧ (spouse = false → ¬loan) := by
  dsimp only
  grind

--@ 40359 40353 40360 | 在先存续负担、扶养命令与后设部分按揭分别检验；后设按揭只从属签署方相应权益 | 固定登记在前且合法，无其他例外，两位所有人独立比较，不触及执行额
theorem partialMortgage (prior support signedFirst signedSecond : Bool) :
    let aLost := prior = true ∨ support = true ∨ signedFirst = true
    let bLost := prior = true ∨ support = true ∨ signedSecond = true
    ((aLost ∧ ¬bLost) ↔ prior = false ∧ support = false ∧ signedFirst = true ∧ signedSecond = false) ∧ ((aLost ↔ bLost) ↔ prior = true ∨ support = true ∨ (signedFirst = true ↔ signedSecond = true)) := by
  dsimp only
  grind

--@ 40352 40355 | 合格残障者须社保奖函或医师函随录，军人身份漏载不独使无效；不得同时享§3 | 非老年，声明已述残障且其他内容、签署和记录合格，证据各已核实录入，普通路径未终结则作不能并持
theorem specialDisability (award doctor omitted regularHeld : Bool) :
    let eligible := (award = true ∨ doctor = true) ∧ regularHeld = false
    ((eligible ∧ omitted = true ∧ award = false) ↔ award = false ∧ doctor = true ∧ omitted = true ∧ regularHeld = false) ∧ (regularHeld = true → ¬eligible) := by
  dsimp only
  grind

--@ 40347 | 卖房与灾损分别一年二年，换住处共同截断，灾后修复早于一年可能反而先止 | 计算自事件的保护截止月，置换指另获主要住宅，临时住宿排除，比较两案
theorem proceeds (newHome repaired : Nat) :
    let sale := min newHome 12
    let fire := min (min newHome repaired) 24
    (fire < sale ↔ repaired < min newHome 12) ∧ (sale < fire ↔ 12 < newHome ∧ 12 < repaired) := by
  dsimp only
  omega

--@ 40346 40349 | 军事服役单独离家不触发放弃，与受让人依已录未婚陈述及复住不推翻既有优先分开 | 无婚配争议、事实为真、受让人有偿，已依赖该陈述受领，非服役组事实构成放弃，分别看离家及后续依赖交易
theorem reliance (military recorded goodfaith returnHome : Bool) :
    let abandonment := military = false
    let rely := recorded = true ∧ goodfaith = true
    let mistaken := rely ∧ returnHome = false
    ((rely ∧ ¬mistaken) ↔ recorded = true ∧ goodfaith = true ∧ returnHome = true) ∧ (rely ∧ ¬abandonment → military = true ∧ goodfaith = true) := by
  dsimp only
  grind

--@ 40348 | 价值严格超适用额才触发三人评估，债务人与受让方不指定的空位法院补足 | 州内破产法文本，权利已认定，合格无利害关系，排联邦效力争议
theorem homesteadAppraisal (value limit : Nat) (debtor assignee : Bool) :
    let privateCount := (if debtor = true then 1 else 0) + (if assignee = true then 1 else 0)
    let byCourt := if limit < value then 3-privateCount else 0
    (byCourt = 0 ↔ value ≤ limit) ∧ (limit < value → byCourt + privateCount = 3) := by
  dsimp only
  split <;> grind

--@ 40350 40356 40360 | 家庭案已录处分限制至撤销；即使已书面确认保护说明，贷款人仍不得要求解除 | 拟办住房抵押，已录命令附描述且通知充分情况另给，令外无阻碍，不等同于按揭优先性
theorem closingRestrictions (order revoked summary written releaseAsked : Bool) :
    let held := order = true ∧ revoked = false
    let disclosure := summary = true ∧ written = true
    let passes := ¬held ∧ disclosure ∧ releaseAsked = false
    ((disclosure ∧ ¬passes) ↔ disclosure ∧ (held ∨ releaseAsked = true)) ∧ (passes → releaseAsked = false) := by
  dsimp only
  grind


--@ 40003 40060 40061 | 既得权保留使优先规则不能一概压过公寓法，冲突的一般衡平原则也不自动补充；可避免废止时不得默示废止 | 对比同一规则面对c.183A冲突、既得与否、补充原则一致性，限解释方法
theorem interpretPriority (conflict vested inconsistent avoidable : Bool) :
    let override := conflict = true ∧ vested = false
    let supplement := inconsistent = false
    ((conflict = true ∧ ¬override ∧ supplement ∧ avoidable = true) ↔ conflict = true ∧ vested = true ∧ inconsistent = false ∧ avoidable = true) ∧ (override → vested = false) := by
  dsimp only
  grind

--@ 40004 40006 | 已录项目新增许可按单位八成同意，既有表决权调整按投票八成且投票者一致，反对票产生差异 | 假设各一等权、共百人百单位，第一案无加码，第二排§12(a)(5)，人数作为两案相同参数
theorem differentEighties (yes no : Nat) :
    let first := 80 ≤ yes
    let second := 80 ≤ yes+no ∧ no = 0
    yes+no ≤ 100 → (second → first) ∧ ((first ∧ ¬second) ↔ 80 ≤ yes ∧ 0 < no) := by
  dsimp only
  omega

--@ 40005 40011 40012 | 十三份以上须首转前管理和凭证记录，多地许可排除部分文件内容不当然免除凭证手续 | 比较份数，第十二条例外仅测试前七款，不定其他手续效力
theorem recordingCluster (shares appointment transfer : Nat) (multi recorded : Bool) :
    let detailed := 12 < shares ∧ multi = false
    let defect := 12 < shares ∧ (appointment ≥ transfer ∨ recorded = false)
    ((defect ∧ ¬detailed) ↔ 13 ≤ shares ∧ multi = true ∧ (transfer ≤ appointment ∨ recorded = false)) ∧ (shares = 12 → ¬defect) := by
  dsimp only
  grind

--@ 40007 40008 | 第十四条转引缺靶与独立适用第十五条终止后共有人分割，两入口差集 | 仅新法适用的产权，百份等权，无出售受托安排，已签书面协议且录于全区，未将缺失编号当禁止裁判
theorem partitionReference (yes lead recorded expiry : Nat) (instrumentPermits : Bool) :
    let wind := yes ≥ 65 ∧ lead ≥ 30 ∧ recorded ≤ expiry
    let harmonized := instrumentPermits = true ∨ wind
    ((harmonized ∧ instrumentPermits = false) ↔ instrumentPermits = false ∧ 65 ≤ yes ∧ 30 ≤ lead ∧ recorded ≤ expiry) ∧ (yes = 65 ∧ lead = 30 ∧ recorded = expiry → harmonized) := by
  dsimp only
  grind

--@ 40009 40016 | 广告牌与售楼处的保留权移转都要求受让方签署和每区登记，售楼处另须文书明确场地条件 | 两区，其他限制均合，原始保留权已具，仅问移转后可维持条件
theorem officeTransfer (signed first second detailed : Bool) :
    let sign := signed = true ∧ first = true ∧ second = true
    let office := sign ∧ detailed = true
    (sign ∧ ¬office ↔ signed = true ∧ first = true ∧ second = true ∧ detailed = false) ∧ (second = false → ¬office) := by
  dsimp only
  grind

--@ 40010 40014 40015 | 两人以上代表诉权不得以抵押权人同意条款阻止，无管理方且开发商等已退出时小项目业主承接 | 比较无管理方承接与协会代理，限影响项目的诉讼，不推单人无独立权
theorem litigationAuthority (shares owners : Nat) (exited approved : Bool) :
    let ownersPower := shares ≤ 12 ∧ exited = true
    let represent := 2 ≤ owners
    ((ownersPower ∧ represent ∧ approved = false) ↔ shares ≤ 12 ∧ exited = true ∧ owners ≥ 2 ∧ approved = false) ∧ (shares = 13 → ¬ownersPower) := by
  dsimp only
  grind

--@ 40013 40017 | 仅以持票控制计，二成恰不足；缩减项目的租赁通常排除，规避性纳入再例外 | 百票，无其他关联或不公，控制期间订立，已退出，通知满九十日方可按此终止
theorem affiliateLease (votes days : Nat) (shrinks evasion : Bool) :
    let trigger := 20 < votes ∧ 90 ≤ days ∧ (shrinks = false ∨ evasion = true)
    (trigger ∧ shrinks = true ↔ 21 ≤ votes ∧ 90 ≤ days ∧ shrinks = true ∧ evasion = true) ∧ (votes = 20 → ¬trigger) := by
  dsimp only
  grind

--@ 40018 40019 | 合理维修进入造成损坏由管理人及时修复，业主个人责任不因单有产权或管理方行为而来 | 仅比较法定责任根据，自身过错给定，非全面侵权赔偿
theorem maintenanceEntry (damaged own otherAgent managerOnly : Bool) :
    let basis := own = true ∨ otherAgent = true
    ((damaged = true ∧ ¬basis) ↔ damaged = true ∧ own = false ∧ otherAgent = false) ∧ (managerOnly = true ∧ own = false ∧ otherAgent = false → ¬basis) := by
  dsimp only
  grind

--@ 40020 40028 | 超十二份统一保险净额至少九成，供应不足有通知后备；§26信托交易第三人明知越权另失明文保护 | 已开始要约、无替代安排，重置值正数，另固定有受托人交易，权力被超越
theorem trustInsurance (value amount deductible : Nat) (available actual : Bool) :
    let insufficient := available = true ∧ 10*(amount-deductible) < 9*value
    value > 0 → ((insufficient ∧ actual = false) ↔ available = true ∧ 10*amount < 9*value + 10*deductible ∧ actual = false) ∧ (available = false → ¬insufficient) := by
  dsimp only
  grind

--@ 40021 40022 40006 | 首次分摊前开发商负担；预算预留后盈余按已分责任分，公式失配时一比二优先于误算均分 | 两人默认分摊，盈余六倍单位，尚无§33、34另定，首评后已到期的不按后分配重算
theorem surplusRatio (units due change : Nat) (assessed : Bool) :
    let first := 2*units
    let second := 4*units
    (first+second = 6*units) ∧ (first = 3*units ↔ units = 0) ∧ (assessed = true ∧ ¬due ≤ change ↔ assessed = true ∧ change < due) := by
  dsimp only
  grind

--@ 40023 40024 40025 | 首期到期全额即有担保，抵押与会费没收仍须双邮并各给九十天；二者届满看较迟寄件日 | 首期已逾，适用先行救济期已尽，仍未补，均已合理核军人资格且无保护，非许可，不推可即时拍卖
theorem forfeitureClocks (mortgage assessment observed : Nat) (bothMortgage bothAssessment : Bool) :
    let mGate := bothMortgage = true ∧ mortgage + 90 ≤ observed
    let aGate := bothAssessment = true ∧ assessment + 90 ≤ observed
    ((mGate ∧ aGate) ↔ bothMortgage = true ∧ bothAssessment = true ∧ max mortgage assessment + 90 ≤ observed) ∧ (mGate ∧ bothAssessment = true ∧ ¬aGate → mortgage < assessment) := by
  dsimp only
  grind

--@ 40026 40011 | 有限年限要时段和含续选年数均满五才按此定期物权并用租赁通知，漏续选造成严格差异 | 仅物权授与，无其他排除，无限期另按完全产权
theorem finiteEstate (periods years extra : Nat) :
    let lease := 5 ≤ periods ∧ 5 ≤ years+extra
    ((lease ∧ years < 5) ↔ periods ≥ 5 ∧ years < 5 ∧ 5-years ≤ extra) ∧ (lease ∧ periods = 5 → years+extra > 4) := by
  dsimp only
  omega

--@ 40029 40030 40031 | 非许可份额达半方适用，倡议和公投默认按已计简单多数外加全体四分之一；拒绝案与通过案分开 | 百票、已核签名和期限，倡议十票联署及发出要求已具，无加重门槛，同为赞成方向
theorem ballotThreshold (eligible yes no : Nat) :
    let passed := 50 ≤ eligible ∧ no < yes ∧ 25 ≤ yes
    (passed ∧ yes ≤ 25 ↔ eligible ≥ 50 ∧ yes = 25 ∧ no < 25) ∧ (eligible ≥ 50 ∧ no < yes ∧ ¬passed → yes < 25) := by
  dsimp only
  omega

--@ 40032 40029 | 项目非许可份额至少占半且分时份额含此前者时，赞成达分时三分之二即可推出全体三分之一 | 仅按比例精确数，项目内表决，开发商控制、发票等合式，只推寻约触发
theorem managerVotes (allVotes nonLicence timeVotes yes : Nat) :
    allVotes ≤ 2*nonLicence ∧ nonLicence ≤ timeVotes → ((3*yes ≥ 2*timeVotes ∧ 3*yes ≥ allVotes) ↔ 3*yes ≥ 2*timeVotes) := by
  omega

--@ 40033 40034 40035 40036 | 州外豁免须单位及合同全在州外且本州无要约；无豁免需现价单且超十年又过半控制的转换另需独立报告 | 固定开发商公开要约、无其他§36或§39例外，控制百分数
theorem conversionOffer (years interest : Nat) (unitOut contractOut offeredHere : Bool) :
    let base := ¬(unitOut = true ∧ contractOut = true ∧ offeredHere = false)
    let report := base ∧ 10 < years ∧ 50 < interest
    ((base ∧ ¬report) ↔ base ∧ (years ≤ 10 ∨ interest ≤ 50)) ∧ (offeredHere = true ∧ years > 10 ∧ interest > 50 → report) := by
  dsimp only
  grind

--@ 40040 40043 40038 | 收齐到订约恰三工作日时订约日仍在撤销窗，买方一般放弃无效，付款工具另十五天持有期限 | 先约后转、合格托管抬头、无撤销通知，十五日按撤销期满另起，非全额已付款
theorem voidableDeposit (lead afterWindow : Nat) (waived : Bool) :
    let voidable := lead ≤ 3
    let mustDeposit := 15 < afterWindow
    ((voidable ∧ waived = true ∧ ¬mustDeposit) ↔ lead ≤ 3 ∧ waived = true ∧ afterWindow ≤ 15) ∧ (lead = 3 → voidable) := by
  dsimp only
  grind

--@ 40027 40041 | 业主代理查账不取代管理方十日证书，买方撤销最晚受交付后五日与过户早者限制 | 转售非豁免，证书请求日为零，按截止时点不论当天先后
theorem resaleCertificate (delivered transfer : Nat) (agentAccess : Bool) :
    let limit := min (delivered+5) transfer
    (limit < delivered+5 ↔ transfer < delivered+5) ∧ (agentAccess = true ∧ delivered > 10 ∧ transfer ≤ 10 → limit < delivered) := by
  dsimp only
  grind

--@ 40013 40042 40057 | 周五签下周二寄，法定披露三工作日仍内而照未加限定三日已外；退款两时限取晚 | 仅比较广告及转让书面披露与对应条款字面，周末外无假，经过日减已排除日，退款以收件及支票清算实收为起点
theorem threeDays (elapsed excluded notice clearDay : Nat) :
    let gap := elapsed - excluded ≤ 3 ∧ 3 < elapsed
    let refund := max (notice+20) (clearDay+5)
    excluded ≤ elapsed → ((gap ↔ 4 ≤ elapsed ∧ elapsed ≤ excluded+3) ∧ (elapsed=4 ∧ excluded=2 → gap) ∧ (refund = notice+20 ↔ clearDay ≤ notice+15)) := by
  dsimp only
  omega

--@ 40044 40041 | 要约销售未明受的留置须登记解除、交付解除或具保，普通转售资料要在合同与过户较早前 | 分案，单一未承担留置，非豁免普通转售，日期不等，资料已全
theorem releaseDocuments (provided contract transfer : Nat) (recorded furnished bond : Bool) :
    let clean := recorded = true ∨ furnished = true ∨ bond = true
    let timely := provided < min contract transfer
    ((clean ∧ ¬timely) ↔ clean ∧ (contract ≤ provided ∨ transfer ≤ provided)) ∧ (timely → provided < contract) := by
  dsimp only
  grind

--@ 40045 40046 40047 40048 | 居住用途一般免责不排质量担保，独立约定可缩至两年；特定缺陷免责不直接处理另有明示承诺 | 以诉因发生日起算完整月，非未来担保，非自然磨损，具签字特定缺陷为交易基础，明示为独立事实保证
theorem warrantyPeriod (months : Nat) (reduced specific expressPromise : Bool) :
    let hasClaim := specific = false ∨ expressPromise = true
    let timely := months ≤ (if reduced = true then 24 else 48)
    ((hasClaim ∧ specific = true ∧ timely) ↔ specific = true ∧ expressPromise = true ∧ (months ≤ 24 ∨ (reduced = false ∧ months ≤ 48))) ∧ (24 < months ∧ timely → reduced = false) := by
  dsimp only
  split <;> grind

--@ 40049 40058 40059 40050 | 仅违反项目文书也可救济，却不当然依§49推93A；不诚信履行另属本章，惩罚性赔偿和显失公平举证另审 | 无其他章违法，显失公平已主张或法院察觉，不评最终救济
theorem breachScope (document badfaith adverse authority claimed : Bool) :
    let relief := (document = true ∨ badfaith = true) ∧ adverse = true
    ((relief ∧ badfaith = false) ↔ document = true ∧ badfaith = false ∧ adverse = true) ∧ (relief ∧ authority = false ∧ claimed = true → adverse = true ∧ claimed = true) := by
  dsimp only
  grind

--@ 40051 40052 40053 | 非必建项目须醒目标示，奖品价值披露不能代替之，承诺建设项目另有完工义务 | 仅一种广告改善项，已承诺即必建，奖品资格及数量已列
theorem promotionLabel (promised label prize value : Bool) :
    let ok := (promised = true ∨ label = true) ∧ (prize = false ∨ value = true)
    ((ok ∧ promised = false ∧ prize = true) ↔ promised = false ∧ label = true ∧ prize = true ∧ value = true) ∧ (value = true ∧ promised = false ∧ label = false → ¬ok) := by
  dsimp only
  grind

--@ 40054 40055 40056 | 本州多地开发兼交换计划需在要约书交付时提供交换资料，多地资料更须先于签约，经纪仍需指定且任职 | 无两节(b)例外，均有书面回执、经纪持证，比较同批资料发出是否足够
theorem planDisclosures (statement exchange plan contract : Nat) (designated serving : Bool) :
    let complete := statement=exchange ∧ plan<contract ∧ designated = true ∧ serving = true
    ((complete ∧ plan=statement) ↔ exchange=statement ∧ plan=statement ∧ statement<contract ∧ designated = true ∧ serving = true) ∧ (statement=contract ∧ complete → plan<exchange) := by
  dsimp only
  grind


--@ 43119 43142 | 仅代表持有不阻分割，二十年余期触及完全产权裁量；整体夫妻产权及赎回负担另排 | 两支仅测现有未分定期产权和排除情形，代表具法律名义，不推必分完全产权
theorem partibleTerm (remainingMonths : Nat) (entirety redemption beneficial : Bool) :
    let term := entirety = false ∧ redemption = false
    let fee := term ∧ 240 ≤ remainingMonths
    ((term ∧ ¬fee) ↔ entirety = false ∧ redemption = false ∧ remainingMonths < 240) ∧ (fee ∧ beneficial = false → term) := by
  dsimp only
  grind

--@ 43130 43141 43150 | 两遗嘱法院首案排除另一县重复受案，不含土地另案未决又阻却并入 | 后项原未列地，土地在两县，非土地法院抢先规则，双方均及时，无同时提交
theorem countyFirst (first second : Nat) (otherPending timely : Bool) :
    let retained := first < second
    let enlarge := retained ∧ otherPending = false ∧ timely = true
    (retained ∧ ¬enlarge ↔ first < second ∧ (otherPending = true ∨ timely = false)) ∧ (first ≠ second → (retained ↔ ¬second<first)) := by
  dsimp only
  grind

--@ 43120 43121 43151 | 核准较少份额不败诉，余份争议可留待，二人以上同意可合留 | 两互斥比较，其他个别必要条件已具，争议份额另列，排抵押清偿另阻却
theorem smallerShare (asked allowed consentCount : Nat) (uncertain : Bool) :
    let less := 0 < allowed ∧ allowed < asked
    let jointRest := 2 ≤ consentCount
    ((less ∧ ¬jointRest ∧ uncertain = true) ↔ 0<allowed ∧ allowed<asked ∧ consentCount≤1 ∧ uncertain = true) ∧ (less → asked-allowed>0) := by
  dsimp only
  grind

--@ 43122 43123 43126 | 分县委任可分别签令，两地合规须各自宣誓；法官听审后可改报告再确认 | 两县确定各一人且无利害，无宣誓替代，听审和确认已判别
theorem commissionerSteps (oathA oathB hearing amended accepted : Bool) :
    let eligible := oathA = true ∧ oathB = true ∧ hearing = true
    let complete := eligible ∧ accepted = true
    ((complete ∧ amended = true) ↔ oathA = true ∧ oathB = true ∧ hearing = true ∧ amended = true ∧ accepted = true) ∧ (oathA = true ∧ hearing = true ∧ accepted = true ∧ ¬complete → oathB = false) := by
  dsimp only
  grind

--@ 43124 43125 | 难分或超份值经受领人同意可找补，确认前仍须已付或担保 | 已决定正找补额，非争议份
theorem owelty (value share : Nat) (difficult consent paid secured : Bool) :
    let setoff := (difficult = true ∨ share<value) ∧ consent = true
    let clear := setoff ∧ (paid = true ∨ secured = true)
    (setoff ∧ ¬clear ↔ setoff ∧ paid = false ∧ secured = false) ∧ (clear ∧ difficult = false → share < value ∧ consent = true) := by
  dsimp only
  grind

--@ 43152 43127 43153 43139 | 漏列未到场法律权人需补为当事人并另登记通知、具结；留置人非普通必要当事人且分割后担保仍在 | 漏列法律权人或仅担保权人二选一，担保人姓名通知及介入另合，原公告已具，单区
theorem missingParties (legal amended renewed affidavit : Bool) :
    let defect := legal = true ∧ (amended = false ∨ renewed = false ∨ affidavit = false)
    ((defect ∧ amended = true) ↔ legal = true ∧ amended = true ∧ (renewed = false ∨ affidavit = false)) ∧ (legal = false → ¬defect) := by
  dsimp only
  grind

--@ 43154 43155 43128 | 挂号送达满十四天且未亲送未出庭时仍触发代理人，未知地址另加三周公告 | 具名成年人、地址可知则挂号否则寄末址、应诉人非亲送，公告每周一次，限条文列项
theorem citationAndAgent (lead weeks finalLead : Nat) (known appeared : Bool) :
    let given := 14≤lead ∧ (known = true ∨ (3≤weeks ∧ 1≤finalLead))
    let rep := appeared = false
    ((given ∧ rep ∧ known = false) ↔ lead≥14 ∧ weeks≥3 ∧ finalLead>0 ∧ appeared = false ∧ known = false) ∧ (lead≥14 ∧ known = true ∧ appeared = false → given ∧ rep) := by
  dsimp only
  grind

--@ 43129 43131 43132 | 未列未出庭的份额请求区分付款前后，可追原份比例；优先权另不受分割拘束 | 固定§18不阻断，出售追索与实物按等半比例两分案，可取金额均偶数
theorem postPartitionClaim (halfA halfB : Nat) (paid paramount : Bool) :
    let equity := paid = false ∧ paramount = false
    let action := paid = true ∧ paramount = false
    ((equity ∨ action) ↔ paramount = false) ∧ ¬(equity ∧ action) ∧ ((2*halfA+2*halfB)/2=halfA+halfB) := by
  dsimp only
  grind

--@ 43133 43136 | 出售按款扣费；实物分割费用按既得分摊，接管人租金另须具保及依令 | 纯两人各半均既得，费用偶数，法院未改比例，售额充足，接管人已获任命
theorem expenseAccounting (halfCost gross : Nat) (sale bond : Bool) :
    let take := if sale = true then gross - 2*halfCost else halfCost
    2*halfCost≤gross → (sale = true ∧ bond = true → take + 2*halfCost = gross) ∧ (sale = false → take+take=2*halfCost) := by
  dsimp only
  split <;> grind

--@ 43134 43135 43138 | 局部优先产权逐出可触发再分割，改良被划走则补偿受市场增值上限 | 固定已逐出地为分得部分，其他程序和改良资格已具，无利益扣减
theorem newPartition (request gain : Nat) (wholeTitle reallocated : Bool) :
    let right := wholeTitle = false ∧ reallocated = true
    let upper := min request gain
    ((right ∧ upper<request) ↔ wholeTitle = false ∧ reallocated = true ∧ gain<request) ∧ (right → upper≤gain) := by
  dsimp only
  grind

--@ 43137 43146 | 诉中死亡且转付代表尚不可时，可命先存；一般不能交付款亦须存，土地法院存于首席名义 | 已出售，法院选择待任命保全，代表一旦可受即视为能交付，另有不能支付情形
theorem deathDeposit (deceased pending unpaid land : Bool) :
    let reserve := (deceased = true ∧ pending = true) ∨ unpaid = true
    let inChief := reserve ∧ land = true
    ((inChief ∧ unpaid = false) ↔ deceased = true ∧ pending = true ∧ unpaid = false ∧ land = true) ∧ (reserve ∧ ¬inChief → land = false) := by
  dsimp only
  grind

--@ 43143 43152 43154 | 私售有全体书面同意时不需以听审作有益认定基础，申请和引用通知最低价仍须另核 | 已具不可有利分割和有益认定，以已发行通知场景比较，售额须合命令最低价
theorem privatePartition (price minimum : Nat) (assent hearing petition citation : Bool) :
    let allowed := (assent = true ∨ hearing = true) ∧ petition = true ∧ citation = true ∧ minimum≤price
    ((allowed ∧ hearing = false) ↔ assent = true ∧ hearing = false ∧ petition = true ∧ citation = true ∧ minimum≤price) ∧ (assent = true ∧ petition = false → ¬allowed) := by
  dsimp only
  grind

--@ 43144 43145 | 依令先分后知可免责，领取者明知不披露仍可触罚；时间先后决定能否并存 | 固定留置存在，未告知法院或分割官，领款日同分款日，名义罚款不计附加
theorem secretLien (distributed learned fine : Nat) (known : Bool) :
    let shield := distributed<learned
    let exposure := known = true ∧ fine≤1000
    ((shield ∧ exposure) ↔ learned>distributed ∧ known = true ∧ fine ≤ 1000) ∧ (learned≤distributed → ¬shield) := by
  dsimp only
  grind

--@ 43147 43148 43149 | 天然非通航不同岸主可循无形权分割，出售后接续权收益至前权终止，终止后本金归后权 | 假设依法出售、受托具保且已任命，一项定期前权，终止日不分摊
theorem waterSuccession (endYear observed : Nat) (navigable distinctBanks : Bool) :
    let path := navigable = false ∧ distinctBanks = true
    let income := path ∧ observed<endYear
    let principal := path ∧ endYear≤observed
    ((income ∨ principal) ↔ path) ∧ ¬(income ∧ principal) ∧ (principal ∧ observed=endYear → navigable = false) := by
  dsimp only
  grind

--@ 43156 43157 43158 | 直接继承权可求受损地及损害，隔一终身权余留仍有侵权路径可对遗产代表 | 终身承租人生前损害，原告仅两类明确人，限该项侵权继受，不判返地诉继受
theorem wasteRemedy (immediate intervening died representative : Bool) :
    let tort := (immediate = true ∨ intervening = true) ∧ (died = false ∨ representative = true)
    ((tort ∧ immediate = false) ↔ immediate = false ∧ intervening = true ∧ (died = false ∨ representative = true)) ∧ (tort ∧ died = true → representative = true) := by
  dsimp only
  grind

--@ 43159 43160 | 足三十日书面通知仍不解除分割在审时三倍责任；半额归起诉组，半额归除被告外全组 | 两原告另有一未起诉共有人，三人权益价值等，损害四倍单位，共有人擅伐
theorem cuttingShares (days units : Nat) (pending : Bool) :
    let liable := days<30 ∨ pending = true
    let each := 3*units + 2*units
    let absent := 2*units
    (liable ∧ 30≤days ↔ 30≤days ∧ pending = true) ∧ 2*each + absent = 3*(4*units) ∧ (each>absent ↔ 0<units) := by
  dsimp only
  grind

--@ 43161 43166 | 威胁损害可先求禁制，知诉中实际损害且胜诉另有三倍路径 | 返地诉，已动议，禁制系权限非必发，胜诉后侵权另诉
theorem wasteOrder (damage : Nat) (threat actual aware wins : Bool) :
    let enjoin := threat = true ∨ actual = true
    let triple := actual = true ∧ aware = true ∧ wins = true
    (triple → enjoin) ∧ ((enjoin ∧ ¬triple) ↔ (threat = true ∧ actual = false) ∨ (actual = true ∧ (aware = false ∨ wins = false))) ∧ (3*damage>damage ↔ 0<damage) := by
  dsimp only
  grind

--@ 43162 43163 | 果园树木无许可故意进入砍伐，若误信有充分理由，树木条和农业条字面金额仅正损失不同 | 同时满足两条基础要件是假设，是否故意与误信可并存另核，非累加、非既定冲突
theorem treesOverlap (assessed : Nat) (goodReason : Bool) :
    let ordinary := if goodReason = true then assessed else 3*assessed
    ((ordinary ≠ 3*assessed) ↔ goodReason = true ∧ 0<assessed) ∧ (ordinary≤3*assessed) := by
  dsimp only
  split <;> grind

--@ 43164 | 越野车害作物财产的三倍上界不含另计律师费和诉讼费，公务中雇员排除 | 满足条内试验作物及农业财产定义，非机关自身，已判给资格，原额外定
theorem cropDamages (assessment award costs : Nat) (govWorker onDuty : Bool) :
    let eligible := ¬(govWorker = true ∧ onDuty = true)
    let ok := eligible ∧ award≤3*assessment
    ((ok ∧ award+costs>3*assessment) ↔ eligible ∧ award≤3*assessment ∧ 3*assessment<award+costs) ∧ (govWorker = true ∧ onDuty = true → ¬ok) := by
  dsimp only
  grind

--@ 43167 43169 43172 | 农场通常经营超一年且无过失并合惯例阻却诉；未阻却的同一妨害连续两胜获当然排除路径 | 普通农场，排除其他法，首次胜仅为裁量，高院禁制另有权限，不推必发
theorem repeatNuisance (months : Nat) (negligent contrary firstWin secondWin : Bool) :
    let bar := 12<months ∧ negligent = false ∧ contrary = false
    let right := ¬bar ∧ firstWin = true ∧ secondWin = true
    ((right ∧ 12<months) ↔ 12<months ∧ (negligent = true ∨ contrary = true) ∧ firstWin = true ∧ secondWin = true) ∧ (months=12 → ¬bar) := by
  dsimp only
  grind

--@ 43170 43167 | 拆除材料变现先抵费用，只在售价超费且请求时有正返还 | 已由执行官依法售出，费用及变现额给定
theorem removalExpense (expense sale : Nat) (demand : Bool) :
    let due := if demand = true then sale-expense else 0
    (due>0 ↔ demand = true ∧ sale>expense) ∧ (demand = true → due + min expense sale = sale) := by
  dsimp only
  split <;> grind


--@ 43067 43068 | 预缴足额并不许可期内无动议执行 | 固定一整月暂缓、一次性存入；申请听审及违约认定独立
theorem earlyLevy (lastRent supplement arrears paid : Nat) (request heard materialBreach : Bool) :
    let funded := paid ≥ lastRent+supplement+arrears
    let early := request = true ∧ heard = true ∧ materialBreach = true
    (paid=lastRent+supplement → (funded ↔ arrears=0)) ∧ (funded → request = false → ¬early) := by
  dsimp only
  grind

--@ 43069 43070 43077 | 暂缓适用案房东胜诉时弃权条款不能恢复拟制费用 | 假设§3费用权利已成立且两类穷尽
theorem stayCosts (actual fictitious : Nat) (waiver : Bool) :
    let charged := if waiver = true then actual+fictitious else actual
    (charged ≠ actual ↔ waiver = true ∧ fictitious>0) ∧ actual ≤ charged := by
  dsimp only
  grind

--@ 43071 43078 | 执行官见动物即通知与房东察看及遇遗弃动物另报分立 | 首知或应知后完整日，固定简易程序腾退
theorem animalNotice (delay : Nat) (seen abandonedFound : Bool) :
    let inspect := delay≤3
    let alerts := (if seen = true then 1 else 0)+(if abandonedFound = true then 1 else 0)
    (inspect ∧ alerts=2 ↔ delay<4 ∧ seen = true ∧ abandonedFound = true) ∧ (abandonedFound = false → seen = true → alerts=1) := by
  dsimp only
  grind

--@ 43072 | 只在答辩查待批会遗漏原定开审日符合者 | 纯住宅欠租和困难固定为两日相同，待批均指已向法院证成
theorem reliefWindows (sole hardship atAnswer atTrial : Bool) :
    let full := sole = true ∧ hardship = true ∧ (atAnswer = true ∨ atTrial = true)
    let once := sole = true ∧ hardship = true ∧ atAnswer = true
    (full ∧ ¬once ↔ sole = true ∧ hardship = true ∧ atAnswer = false ∧ atTrial = true) ∧ (once → full) := by
  dsimp only
  grind

--@ 43074 | 提前起诉的双重下界与挂号信上界均满足仍不能到期日执行 | 签约附件明确期限，续约末日存在，滞留事实基础另证
theorem advanceAction (term filed renewal endDay sentAfter : Nat) :
    let early := term≥6 ∧ filed≥renewal ∧ endDay≤filed+30 ∧ filed<endDay ∧ sentAfter≤24
    (early → (filed ≥ max renewal (endDay-30) ∧ endDay < endDay+1)) ∧ (term≥6 → filed≥renewal → endDay=filed+30 → sentAfter=24 → early) := by
  dsimp only
  omega

--@ 43075 | 三倍额替代单倍额只在跨门槛时错误放宽高院入口 | 固定金钱诉请、确定回收及现行命令给定界额
theorem venueMultiplier (damages ceiling : Nat) :
    (3*damages>ceiling ∧ ¬damages>ceiling ↔ damages≤ceiling ∧ ceiling<3*damages) ∧ (damages>ceiling → 3*damages>ceiling) := by
  omega

--@ 43076 | 参加租户工会后六个月内收到据以起诉的迁离通知，仅有独立理由不能驳倒推定 | 已明确非报复且证明标准达到，按相同时间和方式反事实另查
theorem reprisalTiming (within independent timing manner : Bool) :
    let left := within = true ∧ ¬(independent = true ∧ timing = true ∧ manner = true)
    (left ∧ independent = true ↔ within = true ∧ independent = true ∧ (timing = false ∨ manner = false)) ∧ (left → within = true) := by
  dsimp only
  grind

--@ 43077 | 住宅欠租执行在通知及工时均过关后仍因判额和后续占用均清偿而阻却 | 合法工作日整点，已签发，实际收讫而非单方给付要约
theorem levyHours (hours hour : Nat) (judgment occupancy : Bool) :
    let pass := hours≥48 ∧ hour≥9 ∧ hour≤17 ∧ ¬(judgment = true ∧ occupancy = true)
    (hours=48 → hour=17 → (pass ↔ judgment = false ∨ occupancy = false)) ∧ (hours≤47 ∨ hour=18 → ¬pass) := by
  dsimp only
  grind

--@ 43080 43081 | 普通按揭止赎担保与税权止赎及购买的赔损项目比较 | 假定各起点相同、原告终胜、有担保，费用与合理租额相同
theorem bondScope (cost rent injury withholding : Nat) :
    let mortgage := cost+rent
    let purchase := cost+rent+injury+withholding
    let taxTitle := cost+(rent+withholding)+injury
    purchase=taxTitle ∧ (mortgage=taxTitle ↔ injury=0 ∧ withholding=0) := by
  dsimp only
  omega

--@ 43082 43083 | 三年静占且权益未终的简易程序障碍与后诉扣租额区分 | 原原告后诉已可审，仅算§5实收租额不超后诉损害
theorem laterClaim (years rent damages : Nat) (ended : Bool) :
    let blocked := years≥3 ∧ ended = false
    (blocked → years>2) ∧ (rent≤damages → damages-rent+rent=damages) ∧ (ended = true → ¬blocked) := by
  dsimp only
  grind

--@ 43086 43112 43114 | 在占有人清除权利疑云路径，十年余期不代替私权要求，到庭弃权获费用 | 固定记录疑云及单纯租赁、无赔偿责任路径
theorem cloudDisclaimer (years : Nat) (stateInterest disclaims : Bool) :
    let costs := years≥10 ∧ stateInterest = false ∧ disclaims = true
    (costs ↔ 9<years ∧ disclaims = true ∧ stateInterest = false) ∧ (stateInterest = true → years≥10 → ¬costs) := by
  dsimp only
  grind

--@ 43088 43090 | 未违约也能就十年剩余租期限制取得金钱性裁定，解除另看付款 | 已完成通知、待查限制合格、仅能金钱执行，固定无违约
theorem restrictionPayment (years owed paid : Nat) :
    let award := years≥10
    let free := award ∧ paid≥owed
    (award ∧ ¬free ↔ years≥10 ∧ paid<owed) ∧ (owed=0 → (free ↔ award)) := by
  dsimp only
  grind

--@ 43089 43111 | 限制声明之特定送达裁量与一般程序补充区分 | 仅查土地法院已审材料并指示形式，普通程序仅在无特规处填补
theorem noticeOverlay (specialDirection permitsMail registered : Bool) :
    let defaultOnly := specialDirection = false
    let route := specialDirection = true ∧ permitsMail = true ∧ registered = true
    (route → ¬defaultOnly) ∧ (specialDirection = true → registered = true → (¬route ↔ permitsMail = false)) := by
  dsimp only
  grind

--@ 43091 43092 43093 43094 | 三十年以上但恰满三十仍不合，姓名不明者依法描述及通知并不免去实际未获知者代表 | 已有相关自由保有权，法院认定受影响者未获实际通知才须另委，判后仅排斥相反声索
theorem olderRestriction (age : Nat) (described served actual appointed : Bool) :
    let noticed := age>30 ∧ described = true ∧ served = true
    let ready := noticed ∧ (actual = true ∨ appointed = true)
    (noticed ∧ ¬ready ↔ 31≤age ∧ described = true ∧ served = true ∧ actual = false ∧ appointed = false) ∧ (age=30 → ¬ready) := by
  dsimp only
  grind

--@ 43095 43088 | 自由保有占有人可查未来用途限制；仅长期租约的当事人两类资格不同 | 固定另有§10A对应限制，分开市镇分区诉和产权限制诉
theorem zoningStanding (term : Nat) (freehold possession : Bool) :
    let zoning := freehold = true ∧ possession = true
    let covenant := freehold = true ∨ term≥10
    (covenant ∧ ¬zoning ↔ (freehold = true ∧ possession = false) ∨ (freehold = false ∧ term≥10)) ∧ (zoning → covenant) := by
  dsimp only
  grind

--@ 43096 | 合格善意受让人无直接清偿证据时两个连续占有期择一，已登记则排除高院 | 契据无承受负担表示，时钟分别自履行期满及契据记录起，仅资格
theorem mortgageForum (postMaturity postDeed : Nat) (registered : Bool) :
    let mayFile := postMaturity≥1 ∨ postDeed≥20
    let superior := mayFile ∧ registered = false
    (superior ∧ postMaturity=0 ↔ postDeed≥20 ∧ postMaturity=0 ∧ registered = false) ∧ (mayFile ∧ ¬superior ↔ mayFile ∧ registered = true) := by
  dsimp only
  grind

--@ 43097 43098 | 原始登记或已登记所有人补请中公共利益排除仍可触发高院损害评估 | 限有效尚未失效限制，法院听审认定损害可能，未断言立即解除
theorem restrictionReferral (initial registered ownerSupp injury possibleDamage : Bool) :
    let inquiry := (initial = true ∨ (registered = true ∧ ownerSupp = true)) ∧ injury = true
    let send := inquiry ∧ possibleDamage = true
    (initial = false → (send ↔ registered = true ∧ ownerSupp = true ∧ injury = true ∧ possibleDamage = true)) ∧ (inquiry ∧ ¬send ↔ inquiry ∧ possibleDamage = false) := by
  dsimp only
  grind

--@ 43100 43107 43108 | 潮间地界线并案入口与未经同意不得影响州权利可同时成立 | 登记申请中已请求，便利公正及全体利益由法院审查，合格不强制并案
theorem tidalJoinder (adjacent covered conducive consent : Bool) :
    let paired := (adjacent = true ∨ covered = true) ∧ conducive = true
    (paired ∧ consent = false ↔ conducive = true ∧ consent = false ∧ (adjacent = true ∨ covered = true)) ∧ (adjacent = false → paired → covered = true) := by
  dsimp only
  grind

--@ 43102 43105 43103 | 委员先宣誓并依法通知或法院替代，已记录获采的界线受授权既定线例外限制 | 固定均完成听取及测量，法官自行履行时通知仍须，排除未经同意州权
theorem surveyRoute (byCourt sworn served priorFixed acceptedRecorded : Bool) :
    let survey := (byCourt = true ∨ sworn = true) ∧ served = true
    let fixes := survey ∧ acceptedRecorded = true ∧ priorFixed = false
    (sworn = false → fixes → byCourt = true) ∧ (survey ∧ acceptedRecorded = true → (¬fixes ↔ priorFixed = true)) := by
  dsimp only
  grind

--@ 43104 43106 | 两方价值比一比二的普通分摊和诉中加入者依令承担之份额比较 | 假设整除、加入者承受原小份全部利益，法院另定其负担
theorem surveyCosts (units actual : Nat) :
    let total := 3*units
    let rest := total-actual
    actual≤total → ((rest=2*units ↔ actual=units) ∧ (actual>units → rest<2*units)) := by
  dsimp only
  omega

--@ 43109 43110 | 拟售授权范围裁断与必要性条件未实现可以并存 | 限书面权力请求且已按令通知，必要性系特定文书约束
theorem instrumentPower (written proposed notified requiresNeed necessary : Bool) :
    let entry := written = true ∧ proposed = true ∧ notified = true
    let ok := entry ∧ (requiresNeed = false ∨ necessary = true)
    (entry ∧ ¬ok ↔ written = true ∧ proposed = true ∧ notified = true ∧ requiresNeed = true ∧ necessary = false) ∧ (ok → notified = true) := by
  dsimp only
  grind

--@ 43115 43116 43117 43087 | 唯一未确定被告概称加入后推定送达与得酌委代表之门槛有别 | 已知无州内实际送达、合格确权诉，请求获准且适当公示，拟行对物程序
theorem constructiveNotice (generic posted expired appeared : Bool) :
    let served := generic = true ∧ posted = true
    let guardian := served ∧ expired = true ∧ appeared = false
    (served ∧ ¬guardian ↔ generic = true ∧ posted = true ∧ (expired = false ∨ appeared = true)) ∧ (guardian → served) := by
  dsimp only
  grind

--@ 43117 43118 | 冲突利益另委第二代表时原告负担差额为另定代表及律师额 | 已由法院定额，另委出于冲突且费用无重叠
theorem guardianExpense (first second counsel : Nat) (conflict appointSecond : Bool) :
    let charge := if conflict = true ∧ appointSecond = true then first+second+counsel else first
    (charge>first ↔ conflict = true ∧ appointSecond = true ∧ (second>0 ∨ counsel>0)) ∧ charge≥first := by
  dsimp only
  grind


--@ 40050 40059 | 显失公平主张或法院察觉任一即须给合理举证机会，缺少两种特定授权仍禁惩罚性赔偿 | 检查本章和其他法授权的否定界限，未裁断显失公平
theorem clauseHearing (claim courtObserves chapterPower otherLaw : Bool) :
    let hearing := claim = true ∨ courtObserves = true
    let barred := ¬(chapterPower = true ∨ otherLaw = true)
    (hearing ∧ claim = false ∧ barred ↔ claim = false ∧ courtObserves = true ∧ chapterPower = false ∧ otherLaw = false) ∧ (barred → otherLaw = false) := by
  dsimp only
  grind

--@ 43136 | 受任接管人按令分租与按令保留为替代履行，两者均不免具保 | 令状只取分租或全留，固定已接管收租
theorem rentReceiver (bond distributes holds orderToHold : Bool) :
    let correct := bond = true ∧ ((orderToHold = true ∧ holds = true ∧ distributes = false) ∨ (orderToHold = false ∧ distributes = true ∧ holds = false))
    (correct → (distributes = true ↔ holds = false)) ∧ (bond = true → distributes = false → (correct ↔ orderToHold = true ∧ holds = true)) := by
  dsimp only
  grind

--@ 40028 | §15与§26之信托第三人不调查不等于实际知情，越权和不当行权明知各独立排除充分保护 | 仅§31明文保护而非善意取得终局效果，设均未调查
theorem trustKnowledge (termination casualty knowsExcess knowsMisuse : Bool) :
    let shield := (termination = true ∨ casualty = true) ∧ ¬(knowsExcess = true ∨ knowsMisuse = true)
    (shield ∧ termination = false ↔ casualty = true ∧ termination = false ∧ knowsExcess = false ∧ knowsMisuse = false) ∧ (termination = true → knowsExcess = false → (¬shield ↔ knowsMisuse = true)) := by
  dsimp only
  grind

end MA.Land62
#print axioms MA.Land62.assuranceEligibility
#print axioms MA.Land62.partyAndRecovery
#print axioms MA.Land62.recoverySweep
#print axioms MA.Land62.contributionRoute
#print axioms MA.Land62.valuationProof
#print axioms MA.Land62.misdirectedReference
#print axioms MA.Land62.assistantHierarchy
#print axioms MA.Land62.quarterFunds
#print axioms MA.Land62.authorityChange
#print axioms MA.Land62.adverseCosts
#print axioms MA.Land62.postService
#print axioms MA.Land62.fraudConvey
#print axioms MA.Land62.temporaryReach
#print axioms MA.Land62.sunset
#print axioms MA.Land62.hydroRoute
#print axioms MA.Land62.juryIncrement
#print axioms MA.Land62.clericalChange
#print axioms MA.Land62.deputyParity
#print axioms MA.Land62.serviceOfficer
#print axioms MA.Land62.swornRoles
#print axioms MA.Land62.jurorWindows
#print axioms MA.Land62.jurySplit
#print axioms MA.Land62.calendarLimit
#print axioms MA.Land62.filingDistrict
#print axioms MA.Land62.corporateVote
#print axioms MA.Land62.mortgageConsent
#print axioms MA.Land62.complaintDetail
#print axioms MA.Land62.joinderPair
#print axioms MA.Land62.papersAfterDismiss
#print axioms MA.Land62.examinerTiming
#print axioms MA.Land62.noticeClock
#print axioms MA.Land62.defaultSwitch
#print axioms MA.Land62.dismissAndWithdraw
#print axioms MA.Land62.fraudRoutes
#print axioms MA.Land62.shortLease
#print axioms MA.Land62.firstTranscription
#print axioms MA.Land62.splitCertificate
#print axioms MA.Land62.withdrawalObjection
#print axioms MA.Land62.withdrawalSurvival
#print axioms MA.Land62.copyEvidence
#print axioms MA.Land62.indexDispute
#print axioms MA.Land62.mortgageMinute
#print axioms MA.Land62.memoRatherThanCertificate
#print axioms MA.Land62.addressOmission
#print axioms MA.Land62.certificateDefenses
#print axioms MA.Land62.trustDealing
#print axioms MA.Land62.newTrustee
#print axioms MA.Land62.registeredAttachment
#print axioms MA.Land62.attachmentCounsel
#print axioms MA.Land62.levyEntry
#print axioms MA.Land62.sevenYearBoundary
#print axioms MA.Land62.realJudgment
#print axioms MA.Land62.partitionLease
#print axioms MA.Land62.returnCertificate
#print axioms MA.Land62.estateCertificate
#print axioms MA.Land62.recorderDistrict
#print axioms MA.Land62.divisionVenue
#print axioms MA.Land62.countyError
#print axioms MA.Land62.temporaryOfficer
#print axioms MA.Land62.assistantWrit
#print axioms MA.Land62.specialistBar
#print axioms MA.Land62.housingTrial
#print axioms MA.Land62.housingCharges
#print axioms MA.Land62.housingRules
#print axioms MA.Land62.forumTransfer
#print axioms MA.Land62.bondForum
#print axioms MA.Land62.weekendUrgency
#print axioms MA.Land62.hearingContrast
#print axioms MA.Land62.redliningRisk
#print axioms MA.Land62.redliningPractice
#print axioms MA.Land62.collateralNotice
#print axioms MA.Land62.mortgageFloor
#print axioms MA.Land62.floodScope
#print axioms MA.Land62.producerNotice
#print axioms MA.Land62.renewalScope
#print axioms MA.Land62.paymentRevision
#print axioms MA.Land62.payoffLetter
#print axioms MA.Land62.dischargeVote
#print axioms MA.Land62.missingDischarge
#print axioms MA.Land62.affidavitLimits
#print axioms MA.Land62.formFreedom
#print axioms MA.Land62.quitclaimUse
#print axioms MA.Land62.standardMortgage
#print axioms MA.Land62.cooperativeSale
#print axioms MA.Land62.tailOverride
#print axioms MA.Land62.futureInterests
#print axioms MA.Land62.chargedLand
#print axioms MA.Land62.acknowledgementChoice
#print axioms MA.Land62.counselPayment
#print axioms MA.Land62.paymentDesign
#print axioms MA.Land62.feeOverlay
#print axioms MA.Land62.forumDefense
#print axioms MA.Land62.contractorEscrow
#print axioms MA.Land62.assigneeTwoPaths
#print axioms MA.Land62.defaultBehavior
#print axioms MA.Land62.cureClock
#print axioms MA.Land62.lifeFixtures
#print axioms MA.Land62.recordJudgment
#print axioms MA.Land62.entryProof
#print axioms MA.Land62.contingencyDeath
#print axioms MA.Land62.issueClass
#print axioms MA.Land62.conservationIndex
#print axioms MA.Land62.tailDebts
#print axioms MA.Land62.absoluteLimit
#print axioms MA.Land62.fiduciaryPowers
#print axioms MA.Land62.unchangedCoordinates
#print axioms MA.Land62.pairChanges
#print axioms MA.Land62.twoHomesExample
#print axioms MA.Land62.solarAccess
#print axioms MA.Land62.stopUse
#print axioms MA.Land62.utilityWay
#print axioms MA.Land62.marriedHomes
#print axioms MA.Land62.relationBack
#print axioms MA.Land62.subordination
#print axioms MA.Land62.partialMortgage
#print axioms MA.Land62.specialDisability
#print axioms MA.Land62.proceeds
#print axioms MA.Land62.reliance
#print axioms MA.Land62.homesteadAppraisal
#print axioms MA.Land62.closingRestrictions
#print axioms MA.Land62.interpretPriority
#print axioms MA.Land62.differentEighties
#print axioms MA.Land62.recordingCluster
#print axioms MA.Land62.partitionReference
#print axioms MA.Land62.officeTransfer
#print axioms MA.Land62.litigationAuthority
#print axioms MA.Land62.affiliateLease
#print axioms MA.Land62.maintenanceEntry
#print axioms MA.Land62.trustInsurance
#print axioms MA.Land62.surplusRatio
#print axioms MA.Land62.forfeitureClocks
#print axioms MA.Land62.finiteEstate
#print axioms MA.Land62.ballotThreshold
#print axioms MA.Land62.managerVotes
#print axioms MA.Land62.conversionOffer
#print axioms MA.Land62.voidableDeposit
#print axioms MA.Land62.resaleCertificate
#print axioms MA.Land62.threeDays
#print axioms MA.Land62.releaseDocuments
#print axioms MA.Land62.warrantyPeriod
#print axioms MA.Land62.breachScope
#print axioms MA.Land62.promotionLabel
#print axioms MA.Land62.planDisclosures
#print axioms MA.Land62.partibleTerm
#print axioms MA.Land62.countyFirst
#print axioms MA.Land62.smallerShare
#print axioms MA.Land62.commissionerSteps
#print axioms MA.Land62.owelty
#print axioms MA.Land62.missingParties
#print axioms MA.Land62.citationAndAgent
#print axioms MA.Land62.postPartitionClaim
#print axioms MA.Land62.expenseAccounting
#print axioms MA.Land62.newPartition
#print axioms MA.Land62.deathDeposit
#print axioms MA.Land62.privatePartition
#print axioms MA.Land62.secretLien
#print axioms MA.Land62.waterSuccession
#print axioms MA.Land62.wasteRemedy
#print axioms MA.Land62.cuttingShares
#print axioms MA.Land62.wasteOrder
#print axioms MA.Land62.treesOverlap
#print axioms MA.Land62.cropDamages
#print axioms MA.Land62.repeatNuisance
#print axioms MA.Land62.removalExpense
#print axioms MA.Land62.earlyLevy
#print axioms MA.Land62.stayCosts
#print axioms MA.Land62.animalNotice
#print axioms MA.Land62.reliefWindows
#print axioms MA.Land62.advanceAction
#print axioms MA.Land62.venueMultiplier
#print axioms MA.Land62.reprisalTiming
#print axioms MA.Land62.levyHours
#print axioms MA.Land62.bondScope
#print axioms MA.Land62.laterClaim
#print axioms MA.Land62.cloudDisclaimer
#print axioms MA.Land62.restrictionPayment
#print axioms MA.Land62.noticeOverlay
#print axioms MA.Land62.olderRestriction
#print axioms MA.Land62.zoningStanding
#print axioms MA.Land62.mortgageForum
#print axioms MA.Land62.restrictionReferral
#print axioms MA.Land62.tidalJoinder
#print axioms MA.Land62.surveyRoute
#print axioms MA.Land62.surveyCosts
#print axioms MA.Land62.instrumentPower
#print axioms MA.Land62.constructiveNotice
#print axioms MA.Land62.guardianExpense
#print axioms MA.Land62.clauseHearing
#print axioms MA.Land62.rentReceiver
#print axioms MA.Land62.trustKnowledge
