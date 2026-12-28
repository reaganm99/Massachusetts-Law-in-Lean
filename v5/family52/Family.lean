import Std
namespace MA.Family52.Family
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section23C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section23D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section26C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section26D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section29B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section29C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section29D
-- https://www.mass.gov/regulations/110-CMR-1000-fair-hearings-and-grievances
-- https://www.mass.gov/regulations/110-CMR-2300-services-for-young-adults
-- https://www.mass.gov/regulations/110-CMR-400-intake
-- https://www.mass.gov/regulations/110-CMR-600-case-reviews
-- https://www.mass.gov/regulations/110-CMR-700-services

/- Status of two *specific* choices for a recurring child's Title II payment.
   DCF is the representative payee. The retention would reimburse Massachusetts
   for foster placement. Assume a sufficient placement charge, no other restriction.
   Units: whole dollars, check of 10*k. At PNA = 0 choose 9*k for reimbursement
   and k for the PNA; at PNA = 2000 choose the regulation's full option.
   Neither an enumeration of all options nor a factual finding of retention. -/
def oldOption (pna k keep : Nat) : Prop :=
  0 < k ∧ ((pna = 0 ∧ k ≤ 2000 ∧ keep = 9*k) ∨ (pna = 2000 ∧ keep = 10*k))

def blocked (day keep : Nat) (covered role placement : Prop) : Prop :=
  739433 ≤ day ∧ covered ∧ role ∧ placement ∧ 0 < keep

--@ 5683 33131 | 代表收款人按零余额九成分配或满额全取这两个候选方案偿付州寄养安置费时，第23D(f)的禁止恰从2025年7月1日覆盖二者 | 已认定是受保联邦款和州安置费，整十美元支票，不断言实际扣款
theorem exclusionDate (day pna k keep : Nat) (h : oldOption pna k keep) :
    blocked day keep True True True ↔ 739433 ≤ day := by
  unfold oldOption at h
  simp [blocked]
  omega

--@ 5683 33131 | 同一千美元款项下，零余额九百和满额一千两项文义选项均被禁止，放弃扣取不触发该禁令 | 2026年12月28日，零扣取不表示其余资金管理义务已履行
theorem sameCheck :
    oldOption 0 100 900 ∧ oldOption 2000 100 1000 ∧
    blocked 739978 900 True True True ∧ blocked 739978 1000 True True True ∧
    ¬ blocked 739978 0 True True True := by
  simp [oldOption, blocked]

--@ 5683 33131 | 同日同款只改变用途，九成选项触发禁止当且仅当该扣取用于州寄养安置费 | 仅检验(f)首句，其他用途仍须独立审查
theorem purposeGate (k : Nat) (h : oldOption 0 k (9*k)) (purpose : Prop) :
    blocked 739978 (9*k) True True purpose ↔ purpose := by
  unfold oldOption at h
  have hp : 0 < 9*k := by omega
  simp [blocked, hp]

def federalGate (eligibilityImpact amountImpact : Prop) : Prop :=
  ¬ eligibilityImpact ∧ ¬ amountImpact
--@ 33131 | 联邦寄养报销不影响资格但影响金额时，单查资格的算法会放行，准确刻画这类漏检 | (b)仅为向联邦申请报销的必要门槛，独立于挪用儿童福利禁令
theorem federalMiss (e a : Prop) :
    (¬ e ∧ ¬ federalGate e a) ↔ ¬ e ∧ a := by
  unfold federalGate
  grind

--@ 33131 | 若将不同款统一推迟到2027年，漏检九成州安置费扣取的日期区间为两生效日之间 | 仅比较(f)与(d)(h)(i)明订的生效日，不排除提前实施的努力义务
theorem delayedSwitch (day k : Nat) (h : 0 < k) :
    (blocked day (9*k) True True True ∧ ¬ (739982 ≤ day ∧ 0 < 9*k)) ↔
      739433 ≤ day ∧ day ≤ 739981 := by
  simp [blocked]
  omega

def mayApplyPayee (paid applying : Prop) : Prop := paid ∨ applying
def applicationDuty (determined cause : Prop) : Prop := determined ∨ cause
--@ 5683 33131 | 无先前给付且尚未提出申请时，有理由相信可能符合资格即须为儿童申请，提出申请后又打开代收申请路径 | (b)(c)及4.05(1)指定安置儿童，代收申请仍须考虑团聚与利益，不等于获准
theorem firstApplication (determined cause : Prop) :
    (applicationDuty determined cause ∧ ¬ determined ∧ ¬ mayApplyPayee False False ∧
       mayApplyPayee False (applicationDuty determined cause)) ↔ ¬ determined ∧ cause := by
  unfold applicationDuty mayApplyPayee
  grind

/- Participation under chapter 119. Fix an actual §26 hearing with a petition. -/
def mayTestify (foster pre : Prop) (months : Nat) : Prop := (foster ∨ pre) ∧ 6 ≤ months
def mustInform (foster pre relative : Prop) : Prop := foster ∨ pre ∨ relative
--@ 33125 33145 | 就当前照护者而言，通知和陈述权覆盖而第21A明列证言路径未覆盖，恰为单纯亲属或未满六月的寄养及预收养照护者 | 固定第26条听证，通知不授予当事人地位，证言路径未覆盖不推断排除证据
theorem voiceAndEvidence (f p r : Prop) (m : Nat) :
    (mustInform f p r ∧ ¬ mayTestify f p m) ↔
      (r ∧ ¬ f ∧ ¬ p) ∨ ((f ∨ p) ∧ m < 6) := by
  unfold mustInform mayTestify
  have h : m < 6 ↔ ¬ (6 ≤ m) := by omega
  rw [h]
  grind

def possibleWarrant (entryRefused obstructed swornComplaint : Prop) : Prop :=
  (entryRefused ∨ obstructed) ∧ swornComplaint
--@ 33126 | 拒绝入内与阻挠移出是独立投诉事由，误作合取的漏检恰为已宣誓投诉且仅发生一种阻碍 | 有管辖权法官可签发，不自动签发或当然允许移出
theorem impediments (r o s : Prop) :
    (possibleWarrant r o s ∧ ¬ (r ∧ o ∧ s)) ↔ s ∧ ((r ∧ ¬ o) ∨ (o ∧ ¬ r)) := by
  unfold possibleWarrant
  grind

def compliantIntake (bornListed committedListed accepted : Prop) : Prop :=
  (bornListed → accepted) ∧ (accepted → bornListed ∨ committedListed)
--@ 33128 | 仅在母亲符合收押项而不符合出生项时，接收与不接收两种选择均在第23A条路径内 | 逐一按两份机构名单预判，不排除其他法源，接收后另审安置
theorem discretionOnly (b c : Prop) :
    (compliantIntake b c True ∧ compliantIntake b c False) ↔ c ∧ ¬ b := by
  unfold compliantIntake
  grind

def delivered (online applying kinPlacing applicationCopy placementCopy : Prop) : Prop :=
  online ∧ (applying → applicationCopy) ∧ (kinPlacing → placementCopy)
--@ 33130 | 即便在网上公布并于申请期交付，若漏掉安置期交付，欠缺当且仅当涉及亲属寄养安置 | (a)分别记录相应阶段交付，未决定两阶段恰巧重叠时是否须重复交付
theorem deliveryStage (app kin : Prop) :
    ¬ delivered True app kin True False ↔ kin := by
  unfold delivered
  grind

/- Days, hours, months and years below are *separate* elapsed calendars.
   Date arithmetic on unlike units uses already converted cutoffs. -/
def vpaNeedsPetition (durationDays : Nat) : Prop := 180 < durationDays
def probateRoute (duration sixMonthDay : Nat) (needed independent consent : Prop) : Prop :=
  sixMonthDay < duration ∧ needed ∧ independent ∧ consent
--@ 5684 33127 | 六个日历月长于180天时，须为延长申请而第23条超六月要件尚未满足的日期区间 | 普通未成年人自愿协议，固定延长必要且与父母不适格无关并获同意，比较拟安置总长，不据此推断不能提前申请
theorem dayMonthGap (days anniversary : Nat) :
    (vpaNeedsPetition days ∧ ¬ probateRoute days anniversary True True True) ↔
      181 ≤ days ∧ days ≤ anniversary := by
  simp [vpaNeedsPetition, probateRoute]
  omega

def minorDisclosure (hours : Nat) (agrees safe : Prop) : Prop := hours ≤ 72 ∧ agrees ∧ safe
--@ 5684 | 成熟未成年人独签协议时，已通知签署及安置不等于有权知悉地点，缺一许可条件即不满足例外 | 仅在不足18岁者独签的72小时期间内检验地点条件，安全指部门认定告知不违背最佳利益
theorem protectedLocation (hours : Nat) (h : hours ≤ 72) (agrees safe : Prop) :
    ¬ minorDisclosure hours agrees safe ↔ ¬ agrees ∨ ¬ safe := by
  unfold minorDisclosure
  grind

