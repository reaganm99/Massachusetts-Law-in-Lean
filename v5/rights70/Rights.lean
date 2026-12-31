import Std
namespace MA.Rights70

--@ 235 236 252 253 | 两章报告处罚同有事先通知与百分之十五，320.07照印文只给听力章重复保护；替换回本章仅改变化验分支 | 只问另一独立条款被判无效后是否有明文保护且本款处罚必要条件成立，金额为正，同章主体与支付额已核，不推处罚合法
theorem pairedProtection (payments penalty : Nat) (lab failed prior separate : Bool) :
    let gate := failed = true ∧ prior = true ∧ 0<penalty ∧ 20*penalty≤3*payments
    let hearing := lab = false ∧ separate = true
    let asPrinted := hearing ∨ (lab = false ∧ separate = true)
    let revised := hearing ∨ (lab = true ∧ separate = true)
    ¬((gate ∧ asPrinted) ↔ (gate ∧ revised)) ↔ lab = true ∧ separate = true ∧ gate := by
  dsimp only
  grind

--@ 236 253 | 听力章自有可分性在时，320.07第二次明引不改变对该章剩余条款的明示保护，有效范围相同是关键 | 限被裁无效对象以外的剩余规定或其适用，非法院判决；另设323.05自身已失效的对照
theorem unchangedHearing (holding remains ownEffective : Bool) :
    let trigger := holding = true ∧ remains = true
    let base := trigger ∧ ownEffective = true
    let combined := base ∨ trigger
    ¬(combined ↔ base) ↔ holding = true ∧ remains = true ∧ ownEffective = false := by
  dsimp only
  grind

--@ 17 30 | 对一求职者的个别无效裁定不自动及于另一求职者，且与另一条款的保留要分开 | 固定机构或供应项目招聘记录审查，同一情形下比较人员与条款两个坐标，仅看15.14适用对象
theorem recordSeverance (person other rule otherRule : Nat) (vendor agency : Bool) :
    let scope := vendor = true ∨ agency = true
    let unaffected := scope ∧ (person≠other ∨ rule≠otherRule)
    let solelyByRule := scope ∧ rule≠otherRule
    unaffected ∧ ¬solelyByRule ↔ scope ∧ person≠other ∧ rule=otherRule := by
  dsimp only
  grind

--@ 46 63 | 健康交换中剩余规章有分割保护，独立政策文本不能仅因涉及同一平台自动算作剩余规章 | 只考察20.18明文，指南未被纳入规章，排其他保护
theorem hiwayBoundary (provision guidance loss remaining : Bool) :
    let covered := loss = true ∧ remaining = true ∧ provision = true
    let loose := loss = true ∧ remaining = true ∧ (provision = true ∨ guidance = true)
    loose ∧ ¬covered ↔ guidance = true ∧ provision = false ∧ loss = true ∧ remaining = true := by
  dsimp only
  grind

--@ 108 110 | 满六十日仅消去一种排除，本身不能替代未解决或紧急等要件，且制规另须征询教育部门 | 固定定义中的个人、正在等安置，已达成服务与付款共识但可能仍未解决，独立看制规征询及纳入范围
theorem complexTiming (days : Nat) (consulted unresolved urgent inpatient : Bool) :
    let review := unresolved = true ∧ urgent = true ∧ inpatient = false ∧ ¬(days<60)
    let combined := consulted = true ∧ review
    days=60 → (¬combined ↔ consulted = false ∨ unresolved = false ∨ urgent = false ∨ inpatient = true) := by
  dsimp only
  grind

--@ 149 150 | 独立段落失效后当地监察项目仍须维持并落实现行平权要求，仅有文本不足 | 固定按规章所引经修订要求适用，义务承担者已确定，不推旧行政令今天生效
theorem ombudsmanDuty (inEffect maintained followed invalidElse : Bool) :
    let preserved := inEffect = true ∧ maintained = true ∧ followed = true
    let erase := preserved ∧ invalidElse = false
    ¬(preserved ↔ erase) ↔ invalidElse = true ∧ inEffect = true ∧ maintained = true ∧ followed = true := by
  dsimp only
  grind

--@ 220 221 222 | 执业助理适用百分之八十五表价后，三项取低与不折减的差异恰在折后价严格低于另两项且表价非零 | 固定318范围内合格注册医师助理，正当非工伤放射服务，20倍整数单位，不考虑补差和特殊修正
theorem assistantRate (usual billed schedule : Nat) :
    let full := min (20*usual) (min (20*billed) (20*schedule))
    let adjusted := min (20*usual) (min (20*billed) (17*schedule))
    adjusted<full ↔ 0<schedule ∧ 17*schedule<20*usual ∧ 17*schedule<20*billed := by
  dsimp only
  grind

--@ 222 | 同项放射专业与技术费单查均不过全额，合计却可能越线，恰为次项超第一项剩余额 | 固定同一操作的两分项可分付，另计费项目及个案定价排除
theorem componentLimit (professional technical globalCap : Nat) :
    professional≤globalCap → technical≤globalCap → (globalCap<professional+technical ↔ globalCap-professional<technical) := by
  grind

--@ 215 216 | 单项独立且不立即关联方有分列路径，部分服务作为整体组成时不能仅凭已列码认定 | 固定普通公助医疗非工伤，单独特定目的，由事实审定，非必付
theorem independentService (day : Nat) (independent related : Bool) :
    let route := 20260101≤day ∧ independent = true ∧ related = false
    day≥20260101 → (¬route ↔ independent = false ∨ related = true) := by
  dsimp only
  grind

--@ 516 517 518 | 公共卫生紧急费率条中指定送达合格收容所，主要付款人和书面指定缺一则无调整，合格上限八美元 | 固定政府购买已授权服务，参加条件外给，日期按本版，已满足其他限制，单位美分
theorem deliveryCeiling (day customary : Nat) (participant primary designated shelter : Bool) :
    let eligible := day≥20260911 ∧ participant = true ∧ primary = true ∧ designated = true ∧ shelter = true
    let fee := if eligible then min customary 800 else 0
    fee=800 ↔ eligible ∧ customary≥800 := by
  dsimp only
  grind

--@ 100 101 | 仅对甲的独立应用被宣告无效时，乙仍有澄清与实施指引路径。只准双用途将漏单用途 | 固定第22章适用供应方，审同款不同对象，实施内容限传输或安全，问可选路径
theorem guidanceChannels (person affected : Nat) (clarify transmit security : Bool) :
    let written := transmit = true ∨ security = true
    let either := person≠affected ∧ (clarify = true ∨ written)
    let both := person≠affected ∧ clarify = true ∧ written
    either ∧ ¬both ↔ person≠affected ∧ ((clarify = true ∧ transmit = false ∧ security = false) ∨ (clarify = false ∧ written)) := by
  dsimp only
  grind

--@ 7100 7460 | 外州听力师的外州服务，常规跨州就医、返州风险或机关根据医学建议认定便利，与急需并列，服务地未必等于提供者所在地 | 仅判426.405所列对象与450.109州际服务条件的交集，美国另一州，固定入网预授权和服务限制均满足，返州风险分支已需医疗，不推州内或其他专业待遇
theorem acrossBorder (audiologistOutside serviceOutside emergency risk custom found : Bool) :
    let geographic := serviceOutside = true ∧ (emergency = true ∨ risk = true ∨ custom = true ∨ found = true)
    let both := audiologistOutside = true ∧ geographic
    let narrow := audiologistOutside = true ∧ serviceOutside = true ∧ emergency = true
    both ∧ ¬narrow ↔ audiologistOutside = true ∧ serviceOutside = true ∧ emergency = false ∧ (risk = true ∨ custom = true ∨ found = true) := by
  dsimp only
  grind

--@ 215 220 | 固定卷普通医疗与放射起算年相差一年，紧急版合并起点后两项不同的服务日集合变空，工伤排除不变 | 分别试算两版本条文起算分类，不追溯替代旧卷，日期合法，同日各一项公助服务且排特别费率
theorem rateTransition (ymd : Nat) (worker : Bool) :
    let medicine := worker = false ∧ 20260101≤ymd
    let radiology := worker = false ∧ 20250101≤ymd
    let nextMedicine := worker = false ∧ 20261001≤ymd
    let nextRadiology := 20261001≤ymd ∧ worker = false
    (¬(medicine ↔ radiology) ↔ worker = false ∧ 20250101≤ymd ∧ ymd<20260101) ∧ (nextMedicine ↔ nextRadiology) ∧ (nextMedicine → medicine ∧ radiology) := by
  dsimp only
  grind

--@ 7251 7252 | 独立实验室完成且合格时只向该单位支付，医生不能另收例行收费；纯司法目的阻断病情服务入口 | 只核MassHealth给付主体，固定其他就医条件，临床项不含解剖专业部分
theorem payeeAllocation (independent certified forensic necessary : Bool) :
    let allowed := necessary = true ∧ forensic = false
    let laboratory := allowed ∧ independent = true ∧ certified = true
    let office := allowed ∧ independent = false
    independent = true → (¬office ∧ (laboratory ↔ certified = true ∧ necessary = true ∧ forensic = false)) := by
  dsimp only
  grind

