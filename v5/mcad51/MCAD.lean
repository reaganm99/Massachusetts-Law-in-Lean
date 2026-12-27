import Std
namespace MA.MCAD51

-- Finite post-event calendar. A true entry denotes an open day.
-- None means that the supplied horizon contains no due date.
def runClock (short : Bool) (remaining elapsed : Nat) : List Bool → Option Nat
  | [] => none
  | openDay :: rest =>
    if openDay && remaining ≤ 1 then some (elapsed + 1)
    else runClock short (if openDay || !short then remaining - 1 else remaining)
      (elapsed + 1) rest

def deadline (period : Nat) (calendar : List Bool) :=
  if period = 0 then none else runClock (decide (period < 7)) period 0 calendar

def weekDays (start count : Nat) :=
  (List.range count).map (fun i => decide ((start + i + 1) % 7 < 5))

--@ 16239 | 星期五触发且无假日，六日期限比七日期限反而晚三天；起算日不入计 | 六日剔除中间周末，七日仅顺延末日，均计至第一个开放末日，给足十四日观察窗
theorem periodInversion :
    deadline 6 (weekDays 4 14) = some 10 ∧ deadline 7 (weekDays 4 14) = some 7 ∧
    deadline 8 (weekDays 4 14) = some 10 := by decide


--@ 16239 | 开放的中间日改为假日对五日与七日的不同影响 | 假定周一触发，随后星期二为单个法定假日，周末不开放
theorem holidayDifference :
    deadline 5 (weekDays 0 10) = some 7 ∧
    deadline 5 (false :: (weekDays 0 10).tail) = some 8 ∧
    deadline 7 (false :: (weekDays 0 10).tail) = some 7 := by decide


abbrev amendedBy (start service date : Nat) : Prop :=
  service ≤ date ∧ date ≤ max (start + 45) (service + 5)

--@ 16226 16239 | 住房申诉修改取两期限较晚者，周一提出申诉，第39日周五送达答辩，第46日修改仍及时 | 仅普通程序且无假日、无延长，比较笼统计五个日历日的错误实现
theorem housingAmendment :
    deadline 45 (weekDays 0 50) = some 45 ∧
    deadline 5 (weekDays 39 10) = some 7 ∧
    46 ≤ max 45 (39 + 7) ∧ ¬ amendedBy 0 39 46 := by decide


abbrev eduOrOrdinary (education : Bool) (anniversary days : Nat) : Prop :=
  days ≤ if education then anniversary else 300

--@ 16226 35602 35611 | 教育不公平行为六个月特则优先，统一套三百日误放的区间恰为六个月后至三百日 | 普通单次行为，给定六个月届满日，不作每月三十日近似，无延长及末日顺延
theorem sixMonths (ann d : Nat) :
    (eduOrOrdinary false ann d ∧ ¬ eduOrOrdinary true ann d) ↔ ann < d ∧ d ≤ 300 := by
  simp [eduOrOrdinary, and_comm]


abbrev mediated (eligible : Bool) (agreement filed : Nat) :=
  eligible = true ∧ agreement ≤ 300 ∧ agreement ≤ filed ∧ filed ≤ agreement + 120

--@ 16226 35602 | 诉前调解按约定提交日回溯，非暂停剩余天数，无顺延时通常三百日后最晚可能到第四百二十日 | 假定具结、代理、九十日内调解承诺、调解未成等所有条件成立且获准中止，非教育申诉
theorem mediationBound (f : Nat) :
    (∃ a, mediated true a f ∧ 300 < f) ↔ 300 < f ∧ f ≤ 420 := by
  constructor
  · rintro ⟨a, ⟨_, _, _, _⟩, _⟩
    omega
  · rintro ⟨_, _⟩
    exact ⟨300, ⟨rfl, by omega, by omega, by omega⟩, by omega⟩


--@ 16226 16228 | 诉前调解协议提交后限当事人查阅，委员会调解材料另有保密前提，不能以普通案卷公开推知两类文件当然公开 | 只看公众，未独立可发现的调解保密材料，不含独立取得的证据
theorem mediationPrivacy :
    let visible := fun (party agreement protectedMaterial : Bool) =>
      (!agreement || party) && !protectedMaterial
    visible false true false = false ∧ visible true true false = true ∧
      visible false false true = false := by decide


abbrev canMove (days anniversary elapsed : Nat) (assent dismissal : Bool) :=
  elapsed ≤ anniversary ∧ (90 ≤ days ∨ assent = true ∨ dismissal = true)

--@ 16227 16226 35606 | 初步驳回通知在九十日届满之前即可提供转诉授权，仍受三年上限约束 | 仅测期间，投诉完备、通知为法定初步驳回，未申请复议；另有撤回申请不当然等于书面同意
theorem earlyAuthorization (d ann e : Nat) :
    (canMove d ann e false true ∧ ¬ canMove d ann e false false)
      ↔ d < 90 ∧ e ≤ ann := by
  simp [canMove]
  omega


abbrev appealStage (notice writing : Nat) :=
  notice ≤ 10 ∧ notice ≤ writing ∧ writing ≤ notice + 14

--@ 16227 16230 | 初步驳回的上诉通知自收到起算，书面理由自通知提交起算，两步合计至多二十四日 | 已选择书面审理且可上诉的通知，排除延期、顺延，未把24日当作所有案件固定期限
theorem writtenAppeal (w : Nat) :
    (∃ n, appealStage n w) ↔ w ≤ 24 := by
  constructor
  · rintro ⟨n, _, _, _⟩
    omega
  · intro h
    exact ⟨min 10 w, by unfold appealStage; omega⟩