def afterAffirmance (notice decision endDay : Nat) : Prop :=
  notice + 30 ≤ endDay ∧ decision + 14 ≤ endDay
--@ 5684 | 部门书面通知后的三十日和维持决定后的十四日均为下限，仅当决定晚于通知后第十六日时原最早日才不够 | 已及时请求听证且维持决定，通知合规，无离开或其他终止原因，不涵盖个人主动终止
theorem lateDecision (notice decision : Nat) :
    ¬ afterAffirmance notice decision (notice + 30) ↔ notice + 16 < decision := by
  unfold afterAffirmance
  omega

def dcfInterview (lawOfficer contact agrees specialAndBest : Prop) : Prop :=
  ¬ lawOfficer ∧ ((contact ∧ agrees) ∨ (¬ contact ∧ specialAndBest))
--@ 5685 | 已尽合理联系义务且确有特殊情况并有利于儿童，普通面谈仅在联系上且父母反对时受阻，执法面谈仍无部门代为同意权 | 未成年自愿安置，排除部门社工面谈，执法限警员或地区检察官代表，父母本人决定另论
theorem interviewOverride (contact agrees : Prop) :
    (¬ dcfInterview False contact agrees True ↔ contact ∧ ¬ agrees) ∧
    ¬ dcfInterview True contact agrees True := by
  unfold dcfInterview
  grind

def firstReview (transfer plusYear : Nat) : Nat := max (transfer+60) plusYear
--@ 33127 | 特别程序取转责六十日与首次安置十二个月中较晚者，误用较早者会误报且恰落在两个截止日之间 | (a)(1)首次听证后的长期安置听证，输入为折算日序，未触发第29B(d)项
theorem tooEarly (t y d : Nat) :
    (d ≤ firstReview t y ∧ ¬ d ≤ min (t+60) y) ↔
      (t+60 < d ∧ d ≤ y) ∨ (y < d ∧ d ≤ t+60) := by
  unfold firstReview
  omega

--@ 33127 5729 | 在两条自愿安置公式均适用且初始安置周年日相同的假设下，法院转责日和取得监护日不同也可能得出同一期限 | 仅公式对读，不将责任和监护视为同义，不修复6.03转引或推定两程序在个案并存
theorem dateSensitivity (transfer custody y : Nat) :
    firstReview transfer y = firstReview custody y ↔
    transfer = custody ∨ (transfer+60 ≤ y ∧ custody+60 ≤ y) := by
  unfold firstReview
  omega

def panelScope (ordered surrender voluntary atHome : Prop) : Prop :=
  (ordered ∨ surrender ∨ voluntary) ∧ ¬ atHome
def reviewAfterReturn (custody : Prop) (monthsAtHome : Nat) : Prop :=
  custody ∧ monthsAtHome < 6
--@ 5727 5729 | 法院交部门监护且已回家者，复核日不在寄养审查小组范围但仍须长期安置听证的居家月份恰为0至5 | 持续监护、未成年，完整月龄，第6.01条只判适用范围，不推断其他审查可以省略
theorem homeReview (m : Nat) :
    (¬ panelScope True False False True ∧ reviewAfterReturn True m) ↔ m ≤ 5 := by
  simp [panelScope, reviewAfterReturn]
  omega

def copyReport (recipient surrender terminated : Prop) : Prop :=
  recipient ∧ ¬ surrender ∧ ¬ terminated
--@ 5729 | 仅按代理律师名册发送长期安置报告，错误纳入的家长代理恰为签署收养交付或亲权已被法院终止者的代理 | 限该父母或单独代理该父母的律师，不影响其他当事人的送达
theorem reportCarveout (s t : Prop) :
    ¬ copyReport True s t ↔ s ∨ t := by
  unfold copyReport
  grind

/- Court route. Statutory emergency initial order and Rule 9 hearing clocks
   below have different objects. Each offset is computed from its own origin. -/
def emergency (sworn actual danger necessity : Prop) (orderHours : Nat) : Prop :=
  sworn ∧ (actual ∨ danger) ∧ necessity ∧ orderHours ≤ 72
--@ 33132 | 只查已经发生严重虐待或忽视的实现，在其余条件相同时漏掉且仅漏掉迫在眉睫危险这一独立路径 | 已具管辖且宣誓后法院达到合理根据标准，紧急移出必要，限最初命令，非自动移出
theorem dangerOnly (a d n : Prop) (h : Nat) :
    (emergency True a d n h ∧ ¬ (a ∧ n ∧ h ≤ 72)) ↔
      ¬ a ∧ d ∧ n ∧ h ≤ 72 := by
  unfold emergency
  grind

def publication (unknownIdentity unknownWhere : Prop) (week1 week2 week3 : Nat) : Prop :=
  (unknownIdentity ∨ unknownWhere) ∧ 0 < week1 ∧ 0 < week2 ∧ 0 < week3
--@ 33132 | 身份已知而下落不明时三期均有公告必有三次，三次集中同一周仍不能满足逐周要求 | 假定法院要求的报纸格式，连续三个指定周，计每周是否至少出现一次，不裁定多登效力
theorem successiveWeeks (i j k : Nat) (h : publication False True i j k) :
    3 ≤ i+j+k ∧ ¬ publication False True 3 0 0 := by
  unfold publication at *
  grind

def particularPerson (individual studied qualified : Prop) : Prop :=
  individual ∧ studied ∧ qualified
def organization (agencyOrOrganization authorized : Prop) : Prop :=
  agencyOrOrganization ∧ authorized
def interimOption (suitable licensedAgency department : Prop) : Prop :=
  suitable ∨ licensedAgency ∨ department
--@ 33132 33133 33134 | 对非机构自然人，按第24条所指(ii)机构类别筛查，和按(i)经研究合格人员筛查不同，且第25条待审适格个人路径可用 | 假设适格人与机构不重合，只做转引灵敏度检验，不更正立法或裁定紧急移交个人的效力
theorem referenceSensitivity (isOrg studied qualified authorized suitable : Prop) :
    (particularPerson (¬ isOrg) studied qualified ∧ ¬ organization isOrg authorized ∧
      interimOption suitable False False) ↔ ¬ isOrg ∧ studied ∧ qualified ∧ suitable := by
  unfold particularPerson organization interimOption
  grind

def parentWaiver (formSigned selfRepresented certified colloquyAndFinding : Prop) : Prop :=
  formSigned ∧ (selfRepresented ∨ certified) ∧ colloquyAndFinding
def parentHearingClock (waived : Prop) (startHrs finishDays : Nat) : Prop :=
  waived ∨ (startHrs ≤ 72 ∧ finishDays ≤ 30)
--@ 33132 | 首次紧急命令与听证开庭各在72小时内，未放弃的听证仍会因结束延至第31日或更迟而不符合规则 | 第24条结合少年法院规则9(A)，普通非ICWA案，独立法定折算时钟，不断言初始命令自动续期
theorem hearingEnd (orderH startH finishD : Nat) (ho : orderH ≤ 72) (hs : startH ≤ 72) :
    (emergency True True False True orderH ∧ ¬ parentHearingClock False startH finishD) ↔
    31 ≤ finishD := by
  simp [emergency, parentHearingClock, ho, hs]
  omega

--@ 33132 | 仅就同一家长，律师证明缺失影响放弃效力恰在已有签字及法庭认定且由律师代理时 | 规则9(B)指定表格与律师证明内容均按规则先判，排除儿童和其余当事人权利
theorem certificationGap (f s c : Prop) :
    (parentWaiver f s True c ∧ ¬ parentWaiver f s False c) ↔ f ∧ ¬ s ∧ c := by
  unfold parentWaiver
  grind

def effortTarget (kin nominee : Prop) (day : Nat) : Prop := kin ∨ nominee ∨ day ≤ 21
def nominationLimit (day : Nat) : Prop := day ≤ 42
--@ 33132 33133 | 已保留第三方提名听证时，仍在六周内但未达到三周尽力目标的精确条件 | 第24、25条结合规则9(C)，从放弃或听证结案折算，未达目标不等于违反尽力义务
theorem thirdPartyWindow (k n : Prop) (d : Nat) :
    (nominationLimit d ∧ ¬ effortTarget k n d) ↔
      ¬ k ∧ ¬ n ∧ 22 ≤ d ∧ d ≤ 42 := by
  unfold nominationLimit effortTarget
  grind

def reportAuthor (investigated expert dcf approved : Prop) : Prop :=
  investigated ∧ (expert ∨ dcf ∨ approved)
def proceed (id service notified report : Prop) : Prop :=
  id ∧ service ∧ notified ∧ report
--@ 33125 33132 33134 | 调查人员实际调查并提交宣誓报告后，仅认专家的证据筛查会漏掉非专家但具部门身份或合格机构身份的路径 | 假定第24条适格任命且第26(a)身份送达和通知均已具备，不等于事实获得认定
theorem investigator (e d a : Prop) :
    (proceed True True True (reportAuthor True e d a) ∧
      ¬ proceed True True True e) ↔ ¬ e ∧ (d ∨ a) := by
  unfold proceed reportAuthor
  grind

