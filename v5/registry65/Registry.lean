import Std
namespace MA.Registry65

--@ 17134 17140 17141 | 字号不足、有合法特许可过字号门槛，足字号无需副本 | 固定非官方标准纸张和格式，输入主任仅准字号例外
theorem officialWaiver (font : Nat) (directorAllowed conforms copyIncluded : Bool) :
    let forms := 10 ≤ font ∨ (directorAllowed = true ∧ conforms = true)
    (forms ∧ ¬(10 ≤ font ∧ copyIncluded = true) ↔ (font < 10 ∧ directorAllowed = true ∧ conforms = true) ∨ (10 ≤ font ∧ copyIncluded = false)) := by
  dsimp only
  grind

--@ 17136 17142 17143 | 标明邮件类型仍不能以误投日为受理，转交开封迟延会跨越截止点 | 固定误投后在正确处分日开封，设开封不早于转到
theorem misrouteMail (wrong right opened limit : Nat) (marked : Bool) :
    wrong < right → right ≤ opened → ((marked = true ∧ wrong ≤ limit ∧ ¬opened ≤ limit) ↔ marked = true ∧ wrong ≤ limit ∧ (limit < right ∨ (right ≤ limit ∧ limit < opened))) := by
  grind

--@ 17137 17138 17142 | 非假日工作日十六时至十七时仍在查询时段而不在现场申报时段，电子须授权且未中断 | 普通邮件咨询非申报，线上另指网站授权传输；避开整点
theorem submissionWindow (minute : Nat) (webAuthorized interruption inquiryEmailOnly : Bool) :
    960 < minute → minute < 1020 → let searchTime := 525 ≤ minute ∧ minute < 1020
    let counter := 525 ≤ minute ∧ minute < 960
    searchTime ∧ ¬counter ∧ ((counter ∨ (webAuthorized = true ∧ interruption = false ∧ inquiryEmailOnly = false)) ↔ webAuthorized = true ∧ interruption = false ∧ inquiryEmailOnly = false) := by
  dsimp only
  grind

--@ 17145 | 信赖且受损者与其他人更正效果分叉恰在原生效至更正备案之间 | 固定非实质错字、更正获准，信赖不另设善意门槛
theorem retroCorrect (original filed now : Nat) (relies harmed : Bool) :
    original ≤ filed → let actual := if relies = true ∧ harmed = true then filed else original
    (original ≤ now ∧ ¬actual ≤ now ↔ relies = true ∧ harmed = true ∧ original ≤ now ∧ now < filed) := by
  dsimp only
  grind

--@ 17146 | 电子及传真付卡在申报与确认间不能视为已交费 | 已选合格卡并给全资料，只问必要确认
theorem cardAuthorization (sent confirmed now : Nat) (web fax : Bool) :
    sent ≤ confirmed → ((web = true ∨ fax = true) ∧ sent ≤ now ∧ ¬confirmed ≤ now ↔ sent ≤ now ∧ now < confirmed ∧ (web = true ∨ fax = true)) := by
  grind

--@ 17148 | 以周数与附图月数比较分项和年费总额，分项临界各四十八周及八月 | 固定已获完整数据权限，不推按周购买恰好可配任意月份
theorem extractRate (weeks months : Nat) :
    (100*weeks + 150*months < 4800+1200 ↔ 2*weeks+3*months < 120) ∧ (100*weeks = 4800 ↔ weeks = 48) ∧ (150*months = 1200 ↔ months = 8) := by
  omega


--@ 17150 17190 | 记录存放地变更在电子年报两清单中首次独立超出后三项，混含同变时也有差异 | 只比较各项均获明列支持，与是否禁止未列项目分开
theorem recordsMoved (electronic records otherListed outsideBoth : Bool) :
    let broad := electronic = true ∧ (records = true ∨ otherListed = true) ∧ outsideBoth = false
    let narrow := electronic = true ∧ otherListed = true ∧ outsideBoth = false ∧ records = false
    (broad ∧ ¬narrow ↔ electronic = true ∧ records = true ∧ outsideBoth = false) ∧ (narrow → broad) := by
  dsimp only
  grind

--@ 17152 17147 | 仅保留名称者书面异议也有期限资格，周日第九十日至周一仍可收件 | 固定周一提交改名文件，周末闭门，下周一开门，实名相同或易混淆
theorem protestAfterWeekend (received : Nat) (qualified reservedName written sameName confusion : Bool) :
    (0 < received ∧ received ≤ 91 ∧ (qualified = true ∨ reservedName = true) ∧ written = true ∧ (sameName = true ∨ confusion = true) ∧ ¬(received ≤ 90 ∧ qualified = true) ↔ 0 < received ∧ received ≤ 91 ∧ written = true ∧ (sameName = true ∨ confusion = true) ∧ ((qualified = false ∧ reservedName = true) ∨ (90 < received ∧ qualified = true))) := by
  grind

--@ 17153 17154 17155 | 仅迁址并维持同一代理时两申报路径的额外分叉是代理申报的书面通知 | 固定合资格、双方签署、地址同一声明已备，比较可用实址及通知；另测换人
theorem registeredOffice (street identical newAgent consents notified : Bool) :
    let co := street = true ∧ identical = true ∧ (newAgent = true → consents = true)
    let agent := street = true ∧ identical = true ∧ newAgent = false ∧ notified = true
    (co ∧ ¬agent ↔ street = true ∧ identical = true ∧ ((newAgent = true ∧ consents = true) ∨ (newAgent = false ∧ notified = false))) := by
  dsimp only
  grind

--@ 17156 17153 | 第三十一日起辞任留下代理空档，办公址一并停用时两项缺口截止点取较迟 | 固定原辞任声明已提交，原办公址停用，替换各日即生效
theorem agentGap (day newOffice newAgent : Nat) :
    ((31 ≤ day ∧ (day < newOffice ∨ day < newAgent)) ↔ 31 ≤ day ∧ day < max newOffice newAgent) ∧ ((31 ≤ day ∧ day < newOffice ∧ day < newAgent) ↔ 31 ≤ day ∧ day < min newOffice newAgent) := by
  omega

--@ 17157 17161 17164 | 境外营利迁入与非营利转入均要近期证明，其他实体仅登记类在此需证，差集含逾期和缺翻译 | 固定同龄有效原件、仅翻译分支及证明触发，非三身份兼有
theorem certificatePath (businessAge nonprofitAge otherAge : Nat) (foreignLanguage sworn filingEntity : Bool) :
    let lang := (foreignLanguage = false ∨ sworn = true)
    let both := businessAge ≤ 90 ∧ lang ∧ nonprofitAge ≤ 90
    let other := filingEntity = true → otherAge ≤ 90 ∧ lang
    (both ↔ max businessAge nonprofitAge ≤ 90 ∧ lang) ∧ (other ∧ ¬both ∧ otherAge = businessAge ∧ nonprofitAge = businessAge ↔ filingEntity = false ∧ (90 < businessAge ∨ (foreignLanguage = true ∧ sworn = false)) ∧ otherAge = businessAge ∧ nonprofitAge = businessAge) := by
  dsimp only
  have aux : max businessAge nonprofitAge ≤ 90 ↔ businessAge ≤ 90 ∧ nonprofitAge ≤ 90 := by omega
  simp only [aux];grind

--@ 17158 17160 17165 | 迁出、转境外非营利同需指定送达，转不备案实体还需执行办公址 | 比较三种不同转换文书局部字段，同一有无指定假设
theorem outboundService (delay : Nat) (appointment nonfiling addressShown : Bool) :
    let surrender := appointment = true ∧ delay ≤ 90
    let nonprofit := delay ≤ 90 ∧ appointment = true
    let entity := appointment = true ∧ delay ≤ 90 ∧ (nonfiling = true → addressShown = true)
    (surrender ∧ nonprofit ∧ ¬entity ↔ appointment = true ∧ delay ≤ 90 ∧ nonfiling = true ∧ addressShown = false) := by
  dsimp only
  grind



--@ 17159 17162 17166 | 两条州内转制路线年报齐备判据与办事说明有差异，恰在不逾六个月、仅一期增发、未交当期、至少一条其余手续齐备 | 固定十年完整、当前财年未终结、整月对应日，两路径材料条件独立
theorem dualConversion (months : Nat) (nonprofitPlan otherDocs issuedNow issuedPrior currentFiled : Bool) :
    let reg := months ≤ 6 ∧ issuedNow = false ∨ currentFiled = true
    let guide := months ≤ 6 ∧ issuedPrior = false ∨ currentFiled = true
    ((¬ ((nonprofitPlan = true ∧ reg ↔ nonprofitPlan = true ∧ guide) ∧ (otherDocs = true ∧ reg ↔ otherDocs = true ∧ guide))) ↔ (nonprofitPlan = true ∨ otherDocs = true) ∧ months ≤ 6 ∧ currentFiled = false ∧ (issuedNow ≠ issuedPrior)) := by
  dsimp only
  grind

--@ 17163 17168 17149 | 增列第八项作为统一门槛只会误拦缺该项的重述，转入本州公司与初设本须填写 | 固定其他实体转入、重述含修订合并证明、各路径其他要件外给
theorem conversionRestatement (baseOrganization conversionBase consolidation supplemental : Bool) :
    let initial := baseOrganization = true ∧ supplemental = true
    let inbound := conversionBase = true ∧ supplemental = true
    let restated := consolidation = true
    ((initial ↔ initial ∧ supplemental = true) ∧ (inbound ↔ inbound ∧ supplemental = true) ∧ (restated ↔ restated ∧ supplemental = true)) ↔ consolidation = false ∨ supplemental = true := by
  dsimp only
  grind

--@ 17166 17169 17170 | 转制、境内吸收、跨境吸收三路当期年报触发向量，前六个月合并两项必须相同，转制可独立选择 | 固定同数据模拟三种非存续或转制申报，仅未完年度的附加门槛
theorem mergerContrast (months : Nat) (partialIssue priorIssue domesticTarget crossTarget : Bool) :
    let conv := 6 < months ∨ partialIssue = true
    let home := priorIssue = true ∨ 6 < months
    let cross := 6 < months ∨ priorIssue = true
    (6 < months → conv ∧ home ∧ cross) ∧ (months ≤ 6 → ((conv ↔ partialIssue = true) ∧ (home ↔ domesticTarget = true) ∧ (cross ↔ crossTarget = true) ↔ priorIssue = domesticTarget ∧ domesticTarget = crossTarget)) := by
  dsimp only
  grind

--@ 17167 | 换股或已发行股重分类撤销等修订的实施说明可置于正文，另附要求会误拦 | 正文已交、其余事项满足
theorem amendmentAction (exchange recast canceled inText separateDetail : Bool) :
    let effect := exchange = true ∨ recast = true ∨ canceled = true
    ((effect → inText = true ∨ separateDetail = true) ∧ ¬(effect → separateDetail = true) ↔ effect ∧ inText = true ∧ separateDetail = false) := by
  dsimp only
  grind

--@ 17171 17172 | 境内收购单一类别全部股权在跨境时多出境外管辖地与授权说明 | 输入一类正数、境内公司同等已批准或无需批准，境内对手另无其他实体
theorem shareExchange (total acquired : Nat) (consents exempt jurisdiction authority : Bool) :
    0 < total → let domestic := acquired = total ∧ (consents = true ∨ exempt = true)
    let foreignRoute := domestic ∧ jurisdiction = true ∧ authority = true
    (domestic ∧ ¬foreignRoute ↔ acquired = total ∧ (consents = true ∨ exempt = true) ∧ (jurisdiction = false ∨ authority = false)) := by
  dsimp only
  grind

--@ 17173 17175 | 早期解散以未发行或未营业为门槛，但已发行另需净资产分配，当期报表于超过半年或本期增发时需要 | 已多数授权、无债、应交旧报齐备，未完财年整月点
theorem earlyDissolution (months : Nat) (issued operating distributed extra filed : Bool) :
    (extra = true → issued = true) → (((issued = false ∨ operating = false) ∧ (issued = true → distributed = true) ∧ (6 < months ∨ extra = true → filed = true)) ↔ (issued = false ∧ (months ≤ 6 ∨ filed = true)) ∨ (issued = true ∧ operating = false ∧ distributed = true ∧ ((months ≤ 6 ∧ extra = false) ∨ filed = true))) := by
  grind

--@ 17174 | 解散投票报告总票数外可择完整赞否数或无争议赞成数加足额声明，分组另须逐组报 | 固定股东批准，完整数包含总有权票数
theorem dissolutionVotes (bothCounts undisputed sufficient groups detailed : Bool) :
    let tally := bothCounts = true ∨ (undisputed = true ∧ sufficient = true)
    (tally ∧ (groups = true → detailed = true) ∧ ¬(bothCounts = true ∧ (groups = true → detailed = true)) ↔ bothCounts = false ∧ undisputed = true ∧ sufficient = true ∧ (groups = false ∨ detailed = true)) := by
  dsimp only
  grind

--@ 17176 17179 | 清算中名称保留六十天届满与撤回解散一百二十天的窗口错开，预约起点推迟可能反转 | 固定生效日为零，名称后获准缴费，未延长、期末均开门，无自动复名含义
theorem reserveRevoke (start now : Nat) :
    start < now → ((now ≤ 120 ∧ start+60 < now → start < 60) ∧ (120 < now ∧ now ≤ start+60 → 60 < start) ∧ (start+60=120 ↔ start=60)) := by
  omega