--@ 16230 | 若已经在第一日提交上诉通知，统一二十四日上限会错误放行第十六日的书面理由 | 无延长、无末日顺延，收到原决定为零日
theorem appealWitness : 16 ≤ 24 ∧ ¬ appealStage 1 16 ∧ appealStage 2 16 := by decide


def mustKeep (preNotice served relevant lead : Bool) :=
  (preNotice || served) && (relevant || lead)

--@ 16224 16227 16244 | 初查已通知且可用的电子资料可能导向证据，正式送达前即有保存义务；制裁另须命令 | 已得实际通知、数据可恢复，未认定未保存自动产生推定或制裁
theorem electronicNotice :
    let mayImpose := fun (breach order grounds period : Bool) => breach && order && grounds && period
    mustKeep true false false true = true ∧
    mayImpose true false true true = false ∧ mayImpose true true false true = false := by decide


def sanctionGround (qualifying : Nat) (intentionalFalse : Bool) :=
  decide (qualifying ≥ 3) || intentionalFalse

--@ 16227 16244 | 一年三件指定可驳回投诉与故意提交含虚假信息文件是独立事由，AI来源本身不代替虚假与故意 | 同年窗口由上游确定，仅列举两支，不能推出实际制裁
theorem independentGrounds (n : Nat) :
    (sanctionGround n false ≠ sanctionGround n true) ↔ n < 3 := by
  simp [sanctionGround]


abbrev undoInvestigation (order petition : Nat) (good affidavit supplied : Bool) :=
  order ≤ petition ∧ petition ≤ order + 14 ∧ good = true ∧ affidavit = true ∧ supplied = true

abbrev undoHearing (receipt petition : Nat) (good sworn : Bool) :=
  receipt ≤ petition ∧ petition ≤ receipt + 10 ∧ good = true ∧ sworn = true

--@ 16229 16234 | 调查缺席从命令记入起十四日，听证缺席从收到缺席通知起十日，后者截止反而较晚恰在延迟逾四日 | 两种程序平行对照，假设两种缺席同日记入，理由、宣誓及材料均合格，末日开放
theorem reverseDefault (lag : Nat) :
    (∃ p, undoHearing lag p true true ∧ ¬ undoInvestigation 0 p true true true) ↔
      4 < lag := by
  simp [undoHearing, undoInvestigation]
  constructor
  · rintro ⟨p, h, k⟩; omega
  · intro h
    exact ⟨lag + 10, by omega⟩


--@ 16229 | 弥补调查缺席时，期限内只交理由宣誓仍会缺件 | 已要求答辩且完全未交，未否定善意事由或机构裁量
theorem answerStillNeeded :
    ¬ undoInvestigation 0 14 true true false ∧ undoInvestigation 0 14 true true true := by decide


abbrev settlementWindow (acceptable declined : Bool) (elapsed cap : Nat) :=
  acceptable = true ∧ declined = true ∧ elapsed ≤ cap

--@ 16228 16231 35606 | 拒绝一项适格正式和解可触发结束调解及驳回的裁量，却不能延长转诉期限 | 已审公共利益，给定正式合理要约、委员会接受、申诉人拒绝，九十日等待已满，三周年外无中止
theorem noRevival (e c : Nat) (late : c < e) :
    ¬ settlementWindow true true e c := by
  simp [settlementWindow]; omega


def publishConciliation (approved signed written resolved : Bool) :=
  approved && signed && written && resolved

--@ 16231 35602 | 和解条款公开权限以签署、书面、委员会认可并据此结案为前提，不扩张为公开谈判记录 | 限该公开依据，排除法律另有限制或授权
theorem publishNotTalks (disposed : Bool) :
    publishConciliation true true true disposed = disposed ∧
      publishConciliation false true true disposed = false := by
  cases disposed <;> decide


-- Authority to process complaints and to decide as the Full Commission are different.
def adminPower (commissioner designated staff : Bool) :=
  commissioner || (designated && staff)

--@ 16224 16225 21260 | 受委派工作人员可办理投诉事务，但两位委员加一位工作人员不构成全体委员会法定人数 | 第6章第56条采用2026年1月1日版，限可委派事项，非委员不计票
theorem staffNotQuorum :
    adminPower false true true = true ∧ ¬ 3 ≤ (2 : Nat) ∧ 3 ≤ (2 : Nat) + 1 := by decide


abbrev voting (present cast yes : Nat) :=
  3 ≤ present ∧ present ≤ 5 ∧ cast ≤ present ∧ yes ≤ cast ∧ cast < 2 * yes

--@ 16224 21260 | 五人机构中三人在场且投票两人全赞成，误取全体过半门槛会拒绝 | 仅法定人数和出席并投票者多数，弃权不作否决
theorem abstention : voting 3 2 2 ∧ ¬ voting 3 2 1 ∧ ¬ 5 < 2 * (2 : Nat) := by decide


abbrev neededForQuorum (others : Nat) := others < 3 ∧ 3 ≤ others + 1

--@ 16224 16245 21260 | 曾参与认定后至认证阶段的委员仅为补足法定人数所必需时，其余可参加者恰有二人 | 仅考虑补入一人，其他无资格争议，排除解决意见分裂的另一路
theorem requiredThird (n : Nat) : neededForQuorum n ↔ n = 2 := by
  unfold neededForQuorum; omega


def allowRelaxation (justice exercise regulatory : Bool) :=
  justice && exercise && regulatory

--@ 16223 16225 35602 | 依正义利益放宽程序规章并无当然改写三百日制定法的效果 | 只表示1.01的权限边界，不排除法定、衡平或其他时效例外
theorem distinctPower (j e : Bool) :
    allowRelaxation j e false = false ∧
    (allowRelaxation j e true = true ↔ j = true ∧ e = true) := by
  cases j <;> cases e <;> decide