def initialSpecial (underOne parentConsent petitionOne petitionTwo : Prop) : Prop :=
  underOne ∧ parentConsent ∧ (petitionOne ∨ petitionTwo)
def ordinaryCertificate (dcf special : Prop) : Prop := dcf ∧ ¬ special
--@ 33127 33133 33144 | 第25条交部门监护并非自动适用自愿安置的初次审查特例，仅以既有自愿安置和同意替代指定申请路径会漏掉普通审查 | 只问初次审查类型，固定待审交部门监护，非判断合理努力实际达到，不能把临时令当第23(a)申请
theorem placementCertification (v c : Prop) :
    (ordinaryCertificate True (initialSpecial v c False False) ∧
      ¬ ordinaryCertificate True (v ∧ c)) ↔ v ∧ c := by
  unfold ordinaryCertificate initialSpecial
  grind

def effortsExcused (abandon sibling crime aggravated : Prop) : Prop :=
  abandon ∨ sibling ∨ crime ∨ aggravated
def needsPermanencySoon (notRequired : Prop) (elapsed : Nat) : Prop :=
  notRequired ∧ 30 < elapsed
--@ 33143 33144 | 法院据法认定无需合理努力后逾30日仍未召开长期安置听证，若只查遗弃与定罪会漏掉两组事由 | 第29C四项均须法院认定，非努力未达标，假设未在同一次听证完成，排除另有先到期的审查
theorem shortenedClock (a s c g : Prop) (d : Nat) :
    (needsPermanencySoon (effortsExcused a s c g) d ∧
      ¬ needsPermanencySoon (a ∨ c) d) ↔
    ¬ a ∧ ¬ c ∧ (s ∨ g) ∧ 31 ≤ d := by
  unfold needsPermanencySoon effortsExcused
  grind

def deemedEntry (removal finding : Nat) : Nat := min finding (removal+60)
--@ 33134 | 已有首次合格司法认定时，若迟于移出后60日，单用认定日将推迟入寄养计时，推迟量可精确算出 | (b)(4)仅为十五个月路径计算起点，不折算一个月为固定天数
theorem entryDifference (removal finding : Nat) :
    finding - deemedEntry removal finding = finding - (removal + 60) := by
  unfold deemedEntry
  omega

def filing (abandon crime : Prop) (monthsIn22 : Nat)
    (relative documented servicesMissing effortsRequired : Prop) : Prop :=
  (abandon ∨ crime ∨ 15 ≤ monthsIn22) ∧
    ¬ (relative ∨ documented ∨ (servicesMissing ∧ effortsRequired))
def explicitGround (abandon crime : Prop) : Prop := abandon ∨ crime
--@ 33134 | 单论第26(b)(4)明文末句的遗弃或定罪事由，两者均无时仍可能有申请义务，充要条件含十五个月与三项豁免 | 最近22月内已计国家监护寄养月数，必要服务未按期提供按案卷认定，排除其他实体事由
theorem filingNotMerits (a c r doc missing req : Prop) (m : Nat) (bound : m ≤ 22) :
    (filing a c m r doc missing req ∧ ¬ explicitGround a c) ↔
      ¬ a ∧ ¬ c ∧ 15 ≤ m ∧ m ≤ 22 ∧ ¬ r ∧ ¬ doc ∧ (¬ missing ∨ ¬ req) := by
  unfold filing explicitGround
  grind

--@ 33134 33144 | 仅就月份触发、服务欠缺且没有其他豁免，法院依法认定免除努力时，服务欠缺本身不解除申请义务 | 固定无遗弃和定罪，考察涉手足既往裁判或加重情形，未从未尽努力推导免除
theorem effortInteraction (s g : Prop) (m : Nat) (bound : m ≤ 22) :
    filing False False m False False True (¬ effortsExcused False s False g) ↔
      15 ≤ m ∧ m ≤ 22 ∧ (s ∨ g) := by
  unfold filing effortsExcused
  grind

--@ 33134 | 亲属照护可解除申请义务而遗弃或列举定罪仍构成明示事由 | 限(b)(4)申请义务与末句事由，非自动免除同意或终止亲权
theorem relativeGround (a c : Prop) :
    (explicitGround a c ∧ ¬ filing a c 15 True False False True) ↔ a ∨ c := by
  unfold explicitGround filing
  grind

def mandatoryOrder (age : Nat) (adjudged best : Prop) : Prop :=
  age < 12 ∧ adjudged ∧ best
--@ 33134 | 将未满十二误作不超过十二会新增且仅新增已满十二岁且满足裁判与最佳利益的个案 | (b)(4)强制下令分支，年龄为整周岁，未排除裁量或其他法律上的必要要件
theorem underTwelve (age : Nat) (a b : Prop) :
    (age ≤ 12 ∧ a ∧ b ∧ ¬ mandatoryOrder age a b) ↔ age = 12 ∧ a ∧ b := by
  unfold mandatoryOrder
  grind

def normalFinal (elapsed : Nat) (progress : Prop) : Prop :=
  elapsed ≤ 15 ∨ (progress ∧ ∃ extension : Nat, 1 ≤ extension ∧ extension ≤ 3 ∧ elapsed ≤ 15+extension)
--@ 33134 | 在普通终局期限下，超过十五个月仍存在一次合法延长覆盖该月份的可能恰为有法定书面进展认定且不晚于第十八月 | (c)无特别情形书面认定，按月边界计算，可延长不等于已延长，迟延不推出丧失管辖
theorem oneExtension (m : Nat) (p : Prop) :
    (15 < m ∧ normalFinal m p) ↔ 16 ≤ m ∧ m ≤ 18 ∧ p := by
  unfold normalFinal
  constructor
  · rintro ⟨hm, h | ⟨hp, e, _, he, h⟩⟩
    · omega
    · exact ⟨by omega, by omega, hp⟩
  · rintro ⟨hm, h, hp⟩
    exact ⟨by omega, Or.inr ⟨hp,3, by decide, by decide,h⟩⟩

def barredBasis (foreignRemoval protectedCare independentAbuse : Prop) : Prop :=
  foreignRemoval ∧ protectedCare ∧ ¬ independentAbuse
--@ 33134 | 将外州因允许寻求或接受法定性别肯认医疗而移出的排除规则绝对化，过度排除恰涉及行为另构成本州虐待或忽视 | 2025年11月5日后第26(d)，只问这一依据的排除，独立事实与实体判断另行审查
theorem independentGround (f p a : Prop) :
    (f ∧ p ∧ ¬ barredBasis f p a) ↔ f ∧ p ∧ a := by
  unfold barredBasis
  grind

def rejectApplication (listed certainOther recent : Prop) : Prop :=
  listed ∨ (certainOther ∧ recent)
--@ 33135 | 若对所有列明重罪一律加入五年限制，漏掉且仅漏掉(f)内且非最近五年的案件 | 法院已作相应认定，按行为时间预判，(g)限特定人身或毒品重罪，其他定罪仍另有审查
theorem lookbackError (listed other recent : Prop) :
    (rejectApplication listed other recent ∧ ¬ ((listed ∨ other) ∧ recent)) ↔
      listed ∧ ¬ recent := by
  unfold rejectApplication
  grind

def fingerprints (applicant household : Prop) (age : Nat) : Prop :=
  applicant ∨ (household ∧ 15 ≤ age)
--@ 33135 5801 | 新寄养或预收养许可初审若仅按申请人名册安排全国指纹核验，会遗漏非申请人的年满十五岁的同住成员 | 含恰满十五岁，7.107仅作申请人步骤参照，不主张规章穷尽全部审查，州库另查
theorem householdGap (app member : Prop) (age : Nat) :
    (fingerprints app member age ∧ ¬ app) ↔ member ∧ ¬ app ∧ 15 ≤ age := by
  unfold fingerprints
  grind

def grandparentVisit (request courtAdverse deptAdverse : Prop) : Prop :=
  request ∧ ¬ (courtAdverse ∨ deptAdverse)
--@ 33136 | 在符合主体范围的家庭寄养中，请求祖辈探视后，误要求部门和法院均认定不利才排除会误纳仅有一方作不利认定的情形 | (a)合理探视与安排，仅限依法考虑服务目标及关系后的有效认定，不裁判复议竞合
theorem competingFindings (c d : Prop) :
    (¬ (c ∧ d) ∧ ¬ grandparentVisit True c d) ↔ (c ∧ ¬ d) ∨ (d ∧ ¬ c) := by
  unfold grandparentVisit
  grind

def parentSiblingPetition (parent decree surrender : Prop) : Prop :=
  parent ∧ ¬ (decree ∨ surrender)
