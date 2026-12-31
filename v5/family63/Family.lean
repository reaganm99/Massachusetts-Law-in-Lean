import Std
namespace MA.Family63

--@ 41185 41194 41207 41244 | 男方再娶前妻之母的双向亲属表与姻亲阻却延续 | 仅原婚死亡或离婚已经终止，撤销原因离婚单列；本州，无其他障碍
theorem affinityEnds (byDeath voidGround : Bool) :
    let byDivorce := byDeath = false
    let continues := byDeath = true ∨ (byDivorce ∧ voidGround = false)
    (¬continues ↔ byDeath = false ∧ voidGround = true) ∧ (byDeath = true → continues) := by
  dsimp only
  grind

--@ 41186 41244 41189 | 兄妹禁婚在本州无需判决即无效，外州举行另问居住及继续居住意图；§15子女表述以宣告为前提 | 均为禁婚及本州法明定无效，限§10入口，不推子女待遇
theorem kinVenue (localRite lives intends decree : Bool) :
    let voidRoute := localRite = true ∨ (localRite = false ∧ lives = true ∧ intends = true)
    let textChild := voidRoute ∧ decree = true
    (¬voidRoute ↔ localRite = false ∧ (lives = false ∨ intends = false)) ∧ (localRite = true → (¬textChild ↔ decree = false)) := by
  dsimp only
  grind

--@ 41188 41192 | 州外结婚准予宣告的双住所或五年路径及婚姻无效后未成年子女令权限 | 固定已证明无效、无专为判决迁入，命令须另满足管辖及裁量
theorem annulVenue (years : Nat) (thenDomicile nowDomicile issued : Bool) :
    let entry := (thenDomicile = true ∧ nowDomicile = true) ∨ years≥5
    let later := entry ∧ issued = true
    (years<5 → (later ↔ thenDomicile = true ∧ nowDomicile = true ∧ issued = true)) ∧ (entry ∧ ¬later ↔ entry ∧ issued = false) := by
  dsimp only
  grind

--@ 41190 41191 | 判令无效时§16与§17对有能力一方的子女文字另有信念及时间门槛 | 限未达龄与前婚二择一，另方有能力，信念已由法院认定，不作现代亲子身份结论
theorem voidReasons (nonage finding bornBefore begottenBefore : Bool) :
    let clause := nonage = true ∨ (nonage = false ∧ finding = true ∧ (bornBefore = true ∨ begottenBefore = true))
    (¬clause ↔ nonage = false ∧ (finding = false ∨ (bornBefore = false ∧ begottenBefore = false))) ∧ (nonage = false → bornBefore = false → (clause ↔ finding = true ∧ begottenBefore = true)) := by
  dsimp only
  grind

--@ 41219 41242 | 前婚尚存时后婚的补正只从阻却解除时起，事前单有善意不足 | 合法仪式及婚后共同生活，排除208其他路径，双方中至少一方各时点满足相应善意
theorem impedimentLift (lift observe : Nat) (initialGood continued laterGood : Bool) :
    let valid := initialGood = true ∧ lift≤observe ∧ continued = true ∧ laterGood = true
    (initialGood = true → continued = true → laterGood = true → (¬valid ↔ observe<lift)) ∧ (observe=lift → (valid ↔ initialGood = true ∧ continued = true ∧ laterGood = true)) := by
  dsimp only
  grind

--@ 41193 41204 41206 41208 | 三日等待普通路径和新移民、法官及临终请求例外差集 | 已先申报且时距不逾六十日，日历日，新移民指一方五日内，临终另具紧急情形及权威请求
theorem promptMarriage (day : Nat) (newArrival courtCertificate imminent request : Bool) :
    let quick := newArrival = true ∨ courtCertificate = true ∨ (imminent = true ∧ request = true)
    let issue := day≤60 ∧ (day≥3 ∨ quick)
    (issue ∧ day<3 ↔ day<3 ∧ quick) ∧ (day≥3 → (issue ↔ day≤60)) := by
  dsimp only
  grind

--@ 41208 | 居住地相同类别须双申请、异类由居民申请，两人都符合时不存在单方捷径 | 仅举证前申请人组合，异类要求至少有居民申请，不裁判共同递交
theorem petitioners (residentA residentB appliesA appliesB : Bool) :
    let qualify := ((residentA = true ∧ residentB = true ∨ residentA = false ∧ residentB = false) ∧ appliesA = true ∧ appliesB = true) ∨ (residentA = true ∧ residentB = false ∧ appliesA = true) ∨ (residentA = false ∧ residentB = true ∧ appliesB = true)
    (appliesB = false → (qualify ↔ residentA = true ∧ residentB = false ∧ appliesA = true)) ∧ (appliesA = true → appliesB = true → qualify) := by
  dsimp only
  grind

--@ 41195 41202 | 军人或羁押单方申报不能替代双方同意，未缔婚始有取消记录路径 | 无病假替代，系法定羁押，未经同意人姓名被用，另须申请通知听审
theorem noticeConsent (armed domicile custodial consent married : Bool) :
    let single := (armed = true ∧ domicile = true) ∨ custodial = true
    let wrong := consent = false
    let cancellation := wrong ∧ married = false
    (single ∧ wrong ∧ ¬cancellation ↔ ((armed = true ∧ domicile = true) ∨ custodial = true) ∧ consent = false ∧ married = true) ∧ (domicile = false → (single ↔ custodial = true)) := by
  dsimp only
  grind

--@ 41195 41203 41235 | 领养当事人申报须含养亲、可加原亲，另报不得本地留存，假誓另有百元罚额上限 | 固定另报已传送且有§20假誓，罚额仅查上界
theorem recordSeparation (fine : Nat) (adoptive birthNames retains : Bool) :
    let names := (adoptive = true ∧ birthNames = true) ∨ (adoptive = true ∧ birthNames = false)
    let handling := names ∧ retains = false
    (handling ∧ fine≤100 ↔ adoptive = true ∧ retains = false ∧ fine≤100) ∧ (retains = true → ¬handling) := by
  dsimp only
  grind

--@ 41200 41201 41243 41212 | 未成年申报、领证及主婚门槛与已婚未成年人诉权相容 | 已婚来自独立适法事实，仅查年龄，§7限特定主婚人，§25限列举之程序
theorem ageRemedy (ageA ageB : Nat) (married : Bool) :
    let canReceive := ageA≥18 ∧ ageB≥18
    let canIssue := min ageA ageB ≥ 18
    let noRite := ageA<18 ∨ ageB<18
    let remedyA := ageA<18 ∧ married = true
    (canReceive ↔ canIssue) ∧ (noRite ↔ ¬canIssue) ∧ (remedyA → noRite ∧ ¬canReceive) := by
  dsimp only
  grind

--@ 41212 41214 | 护照前两级材料均难取得才过级序，普通事实豁免不及年龄 | 已满十八、护照有效，前两级分别出生和洗礼原件或认证件，难取得由书记认定
theorem gradeOfAge (birthUnavailable baptismUnavailable reasonableFailure ageFact : Bool) :
    let passport := birthUnavailable = true ∧ baptismUnavailable = true
    let omittable := reasonableFailure = true ∧ ageFact = false
    (passport ∧ ¬omittable ↔ birthUnavailable = true ∧ baptismUnavailable = true ∧ (reasonableFailure = false ∨ ageFact = true)) ∧ (ageFact = true → ¬omittable) := by
  dsimp only
  grind

--@ 41200 41212 41236 | §53同时违反与择一违反的两种读法仅在单项违反时区分 | 对已发证，受理及发证日可能不同，未验证一项为§33A独立违反；百元仅上界
theorem clerkConjunction (fine : Nat) (receivedMinor underAtIssue proofMissing : Bool) :
    let violation := underAtIssue = true ∨ proofMissing = true
    let strict := receivedMinor = true ∧ violation ∧ fine≤100
    let either := (receivedMinor = true ∨ violation) ∧ fine≤100
    (either ∧ ¬strict ↔ fine≤100 ∧ ((receivedMinor = true ∧ underAtIssue = false ∧ proofMissing = false) ∨ (receivedMinor = false ∧ violation))) ∧ (strict → either) := by
  dsimp only
  grind