def activeProcedure (initiated emergency : Bool) (sectionNum : Nat) :=
  !(initiated || emergency) || decide (23 ≤ sectionNum ∧ sectionNum ≤ 25)

--@ 16240 16241 16245 16246 16247 | 委员会自启与紧急程序均保留全体复审、司法复审和执行，不能把通常程序全体关闭 | 只测1.00普通程序的保留列表，自启无另令，不排除特别条款重新援引
theorem procedureIntersection (s : Nat) :
    activeProcedure true false s = activeProcedure false true s ∧
    (activeProcedure true true s = true ↔ s = 23 ∨ s = 24 ∨ s = 25) := by
  simp [activeProcedure]
  omega


abbrev ownConference (served conference lead : Nat) :=
  served ≤ conference ∧ conference ≤ served + 45 ∧ lead ≤ conference - served
abbrev regularNotice (lead : Nat) := 14 ≤ lead

--@ 16227 16240 | 自启投诉第四十五日召开会议且仅七日预告，可落入特别许可而不符通常十四日预告 | 已事先送达日期时间地点，45日为日历日，比较同样日数的两种程序
theorem shorterNotice :
    ownConference 0 45 7 ∧ ¬ regularNotice 7 ∧ ¬ ownConference 0 46 14 := by decide


def emergencyBasis (defaulted requestNecessity agencyChoice : Bool) :=
  (defaulted || requestNecessity || agencyChoice)

--@ 16229 16241 | 调查缺席可使案件进入紧急程序，但不能仅凭有此权限即停用普通程序 | 紧急令尚未作出，无自启投诉，排除其他独立依据
theorem defaultNotEmergency :
    emergencyBasis true false false = true ∧
    activeProcedure false false 13 = true ∧ activeProcedure false true 13 = false := by decide


abbrev allowSubpoena (lead age : Nat) (party pendingProtection pendingVacate : Bool) :=
  14 ≤ lead ∧ 18 ≤ age ∧ party = false ∧ pendingProtection = false ∧ pendingVacate = false

--@ 16232 16236 | 向非当事人送达取证传票时，满足十四日通知和成年非当事人送达仍不能越过两类待决动议 | 已有取证令，经合格方式亲自送达；当事人布尔指送达人，另有保护或撤改动议
theorem motionGate (protection vacate : Bool) :
    allowSubpoena 14 18 false protection vacate ↔
      protection = false ∧ vacate = false := by
  simp [allowSubpoena]


--@ 16232 16236 | 非当事人传票的十四日通知不能单独代替本人送达资格，通知书与传票为不同文件 | 无动议阻却，已通知所有对象，比较十七与十八周岁以及当事人亲自送达
theorem adultServer :
    ¬ allowSubpoena 14 17 false false false ∧ ¬ allowSubpoena 14 18 true false false ∧
    allowSubpoena 14 18 false false false := by decide


-- Scope matters. Subdivision (b) is headed "Service Other than through the MCAD Case Portal".
def allowedChannel (portal discovery notice : Bool) :=
  !portal || !discovery || notice
def noCertificate (portal registered : Bool) := portal && registered
def requireCertificate (discovery nonPortalHeading portal : Bool) :=
  discovery && (!nonPortalHeading || !portal)

--@ 16232 16236 16238 | 送达证明书的一般豁免与取证文件全称要求同时触发，恰在登记用户门户送达被归类为取证文件的非当事人传票通知时 | 测1.16(3)(b)2末句跨标题读法，通知非传票本身，未决定其是否属取证文件，豁免不等于禁止附证书
theorem certificateOverlap (p r d n : Bool) :
    (allowedChannel p d n = true ∧ noCertificate p r = true ∧
        requireCertificate d false p = true) ↔
      p = true ∧ r = true ∧ d = true ∧ n = true := by
  cases p <;> cases r <;> cases d <;> cases n <;> decide


--@ 16236 16238 | 若将非门户送达标题限定至该款末句，门户豁免与证明要求无交集，非门户取证文件仍须附证书 | 比较解释路径，排除另令替代送达与动议专则，不判断法律优先级
theorem headingLimit (p r d : Bool) :
    ¬ (noCertificate p r = true ∧ requireCertificate d true p = true) ∧
    requireCertificate true true false = true := by
  cases p <;> cases r <;> cases d <;> decide


--@ 16232 16236 16238 | 可在门户送达非当事人传票通知这一例外，不扩大为一切取证文件的门户许可 | 普通取证阶段，无其他命令，收件人均已登记
theorem noticeNotAll :
    allowedChannel true true true = true ∧ allowedChannel true true false = false ∧
    allowedChannel true false false = true := by decide


def excusable (proSe compelling disabilityAccommodation : Bool) :=
  (proSe && compelling) || disabilityAccommodation

--@ 16237 | 单因无法使用门户可能豁免本人出庭者，代表须另看残障便利；替代送达要有命令及证明 | 限投诉提交后，资格不等于已核准，服务依具体命令
theorem portalRelief (inability accommodation : Bool) :
    (excusable true inability accommodation = true ∧
      excusable false inability accommodation = false) ↔
     inability = true ∧ accommodation = false := by
  cases inability <;> cases accommodation <;> decide


def requestTrigger (advance verbal written agencyNeed : Bool) :=
  (advance && (verbal || written)) || agencyNeed
def portalCompliant (available excused submitted motion : Bool) :=
  !available || ((!motion) && (excused || submitted))