--@ 17177 17178 17187 17188 | 同类漏交年报后未补救时，两类程序届满条件仅在本州不活跃公共利益分支且未满两年有别 | 仅就可启动且假定启动者同日有效通知，单一事由，补正或合理证明都算救济
theorem pairedRevocation (years cureDay rebuttalDay : Nat) (inactive publicInterest : Bool) :
    let domestic := 2 ≤ years ∨ (inactive = true ∧ publicInterest = true)
    let foreignGate := 2 ≤ years
    let persists := 90 < cureDay ∧ 90 < rebuttalDay
    ((domestic ∧ persists) ∧ ¬(foreignGate ∧ persists) ↔ inactive = true ∧ publicInterest = true ∧ years < 2 ∧ 90 < min cureDay rebuttalDay) := by
  dsimp only
  have aux : 90 < min cureDay rebuttalDay ↔ 90 < cureDay ∧ 90 < rebuttalDay := by omega
  simp only [aux]
  grind

--@ 17180 17189 | 本州可附证明或申请，外州条文明定申请，采用申请后六个月未获证明并选择撤销仍有七天间隔 | 仅按两款列示，整月点、已发撤销通知、七日末开门，非自动撤销
theorem taxCertificate (months days : Nat) (certAttached request noReceipt elected : Bool) :
    ((certAttached = true ∨ request = true) ∧ request = false ↔ certAttached = true ∧ request = false) ∧ ((request = true ∧ 6 < months ∧ noReceipt = true ∧ elected = true ∧ ¬7 ≤ days) ↔ request = true ∧ noReceipt = true ∧ elected = true ∧ 7 ≤ months ∧ days ≤ 6) := by
  grind

--@ 17181 17182 | 同一外州公司按十日初登且九十日内原证有效，后续更名或改属地不能只交超龄证明 | 假定首证与变更证分别出具，均为英语，变更项另有备案义务
theorem registrationFirstChange (sinceBusiness initialAge amendmentAge : Nat) (nameChange jurisdictionChange : Bool) :
    let first := sinceBusiness ≤ 10 ∧ initialAge ≤ 90
    let later := nameChange = true ∨ jurisdictionChange = true → amendmentAge ≤ 90
    (first ∧ ¬later ↔ first ∧ (nameChange = true ∨ jurisdictionChange = true) ∧ 90 < amendmentAge) := by
  dsimp only
  grind

--@ 17183 | 原名申请凭书面同意或终审判决，替代名需两件，可能仅一途文件齐备 | 另无合并重组资产承继，原名冲突，申请不等于准许
theorem unavailableName (consent judgment resolution cityCopy : Bool) :
    ((consent = true ∨ judgment = true) ∧ ¬(resolution = true ∧ cityCopy = true) ∨ ((resolution = true ∧ cityCopy = true) ∧ ¬(consent = true ∨ judgment = true))) ↔ ((consent = true ∨ judgment = true) ∧ (resolution = false ∨ cityCopy = false)) ∨ (resolution = true ∧ cityCopy = true ∧ consent = false ∧ judgment = false) := by
  grind

--@ 17184 17185 17186 | 普通退出的当期年报门槛与转非备案强制退出相同，转登记型外州实体的费用超退出费恰在登记费为正 | 固定旧年报全，既已申请；转登记情形只比较费用，非推定必须转
theorem exitCost (months withdrawal registration : Nat) (issued filed nonfiling transferChosen : Bool) :
    let ordinary := (6 < months ∨ issued = true) → filed = true
    let requiredExit := nonfiling = true ∧ ((6 < months ∨ issued = true) → filed = true)
    (requiredExit ↔ nonfiling = true ∧ ordinary) ∧ (transferChosen = true ∧ nonfiling = false ∧ withdrawal < withdrawal+registration ↔ transferChosen = true ∧ nonfiling = false ∧ 0 < registration) := by
  dsimp only
  grind


--@ 17091 17092 17099 | 相同签字与费用审查条件下登记过半而撤回不达三分之二的可行区间 | 比较相同规模两阶段赞成数，费用均另付，签名人不是票数分母
theorem majorityLlp (partners votes signatures : Nat) (compliance regFee exitFee : Bool) :
    0 < partners → votes ≤ partners → compliance = true → regFee = true → exitFee = true → let filed := 0 < signatures ∧ compliance = true
    ((filed ∧ regFee = true ∧ partners < 2*votes) ∧ ¬(filed ∧ exitFee = true ∧ 2*partners ≤ 3*votes) ↔ 0 < signatures ∧ partners < 2*votes ∧ 3*votes < 2*partners) := by
  dsimp only
  grind

--@ 17093 17094 17097 | 境外专业合伙较本地多出强制本地代理，不能替代保险合规声明及执照证明 | 本地代理限自然人，固定其他执照及专业资料
theorem foreignProfessional (insurance licenses residence business listed : Bool) :
    let localDocs := insurance = true ∧ licenses = true
    let foreignDocs := localDocs ∧ residence = true ∧ business = true ∧ listed = true
    ((localDocs ∧ ¬foreignDocs) ↔ insurance = true ∧ licenses = true ∧ (residence = false ∨ business = false ∨ listed = false)) := by
  dsimp only
  grind

--@ 17095 17102 | 初留后同花三十元，仅续期与仅转让保留时长不同 | 固定名称可用，续期书面、转让已通知，不重置起算
theorem reservedLlp (day : Nat) (extended transferred : Bool) :
    let fee := 15 + (if extended = true then 15 else 0) + (if transferred = true then 15 else 0)
    (fee=30 ↔ extended ≠ transferred) ∧ (fee=30 → 30<day → day≤60 → ((day ≤ 30 + (if extended = true then 30 else 0)) ↔ extended = true)) := by
  dsimp only
  grind

--@ 17096 17097 | 合伙迁址变更与撤代理的相同签署人不能消除两套字段差异，撤代理的继任资料限境外 | 固定本州迁址和另一境外撤任独立比较，旧代理名址日期已列
theorem moveAndRemove (signatures : Nat) (newStreet successorAgent : Bool) :
    ((0<signatures ∧ newStreet = true) ∧ ¬(0<signatures ∧ successorAgent = true) ↔ 0<signatures ∧ newStreet = true ∧ successorAgent = false) ∧ ((0<signatures ∧ successorAgent = true) → 0<signatures) := by
  grind

--@ 17100 17101 17102 | 即使付二十五元良好状态证明费，缺年报或费仍只满足登记证明的身份条件 | 固定已合法登记且另缴登记证明费，身份只问未撤回或撤销
theorem standingVsRegistration (paid : Nat) (withdrawn revoked reports fees : Bool) :
    let alive := withdrawn = false ∧ revoked = false
    let good := alive ∧ reports = true ∧ fees = true ∧ paid=25
    (alive ∧ paid=25 ∧ ¬good ↔ withdrawn = false ∧ revoked = false ∧ paid=25 ∧ (reports = false ∨ fees = false)) := by
  dsimp only
  grind

--@ 17103 17133 17108 17107 | 合伙和有限责任公司记录均可在查询室常规时段查阅，申报室关后仍有查阅时间，普通电邮不提供公司查询 | 固定同一司实体查询室、两档记录有一可查、工作日，时间避开整点
theorem recordHours (minute : Nat) (llpRecord companyRecord emailOnly : Bool) :
    let business := 525 ≤ minute ∧ minute < 1020
    let inRoom := business ∧ (llpRecord = true ∨ companyRecord = true) ∧ emailOnly = false
    (inRoom ∧ ¬(525 ≤ minute ∧ minute < 960) ↔ (llpRecord = true ∨ companyRecord = true) ∧ emailOnly = false ∧ 960 ≤ minute ∧ minute < 1020) := by
  dsimp only
  grind

--@ 17105 17109 | 境外实体任纯跨州业务本州公司经理的登记例外需章程声明并可免费查证或附证明，另一管理链例外另论 | 固定他州组织，非法院管理或第二类管理链
theorem managerDispensation (formedElsewhere outsideOnly inCertificate verifiable furnished : Bool) :
    let exception := outsideOnly = true ∧ inCertificate = true ∧ (verifiable = true ∨ furnished = true)
    ((formedElsewhere = true ∧ ¬exception) ↔ formedElsewhere = true ∧ (outsideOnly = false ∨ inCertificate = false ∨ (verifiable = false ∧ furnished = false))) := by
  dsimp only
  grind

--@ 17104 17110 | 制订新格式的批准与个案破例分别受州务卿批准、上位法一致性约束，个案合格不保证格式变更获准 | 设主任拟改字号且符必要授权，另准合规个案，非实际豁免
theorem formAndException (points : Nat) (secretary individual consistent : Bool) :
    let satisfies := 10 ≤ points ∨ (individual = true ∧ consistent = true)
    (satisfies ∧ ¬(10 ≤ points ∨ secretary = true) ↔ points < 10 ∧ individual = true ∧ consistent = true ∧ secretary = false) := by
  dsimp only
  grind

--@ 17106 17112 17111 17113 | 转寄误投文件在主管司收到后至批准前仍未生效，附复本也需回邮信封才有寄回条件 | 固定邮政、重投正确地址，排除延期；申请要求寄回不是承诺寄达
theorem duplicateEnvelope (district division approval observation : Nat) (copyAdded envelope : Bool) :
    district<division → division≤approval → ((district≤observation ∧ division≤observation ∧ ¬approval≤observation ∧ copyAdded = true ∧ ¬(copyAdded = true ∧ envelope = true)) ↔ division≤observation ∧ observation<approval ∧ copyAdded = true ∧ envelope = false) := by
  grind


--@ 17114 17121 17120 17132 | 同额其他实体费用下转入比合并多五百元设立费，投件与延期设立之间经实质符合仍须等待 | 固定须另附设立证的一件转换、合并中的既存存续者，不询算其他实体费用
theorem businessCombination (otherFee budget filed effective today : Nat) (substantial : Bool) :
    filed≤effective → ((100+otherFee ≤ budget ∧ ¬100+otherFee+500 ≤ budget ↔ 100+otherFee≤budget ∧ budget<600+otherFee) ∧ ((filed≤today ∧ substantial = true) ∧ ¬(effective≤today ∧ substantial = true) ↔ substantial = true ∧ filed≤today ∧ today<effective)) := by
  grind

--@ 17115 17095 | 两类组织初次预留日均列价一样，实际可用期在第三十一至六十日分岔 | 固定从同一零日已获准计，排延期，不读取延展天数的抽取异文
theorem nameAvailability (elapsed : Nat) :
    (15*60=30*30) ∧ ((0<elapsed ∧ elapsed≤60 ∧ ¬(0<elapsed ∧ elapsed≤30)) ↔ 31≤elapsed ∧ elapsed≤60) := by
  omega

--@ 17116 17118 17130 17131 | 独立修订证零件而年报已改普通事项时，外州公司登记证明可列零修订证；代理变更另办 | 对照本州与外州代理改址均走专证；计数只含两类普通事项，明指修改且及时
theorem certificateHistory (standalone annual : Nat) (agentChange agentForm specified : Bool) :
    let channel := (agentChange = true → agentForm = true) ∧ (0<annual → specified = true)
    ((channel ∧ standalone=0 ∧ 0<standalone+annual) ↔ (agentChange = true → agentForm = true) ∧ specified = true ∧ standalone=0 ∧ 0<annual) := by
  dsimp only
  grind

--@ 17118 17119 | 首设经理或变更签字人需修订，同时重述须带修订称谓，迟延时原证仍延续至指定日 | 仅两类事实，合规办理、无其他事项
theorem restatement (filed designated now : Nat) (firstManager signatories : Bool) :
    filed ≤ designated → (((firstManager = true ∨ signatories = true) ∧ filed≤now ∧ ¬designated≤now) ↔ (firstManager = true ∨ signatories = true) ∧ filed≤now ∧ now<designated ∧ filed<designated) := by
  grind

--@ 17122 17129 | 无成员或解散并清算完即有注销触发，外州在同样报告费用条件外需完税或安排声明 | 固定参与经营的外州公司，假设法定时机满足，分开报告与费用实缴
theorem windingUp (members : Nat) (dissolved woundUp reports fees taxStatement : Bool) :
    let home := (members=0 ∨ (dissolved = true ∧ woundUp = true)) ∧ reports = true ∧ fees = true
    let foreignCancel := home ∧ taxStatement = true
    (home ∧ ¬foreignCancel ↔ reports = true ∧ fees = true ∧ taxStatement = false ∧ (members=0 ∨ (0<members ∧ dissolved = true ∧ woundUp = true))) := by
  dsimp only
  grind

--@ 17123 17127 | 少于两年未报、主管均认定公益，但未认定不活跃时，外州启动条款更宽；本州六十日代理失约仅供裁量 | 假设无其他不活跃判断、初次代理通知时点确定、届期不展
theorem agentPresumption (missedYears days : Nat) (agentMissing exercised interest : Bool) :
    let inactive := agentMissing = true ∧ 60<days ∧ exercised = true
    let domestic := 2≤missedYears ∨ (inactive ∧ interest = true)
    let outside := 2≤missedYears ∨ interest = true
    (outside ∧ ¬domestic ↔ missedYears<2 ∧ interest = true ∧ (agentMissing = false ∨ days≤60 ∨ exercised = false)) := by
  dsimp only
  grind

