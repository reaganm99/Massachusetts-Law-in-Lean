import Std
namespace MA.Safeguards69

--@ 18242 18243 18244 | 第五章通知款制定机关切换使事先征询对象反转，不能仅按章号分派 | 只比5.05(2)与5.05(1)，排联合立规，征询指通过修订前已完成
theorem splitConsultation (second toCouncil toDepartment : Bool) :
    let valid := if second then toCouncil = true else toDepartment = true
    let byChapter := toDepartment = true
    ¬(valid ↔ byChapter) ↔ second = true ∧ toCouncil ≠ toDepartment := by
  dsimp only
  grind

--@ 18246 | 公布时待决的旧行动按程序视为合规，实质新标准只向后适用 | 固定公布即生效，以正式生效时点分前后，排其他独立重审事由
theorem prospectiveOnly (act publication : Nat) (pending compliant : Bool) :
    let procedural := compliant = true ∨ pending = true ∧ act<publication
    let prospective := publication≤act
    compliant = false → (procedural ∧ ¬prospective ↔ pending = true ∧ act<publication) := by
  dsimp only
  grind

--@ 18272 18274 18275 | 重叠官职须另指定，满编九至十三人时，最小法定人数下可过一般项而未达签署或报告授权 | 五职由五个不同人任，另有四居民及至多四增补，无空缺。出席最小法定人数，全投。普通多数按该人数算
theorem committeeVote (extra : Nat) :
    let members := 5+4+extra
    let quorum := members/2+1
    let ordinary := quorum/2+1
    extra≤4 → (9≤members ∧ members≤13 ∧ ordinary<quorum ∧ 2*ordinary>quorum ∧ 2*ordinary≤members ∧ 2*quorum>members) := by
  dsimp only
  omega

--@ 18272 18273 | 任命四居民需五职多数且至少三名为最受影响地区居民，首长失职时改由委员会组建 | 四人同票表决，仅核常规路径；法定替代机关考虑建议有裁量，未假设豁免构成比例
theorem appointResidents (yes near : Nat) (defaulted : Bool) :
    let valid := 2*yes>5 ∧ 3≤near
    let normal := defaulted = false ∧ valid
    yes≤5 → near≤4 → (¬normal ↔ defaulted = true ∨ yes≤2 ∨ near≤2) := by
  dsimp only
  grind

--@ 18277 19945 | 策略讨论对谈判地位的损害，may与would在可能但未达到较强判断时分开 | 本地委员会，公开讨论谈判策略，排协议条款本身受损分支及其他闭门事由和程序。would蕴含may为模型假设
theorem negotiationSession (strategy possible stronger : Bool) :
    let statute := strategy = true ∧ possible = true
    let regulation := strategy = true ∧ stronger = true
    (stronger = true → possible = true) → (¬(statute ↔ regulation) ↔ strategy = true ∧ possible = true ∧ stronger = false) := by
  dsimp only
  grind

--@ 18278 18212 | 采用建议选址路径须到项目通知表提交才开放补助，单有环境表不足 | 初次申请，社会经济表与环境表均须具备，已提交指实际递交所备材料。非建议路径固定已有特定地址
theorem availabilityMilestone (suggestion feasible environmental social filed : Bool) :
    let bundle := environmental = true ∧ social = true ∧ filed = true
    let grant := if suggestion then bundle else feasible = true
    suggestion = true → environmental = true → filed = true → (¬grant ↔ social = false) := by
  dsimp only
  grind

--@ 18279 18280 18281 | 联合邻镇缺一方书面授权即不满足代表提交条件，参与目的也须另核 | 仅两邻镇委托一人，授权含申请与管理，正式申请须附授权副本。目的外给，不推一定获批
theorem jointApplications (one other copy intended likely : Bool) :
    let representative := one = true ∧ other = true ∧ copy = true
    let purpose := intended = true ∧ likely = true
    purpose → one = true → (¬representative ↔ other = false ∨ copy = false) := by
  dsimp only
  grind

--@ 18281 18283 18285 | 主办地预支至多五千须抵扣以后核定单笔补助，不能在一万五千上叠加 | 预支已付且随后同笔合同已定，整美元，预付不超核定，无追加
theorem advanceIsOffset (advance award : Nat) :
    let net := award-advance
    advance≤5000 → advance≤award → award≤15000 → (net+advance=award ∧ net+advance≤15000 ∧ (15000<award+advance ↔ 15000-award<advance)) := by
  dsimp only
  grind

--@ 18282 18283 18276 | 主办地委员会可收支并可申请追加，先前资金使用是否妥当须加查，单笔上限不是累计标准 | 原六因素审核已齐，追加审查不等于原支出不当即必须拒绝，只检两份授权及程序上界
theorem extraGrant (first next : Nat) (priorChecked : Bool) :
    let acceptable := first≤15000 ∧ next≤15000 ∧ priorChecked = true
    first=15000 → (acceptable ∧ first+next>15000 ↔ 1≤next ∧ next≤15000 ∧ priorChecked = true) := by
  dsimp only
  grind

--@ 18284 19933 | 完整申请先于或同日于定范围时，若均按事件次日起三十日闭区间，共同行动日存在当且仅当间隔不足三十 | 补助已开放，主办地委员会完整申请即日收件、环境影响报告部分范围正式确定。排预支和复议。不推实际办理或优先规则
theorem grantWindows (receipt scope : Nat) :
    receipt≤scope → ((∃ action : Nat, receipt<action ∧ action≤receipt+30 ∧ scope<action ∧ action≤scope+30) ↔ scope<receipt+30) := by
  intro order
  constructor
  · rintro ⟨act, _, h, late, _⟩
    omega
  · intro ok
    exact ⟨scope+1, by omega, by omega, by omega, by omega⟩

--@ 18284 19933 | 若法条只设最迟日，则在定范围日及其之前收件的合格完整申请上，法条不会进一步排除规章内的日子 | 只考察时间上界，另作范围日当天也能行动的对照，未解释审批法律效力
theorem grantDeadlineOnly (receipt scope act : Nat) :
    let regulatory := receipt<act ∧ act≤receipt+30
    let statutory := act≤scope+30
    receipt≤scope → ((regulatory ∧ statutory ↔ regulatory) ∧ (regulatory ∧ scope≤act → scope≤receipt+30)) := by
  dsimp only
  grind

--@ 18284 18286 | 初次审查三十日与部分拒绝后复议四十五日分开，二者达上界须把收悉和提出间的等待单列 | 合格申请完整，同日送达与收件，主办地委员会正式书面复议，复议自收件计，不设司法复审假定
theorem reconsiderationTiming (initial delay second : Nat) :
    let total := initial+delay+second
    initial≤30 → second≤45 → (total≤delay+75 ∧ (total=delay+75 ↔ initial=30 ∧ second=45)) := by
  dsimp only
  grind

--@ 18249 18252 18253 | 法定表格和评估信息充分仍须经过公众评论期才达到列明完整性门槛 | 起点为环境公报刊登，elapsed为已届满完整日，排另行延期，未据此认定主管已作书面通知
theorem noticeComplete (elapsed : Nat) (approved sufficient information : Bool) :
    let content := approved = true ∧ sufficient = true ∧ information = true
    let complete := content ∧ 45≤elapsed
    content → (¬complete ↔ elapsed≤44) := by
  dsimp only
  grind

--@ 18254 18261 | 生效前重大新信息列入报告可免另报，不当然涤除原始明知且故意虚报的撤回事由 | 仅取5.07明知故意提交虚假资料已明确证实分支，其他事由无；更新涉及另项新事实，排独立撤回程序要求
theorem goodFaithUpdate (operative material covered knowing intentional : Bool) :
    let update := operative = false ∧ material = true ∧ covered = false
    let ground := operative = false ∧ knowing = true ∧ intentional = true
    material = true → (ground ∧ ¬update ↔ operative = false ∧ covered = true ∧ knowing = true ∧ intentional = true) := by
  dsimp only
  grind

--@ 18256 18257 18258 | 未指定地点时一般技术与需要筛查，指名地点另受可取得权利和边界植被湿地条件限制 | 其他可行性标准均合，合理预期由委员会外给，仅初步继续审查门槛，绝不当成最终许可
theorem namedParcel (technology need parcel acquirable wetland : Bool) :
    let general := technology = true ∧ need = true
    let named := general ∧ (parcel = true → acquirable = true ∧ wetland = false)
    general ∧ ¬named ↔ general ∧ parcel = true ∧ (acquirable = false ∨ wetland = true) := by
  dsimp only
  grind

--@ 18259 18260 | 对负面认定正式请求复核后四十五日内决定，并要求主席书面送达附理由 | 申请人已向所需收件人寄送副本，书面决定与通知两个动作，未将送达也计作四十五日内
theorem refusalNotice (delay : Nat) (notice reasons : Bool) :
    let disposition := delay≤45
    let dispatch := notice = true ∧ reasons = true
    disposition ∧ ¬dispatch ↔ delay<46 ∧ (notice = false ∨ reasons = false) := by
  dsimp only
  grind

