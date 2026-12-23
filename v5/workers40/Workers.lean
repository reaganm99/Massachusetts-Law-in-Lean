import Std
namespace MA.Workers40

/- Conditions are local to the indicated subsection, not final awards.
   All amounts are nonnegative; scaling keeps statutory fractions exact. -/
def payableDays (days : Nat) := if days < 21 then days - 5 else days
--@ 35701 | 连续失能第20日至第21日给付天数增加六天，其他日增量至多一 | §34或35且期间无工资，无其他例外，计算等待期不决定实际周数
theorem backpayJump (d : Nat) :
    payableDays (d+1) - payableDays d = if d = 20 then 6 else if d < 5 then 0 else 1 := by
  unfold payableDays; repeat' first | omega | split

--@ 35701 | 通过至少五日的持续门槛仍无可付日的唯一情形为恰好五日 | 仅失能等待期，未进入其他款项的等待规则
theorem fiveNotSix (d : Nat) : (5 ≤ d ∧ payableDays d = 0) ↔ d = 5 := by
  unfold payableDays; split <;> omega

def divisor (lost : Nat) := if lost > 2 then 52-lost else 52
--@ 35639 | 受伤前十二个月整周损失从两周至三周时周均收入分母从52跳至49 | 正常可计算，损失周数少于52，不用可比人或特殊职业分支
theorem wageDivisorJump (lost : Nat) (h : lost < 51) :
    divisor lost - divisor (lost+1) = if lost = 2 then 3 else if lost < 2 then 0 else 1 := by
  unfold divisor; repeat' first | omega | split

/-- Temporary total benefit scaled by five. Apply the low-wage exception to
    pre-injury pay itself, as written in the fixed §34 text. -/
def total5 (w state : Nat) := if 5*w < state then 5*w else min (3*w) (5*state)
def permanent15 (w state : Nat) := max (3*state) (min (10*w) (15*state))

--@ 35639 35715 | 依快照文字周薪低于州均五分之一时全额，达到该界点切回六成，故总额可能下降 | §34孤立公式，州均1000，比较199与200，不裁断实际执行中的最低额
theorem literalDiscontinuity :
    total5 199 1000 = 995 ∧ total5 200 1000 = 600 ∧ total5 200 1000 < total5 199 1000 := by decide

--@ 35639 35715 35716 | 同工资参数下永久全残周额不低于临时全残，且两者相等恰在临时给付达到州最高额时 | 固定州均周薪为正，§34A在先行给付后，无生活费调整及其他抵扣
theorem permanentDominates (w s : Nat) (hs : s > 0) :
    3*total5 w s ≤ permanent15 w s ∧
    (3*total5 w s = permanent15 w s ↔ 5*s ≤ 3*w) := by
  unfold permanent15 total5; split <;> omega

def loss20 (w capable state : Nat) := min (12*(w-capable)) (3*total5 w state)
def capacity (actual oldJob suitable general : Nat) := max (max actual oldJob) (max suitable general)
--@ 35718 35715 | 一般未封顶全残工资段中，部分失能上限起作用恰在剩余能力不超过伤前工资四分之一时 | 以同单位比较，等于视为触顶，不计保险人另行选择的合并限制
theorem partialPlateau (w able state : Nat) (hw : 0 < w) (hl : state ≤ 5*w) (hu : 3*w ≤ 5*state) :
    loss20 w able state = 9*w ↔ 4*able ≤ w := by unfold loss20 total5; split <;> omega

--@ 35722 35718 | 按四类能力最高值计算的部分失能周额不超过只看实际工资所得额 | 岗位须已可得且可履行，不合条件记零，§8程序已履行，无可选二次限额
theorem earningBounds (w state actual old alt other : Nat) :
    loss20 w (capacity actual old alt other) state ≤ loss20 w actual state := by
  unfold loss20 capacity; omega

--@ 35722 35718 35715 | 实赚200另有可履行旧岗800时，伤前1000的部分失能给付由误算450变为120 | 可履行性及可得性已认定，州均1000，二十倍金额，不以复健参与推低给付
theorem availableWork :
    loss20 1000 (capacity 200 800 0 0) 1000 = 2400 ∧
    loss20 1000 200 1000 = 9000 := by decide