--@ 7252 | 同名成员同日组合若有医师指定或折价任一，被当成须同时满足时误放逐项计费恰在单条件 | 固定该医生已实施，组价与分项之和按同单位核实，未触发本项不等于允许逐项收费
theorem panelBranches (groupPrice first second : Nat) (named : Bool) :
    let discount := groupPrice<first+second
    let exclude := named = true ∨ discount
    let error := named = true ∧ discount
    exclude ∧ ¬error ↔ (named = true ∧ first+second≤groupPrice) ∨ (named = false ∧ groupPrice<first+second) := by
  dsimp only
  grind

--@ 7253 | 同址同日一般限制与重大独立门诊例外的一维可行选择相同，新增组合只有双报 | 同一合格医生直接提供两项，固定同一成员同日且各单项可报，是否申报可自选，例外要求两性质并存
theorem sameVisit (office needle important distinctVisit : Bool) :
    let baseline := ¬(office = true ∧ needle = true)
    let revised := baseline ∨ (important = true ∧ distinctVisit = true)
    let ordinary : Bool → Bool → Prop := fun a b => ¬(a = true ∧ b = true)
    let revisedPair : Bool → Bool → Prop := fun a b => ordinary a b ∨ (important = true ∧ distinctVisit = true)
    (ordinary office false ∧ ordinary false needle ∧ revisedPair office false ∧ revisedPair false needle) ∧ (revised ∧ ¬baseline ↔ office = true ∧ needle = true ∧ important = true ∧ distinctVisit = true) := by
  dsimp only
  grind

--@ 7253 | 同一年度更换提供者不重置二十次额度，按人合计越界时须满足变化与事先授权 | 固定同一人同年、止痛用途及必要性，已完成次数分两方，比较下一次
theorem annualLimit (first second : Nat) (changed authorized : Bool) :
    let actual := first+second<20 ∨ (changed = true ∧ authorized = true)
    let split := second<20 ∨ (changed = true ∧ authorized = true)
    split ∧ ¬actual ↔ second<20 ∧ 20≤first+second ∧ (changed = false ∨ authorized = false) := by
  dsimp only
  grind

--@ 7255 | 口服例外只移去授权要求，不移去常规一体服务排除和个别核价发票要求 | 诊室中已列明且按件议价项目，固定其他准入及索赔资料已齐，例外限两类明列项目，不论疗效
theorem oralException (exception prior routine invoice : Bool) :
    let paidGate := (exception = true ∨ prior = true) ∧ routine = false ∧ invoice = true
    exception = true → prior = false → (¬paidGate ↔ routine = true ∨ invoice = false) := by
  dsimp only
  grind

--@ 349 350 | 成人寄养的医疗与非医疗离开及替代照护分类不等同，照护人不在不能直接推成员离开 | 固定参加提供者、适格人员，医疗或非医疗离开时无原照护，替代安排系短期已实际受替代照护
theorem medicalLeave (day : Nat) (hospital social absent alternate : Bool) :
    let active := 20251101≤day
    let leave := active ∧ (hospital = true ∨ social = true)
    let substitute := active ∧ absent = true ∧ alternate = true
    substitute ∧ ¬leave ↔ 20251101≤day ∧ absent = true ∧ alternate = true ∧ hospital = false ∧ social = false := by
  dsimp only
  grind

--@ 369 370 | MFP个别核价的最低价因素须含其他付款人的同类报价，只看本次报价会抬高该因素 | 固定2025年12月后政府购买且已批准，只有两项可比收取价；不把因素当最终核价
theorem individualReview (day current other : Nat) (approved : Bool) :
    let rateBasis := min current other
    let inScope := 20251201≤day ∧ approved = true
    inScope ∧ current≠rateBasis ↔ 20251201≤day ∧ approved = true ∧ other<current := by
  dsimp only
  grind

--@ 377 382 383 | 居家社区豁免的双体系报告要求在另一规定被判无效后仍在，对全年运营ABA只核UFR条件并不充分 | 同一机构两项独立项目，ABA中心请求已齐，359失效标志指与报告无关的条，比较整章停止的误读
theorem reportingSources (paid fullYear ufr cost lostElse : Bool) :
    let aba := paid = true ∧ fullYear = true → ufr = true
    let waiver := ufr = true ∧ cost = true
    let erase := lostElse = true ∨ waiver
    paid = true → fullYear = true → (aba ∧ erase ∧ ¬waiver ↔ ufr = true ∧ cost = false ∧ lostElse = true) := by
  dsimp only
  grind

--@ 332 335 336 6951 | 两个独立可分条款的明示保留须分开判断，日间康复中心和对应费率剩余规定双保留时仍受迟报处罚上限 | 限419中心与348新费期，双方各另有一项无效裁判，变量指审查条款是否为失效对象；确有漏报已通知，拟处正数
theorem habilitationTwoCodes (date pay penalty : Nat) (rateHit centerHit : Bool) :
    let preservedRate := rateHit = false ∧ 20261001≤date
    let preservedCenter := centerHit = false
    let dual := preservedRate ∧ preservedCenter ∧ 20*penalty≤3*pay
    20261001≤date → (¬dual ↔ rateHit = true ∨ centerHit = true ∨ 3*pay<20*penalty) := by
  dsimp only
  grind

--@ 374 377 378 | 公助ABA本章费率入口与全年运营上年受款报告条件合取，另条失效时指定日与误用统一二十一日的差集 | 仅本章适格服务与中心另索资料，无特别费率，费率非申报前提，只问两项组合，服务日位于两版共同期间
theorem analysisReporting (due day : Nat) (paid fullYear otherInvalid government publicAid : Bool) :
    let survives := government = true ∧ publicAid = true ∧ otherInvalid = true ∧ paid = true ∧ fullYear = true
    let breach := survives ∧ due<day
    let fixed := survives ∧ 21<day
    ¬(breach ↔ fixed) ↔ survives ∧ min due 21<day ∧ day≤max due 21 := by
  dsimp only
  grind

--@ 396 441 | 支持就业与竞争融合就业两项同日服务，两费率入口的分歧来自起算日及是否另有部门聘用 | 固定政府购买、支持就业条件满足，融合就业已取得主合同资格，不从费率推服务授权
theorem employmentWindow (day : Nat) (engaged : Bool) :
    let supported := day≥20250701
    let integrated := day≥20260701 ∧ engaged = true
    ¬(supported ↔ integrated) ↔ day≥20250701 ∧ (day<20260701 ∨ engaged = false) := by
  dsimp only
  grind

--@ 399 444 16331 | 两项就业业务材料交EOHHS和OSD，仅独立会计师签署可能过后者而漏前者的一项或两项 | 同一承包法人两种材料都在年报内，EOHHS各要求单独证明且事实准确；排董事会等另途
theorem employmentCertification (accountant executive finance supportedSigned : Bool) :
    let employment := executive = true ∨ finance = true
    let osd := accountant = true ∨ employment
    let both := employment ∧ supportedSigned = true
    osd ∧ ¬both ↔ (accountant = true ∧ ¬employment) ∨ (employment ∧ supportedSigned = false) := by
  dsimp only
  grind

--@ 411 413 436 | 短期安置与中期稳定的定价入口不同，列明机关采购年份条件只用于普通中期分支，另有医学咨询排除 | 两份独立政府服务，同取2025年7月以后，非物质滥用处理；固定短期购买主体合格，中期另列采购范围
theorem youthServices (day procurement : Nat) (agency medical : Bool) :
    let short := day≥20241001
    let intermediate := agency = true ∧ procurement≥2013 ∧ medical = false
    day≥20250701 → (short ∧ ¬intermediate ↔ agency = false ∨ procurement<2013 ∨ medical = true) := by
  dsimp only
  grind

--@ 414 439 | 两类安置项目各被索取关联实体成本记录，共同控制无持股时仅查持股会漏记至少一份 | 同一经营者，两份请求各核其报告成本所涉实体，关系由事实外给，已满足普通记录义务
theorem youthRecords (owner controlA controlB suppliedA suppliedB : Bool) :
    let full := ((owner = true ∨ controlA = true) → suppliedA = true) ∧ ((owner = true ∨ controlB = true) → suppliedB = true)
    let narrow := owner = true → suppliedA = true ∧ suppliedB = true
    narrow ∧ ¬full ↔ owner = false ∧ ((controlA = true ∧ suppliedA = false) ∨ (controlB = true ∧ suppliedB = false)) := by
  dsimp only
  grind

--@ 424 434 | 社区日间和养老项目两项独立书面索资可同日答复的最晚时点取早，不以晚请求重启 | 同一供应方，两项书面要求各自发出当日到达，次日起二十一整数日，第二项不早于第一项，排另行延期及周末顺延
theorem dayElderRequests (first second sent : Nat) :
    first≤second → ((first<sent ∧ sent≤first+21 ∧ second<sent ∧ sent≤second+21) ↔ second<sent ∧ sent≤first+21) := by
  grind