--@ 18259 18262 18263 | 可行认定除通知全州首长外，说明会安排还须先咨询开发商与当地首长，至少一次含程序介绍 | 固定一个主办地，其他议程齐，intro指实际有该内容会议场次，通知包括日程
theorem briefingAgenda (intro : Nat) (feasible statewide developer town : Bool) :
    let sessions := developer = true ∧ town = true ∧ intro>0
    let gap := feasible = true ∧ statewide = true ∧ ¬sessions
    developer = true → (gap ↔ feasible = true ∧ statewide = true ∧ (town = false ∨ intro=0)) := by
  dsimp only
  grind

--@ 18265 18266 18269 | 不考虑某建议地且拟通知委员会才可略去该地开发商刊告，不取代部门全州末次说明会预期日期通知 | 适用7.01建议程序，仅核该地报纸公告例外和6.04部门另告，公报与评论要求另查
theorem suggestedSiteException (willing consider tell press statewide : Bool) :
    let exception := consider = false ∧ tell = true
    let localOK := willing = true → press = true ∨ exception
    willing = true → press = false → (localOK ∧ statewide = false ↔ consider = false ∧ tell = true ∧ statewide = false) := by
  dsimp only
  grind

--@ 18269 18270 18215 | 确定建议名单前须过四十五日评论期，分发十日内；单一主办地谈判以实际分发为界 | 以建议地评论正式起点计，假设同日作决定并公布终榜，单一地址，起谈取晚于实际分发，不推迟发必然失效
theorem suggestedTimeline (decided distributed commenced : Nat) :
    let draft := 45≤decided ∧ decided≤distributed ∧ distributed≤decided+10
    draft → (commenced>decided ∧ ¬commenced>distributed ↔ decided<commenced ∧ commenced≤distributed) ∧ (commenced>distributed → 46≤commenced) := by
  dsimp only
  grind

--@ 18216 | 草拟附录充分后四十五日节点，强制调解需拒绝或谈不拢调解人，另加进展不佳和有益判断 | 固定第四十五日观察，其他调解路径排除，权限不推已命令
theorem mediationConditions (refuse disagree inadequate benefit : Bool) :
    let can := (refuse = true ∨ disagree = true) ∧ inadequate = true ∧ benefit = true
    let tooNarrow := refuse = true ∧ disagree = true ∧ inadequate = true ∧ benefit = true
    can ∧ ¬tooNarrow ↔ inadequate = true ∧ benefit = true ∧ refuse≠disagree := by
  dsimp only
  grind

--@ 18251 18268 18266 | 接受建议选址者另列特定地点须补原表资料并分发给各收件人 | 建议程序中或其后，开发商自愿选定可行地点并决定提交，其他收件人已收。核委员会成员与执行秘书
theorem newSiteFiling (willing original details members secretary : Bool) :
    let named := willing = true ∧ original = true ∧ details = true
    let circulation := members = true ∧ secretary = true
    members = true → (named ∧ ¬circulation ↔ willing = true ∧ original = true ∧ details = true ∧ secretary = false) := by
  dsimp only
  grind

--@ 18218 18226 | 提出僵局通知不等于确认，调查后只延长时不进入本条主办地仲裁人选择 | 已交谈判状态报告，双方未选独任时走三人团。固定有权主体已通知，委员会已答复
theorem impasseNotice (extension single investigation : Bool) :
    let arbitration := extension = false ∧ investigation = true
    let panel := arbitration ∧ single = false
    let sole := arbitration ∧ single = true
    ((panel ∨ sole) ↔ extension = false ∧ investigation = true) ∧ ¬(panel ∧ sole) := by
  dsimp only
  grind

--@ 18219 18220 | 相邻地首长提补偿除六十日外，还需书面接受全部清偿和签约两项承诺 | PPIR由委员会与秘书认定充分后，已证明不利影响，采用指定表格；协议生效为随后履约条件
theorem abutterClaim (days : Nat) (settle sign : Bool) :
    let timing := 1≤days ∧ days≤60
    let filed := timing ∧ settle = true ∧ sign = true
    timing ∧ ¬filed ↔ 0<days ∧ days<61 ∧ (settle = false ∨ sign = false) := by
  dsimp only
  grind

--@ 18222 18223 18224 | 报告提前七日、闭会后十四日暂决、再四十五日终决、十五日仲裁请求各独立 | 固定开庭当日即闭会，会前至少见面一次，仲裁请求表达不满且依法提交。只论四个相对窗口
theorem compensationSequence (lead preliminary decision review : Nat) :
    let ok := lead≥7 ∧ preliminary≤14 ∧ decision≤45 ∧ review≤15
    ok → (preliminary+decision+review≤74 ∧ (preliminary+decision+review=74 ↔ preliminary=14 ∧ decision=45 ∧ review=15)) := by
  dsimp only
  grind

--@ 18227 | 仲裁服务整日与不足一日分别按发生日，合理实际且必要开支另核 | 天数互不重叠，按日金额由委员会定且假设一致，非总小时折算
theorem partDays (full short rate expense : Nat) (reasonable actual needed : Bool) :
    let services := (full+short)*rate
    let total := services + if reasonable = true ∧ actual = true ∧ needed = true then expense else 0
    expense>0 → (total>services ↔ reasonable = true ∧ actual = true ∧ needed = true) := by
  dsimp only
  grind

--@ 18228 | 仲裁争点材料入卷或全体在场任一即可避开单方提交禁令 | 当事人直接提供争点分析，无关证据采信与其他披露法
theorem exParteBound (record present : Bool) :
    let barred := record = false ∧ present = false
    let erroneous := ¬(record = true ∧ present = true)
    erroneous ∧ ¬barred ↔ record≠present := by
  dsimp only
  grind

--@ 18226 18229 18230 | 主办地独任与三人仲裁在草案复阅主体上分叉，两路仍均须考虑事实约定和社区利益 | 两方各一代表，三人团由主席拟稿，其他裁量因素均已考虑，限最后听证后第一草案
theorem panelReview (single delegates arbitrators facts interests : Bool) :
    let reviewers := if single then delegates = true else arbitrators = true
    let criteria := facts = true ∧ interests = true
    criteria → delegates = true → (¬(criteria ∧ reviewers) ↔ single = false ∧ arbitrators = false) := by
  dsimp only
  grind

--@ 18214 18233 | 最终社会经济附录须含协议副本并经过三十日评论，认定充分后还有三十日及费用前提 | 固定其他附件齐、协议已获批。两段分开，先假设适当认定，再检宣告；不推逾期即自动生效
theorem finalReviewGate (comment elapsed : Nat) (agreement fee : Bool) :
    let ready := agreement = true ∧ 30≤comment
    let declared := ready ∧ elapsed≤30 ∧ fee = true
    comment+elapsed=60 → (declared ↔ agreement = true ∧ fee = true ∧ 30≤comment) := by
  dsimp only
  grind

--@ 18231 18233 | 协议生效不能挽救已认定违法的条款，其他条款不受该冲突当然影响 | 同一已获批协议两个条款，排合法追加限制与其他无效原因，固定足额费用并已宣告
theorem severedTerm (operative oneConflict twoConflict : Bool) :
    let left := operative = true ∧ oneConflict = false
    let right := operative = true ∧ twoConflict = false
    ¬(left ↔ right) ↔ operative = true ∧ oneConflict≠twoConflict := by
  dsimp only
  grind

--@ 18234 18237 | 征收请求须有全部许可、生效协议与善意取得失败，听证确认后还需当地多数批准 | 法定开发者书面提交，购买或租赁失败证明成立，听证后重新确认，地方全员投票，征收行为不等于转让产权
theorem acquisitionLadder (yes noVotes : Nat) (permits operative failed : Bool) :
    let petition := permits = true ∧ operative = true ∧ failed = true
    let exercise := petition ∧ 2*yes>yes+noVotes
    petition ∧ ¬exercise ↔ permits = true ∧ operative = true ∧ failed = true ∧ yes≤noVotes := by
  dsimp only
  grind

--@ 18238 18239 18240 | 新建扩建同适用规则下初估与终值均不超百万，两次合计六千或按各自填埋成本占比独立追加 | 意向书在1983年过渡后，终值纳协议设计要求且无另行许可草案费用，成本均正、整美元，终值非初估锁定
theorem feeSwitch (initial finalCost initialLand finalLand : Nat) (fresh expand : Bool) :
    let first := 600 + if initial<5*initialLand then 10000 else 0
    let next := 5400 + if finalCost<5*finalLand then 90000 else 0
    (fresh = true ∨ expand = true) → initial≤1000000 → finalCost≤1000000 → (first+next=6000 ↔ 5*initialLand≤initial ∧ 5*finalLand≤finalCost) := by
  dsimp only
  split <;> split <;> omega

