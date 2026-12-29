import Std
namespace MA.Rights54

/- I. These are gates in the Massachusetts text. Passing a gate is never
a complete license to release information. State and federal priority are
separate questions. All amounts in the credit threshold are dollars. -/
abbrev bigUse (credit life : Bool) (amount : Nat) :=
  (credit = true ∨ life = true) ∧ 50000 ≤ amount

abbrev itemBar (isSealed credit life : Bool) (amount : Nat) :=
  isSealed = true ∧ ¬bigUse credit life amount

abbrev courtBar (isSealed recentAccess : Bool) := isSealed = true ∧ recentAccess = false

abbrev bothClear (isSealed recent credit life : Bool) (amount : Nat) :=
  ¬itemBar isSealed credit life amount ∧ ¬courtBar isSealed recent

--@ 30393 43073 | 披露已封存驱逐记录时，两项州法禁令均不触发恰须属五万美元以上的指定用途且最近三十天法院可供查阅 | 双重定义均满足的征信机构及报告，金额含合理预期，测试直接披露，不推断删除义务、联邦优先或最终许可
theorem sealedIntersection (recent c l : Bool) (n : Nat) :
    bothClear true recent c l n ↔ recent = true ∧ (c = true ∨ l = true) ∧ 50000 ≤ n := by
  cases recent <;> cases c <;> cases l <;> simp [bothClear, itemBar, courtBar, bigUse]

--@ 30393 43073 | 新近可查不能使49999美元信贷通过第52条，五万元却不能使久已不可查的记录通过第16条；大额普通租赁不当然属于两项例外 | 三种反事实各自固定报告用途，信用本金或寿险保额已确定，无另行合理预期达到门槛
theorem neitherExceptionTransfers :
    ¬courtBar true true ∧ itemBar true true false 49999 ∧
    ¬itemBar true true false 50000 ∧ courtBar true false ∧
    ¬bothClear true true false false 60000 ∧ bothClear true true false true 50000 := by
  decide

abbrev inAge (inspectionAge sealingAge : Nat) :=
  (inspectionAge ≤ 30) ∧ (sealingAge ≤ 30)

--@ 43073 30393 | 封存后第十日如最后可查在三十五日前，仍未过三十日删除外限但披露门槛已不满足；第十二日前可查仍须另核金额 | 均按报告日回看，假设旧记录其后未再可查；删除限期未过本身不授权暂留或披露
theorem separateClocks :
    10 < 30 ∧ ¬inAge 35 10 ∧ courtBar true (decide (35 ≤ 30)) ∧
    inAge 12 10 ∧ ¬bothClear true (decide (12 ≤ 30)) true false 49000 := by decide

abbrev regularSeal (years : Nat) (clean certified : Bool) :=
  4 ≤ years ∧ clean = true ∧ certified = true
abbrev paidSeal (satisfied filed exhausted unopposed : Bool) :=
  satisfied = true ∧ filed = true ∧ exhausted = true ∧ unopposed = true
abbrev canSeekSatisfied (satisfied filed : Bool) (elapsed : Nat) :=
  satisfied = true ∧ filed = false ∧ 14 < elapsed

--@ 43073 | 纯欠租判决履行后第十五天仍未报可申请确认履行；确认后符合专门封存要求不必另等四年 | §16(k)有利判决方未依期申报，依法作成视为履行裁判，申诉权穷尽、送达和格式齐全，七日内无人异议；不混入(c)困难路径
theorem paidRoute :
    ¬canSeekSatisfied true false 14 ∧ canSeekSatisfied true false 15 ∧
    ¬regularSeal 1 true false ∧ paidSeal true true true true ∧
    ¬paidSeal true true true false ∧ regularSeal 4 true true ∧ ¬regularSeal 4 false true := by
  decide

abbrev needsAdvice (housing credit asks : Bool) :=
  (housing = true ∨ credit = true) ∧ asks = true
abbrev warningBarrier (warned : Bool) (elapsed : Nat) (fixedInTime : Bool) :=
  warned = false ∨ elapsed ≤ 90 ∨ fixedInTime = true

--@ 43073 | 住房或信用筛查表问及既往驱逐即须声明，检察长尚未书面警告或九十日改正期未过均阻却本款追责 | §16(j)第一段漏告，警告已收悉后完整日数，阻却消失不等于必然担责，不外推征信机构条款
theorem noticeAndLiability (h : Bool) :
    needsAdvice h (!h) true ∧ ¬needsAdvice true true false ∧
    warningBarrier false 100 false ∧ warningBarrier true 90 false ∧
    ¬warningBarrier true 91 false ∧ warningBarrier true 91 true := by
  cases h <;> decide

abbrev newUser (identity validUse onlyThatUse verified doubts : Bool) :=
  identity = true ∧ validUse = true ∧ onlyThatUse = true ∧ verified = true ∧ doubts = false
abbrev negotiated (residential writing sameMethod : Bool) :=
  residential = true ∨ writing = true ∨ sameMethod = true

--@ 30390 30396 | 住宅租赁可免交易分支的许可要求，新用户仍须用途限定认证并合理核验；非住宅交易可按相同协商方式许可 | §51(a)(3)(v)符合交易定义且机构有合理相信，§54(a)核验为合理努力，未决定其他目的或联邦要求
theorem housingPermission :
    negotiated true false false ∧ ¬negotiated false false false ∧
    negotiated false false true ∧ ¬newUser true true false true false ∧
    ¬newUser true true true false false ∧ ¬newUser true true true true true ∧
    newUser true true true true false := by decide

abbrev canPrescreen (permission firm limited compliant related : Bool) (alert supply : Nat) :=
  permission = true ∨
  (firm = true ∧ limited = true ∧ compliant = true ∧ ¬(related = true ∧ alert ≤ supply))

--@ 30389 30390 30391 | 对同一机构或关联机构的预筛，依法电话退出从通知当日阻断无单独授权的确定授信名单分支 | §50、§51(b)及§51A，非本人发起，名单只含许可字段，假定既无较早退出也未撤销，当日供给发生在通知之后
theorem affiliateCutoff (d t : Nat) :
    (canPrescreen false true true true true d t ↔ t < d) ∧
    ¬canPrescreen false false true true true (d+1) d ∧
    ¬canPrescreen false true false true true (d+1) d ∧
    canPrescreen true true true true true d d := by
  simp [canPrescreen]

abbrev userGate (bothAuthorities expressConsent reasonsBefore existingUse : Bool)
    (inCustody mandate : Bool) (age : Nat) :=
  bothAuthorities = true ∨ (expressConsent = true ∧ reasonsBefore = true) ∨
  existingUse = true ∨ (inCustody = true ∧ mandate = true ∧ 14 ≤ age)

--@ 30392 | 双法授权排除及既有账户等例外均不适用时，受监护儿童十四岁且为履行法定任务可免理由和同意 | 仅指儿童与家庭部取得报告，普通同意须先披露且形式适格，不将条文转引擅自补写
theorem custodyException (age : Nat) :
    (userGate false false false false true true age ↔ 14 ≤ age) ∧
    ¬userGate false true false false true false age ∧
    userGate false true true false false false age ∧ userGate true false false false false false age := by
  simp [userGate]

abbrev arrearsToAgency (noncustodial overdue proof notice process : Bool) :=
  noncustodial = true ∧ overdue = true ∧ proof = true ∧ notice = true ∧ process = true
abbrev supportUse (reasonable ivd : Bool) := reasonable = true ∧ ivd = true

--@ 30394 30390 30408 | 执行抚养令反向查询可用目的及冻结例外，不能替代向征信机构通报欠付前的证明与程序 | 州IV-D部门，正向为非监护父母姓名及欠款通报，反向为适格机构合理相信目的，未核119A的具体程序
theorem supportDirection :
    supportUse true true ∧ ¬supportUse false true ∧
    ¬arrearsToAgency true true false true true ∧
    ¬arrearsToAgency true true true true false ∧
    ¬arrearsToAgency true true true false true ∧ arrearsToAgency true true true true true := by decide


/- II. Disclosure, correction and consumer remedies. Clock inputs here are
calendar dates, anniversary counts or business-day indices as indicated.
No conversion of one unit to another. -/
abbrev interviewReport (creditBearing qualifyingInterview directCreditFact : Bool) :=
  creditBearing = true ∧ qualifyingInterview = true ∧ directCreditFact = false
abbrev inquiryDefect (i : Bool) (notice permission request : Nat) :=
  i = true ∧ ¬ (notice < request ∧ permission < request)
abbrev laterBar (publicRecord verified withinThree : Bool) :=
  publicRecord = false ∧ verified = false ∧ withinThree = false

--@ 30389 30395 30406 | 访谈类征信的披露与书面许可均须在请求之前；后报沿用四个月前负面资料如已复核或属公共记录则不触发该复用禁令 | 合格报告和书面文书，直接债权人纯事实资料单独排除；§53(c)责任抗辩与其他禁令另核
theorem twoRequests (n p r : Nat) :
    interviewReport true true false ∧ ¬interviewReport true true true ∧
    (inquiryDefect true n p r ↔ r ≤ max n p) ∧ laterBar false false false ∧
    ¬laterBar false true false ∧ ¬laterBar true false false ∧ ¬laterBar false false true := by
  simp [inquiryDefect, interviewReport, laterBar]
  omega

abbrev employmentCheck (timelyNotice strictProcess priorWriting current handbook : Bool) :=
  (timelyNotice = true ∨ strictProcess = true) ∧
  (priorWriting = true ∨ (current = true ∧ handbook = true))
abbrev recordProcedure (accurateWhenRecorded regularlyUpdated : Bool) :=
  accurateWhenRecorded = true ∧ regularlyUpdated = true

--@ 30393 30404 30405 | 就业报告对不利公共记录的通知或严格程序及定期更新规则，均不能使超过七年的已付税留置权通过内容审查 | §60通知含收件人资料、当前员工手册可足，§60A(a)仅核明示合理程序；限普通就业用途，距付款整八年
theorem contentStillBlocked :
    employmentCheck false true false true true ∧ employmentCheck true false true false false ∧
    ¬employmentCheck false false true true true ∧ ¬employmentCheck true false false false true ∧
    recordProcedure true true ∧ ¬recordProcedure true false ∧
    (7 < (8:Nat) ∧ ¬bigUse false false 100000) := by decide

abbrev contrary (shouldKnow incomplete wrong : Bool) :=
  shouldKnow = true ∧ (incomplete = true ∨ wrong = true)
abbrev disputedReporting (pending flagged lateReport : Bool) :=
  pending = true ∧ (flagged = false ∨ lateReport = true)

--@ 30397 16772 | 已标明有争议不等于可报逾期，且不能治愈有理由相信不完整的报送；未标争议另落入催收失实规则 | 双重主体及同笔债务，消费者本人真实争议尚未依联邦程序解决，假定知情，不推断联邦优先与责任
theorem flaggedButLate :
    disputedReporting true true true ∧ ¬disputedReporting true true false ∧
    disputedReporting true false false ∧ contrary true true false ∧
    ¬contrary false true false := by decide

abbrev period30 (start day : Nat) := start ≤ day ∧ day < start + 30
abbrev bothOnTime (start agency furnisher : Nat) :=
  period30 start agency ∧ period30 start furnisher

--@ 30397 30401 | 机构复查与提供者调查报告共用消费者直接通知机构之日起的三十工作日期间，转知晚几天不会重启提供者时钟 | 直接、非轻率非无关争议，按工作日编号起日算第1日，另须合理期限、结果记载与资料审查
theorem sameOrigin (a delay : Nat) (hd : 0 < delay) (hi : delay < 30) :
    bothOnTime a (a+29) (a+29) ∧ period30 (a+delay) (a+30) ∧
    ¬bothOnTime a (a+29) (a+30) := by
  unfold bothOnTime period30
  omega

abbrev forward (found : Bool) (start decision : Nat) :=
  ¬(found = true ∧ decision < start + 5)
abbrev terminateNotice (decision send : Nat) :=
  decision ≤ send ∧ send ≤ decision+5

--@ 30401 | 第六工作日才认定争议轻率不能免去转告提供者，仍可在决定后第五工作日通知消费者 | 从收件工作日算第一日，后段另按决定后计；理由成立、告知理由且寄发方式合规；不将五日窗口改成明定的转告到期日
theorem twoFiveDayRules (a : Nat) :
    ¬forward true a (a+4) ∧ forward true a (a+5) ∧ forward false a a ∧
    terminateNotice (a+5) (a+10) ∧ ¬terminateNotice (a+5) (a+11) := by
  simp [forward, terminateNotice]

abbrev deleteItem (inaccurate verifiable : Bool) :=
  inaccurate = true ∨ verifiable = false
abbrev deletionSchedule (finish deletion report : Nat) :=
  finish ≤ deletion ∧ deletion ≤ finish+3 ∧ finish ≤ report ∧ report ≤ finish+10

--@ 30401 | 复查后无法核实亦须删除；若用尽三个工作日才删且结果报告不早于删除，则结果报告至多再等七个工作日 | §58(c)(e)以同日完成复查并确定删除为前提，报告含修订后信息，不计消费者另行通知请求
theorem deleteFirst (f r : Nat) (h : f+3 ≤ r) :
    deleteItem false false ∧ deleteItem true true ∧ ¬deleteItem false true ∧
    (deletionSchedule f (f+3) r ↔ r ≤ (f+3)+7) := by
  simp [deleteItem, deletionSchedule]
  omega

abbrev recipient (employment : Bool) (months : Nat) :=
  if employment then months < 24 else months < 6
abbrev tellRecipient (asked inReport job : Bool) (age elapsed : Nat) :=
  asked = true ∧ inReport = true ∧ recipient job age ∧ elapsed ≤ 15

--@ 30399 30401 | 一年前的就业接收人仍在披露和更正通知回看窗内，非就业接收人已在窗外；删除通知还须载有该项并应要求 | §56(a)(3)及§58(g)假定删除与两次请求同日，整数月只测一年内点，十五工作日为通知期限
theorem whoLearns :
    recipient true 12 ∧ ¬recipient false 12 ∧ tellRecipient true true true 12 15 ∧
    ¬tellRecipient true true true 12 16 ∧ ¬tellRecipient true false true 12 15 ∧
    ¬tellRecipient false true true 12 15 ∧ ¬tellRecipient true true false 12 15 := by decide

abbrev ordinaryReportCap (withinNotice national first : Bool) : Nat :=
  if withinNotice then 0 else if first then (if national then 0 else 5) else 8
abbrev phoneDisclosure (written idOK tollSettled : Bool) :=
  written = true ∧ idOK = true ∧ tollSettled = true
abbrev digitalDisclosure (requested idOK : Bool) := requested = true ∧ idOK = true