--@ 451 454 464 | 成人住房首项逾期且金额未越限与居家支持阶段及时可以并存，二者分别审查 | 2025年7月以后政府购买住房稳定与另笔居家支持，不同提供者同书面要求日，各自预告，排其他欠报，正金额
theorem housingSupport (day housing basic base fine : Nat) :
    let active := day≥20250701
    let housingGate := active ∧ housing>21 ∧ 20*fine≤3*base
    let basicGate := basic>21
    active → 0<fine → (housingGate ∧ ¬basicGate ↔ 21<housing ∧ basic≤21 ∧ 20*fine≤3*base) := by
  dsimp only
  grind

--@ 476 496 479 499 | 同日的社区精神服务与主动社区治疗向同一单位答复，假设分别迟交时仅后者达到本版费率及处罚金额条件的边界 | 两个受款人，各有合格书面请求与预告，正额以本版服务对应支付额分别测试，不排旧版规制
theorem outreachExposure (day adultPay pactPay fine : Nat) :
    let adult := 20260701≤day ∧ 20*fine≤3*adultPay
    let pact := 20250701≤day ∧ 20*fine≤3*pactPay
    pact ∧ ¬adult ↔ 20250701≤day ∧ 20*fine≤3*pactPay ∧ (day<20260701 ∨ 3*adultPay<20*fine) := by
  dsimp only
  grind

--@ 486 489 | 独立生活项目不因购买方不在列举机关内当然排除，附加资料须于书面要求后二十一日内 | 固定本版所指独立生活服务与同一书面请求，按整数日，不将费率视为授权
theorem independentLiving (day elapsed : Nat) (government listed : Bool) :
    let trigger := day≥20250701 ∧ government = true
    let tardy := trigger ∧ elapsed>21
    let narrow := tardy ∧ listed = true
    tardy ∧ ¬narrow ↔ day≥20250701 ∧ government = true ∧ listed = false ∧ elapsed≥22 := by
  dsimp only
  grind

--@ 491 494 | 性暴力或家暴服务报告中，及时附加材料不补缺少宣誓认证，两个指定职务择一可过该项 | 合格政府购买，同一文件交EOHHS，固定诚实、书面请求与无延期，日期只问本版起点
theorem domesticProvider (day elapsed : Nat) (director finance : Bool) :
    let timely := elapsed≤21
    let certification := director = true ∨ finance = true
    let valid := day≥20250701 ∧ timely ∧ certification
    day≥20250701 → (¬valid ↔ 21<elapsed ∨ director = false ∧ finance = false) := by
  dsimp only
  grind

--@ 16331 16334 | 延长申报须在原期前收到请求并书面批准，删除全部义务会误放另项无效后仍逾期的年报 | 合同方，非争议义务，年结第五个月十五日为原截止，固定特殊情形仅一次延期且延后期限覆盖提交日
theorem filingExceptions (request approval deadline filed : Nat) (otherVoid : Bool) :
    let extra := request<deadline ∧ approval<deadline
    let complying := filed≤deadline ∨ extra
    let broad := otherVoid = true ∨ complying
    broad ∧ ¬complying ↔ otherVoid = true ∧ deadline<filed ∧ (deadline≤request ∨ deadline≤approval) := by
  dsimp only
  grind

--@ 179 191 | 个人护理和成人日间保健的两项独立正罚金，固定合计恰达各自上限之和，分别合规等价于两项同时取满 | 同一采购机关两个独立供应方，均确有漏报且已预告，金额整数相同计量，不假定实际处罚
theorem dayCareCaps (baseA baseB penaltyA penaltyB : Nat) :
    20*(penaltyA+penaltyB)=3*(baseA+baseB) → ((20*penaltyA≤3*baseA ∧ 20*penaltyB≤3*baseB) ↔ 20*penaltyA=3*baseA ∧ 20*penaltyB=3*baseB) := by
  grind

--@ 228 367 | 助产陪伴与独立分娩中心同时拟处罚，只通知一个机构不能推定另一也获提前通知 | 两独立受款者，均已触发未报，上限已核，通知时点按预告实际先后，排其他条款
theorem birthNotice (noticeA noticeB act : Nat) :
    let both := noticeA<act ∧ noticeB<act
    let anyNotice := min noticeA noticeB<act
    anyNotice ∧ ¬both ↔ min noticeA noticeB<act ∧ act≤max noticeA noticeB := by
  dsimp only
  grind

--@ 293 308 | 义肢与康复两独立提供者，指定等额正罚的共同最高可行值受较小支付额约束，不能以平均额代替 | 各有必要资料漏报且预告，整数金额，两案处罚裁量仅问上界
theorem rehabilitationBudget (first second penalty : Nat) :
    let separate := 20*penalty≤3*first ∧ 20*penalty≤3*second
    let average := 40*penalty≤3*(first+second)
    average ∧ ¬separate ↔ 3*min first second<20*penalty ∧ 40*penalty≤3*(first+second) := by
  dsimp only
  grind

--@ 347 389 | 居家服务与连续专业护理分别执罚时按整数单位实际可取的合计上限会小于合并后整数上限 | 两个受款人各有预告和漏报，向下取整仅为整数金额不得越过精确比例的算术约束
theorem homeNursingDiscrete (first second : Nat) :
    let one := (3*first)/20
    let two := (3*second)/20
    let pooled := (3*(first+second))/20
    one+two<pooled ↔ 20≤(3*first)%20+(3*second)%20 := by
  dsimp only
  omega

--@ 523 525 16329 16331 526 | 劳动力项目同一份材料收到两种要求，OSD延期不顺延具供应商资格的EOHHS申报，其他条无效不抹掉后者 | 政府采购要约人兼有效OSD承包商，采购条件或许可适用且按事实给定，另款无效，日历日次日起，首次书面特批，电子发送与书面请求同日
theorem workforceCalendar (start sent extension : Nat) (granted purchase licensed : Bool) :
    let provider := purchase = true ∨ licensed = true
    let agency := provider → sent≤start+21
    let osd := sent≤start+21+(if granted = true then extension else 0)
    osd ∧ ¬agency ↔ provider ∧ granted = true ∧ start+21<sent ∧ sent≤start+21+extension := by
  dsimp only
  grind

--@ 5977 5978 31577 31580 | 十人纳税群体有请求听证地位，申诉另须受损、无拖延证书和六份文本；只查人数会漏三层 | 固定其中十人为同一组、成员一致或人数不足，其他形式已齐且及时，受损取重大不利或可能浪费公款
theorem taxpayerAppeal (taxpayers copies : Nat) (prejudice waste certificate : Bool) :
    let standing := taxpayers≥10
    let claim := standing ∧ (prejudice = true ∨ waste = true) ∧ certificate = true ∧ copies=6
    standing ∧ ¬claim ↔ taxpayers≥10 ∧ ((prejudice = false ∧ waste = false) ∨ certificate = false ∨ copies≠6) := by
  dsimp only
  grind

--@ 5977 5978 5979 31580 | 若收件与决定两时点不同，十四日上限分别计算的差集不随递交邮戳改变 | 只比上限，假定第17条若适用亦承认给定收件日，申诉六份材料完备，收件戳日为申诉日
theorem receivedOrDetermined (decision receipt post stamp : Nat) :
    let statute := stamp≤decision+14
    let rule := stamp≤receipt+14
    decision≤receipt → receipt≤post → post≤stamp → (¬(statute ↔ rule) ↔ decision+14<stamp ∧ stamp≤receipt+14) := by
  dsimp only
  grind

--@ 5977 5978 31580 | 表决后十四日签发，再十四日受理的同一申诉，按表决与按签发即收悉两种模拟分出相反的期限判断 | 仅取历史案件间隔，假定可申诉的新决定、签发同日收悉、当日受理且盖戳。无实际裁判认定
theorem voteAndIssue (vote issued stamped : Nat) :
    issued=vote+14 → stamped=issued+14 → (stamped≤issued+14 ∧ ¬stamped≤vote+14) := by
  grind

--@ 5978 5979 31580 | 部门逾期交卷加损害认定方停六十日时钟；无暂停时第六十一至第一百二十日末届满前仍未触发法定拟制 | 无获准展期，按次日起连续日，在所计日期当日终了前观察且无终局决定，排听证官另涉期限
theorem suspendedClock (recordDelay today : Nat) (prejudiceFound : Bool) :
    let paused := recordDelay>14 ∧ prejudiceFound = true
    let gap := ¬paused ∧ today>60 ∧ ¬(120<today)
    gap ↔ (recordDelay≤14 ∨ prejudiceFound = false) ∧ 61≤today ∧ today≤120 := by
  dsimp only
  grind