--@ 18007 18015 18017 18018 | 审计材料发布前第2章暂时例外不排除第3章电子传送保障 | 州审计机关记录含本州居民员工个人信息，审计依11章12、13节，排第2章其他例外，技术可行性外给。章内适用逐项独测
theorem auditPrivacy (released publicNet wireless feasible encrypted : Bool) :
    let exclusion := released = false
    let protection := feasible = true ∧ (publicNet = true ∨ wireless = true) → encrypted = true
    exclusion ∧ ¬protection ↔ released = false ∧ feasible = true ∧ (publicNet = true ∨ wireless = true) ∧ encrypted = false := by
  dsimp only
  grind

--@ 18019 18020 | 金额已到门槛的替代服务，续约、纯列举专业服务和有法定代表书面同意的IT各自独立排除 | 限法定机构和规范中的相似替代服务，非政府承包，相应代表和范围确认已满足，排其他后续合同
theorem procurementScope (agency renewal professional tech agreement : Bool) :
    let thresholdCase := agency = true ∧ renewal = false ∧ professional = false
    let included := thresholdCase ∧ ¬(tech = true ∧ agreement = true)
    thresholdCase ∧ ¬included ↔ agency = true ∧ renewal = false ∧ professional = false ∧ tech = true ∧ agreement = true := by
  dsimp only
  grind

--@ 18020 18021 18022 | 按例表可见数字取最近整数，三种复算均未给出所列一万五千三百一十六 | 仅2012历史示例，按印出3.01%、6.56或三位小数年度均值精确比，正数半入。未认定官方未舍入值或法定舍入方法
theorem roundedChange  :
    let shown := (508775*301+5000)/10000
    let ratio := (508775*(224385-217828)+108914)/217828
    let change := (508775*6560+108914)/217828
    shown=15314 ∧ ratio=15315 ∧ change=15322 ∧ shown<ratio ∧ ratio<15316 ∧ 15316<change ∧ 508775+15316=524091 := by
  dsimp only
  decide

--@ 18020 18021 18023 | 下降额被五十万元底线截断后可出现有变化率而门槛不变，新门槛计算完成仍须公布 | 按既定正额降幅整数美元，前值至少法定底线，固定本年度已完成计算
theorem thresholdFloor (prior dropAmount : Nat) (posted : Bool) :
    let updated := if prior-dropAmount>500000 then prior-dropAmount else 500000
    500000≤prior → 0<dropAmount → (updated=prior ∧ posted = false ↔ prior=500000 ∧ posted = false) := by
  dsimp only
  intro lower dropPos
  split <;> grind

--@ 18032 | 网络捐款同一捐款人年内合计满二百即触发职业与雇主信息，单笔不足仍可能跨线 | 排1.09(2)(d)，本人用卡及自有资金确认、姓名住所已齐。整美元，观察本笔
theorem cardThreshold (before amount : Nat) (occupation employer : Bool) :
    let annual := before+amount≥200
    let missing := occupation = false ∨ employer = false
    before<200 → amount<200 → (annual ∧ missing ↔ 200-before≤amount ∧ ¬(occupation = true ∧ employer = true)) := by
  dsimp only
  grind

--@ 18045 | 同党多个委员会合计五千，逐一查五千会漏掉组合超额 | 仅偶发门槛尚未越过且非禁止企业或其资助组织，年度同党两笔，其他限制外给
theorem oneParty (first second : Nat) :
    let separate := first≤5000 ∧ second≤5000
    let combined := first+second≤5000
    separate ∧ ¬combined ↔ first≤5000 ∧ second≤5000 ∧ 5000-first<second := by
  dsimp only
  grind

--@ 18053 | 具体书面咨询三类理由容许决定不出具，已作该决定仍须通知，无该决定则应书面答复 | 合理期间届满，限定对具体活动和问题的请求，裁量结果外给
theorem writtenAdvice (outside inappropriate insufficient refuse notified : Bool) :
    let cause := outside = true ∨ inappropriate = true ∨ insufficient = true
    let rejection := cause ∧ refuse = true
    let omission := rejection ∧ notified = false
    refuse = true → (omission ↔ notified = false ∧ (outside = true ∨ inappropriate = true ∨ insufficient = true)) := by
  dsimp only
  grind

--@ 18057 | 政治委员会借记卡可另印获授权人员姓名，不能取代委员会名或用于贷款 | 已与委员会账户关联，形式有效，核姓名与取款授信两项
theorem debitRules (committee individual authorized cash loan : Bool) :
    let name := committee = true ∧ (individual = true → authorized = true)
    let usage := cash = false ∧ loan = false
    individual = true → authorized = true → (¬(name ∧ usage) ↔ committee = false ∨ cash = true ∨ loan = true) := by
  dsimp only
  grind

--@ 18062 | 基层党组织迟报时报告期或年内单类金额任一超过二千五百才中本款即时罚款触发 | 仅一类捐款，跨年报告期使两统计窗口可不同；须按时交给主任，未计其他罚则
theorem immediatePenalty (period year : Nat) (late : Bool) :
    let gate := late = true ∧ (2500<period ∨ 2500<year)
    late = true → (¬gate ↔ max period year≤2500) := by
  dsimp only
  intro h; simp [h]; omega

--@ 18064 | 州委员会向按55章第5节组织的委员会捐款须从州账户，联邦许可的一般支出例外不可套用 | 比较货币捐款和普通选举支出，排州与联邦账户间的分摊转账。联邦许可外给
theorem stateAccounts (gift state federalOK : Bool) :
    let wrong := state = true ∨ federalOK = true
    let compliant := state = true ∨ gift = false ∧ federalOK = true
    wrong ∧ ¬compliant ↔ state = false ∧ federalOK = true ∧ gift = true := by
  dsimp only
  grind

--@ 18098 18099 | 邮寄上诉收件定义取收件与有效邮戳较早，邮寄提交日特则取邮戳，正常时间顺序下同值 | 可靠邮戳真实存在，收件为委员会律师实际收件；不推迟邮戳能取代真实收件
theorem properPostmark (post delivery cutoff : Nat) :
    let received := min post delivery
    post≤delivery → ((received≤cutoff ↔ post≤cutoff) ∧ (received≤cutoff ∧ cutoff<delivery ↔ post≤cutoff ∧ cutoff<delivery)) := by
  dsimp only
  intro h; simp [Nat.min_eq_left h]

--@ 18102 18103 | 分属两主的街道隔开地块可并算一百英亩，达到面积线不自动取得免听证证书 | 相邻或仅由公私道路分隔，地图齐，面积整英亩，已设区为独立决定；限区内原需核准活动
theorem areaAuthority (first second : Nat) (joinable established : Bool) :
    let acreage := joinable = true ∧ 100≤first+second
    let route := acreage ∧ established = true
    first<100 → second<100 → (acreage ∧ ¬route ↔ joinable = true ∧ 100-first≤second ∧ established = false) := by
  dsimp only
  grind

--@ 18105 18108 | 豁免申请在设定豁免区只需申请，非区内不可见要件另需场地图，不能同排除混用 | 限这两类，非拆除，申请已交，第三类及其他要求均排除，不推可见项目当然合格
theorem papersForExemption (area hidden plan : Bool) :
    let onFile := area = true ∨ hidden = true ∧ plan = true
    let shortcut := area = true ∨ hidden = true
    shortcut ∧ ¬onFile ↔ hidden = true ∧ area = false ∧ plan = false := by
  dsimp only
  grind

--@ 18106 18110 | 不可见不豁免拆除证书，紧急移除只调整事前路径，移除后仍须取得证书 | 固定区内部分拆除，紧急代表检查员认定并书面确认需立即排险，普通许可须附适当证书，排其他例外
theorem removalCertificate (hidden emergency before afterCert : Bool) :
    let route := if emergency then afterCert = true else before = true
    hidden = true → before = false → (route ↔ emergency = true ∧ afterCert = true) := by
  dsimp only
  grind

--@ 18109 18110 18111 | 民事或刑事救济路径与向检查员提交事实说明、照片的建议分离 | 固定旧地方规则中有权执法官为建筑检查员，不推必须刑事追诉或因缺图片不得受理
theorem suspectedViolation (civil criminal statement details : Bool) :
    let route := civil = true ∨ criminal = true
    let prepared := statement = true ∧ details = true
    criminal = false → statement = true → (route ∧ ¬prepared ↔ civil = true ∧ details = false) := by
  dsimp only
  grind

--@ 18113 18115 | 紧急委员会本年选举主席副主席，一年任期按七月切换，与自然年任期只有上半年不同 | 固定所列两项授权下正式选举程序，选举在七月前，各职同任，月号一到十二。未使用混入2.02的法定人数句
theorem emergencyOfficers (year elected month : Nat) (underCounty underTown : Bool) :
    let board := underCounty = true ∨ underTown = true
    let active := year=elected ∧ 7≤month ∨ year=elected+1 ∧ month<7
    board → year=elected → (¬active ↔ month<7) := by
  dsimp only
  grind

--@ 18123 18124 18128 | 实质修订投资及债务政策都需向指定机关提交，债务章还要求网站和合理请求查阅 | 州授权举债机构，提交代表送到所列收件处，材料与合理请求均已存在，不排其他公开义务
theorem policiesPublic (investment debt website request : Bool) :
    let submitted := investment = true ∧ debt = true
    let availability := website = true ∧ request = true
    website = true → (submitted ∧ ¬availability ↔ investment = true ∧ debt = true ∧ request = false) := by
  dsimp only
  grind