--@ 41209 41221 41237 | 证书退回后主婚人填错仍登记索引并纠正，擅改仍触罚额门槛 | 假设发生改动，方向和程度均须在许可内，错误已发现
theorem correctionForm (fine : Nat) (returned manner extent : Bool) :
    let ordered := returned = true ∧ manner = true ∧ extent = true
    let exposed := ¬ordered ∧ fine≤100
    (returned = true → (exposed ↔ (manner = false ∨ extent = false) ∧ fine≤100)) ∧ (returned = false → (exposed ↔ fine≤100)) := by
  dsimp only
  grind

--@ 41204 41240 | 持证未用逾期未还与逾期主婚是两个不同责任人，只用在边界次日跨线 | 已取证，第六十日或以后分别观察，未用情形无后用，金额只查上限
theorem staleCertificate (day fine : Nat) (used returnedByDeadline : Bool) :
    let performer := used = true ∧ day>60
    let holder := used = false ∧ returnedByDeadline = false ∧ day>60
    ¬(performer ∧ holder) ∧ ((performer ∨ holder) ∧ fine≤10 ↔ 61≤day ∧ (used = true ∨ returnedByDeadline = false) ∧ fine≤10) := by
  dsimp only
  grind

--@ 41215 41223 41226 | 外国领事主持的法定效力及副本初证不当然等于拒存后命令路径 | 合格本州居民后居美国，假定由美领事或外交人员合法主持，无其他障碍；向原住所提交副本
theorem foreignRecord (copyOrCertificate refusal hearing orderGiven : Bool) :
    let firstProof := copyOrCertificate = true
    let compel := copyOrCertificate = true ∧ refusal = true ∧ hearing = true ∧ orderGiven = true
    (firstProof ∧ ¬compel ↔ copyOrCertificate = true ∧ (refusal = false ∨ hearing = false ∨ orderGiven = false)) ∧ (compel → firstProof) := by
  dsimp only
  grind

--@ 41217 41218 | 居民治安法官兼市镇书记有独立主婚资格，走指定路径两种证费相差二十五美元 | 排除其他职务，指定资格另经证书并完成手续
theorem jpAuthority (fee : Nat) (townClerk designation certificate qualified : Bool) :
    let price := if townClerk = true then 25 else 50
    let route := townClerk = true ∨ (designation = true ∧ certificate = true ∧ qualified = true)
    (route ∧ townClerk = false ↔ townClerk = false ∧ designation = true ∧ certificate = true ∧ qualified = true) ∧ (fee=price → ((fee=25 ↔ townClerk = true) ∧ (townClerk = false → fee=25+25))) := by
  dsimp only
  grind

--@ 41216 41195 41214 | 张贴维持清单不免当事人宣誓，合理怀疑时书记可另接具结补证 | 限清单已供应，独立问宣誓及核查，不替年龄证明，书记确实选择接受
theorem postedList (posted maintained oath doubts depositions : Bool) :
    let office := posted = true ∧ maintained = true
    let checked := oath = true ∧ (doubts = false ∨ depositions = true)
    (office ∧ ¬checked ↔ posted = true ∧ maintained = true ∧ (oath = false ∨ (doubts = true ∧ depositions = false))) ∧ (checked → oath = true) := by
  dsimp only
  grind

--@ 41220 41239 25763 | 新制父母出生或收养名及婚次为记录项目，次月十日内返证；记录与返证双疏失落入二十至百元范围 | 2025年11月20日后，其他项完备，返证限次月，双疏失仅充分条件
theorem recordReturn (day amount : Nat) (parentNames sequence : Bool) :
    let recordOk := parentNames = true ∧ sequence = true
    let defect := ¬recordOk ∧ day>10
    ((recordOk ∧ day≤10) → ¬defect) ∧ (defect ∧ 20≤amount ∧ amount≤100 ↔ (parentNames = false ∨ sequence = false) ∧ day≥11 ∧ 20≤amount ∧ amount<101) := by
  dsimp only
  grind

--@ 41222 41230 41231 | 无权主婚与未依法取证分别触发不同制裁，善意保护婚姻不排除无权者责任 | 假称有权、已圆房、其他合法，仅测试无权或申报瑕疵；不把全部未取证认作可补
theorem goodFaithRite (fine jailMonths : Nat) (authorized claimA claimB noncompliant : Bool) :
    let saved := claimA = true ∨ claimB = true
    let first := authorized = false ∧ fine≤500 ∧ jailMonths≤12
    let second := authorized = true ∧ noncompliant = true ∧ fine≤500 ∧ jailMonths=0
    ¬(first ∧ second) ∧ (saved ∧ first ∧ jailMonths>0 ↔ (claimA = true ∨ claimB = true) ∧ authorized = false ∧ fine≤500 ∧ 0<jailMonths ∧ jailMonths≤12) := by
  dsimp only
  grind

--@ 41224 41225 41227 | 传闻名声或婚姻同居可供推断，不能取代凭合法证书支付的条件 | 固定均合法主婚，依法保存记录为初证，合式证书均已收且经授权照付，每季人数
theorem recordPayment (first second third fourth : Nat) (recorded repute cohabit : Bool) :
    let proof := recorded = true ∨ repute = true ∨ cohabit = true
    let cents := 25*first+25*second+25*third+25*fourth
    (proof ∧ recorded = false ↔ recorded = false ∧ (repute = true ∨ cohabit = true)) ∧ (cents≥100 ↔ first+second+third+fourth≥4) := by
  dsimp only
  grind

--@ 41228 41229 41202 | 违婚约、疏离感情及通奸三类请求不能独立维持，不排除另据无同意冒名申报请求 | 仅列举请求，不含订婚礼物返还，§26适用事实已证
theorem abolishedClaims (promise alienation conversation unauthorizedNotice : Bool) :
    let anyFiled := promise = true ∨ alienation = true ∨ conversation = true ∨ unauthorizedNotice = true
    let barredOnly := (promise = true ∨ alienation = true ∨ conversation = true) ∧ unauthorizedNotice = false
    (anyFiled ∧ ¬barredOnly ↔ unauthorizedNotice = true) ∧ (barredOnly → anyFiled) := by
  dsimp only
  grind

--@ 41234 41243 41202 | 未达龄主婚或未经同意代报任一违规，须另查一年内投诉与并罚上限 | 同一人只查至少一项触发，法定主婚职类，期限由外部给定，排除刑期合并
theorem complaintTrigger (age fine months : Nat) (withoutConsent timely : Bool) :
    let violation := age<18 ∨ withoutConsent = true
    let bounds := fine≤500 ∧ months≤12
    (withoutConsent = false → (violation ∧ timely = true ∧ bounds ↔ age≤17 ∧ timely = true ∧ fine≤500 ∧ months≤12)) ∧ (timely = false → ¬(violation ∧ timely = true)) := by
  dsimp only
  grind

--@ 41241 | 治安法官用无州徽名片例外和一般发行出版物以外广告的十至百元区间区分 | 限列举内容和有权主婚者，名片与刊物互斥，不推带徽必罚
theorem advertisingCard (fine : Nat) (card emblem circulation : Bool) :
    let safe := (card = true ∧ emblem = false) ∨ (card = false ∧ circulation = true)
    let other := card = false ∧ circulation = false
    (other ∧ 10≤fine ∧ fine≤100 → ¬safe) ∧ (card = true → (¬safe ↔ emblem = true)) := by
  dsimp only
  grind


