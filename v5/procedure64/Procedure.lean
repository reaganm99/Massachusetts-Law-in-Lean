import Std
namespace MA.Procedure64

--@ 42222 42225 42228 | 已合理怀疑违法与调查义务分离；不得因性别认同或非顾客身份单独拒绝不覆盖法定禁办条件 | 合法费用已付、数量可办，非法律咨询，不推拒绝歧视事实
theorem equalService (reasonUnlawful doubt barred noncustomer genderBias : Bool) :
    let service := reasonUnlawful = false ∧ doubt = false ∧ barred = false
    let biased := service ∧ noncustomer = false ∧ genderBias = false
    (service ∧ ¬biased ↔ reasonUnlawful = false ∧ doubt = false ∧ barred = false ∧ (noncustomer = true ∨ genderBias = true)) ∧ (barred = true → ¬service) := by
  dsimp only
  grind

--@ 42225 42231 42238 | 投票材料、退伍军人福利及指定宣誓的免收费集合；批量公证超负荷仍需续排 | 公证员兼州务卿属员宣誓专员，分别处理各案，排技术费
theorem freeService (requested feasible : Nat) (voting veteran officialOath : Bool) :
    let noFee := voting = true ∨ veteran = true ∨ officialOath = true
    let arrange := (voting = true ∨ veteran = true) ∧ requested > feasible
    (noFee ∧ ¬arrange ↔ (voting = true ∨ veteran = true ∨ officialOath = true) ∧ (requested ≤ feasible ∨ (voting = false ∧ veteran = false))) ∧ (arrange → 0 < requested-feasible) := by
  dsimp only
  grind

--@ 42218 42230 | 律所雇员办理非职务公证是§22(f)较§12明列豁免增加的群体之一 | 固定持照律师及雇佣关系，政府项限职务，比较条文独立覆盖，不推冲突或追溯
theorem journalExempt (lawyer employee inRole publicDuty : Bool) :
    let first := lawyer = true ∨ (employee = true ∧ inRole = true)
    let second := lawyer = true ∨ employee = true ∨ publicDuty = true
    (second ∧ ¬first ↔ lawyer = false ∧ ((employee = true ∧ inRole = false) ∨ (employee = false ∧ publicDuty = true))) ∧ (first → second) := by
  dsimp only
  grind

--@ 42221 42230 | 公证职权中的口头宣誓、传票和证人传唤免逐件记；同人多份文件满足同日或同交易可合并 | 限非豁免、职权有效、均已完成，普通多份为同本人
theorem journalSubset (summonsOrSubpoena oral sameDay sameDeal : Bool) :
    let single := summonsOrSubpoena = false ∧ oral = false ∧ (sameDay = true ∨ sameDeal = true)
    let strict := summonsOrSubpoena = false ∧ oral = false ∧ sameDay = true ∧ sameDeal = true
    single ∧ ¬strict ↔ summonsOrSubpoena = false ∧ oral = false ∧ ¬(sameDay = true ↔ sameDeal = true) := by
  dsimp only
  grind

--@ 42232 42236 | 辞任后记录七年与录制后音像十年终点只在相隔三年时重合 | 不把到期推为可立即删除，比较同月同日周年，假定远程制度已落实
theorem dualRetention (recorded resigned : Nat) :
    (recorded+10 = resigned+7 ↔ resigned = recorded+3) ∧ (resigned < recorded+3 ↔ resigned+7 < recorded+10) ∧ (resigned ≥ recorded+4 ↔ resigned+7 > recorded+10) := by
  omega

--@ 42215 42234 42224 | 违反13至24条可达不当行为撤职理由而不待定罪，定罪也可独立构成理由 | 仅本章相关违反，排其他不当及其他正当理由，均不必然撤职
theorem revocationPaths (sectionNo : Nat) (convicted : Bool) :
    let misconduct := 13 ≤ sectionNo ∧ sectionNo ≤ 24
    let revocable := misconduct ∨ convicted = true
    (revocable ∧ ¬misconduct ↔ convicted = true ∧ (sectionNo ≤ 12 ∨ sectionNo ≥ 25)) ∧ (sectionNo = 16 → convicted = false → revocable) := by
  dsimp only
  grind

--@ 42220 42226 42232 | 全州执业七年或提前辞免，印章销毁触发时点取先届者 | 限本任单一委任，成周年整数，销毁为可行时尽速
theorem tenure (elapsed earlierEnd : Nat) (inState : Bool) :
    let canAct := inState = true ∧ elapsed < min earlierEnd 7
    let endTrigger := earlierEnd ≤ elapsed ∨ 7 ≤ elapsed
    (canAct ↔ inState = true ∧ ¬endTrigger) ∧ (elapsed ≥ 7 → ¬canAct) := by
  dsimp only
  simp only [Nat.lt_min];grind


--@ 42223 42229 42222 | 非律师外文广告加入同语免责声明不消除法律建议、特权暗示和禁用称谓的各自限制 | 限非任何法域律师、无行业帮助问题
theorem foreignAd (disclaimer advice influence forbiddenTerm : Bool) :
    let accepted := disclaimer = true ∧ advice = false ∧ influence = false ∧ forbiddenTerm = false
    disclaimer = true ∧ ¬accepted ↔ disclaimer = true ∧ (advice = true ∨ influence = true ∨ forbiddenTerm = true) := by
  dsimp only
  grind

--@ 42243 42233 | 更名触发新章及十日变更通知，住址变更本身只触发通知 | 无续任、新委任，通知均签字寄州务卿
theorem notaryChange (sent : Nat) (nameChanged addressChanged bothDetails : Bool) :
    let timely := (nameChanged = true ∨ addressChanged = true) ∧ sent ≤ 10 ∧ bothDetails = true
    let newSeal := nameChanged = true
    (timely ∧ ¬newSeal ↔ nameChanged = false ∧ addressChanged = true ∧ sent ≤ 10 ∧ bothDetails = true) ∧ (sent = 11 → ¬timely) := by
  dsimp only
  grind

--@ 42217 | 地点漏填不得单独否定符合军官军阶及身份声明的军属确认 | 固定联邦现役海军少尉及以上或陆军少尉及以上，排其他形式缺失
theorem militaryVenue (navyEnsignPlus armyLtPlus recited venuePresent : Bool) :
    let route := (navyEnsignPlus = true ∨ armyLtPlus = true) ∧ recited = true
    route ∧ ¬(route ∧ venuePresent = true) ↔ (navyEnsignPlus = true ∨ armyLtPlus = true) ∧ recited = true ∧ venuePresent = false := by
  dsimp only
  grind

--@ 42239 42240 42241 42242 | 第四条委任专员的指示应含前3条，境外任职宣誓限首次行为前而非美国辖区三月门槛 | 期限均按完整月边界比较，专员本辖区内在印章下为本州办理，假定已收到指示
theorem commissionerAbroad (oathMonth actMonth copiedSections : Nat) (foreignPlace sealedDoc : Bool) :
    let domesticTiming := oathMonth ≤ 3
    let abroad := foreignPlace = true ∧ oathMonth < actMonth ∧ actMonth < 36 ∧ sealedDoc = true
    let packet := copiedSections = 3
    (abroad ∧ packet ∧ ¬domesticTiming ↔ foreignPlace = true ∧ 4 ≤ oathMonth ∧ oathMonth < actMonth ∧ actMonth < 36 ∧ sealedDoc = true ∧ copiedSections = 3) := by
  dsimp only
  grind

--@ 42235 42228 | 实质等效但表格并非逐字一致不单独挡登记，纸质副本仍需准确证明 | 限原件其余要件已齐，非附加证明书要求
theorem paperCopy (equivalent exact copyCertified : Bool) :
    let form := equivalent = true ∨ exact = true
    let file := form ∧ copyCertified = true
    (file ∧ exact = false ↔ equivalent = true ∧ exact = false ∧ copyCertified = true) ∧ (equivalent = true → copyCertified = false → ¬file) := by
  dsimp only
  grind

--@ 42236 42237 | 两类核验仅是亲识或见证外第三路径；正常交易核验不使无依据数据转售合规 | 假定已实施、州内公证员、单一实时同记录且录像，授权数据用途仅限§28
theorem remoteData (kinds : Nat) (personal witness viaSection : Bool) :
    let identity := personal = true ∨ witness = true ∨ kinds ≥ 2
    let useGate := identity ∧ viaSection = true
    (identity ∧ ¬useGate ↔ viaSection = false ∧ (personal = true ∨ witness = true ∨ kinds ≥ 2)) ∧ (kinds < 2 → personal = false → witness = false → ¬identity) := by
  dsimp only
  grind

--@ 42236 | 住宅交割非律师受直接请求可过(o)身份关，仍不能据此代替(l)律师登记时序 | 已核身份、贷款人批准，登记及证书由适格律师完成的事实另给，不解读请求者即监督者
theorem closingSupervision (confirmed entered firstAct : Nat) (supervised requested : Bool) :
    let qualified := supervised = true ∨ requested = true
    let sequence := confirmed < entered ∧ entered < firstAct
    (qualified ∧ ¬sequence ↔ (supervised = true ∨ requested = true) ∧ (entered ≤ confirmed ∨ firstAct ≤ entered)) ∧ (supervised = false → requested = true → qualified) := by
  dsimp only
  grind


--@ 42400 42403 42404 42413 | 合格治安员在公司书记办公处提前七日送达可以合式，但该书记未必能作为管付款人员参加书面讯问 | 固定公司、书记不兼其他列名职务，特任法官正行职权，书面另须签誓备案
theorem corporateService (advance : Nat) (qualified clerkOffice managesPayments signedSwornFiled : Bool) :
    let served := advance ≥ 7 ∧ qualified = true ∧ clerkOffice = true
    let testimony := managesPayments = true ∧ signedSwornFiled = true
    served ∧ ¬testimony ↔ advance ≥ 7 ∧ qualified = true ∧ clerkOffice = true ∧ (managesPayments = false ∨ signedSwornFiled = false) := by
  dsimp only
  grind

--@ 42421 42419 | 无州内住所营业或就业时原案记录区可办补充程序；特定破产解除另核逮捕县 | 限非住房特别法院，破产成立并已按令通知，不判断联邦中止
theorem debtorVenue (noLocalTie recordDistrict arrestCounty housingIncident : Bool) :
    let added := noLocalTie = true ∧ recordDistrict = true ∧ housingIncident = false
    let dischargeCourt := arrestCounty = true
    added ∧ ¬dischargeCourt ↔ noLocalTie = true ∧ recordDistrict = true ∧ housingIncident = false ∧ arrestCounty = false := by
  dsimp only
  grind

--@ 42401 42412 42422 | 执行中担保违约前交还可再具保，与贫困供养催告24小时后的释放条件不同 | 只对已经合法收押者、已请求且未预付或担保，另有法院提解具保可能
theorem supportClock (elapsed weeks : Nat) (beforeBreach surrendered : Bool) :
    let renew := beforeBreach = true ∧ surrendered = true
    let discharge := elapsed ≥ 24
    let support := 175*weeks
    (renew ∧ ¬discharge ↔ beforeBreach = true ∧ surrendered = true ∧ elapsed ≤ 23) ∧ (support < 350 ↔ weeks ≤ 1) := by
  dsimp only
  grind

--@ 42406 42411 | 动产赎回与具保后履行虽各六十日但起点不同，赎回另有实付必要费用 | 判决非前保、无延长、清偿恰及判决与成本，两个期间开始均不晚于观察日
theorem sixtyDayPair (transfer bond day care : Nat) :
    let redeem := day ≤ transfer + 60 ∧ care = 0
    let bondTime := day ≤ bond + 60
    bondTime ∧ ¬redeem ↔ day ≤ bond+60 ∧ (transfer+60 < day ∨ care > 0) := by
  dsimp only
  omega

--@ 42407 42412 42420 | 法院可延期或提解不能替代日落后拘捕特别授权或使被拘者丧失迅速听证权 | 假定本章合法令状、因藐视被拘，延期和提解为程序选项，未定期限或制裁
theorem contemptProcess (afterSunset specialCause adjourned detained : Bool) :
    let timeGate := afterSunset = false ∨ specialCause = true
    let speedy := detained = true
    (adjourned = true ∧ speedy ∧ ¬timeGate ↔ adjourned = true ∧ detained = true ∧ afterSunset = true ∧ specialCause = false) ∧ (afterSunset = true → specialCause = false → ¬timeGate) := by
  dsimp only
  grind

--@ 42408 42410 | 违法赌博满百与订约时无意付款为分别控由，送达后必要生活债偿付另免该项藐视 | 前两者已具书面宣誓时序；后一项固定其余转款与意图、证明，排其他免责
theorem chargedGrounds (risked : Nat) (contract noPay afterService necessaries : Bool) :
    let allegation := risked ≥ 100 ∨ (contract = true ∧ noPay = true)
    let transfer := afterService = true ∧ necessaries = false
    (allegation ∧ afterService = true ∧ ¬transfer ↔ afterService = true ∧ necessaries = true ∧ (risked ≥ 100 ∨ (contract = true ∧ noPay = true))) ∧ (risked = 99 → contract = false → ¬allegation) := by
  dsimp only
  grind