--@ 17124 17128 | 名称合规或同时更名、撤销理由原无或消除时，本州材料门槛与外州额外证明的差别在证龄 | 其余材料同，外州原件合格免翻译，非自动批准
theorem restoreApplications (age : Nat) (nameOK sameTime noGround eliminated : Bool) :
    let gate := (nameOK = true ∨ sameTime = true) ∧ (noGround = true ∨ eliminated = true)
    (gate ∧ ¬(gate ∧ age≤90) ↔ (nameOK = true ∨ sameTime = true) ∧ (noGround = true ∨ eliminated = true) ∧ 91≤age) := by
  dsimp only
  grind

--@ 17125 17126 | 外州组织证副本可代载的信息仍可能原始虚假或后续失准而需迅速更正 | 只考察单一栏，已认证副本，翻译在需要时须宣誓，未把迅速换算天数
theorem substitutedFacts (listed translationNeeded translated initiallyFalse laterInaccurate : Bool) :
    let substitute := listed = true ∧ (translationNeeded = true → translated = true)
    (substitute ∧ (initiallyFalse = true ∨ laterInaccurate = true) ∧ initiallyFalse = false ↔ listed = true ∧ (translationNeeded = false ∨ translated = true) ∧ initiallyFalse = false ∧ laterInaccurate = true) := by
  dsimp only
  grind


--@ 17265 17268 | 输送公用企业即便木材矿物或不动产附着物专门备案也回州务卿路径，抵押记录处不采用该规章 | 固定一个待选机关角色，附着物是专门登记
theorem officeAssignment (mortgageOffice timber minerals fixture utility : Bool) :
    let unusual := timber = true ∨ minerals = true ∨ fixture = true
    let office := mortgageOffice = false ∧ (utility = true ∨ ¬unusual)
    (office ∧ unusual ↔ mortgageOffice = false ∧ utility = true ∧ unusual) := by
  dsimp only
  grind

--@ 17269 17270 17277 | 工作日办公时间内同到、同获接纳时，电子与邮递记时差恰自接纳晚于当日关门出现 | 传输成功、两连续工作日、合规不拒、已按日提取不等于接纳，分钟自当日零点计
theorem deliveryCutoff (delivery accepted : Nat) :
    525≤delivery → delivery<1020 → delivery≤accepted → let online := min accepted 1020
    let post := min accepted 2460
    ((online < post ↔ 1020<accepted) ∧ (post ≤ online+1440)) := by
  dsimp only
  omega

--@ 17271 17300 17301 | 授权或指定格式均可，传真另需官网封页；显示图像隐去社保号有裁量 | 固定其他条件、已收足费且资料含号，裁量同值；不把遮盖当拒收
theorem paperVsFax (statutory prescribed cover redact : Bool) :
    let paper := statutory = true ∨ prescribed = true
    let fax := paper ∧ cover = true
    ((paper ∧ redact = true) ∧ ¬(fax ∧ redact = true) ↔ (statutory = true ∨ prescribed = true) ∧ redact = true ∧ cover = false) ∧ ((paper ∧ ¬fax) ↔ paper ∧ cover = false) := by
  dsimp only
  grind

--@ 17272 17273 17274 17279 | 一至二债务人二十元、每多一人加二十，足额可收支票而不足退回，超额不退且不单拒 | 固定纸质、合格银行及支付确认，其他形式正确
theorem feePartitions (debtors paid : Nat) :
    1≤debtors → let cost := 20 + 20*(debtors-2)
    ((paid<cost ↔ paid<20 ∨ paid+20 < 20*debtors) ∧ (cost≤paid ∧ paid≠cost ↔ 20<paid ∧ 20*debtors<paid+20)) := by
  dsimp only
  omega

--@ 17275 17148 | 两库散件可取PDF，批量光盘起点相差一百八十九天 | 规章列示渠道，2001年一月一日记第一天
theorem bulkRecords (ordinal : Nat) :
    1≤ordinal → ordinal≤365 → ((31+19≤ordinal ∧ ¬(31+28+31+30+31+30+31+27≤ordinal) ↔ 50≤ordinal ∧ ordinal<239) ∧ 239-50=189) := by
  omega

--@ 17276 17302 17303 | 无纸备案授权不免XML协议与测试，取得专门授权后仍需传达和缴费 | 固定已书面申请、满足即授权，停权输入已由不兼容裁量作出，不纳普通门户
theorem xmlAccess (agreement tested suspended received paid : Bool) :
    let authorized := agreement = true ∧ tested = true ∧ suspended = false
    let tender := authorized ∧ received = true ∧ paid = true
    (received = true ∧ paid = true ∧ ¬tender ↔ received = true ∧ paid = true ∧ (agreement = false ∨ tested = false ∨ suspended = true)) ∧ (authorized ∧ ¬tender ↔ authorized ∧ (received = false ∨ paid = false)) := by
  dsimp only
  grind

--@ 17278 17290 17291 | 多人时分别仅索引可辨的姓名地址对，双方都需部分未录通知恰在各侧至少一对可辨及至少一对缺失 | 两侧均多名，身份类别清楚，不判整件效力
theorem partialIndex (debtors readableDebtors creditors readableCreditors : Nat) :
    1<readableDebtors+1 → readableDebtors≤debtors → 0<readableCreditors → readableCreditors≤creditors → ((readableDebtors<debtors ∧ readableCreditors<creditors) ↔ (0<debtors-readableDebtors ∧ 0<creditors-readableCreditors ∧ 2≤debtors ∧ 2≤creditors)) := by
  omega

--@ 17278 17279 17282 17308 | 仅错拼或无担保描述可提示却不构成此处拒绝，欠类别或渠道不合法则不同 | 初始单债务人，固定其它要件，提示为选项
theorem optionalWarning (typed channel typo emptyDescription warning : Bool) :
    let refuse := typed = false ∨ channel = false
    let defect := typo = true ∨ emptyDescription = true
    ((defect ∧ ¬refuse ∧ warning = false) ↔ typed = true ∧ channel = true ∧ (typo = true ∨ emptyDescription = true) ∧ warning = false) ∧ (refuse ∧ warning = true → typed = false ∨ channel = false) := by
  dsimp only
  grind

--@ 17280 17281 | 拒绝通知第二个营业日内须有理由并给出拟备案时点或已有戳，受理改给带号时戳图像 | 退件和另票退款另有义务，未给受理回执设二日期限
theorem noticeDuties (businessDay : Nat) (refused reason stamped timeInNotice image : Bool) :
    let denied := businessDay≤2 ∧ reason = true ∧ (stamped = true ∨ timeInNotice = true)
    let route := (refused = true → denied) ∧ (refused = false → image = true)
    (route ∧ 2<businessDay ↔ 2<businessDay ∧ refused = false ∧ image = true) ∧ (route ∧ refused = true ∧ timeInNotice = false → reason = true ∧ stamped = true) := by
  dsimp only
  grind

--@ 17283 17265 | 错拒后更正回记原投件，填补前有偿合理信赖买受人的法定例外不会由纯登记动作判掉 | 假设足费、非拒绝法定理由且机关认可，另引§9-516(d)，只问法定例外，不裁实体优先
theorem correctionPurchaser (tender corrected purchase : Nat) (buyer givesValue reliance : Bool) :
    tender<purchase → purchase<corrected → let exception := buyer = true ∧ givesValue = true ∧ reliance = true
    ((tender≤purchase ∧ ¬corrected≤purchase ∧ ¬exception) ↔ buyer = false ∨ givesValue = false ∨ reliance = false) := by
  dsimp only
  grind


--@ 17284 17289 17311 | 同一原件关联两份后件时单靠后件流水号排序在时序相反时误排 | 固定编号时刻均互异，同初件检索键已关联，非现实编号事实
theorem sequenceCannotDate (fileOne fileTwo receiptOne receiptTwo : Nat) (sameInitial : Bool) :
    fileOne≠fileTwo → receiptOne≠receiptTwo → ((sameInitial = true ∧ ¬(fileOne<fileTwo ↔ receiptOne<receiptTwo)) ↔ sameInitial = true ∧ ((fileOne<fileTwo ∧ receiptTwo<receiptOne) ∨ (fileTwo<fileOne ∧ receiptOne<receiptTwo))) := by
  grind

--@ 17285 17286 17299 17307 | 旧四十字符同栏与新字段比较，单姓第36至40位区别消失，机构第41至175位区别新增 | 固定单一ASCII姓或机构、同长、无标点和倒排，首异位一基，问录入保留非实际搜中
theorem fieldChange (firstDiff width : Nat) :
    1≤firstDiff → firstDiff≤width → let past := firstDiff≤min 40 width
    let surname := firstDiff≤min 35 width
    let firm := firstDiff≤min 175 width
    ((past ∧ ¬surname ↔ 36≤firstDiff ∧ firstDiff≤40) ∧ (firm ∧ ¬past ↔ 41≤firstDiff ∧ firstDiff≤175) ∧ ((past↔surname) ∧ (past↔firm) ↔ firstDiff≤35 ∨ 176≤firstDiff)) := by
  dsimp only
  omega

--@ 17287 17288 17285 17286 | 同一长度的遗产被继承人名与未命名信托设立人字段，不同截取长度只在组织设立人且逾二十五字符 | 固定个人只比名字段、机构比整名，信托附注另列
theorem unnamedTrust (length : Nat) (organizationSettlor : Bool) :
    let estate := min length 25
    let settlor := if organizationSettlor = true then min length 175 else min length 25
    (estate<settlor ↔ organizationSettlor = true ∧ 25<length) ∧ (estate≤settlor) := by
  dsimp only
  cases organizationSettlor <;> simp <;> omega

--@ 17278 17294 17279 17304 | 普通八月三十一日届满、前第六月无同日则月末启动，二月二十九日备案第五年三月一日对应前九月一日；重复续展只延一次 | 两宗日历例，仅问首月提交，日期有效且不受渠道停办影响
theorem continuationWindow (febDay febLength sepDay copies : Nat) :
    ( febLength=28 ∨ febLength=29 ) → 0<febDay → febDay≤febLength → 0<sepDay → sepDay≤30 → let augOK := min 31 febLength ≤ febDay
    let marchOK := 1≤sepDay
    let years := if augOK ∧ 0<copies then 5 else 0
    ((augOK ↔ febDay=febLength) ∧ marchOK ∧ (years=5 ↔ febDay=febLength ∧ 0<copies) ∧ (1<copies → 5*copies>years)) := by
  dsimp only
  split <;> omega

--@ 17298 17297 17304 17294 | 仅破产通知不延年限，普通五年及标识特别三十年分支各在届满周年才进入可移除窗口，及时续展一次右移五年 | 固定非输送企业、无终止、逐整年观察、届期后无再续
theorem bankruptcyLapse (years : Nat) (special continued bankruptcy : Bool) :
    let base := if special = true then 30 else 5
    let due := base + (if continued = true then 5 else 0)
    ((due≤years ∧ ¬due+1≤years ↔ years=due) ∧ (bankruptcy = true ∧ years=6 ∧ due+1≤years ↔ bankruptcy = true ∧ years=6 ∧ special = false ∧ continued = false)) := by
  dsimp only
  grind

--@ 17295 17310 | 两担保权人最后终止加十二月与失效加十二月同时要求保留时取较晚者，六个月纸质原件门槛不等于档案终点 | 同一资料同时受两最低期限、月周年点，不推移除日
theorem terminationArchive (first second lapse elapsed : Nat) :
    let allGone := max first second
    ((elapsed<allGone+12 ∨ elapsed<lapse+12) ↔ elapsed<max (max first second) lapse+12) ∧ (elapsed=6 → elapsed<lapse+12) := by
  dsimp only
  omega

--@ 17305 17306 17309 | 债务人地址经复核录入无误仍可能源自申报错误，信息声明披露不等于修订 | 机关误录另有裁量改正及说明记录，源错误与录入错误独立
theorem mistypedAddress (submitError transcription amend disclose officerFix : Bool) :
    let remains := (submitError = true ∧ amend = false) ∨ (transcription = true ∧ officerFix = false)
    ((disclose = true ∧ transcription = false ∧ remains) ↔ disclose = true ∧ transcription = false ∧ submitError = true ∧ amend = false) ∧ (submitError = true ∧ amend = false → remains) := by
  dsimp only
  grind

--@ 17312 17313 17297 | 明示纳入失效件与常规仅未失效条款按另设可检索失效通道协调后，新增项恰为仍可调取的匹配失效件 | 固定已过届满首周年或者未失效，实务可用性外给，非实施断言
theorem archiveSearch (matchName lapsed includeInactive retrievable : Bool) :
    let ordinary := matchName = true ∧ lapsed = false
    let extended := ordinary ∨ (matchName = true ∧ lapsed = true ∧ includeInactive = true ∧ retrievable = true)
    (extended ∧ ¬ordinary ↔ matchName = true ∧ lapsed = true ∧ includeInactive = true ∧ retrievable = true) ∧ (ordinary → extended) := by
  dsimp only
  grind

--@ 17314 17272 17313 | 附加名字留空仍可匹配，认证时点内未失效件附副本超过十五页每页加一元 | 固定姓和名字齐全、附加名仅比较有无初字母和首字、已请求、三十元起
theorem searchCopies (fileTime certification pages paid : Nat) (blankMiddle initialMatch activeRecord : Bool) :
    let hits := (blankMiddle = true ∨ initialMatch = true) ∧ activeRecord = true ∧ fileTime≤certification
    let copies := hits ∧ 30+(pages-15)≤paid
    ((copies ∧ initialMatch = false) ↔ blankMiddle = true ∧ initialMatch = false ∧ activeRecord = true ∧ fileTime≤certification ∧ 30≤paid ∧ 15+pages≤paid) := by
  dsimp only
  grind