--@ 18122 18125 | 符合定义的衍生品新交易须独立书面分析，先交政策只影响政策副本，固定利率债券有定义排除 | 固定有董事会，非排除的关联交易满足价值挂钩定义，排其他排除，分析含建议，限新交易
theorem fixedDebt (fixed previous policy advice : Bool) :
    let product := fixed = false
    let complete := previous = true ∨ policy = true
    let gap := product ∧ ¬(complete ∧ advice = true)
    previous = true → (gap ↔ fixed = false ∧ advice = false) := by
  dsimp only
  grind

--@ 18127 | 州本级协商出售超过三年到期的债务须豁免，另一特定州实体路径无该年限下界 | 限定本级与获行政财政厅核准出售的另一类实体分别比较，债券协商出售，按完整年，只检豁免要求
theorem negotiatedSale (term : Nat) (negotiated waiver : Bool) :
    let commonwealth := negotiated = true ∧ 3<term ∧ waiver = false
    let entity := negotiated = true ∧ waiver = false
    entity ∧ ¬commonwealth ↔ negotiated = true ∧ waiver = false ∧ term≤3 := by
  dsimp only
  grind

--@ 18200 18206 | 同一海岸审批事项特别规则对第六章优先，普通冲突则六先于一先于二 | 固定第1章与第2章要求相反，第6章又与第1章相反，9章与6章相反；仅规范取舍，不混联邦授权
theorem coastalOverride (coastal firstRule : Bool) :
    let chapterSix := ¬(firstRule = true)
    let ninth := ¬chapterSix
    let ruling := if coastal then ninth else chapterSix
    (ruling ↔ firstRule = true) ↔ coastal = true := by
  dsimp only
  grind

--@ 18201 | 初请七日分流与分开听证三十日、闭会后十四日决定不可混作从收件起连续相加 | 分开审查已决定，法定通知与听证闭会同日程，固定当日开闭会。收件至发通知日差外给，不含另项认证邮件等待期
theorem separateHearing (notice hearing decide : Nat) :
    let endDay := notice+hearing+decide
    hearing≤30 → decide≤14 → (endDay=notice+44 ↔ hearing=30 ∧ decide=14) := by
  dsimp only
  grind

--@ 18203 18204 | 申请后可选说明会须早于正式听证，最终表决六个月从申请提交算 | 固定完整申请当日提交，时间按月周年比较，非实际天数，适用固定版本普通案件
theorem completeAndVote (information hearing vote : Nat) :
    let sequence := 0<information ∧ information<hearing ∧ hearing≤vote
    sequence → vote≤6 → (information≤5 ∧ hearing≤6) := by
  dsimp only
  grind

--@ 18204 | 准许与附条件准许各未过半，即使合计过半也可被视为否决 | 固定参与成员均三选一不弃权，未获多数的否决可选择后续程序，本题只核表决
theorem noCombinedMajority (yes conditional noVotes : Nat) :
    let total := yes+conditional+noVotes
    let deemed := 2*yes≤total ∧ 2*conditional≤total ∧ 2*noVotes≤total
    2*(yes+conditional)>total → (deemed ↔ yes≤conditional+noVotes ∧ conditional≤yes+noVotes) := by
  dsimp only
  grind

--@ 18205 | 紧急事件须危及公众健康安全，发生意外本身不足，合格只打开豁免裁量 | 列举事故、天灾、意外情况合并为事件，仅限长期预测或意向批准，不推其他要件免除
theorem emergencyWaiver (event danger forecast intention : Bool) :
    let possible := event = true ∧ danger = true
    let useful := possible ∧ (forecast = false ∨ intention = false)
    event = true → forecast = false → (¬useful ↔ danger = false) := by
  dsimp only
  grind

--@ 18208 18209 | 海岸主管能介入不代表新信息自动获环境特别权重 | 已认定重要环境区，现为69K海岸选址裁决，主管参与权限已定；另核监管机关首次批准后才取得且若早知本应特别看待
theorem interventionAndWeight (adjudication policy later material : Bool) :
    let intervene := adjudication = true ∨ policy = true
    let special := later = true ∧ material = true
    adjudication = true → (intervene ∧ ¬special ↔ later = false ∨ material = false) := by
  dsimp only
  grind

--@ 14259 14261 | 规定格式与授权人真实性及接受核查的具结各自独立，电子提交不能替代具结 | 只取须用2.03(5)具结的申请，已满足电子平台其他要求
theorem filingCertification (electronic form signed trueInfo consent : Bool) :
    let method := electronic = true ∨ form = true
    let attested := signed = true ∧ trueInfo = true ∧ consent = true
    electronic = true → signed = true → (method ∧ ¬attested ↔ trueInfo = false ∨ consent = false) := by
  dsimp only
  grind

--@ 14260 14262 14264 | 必要围护可作为应对行动，但不替代有效证书、合格泄漏及申请人资格 | 指定限入围栏，符合列举的必要性及义务，费用承诺外给，排其他费用来源及特批
theorem responseClaim (required incurred certificate release claimant : Bool) :
    let response := required = true ∧ incurred = true
    let gate := response ∧ certificate = true ∧ release = true ∧ claimant = true
    claimant = true → (response ∧ ¬gate ↔ required = true ∧ incurred = true ∧ (certificate = false ∨ release = false)) := by
  dsimp only
  grind

--@ 14263 | 证书撤销第二通知在第一通知后三十日，纠正六十日从第一通知而非第二通知起 | 两通知按期，固定有待纠正事由，排恢复决定，考察纠正发生日相对第一通知
theorem cureNotice (day : Nat) :
    let second := 30
    let timely := day≤60
    let mistaken := day≤second+60
    second≤day → (mistaken ∧ ¬timely ↔ 61≤day ∧ day≤90) := by
  dsimp only
  grind

--@ 14265 14266 | 资格申请不得附已付账单等，批准后应对行动报销却要付款证明、发票和支持文件 | 1994年7月1日后普通应对行动，资格已批准；只测付款材料和指定强制附件，无历史特则
theorem splitClaimStages (early proof invoices backup : Bool) :
    let clean := early = false
    let complete := proof = true ∧ invoices = true ∧ backup = true
    early=proof → ¬(clean ∧ complete) := by
  dsimp only
  grind

--@ 14267 14273 | 正常竞价按最低价核准且可用资金足时，按高价报销比最低报价多出的部分恰为价差 | 恰两标、无证明更合成本效益的例外，费表及其他上限不另拘束，免赔已处理，2.09无减额分支
theorem lowestBid (first other : Nat) :
    let allowable := min first other
    let scheduled := allowable*100/100
    first≤other → (scheduled=first ∧ other-scheduled=other-first) := by
  dsimp only
  intro h; simp [Nat.min_eq_left h]

--@ 14268 14269 | 公开公司持股不足百分之五可出股东排除，但主要负责人重大过失近因仍挡偿付 | 只取持股与控制比例相同且无其他业务关系、无故意鲁莽行为，按整百分点且确有持股。排其他关联
theorem smallInvestor (interest : Nat) (listed gross cause : Bool) :
    let carve := listed = true ∧ interest<5
    let misconduct := gross = true ∧ cause = true
    0<interest → (carve ∧ misconduct ↔ listed = true ∧ 1≤interest ∧ interest≤4 ∧ gross = true ∧ cause = true) := by
  dsimp only
  grind

--@ 14270 14271 | 合格申请获准后仍不得在工作完成前付应对行动款，共同收款请求不改变时间门槛 | 合格申请人已获批，付款对象仅申请人及共同方，另排委员会主动指定，非第三人债权承诺
theorem jointPayee (requested completed discretion : Bool) :
    let payee := requested = true ∧ discretion = true
    let possible := payee ∧ completed = true
    payee ∧ ¬possible ↔ requested = true ∧ discretion = true ∧ completed = false := by
  dsimp only
  grind

--@ 14275 14276 | 审计发现不当请求后，已确定欠款可抵其他设施应偿款，只查原设施会漏额 | 欠款已核定且指示抵销，两个设施均有本期可用余额，整美元。未推所有不当申请自动抵销
theorem crossFacility (debt original elsewhere : Nat) :
    let narrow := min debt original
    let wide := min debt (original+elsewhere)
    narrow<wide ↔ original<debt ∧ 0<elsewhere := by
  dsimp only
  omega

--@ 14279 | 市镇项目与环境保护部门项目分途且各与报销、另项款分账，州机关不得混入地方类别 | 仅比较地方团体与州环保部门两类，有拨款，拨付其他条件外给
theorem segregatedGrant (municipal agency environmental distinct : Bool) :
    let community := municipal = true ∧ agency = false
    let program := community ∨ environmental = true
    agency = true → (program ∧ distinct = true ↔ environmental = true ∧ distinct = true) := by
  dsimp only
  grind