--@ 42416 42420 | 检察官异地居住或不能出席可另指律师，证人经合式传唤的到场义务仍独立 | 限该检察官应出席的本章讯问，未推必须代任
theorem substituteCounsel (resides presentPossible summoned : Bool) :
    let substitute := resides = false ∨ presentPossible = false
    let witnessDuty := summoned = true
    substitute ∧ witnessDuty ∧ ¬(resides = false ∧ presentPossible = false) ↔ summoned = true ∧ ¬(resides = true ↔ presentPossible = true) := by
  dsimp only
  grind


--@ 42400 42412 42411 | 合法代行法官提解具保可行与债务人因债属本章前保无法以新保取得撤销不同 | 既已收押、非已全清，自然人自请具保，仅论专条程序
theorem bringForBond (actingJustice imprisoned priorChapterBond approved : Bool) :
    let bring := actingJustice = true ∧ imprisoned = true
    let endByBond := approved = true ∧ priorChapterBond = false
    bring ∧ ¬endByBond ↔ actingJustice = true ∧ imprisoned = true ∧ (priorChapterBond = true ∨ approved = false) := by
  dsimp only
  grind

--@ 42418 33687 | 同样一直无资，欠税随时可申请处理的时机与纯罚金满一月报告门槛不同；沿用三月描述会漏一二月 | 限合法已收押、无其他事由，整月观察，不把报告或具备条件当成释放
theorem taxCrossClock (months : Nat) (noMeans : Bool) :
    let taxTime := noMeans = true
    let fineReportDue := months ≥ 1
    let imported := months ≥ 3
    (taxTime ∧ ¬fineReportDue ↔ noMeans = true ∧ months = 0) ∧ (fineReportDue ∧ ¬imported ↔ months = 1 ∨ months = 2) ∧ (imported → fineReportDue) := by
  dsimp only
  grind

--@ 42425 42438 | 仅有效扣押不动产时判决范围限于扣押物且一年内仍须按令通知 | 限非本州居民、无任何代理送达，管辖与正当程序另已满足
theorem attachmentOnly (inState servedOutside attached orderedNoticeInYear : Bool) :
    let served := inState = true ∨ servedOutside = true
    let maintain := served ∨ (attached = true ∧ orderedNoticeInYear = true)
    let limited := maintain ∧ ¬served
    (limited ↔ inState = false ∧ servedOutside = false ∧ attached = true ∧ orderedNoticeInYear = true) ∧ (inState = false → servedOutside = false → orderedNoticeInYear = false → ¬maintain) := by
  dsimp only
  grind

--@ 42436 42437 | 非居民个人在州内有固定营业地或临时建设均走§5而非§5A，后者证据不得晚于答辩日 | 限营业所生诉讼、无延展、州内居民代理或书记已受件且寄送完成
theorem serviceAgent (filed answer : Nat) (usualOffice construction affidavit proof : Bool) :
    let five := usualOffice = true ∨ construction = true
    let clerkGate := ¬five ∧ affidavit = true ∧ proof = true ∧ filed ≤ answer
    (¬five ∧ ¬clerkGate ↔ usualOffice = false ∧ construction = false ∧ (affidavit = false ∨ proof = false ∨ filed > answer)) := by
  dsimp only
  grind

--@ 42439 42434 | 非居民原告须应反请求，原诉被告离州未亲送或地点错送应续案通知 | 同案分别测两方、原告已提示法院，排§5A与其他通知争议
theorem claimantAnswer (nonresidentPlaintiff absent unknown served errorAtPlace : Bool) :
    let continueCase := ((absent = true ∨ unknown = true) ∧ served = false) ∨ errorAtPlace = true
    let answer := nonresidentPlaintiff = true
    answer ∧ ¬continueCase ↔ nonresidentPlaintiff = true ∧ ((absent = false ∧ unknown = false) ∨ served = true) ∧ errorAtPlace = false := by
  dsimp only
  grind

--@ 42441 42427 42428 | 缺席一年内双倍保金执行与土地占有令免保金不同；逾年改判的土地返还不受§11一年句直接限制 | 两类原判分别讨论，无其他执行例外，均已符合各自前提
theorem seisinPair (amount bond : Nat) (earlyExecution earlyReview reversed : Bool) :
    let money := earlyExecution = false ∨ bond = 2*amount
    let land := reversed = true
    let retake := reversed = true ∧ earlyReview = true
    (land ∧ ¬retake ∧ ¬money ↔ reversed = true ∧ earlyReview = false ∧ earlyExecution = true ∧ bond ≠ 2*amount) := by
  dsimp only
  grind


--@ 42429 42432 42433 | 混合诉的送达走地产路径、判决担保复查走侵权路径；各自以缺席者单独为被告 | 限数被告中一人离州、其他门槛外给，不把所有条件归给同一路
theorem mixedDefendants (realService tortService realJudgment tortJudgment : Bool) :
    let mixed := realService = true ∧ tortJudgment = true
    let allReal := realService = true ∧ realJudgment = true
    let allTort := tortService = true ∧ tortJudgment = true
    (mixed ∧ ¬allReal ∧ ¬allTort ↔ realService = true ∧ tortJudgment = true ∧ tortService = false ∧ realJudgment = false) := by
  dsimp only
  grind

--@ 42430 42431 | 已送达共同订约人可先判，未送达者需独立判断；未清偿可再诉其他人，不等于直接执行 | 限合同之诉、州内外各一，已判且未届其他障碍
theorem jointDefendants (judgment credited : Nat) (absentIndividuallyEligible : Bool) :
    let again := credited < judgment
    let inFirst := absentIndividuallyEligible = true
    (again ∧ ¬inFirst ↔ judgment > credited ∧ absentIndividuallyEligible = false) ∧ (credited = judgment → ¬again) := by
  dsimp only
  grind

--@ 42442 42450 42476 | 侵占动产请求的死后新诉与独方中途死亡续行分流 | 固定唯一原告、三日期不同、未触其他时效
theorem survivingClaim (filed death judgment : Nat) :
    filed < judgment → death ≠ filed → death < judgment → ((death < filed ∨ (filed < death ∧ death < judgment)) ∧ ¬(death < filed ∧ filed < death)) := by
  omega

--@ 42448 42449 42485 | 扣押官员死亡不当然终结取回诉，代表败诉而遗产足付该损害时总债务超资也可全付 | 仅遗产中付款，不以代表私人财物清偿死者债务
theorem officerEstate (assets damages otherDebts : Nat) :
    (damages ≤ assets ∧ assets < damages + otherDebts) ↔ (damages ≤ assets ∧ assets-damages < otherDebts) := by
  omega

--@ 42451 42452 42453 | 民诉规则范围内排除旧引证制；超具保一年错过普通途径与期内送达提前不足不同 | 限非自愿出庭、唯一被告，错期另诉仅论可请求，不释疏忽类型
theorem citationRoute (lead : Nat) (coveredByRules withinBondYear : Bool) :
    let ordinary := coveredByRules = false ∧ withinBondYear = true ∧ lead ≥ 14
    let remedial := coveredByRules = false ∧ withinBondYear = false
    (coveredByRules = false ∧ ¬ordinary ∧ ¬remedial ↔ coveredByRules = false ∧ withinBondYear = true ∧ lead ≤ 13) ∧ (coveredByRules = true → ¬ordinary ∧ ¬remedial) := by
  dsimp only
  grind

--@ 42453 42454 42455 | 受任九月内既未书面通知又未案卷提示可成补救理由，但申请前无关分配不受影响 | 限§5A特别诉已受理，未推实体获准，时点为完整月份
theorem dualSilence (written suggested payment application : Nat) (unrelated : Bool) :
    let basis := written > 9 ∧ suggested > 9
    let safe := unrelated = true ∧ payment < application
    (basis ∧ safe ↔ written ≥ 10 ∧ suggested ≥ 10 ∧ unrelated = true ∧ payment < application) ∧ (written = 9 → ¬basis) := by
  dsimp only
  grind

--@ 42456 42487 42488 | 未依传到场缺席不承担个人费用，与已接手抗辩败诉的费用执行不同 | 旧引证程序与实际接手两互斥情境，有损害和费用，未论事后核销
theorem estateCosts (damages costs : Nat) (assumed : Bool) :
    let againstRep := if assumed = true then costs else 0
    let againstEstate := if assumed = true then damages else damages+costs
    againstRep+againstEstate = damages+costs ∧ (againstRep > 0 ↔ assumed = true ∧ 0<costs) := by
  dsimp only
  split <;> grind


--@ 42443 42459 42458 | 复数原告一人死亡未及时动议或权益移转时其余人可主张现有份额，及时加入的受遗人只据自己权源 | 固定地产或混合诉终判前，候选系首顺位占有自由保有人
theorem multipleHeirs (transferred timelyMotion : Bool) :
    let alone := transferred = true ∨ timelyMotion = false
    let withHeir := transferred = false ∧ timelyMotion = true
    (¬alone ↔ withHeir) ∧ (transferred = true → ¬withHeir) := by
  dsimp only
  grind

--@ 42444 42446 | 诉中失能可设监护代理；死亡改由未自愿应诉继承人在原告请求后被召 | 地产或混合诉，唯一被告、固定须帮助，两个互斥事件
theorem guardianOrHeir (deceased voluntary requested : Bool) :
    let guardian := deceased = false
    let summon := deceased = true ∧ voluntary = false ∧ requested = true
    (¬guardian ∧ ¬summon ↔ deceased = true ∧ (voluntary = true ∨ requested = false)) ∧ (guardian → ¬summon) := by
  dsimp only
  grind

--@ 42447 42478 42479 42480 | 法定公职相对人辞职可续诉，遗产代表死亡另按判前接替及判后遗嘱法院令状、其他列名法院动议分流 | 限存在有效继任，判后另得依原条件上诉，不计上诉期限
theorem officeSuccession (publicResignation estateDeath postJudgment probate : Bool) :
    let pending := publicResignation = true ∨ (estateDeath = true ∧ postJudgment = false)
    let writ := estateDeath = true ∧ postJudgment = true ∧ probate = true
    let motion := estateDeath = true ∧ postJudgment = true ∧ probate = false
    let appeal := estateDeath = true ∧ postJudgment = true
    (appeal ↔ (writ ∨ motion)) ∧ (¬(writ ∧ motion)) ∧ (pending ∧ appeal → publicResignation = true) := by
  dsimp only
  grind

--@ 42481 42482 42483 | 特别保管物被侵占，向责任人遗产请求不加惩罚项，保管人代表取回赔款扣费归受益人 | 限实际价值等于损失；另比较依判决原物返还且库存已列的记账，非两次受偿
theorem specialGoods (actual punitive expenses : Nat) (inventory returnedWithProof : Bool) :
    let delivered := actual-expenses
    let accountCredit := inventory = true ∧ returnedWithProof = true
    expenses ≤ actual → (delivered + expenses = actual ∧ (delivered + expenses = actual+punitive ↔ punitive = 0) ∧ (inventory = true → (accountCredit ↔ returnedWithProof = true))) := by
  dsimp only
  grind

--@ 42484 | 有利害继承人等请求遭拒或代表无力均可为遗产起诉，房产未获出售许可不单独阻止 | 限信托类推其他条件具备，尚未免除程序要件
theorem estateAction (interested requested refused disabled licensed : Bool) :
    let standing := interested = true ∧ ((requested = true ∧ refused = true) ∨ disabled = true)
    standing ∧ ¬(standing ∧ licensed = true) ↔ interested = true ∧ licensed = false ∧ ((requested = true ∧ refused = true) ∨ disabled = true) := by
  dsimp only
  grind

--@ 42460 42461 42596 | 纯文本误套道路死亡上限及通则时即使本金未过四千，整年利息后自3572美元起可跨线 | 故意忽略Gallant与第258章禁息的对照器，整数美元，一整年，不作市方实际付款
theorem deathInterest (principal : Nat) :
    principal ≤ 4000 → ((112*principal > 400000 ↔ principal ≥ 3572) ∧ 112*principal ≤ 448000) := by
  omega

--@ 42462 42460 | 配偶加一支与加两支受益份额由半降至三分一；五千惩罚额底线另属加重要件 | 固定§2非雇主及非铁路例、两种子支情境，可分配价值为六整数倍，不判全部赔偿
theorem spouseShare (units penalty : Nat) (aggravated : Bool) :
    let oneChild := 3*units
    let twoChildren := 2*units
    let passes := aggravated = false ∨ penalty ≥ 5000
    (oneChild - twoChildren = units) ∧ (aggravated = true → passes → penalty ≥ 5000) := by
  dsimp only
  grind