--@ 41246 41263 41273 | 一年遗弃中恶意暂返不能重置时钟，死讯推定及双方均有事由均不独立阻断 | 固定自愿无正当理由、无同意、不返意图、无同居；死讯仅推定
theorem desertionClock (months : Nat) (attemptBadReturn presumedDeath counterCause : Bool) :
    let core := months≥12
    let mistaken := core ∧ attemptBadReturn = false ∧ presumedDeath = false ∧ counterCause = false
    (core ∧ ¬mistaken ↔ months>11 ∧ (attemptBadReturn = true ∨ presumedDeath = true ∨ counterCause = true)) ∧ (mistaken → core) := by
  dsimp only
  grind

--@ 41248 41297 41311 | 追加第三者获准时宣誓材料有列举阅卷人，统计表非一般公开且初报另有IVD通道 | 三者分卷，限明列访问权，不扩充第三者至统计表
theorem restrictedRecord (counsel party named agency : Bool) :
    let inspect := counsel = true ∨ party = true ∨ named = true
    let initialAgency := agency = true
    (inspect ∧ ¬initialAgency ↔ agency = false ∧ (counsel = true ∨ party = true ∨ named = true)) ∧ (counsel = false → party = false → named = false → agency = true → initialAgency ∧ ¬inspect) := by
  dsimp only
  grind

--@ 41249 41250 41251 41309 | 受托扣押须按离婚管辖且特规优先，末同居县仍有一人时另一县须另看移送 | 限婚后事由、配偶扶养、有明示金额及扣押指示，受托人副本送达，无另案规则
theorem attachmentCounty (postMarriage served remains lastCounty transferApproved : Bool) :
    let ordinary := remains = false ∨ lastCounty = true
    let hearing := ordinary ∨ transferApproved = true
    let combined := postMarriage = true ∧ served = true ∧ hearing
    (combined ∧ ¬ordinary ↔ postMarriage = true ∧ served = true ∧ remains = true ∧ lastCounty = false ∧ transferApproved = true) ∧ (combined → served = true) := by
  dsimp only
  grind

--@ 41252 41253 | 被告精神疾病致无能力须监护人，法院调查律师由州支付；双方费用条件分立 | 固定调查任命及核费，公款须司法证明，私方须令
theorem legalExpenses (guardianFee guardianCost attorneyFee approved : Nat) (incapable orderPay certificate : Bool) :
    let personal := if incapable = true ∧ orderPay = true then guardianFee+guardianCost else 0
    let statePay := if certificate = true then attorneyFee+approved else 0
    (personal>0 ∧ statePay=0 ↔ incapable = true ∧ orderPay = true ∧ guardianFee+guardianCost>0 ∧ (certificate = false ∨ attorneyFee+approved=0)) := by
  dsimp only
  grind

--@ 41254 41260 41279 | 诉中赡养或续留期间扶养且未入私团保，若可保须作覆盖安排，不许以保费减额 | 固定配偶对象、可保已认定；只验成本转嫁错算
theorem healthCosts (ordered premium : Nat) (temporary continued inGroup : Bool) :
    let trigger := (temporary = true ∨ continued = true) ∧ inGroup = false
    let lower := ordered-premium
    (trigger ∧ lower≠ordered ↔ (temporary = true ∨ continued = true) ∧ inGroup = false ∧ ordered>0 ∧ premium>0) ∧ lower≤ordered := by
  dsimp only
  grind

--@ 41255 41256 41261 | 守护人可求进一步保护，儿童次友可求照护；拒判离婚且有正当分居认定的后续路径另计 | 限三种申请身份，假设裁量事实足够，非自动授予
theorem interimPetitions (party guardian nextFriend denied justified : Bool) :
    let protect := (party = true ∨ guardian = true) ∧ denied = false
    let interim := (party = true ∨ nextFriend = true) ∧ denied = false
    let later := denied = true ∧ justified = true
    (protect ∧ ¬interim ↔ denied = false ∧ party = false ∧ guardian = true ∧ nextFriend = false) ∧ ¬(later ∧ (interim ∨ protect)) := by
  dsimp only
  grind

--@ 41257 41262 41265 | 共同申请初准后三十日入暂判，再九十日终局；获准修改不重启 | 合格协议至迟起诉后九十日提交、听审后及时认定，无撤回或另令，按日差无顺延
theorem approvalToRemarry (approval changeDay checkDay : Nat) :
    let entered := approval+30
    let absoluteDay := entered+90
    approval≤changeDay ∧ changeDay<entered → ((absoluteDay≤checkDay ↔ approval+120≤checkDay) ∧ (absoluteDay≤checkDay ∧ checkDay<changeDay+120 ↔ approval+120≤checkDay ∧ checkDay<changeDay+120)) := by
  dsimp only
  omega

--@ 41257 41258 | 共同协议九十日限与改为单方破裂后的六个月原诉时钟分开 | 仅独立时限，单方持续破裂另证，法官仅为对方§1案合并才实际豁免
theorem routeChange (fileDay elapsed afterAmend : Nat) (counter waiver : Bool) :
    let agreement := fileDay≤90
    let ready := elapsed≥6 ∨ (counter = true ∧ waiver = true)
    let delayed := afterAmend≥6 ∨ (counter = true ∧ waiver = true)
    afterAmend≤elapsed → ((ready ∧ ¬delayed ↔ elapsed≥6 ∧ afterAmend<6 ∧ (counter = false ∨ waiver = false)) ∧ (fileDay=90 → agreement ∧ (delayed → ready))) := by
  dsimp only
  grind

--@ 41264 41266 41262 41265 | 准许恢复旧姓不能替代离婚副本双条文或提前开放再婚 | 只算明确允许女性用旧姓的分支，副本已签发，无另令
theorem copyTexts (days : Nat) (nameAllowed hasNisi hasRemarry : Bool) :
    let complete := hasNisi = true ∧ hasRemarry = true
    let canRemarry := days≥90
    (nameAllowed = true ∧ complete ∧ ¬canRemarry ↔ days<90 ∧ nameAllowed = true ∧ hasNisi = true ∧ hasRemarry = true) ∧ (canRemarry ∧ ¬complete ↔ days≥90 ∧ (hasNisi = false ∨ hasRemarry = false)) := by
  dsimp only
  grind

--@ 41267 41269 41279 | 妻通奸获离婚不自动改子女身份且排配偶法定地产权，但可另依财产分配取得 | 固定双方人身管辖及终局，排除独立身份争议，§27只问旧式地产利益
theorem divorceEffects (land award : Nat) (otherChallenge : Bool) :
    let statutoryShare := 0
    let derived := statutoryShare+award
    let statusQuestion := otherChallenge = true
    award≤land → ((derived>0 ∧ ¬statusQuestion ↔ 0<award ∧ otherChallenge = false) ∧ (derived=land ↔ award=land)) := by
  dsimp only
  grind

--@ 41270 | 子女医疗需要独立于数额变动；前次偏离事实未变也只在附加认定齐备时保留 | 固定判后申请，金额差异源于旧反驳，现无其他偏离，保留只问本但书
theorem healthModification (existing guidelines : Nat) (sameFacts unjust best healthNeed : Bool) :
    let protect := sameFacts = true ∧ unjust = true ∧ best = true
    let revise := existing≠guidelines ∧ ¬protect
    let trigger := revise ∨ healthNeed = true
    (trigger ∧ ¬revise ↔ healthNeed = true ∧ (existing=guidelines ∨ protect)) ∧ (existing≠guidelines → sameFacts = true → (¬revise ↔ unjust = true ∧ best = true)) := by
  dsimp only
  grind