def judgeNeededForEnding (ordered disposed : Prop) : Prop := ordered ∧ ¬ disposed
--@ 33136 5824 | 若裁判或交付均已使收养同意及通知权消灭，第26B父母申请手足探视路径与7.128终止亲子探视的特定司法审查门槛同步改变 | 分别审两种探视，在部门依申请获法院监护且两项处分法律效果已核实时比较，不推断探视自动终止
theorem visitGate (decree surrender : Prop) :
    (¬ parentSiblingPetition True decree surrender ∧
      ¬ judgeNeededForEnding True (decree ∨ surrender)) ↔ decree ∨ surrender := by
  unfold parentSiblingPetition judgeNeededForEnding
  grind

def receiveSummary (agent employs : Prop) : Prop := agent ∧ employs
def supplySummary (contracted employs : Prop) : Prop := contracted ∧ employs
--@ 33137 | 同一机构接收与供给照护者履历信息两项条件有别，接收条件具备而供给条件未具备的精确分类 | 将代理与签约作为独立待查事实，未断言无合同代理必然存在，供给指部门应要求提供并维护
theorem informationDirection (a c e : Prop) :
    (receiveSummary a e ∧ ¬ supplySummary c e) ↔ a ∧ e ∧ ¬ c := by
  unfold receiveSummary supplySummary
  grind

def breedOnly (breed otherGround : Prop) : Prop := breed ∧ ¬ otherGround
--@ 33138 | 即使存在既往危险行为记录，若并未作为实际理由，仍不能仅凭犬种限制安置 | (a)区分有记录、可考虑和实际依据，未推出只要另有理由即可限制
theorem reasonVersusRecord (record used : Prop) :
    (breedOnly True used ∧ ¬ breedOnly True record) ↔ record ∧ ¬ used := by
  unfold breedOnly
  grind

def ivNotice (ivFiled parentNow childNow parentPast childPast : Prop) : Prop :=
  ¬ ivFiled ∧ (parentNow ∨ childNow ∨ parentPast ∨ childPast)
--@ 33140 | 仅查当前公共援助时，漏掉父母或儿童曾领取且非IV-D机构发起的抚养支持案件 | (b)仅通知及允许介入，非强制介入
theorem formerAssistance (iv p c q r : Prop) :
    (ivNotice iv p c q r ∧ ¬ ivNotice iv p c False False) ↔
      ¬ iv ∧ ¬ p ∧ ¬ c ∧ (q ∨ r) := by
  unfold ivNotice
  grind

def counselAndPlan (filing appear assigned distributed : Nat) : Prop :=
  assigned ≤ filing+14 ∧ distributed ≤ appear+45
--@ 33141 | 许可机构先立案后出庭，一律从出庭起算会误放迟派律师且计划按时送达者，准确给出误差区间 | 涉无力聘请律师的家长，固定许可机构立案触发及其后提交出庭文件时点，不将部门独自参与套用十四日
theorem distinctOrigins (file appear assigned sent : Nat) :
    (counselAndPlan appear appear assigned sent ∧ ¬ counselAndPlan file appear assigned sent) ↔
      file+14 < assigned ∧ assigned ≤ appear+14 ∧ sent ≤ appear+45 := by
  unfold counselAndPlan
  grind

def assessed (noCustody indigent contribution : Prop) : Prop :=
  ¬ noCustody ∧ (¬ indigent ∨ (indigent ∧ contribution))
def flat (noCustody indigent : Prop) : Prop := ¬ noCustody ∧ ¬ indigent
--@ 33142 | 仍须分担但不适用固定三百美元的家长恰为无失监裁判且虽贫困仍可分担者 | 未独立未成年人的刑事程序，公费指派律师，排除被指为受害人的家长，合理金额另定
theorem contributionOnly (excluded indigent canPay : Prop) :
    (assessed excluded indigent canPay ∧ ¬ flat excluded indigent) ↔
      ¬ excluded ∧ indigent ∧ canPay := by
  unfold assessed flat
  grind

def transitionTopics (months : Nat) : Prop := 17*12+9 ≤ months
def adultServices (months : Nat) : Prop := 14*12 ≤ months
--@ 33143 | 长期安置计划须讨论成年过渡服务但尚未达到讨论过渡计划状态与议题的年龄段为满十四岁至未满十七岁九个月 | 部门监护或负责下的儿童，第29B(c)，仅年龄触发，不排除提前准备
theorem transitionAges (m : Nat) :
    (adultServices m ∧ ¬ transitionTopics m) ↔ 168 ≤ m ∧ m ≤ 212 := by
  unfold adultServices transitionTopics
  omega

def maternalChannel (eligible dcf other : Prop) : Prop := eligible ∧ (dcf ∨ other)
--@ 33129 | 以部门自有资源为先决条件，会遗漏符合该条母亲范围且仅有其他适当机构资源的服务渠道 | 仅第23B条列明渠道，不从许可推出给付义务，未界定受益人完整范围
theorem externalChannel (eligible dcf other : Prop) :
    (maternalChannel eligible dcf other ∧ ¬ (eligible ∧ dcf)) ↔
      eligible ∧ ¬ dcf ∧ other := by
  unfold maternalChannel
  grind

def appealFiled (entry day : Nat) : Prop := entry ≤ day ∧ day ≤ entry+30
--@ 33139 | 在裁判和随后交付令均已登记时，分别针对两个事件的三十日上诉计时可能只保留后一个 | 仅第27条本身的时钟，排除延期、中止和其他规则，不推定迟发交付令重开裁判上诉期限
theorem separateAppeals (adjudication order day : Nat) (h : adjudication ≤ order) (ho : order ≤ day) :
    (appealFiled order day ∧ ¬ appealFiled adjudication day) ↔
      adjudication+30 < day ∧ day ≤ order+30 := by
  unfold appealFiled
  omega

/- Selected foster-home checks, not a full licensing algorithm. -/
def checkHistory (age : Nat) (concern : Prop) : Prop := 14 ≤ age ∨ concern
--@ 33135 5802 | 紧急亲属安置初筛需查CORI和部门档案，若按指纹核验的十五岁线代替，会漏掉十四岁以及更小而有疑虑的同住人 | 非申请人同住者，分别审查两种检查的年龄范围，不推定在同一阶段进行
theorem twoBackgroundChecks (age : Nat) (concern : Prop) :
    (checkHistory age concern ∧ ¬ fingerprints False True age) ↔
      age = 14 ∨ (age < 14 ∧ concern) := by
  unfold checkHistory fingerprints
  grind

def statusGate (listed specificOrKin otherwiseEligible best waived : Prop) : Prop :=
  listed ∨ (specificOrKin ∧ otherwiseEligible ∧ best ∧ waived)
--@ 5793 5795 | 仅核对第7.104(6)所列身份时，恰会漏掉其他条件齐备、符合利益且实际获豁免的定向或亲属申请 | 限身份门槛，有权者已作决定，紧急决定仍须后续终审，非放弃其他许可条件
theorem statusWaiver (listed kin eligible best granted : Prop) :
    (statusGate listed kin eligible best granted ∧ ¬ listed) ↔
      ¬ listed ∧ kin ∧ eligible ∧ best ∧ granted := by
  unfold statusGate
  grind

def roomAllowed (children area : Nat) (kin waived : Prop) : Prop :=
  children ≤ 4 ∧ (50*children ≤ area ∨ (kin ∧ waived ∧ 35*children ≤ area))
--@ 5794 | 亲属卧室面积豁免改善许可结果恰限每人至少35不足50平方英尺且不超过四人 | (7)面积和人数，面积按整数平方英尺，排除其他布局条件及特别许可
theorem roomWindow (kids area : Nat) (kin : Prop) :
    (roomAllowed kids area kin True ∧ ¬ roomAllowed kids area kin False) ↔
      kin ∧ kids ≤ 4 ∧ 35*kids ≤ area ∧ area < 50*kids := by
  unfold roomAllowed
  grind

def regionalCapacity (foster allKids added : Nat) (earlyCategory : Prop) : Prop :=
  foster+added ≤ 6 ∧ allKids+added ≤ 8 ∧ (earlyCategory → foster ≤ 3 ∧ allKids ≤ 5)
--@ 5794 | 地区主任豁免事由1至3与事由4至6的初始人数门槛差异，给出同样最终容量却不同初始资格的完整条件 | (12)(a)每名新进者均计入两数，预判实际适用事由，未裁定重叠事由优先或专员另一途径
theorem waiverHeadcounts (f total add : Nat) :
    (regionalCapacity f total add False ∧ ¬ regionalCapacity f total add True) ↔
      f+add ≤ 6 ∧ total+add ≤ 8 ∧ (4 ≤ f ∨ 6 ≤ total) := by
  unfold regionalCapacity
  grind