--@ 42467 42468 42469 | 侵权人先死仍可追偿，同伤有意识痛苦赔偿入遗产，列支缺口对死亡赔偿的负担随之缩减 | 限§2与§5A成立、费用合格，不定分配优先序
theorem survivalAllocation (assets suffering charges deathFund : Nat) (wrongdoerFirst : Bool) :
    let oldGap := min deathFund (charges-assets)
    let revised := min deathFund (charges-(assets+suffering))
    wrongdoerFirst = true → (revised ≤ oldGap ∧ (oldGap > 0 ∧ revised = 0 ↔ deathFund > 0 ∧ assets < charges ∧ charges ≤ assets+suffering)) := by
  dsimp only
  omega

--@ 42464 42471 | 雇员非即时死亡且无有意识痛苦时两时间描述同真，两式至少一真 | 限雇主本人过失、排工伤特别法及同事例外，另具§2B所指受益人，只比时间分句不推双赔
theorem employeeOverlap (instant conscious : Bool) :
    let family := instant = true ∨ conscious = false
    let representative := instant = false ∨ conscious = true
    (family ∨ representative) ∧ (instant = false → ((family ∧ representative) ↔ conscious = false)) ∧ ((family ∧ representative) ↔ (instant = true ↔ conscious = true)) := by
  dsimp only
  grind

--@ 42472 42473 | 终判前可纠起诉路径，不把§2B两千至两万范围机械扩成§6C陪审团分配规则 | 固定仅路径错误，分配为两项非负金额和，无从推出真实裁额
theorem amendmentAndRange (request judgment total representative beneficiary : Nat) :
    let amend := request < judgment
    let directRange := 2000 ≤ total ∧ total ≤ 20000
    let distributed := total = representative+beneficiary
    (amend ∧ distributed ∧ ¬directRange ↔ request < judgment ∧ representative+beneficiary = total ∧ (total < 2000 ∨ total > 20000)) := by
  dsimp only
  omega

--@ 42474 35831 | 死亡在事故满一年后至满两年内时一年最低起诉期较普通两年期限向后移动，通知仍独立 | 固定死亡在通知期后、同月日周年无歧义，按整月比较，排其他延展与免通知
theorem employeeLimit (deathMonths filedMonths noticeDays : Nat) :
    3 ≤ deathMonths → deathMonths ≤ 24 → ((noticeDays ≤ 60 ∧ filedMonths ≤ max 24 (deathMonths+12) ∧ filedMonths > 24) ↔ (noticeDays ≤ 60 ∧ deathMonths > 12 ∧ 24 < filedMonths ∧ filedMonths ≤ deathMonths+12)) := by
  omega

--@ 42474 35831 | 死亡请求未通知可由知情或无损害任一排除该阻碍，误写兼具漏两类 | 只测§6F转入的第153章通知限制，未推实体成立
theorem noticeExceptions (notified employerKnows noPrejudice : Bool) :
    let permissive := notified = true ∨ employerKnows = true ∨ noPrejudice = true
    let restrictive := notified = true ∨ (employerKnows = true ∧ noPrejudice = true)
    permissive ∧ ¬restrictive ↔ notified = false ∧ ¬(employerKnows = true ↔ noPrejudice = true) := by
  dsimp only
  grind


--@ 42460 42461 42596 43772 | 城市道路缺陷死亡案的误套四千封顶加一年利息与十万封顶禁判前息的两算式仅在0与4480输出相同 | 同一人为输入裁量前金额，不复原真实案件或历史法整套责任，输入美元输出美分
theorem gallantEquality (dollars : Nat) :
    let stale := 112 * min dollars 4000
    let current := 100 * min dollars 100000
    (stale = current ↔ dollars = 0 ∨ dollars = 4480) ∧ (stale > current ↔ 0 < dollars ∧ dollars < 4480) := by
  dsimp only
  omega

--@ 42460 43774 | 两年内书面呈请且六个月沉默后起诉，在第25至36个月可能通过现行市方程序却被旧两年筛掉 | 同时受伤死亡和请求权发生，整月边界已过，排和解、明拒、延长及特别例外
theorem gallantClock (presented sued : Nat) :
    let municipal := presented ≤ 24 ∧ presented + 6 < sued ∧ sued ≤ 36
    let obsolete := sued ≤ 24
    (municipal ∧ ¬obsolete ↔ presented ≤ 24 ∧ max 24 (presented+6) < sued ∧ sued ≤ 36) ∧ (presented = 24 → sued = 31 → municipal) := by
  dsimp only
  omega

--@ 42462 27702 43772 | 伤害与死亡分别用道路特别限额与公雇主十万额，估值越过二百五十万后伤害上限不再上升 | 固定市方过失雇员在职、行人、通知及其余门槛皆过，不判死亡赔偿数
theorem roadFork (proposed valuation : Nat) :
    let injury := 500*proposed ≤ valuation ∧ proposed ≤ 5000
    let death := proposed ≤ 100000
    (injury → death) ∧ (valuation ≥ 2500000 → (death ∧ ¬injury ↔ 5000 < proposed ∧ proposed ≤ 100000)) := by
  dsimp only
  omega


--@ 43322 43333 43337 43338 | 有争议牲畜身价三名无利害评估人两人同意即可取双倍保金，返件另须评估证明 | 限损害扣留案，已具三人任命宣誓、交付前具保与令状仅列倍数，核两个候选估值
theorem herdAppraisal (votes value bond : Nat) (certified : Bool) :
    let pass := votes ≥ 2 ∧ bond = 2*value
    let complete := pass ∧ certified = true
    votes ≤ 3 → (complete ∧ ¬(votes = 3) ↔ votes = 2 ∧ bond = value+value ∧ certified = true) := by
  dsimp only
  grind

--@ 43339 43340 | 合法扣畜返还判决可阻原告再取，非法扣押另给原告损害和费用 | 限二择认定，区分法院选择给付而非返还
theorem beastResult (lawful choosesReturn : Bool) :
    let finalReturn := lawful = true ∧ choosesReturn = true
    let claimantDamages := lawful = false
    (¬finalReturn ∧ ¬claimantDamages ↔ lawful = true ∧ choosesReturn = false) ∧ (finalReturn → ¬claimantDamages) := by
  dsimp only
  grind

--@ 43341 43342 | 价超二十且事由适格的取物令，普通交付双倍保证至少42元 | 排第255章特别担保，限整数美元正当占有请求，第三人指非该案被告且处于扣押执行
theorem replevinBond (value bond : Nat) (illegal thirdParty : Bool) :
    let route := value>20 ∧ (illegal = true ∨ thirdParty = true)
    let deliver := route ∧ bond=2*value
    (deliver → 42 ≤ bond) ∧ (value = 20 → ¬route) ∧ (value=21 → bond=42 → (deliver ↔ (illegal = true ∨ thirdParty = true))) := by
  dsimp only
  grind

--@ 43327 43328 43336 | 司法官审核须另按旅程逐英里加一小时，非执行员核准时不能仅凭保证人不足向执行员追究 | 已写明听证及保证人资料，整英里；仅比较两核准渠道
theorem suretyJourney (miles hours : Nat) (judicial approved : Bool) :
    let timely := judicial = false ∨ miles+1 ≤ hours
    let officerShield := judicial = true ∧ approved = true
    (timely ∧ officerShield ↔ judicial = true ∧ approved = true ∧ miles < hours) ∧ (judicial = true → miles ≥ 1 → hours = 1 → ¬timely) := by
  dsimp only
  grind

--@ 43330 43331 | 善意原保补正防止形式驳回仍不免保证人另诉一年时限；原令是否登记改变核验事件 | 仅期间无延展，两个布尔值各为判后送达、回期后登记在一年内
theorem substituteBond (goodFaith fixed entered servedYear enteredYear : Bool) :
    let saved := goodFaith = true ∧ fixed = true
    let timely := (entered = true ∧ servedYear = true) ∨ (entered = false ∧ enteredYear = true)
    saved ∧ ¬timely ↔ goodFaith = true ∧ fixed = true ∧ ((entered = true ∧ servedYear = false) ∨ (entered = false ∧ enteredYear = false)) := by
  dsimp only
  grind

--@ 43343 43323 43324 43325 | 返还案整年延误按物值12%下限，债权人按同额本金获12%后仅半数抵判债 | 限物值等于未偿本金为百元倍数、已扣执行费后足额、单纯延误
theorem returnInterest (hundreds damages proceeds fees : Nat) :
    (12*hundreds ≤ damages ∧ fees+112*hundreds ≤ proceeds) → (6*hundreds+6*hundreds ≤ damages ∧ 100*hundreds+6*hundreds ≤ proceeds-fees ∧ proceeds-fees ≥ 112*hundreds) := by
  omega

--@ 43332 43326 | 非法拘留物品的损害评估如已由陪审团审理则不能改法院；返还令格式不属原告获赔门槛 | 限已裁非法、选项为法院或另组陪审、返还令不用
theorem unlawfulGoods (unlawful triedByJury electNewJury : Bool) :
    let court := unlawful = true ∧ triedByJury = false ∧ electNewJury = false
    let byJury := unlawful = true ∧ (triedByJury = true ∨ electNewJury = true)
    (court ∨ byJury ↔ unlawful = true) ∧ ¬(court ∧ byJury) := by
  dsimp only
  grind

--@ 43334 43335 | 原扣押物终判早于返还时改由返还后30日截止，恰为两日较晚者加30 | 适用返还判决，检查令状实质合式；不含原为已执行扣押的另一支
theorem returnDateGoods (judgment returned execution : Nat) (formOk : Bool) :
    let endDay := if judgment < returned then returned+30 else judgment+30
    (formOk = true ∧ returned ≤ execution ∧ execution ≤ endDay ↔ formOk = true ∧ returned ≤ execution ∧ execution ≤ max judgment returned + 30) := by
  dsimp only
  split <;> grind


--@ 43223 43227 | 违法进入或占有州地可由检察长或地区检察官追索，授地条件违反没收案另需州长会同同意 | 只审授权且已相信请求可成立，地点满足
theorem landRecovery (entered holds forfeiture governor council : Bool) :
    let basic := entered = true ∨ holds = true
    let valid := basic ∧ (forfeiture = false ∨ (governor = true ∧ council = true))
    basic ∧ ¬valid ↔ (entered = true ∨ holds = true) ∧ forfeiture = true ∧ (governor = false ∨ council = false) := by
  dsimp only
  grind

--@ 43229 43230 43226 | 无人作为继承人出面时另需连续三周公告；后来未列名被告应诉获胜仍需证明权益才有费用资格 | 固定疑似无主、未列名且后来主张权益，普通费用规则受特别门槛限制
theorem unknownHeir (weeks : Nat) (wins actualInterest : Bool) :
    let published := weeks ≥ 3
    let costs := wins = true ∧ actualInterest = true
    (published ∧ wins = true ∧ ¬costs ↔ 3 ≤ weeks ∧ wins = true ∧ actualInterest = false) ∧ (weeks=2 → ¬published) := by
  dsimp only
  grind

--@ 43232 43233 43234 | 州一获胜即取得占有仍可能遭未受判决拘束者另诉 | 限非继受者及期限未过；应诉或列名并获有效送达任一路会拘束
theorem statePossession (stateWon appearsAnswers named served timely : Bool) :
    let bound := appearsAnswers = true ∨ (named = true ∧ served = true)
    let later := stateWon = true ∧ named = false ∧ timely = true
    ((stateWon = true ∧ timely = true ∧ ¬bound) ↔ stateWon = true ∧ timely = true ∧ appearsAnswers = false ∧ (named = false ∨ served = false)) ∧ (later → appearsAnswers = false → ¬bound) := by
  dsimp only
  grind

--@ 43224 43225 | 州仍持有再诉须向占有人和公方送达，转出后诉自由保有人，未满六年亦可在胜诉后计租益改良 | 限未受拘束者、胜诉，未计算净额
theorem landRecoveryStages (years : Nat) (stillState servedOccupant servedState servedFreeholder : Bool) :
    let stage := (stillState = true ∧ servedOccupant = true ∧ servedState = true) ∨ (stillState = false ∧ servedFreeholder = true)
    (stage ∧ ¬(stage ∧ years ≥ 6) ↔ years<6 ∧ ((stillState = true ∧ servedOccupant = true ∧ servedState = true) ∨ (stillState = false ∧ servedFreeholder = true))) := by
  dsimp only
  grind

--@ 43388 | 有列名职务者送其一人即可，无则委员会过半；两人会无职务时须全送 | 不及志愿协会，人数为已送成员互异计数
theorem boardService (members served : Nat) (hasOfficer officerServed : Bool) :
    let gate := (hasOfficer = true ∧ officerServed = true) ∨ (hasOfficer = false ∧ members < 2*served)
    (members = 2 → hasOfficer = false → served ≤ members → (gate ↔ served=2)) ∧ (hasOfficer = true → officerServed = true → gate) := by
  dsimp only
  grind