def weekLimits (full partWeeks : Nat) (extended : Bool) :=
  full ≤ 156 ∧ partWeeks ≤ (if extended then 520 else 260) ∧
  full + partWeeks ≤ (if extended then 520 else 364)

--@ 35715 35718 | 普通案件全残累计超过104周后，实可用部分失能总周数开始低于260周 | §34和§35，不超过156周，无特定永久损失扩展
theorem crossover (full : Nat) (hf : full ≤ 156) :
    (weekLimits full 260 false ↔ full ≤ 104) ∧
    (∀ p, weekLimits full p false ↔ p ≤ min 260 (364-full)) := by
  simp [weekLimits]; constructor
  · omega
  · intro p; omega

--@ 35715 35718 | 具备延长认定且适用520周时合计限制吸收部分失能单项限制 | 假定保险人同意或法官认定法定事实并实际延长，不含永久全残
theorem extendedRoom (full p : Nat) (hf : full ≤ 156) :
    weekLimits full p true ↔ p ≤ 520-full := by
  simp [weekLimits]; omega

--@ 35715 35718 | 临时全残与部分失能各自未超上限仍可能多报52周 | 全残156周与部分260周，普通合计364周
theorem cannotStack : ¬ weekLimits 156 260 false ∧ weekLimits 156 208 false ∧ 156+260-364=52 := by
  simp [weekLimits]

def listedLoss (letter percent : Nat) : Prop :=
  (letter = 1 ∨ letter = 2 ∨ (5 ≤ letter ∧ letter ≤ 8)) ∧ 75 ≤ percent
--@ 35718 35725 | §36列有双耳听力损失独立补偿，仍不落入§35延长所列永久功能类别 | 按a至h编码，只有听力损失，排除其他延长期事由，符合§36生存要求
theorem hearingOmitted (s : Nat) (h : 0 < s) :
    2*(29*s) < 77*s ∧ ¬listedLoss 4 100 ∧ listedLoss 5 75 := by
  unfold listedLoss; omega

def dependExtra (base wage people : Nat) := min (6*people) (min (150-base) (wage-base))
--@ 35719 | 每人六美元全额附加的双重余量条件 | 周基础额不高于伤前平均周薪及150美元，按基础额加附加额理解合计限制，不扣减基础额
theorem wholeSupplement (b w n : Nat) (h : b ≤ 150) (k : b ≤ w) :
    dependExtra b w n = 6*n ↔ b+6*n ≤ min 150 w := by unfold dependExtra; omega

--@ 35719 35715 | 临时全残周额达到150美元后增加受扶养人数也不再增加附加额 | 五倍金额可精确还原整美元，基础额本身保留，扶养身份外判
theorem noSupplement (b w s count : Nat) (hb : total5 w s = 5*b) (h : 750 ≤ total5 w s) :
    dependExtra b w count = 0 := by unfold dependExtra; omega

--@ 35727 35718 | 同期失业金抵扣部分失能额后仍有正余额取决于损失与假设全残两重上限 | 同期未预付、失业金乘20，不含另行限额，区别于全残禁付
theorem partialOffset (w s able u : Nat) :
    0 < loss20 w able s - 20*u ↔ 20*u < 12*(w-able) ∧ 20*u < 3*total5 w s := by
  unfold loss20; omega


def employeePenalty (d : Nat) := if d ≤ 14 then 0 else 200
def fundPenalty (d : Nat) := if d ≤ 60 then 0 else if d ≤ 90 then 2000 else 10000
def orderPenalty (d : Nat) :=
  if d ≤ 14 then 0 else if d ≤ 45 then 200 else if d ≤ 60 then 1000 else if d ≤ 90 then 2500 else 10000
--@ 35800 | 最早收到雇主首报或书面初请后的十四日内回应等价于同时符合两种收件时限 | 两种文件均已收到，回应按合法付款或完整拒绝通知；无豁免
theorem earliestTrigger (report claim response : Nat) :
    employeePenalty (response - min report claim) = 0 ↔
    response ≤ report+14 ∧ response ≤ claim+14 := by
  unfold employeePenalty; split <;> omega