--@ 16235 16237 16242 | 当事人提前口头请求语言协助可触发需要判断，却未必满足门户程序；机构自行认定无需先有当事人申请 | 普通案件，通道可用且未豁免，区分服务条件与提交方式，不主张可剥夺语言协助
theorem languageChannel :
    requestTrigger true true false false = true ∧
    portalCompliant true false false false = false ∧
    requestTrigger false false false true = true ∧
    portalCompliant true false true true = false := by decide


def nonLawyerAgent (naturalOrEntity ai written preCause revoked : Bool) :=
  naturalOrEntity && !ai && written && preCause && !revoked

--@ 16224 16237 16244 | 已书面授权的非律师代表在相当理由认定前仍受代表资格制裁和人员定义限制 | 仅代表资格路径，排除律师；AI指系统本身，不排除人使用工具
theorem representationEnds (ai revoked : Bool) :
    (nonLawyerAgent true ai true true revoked = true ↔ ai = false ∧ revoked = false) ∧
      nonLawyerAgent true ai true false revoked = false := by
  cases ai <;> cases revoked <;> decide


abbrev pagesAllowed (answer : Bool) (pages : Nat) :=
  pages ≤ if answer then 10 else 20

--@ 16235 | 十一至二十页满足一般动议及反对书页数限制而不满足答复及再答复页数限制 | 无预先许可，仅页数，answer指reply或sur-reply
theorem pageDifference (n : Nat) :
    (pagesAllowed false n ∧ ¬ pagesAllowed true n) ↔ 11 ≤ n ∧ n ≤ 20 := by
  simp [pagesAllowed]
  omega


def possibleMotion (probable certified good : Bool) := probable && !certified && good

--@ 16230 16233 | 认证会召开不等于签发认证令，相当理由复议的窗口以发令为界 | 已证明充分理由、无其他程序瑕疵，窗口条件不保证胜诉
theorem conferenceNotOrder :
    possibleMotion true false true = true ∧ possibleMotion true true true = false := by decide


--@ 16233 16244 | 认证会前未交命令要求的书面材料可成为制裁依据，但实施制裁仍需列理由和时段的命令 | 已有提交命令，不把开会或材料缺失直接等同制裁
theorem sanctionStage (s g t : Bool) :
    let eligible := fun (ordered missing : Bool) => ordered && missing
    let imposed := fun (ground : Bool) => ground && s && g && t
    (imposed (eligible true true) = true ↔ s = true ∧ g = true ∧ t = true) ∧
      imposed (eligible false true) = false := by
  cases s <;> cases g <;> cases t <;> decide


abbrev fullAppeal (notice petition : Nat) :=
  notice ≤ 10 ∧ notice ≤ petition ∧ petition ≤ 30
abbrev wrongClock (notice petition : Nat) :=
  notice ≤ 10 ∧ notice ≤ petition ∧ petition ≤ notice + 30

--@ 16230 16245 | 全体复审的三十日从收到决定起算，照抄调查上诉的相继时钟会误放第三十日之后至通知后第三十日 | 同日收件起算，两步提交按先后，调查申诉书面理由另为十四日；无延期、顺延
theorem appealClock (n p : Nat) :
    (wrongClock n p ∧ ¬ fullAppeal n p) ↔ n ≤ 10 ∧ 30 < p ∧ p ≤ n + 30 := by
  unfold wrongClock fullAppeal
  omega


def stay (petition overrideStay : Bool) := petition && !overrideStay

--@ 16245 | 正式复审申请会触发暂缓执行，单独上诉通知不满足该触发；全体委员会可另令 | 仅1.23(5)，假定申请有效，未推定任何案件的实际执行结果
theorem noticeNotStay :
    stay false false = false ∧ stay true false = true ∧ stay true true = false := by decide


abbrev feePhase (won appellant prior : Bool) (d : Nat) :=
  won = true ∧ d ≤ 15 ∧ (appellant = true ∨ prior = false)

--@ 16234 16245 | 全体复审胜诉申诉人追索上诉前费用时，自己提起上诉与作为被上诉人的资格窗口不同 | 已有合格全体决定、给定费用材料完备，旧费用应循原听证申请途径，限时间和项目
theorem feeRoute (d : Nat) :
    (feePhase true true true d ∧ ¬ feePhase true false true d ∧
      feePhase true false false d) ↔ d ≤ 15 := by
  simp [feePhase]


def hearingLabel (partyAppeal : Bool) := !partyAppeal
def fullLabel (partyAppeal ownReview : Bool) := partyAppeal || ownReview
def resolvedHearing (partyAppeal ownReview : Bool) := !partyAppeal && !ownReview

--@ 16245 16247 | 无当事人及时上诉而全体委员会自行复审时，执行终局条款两句字面同时选中不同层级 | 假定两级决定均作出，排除同意令；标签可随时间变化，未断言有两个并行可执行命令
theorem twoFinalLabels (a s : Bool) :
    (hearingLabel a = true ∧ fullLabel a s = true) ↔ a = false ∧ s = true := by
  cases a <;> cases s <;> decide


--@ 16245 16247 | 自行复审后全体决定取代听证决定的优先解释给出唯一标签，仅在无上诉而主动复审时改变第一句 | 这是待验证的解释模型，无复审或复审已完结，未处理过渡中的效力
theorem priorityModel (a s : Bool) :
    resolvedHearing a s ≠ fullLabel a s ∧
    (resolvedHearing a s ≠ hearingLabel a ↔ a = false ∧ s = true) := by
  cases a <;> cases s <;> decide


abbrev reviewGate (fullDecision feeClaim feeDone : Bool) (elapsed : Nat) :=
  fullDecision = true ∧ (feeClaim = false ∨ feeDone = true) ∧ elapsed ≤ 30