--@ 30400 30402 30399 | 口头请求加适格身份证明可走电子披露但不合电话披露，年度首份完整报告的全国性与其他机构州法上限不同 | 营业时间合理预告，其他条件齐全，非§58争议，五美元为上限不必收费；不将§56样本文案无条件化
theorem deliveryAndCap :
    digitalDisclosure true true ∧ ¬phoneDisclosure false true true ∧
    ¬phoneDisclosure true true false ∧ phoneDisclosure true true true ∧
    ordinaryReportCap false true true = 0 ∧ ordinaryReportCap false false true = 5 ∧
    ordinaryReportCap true false true = 0 ∧ ordinaryReportCap false true false = 8 := by decide

abbrev noticeEvent (denied reduced delinquent : Bool) :=
  denied = true ∨ (reduced = true ∧ delinquent = false)
abbrev freeFromReceipt (receipt request : Nat) :=
  receipt ≤ request ∧ request ≤ receipt + 60

--@ 30407 30402 | 逾期例外只在此处排除该信用额度调低分支；拒贷后收到通知起六十天内请求仍免费，不能从决定日提前截止 | 报告导致的个人信贷决定，§62(a)十个工作日书面通知另足，假定通知晚五个自然日收到
theorem receiptNotDecision (d : Nat) :
    ¬noticeEvent false true true ∧ noticeEvent true false true ∧
    freeFromReceipt (d+5) (d+65) ∧ ¬freeFromReceipt d (d+65) ∧
    ¬freeFromReceipt (d+5) (d+66) := by
  simp [noticeEvent, freeFromReceipt]

abbrev tortEscape (statutory falseInfo malice intent : Bool) :=
  statutory = true ∨ (falseInfo = true ∧ (malice = true ∨ intent = true))
abbrev damages (willful : Bool) (loss costs fees punitiveAllowed : Nat) :=
  loss + costs + fees + (if willful then punitiveAllowed else 0)

--@ 30400 30410 30411 | 法定请求与诽谤等诉因限制分开，后者须虚假且恶意或故意伤害；胜诉时故意责任比过失责任多出法院准许的惩罚额 | §57(e)特定披露，§63和§64限合格主体违反50至62A，实际损失有因果，诉费和合理律师费固定，未核联邦排除
theorem tortVsStatute (loss costs fees p : Nat) :
    tortEscape true false false false ∧ ¬tortEscape false true false false ∧
    ¬tortEscape false false true true ∧ tortEscape false true false true ∧
    damages true loss costs fees p = damages false loss costs fees p + p ∧
    (damages true loss costs fees p = damages false loss costs fees p ↔ p = 0) := by
  simp [tortEscape, damages]

abbrev latePath (required intentional materialMisstatement materialToProof : Bool)
    (discovery action : Nat) :=
  required = true ∧ intentional = true ∧ materialMisstatement = true ∧ materialToProof = true ∧
  discovery ≤ action ∧ action < discovery+2

--@ 30412 | 责任发生三年后才发现且第四年起诉，适用发现分支还须应披露信息、故意、重大虚述及对成立责任重要 | §65自发生周年编号，避开两周年届满边界，不排除其他诉期规则
theorem doubleMateriality (x y : Bool) :
    2 < (4:Nat) ∧ (latePath true true x y 3 4 ↔ x=true ∧ y=true) ∧
    ¬latePath false true true true 3 4 ∧ ¬latePath true false true true 3 4 ∧
    ¬latePath true true true true 3 6 := by
  cases x <;> cases y <;> decide

abbrev corruptFile (attempt entered knownWillful enhance harm : Bool) :=
  (attempt=true ∨ entered=true) ∧ knownWillful=true ∧ (enhance=true ∨ harm=true)
abbrev improperRelease (staff authorized knownWillful : Bool) :=
  staff=true ∧ authorized=false ∧ knownWillful=true

--@ 30414 30415 | 为抬高信用而故意尝试植入虚假信息不要求成功，向无权人故意供档的专门款则限定机构职员身份 | 仅两款明示要素，均为明知且故意，虚假资料或实际供档分别固定，未定刑罚与共犯
theorem enhancementAttempt :
    corruptFile true false true true false ∧ ¬corruptFile true false true false false ∧
    improperRelease true false true ∧ ¬improperRelease false false true ∧
    ¬improperRelease true true true := by decide


/- III. The freeze rules. A third party's attempt to obtain all credit
information is different from a listed identifying-field request. -/
abbrev limitedGovernment (gov listOnly : Bool) :=
  gov = true ∧ listOnly = true
abbrev blockedRelease (frozen express otherExemption government listedOnly : Bool) :=
  frozen = true ∧ express = false ∧ otherExemption = false ∧
  ¬limitedGovernment government listedOnly
abbrev gapApplication (frozen party periodAllowed : Bool) :=
  frozen = true ∧ party = false ∧ periodAllowed = false

--@ 30398 30408 30389 | §55列举的政府身份资料分支可排除普通冻结障碍，但增加信用评分则失去这一路；普通申请可按特定对象或期间开放 | 未经明确授权且无§62A其他适用排除；仅审列举字段和申请不完整规则，不以政府身份开放全档
theorem listedData :
    ¬blockedRelease true false false true true ∧ blockedRelease true false false true false ∧
    blockedRelease true false false false true ∧ gapApplication true false false ∧
    ¬gapApplication true false true ∧ ¬gapApplication true true false := by decide

abbrev freezeInformation (inScope homeLink steps separate replaceLost : Bool) :=
  inScope = true ∧ ¬(homeLink = true ∧ steps = true ∧ separate = true ∧ replaceLost = true)
abbrev phoneBackup (inScope unable businessHours live : Bool) :=
  inScope = true ∧ unable = true ∧ businessHours = true ∧ live = false

--@ 8041 8043 | 适用冻结规章的征信机构仅给操作说明仍须提示逐家申请和补办程序；自动渠道失效时另有正常营业时间的真人渠道 | §16.01范围内，§16.03网站首页显著链接、身份与渠道资料另足；电话为美东标准时间免费服务
theorem webAndPerson :
    freezeInformation true true true false true ∧
    freezeInformation true true true true false ∧
    ¬freezeInformation true true true true true ∧ phoneBackup true true true false ∧
    ¬phoneBackup true true true true ∧ ¬phoneBackup false true true false := by decide

abbrev liftComplete (idOK token party periodOK : Bool) :=
  idOK = true ∧ token = true ∧ (party = true ∨ periodOK = true)
abbrev endFreeze (idOK token : Bool) := idOK = true ∧ token = true
abbrev response (request action : Nat) (prompt : Bool) :=
  request ≤ action ∧ action ≤ request + 3 ∧ prompt = true

--@ 8042 8045 8046 30408 | 同有适格身份与口令，解除冻结无需指定对象或期间，暂时解冻缺两者则材料不足；两个州规外限均三工作日 | 按上位法口令要求结合规章；及时性须另足。联邦全国机构电话和电子渠道另有更短期限
theorem liftVsRemove (i token party periodOK : Bool) (d : Nat) :
    (endFreeze i token ∧ ¬liftComplete i token party periodOK ↔
      i=true ∧ token=true ∧ party=false ∧ periodOK=false) ∧
    response d (d+3) true ∧ ¬response d (d+4) true ∧ ¬response d (d+2) false := by
  simp [endFreeze, liftComplete, response]
  cases i <;> cases token <;> cases party <;> cases periodOK <;> decide

abbrev causeRemoval (sent received removed : Nat) :=
  sent ≤ received ∧ received+5 ≤ removed

--@ 8047 30408 | 因重大虚述移除冻结，用寄件日替代收悉日起算会误放的全部时点正好落在两端点错开的区间 | 采用规章至少提前五工作日收到，消费者所致且通知理由、生效日、异议电话等齐备，州法裁量而非必须移除
theorem mailLag (s r m : Nat) (h : s ≤ r) :
    (causeRemoval s s m ∧ ¬causeRemoval s r m ↔ s+5 ≤ m ∧ m < r+5) := by
  unfold causeRemoval
  omega

abbrev addressOK (technical oldSent newSent : Bool) (oldDay newDay : Nat) :=
  technical = true ∨
    (oldSent = true ∧ newSent = true ∧ oldDay ≤ 30 ∧ newDay ≤ 30)

--@ 8048 8042 30408 | 冻结未解除时，实质地址变化须同时寄送旧址与新址，任一路迟至第31日均越限；仅街名缩写免确认 | 日数从变更登档起，假定及时无不合理拖延、书面内容齐备；不将三十日计为工作日
theorem doubleMail (oldDay newDay : Nat) :
    (addressOK false true true oldDay newDay ↔ max oldDay newDay ≤ 30) ∧
    ¬addressOK false true false 1 1 ∧ ¬addressOK false false true 1 1 ∧
    addressOK true false false 31 31 := by
  simp [addressOK]
  omega

abbrev replacementOK (cancel mailed uniqueRandom otherPersonal : Bool) (days longestSSNRun : Nat) :=
  cancel = true ∧ mailed = true ∧ uniqueRandom = true ∧ otherPersonal = false ∧
  days ≤ 3 ∧ longestSSNRun < 3

--@ 8049 8042 30389 | 补办口令在第三工作日寄出仍须撤销旧码，新码含任意连续三位社保号即不合格 | 假设挂失通知及身份合格，采用连续数字理解，不校验随机生成过程；16.09所引16.03(e)在固定版缺失
theorem replaceLost :
    replacementOK true true true false 3 2 ∧ ¬replacementOK true true true false 3 3 ∧
    ¬replacementOK false true true false 3 2 ∧ ¬replacementOK true true true false 4 2 ∧
    ¬replacementOK true true true true 1 0 := by decide

abbrev paidPitch (knowing freeInfo instructions : Bool) :=
  knowing=true ∧ ¬(freeInfo=true ∧ instructions=true)
abbrev feeBan (ordinary validTheft victim spouse : Bool) :=
  ordinary=true ∨ (validTheft=true ∧ (victim=true ∨ spouse=true))

--@ 30409 8050 30408 | 另售限制访问的付费产品，说明有免费冻结却遗漏申请方式仍欠缺；冻结本身免收费不一般要求盗用证明 | 规章普通无费分支取联邦允许且请求合规，配偶分支取有效报告已提交，销售判定限明知要约且看交易时
theorem separateProduct :
    paidPitch true true false ∧ paidPitch true false true ∧ ¬paidPitch true true true ∧
    feeBan true false false false ∧ feeBan false true false true ∧
    ¬feeBan false false false true := by decide

-- Encode §n by 100*n, §nA by 100*n+1, §nB by 100*n+2.
abbrev remedy (violation : Bool) (sectionCode : Nat) : Bool × Bool :=
  (violation && decide (5000 ≤ sectionCode ∧ sectionCode ≤ 6201),
   violation && decide (5000 ≤ sectionCode ∧ sectionCode ≤ 6700))

--@ 30409 30410 30411 30416 | 仅违反§62B付费产品说明所生的不公平行为路径，与§§63、64直接赔偿的条号范围不同 | 按从50起至62A或67的含插入条文读法；只比较入口，未认定私人诉权、过错或金额
theorem missedInsertion :
    paidPitch true false false ∧ remedy true 6202 = (false,true) ∧
    remedy true 6201 = (true,true) ∧ remedy false 6202 = (false,false) := by decide


/- IV. Collection. For the call examples fix one creditor, one account,
one Massachusetts debtor, one seven-day window, only personal-number
calls. Other rolling windows must be checked separately. -/
abbrev inCollection (collection personal processOnly : Bool) (pastDue : Nat) :=
  collection = true ∧ personal = true ∧ processOnly = false ∧ 30 < pastDue
abbrev directBan (lawyerTold direct : Bool) :=
  lawyerTold = true ∧ direct = true
abbrev collectionBan (applies utility lawyerTold direct perfect : Bool) :=
  applies=true ∧ utility=false ∧ lawyerTold=true ∧ direct=true ∧ perfect=false

--@ 16767 16768 16769 30386 | 无另约时规章的逾期须超过三十日，§49(b)直接联络禁止没有相同等待期；规章保权例外自身不消除成文法限制 | 本人真实消费债务与同一债权人，代理律师通知已足，直接催收，不计法定强制送达和特别法；规章(2)明示受适用法限制
theorem attorneyNotice :
    ¬inCollection true true false 30 ∧ inCollection true true false 31 ∧
    ¬inCollection true true true 31 ∧ ¬inCollection false true false 31 ∧
    directBan true true ∧ ¬collectionBan true false true true true ∧
    collectionBan true false true true false ∧ ¬collectionBan true true true true false := by decide

abbrev jointCalls (employeeA employeeB : Nat) := employeeA + employeeB ≤ 2
abbrev individualCaps (a b : Nat) := a ≤ 2 ∧ b ≤ 2

--@ 16768 16769 | 同一债权人两名经办人的各自可能拨号次数在合计上限与误设逐人上限时相同，联合许可却不同 | 同债同一七日窗、个人电话，只计主动可达的电话；每人独立限次是假设的错误审核器，不是法定改革
theorem marginals (n : Nat) :
    ((∃ k, jointCalls n k) ↔ ∃ k, individualCaps n k) ∧
    ((∃ k, jointCalls k n) ↔ ∃ k, individualCaps k n) ∧
    individualCaps 1 2 ∧ ¬jointCalls 1 2 := by
  unfold jointCalls individualCaps
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,by decide⟩
  all_goals
    rintro ⟨k,h⟩
    exact ⟨0, by omega⟩

--@ 16768 16769 | 逐人分开计数在两名经办人情形错放的全部有序对恰为一加二、二加一和二加二 | 同一账户、同一债权人与同一七日窗，不含应债务人请求而回拨
theorem missedPairs (a b : Nat) :
    individualCaps a b ∧ ¬jointCalls a b ↔
      (a=1 ∧ b=2) ∨ (a=2 ∧ b=1) ∨ (a=2 ∧ b=2) := by
  unfold individualCaps jointCalls
  omega

abbrev exceeds (answered leftMessage couldLeave : Nat) :=
  2 < answered + leftMessage + couldLeave
abbrev narrowCount (answered leftMessage : Nat) := 2 < answered + leftMessage

--@ 16769 | 只算接通或实际留言将漏掉所有已接通及留言合计不超二但加上可留未留后超二的组合 | Armata，互斥分箱，剔除真正无法接通且无法留言及依请求回拨；不等于个案损害已经成立
theorem predictiveDialer (a l m : Nat) :
    (exceeds a l m ∧ ¬narrowCount a l ↔ a+l ≤ 2 ∧ 3 ≤ a+l+m) ∧
    exceeds 0 0 3 ∧ ¬narrowCount 0 0 := by
  unfold exceeds narrowCount
  omega