--@ 5979 5980 21119 | 五人委员会法定至少三名消费者，若误设恰三则排除四或五，恰三合格出席时至少有一消费者但不必占多数 | 无缺额且都可参与，其他身份和律师主席条件固定满足，三为同期规章组织描述，非资格上限
theorem boardConsumers (consumers present : Nat) :
    consumers≤5 → 3≤consumers → present≤3 → present≤consumers → 3-present≤5-consumers → (present≥1 ∧ (consumers≠3 ↔ consumers=4 ∨ consumers=5) ∧ (present=1 → consumers=3)) := by
  grind

--@ 5979 5980 | 全体五人仅三人出席且均能投票，两人同意达到出席多数却不到全体多数 | 仅解释敏感性，固定无弃权，规章表决多数的分母按两种读法，不断定实际票数规则
theorem decidingMajority (present yes : Nat) :
    3≤present → present≤5 → yes≤present → (2*yes>present ∧ ¬(2*yes>5) ↔ present=3 ∧ yes=2) := by
  grind

--@ 6287 33670 | 新制普通累犯最长期三等分时，初审六十日窗口早于资格日，二者不能当同一天 | 限2012年8月2日起触发的25(a)成年定期刑，未按量刑指南，无抵减，最长期为3k日，排其他资格
theorem reviewVersusRelease (k day : Nat) :
    let review := day<2*k ∧ 2*k≤day+60
    let eligible := 2*k≤day
    30≤k → ((review ↔ 2*k-60≤day ∧ day<2*k) ∧ ¬(review ∧ eligible)) := by
  dsimp only
  grind

--@ 6287 45260 | 双三年既往量刑下无无罪赦免的新旧一般累犯，六等分最长期的半数与三分之二资格差为一个六分段 | 固定同类25(a)模拟、两次合格既往定罪、无25(b)、零抵扣、成年定期刑；旧法身份独立已定，非追溯裁判
theorem habitualThreshold (first second block served : Nat) (pardoned : Bool) :
    let history := first≥3 ∧ second≥3 ∧ pardoned = false
    let oldRule := history ∧ 3*block≤served
    let current := history ∧ 4*block≤served
    oldRule ∧ ¬current ↔ first≥3 ∧ second≥3 ∧ pardoned = false ∧ 3*block≤served ∧ served<4*block := by
  dsimp only
  grind

--@ 6287 33670 | 用判刑日替代触发犯罪日会错误提前引入25(b)排除，恰在日期跨越2012年8月2日时 | 仅比较新制排除类别的时间适用，假定其他犯罪分类事实满足，排指南，不推旧制必获假释
theorem offenseDate (offense sentence : Nat) (wouldQualify : Bool) :
    let correct := offense≥20120802 ∧ wouldQualify = true
    let late := sentence≥20120802 ∧ wouldQualify = true
    offense≤sentence → (¬(late ↔ correct) ↔ wouldQualify = true ∧ offense<20120802 ∧ sentence≥20120802) := by
  dsimp only
  grind

--@ 6275 | 跨州协议共同制定规章与委托外州假释或缓刑官协助返州的条件有别，指定后也不能单方立规 | 均固定州长指定为共同前置，受指控者由本州批准假释，问明列裁量路径不推跨州权限全貌
theorem compactRule (designated concert paroleAgent probationAgent : Bool) :
    let interstate := designated = true ∧ concert = true
    let deputize := designated = true ∧ (paroleAgent = true ∨ probationAgent = true)
    deputize ∧ ¬interstate ↔ designated = true ∧ concert = false ∧ (paroleAgent = true ∨ probationAgent = true) := by
  dsimp only
  grind

--@ 5414 | 四周至不足六月与至少六月合并覆盖四周以上，另一至少六月分支不再改变失业时长判断 | 限截至聘用一年内累计，只考察三段的时长子条件，另有资格限制外给，月阈值取已核同尺度而非常数日
theorem unemploymentRedundancy (duration fourWeeks sixMonths : Nat) (otherGate : Bool) :
    let g := otherGate = true ∧ sixMonths≤duration
    let h := fourWeeks≤duration ∧ duration<sixMonths
    let i := sixMonths≤duration
    fourWeeks<sixMonths → ((g ∨ h ∨ i ↔ h ∨ i) ∧ (h ∨ i ↔ fourWeeks≤duration) ∧ (h ∧ i → False)) := by
  dsimp only
  grind

--@ 5416 23602 | 企业总人数已不超过一百，叠加全职上限不改变；若误只查全职，次年续聘渠道多放的精确条件 | 2025企业税示例，两期人数固定，有关认证与首次获准另为输入，未模拟联邦资格本身，次年同人连续受雇
theorem fullTimeOverlay (full part : Nat) (continued certified first : Bool) :
    let common := continued = true ∧ certified = true ∧ first = true
    let totalGate := full+part≤100 ∧ common
    let both := totalGate ∧ full≤100
    let loose := full≤100 ∧ common
    (both ↔ totalGate) ∧ (loose ∧ ¬both ↔ common ∧ full≤100 ∧ 100<full+part) := by
  dsimp only
  grind

--@ 5416 23602 | 将总人数不超过一百误作少于一百，仅在总数恰好一百且申报资料已满足时删去通过类别 | 固定企业及初次申报，联邦已满足，证号如实填，税年按半年节点核，官网摘要仅作假想程序
theorem strictGuidance (full part : Nat) (number season : Bool) :
    let statute := full+part≤100 ∧ number = true ∧ season = true
    let narrow := full+part<100 ∧ number = true ∧ season = true
    ¬(statute ↔ narrow) ↔ full+part=100 ∧ number = true ∧ season = true := by
  dsimp only
  grind

--@ 5416 23602 | 次年新增一次与三期结转是不同事件，同一新证不能作第三次原始请求，后两期仍可结转余额 | 同一雇主同一受雇人，首次当期已用过一次，确有超税未用余额，排最低税情形，年差正
theorem creditLifecycle (elapsed : Nat) (continued fresh : Bool) :
    let additional := elapsed=1 ∧ continued = true ∧ fresh = true
    let carry := 1≤elapsed ∧ elapsed≤3
    carry ∧ ¬additional ↔ (2≤elapsed ∧ elapsed≤3) ∨ elapsed=1 ∧ (continued = false ∨ fresh = false) := by
  dsimp only
  grind

--@ 5399 5411 17 | 退伍服务犯罪记录标准覆盖志愿与州营之家申请，不限求职，其他个人无效裁定不自动移除此范围 | 仅比较两章目的所列对象，不推出实际调查义务，同一岗位角色抽象输入，两部门适用归属分别固定
theorem veteranScreening (person affected : Nat) (job volunteer resident : Bool) :
    let veteran := person≠affected ∧ (job = true ∨ volunteer = true ∨ resident = true)
    let narrow := person≠affected ∧ job = true
    veteran ∧ ¬narrow ↔ person≠affected ∧ job = false ∧ (volunteer = true ∨ resident = true) := by
  dsimp only
  grind

--@ 5426 5436 5437 | 部门另一规定失效不取消秘书长制表职责，退伍者已具身份证明并递交指定表即可启动受理，未确定受领权 | 当地机关，固定本人合格且行使申请权，用表合规；只问此类明确案件，排再申请或替代签字
theorem applicationRight (otherLost form prescribed proof : Bool) :
    let valid := form = true ∧ prescribed = true ∧ proof = true
    let erase := valid ∧ otherLost = false
    valid ∧ ¬erase ↔ otherLost = true ∧ form = true ∧ prescribed = true ∧ proof = true := by
  dsimp only
  grind

--@ 5438 5439 | 核查须有完整书面请求，申请及再申请的同意通知仍须申请人与所有其他受益成年人分别签日 | 一人另有成年申请对象，同一申请，签署已含日期，身份资料完整外给，两项义务不互为先决
theorem applicantNotice (others signed : Nat) (applicant request identified : Bool) :
    let verify := request = true ∧ identified = true
    let consent := applicant = true ∧ signed=others
    signed≤others → (verify ∧ ¬consent ↔ request = true ∧ identified = true ∧ (applicant = false ∨ signed<others)) := by
  dsimp only
  grind

--@ 5417 5418 23602 | 另一人适用被判无效不取消本人的连续半年就业与本州主居、主工作证明，职业机构证明另按六个月期限 | 证书及其他资料在案，各事实自入职起连续且齐证的完整月，另一人适用16.05被判无效，不断定证明充分
theorem proofOfResidence (certMonth employment residence workplace : Nat) (different : Bool) :
    let record := employment≥6 ∧ residence≥6 ∧ workplace≥6
    let actual := certMonth≤6 ∧ (different = true → record)
    let erase := certMonth≤6
    erase ∧ ¬actual ↔ different = true ∧ certMonth≤6 ∧ min employment (min residence workplace)<6 := by
  dsimp only
  grind

--@ 7440 7453 | 矫正机构登记中要求的补件和现场检查均完才开始六十日计算，其他规定失效不改变这一条件 | 限两项都已要求且首件收到最早，书面通知在完成之后，假想错误是在其他条无效后从初件计
theorem facilityCompletion (filed answers site notified : Nat) (elseLost : Bool) :
    let complete := max answers site
    let actual := notified≤complete+60
    let wrong := if elseLost then notified≤filed+60 else actual
    filed≤answers → filed≤site → (¬(actual ↔ wrong) ↔ elseLost = true ∧ filed+60<notified ∧ (notified≤answers+60 ∨ notified≤site+60)) := by
  dsimp only
  grind