def siblingPlacement (safetyRisk otherContrary : Prop) : Prop := ¬ safetyRisk ∧ ¬ otherContrary
def siblingEfforts (together harmful : Prop) : Prop := ¬ together ∧ ¬ harmful
--@ 5790 | 确已分置时，共同安置要求因安全或利益原因未触发仍须为探视尽合理努力的条件 | (4)全或半手足，区分同住风险与探视本身的伤害，不能由同住不宜推出探视有害
theorem separatedVisits (u o h : Prop) :
    (¬ siblingPlacement u o ∧ siblingEfforts False h) ↔ (u ∨ o) ∧ ¬ h := by
  unfold siblingPlacement siblingEfforts
  grind

def chosenSupport (relativeGrant fosterPay : Prop) : Prop :=
  (relativeGrant ∨ fosterPay) ∧ ¬ (relativeGrant ∧ fosterPay)
--@ 5803 | 为已获许可且符合亲属救助条件的家庭作给付选择时，分别选择两者的合规状态互为取反 | 正式选择阶段，不裁断申请待决或资金尚未到账，区分选择与同时领取
theorem exclusiveChoice (grant foster : Prop) :
    chosenSupport grant foster ↔ (grant ↔ ¬ foster) := by
  unfold chosenSupport
  grind

/- Department-initiated ordinary move to a more suitable foster home.
   Separate the notice content, the special hold, the request and the general stay.
   No deadline here authorizes a removal. -/
def specialDestinationAppeal (applied denied pendingChallenge : Prop) : Prop :=
  (applied ∧ ¬ denied) ∨ pendingChallenge
--@ 5545 5813 | 转往预收养家庭时，被拒后仍有复核申请待决的例外，不能只测试原申请尚未被拒 | 现普通寄养家庭，拟转预收养家庭，申请及待决听证均涉及当前寄养人申请成为该儿童预收养或监护家庭，排除其他禁项
theorem pendingChallenge (applied denied pending : Prop)
    (h : pending → applied ∧ denied) :
    (specialDestinationAppeal applied denied pending ∧ ¬ (applied ∧ ¬ denied)) ↔
       applied ∧ denied ∧ pending := by
  unfold specialDestinationAppeal
  grind

def noHearingForShortage (shortage firstCome uniform offerQueue offerUniform : Prop) : Prop :=
  shortage ∧ ((firstCome ∧ ¬ offerQueue) ∨ (uniform ∧ ¬ offerUniform))
--@ 5546 | 资金或服务不可得是唯一事由且同时涉及顺序与一致适用时，针对其中一项的反证提议未必消除另一排除路径 | 限10.07(1)两项事实均成立且已提出合格举证要约的抽象路径，消除排除不创设独立请求权
theorem separateOffers (q u : Prop) :
    ¬ noHearingForShortage True True True q u ↔ q ∧ u := by
  unfold noHearingForShortage
  grind

def noticeCut (calendar : Nat) : Prop := calendar ≤ 10
def holdCut (working : Nat) : Prop := working ≤ 10
def requestCut (calendar : Nat) : Prop := calendar ≤ 30
def holdStill (fileWork sinceDecision : Nat) (exit : Prop) : Prop :=
  holdCut fileWork ∧ ¬ exit ∧ sinceDecision < 10
--@ 5791 5813 5547 | 书面告知十日与实际保护条款十工作日的差集，且仍在三十个日历日内申请的完整条件 | 仅部门发起的普通移出、可受理且需书面通知。7.102未特指的日按日历日。不推定十日以后申请权消灭
theorem calendarMismatch (calendar work : Nat) :
    (requestCut calendar ∧ holdCut work ∧ ¬ noticeCut calendar) ↔
      11 ≤ calendar ∧ calendar ≤ 30 ∧ work ≤ 10 := by
  unfold requestCut holdCut noticeCut
  omega

/-- Monday receipt as day zero, full five-day work weeks for the interval tested. -/
def weekdayCount (days : Nat) : Nat := days/7 * 5 + min (days%7) 4
--@ 5791 5813 5547 | 在星期一收件、收件日计零且无假期时，至第十四日间，命中十工作日保护但错过十日告知门槛的恰为第十一至十四日 | 折算假设仅用于示范，实际提交须早于移出，周末不假定可递件，独立三十日请求规则
theorem mondayWindow (d : Nat) :
    (requestCut d ∧ holdCut (weekdayCount d) ∧ ¬ noticeCut d) ↔
      11 ≤ d ∧ d ≤ 14 := by
  unfold requestCut holdCut weekdayCount noticeCut
  omega

def generalStay (pendingFinal directorEmergency : Prop) : Prop := pendingFinal ∧ ¬ directorEmergency
def specificRestriction (fileWork current signed : Nat) (early : Prop) : Prop :=
  holdCut fileWork ∧ ¬ early ∧ current < signed+10
--@ 5548 5813 | 及时申请且部门已作最终不利决定后，一般性等待决定的保护终止，特定移出条款在无提前事由时仍另计十个工作日 | 仅普通移出。听证官决定就是最终决定，时间从签发算，提前事由含不可申诉、(1)(3)和主任危险认定
theorem laterHold (fileWork current signed : Nat) (exit : Prop) (timely : fileWork ≤ 10) :
    (¬ generalStay (current < signed) False ∧ specificRestriction fileWork current signed exit) ↔
      ¬ exit ∧ signed ≤ current ∧ current < signed+10 := by
  unfold generalStay specificRestriction holdCut
  grind

--@ 5548 5813 | 如主任认定留置危及福祉而须立即移出，一般等待和特定后续保护均不阻止该移出 | 明确满足两款各自的主任身份及危险要求，并非任何紧急标签均足够
theorem safetyExit (danger : Prop) (fileWork elapsed : Nat) (h : fileWork ≤ 10) (e : elapsed < 10) :
    (¬ generalStay True danger ∧ ¬ holdStill fileWork elapsed danger) ↔ danger := by
  unfold generalStay holdStill holdCut
  grind

/- Young adults. Keep renewal, ongoing participation, the VPA envelope,
   recurring payments, and discharge support on separate tracks. -/
def writtenGate (written disability priorFinding guardianOrder : Prop) : Prop :=
  written ∨ (disability ∧ priorFinding) ∨ guardianOrder
--@ 33127 5670 | 将智力障碍本身作书面同意例外时，会误放既无指定认定又非另一法定监护路径的个案 | 第23(f)与23.05(2)，未满18岁时已有障碍并在部门负责下获指定不胜任认定，另一例外单查第190B章5-305
theorem consentScreen (w d p g : Prop) :
    ((w ∨ d ∨ g) ∧ ¬ writtenGate w d p g) ↔ ¬ w ∧ d ∧ ¬ p ∧ ¬ g := by
  unfold writtenGate
  grind

def stateReentry (age hours : Nat) (extra : Prop) : Prop := age < 22 ∧ (80 ≤ hours ∨ extra)
def ivReentry (age hours : Nat) (federal : Prop) : Prop := age < 21 ∧ 80 ≤ hours ∧ federal
--@ 5668 | 已有足额就业和联邦资格的返还申请人，按年龄只过州门槛的恰为21周岁者 | 十八岁时受照护且其后终止，无开放案、未连续受护，仅按就业月小时及再申请年龄测试，非给付保证
theorem reentryAge (age hrs : Nat) (h : 80 ≤ hrs) :
    (stateReentry age hrs False ∧ ¬ ivReentry age hrs True) ↔ age = 21 := by
  unfold stateReentry ivReentry
  grind

--@ 5668 | 适龄返还者在联邦其他条件已具备时，州特有项目能弥补不足80小时的短缺 | 假定无联邦其他参与项目及医疗豁免，extra仅指州(a)6或7的独立合格活动
theorem reentryActivities (age hrs : Nat) (h : age < 21) (extra : Prop) :
    (stateReentry age hrs extra ∧ ¬ ivReentry age hrs True) ↔
    hrs < 80 ∧ extra := by
  unfold stateReentry ivReentry
  grind

def verification (observed : Nat) (docs otherSources : Prop) : Prop :=
  docs ∧ otherSources ∧ 2 ≤ observed
--@ 5669 5668 | 按月满80小时且年龄符合的申请人，即使参加条件与材料齐全，一年仅一次核验仍少于最低次数 | 持续一整年接受IV-E审查，规定次数指部门核验而非个人材料次数，按返还就业路径预判
theorem participationVsAudit (age hrs count : Nat) (h : age < 21) :
    (ivReentry age hrs True ∧ ¬ verification count True True) ↔
      80 ≤ hrs ∧ count ≤ 1 := by
  unfold ivReentry verification
  grind

def ageCeiling (age : Nat) (degree : Prop) : Prop := age < 22 ∨ (age < 23 ∧ degree)
def agreementCeiling (age : Nat) : Prop := age < 23
--@ 5667 5684 | 仅凭协议的23岁上限推断继续服务会多放的年龄恰为22岁且未证明学位必要性 | 固定在册继续服务者，单审年龄条件，23.02指无服务将不能完成副学士或以上项目，非必给，另有机构负责可早终止
theorem envelopeGap (age : Nat) (degree : Prop) :
    (agreementCeiling age ∧ ¬ ageCeiling age degree) ↔
       age = 22 ∧ ¬ degree := by
  unfold agreementCeiling ageCeiling
  grind