--@ 35800 35820 | 相同相对迟延天数下，命令付款罚额超过初请两项罚额合计恰在46至90日 | 不同触发文件的对照，非叠罚，不含待决上诉、法官豁免、公共雇主和信托例外
theorem sanctionsCross (days : Nat) :
    employeePenalty days + fundPenalty days < orderPenalty days ↔ 46 ≤ days ∧ days ≤ 90 := by
  unfold employeePenalty fundPenalty orderPenalty; repeat' first | omega | split

--@ 35800 35746 | 初请第91日仍无回应，两项罚款共10200美元，计入一年利息的罚款仅使利息增20美元 | 后判给付利息且命令覆盖，单笔整一年，初请与部门收件同期，无豁免，利息放大十倍
theorem interestPrincipal (base : Nat) :
    employeePenalty 91 + fundPenalty 91 = 10200 ∧
    (base + employeePenalty 91) - base = 10*20 := by
  simp [employeePenalty,fundPenalty]

def contestRoute (onset stop notify : Nat) (income : Prop) :=
  onset ≤ stop ∧ stop < onset+180 ∧ (income ∨ notify + 7 ≤ stop)
--@ 35820 | 依七日书面通知在180日内变更给付，最迟通知日是失能开始后172日 | 以起始为日零，已及时给付，无延长，非实际收入例外，内容及送达两方合规
theorem lastNotice (onset notify : Nat) :
    (∃ stop, contestRoute onset stop notify False) ↔ notify ≤ onset+172 := by
  constructor
  · rintro ⟨stop,h⟩
    simp [contestRoute] at h; omega
  · intro h; exact ⟨onset+179,by simp [contestRoute]; omega⟩

--@ 35648 35722 | 因可计实际收入导致的多付若仅靠三周剩余周金单方追扣，合计不能超过一周金额九成 | 三周等额，已收到合格收入报告，非跨保险人的追缴命令
theorem threeRecoveries (w a b c : Nat) (ha : 10*a ≤ 3*w) (hb : 10*b ≤ 3*w)
    (hc : 10*c ≤ 3*w) : 10*(a+b+c) ≤ 9*w := by omega

def reviewAge (injury eligibility review : Nat) :=
  review - (if injury + 60 ≤ eligibility then eligibility else injury)
--@ 35721 35717 | 迟发满五年时将补充额计算基准改为首次适格日，距基准24个月的判断可能推迟 | 10月1日同日历日月序，限调整计算的日期替代读法，不决定初始领取资格和社保冲突
theorem lateReviewGap (injury eligibility review : Nat) (h : injury+60 ≤ eligibility) (k : eligibility ≤ review) :
    (24 ≤ review-injury ∧ reviewAge injury eligibility review < 24) ↔ review < eligibility+24 := by
  unfold reviewAge; split <;> omega

--@ 35702 35748 | 受伤后终局决定前发生金额修法时，按通常伤日规则与未付案终局参考日筛选的差集 | 普通修法与§51A考虑义务对照，假定判前全无给付，不决定优先及追溯结果
theorem laterAmendment (injury effective decision : Nat) :
    (¬ effective ≤ injury ∧ effective ≤ decision) ↔ injury < effective ∧ effective ≤ decision := by omega

def subsequent (months : Nat) (lump fresh : Prop) := months ≥ 2 ∧ (¬lump ∨ fresh)
--@ 35720 | 复工满两月后的复发与新伤能否同走后伤费率分支，取决于旧伤是否一次性给付 | 假定原有赔偿且无其他障碍，旧伤一次付清时须认定新伤
theorem recurrenceSplit (m : Nat) (lump : Prop) :
    (subsequent m lump True ∧ ¬ subsequent m lump False) ↔ 2 ≤ m ∧ lump := by
  unfold subsequent; grind

def retirement (age absent : Nat) (ss pension proved : Prop) :=
  65 ≤ age ∧ 2 ≤ absent ∧ (ss ∨ pension) ∧ ¬proved