--@ 14281 | 旧设施历史工费要求两端均严格且两项一九九五年一月三十一日前含当日提交 | 只取1991年4月1日至1994年7月1日工作分支，日期序号与截止日由公历外给，排第三方判决
theorem formerSite (start work finish cert filed : Nat) (claimTogether : Bool) :
    let period := start<work ∧ work<finish
    let package := cert≤19950131 ∧ filed≤19950131 ∧ claimTogether = true
    period → claimTogether = true → (¬package ↔ cert>19950131 ∨ filed>19950131) := by
  dsimp only
  grind

--@ 14274 14278 | 一般困难会议的双方不利阶段条件不同于终局或拟制终局后的复审起点 | 按2.18(d)2普通路径，排迟交等另列情形；困难为申请理由全部或部分，不推已准许会议或禁止其他诉权
theorem pendingReconsideration (claim reconsider hardship finalAction deemed : Bool) :
    let conference := claim = true ∧ reconsider = true ∧ hardship = true
    let review := finalAction = true ∨ deemed = true
    claim = true → (conference ∧ ¬review ↔ reconsider = true ∧ hardship = true ∧ finalAction = false ∧ deemed = false) := by
  dsimp only
  grind

--@ 14277 | 违反法条或规章任一即可落法定处罚范围，现有或未来申请禁入仍为裁量 | 假定无其他禁入根据，仅看适用及另行行使，个案分别考察现有与未来申请，不推必然刑责
theorem penaltyNotAutomatic (statute rule present future : Bool) :
    let covered := statute = true ∨ rule = true
    let allBar := covered ∧ present = true ∧ future = true
    covered ∧ ¬allBar ↔ (statute = true ∨ rule = true) ∧ (present = false ∨ future = false) := by
  dsimp only
  grind

--@ 14633 14634 14635 14636 14637 | 职业清单扣除两项明禁后与业余护垫特则读法相差恰为无垫且其余条件满足 | 只比清单，不判实际准入，另有防具义务和一般禁止读法
theorem elbowClass (target vertical downward padded : Bool) :
    let pro := target = true ∧ vertical = false ∧ downward = false
    let amateur := target = true ∧ padded = true ∧ vertical = false ∧ downward = false
    ¬(pro ↔ amateur) ↔ target = true ∧ vertical = false ∧ downward = false ∧ padded = false := by
  dsimp only
  grind

--@ 14636 14637 14649 | 两表同中时相互服从若编码为对方不生效则两种互斥解都成立，且不触发未涵盖裁量 | 固定合规护垫合法目标，两项特禁均不涉，假想解释方程不裁定优先
theorem mutualQualification (permitted barred prior : Bool) :
    let covered := true
    let gap := covered = false ∧ prior = false
    let model := (permitted = true ↔ ¬barred = true) ∧ (barred = true ↔ ¬permitted = true)
    (model ∧ ¬gap) ↔ permitted ≠ barred := by
  dsimp only
  grind

--@ 14571 14572 | 头撞犯规即使非故意亦可扣分，裁判认定故意致伤时必须扣一，扣次局始终不合 | 仅混合赛该次扣分，无其他罚则，裁量须衡量严重性和影响
theorem penaltyRound (foul booked points : Nat) (intent harm : Bool) :
    let valid := booked=foul ∧ 0<points ∧ (intent = true ∧ harm = true → points=1)
    (booked>foul → ¬valid) ∧ (booked=foul → (valid ∧ points>1 ↔ points>1 ∧ (intent = false ∨ harm = false))) := by
  dsimp only
  grind

--@ 14623 | 常规与头衔赛仅在降重及时且合限后仍超一磅时分岔 | 整数磅约定上限，存在称重后减重，以初称到减重分钟计
theorem titleScale (cap final loss minutes : Nat) :
    let limits := loss ≤ 2 ∧ minutes ≤ 60
    let regular := limits ∧ final ≤ cap+1
    let title := limits ∧ final ≤ cap
    ¬(regular ↔ title) ↔ loss≤2 ∧ minutes≤60 ∧ final=cap+1 := by
  dsimp only
  grind

--@ 14624 | 两手材料总量等于两个满额时，逐手上限迫使每项对半 | 固定软纱码及胶带英尺、宽度与包法合规
theorem gauzePair (left right tapeA tapeB : Nat) :
    left+right=30 → tapeA+tapeB=20 → ((left≤15 ∧ right≤15 ∧ tapeA≤10 ∧ tapeB≤10) ↔ left=15 ∧ tapeA=10) := by
  grind

--@ 14628 | 对比弹性护踝和膝具，未经同意或含硬材时护踝分支不能替代膝具条件 | 护踝固定弹性，另看膝具是否弹性或氯丁及不含硬或固体
theorem supportConsent (elastic neoprene hard approved : Bool) :
    let knee := (elastic = true ∨ neoprene = true) ∧ hard = false ∧ approved = true
    elastic = true → (¬knee ↔ hard = true ∨ approved = false) := by
  dsimp only
  grind

--@ 14643 | 意外犯规即时停赛且积分领先，恰好完成两局仅三局制达到技术判决门槛 | 仅三或五局，固定领先无同分，第三局以后的事件不在命题内
theorem accidentalDecision (completed : Nat) (five : Bool) :
    let threshold := if five then 3 else 2
    completed ≤ 2 → (threshold≤completed ↔ completed=2 ∧ five = false) := by
  dsimp only
  grind

--@ 14644 14645 | 裁判年检发证与开场健康均需，另看多次意外犯规取消资格权限 | 年度由核实输入，后果仅问针对选手的列明权限，无实际裁判结论
theorem officialFitness (occurrences : Nat) (annual fit : Bool) :
    let eligible := annual = true ∧ fit = true
    let power := 1<occurrences
    annual = true → (eligible ∧ ¬power ↔ fit = true ∧ occurrences≤1) := by
  dsimp only
  grind

--@ 14646 14647 | 中断时间扣除后达到八而尚未到十的计数窗口 | 仅场内击倒完整计数，排紧急与同时倒地等，不推出身体可继续
theorem pausedCount (elapsed paused : Nat) :
    let counted := elapsed-paused
    8≤counted ∧ counted<10 ↔ elapsed=paused+8 ∨ elapsed=paused+9 := by
  dsimp only
  grind

--@ 14625 | 双重验准误排单方验准的开局，已开局后偶然脱落则另待不影响动作的首个适当时机处置 | 同一护具，分开局和赛中事件，时机指已出现首个可处置时点
theorem mouthReview (commission referee placed dislodged opportunity : Bool) :
    let ok := (commission = true ∨ referee = true) ∧ placed = true
    let both := commission = true ∧ referee = true ∧ placed = true
    let intervene := dislodged = true ∧ opportunity = true
    ok ∧ ¬both ∧ intervene ↔ placed = true ∧ commission ≠ referee ∧ dislodged = true ∧ opportunity = true := by
  dsimp only
  grind

--@ 14631 14632 | 医生入场许可与双方危险停赛技术和局相互独立，催请不转移停赛权限 | 危险指裁判判定继续则严重受伤且依此停赛，无其他终止理由，比较医生及裁判两种角色
theorem stoppageRoles (referee between called first second : Bool) :
    let enter := referee = true ∨ between = true ∨ called = true
    let directDraw := referee = true ∧ first = true ∧ second = true
    first = true → second = true → (enter ∧ ¬directDraw ↔ referee = false ∧ (between = true ∨ called = true)) := by
  dsimp only
  grind

--@ 14386 | 最低保管一致性程序和全类型书面指引均需，未咨询不能单独否定文本清单 | 政府机关已制定记录并实施，咨询系建议
theorem retentionPolicy (consistent directive consulted : Bool) :
    let minimum := consistent = true ∧ directive = true
    let enhanced := minimum ∧ consulted = true
    ¬(minimum ↔ enhanced) ↔ consulted = false ∧ directive = true ∧ consistent = true := by
  dsimp only
  grind

--@ 14388 14389 | 补齐文件晚于实物，误从实物到达日计时的误报恰在两个三十日截止点之间 | 限当地执法依法移交同一封存包，排暂停等特殊程序，整数日次日起算
theorem kitReceipt (parcel records doneDay : Nat) :
    let received := max parcel records
    parcel≤doneDay → (doneDay≤received+30 ∧ ¬doneDay≤parcel+30 ↔ records>parcel ∧ parcel+30<doneDay ∧ doneDay≤records+30) := by
  dsimp only
  grind

--@ 14412 14413 14415 | 道路沟槽底宽十五英尺且深超过宽，盖板或围挡以外仍可回填，附加要求独立 | 固定狭长且无人施工，公众保护不涉联邦雇员规制且不抵触建筑法，无持续监看，附加条件有效
theorem trenchWidth (depth width : Nat) (cover barrier fill special : Bool) :
    let trench := 3<depth ∧ width≤15 ∧ width<depth
    let ordinary := cover = true ∨ barrier = true
    let pass := trench ∧ (ordinary ∨ fill = true) ∧ special = true
    width=15 → (pass ∧ ¬ordinary ↔ 16≤depth ∧ fill = true ∧ special = true ∧ cover = false ∧ barrier = false) := by
  dsimp only
  grind