abbrev workBlock (elapsed : Nat) (confirmed terminated : Bool) :=
  terminated=false ∧ (elapsed < 10 ∨ confirmed=true)
abbrev locationContact (priorAttempts outdated nowKnows workBanned : Bool) (n : Nat) :=
  priorAttempts=true ∧ outdated=true ∧ nowKnows=true ∧ workBanned=false ∧ n ≤ 3

--@ 16769 16771 | 口头阻止工作地来电第十一天无及时书面确认已不足，及时确认仍阻断第三人定位联系；即使解除阻止也不放行第四次 | 书面确认七日内寄出或交付，未另提书面请求，限同债同人十二个月定位例外，合理相信先答有误且现知正确地址，非证明其他联系一概违法
theorem officeSearch :
    ¬workBlock 11 false false ∧ workBlock 11 true false ∧ ¬workBlock 11 true true ∧
    locationContact true true true false 3 ∧ ¬locationContact true true true true 3 ∧
    ¬locationContact true true true false 4 ∧ ¬locationContact true false true false 2 := by decide

abbrev retainedBan (localBan federalMandate ethicsConflict : Bool) :=
  localBan = true ∧ federalMandate = false ∧ ethicsConflict = false

--@ 16774 16775 16769 | 仅联邦容许不会按7.10排除州催收禁止，联邦强制所禁行为或具体律师职业规范抵触只在该点让位 | 将同一联络行为第三次超限作为州法输入，另一个独立行为不得搭便车；非一般联邦先占结论
theorem localOverride (otherMandate otherConflict : Bool) :
    exceeds 0 0 3 ∧ retainedBan true false false ∧ ¬retainedBan true true false ∧
    ¬retainedBan true false true ∧
    (retainedBan true otherMandate otherConflict ↔
      otherMandate=false ∧ otherConflict=false) := by
  cases otherMandate <;> cases otherConflict <;> decide

abbrev staleLetter (knowsExpired disclosures front : Bool) (points : Nat) :=
  knowsExpired = true ∧ ¬(disclosures = true ∧ front = true ∧ 8 ≤ points)
abbrev continued (written : Bool) (days : Nat) (verified mailed : Bool) :=
  written=true ∧ days ≤ 30 ∧ ¬(verified=true ∧ mailed=true)

--@ 16772 16773 | 时效已过的书面催收即使在首页用足八号且内容齐备，仍须处理收通知第三十日的书面争议，核实而未寄件不足恢复 | 具备知道时效事实的条件，限争议部分，材料全在掌控且需一类邮件，其他法另核；两路合规不推断债务可诉
theorem independentNotices :
    ¬staleLetter true true true 8 ∧ staleLetter true true false 10 ∧
    staleLetter true true true 7 ∧ continued true 30 true false ∧
    continued true 30 false true ∧ ¬continued true 30 true true ∧ ¬continued true 31 false false := by decide

/- V. Licensing and substantive collection restrictions have different scopes. -/
abbrev regularCollector (collectsOthers defaultWhenObtained counsel ownEmployee : Bool) :=
  collectsOthers=true ∧ defaultWhenObtained=true ∧ counsel=false ∧ ownEmployee=false
abbrev needsBoth (covered licensedStudent solelyStudent : Bool) :=
  covered=true ∧ ¬(licensedStudent=true ∧ solelyStudent=true)
abbrev missingPermit (need license bond : Bool) :=
  need=true ∧ ¬(license=true ∧ bond=true)

--@ 30335 30336 | 为他人经常催收时取得债权尚未违约与受托律师可排除该定义分支；纳入后仅持许可证仍不够，学生贷款专营豁免限定范围 | 无跨州主业、假名、另行揽收或银行等其他分支，取§24A(e)持牌者，超范围时按实际业务另定，不免行为规则
theorem distinctCapacity :
    regularCollector true true false false ∧ ¬regularCollector true false false false ∧
    ¬regularCollector true true true false ∧ needsBoth true true false ∧
    ¬needsBoth true true true ∧ missingPermit true true false ∧ missingPermit true false true ∧
    ¬missingPermit true true true := by decide

abbrev moveOK (collector writing fee priorApproval : Bool) :=
  writing=true ∧ (collector=true → fee=true ∧ priorApproval=true)

--@ 30337 30338 | 只书面通知的迁址对贷款服务注册一端可足，催收许可一端还需费用和事前批准 | 默认单州程序，书面申请已载理由，双重主体须同时符合，不推定跨州系统细则相同
theorem moveOffice :
    moveOK false true false false ∧ ¬moveOK true true false false ∧
    ¬moveOK true true true false ∧ ¬moveOK true true false true ∧
    moveOK true true true true ∧ ¬moveOK false false false true := by decide

abbrev bondSteps (value examine approve fileDay : Nat) :=
  value=25000 ∧ examine < approve ∧ approve ≤ fileDay
abbrev cancelBond (mailDay effective : Nat) := mailDay+30 ≤ effective
abbrev turnOver (demand paid : Nat) := demand ≤ paid ∧ paid ≤ demand+30

--@ 30347 30348 30350 | 同日催缴并挂号发出撤保通知时，转付最晚日恰为撤保最早日；担保额二万五千且须先经银行专员审查批准 | §25及§28仍回指§24，按实际§24A须担保者条件分析；书面要求与送达同日起算，§26通知各他方齐，审查顺序按事件编号
theorem oppositeLimits (d t : Nat) :
    (turnOver d t ∧ cancelBond d t ↔ t=d+30) ∧
    bondSteps 25000 1 2 2 ∧ ¬bondSteps 25001 1 2 2 ∧ ¬bondSteps 25000 2 1 3 := by
  unfold turnOver cancelBond bondSteps
  omega

abbrev publicBond (filed principalNames places officer : Bool) :=
  filed=true ∧ principalNames=true ∧ places=true ∧ officer=true
abbrev examinerCopy (priorWritten givenToOthers : Bool) :=
  givenToOthers=true ∧ priorWritten=false

--@ 30349 30339 | 担保登记须供查阅并列经办官员，持牌人不得据此未经事前书面批准出示检查报告副本 | 记录中姓名及住址营业地含主债务人与担保人；限持牌人向他人展示，非专员依法向监管机关提供
theorem recordKinds :
    publicBond true true true true ∧ ¬publicBond true true true false ∧
    examinerCopy false true ∧ ¬examinerCopy true true ∧ ¬examinerCopy false false := by decide

abbrev lateLevy (continuingDays : Nat) (cause wilful : Bool) :=
  if cause && !wilful then 0 else 5*continuingDays
abbrev obstructionUpper (continuingDays : Nat) (cause : Bool) :=
  if cause then 0 else 500*continuingDays

--@ 30340 30341 | 报表未修订的逐日五元与无正当理由拒绝应召的逐日独立罪名罚金上界，按同样天数恰差百倍 | 仅持牌人，前项已越通知十五日且无正当理由，后项只算各日罚金上限之和，不断言判刑或并罚
theorem dailyExposure (n : Nat) :
    obstructionUpper n false = 100 * lateLevy n false false ∧
    lateLevy n true false = 0 ∧ lateLevy n true true = 5*n ∧
    obstructionUpper n true = 0 := by
  simp [obstructionUpper, lateLevy]
  omega

abbrev noAction (elapsed : Nat) (acted : Bool) := 90 < elapsed ∧ acted=false
abbrev permit (acted favorable : Bool) := acted=true ∧ favorable=true
abbrev appealOK (notice fileDay : Nat) := notice ≤ fileDay ∧ fileDay ≤ notice+30

--@ 30342 | 审批第九十一日仍未处理已过期但不视为批准；拒绝通知日期而非申请日期启动三十日上诉窗 | 假设第80日拒绝第90日登记理由并立即挂号通知，向Suffolk高院上诉，非推定延误补救
theorem noDefaultApproval :
    noAction 91 false ∧ ¬permit false true ∧ ¬noAction 90 false ∧
    appealOK 90 120 ∧ ¬appealOK 90 121 ∧ ¬appealOK 0 120 := by decide

abbrev investigative (licensee reason : Bool) := licensee=false ∧ reason=true
abbrev ordinaryDiscipline (licensee violation originalDefect hearing : Bool) :=
  licensee=true ∧ (violation=true ∨ originalDefect=true) ∧ hearing=true
abbrev ordinaryOrder (licensee imminentOrActual opportunity : Bool) :=
  licensee=true ∧ imminentOrActual=true ∧ opportunity=true
abbrev temporaryOrder (licensee writtenIrreparable : Bool) :=
  licensee=true ∧ writtenIrreparable=true

--@ 30343 30344 30345 | 非持牌调查与持牌处分区分，原始许可障碍可支持通常处分，紧急书面不可弥补损害认定可在未予听证机会前发临时停止令 | §24H(a)、I(a)(b)、J(a)至(c)，通常处分排除明列§7例外，不把临时停止令等同吊证，均为权限
theorem enforcementTracks :
    investigative false true ∧ ¬investigative true true ∧
    ordinaryDiscipline true false true true ∧ ¬ordinaryDiscipline true true false false ∧
    temporaryOrder true true ∧ ¬ordinaryOrder true true false ∧
    ordinaryOrder true true true ∧ ¬temporaryOrder true false := by decide

abbrev suitChannel (commissioner competent violation : Bool) :=
  commissioner=true ∧ competent=true ∧ violation=true
abbrev changeOrder (changed publicGood : Bool) := changed=true ∧ publicGood=true

--@ 30346 30345 | 专员制止现有违反的民事诉讼途径与变更既发停止令的双重事实条件分开，只有情势变化不足变更 | §24K取有管辖权法院的制止之诉，§24J(c)仅变更裁量分支，不推断诉前程序穷尽或其他救济
theorem courtAndOrder :
    suitChannel true true true ∧ ¬suitChannel true false true ∧
    ¬changeOrder true false ∧ ¬changeOrder false true ∧ changeOrder true true := by decide

abbrev businessInfo (regular paid furnished requested : Bool) :=
  regular=true ∧ paid=true ∧ furnished=true ∧ requested=true
abbrev tradeFine (duty disclosed : Bool) (amount : Nat) :=
  duty=true ∧ disclosed=false ∧ amount ≤ 100

--@ 30387 | 零售企业信息已向第三人披露且企业请求时须向其披露档案内容，百元罚金上限不等于一般个人征信规则 | 经常有偿汇编或评估以向第三方提供报告，限请求时资料，亦有93A定性
theorem retailerFile :
    businessInfo true true true true ∧ ¬businessInfo true false true true ∧
    ¬businessInfo true true false true ∧ ¬businessInfo true true true false ∧
    tradeFine true false 100 ∧ ¬tradeFine true false 101 ∧ ¬tradeFine true true 100 := by decide


/- VI. Anti-retaliation, proof and consumer privacy. The substantive
prohibition, presumption, rebuttal and remedies are distinct predicates. -/
abbrev listedAction (personalInjury complained announcedComplaint : Bool) :=
  personalInjury=true ∨ complained=true ∨ announcedComplaint=true
abbrev subscription (providerOrHealthFinancier obtained : Bool) :=
  providerOrHealthFinancier=true ∧ obtained=true
abbrev distributionDefect (parties claim status outcomeIfApplicable : Bool) :=
  ¬(parties=true ∧ claim=true ∧ status=true ∧ outcomeIfApplicable=true)

--@ 30454 30455 | 已表明将向许可机关投诉即可能属于列名事项，提供者须实际获取名单信息才进入订户定义，分发时缺当前状态仍有缺陷 | 针对指定提供者的投诉意向，实际名单符合§95，已具姓名地址、主张和适用结果资料；未假定已起诉
theorem complaintList :
    listedAction false false true ∧ ¬listedAction false false false ∧
    ¬subscription true false ∧ subscription true true ∧
    distributionDefect true true false true ∧ ¬distributionDefect true true true true := by decide

abbrev responseOK (disbelieved investigated writtenReasons corrected notified : Bool)
    (elapsed : Nat) :=
  if disbelieved then investigated=true ∧ writtenReasons=true
  else corrected=true ∧ elapsed ≤ 20 ∧ notified=true
abbrev laterListing (hasResponse attachedStatement attachedResponse : Bool) :=
  attachedStatement=true ∧ (hasResponse=true → attachedResponse=true)

--@ 30456 30457 | 相信更正陈述错误而拒改须调查并书面说明，未来名单仍须附陈述及已有答复；漏附可独立进入§98(d) | 已收解释并纠正所列信息的书面陈述；通常更正自收到起二十天内，向订户另须迅速通知；未来名单已标明曾提交
theorem futureCopies :
    responseOK false false false true true 20 ∧ ¬responseOK false false false true true 21 ∧
    responseOK true true true false false 12 ∧ ¬responseOK true true false false false 10 ∧
    ¬laterListing true true false ∧ ¬laterListing true false true ∧ laterListing true true true := by decide

abbrev retaliatoryRefusal (named becauseOfList toNamed toFamily : Bool) :=
  named=true ∧ becauseOfList=true ∧ (toNamed=true ∨ toFamily=true)
abbrev primaFacie (named soughtFromSubscriber deniedToNamed : Bool) :=
  named=true ∧ soughtFromSubscriber=true ∧ deniedToNamed=true
abbrev unrebutted (validReasonProved noListPartProved : Bool) :=
  ¬(validReasonProved=true ∧ noListPartProved=true)

--@ 30454 30457 | 非订户提供者因列名拒绝向家属提供服务亦可落入报复禁止，但不自动产生本人向订户求诊遭拒的三要件推定 | §98(a)限所列主体，固定已证明列名动机和实际拒绝，区分本人和家属；未排除其他证据证明
theorem familyWithoutPresumption :
    ¬subscription true false ∧ retaliatoryRefusal true true false true ∧
    ¬primaFacie true false false ∧ ¬primaFacie true false true ∧
    primaFacie true true true ∧ ¬retaliatoryRefusal true false true false := by decide

--@ 30457 | 三要件已证后，仅有正当业务理由的证明仍不足，尚须优势证据证明列名连部分原因都不是 | 输入为法庭已认定的证明结果，未推翻推定不等于已判损害责任
theorem partialCause (v n : Bool) :
    (unrebutted v n ↔ v=false ∨ n=false) ∧ unrebutted true false ∧
    ¬unrebutted true true := by
  cases v <;> cases n <;> decide

abbrev listedRecovery (actual : Nat) := max actual 1000
abbrev publicPenalty (count amount : Nat) := 1000*count ≤ amount ∧ amount ≤ 5000*count