--@ 43390 43391 43392 | 私权仅受威胁也可起诉，送副本不等同检察长介入；未介入且法院认定僭权则禁行而非没收 | 限私法人、适格地点及相关行为，资格以受害或危险比较
theorem corporatePrivilege (injured threatened copyServed intervenes usurpationFound : Bool) :
    let application := (injured = true ∨ threatened = true) ∧ copyServed = true
    let exclusion := application ∧ intervenes = false ∧ usurpationFound = true
    exclusion ∧ injured = false ↔ threatened = true ∧ copyServed = true ∧ intervenes = false ∧ usurpationFound = true ∧ injured = false := by
  dsimp only
  grind

--@ 43393 43386 | 公薪职位争议设检察长起诉途径，不吞并其他独立职责 | 限报酬由列举政府支付，其他职责外给，非一般私人争讼
theorem officeChallenge (holds claims listedPay separateDuty : Bool) :
    let path := (holds = true ∨ claims = true) ∧ listedPay = true
    let anyGround := path ∨ separateDuty = true
    anyGround ∧ ¬path ↔ separateDuty = true ∧ ((holds = false ∧ claims = false) ∨ listedPay = false) := by
  dsimp only
  grind


--@ 43421 43446 43449 43453 | 两人以上低地同组份额在请愿与组织会议人数门槛适用或，在支出决议适用且，差集恰单项过半 | 同一批人在各阶段分别请愿、有效出席或持授权、赞成支出，非同一行为，不判组织案通过
theorem reclamationThreshold (owners value acreage : Nat) :
    let quorum := owners ≥ 2 ∧ (2*value > 100 ∨ 2*acreage > 100)
    let funds := owners ≥ 2 ∧ 2*value > 100 ∧ 2*acreage > 100
    (funds → quorum) ∧ (quorum ∧ ¬funds ↔ owners ≥ 2 ∧ ((value > 50 ∧ acreage ≤ 50) ∨ (value ≤ 50 ∧ acreage > 50))) := by
  dsimp only
  omega

--@ 43449 43453 | 四业主各自参加或不参加均可构成成功组，但仅AB或仅CD只过出席门槛，支出需至少三人 | 固定AB各30价值20面积，CD各20价值30面积，每位出席者均投赞成，比较两阶段，排代表与弃权
theorem ownersCoalition (memberA memberB memberC memberD : Bool) :
    let hi := (if memberA = true then 1 else 0) + (if memberB = true then 1 else 0)
    let lo := (if memberC = true then 1 else 0) + (if memberD = true then 1 else 0)
    let value := 30*hi + 20*lo
    let land := 20*hi + 30*lo
    let organize := (value > 50 ∨ land > 50) ∧ 2*(hi+lo)>hi+lo
    let spend := value > 50 ∧ land > 50
    (spend ↔ hi+lo ≥ 3) ∧ (spend → organize) ∧ (organize ∧ ¬spend ↔ (memberA = true ∧ memberB = true ∧ memberC = false ∧ memberD = false) ∨ (memberA = false ∧ memberB = false ∧ memberC = true ∧ memberD = true)) := by
  dsimp only
  cases memberA <;> cases memberB <;> cases memberC <;> cases memberD <;> decide

--@ 43446 43451 | 项目听证须同时距刊发与寄发至少七日，异议听证不得在通知后七日内 | 同样日差、按第七日计入禁止期这一读法；法定异议已经十五日内提出
theorem noticeGap (published mailed hearing objection : Nat) :
    let first := published+7 ≤ hearing ∧ mailed+7 ≤ hearing
    let next := objection ≤ 15 ∧ mailed+7 < hearing
    (objection ≤ 15 → (first ∧ ¬next ↔ published ≤ mailed ∧ hearing = mailed+7)) := by
  dsimp only
  omega

--@ 43451 43423 | 地区测算受益超过损害与损害超过受益互斥，正摊征项留置期自征收年七月一日算两年 | 限正受益业主确已被摊征且计划已录，按周年整年比较，不推具体比例
theorem benefitMargin (benefit loss sinceJuly : Nat) :
    let base := benefit-loss
    let compensation := loss-benefit
    let stillLien := base > 0 ∧ sinceJuly < 2
    (base > 0 → compensation = 0) ∧ (stillLien ↔ loss < benefit ∧ sinceJuly ≤ 1) := by
  dsimp only
  omega


--@ 43449 43453 | 四业主逐人取投影均见参加和不参加两种状态，把其余三人固定出席赞成即可作证 | 延续AB各30价值20面积、CD各20价值30面积，比较组织条件与支出条件，非实际投票史
theorem individualProjections (bit : Bool) :
    let joint := fun (a b c d : Bool) =>
      let top : Nat := a.toNat + b.toNat
      let low : Nat := c.toNat + d.toNat
      let val := top*30 + low*20
      let area := top*20 + low*30
      let organizes := (50 < val ∨ 50 < area) ∧ 2 * (top+low) > top+low
      let spends := 50 < val ∧ 50 < area
      organizes ∧ spends
    joint bit true true true ∧ joint true bit true true ∧
    joint true true bit true ∧ joint true true true bit := by
  cases bit <;> decide


--@ 43422 43449 | 区改良延期首期债券期限不同于经费周转票据，二年以下也仍须监督委员会多数准付 | 限监督委员会三人、理事会批准延期且首期不晚于到期，只审年限及签批
theorem financingTerms (firstPrincipal maturity votes : Nat) :
    let bond := firstPrincipal ≤ 5 ∧ firstPrincipal ≤ maturity ∧ maturity ≤ 25
    let shortNote := maturity ≤ 2 ∧ votes ≥ 2
    (bond ∧ ¬shortNote ↔ bond ∧ (maturity ≥ 3 ∨ votes ≤ 1)) ∧ (firstPrincipal = 5 → maturity = 25 → bond ∧ ¬shortNote) := by
  dsimp only
  omega

--@ 43424 43422 43453 | §10首种预存筹资较一般支出双过半还需全员同意，欠缺时不能仅凭多数进入施工阶段 | 固定§§1至7已过、无其他付款安排、已实际备齐款项且施工方式批准
theorem allMembers (areaVotes valueVotes supporters members : Nat) :
    let expense := 2*areaVotes > 100 ∧ 2*valueVotes > 100
    let ready := expense ∧ supporters=members
    supporters≤members → (expense ∧ ¬ready ↔ areaVotes≥51 ∧ valueVotes≥51 ∧ supporters<members) := by
  dsimp only
  omega

--@ 43425 43451 | 私地临时坝异议停工与摊征异议复审虽同30日，分别从书面异议与决定通知起算 | 限有资格者、适格法院、其他通知手续已履行，同日递件
theorem objectionDates (appealNotice boardDecision filing : Nat) :
    ((filing ≤ appealNotice+30 ∧ ¬(filing ≤ boardDecision+30)) ↔ boardDecision < appealNotice ∧ boardDecision+30 < filing ∧ filing ≤ appealNotice+30) := by
  omega

--@ 43426 43427 43428 | 追加水力改良须原项已完、区投票并获批，计划获准不能替代凭单核准 | 限组织区合法会议、监督委员会执行、水力开发批准和计划批准分别输入
theorem waterPowerItems (originalDone voted plansOk waterApproved vouchersOk : Bool) :
    let proceed := originalDone = true ∧ voted = true ∧ plansOk = true ∧ waterApproved = true
    let payable := proceed ∧ vouchersOk = true
    (proceed ∧ ¬payable ↔ originalDone = true ∧ voted = true ∧ plansOk = true ∧ waterApproved = true ∧ vouchersOk = false) ∧ (originalDone = false → ¬payable) := by
  dsimp only
  grind

--@ 43429 43447 | 阻断改良沟渠的罚金下限不成为实际损害追偿下限；专款拨付另需付款令 | 限符合第14C条设施、实损已核，§5A基金分支不判具体资金进入
theorem ditchDamages (fine damage : Nat) (warrant : Bool) :
    let penalty := fine ≥ 10
    let recover := damage > 0
    let release := recover ∧ warrant = true
    (penalty ∧ recover ∧ damage < 10 ∧ ¬release ↔ fine ≥ 10 ∧ 1 ≤ damage ∧ damage ≤ 9 ∧ warrant = false) := by
  dsimp only
  grind

--@ 43430 43450 | 蚊控区自行聘任不能代替员工责任险投保须核服务批准及职务范围 | 限法定地区获聘职员、正当保费，未判保险人必赔
theorem employmentInsurance (hired serviceApproved inScope : Bool) :
    let insured := hired = true ∧ serviceApproved = true ∧ inScope = true
    hired = true ∧ ¬insured ↔ hired = true ∧ (serviceApproved = false ∨ inScope = false) := by
  dsimp only
  grind

--@ 43443 43444 43436 | 湿地勘查委聘人员入地依勘查意愿，即使进入有据委员仍不可额外取酬 | 限受雇工程师与监督委员不同，委员合理差旅另可报，未论搜查权限
theorem surveyExpenses (travel extra : Nat) (engaged boardWantsSurvey : Bool) :
    let entry := engaged = true ∧ boardWantsSurvey = true
    let eligible := travel
    entry → (eligible = travel+extra ↔ extra=0) := by
  dsimp only
  omega


--@ 43431 43432 43434 | 通行确需跨越仅开工程路径，征取私人土地另需公益必要及取地必要 | 限跨县、申请投大部所在县、担保合格、已听证检查，仅审必要条件
theorem crossingTaken (countyPercent : Nat) (needsCrossing secured publicNeed takingEssential : Bool) :
    let file := countyPercent > 50 ∧ needsCrossing = true ∧ secured = true
    let taking := file ∧ publicNeed = true ∧ takingEssential = true
    (file ∧ ¬taking ↔ countyPercent≥51 ∧ needsCrossing = true ∧ secured = true ∧ (publicNeed = false ∨ takingEssential = false)) := by
  dsimp only
  grind

--@ 43433 43438 43439 | 单镇申请时免通知本镇，三周公告与两月登记各自保留；民选委员逐服务日两美元 | 限全地一镇已先备案且镇机关办理，按连续刊登周、完整月和委员服务人日，记录费另计
theorem localPetition (weeks months personDays paid : Nat) (notifiedTown : Bool) :
    let timely := weeks ≥ 3 ∧ months ≤ 2
    let fees := paid = 2*personDays
    let faulty := timely ∧ fees ∧ notifiedTown = true
    (timely ∧ fees ∧ ¬faulty ↔ weeks ≥ 3 ∧ months ≤ 2 ∧ paid = personDays+personDays ∧ notifiedTown = false) := by
  dsimp only
  grind

--@ 43435 43437 | 两地受益1比2且分摊按此比例，赔偿额不能超过合计受益；两受益人修复动议须两人 | 限金额为三倍数、不论超额缺口如何另行承担，维修必要
theorem repairContribution (unitBenefit unitAssessment favor : Nat) :
    let assessed := unitAssessment ≤ unitBenefit ∧ 2*unitAssessment ≤ 2*unitBenefit
    let repair := 2*favor > 2
    (assessed ↔ 3*unitAssessment ≤ 3*unitBenefit) ∧ (favor ≤ 2 → (repair ↔ favor = 2)) := by
  dsimp only
  omega

--@ 43441 | 沿海相邻市镇至少两地成区，周年退出用同类表决，提前十至六十日含两端 | 固定初始审批与投票合法且已通知理事会，不套蚊控区
theorem flyDistrict (towns lead : Nat) (anniversary sameVote : Bool) :
    let valid := towns ≥ 2 ∧ anniversary = true ∧ sameVote = true ∧ 10 ≤ lead ∧ lead ≤ 60
    towns>1 → anniversary = true → sameVote = true → (valid ∧ ¬(10<lead ∧ lead<60) ↔ lead=10 ∨ lead=60) := by
  dsimp only
  grind

--@ 43445 43447 43448 | 公权发起不得组区；获指定区域即使仅可能孳生，适格机关可经通知及不消除转入治理 | 限政府路径、公益及立项确认、指定名称资金充足、经批准治理，外给通知与不作为
theorem mosquitoRoute (government infested likely written failure : Bool) :
    let nonDistrict := government = true
    let abate := nonDistrict ∧ (infested = true ∨ likely = true) ∧ written = true ∧ failure = true
    abate ∧ infested = false ↔ government = true ∧ infested = false ∧ likely = true ∧ written = true ∧ failure = true := by
  dsimp only
  grind

--@ 43447 43452 | 全州公共卫生利益计入预算估算，不自动增加蚊控区法定评估和认证支出上限 | 限原确定数及评估数已给定，排另获拨款
theorem budgetEstimate (determined assessed spend estimate : Nat) (statewideBenefit : Bool) :
    let cap := assessed ≤ determined ∧ spend ≤ assessed
    let overstated := assessed ≤ determined ∧ spend ≤ assessed+estimate
    statewideBenefit = true → (overstated ∧ ¬cap ↔ assessed ≤ determined ∧ assessed < spend ∧ spend ≤ assessed+estimate) := by
  dsimp only
  intro _;omega