--@ 35723 | 只有家属佐证时，在退休福利条件既定下排除§34和35须年龄与离岗年数同时达标 | 无独立反证，雇主出资养老金或联邦老年福利适格；非§34A
theorem familyOnly (age absent : Nat) (ss pension : Prop) (h : ss ∨ pension) :
    retirement age absent ss pension False ↔ age ≥ 65 ∧ absent ≥ 2 := by
  simp [retirement,h]

def corrective (falseHire reliance danger related corrected retained : Prop) :=
  falseHire ∧ reliance ∧ danger ∧ related ∧ ¬(corrected ∧ retained)
--@ 35699 35698 | 在其他虚报要件成立时伤前更正并获留用恰能排除虚报障碍，独立严重故意行为障碍仍须另审 | 员工本人给付，虚报为明知故意，危险为知道或应知，非死亡受养人
theorem restoredButSeparate (correction retained misconduct : Prop) :
    (¬corrective True True True True correction retained ∧ ¬misconduct) ↔
     correction ∧ retained ∧ ¬misconduct := by unfold corrective; grind

--@ 35700 35715 | 已投保雇主严重故意行为导致临时全残，在保险人给付双倍后返还额等于普通给付 | 法定因果已定，保险人已足额给付，五倍金额，无其他调整
theorem employerRepays (w s : Nat) :
    2*total5 w s - total5 w s = total5 w s := by omega

def refusal100 (weekly : Nat) (meetingRefused servicesRefused reduce : Bool) :=
  if meetingRefused then 0 else if servicesRefused && reduce then 85*weekly else 100*weekly
--@ 35709 | 拒绝会谈造成停付，已认定适合者仅拒服务且选择减付则仍保留85% | 只看拒绝持续期间，基础周金为正，无恢复命令
theorem distinctRefusals (w : Nat) (h : 0 < w) :
    refusal100 w true false false < refusal100 w false true true ∧
    refusal100 w false true true + 15*w = refusal100 w false true false := by
  simp [refusal100]; omega

--@ 35710 | 保险人拒办后基金垫付计划获认定成功，评估收入扣该成本后至少仍余同额 | 普通保险人、已回归合适岗位，评估未变更；非不参评公共雇主
theorem rehabilitationAssessment (cost assessment : Nat) (h : 2*cost ≤ assessment) :
    cost ≤ assessment-cost := by omega


def medicalWindow (appeal received hearing : Nat) :=
  received + 7 ≤ hearing ∧ hearing ≤ appeal+28
--@ 35641 35645 | 医疗争点上诉后可同时满足听证期限和报告等待期，当且仅当最晚一方于第21日内收到报告 | 部门收到上诉日与提交日相同，报告在上诉后已制作并送达，无延期，按七日一周
theorem hearingExists (appeal received : Nat) (h : appeal ≤ received) :
    (∃ hearing, medicalWindow appeal received hearing) ↔ received ≤ appeal+21 := by
  constructor
  · rintro ⟨hearing,a,b⟩; omega
  · intro q; exact ⟨appeal+28,by unfold medicalWindow; omega⟩

--@ 35641 35645 | 双方第十天及时选医但最后一方第22日才收报告时已无满足全部期限的听证日 | 严格按快照日数，无顺延、豁免或其他补救；选医及时不等于送达及时
theorem timelySelection (d : Nat) :
    d+10 ≤ d+10 ∧ ¬ ∃ hearing, medicalWindow d (d+22) hearing := by
  rw [hearingExists d (d+22) (by omega)]; omega

--@ 35641 35644 35647 | 自会议命令备案至向复审委员会上诉，在四个连续时段假设下最迟100日 | 上诉当日收件、听证当日结束、决定当日备案，排除一年内特别许可及延期
theorem appealsChain (order request hearing decision review : Nat)
    (a : request ≤ order + 14) (b : hearing ≤ request + 28)
    (c : decision ≤ hearing + 28) (d : review ≤ decision + 30) : review ≤ order+100 := by omega

--@ 35640 35641 | 无责任争议且两方均漏报无历史报价，调解员代填最高与零后中间数须额外书面理由 | 无新信息、代报价仍有效、涉及变更周金；只证明选第三金额的必要条件
theorem defaultOffers (maximum award : Nat) (reasons : Prop) (h : 0 < award) (k : award < maximum)
    (rule : award = maximum ∨ award = 0 ∨ reasons) : reasons := by
  rcases rule with r|r|r
  · omega
  · omega
  · exact r