--@ 16245 16246 16247 35603 | 没有全体复审的听证决定可具执行终局标签，但不满足1.24司法复审的全体决定条件 | 已过机构上诉期，无自行复审或同意令；仅条文入口，不推断可直接启动执行或其他特别救济
theorem purposesDiffer (e : Nat) :
    resolvedHearing false false = true ∧ ¬ reviewGate false false false e := by
  simp [resolvedHearing, reviewGate]


--@ 16245 16246 35603 | 全体胜诉费用申请未决时复合终局条件尚缺，费用决定一并送达后第三十日与三十一日不同 | 仅1.23(12)(e)给定有适格费用申请和终局决定，按服务日起算，排除顺延及特别救济
theorem feesAndService :
    ¬ reviewGate true true false 0 ∧ reviewGate true true true 30 ∧
    ¬ reviewGate true true true 31 := by decide


abbrev enforcement (liable exhausted : Bool) (inquiry demand start : Nat) :=
  liable = true ∧ exhausted = true ∧ inquiry + 30 ≤ start ∧ demand + 30 ≤ start

--@ 16247 16248 16249 16250 | 终局责任命令还须耗尽救济；对未履行的金钱给付，询问与催告各需三十日，时间下界取较晚者再加三十 | 同一151B命令，已确定责任、未履行，其他前提均备，只给下界，不假设通知可任意并发
theorem twoEnforcementClocks (a b d : Nat) (closed : Bool) :
    enforcement true closed a b d ↔ closed = true ∧ max a b + 30 ≤ d := by
  simp [enforcement]
  omega


--@ 16249 16250 16251 16252 | 第零日询问、第五日催告时，第三十四日不能按一般执行前提启动公开通知或现场检查，三十五日仍须无剩余救济 | 两种手段可并用，针对金钱令持续不履行，其他执行条件已固定
theorem demandLag :
    ¬ enforcement true true 0 5 34 ∧ enforcement true true 0 5 35 ∧
    ¬ enforcement true false 0 5 35 := by decide


def actionPackage (notice inspection properNotice reportToBoth : Bool) :=
  (notice || inspection) && (!notice || properNotice) && (!inspection || reportToBoth)

--@ 16248 16249 16251 16252 | 只作公告时不追加现场检查报告义务，两手段并用则需向双方送交报告 | 限10.04公告及10.05完成检查后的报告要求，合规执行前提另核
theorem reportRequired (both : Bool) :
    actionPackage true false true both = true ∧
      actionPackage true true true both = both := by cases both <;> decide


def inspection (inCustody record excluded supervised : Bool) :=
  inCustody && record && !excluded && supervised

--@ 16243 16258 16259 | 委员会持有投诉文件不代表公众随时可查，调查阶段与调查处分后对投诉书本身的保护不同 | 仅被监督查阅、申请者为公众，排除其他法定豁免、删节和保护令
theorem complaintAccess (disposition : Bool) :
    inspection true true (!disposition) true = disposition ∧
    inspection true true true true = false := by cases disposition <;> decide


def openRecord (dismissal hearingDecision fullDecision appealFile : Bool) :=
  dismissal || (if appealFile then fullDecision else hearingDecision)

--@ 16243 16245 16259 | 已作听证决定而全体上诉未终结，非调查的相当理由认定后公开卷和上诉卷开放时间可以相异 | 以相当理由处分后卷宗为准，不含调查卷，未撤案且无保密例外，材料由委员会持有
theorem filesDiffer (h f : Bool) :
    (openRecord false h f false = true ∧ openRecord false h f true = false)
      ↔ h = true ∧ f = false := by
  cases h <;> cases f <;> decide


--@ 16240 16243 | 自启投诉允许随时公开，不能直接套用普通案件调查期间的禁止公开 | 比较两种来源的同类投诉书，不等同强制披露，排除另令和法定保密
theorem ownComplaint (initiated : Bool) :
    let ordinaryBlocked := activeProcedure initiated false 21
    let ownPermission := initiated
    ordinaryBlocked ≠ ownPermission := by cases initiated <;> decide


def training (employer ordered stipulated requested directed : Bool) :=
  employer && (ordered || stipulated || requested || directed)

--@ 16253 16254 16255 35595 | 反歧视培训规则对雇主的定义不限六人，普通五人企业自愿申请可满足培训路径 | 仅培训对象与途径，非家务、非公职，申请人身份不自动产生获得服务请求权
theorem smallFirmTraining :
    training true false false true false = true ∧ ¬ (6 ≤ (5 : Nat)) ∧
    training false false false true false = false := by decide


--@ 16253 16254 16255 16256 35598 | 列入年度培训费说明的费用可依法酌免，具备培训资格与已获免费是两个判断 | 给定年度价及实际获准全免，费用入库等事项外置
theorem trainingFee (price : Nat) (positive : 0 < price) :
    let due := fun (waived : Bool) => if waived then 0 else price
    training true true false false false = true ∧ due true < due false := by
  simp [training, positive]


-- Amounts below in hundredths of one cent. The PDF prints ".25¢", not "$.25".
abbrev statuteCap (pages fee : Nat) : Prop := fee ≤ 500 * pages
abbrev schedule (pages : Nat) := 2500 * pages
abbrev literalRate (pages : Nat) := 25 * pages

--@ 16257 16259 16260 26622 35598 | 普通黑白纸张每页五美分上限若适用，将费表的.25¢当二十五美分收费才在正页数均超限，符号照读则不超限 | 仅固定12.04(1)(b)印刷表对读，假设不属另有明文授权、无豁免及其他费用，不认定现行实收或费表效力
theorem legacyRate (pages : Nat) :
    statuteCap pages (literalRate pages) ∧ (statuteCap pages (schedule pages) ↔ pages = 0) := by
  unfold statuteCap schedule literalRate; omega