--@ 41270 | 成年子女扶养年龄分段中二十一岁引入在学因果，二十三岁终止此入口 | 固定与父母一方同住所且主要依赖，排本科后教育成本
theorem educationCliff (age : Nat) (dependsOnEnrollment : Bool) :
    let path := (18≤age ∧ age<21) ∨ (21≤age ∧ age<23 ∧ dependsOnEnrollment = true)
    (path ↔ 18≤age ∧ age<23 ∧ (age<21 ∨ dependsOnEnrollment = true)) ∧ (age=21 → (path ↔ dependsOnEnrollment = true)) := by
  dsimp only
  grind

--@ 41271 41281 41282 | 无预告监护救济的五日令期不同于迁居令五日听审机会，后者另须两认证副本 | 两项独立紧急认定及法定书面通知已具，限家庭法院，副本问至少足量
theorem emergencyOrders (custodyDays hearingDelay copies : Nat) :
    let care := custodyDays≤5
    let home := hearingDelay≤5 ∧ copies≥2
    (care ∧ ¬home ↔ custodyDays<6 ∧ (5<hearingDelay ∨ copies<2)) ∧ (home ∧ ¬care ↔ hearingDelay≤5 ∧ copies≥2 ∧ 6≤custodyDays) := by
  dsimp only
  omega

--@ 41272 41274 | 州外离婚后在州居住可触发照护管辖入口，迁离同意另看本州出生或五年及表示能力 | 限未成年、双方获通知且管辖经独立确认，无法院特别令，家长栏指双方同意
theorem removalConsent (years : Nat) (native suitable childAgrees parentsAgree : Bool) :
    let inState := native = true ∨ years≥5
    let restriction := inState ∧ ¬((suitable = true ∧ childAgrees = true) ∨ (suitable = false ∧ parentsAgree = true))
    (suitable = true → (restriction ↔ inState ∧ childAgrees = false)) ∧ (suitable = false → (restriction ↔ inState ∧ parentsAgree = false)) ∧ (native = false → years<5 → ¬restriction) := by
  dsimp only
  grind

--@ 41275 41276 | 单有209A令不能触发虐待推定，但判共同监护仍须书面说明，模式或严重事件另触发九十日书面要求 | 固定裁定共同监护，模式及事件源自独立事实认定，反证达优势标准
theorem abusePresumption (days : Nat) (restraining pattern serious rebutted : Bool) :
    let found := pattern = true ∨ serious = true
    let presumed := found ∧ rebutted = false
    let both := restraining = true ∧ found
    (restraining = true ∧ ¬found → ¬presumed ∧ ¬both) ∧ (both ∧ ¬presumed ∧ days>90 ↔ restraining = true ∧ found ∧ rebutted = true ∧ days≥91) := by
  dsimp only
  grind

--@ 41277 41278 41313 | 开案有专门家事规则时一般补充程序不能取代，子女提审令返回后可另令 | 仅问章内程序候补和特别提审支路，管辖另具
theorem procedureFallback (commencement otherSpecific custody writIssued brought : Bool) :
    let fallback := ¬(commencement = true ∨ otherSpecific = true)
    let childOrder := custody = true ∧ writIssued = true ∧ brought = true
    (childOrder ∧ ¬fallback ↔ custody = true ∧ writIssued = true ∧ brought = true ∧ (commencement = true ∨ otherSpecific = true)) ∧ (commencement = true → ¬fallback) := by
  dsimp only
  grind

--@ 41280 41262 | 命让地产之赡养判决未履行须离婚终局后依法记录才发生特定归属效力 | 从暂判日算，排同日次序不明及其他权利人，先有衡平执行权，未另令
theorem vestingDay (recordDay observation : Nat) (compliedAtAbsolute : Bool) :
    let vests := compliedAtAbsolute = false ∧ 90<recordDay ∧ recordDay≤observation
    (vests → observation≥91) ∧ (recordDay≤observation → compliedAtAbsolute = false → (¬vests ↔ recordDay≤90)) := by
  dsimp only
  grind

--@ 41255 41281 41283 | 人身约束或迁居请求一经提出即须说明民事程序与刑事违反，迁居令常规另有三日通知与九十日初期上限 | 申请人为配偶，非紧急，危险及其他听审要求成立
theorem vacateApplication (notice term : Nat) (restraint vacate : Bool) :
    let info := restraint = true ∨ vacate = true
    let home := vacate = true ∧ notice≥3 ∧ term≤90
    (info ∧ ¬home ↔ (restraint = true ∧ vacate = false) ∨ (vacate = true ∧ (notice<3 ∨ term>90))) ∧ (home → info) := by
  dsimp only
  grind

--@ 41284 41287 41289 | 外州离婚可认定及执行并不保证可修改，皆本州住所与外州可改为两条支持入口 | 双方法院均有人身及事项管辖、外州合法、排规避及其他州际优先规则，仅看本章
theorem foreignSupport (lawful foreignAllows bothDomiciled property : Bool) :
    let enforceSupport := lawful = true ∧ property = false
    let modify := enforceSupport ∧ (foreignAllows = true ∨ bothDomiciled = true)
    (enforceSupport ∧ ¬modify ↔ lawful = true ∧ property = false ∧ foreignAllows = false ∧ bothDomiciled = false) ∧ (property = true → ¬modify) := by
  dsimp only
  grind

--@ 41285 41286 | 可要求担保不替代对工资受托扣押的穷尽或无效认定及联邦额限 | 已判扶养、雇主适格，法扣后收入，联邦界额外给，其他程序满足
theorem earningsSecurity (gross withheld federal sought : Nat) (exhausted ineffective secured : Bool) :
    let disposable := gross-withheld
    let gate := (exhausted = true ∨ ineffective = true) ∧ sought≤min disposable federal
    withheld≤gross → ((gate ↔ (exhausted = true ∨ ineffective = true) ∧ sought+withheld≤gross ∧ sought≤federal) ∧ (secured = true → exhausted = false → ineffective = false → ¬gate)) := by
  dsimp only
  grind

--@ 41288 41253 | 费用可付当事人、律师或分配，另行调查律师的公费不改变可分总额 | 已酌准确定一方费用，独立公款核准，非同一笔
theorem costAllocation (total party lawyer stateFee : Nat) :
    party+lawyer=total → ((party+stateFee+lawyer=total+stateFee) ∧ (party=total ↔ lawyer=0) ∧ (lawyer>0 → party<total)) := by
  omega

--@ 41290 41301 | 从未在麻州共居仍有§5入口，州外事由一年居住不同于州内事由起诉时住所 | 仅§4阻却与§5例外，无专为离婚迁入，非最终管辖
theorem residenceException (months : Nat) (localCause domicile : Bool) :
    let excepted := (localCause = false ∧ months≥12) ∨ (localCause = true ∧ domicile = true)
    (excepted ∧ months<12 ↔ localCause = true ∧ domicile = true ∧ months<12) ∧ (localCause = false → (excepted ↔ months≥12)) := by
  dsimp only
  grind

--@ 41291 41246 41296 | 离婚后同屋与夫妻式共同生活旧文字为择一，不足推出构罪通知 | 单查纸面谓词，假定另案获判且地点时效满足，明确排除由本事实直接认定犯罪
theorem historicText (sameHouse asSpouses independentCrime : Bool) :
    let oldText := sameHouse = true ∨ asSpouses = true
    let referral := independentCrime = true
    (oldText ∧ ¬referral ↔ independentCrime = false ∧ (sameHouse = true ∨ asSpouses = true)) ∧ (sameHouse = true → asSpouses = false → oldText) := by
  dsimp only
  grind

--@ 41292 41295 | 虚假送达回执与无令假发离婚证书的法定上限和并罚结构差异 | 分案已满足构成，月份，罚额或刑期一项为正
theorem fraudDocuments (fine months : Nat) :
    let first := fine≤1000 ∧ months≤24 ∧ (fine=0 ∨ months=0)
    let second := fine≤1000 ∧ months≤36
    (first → second) ∧ (second ∧ ¬first ↔ fine≤1000 ∧ months≤36 ∧ (months>24 ∨ (fine>0 ∧ months>0))) := by
  dsimp only
  omega