--@ 7724 7798 7736 7810 | 若两章各有独立规定失效，剩余一般范围仍可重叠，恰为未满六十五且未入住而依赖社区服务者 | 两章各审范围文字，定为列明成年组，社区依赖指无服务即须机构照护，不推两套资格任选
theorem ageScopes (age : Nat) (institution dependent lossA lossB : Bool) :
    let groupA := age<65 ∧ institution = false
    let groupB := age≥65 ∨ institution = true ∨ dependent = true
    let erased := (groupA ∧ lossA = false) ∧ (groupB ∧ lossB = false)
    (groupA ∧ groupB) ∧ ¬erased ↔ age<65 ∧ institution = false ∧ dependent = true ∧ (lossA = true ∨ lossB = true) := by
  dsimp only
  grind

--@ 7737 7747 | 一般申请在线核验晚于首次提交尝试时，相邻条款无效不将申请日提前；须区别同时寄送纸本 | 仅在没有纸本且身份核验成功当日即提交的网络路径适用，另设单独纸本收件对应分支
theorem identityProof (attempt verified received cutoff : Nat) (paper loss : Bool) :
    let effective := if paper then received else verified
    let early := if loss && !paper then attempt else effective
    attempt≤verified → (early≤cutoff ∧ ¬effective≤cutoff ↔ paper = false ∧ loss = true ∧ attempt≤cutoff ∧ cutoff<verified) := by
  dsimp only
  grind

--@ 7811 7821 | 符合SSI拒绝特例的老年申请，若误因别项失效改按一般收件日，提前的日期窗口可以精确定位 | 限519.002(A)(1)对象且手续齐备，拒绝为收件日前三十日内，SSI申请更早，日期次序明确
theorem seniorApplication (ssi denied received cutoff : Nat) (otherLoss : Bool) :
    let overrideDate := denied<received ∧ received≤denied+30
    let correct := if overrideDate then ssi else received
    let wrong := if otherLoss then received else correct
    ssi≤denied → (correct≤cutoff ∧ wrong>cutoff ↔ otherLoss = true ∧ overrideDate ∧ ssi≤cutoff ∧ cutoff<received) := by
  dsimp only
  grind

--@ 7749 7823 7755 7832 | 两套成年居住资格中，另项失效均不移除已在州内且可表达意图者的求职路径；只认定居错误排除求职者 | 分别比较两名情形相同但适用章不同者，均满21且能表意，无固定地址可接受，无独立例外
theorem adultResidence (living intent job youngLoss seniorLoss : Bool) :
    let resident := living = true ∧ (intent = true ∨ job = true)
    let first := living = true ∧ (intent = true ∨ job = true ∧ youngLoss = false)
    let other := living = true ∧ (intent = true ∨ job = true ∧ seniorLoss = false)
    resident ∧ ¬(first ∧ other) ↔ living = true ∧ intent = false ∧ job = true ∧ (youngLoss = true ∨ seniorLoss = true) := by
  dsimp only
  grind

--@ 7762 7771 7769 7782 | CarePlus年龄窗口和个人层面MAGI家庭计算分别保留，误把两种失效扩及余项会漏掉谁 | 仅看CarePlus的年龄、非Standard、MAGI两环，固定其他资格，假定505或506各另有一款失效
theorem carePlusScope (age : Nat) (standard magi categoryLost financialLost : Bool) :
    let category := 21≤age ∧ age≤64 ∧ standard = false
    let actual := category ∧ magi = true
    let erase := (category ∧ categoryLost = false) ∧ (magi = true ∧ financialLost = false)
    actual ∧ ¬erase ↔ 21≤age ∧ age<65 ∧ standard = false ∧ magi = true ∧ (categoryLost = true ∨ financialLost = true) := by
  dsimp only
  grind

--@ 7783 7796 | 未满六十五且不属明文排除者，其他条款失效不使DCF或DYS服务对象的自愿选择变成强制 | 只比508.001(A)(B)路径，固定无其他自愿类型且有可用计划，选择与实际入保区分
theorem optionalEnrollment (age : Nat) (dcf dys excluded loss : Bool) :
    let ordinary := age<65 ∧ excluded = false
    let required := ordinary ∧ dcf = false ∧ dys = false
    let erase := ordinary ∧ ((dcf = false ∧ dys = false) ∨ loss = true)
    erase ∧ ¬required ↔ age<65 ∧ excluded = false ∧ (dcf = true ∨ dys = true) ∧ loss = true := by
  dsimp only
  grind

--@ 7839 7851 | 另款失效后只查特定医保储蓄项目的明示选择仍须尊重，无选择才查全部 | 限519.001(C)，固定另有一种非MSP可审，QMB和SLMB或QI两种选择互斥，不推出给付
theorem seniorChoices (qmb slmb loss : Bool) :
    let allTypes := qmb = false ∧ slmb = false
    let overwrite := allTypes ∨ loss = true
    ¬(qmb = true ∧ slmb = true) → (overwrite ∧ ¬allTypes ↔ loss = true ∧ qmb≠slmb) := by
  dsimp only
  grind

--@ 7888 7892 | MIC存量参与人的连续性在整六个月间断时终止，其他款失效不能以停止招新为由提前切断老成员 | 限2019年底参保者与2020年以后审查，已核其余条件，间断按最长连续完整月
theorem legacyMembership (gap : Nat) (onRoll newClaim loss : Bool) :
    let keep := onRoll = true ∧ newClaim = false ∧ gap<6
    let shut := keep ∧ loss = false
    keep ∧ ¬shut ↔ onRoll = true ∧ newClaim = false ∧ gap≤5 ∧ loss = true := by
  dsimp only
  grind

--@ 5959 5975 6496 6512 | 听障委员会与军人之家两份存档规则都列常规志愿和培训职位，分别保护未被宣告无效的其他个人适用 | 比较两授权项目的标准化审查范围，非最终查询权或录用义务；假定同款各被就一名申请人宣告无效
theorem volunteerReview (person deafAffected homeAffected : Nat) (regular training : Bool) :
    let inScope := regular = true ∨ training = true
    let mcdhh := inScope ∧ person≠deafAffected
    let home := inScope ∧ person≠homeAffected
    ¬(mcdhh ↔ home) ↔ inScope ∧ deafAffected≠homeAffected ∧ (person=deafAffected ∨ person=homeAffected) := by
  dsimp only
  grind

--@ 5953 5954 | 州机关口译服务集中转介、共同合同及费率复核是独立环节，只有转介不满足三环的制度描述 | 限本章制度有无列明要素，不推个案必须经单一途径采购
theorem interpreterSystem (state referral contract fees : Bool) :
    let structureOK := state = true → referral = true ∧ contract = true ∧ fees = true
    let primary := state = true → referral = true
    primary ∧ ¬structureOK ↔ state = true ∧ referral = true ∧ (contract = false ∨ fees = false) := by
  dsimp only
  grind

--@ 6056 6057 | 州内研究按研究主题或参与者两入口，在假定一段被单独宣告无效时另一独立段可保留 | 仅核管理权限文本，假定被删部分可独立，不推项目许可及任何实际研究
theorem researchAuthority (inside subject participants topicInvalid : Bool) :
    let original := inside = true ∧ (subject = true ∨ participants = true)
    let retained := inside = true ∧ ((subject = true ∧ topicInvalid = false) ∨ participants = true)
    original ∧ ¬retained ↔ inside = true ∧ subject = true ∧ participants = false ∧ topicInvalid = true := by
  dsimp only
  grind

--@ 6069 6225 | 指纹核查的受托项目员工与虐待登记查询的照护者适用范围不完全重合，仅有合同未必涵盖两制 | 比较DDS外部服务商，固定拟聘人员为照护人员，非DDS直接雇员，排19B另列人群，仅比文义范围
theorem vendorBoundaries (contract license approved funded : Bool) :
    let printScope := contract = true ∧ (license = true ∨ approved = true ∨ funded = true)
    let registryScope := contract = true ∨ license = true ∨ funded = true
    registryScope ∧ ¬printScope ↔ (contract = true ∧ license = false ∧ approved = false ∧ funded = false) ∨ (contract = false ∧ (license = true ∨ funded = true)) := by
  dsimp only
  grind

--@ 6225 6226 6227 | 拟聘须先查无记录才可提出聘用，在职一般查询有选择权；选择查询仍先获书面同意 | 固定适用照护项目、普通员工、无外部强制或拒绝情形，其他通知记录义务满足
theorem queryTiming (signed searched offered : Nat) (clear : Bool) :
    let prospective := signed<searched ∧ searched<offered ∧ clear = true
    let current := signed<searched
    current ∧ ¬prospective ↔ signed<searched ∧ (offered≤searched ∨ clear = false) := by
  dsimp only
  grind