--@ 16966 17152 | 名称异议把程序规则所摘旧法三十日误套给一一三章的九十日请求，会漏第三十一至九十日 | 只对固定同一适格书面异议，末日均开门，听证是否举行另议
theorem deadlineSource (receipt : Nat) (namedActive confusing written : Bool) :
    0<receipt → let merits := namedActive = true ∧ confusing = true ∧ written = true
    ((merits ∧ receipt≤90) ∧ ¬(merits ∧ receipt≤30) ↔ merits ∧ 31≤receipt ∧ receipt≤90) := by
  dsimp only
  grind

--@ 16967 16973 | 已听审或正式诉状默许撤回复合条件会覆盖被指违法方同意；其他书状仍须另问是否停案 | 固定无异议、无听证请求、无另令、三十日期满，停案与撤回分开
theorem withdrawalConsent (heard formal everyone chargedConsent charged : Bool) :
    (everyone = true → chargedConsent = true) → let leave := heard = true ∨ formal = true → everyone = true
    let discontinueGate := charged = true → chargedConsent = true
    (leave ∧ ¬discontinueGate ↔ heard = false ∧ formal = false ∧ charged = true ∧ chargedConsent = false) := by
  dsimp only
  grind

--@ 16969 17329 | 原未加入的当事人具理由动议与非当事人裁量有别，游说失格规则另明引动议手续 | 已立案、未加入、非当事人尚未获裁量准许，比较明文必要条件
theorem interventionRight (isParty reasons motion formRule : Bool) :
    let basic := isParty = true ∧ reasons = true ∧ motion = true
    let specified := basic ∧ formRule = true
    ((basic ∧ ¬specified) ↔ isParty = true ∧ reasons = true ∧ motion = true ∧ formRule = false) ∧ (specified → basic) := by
  dsimp only
  grind

--@ 16970 16971 | 书面或庭上口头约定事实不自动替代及时请求时对专门认知事项的质疑机会 | 固定机关同意约定，依101.05(2)(a)取官方认知
theorem factsNotice (filed oralAtHearing timely contest : Bool) :
    let stip := filed = true ∨ oralAtHearing = true
    let procedure := timely = true → contest = true
    (stip ∧ ¬procedure ↔ timely = true ∧ contest = false ∧ (filed = true ∨ oralAtHearing = true)) := by
  dsimp only
  grind

--@ 16972 16966 17326 17331 | 同是提前七日通知，周一送达后公司程序次周一、失格文本次周三才达门槛 | 固定连续两周无假、机关未停、无改期、送达后起算、听证日为工作日
theorem hearingWeek (day : Nat) :
    let business := day≤4 ∨ (7≤day ∧ day≤11)
    let count := if day≤4 then day else day-2
    business → ((7≤day ∧ ¬7≤count) ↔ day=7 ∨ day=8) := by
  dsimp only
  split <;> omega

--@ 17325 17334 17328 | 失格听证旧规对立法代理人两次挂号通知分别计十四及十日，未回复的第二段不能从首次合计倒推 | 仅未回复分支，按营业日序号，法典后续程序另校
theorem twoLetters (second now : Nat) (legislative noFirst noSecond certified : Bool) :
    14<second → let trigger := legislative = true ∧ noFirst = true ∧ noSecond = true ∧ certified = true ∧ second+10<now
    ((legislative = true ∧ noFirst = true ∧ noSecond = true ∧ certified = true ∧ 24<now ∧ ¬trigger) ↔ legislative = true ∧ noFirst = true ∧ noSecond = true ∧ certified = true ∧ 24<now ∧ now≤second+10) := by
  dsimp only
  grind

--@ 17330 17332 17333 | 合并许可须共同事实或法律点，重开仍需正当原因，重复证据仍可被排除 | 固定合格动议、决定前、非特例、特权外可靠证据，非命令必须准许
theorem jointHearing (law fact cause repetitious exerciseExclusion : Bool) :
    let joined := law = true ∨ fact = true
    let surviving := joined ∧ cause = true ∧ ¬(repetitious = true ∧ exerciseExclusion = true)
    (joined ∧ ¬surviving ↔ (law = true ∨ fact = true) ∧ (cause = false ∨ (repetitious = true ∧ exerciseExclusion = true))) := by
  dsimp only
  grind


--@ 17346 17348 | 大量记录分支或存在按标识可查分支足供规章系统范围，删前者仅损非索引大量类，含犯罪记录另排 | 州务卿机关，有个人资料，范围比较不直接等同法典定义
theorem scopeIndexed (inAgency hasCori substantial byId : Bool) :
    let textScope := inAgency = true ∧ hasCori = false ∧ (substantial = true ∨ byId = true)
    let indexed := inAgency = true ∧ hasCori = false ∧ byId = true
    (textScope ∧ ¬indexed ↔ inAgency = true ∧ hasCori = false ∧ substantial = true ∧ byId = false) ∧ (indexed → textScope) := by
  dsimp only
  grind

--@ 17347 | 可影印按页计价，搜索不足一小时不能再加搜寻费，仅当非零合理额且至少一小时才超按页值 | 规章费用选项的相加演示，非核定收费或普通公开请求
theorem copySearch (pages minutes searchCents : Nat) :
    let total := 10*pages + (if 60≤minutes then searchCents else 0)
    (10*pages<total ↔ 60≤minutes ∧ 0<searchCents) ∧ (total=10*pages ↔ minutes<60 ∨ searchCents=0) := by
  dsimp only
  split <;> omega

--@ 17349 17350 17367 | 逐系统指定负责人承担异议接收，不在时该系统的数据主体可转向机构负责人 | 固定两个系统，当前诉一，未指定不等于假设已指定人临时缺席
theorem objectionContact (firstAssigned secondAssigned unavailable directorRoute : Bool) :
    let designation := firstAssigned = true ∧ secondAssigned = true
    let proper := (unavailable = true ∧ directorRoute = true) ∨ (unavailable = false ∧ directorRoute = false)
    (designation ∧ proper ∧ directorRoute = true ↔ firstAssigned = true ∧ secondAssigned = true ∧ unavailable = true ∧ directorRoute = true) ∧ (firstAssigned = true ∧ proper ∧ ¬designation ↔ firstAssigned = true ∧ secondAssigned = false ∧ proper) := by
  dsimp only
  grind

--@ 17351 17352 17353 | 外包须含保障条款，机构的合理防护与告知接触数据职员规章及救济责任仍保留 | 已外包持有，同一职员承担一项职责，必要条款已识别
theorem contractDuties (contractClauses safeguards rulesGiven remediesGiven : Bool) :
    let independent := safeguards = true ∧ rulesGiven = true ∧ remediesGiven = true
    (contractClauses = true ∧ ¬(contractClauses = true ∧ independent) ↔ contractClauses = true ∧ (safeguards = false ∨ rulesGiven = false ∨ remediesGiven = false)) ∧ (independent ∧ contractClauses = false → ¬(contractClauses = true ∧ independent)) := by
  dsimp only
  grind

--@ 17354 17356 | 最少副本仍要遵循披露留痕，部分自动化的副本不能使用纯手工可行性例外 | 唯一副本数下限外给、实际外部披露、缺失仅身份用途详情，手工已尽可行努力
theorem auditException (copies minimum : Nat) (partAutomated fullTrail : Bool) :
    minimum≤copies → let complete := copies≤minimum ∧ (fullTrail = true ∨ partAutomated = false)
    ((copies=minimum ∧ (partAutomated = true → fullTrail = true)) ↔ complete) ∧ (complete ∧ fullTrail = false → partAutomated = false) := by
  dsimp only
  grind

--@ 17355 17375 17376 | 新建、终止或性质变化须报告，自动化及部分自动化需说明，仅交核准表可能仍不完整 | 固定同时适用§63之州务卿机关，首批旧截止日已过，其他字段齐
theorem systemUpdate (newOrEnded modified approved automated described : Bool) :
    let event := newOrEnded = true ∨ modified = true
    let basic := event → approved = true
    let complete := event → approved = true ∧ (automated = true → described = true)
    (basic ∧ ¬complete ↔ event ∧ approved = true ∧ automated = true ∧ described = false) := by
  dsimp only
  grind

--@ 17357 17358 | 仅凭机关和本人双重同意路径时，电话同意经合理核验仍须记录并归档；仅认书面会漏一支 | 排除法定授权、紧急和代理，实际有同意时以履行过程为观察量
theorem consentFile (agency written oral verified logged : Bool) :
    let complete := agency = true ∧ written = true ∧ verified = true ∨ agency = true ∧ written = false ∧ oral = true ∧ verified = true ∧ logged = true
    ((complete ∧ written = false) ↔ agency = true ∧ oral = true ∧ verified = true ∧ logged = true ∧ written = false) ∧ (agency = true ∧ oral = true ∧ verified = true ∧ written = false ∧ logged = false → ¬complete) := by
  dsimp only
  grind

--@ 17357 | 紧急医疗披露需治疗医生请求及无法同意，紧急结束即须通知，不以继续无法同意为条件 | 限医疗或精神科资料、实际依特别路径行使，结束与观察时刻同单位
theorem emergencyNotice (release ended now : Nat) (request cannotConsent used notice : Bool) :
    release<ended → release≤now → let permitted := request = true ∧ cannotConsent = true
    let defect := permitted ∧ used = true ∧ ended≤now ∧ notice = false
    (permitted ∧ used = true ∧ notice = false ∧ ¬defect ↔ request = true ∧ cannotConsent = true ∧ used = true ∧ notice = false ∧ now<ended) := by
  dsimp only
  grind

--@ 17348 17359 17360 | 隐私排除从可能侵犯到可能不当侵犯，公开请求所获范围只在存在侵扰风险但无不当风险且无独立排除时扩大 | 固定可识别、已申请、无人同意、非执法失当调查，风险和权衡外给，参见修法与判例
theorem privacyDelta (possible unwarrantedRisk independentExemption : Bool) :
    (unwarrantedRisk = true → possible = true) → let old := independentExemption = false ∧ possible = false
    let updated := independentExemption = false ∧ unwarrantedRisk = false
    ((old → updated) ∧ (updated ∧ ¬old ↔ possible = true ∧ unwarrantedRisk = false ∧ independentExemption = false) ∧ ((old ↔ updated) ↔ independentExemption = true ∨ possible = false ∨ unwarrantedRisk = true)) := by
  cases possible <;> cases unwarrantedRisk <;> cases independentExemption <;> decide

--@ 17359 17357 | 普通可识别资料的公开应答与狭义个人数据保护不会同真，公开项按现行法狭义解释反为空 | 仅问§33.15文字交集及§33.13一般限制，个案指定公共记录资格，排除特殊披露
theorem personalPublic (identifiable publicRecord requested authorized consent : Bool) :
    let strict := identifiable = true ∧ publicRecord = false
    let narrow := strict ∧ publicRecord = true ∧ requested = true
    let broad := identifiable = true ∧ publicRecord = true ∧ requested = true
    let restricted := strict ∧ authorized = false ∧ consent = false
    ¬narrow ∧ ¬(broad ∧ restricted) ∧ ((broad ∨ (requested = true ∧ restricted)) ↔ identifiable = true ∧ requested = true ∧ (publicRecord = true ∨ (authorized = false ∧ consent = false))) := by
  dsimp only
  grind

--@ 17361 17348 | 常规往来示例受公序通常推定限定，求职评价材料则有人事独立排除，后者不随隐私权衡翻转 | 固定无同意无另授权，示例推定非定案，机关材料非执法调查
theorem personnelBar (applicant correspondence offensive balancingBar : Bool) :
    let routine := correspondence = true ∧ offensive = false
    let publishGate := applicant = false ∧ balancingBar = false
    (applicant = true → ¬publishGate) ∧ ((routine ∧ balancingBar = false ∧ ¬publishGate) ↔ correspondence = true ∧ offensive = false ∧ balancingBar = false ∧ applicant = true) := by
  dsimp only
  grind


--@ 17362 | 传票通知既不能晚于次营业日也须留合理撤销时间，单问次营业日会放过过早生产 | 送达后自然日刻度、次营业日与合理最短期外给、未另豁免
theorem compulsoryNotice (nextBusiness notice production reasonableLead : Nat) :
    0<reasonableLead → let gate := notice≤nextBusiness ∧ notice+reasonableLead≤production
    ((notice≤nextBusiness ∧ ¬gate ↔ notice≤nextBusiness ∧ production<notice+reasonableLead) ∧ (gate → notice<production)) := by
  dsimp only
  grind

--@ 17363 17364 | 保管机关未知书面定位申请与对实际机构询问索引存在的答复分别起算，顺序办理可超过首请求二十日 | 固定有理由、两次请求，第二次在首回复日，按二十日上界解读歧义文句
theorem findMine (firstReply finalReply : Nat) (written unknown : Bool) :
    firstReply≤finalReply → ((written = true ∧ unknown = true ∧ firstReply≤20 ∧ finalReply≤firstReply+20 ∧ 20<finalReply) ↔ (written = true ∧ unknown = true ∧ 20<finalReply ∧ finalReply≤40 ∧ finalReply-20≤firstReply ∧ firstReply≤20)) := by
  grind