--@ 16257 16259 16260 16261 26622 | 若旧费表某一适用被判无效，且检视规则可独立运作，则查阅资格可保留，不能推出复制必免费 | 条件性无效和可分性模型，排除特别授权，具体收费尚须合理并不超过成本
theorem severableCharge :
    let survives := fun (valid separable : Bool) => valid && separable
    survives true true = true ∧ statuteCap 2 1000 ∧ 0 < (1000 : Nat) ∧
      ¬ statuteCap 2 (schedule 2) := by decide


--@ 26622 16257 16259 | 州机关普通记录检索计费工时须先扣首四小时，每小时至多二十五美元 | 仅扣时及总上界，假定无其他法定授权，实际费率还受适格最低薪酬及成本约束；整小时
theorem staffHours (h : Nat) :
    25 * (h - 4) = 0 ↔ h ≤ 4 := by omega


-- Owner-occupied two-family dwelling. Distinguish general regulatory scope
-- from a protected-ground-specific statutory exception.
def rentalScope (ownerDuplex aided broker targetedAd : Bool) :=
  !ownerDuplex || aided || broker || targetedAd
def childGround (age : Nat) (pregnant custodyPending : Bool) :=
  decide (age < 18) || pregnant || custodyPending
abbrev childException (units age : Nat) (infirm hardship temporary ownerDuplex : Bool) :=
  (units ≤ 3 ∧ (65 ≤ age ∨ infirm = true) ∧ hardship = true) ∨
    temporary = true ∨ ownerDuplex = true

--@ 16262 16263 35600 | 自住双户出租时受补助、借助经纪或歧视性广告可恢复一般规章范围，但第十一项子女专门例外仍可命中 | 单元出租且业主居住另一单元；限§4(11)，广告和受助歧视等其他禁令另判
theorem generalNotSpecific (a b c : Bool) :
    (rentalScope true a b c = true ∧ childGround 10 false false = true ∧
      childException 2 35 false false false true) ↔
      a = true ∨ b = true ∨ c = true := by
  cases a <;> cases b <;> cases c <;> decide


--@ 16263 35600 | 怀孕与正在取得未成年子女合法监护的情形不以已有同住未成年人为限 | 单独考察儿童定义扩展；给定适格出租、未触发专门除外及居住人数限制
theorem expandedFamily (p c : Bool) :
    (childGround 18 p c = true ∧ childGround 17 false false = true) ↔
      p = true ∨ c = true := by cases p <;> cases c <;> decide


--@ 16262 16263 35600 | 因可能含铅而拒绝有儿童家庭的例示须另查小型住宅的老年或病弱居住者困难例外 | 非自住双户、非临租，有一名老人、无其他病弱者，给定儿童造成法定困难；只看第十一项
theorem olderResident (n age : Nat) :
    childException n age false true false false ↔ n ≤ 3 ∧ 65 ≤ age := by
  simp [childException]


def assistedRefusal (recipient status programRequirement : Bool) :=
  recipient && (status || programRequirement)

--@ 16262 16265 35600 | 即使业主自住双户，受补助者也可越过规章覆盖除外；仅项目强制要求造成的拒租不能因愿租给受助人而漏掉 | 已有合格住房补助、出租和法定差别行为，因果作为外部事实，非一般合同争议
theorem recipientDuplex (recipient : Bool) :
    (rentalScope true recipient false false = true ∧
      assistedRefusal recipient false true = true) ↔ recipient = true := by
  cases recipient <;> decide


def mortgageSummary (common additional : Bool) := (common, common || additional)

--@ 16266 35600 | 规章摘要列举抵押贷款六类理由，现行条文还明列性别认同等；将摘要作封闭清单恰漏仅有新增理由的案件 | 同一抵押贷款条款差别，给定合格贷款人和因果，common为共同理由，additional限性别认同或子女等明文项目
theorem summaryLoss (common additional : Bool) :
    ((mortgageSummary common additional).1 = false ∧
      (mortgageSummary common additional).2 = true) ↔
      common = false ∧ additional = true := by cases common <;> cases additional <;> decide


-- All ages below count completed anniversaries as of the same inquiry.
-- Later of conviction and completion of incarceration means smaller elapsed age.
-- 'recentAge' is the age of the most recent conviction of any offense including the target.
abbrev shielded (cut eventAge recentAge : Nat) : Prop :=
  cut ≤ eventAge ∧ cut ≤ recentAge

abbrev c_iii (years convictionAge releaseAge recentAge : Nat) :=
  shielded years (min convictionAge releaseAge) recentAge

--@ 16268 35600 | 轻罪询问的五年表与三年法同时改两个时钟，差集由事件年龄和最近任一定罪年龄中的较小者落在三至不足五年刻画 | 普通雇主初表后，排除列举首次轻罪及封存删除、其他授权及周年边界争议；年数按已满周年，未监禁令释放年龄等于定罪年龄
theorem bothClocks (v r a : Nat) :
    (c_iii 3 v r a ∧ ¬ c_iii 5 v r a) ↔
      3 ≤ min (min v r) a ∧ min (min v r) a < 5 := by
  unfold c_iii shielded; omega


--@ 16268 35600 | 旧表的五年禁止窗口所保护的记录全部也受三年规则保护，反向不成立 | 仅比较第九项第三支拒问义务，不将未受该支保护等同法律许可
theorem direction (v r a : Nat) :
    (c_iii 5 v r a → c_iii 3 v r a) ∧
      (c_iii 3 4 4 4 ∧ ¬ c_iii 5 4 4 4) := by
  unfold c_iii shielded; omega