--@ 35640 35800 | 保险人按第14日拒绝并附拒绝副本时，初请不必等到第30日才过时间门槛 | 失能起日即收首报，无额外形式瑕疵，只论周金请求的时间条件
theorem earlyDenial (d : Nat) (h : 14 ≤ d) (k : d < 30) :
    employeePenalty 14 = 0 ∧ (14 ≤ d ∨ 30 ≤ d) ∧ ¬30 ≤ d := by
  unfold employeePenalty; simp; omega

def enforcement (papers properCourt reversed : Prop) := papers ∧ properCourt ∧ ¬reversed
def assessed (delay : Nat) (pending : Prop) := orderPenalty delay > 0 ∧ ¬pending
--@ 35649 35658 35820 | 待决上诉不阻止执行未撤销命令，却阻止此时评罚，即使超过付款罚金天数 | 认证件及附件齐备，适格高院，无公共例外；未断言上诉结束后是否追罚
theorem enforceWhilePending (d : Nat) (h : 14 < d) :
    enforcement True True False ∧ orderPenalty d > 0 ∧ ¬assessed d True := by
  simp [enforcement,assessed]; unfold orderPenalty; repeat' first | omega | split

--@ 35658 35820 | 命令发出与收到相差数日会产生满足收件后14日但逾发件后14日的付款区间 | 为比较假设付款与员工收款同日，已立即启动，未撤销且无上诉
theorem issueVersusReceipt (issue receipt : Nat) (h : issue < receipt) :
    ∃ paid, issue+14 < paid ∧ receipt ≤ paid ∧ orderPenalty (paid-receipt) = 0 := by
  refine ⟨receipt+14,by omega,by omega,?_⟩
  simp [orderPenalty]

def protectedError (intent misled : Prop) := ¬(intent ∧ misled)
def noticeRoute (signed fields service : Prop) := signed ∧ fields ∧ service
def filedClaim (signed fields nature filed : Prop) := signed ∧ fields ∧ nature ∧ filed

--@ 35734 35736 35737 35744 | 已签字且载明时间地点原因并正确挂号送达的及时通知，仍不能替代缺伤情描述且未向部门提交的请求 | 已知受伤事实、适格签字人与收件人、无时效中止，仅比较文件要件
theorem noticeWithoutClaim (signature fields registered : Prop)
    (a : signature) (b : fields) (c : registered) :
    noticeRoute signature fields registered ∧ ¬filedClaim signature fields False False :=
  ⟨⟨a,b,c⟩, fun h => h.2.2.1⟩

--@ 35738 35744 | 通知与请求的共同误记保护只有意图误导且实际误导时才失去，单缺任一即可排除此障碍 | 比较两条相同要件，不覆盖未通知、遗漏或欺诈处罚
theorem misstatement (intent misled : Prop) :
    protectedError intent misled ↔ ¬intent ∨ ¬misled := by unfold protectedError; grind

--@ 35734 35738 | 无通知时知情或无不利影响任一可挽救通知障碍，但不自动满足因果知悉后四年申报期 | 非死亡，无中止及第三人撤诉，以周年日同日比较；仍须单独查时效
theorem knowledgeNoToll (aware filed : Nat) (knowledge unharmed : Prop)
    (h : knowledge ∨ unharmed) (late : aware+4 < filed) :
    (knowledge ∨ unharmed) ∧ ¬ filed ≤ aware+4 := ⟨h,by omega⟩

--@ 35725 35726 | 死亡日落在第31至45日时，特定损失条与后续支付条的两项死亡时间筛查给出不同结果 | 按受伤后整日差且界日计入，仅比较文本门槛，不判受养人剩余权或冲突
theorem survivalBand (d : Nat) :
    (¬ d ≤ 30 ∧ d ≤ 45) ↔ 31 ≤ d ∧ d ≤ 45 := by omega