--@ 17365 17366 | 拒绝通知十日与索引查阅二十日不合并，非索引充分检索资料亦会产生查阅条件 | 限本人、未暂缓、法定禁止外给，非索引条句不套二十日
theorem denialBeforeAccess (day : Nat) (indexed info prohibited : Bool) :
    let right := prohibited = false ∧ (indexed = true ∨ info = true)
    let accessTime := indexed = true ∧ right ∧ day≤20
    ((accessTime ∧ ¬day≤10 ↔ indexed = true ∧ prohibited = false ∧ 10<day ∧ day≤20) ∧ (right ∧ indexed = false ↔ prohibited = false ∧ indexed = false ∧ info = true)) := by
  dsimp only
  grind

--@ 17369 17370 | 书面申诉、请求听证、结案后决定、双通知四段各有期限，单日听证最多九十七天且取等须各段用满 | 从原决定通知日起各段计天，书面到达即送达，无展期，不从原请求日算
theorem reviewBound (appeal hearing decision notice : Nat) :
    appeal≤30 → hearing≤30 → decision≤30 → notice≤7 → (appeal+hearing+decision+notice≤97 ∧ (appeal+hearing+decision+notice=97 ↔ appeal=30 ∧ hearing=30 ∧ decision=30 ∧ notice=7)) := by
  omega

--@ 17370 17371 | 听证结束超过三十日可为上诉视为拒绝，但合意延长期内不能按旧期限算 | 仅决定未作，合意有效且实际延至输入日，视为选项
theorem constructiveDenial (elapsed extension : Nat) (agreed : Bool) :
    let due := if agreed = true then 30+extension else 30
    (30<elapsed ∧ ¬due<elapsed ↔ agreed = true ∧ 30<elapsed ∧ elapsed≤30+extension) ∧ (due<elapsed → 30<elapsed) := by
  dsimp only
  grind

--@ 17372 17373 17374 | 机关损害责任路径需损害，检察长禁令不以个体损害为同一门槛，协同监督或行政申诉不排除起诉 | 以相邻§214第3B条协调§33.28错引，既有违反且个体为受害主体，只问此门槛
theorem civilTrack (violation injured attorneyGeneral oversight appealPending : Bool) :
    let civil := violation = true ∧ (injured = true ∨ attorneyGeneral = true)
    (civil ∧ injured = false ↔ violation = true ∧ injured = false ∧ attorneyGeneral = true) ∧ (civil ∧ ¬(civil ∧ oversight = false ∧ appealPending = false) ↔ violation = true ∧ (injured = true ∨ attorneyGeneral = true) ∧ (oversight = true ∨ appealPending = true)) := by
  dsimp only
  grind


--@ 17021 17023 17027 | 以公益或设图书馆为唯一列举目的即可过目的条件，单一董事按明列政策不能直接否定 | 1831年3月11日以前排除由日期变量控制，排未列目的，不确认全部人事条件
theorem libraryIncorporation (directors : Nat) (preCut library civic : Bool) :
    let within := preCut = false ∧ (library = true ∨ civic = true)
    (within ∧ 1≤directors ∧ ¬(within ∧ 2≤directors) ↔ preCut = false ∧ directors=1 ∧ (library = true ∨ civic = true)) := by
  dsimp only
  grind

--@ 17024 16966 17152 | 同一保留名称异议在两组织路径时限上仅有两制都过、都不过、仅营利过三种，不能仅非营利过 | 固定§180转引§156B第11条按今§10C校号，不改两法域，均按同日起算且期限日开门
theorem entityTrack (day : Nat) (eligible : Bool) :
    0<day → let nonprofit := eligible = true ∧ day≤30
    let business := eligible = true ∧ day≤90
    ((nonprofit → business) ∧ (business ∧ ¬nonprofit ↔ eligible = true ∧ day>30 ∧ day≤90) ∧ (¬business ↔ eligible = false ∨ 90<day)) := by
  dsimp only
  grind

--@ 17025 | 发起人签署声明可免地方调查，选址通知三十日无异议仍须考虑书面同意展期 | 材料合规，已发选址通知、从未异议，输入展期由主任事先批准
theorem localReview (elapsed extra : Nat) (signedStatement requested allowed : Bool) :
    let deadline := if requested = true ∧ allowed = true then 30+extra else 30
    (signedStatement = true ∧ 30<elapsed ∧ ¬deadline<elapsed ↔ signedStatement = true ∧ requested = true ∧ allowed = true ∧ 30<elapsed ∧ elapsed≤30+extra) := by
  dsimp only
  grind

--@ 17026 17034 | 名称可用电话查询不能替代书面签名和缴十元，书面后电话查询亦不阻碍 | 固定名称可用且未另展期，文中列价非今日报价
theorem phoneCheck (fee : Nat) (phone signedWritten : Bool) :
    let enough := signedWritten = true ∧ fee=10
    ((phone = true ∨ signedWritten = true) ∧ fee=10 ∧ ¬enough ↔ phone = true ∧ signedWritten = false ∧ fee=10) ∧ (enough → (phone = true ∨ signedWritten = true) ∧ fee=10) := by
  dsimp only
  grind

--@ 17028 17030 | 全体有权者三分之二与按到会数分母在低出席时会分叉，不能按规办理还可仅问请愿材料门槛 | 会员制无股、适格召集，无法遵从系独立前提，落选本身不当然准许申请
theorem voterAmendment (members present yes : Nat) (unable relief officerOrMember : Bool) :
    yes≤present → present≤members → let byRoom := 2*present≤3*yes
    let byAll := 2*members≤3*yes
    ((byRoom ∧ ¬byAll → present<members) ∧ (¬byAll ∧ (unable = true ∧ relief = true ∧ officerOrMember = true) ↔ 3*yes<2*members ∧ unable = true ∧ relief = true ∧ officerOrMember = true)) := by
  dsimp only
  grind

--@ 17029 | 本州非营利并入他州的规章禁向与一般法§10A条件路径只在他州允许且无本章公益法人并完备承诺时分叉 | 固定本章与他州法人各一，外州存续者不受本章治理，排除特法，其他批准外给
theorem outOfStateMerger (foreignSurvives otherAllows chapterCharity suitClause processAgent : Bool) :
    let regulation := foreignSurvives = false
    let statute := otherAllows = true ∧ (foreignSurvives = true → chapterCharity = false ∧ suitClause = true ∧ processAgent = true)
    ((statute ∧ ¬regulation) ↔ foreignSurvives = true ∧ otherAllows = true ∧ chapterCharity = false ∧ suitClause = true ∧ processAgent = true) ∧ (otherAllows = true → ((statute ↔ regulation) ↔ foreignSurvives = false ∨ chapterCharity = true ∨ suitClause = false ∨ processAgent = false)) := by
  dsimp only
  grind

--@ 17031 17034 | 公益等组织存续证明可因灭失或当年无备案要求补交，获认可后另须五元发证 | 固定合格组织、档案不存，按规章列价
theorem evidenceReplacement (fee : Nat) (destroyed beforeRequirement satisfied : Bool) :
    let replaceable := destroyed = true ∨ beforeRequirement = true
    ((replaceable ∧ satisfied = true) ∧ ¬(replaceable ∧ satisfied = true ∧ fee=5) ↔ satisfied = true ∧ (destroyed = true ∨ beforeRequirement = true) ∧ fee≠5) := by
  dsimp only
  grind

--@ 17032 17033 | 两年十一月一日均未交且通知九十日后仍缺才入可撤范围，法定豁免能消掉整条路径 | 两年度今法§26A适用性独立输入，已依法邮寄，未算自动撤销
theorem annualPenalty (days : Nat) (firstMissing secondMissing stillAbsent exempt : Bool) :
    let literal := firstMissing = true ∧ secondMissing = true ∧ stillAbsent = true ∧ 90<days
    let adjusted := literal ∧ exempt = false
    ((adjusted → literal) ∧ (literal ∧ ¬adjusted ↔ firstMissing = true ∧ secondMissing = true ∧ stillAbsent = true ∧ 91≤days ∧ exempt = true)) := by
  dsimp only
  grind

--@ 17074 17075 | 投票权专用信托不进入本定义；外州符合定义且无本州受托人地址的须兼有守法条款与本地代理 | 固定书面信托可转让权益，其余声明及全体签名在案
theorem trustDeclaration (votingOnly foreignTrust maAddress compliance agent : Bool) :
    let pass := votingOnly = false ∧ (foreignTrust = true → compliance = true) ∧ (maAddress = false → agent = true)
    (votingOnly = false ∧ foreignTrust = true ∧ maAddress = false ∧ ¬pass ↔ votingOnly = false ∧ foreignTrust = true ∧ maAddress = false ∧ (compliance = false ∨ agent = false)) := by
  dsimp only
  grind

--@ 17076 17077 17078 | 控制列举企业过半时四月一日较六月年报早，五月中修改三十日仍可跨越年报截止 | 固定平年1月1日为第一天，5月15日改契，企业股份非零，比较共用提交日
theorem trustDates (day shares controlled : Nat) :
    0<shares → let extra := shares<2*controlled
    let base := day≤152
    let amend := 135<day ∧ day≤135+30
    ((amend ∧ base ∧ ¬(extra → day≤91) ↔ 135<day ∧ day≤152 ∧ extra) ∧ (amend ∧ ¬base ↔ 153≤day ∧ day≤165)) := by
  dsimp only
  grind

--@ 17079 17081 17077 | 终止须交截至终止的年报，多受托人至少二签，欠两份按规章列费合百元仍可能缺签 | 两份同时补交，同签名人数，同一终止日期明示
theorem trusteeEnd (trustees signatures budget : Nat) (exactDate : Bool) :
    0<trustees → let signatureGate := min trustees 2 ≤ signatures
    let filed := exactDate = true ∧ 2*50≤budget ∧ signatureGate
    ((exactDate = true ∧ budget=100 ∧ signatures=1 ∧ ¬filed) ↔ exactDate = true ∧ budget=100 ∧ signatures=1 ∧ 2≤trustees) := by
  dsimp only
  grind



--@ 17192 17198 | 合格车辆保护产品保修即使外包管理仍问负债人申报，选母公司净资产替代保险分支达三千万还须保证 | 已有针对特定风险的装置及书面附带费用或服务承诺，保险分支含资料，母公司宣誓及附证外给
theorem productGuarantee (parentWorth : Nat) (obligated costService insurance guarantee administrator : Bool) :
    let submitter := obligated = true ∧ costService = true
    let supported := insurance = true ∨ (30000000≤parentWorth ∧ guarantee = true)
    (administrator = true ∧ submitter ∧ insurance = false ∧ ¬supported ↔ administrator = true ∧ obligated = true ∧ costService = true ∧ insurance = false ∧ (parentWorth<30000000 ∨ guarantee = false)) := by
  dsimp only
  grind

--@ 17194 17195 17196 17198 | 现场申报需申请表与清单并手签，仿官方表另受最小字号约束，达到十分不补缺清单 | 非假日工作日非整点、英文打印、标准纸及格式已合
theorem warrantyFile (minute size : Nat) (official original checklist registration : Bool) :
    let timeOK := 525≤minute ∧ minute<960
    let package := timeOK ∧ original = true ∧ checklist = true ∧ registration = true ∧ (official = true ∨ 10≤size)
    ((timeOK ∧ original = true ∧ registration = true ∧ 10≤size ∧ ¬package) ↔ timeOK ∧ original = true ∧ registration = true ∧ 10≤size ∧ checklist = false) ∧ (package ∧ size<10 → official = true) := by
  dsimp only
  grind

--@ 17197 17200 | 已续期后单次资料变动的修改另有三十日与一百元，单缴续期费不满足合计 | 必须变更已申请资料、期限按日差、费用分别缴交，合计只是预算检验
theorem warrantyUpdate (changed filed budget : Nat) :
    changed≤filed → ((250+100≤budget ∧ filed≤changed+30) ↔ 350≤budget ∧ filed-changed≤30) ∧ (budget=250 → ¬250+100≤budget) := by
  omega

--@ 17209 17212 17213 | 成品软件也纳入登记处采购，州与登记处计划一致性外州计划覆盖本年余期及次年，不足不能由可实施性替代 | 固定十二月财年、拟购商品软件，已完成必要性审查，其他条件满足
theorem itPlan (remaining planMonths : Nat) (currentCompatible registryCompatible supported : Bool) :
    let review := currentCompatible = true ∧ registryCompatible = true ∧ supported = true
    ((review ∧ ¬(review ∧ remaining+12≤planMonths)) ↔ currentCompatible = true ∧ registryCompatible = true ∧ supported = true ∧ planMonths<remaining+12) ∧ (remaining≤12 → 24≤planMonths → remaining+12≤planMonths) := by
  dsimp only
  grind

--@ 17315 17316 17319 | 应急转常规完全未改与更改一处分别走合规通知延续及通常申报公布替代，后者不能沿用原日起算 | 固定三个月内通过审查并按相应路径办妥，替代版公布较晚，未讨论空档
theorem emergencyPaths (edits original published probe : Nat) :
    original<published → let byNotice := edits=0
    let start := if byNotice then original else published
    ((probe≥original ∧ probe<start) ↔ 0<edits ∧ original≤probe ∧ probe<published) ∧ (start=original ↔ edits=0) := by
  dsimp only
  split <;> omega

--@ 17317 17318 17319 | 紧急初报免事前二十一日与同日影响说明，仍须列授权依据 | 固定无格式豁免、其他要求均满足，比较事前听证与紧急初报
theorem regulationCalendar (notice hearing impact : Nat) (authority : Bool) :
    let standard := notice+21≤hearing ∧ notice=impact ∧ authority = true
    let emergency := authority = true
    ((emergency ∧ ¬standard) ↔ authority = true ∧ (hearing<notice+21 ∨ notice≠impact)) ∧ (standard → emergency) := by
  dsimp only
  grind