--@ 16268 35600 | 只把事件年限改为三年而漏改再犯例外时，会漏掉事件已过三年、最近定罪已过三年不足五年的受保护记录 | 2018年第69章第103节两处修改的假想不完整实现，不声称实际系统如此
theorem missedException (e a : Nat) :
    (shielded 3 e a ∧ ¬ (3 ≤ e ∧ 5 ≤ a)) ↔ 3 ≤ e ∧ 3 ≤ a ∧ a < 5 := by
  unfold shielded; omega


--@ 16268 35600 | 目标轻罪已满六年而另一项定罪在四年前时，旧表与法条仍相异，不能只筛三至五年前的目标行为 | 目标轻罪无监禁，无更新定罪，另一项定罪不论种类，非首次列举项，未封存删除
theorem olderTarget : c_iii 3 6 6 4 ∧ ¬ c_iii 5 6 6 4 ∧ 5 ≤ (6 : Nat) := by decide


--@ 16268 35600 | 定罪六年前、刑满两年前时，忽略监禁结束日期会误把该记录纳入三年禁止分支 | 仅第三支，不推导可问；无其他定罪、无独立保护
theorem imprisonment : shielded 3 6 6 ∧ ¬ c_iii 3 6 2 6 := by decide


abbrev protectedNow (firstListed sealedOrExpunged : Bool) (v r a : Nat) :=
  firstListed = true ∨ sealedOrExpunged = true ∨ c_iii 3 v r a

--@ 16268 35600 | 三年内另有定罪可阻断第三支，不能抹去列举首次轻罪或封存删除记录的独立保护 | 仅已定罪者，给定封存删除符合法定范围，非其他特别授权
theorem independentProtection (f s : Bool) :
    protectedNow f s 6 6 1 ↔ f = true ∨ s = true := by
  simp [protectedNow, c_iii, shielded]


-- Compare an isolated change of the two cutoffs while holding all
-- currently independent protections fixed. This is not a historical restatement of §100S.
abbrev noticePresumption (cut : Nat) (otherTrigger : Bool) (v r a : Nat) :=
  otherTrigger = true ∨ c_iii cut v r a

--@ 16268 35600 44893 | 误套旧表的两个年限会传导到过失案不知情推定，另有独立触发时结果不变 | 固定现行第276章第100S条，只将雇主询问限制错接旧表，其他触发含封存、独立禁问及不得披露；不推定免除过失责任
theorem propagatedDifference (v r a : Nat) (other : Bool) :
    (noticePresumption 3 other v r a ∧ ¬ noticePresumption 5 other v r a) ↔
      other = false ∧ 3 ≤ min (min v r) a ∧ min (min v r) a < 5 := by
  cases other <;> simp [noticePresumption, c_iii, shielded]
  omega


abbrev formPermitted (disqualification bar : Bool) (v r a : Nat) :=
  (disqualification = true ∨ bar = true) ∧ ¬ c_iii 3 v r a

--@ 16268 35600 | 初始书面申请即使落入法定失格或禁雇例外，仍不能越过第九项单独禁止询问的四年前轻罪 | 限§4(9½)与(9)(iii)交叉，之后无新定罪，未把后续询问与初始书面申请混同
theorem initialForm (d b : Bool) :
    ¬ formPermitted d b 4 4 4 ∧ (formPermitted d b 2 2 2 ↔ d = true ∨ b = true) := by
  simp [formPermitted, c_iii, shielded]


def answerNoRecord (screening sealed100A : Bool) := screening && sealed100A

--@ 35600 44874 44893 | 已封存且适用申请说明的记录同时进入禁止询问与过失案推定，申请人可答无记录不等于雇主获准追问 | 仅成年按§100A已封存、无特别权限的私人雇主，以申请表筛选，未推定所有封存记录均销毁
theorem sealedNotPermission (v r a : Nat) (sealed100A : Bool) :
    (answerNoRecord true sealed100A = true ∧ protectedNow false sealed100A v r a ∧
      noticePresumption 3 sealed100A v r a) ↔ sealed100A = true := by
  cases sealed100A <;> simp [answerNoRecord, protectedNow, noticePresumption]


def transmitted (filed100A filed100B qualifyingOrder : Bool) :=
  filed100A || filed100B || qualifyingOrder

--@ 44874 44894 | §100A封存触发通知联邦机关及提出处理请求，不能推出联邦端已完成处理 | 只比较州内触发与联邦完成时间，外部执行为独立事实，不评价任何真实数据库
theorem notifyNotCompleted (sealed100A done : Bool) :
    (answerNoRecord true sealed100A = true ∧
     transmitted sealed100A false false = true ∧ done = false) ↔
      sealed100A = true ∧ done = false := by
  cases sealed100A <;> simp [transmitted, answerNoRecord]


--@ 35600 35608 | 同一未监禁、无后续定罪的非列举轻罪，求职三年与入学超过五年在第四周年给出不同的第三支判断 | 仅比较拒绝询问事由，无首次列举例外、封存删除或其他禁令，不将不命中解释为可问
theorem employmentVsEducation :
    let educational := fun (years : Nat) (sentenced recent : Bool) =>
      5 < years ∧ sentenced = false ∧ recent = false
    c_iii 3 4 4 4 ∧ ¬ educational 4 false false ∧
      educational 6 false false ∧ ¬ educational 6 true false := by decide


-- Two kinds of partial update. An event can be recent because of release,
-- even though no conviction of any kind was recent.
abbrev patched (eventCut otherCut eventAge latestAge : Nat) :=
  eventCut ≤ eventAge ∧ otherCut ≤ latestAge