--@ 6203 6213 6214 | 调查当事人不歧视承诺与保护服务具体禁令有交集；示例事实不同不能取代对语言歧视的明文审查 | 仅审文字对象与评论示例，固定因语言而拒绝服务，非认定侵权责任
theorem disabilityEquality (party subject recipient sameFacts : Bool) :
    let direct := subject = true ∨ recipient = true
    let both := party = true ∧ direct
    let illustrative := sameFacts = true
    both ∧ ¬illustrative ↔ party = true ∧ sameFacts = false ∧ (subject = true ∨ recipient = true) := by
  dsimp only
  grind

--@ 6205 6213 6214 | 假定某一个受保护事由措辞无效，不能抹掉另一独立事由的禁止及调查当事人一般保护 | 只比有权法院裁判限指定词，未失效事由具有独立因果且对象为调查当事人及接受保护服务者
theorem invalidGround (narrow language disability : Bool) :
    let retained := (narrow = false ∧ language = true) ∨ disability = true
    let erased := narrow = false ∧ (language = true ∨ disability = true)
    retained ∧ ¬erased ↔ narrow = true ∧ disability = true := by
  dsimp only
  grind

--@ 6206 6207 | 年度报告交州长原件与两院领袖副本仍不能替代州图书馆归档及公开，年度为前财政年度 | 同一届年度报告，按九月十五日前后办理，非绝对截止日
theorem annualRecipients (fiscal report : Nat) (governor senate speaker library available : Bool) :
    let first := report=fiscal+1 ∧ governor = true ∧ senate = true ∧ speaker = true
    let full := first ∧ library = true ∧ available = true
    first ∧ ¬full ↔ report=fiscal+1 ∧ governor = true ∧ senate = true ∧ speaker = true ∧ (library = false ∨ available = false) := by
  dsimp only
  grind

--@ 6211 6212 | 跨机构协议可包括私人实体，不能从章名缩到行政机关；仍须在法定任务范围内获委员裁量 | 固定对象非联邦设立的专门机构，机关与私人对象类别互斥，未推强制缔约
theorem agreementReach (agency privateEntity mandate commission : Bool) :
    let gate := (agency = true ∨ privateEntity = true) ∧ mandate = true ∧ commission = true
    let narrow := agency = true ∧ mandate = true ∧ commission = true
    gate ∧ ¬narrow ↔ privateEntity = true ∧ agency = false ∧ mandate = true ∧ commission = true := by
  dsimp only
  grind

--@ 6217 6218 6223 | 不满筛查决定不能用被认定人复核绕过排除，但资料主体就资料准确性的具体书面异议仍可独立提出 | 固定具有双重身份且适用期限内，复核仅因筛查不满，不阻却另一独立数据事由
theorem objectionRoutes (screen grounds dataIssue written specific : Bool) :
    let petition := screen = false ∧ grounds = true
    let data := dataIssue = true ∧ written = true ∧ specific = true
    screen = true → (¬petition ∧ data ↔ written = true ∧ specific = true ∧ dataIssue = true) := by
  dsimp only
  grind

--@ 6249 6253 6255 6260 | 通常受虐调查与委员调查对可冲突外部程序范围不同，继续保障与不妨后查两项共同必要条件不可删 | 排同案执法重叠，分别为转介机关纠正行动或其他州机关调查，固定善意资质及其他条件满足，仅对比裁量入口
theorem delayTracks (corrective stateInquiry safe feasible : Bool) :
    let regular := corrective = true ∧ safe = true ∧ feasible = true
    let commissioners := stateInquiry = true ∧ safe = true ∧ feasible = true
    ¬(regular ↔ commissioners) ↔ safe = true ∧ feasible = true ∧ corrective ≠ stateInquiry := by
  dsimp only
  grind

--@ 6215 6216 | 残障需要相关政策咨询与人员配置须分查，十五人有投票权时不能有委员会雇员，人数满足仍可欠缺咨询任务 | 固定公民身份与其他条件，政策及响应需求是职责描述，非决定有效条件，不断言雇员可否无票参加
theorem advisorySize (members staff votes : Nat) (policy responsive : Bool) :
    let size := 3≤members ∧ members≤15 ∧ staff≤members ∧ votes+staff≤members
    let remit := policy = true ∧ responsive = true
    size → votes=15 → (members=15 ∧ staff=0 ∧ (¬remit ↔ policy = false ∨ responsive = false)) := by
  dsimp only
  grind

--@ 6270 6272 | 委员会所持案件个人资料受记录保护，行政部门雇员身份不足，须获授权并有转介关系 | 只取9.03(1)列明内部员工例外，固定EOHHS机构人员而非委员会本人，排法院命令等独立途径
theorem disclosureGate (held authorized investigation protective : Bool) :
    let exception := authorized = true ∧ (investigation = true ∨ protective = true)
    let residual := held = true ∧ ¬exception
    authorized = true → (residual ↔ held = true ∧ investigation = false ∧ protective = false) := by
  dsimp only
  grind

--@ 6240 6241 | 举报立即评估管辖、紧迫和行动，依结论处理，信息不足立即追索，只填三项不能替代 | 已填三项且结论据实，按是否已足决断区分通常处理与立即追加，不作最终管辖认定
theorem screeningAction (jurisdiction urgency action enough sought : Bool) :
    let checked := jurisdiction = true ∧ urgency = true ∧ action = true
    let obligations := checked ∧ (enough = false → sought = true)
    checked ∧ ¬obligations ↔ jurisdiction = true ∧ urgency = true ∧ action = true ∧ enough = false ∧ sought = false := by
  dsimp only
  grind

--@ 6266 6267 6268 | 法院保护服务紧急请求主体扩至近亲或照护者，普通路径限所列机构，失去同意能力为共同门槛 | 两程序的各自案件均符合受虐和其他启动条件，比较家庭与机关身份，排非司法服务及其他介入程序，不判法院准许
theorem emergencyPetition (agency family capacity emergency courtOrder : Bool) :
    let normal := courtOrder = true ∧ agency = true ∧ capacity = false
    let urgent := courtOrder = true ∧ (agency = true ∨ family = true) ∧ capacity = false ∧ emergency = true
    urgent ∧ ¬normal ↔ courtOrder = true ∧ family = true ∧ agency = false ∧ capacity = false ∧ emergency = true := by
  dsimp only
  grind

--@ 532 536 538 539 543 545 | 受同一管理的两项独立征收，护理院按季，医院急性按月或非急性按季，且分割保留另一条无效时的组合 | 完整同一十二月周期，一院一设施，已入征收组，普通无停业无并购，其他条独立无效，只计应缴期数
theorem assessmentPortfolio (nursing hospital acute otherVoid : Bool) :
    let events := (if nursing = true then 4 else 0) + (if hospital = true then (if acute = true then 12 else 4) else 0)
    let swept := if otherVoid = true then 0 else events
    events = 16 ∧ swept ≠ 16 ↔ nursing = true ∧ hospital = true ∧ acute = true ∧ otherVoid = true := by
  dsimp only
  grind

--@ 539 543 546 550 | 月末结算的急性医院与下月结束后首营业日到期的管理照护机构，同一付款日仅后者及时的精确区间 | 2025年十月后各自适用，按相对当月末实际日差，排停止及并购，月末为营业日，无提前支付
theorem laggedAssessment (offset daysNext wait : Nat) (hospital managed : Bool) :
    let sameDay := hospital = true ∧ offset=0
    let lag := managed = true ∧ offset ≤ daysNext+wait
    hospital = true → (lag ∧ ¬sameDay ↔ managed = true ∧ 0<offset ∧ offset≤daysNext+wait) := by
  dsimp only
  grind

--@ 1490 | 青少年集中居住治疗项目只获许可亦入设施，部门设施另需指定，电子表仍须信息齐全 | 仅该项目且独立对象，表格已获准且只比电子信息门槛，不裁定收治
theorem adolescentFacility (designated licensed complete : Bool) :
    let site := designated = true ∨ licensed = true
    let department := designated = true
    site ∧ ¬department ∧ complete = true ↔ licensed = true ∧ complete = true ∧ designated = false := by
  dsimp only
  grind

--@ 1490 | 未满十八岁监护与有效调用的医疗代理可分别入选，任一均不得越任命范围 | 仅非父母的法定监护第三人与有效代理，排另任受托人等独立资格
theorem minorProxy (age : Nat) (custody proxy withinScope : Bool) :
    let rep := ((age<18 ∧ custody = true) ∨ proxy = true) ∧ withinScope = true
    let broad := (age<18 ∧ custody = true) ∨ (proxy = true ∧ withinScope = true)
    broad ∧ ¬rep ↔ age<18 ∧ custody = true ∧ withinScope = false := by
  dsimp only
  grind