--@ 41293 41294 | 明知协办无管辖外州离婚与公开招揽的独立要件，共同刑度上限不使构成相同 | 申请人当时本州居民、无伪造其他路径；分别查单罚
theorem procurement (fine months : Nat) (knowing noJurisdiction advert : Bool) :
    let cap := fine≤200 ∧ months≤6 ∧ (fine=0 ∨ months=0)
    let aid := knowing = true ∧ noJurisdiction = true ∧ cap
    let ad := advert = true ∧ cap
    (ad ∧ ¬aid ↔ cap ∧ advert = true ∧ (knowing = false ∨ noJurisdiction = false)) ∧ (aid → cap) := by
  dsimp only
  grind

--@ 41297 41311 | 首报附双方社保号与终局后次月第十日传报不同，早报不等于当日报 | 仅逐字日期、无顺延，独立考查两个字段及终局资料已补正，不推公开
theorem divorceStatistics (followingDay : Nat) (firstNumber secondNumber : Bool) :
    let complete := firstNumber = true ∧ secondNumber = true
    let onDay := followingDay=10
    (complete ∧ followingDay≤10 ∧ ¬onDay ↔ firstNumber = true ∧ secondNumber = true ∧ followingDay<10) ∧ (onDay → followingDay≤10) := by
  dsimp only
  grind


--@ 41299 41300 | 普通赡养按送达婚龄分档上限，超过二十年才可能无固定期限 | 婚龄以月计，上限以十分之一月比，不取整，无书面偏离或提前终止
theorem durationBands (months tenths : Nat) :
    let limit := if months≤60 then 5*months else if months≤120 then 6*months else if months≤180 then 7*months else 8*months
    let fits := months>240 ∨ tenths≤limit
    (months≤240 → fits → tenths≤8*months) ∧ (months≤240 → tenths≤5*months → fits) ∧ (months>240 → fits) := by
  dsimp only
  grind


--@ 41299 41300 41304 | 六十月婚龄若法院据经济共同生活加一月，普通期限测试放宽但过渡给付不再符合 | 五年切点前后普通及过渡为候选方案各自判断，整月，无偏离，不替代既有命令
theorem durationSwitch (generalMonths transitionMonths : Nat) :
    let before := 2*generalMonths≤60
    let after := 10*generalMonths≤6*61
    let oldTransition := transitionMonths≤36 ∧ 60≤60
    let newTransition := transitionMonths≤36 ∧ 61≤60
    (after ∧ ¬before ∧ oldTransition ∧ ¬newTransition ↔ 31≤generalMonths ∧ generalMonths≤36 ∧ transitionMonths≤36) := by
  dsimp only
  omega

--@ 41300 41307 | 连续共同家庭三月后调整，后复给不得超原终点；死亡担保变更另需实质变化 | 付款人已证成，关系已结束，双方未再婚；比较允许申请不推法院必准
theorem cohabitationDuration (months endMonth requestedEnd : Nat) (material : Bool) :
    let changed := months≥3
    let reinstate := changed ∧ requestedEnd≤endMonth
    let adjustSecurity := material = true
    (reinstate ∧ ¬adjustSecurity ↔ months>2 ∧ requestedEnd≤endMonth ∧ material = false) ∧ (changed ∧ ¬reinstate ↔ months≥3 ∧ endMonth<requestedEnd) := by
  dsimp only
  grind

--@ 41302 41304 | 康复型五年初始期限后的延长须满足组合门槛，过渡型无该通道 | 已适时起诉、无其他终止、婚龄已考虑，未自立系意外所致；仅列例外要件
theorem rehabExtension (term : Nat) (remarried compelling unforeseen tried able : Bool) :
    let extend := remarried = false ∧ compelling = true ∧ unforeseen = true ∧ tried = true ∧ able = true
    let eligible := term≤60 ∧ extend
    (term=60 → compelling = true → unforeseen = true → tried = true → (eligible ↔ remarried = false ∧ able = true)) ∧ (eligible → term≤60) := by
  dsimp only
  grind

--@ 41303 41305 | 补偿型不适用§53一般金额指引，错套百分之三十五筛查只在越界时误拒 | 已核资格，非补偿型取示范上界与需要较低者、无偏离，非裁判金额
theorem reimbursementGuideline (amount need difference : Nat) (reimbursement : Bool) :
    let screen := amount≤need ∧ 100*amount≤35*difference
    let correct := reimbursement = true ∨ screen
    (correct ∧ ¬screen ↔ reimbursement = true ∧ (need<amount ∨ 7*difference<20*amount)) ∧ (screen → correct) := by
  dsimp only
  grind

--@ 41306 41305 | 再婚配偶不计、子女扶养已用收入剔除，超全职且命令后开始的加班另享可反驳推定 | 修改案给付款一方，互不重叠，推定未被反驳，固定先计算子女扶养的路径
theorem newIncome (base overtime usedForChild newSpouse : Nat) (overFull startedAfter : Bool) :
    let gross := base+overtime+usedForChild+newSpouse
    let net := if overFull = true ∧ startedAfter = true then base else base+overtime
    (net=base ↔ overtime=0 ∨ (overFull = true ∧ startedAfter = true)) ∧ (gross=net ↔ usedForChild=0 ∧ newSpouse=0 ∧ (overtime=0 ∨ overFull = false ∨ startedAfter = false)) := by
  dsimp only
  grind


--@ 25764 25765 25820 25767 | 已知二战退伍的死亡证须记服役，殡葬人按卫生机关构成分流，异镇居住与异镇埋葬可触发双送 | 限末病医生、住地和葬地互异且在本州，死亡地镇另定
theorem veteranReturn (known veteran otherResidence otherBurial selectBoard : Bool) :
    let recite := known = true ∧ veteran = true
    let notices := (if otherResidence = true then 1 else 0)+(if veteran = true ∧ otherBurial = true then 1 else 0)
    let direct := selectBoard = true
    (recite ∧ notices=2 ∧ direct ↔ known = true ∧ veteran = true ∧ otherResidence = true ∧ otherBurial = true ∧ selectBoard = true) ∧ (known = false → ¬recite) := by
  dsimp only
  grind

--@ 25766 25799 | 二十孕周后任一列名父母请求与十日登记时限区别于第三方查阅 | 固定本州死亡及初始及时办理，查阅者限非本人非亲属无职权者，近期记录
theorem stillbirthRecord (weeks day : Nat) (first second court : Bool) :
    let request := weeks≥20 ∧ (first = true ∨ second = true)
    let timely := request ∧ day≤10
    (timely ∧ court = false ↔ weeks≥20 ∧ day<11 ∧ court = false ∧ (first = true ∨ second = true)) ∧ (weeks=19 → ¬request) := by
  dsimp only
  grind

--@ 25767 25793 25788 | 非婚生异镇移送须书面授权，该授权不解除镇印刷代称义务，仍保留内部索引 | 固定异镇父母、母亲出生时授权、本镇印制统计，罚额仅上界
theorem privateBirth (indexLast amount : Nat) (auth includesName : Bool) :
    let transmit := auth = true
    let defect := includesName = true
    let indexNext := indexLast+1
    (transmit ∧ defect ∧ amount≤100 ↔ auth = true ∧ includesName = true ∧ amount<101) ∧ indexNext>indexLast := by
  dsimp only
  grind

--@ 25769 25812 25813 | 新报缺失须先澄清，无医师出生及另案无法具结的登记遭书面拒绝后可申请法官 | 新报以期限内具结送达，另案无存档、证据不足且带拒书申请，非自动登记
theorem lateRegistration (day : Nat) (written petition unable deficiency : Bool) :
    let first := day≤30 ∧ written = true ∧ petition = true
    let other := unable = true ∧ written = true ∧ petition = true
    (other ∧ ¬first ↔ unable = true ∧ written = true ∧ petition = true ∧ day>30) ∧ (deficiency = true → day≤30 → ¬first → written = false ∨ petition = false) := by
  dsimp only
  grind