--@ 35725 35726 | 同一脑损伤导致双眼全失及另一项未列明功能损失时，后项超过9倍州均薪即触及总额压缩 | 通过生存条件，双眼按96倍、另项裁量不超32倍，仅这两项，无重复
theorem brainCap (s other : Nat) (h : other ≤ 32*s) :
    (min (96*s+other) (105*s) < 96*s+other ↔ other > 9*s) ∧
    (96*s+other) - min (96*s+other) (105*s) ≤ 23*s := by omega

def ordinary4 (due paid amount : Nat) :=
  if 104 < due ∧ 104 < paid then 3*amount else 0
def veteran4 (week amount : Nat) := if week ≤ 104 then 2*amount else 4*amount
--@ 35728 | 一般旧损伤补偿的前104周应付额，即使挪至105周后支付仍不能进入基金报销 | 周次从1起，报销限额四倍，支付与到期双重排除，不含退伍军人特殊路径
theorem deferredNotEligible (due paid amount : Nat) (h : due ≤ 104) (k : paid > 104) :
    ordinary4 due paid amount = 0 ∧ ordinary4 paid paid amount = 3*amount := by
  simp [ordinary4,k,Nat.not_lt.mpr h]

--@ 35728 35729 | 同期到期支付时退伍军人特殊报销上限始终较一般旧损伤高，差额自第105周由一半降为四分之一 | 两条各自资格、险种、证据与及时申请均已满足的对比，不重复报销，不保证实际数额
theorem veteranDifference (week amount : Nat) (h : amount > 0) :
    ordinary4 week week amount < veteran4 week amount ∧
    veteran4 week amount - ordinary4 week week amount = if week ≤ 104 then 2*amount else amount := by
  unfold ordinary4 veteran4; repeat' first | omega | split


/- Historical rate schedules. April 1, 2009 instruments; no claim that
   these prices apply to care delivered today. -/
def patientCharge (compensable : Bool) (otherwiseDue : Nat) :=
  if compensable then 0 else otherwiseDue
def inpatient100 (charge paf : Nat) := charge * paf

--@ 6013 6015 | 住院按八成系数支付产生正差额，但已认定可赔的工伤患者不因此负担余额 | 2009年4月版，费用为五的倍数，假定适用已批准系数80%，无另约
theorem noBalanceBilling (k : Nat) (h : 0 < k) :
    inpatient100 (5*k) 80 = 100*(4*k) ∧ 4*k < 5*k ∧ patientCharge true (5*k-4*k) = 0 := by
  unfold inpatient100 patientCharge; simp; omega

def outpatient100 (charge median assessment : Nat) (inStateAcute : Bool) :=
  inpatient100 charge median + (if inStateAcute then charge*assessment else 0)
--@ 6015 6016 | 外州医院列明的门诊手术沿用外州住院同类中位系数，不加州内急性医院专项费 | 2009年版§41.04(2)(a)已入类，等额账单，州内普通门诊作为对照
theorem outOfState (charge median assessment : Nat) (h : charge > 0) (k : assessment > 0) :
    outpatient100 charge median assessment false = inpatient100 charge median ∧
    outpatient100 charge median assessment false < outpatient100 charge median assessment true := by
  simp [outpatient100]
  exact Nat.mul_pos h k

def correctable (arithmetic mechanical clerical substantive : Prop) (elapsed : Nat) :=
  (arithmetic ∨ mechanical ∨ clerical) ∧ ¬substantive ∧ elapsed ≤ 20
--@ 6017 | 纯算术错误在20工作日临界日符合更正入口，但夹带推翻实质决定的请求不能据此通过 | 2009年版，书面、精确说明及附件齐备，时钟截至部门收到；不约束部门自行更正
theorem correctionBoundary (d : Nat) :
    (correctable True False False False d ∧ ¬correctable True False False False (d+1) ∧
      ¬correctable True False False True d) ↔ d = 20 := by
  simp [correctable]; omega