--@ 30458 30287 | 受害人实际损害与一千元取大，订户或名单机构两次违反的逐次民事罚合计范围二千至一万 | 美元，§99不据此给三倍，§100限96至98违反或协助，罚区间只计本款，不把公罚并入私人赔偿
theorem listRemedies (a : Nat) :
    (listedRecovery a = a ↔ 1000 ≤ a) ∧ listedRecovery 600 = 1000 ∧
    publicPenalty 2 2000 ∧ publicPenalty 2 10000 ∧ ¬publicPenalty 2 10001 ∧
    ¬publicPenalty 2 1999 := by
  unfold listedRecovery publicPenalty
  omega

abbrev cardGate (issuedForCredit checkGuarantee issuerRequired transactionRecord : Bool) :=
  issuedForCredit=true ∧ checkGuarantee=false ∧ issuerRequired=false ∧ transactionRecord=true
abbrev injuryExamples (unsolicitedReceived soldData : Bool) :=
  unsolicitedReceived=true ∨ soldData=true

--@ 30291 30292 | 一般信用卡交易表录入非发卡方必需的识别资料与消费者另证损害分开，支票保证卡不走此定义 | §105(a)及Tyler，取电子表内可识别邮编，不含交付与保修；损害仅列两个可能事实不判充分性
theorem electronicZip :
    cardGate true false false true ∧ ¬cardGate true true false true ∧
    ¬cardGate true false true true ∧ ¬injuryExamples false false ∧
    injuryExamples true false ∧ injuryExamples false true := by decide

abbrev onCheck (raceRecorded cardRequired insteadOfDeposit arrangement guarantee : Bool) :=
  raceRecorded=true ∨
    (cardRequired=true ∧ ¬(insteadOfDeposit=true ∨ (arrangement=true ∧ guarantee=true)))

--@ 30292 | 接受支票时发卡方保证并有受理协议可排除记卡号禁令，却不排除在支票上记录种族信息的禁令 | §105(b)(4)(5)、(c)，卡号仅为记录条件且发生于例外用途；不处理另行索取或账户查询
theorem raceAlways (a b c d : Bool) :
    onCheck true a b c d ∧ ¬onCheck false true false true true ∧
    onCheck false true false true false ∧ ¬onCheck false true true false false := by
  simp [onCheck]

abbrev purgeDay (lastObligation lastInvestigation : Nat) :=
  max lastObligation lastInvestigation + 30
abbrev thirdPartyVideo (name title category judicial : Bool) :=
  (name=true ∨ title=true ∨ category=true) ∧ judicial=false

--@ 30293 | 录像租借合同结清后另有调查晚十天结束，姓名与片名关联记录的删除外限后移十天，第三方披露单有类别也受限 | 所列所有义务和调查均已处理，未授权例外程序；外限不创设不必要保存权
theorem videoEnd (d : Nat) :
    purgeDay d (d+10) = d+40 ∧ thirdPartyVideo false false true false ∧
    thirdPartyVideo true false false false ∧ ¬thirdPartyVideo false false false false := by
  unfold purgeDay thirdPartyVideo
  simp

abbrev changingRoom (clothingRetail dressingRoom mirror camera capableOther : Bool) :=
  clothingRetail=true ∧ dressingRoom=true ∧
  (mirror=true ∨ camera=true ∨ capableOther=true)

--@ 30445 | 服装零售更衣间设置双面镜或电子摄像机任一即足，类似装置还看成像能力，不需另证已拍成照片 | 限业主或经营者在室内维持设备，未比对其他偷拍罪
theorem roomDevice (mirror camera : Bool) :
    (changingRoom true true mirror camera false ↔ mirror=true ∨ camera=true) ∧
    changingRoom true true false false true ∧ ¬changingRoom true false true true true := by
  simp [changingRoom]

abbrev agoData (ago personallyLinked publicRecord excluded : Bool) :=
  ago=true ∧ personallyLinked=true ∧ publicRecord=false ∧ excluded=false
abbrev redact (ago publicRecord contains93H : Bool) :=
  ago=true ∧ publicRecord=true ∧ contains93H=true

--@ 16517 16518 16520 | 检察长办公室系统中可识别资料属公共记录时排除于该规定的个人数据定义，但回应公共记录请求仍须遮蔽93H信息 | 固定依法属公开的文件，93H个人信息作为独立输入；CORI等另排，未推定无其他公开限制
theorem differentPrivateData :
    agoData true true false false ∧ ¬agoData true true true false ∧
    ¬agoData true true false true ∧ ¬agoData false true false false ∧
    redact true true true ∧ ¬redact true true false := by decide

abbrev shareForEnforcement (government agreement protective : Bool) :=
  government=true ∧ (agreement=true ∨ protective=true)
abbrev recordAccess (employee contractor : Bool) := employee=false ∧ contractor=false

--@ 16519 16520 | 其他政府部门民事执法凭保密协议或保护令可走专门披露路径，仍不属于雇员或承包商访问记录豁免 | §11.04(2)(c)令或协议足保密，§11.03(2)(c)仅访问登记，未判断其他法授权
theorem logDisclosure :
    shareForEnforcement true true false ∧ shareForEnforcement true false true ∧
    ¬shareForEnforcement true false false ∧ recordAccess false false ∧
    ¬recordAccess false true ∧ ¬recordAccess true false := by decide

/- VII. Credit repair and rent-to-own arrangements. -/
abbrev repairScope (paid personal advisory excluded : Bool) :=
  paid=true ∧ personal=true ∧ advisory=true ∧ excluded=false
abbrev prepaymentBar (complete : Bool) (bond : Nat) (trust : Bool) :=
  complete=false ∧ ¬(10000 ≤ bond ∧ trust=true)

--@ 30417 30418 | 有偿提供他人个人信贷修复建议也可纳入；未完整满意履行时一万美元保证与合格信托账户缺一仍禁预收费 | 排除项另核，州内授权保证公司与合格银行，§68B(1)例外不对抗适用的联邦预收费禁令
theorem advanceConditions (bond : Nat) :
    repairScope true true true false ∧ ¬repairScope true true true true ∧
    prepaymentBar false bond false ∧ (prepaymentBar false bond true ↔ bond < 10000) ∧
    ¬prepaymentBar true 0 false := by
  simp [repairScope, prepaymentBar]

abbrev repairDisclosed (notice execute receipt : Nat) := notice < min execute receipt
abbrev protectedWaiver (stateOrLocal welfare specificallyAllowed : Bool) :=
  stateOrLocal=true ∧ welfare=true ∧ specificallyAllowed=false

--@ 30419 30421 30288 | 书面披露在签约或收款较早事件之前，收款在先时只看签约会漏掉一整个区间，违规进入93A且无特许的保护权不得协议放弃 | 两事件均发生，限法定消费者福利保护且无明示可放弃；§68E不单独证明侵害或赔偿
theorem beforeEither (n sign pay : Nat) :
    (n < sign ∧ ¬repairDisclosed n sign pay ↔ pay ≤ n ∧ n < sign) ∧
    protectedWaiver true true false ∧ ¬protectedWaiver true true true := by
  unfold repairDisclosed protectedWaiver
  simp
  omega

abbrev cancellationForm (bold : Bool) (points copies cancelBusiness refundCalendar : Nat) :=
  bold=true ∧ 10 ≤ points ∧ copies=2 ∧ cancelBusiness=3 ∧ refundCalendar=10

--@ 30420 30421 | 合同约定十号粗体双份撤销单需第三个工作日及收撤销通知后十日退款文字，单份或字号不足独立造成缺漏 | §68D(b)测试表格项目而非径认退款给付，签署日与合同日一致，假设其余定式和附件齐全，§68E转93A
theorem copiesAndDays :
    cancellationForm true 10 2 3 10 ∧ ¬cancellationForm true 9 2 3 10 ∧
    ¬cancellationForm true 10 1 3 10 ∧ ¬cancellationForm true 10 2 3 11 ∧
    ¬cancellationForm true 10 2 2 10 := by decide

abbrev leaseScope (months total days : Nat) (auto optional ownership : Bool) :=
  months ≤ 4 ∧ total ≤ 25000 ∧ 7 ≤ days ∧ auto=true ∧ optional=true ∧ ownership=true
abbrev revive (days : Nat) (paid : Bool) := days ≤ 7 ∧ paid=true
abbrev extendedRevival (returned elapsed : Nat) (court paid redelivery : Bool) :=
  returned ≤ 7 ∧ returned ≤ elapsed ∧ elapsed ≤ 180 ∧ court=false ∧ paid=true ∧ redelivery=true

--@ 30447 30451 | 租购初期四个月且总额二万五千也可入域；第七日自愿交还后，第180日仍在最低恢复期，司法取回不能用此延长 | 自然人家用非排除动产，天数含续期；自欠付日起算，欠款续款及适用滞纳金齐，延长期另付合理取送费，未推定181日失权
theorem leaseRestoration :
    leaseScope 4 25000 120 true true true ∧ ¬leaseScope 4 25001 120 true true true ∧
    ¬leaseScope 0 400 6 true true true ∧ ¬revive 8 true ∧ revive 7 true ∧
    extendedRevival 7 180 false true true ∧ ¬extendedRevival 7 180 true true true ∧
    ¬extendedRevival 7 180 false true false := by decide

abbrev adNeeds (amount initialMention acquire : Bool) : Bool × Bool :=
  (amount || initialMention, amount && acquire)
abbrev eachItem (cash periodic count total : Bool) :=
  cash=true ∧ periodic=true ∧ count=true ∧ total=true

--@ 30449 30450 | 零首付宣传单独触发首组披露；列每次付款金额又称可取得所有权则追加第二组，逐件现金价仍另查 | §92限非媒介免责主体，amount取明列金额，无其他金额指称；逐项适用性另核
theorem adLayers :
    adNeeds false true false = (true,false) ∧ adNeeds true false true = (true,true) ∧
    adNeeds true false false = (true,false) ∧ ¬eachItem false true true true ∧
    eachItem true true true true := by decide

abbrev leaseNotice (before separate attached reinstatement : Bool) :=
  before=true ∧ (separate=true → attached=true) ∧ reinstatement=true
abbrev lessorCure (section91 : Bool) (correction suit writtenNotice : Nat) :=
  section91=true ∧ correction ≤ 60 ∧ correction < suit ∧ correction < writtenNotice

--@ 30448 30451 30452 | 租前缺失恢复权通知构成§91资料瑕疵；发现后第六十日改正若早于起诉但已收书面通知仍不合补救条件，且该路径不及§92 | §93(d)假设同时告知与完成账户调整，事件按发现后天数，无同日先后争议；另有善意错误抗辩
theorem lessorCutoff :
    ¬leaseNotice true false false false ∧ ¬leaseNotice true true false true ∧
    leaseNotice true true true true ∧ lessorCure true 60 70 80 ∧
    ¬lessorCure true 60 70 59 ∧ ¬lessorCure false 60 70 80 ∧ ¬lessorCure true 61 70 80 := by decide

abbrev quarterComponent (total : Nat) : Nat := min 4000 (max 400 total)

--@ 30452 | 按25%项目单独设上下限的读法，月付总和处于400至4000美元之间时该项才恰等于四分之一原值 | 输出以四分之一美元计，输入整美元；不裁断上下限是否及于实际损害，亦不含费用
theorem quarterClamp (t : Nat) :
    quarterComponent t = t ↔ 400 ≤ t ∧ t ≤ 4000 := by
  unfold quarterComponent
  omega


/- VIII. Selected consumer transactions. -/
abbrev fitnessService (mainPurpose facility martialInstruction : Bool) :=
  mainPurpose=true ∧ (facility=true ∨ martialInstruction=true)
abbrev clubBond (months : Nat) := if months ≤ 24 then 25000 else 100000
abbrev clubTerm (life : Bool) (months financeThrough : Nat) :=
  life=false ∧ months ≤ 36 ∧ financeThrough ≤ months+1
abbrev smallProgram (exercise fee : Bool) (days : Nat) :=
  exercise=false ∧ fee=false ∧ days ≤ 30

--@ 30432 30434 30436 | 主营武术教学可纳入；单一合约期的健身场所二十四月到二十五月仍可合期但担保额变为四倍，超过三十六月不能沿用高额档 | 开业前五年内单店且非免担保，期间与融资按月；减重豁免限既无锻炼设施也无课程且不收费入会、期限不超三十日
theorem clubTiers :
    fitnessService true false true ∧ ¬fitnessService false true true ∧
    clubTerm false 24 25 ∧ clubTerm false 25 26 ∧
    clubBond 25 = 4 * clubBond 24 ∧ ¬clubTerm false 37 37 ∧
    ¬clubTerm true 24 24 ∧ ¬clubTerm false 25 27 ∧
    smallProgram false false 30 ∧ ¬smallProgram false true 30 ∧ ¬smallProgram false false 31 := by decide

abbrev equipmentFailure (staffed : Bool) (devices qualified : Nat) :=
  devices=0 ∨ (staffed=true ∧ qualified=0)
abbrev immunityGate (gross willful wanton : Bool) :=
  gross=false ∧ willful=false ∧ wanton=false

--@ 30433 30442 | 现场设备和有人营业时合格人员要求不同，人员配置不合本身不能替代重大过失或故意、恣意不当的举证 | §78A与§86末段，仅论除颤仪使用或不使用所涉请求的门槛，不认定其他设备配备诉因或实际过错
theorem staffedHours :
    equipmentFailure false 0 0 ∧ ¬equipmentFailure false 1 0 ∧
    equipmentFailure true 1 0 ∧ ¬equipmentFailure true 1 1 ∧
    immunityGate false false false ∧ ¬immunityGate false false true ∧ ¬immunityGate true false false := by decide

abbrev paragraphMove (home : Bool) (homeMiles : Nat) :=
  home=true ∧ 25 < homeMiles
abbrev formMove (home work : Bool) (homeMiles workMiles : Nat) :=
  paragraphMove home homeMiles ∨ (work=true ∧ 25 < workMiles)

--@ 30438 | §82首段迁居条件与强制告知文本的差集，恰为工作地迁至二十五英里外且住所未满足迁居条件者 | 假设唯一相关俱乐部，整数英里、初期撤销期已过；只比两段给出的迁移分支，不判定实际权利或条文冲突
theorem moveDifference (h w : Bool) (a b : Nat) :
    (formMove h w a b ∧ ¬paragraphMove h a ↔
      w=true ∧ 25 < b ∧ (h=false ∨ a ≤ 25)) ∧
    formMove false true 2 26 ∧ ¬paragraphMove false 2 ∧ ¬formMove false true 2 25 := by
  cases h <;> cases w <;> simp [formMove, paragraphMove] <;> omega

abbrev earlyCancel (business : Nat) (written returnedDocs : Bool) :=
  business ≤ 3 ∧ written=true ∧ returnedDocs=true
abbrev lateCancel (months : Nat) (disability unavailable : Bool) :=
  (disability=true ∧ 3 < months) ∨ unavailable=true