--@ 17322 17323 | 中央公报定义与三类申报段落数值口径全相同当且仅当三宗没有一宗正等于临界值 | 分别设计完工造价、普通施工额、不动产面积，规章数值局部比较，独立法定公告义务另计
theorem registerBoundary (design construction squareFeet : Nat) :
    ((100000≤design ↔ 100000<design) ∧ (10000≤construction ↔ 10000<construction) ∧ (2500≤squareFeet ↔ 2500<squareFeet)) ↔ design≠100000 ∧ construction≠10000 ∧ squareFeet≠2500 := by
  omega


--@ 16955 16964 | 调查通常不适用裁决程序，但调查后明定可在立案前和解，经主任认定公平合理公益仍须批准 | 固定双方已合意，阶段无日期歧义，三项评价合为一输入
theorem settleBeforeCharge (investigation charge settlement : Nat) (fairReasonablePublic approved : Bool) :
    investigation<settlement → ((investigation<settlement ∧ fairReasonablePublic = true ∧ approved = true ∧ ¬charge≤settlement) ↔ fairReasonablePublic = true ∧ approved = true ∧ settlement<charge) ∧ (settlement<charge → ¬(charge≤settlement ∧ fairReasonablePublic = true ∧ approved = true)) := by
  grind

--@ 16956 16965 17256 17257 | 副主任可传唤相关证人但该身份与听证建议权均不授终局权，主任缺席时商事局副州务卿另有代行 | 不叠任，固定纯建议听证官，终局资格按代行条款协调
theorem officerPower (director associate deputy absent hearing : Bool) :
    let subpoena := director = true ∨ associate = true ∨ (deputy = true ∧ absent = true)
    let finalPower := director = true ∨ (deputy = true ∧ absent = true)
    ((subpoena ∧ ¬finalPower) ↔ associate = true ∧ director = false ∧ (deputy = false ∨ absent = false)) ∧ (hearing = true ∧ director = false ∧ associate = false ∧ deputy = false → ¬finalPower) := by
  dsimp only
  grind

--@ 16957 16959 | 代理出庭通知双送与递交文书副本宣誓证明独立，授权不替代任何一步 | 固定有权公司职员，姓名联系方式及文书签署齐，非律师执业许可
theorem appearancePaper (authorized division presider sworn : Bool) :
    let appearance := authorized = true ∧ division = true ∧ presider = true
    let formal := authorized = true ∧ sworn = true
    ((appearance ∧ ¬formal ↔ authorized = true ∧ division = true ∧ presider = true ∧ sworn = false) ∧ (formal ∧ ¬appearance ↔ authorized = true ∧ sworn = true ∧ (division = false ∨ presider = false))) := by
  dsimp only
  grind

--@ 16960 16961 | 临时停止令的听证请求收到后二十日内排定与动议听证至少三日通知若取同一天计，排在末日时通知不得晚于第十七日 | 假设另有并行获准动议听证，未认定二十日为必须审结，均以依法计日序数
theorem motionConference (hearing notice : Nat) :
    ((hearing≤20 ∧ notice+3≤hearing) → notice≤17) ∧ ((hearing=20 ∧ notice+3≤hearing) ↔ hearing=20 ∧ notice≤17) := by
  omega

--@ 16962 16963 | 仅许参与不丧失挑战拒绝介入之权，却不能仅凭参与取得当事人复议十日期 | 孤立非当事人获参与、已给异议机会，依法可复核外给，计日从付邮起
theorem participant (mailed moved : Nat) (participate deniedIntervention canReview otherwiseParty : Bool) :
    mailed≤moved → let preserved := participate = true ∧ deniedIntervention = true ∧ canReview = true
    let reconsider := otherwiseParty = true ∧ moved≤mailed+10
    (preserved ∧ ¬reconsider ↔ participate = true ∧ deniedIntervention = true ∧ canReview = true ∧ (otherwiseParty = false ∨ mailed+10<moved)) := by
  dsimp only
  grind

--@ 17258 17264 | 自愿停止协议属公开记录，同卷含受保护调查内容仍须分离可供部分 | 假定无另法豁免、协议在案，其他各页已独立判定非公开及可分
theorem openOrder (agreementPages protectedPages otherSeparable : Nat) :
    0<agreementPages → ((agreementPages+otherSeparable < agreementPages+protectedPages+otherSeparable ↔ 0<protectedPages) ∧ (0<agreementPages+otherSeparable) ∧ (agreementPages+otherSeparable=agreementPages ↔ otherSeparable=0)) := by
  omega

--@ 17201 17203 | 双登记豁免与指定监督人员相互独立，缺员时获豁免仍欠监督条件 | 同时关联两家，实际作出有效裁量须两认定，指定者已满足资格及考试
theorem supervisoryWaiver (registered qualifiedSupervisors : Nat) (noninterference publicInterest waiver : Bool) :
    let dual := registered≤1 ∨ (noninterference = true ∧ publicInterest = true ∧ waiver = true)
    (1<registered ∧ dual ∧ ¬(1≤qualifiedSupervisors ∧ dual) ↔ 1<registered ∧ noninterference = true ∧ publicInterest = true ∧ waiver = true ∧ qualifiedSupervisors=0) := by
  dsimp only
  grind

--@ 17204 17203 | 客诉指定调查和及时答复义务不以交付延误已形成不当模式为前提 | 即使延迟仅一次且无其他列举事由，仍有客户申诉，模式独立事实
theorem complaintPath (complaint patterned designated timely : Bool) :
    let process := complaint = true → designated = true ∧ timely = true
    (patterned = false ∧ ¬process ↔ complaint = true ∧ patterned = false ∧ (designated = false ∨ timely = false)) := by
  dsimp only
  grind

--@ 17205 17251 17207 | 对同一慈善机构两处机构买家门槛，交集和并集读法排除范围只在资产逾五百万而证券组合不逾两千五百万时不同 | 固定501(c)(3)、无其他分类，资产不少于组合，美元整数，仅比明示数值分支，非实际适用结论
theorem charitableScope (assets portfolio : Nat) :
    portfolio≤assets → let adviser := 25000000<portfolio
    let general := 5000000<assets
    ((adviser → general) ∧ ((adviser ∨ general) ∧ ¬(adviser ∧ general) ↔ 5000000<assets ∧ portfolio≤25000000)) := by
  dsimp only
  omega

--@ 17252 17207 | 外州市属证券推荐引出注意要求时忠诚专款排除，不因仅有时价裁量就解除推荐触发 | 固定2020年9月起零售客户，交易属§402(a)(1)路径，无其他豁免、契约或定期监控
theorem municipalAdvice (recommend discretion timePriceOnly otherStateTown : Bool) :
    let scope := recommend = true ∨ (discretion = true ∧ timePriceOnly = false)
    let loyaltyClause := recommend = true ∧ otherStateTown = false
    ((recommend = true ∧ scope ∧ ¬loyaltyClause) ↔ recommend = true ∧ otherStateTown = true) ∧ (discretion = true ∧ timePriceOnly = true → (scope ↔ recommend = true)) := by
  dsimp only
  grind

--@ 17206 | 门户退出双重资格须交联邦表副本，主地迁出另须书面说明，两事件同时才叠加 | 固定执行日起、原符合主地和协会资格，迁出与双退出可独立
theorem portalExit (exitedAssociation exitedSEC moved formCopy notice : Bool) :
    let ok := ((exitedAssociation = true ∧ exitedSEC = true) → formCopy = true) ∧ (moved = true → notice = true)
    ((¬ok) ↔ (exitedAssociation = true ∧ exitedSEC = true ∧ formCopy = false) ∨ (moved = true ∧ notice = false)) ∧ (exitedAssociation = true ∧ exitedSEC = true ∧ moved = true → (ok ↔ formCopy = true ∧ notice = true)) := by
  dsimp only
  grind

--@ 17217 17218 17263 | 协调登记中注册券商可省送达同意表，资格登记用小公司表仍须通用申请与送达同意 | 固定已报联邦同一发行、无需决议附件、资格路线仅选U7，比较所列文书
theorem uForms (uOne uTwo eligibleBroker uSeven : Bool) :
    let coord := uOne = true ∧ (uTwo = true ∨ eligibleBroker = true)
    let qual := uOne = true ∧ uTwo = true ∧ uSeven = true
    ((coord ∧ ¬qual ∧ uSeven = true) ↔ uOne = true ∧ eligibleBroker = true ∧ uTwo = false ∧ uSeven = true) ∧ (qual → coord) := by
  dsimp only
  grind

--@ 17220 17218 | 适用政策全部符合的视为合规不包未涵盖事项，也不能代替资格登记生效命令 | 假定另途可实证的合规外给，命令独立，无政策不合即否决推断
theorem safeHarbor (policies outside alternate ordered : Bool) :
    let review := (policies = true ∨ alternate = true) ∧ outside = true
    ((review ∧ ordered = false ↔ outside = true ∧ ordered = false ∧ (policies = true ∨ alternate = true)) ∧ (policies = true ∧ ¬review ↔ policies = true ∧ outside = false)) := by
  dsimp only
  grind

--@ 17221 | 开放式与单位信托同取联邦生效和地方收件较晚者，逐类初报费用差为每类一千七百五十 | 固定各相同独立类别数，一次初报，尚在有效期限内
theorem fundDates (stateDate federalDate now classes : Nat) :
    (now≥max stateDate federalDate ↔ now≥stateDate ∧ now≥federalDate) ∧ 2500*classes=750*classes+1750*classes := by
  omega


--@ 17135 17139 17149 | 董事营业地址与主所同址时，自愿另填住宅可落非必要资料裁量；异址仅填住宅并删去则有缺项 | 固定无其他地址可供、在表中用住宅满足街址，未另要求
theorem addressPrivacy (sameBusiness homeSupplied redacted : Bool) :
    let discretionary := sameBusiness = true ∧ homeSupplied = true
    let remains := sameBusiness = true ∨ (homeSupplied = true ∧ redacted = false)
    ((discretionary ∧ redacted = true → remains) ∧ ((homeSupplied = true ∧ redacted = true ∧ ¬remains) ↔ sameBusiness = false ∧ homeSupplied = true ∧ redacted = true)) := by
  dsimp only
  grind

--@ 17143 17144 17147 17149 | 周五设立申报后书面拒绝第五个工作日是七日，误按自然日会提前确认设立，年报通知另九十日 | 固定合格拒绝通知同日、无其他瑕疵及指定延期、无假日，非年报拟制生效
theorem shortClock (notice : Nat) (declined : Bool) :
    0<notice → let counted := notice-2
    let begins := ¬(declined = true ∧ counted≤5)
    let early := ¬(declined = true ∧ notice≤5)
    ((early ∧ ¬begins ↔ declined = true ∧ (notice=6 ∨ notice=7)) ∧ (declined = true ∧ begins ∧ notice≤90 ↔ declined = true ∧ 8≤notice ∧ notice≤90)) := by
  dsimp only
  grind

--@ 17211 17214 17215 | 复查若依旧版符合而最新版不符，假定由此作不利决定，引出三人审查和双方会面 | 版本依次编号，只看无另定的索引，复查及决定外给，不推翻案
theorem postReview (adopted latest old panel : Nat) (reviewed adverse registryHeard directorHeard : Bool) :
    old<latest → let stale := adopted=old ∧ adopted≠latest
    let challenged := stale ∧ reviewed = true ∧ adverse = true
    ((challenged ∧ ¬(panel=3 ∧ registryHeard = true ∧ directorHeard = true)) ↔ adopted=old ∧ reviewed = true ∧ adverse = true ∧ (panel≠3 ∨ registryHeard = false ∨ directorHeard = false)) := by
  dsimp only
  grind

--@ 17080 | 持续逾期固定计罚日数下，清偿罚款利息费用且补年报两个出口条件不同，最高与最低档间有非空差额区间 | 计费日数外给，禁令已发且假定除罚款外均清偿，仅比较两个端点
theorem dailyForfeiture (charged amountPaid : Nat) (reportFiled : Bool) :
    0<charged → let low := reportFiled = true ∧ 5*charged≤amountPaid
    let high := reportFiled = true ∧ 10*charged≤amountPaid
    ((low ∧ ¬high ↔ reportFiled = true ∧ 5*charged≤amountPaid ∧ amountPaid<10*charged) ∧ (amountPaid=5*charged ∧ reportFiled = true → low ∧ ¬high)) := by
  dsimp only
  grind


--@ 17009 17010 17012 | 两专业都要发起人持证覆盖，多数董事和非豁免职员适格仍不能替代 | 双专业未被禁止、发起人均至少持一证、其余股东和证明齐备，非豁免职员全有证
theorem professionalControl (directors licensed : Nat) (first second exemptTreasurerUnlicensed : Bool) :
    let board := directors<2*licensed
    let complete := first = true ∧ second = true ∧ board
    ((board ∧ ¬complete ↔ board ∧ (first = false ∨ second = false)) ∧ (complete ∧ exemptTreasurerUnlicensed = true ↔ first = true ∧ second = true ∧ board ∧ exemptTreasurerUnlicensed = true)) := by
  dsimp only
  grind