def aiRequest (cents days : Nat) := 50000 < cents ∧ days ≤ 10
def aiRetention (cents : Nat) := cents < 50000
--@ 6020 6025 | 附录D发票成本恰为500美元时不落入高于500的索证分支或低于500的三年保留分支 | 2009年版，制造商折扣后分值，初始开账十日内，仅指出该定义的界点遗漏，不免除其他记录义务
theorem invoiceGap (cost d : Nat) (h : d ≤ 10) :
    (¬ aiRequest cost d ∧ ¬aiRetention cost) ↔ cost = 50000 := by
  unfold aiRequest aiRetention; omega

def acupuncture (extra : Nat) := 2701 + 2033*extra
--@ 6021 6024 6025 | 97810首段加97811每一后续段均不套多程序五折，错套时每段少计10.165美元 | 2009年针灸表，非电针且追加段均符合重新进针等条件，两倍美分精确比较，不主张实际半分支付
theorem addOnProtected (extra : Nat) :
    2*acupuncture extra - (2*2701 + 2033*extra) = 2033*extra := by unfold acupuncture; omega

--@ 6022 6019 | 符合设施分款条件的两位提供者各计半费，合计仍为一份表费，不能向伤者转嫁 | 2009年，非办公室且另方合法开单，无PC与TC列费，无另约，已认定可赔，整数美分偶数
theorem splitProviders (fee half : Nat) (h : 2*half = fee) :
    half+half = fee ∧ patientCharge true (fee-(half+half)) = 0 := by
  simp [patientCharge]; omega

--@ 6025 | 双主刀各57.5%的合计较手术85%与术后15%分配多15%，不可再加助手费 | 2009年附录A，不同事实下的修饰码62与54及55，同一基准费，千倍金额
theorem twoSurgeons (fee : Nat) :
    2*(575*fee) - (850*fee + 150*fee) = 150*fee := by omega




end MA.Workers40
#print axioms MA.Workers40.backpayJump
#print axioms MA.Workers40.fiveNotSix
#print axioms MA.Workers40.wageDivisorJump
#print axioms MA.Workers40.literalDiscontinuity
#print axioms MA.Workers40.permanentDominates
#print axioms MA.Workers40.partialPlateau
#print axioms MA.Workers40.earningBounds
#print axioms MA.Workers40.availableWork
#print axioms MA.Workers40.crossover
#print axioms MA.Workers40.extendedRoom
#print axioms MA.Workers40.cannotStack
#print axioms MA.Workers40.hearingOmitted
#print axioms MA.Workers40.wholeSupplement
#print axioms MA.Workers40.noSupplement
#print axioms MA.Workers40.partialOffset
#print axioms MA.Workers40.earliestTrigger
#print axioms MA.Workers40.sanctionsCross
#print axioms MA.Workers40.interestPrincipal
#print axioms MA.Workers40.lastNotice
#print axioms MA.Workers40.threeRecoveries
#print axioms MA.Workers40.lateReviewGap
#print axioms MA.Workers40.laterAmendment
#print axioms MA.Workers40.recurrenceSplit
#print axioms MA.Workers40.familyOnly
#print axioms MA.Workers40.restoredButSeparate
#print axioms MA.Workers40.employerRepays
#print axioms MA.Workers40.distinctRefusals
#print axioms MA.Workers40.rehabilitationAssessment
#print axioms MA.Workers40.hearingExists
#print axioms MA.Workers40.timelySelection
#print axioms MA.Workers40.appealsChain
#print axioms MA.Workers40.defaultOffers
#print axioms MA.Workers40.earlyDenial
#print axioms MA.Workers40.enforceWhilePending
#print axioms MA.Workers40.issueVersusReceipt
#print axioms MA.Workers40.noticeWithoutClaim
#print axioms MA.Workers40.misstatement
#print axioms MA.Workers40.knowledgeNoToll
#print axioms MA.Workers40.survivalBand
#print axioms MA.Workers40.brainCap
#print axioms MA.Workers40.deferredNotEligible
#print axioms MA.Workers40.veteranDifference
#print axioms MA.Workers40.noBalanceBilling
#print axioms MA.Workers40.outOfState
#print axioms MA.Workers40.correctionBoundary
#print axioms MA.Workers40.invoiceGap
#print axioms MA.Workers40.addOnProtected
#print axioms MA.Workers40.splitProviders
#print axioms MA.Workers40.twoSurgeons