--@ 25770 25803 25805 | 假报和欺骗使用他人婚姻副本各有独立构成与上限，合理疑因已足暂停出证 | 无其他犯罪路径，假报已故意，另案欺骗意图独立，罚金选项
theorem fraudSuspicion (fine : Nat) (wilful fraud reasonableCause : Bool) :
    let one := wilful = true ∧ fine≤50
    let two := fraud = true ∧ fine≤500
    (reasonableCause = true ∧ ¬one ∧ ¬two ↔ reasonableCause = true ∧ (wilful = false ∨ fine>50) ∧ (fraud = false ∨ fine>500)) ∧ (wilful = true → fraud = true → (two ∧ ¬one ↔ 50<fine ∧ fine≤500)) := by
  dsimp only
  grind

--@ 25772 25778 25806 | 统一防伪及预批格式之外，自动库婚姻按发证地、出生按发生地 | 已拨款并运行，比较同一次选中的镇，§18所述数据库另核§33
theorem databaseTown (town occurred licensed : Nat) (form uniform secured : Bool) :
    let formatOk := form = true ∧ uniform = true ∧ secured = true
    let marriage := formatOk ∧ town=licensed
    let birth := formatOk ∧ town=occurred
    (marriage ∧ ¬birth ↔ formatOk ∧ town=licensed ∧ licensed≠occurred) ∧ (occurred=licensed → (marriage ↔ birth)) := by
  dsimp only
  grind

--@ 25773 25774 25775 25776 25777 | 出生婚姻次次月十日前，死亡和地方补正次月十日前；州更改回传十日从记录起 | 固定2000年后，事件同月，未送更正，次月或次次月送，空婚报仍送；州回传独立计
theorem transmissionClock (month day elapsed : Nat) :
    let slower := month=1 ∨ month=2 ∧ day≤10
    let quick := month=1 ∧ day≤10
    let localCopy := elapsed≤10
    (quick → slower) ∧ (slower ∧ ¬quick ↔ month=1 ∧ day>10 ∨ month=2 ∧ day≤10) ∧ (elapsed=11 → ¬localCopy) := by
  dsimp only
  grind

--@ 25779 25782 25798 25780 25789 | 州地印章不可混用，法定保管人公务翻印不替代认证，死亡责任项仍排除 | 限特院转交后，院长不得发认证副本，公务需要单核，签证其余无误
theorem copyAuthority (stateSigner stateSeal localSeal liability officialCopy : Bool) :
    let signed := (stateSigner = true ∧ stateSeal = true) ∨ (stateSigner = false ∧ localSeal = true)
    let usable := signed ∧ liability = false
    (officialCopy = true → liability = true → ¬usable) ∧ (stateSigner = true → (usable ↔ stateSeal = true ∧ liability = false)) ∧ (stateSigner = false → (usable ↔ localSeal = true ∧ liability = false)) := by
  dsimp only
  grind

--@ 25783 25816 25819 | 身份不明弃婴以发现地登记，四十日通知从交付起算，另逾十日罚则 | 假定未通知，法定出生日期另定，满十日，不重置于推定生日
theorem foundlingNotice (delivery observed place recorded : Nat) :
    let late := delivery+40<observed
    let penalty := delivery+50≤observed
    (late ∧ ¬penalty ∧ place=recorded ↔ delivery+41≤observed ∧ observed<delivery+50 ∧ recorded=place) ∧ (penalty → late) := by
  dsimp only
  omega

--@ 25784 25785 | 外州出生领养以收养时父母住所，外州死亡以死亡时住所，出生地不能替代 | 均本州居民，分别为家长及配偶亲呈，领养需确证令，其余书证合式
theorem outOfStateRecord (chosen adoption death birth : Nat) (decree : Bool) :
    let child := chosen=adoption ∧ decree = true
    let decedent := chosen=death
    (child ∧ ¬decedent ↔ decree = true ∧ chosen=adoption ∧ adoption≠death) ∧ (chosen=birth → birth≠adoption → ¬child) := by
  dsimp only
  grind

--@ 25786 41264 | 婚时可分别取任一姓，若假设必须同姓，两个不同候选姓的个人投影不变但联合选择少二 | 离婚复旧姓需另获准，双方现姓各一，以布尔表示两个姓
theorem twoNames (first second : Bool) :
    ((∃ other : Bool, first=other) ∧ (∃ other : Bool, other=second)) ∧ (first≠second ↔ (first = true ∧ second = false) ∨ (first = false ∧ second = true)) := by
  exact ⟨⟨⟨first,rfl⟩,⟨second,rfl⟩⟩,by cases first <;> cases second <;> decide⟩

--@ 25791 25797 25795 | 镇另置登记官需过万人，书记与登记官均可监誓，书记监誓报酬受镇封顶 | 仅镇，已宣誓任职，不认定登记官个人报酬，章内监誓非婚姻意愿宣誓
theorem registrarFee (population count cap : Nat) (appointed : Bool) :
    let alternate := population>10000 ∧ appointed = true
    let price := min (25*count) cap
    (alternate ∧ price<25*count ↔ population≥10001 ∧ appointed = true ∧ cap<25*count) ∧ (population=10000 → ¬alternate) := by
  dsimp only
  grind

--@ 25792 25795 | 发书面通知后持续一个月转指定代理，无代理转地区检察官；每份通知五十美分 | 假定书记已发通知且无报酬封顶，持续完整月
theorem deficiencyEscalation (months notices : Nat) (agent : Bool) :
    let da := months≥1 ∧ agent = false
    let designated := months≥1 ∧ agent = true
    ((da ∨ designated) ↔ months>0) ∧ ¬(da ∧ designated) ∧ (50*notices≥100 ↔ notices≥2) := by
  dsimp only
  grind

--@ 25800 25804 | 本州收养原证查阅在十八岁切换申请人，退出自愿联系登记不影响此门槛 | 已书面申请验身缴费，限本人或养亲、初次收养前记录，另已适当通知退出
theorem adoptionContact (age : Nat) (selfRequest registered withdrawn : Bool) :
    let access := (age≥18 ∧ selfRequest = true) ∨ (age<18 ∧ selfRequest = false)
    let contact := registered = true ∧ withdrawn = false
    (access ∧ withdrawn = true → ¬contact) ∧ (age=18 → (access ↔ selfRequest = true)) ∧ (age=17 → (access ↔ selfRequest = false)) := by
  dsimp only
  grind


--@ 25768 | 旧严格合取与新文义在其余前提成立时只差双方均不请求改名，旧指引的条件读法与新版同 | 两人共同申请删双方性别并具结；是否另请求改名与相应证明分开，地点统一州登记处
theorem namePacket (common requestA requestB evidenceA evidenceB : Bool) :
    let docs := (requestA = false ∨ evidenceA = true) ∧ (requestB = false ∨ evidenceB = true)
    let strictOld := common = true ∧ (requestA = true ∨ requestB = true) ∧ docs
    let guide := common = true ∧ ((requestA = true ∨ requestB = true) → docs)
    let current := common = true ∧ docs
    (current ∧ ¬strictOld ↔ common = true ∧ requestA = false ∧ requestB = false) ∧ (strictOld → current) ∧ (guide ↔ current) := by
  dsimp only
  grind

--@ 25768 | 共同删性别且两方改名证明可备时，两版单人是否请求改名的投影都完整，严格旧文只排双不请求 | 另一方选择自由；新文条件化故四种都过，此处仅测严格旧文差项
theorem packetProjection (first second : Bool) :
    let strictOld := fun m n : Bool => m=true ∨ n=true
    ((∃ other, strictOld first other) ∧ (∃ other, strictOld other second)) ∧ (¬strictOld first second ↔ first = false ∧ second = false) := by
  dsimp only
  exact ⟨⟨⟨true,Or.inr rfl⟩,⟨true,Or.inl rfl⟩⟩,by cases first <;> cases second <;> decide⟩