abbrev refusal (early late honors : Bool) :=
  (early=true ∨ late=true) ∧ honors=false

--@ 30437 30438 30439 | 受让人须承认两条不同取消路径，三工作日内书面退件与期后重大残障超过三个月分列，恰三个月不足 | 合格受让人，签收合同与收据同日，亲交齐件；医疗路径有医嘱不能使用，未计死亡迁移、额外优惠
theorem assigneeDuty :
    earlyCancel 3 true true ∧ ¬earlyCancel 4 true true ∧
    ¬lateCancel 3 true false ∧ lateCancel 4 true false ∧ lateCancel 0 false true ∧
    refusal true false false ∧ refusal false true false ∧ ¬refusal false true true := by decide

abbrev clubOmission (misstates notDisclosed : Bool) :=
  misstates=true ∨ notDisclosed=true
abbrev invalidTerms (compliant waiver : Bool) : Bool × Bool :=
  (!compliant, waiver)
abbrev privateAction (violation injury : Bool) := violation=true ∧ injury=true

--@ 30440 30441 30442 | 不披露撤销权与歪曲该权任一均进93A路径，合同不合与免责无效应分列，私人救济仍另问因果损害 | §84(7)、§85、§86，合规仅指放弃条款外的独立缺陷；不由现场漏贴直接断定合同全文无效
theorem waiverAndInjury :
    clubOmission false true ∧ clubOmission true false ∧
    invalidTerms false false = (true,false) ∧ invalidTerms false true = (true,true) ∧
    ¬privateAction true false ∧ privateAction true true := by decide

abbrev unsatisfied (days : Nat) (unpaid : Bool) := days > 30 ∧ unpaid=true
abbrev publicBondAction (mustPost filed : Bool) := mustPost=true ∧ filed=false
abbrev clubPenaltyCeiling (count : Nat) := 2500*count

--@ 30434 30443 30444 | 强制履行担保义务与担保赔付不同，检察长追缴缺保无须先出现未清偿判决；两次独立违规另有合计五千罚金上限 | 取应担保卖方、判决满三十日仍未清偿的天数边界，担保赔付限指定原因和实际损失，罚款另诉
theorem bondEnforcement :
    publicBondAction true false ∧ ¬publicBondAction false false ∧
    ¬unsatisfied 29 true ∧ unsatisfied 31 true ∧ ¬unsatisfied 31 false ∧
    clubPenaltyCeiling 2 = 5000 := by decide

abbrev validSlip (hasLimit : Bool) (years : Nat) := hasLimit=false ∨ 7 ≤ years
abbrev giftGoods (forSale oral written : Bool) :=
  forSale=true ∧ oral=false ∧ written=false

--@ 30322 30379 | 未口头或书面订取的送售品可视作赠与；实际订购后退货所得等值换货凭证可无期限但限期不得短于七年 | 比较收货后两种不同事实，商店已自愿签发退货凭证，不从§14S推出退货权
theorem returnedOrGift :
    giftGoods true false false ∧ ¬giftGoods true true false ∧ ¬giftGoods true false true ∧
    ¬validSlip true 6 ∧ validSlip true 7 ∧ validSlip false 0 := by decide

abbrev originalFee (postalOriginal addedCharge voluntaryAlternative : Bool) :=
  postalOriginal=true ∧ addedCharge=true ∧ voluntaryAlternative=false

--@ 30380 | 普通纸质原账单邮寄费与真正自愿定制选项区分；合理的非邮寄支付折扣不等于原件加收费用 | 经营者向州内自然人寄送，固定费用实质性质；不处理伪装成折扣的加价
theorem originalBill :
    originalFee true true false ∧ ¬originalFee true true true ∧
    ¬originalFee true false true ∧ ¬originalFee false true false := by decide

abbrev performanceIssue (onstage registrant formerMember allTribute outside expressly : Bool) :=
  onstage=false ∧ registrant=false ∧ formerMember=false ∧ allTribute=false ∧ outside=false ∧ expressly=false

--@ 30381 | 无原团合格成员登台时，全部宣传明确致敬或录音团体明示授权各可排除登台要求，仅部分宣传注明不足 | §43B两团体定义成立，未裁断是否实际误导、是否可罚，其他授权及商标例外按事实输入
theorem tributeAd :
    performanceIssue false false false false false false ∧
    ¬performanceIssue false false false true false false ∧
    ¬performanceIssue false false false false false true ∧
    ¬performanceIssue false false true false false false := by decide

abbrev campRefund (months business : Nat) (written inState shared certified : Bool) :=
  12 < months ∧ written=true ∧ inState=true ∧ shared=true ∧ business ≤ 3 ∧ certified=true
abbrev travelBan (credit agent air surcharge cut : Bool) :=
  credit=true ∧ agent=true ∧ air=false ∧ (surcharge=true ∨ cut=true)

--@ 30384 | 营地会员签约期限恰一年不足，十三个月并于第三工作日按指定方式寄出则享全额返还 | 假设在州内部分签署、共享非专有使用、预付邮资、指定地址美国认证邮件，书面通知无争议，不可放弃
theorem camping :
    ¬campRefund 12 3 true true true true ∧ campRefund 13 3 true true true true ∧
    ¬campRefund 13 4 true true true true ∧ ¬campRefund 13 3 true true true false := by decide

--@ 30385 | 旅客选卡付款时非航空提供者加收代理费或减佣任一即可触发，航空承运人单独排除 | 合格提供者聘法定旅行代理，附加费向代理而非旅客征收，未裁断其他收费法
theorem agentCommission :
    travelBan true true false true false ∧ travelBan true true false false true ∧
    ¬travelBan true true true true true ∧ ¬travelBan true false false true true := by decide

abbrev markedChange (eliminated replaced : Bool) := eliminated=true ∨ replaced=true
abbrev dryerShort (fullTime : Bool) (promised actual : Nat) :=
  fullTime=false ∧ actual+3 < promised

--@ 30327 | 洗衣识别标记制度的撤销与改用均须立即报告，只检查新样本会漏掉单纯停用 | 限规定经营者或独立承揽服务，初报附实样的义务另存
theorem markChanges :
    markedChange true false ∧ markedChange false true ∧ ¬markedChange false false := by decide

--@ 30328 | 无全职值守的投币洗衣店，烘干少给整三分钟仍在容差内，少给四分钟才超过容差 | 仅测少给时间、逐次二十五美元上限的适用入口，张贴标志的独立要求未合并
theorem dryerTolerance (n : Nat) :
    ¬dryerShort false (n+3) n ∧ dryerShort false (n+4) n ∧
    ¬dryerShort true (n+4) n := by
  simp [dryerShort]

abbrev titleCheck (registered : Bool) (years : Nat)
    (deed certificate indices liens : Bool) :=
  if registered then certificate=true ∧ indices=true ∧ liens=true else 50 ≤ years ∧ deed=true

--@ 30424 | 购房第一抵押的普通产权追查至少五十年且起始契据合格，登记土地用现权证仍要查破产索引和州联邦留置 | 抵押人居住或将居住且至多四户，律师为抵押权人行事，仅证书核验范围，不核权利瑕疵判断
theorem titleEvidence :
    titleCheck false 50 true false false false ∧ ¬titleCheck false 49 true false false false ∧
    titleCheck true 0 false true true true ∧ ¬titleCheck true 0 false true false true ∧
    ¬titleCheck true 0 false true true false := by decide

abbrev propaneBar (dealEvent purchaseEvent contractLot purchasedLot : Nat)
    (dealerOwner gasSale : Bool) :=
  dealerOwner=true ∧ gasSale=true ∧ contractLot=purchasedLot ∧ dealEvent < purchaseEvent

--@ 30453 | 同一买主在先后两份丙烷买卖合同中仅能就前手合同援用§94，恰须所购地块一致且买入晚于前约、不晚于后约 | 经销商与各期业主分别签约，房产权已购，事件序数严格区分不同时间，后约取买主自签，不判其他无效依据
theorem newOwner (earlier bought later lot target : Nat) :
    (propaneBar earlier bought lot target true true ∧
     ¬propaneBar later bought lot target true true) ↔
    lot = target ∧ earlier < bought ∧ bought ≤ later := by
  simp [propaneBar]
  omega

abbrev listedImpact (otherDisease evidence felony suicide homicide allegedPhenomenon : Bool) :=
  (otherDisease=true ∧ evidence=true) ∨ felony=true ∨ suicide=true ∨ homicide=true ∨
    allegedPhenomenon=true
abbrev stigmaShield (impact : Prop) (omission affirmativeFalsehood : Bool) :=
  impact ∧ omission=true ∧ affirmativeFalsehood=false

--@ 30302 | 房屋仅涉其他疾病疑虑或曾发生重罪时，若同时有主动虚假陈述，未披露保护不延及假话；单凭其他疾病疑虑还须满足医学证据限定 | 卖方向买方，仅核列举分支，其他疾病排除HIV及AIDS；无列举项不推未列事项均须披露，排除保护不推责任
theorem stigmaDisclosure (evidence felony lie : Bool) :
    (stigmaShield (listedImpact true evidence felony false false false) true lie ↔
      (evidence=true ∨ felony=true) ∧ lie=false) ∧
    stigmaShield (listedImpact false false false false false true) true false ∧
    ¬stigmaShield (listedImpact false false false true true false) true true := by
  simp [stigmaShield, listedImpact]

/- IX. Switching telephone carriers. -/
abbrev exchange (mobile included : Bool) := mobile=false ∨ included=true
abbrev confirmation (signed separate inducement : Bool) (points : Nat)
    (registered oral recorded recordingWaived : Bool) :=
  (signed=true ∧ separate=true ∧ inducement=false ∧ 12 ≤ points) ∨
  (registered=true ∧ oral=true ∧ (recorded=true ∨ recordingWaived=true))

--@ 30295 30296 | 移动商默认排除可由部门另纳；十二号签字授权夹带诱因仍有缺陷，注册第三方可按获批录音豁免走直接口头核验 | 州内订户、固定义务字段和本人有权确认，等效性须部门实际豁免；限州法门槛，§108联邦条号另核
theorem authorizationProof :
    ¬exchange true false ∧ exchange true true ∧
    confirmation true true false 12 false false false false ∧
    ¬confirmation true true true 12 false false false false ∧
    ¬confirmation true true false 11 false false false false ∧
    confirmation false false false 0 true true false true ∧
    ¬confirmation false false false 0 true true false false := by decide

abbrev switchNotice (line oldName oldAddress oldNumber : Bool) :=
  line=true ∧ oldName=true ∧ oldAddress=true ∧ oldNumber=true
abbrev switchComplaint (statement filed : Nat) := statement ≤ filed ∧ filed ≤ statement+90

--@ 30298 30299 | 切换后下期账单通知须列号码和原运营商联系资料；异议九十日从通知标注账单日计算，非切换日或后来收件日 | 假设第十日出合规账单、第十五日收到，向部门投诉，普通程序，未决定通知瑕疵是否影响起算
theorem statementDate :
    switchNotice true true true true ∧ ¬switchNotice true true false true ∧
    switchComplaint 10 100 ∧ ¬switchComplaint 0 100 ∧
    ¬switchComplaint 10 101 ∧ switchComplaint 15 101 := by decide

abbrev disputeSteps (a b c d e f g h : Nat) :=
  a≤10 ∧ b≤15 ∧ c≤10 ∧ d≤15 ∧ e≤10 ∧ f≤15 ∧ g≤20 ∧ h≤10

--@ 30298 | 正式异议中八段各自守时且同日交收，总耗时至多105工作日且边界可达；仅看总数不能保证分段合规 | §110(d)至(i)按客户实际书面挑战、全资料即到即收、原新运营商并行；不适用于未回应或非正式途径
theorem fullChallenge (a b c d e f g h : Nat) :
    (disputeSteps a b c d e f g h → a+b+c+d+e+f+g+h ≤ 105) ∧
    disputeSteps 10 15 10 15 10 15 20 10 ∧ ¬disputeSteps 11 14 10 15 10 15 20 10 := by
  unfold disputeSteps
  omega

abbrev customerRefund (old paid switching : Nat) := paid-old+switching
abbrev oldProvider (old paid : Nat) := min old paid

--@ 30300 | 无有效核准的切换退款中，客户差额与旧运营商补偿相加恰等于新商实收，再另计合理切换费 | §112(a)已认定缺证，旧商损失取同一服务应收总额，不计优惠回补及其他罚则
theorem refundPartition (old paid cost : Nat) :
    customerRefund old paid cost + oldProvider old paid = paid+cost := by
  unfold customerRefund oldProvider
  omega

abbrev salesBar (changes customers : Nat) (hearing : Bool) :=
  changes>20 ∧ customers>20 ∧ hearing=true
abbrev submitImpact (finish sent : Nat) := finish≤sent ∧ sent≤finish+30

--@ 30300 30301 | 每月逐项记录中二十一次不一定涉及二十一名客户，单看次数不足支持停销裁量；影响年报三十日从完成起算 | 同一商及同一十二个月，客户人数限故意、恶意或欺诈认定，须完整听证；§113(b)期限不移植至(c)
theorem actionsAndCustomers :
    ¬salesBar 21 20 true ∧ salesBar 21 21 true ∧ ¬salesBar 21 21 false ∧
    submitImpact 15 45 ∧ ¬submitImpact 15 46 := by decide


/- X. Retail promotions and liquidations. -/
abbrev stampEligible (manufacturer publication : Bool) :=
  manufacturer=false ∧ publication=false
abbrev cashDemand (elect : Bool) (quarterCents : Nat) :=
  elect=true ∧ 100 ≤ quarterCents
abbrev stampBond (newCompany : Bool) (gross : Nat) : Nat :=
  if newCompany || decide (gross ≤ 250000) then 25000 else
    if gross ≤ 500000 then 50000 else if gross ≤ 750000 then 75000 else 100000

--@ 30315 30316 | 集点券可用分数美分，二十五美分才触发合法持有人选现金请求；厂商自销券和出版者自发自兑券另排 | 零售券印明现金值并依法提交，以四分之一美分计，厂商指厂商或包装者在该货品销售广告中所用
theorem quarterCent :
    stampEligible false false ∧ ¬stampEligible false true ∧ ¬stampEligible true false ∧
    cashDemand true 100 ∧ ¬cashDemand true 99 ∧ ¬cashDemand false 100 := by decide

--@ 30317 | 非首营公司仅在上财年本州毛收入超过七十五万时进入最高担保额档并可免附该收入证明 | 仅四档担保面额，美元，仍须其余登记资料；首营独立取最低档
theorem maximumBond (income : Nat) :
    (stampBond false income = 100000 ↔ 750000 < income) ∧
    stampBond true income = 25000 ∧ stampBond false 250000 = 25000 ∧
    stampBond false 250001 = 50000 ∧ stampBond false 500001 = 75000 := by
  simp [stampBond]
  split
  · omega
  · split
    · omega
    · split <;> omega