def specificAppealAge (age : Nat) : Prop := age < 22
--@ 5545 5667 | 即使22岁学位续服例外可用，10.06(10)(c)明列终止复核仍有22岁排除，给出两门槛差集 | 仅比较该款终止复核与服务年龄，保留其他申诉路径，不把有权请求等同实体应获准
theorem ageAndRemedy (age : Nat) (degree : Prop) :
    (ageCeiling age degree ∧ ¬ specificAppealAge age) ↔
       age = 22 ∧ degree := by
  unfold ageCeiling specificAppealAge
  grind

def continuation (qualified meets cooperates commonTerms resources : Prop) : Prop :=
  qualified ∧ meets ∧ cooperates ∧ commonTerms ∧ resources
--@ 5666 5673 | 已满足参加、会面与配合要求的服务延续者，若欠缺共同同意条件或资源，仍未具备这两条共同条件 | 一般服务范围，固定未满22岁，资源系服务实际可用前提，非个案拒绝决定的充分依据
theorem jointTerms (terms resources : Prop) :
    ¬ continuation True True True terms resources ↔ ¬ terms ∨ ¬ resources := by
  unfold continuation
  grind

def serviceReview (request : Nat) (supportPayment : Prop) : Prop :=
  ¬ supportPayment ∧ request ≤ 30
def payNotice (fraud misuse immediateFinding : Prop) : Prop :=
  ¬ ((fraud ∨ misuse) ∧ immediateFinding)
--@ 5671 5673 | 终止支付时有欺诈或滥用但主任未认定须立即终止，仍有三十日书面通知，普通服务复核待决时继续提供的路径不适用 | 23.06(4)及23.08(4)青年支持付款，保留申诉和陈述机会，其他服务请求假定均适格及时
theorem paymentNotice (fraud misuse finding : Prop) (d : Nat) (h : d ≤ 30) :
    ((fraud ∨ misuse) ∧ payNotice fraud misuse finding ∧
     serviceReview d False ∧ ¬ serviceReview d True) ↔
      (fraud ∨ misuse) ∧ ¬ finding := by
  unfold payNotice serviceReview
  grind

def independentPay (compliance supervised visits living director : Prop) : Prop :=
  compliance ∧ supervised ∧ visits ∧ living ∧ director
--@ 5670 5671 | 即便有合格住所及主任批准，直付门槛仍因合规、家访或用途同意中任一欠缺而未满足 | 已属受监督独立居住，合规、每月探访同意和限定用途，上述为普通青年付款核查，排除17至18岁罕见情形
theorem directPayment (c v l : Prop) :
    ¬ independentPay c True v l True ↔ ¬ c ∨ ¬ v ∨ ¬ l := by
  unfold independentPay
  grind

def dischargeGate (monthsPrior : Nat) (planning affordable : Prop) : Prop :=
  (monthsPrior ≤ 3 ∨ planning) ∧ affordable
--@ 5672 | 要求在三个月内而忽略独立生活计划分支时，会漏掉超过三个月已有独立生活计划且能维持支出的申请人 | 固定19岁在管、生活技能进步、愿意参与、社工提前申请，完整月边界，资金限制与决定未模型化
theorem planningAlternative (m : Nat) (p a : Prop) :
    (dischargeGate m p a ∧ ¬ (m ≤ 3 ∧ a)) ↔ 3 < m ∧ p ∧ a := by
  unfold dischargeGate
  grind

def planningStart (endService discharge : Nat) : Nat := min (endService - 90) (discharge - 90)
def supportWindow (action endResponsibility : Nat) : Prop :=
  action < endResponsibility ∧ endResponsibility ≤ action + 90
--@ 33127 5673 | 若责任终止与服务结束同日，按较早事件提前九十日启动计划的当天落在责任终止前九十日内，当且仅当安置并未提前结束 | (f)及23.08(2)精确日序，按首日含、终止日不含，早开始后仍可持续提供帮助，不构成相互抵触
theorem transitionClocks (s d : Nat) (hs : 90 ≤ s) (hd : 90 ≤ d) :
    supportWindow (planningStart s d) s ↔ s ≤ d := by
  unfold supportWindow planningStart
  omega

/- Explicit joint filters on the two candidate problems.
   A candidate surviving a filter is not necessarily lawful.
   Dates in the example are hypothetical, the clocks are fact inputs. -/
def selected (pna k keep : Nat) : Prop := keep = 0 ∨ oldOption pna k keep
def survives (day pna k keep : Nat) (covered role state : Prop) : Prop :=
  selected pna k keep ∧ ¬ blocked day keep covered role state
--@ 5683 33131 | 在指定零扣款和两项规章候选中，后法生效且受管时，联合筛查后留下的金额恰为零 | 受管联邦福利、部门代收、州寄养安置费三个要素均已判真，仅首句过滤，不判断留存资金的其他处置
theorem survivingAmount (day pna k keep : Nat) (active : 739433 ≤ day) :
    survives day pna k keep True True True ↔ keep = 0 := by
  unfold survives selected blocked
  grind

--@ 5683 33131 | 对正额候选，在生效后改变用途、代收身份或福利种类，任缺其一即不被第23D(f)这道过滤器排除 | 候选仅按规章金额形状给出，未具代收身份者不能据此主张规章许可，其他独立法律条件仍适用
theorem missingPremise (day pna k keep : Nat) (active : 739433 ≤ day)
    (h : oldOption pna k keep) (federal payee reimbursement : Prop) :
    survives day pna k keep federal payee reimbursement ↔
       ¬ federal ∨ ¬ payee ∨ ¬ reimbursement := by
  have pos : 0 < keep := by
    unfold oldOption at h
    omega
  unfold survives selected blocked
  grind

def ordinaryFile (calendar planned : Nat) (allowed : Prop) : Prop :=
  14 ≤ planned ∧ calendar < planned ∧ requestCut calendar ∧ allowed
def noticeTest (calendar planned : Nat) (allowed danger : Prop) : Prop :=
  ordinaryFile calendar planned allowed ∧ noticeCut calendar ∧ ¬ danger
def workTest (calendar working planned : Nat) (allowed danger : Prop) : Prop :=
  ordinaryFile calendar planned allowed ∧ holdCut working ∧ ¬ danger
--@ 5791 5813 5547 5548 | 以可受理、非紧急通知提前至少14日且申请在拟移出日前为共同域，两种筛查分歧还要求无危险提前终止 | 普通部门发起移出，已书面送达和有效递交，其他提前退出均无，仅比较截止条件，10.09的一般中止另查
theorem jointDeadline (calendar work planned : Nat) (allowed danger : Prop) :
    (workTest calendar work planned allowed danger ∧
     ¬ noticeTest calendar planned allowed danger) ↔
    14 ≤ planned ∧ 11 ≤ calendar ∧ calendar < planned ∧ calendar ≤ 30 ∧
    work ≤ 10 ∧ allowed ∧ ¬ danger := by
  unfold workTest noticeTest ordinaryFile requestCut holdCut noticeCut
  grind

--@ 5791 5813 5547 5548 | 星期一收件、第十一日星期五有效递交、拟第十四日移出，满足十工作日与一般申请门槛但错过按日历日告知的期限 | 无节假日、日零收件，复核已受理且尚未决定，安全退出未触发。不声称机关实际拒绝此申请
theorem fridayRequest :
    weekdayCount 11 = 9 ∧
    workTest 11 (weekdayCount 11) 14 True False ∧
    ¬ noticeTest 11 14 True False ∧ generalStay True False := by
  simp [weekdayCount, workTest, noticeTest, ordinaryFile,
    requestCut, holdCut, noticeCut, generalStay]

--@ 5791 5813 5547 | 按星期一收件且无假期计算，若拟第十四日移出，仅考虑移出日前的工作日递交，十日和十工作日筛查的差集唯一落在第十一日 | 假定非营业日不递交，送达和收件同日，其他事由均已排除，改变日历或移出日会改变结论
theorem uniqueWorkingDay (d : Nat) :
    (d < 14 ∧ d % 7 ≤ 4 ∧ requestCut d ∧ holdCut (weekdayCount d) ∧ ¬ noticeCut d) ↔
      d = 11 := by
  unfold requestCut holdCut weekdayCount noticeCut
  omega

/- Follow the *same ordinary appeal* through scheduling and the merits.
   In particular, missing a notice cutoff does not establish prejudice or
   legal error. Ground-specific factual findings are inputs to the model. -/
def ordinaryMerits (decisionError prejudiceFromDecision processError prejudiceFromProcess : Prop) : Prop :=
  (decisionError ∧ prejudiceFromDecision) ∨ (processError ∧ prejudiceFromProcess)