--@ 17013 17014 | 取消独立股东报告以后仍保留年报股东资料与资质证实，旧欠报未一笔勾销 | 固定一九八六年七月起、按规章旧报告良好状态条件与当年年报要件分开
theorem professionalReports (owedFrom1980 supplied : Nat) (names certification : Bool) :
    supplied≤owedFrom1980 → let historical := owedFrom1980=supplied
    let present := names = true ∧ certification = true
    ((historical ∧ ¬present ↔ owedFrom1980=supplied ∧ (names = false ∨ certification = false)) ∧ (present ∧ ¬historical ↔ names = true ∧ certification = true ∧ supplied<owedFrom1980)) := by
  dsimp only
  grind

--@ 17015 17016 | 停止执业与获准普通经营均有变更路径，但专业合并股东限制的例外明列停业 | 仅比较文字门槛，唯一股东为普通合伙，无其他一般规定推论
theorem changingProfession (partners licensed : Nat) (ceased permittedBusiness : Bool) :
    licensed≤partners → let status := ceased = true ∨ permittedBusiness = true
    let exemptOrLicensed := ceased = true ∨ partners=licensed
    (status ∧ ¬exemptOrLicensed ↔ ceased = false ∧ permittedBusiness = true ∧ licensed<partners) := by
  dsimp only
  grind

--@ 17008 17018 | 境外专业法人有本州办公室或须照业务即入强制登记，普通合伙全员有证这一股东路径只由上位§17(c)补足 | 固定单一股东，规章以普通专业公司不涵盖合伙处理，按一般法层级协调
theorem foreignProfession (partners licensed : Nat) (foreignEntity office practice partnership : Bool) :
    0<partners → licensed≤partners → let mustRegister := foreignEntity = true ∧ (office = true ∨ practice = true)
    let enumerated := partnership = false
    let controlling := partnership = false ∨ licensed=partners
    ((mustRegister ∧ controlling ∧ ¬enumerated) ↔ foreignEntity = true ∧ (office = true ∨ practice = true) ∧ partnership = true ∧ partners=licensed) := by
  dsimp only
  grind

--@ 17019 | 本章不合规或委员会有据通知可开撤销路径，通知不足六十天或生效前补正均挡住 | 已给理由，考察必要条件，不判是否必须撤销
theorem foreignRevocation (noticeLength : Nat) (directFailure board sufficient cured : Bool) :
    let cause := directFailure = true ∨ board = true ∧ sufficient = true
    let eligible := cause ∧ 60≤noticeLength ∧ cured = false
    ((cause ∧ ¬eligible) ↔ cause ∧ (noticeLength<60 ∨ cured = true)) ∧ (eligible ∧ directFailure = false → board = true ∧ sufficient = true) := by
  dsimp only
  grind

--@ 17378 17380 | 反面可精确镜像并须同质，但彩印州旗不得援用其他徽章复制品的金属色替代 | 只比较镜像和特别替色路径，其余颜色规格给定
theorem reverseCoat (mirrored sameDesign sameQuality metal : Bool) :
    let face := (mirrored = true ∨ sameDesign = true) ∧ sameQuality = true
    let valid := face ∧ metal = false
    (face ∧ ¬valid ↔ (mirrored = true ∨ sameDesign = true) ∧ sameQuality = true ∧ metal = true) := by
  dsimp only
  grind

--@ 17379 17382 | 固定成品宽度时标准长宽五比三与特准三比二各自正负百分之二容差带不交 | 固定同一正宽且无误差、仅长度容差，无穗无袖，备用用途独立
theorem flagTolerance (width length : Nat) :
    0<width → let standard := 490*width≤300*length ∧ 300*length≤510*width
    let alternate := 294*width≤200*length ∧ 200*length≤306*width
    ¬(standard ∧ alternate) := by
  dsimp only
  omega

--@ 17381 17385 | 州长旗车用免杆装饰而仍须金边，船用两项均属例外 | 船车互斥，不把豁免写作禁止
theorem governorTrim (boat car fringe cordsFinial : Bool) :
    let rules := (boat = false → fringe = true) ∧ (boat = false ∧ car = false → cordsFinial = true)
    (boat = false ∧ cordsFinial = false ∧ rules ↔ boat = false ∧ cordsFinial = false ∧ car = true ∧ fringe = true) ∧ (boat = true → rules) := by
  dsimp only
  grind

--@ 17387 17388 17390 | 竖挂位置合格不能抵消商业展示，用途投诉查实后须立即停用并书面声明 | 权威机关已确认，旗帜自由悬挂、无假扮执法，专看产品销售
theorem displayOrder (usa state other : Nat) (selling confirmed stopped written : Bool) :
    let ordered := usa<state ∧ state<other
    let permittedUse := ordered ∧ selling = false
    let response := selling = true ∧ confirmed = true → stopped = true ∧ written = true
    ((ordered ∧ ¬permittedUse ∧ ¬response) ↔ ordered ∧ selling = true ∧ confirmed = true ∧ (stopped = false ∨ written = false)) := by
  dsimp only
  grind

--@ 17386 17389 | 书面咨询可邮递，实体递交需在办公时段，邮寄不等于已收件 | 固定说明详尽，普通工作日，比较寄出和现场窗口
theorem advanceOpinion (minute : Nat) (written mail : Bool) :
    let openOffice := 525≤minute ∧ minute<1020
    (written = true ∧ (mail = true ∨ openOffice) ∧ ¬openOffice ↔ written = true ∧ mail = true ∧ (minute<525 ∨ 1020≤minute)) := by
  dsimp only
  grind

--@ 17392 17393 17394 17395 | 有替代件时研究版式且翻印不足或内在价值不可复制可触发原件例外，脆弱原件仍须拒绝 | 原件在馆纳入适用域、通常使用会损失信息或完整性即脆弱，适用§38.06且无其他访问限制
theorem archivalAccess (inCustody formatStudy inadequacy intrinsic fragile : Bool) :
    let candidate := inCustody = true ∧ ((formatStudy = true ∧ inadequacy = true) ∨ intrinsic = true)
    let original := candidate ∧ fragile = false
    ((candidate ∧ ¬original ↔ inCustody = true ∧ ((formatStudy = true ∧ inadequacy = true) ∨ intrinsic = true) ∧ fragile = true) ∧ (original ∧ intrinsic = false → formatStudy = true ∧ inadequacy = true)) := by
  dsimp only
  grind

--@ 17397 17398 17400 | 公共记录安全原片需最新版标准与参考副本，永久或未赋保留期限另须复制母本 | 固定原片不出借、已知最新版本编号、普通副本不兼母本
theorem microfilmCopy (copies version latest : Nat) (isPublic permanent unassigned master : Bool) :
    let basic := 1≤copies ∧ version=latest
    let extra := (permanent = true ∨ unassigned = true → master = true)
    let condition := isPublic = true → basic ∧ extra
    ((isPublic = true ∧ basic ∧ ¬condition) ↔ isPublic = true ∧ 1≤copies ∧ version=latest ∧ (permanent = true ∨ unassigned = true) ∧ master = false) := by
  dsimp only
  grind

--@ 17403 | 小于百全检，至少百件按百与千分一较大者，恰在超十万件时比例分支超百 | 检查间隔近两年，件数按精确比例比较不猜零头取整，样本乘千
theorem filmSample (total : Nat) :
    let scaled := if total<100 then 1000*total else max 100000 total
    (scaled>100000 ↔ total>100000) ∧ (scaled=1000*total ↔ total≤100) := by
  dsimp only
  split <;> omega


--@ 17552 17553 17555 | 州有地调查一般申请语句与不改变现场的专项豁免并读，改变物理或关联环境时不再享豁免 | 固定地类和调查身份，后者含其余一切改变，非破坏仍建议书面通知，不推其他审批
theorem fieldExemption (physical otherChange permit notified : Bool) :
    let destructive := physical = true ∨ otherChange = true
    let reconciled := destructive → permit = true
    ((reconciled ∧ permit = false) ↔ physical = false ∧ otherChange = false ∧ permit = false) ∧ (reconciled ∧ permit = false ∧ notified = false → ¬destructive) := by
  dsimp only
  grind

--@ 17554 17562 | 邀合格人员或缩小范围能分别修复团队不足，仍须取得业主同意并附人员图表 | 仅以两种修复措施都足以补缺为假设，余图件和日程在案，非保证核准
theorem teamChange (newMember narrower ownerAgrees chart : Bool) :
    let cured := newMember = true ∨ narrower = true
    let complete := cured ∧ ownerAgrees = true ∧ chart = true
    (complete ∧ ¬(newMember = true ∧ narrower = true) ↔ newMember ≠ narrower ∧ ownerAgrees = true ∧ chart = true) := by
  dsimp only
  grind

--@ 17558 17559 | 提交双份报告并遵守期限不替代人类遗骸特别许可及迫切不可逆威胁要求 | 分别检验报告和特别许可路径，不视威胁为充分条件，不推可实施
theorem permitSeparate (copies submitted due : Nat) (special imminent irreversible : Bool) :
    let report := 2≤copies ∧ submitted≤due
    let threshold := special = true ∧ imminent = true ∧ irreversible = true
    (report ∧ ¬threshold ↔ 2≤copies ∧ submitted≤due ∧ (special = false ∨ imminent = false ∨ irreversible = false)) := by
  dsimp only
  grind

--@ 17552 17560 | 合规许可取得标本归州，违规取得标本没收，两种结果来源不同但在二分域均归州 | 是否属于违规独立给定，排除所有其他权属争议，观测归属而非责任
theorem specimenRule (compliant violation collected : Bool) :
    (compliant ≠ violation) → let title := compliant = true ∧ collected = true
    let forfeiture := violation = true ∧ collected = true
    ((title ∨ forfeiture ↔ collected = true) ∧ ¬(title ∧ forfeiture)) := by
  dsimp only
  grind

--@ 17565 17566 17569 | 新程序覆盖间接影响，私人方已通知可免重复，且必须先于封死替代的决定 | 固定1988年12月5日及后、部分州资助私案、状态确认、无其他影响或例外、只问双方单一通知
theorem projectImpact (notification locked : Nat) (direct indirect byApplicant byState : Bool) :
    let exposure := direct = true ∨ indirect = true
    let adequate := exposure → ((byApplicant = true ∨ byState = true) ∧ notification<locked)
    ((direct = false ∧ indirect = true ∧ byState = false ∧ adequate) ↔ direct = false ∧ indirect = true ∧ byState = false ∧ byApplicant = true ∧ notification<locked) := by
  dsimp only
  grind

--@ 17567 17568 | 仅查年表会漏掉年后新增登记且出售无妥善保护条件的潜在不利样本 | 固定每周及累积更新已纳入，出售仅是举例因素，非最终影响判断
theorem updatedInventory (annual added sale safeguards : Bool) :
    let risk := sale = true ∧ safeguards = false
    let allListed := annual = true ∨ added = true
    ((allListed ∧ risk) ∧ ¬(annual = true ∧ risk) ↔ annual = false ∧ added = true ∧ sale = true ∧ safeguards = false) := by
  dsimp only
  grind

--@ 17571 17570 17573 | 签回的程序协议草案列会六十日要求及依法公开建议，均不能解除未通知项目的资助阻断 | 固定一项仍须个案通知的项目，草案非有效豁免，阻断到委员会声明不损目的
theorem programHearing (received meeting : Nat) (allowed shared failure cleared : Bool) :
    let agenda := received≤meeting ∧ meeting≤received+60
    let outreach := allowed = true → shared = true
    let hold := failure = true ∧ cleared = false
    (agenda ∧ outreach ∧ hold ↔ received≤meeting ∧ meeting-received≤60 ∧ (allowed = false ∨ shared = true) ∧ failure = true ∧ cleared = false) := by
  dsimp only
  grind


--@ 17269 17270 17276 | 采用无纸系统仍需开门日提取，授权传输可在闭门时送达，普通电邮不在此列 | 固定无纸系统操作者，考察采用选项、提取下限与可传输三者同时满足
theorem transmissionAndReceipt (checks : Nat) (alternateOnly worksToday emailOnly outage authorized : Bool) :
    let retrieve := worksToday = true → 1≤checks
    let transmit := emailOnly = false ∧ outage = false ∧ authorized = true
    ((alternateOnly = true ∧ retrieve ∧ transmit ∧ checks=0) ↔ alternateOnly = true ∧ worksToday = false ∧ emailOnly = false ∧ outage = false ∧ authorized = true ∧ checks=0) := by
  dsimp only
  grind

--@ 17309 17305 17306 | 复核数据录入时，原件错、誊录错可能并存，机关纠正录入后仍与真实住址有别恰在原件错误 | 唯一债务人地址，独立复核比对原表，三个代码代表地址，发现誊录异处并全部校回
theorem addressReview (truth formValue recorded : Nat) :
    let corrected := if recorded≠formValue then formValue else recorded
    ((corrected≠truth ↔ formValue≠truth) ∧ (recorded=truth ∧ formValue≠truth → corrected≠truth ∧ recorded≠formValue)) := by
  dsimp only
  grind

--@ 17374 17373 | 州务卿或受委任者负责与检察长合作监督，机关违规时另有检察长请求禁令路径 | 固定实际监督者身份和配合履行情况，举证达标另论
theorem monitoringRoles (secretary designee cooperates violation : Bool) :
    let mechanism := (secretary = true ∨ designee = true) ∧ cooperates = true
    ((violation = true ∧ ¬mechanism) ↔ violation = true ∧ ((secretary = false ∧ designee = false) ∨ cooperates = false)) ∧ (mechanism ∧ violation = false → cooperates = true) := by
  dsimp only
  grind