--@ 4651 4671 5893 5894 | 州已选择附加补助，联邦SSI收入超限分支可进州筛查，不能代替继续资格复核 | 固定盲人州补助与一般口径并读，仅两项必要条件，继续资格已到主管部门指定复核时点，联邦收入路径仅指因收入未获SSI
theorem supplementOption (adopted receives incomeDenial reviewed : Bool) :
    let screen := adopted = true ∧ (receives = true ∨ incomeDenial = true) ∧ reviewed = true
    let federalOnly := receives = true ∧ reviewed = true
    adopted = true → (screen ∧ ¬federalOnly ↔ receives = false ∧ incomeDenial = true ∧ reviewed = true) := by
  dsimp only
  grind

--@ 4871 4874 4899 4902 | 同户教师九个月领取全年薪金与部分自雇租金两重特别口径，错按九月和十二月的入账差异不挪动二十小时门槛 | 固定可续年约非时计件，全年36倍单位，另一成员每月同额净租金且仅其一人实际管理，只验资格计入扣除前及劳动所得必要门槛，非给付
theorem mixedSnap (unit rent hours : Nat) :
    let counted := 36*unit/12+rent
    let short := 36*unit/9+rent
    short>counted ∧ ¬(20≤hours) ↔ 0<unit ∧ hours<20 := by
  dsimp only
  omega

--@ 5343 5345 | 转介而未实际接受服务并不脱离结案章，按就业成果关闭仍须满九十日和共同认可，失联另有路径 | 单纯转介时只判断范围，另假定就业已落实且其余条件具备，仅核关闭门槛，不断言转介者实际就业
theorem vocationalScope (days : Nat) (referred served agree unavailable : Bool) :
    let scopeGate := referred = true ∨ served = true
    let routes := scopeGate ∧ (unavailable = true ∨ (90≤days ∧ agree = true))
    routes ∧ served = false ∧ days<90 ↔ referred = true ∧ served = false ∧ unavailable = true ∧ days<90 := by
  dsimp only
  grind

--@ 5474 5479 5518 5520 | 受法院转介者亦在一般服务任务内，强制离院按实际交付及相应法定年龄触发，不能径按十八岁 | 排酌情提前解除，已达年龄观测点，其余条独立无效，四档年龄由法条和案件给定，青年未达法定年龄者仍在案
theorem youthCommitment (age limit : Nat) (referred committed : Bool) :
    let services := referred = true ∨ committed = true
    let wrong := services ∧ 18≤age
    let due := committed = true ∧ limit≤age
    wrong ∧ ¬due ↔ 18≤age ∧ ((referred = true ∧ committed = false) ∨ (committed = true ∧ age<limit)) := by
  dsimp only
  grind

--@ 6102 6111 6112 | 未限定只能有一区，受监督治疗档案权限与地区持有适用相交，若只看第一处会漏第二处 | 固定正式设立命名顺序，第一与第二取不同办事处，常规个人记录，排4.04特规，非推定有权查阅
theorem areaRecords (offices : Nat) (first second supervised treatment : Bool) :
    let operated := (1≤offices ∧ first = true) ∨ (2≤offices ∧ second = true)
    let remit := supervised = true ∧ treatment = true
    let wrong := remit ∧ 1≤offices ∧ first = true
    remit ∧ operated ∧ ¬wrong ↔ remit ∧ 2≤offices ∧ second = true ∧ first = false := by
  dsimp only
  grind

--@ 6360 6364 6366 | 终刑证明程序中另一句越权失效不卸除全体多数及公共利益判断，且仍为可发，非应发 | 固定合格申请及其他条件，考量因素已核，出席及全体分别计，保留裁量
theorem sentenceVote (board present votes : Nat) (publicInterest otherVoid : Bool) :
    let wider := 2*votes>present ∧ publicInterest = true
    let qualifies := 2*votes>board ∧ publicInterest = true
    let swept := qualifies ∧ otherVoid = false
    wider ∧ ¬swept ↔ present<2*votes ∧ (2*votes≤board ∨ otherVoid = true) ∧ publicInterest = true := by
  dsimp only
  grind

--@ 5538 5762 | 其他人口群体的喘息照护可对服务中的家庭或儿童开发，其他条失效不令裁量变为必办或全禁 | 仅7.051首句，记录可用权限与选择，非个案权益
theorem respitePower (family child offer invalidElse : Bool) :
    let authority := family = true ∨ child = true
    let permitted := offer = true → authority
    let mandated := authority → offer = true
    let barred := invalidElse = true → offer = false
    permitted ∧ ¬(mandated ∧ barred) ↔ authority ∧ (offer = false ∨ invalidElse = true) := by
  dsimp only
  grind

--@ 581 587 588 | 协商、公开目标值或转介均不单靠药价程序确定个体必要性或支付率，另项无效也不解除这项限制 | 仅建程序独立效力，假定无其他法律路径干扰，必要性和率另有合法独立决定时予以保留
theorem targetNotRate (target negotiation referral necessity rate otherVoid : Bool) :
    let procedure := target = true ∨ negotiation = true ∨ referral = true
    let wrong := (procedure ∨ necessity = true) ∧ (procedure ∨ rate = true) ∧ otherVoid = true
    wrong ∧ ¬(necessity = true ∧ rate = true) ↔ otherVoid = true ∧ procedure ∧ (necessity = false ∨ rate = false) := by
  dsimp only
  grind

--@ 5888 5889 5892 | 盲人委员会复审决定寄出起三十日内上诉，另一条无效与自愿调解均不使明文时钟自动从调解结束重起 | 固定不服复审结果，调解自愿且不推迟听证权，无另行中止或展期，整数日，未推断个案丧权
theorem mediationClock (appeal mailed mediation : Nat) (invalidElse : Bool) :
    let timely := mailed≤appeal ∧ appeal≤mailed+30
    let reset := mediation≤appeal ∧ appeal≤mediation+30
    mailed≤mediation → ((invalidElse = true ∨ reset) ∧ ¬timely ∧ mailed≤appeal ↔ mailed+30<appeal ∧ (invalidElse = true ∨ reset)) := by
  dsimp only
  grind

--@ 6412 6413 6414 | 难民安置替代方案的公私协调、早期就业及就业后支持可并存，语言训练的必要性随安置时间切换 | 固定主任协调、已有可用经费合同，仅审方案目标及英语培训可用条件，不裁定个人资格
theorem integrationPlan (placed initial durable publicPartner privatePartner : Bool) :
    let coordinated := publicPartner = true ∧ privatePartner = true
    let available := if placed = true then durable = true else initial = true
    let narrow := publicPartner = true ∧ initial = true
    coordinated → (¬(available ↔ narrow) ↔ placed = true ∧ initial≠durable) := by
  dsimp only
  grind

--@ 6540 6543 6545 6551 | 旧医保理赔申报，保险支付方年保费门槛优先筛掉豁免者，州内二千人改变频率，另一个承保人条款失效不取消本方申报 | 2011历史模型，普通第三方承保人含综合险，整数美元，州内年度，排其他特殊险种和管理人，申报人数按处理理赔
theorem historicalPremium (premium lives : Nat) (thirdPayer unrelated : Bool) :
    let reports := if thirdPayer = true ∧ 250000≤premium then (if 2000≤lives then 12 else 4) else 0
    let swept := if unrelated = true then 0 else reports
    reports=12 ∧ swept=0 ↔ thirdPayer = true ∧ 250000≤premium ∧ 2000≤lives ∧ unrelated = true := by
  dsimp only
  grind

--@ 6549 6550 | 旧理赔的入院来源和结案时状态是不同字段，医生转介与送回家同属数值一不代表第二字段也只占一位 | 2011历史口径，固定已作数值代码一，独立核列宽和时点，出院日及服务终日一致，前字段文本后字段两位整数
theorem sourceAndDisposition (sourceWidth statusWidth : Nat) (referred atHome : Bool) :
    let good := referred = true ∧ atHome = true ∧ sourceWidth=1 ∧ statusWidth=2
    let copied := referred = true ∧ atHome = true ∧ sourceWidth=1 ∧ statusWidth=sourceWidth
    ¬(good ↔ copied) ↔ referred = true ∧ atHome = true ∧ sourceWidth=1 ∧ (statusWidth=2 ∨ statusWidth=1) := by
  dsimp only
  grind

--@ 233 234 | 两个不同化验组合在一般三项取低模型中，价表差异完全被其余共同上限抵消当且仅当其中一项至多746美分 | 分别适配80047与80048，固定共同通常费与联邦允许数的敏感性测试，不互换实际编码，不叠加，不涉操作
theorem feeChoice (usual federal : Nat) :
    let first := min usual (min 1211 federal)
    let second := min usual (min 746 federal)
    first=second ↔ usual≤746 ∨ federal≤746 := by
  dsimp only
  omega

--@ 244 247 248 | 购置设备与租赁应用分开，若独立租赁条失效，E0130两种购置码的表价可被其余三项的低价遮蔽，差额最多1105分 | 两次独立报价比较，共同通常价及已适用且含手续费的优先价、返利价均按美分，非实际结算或编码选择
theorem deviceFloor (usual preferred rebate : Nat) (leaseVoid : Bool) :
    let shared := min usual (min preferred rebate)
    let high := min shared 4423
    let low := min shared 3318
    let loose := if leaseVoid = true then shared else high
    high≤low+1105 ∧ (loose≠high ↔ leaseVoid = true ∧ shared>4423) ∧ (high=low ↔ shared≤3318) := by
  dsimp only
  split <;> grind