--@ 16268 35600 | 修法后只改一般门槛或只改例外门槛，两个错误实现各有对方不会漏的情形 | 第一个例子目标轻罪六年、另罪四年；第二个定罪六年、四年前刑满，无其他定罪
theorem independentChanges :
    patched 5 3 6 4 ∧ ¬ patched 3 5 6 4 ∧
    patched 3 5 4 6 ∧ ¬ patched 5 3 4 6 ∧
    c_iii 3 6 6 4 ∧ c_iii 3 6 4 6 := by decide


--@ 16268 35600 | 两种局部更新单独测都看不出变化，但合并后才触发禁止的区域恰为两个年龄都在三至不足五年 | 比较四个版本，定罪和释放取较近者，最近任一定罪包括目标，排除独立保护
theorem jointOnly (e a : Nat) :
    (¬ patched 5 5 e a ∧ ¬ patched 3 5 e a ∧ ¬ patched 5 3 e a ∧ patched 3 3 e a)
      ↔ (3 ≤ e ∧ e < 5) ∧ (3 ≤ a ∧ a < 5) := by
  unfold patched; omega


--@ 16268 35600 | 仅一次四年前轻罪、无监禁和无新定罪形成真实可实现的双改才变化输入 | 假定后续面试，普通未封存的非列举轻罪，非实案；比较局部禁问触发而非许可
theorem singleRecordJoint :
    ¬ patched 5 5 4 4 ∧ ¬ patched 3 5 4 4 ∧ ¬ patched 5 3 4 4 ∧
      patched 3 3 4 4 := by decide


--@ 16268 35600 44893 | 过失案不知情推定在年限更换后保持不变的充要条件是有独立事由或较短年龄在变更区外 | 比较同一现行推定错接旧表与正确转引，未给历史案件追溯适用新法
theorem invariantPresumption (v r a : Nat) (other : Bool) :
    (noticePresumption 3 other v r a ↔ noticePresumption 5 other v r a) ↔
     other = true ∨ min (min v r) a < 3 ∨ 5 ≤ min (min v r) a := by
  cases other <;> simp [noticePresumption, c_iii, shielded]
  omega

end MA.MCAD51

#print axioms MA.MCAD51.periodInversion
#print axioms MA.MCAD51.holidayDifference
#print axioms MA.MCAD51.housingAmendment
#print axioms MA.MCAD51.sixMonths
#print axioms MA.MCAD51.mediationBound
#print axioms MA.MCAD51.mediationPrivacy
#print axioms MA.MCAD51.earlyAuthorization
#print axioms MA.MCAD51.writtenAppeal
#print axioms MA.MCAD51.appealWitness
#print axioms MA.MCAD51.electronicNotice
#print axioms MA.MCAD51.independentGrounds
#print axioms MA.MCAD51.reverseDefault
#print axioms MA.MCAD51.answerStillNeeded
#print axioms MA.MCAD51.noRevival
#print axioms MA.MCAD51.publishNotTalks
#print axioms MA.MCAD51.staffNotQuorum
#print axioms MA.MCAD51.abstention
#print axioms MA.MCAD51.requiredThird
#print axioms MA.MCAD51.distinctPower
#print axioms MA.MCAD51.procedureIntersection
#print axioms MA.MCAD51.shorterNotice
#print axioms MA.MCAD51.defaultNotEmergency
#print axioms MA.MCAD51.motionGate
#print axioms MA.MCAD51.adultServer
#print axioms MA.MCAD51.certificateOverlap
#print axioms MA.MCAD51.headingLimit
#print axioms MA.MCAD51.noticeNotAll
#print axioms MA.MCAD51.portalRelief
#print axioms MA.MCAD51.languageChannel
#print axioms MA.MCAD51.representationEnds
#print axioms MA.MCAD51.pageDifference
#print axioms MA.MCAD51.conferenceNotOrder
#print axioms MA.MCAD51.sanctionStage
#print axioms MA.MCAD51.appealClock
#print axioms MA.MCAD51.noticeNotStay
#print axioms MA.MCAD51.feeRoute
#print axioms MA.MCAD51.twoFinalLabels
#print axioms MA.MCAD51.priorityModel
#print axioms MA.MCAD51.purposesDiffer
#print axioms MA.MCAD51.feesAndService
#print axioms MA.MCAD51.twoEnforcementClocks
#print axioms MA.MCAD51.demandLag
#print axioms MA.MCAD51.reportRequired
#print axioms MA.MCAD51.complaintAccess
#print axioms MA.MCAD51.filesDiffer
#print axioms MA.MCAD51.ownComplaint
#print axioms MA.MCAD51.smallFirmTraining
#print axioms MA.MCAD51.trainingFee
#print axioms MA.MCAD51.legacyRate
#print axioms MA.MCAD51.severableCharge
#print axioms MA.MCAD51.staffHours
#print axioms MA.MCAD51.generalNotSpecific
#print axioms MA.MCAD51.expandedFamily
#print axioms MA.MCAD51.olderResident
#print axioms MA.MCAD51.recipientDuplex
#print axioms MA.MCAD51.summaryLoss
#print axioms MA.MCAD51.bothClocks
#print axioms MA.MCAD51.direction
#print axioms MA.MCAD51.missedException
#print axioms MA.MCAD51.olderTarget
#print axioms MA.MCAD51.imprisonment
#print axioms MA.MCAD51.independentProtection
#print axioms MA.MCAD51.propagatedDifference
#print axioms MA.MCAD51.initialForm
#print axioms MA.MCAD51.sealedNotPermission
#print axioms MA.MCAD51.notifyNotCompleted
#print axioms MA.MCAD51.employmentVsEducation
#print axioms MA.MCAD51.independentChanges
#print axioms MA.MCAD51.jointOnly
#print axioms MA.MCAD51.singleRecordJoint
#print axioms MA.MCAD51.invariantPresumption