--@ 17284 17304 17294 | 仅凭档号不能推断届期；闰日备案普通第五年与特别第三十年均按三月一日且一次续展后仍差二十五年 | 给定相同闰日的两件非输送企业记录，仅问周年及两种记录同时续期
theorem leapDate (year recordOne recordTwo : Nat) (continued : Bool) :
    let extra := if continued = true then 5 else 0
    let ordinaryMarch := year+5+extra
    let specialMarch := year+30+extra
    (ordinaryMarch+25=specialMarch) ∧ (recordTwo<recordOne → ¬(specialMarch<ordinaryMarch)) := by
  dsimp only
  omega

--@ 17209 17213 | 成品软件与定制软件均进入技术采购，主管批准仍须采购方法另核 | 固定两个互斥软件来源，已完成采购方式预审、主管审查，其他批准齐备
theorem procurementCoordinator (commodity customSoftware director methodApproved : Bool) :
    let request := commodity = true ∨ customSoftware = true
    let prerequisites := request ∧ director = true ∧ methodApproved = true
    ((request ∧ director = true ∧ ¬prerequisites) ↔ (commodity = true ∨ customSoftware = true) ∧ director = true ∧ methodApproved = false) ∧ (commodity = true ∧ prerequisites → methodApproved = true) := by
  dsimp only
  grind

--@ 17112 17107 17108 | 晚于申报室关闭时间时现场送件与普通邮件均不符合授权传输，传真或网站仍受维护限制 | 工作日十六时之后，普通邮件指电邮，不讨论邮政
theorem llcChannel (minute : Nat) (courier email fax web maintenance : Bool) :
    960<minute → minute<1440 → let office := courier = true ∧ 525≤minute ∧ minute<960
    let online := (fax = true ∨ web = true) ∧ maintenance = false
    ((office ∨ online) ↔ (fax = true ∨ web = true) ∧ maintenance = false) ∧ (email = true ∧ fax = false ∧ web = false → ¬(office ∨ online)) := by
  dsimp only
  grind


def filingOutcome (months : Nat) (issued : Bool) : Bool :=
  decide (6 < months) || issued

def reportPair (useGuide : Bool) (months : Nat) (conversion merger : Bool) : Prop :=
  ∃ current prior : Bool,
    filingOutcome months (if useGuide then prior else current) = conversion ∧
    filingOutcome months prior = merger

--@ 17166 17169 | 未超过六个月的整月点，分看两种假设交易时每个年报要求都可真可假，合看时指南只产生对角，规章产生四组合 | 未完财年，完整旧报，假定两段增发独立可行，比较同一企业两个反事实交易，合并取被吸收一方
theorem annualJoint (n : Nat) (early : n ≤ 6) (c m : Bool) :
    reportPair false n c m ∧
    reportPair true n c c ∧ reportPair true n m m ∧
    (reportPair true n c m ↔ c = m) := by
  have no : ¬6 < n := by omega
  have pureChoice (i : Bool) : filingOutcome n i = i := by simp [filingOutcome, no]
  refine ⟨⟨c, m, pureChoice c, pureChoice m⟩, ⟨false, c, pureChoice c, pureChoice c⟩,
    ⟨false, m, pureChoice m, pureChoice m⟩, ?_⟩
  constructor
  · rintro ⟨_, prior, hc, hm⟩
    exact hc.symm.trans hm
  · intro h
    subst m
    exact ⟨false, c, pureChoice c, pureChoice c⟩

--@ 17166 17169 | 六个月后无论两期有无增发，规章和指南的两项答案都被时间条件锁定为真 | 同一两项假设交易，观察当期年报要求，不问是否另有拒收理由
theorem annualLate (n : Nat) (late : 6 < n) (guide c m : Bool) :
    reportPair guide n c m ↔ c = true ∧ m = true := by
  simp [reportPair, filingOutcome, late, eq_comm]


--@ 17292 17293 17296 | 债务人改名保留原键并新增、移转增受让人键，异议声明只增加文件链接，三类均不按续展延长 | 固定原转让人已在，两个不同新名，三者各至多一件；对照假定任一联系文件皆误延五年
theorem indexEvents (keys lapse recordCount : Nat) (renamed assignment claim : Bool) :
    let names := keys + (if renamed = true then 1 else 0) + (if assignment = true then 1 else 0)
    let links := recordCount + (if renamed = true then 1 else 0) + (if assignment = true then 1 else 0) + (if claim = true then 1 else 0)
    let erroneous := if recordCount<links then lapse+5 else lapse
    ((keys + links > recordCount + names ↔ claim = true) ∧ (names=keys+2 ↔ renamed = true ∧ assignment = true) ∧ (erroneous=lapse ↔ renamed = false ∧ assignment = false ∧ claim = false)) := by
  dsimp only
  grind

--@ 16974 16976 16975 | 驳回动议获准且为终局时须寄理由，复议自收到后三十天内提出且不自动停止 | 固定决定已寄、期末开门、申请附必要陈述，漏寄理由为另一瑕疵，不推复议失权
theorem finalMotion (sent received moved : Nat) (granted finalOrder stay reasonsEnclosed : Bool) :
    sent≤received → received<moved → let gate := granted = true ∧ finalOrder = true ∧ moved≤received+30
    let mailDefect := granted = true ∧ finalOrder = true ∧ reasonsEnclosed = false
    ((gate ∧ stay = false ∧ ¬moved≤sent+30) ↔ granted = true ∧ finalOrder = true ∧ stay = false ∧ sent+30<moved ∧ moved≤received+30) ∧ (gate ∧ reasonsEnclosed = false → mailDefect) := by
  dsimp only
  grind

--@ 17564 17569 17574 | 笼统通知与充分文件两口径产生时限差，须初次未交应附拆除说明且补件较晚 | 固定仅缺该说明会使文件不充分，其余齐全，未推机关实际迟延
theorem completeNotification (initial supplement answered : Nat) (demolition described : Bool) :
    initial≤supplement → supplement≤answered → let complete := if demolition = true ∧ described = false then supplement else initial
    ((answered≤complete+30 ∧ ¬answered≤initial+30) ↔ demolition = true ∧ described = false ∧ initial+30<answered ∧ answered≤supplement+30 ∧ initial<supplement) := by
  dsimp only
  grind

end MA.Registry65
#print axioms MA.Registry65.officialWaiver
#print axioms MA.Registry65.misrouteMail
#print axioms MA.Registry65.submissionWindow
#print axioms MA.Registry65.retroCorrect
#print axioms MA.Registry65.cardAuthorization
#print axioms MA.Registry65.extractRate
#print axioms MA.Registry65.recordsMoved
#print axioms MA.Registry65.protestAfterWeekend
#print axioms MA.Registry65.registeredOffice
#print axioms MA.Registry65.agentGap
#print axioms MA.Registry65.certificatePath
#print axioms MA.Registry65.outboundService
#print axioms MA.Registry65.dualConversion
#print axioms MA.Registry65.conversionRestatement
#print axioms MA.Registry65.mergerContrast
#print axioms MA.Registry65.amendmentAction
#print axioms MA.Registry65.shareExchange
#print axioms MA.Registry65.earlyDissolution
#print axioms MA.Registry65.dissolutionVotes
#print axioms MA.Registry65.reserveRevoke
#print axioms MA.Registry65.pairedRevocation
#print axioms MA.Registry65.taxCertificate
#print axioms MA.Registry65.registrationFirstChange
#print axioms MA.Registry65.unavailableName
#print axioms MA.Registry65.exitCost
#print axioms MA.Registry65.majorityLlp
#print axioms MA.Registry65.foreignProfessional
#print axioms MA.Registry65.reservedLlp
#print axioms MA.Registry65.moveAndRemove
#print axioms MA.Registry65.standingVsRegistration
#print axioms MA.Registry65.recordHours
#print axioms MA.Registry65.managerDispensation
#print axioms MA.Registry65.formAndException
#print axioms MA.Registry65.duplicateEnvelope
#print axioms MA.Registry65.businessCombination
#print axioms MA.Registry65.nameAvailability
#print axioms MA.Registry65.certificateHistory
#print axioms MA.Registry65.restatement
#print axioms MA.Registry65.windingUp
#print axioms MA.Registry65.agentPresumption
#print axioms MA.Registry65.restoreApplications
#print axioms MA.Registry65.substitutedFacts
#print axioms MA.Registry65.officeAssignment
#print axioms MA.Registry65.deliveryCutoff
#print axioms MA.Registry65.paperVsFax
#print axioms MA.Registry65.feePartitions
#print axioms MA.Registry65.bulkRecords
#print axioms MA.Registry65.xmlAccess
#print axioms MA.Registry65.partialIndex
#print axioms MA.Registry65.optionalWarning
#print axioms MA.Registry65.noticeDuties
#print axioms MA.Registry65.correctionPurchaser
#print axioms MA.Registry65.sequenceCannotDate
#print axioms MA.Registry65.fieldChange
#print axioms MA.Registry65.unnamedTrust
#print axioms MA.Registry65.continuationWindow
#print axioms MA.Registry65.bankruptcyLapse
#print axioms MA.Registry65.terminationArchive
#print axioms MA.Registry65.mistypedAddress
#print axioms MA.Registry65.archiveSearch
#print axioms MA.Registry65.searchCopies
#print axioms MA.Registry65.deadlineSource
#print axioms MA.Registry65.withdrawalConsent
#print axioms MA.Registry65.interventionRight
#print axioms MA.Registry65.factsNotice
#print axioms MA.Registry65.hearingWeek
#print axioms MA.Registry65.twoLetters
#print axioms MA.Registry65.jointHearing
#print axioms MA.Registry65.scopeIndexed
#print axioms MA.Registry65.copySearch
#print axioms MA.Registry65.objectionContact
#print axioms MA.Registry65.contractDuties
#print axioms MA.Registry65.auditException
#print axioms MA.Registry65.systemUpdate
#print axioms MA.Registry65.consentFile
#print axioms MA.Registry65.emergencyNotice
#print axioms MA.Registry65.privacyDelta
#print axioms MA.Registry65.personalPublic
#print axioms MA.Registry65.personnelBar
#print axioms MA.Registry65.compulsoryNotice
#print axioms MA.Registry65.findMine
#print axioms MA.Registry65.denialBeforeAccess
#print axioms MA.Registry65.reviewBound
#print axioms MA.Registry65.constructiveDenial
#print axioms MA.Registry65.civilTrack
#print axioms MA.Registry65.libraryIncorporation
#print axioms MA.Registry65.entityTrack
#print axioms MA.Registry65.localReview
#print axioms MA.Registry65.phoneCheck
#print axioms MA.Registry65.voterAmendment
#print axioms MA.Registry65.outOfStateMerger
#print axioms MA.Registry65.evidenceReplacement
#print axioms MA.Registry65.annualPenalty
#print axioms MA.Registry65.trustDeclaration
#print axioms MA.Registry65.trustDates
#print axioms MA.Registry65.trusteeEnd
#print axioms MA.Registry65.productGuarantee
#print axioms MA.Registry65.warrantyFile
#print axioms MA.Registry65.warrantyUpdate
#print axioms MA.Registry65.itPlan
#print axioms MA.Registry65.emergencyPaths
#print axioms MA.Registry65.regulationCalendar
#print axioms MA.Registry65.registerBoundary
#print axioms MA.Registry65.settleBeforeCharge
#print axioms MA.Registry65.officerPower
#print axioms MA.Registry65.appearancePaper
#print axioms MA.Registry65.motionConference
#print axioms MA.Registry65.participant
#print axioms MA.Registry65.openOrder
#print axioms MA.Registry65.supervisoryWaiver
#print axioms MA.Registry65.complaintPath
#print axioms MA.Registry65.charitableScope
#print axioms MA.Registry65.municipalAdvice
#print axioms MA.Registry65.portalExit
#print axioms MA.Registry65.uForms
#print axioms MA.Registry65.safeHarbor
#print axioms MA.Registry65.fundDates
#print axioms MA.Registry65.addressPrivacy
#print axioms MA.Registry65.shortClock
#print axioms MA.Registry65.postReview
#print axioms MA.Registry65.dailyForfeiture
#print axioms MA.Registry65.professionalControl
#print axioms MA.Registry65.professionalReports
#print axioms MA.Registry65.changingProfession
#print axioms MA.Registry65.foreignProfession
#print axioms MA.Registry65.foreignRevocation
#print axioms MA.Registry65.reverseCoat
#print axioms MA.Registry65.flagTolerance
#print axioms MA.Registry65.governorTrim
#print axioms MA.Registry65.displayOrder
#print axioms MA.Registry65.advanceOpinion
#print axioms MA.Registry65.archivalAccess
#print axioms MA.Registry65.microfilmCopy
#print axioms MA.Registry65.filmSample
#print axioms MA.Registry65.fieldExemption
#print axioms MA.Registry65.teamChange
#print axioms MA.Registry65.permitSeparate
#print axioms MA.Registry65.specimenRule
#print axioms MA.Registry65.projectImpact
#print axioms MA.Registry65.updatedInventory
#print axioms MA.Registry65.programHearing
#print axioms MA.Registry65.transmissionAndReceipt
#print axioms MA.Registry65.addressReview
#print axioms MA.Registry65.monitoringRoles
#print axioms MA.Registry65.leapDate
#print axioms MA.Registry65.procurementCoordinator
#print axioms MA.Registry65.llcChannel
#print axioms MA.Registry65.annualJoint
#print axioms MA.Registry65.annualLate
#print axioms MA.Registry65.indexEvents
#print axioms MA.Registry65.finalMotion
#print axioms MA.Registry65.completeNotification