--@ 380 | 共享居家支持不含全天照护，全天共同生活要求全周，单日全天不能视作二者必有其一 | 仅按照护方式的定义要件，已满足双方其他条件，天数指每周提供全天照护的日数，限零至七日
theorem distinctHomes (days : Nat) :
    let home := days=0
    let living := days=7
    days≤7 → (¬home ∧ ¬living ↔ 1≤days ∧ days≤6) := by
  dsimp only
  grind

--@ 103 105 107 | 州医院职员双份证明或依例外履行声明及替代措施，另一人适用无效不豁免，休假另排 | 按存档文义，适格职员，只比两项均接种或均拒绝两类，签字包括已知风险且声明属实，只核文书不涉医学操作
theorem leaveAndExceptions (leave elsewhereVoid bothProofs signed mitigated : Bool) :
    let alternative := leave = true ∨ bothProofs = true ∨ (signed = true ∧ mitigated = true)
    let erased := elsewhereVoid = true ∨ alternative
    erased ∧ ¬alternative ↔ leave = false ∧ elsewhereVoid = true ∧ bothProofs = false ∧ (signed = false ∨ mitigated = false) := by
  dsimp only
  grind

--@ 90 92 94 | 有无症状均在识别目的内，排除完全远程、休假和州提供的临时人员，另一人适用无效不使其余在场者脱离列举 | 州医院工作人员，其他入项条件据实，固定同条针对他人适用无效，限存档规则名单，不论实施时间表
theorem purposeVsExclusion (person affected : Nat) (asym symptomatic remote leave temporary : Bool) :
    let purpose := asym = true ∨ symptomatic = true
    let listed := person≠affected ∧ remote = false ∧ leave = false ∧ temporary = false
    let both := purpose ∧ listed
    both ∧ symptomatic = false ↔ person≠affected ∧ remote = false ∧ leave = false ∧ temporary = false ∧ asym = true ∧ symptomatic = false := by
  dsimp only
  grind

--@ 301 303 330 331 | 透析与独立手术中心各另项无效时，互换两个正罚额，原各自合限者恰在较大罚额越过较小支付基数上限时失败 | 独立项目受款人各有漏报且收到预告，两章保留条生效，已知原方案各不超上界；不推实际处罚
theorem pairedPenaltySwap (dialysis surgery first second : Nat) (voidA voidB : Bool) :
    let original := 20*first≤3*dialysis ∧ 20*second≤3*surgery
    let swapped := 20*second≤3*dialysis ∧ 20*first≤3*surgery
    let survives := (voidA = true ∨ voidB = true) ∧ original
    survives → (¬swapped ↔ 3*min dialysis surgery<20*max first second) := by
  dsimp only
  omega

--@ 352 353 372 373 | 成人寄养和社区转衔两独立受款人，另一款无效不免通知，补齐较迟预告使双项首次都能过通知门槛的最小整数时点 | 分别依法定报告制度未提交必要资料，同一采购单位同日拟处，各金额均合限，仅论预告先后，非法律强制留满一天
theorem dualAdvance (first second act : Nat) (voidFoster voidMfp : Bool) :
    let both := first<act ∧ second<act
    let priorDay := first<act-1 ∧ second<act-1
    let waived := (voidFoster = true ∨ first<act-1) ∧ (voidMfp = true ∨ second<act-1)
    both ∧ ¬priorDay ∧ waived ↔ act=max first second+1 ∧ (first<second ∨ voidFoster = true) ∧ (second<first ∨ voidMfp = true) := by
  dsimp only
  cases voidFoster <;> cases voidMfp <;> simp <;> omega

end MA.Rights70
#print axioms MA.Rights70.pairedProtection
#print axioms MA.Rights70.unchangedHearing
#print axioms MA.Rights70.recordSeverance
#print axioms MA.Rights70.hiwayBoundary
#print axioms MA.Rights70.complexTiming
#print axioms MA.Rights70.ombudsmanDuty
#print axioms MA.Rights70.assistantRate
#print axioms MA.Rights70.componentLimit
#print axioms MA.Rights70.independentService
#print axioms MA.Rights70.deliveryCeiling
#print axioms MA.Rights70.guidanceChannels
#print axioms MA.Rights70.acrossBorder
#print axioms MA.Rights70.rateTransition
#print axioms MA.Rights70.payeeAllocation
#print axioms MA.Rights70.panelBranches
#print axioms MA.Rights70.sameVisit
#print axioms MA.Rights70.annualLimit
#print axioms MA.Rights70.oralException
#print axioms MA.Rights70.medicalLeave
#print axioms MA.Rights70.individualReview
#print axioms MA.Rights70.reportingSources
#print axioms MA.Rights70.habilitationTwoCodes
#print axioms MA.Rights70.analysisReporting
#print axioms MA.Rights70.employmentWindow
#print axioms MA.Rights70.employmentCertification
#print axioms MA.Rights70.youthServices
#print axioms MA.Rights70.youthRecords
#print axioms MA.Rights70.dayElderRequests
#print axioms MA.Rights70.housingSupport
#print axioms MA.Rights70.outreachExposure
#print axioms MA.Rights70.independentLiving
#print axioms MA.Rights70.domesticProvider
#print axioms MA.Rights70.filingExceptions
#print axioms MA.Rights70.dayCareCaps
#print axioms MA.Rights70.birthNotice
#print axioms MA.Rights70.rehabilitationBudget
#print axioms MA.Rights70.homeNursingDiscrete
#print axioms MA.Rights70.workforceCalendar
#print axioms MA.Rights70.taxpayerAppeal
#print axioms MA.Rights70.receivedOrDetermined
#print axioms MA.Rights70.voteAndIssue
#print axioms MA.Rights70.suspendedClock
#print axioms MA.Rights70.boardConsumers
#print axioms MA.Rights70.decidingMajority
#print axioms MA.Rights70.reviewVersusRelease
#print axioms MA.Rights70.habitualThreshold
#print axioms MA.Rights70.offenseDate
#print axioms MA.Rights70.compactRule
#print axioms MA.Rights70.unemploymentRedundancy
#print axioms MA.Rights70.fullTimeOverlay
#print axioms MA.Rights70.strictGuidance
#print axioms MA.Rights70.creditLifecycle
#print axioms MA.Rights70.veteranScreening
#print axioms MA.Rights70.applicationRight
#print axioms MA.Rights70.applicantNotice
#print axioms MA.Rights70.proofOfResidence
#print axioms MA.Rights70.facilityCompletion
#print axioms MA.Rights70.ageScopes
#print axioms MA.Rights70.identityProof
#print axioms MA.Rights70.seniorApplication
#print axioms MA.Rights70.adultResidence
#print axioms MA.Rights70.carePlusScope
#print axioms MA.Rights70.optionalEnrollment
#print axioms MA.Rights70.seniorChoices
#print axioms MA.Rights70.legacyMembership
#print axioms MA.Rights70.volunteerReview
#print axioms MA.Rights70.interpreterSystem
#print axioms MA.Rights70.researchAuthority
#print axioms MA.Rights70.vendorBoundaries
#print axioms MA.Rights70.queryTiming
#print axioms MA.Rights70.disabilityEquality
#print axioms MA.Rights70.invalidGround
#print axioms MA.Rights70.annualRecipients
#print axioms MA.Rights70.agreementReach
#print axioms MA.Rights70.objectionRoutes
#print axioms MA.Rights70.delayTracks
#print axioms MA.Rights70.advisorySize
#print axioms MA.Rights70.disclosureGate
#print axioms MA.Rights70.screeningAction
#print axioms MA.Rights70.emergencyPetition
#print axioms MA.Rights70.assessmentPortfolio
#print axioms MA.Rights70.laggedAssessment
#print axioms MA.Rights70.adolescentFacility
#print axioms MA.Rights70.minorProxy
#print axioms MA.Rights70.supplementOption
#print axioms MA.Rights70.mixedSnap
#print axioms MA.Rights70.vocationalScope
#print axioms MA.Rights70.youthCommitment
#print axioms MA.Rights70.areaRecords
#print axioms MA.Rights70.sentenceVote
#print axioms MA.Rights70.respitePower
#print axioms MA.Rights70.targetNotRate
#print axioms MA.Rights70.mediationClock
#print axioms MA.Rights70.integrationPlan
#print axioms MA.Rights70.historicalPremium
#print axioms MA.Rights70.sourceAndDisposition
#print axioms MA.Rights70.feeChoice
#print axioms MA.Rights70.deviceFloor
#print axioms MA.Rights70.distinctHomes
#print axioms MA.Rights70.leaveAndExceptions
#print axioms MA.Rights70.purposeVsExclusion
#print axioms MA.Rights70.pairedPenaltySwap
#print axioms MA.Rights70.dualAdvance