--@ 5544 5563 | 普通移出争议有适用规章时，即便有实质不利及规范违反，若不利与违反未在同一路径上建立因果，拆开再合取会产生精确的交叉误报 | 10.05(a)与10.23(a)(b)交集，以优势证据预判决策错误及其后果、程序错误及其后果，排除无规范、受支持报告及名单专门路径
theorem pairedPrejudice (d pd p pp : Prop) :
    (((d ∨ p) ∧ (pd ∨ pp)) ∧ ¬ ordinaryMerits d pd p pp) ↔
      (d ∧ ¬ p ∧ ¬ pd ∧ pp) ∨ (p ∧ ¬ d ∧ ¬ pp ∧ pd) := by
  unfold ordinaryMerits
  grind

--@ 5544 5563 | 同样的告知门槛偏差即使被认定为程序错误，也不能仅凭错误得到普通复核胜诉要件，仍需该错误造成实质不利 | 仅讨论有适用规章的程序争点，固定无其他决策错误，不假定正确转述规章本身是违法
theorem onlyProcedural (p pp : Prop) :
    ordinaryMerits False False p pp ↔ p ∧ pp := by
  simp [ordinaryMerits]

def scheduled (notification hearing : Nat) : Prop := notification ≤ 20 ∧ hearing ≤ 65
def expediteTarget (hearing : Nat) : Prop := hearing ≤ 45
--@ 5549 5813 | 普通移出救济属于应加速听证，若已及时通知且仍在一般六十五营业日内，单独错过加速尽力目标的精确区间 | 10.10(1)至(3)，申请收件起营业日，未改期且无其他停止事由，错过目标不当然违反尽力义务
theorem expeditionTarget (n h : Nat) :
    (scheduled n h ∧ ¬ expediteTarget h) ↔ n ≤ 20 ∧ 46 ≤ h ∧ h ≤ 65 := by
  unfold scheduled expediteTarget
  omega

def officialInterpreter (limitedEnglish atRequest : Prop) : Prop :=
  limitedEnglish ∧ atRequest
def usableInterpreter (limitedEnglish own atRequest : Prop) : Prop :=
  (limitedEnglish ∧ own) ∨ officialInterpreter limitedEnglish atRequest
--@ 5551 5549 | 仅检查申请听证时请求部门提供口译会漏掉自带口译员路径 | 10.12(2)与10.10(4)(e)告知背景，固定读或说英语不流利，检验明列方式，不判迟申请失权或排除其他语言服务
theorem personalInterpreter (limited own request : Prop) :
    (usableInterpreter limited own request ∧ ¬ officialInterpreter limited request) ↔
    limited ∧ own ∧ ¬ request := by
  unfold usableInterpreter officialInterpreter
  grind

def entitledEmployee (relevant written : Prop) (lead : Nat) : Prop :=
  relevant ∧ written ∧ 15 ≤ lead
def entitlementToCopies (legallyEntitled written : Prop) (lead : Nat) : Prop :=
  legallyEntitled ∧ written ∧ 30 ≤ lead
--@ 5552 5553 | 同日按要求提交两份书面请求，满足相关雇员出席的十五日提前量但未达到查阅卷宗的三十日提前量，恰为提前15至29日 | 已具访问权且需在听证当日查阅，固定相关雇员，各向正确接收者提出，未判断自愿提早提供
theorem separatePreparation (days : Nat) :
    (entitledEmployee True True days ∧ ¬ entitlementToCopies True True days) ↔
      15 ≤ days ∧ days ≤ 29 := by
  unfold entitledEmployee entitlementToCopies
  grind

def ordinaryReschedule (continuance : Nat) (extra : Prop) : Prop :=
  extra ∨ continuance ≤ 45
def generalCalendar (originalDue extensions scheduledDay : Nat) : Prop :=
  scheduledDay ≤ originalDue + extensions
--@ 5549 5557 5552 | 一般获准改期且未获额外时间时，新排期须同时照顾改期四十五营业日界限与加长的一般界限，后者不适用的证人缺席分支另算 | 以申请收件为零，获准顺延已折算为营业日，排除10.13(1)(c)因指定雇员缺席而由申请人请求延期的情形
theorem combinedReschedule (trigger day extension : Nat) (after : trigger ≤ day) :
    (ordinaryReschedule (day-trigger) False ∧ generalCalendar 65 extension day) ↔
       day ≤ min (trigger+45) (65+extension) := by
  unfold ordinaryReschedule generalCalendar
  grind

def ordinaryGate (continuanceRequestedForEmployee : Prop) (extension day : Nat) : Prop :=
  continuanceRequestedForEmployee ∨ generalCalendar 65 extension day
--@ 5549 5552 5557 | 指定雇员不能出席并已通知，申请人因此请求延期开庭时，一律套用普通延长后界限的判定差集 | 仅第10.10一般排期界限，雇员无暇且已通知与实际请求均已核对，其他要求并未一概消失
theorem witnessException (ext day : Nat) (request : Prop) :
    (ordinaryGate request ext day ∧ ¬ generalCalendar 65 ext day) ↔
      request ∧ 65+ext < day := by
  unfold ordinaryGate generalCalendar
  grind

def admissibilityScreen (relevant material privileged file authenticated : Prop) : Prop :=
  relevant ∧ material ∧ ¬ privileged ∧ (file ∨ authenticated)
--@ 5561 | 若给申请人部门卷内书面资料也要求额外认证，会错失无特权、相关且重要而未另行认证的卷内材料 | 10.21(1)(4)仅必要筛查，排除法律法规副本、特权放弃及其他证据限制
theorem fileAuthentication (r m p f a : Prop) :
    (admissibilityScreen r m p f a ∧ ¬ admissibilityScreen r m p False a) ↔
      r ∧ m ∧ ¬ p ∧ f ∧ ¬ a := by
  unfold admissibilityScreen
  grind

def presentation (departmentFirst witness crossOpportunity : Prop) : Prop :=
  departmentFirst ∧ (witness → crossOpportunity)
--@ 5561 5562 | 即使部门已先行举证，遗漏交叉询问机会仍会在确有证人时单独造成程序缺失 | 部门为争议决定机关，每名证人分别检查，要求机会而非对方必须实际询问，不据此自动判胜
theorem examinationOpportunity (witness opportunity : Prop) :
    ¬ presentation True witness opportunity ↔ witness ∧ ¬ opportunity := by
  unfold presentation
  grind

def officialRecord (privateRecording accepted pleadingNoticeDecision : Prop) : Prop :=
  ¬ privateRecording ∧ (accepted ∨ pleadingNoticeDecision)
def considerationGate (record present : Prop) : Prop := record ∨ present
--@ 5565 5566 5571 | 即便获准私人录音也不因此成为听证卷宗，若仅将其当作卷内材料提交且全体未在场则不能作为审理依据 | 10.26的同一份非官方录音，未另行形成可采文件，10.31的在场仅为该项门槛，非准许录音入卷
theorem privateRecording (permitted accepted listed allPresent : Prop) :
    (permitted ∧ ¬ considerationGate (officialRecord True accepted listed) allPresent) ↔
      permitted ∧ ¬ allPresent := by
  unfold considerationGate officialRecord
  grind

def issuanceLimit (closed : Nat) (expedited notified : Bool) : Nat :=
  closed + if !expedited && notified then 90 else 60
--@ 5549 5569 | 移出复核属加速听证，错误允许以通知为由延长书面决定期，会额外放过记录关闭后第61至90营业日 | 10.29(1)加速禁止延长期，决定期限与安排听证的尽力目标分开
theorem noExpeditedExtension (closed issued : Nat) :
    (issued ≤ issuanceLimit closed false true ∧ ¬ issued ≤ issuanceLimit closed true true) ↔
      closed+61 ≤ issued ∧ issued ≤ closed+90 := by
  simp [issuanceLimit]
  omega

--@ 5564 5569 | 因等候书面意见而在开庭后才关闭记录的加速案件，按开庭日启动六十营业日时钟会提前判迟 | 假定允许提交意见且提交期届满才关闭记录，排除其他保持开放事由，均为营业日时点
theorem recordClock (heard closed issued : Nat) :
    (issued ≤ issuanceLimit closed true false ∧ ¬ issued ≤ issuanceLimit heard true false) ↔
       heard+60 < issued ∧ issued ≤ closed+60 := by
  simp [issuanceLimit]
  omega

def finalByDefault (submitted cutoff : Nat) (orderInTime : Prop) : Prop :=
  submitted+21 < cutoff ∧ ¬ orderInTime
def commissionerFinal (submitted issued : Nat) (authorized : Prop) : Prop :=
  authorized ∧ submitted ≤ issued ∧ issued ≤ submitted+21