--@ 25763 25807 | 死亡记录社保号自七月设请求及正当需求限制，机构只核存在性不等于取得号码 | 2026年合法日期输入；只检查新条排除条件，不推此前能公开或例外自动获准
theorem ssnRelease (date : Nat) (request legitimate verificationOnly : Bool) :
    let bars := date≥20260701 ∧ ¬(request = true ∧ legitimate = true)
    let route := verificationOnly = false ∧ ¬bars
    (date≥20260701 → (route ↔ verificationOnly = false ∧ request = true ∧ legitimate = true)) ∧ (verificationOnly = true → ¬route) := by
  dsimp only
  grind

--@ 25802 25808 | 院内分娩双重24小时、取得后十日送副本及百例电子门槛 | 以同一报告交付时计算，核准系统，副本认证另具
theorem hospitalDeadline (hours days annual : Nat) (electronic : Bool) :
    let onTime := hours≤24 ∧ days≤10
    let complete := onTime ∧ (annual≤99 ∨ electronic = true)
    (onTime ∧ ¬complete ↔ hours≤24 ∧ days≤10 ∧ annual≥100 ∧ electronic = false) ∧ (annual=99 → (complete ↔ onTime)) := by
  dsimp only
  grind

--@ 25787 25809 25812 | 合格助产护士在场而无医师且未立即入院，护士十日报告与母亲三十日宣誓义务分开 | 固定助产护士有许可，均算出生后整日，不认一方提交当然代替另一方
theorem midwifeReporting (attendant mother : Nat) (licensed authorized : Bool) :
    let attending := licensed = true ∧ authorized = true
    let late := attending ∧ attendant>10
    (late ∧ mother≤30 ↔ licensed = true ∧ authorized = true ∧ attendant≥11 ∧ mother≤30) ∧ (attending → mother=attendant → mother>30 → late) := by
  dsimp only
  grind

--@ 25810 25811 | 离婚后三百日内出生触发否认具结条件，医院告知与六个月无父名执行资料路径并存 | 出生时未婚、受孕时有夫；有限条文文字，排除婚姻无效或配偶死亡，不判断亲子关系
theorem parentageTiming (sinceDivorce months : Nat) (denial noFather ivRequest : Bool) :
    let barred := sinceDivorce≤300 ∧ denial = false
    let share := months≥6 ∧ noFather = true ∧ ivRequest = true
    (barred ∧ share ↔ sinceDivorce<301 ∧ denial = false ∧ 6≤months ∧ noFather = true ∧ ivRequest = true) ∧ (sinceDivorce=301 → ¬barred) := by
  dsimp only
  grind

--@ 25817 25818 25819 | 船舶出生死亡及飞机出生分别自首达逾十日五元，飞机只列出生 | 已达通知地，完整十日仍未通知，只查列举条款及金额上限
theorem transportNotice (elapsed fine : Nat) (ship birth : Bool) :
    let vessel := ship = true ∧ elapsed≥10
    let plane := ship = false ∧ birth = true ∧ elapsed≥10
    ((vessel ∨ plane) ∧ fine≤5 ↔ (ship = true ∨ birth = true) ∧ elapsed≥10 ∧ fine≤5) ∧ ¬(vessel ∧ plane) := by
  dsimp only
  grind


--@ 25789 25780 | 医院移交后原院长不得发证，公务复制例外要有职务及办公必要 | 限该院原记录，另论非书记保管人复制，非出证
theorem keeperCopy (keeper duties needed superintendent : Bool) :
    let duplicate := keeper = true ∧ duties = true ∧ needed = true
    let restrictedIssuer := superintendent = true
    (duplicate ∧ restrictedIssuer ↔ superintendent = true ∧ keeper = true ∧ duties = true ∧ needed = true) ∧ (keeper = true → duties = true → (¬duplicate ↔ needed = false)) := by
  dsimp only
  grind

--@ 25813 25788 | 按序入出生索引不取决于卫生主席请求；有请求则另按日报且不公开 | 固定同日所有呈报均合格，无补件
theorem dailyReturns (last daily : Nat) (requested : Bool) :
    let indexAfter := last+daily
    let sent := if requested = true then daily else 0
    (indexAfter=last+sent ↔ requested = true ∨ daily=0) ∧ (requested = false → daily>0 → indexAfter>last) := by
  dsimp only
  grind

--@ 41223 41226 | 美国领事国外合法主持产生效力，具副本或领事证书才命中该条初证方式 | 假定依当地法有效获准，未主张现实中美国领事有主持权限
theorem foreignConsul (abroad authorized copy certificate : Bool) :
    let validBySection := abroad = true ∧ authorized = true
    let proof := validBySection ∧ (copy = true ∨ certificate = true)
    (validBySection ∧ ¬proof ↔ abroad = true ∧ authorized = true ∧ copy = false ∧ certificate = false) ∧ (copy = false → proof → certificate = true) := by
  dsimp only
  grind

--@ 41272 41274 | 外州离婚后本州子女父母均获通知与适龄子女同意迁离为不同条件 | 固定次友申请、适格县、本州出生、无特殊许可，州际管辖另核
theorem overseasParents (noticeA noticeB childAssent : Bool) :
    let heard := noticeA = true ∧ noticeB = true
    let obstacle := childAssent = false
    (heard ∧ obstacle ↔ childAssent = false ∧ noticeA = true ∧ noticeB = true) ∧ (childAssent = true → noticeA = false → ¬heard ∧ ¬obstacle) := by
  dsimp only
  grind

--@ 41131 41132 | 两共同执行人分别具保时可能仅一人可动，合保消除该差异 | 已要求具保，仅评具保必要条件
theorem jointExecutors (joint first second : Bool) :
    let one := joint = true ∨ first = true
    let two := joint = true ∨ second = true
    ((one ∧ ¬two) ∨ (two ∧ ¬one) ↔ joint = false ∧ ((first = true ∧ second = false) ∨ (second = true ∧ first = false))) := by
  dsimp only
  grind

--@ 41133 41134 41135 41136 | 出售地产担保不足先补，另有换保令或准退保未如期另保才有撤换路径 | 固定出售许可申请，换保令已适当通知，准退保有申请及合理认定
theorem bondRemoval (insufficient ordered discharged timely : Bool) :
    let requireNew := (insufficient = true ∧ ordered = true) ∨ discharged = true
    let remove := requireNew ∧ timely = false
    (insufficient = true ∧ ¬remove ↔ insufficient = true ∧ (timely = true ∨ (ordered = false ∧ discharged = false))) ∧ (discharged = true → (remove ↔ timely = false)) := by
  dsimp only
  grind

--@ 41137 41138 | 前保更换前违约责任与公司减额后违反分段 | 两道时间切点，法院已依请求通知作减额，排同日争议，分别比较时间谓词
theorem bondDates (violation approved reduced : Nat) :
    let earlier := violation<approved
    let later := violation>reduced
    approved≤reduced → (¬(earlier ∧ later) ∧ (¬earlier ∧ ¬later ↔ approved≤violation ∧ violation≤reduced)) := by
  dsimp only
  omega

--@ 41139 41140 | 婚后申请免保仍留既有财物清算，约定保管物提取另看书面同意或令 | 限§19原文字面已准释放、此前保管协议仍适用，不判性别差别合宪
theorem depositRelease (held : Nat) (signed orderGiven : Bool) :
    let locked := ¬(signed = true ∨ orderGiven = true)
    (held>0 ∧ locked ↔ held≥1 ∧ signed = false ∧ orderGiven = false) ∧ (orderGiven = true → ¬locked) := by
  dsimp only
  grind