abbrev newOnly (claims replacement : Nat) := min claims replacement
abbrev firstComplaint (defaultMonth complaint : Nat) :=
  defaultMonth ≤ complaint ∧ complaint ≤ defaultMonth+3
abbrev claimProof (publication proof : Nat) (stamps : Bool) :=
  publication ≤ proof ∧ proof ≤ publication+3 ∧ stamps=true

--@ 30317 30318 30320 | 新担保生效而后违约时只用新本金；投诉起于违约，交券证明起于第一次公告，两组三月期限不共用起点 | 以同号周年月为例避开月末差异，总有效请求六万美元，新担保上财年收入四十万；分配仍按公平原则
theorem replacementLimit :
    newOnly 60000 (stampBond false 400000) = 50000 ∧ firstComplaint 0 2 ∧
    claimProof 3 5 true ∧ ¬claimProof 3 5 false ∧ ¬claimProof 0 5 true ∧
    ¬firstComplaint 0 5 := by decide

abbrev stopNotice (treasurer retailers : Nat) (recentRetailers : Bool) :=
  90 ≤ treasurer ∧ (recentRetailers=true → 90 ≤ retailers)
abbrev stampRestraint (interested breachMP : Bool) :=
  interested=true ∧ breachMP=true

--@ 30319 30321 | 拟停发停兑且过去一年有售券商户时，通知财政官满九十日但商户只提前八十九日仍欠缺，可由利害关系人请求制止 | 同时书面通知全部应通知对象为规则，分别测试最低提前期；§14R只指M至P，未断定必颁禁令
theorem noticeRetailers :
    stopNotice 90 90 true ∧ ¬stopNotice 90 89 true ∧ stopNotice 90 0 false ∧
    stampRestraint true true ∧ ¬stampRestraint false true ∧ ¬stampRestraint true false := by decide

abbrev liquidation (priorRemovalHere priorTerminationStatewide : Bool)
    (lead duration : Nat) :=
  priorRemovalHere=false ∧ priorTerminationStatewide=false ∧ 3 ≤ lead ∧ duration ≤ 60
abbrev fireSale (salvaged segregated identified : Bool) :=
  salvaged=true ∧ segregated=true ∧ identified=true

--@ 30351 | 清仓备案提前三日与最长六十日分别测，前两年同址搬迁清仓或州内任一地点停业清仓均可阻却 | 当前属§28A合格主体和真实清仓，已缴费并交全套库存与副本，既往同一经营人等范围固定，其他限制另足
theorem priorSales :
    liquidation false false 3 60 ∧ ¬liquidation false false 2 60 ∧
    ¬liquidation false false 3 61 ∧ ¬liquidation true false 3 60 ∧
    ¬liquidation false true 3 60 := by decide

abbrev salePenaltyCap (illegalDays : Nat) := illegalDays * 100
abbrev stopSale (misleadingAd unlawfulOffer : Bool) :=
  misleadingAd=true ∨ unlawfulOffer=true

--@ 30356 30354 30355 | 火灾清货既要真正救出也要隔离并标识，违法广告本身落入可禁范围，连续三天违法销售逐日罚金总上界三百 | §28F由§28D与E明确列入，单独广告不据逐日销售句累计；不涉及已废止条文
theorem salvage :
    fireSale true true true ∧ ¬fireSale true true false ∧ ¬fireSale true false true ∧
    ¬fireSale false true true ∧ stopSale true false ∧ stopSale false true ∧ ¬stopSale false false ∧ salePenaltyCap 3 = 300 := by decide

abbrev recruitment (mostlyRecruit retailRequired purelyRecruitPay : Bool) :=
  (mostlyRecruit=true ∧ retailRequired=false) ∨ purelyRecruitPay=true
abbrev buyback (net paid : Nat) := 9*net ≤ 10*paid

--@ 30422 | 多层分销要求先零售虽排除一项经营禁令，专为招募而付佣仍单独触发；退出回购取净成本至少九成 | 书面通知退出、持有可再售无负担商品，净成本已计通知前销售；未推其他报酬均许可
theorem recruitOnly (n : Nat) :
    ¬recruitment true true false ∧ recruitment true true true ∧ recruitment true false false ∧
    buyback (10*n+1) (9*n+1) ∧ ¬buyback (10*n+1) (9*n) := by
  simp [recruitment, buyback]
  omega

/- XI. Retail advertising. These include safe harbors whose converses
are not prohibitions. -/
abbrev minimumType (pt : Nat) (modifiesEight bold modifiesBold contrast : Bool) :=
  8 ≤ pt ∨ (6 ≤ pt ∧ ((modifiesEight=true ∧ bold=true) ∨ (modifiesBold=true ∧ contrast=true)))
abbrev endDateNeeded (limited tag label inside : Bool) :=
  limited=true ∧ tag=false ∧ label=false ∧ inside=false

--@ 16751 16757 | 限时优惠一般广告须披露最早终止日，店内标牌豁免该项；普通印刷广告修改八号正文字段时六号粗体可过最低字号 | 非目录、非融资租赁；只验最低字号，不穷尽醒目标准，店内标牌仍可能属广告
theorem typography :
    endDateNeeded true false false false ∧ ¬endDateNeeded true false false true ∧
    ¬endDateNeeded true false true false ∧ minimumType 6 true true false false ∧
    ¬minimumType 6 true false false false ∧ minimumType 6 false false true true ∧
    ¬minimumType 5 true true false false := by decide

abbrev claimBasis (priorEvidence goodFaithManufacturer : Bool) :=
  priorEvidence=true ∨ goodFaithManufacturer=true
abbrev adequateRecords (lastRun heldThrough : Nat) :=
  lastRun+6 ≤ heldThrough

--@ 16753 16764 | 善意复述制造商资料可作实证依据，但保留资料六个月按最后传播而非首次提交计 | 同一广告跨月，日取各月相同日期，资料充分且应要求提供，未宣称每句为真足以排除整体误导
theorem lastRun (s delay : Nat) :
    claimBasis false true ∧ ¬claimBasis false false ∧ adequateRecords s (s+6) ∧
    (adequateRecords (s+delay) (s+6) ↔ delay=0) := by
  unfold claimBasis adequateRecords
  simp
  omega

abbrev ownPrice (fortyPercent : Bool) (immediate recent older : Nat) (periodNamed : Bool) :=
  fortyPercent=true ∨ 14 ≤ immediate ∨ 28 ≤ recent ∨ (28 ≤ older ∧ periodNamed=true)

--@ 16755 16758 | 已由商家出售的促销奖品按自身旧价估值，紧邻十四日或最近九十日中二十八日为独立充分路径，较早期间须明示 | §6.08(2)(a)转6.05(3)，仅核6.05(4)(a)安全港；公开善意提供，旧九十日窗在十二个月内，无推定反面违法
theorem prizeHistory :
    ownPrice false 14 14 0 false ∧ ownPrice false 0 28 0 false ∧
    ownPrice false 0 0 28 true ∧ ¬ownPrice false 0 0 28 false ∧
    ¬ownPrice false 13 27 27 true ∧ ownPrice true 0 0 0 false := by decide

abbrev rainRoute (price wait : Nat) (longerDisclosed tellEfforts noNotificationPolicy tellNo : Bool) :=
  (wait ≤ 60 ∨ longerDisclosed=true) ∧
  (if 50 ≤ price then tellEfforts=true else (noNotificationPolicy=true → tellNo=true))

--@ 16756 | 缺货凭单预期兑现第六十一天须广告明确较长期间，五十元起须告知会作合理到货通知努力 | 限6.06(2)(b)2，适时足量善意订购且兑换期合理，美元，较长期已具体说明且覆盖实际等待，不排除其他路径
theorem rainCheck :
    rainRoute 49 60 false false true true ∧ ¬rainRoute 50 60 false false true true ∧
    rainRoute 50 60 false true false false ∧ ¬rainRoute 50 61 false true false false ∧
    rainRoute 50 61 true true false false := by decide

abbrev financeAd (general specialDisclosed stateLaw federalLaw : Bool) :=
  (general=true ∨ specialDisclosed=true) ∧ stateLaw=true ∧ federalLaw=true

--@ 16759 16760 | 公告特定融资条件向公众普遍可得或另披露特殊资格为一层，适用的州与联邦真实借贷要求另须满足 | 同时受两法约束，特殊条件不含一般信用资质，两法遵从各作外部输入
theorem financing :
    financeAd false true true true ∧ financeAd true false true true ∧
    ¬financeAd false false true true ∧ ¬financeAd true false true false ∧
    ¬financeAd false true false true := by decide

abbrev rentAdvert (week month : Bool) (minimumMonths : Nat) :=
  week=true ∨ month=true ∨ minimumMonths < 4
abbrev usedAd (optionAnnounced used usedDisclosed : Bool) :=
  optionAnnounced=true ∧ used=true ∧ usedDisclosed=false

--@ 16761 30447 | 初期期满四个月且非按周月的租购可入§90定义，却不在6.11(2)小于四个月的时间分支；二手披露仍可能适用 | 四月起初固定期、此后非按周月续期，家用动产、广告宣称可购且为二手，未论联邦法及其他披露
theorem fourMonths :
    leaseScope 4 1200 120 true true true ∧ ¬rentAdvert false false 4 ∧
    rentAdvert false false 3 ∧ rentAdvert false true 4 ∧ usedAd true true false ∧
    ¬usedAd true true true := by decide

abbrev returnPolicy (ad signs defectsExcepted : Bool) :=
  ad=true ∧ signs=true ∧ defectsExcepted=true
abbrev afterSubmission (honor promptCorrect : Bool) :=
  honor=true ∨ promptCorrect=true

--@ 16762 16763 | 家用产品拒绝退货政策须广告与店内均醒目保留瑕疵例外；提交后才发现实质广告错误可核纠正或履约路径 | §6.13(2)只看该项，及时纠正依原媒介或其他法定方式，履行原广告不能消除独立保证义务
theorem returnsAd :
    returnPolicy true true true ∧ ¬returnPolicy true false true ∧
    ¬returnPolicy true true false ∧ afterSubmission true false ∧ afterSubmission false true ∧
    ¬afterSubmission false false := by decide

abbrev priceScope (dateCode : Nat) (targeted saleMA preempted : Bool) :=
  20250902 ≤ dateCode ∧ (targeted=true ∨ saleMA=true) ∧ preempted=false
abbrev dualMode (visual audible simultaneous : Bool) :=
  visual=true ∧ audible=true ∧ simultaneous=true

--@ 16715 16716 16721 16722 | 自2025年9月2日向本州招徕即使未成交也入域，本州成交也是独立分支；受联邦排除的行为另扣，视听混合传播须同步双通道 | 日期为实际单次行为年月日，非持续行为起日；假定行为和家庭产品合定义，仅检验相关披露方式
theorem targetedScope :
    priceScope 20250902 true false false ∧ priceScope 20250902 false true false ∧
    ¬priceScope 20250901 true true false ∧ ¬priceScope 20250903 true true true ∧
    ¬dualMode true true false ∧ dualMode true true true := by decide

abbrev minimumDisplay (base mandatory passedSellerTax : Nat) :=
  base+mandatory+passedSellerTax
abbrev finalDisplay (base mandatory passThrough transactionTax shipping : Nat) :=
  minimumDisplay base mandatory passThrough + transactionTax + shipping

--@ 16716 16717 16754 | 普通零售广告仅提示强制服务费仍不足覆盖首次总价；自愿转嫁的卖方负担须计入，最终交易额再含交易税与运送费 | 仅取固定数额必收、无可选项，非平台等例外；按允许扣除政府和运送两项的最低展示，未据旧规推定旧时其余义务
theorem priceStages (base extra pass tax ship : Nat) :
    (minimumDisplay base extra pass = base ↔ extra=0 ∧ pass=0) ∧
    (finalDisplay base extra pass tax ship = minimumDisplay base extra pass ↔ tax=0 ∧ ship=0) := by
  unfold finalDisplay minimumDisplay
  omega

abbrev autoCredit (paragraph : Nat) :=
  (1 ≤ paragraph ∧ paragraph ≤ 4) ∨ paragraph=6
abbrev falseMandate (claimRequired actuallyRequired : Bool) :=
  claimRequired=true ∧ actuallyRequired=false

--@ 16719 16717 | 车商遵守指定旧规则带来的视为合规只含38.04第一至四项及第六项，虚称法律强制收费的第五项不在内 | 已符合5.02至5.04的合格主体，只检验替代效力所列范围，并未断言旧规则容许虚假陈述
theorem omittedFifth (i : Nat) (h : 1 ≤ i) (k : i ≤ 6) :
    (¬autoCredit i ↔ i=5) ∧ falseMandate true false ∧ ¬falseMandate true true := by
  unfold autoCredit falseMandate
  simp
  omega


/- XII. Competition, class remedies and fair trade. -/
abbrev localActivity (inMA impactMA incidentalOutside federalCase : Bool) :=
  inMA=true ∧ impactMA=true ∧ incidentalOutside=true ∧ federalCase=false
abbrev proponentBurden (outside total : Nat) :=
  0 < total ∧ total ≤ 10*outside
abbrev exemption (federal onlyNoNexus regulated authorized : Bool) :=
  (federal=true ∧ onlyNoNexus=false) ∨ regulated=true ∨ authorized=true

--@ 30330 30359 30423 | 新英格兰以外州际交易占总收入恰一成改变管辖举证责任，未直接否定地域门槛；仅因跨州联系不足也不属联邦豁免分支 | 六州范围按§2，行为及竞争影响主要在麻州、域外仅附随，未有联邦正式主张；监管和明文授权逐行为认定
theorem burdenShift (n : Nat) (hn : 0 < n) :
    proponentBurden n (10*n) ∧ ¬proponentBurden n (10*n+1) ∧
    localActivity true true true false ∧ ¬localActivity true true true true ∧
    ¬exemption true true false false ∧ exemption true true true false ∧ exemption false false false true := by
  simp [proponentBurden, localActivity, exemption]
  omega

abbrev trade (direct substantial realEstate : Bool) :=
  direct=true ∧ substantial=true ∧ realEstate=false
abbrev restraint (agreement unreasonable : Bool) :=
  agreement=true ∧ unreasonable=true
abbrev monopoly (completed attempted concerted : Bool) :=
  completed=true ∨ attempted=true ∨ concerted=true
abbrev exclusive (condition lessens tendsMonopoly : Bool) :=
  condition=true ∧ (lessens=true ∨ tendsMonopoly=true)