--@ 5569 5570 | 建议撤销上报后，若唯一可能的有效书面决定在第21营业日内及时作出，逾期沉默生效路径即被排除，反之亦然 | 固定已有建议撤销且审查期限已过，求解最终决定来源，不把建议日期当作当然终局日。指定人不得是总法律顾问
theorem sourceOfFinality (submitted issued asOf : Nat) (authority : Prop)
    (past : submitted+21 < asOf) (after : submitted ≤ issued) :
    finalByDefault submitted asOf (commissionerFinal submitted issued authority) ↔
      ¬ authority ∨ submitted+21 < issued := by
  unfold finalByDefault commissionerFinal
  grind

/- Observable output for a simple intake checker. It reports different tests,
   without collapsing receipt, eligibility and legal entitlement into one bit. -/
def ordinaryMove (betterPlacement parentRequest abuseThreat : Bool) : Bool :=
  betterPlacement && !parentRequest && !abuseThreat
def calendarFlag (days : Nat) : Bool := decide (days ≤ 10)
def workingFlag (days : Nat) : Bool := decide (days ≤ 10)
def requestFlag (days : Nat) : Bool := decide (days ≤ 30)
def intakeFlags (better parentRequest abuseThreat : Bool) (calendar work : Nat) :
    Option (Bool × Bool × Bool) :=
  if ordinaryMove better parentRequest abuseThreat then
    some (requestFlag calendar, calendarFlag calendar, workingFlag work)
  else none
--@ 5813 5791 5547 | 将一般申请、告知十日、保护十工作日三项分开输出，出现真、假、真这组标记恰须落在普通移出路径及相应日期差集 | 只显示文本时钟，不自动受理或判中止，寄养人请求或因虐待忽视及其威胁而移出时转交其他规则
theorem executableTrace (better requested abuse : Bool) (cal work : Nat) :
    intakeFlags better requested abuse cal work = some (true, false, true) ↔
    better = true ∧ requested = false ∧ abuse = false ∧
      11 ≤ cal ∧ cal ≤ 30 ∧ work ≤ 10 := by
  cases better <;> cases requested <;> cases abuse <;>
    simp [intakeFlags, ordinaryMove, requestFlag, calendarFlag, workingFlag] <;> omega

--@ 5813 5791 5547 | 周五算例在普通路径返回真、假、真，若仅把移出理由改为虐待忽视威胁则程序无此三项评估 | 不把超出范围的结果当成三项均为假，特殊紧急移出另查实体授权及救济
theorem routingWitness :
    intakeFlags true false false 11 (weekdayCount 11) = some (true, false, true) ∧
    intakeFlags true false true 11 (weekdayCount 11) = none := by
  decide

/- Two statutory scope checks. See the README on Walt and on the use
   of an age screen for the wrong benefit. -/
--@ 33132 33144 | 宣誓后有即时严重虐待或忽视危险且必须立即移出，仍未触发合理努力豁免的条件恰为四类认定均缺失 | §24与§29C，结合Walt，排除自愿安置，紧急情形会影响何为合理，未尽努力本身不排除保护令
theorem urgencyNotException (a s c g : Prop) (h : Nat) (short : h ≤ 72) :
    (emergency True False True True h ∧ ¬ effortsExcused a s c g) ↔
    ¬ a ∧ ¬ s ∧ ¬ c ∧ ¬ g := by
  unfold emergency effortsExcused
  grind

def administration (age : Nat) (previousPayee consent : Prop) : Prop :=
  18 ≤ age ∧ age ≤ 22 ∧ previousPayee ∧ consent
--@ 33131 5667 | 若将一般青年服务的年龄门槛额外套在第23D(k)明确含22岁的福利管理上，会漏掉曾指定部门代收且同意续管、未证明学位必要性的22岁者 | 假定仍属该款对象，仅比较文字范围，非判定代收依联邦项目继续有效，服务与管理须分开
theorem managementAge (age : Nat) (previous consent degree : Prop) :
    (administration age previous consent ∧ ¬ ageCeiling age degree) ↔
       age = 22 ∧ previous ∧ consent ∧ ¬ degree := by
  unfold administration ageCeiling
  grind

end MA.Family52.Family
#print axioms MA.Family52.Family.exclusionDate
#print axioms MA.Family52.Family.sameCheck
#print axioms MA.Family52.Family.purposeGate
#print axioms MA.Family52.Family.federalMiss
#print axioms MA.Family52.Family.delayedSwitch
#print axioms MA.Family52.Family.firstApplication
#print axioms MA.Family52.Family.voiceAndEvidence
#print axioms MA.Family52.Family.impediments
#print axioms MA.Family52.Family.discretionOnly
#print axioms MA.Family52.Family.deliveryStage
#print axioms MA.Family52.Family.dayMonthGap
#print axioms MA.Family52.Family.protectedLocation
#print axioms MA.Family52.Family.lateDecision
#print axioms MA.Family52.Family.interviewOverride
#print axioms MA.Family52.Family.tooEarly
#print axioms MA.Family52.Family.dateSensitivity
#print axioms MA.Family52.Family.homeReview
#print axioms MA.Family52.Family.reportCarveout
#print axioms MA.Family52.Family.dangerOnly
#print axioms MA.Family52.Family.successiveWeeks
#print axioms MA.Family52.Family.referenceSensitivity
#print axioms MA.Family52.Family.hearingEnd
#print axioms MA.Family52.Family.certificationGap
#print axioms MA.Family52.Family.thirdPartyWindow
#print axioms MA.Family52.Family.investigator
#print axioms MA.Family52.Family.placementCertification
#print axioms MA.Family52.Family.shortenedClock
#print axioms MA.Family52.Family.entryDifference
#print axioms MA.Family52.Family.filingNotMerits
#print axioms MA.Family52.Family.effortInteraction
#print axioms MA.Family52.Family.relativeGround
#print axioms MA.Family52.Family.underTwelve
#print axioms MA.Family52.Family.oneExtension
#print axioms MA.Family52.Family.independentGround
#print axioms MA.Family52.Family.lookbackError
#print axioms MA.Family52.Family.householdGap
#print axioms MA.Family52.Family.competingFindings
#print axioms MA.Family52.Family.visitGate
#print axioms MA.Family52.Family.informationDirection
#print axioms MA.Family52.Family.reasonVersusRecord
#print axioms MA.Family52.Family.formerAssistance
#print axioms MA.Family52.Family.distinctOrigins
#print axioms MA.Family52.Family.contributionOnly
#print axioms MA.Family52.Family.transitionAges
#print axioms MA.Family52.Family.externalChannel
#print axioms MA.Family52.Family.separateAppeals
#print axioms MA.Family52.Family.twoBackgroundChecks
#print axioms MA.Family52.Family.statusWaiver
#print axioms MA.Family52.Family.roomWindow
#print axioms MA.Family52.Family.waiverHeadcounts
#print axioms MA.Family52.Family.separatedVisits
#print axioms MA.Family52.Family.exclusiveChoice
#print axioms MA.Family52.Family.pendingChallenge
#print axioms MA.Family52.Family.separateOffers
#print axioms MA.Family52.Family.calendarMismatch
#print axioms MA.Family52.Family.mondayWindow
#print axioms MA.Family52.Family.laterHold
#print axioms MA.Family52.Family.safetyExit
#print axioms MA.Family52.Family.consentScreen
#print axioms MA.Family52.Family.reentryAge
#print axioms MA.Family52.Family.reentryActivities
#print axioms MA.Family52.Family.participationVsAudit
#print axioms MA.Family52.Family.envelopeGap
#print axioms MA.Family52.Family.ageAndRemedy
#print axioms MA.Family52.Family.jointTerms
#print axioms MA.Family52.Family.paymentNotice
#print axioms MA.Family52.Family.directPayment
#print axioms MA.Family52.Family.planningAlternative
#print axioms MA.Family52.Family.transitionClocks
#print axioms MA.Family52.Family.survivingAmount
#print axioms MA.Family52.Family.missingPremise
#print axioms MA.Family52.Family.jointDeadline
#print axioms MA.Family52.Family.fridayRequest
#print axioms MA.Family52.Family.uniqueWorkingDay
#print axioms MA.Family52.Family.pairedPrejudice
#print axioms MA.Family52.Family.onlyProcedural
#print axioms MA.Family52.Family.expeditionTarget
#print axioms MA.Family52.Family.personalInterpreter
#print axioms MA.Family52.Family.separatePreparation
#print axioms MA.Family52.Family.combinedReschedule
#print axioms MA.Family52.Family.witnessException
#print axioms MA.Family52.Family.fileAuthentication
#print axioms MA.Family52.Family.examinationOpportunity
#print axioms MA.Family52.Family.privateRecording
#print axioms MA.Family52.Family.noExpeditedExtension
#print axioms MA.Family52.Family.recordClock
#print axioms MA.Family52.Family.sourceOfFinality
#print axioms MA.Family52.Family.executableTrace
#print axioms MA.Family52.Family.routingWitness
#print axioms MA.Family52.Family.urgencyNotException
#print axioms MA.Family52.Family.managementAge