--@ 41708 41724 41710 | 缺席首席由在场适格资深法官代行，未安排到任何法官才进郡警长法定休庭路径 | 固定首席缺席，已作出席安排，单纯资历或原排班不足
theorem chiefAndAdjourn (arranged anyPresent seniorQualified proclaimed postedOrPublished : Bool) :
    let acting := anyPresent = true ∧ seniorQualified = true
    let notice := anyPresent = false ∧ proclaimed = true ∧ postedOrPublished = true
    ¬(acting ∧ notice) ∧ (arranged = true → anyPresent = false → ¬acting) ∧ (anyPresent = false → (notice ↔ proclaimed = true ∧ postedOrPublished = true)) := by
  dsimp only
  grind

--@ 41711 42034 42030 | 无法官书面令休庭须公开宣告；不安全迁址另需同县与命令规定的附加公示 | 限依法可兼宣告职务的警长、已具相应书面令，无额外酬金，比较两种独立路由
theorem adjournMethods (proclaimed additional sameCounty noJudge hazardous : Bool) :
    let shift := proclaimed = true ∧ additional = true ∧ sameCounty = true ∧ hazardous = true
    let adjourn := proclaimed = true ∧ noJudge = true
    adjourn ∧ hazardous = true ∧ ¬shift ↔ proclaimed = true ∧ noJudge = true ∧ hazardous = true ∧ (additional = false ∨ sameCounty = false) := by
  dsimp only
  grind

--@ 41709 41720 41716 | 异县同法院可作命令，紧急发令须转送案县，不使移庭越出本县 | 限公共业务确需移庭；紧急条件已判断，书记转送只作本路径合规
theorem crossCounty (sameCounty sameCourt urgent forwarded : Bool) :
    let moveSitting := sameCounty = true
    let process := sameCourt = true ∧ urgent = true ∧ forwarded = true
    (process ∧ ¬moveSitting ↔ sameCounty = false ∧ sameCourt = true ∧ urgent = true ∧ forwarded = true) ∧ (forwarded = false → ¬process) := by
  dsimp only
  grind

--@ 41712 41723 42034 | 法院可任必要人员及核准庭务开支，书记员兼宣告不另生工资 | 限依法指定、已核庭务费用和仅因兼任所加金额
theorem crierCost (allowedExpenses extraPay paid : Nat) (necessary appointedClerk : Bool) :
    let lawful := necessary = true ∧ appointedClerk = true
    lawful → (paid = allowedExpenses+extraPay ∧ paid ≤ allowedExpenses ↔ extraPay = 0 ∧ paid = allowedExpenses) := by
  dsimp only
  omega

--@ 41713 41714 | 全院上诉、第211章第4条及不可移转案排除并行路径，未排除仍须有法律问题才能走§1B报告 | 限无特别条款、既属最高司法法院管辖，报告为裁量
theorem concurrentLaw (appellate four untransferable lawQuestion : Bool) :
    let concurrent := appellate = false ∧ four = false ∧ untransferable = false
    let referable := concurrent ∧ lawQuestion = true
    (lawQuestion = true ∧ ¬referable ↔ lawQuestion = true ∧ (appellate = true ∨ four = true ∨ untransferable = true)) ∧ (concurrent ∧ ¬referable ↔ concurrent ∧ lawQuestion = false) := by
  dsimp only
  grind

--@ 41717 41718 | 统一程序规则填补未明定事项，出售一般修订本定价须不超印装纸成本且次年一月缴库 | 限其他法律一致且有拨款投票、未另处分
theorem ruleSale (price print bind paper month : Nat) (statuteAlreadyGoverns : Bool) :
    let withinGate := statuteAlreadyGoverns = false ∧ price ≤ print+bind+paper ∧ month=1
    withinGate ∧ price>print ↔ statuteAlreadyGoverns = false ∧ print<price ∧ price-print≤bind+paper ∧ month=1 := by
  dsimp only
  grind

--@ 41719 42031 | 节假日周六不能仅凭便利排班办普通事务，但仍可能因陪审事务或紧迫申请办理 | 固定审判部门具权机关已按便利排班，排刑事治安
theorem weekendTrial (holiday pressing jury : Bool) :
    let available := holiday = false ∨ pressing = true ∨ jury = true
    (holiday = true ∧ available ↔ holiday = true ∧ (pressing = true ∨ jury = true)) ∧ (holiday = true ∧ pressing = false ∧ jury = false → ¬available) := by
  dsimp only
  grind

--@ 41721 42029 | 用月份中第几周几确定下次开庭，不定期休庭不改变前日届满规则且明令到庭者不免责 | 限同类业务，下次周日序为一至四、首个同周日已定
theorem nextSitting (firstMatching ordinal observed : Nat) (adjourned expresslyNotified : Bool) :
    let nextStart := firstMatching + 7*(ordinal-1)
    let excused := adjourned = true ∧ expresslyNotified = false
    1 ≤ firstMatching → 1 ≤ ordinal → ((observed = nextStart-1 ↔ observed + 8 = firstMatching + 7*ordinal) ∧ (expresslyNotified = true → ¬excused)) := by
  dsimp only
  grind


--@ 42014 42018 | 会期双旗义务不因法庭可排除非必要未成年旁听者而变化 | 限未成年、两旗均尺寸适当，是否必要由法院另定
theorem spectator (session bothFlags neededWitness neededParty : Bool) :
    let exclude := session = true ∧ neededWitness = false ∧ neededParty = false
    let missing := session = true ∧ bothFlags = false
    (exclude ∧ missing ↔ session = true ∧ neededWitness = false ∧ neededParty = false ∧ bothFlags = false) ∧ (neededParty = true → ¬exclude) := by
  dsimp only
  grind

--@ 42019 42020 42015 | 劳资禁令藐视中不因波士顿居住单独排陪审员，庭外攻击另可庭前请求更换法官 | 固定故意违反合法禁令且同时构罪、非法院人员，interference含当庭或近处直接妨碍
theorem juryRequest (interference attacks demandBefore boston : Bool) :
    let jury := interference = false
    let replaceJudge := interference = false ∧ attacks = true ∧ demandBefore = true
    (jury ∧ boston = true ∧ ¬replaceJudge ↔ interference = false ∧ boston = true ∧ (attacks = false ∨ demandBefore = false)) ∧ (replaceJudge → jury) := by
  dsimp only
  grind

--@ 42021 42027 42032 | 依法发给警长的藐视程序可跨县送达，无法定样式时仍须合乎法律和惯例 | 限必要适当、其他合法性已具备，另有样式时固定已遵守
theorem contemptService (statutory conforms directed crossCounty : Bool) :
    let formOk := statutory = true ∨ conforms = true
    let duty := formOk ∧ directed = true
    duty ∧ crossCounty = true ↔ crossCounty = true ∧ directed = true ∧ (statutory = true ∨ conforms = true) := by
  dsimp only
  grind

--@ 42022 | 高院无陪审保留裁决超四月须及时书面说明且受准延长期覆盖 | 限副法官、完整周年月边界比较、获批期限从听审结束起算
theorem decisionPeriod (request decision extended : Nat) (writtenFull approved : Bool) :
    let valid := decision ≤ 4 ∨ (request ≤ 4 ∧ writtenFull = true ∧ approved = true ∧ decision ≤ extended)
    (decision>4 → valid → request<decision ∧ extended>4) ∧ (request>4 → (valid ↔ decision≤4)) := by
  dsimp only
  grind

--@ 42033 | 列举人员以收诉讼追收费用牟利为意图直接或间接诱交债权适用20至500美元罚幅 | 仅诱交分支、已符合对价要件，未定裁量金额
theorem collectionGain (fine : Nat) (direct indirect feeIntent : Bool) :
    let covered := (direct = true ∨ indirect = true) ∧ feeIntent = true
    let band := 20 ≤ fine ∧ fine ≤ 500
    (covered ∧ ¬band ↔ (direct = true ∨ indirect = true) ∧ feeIntent = true ∧ (fine ≤ 19 ∨ 501 ≤ fine)) := by
  dsimp only
  grind


--@ 43389 | 强制履行救济的土地法院路径较最高或高等法院另限土地权益或规划事项，遗漏规划会缩窄 | 固定三类法院之一、一般前提满足；未审实体裁量
theorem mandamusLand (forum : Nat) (title subdivision zoning : Bool) :
    let permitted := forum < 2 ∨ (forum = 2 ∧ (title = true ∨ subdivision = true ∨ zoning = true))
    let narrowed := forum < 2 ∨ (forum = 2 ∧ title = true)
    (permitted ∧ ¬narrowed ↔ forum = 2 ∧ title = false ∧ (subdivision = true ∨ zoning = true)) ∧ (forum<2 → permitted) := by
  dsimp only
  grind

--@ 42185 42189 42196 | 居民向反歧视委员会申诉，受助、税后收入或特殊困难任一可过贫困关，收费预期仍受限制 | 假定无力自聘、非刑事及其他禁止，限章内经费不定获援
theorem civilRightsAssistance (income poverty : Nat) (resident aid hardship feeGenerating : Bool) :
    let threshold := 4*income ≤ 5*poverty
    let eligible := resident = true ∧ (aid = true ∨ threshold ∨ hardship = true)
    let funding := eligible ∧ feeGenerating = false
    (funding ∧ ¬threshold ↔ resident = true ∧ feeGenerating = false ∧ 4*income > 5*poverty ∧ (aid = true ∨ hardship = true)) ∧ (feeGenerating = true → ¬funding) := by
  dsimp only
  grind

--@ 42185 42196 | 两类资金穷尽总额时地方份额八成下限与全州两成上限等价，漏记余额时后者不足 | 固定年度，限金额划分，不代替按服务区人数的地方分配
theorem aidDistribution (total localAid statewideAid : Nat) :
    (total = localAid+statewideAid → (5*localAid ≥ 4*total ↔ 5*statewideAid ≤ total)) ∧ (total = 100 → localAid = 79 → statewideAid = 20 → 5*statewideAid ≤ total ∧ ¬(5*localAid ≥ 4*total) ∧ localAid+statewideAid < total) := by
  omega

--@ 42185 42186 42188 | 六月三十日起第63日九月一日定名单，第93日十月一日付款上限，报告第90日独立 | 普通首轮七月一日前含当日申请，原始日差无顺延，排可选次轮
theorem aidYear (applyDay decideDay payDay reportDay : Nat) :
    let cycle := applyDay ≤ 1 ∧ decideDay ≤ 63 ∧ payDay ≤ 93
    let report := reportDay ≤ 90
    cycle → (payDay > 90 → report → reportDay < payDay ∧ decideDay < payDay ∧ payDay-90 ≤ 3) := by
  dsimp only
  omega

--@ 42191 42192 | 董事内选副主席与可由非董事任秘书、财务的资格不同，执行主任另聘顾问另需批准 | 限只测成员和授权，不判断兼任
theorem legalBoard (boardMember advisorApproval viceRole seeksConsultancy : Bool) :
    let officeOk := viceRole = false ∨ boardMember = true
    let gate := officeOk ∧ (seeksConsultancy = false ∨ advisorApproval = true)
    (boardMember = false ∧ gate ↔ boardMember = false ∧ viceRole = false ∧ (seeksConsultancy = false ∨ advisorApproval = true)) ∧ (viceRole = true → gate → boardMember = true) := by
  dsimp only
  grind

--@ 42193 42195 | 法援法人参诉以自身或受资助方为当事人、或受资助方代理适格人涉本章解释为入口，均不得代他人 | 限§8参与资格，不评一般司法适格
theorem litigationCapacity (selfParty recipientParty representsEligible interpretation forAnother : Bool) :
    let path := selfParty = true ∨ recipientParty = true ∨ (representsEligible = true ∧ interpretation = true)
    let ok := path ∧ forAnother = false
    (ok ∧ selfParty = false ∧ recipientParty = false ↔ selfParty = false ∧ recipientParty = false ∧ representsEligible = true ∧ interpretation = true ∧ forAnother = false) ∧ (forAnother = true → ¬ok) := by
  dsimp only
  grind

--@ 42194 42195 | 雇员未获项目主任明准提出集体诉讼可触发纠正，资助终止仍须听证 | 固定雇员已实施、受资助机构确有违规时才可考虑终止，非当然驳回
theorem classRemedy (directorApproved recipientViolation hearing : Bool) :
    let staffViolation := directorApproved = false
    let termination := recipientViolation = true ∧ hearing = true
    staffViolation ∧ ¬termination ↔ directorApproved = false ∧ (recipientViolation = false ∨ hearing = false) := by
  dsimp only
  grind


--@ 41129 41130 41159 | 州内合格国民银行监护人免一般保证人仍须法官或登记官书面签批；另令追加保障须处理 | 限履职前一般监护保证，银行额外命令路径已依利害申请，不含其他例外
theorem probateSecurity (bank signedApproval sureties extraOrder extraSatisfied : Bool) :
    let bond := signedApproval = true ∧ (bank = true ∨ sureties = true) ∧ (extraOrder = false ∨ extraSatisfied = true)
    (bank = true ∧ ¬bond ↔ bank = true ∧ (signedApproval = false ∨ (extraOrder = true ∧ extraSatisfied = false))) ∧ (bank = false → bond → sureties = true) := by
  dsimp only
  grind