--@ 30285 30330 30367 30388 30403 | 直接实质影响仍排除不动产转让使用；限制交易合意、垄断未遂、附排他条件并可能趋向垄断分支不同 | §§1、2、4至6，取不合理限制已依法评价、未遂要素已足、州内使用商品折扣，§§3、7另核，不从市场份额推断
theorem tradeElements :
    trade true true false ∧ ¬trade true true true ∧ ¬restraint false true ∧
    restraint true true ∧ monopoly false true false ∧ ¬monopoly false false false ∧
    exclusive true false true ∧ ¬exclusive true false false ∧ ¬exclusive false true true := by decide

abbrev penalCase (four five knowing specific : Bool) :=
  (four=true ∨ five=true) ∧ knowing=true ∧ specific=true
abbrev civilFine (four five six complaint : Bool) :=
  (four=true ∨ five=true ∨ six=true) ∧ complaint=false
abbrev parents (four resident propertyLoss : Bool) :=
  four=true ∧ resident=true ∧ propertyLoss=true

--@ 30286 30446 | 单独违反第六条能落入民事罚入口却不在第十条罪名内，已提刑事控告又阻断第九条民罚，不由此消灭第四条居民财产损害代表诉 | 同一事项，无帮助行为，知情且有专门伤害意图为独立刑事要件，居民为自然人；仅限各项法定权限
theorem penaltyChannels :
    civilFine false false true false ∧ ¬penalCase false false true true ∧
    penalCase false true true true ∧ ¬penalCase false true true false ∧
    ¬civilFine true false false true ∧ parents true true true ∧ ¬parents false true true := by decide

abbrev decreeEvidence (finalViolation estoppel consent incompleteSettlement : Bool) :=
  finalViolation=true ∧ estoppel=true ∧ consent=false ∧ incompleteSettlement=false
abbrev decreeFiled (accepted filed : Bool) := accepted=true ∧ filed=true

--@ 30446 30297 | 同意裁判向高等法院备案后可为终局裁判，却不因终局性在他人后诉中成为§11初步证据 | 原检察长案件、同被告和同争点，固定诉讼类型，未推断裁判其他效力
theorem finalButNoInference :
    decreeFiled true true ∧ ¬decreeFiled true false ∧
    ¬decreeEvidence true true true false ∧ decreeEvidence true true false false ∧
    ¬decreeEvidence true false false false ∧ ¬decreeEvidence true true false true := by decide

abbrev statutoryStay (filed samePersons sameDefendant sharesMatter : Bool) :=
  filed=true ∧ samePersons=true ∧ sameDefendant=true ∧ sharesMatter=true
abbrev survives14A (affects93A explicitlyIn93A : Bool) :=
  affects93A=false ∨ explicitlyIn93A=true

--@ 30446 30303 30306 | §9居民代表之诉触发§12中止文字；若把对93A程序中止也当§14A所称影响，缺93A明示时得到不同筛选结果 | 仅比较两种解释输入，固定同被告同居民及部分事项重合，非判例结论，不声称已查无明示或有未决法冲突
theorem stayReading (explicit : Bool) :
    statutoryStay true true true true ∧ ¬statutoryStay true true false true ∧
    survives14A false explicit ∧
    (statutoryStay true true true true ∧ ¬survives14A true explicit ↔ explicit=false) := by
  cases explicit <;> decide

abbrev suspendedWindow (start finish action : Nat) :=
  action < 48 ∨ (start ≤ action ∧ action < finish+12)

--@ 30304 | 四年原期间与州案待决加一年期间取并集，不能机械把全部中止月数加到四年末尾 | 同一事项私诉，以月表示自起算时的同日，州案在原时效内第十二月起，分别在第36或60月结，不处理端点与其他时效
theorem notAdditive :
    suspendedWindow 12 36 47 ∧ ¬suspendedWindow 12 36 60 ∧
    60 < (48+(36-12)+12 : Nat) ∧ suspendedWindow 12 60 65 ∧ ¬suspendedWindow 12 60 73 := by
  decide

abbrev investigation (reason beforeSuit written : Bool) (designatedInWriting : Bool) :=
  designatedInWriting=true ∧ reason=true ∧ beforeSuit=true ∧ written=true
abbrev antitrustShare (enforcementOfficial writtenAgreement : Bool) :=
  enforcementOfficial=true ∧ writtenAgreement=true

--@ 30435 30330 | 获书面指定者代发民事调查要求另取合理根据、诉前及书面；向其他反垄断执法官员披露另须事前书面守限协议 | §8限已依法送达且其他格式齐备，官员为联邦或州适格者；不由披露许可推断刑事控方可用
theorem demandAndShare :
    investigation true true true true ∧ ¬investigation true true true false ∧
    ¬investigation true false true true ∧
    ¬investigation true true false true ∧ antitrustShare true true ∧
    ¬antitrustShare true false ∧ ¬antitrustShare false true := by decide

-- Costs in cents, calculations kept in hundredths of a cent.
abbrev comparePrice (retail : Bool) (invoice replacement salesTax price : Nat) :=
  100 * price < (if retail then 106 else 102) * min invoice replacement + 100 * salesTax
abbrev lossException (isolated usual clearance advertised : Bool) :=
  (isolated=true ∧ usual=false) ∨ (clearance=true ∧ advertised=true)
abbrev enjoinLoss (under intent exception complaint : Bool) :=
  under=true ∧ intent=true ∧ exception=false ∧ complaint=true

--@ 30308 30309 | 无运费、折扣、转运及较低成本证明时，零售与批发成本线相差四个百分点，未计入的税另加，低于而非等于才入价格分支 | 同一商品近三十日真实成本，按销售性质分别假定，分为单位避免舍入，仅属价格及初步证据不等于意图终局成立
theorem markups (p : Nat) :
    (comparePrice true 12000 10000 500 p ∧ ¬comparePrice false 12000 10000 500 p ↔
      10700 ≤ p ∧ p < 11100) := by
  simp [comparePrice]
  omega

--@ 30309 30310 30311 | 低于成本仍要分开认定伤害竞争者等意图与法定例外；孤立但属通常经营并不合孤立例外，真实明示清仓另可排除 | §14G(a)(b)只看所列两路，§14H任何人可请求高院制止，不断言必获禁令
theorem lossLeadership :
    ¬lossException true true false false ∧ lossException true false false false ∧
    lossException false true true true ∧ ¬enjoinLoss true false false true ∧
    ¬enjoinLoss true true true true ∧ enjoinLoss true true false true := by decide

abbrev salesActWins (chapter64C invalidHere : Bool) :=
  chapter64C=false ∧ invalidHere=false
abbrev invalidHereOnly (sameProvision sameApplication : Bool) :=
  sameProvision=true ∧ sameApplication=true

--@ 30312 30313 | 在具体适用被裁无效的范围外，仍有效的销售法条款与州法正面冲突时第64C章是明文优先例外 | 固定存在直接抵触，仅模拟§14J个别适用无效，不涉及整体失效、联邦法或宪法
theorem separateConflicts :
    invalidHereOnly true true ∧ ¬invalidHereOnly true false ∧
    ¬invalidHereOnly false true ∧ salesActWins false false ∧
    ¬salesActWins true false ∧ ¬salesActWins false true := by decide

/- XIII. Trade secrets. The enacted transition provision is a separate
source, St. 2018 c. 228 §70, outside the general-law denominator. -/
abbrev afterReform (firstDate : Nat) := 20181001 ≤ firstDate
abbrev inLimit (actual constructive filed : Nat) :=
  min actual constructive ≤ filed ∧ filed < min actual constructive + 36

--@ 30376 | 持续使用构成单一请求，三年从实际发现或应发现的较早时钟计；持续侵占跨改革日仍看起始行为 | 2018年第228章§70，连续使用同一侵占，年月日码和起始后月份分列，避开三周年当日
theorem continuingClaim :
    ¬afterReform 20180930 ∧ afterReform 20181001 ∧
    inLimit 24 6 41 ∧ ¬inLimit 24 6 43 ∧ inLimit 24 24 43 := by decide

abbrev protectable (specifiable advantage notKnown notAscertainable reasonable : Bool) :=
  specifiable=true ∧ advantage=true ∧ notKnown=true ∧ notAscertainable=true ∧ reasonable=true
abbrev injunctionGate (secret actual threatened : Bool) :=
  secret=true ∧ (actual=true ∨ threatened=true)

--@ 30371 30372 | 侵占威胁可以进入禁令考量，仍须信息可特定、具秘密利益且有合理保护，公开易查不因有威胁而补足 | 已属改革后适用，经济优势含潜在，其他衡平因素与裁量另核，未判必须发令
theorem threatenedSecret :
    protectable true true true true true ∧ ¬protectable true true true false true ∧
    ¬protectable true true true true false ∧ injunctionGate true false true ∧
    ¬injunctionGate false true true := by decide

abbrev secretBase (loss gain duplicate : Nat) := loss + (gain-duplicate)
abbrev exemplaryCap (base : Nat) (willful malicious : Bool) :=
  if willful && malicious then 2*base else 0
abbrev feesGround (badClaim badMotion willful malicious : Bool) :=
  badClaim=true ∨ badMotion=true ∨ (willful=true ∧ malicious=true)

--@ 30373 30374 | 实损与不当得利不得重复计入，全部重叠时故意且恶意的示范性损害上界仅为实损两倍；恶意提诉可另支持胜方费用 | §42B实际损失路径，排除替代许可费与不公抗辩，§42C费用另酌定，额外赔偿和总额区分
theorem noDoubleCounting (loss gain : Nat) (h : gain ≤ loss) :
    secretBase loss gain gain = loss ∧ exemplaryCap (secretBase loss gain gain) true true = 2*loss ∧
    exemplaryCap loss true false = 0 ∧ feesGround true false false false ∧
    ¬feesGround false false true false ∧ secretBase loss gain 0 ≤ 2*loss := by
  simp [secretBase, exemplaryCap, feesGround]
  omega

abbrev discovery (nature basis delineated : Bool) (identified start : Nat) :=
  nature=true ∧ basis=true ∧ delineated=true ∧ identified < start
abbrev supersedes (civil conflict based contract submission : Bool) :=
  civil=true ∧ conflict=true ∧ based=true ∧ contract=false ∧ submission=false

--@ 30375 | 诉状说明秘密性质与保护根据不能替代开示前足以界定范围并准备抗辩的特定化 | 事件序号，适用§42至42G诉，初始诉状可同时已足够，不要求另交重复文书
theorem identifyBefore :
    discovery true true true 1 2 ∧ ¬discovery true true false 1 2 ∧
    ¬discovery true true true 2 2 ∧ ¬discovery true false true 1 2 := by decide

--@ 30377 | 抵触的州民事侵占救济原则上被取代，合同、对政府提交材料或刑事路径保留 | 仅判断救济类型，合同经济利益保密主张仍按§42及合同背景审查，未推定有效
theorem contractCarveout :
    supersedes true true true false false ∧ ¬supersedes true true true true false ∧
    ¬supersedes true true true false true ∧ ¬supersedes false true true false false ∧
    ¬supersedes true true false false false := by decide


/- XIV. Disability-related consumer transactions. This is an analysis
of the state text. Exclude federally regulated over-the-counter sales. -/
abbrev repairAttempts (timely unresolved : Bool) (visits downtime : Nat) :=
  timely=true ∧ ((4 ≤ visits ∧ unresolved=true) ∨ 30 ≤ downtime)
abbrev replacementGate (timely unresolved : Bool) (visits downtime : Nat) :=
  repairAttempts timely unresolved visits downtime ∧ unresolved=true

--@ 30294 | 定制轮椅四次维修同一缺陷仍在与累计停用三十天为两路；即使停用满限，已修复仍不进入后续更换退款 | §107(A)(C)新轮椅质保内且交付一年内较早为限，累计天数仅因合格不符，排除滥用争议，申请交还程序另核
theorem twoRepairs (v d : Nat) :
    (replacementGate true true v d ↔ 4 ≤ v ∨ 30 ≤ d) ∧
    repairAttempts true false 1 30 ∧ ¬replacementGate true false 1 30 ∧
    ¬replacementGate false true 4 30 ∧ replacementGate true true 4 2 ∧
    replacementGate true true 1 30 := by
  simp [replacementGate, repairAttempts]

abbrev mistakenRepair (v d : Nat) := 4 ≤ v ∧ 30 ≤ d

--@ 30294 | 未修好且时限均满足下，误将两种合理维修标准合取的漏判域恰为仅达其一，三次累计三十日为具体反例 | 反事实审核器，未发现真实误码。次数为同一受保问题，停用可不连续
theorem missedRepairs (v d : Nat) :
    (replacementGate true true v d ∧ ¬mistakenRepair v d ↔
      (4 ≤ v ∧ d < 30) ∨ (v < 4 ∧ 30 ≤ d)) ∧
    replacementGate true true 3 30 ∧ ¬mistakenRepair 3 30 := by
  simp [replacementGate, repairAttempts, mistakenRepair]
  omega

abbrev useDeduction (base days deducted : Nat) := 1825*deducted ≤ base*days
abbrev provideBy (offered provided : Nat) :=
  offered ≤ provided ∧ provided ≤ offered+30

--@ 30294 | 购价九千一百二十五、向经销者首次报告前持有二十天，合理使用扣除最多一百；三十天提供替代品或退款另从提出交还算 | §107(C)(2)(b)(3)非租赁消费者，已选退款且合要件，美元整数、仅上限，交还要约在第六十天
theorem reportAndReturn (n : Nat) :
    (useDeduction 9125 20 n ↔ n ≤ 100) ∧
    provideBy 60 90 ∧ ¬provideBy 60 91 ∧ ¬provideBy 20 90 := by
  unfold useDeduction provideBy
  omega

abbrev saleAid (excludedPart wholesale possession : Bool) :=
  excludedPart=false ∧ wholesale=false ∧ possession=true
abbrev aidGate (age : Nat) (clearance evaluation qualifyingWaiver : Bool) :=
  (clearance=true ∨ (18 ≤ age ∧ qualifyingWaiver=true)) ∧
  (age < 18 → evaluation=true)

--@ 30425 30426 | 非批发处方助听器的出借也可算销售，未成年人不能以信念豁免替代医疗许可，且须另有听力评估 | §71及§72，文书均近六个月有效，依法适用州限制的交易，排除联邦非处方类别，纯电池等除外
theorem minorHearingAid :
    saleAid false false true ∧ ¬saleAid true false true ∧ ¬saleAid false true true ∧
    ¬aidGate 17 false true true ∧ ¬aidGate 17 true false true ∧
    aidGate 17 true true false ∧ aidGate 18 false false true := by decide

abbrev audiologistSale (fees estimate otherSource : Bool) :=
  fees=true ∧ estimate=true ∧ otherSource=true