--@ 14412 14413 | 阈值仍须与州建筑法相容，且不得直接实质或具体规制联邦覆盖雇员安全 | 公众道路通常深宽模型，只问州规适用边界，不判安全性
theorem trenchScope (depth width : Nat) (federal direct conflict : Bool) :
    let geometry := 3<depth ∧ width≤15 ∧ width<depth
    let stateRule := geometry ∧ ¬(federal = true ∧ direct = true) ∧ conflict = false
    depth=4 → (stateRule ↔ width≤3 ∧ (federal = false ∨ direct = false) ∧ conflict = false) := by
  dsimp only
  grind

--@ 14413 14416 | 已及时报告仍不可擅改现场，私方未获明确授权时须有保全或移除伤者必要 | 沟槽发生复合骨折已立即封控，小时按分钟，实际改动，不是公权执行
theorem injuryScene (minutes : Nat) (authorized preserve removePerson : Bool) :
    let report := minutes≤60
    let change := authorized = true ∨ preserve = true ∨ removePerson = true
    authorized = false → (report ∧ ¬change ↔ minutes≤60 ∧ preserve = false ∧ removePerson = false) := by
  dsimp only
  grind

--@ 14417 14420 | 冰淇淋车实际销售者适用统一申请表与附当前照片的许可，表齐仍须照片 | 固定亲自售卖适用主体，同一车两人分别核查，其他发证条件不裁定
theorem vendorForm (uniformA uniformB photoA photoB : Bool) :
    let forms := uniformA = true ∧ uniformB = true
    let both := forms ∧ photoA = true ∧ photoB = true
    forms → (¬both ↔ photoA = false ∨ photoB = false) := by
  dsimp only
  grind

--@ 14780 14788 | 扩入技能培训项目与传统驾校两类后，仅技能项目参与损害也落入不据本规课责条款 | 比较只读两类传统项目，限指定机关或登记官个人，排其他法源责任
theorem skillsLiability (privateSchool schoolProgram skills connected : Bool) :
    let classic := privateSchool = true ∨ schoolProgram = true
    let shield := (classic ∨ skills = true) ∧ connected = true
    shield ∧ ¬(classic ∧ connected = true) ↔ connected = true ∧ skills = true ∧ privateSchool = false ∧ schoolProgram = false := by
  dsimp only
  grind

--@ 16119 16120 | 常规报告的设备条件与购方留存、经购方签名的商方留存两份分别核验 | 固定网络和合格电脑均有，仅检查打印设备、份数和双方分配签名，不推成交
theorem dealerRecord (buyer dealer : Nat) (printer signed : Bool) :
    let valid := printer = true ∧ buyer+dealer=2 ∧ buyer≥1 ∧ dealer≥1 ∧ signed = true
    valid ↔ printer = true ∧ buyer=1 ∧ dealer=1 ∧ signed = true := by
  dsimp only
  grind

--@ 16120 16123 16124 | 违规通知许可机关不扩大许可机关另行披露记录的权限 | 已确认违规且触及通知，许可机关再披露同一系统资料须另有66章授权，及时性外给
theorem dealerPrivacy (prompt share authorized : Bool) :
    let notification := prompt = true
    let releaseOK := share = true → authorized = true
    authorized = false → (notification ∧ releaseOK ↔ prompt = true ∧ share = false) := by
  dsimp only
  grind

--@ 15062 15095 | 居家服务专项采购与一般合同有重合，另有受DMA委托的筛查监督不可漏查 | 限同时经营两项目，同一服务商及合格个人，委托范围由机构间协议给定，只核列明条件
theorem accessFunding (general purchase delegated screening : Bool) :
    let agency := general = true ∧ (delegated = true → screening = true)
    let home := purchase = true
    general = true → purchase = true → (¬(agency ↔ home) ↔ delegated = true ∧ screening = false) := by
  dsimp only
  grind

--@ 16115 16120 16121 | 逐笔授权和系统停运认定同时具备方开替代通道，即使一笔获准也不覆盖下一笔 | 同一持牌商同一期间两笔，指定替代方式，比较统一电子限令加入例外后的可行组合
theorem alternativeReporting (determination first second designated : Bool) :
    let allowedA := determination = true ∧ first = true ∧ designated = true
    let allowedB := determination = true ∧ second = true ∧ designated = true
    ¬(allowedA ↔ allowedB) ↔ determination = true ∧ designated = true ∧ first ≠ second := by
  dsimp only
  grind

--@ 15259 | 即使一项工程区规定被判无效，分割条款保留其他项且警察权限未因本章受限 | 仅本章效力，原权限与其他项效力外给，无其他依据同时改变
theorem policeSavings (invalid priorPolice other : Bool) :
    let remaining := other = true
    let police := priorPolice = true
    let allRules := invalid = false ∧ remaining
    police ∧ remaining ∧ ¬allRules ↔ invalid = true ∧ priorPolice = true ∧ other = true := by
  dsimp only
  grind

--@ 15270 | 列名运输量不设最低门槛，全部为获许运行所必需或法定公务应急车则本款禁行不触发 | 限章定隧道客货车，仅比较本款禁令，单位统一
theorem tunnelCargo (total operational : Nat) (emergency : Bool) :
    operational≤total → (¬(emergency = false ∧ 0<total-operational) ↔ emergency = true ∨ total=operational) := by
  grind

--@ 15985 | 三机构合设审查政策须兼顾部门合规与承包商质量，分开立项不能漏掉其一 | 固定ANF、OSD参与，仅查主体与范围底线，不规定机构间具体分工
theorem oversightMatrix (ctr compliance quality : Bool) :
    let full := ctr = true ∧ compliance = true ∧ quality = true
    ctr = true → (¬full ∧ (compliance = true ∨ quality = true) ↔ compliance ≠ quality) := by
  dsimp only
  grind

--@ 16821 | 提出废改建议与选择法定途径不同，任何一条途径不免年度报告 | 固定监察长已经提出修废建议，路径合法由外给
theorem repealReport (regular special filed : Bool) :
    let route := regular = true ∨ special = true
    let joint := route ∧ filed = true
    regular = false → (joint ↔ special = true ∧ filed = true) := by
  dsimp only
  grind

--@ 16889 16898 | Devens辖区内履职警员或合法防卫公民独立除外，不以同时具备两者为条件 | 只比本条禁止，在区内合法身份外给，排受托动物管理
theorem devensDefense (inZone officer citizen lawful : Bool) :
    let ban := inZone = true ∧ ¬(officer = true ∨ citizen = true ∧ lawful = true)
    inZone = true → officer = false → (¬ban ↔ citizen = true ∧ lawful = true) := by
  dsimp only
  grind

--@ 16911 16926 | 辖区车辆案件受权起诉可来自机构或警方，其他法律另有规定须先排除 | 仅依5.96代表机构，辖区为本区道路或机构财产，其他法源路径另判
theorem agencyProsecution (way property agency police override : Bool) :
    let route := (way = true ∨ property = true) ∧ (agency = true ∨ police = true) ∧ override = false
    way = false → agency = false → (route ↔ property = true ∧ police = true ∧ override = false) := by
  dsimp only
  grind

--@ 16933 16935 16936 34912 | Devens采纳烟感规则，混合住宅转让而不属前三项时卖方配备义务由消防首长执行 | 仅148章26F按本地明文纳入部分，不裁定其他州法地域效力或已安装是否达标
theorem devensTransfer (devens residential sale transfer regulated : Bool) :
    let trigger := devens = true ∧ residential = true ∧ (sale = true ∨ transfer = true) ∧ regulated = false
    devens = true → sale = false → (trigger ↔ residential = true ∧ transfer = true ∧ regulated = false) := by
  dsimp only
  grind

--@ 16950 16953 | 指南须经董事会批准，申请颁奖与按季偿付分属两项程序，后者不能仅按申请阶段判断 | 同一版指南，前段合规已核定，季度按年四个且都应处理
theorem voucherGuidelines (quarters : Nat) (approved initial : Bool) :
    let guide := approved = true ∧ initial = true
    let complete := guide ∧ quarters=4
    quarters≤4 → (guide ∧ ¬complete ↔ approved = true ∧ initial = true ∧ quarters<4) := by
  dsimp only
  grind

--@ 16954 27337 | 两院高教联席主席及两名书记均须收到年度券项明细，最晚日不迟于三月一日 | 仅四个实际递交时点，以同年度三月一日为外给序号，排延期
theorem voucherDeadline (house senate clerkA clerkB march : Nat) :
    let completion := max (max house senate) (max clerkA clerkB)
    completion≤march ↔ house≤march ∧ senate≤march ∧ clerkA≤march ∧ clerkB≤march := by
  dsimp only
  grind

--@ 16979 17191 | 车辆保修例外与一般规则修改的授权组合，特项例外须符合法律而一般修规则另须州务卿批准 | 只核各款明列条件，固定修改必要且法律授权，不推免除其他程序
theorem directorActions (secretary specific consistent : Bool) :
    let rule := secretary = true
    let exception := specific = true ∧ consistent = true
    exception ∧ ¬rule ↔ secretary = false ∧ specific = true ∧ consistent = true := by
  dsimp only
  grind