--@ 41184 41163 41164 41165 | 执行取得与未止赎抵押资产均有赎回后解除路径，未赎回前出售方式取决于赎权是否终止 | 限遗产管理人已持有对应财产，无优先争议
theorem estateProperty (mortgage levy redeemed foreclosed : Bool) :
    let covered := mortgage = true ∨ levy = true
    let release := covered ∧ redeemed = true
    let saleAsPersonal := covered ∧ redeemed = false ∧ foreclosed = false
    covered → (¬release ∧ ¬saleAsPersonal ↔ redeemed = false ∧ foreclosed = true) := by
  dsimp only
  grind

--@ 41167 41168 | 修缮墓地与永久维护的审批要求不同，后者收款方限墓园公司或有墓地市镇 | 仅比较提前核定程序，固定金额合理且已通知
theorem burialApproval (petition cemetery eligibleTown : Bool) :
    let prospective := petition = true
    let upkeep := cemetery = true ∨ eligibleTown = true
    (prospective ∧ ¬upkeep ↔ petition = true ∧ cemetery = false ∧ eligibleTown = false) ∧ (upkeep ∧ cemetery = false → eligibleTown = true) := by
  dsimp only
  grind

--@ 41170 41173 | 信托保证保费经准后纯地产计收益，混合计本金，分表移列不改总额但改变分列 | 固定法院允许、单笔已付，三表完整且可负担，比较误全列本金
theorem trustSplit (fee schedules : Nat) (allReal : Bool) :
    let principal := if allReal = true then 0 else fee
    let income := if allReal = true then fee else 0
    schedules=3 → (principal+income=fee ∧ (principal ≠ fee ↔ allReal = true ∧ fee>0)) := by
  dsimp only
  cases allReal <;> simp <;> omega

--@ 41177 41179 41181 | 未列财物依法到手仍须计账；可宣誓询问和调取文件，要求补足另需错误处分 | 限法院行使裁量的必要事实，不推每案开庭
theorem inventoryOmission (omitted income : Nat) (received misapplied : Bool) :
    let account := if received = true then omitted+income else 0
    let restore := received = true ∧ misapplied = true
    (account>0 ∧ ¬restore ↔ received = true ∧ omitted+income>0 ∧ misapplied = false) := by
  dsimp only
  split <;> grind

--@ 41180 41181 41183 | 管理遗产地产收益与出售超估值额都计入，恰在超额时多于仅报收益 | 仅合法变价款已入账，另算增益和管理期收入，不重复计本金
theorem saleExcess (appraisal sale income : Nat) :
    income + (sale-appraisal) > income ↔ sale>appraisal := by
  omega

--@ 41178 | 接管财产先清政府项、再工资百元上限、末为六月内医疗费五十上限 | 假定仅三项、劳动在一年内，医生为家庭诊疗且金额正，排联邦特别法
theorem receiverOrder (available taxes wages medical months : Nat) :
    let balance := available-taxes-min wages 100
    let priority := if months ≤ 6 then min balance (min medical 50) else 0
    priority > 0 ↔ months≤6 ∧ taxes+min wages 100<available ∧ medical>0 := by
  dsimp only
  split <;> omega


--@ 41630 41631 41633 | 若把普通专向最高司法法院报告限制机械套年度活动报告，向议会报送必要与禁止不可并存；区分年度类型后两者可满足 | 固定公开年度汇总不含应保密个案，监督关系与信息报送分层，不断未解冲突
theorem recipientScope (annual legislature supreme containsConfidential : Bool) :
    let required := annual = true ∧ legislature = true ∧ supreme = true
    let rigid := legislature = false
    let byType := (legislature = false ∨ annual = true) ∧ containsConfidential = false
    ¬(required ∧ rigid) ∧ (required ∧ byType ↔ annual = true ∧ legislature = true ∧ supreme = true ∧ containsConfidential = false) := by
  dsimp only
  grind

--@ 41629 41632 41628 | 口头投诉或依合理资料自行启动，不由咨询意见自动触发；一年前旧行为可经连续行为末次例外纳入 | 排正当理由另准，按距启动日周年判断，假定实体可纪律审查
theorem disciplinaryInitiation (complaint motion advice early recurringRecent : Bool) :
    let start := complaint = true ∨ motion = true
    let timing := early = false ∨ recurringRecent = true
    let opened := start ∧ timing
    (advice = true ∧ complaint = false ∧ motion = false → ¬opened) ∧ (early = true ∧ opened ↔ early = true ∧ recurringRecent = true ∧ (complaint = true ∨ motion = true)) := by
  dsimp only
  grind

--@ 41632 41634 | 全体过半依可信优势认定可起正式指控，不能替代听证的明确且令人信服证明 | 固定未延误、听证已安排；报告后20日异议和建议听证后90日决定分算
theorem evidenceStep (allMembers votes objectionsDays decisionDays : Nat) (preponderance convincing : Bool) :
    let charged := 2*votes>allMembers ∧ preponderance = true
    let proof := convincing = true
    let timely := objectionsDays ≤ 20 ∧ decisionDays ≤ 90
    charged ∧ timely ∧ ¬proof ↔ allMembers < 2*votes ∧ preponderance = true ∧ convincing = false ∧ objectionsDays<21 ∧ decisionDays<91 := by
  dsimp only
  grind

--@ 41627 41634 | 否认被诉身体或精神状况与主动提出该状况为抗辩均触发特权放弃，未有律师另需公费委派 | 限相应失能程序且无其他放弃事由，未推全部健康资料可公开
theorem medicalPrivilege (denies raisesDefense represented : Bool) :
    let waived := denies = true ∨ raisesDefense = true
    let appoint := represented = false
    waived ∧ appoint ∧ ¬(denies = true ∧ raisesDefense = true) ↔ represented = false ∧ ¬(denies = true ↔ raisesDefense = true) := by
  dsimp only
  grind

--@ 41633 41634 41635 | 同意私下谴责不能代替跨过充分理由节点后三方同意继续保密 | 限有投诉者，分别检查宽严不同的同意要求，正式听证默认公开且保密非自动
theorem privacyContrast (reprimand judgePrivacy commissionPrivacy complainantPrivacy : Bool) :
    let optionalPrivacy := judgePrivacy = true ∧ commissionPrivacy = true ∧ complainantPrivacy = true
    (reprimand = true ∧ ¬optionalPrivacy ↔ reprimand = true ∧ (judgePrivacy = false ∨ commissionPrivacy = false ∨ complainantPrivacy = false)) ∧ (optionalPrivacy → complainantPrivacy = true) := by
  dsimp only
  grind


--@ 43711 43715 | 同控两放款人各未达五笔时合计仍可能达到五笔，票据列名计入放款 | 限连续十二月、多数同控，均为适格住宅抵押，无重叠与其他除外
theorem commonLoans (first second : Nat) :
    let removed := first+second<5
    let separate := first<5 ∧ second<5
    (separate ∧ ¬removed ↔ 1 ≤ first ∧ first ≤ 4 ∧ 1 ≤ second ∧ second ≤ 4 ∧ 5≤first+second) ∧ (first=2 → second=3 → ¬removed) := by
  dsimp only
  omega

--@ 43716 43718 | 初次申报办公经理资料不能替代新增地址提前三十日书告与各处公示 | 法人已有许可，分支准入另项齐全，排搬迁
theorem branchLicense (lead sites posted : Nat) (managerListed written : Bool) :
    let opening := managerListed = true ∧ written = true ∧ lead≥30 ∧ posted=sites
    managerListed = true ∧ ¬opening ↔ managerListed = true ∧ (written = false ∨ lead<30 ∨ posted≠sites) := by
  dsimp only
  grind

--@ 43713 43714 43722 | 单项违规非持照且非豁免者五千罚款和限申请令三十六月各有上限，禁令不替代损害救济 | 保留监管者有管辖权法院起诉和受害人请求，排调查费、只测界限
theorem regulatorMeasures (penalty banMonths : Nat) (courtCompetent injured : Bool) :
    let sanctions := penalty≤5000 ∧ banMonths≤36
    let enforcement := courtCompetent = true
    let privateRoute := courtCompetent = true ∧ injured = true
    sanctions ∧ enforcement ∧ ¬privateRoute ↔ penalty≤5000 ∧ banMonths≤36 ∧ courtCompetent = true ∧ injured = false := by
  dsimp only
  grind

--@ 43719 43720 | 停撤一般事由与临时制止所需书面不可弥补公益损害并非同一条件 | 限已违法或即将违法，普通听证另核，原合法合同义务不因此消灭
theorem licensingInterim (violation originalDefect written harm : Bool) :
    let revokeGround := violation = true ∨ originalDefect = true
    let emergency := written = true ∧ harm = true
    revokeGround ∧ ¬emergency ↔ (violation = true ∨ originalDefect = true) ∧ (written = false ∨ harm = false) := by
  dsimp only
  grind

--@ 43721 | 逾十五日未补正每继续一日五十，正当理由且非故意才免责 | 限通知已收、整日、无其他调整，非初次迟报
theorem reportPenalty (elapsed : Nat) (justified wilful : Bool) :
    let charge := if (justified = true ∧ wilful = false) then 0 else 50*(elapsed-15)
    charge>0 ↔ elapsed≥16 ∧ (justified = false ∨ wilful = true) := by
  dsimp only
  split <;> grind

--@ 43723 43734 | 继兄弟姐妹亦属近亲，律师附带服务的指定报酬例外不自动排除独立近亲路径 | 限同一谈判情形独立比较，仅两条豁免
theorem familyLicense (stepSibling attorney ancillary lenderPaid : Bool) :
    let exemption := stepSibling = true ∨ (attorney = true ∧ ancillary = true ∧ lenderPaid = false)
    (lenderPaid = true → (exemption ↔ stepSibling = true)) ∧ (exemption ∧ stepSibling = false → attorney = true ∧ ancillary = true ∧ lenderPaid = false) := by
  dsimp only
  grind

--@ 43735 43741 43736 | 通过统一系统的登记、指纹和信用报告授权与撤销记录的正式撤销例外并列 | 单项旧撤证处分且无其他阻断，不推必发证
theorem registryPacket (registered fingerprint credit revoked vacated : Bool) :
    let packet := registered = true ∧ fingerprint = true ∧ credit = true
    let gate := packet ∧ (revoked = false ∨ vacated = true)
    (packet ∧ ¬gate ↔ registered = true ∧ fingerprint = true ∧ credit = true ∧ revoked = true ∧ vacated = false) ∧ (packet → vacated = true → gate) := by
  dsimp only
  grind


--@ 43725 43739 43740 | 分项要求另达标时每授一小时可计两学时，未达八时不满足续期并可触发监管 | 限合格讲师获准抵扣、年度无重课，已履其他要求，非自动续期
theorem renewalHours (studied taught : Nat) :
    let hours := studied+2*taught
    let sufficient := hours ≥ 8
    (sufficient ∧ studied<8 ↔ studied<8 ∧ 8≤studied+2*taught) ∧ (studied=6 → (sufficient ↔ 1≤taught)) ∧ (¬sufficient → studied≤7 ∧ taught≤3) := by
  dsimp only
  omega

--@ 43738 | 总答对至少四分三与再考资格不同，三连败后仅等三十日不足 | 固定拟考卷有题、合法渠道，月份按实际日历，不等同180天
theorem examPause (questions correct days elapsedMonths failures : Nat) :
    let passed := 4*correct ≥ 3*questions
    let wait := days≥30 ∧ (failures<3 ∨ elapsedMonths≥6)
    (questions=100 → (passed ↔ correct≥75)) ∧ (failures=3 → elapsedMonths<6 → days≥30 → ¬wait) := by
  dsimp only
  omega

--@ 43726 43733 | 独家代理可用实体保证，索赔后可要求新保、获偿后必须立即要求，另设净资产不替代 | 原保金额充足、可设净资产门槛外给，未推已有具体数值
theorem suretyBond (employee exclusiveAgent recovered netWorthImposed metNetWorth : Bool) :
    let entityOk := employee = true ∨ exclusiveAgent = true
    let noNewBond := recovered = false
    let passes := entityOk ∧ noNewBond ∧ (netWorthImposed = false ∨ metNetWorth = true)
    (passes → recovered = false) ∧ (recovered = true ∧ metNetWorth = true → ¬passes) ∧ (employee = false → passes → exclusiveAgent = true) := by
  dsimp only
  grind

--@ 43730 43731 43727 43724 | 持照者情况申报、监管执法报告与本人挑战为不同环节；公开裁决资料已纳公开库不享本条保密 | 限原发起人、监管者录入；仅测§13(e)排除，不断其他保密或上诉
theorem registryPrivacy (conditionFiled enforcementReported publicDecision publicAccess commissionerEntered : Bool) :
    let reported := conditionFiled = true ∧ enforcementReported = true
    let outOfPrivacy := publicDecision = true ∧ publicAccess = true
    let challenge := commissionerEntered = true
    reported ∧ challenge ∧ ¬outOfPrivacy ↔ conditionFiled = true ∧ enforcementReported = true ∧ commissionerEntered = true ∧ (publicDecision = false ∨ publicAccess = false) := by
  dsimp only
  grind