abbrev aidReceipt (points : Nat) (clearanceCopy testCopy : Bool) :=
  10 ≤ points ∧ clearanceCopy=true ∧ testCopy=true
abbrev aidConsequences (violation inSale : Bool) : Bool × Bool :=
  (violation && inSale, violation)

--@ 30427 30428 30429 | 听力师向先前评估的未成年顾客出售，列费用和估价不能替代告知另购权，收据两附件亦须齐；销售过程中违反与一般93A定性分开 | §73至75，处方销售，其他售前条款、收据字段和文书已适格；交易后违规不由本项推出买卖无效
theorem missingChoice :
    ¬audiologistSale true true false ∧ audiologistSale true true true ∧
    ¬aidReceipt 10 true false ∧ ¬aidReceipt 9 true true ∧ aidReceipt 10 true true ∧
    aidConsequences true true = (true,true) ∧ aidConsequences true false = (false,true) := by decide

abbrev rescinded (ready occupied extension : Bool) :=
  ready=true ∧ occupied=false ∧ extension=false
abbrev automatic (ready priorRescission extension : Bool) :=
  ready=false ∧ priorRescission=false ∧ extension=false

--@ 30430 | 持续照护约定日未入住、无延期且未先撤销时，房间是否可交付恰区分视同撤销与自动取消，合同内合格费用方向相反 | §76(c)有效适用且本人健在，仅付一万元合格入门费，无特支成本，两类费用均有约定且合理达1%
theorem occupancyDay (ready : Bool) :
    (rescinded ready false false ↔ ¬automatic ready false false) ∧
    ¬rescinded true false true ∧ ¬automatic false false true ∧
    ¬automatic false true false ∧ (10000-100 : Nat)=9900 ∧ (10000+100 : Nat)=10100 := by
  cases ready <;> decide

/- XV. Commercial communications and payment. -/
abbrev shareAd (president : Bool) (directors votes age : Nat) :=
  president=true ∧ directors < 2*votes ∧ age ≤ 60
abbrev falseFiling (officer director signed knowing : Bool) :=
  (officer=true ∨ director=true) ∧ signed=true ∧ knowing=true
abbrev offerShares (knowsFalse knowsInconsistent : Bool) :=
  knowsFalse=true ∨ knowsInconsistent=true
abbrev exchangeFiling (officer falseKnown : Bool) := officer=true ∧ falseKnown=true

--@ 30323 30324 | 矿业股份收益广告的事先宣誓备案须总裁及董事过半，正好半数不足；明知签署虚假备案另按身份判断 | 假设广告人、内容和文书格式适格，授权主体实际先于广告备案，六十日内；§16另固定声明确属虚假
theorem directorMajority :
    shareAd true 6 4 59 ∧ ¬shareAd true 6 3 59 ∧ ¬shareAd false 6 4 59 ∧
    ¬shareAd true 6 4 61 ∧ falseFiling false true true true ∧ ¬falseFiling true true true false := by decide

--@ 30325 30326 | 列举售股主体明知广告与备案不一致即可触及要约款，向交易所申请中的明知虚述条款则限公司职员 | 取§17列名经纪人仅要约，公司职员指officer，不将经纪身份视同该职务
theorem stockContexts :
    offerShares false true ∧ offerShares true false ∧ ¬offerShares false false ∧
    ¬exchangeFiling false true ∧ exchangeFiling true true := by decide

abbrev carrierExempt (rolling station visible : Bool) :=
  rolling=true ∨ (station=true ∧ visible=false)
abbrev permitLead (notice grant : Nat) := notice+30 ≤ grant
abbrev deviceBar (violates onPremiseOnly lawful historical : Bool) :=
  violates=true ∧ ¬(onPremiseOnly=true ∧ lawful=true) ∧ historical=false

--@ 30357 30360 30363 | 公路可见的车站招牌与车辆上的招牌在运输例外上不同；适用临时许可仍要提前三十日通知，合法纯本址业务标另核 | 固定公共承运人、如需许可且向所在市镇已书面告知地点，§30排除历史土地例外，不认定机关改组后实际签发者
theorem visibleStation :
    carrierExempt true false true ∧ ¬carrierExempt false true true ∧ carrierExempt false true false ∧
    permitLead 10 40 ∧ ¬permitLead 10 39 ∧ ¬deviceBar true true true false ∧ deviceBar true false true false := by decide

abbrev nuisance (unauthorized ruleBreach : Bool) :=
  unauthorized=true ∨ ruleBreach=true
abbrev removalCourt (qualifiedPetition ruleBreach : Bool) :=
  qualifiedPetition=true ∧ ruleBreach=true
abbrev secondFine (convicted stillIllegal : Bool) (days : Nat) :=
  convicted=true ∧ stillIllegal=true ∧ 20 ≤ days

--@ 30361 30362 30364 | 当代违规维持广告牌构成法列妨害，适格请求可进衡平管辖，无须把定罪后违法维持二十天的加重罚金条件移作移除前提 | 委员会规则违反且§32不排除，§31限法列法院，§33第二档五百元仅上限
theorem beforeConviction :
    nuisance false true ∧ nuisance true false ∧ removalCourt true true ∧
    ¬removalCourt false true ∧ ¬secondFine false true 30 ∧
    ¬secondFine true true 19 ∧ secondFine true true 20 := by decide

abbrev solicit (habit stranger tries permit newspaper : Bool) :=
  habit=true ∧ stranger=true ∧ tries=true ∧ permit=false ∧ newspaper=false

--@ 30368 | 在公共人行道惯常招徕生人购买商品未成交也可能入文，熟人、合法许可范围和售报例外分别排除 | 只验成文构成，不判断言论自由限制可否执行；许可输入含法列持牌商贩
theorem sidewalkText :
    solicit true true true false false ∧ ¬solicit true false true false false ∧
    ¬solicit true true true true false ∧ ¬solicit true true true false true ∧
    ¬solicit false true true false false := by decide

abbrev checkNotice (ordinary certified english spanish : Bool) (pt : Nat) :=
  ordinary=true ∧ certified=true ∧ english=true ∧ spanish=true ∧ 10≤pt
abbrev extraCheck (face total : Nat) :=
  face+100 ≤ total ∧ total ≤ face+500

--@ 30369 | 余额不足退票催付要求普通和认证回执两路、双语至少十号；三十日未付追加额为一百至五百，不能把总额封顶五百 | 法定格式且收件日与通知日一致，给定已过三十日未清偿，金额美元，不处理刑罚
theorem dishonorExtras (f : Nat) :
    checkNotice true true true true 10 ∧ ¬checkNotice false true true true 10 ∧
    ¬checkNotice true true true false 10 ∧ ¬checkNotice true true true true 9 ∧
    extraCheck f (f+100) ∧ extraCheck f (f+500) ∧ ¬extraCheck f (f+501) := by
  unfold checkNotice extraCheck
  simp


/- XVI. Explicit witnesses. -/
abbrev oneRollingWeek (first second third : Nat) :=
  first < second ∧ second < third ∧ third ≤ first+6

--@ 16768 16769 | 第一周两次、次周一次可全部落在同一七日窗，从而被仅看自然周且按个人分账的校验器同时漏掉 | 七个连续自然日为一窗，第一周第1至7日，固定同人同债个人电话、同一债权人两雇员，均为主动且接通
theorem calendarBuckets :
    ∃ a b c : Nat, 1 ≤ a ∧ b ≤ 7 ∧ 8 ≤ c ∧ c ≤ 14 ∧ oneRollingWeek a b c ∧
      individualCaps 2 1 ∧ ¬jointCalls 2 1 := by
  exact ⟨6,7,8,by decide⟩

--@ 30438 | 即使住宅和工作地都已迁移，也可仅满足强制告知中的工作地距离分支 | 唯一俱乐部，迁后两地距离分别在边界内外，反例只检验迁移文字
theorem bothMoved :
    ∃ h w : Nat, h+1=w ∧ formMove true true h w ∧ ¬paragraphMove true h := by
  exact ⟨25,26,by decide⟩

--@ 8047 30408 | 通知两工作日才收悉，按寄发后第六工作日即撤销会少一天 | 固定重大虚述，允许撤销，按州规收到起五工作日，其他理由及通知事项齐备
theorem oneDayShort :
    ∃ r m : Nat, r=2 ∧ m=6 ∧ causeRemoval 0 0 m ∧ ¬causeRemoval 0 r m ∧
      causeRemoval 0 r (m+1) := by
  exact ⟨2,6,by decide⟩

end MA.Rights54
#print axioms MA.Rights54.sealedIntersection
#print axioms MA.Rights54.neitherExceptionTransfers
#print axioms MA.Rights54.separateClocks
#print axioms MA.Rights54.paidRoute
#print axioms MA.Rights54.noticeAndLiability
#print axioms MA.Rights54.housingPermission
#print axioms MA.Rights54.affiliateCutoff
#print axioms MA.Rights54.custodyException
#print axioms MA.Rights54.supportDirection
#print axioms MA.Rights54.twoRequests
#print axioms MA.Rights54.contentStillBlocked
#print axioms MA.Rights54.flaggedButLate
#print axioms MA.Rights54.sameOrigin
#print axioms MA.Rights54.twoFiveDayRules
#print axioms MA.Rights54.deleteFirst
#print axioms MA.Rights54.whoLearns
#print axioms MA.Rights54.deliveryAndCap
#print axioms MA.Rights54.receiptNotDecision
#print axioms MA.Rights54.tortVsStatute
#print axioms MA.Rights54.doubleMateriality
#print axioms MA.Rights54.enhancementAttempt
#print axioms MA.Rights54.listedData
#print axioms MA.Rights54.webAndPerson
#print axioms MA.Rights54.liftVsRemove
#print axioms MA.Rights54.mailLag
#print axioms MA.Rights54.doubleMail
#print axioms MA.Rights54.replaceLost
#print axioms MA.Rights54.separateProduct
#print axioms MA.Rights54.missedInsertion
#print axioms MA.Rights54.attorneyNotice
#print axioms MA.Rights54.marginals
#print axioms MA.Rights54.missedPairs
#print axioms MA.Rights54.predictiveDialer
#print axioms MA.Rights54.officeSearch
#print axioms MA.Rights54.localOverride
#print axioms MA.Rights54.independentNotices
#print axioms MA.Rights54.distinctCapacity
#print axioms MA.Rights54.moveOffice
#print axioms MA.Rights54.oppositeLimits
#print axioms MA.Rights54.recordKinds
#print axioms MA.Rights54.dailyExposure
#print axioms MA.Rights54.noDefaultApproval
#print axioms MA.Rights54.enforcementTracks
#print axioms MA.Rights54.courtAndOrder
#print axioms MA.Rights54.retailerFile
#print axioms MA.Rights54.complaintList
#print axioms MA.Rights54.futureCopies
#print axioms MA.Rights54.familyWithoutPresumption
#print axioms MA.Rights54.partialCause
#print axioms MA.Rights54.listRemedies
#print axioms MA.Rights54.electronicZip
#print axioms MA.Rights54.raceAlways
#print axioms MA.Rights54.videoEnd
#print axioms MA.Rights54.roomDevice
#print axioms MA.Rights54.differentPrivateData
#print axioms MA.Rights54.logDisclosure
#print axioms MA.Rights54.advanceConditions
#print axioms MA.Rights54.beforeEither
#print axioms MA.Rights54.copiesAndDays
#print axioms MA.Rights54.leaseRestoration
#print axioms MA.Rights54.adLayers
#print axioms MA.Rights54.lessorCutoff
#print axioms MA.Rights54.quarterClamp
#print axioms MA.Rights54.clubTiers
#print axioms MA.Rights54.staffedHours
#print axioms MA.Rights54.moveDifference
#print axioms MA.Rights54.assigneeDuty
#print axioms MA.Rights54.waiverAndInjury
#print axioms MA.Rights54.bondEnforcement
#print axioms MA.Rights54.returnedOrGift
#print axioms MA.Rights54.originalBill
#print axioms MA.Rights54.tributeAd
#print axioms MA.Rights54.camping
#print axioms MA.Rights54.agentCommission
#print axioms MA.Rights54.markChanges
#print axioms MA.Rights54.dryerTolerance
#print axioms MA.Rights54.titleEvidence
#print axioms MA.Rights54.newOwner
#print axioms MA.Rights54.stigmaDisclosure
#print axioms MA.Rights54.authorizationProof
#print axioms MA.Rights54.statementDate
#print axioms MA.Rights54.fullChallenge
#print axioms MA.Rights54.refundPartition
#print axioms MA.Rights54.actionsAndCustomers
#print axioms MA.Rights54.quarterCent
#print axioms MA.Rights54.maximumBond
#print axioms MA.Rights54.replacementLimit
#print axioms MA.Rights54.noticeRetailers
#print axioms MA.Rights54.priorSales
#print axioms MA.Rights54.salvage
#print axioms MA.Rights54.recruitOnly
#print axioms MA.Rights54.typography
#print axioms MA.Rights54.lastRun
#print axioms MA.Rights54.prizeHistory
#print axioms MA.Rights54.rainCheck
#print axioms MA.Rights54.financing
#print axioms MA.Rights54.fourMonths
#print axioms MA.Rights54.returnsAd
#print axioms MA.Rights54.targetedScope
#print axioms MA.Rights54.priceStages
#print axioms MA.Rights54.omittedFifth
#print axioms MA.Rights54.burdenShift
#print axioms MA.Rights54.tradeElements
#print axioms MA.Rights54.penaltyChannels
#print axioms MA.Rights54.finalButNoInference
#print axioms MA.Rights54.stayReading
#print axioms MA.Rights54.notAdditive
#print axioms MA.Rights54.demandAndShare
#print axioms MA.Rights54.markups
#print axioms MA.Rights54.lossLeadership
#print axioms MA.Rights54.separateConflicts
#print axioms MA.Rights54.continuingClaim
#print axioms MA.Rights54.threatenedSecret
#print axioms MA.Rights54.noDoubleCounting
#print axioms MA.Rights54.identifyBefore
#print axioms MA.Rights54.contractCarveout
#print axioms MA.Rights54.twoRepairs
#print axioms MA.Rights54.missedRepairs
#print axioms MA.Rights54.reportAndReturn
#print axioms MA.Rights54.minorHearingAid
#print axioms MA.Rights54.missingChoice
#print axioms MA.Rights54.occupancyDay
#print axioms MA.Rights54.directorMajority
#print axioms MA.Rights54.stockContexts
#print axioms MA.Rights54.visibleStation
#print axioms MA.Rights54.beforeConviction
#print axioms MA.Rights54.sidewalkText
#print axioms MA.Rights54.dishonorExtras
#print axioms MA.Rights54.calendarBuckets
#print axioms MA.Rights54.bothMoved
#print axioms MA.Rights54.oneDayShort