--@ 17011 35967 | 旧规指向156B与现法指向156D，特别章同等冲突时不受一般法切换影响 | 两普通法结果为受控输入，假设冲突开关相同，156A决定优先，无过渡案件
theorem professionalOverride (conflict specific prior current : Bool) :
    let former := if conflict then specific else prior
    let now := if conflict then specific else current
    former ≠ now ↔ conflict = false ∧ prior ≠ current := by
  dsimp only
  grind

--@ 17584 17585 | 已列或有资格列册的最佳项目不能按期时，正当理由亦须不抵触适用法及内政标准才可能偏离 | 仅配比资助日程假设可豁免，固定标准适用，不判豁免获准或应拨款
theorem preservationDeviation (listed eligible cause statute standards : Bool) :
    let scope := listed = true ∨ eligible = true
    let possible := scope ∧ cause = true ∧ statute = false ∧ standards = false
    listed = false → cause = true → (possible ↔ eligible = true ∧ statute = false ∧ standards = false) := by
  dsimp only
  grind

--@ 15722 24697 | 立即撤销规划与区指定后新签停止且不影响既有，若误用追溯清零，恰漏撤前签署者 | 仅60(c)列明种类，观察撤销后的撤销效力与签署门槛，假设撤前已签即有效，撤后仅为拟签
theorem revokeZone (agreement repeal observation : Nat) :
    let keep := observation<repeal ∨ agreement<repeal
    let erase := observation<repeal
    agreement≤observation → (¬(keep ↔ erase) ↔ agreement<repeal ∧ repeal≤observation) := by
  dsimp only
  grind

--@ 17005 17006 17035 17047 | 企业、非营利与外国法人分档公开，统一受理若只识别商业档，将漏两类一般办公时间查阅请求，收费表仍须免费 | 存档版，固定同时请求104.20收费表，档案按单一类型编码，限列明公示义务
theorem recordsBundle (price : Nat) (business charity foreign hours : Bool) :
    let listed := hours = true ∧ (business = true ∨ charity = true ∨ foreign = true)
    let narrow := hours = true ∧ business = true
    let complete := listed ∧ price=0
    complete ∧ ¬narrow ↔ price=0 ∧ hours = true ∧ business = false ∧ (charity = true ∨ foreign = true) := by
  dsimp only
  grind

--@ 17557 | 默认一年与许可另定期仅在两期之间改变考古调查和报告的时限判断 | 通常调查完成和摘要报告两项，整月且默认十二月，不认定当然吊销
theorem fieldPermit (field summary custom : Nat) :
    let completion := max field summary
    12≤custom → (completion≤custom ∧ ¬completion≤12 ↔ field≤custom ∧ summary≤custom ∧ (12<field ∨ 12<summary)) := by
  dsimp only
  grind

--@ 17647 17654 17657 17662 | 一份通告同时覆盖负担能力及小团体奖励，两项目须分别核实质一致性 | 限载政策内容的通告，不涉文档列举或单纯解释，是否发布均属裁量
theorem guidanceScope (afford wellness consistentA consistentW : Bool) :
    let authority := (afford = true → consistentA = true) ∧ (wellness = true → consistentW = true)
    consistentA = true → consistentW = false → (authority ↔ wellness = false) := by
  dsimp only
  grind

--@ 17910 18877 | 退伍奖金疑义按明确转引核验，荣誉途径未中仍有性取向等法定原因例外 | 只限第78条对应奖金，末次服役、其他条件外给，非荣誉类别和原因及文件均由审查确认
theorem bonusGround (honorable other reason proofDoc : Bool) :
    let gate := honorable = true ∨ other = true ∧ reason = true ∧ proofDoc = true
    other = true → honorable = false → (¬gate ↔ reason = false ∨ proofDoc = false) := by
  dsimp only
  grind

--@ 17996 | 已预告活动虽取消仍需单报，十日窗口与许可到期后三十日窗口能否同日交取决于间隔 | 同一持证机构两类申报，活动日在前，次日起整数日，只问时间不判撤照
theorem functionReport (event expiry : Nat) :
    event≤expiry → ((∃ filed : Nat, event<filed ∧ filed≤event+10 ∧ expiry<filed ∧ filed≤expiry+30) ↔ expiry<event+10) := by
  intro h
  constructor
  · rintro ⟨n, hn⟩
    omega
  · intro k
    exact ⟨expiry+1, by omega⟩

--@ 17612 17613 17628 | 政策通告若删除同一外部交易所例外，仅在有独立来源、本人不独立且属被排税务受扶养人时改变居民分类 | 限资格与申诉中的居民问题，来源仅(a)至(c)，仍须公告内容与实质一致，反事实不认定实际发布
theorem householdCascade (own independent excluded eligibility : Bool) :
    let literal := own = true ∨ independent = true ∧ excluded = false
    let bulletin := own = true ∨ independent = true
    let consistent := eligibility = true → (literal ↔ bulletin)
    ¬consistent ↔ eligibility = true ∧ own = false ∧ independent = true ∧ excluded = true := by
  dsimp only
  grind

--@ 17613 | 两人均无独立基础时，若误准彼此递归作来源，会多出双方均视同的自洽解，任何一个例外即排除该解 | 家庭仅二人，(a)至(c)均不成立，例外完全按(d)末句核实；递归仅为假想误码
theorem householdPair (first second leftExcept rightExcept : Bool) :
    let loop := (first = true ↔ second = true ∧ leftExcept = false) ∧ (second = true ↔ first = true ∧ rightExcept = false)
    let actual := first = false ∧ second = false
    loop ∧ ¬actual ↔ first = true ∧ second = true ∧ leftExcept = false ∧ rightExcept = false := by
  dsimp only
  grind

--@ 17919 | 对支持申请的明知重大虚假陈述，双罚并科的金额与刑期上限独立，改为二选一精确漏掉双正值 | 口头或书面已确认，固定定罪，以整美元和整月计，仅检验条文幅度不推必判
theorem falseBonus (fine months : Nat) :
    let band := fine≤1000 ∧ months≤36 ∧ (0<fine ∨ 0<months)
    let exclusive := (0<fine ∧ fine≤1000 ∧ months=0) ∨ (fine=0 ∧ 0<months ∧ months≤36)
    ¬(band ↔ exclusive) ↔ 0<fine ∧ fine≤1000 ∧ 0<months ∧ months≤36 := by
  dsimp only
  grind

--@ 14193 14196 | 在仅组装事由下，误将重装也要求事前申请，仅对未及时申请的重装案增加该门槛 | 存档申报条文，排制造及其他独立事由，时间为细分顺序，实际技术事实由外给
theorem priorRequest (filed act : Nat) (repeatOnly : Bool) :
    let covered := repeatOnly = false
    let timely := filed<act
    let gate := covered → timely
    gate ∧ ¬timely ↔ repeatOnly = true ∧ act≤filed := by
  dsimp only
  grind

--@ 14201 14202 | 全数变更已申报不替代未用号码通知，更不消除号码转移禁止 | 仅核档案管理条件，固定无重复申报，未使用为原对象未使用
theorem numberIntegrity (changed reported : Nat) (unused notified transferred : Bool) :
    let complete := changed=reported ∧ (unused = true → notified = true) ∧ transferred = false
    reported=changed → unused = true → (¬complete ↔ notified = false ∨ transferred = true) := by
  dsimp only
  grind

--@ 14239 | 指定培训满十六小时仍须其余培训及相应机构认证，错用认证机关在两证不同时改变结论 | 限普通非州警项目，对照州警指定机构规则，其他条件同真时比
theorem instructorMinimum (hours : Nat) (rest mptc colonel : Bool) :
    let minimum := hours≥16 ∧ rest = true
    let general := minimum ∧ mptc = true
    let state := minimum ∧ colonel = true
    ¬(general ↔ state) ↔ hours≥16 ∧ rest = true ∧ mptc≠colonel := by
  dsimp only
  grind

--@ 14240 | 民用执照不能消除禁用身份，非获授权者直接控制还须符合上锁要求 | 存档电子控制器具，固定持有，条件为必要清单
theorem civilianSafeguard (license prohibited custody secure : Bool) :
    let ok := license = true ∧ prohibited = false ∧ (custody = false → secure = true)
    license = true → (¬ok ↔ prohibited = true ∨ custody = false ∧ secure = false) := by
  dsimp only
  grind

--@ 14305 | 取证程序保护并行，某一独立条款失效不消灭其余发现规则限制 | 限1.08解释，固定与38章无冲突，不论裁判实际有效性
theorem discoveryLimit (civil criminal other invalid : Bool) :
    let reading := civil = false ∧ criminal = false ∧ other = false
    let combined := reading ∧ invalid = false
    reading ∧ ¬combined ↔ invalid = true ∧ civil = false ∧ criminal = false ∧ other = false := by
  dsimp only
  grind