--@ 43728 43729 43732 | 发起人网站载唯一号不补救当时不可得的利率承诺，监管检查可及相关档案 | 固定住宅贷款申请招揽、具体利率、原始文件在案，检查目的限合规
theorem webOffer (idShown availableAtOffering complianceReview : Bool) :
    let passes := idShown = true ∧ availableAtOffering = true
    let inspect := complianceReview = true
    inspect ∧ idShown = true ∧ ¬passes ↔ complianceReview = true ∧ idShown = true ∧ availableAtOffering = false := by
  dsimp only
  grind


--@ 43742 43743 43745 | 能力及本人识别为具结前提，执行另核书记见证入册和原件，须扣已注明付款 | 仅本章文书路径、债已到期含利息、无其他年限等其他阻碍，不授权人身拘押
theorem recognizanceDebt (total endorsed : Nat) (capacity knows proof attestedRecorded originalFiled : Bool) :
    let entry := capacity = true ∧ (knows = true ∨ proof = true)
    let issue := entry ∧ attestedRecorded = true ∧ originalFiled = true ∧ total-endorsed>0
    entry ∧ ¬issue ↔ entry ∧ (attestedRecorded = false ∨ originalFiled = false ∨ total ≤ endorsed) := by
  dsimp only
  grind

--@ 43744 43746 43747 43749 | 欠付时债权人死亡可持授权书，债务人死亡或超过最近注明付款后三年阻断通常首次执行 | 限最近注明付款在到期后、仅财产及首次令、日期按周年，不排另诉
theorem originalExecution (elapsedMonths : Nat) (creditorDead letters debtorDead : Bool) :
    let standing := creditorDead = false ∨ letters = true
    let issue := standing ∧ debtorDead = false ∧ elapsedMonths≤36
    standing ∧ ¬issue ↔ (creditorDead = false ∨ letters = true) ∧ (debtorDead = true ∨ elapsedMonths>36) := by
  dsimp only
  grind

--@ 43750 43744 | 错发或错误执行造成损害均可开启救济，异县本身在令指该县时不构成越域 | 限伤害与错误有因果联系，另有违法事由外给
theorem executionHarm (wrongIssue wrongLevy injured namedCounty : Bool) :
    let right := (wrongIssue = true ∨ wrongLevy = true) ∧ injured = true
    let wrongVenue := namedCounty = false
    (right ∧ ¬wrongVenue ∧ wrongIssue = false ↔ wrongIssue = false ∧ wrongLevy = true ∧ injured = true ∧ namedCounty = true) := by
  dsimp only
  grind

--@ 43751 43753 43754 43755 | 无专门程序时扣押后保管，申领人先申请评估可免扣押人立即申请；三名中立估值后双倍保金可交付 | 限有权扣押、合格保证与适格任命人，未决定最终权属
theorem forfeitureBond (appraisers value bond : Nat) (otherLaw applicantRequested : Bool) :
    let normal := otherLaw = false
    let requestDuty := normal ∧ applicantRequested = false
    let delivery := normal ∧ appraisers=3 ∧ bond=2*value
    delivery ∧ ¬requestDuty ↔ otherLaw = false ∧ applicantRequested = true ∧ appraisers=3 ∧ bond=value+value := by
  dsimp only
  grind

--@ 43757 43759 43760 43761 | 没收民诉地区庭张贴七日与高院刊两次首刊提前十四日不同；易腐且贬值另可申请提前变卖 | 固定两法院各有管辖、张贴和首刊同日且距各自目标日相同，§13评估人已认证
theorem forfeitureNotice (lead prints : Nat) (perishable depreciating : Bool) :
    let district := lead≥7
    let superior := lead≥14 ∧ prints≥2
    let earlySale := perishable = true ∧ depreciating = true
    district ∧ ¬superior ∧ earlySale ↔ lead≥7 ∧ (lead≤13 ∨ prints<2) ∧ perishable = true ∧ depreciating = true := by
  dsimp only
  grind



--@ 43752 43764 | 没收出售先扣扣押追诉出售费用，法院另从款中列保管费可能耗尽可归扣押人余额 | 限无另定归属、§9以外、无重复扣除
theorem seizureBalance (sale mandatory keeping : Nat) (ordered : Bool) :
    let before := sale-mandatory
    let after := before-(if ordered = true then keeping else 0)
    0<before ∧ after=0 ↔ ordered = true ∧ mandatory<sale ∧ sale≤mandatory+keeping := by
  dsimp only
  split <;> grind


--@ 43217 | 2026年将全体改为任一；被保护抵押房产的止赎禁令恰在部分职能停止且独立前提齐备时新增 | 固定有限非空非必要职能集，仅计拨款失败所致停摆；其余门槛独立，不代实际裁判
theorem shutdownAmendment (functions stopped : Nat) (coveredHome subjectWorker priorDebt documented severe : Bool) :
    let other := coveredHome = true ∧ subjectWorker = true ∧ priorDebt = true ∧ documented = true ∧ severe = true
    let old := functions=stopped ∧ other
    let amended := 0<stopped ∧ other
    0<functions → stopped≤functions → ((old → amended) ∧ (amended ∧ ¬old ↔ other ∧ 0<stopped ∧ stopped<functions) ∧ ((old ↔ amended) ↔ ¬other ∨ stopped=0 ∨ stopped=functions)) := by
  dsimp only
  by_cases h : coveredHome = true ∧ subjectWorker = true ∧ priorDebt = true ∧ documented = true ∧ severe = true
  · simp [h]; omega
  · simp [h]

--@ 43217 | 房东非联邦雇员但唯一租户受影响也可触发第244章禁令；两项职能仅一项停止时是旧新分界 | 房东通知举证与租户通知独立、受重大影响、旧抵押且租户被停薪、合格住宅未空置且既有租赁欠租，第239章另核租户向房东通知
theorem tenantAndOwner (functions stopped : Nat) (ownerWorker tenantWorker mortgageNotice tenantNotice : Bool) :
    let changed := 0<stopped ∧ stopped<functions
    let creditorGate := changed ∧ (ownerWorker = true ∨ tenantWorker = true) ∧ mortgageNotice = true
    let rentGate := changed ∧ tenantWorker = true ∧ tenantNotice = true
    functions=2 → stopped=1 → ownerWorker = false → tenantWorker = true → ((creditorGate ↔ mortgageNotice = true) ∧ (rentGate ↔ tenantNotice = true) ∧ ((creditorGate ↔ rentGate) ↔ (mortgageNotice = true ↔ tenantNotice = true))) := by
  dsimp only
  grind


--@ 43762 43763 43765 | 到场申领人可就事实争议请求陪审，主张没收者失败须归还，另赔损害还须全无依据且欠可能理由 | 固定已经通知，无人到场仍须听证，不以失诉代替赔偿门槛
theorem proceedsClaimant (appears governmentWins groundless noCause factDispute : Bool) :
    let jury := appears = true ∧ factDispute = true
    let restitution := appears = true ∧ governmentWins = false
    let damages := groundless = true ∧ noCause = true
    (jury ∧ restitution ∧ ¬damages ↔ appears = true ∧ factDispute = true ∧ governmentWins = false ∧ (groundless = false ∨ noCause = false)) ∧ (appears = false → ¬jury) := by
  dsimp only
  grind


--@ 41524 | 领养意向轻罪复核中可得警方报告或熟悉案情警员讨论与儿童不宜交谈例外分别适用，未设当然否决 | 限§172B查询已发现轻罪、其他评估完成；报告只在合理可得时计入，裁量保留
theorem placementReview (reportFeasible reportReviewed officerTalk childInappropriate childTalk : Bool) :
    let police := (reportFeasible = true ∧ reportReviewed = true) ∨ officerTalk = true
    let child := childInappropriate = true ∨ childTalk = true
    let gates := police ∧ child
    gates ∧ childTalk = false ∧ reportFeasible = false ↔ officerTalk = true ∧ childInappropriate = true ∧ reportFeasible = false ∧ childTalk = false := by
  dsimp only
  grind

--@ 41467 41494 | 跨庭电话核对裁令效力不能代替变更理由，非公约外国抚养令新登记可异时提交变更书 | 限当事人合法登记、无原登记，排第7编，未断管辖
theorem foreignSupport (registerDay modifyDay : Nat) (underConvention grounds consulted : Bool) :
    let route := underConvention = false ∧ grounds = true
    let sameDay := route ∧ registerDay=modifyDay
    (route ∧ ¬sameDay ↔ underConvention = false ∧ grounds = true ∧ registerDay≠modifyDay) ∧ (consulted = true → grounds = false → ¬route) := by
  dsimp only
  grind

--@ 43839 43840 43843 | 介绍交易相对人亦在佣金书面规则，专业经纪例外不移至他人信用保证或免责后再许诺 | 限事实各自适用、无联邦效力结论，仅比较本人或有权人签书面门槛
theorem brokerWriting (written selfSigned agentSigned professional : Bool) :
    let usual := written = true ∧ (selfSigned = true ∨ agentSigned = true)
    let broker := usual ∨ professional = true
    broker ∧ ¬usual ↔ professional = true ∧ (written = false ∨ (selfSigned = false ∧ agentSigned = false)) := by
  dsimp only
  grind

--@ 43569 43843 | 不披露脲醛泡沫保温材料的特定诉因排除与专业经纪佣金书面例外条件不同 | 固定持牌房地产经纪人，不含主动欺骗，分别比较潜在买受人或承租人与服务付酬人
theorem insulationSilence (buyer tenant omissionOnly professionalCapacity : Bool) :
    let excluded := (buyer = true ∨ tenant = true) ∧ omissionOnly = true
    let feeException := professionalCapacity = true
    (excluded ∧ ¬feeException ↔ (buyer = true ∨ tenant = true) ∧ omissionOnly = true ∧ professionalCapacity = false) ∧ (omissionOnly = false → ¬excluded) := by
  dsimp only
  grind

--@ 41982 42007 | 波士顿少年法院特设助理为法官薪资八成，市法院秘书另由法官确定，照搬八成仅偶然同额 | 限独立任命及法条未被其他薪酬规定替代的文本对照
theorem courtAssistants (judgePay juvenileAssistant municipalSet : Nat) :
    5*juvenileAssistant = 4*judgePay → ((municipalSet=juvenileAssistant ↔ 5*municipalSet=4*judgePay) ∧ (municipalSet>juvenileAssistant ↔ 5*municipalSet>4*judgePay)) := by
  omega


--@ 41317 41337 41320 | 结婚不自行转所有权，配偶间有效处分与先前婚约保留分别判断 | 限个人原有财产且无共同产权，固定有效独立婚约与处分不抵触，不判断第三人
theorem spousalTransfer (transfer validAsSingle settlement : Bool) :
    let passed := transfer = true ∧ validAsSingle = true
    let preserved := settlement = true
    preserved ∧ ¬passed ↔ settlement = true ∧ (transfer = false ∨ validAsSingle = false) := by
  dsimp only
  grind

--@ 42692 42690 42691 | 留置权诉后足额给付须含费用且距答辩至少四日，接受后双方撤诉合意与拒绝后提存抗辩分开 | 仅契约类推给付分支，排判决要约及特别法
theorem lienTender (lead offered amount costs : Nat) (accepted paidIntoCourt : Bool) :
    let tender := lead≥4 ∧ offered=amount+costs
    let stipulate := tender ∧ accepted = true
    let defend := tender ∧ accepted = false ∧ paidIntoCourt = true
    (tender ∧ ¬stipulate ∧ ¬defend ↔ lead≥4 ∧ offered=amount+costs ∧ accepted = false ∧ paidIntoCourt = false) ∧ ¬(stipulate ∧ defend) := by
  dsimp only
  grind

--@ 43171 43167 | 高等法院有禁令权限与侵权胜诉后另发排除令的程序条件不同 | 固定有适格案件，法院可选择救济，未推胜诉前当然禁令
theorem nuisanceOptions (superior prevailed abatementJudgment : Bool) :
    let enjoinPower := superior = true
    let warrant := prevailed = true ∧ abatementJudgment = true
    enjoinPower ∧ ¬warrant ↔ superior = true ∧ (prevailed = false ∨ abatementJudgment = false) := by
  dsimp only
  grind

--@ 43476 43455 43454 | 不通航水道磨坊坝的裁决合规须兼顾高度与年度蓄水期，方可沿用相符使用的年偿标准 | 限陪审已指定最高水位与期间、按完整日连续固定窗口，其余条件与补偿选择另给
theorem millDam (height cap days duration : Nat) (navigable : Bool) :
    let annual := navigable = false ∧ height≤cap ∧ days≤duration
    navigable = false ∧ height≤cap ∧ ¬annual ↔ navigable = false ∧ height≤cap ∧ days>duration := by
  dsimp only
  grind