--@ 41142 41143 41144 41148 | 个人债权判决与无力清偿分配令或近亲份额令各给起诉路径，均另须利益背书 | 已催未付，判决路径未示足额财产，普通背书已具，三种适格人分别考虑
theorem beneficiaryWrit (judgment insolventDecree kinDecree specialEndorse : Bool) :
    let routes := judgment = true ∨ insolventDecree = true ∨ kinDecree = true
    let ready := routes ∧ specialEndorse = true
    (judgment = false → (ready ↔ specialEndorse = true ∧ (insolventDecree = true ∨ kinDecree = true))) ∧ (routes ∧ ¬ready ↔ routes ∧ specialEndorse = false) := by
  dsimp only
  grind

--@ 41145 41151 41152 | 前三条外受害者另获授权、监护人债券另有命令入口，均受指定法院县限制 | 限向遗嘱法官给付，固定已认定失管、无其他特别规则
theorem bondVenue (guardian permission orderGiven superior county : Bool) :
    let path := (guardian = false ∧ permission = true) ∨ (guardian = true ∧ orderGiven = true)
    let forum := superior = true ∧ county = true
    (path ∧ ¬forum ↔ path ∧ (superior = false ∨ county = false)) ∧ (guardian = true → (path ∧ forum ↔ orderGiven = true ∧ superior = true ∧ county = true)) := by
  dsimp only
  grind

--@ 41146 41147 | 现法官对前任债券为主债或担保均可启替代名义，妻可列被告不取决于该双选 | 仅条文原列身份，前任收债券，基础诉已获准
theorem judgeBond (principal surety wife : Bool) :
    let alternate := principal = true ∨ surety = true
    let defendant := wife = true
    (defendant ∧ ¬alternate ↔ wife = true ∧ principal = false ∧ surety = false) ∧ (principal = true → alternate) := by
  dsimp only
  grind

--@ 41149 41150 | 居民主债人未列或未送可请求延期，另送满十四日欠答后胜诉可同判 | 固定保证人已请求且法院准，初次未列与未送分别输入
theorem unservedPrincipal (lead : Nat) (unlisted unserved defaulted won : Bool) :
    let first := unlisted = true ∨ unserved = true
    let joined := first ∧ lead≥14 ∧ defaulted = true ∧ won = true
    (joined ∧ unlisted = false ↔ unlisted = false ∧ unserved = true ∧ lead>13 ∧ defaulted = true ∧ won = true) ∧ (lead=13 → ¬joined) := by
  dsimp only
  grind

--@ 41153 41154 41155 41156 | 债权指定执行与未指定资产回流分开，另有违约或后损可再循原判 | 已判并首次执行，债权与分配额假定相同，后损已具其他前提
theorem executionBenefit (amount : Nat) (named breach further : Bool) :
    let individual := if named = true then amount else 0
    let estate := if named = true then 0 else amount
    let more := breach = true ∨ further = true
    individual+estate=amount ∧ (more ∧ individual>0 ↔ named = true ∧ amount>0 ∧ (breach = true ∨ further = true)) := by
  dsimp only
  grind

--@ 41161 41182 | 智力障碍监护人终账七日通知与退伍权益机关通知并行，超五百时另限公司担保 | 退伍权益占财产一部，法院已另令通知退伍权益机关
theorem guardianNotice (estate lead : Nat) (company notified : Bool) :
    let bondOk := estate≤500 ∨ company = true
    let account := lead≥7 ∧ notified = true
    (account ∧ ¬bondOk ↔ lead≥7 ∧ notified = true ∧ estate>500 ∧ company = false) ∧ (estate=500 → bondOk) := by
  dsimp only
  grind

end MA.Family63
#print axioms MA.Family63.affinityEnds
#print axioms MA.Family63.kinVenue
#print axioms MA.Family63.annulVenue
#print axioms MA.Family63.voidReasons
#print axioms MA.Family63.impedimentLift
#print axioms MA.Family63.promptMarriage
#print axioms MA.Family63.petitioners
#print axioms MA.Family63.noticeConsent
#print axioms MA.Family63.recordSeparation
#print axioms MA.Family63.ageRemedy
#print axioms MA.Family63.gradeOfAge
#print axioms MA.Family63.clerkConjunction
#print axioms MA.Family63.correctionForm
#print axioms MA.Family63.staleCertificate
#print axioms MA.Family63.foreignRecord
#print axioms MA.Family63.jpAuthority
#print axioms MA.Family63.postedList
#print axioms MA.Family63.recordReturn
#print axioms MA.Family63.goodFaithRite
#print axioms MA.Family63.recordPayment
#print axioms MA.Family63.abolishedClaims
#print axioms MA.Family63.complaintTrigger
#print axioms MA.Family63.advertisingCard
#print axioms MA.Family63.desertionClock
#print axioms MA.Family63.restrictedRecord
#print axioms MA.Family63.attachmentCounty
#print axioms MA.Family63.legalExpenses
#print axioms MA.Family63.healthCosts
#print axioms MA.Family63.interimPetitions
#print axioms MA.Family63.approvalToRemarry
#print axioms MA.Family63.routeChange
#print axioms MA.Family63.copyTexts
#print axioms MA.Family63.divorceEffects
#print axioms MA.Family63.healthModification
#print axioms MA.Family63.educationCliff
#print axioms MA.Family63.emergencyOrders
#print axioms MA.Family63.removalConsent
#print axioms MA.Family63.abusePresumption
#print axioms MA.Family63.procedureFallback
#print axioms MA.Family63.vestingDay
#print axioms MA.Family63.vacateApplication
#print axioms MA.Family63.foreignSupport
#print axioms MA.Family63.earningsSecurity
#print axioms MA.Family63.costAllocation
#print axioms MA.Family63.residenceException
#print axioms MA.Family63.historicText
#print axioms MA.Family63.fraudDocuments
#print axioms MA.Family63.procurement
#print axioms MA.Family63.divorceStatistics
#print axioms MA.Family63.durationBands
#print axioms MA.Family63.durationSwitch
#print axioms MA.Family63.cohabitationDuration
#print axioms MA.Family63.rehabExtension
#print axioms MA.Family63.reimbursementGuideline
#print axioms MA.Family63.newIncome
#print axioms MA.Family63.veteranReturn
#print axioms MA.Family63.stillbirthRecord
#print axioms MA.Family63.privateBirth
#print axioms MA.Family63.lateRegistration
#print axioms MA.Family63.fraudSuspicion
#print axioms MA.Family63.databaseTown
#print axioms MA.Family63.transmissionClock
#print axioms MA.Family63.copyAuthority
#print axioms MA.Family63.foundlingNotice
#print axioms MA.Family63.outOfStateRecord
#print axioms MA.Family63.twoNames
#print axioms MA.Family63.registrarFee
#print axioms MA.Family63.deficiencyEscalation
#print axioms MA.Family63.adoptionContact
#print axioms MA.Family63.namePacket
#print axioms MA.Family63.packetProjection
#print axioms MA.Family63.ssnRelease
#print axioms MA.Family63.hospitalDeadline
#print axioms MA.Family63.midwifeReporting
#print axioms MA.Family63.parentageTiming
#print axioms MA.Family63.transportNotice
#print axioms MA.Family63.keeperCopy
#print axioms MA.Family63.dailyReturns
#print axioms MA.Family63.foreignConsul
#print axioms MA.Family63.overseasParents
#print axioms MA.Family63.jointExecutors
#print axioms MA.Family63.bondRemoval
#print axioms MA.Family63.bondDates
#print axioms MA.Family63.depositRelease
#print axioms MA.Family63.beneficiaryWrit
#print axioms MA.Family63.bondVenue
#print axioms MA.Family63.judgeBond
#print axioms MA.Family63.unservedPrincipal
#print axioms MA.Family63.executionBenefit
#print axioms MA.Family63.guardianNotice