--@ 14736 14737 14738 | 符合新车产地证范围时获准公益豁免只改变两种备选特征均缺的情形 | 州内厂家交付授权经销商且州内销售，仅就15.02(1)(a)已获指定豁免，其余要求固定
theorem originWaiver (delivered sold thread printMark waiver : Bool) :
    let scope := delivered = true ∧ sold = true
    let former := scope → thread = true ∨ printMark = true
    let current := scope → thread = true ∨ printMark = true ∨ waiver = true
    ¬(former ↔ current) ↔ delivered = true ∧ sold = true ∧ thread = false ∧ printMark = false ∧ waiver = true := by
  dsimp only
  grind

--@ 14876 14877 14878 | 只按目的条的暂扣吊销启动实质证据检验会漏拒绝，恢复本身则不等于不利处分 | 90或90D章裁量事务，拒绝标志含拒绝申请，排法定强制行动
theorem adverseDenial (denial suspension revocation evidence : Bool) :
    let gate := (denial = true ∨ suspension = true ∨ revocation = true) → evidence = true
    let narrow := (suspension = true ∨ revocation = true) → evidence = true
    narrow ∧ ¬gate ↔ denial = true ∧ suspension = false ∧ revocation = false ∧ evidence = false := by
  dsimp only
  grind

--@ 14224 14225 14226 14227 | 征询维护义务与个案提名分开，未入表仍可另行分类，名录并不穷尽 | 仅档案分类，固定半自动且排法定例外，另径分类实质条件外给，名录纳入无延迟
theorem rosterNotExhaustive (advice petition approved separate consulted : Bool) :
    let inList := (advice = true ∨ petition = true) ∧ approved = true
    let classified := inList ∨ (¬inList ∧ separate = true)
    consulted = true ∧ classified ∧ ¬inList ↔ consulted = true ∧ separate = true ∧ (approved = false ∨ advice = false ∧ petition = false) := by
  dsimp only
  grind

--@ 14218 14219 14221 14223 14228 | 按当期纸本代替审批信息会漏待下期刊载对象，靶项另有征询维护的名录，其除外使差异消失 | 存档版持牌实际销售，无其他例外，另查指定名录维护的咨询程序，不以程序瑕疵推无效，排总检规则
theorem rosterLag (current approvedNext target consulted : Bool) :
    let complete := current = true ∨ approvedNext = true
    let officialFlag := ¬complete ∧ target = false
    let paperFlag := current = false ∧ target = false
    consulted = true ∧ ¬(officialFlag ↔ paperFlag) ↔ consulted = true ∧ current = false ∧ approvedNext = true ∧ target = false := by
  dsimp only
  grind

end MA.Safeguards69
#print axioms MA.Safeguards69.splitConsultation
#print axioms MA.Safeguards69.prospectiveOnly
#print axioms MA.Safeguards69.committeeVote
#print axioms MA.Safeguards69.appointResidents
#print axioms MA.Safeguards69.negotiationSession
#print axioms MA.Safeguards69.availabilityMilestone
#print axioms MA.Safeguards69.jointApplications
#print axioms MA.Safeguards69.advanceIsOffset
#print axioms MA.Safeguards69.extraGrant
#print axioms MA.Safeguards69.grantWindows
#print axioms MA.Safeguards69.grantDeadlineOnly
#print axioms MA.Safeguards69.reconsiderationTiming
#print axioms MA.Safeguards69.noticeComplete
#print axioms MA.Safeguards69.goodFaithUpdate
#print axioms MA.Safeguards69.namedParcel
#print axioms MA.Safeguards69.refusalNotice
#print axioms MA.Safeguards69.briefingAgenda
#print axioms MA.Safeguards69.suggestedSiteException
#print axioms MA.Safeguards69.suggestedTimeline
#print axioms MA.Safeguards69.mediationConditions
#print axioms MA.Safeguards69.newSiteFiling
#print axioms MA.Safeguards69.impasseNotice
#print axioms MA.Safeguards69.abutterClaim
#print axioms MA.Safeguards69.compensationSequence
#print axioms MA.Safeguards69.partDays
#print axioms MA.Safeguards69.exParteBound
#print axioms MA.Safeguards69.panelReview
#print axioms MA.Safeguards69.finalReviewGate
#print axioms MA.Safeguards69.severedTerm
#print axioms MA.Safeguards69.acquisitionLadder
#print axioms MA.Safeguards69.feeSwitch
#print axioms MA.Safeguards69.auditPrivacy
#print axioms MA.Safeguards69.procurementScope
#print axioms MA.Safeguards69.roundedChange
#print axioms MA.Safeguards69.thresholdFloor
#print axioms MA.Safeguards69.cardThreshold
#print axioms MA.Safeguards69.oneParty
#print axioms MA.Safeguards69.writtenAdvice
#print axioms MA.Safeguards69.debitRules
#print axioms MA.Safeguards69.immediatePenalty
#print axioms MA.Safeguards69.stateAccounts
#print axioms MA.Safeguards69.properPostmark
#print axioms MA.Safeguards69.areaAuthority
#print axioms MA.Safeguards69.papersForExemption
#print axioms MA.Safeguards69.removalCertificate
#print axioms MA.Safeguards69.suspectedViolation
#print axioms MA.Safeguards69.emergencyOfficers
#print axioms MA.Safeguards69.policiesPublic
#print axioms MA.Safeguards69.fixedDebt
#print axioms MA.Safeguards69.negotiatedSale
#print axioms MA.Safeguards69.coastalOverride
#print axioms MA.Safeguards69.separateHearing
#print axioms MA.Safeguards69.completeAndVote
#print axioms MA.Safeguards69.noCombinedMajority
#print axioms MA.Safeguards69.emergencyWaiver
#print axioms MA.Safeguards69.interventionAndWeight
#print axioms MA.Safeguards69.filingCertification
#print axioms MA.Safeguards69.responseClaim
#print axioms MA.Safeguards69.cureNotice
#print axioms MA.Safeguards69.splitClaimStages
#print axioms MA.Safeguards69.lowestBid
#print axioms MA.Safeguards69.smallInvestor
#print axioms MA.Safeguards69.jointPayee
#print axioms MA.Safeguards69.crossFacility
#print axioms MA.Safeguards69.segregatedGrant
#print axioms MA.Safeguards69.formerSite
#print axioms MA.Safeguards69.pendingReconsideration
#print axioms MA.Safeguards69.penaltyNotAutomatic
#print axioms MA.Safeguards69.elbowClass
#print axioms MA.Safeguards69.mutualQualification
#print axioms MA.Safeguards69.penaltyRound
#print axioms MA.Safeguards69.titleScale
#print axioms MA.Safeguards69.gauzePair
#print axioms MA.Safeguards69.supportConsent
#print axioms MA.Safeguards69.accidentalDecision
#print axioms MA.Safeguards69.officialFitness
#print axioms MA.Safeguards69.pausedCount
#print axioms MA.Safeguards69.mouthReview
#print axioms MA.Safeguards69.stoppageRoles
#print axioms MA.Safeguards69.retentionPolicy
#print axioms MA.Safeguards69.kitReceipt
#print axioms MA.Safeguards69.trenchWidth
#print axioms MA.Safeguards69.trenchScope
#print axioms MA.Safeguards69.injuryScene
#print axioms MA.Safeguards69.vendorForm
#print axioms MA.Safeguards69.skillsLiability
#print axioms MA.Safeguards69.dealerRecord
#print axioms MA.Safeguards69.dealerPrivacy
#print axioms MA.Safeguards69.accessFunding
#print axioms MA.Safeguards69.alternativeReporting
#print axioms MA.Safeguards69.policeSavings
#print axioms MA.Safeguards69.tunnelCargo
#print axioms MA.Safeguards69.oversightMatrix
#print axioms MA.Safeguards69.repealReport
#print axioms MA.Safeguards69.devensDefense
#print axioms MA.Safeguards69.agencyProsecution
#print axioms MA.Safeguards69.devensTransfer
#print axioms MA.Safeguards69.voucherGuidelines
#print axioms MA.Safeguards69.voucherDeadline
#print axioms MA.Safeguards69.directorActions
#print axioms MA.Safeguards69.professionalOverride
#print axioms MA.Safeguards69.preservationDeviation
#print axioms MA.Safeguards69.revokeZone
#print axioms MA.Safeguards69.recordsBundle
#print axioms MA.Safeguards69.fieldPermit
#print axioms MA.Safeguards69.guidanceScope
#print axioms MA.Safeguards69.bonusGround
#print axioms MA.Safeguards69.functionReport
#print axioms MA.Safeguards69.householdCascade
#print axioms MA.Safeguards69.householdPair
#print axioms MA.Safeguards69.falseBonus
#print axioms MA.Safeguards69.priorRequest
#print axioms MA.Safeguards69.numberIntegrity
#print axioms MA.Safeguards69.instructorMinimum
#print axioms MA.Safeguards69.civilianSafeguard
#print axioms MA.Safeguards69.discoveryLimit
#print axioms MA.Safeguards69.originWaiver
#print axioms MA.Safeguards69.adverseDenial
#print axioms MA.Safeguards69.rosterNotExhaustive
#print axioms MA.Safeguards69.rosterLag