--@ 42023 42025 | 本州法院辖区住所与书记收意向书授权未替代联邦入籍权源，亦不把意向书变成入籍必需件 | 仅普通新申请，排联邦法院个案救济；联邦授权为外给，宣誓另论
theorem naturalizationScope (resident clerkOrder filedDeclaration federalAuthority : Bool) :
    let intake := clerkOrder = true ∧ filedDeclaration = true
    let grantGate := resident = true ∧ federalAuthority = true
    (resident = true ∧ intake ∧ ¬grantGate ↔ resident = true ∧ clerkOrder = true ∧ filedDeclaration = true ∧ federalAuthority = false) ∧ (grantGate ∧ filedDeclaration = false → ¬intake) := by
  dsimp only
  grind

--@ 42400 42403 42404 | 具有法人等广义主体资格不等于均适用自然人缺席讯问路径 | 限原已有效补充传唤、特任法官正行职权、非其他缺席处理
theorem examineAbsent (actingSpecialJustice natural corporate appears : Bool) :
    let subject := natural = true ∨ corporate = true
    let absentRoute := actingSpecialJustice = true ∧ natural = true ∧ appears = false
    ¬(natural = true ∧ corporate = true) → (actingSpecialJustice = true ∧ subject ∧ appears = false ∧ ¬absentRoute ↔ actingSpecialJustice = true ∧ corporate = true ∧ appears = false) := by
  dsimp only
  grind

--@ 41177 41179 | 接管人在宣誓讯问明列范围，另一路对受托管理人可核证券或款项，不由讯问直接推出补偿 | 限兼具受托身份的接管人，裁量与不当处分先决条件分开
theorem receiverAudit (receiver fiduciary hasSecurities hasFunds misapplied : Bool) :
    let examine := receiver = true
    let production := fiduciary = true ∧ (hasSecurities = true ∨ hasFunds = true)
    let replaceGate := fiduciary = true ∧ misapplied = true
    examine ∧ production ∧ ¬replaceGate ↔ receiver = true ∧ fiduciary = true ∧ (hasSecurities = true ∨ hasFunds = true) ∧ misapplied = false := by
  dsimp only
  grind

--@ 43443 43444 | 农业工业或卫生等勘察不等于任何代理均能入地，须受委聘并且是委员会拟查地块 | 限列举湿地、无其他法律障碍，不定私人搜查或责任
theorem surveyEntry (agriOrIndustrial health employed target : Bool) :
    let survey := agriOrIndustrial = true ∨ health = true
    let entry := survey ∧ employed = true ∧ target = true
    survey ∧ ¬entry ↔ (agriOrIndustrial = true ∨ health = true) ∧ (employed = false ∨ target = false) := by
  dsimp only
  grind


--@ 42015 42019 | 劳争藐视须本县公正陪审团时加设排除波士顿居住者会误拒其余均适格者 | 固定§13A适用、案件地点为萨福克县，其他法定回避条件单列
theorem bostonJury (boston inCounty impartial otherBar : Bool) :
    let lawful := inCounty = true ∧ impartial = true ∧ otherBar = false
    let narrowed := lawful ∧ boston = false
    (lawful ∧ ¬narrowed ↔ boston = true ∧ inCounty = true ∧ impartial = true ∧ otherBar = false) ∧ (otherBar = true → ¬lawful) := by
  dsimp only
  grind

--@ 41628 41629 | 应法官请求或委员会自行提供咨询不能替代上诉，单纯法律判断仍受行动限制 | 限咨询机构已设，排欺诈、腐败动机及恶意，clearCode为明确违反迹象
theorem adviceAndAppeal (requested ownMotion clearCode : Bool) :
    let advice := requested = true ∨ ownMotion = true
    let restrained := clearCode = false
    (advice ∧ restrained ∧ requested = false ↔ ownMotion = true ∧ clearCode = false ∧ requested = false) ∧ (advice ∧ clearCode = false → restrained) := by
  dsimp only
  grind

--@ 41724 41708 | 缺席时资深法官代理与庭期安排须兼顾便利和及时分属两关 | 固定首席缺席、有合资格候选，及时与最便利外部认定，不判排班最优
theorem benchAssignment (present qualified convenient prompt : Bool) :
    let substitute := present = true ∧ qualified = true
    let plan := convenient = true ∧ prompt = true
    substitute ∧ ¬plan ↔ present = true ∧ qualified = true ∧ (convenient = false ∨ prompt = false) := by
  dsimp only
  grind



--@ 43723 43734 | 纯受督雇员处理贷款与独立承包人的§2(b)(v)免证路径不同；两身份互斥时承包排除对定义内者不再缩窄 | 限实际辅助工作，排其他豁免，检查是否对外揽客；未断独立承包人当然须证
theorem processorStatus (employee supervised independent holdsOut : Bool) :
    let processor := employee = true ∧ supervised = true ∧ holdsOut = false
    let exemption := processor ∧ independent = false
    ¬(employee = true ∧ independent = true) → ((processor ↔ exemption) ∧ (independent = true → ¬exemption) ∧ (holdsOut = true → ¬exemption)) := by
  dsimp only
  grind

end MA.Procedure64
#print axioms MA.Procedure64.equalService
#print axioms MA.Procedure64.freeService
#print axioms MA.Procedure64.journalExempt
#print axioms MA.Procedure64.journalSubset
#print axioms MA.Procedure64.dualRetention
#print axioms MA.Procedure64.revocationPaths
#print axioms MA.Procedure64.tenure
#print axioms MA.Procedure64.foreignAd
#print axioms MA.Procedure64.notaryChange
#print axioms MA.Procedure64.militaryVenue
#print axioms MA.Procedure64.commissionerAbroad
#print axioms MA.Procedure64.paperCopy
#print axioms MA.Procedure64.remoteData
#print axioms MA.Procedure64.closingSupervision
#print axioms MA.Procedure64.corporateService
#print axioms MA.Procedure64.debtorVenue
#print axioms MA.Procedure64.supportClock
#print axioms MA.Procedure64.sixtyDayPair
#print axioms MA.Procedure64.contemptProcess
#print axioms MA.Procedure64.chargedGrounds
#print axioms MA.Procedure64.substituteCounsel
#print axioms MA.Procedure64.bringForBond
#print axioms MA.Procedure64.taxCrossClock
#print axioms MA.Procedure64.attachmentOnly
#print axioms MA.Procedure64.serviceAgent
#print axioms MA.Procedure64.claimantAnswer
#print axioms MA.Procedure64.seisinPair
#print axioms MA.Procedure64.mixedDefendants
#print axioms MA.Procedure64.jointDefendants
#print axioms MA.Procedure64.survivingClaim
#print axioms MA.Procedure64.officerEstate
#print axioms MA.Procedure64.citationRoute
#print axioms MA.Procedure64.dualSilence
#print axioms MA.Procedure64.estateCosts
#print axioms MA.Procedure64.multipleHeirs
#print axioms MA.Procedure64.guardianOrHeir
#print axioms MA.Procedure64.officeSuccession
#print axioms MA.Procedure64.specialGoods
#print axioms MA.Procedure64.estateAction
#print axioms MA.Procedure64.deathInterest
#print axioms MA.Procedure64.spouseShare
#print axioms MA.Procedure64.survivalAllocation
#print axioms MA.Procedure64.employeeOverlap
#print axioms MA.Procedure64.amendmentAndRange
#print axioms MA.Procedure64.employeeLimit
#print axioms MA.Procedure64.noticeExceptions
#print axioms MA.Procedure64.gallantEquality
#print axioms MA.Procedure64.gallantClock
#print axioms MA.Procedure64.roadFork
#print axioms MA.Procedure64.herdAppraisal
#print axioms MA.Procedure64.beastResult
#print axioms MA.Procedure64.replevinBond
#print axioms MA.Procedure64.suretyJourney
#print axioms MA.Procedure64.substituteBond
#print axioms MA.Procedure64.returnInterest
#print axioms MA.Procedure64.unlawfulGoods
#print axioms MA.Procedure64.returnDateGoods
#print axioms MA.Procedure64.landRecovery
#print axioms MA.Procedure64.unknownHeir
#print axioms MA.Procedure64.statePossession
#print axioms MA.Procedure64.landRecoveryStages
#print axioms MA.Procedure64.boardService
#print axioms MA.Procedure64.corporatePrivilege
#print axioms MA.Procedure64.officeChallenge
#print axioms MA.Procedure64.reclamationThreshold
#print axioms MA.Procedure64.ownersCoalition
#print axioms MA.Procedure64.noticeGap
#print axioms MA.Procedure64.benefitMargin
#print axioms MA.Procedure64.individualProjections
#print axioms MA.Procedure64.financingTerms
#print axioms MA.Procedure64.allMembers
#print axioms MA.Procedure64.objectionDates
#print axioms MA.Procedure64.waterPowerItems
#print axioms MA.Procedure64.ditchDamages
#print axioms MA.Procedure64.employmentInsurance
#print axioms MA.Procedure64.surveyExpenses
#print axioms MA.Procedure64.crossingTaken
#print axioms MA.Procedure64.localPetition
#print axioms MA.Procedure64.repairContribution
#print axioms MA.Procedure64.flyDistrict
#print axioms MA.Procedure64.mosquitoRoute
#print axioms MA.Procedure64.budgetEstimate
#print axioms MA.Procedure64.chiefAndAdjourn
#print axioms MA.Procedure64.adjournMethods
#print axioms MA.Procedure64.crossCounty
#print axioms MA.Procedure64.crierCost
#print axioms MA.Procedure64.concurrentLaw
#print axioms MA.Procedure64.ruleSale
#print axioms MA.Procedure64.weekendTrial
#print axioms MA.Procedure64.nextSitting
#print axioms MA.Procedure64.spectator
#print axioms MA.Procedure64.juryRequest
#print axioms MA.Procedure64.contemptService
#print axioms MA.Procedure64.decisionPeriod
#print axioms MA.Procedure64.collectionGain
#print axioms MA.Procedure64.mandamusLand
#print axioms MA.Procedure64.civilRightsAssistance
#print axioms MA.Procedure64.aidDistribution
#print axioms MA.Procedure64.aidYear
#print axioms MA.Procedure64.legalBoard
#print axioms MA.Procedure64.litigationCapacity
#print axioms MA.Procedure64.classRemedy
#print axioms MA.Procedure64.probateSecurity
#print axioms MA.Procedure64.estateProperty
#print axioms MA.Procedure64.burialApproval
#print axioms MA.Procedure64.trustSplit
#print axioms MA.Procedure64.inventoryOmission
#print axioms MA.Procedure64.saleExcess
#print axioms MA.Procedure64.receiverOrder
#print axioms MA.Procedure64.recipientScope
#print axioms MA.Procedure64.disciplinaryInitiation
#print axioms MA.Procedure64.evidenceStep
#print axioms MA.Procedure64.medicalPrivilege
#print axioms MA.Procedure64.privacyContrast
#print axioms MA.Procedure64.commonLoans
#print axioms MA.Procedure64.branchLicense
#print axioms MA.Procedure64.regulatorMeasures
#print axioms MA.Procedure64.licensingInterim
#print axioms MA.Procedure64.reportPenalty
#print axioms MA.Procedure64.familyLicense
#print axioms MA.Procedure64.registryPacket
#print axioms MA.Procedure64.renewalHours
#print axioms MA.Procedure64.examPause
#print axioms MA.Procedure64.suretyBond
#print axioms MA.Procedure64.registryPrivacy
#print axioms MA.Procedure64.webOffer
#print axioms MA.Procedure64.recognizanceDebt
#print axioms MA.Procedure64.originalExecution
#print axioms MA.Procedure64.executionHarm
#print axioms MA.Procedure64.forfeitureBond
#print axioms MA.Procedure64.forfeitureNotice
#print axioms MA.Procedure64.seizureBalance
#print axioms MA.Procedure64.shutdownAmendment
#print axioms MA.Procedure64.tenantAndOwner
#print axioms MA.Procedure64.proceedsClaimant
#print axioms MA.Procedure64.placementReview
#print axioms MA.Procedure64.foreignSupport
#print axioms MA.Procedure64.brokerWriting
#print axioms MA.Procedure64.insulationSilence
#print axioms MA.Procedure64.courtAssistants
#print axioms MA.Procedure64.spousalTransfer
#print axioms MA.Procedure64.lienTender
#print axioms MA.Procedure64.nuisanceOptions
#print axioms MA.Procedure64.millDam
#print axioms MA.Procedure64.naturalizationScope
#print axioms MA.Procedure64.examineAbsent
#print axioms MA.Procedure64.receiverAudit
#print axioms MA.Procedure64.surveyEntry
#print axioms MA.Procedure64.bostonJury
#print axioms MA.Procedure64.adviceAndAppeal
#print axioms MA.Procedure64.benchAssignment
#print axioms MA.Procedure64.processorStatus
