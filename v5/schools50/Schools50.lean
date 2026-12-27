import Std
namespace MA.Schools50

/- Screening predicates for the preserved texts. No negative test confers
   permission under another rule. Times, equivalents, legal status, and
   factual predicates are established outside these screens. -/

-- Inclusion in the minimum enumeration and in the actual prohibition.
-- A ground may have more than one legally relevant characterization.
def inApplication (race color nationalOrigin creed sex identity ethnicity orientation mental physical
    age ancestry athletics specialNeed english achievement : Bool) :=
  race || color || nationalOrigin || creed || sex || identity || ethnicity || orientation ||
  mental || physical || age || ancestry || athletics || specialNeed || english || achievement

def omitted (common foreignLanguage : Bool) :=
  !common && foreignLanguage
def policyScreen (spaceStatement coversCommon : Bool) :=
  spaceStatement && coversCommon
def violates (onCommon onForeign : Bool) := onCommon || onForeign

--@ 27080 | 招生按实际禁止清单相对申请声明明列事项新增的命中，恰为外语水平命中且无共同项 | 第89条e款十四和m款，同一招生行为，只比较明列清单，不主张申请材料充分
theorem languageGap (c f : Bool) :
    (violates c f = true ∧ c = false) ↔ omitted c f = true := by
  cases c <;> cases f <;> decide

--@ 27080 | 申请书明列项目齐备及声明有余位即开放，不能消除实际按外语能力筛人的禁止 | 断言共同事项完备且章程申请无其他推论，外语能力不兼属学业表现
theorem completePaper :
    policyScreen true true = true ∧ violates false true = true ∧
    violates false false = false ∧ omitted true true = false := by decide

def languageOnly (english foreignLanguage academic : Bool) :=
  let common := inApplication false false false false false false false false false false
                  false false false false english academic
  (common, violates common foreignLanguage)

--@ 27080 | 英语与外语门槛在实务招生同受明示限制，但只按外语且不兼属学业成绩时两清单才分岔 | 其余声明项目均已排除，三个归类事实不强作互斥
theorem overlappingGrounds (english foreignLanguage academic : Bool) :
    languageOnly english foreignLanguage academic = (false,true) ↔
      english = false ∧ foreignLanguage = true ∧ academic = false := by
  cases english <;> cases foreignLanguage <;> cases academic <;> decide

def charterComplaint (presented believesInsufficient referred : Bool) :=
  presented && believesInsufficient && referred
--@ 27080 | 就外语筛查先交董事会，自认处理不足再向州委员会投诉触发调查和正式答复，筛查事实本身不代替两次提交 | 第89条ll款，仅指本条违规主张，不预断处理结果
theorem followUp (a b : Bool) :
    (violates false true = true ∧ charterComplaint a true b = true) ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

def complaintBasis (day : Nat) (old added : Bool) :=
  old || (decide (20250805 ≤ day) && added)
def writtenReason (age : Nat) (self adultForChild refusal requested : Bool) :=
  refusal && requested && (if age < 18 then adultForChild else self)

--@ 27372 | 由旧版改按2025年8月5日生效清单，新增命中恰须达到日期且有新增依据又无旧列依据 | 第76章第5条，就入学或学校待遇，新增为移民或公民身份或残障，不排除其他保护
theorem newGround (d : Nat) (o a : Bool) :
    (complaintBasis d o a = true ∧ o = false) ↔ 20250805 ≤ d ∧ a = true ∧ o = false := by
  cases o <;> cases a <;> simp [complaintBasis]

--@ 27372 27360 | 单因公民身份拒绝入学的列举门槛与申请书面理由资格各有时钟，十八岁由本人申请 | 仅比较第5条相邻版本和第16条书面理由，未推侵权可赔
theorem separateClocks :
    complaintBasis 20250804 false true = false ∧ complaintBasis 20250805 false true = true ∧
    writtenReason 17 false true true true = true ∧ writtenReason 18 false true true true = false ∧
    writtenReason 18 true false true true = true := by decide

def randomNeeded (applicants seats : Nat) := decide (seats < applicants)
abbrev rounds (first second : Nat) := first < 701 ∧ second < 1101
abbrev freshSeats (places : Nat) (hearing : Bool) (resolutionDay : Option Nat) :=
  0 < places ∧ ¬(hearing = true ∧ resolutionDay.any (· < 601) = true)
def continuation (attending admitted paid next : Bool) :=
  (attending || admitted) && (paid || next)
--@ 27351 | 有席位且已听证时六月一日当日决议不满足退出条件，刚好满额未触发超额抽签 | 第12B条d及j款，新申请者，同年度有效月日，不推定某学生必定录取
theorem lateExit :
    freshSeats 4 true (some 601) ∧ ¬freshSeats 4 true (some 531) ∧
    randomNeeded 4 4 = false ∧ randomNeeded 5 4 = true ∧
    rounds 630 1031 ∧ ¬rounds 701 1031 ∧ ¬rounds 630 1101 := by decide

--@ 27351 | 容量不足或有效退出挡住新增入学义务仍不排除此前录取且州下年应付学费者继续留校 | 第12B条d及j至m，限最近录取且经费充足，排除旧私费路径
theorem admittedBefore (seats : Nat) :
    ¬freshSeats seats true (some 531) ∧ continuation false true false true = true := by
  simp [freshSeats, continuation]

def afterCut (approval : Nat) := 20110101 < approval
def beforeCut (approval : Nat) := approval < 20110101
def extra (outside total : Nat) := total < 5 * outside
def amend (approval u n v m : Nat) :=
  afterCut approval ∧ extra u n ∧ extra v m
--@ 27080 | 连续两年均超过两成才触发特许范围调整申请的数值条件，两年合并超过仍可能漏掉单年 | 第89条n款，仅比较按原章程未纳入的学区，批准日在2011年元旦之后
theorem noPooling (k : Nat) :
    0 < k → 200*k < 5*(20*k+21*k) ∧ ¬amend 20110102 (20*k) (100*k) (21*k) (100*k) := by
  unfold amend afterCut extra; omega

--@ 27080 | 按严格前后理解，申请与续期两段都没有覆盖的批准日恰为元旦当天 | 只测第89条n款文面日期，未认定当天有获批学校或免除其他责任
theorem charterDay (day : Nat) :
    (¬afterCut day ∧ ¬beforeCut day) ↔ day = 20110101 := by
  unfold afterCut beforeCut; omega

def prioritySpaces (q kin others : Nat) := q - kin < others
--@ 27351 | 兄弟姐妹先取且人数不超名额时，余位不足以容纳其他申请人与全体超额等价 | 第12B条j款，在兄弟姐妹优先层次内随机的假设下，非特许学校摇号
theorem siblingResidual (q kin others : Nat) (h : kin ≤ q) :
    prioritySpaces q kin others ↔ randomNeeded (kin + others) q = true := by
  simp [prioritySpaces, randomNeeded]; omega

def meetingNotice (interval : Nat) := 5 ≤ interval
--@ 27085 27351 | 普通择校与州虚拟学校特殊安置会议通知在五日解释下分歧恰为满五自然日而不足五上课日 | 第94条h款的日取自然日，择校条款明示上课日，假设各自触发且两种日期尺度已确定
theorem placementLead (calendar school : Nat) (h : school ≤ calendar) :
    (meetingNotice calendar ↔ ¬meetingNotice school) ↔ 5 ≤ calendar ∧ school < 5 := by
  unfold meetingNotice; omega

-- Enrollment statuses are local to their own section.
def connected (unemancipated active guard : Bool) := unemancipated && (active || guard)
def ordinaryResidence (child active guard intoMA post : Bool) :=
  connected child active guard && intoMA && post
def virtualResidence (child member intoMA withinMA post formerHS away : Bool) :=
  child && member && (((intoMA || withinMA) && post) || (formerHS && away))
def purple (child listed lineLoss : Bool) := child && (listed || lineLoss)
def remote (orders inDistrict billet home offBase : Bool) :=
  orders && inDistrict && (billet || home || offBase)
def noGeneralDuty (resident law committee : Bool) := !resident && !law && !committee
abbrev lateProof (attendance : Nat) (proof : Bool) := 10 < attendance ∧ proof = false

--@ 27047 27085 | 现役且未独立的同一学生，虚拟学校额外拟制居住命中恰为普通调入路径落空而有州内调动至基地或原就读高中又因调动离州 | 仅第6B与94条u款，两个谓词各在自身范围，调动指军令下已转或待转驻地，原就读指州内高中
theorem residenceGap (intoMA withinMA post former away : Bool) :
    (virtualResidence true true intoMA withinMA post former away = true ∧
     ordinaryResidence true true false intoMA post = false) ↔
    (intoMA && post) = false ∧ ((withinMA && post) || (former && away)) = true := by
  cases intoMA <;> cases withinMA <;> cases post <;> cases former <;> cases away <;> decide

--@ 27047 27085 27091 | 退役陆军家长可落入紫星校园定义，单凭退役身份不触发一般预登记或虚拟学校拟制居住 | 第99条限2022年第154章第13节，非第198章交通基金，家长无其他现役或预备役身份
theorem formerMember :
    purple true true false = true ∧ connected true false false = false ∧
    virtualResidence true false false false false true true = false := by decide

def purpleDesignation (apply liaison site transition training resolution celebration partnership : Bool) :=
  apply && liaison && site && transition && training &&
  (resolution || celebration || partnership)
--@ 27091 | 学校符合各基础项目并已申请时，只有一项合格军事合作也满足三项倡议择一 | 紫星校园，网站与培训含合规合作提供，过渡项目已满足条件，另一个同号条文不适用
theorem singleInitiative (p : Bool) :
    purpleDesignation true true true true true false false p = p ∧
    purpleDesignation false true true true true true true p = false := by
  cases p <;> decide

--@ 27047 27372 | 家长依令待调入本州基地，虽实际未入住，区内已租公寓可过远程地址门槛且不得在预登记时索要居住证明 | 第6B条与第76章第5条，已出示本学年或下一学年驻扎命令，无其他阻却，免费预登记与录取分开
theorem remoteOrders :
    noGeneralDuty false (ordinaryResidence true true false true true) false = false ∧
    remote true true false true false = true ∧
    remote true false false true false = false ∧
    remote false true true false false = false ∧ ¬lateProof 0 false ∧ lateProof 11 false := by decide

abbrev virtualThreshold (enrolled total : Nat) := 100 * enrolled > total
abbrev restrictNew (enrolled total : Nat) (vote prior : Bool) :=
  virtualThreshold enrolled total ∧ vote = true ∧ prior = false
--@ 27085 | 虚拟学校超过百分之一才有投票限制入口，恰好百分之一不触发 | 第94条s和t，排除仅收本区的单区自办，资格不产生投票结果或退出权
theorem virtualCap :
    ¬virtualThreshold 5 500 ∧ restrictNew 6 500 true false ∧ ¬restrictNew 6 500 true true := by decide

-- Distinguish comparable rates from actual tuition after an authorized waiver.
def lawfulTemporary (fee avg regular : Nat) := fee = regular ∧ fee ≤ avg
def lawfulOutside (fee avg : Nat) := avg ≤ fee
def townPayment (consent terms : Bool) := consent && terms
def parentalCharge (authorized payableTown : Bool) := authorized && !payableTown
--@ 27046 27373 | 外州入学合同下限与暂住就学家长学费上限同时通过，恰须常规价等于本校平均费用且采用该价 | 同期同校可比费率，分两条路径比较，未认定适用重叠，先不计减免
theorem oppositeBounds (fee avg rate : Nat) :
    (lawfulTemporary fee avg rate ∧ lawfulOutside fee avg) ↔ fee = avg ∧ rate = avg := by
  unfold lawfulTemporary lawfulOutside; omega

--@ 27349 27373 | 暂住地授权后，如居住地委员会同意并由两委确定由镇付款，就不能再按暂住条款向家长收取 | 暂住专为就学，限第12条已确定应付与否，未涉及第12B条
theorem townInstead (c t : Bool) :
    parentalCharge true (townPayment c t) = true ↔ c = false ∨ t = false := by
  cases c <;> cases t <;> decide

def outOfState (space parent homeAuthorized : Bool) := space && (parent || homeAuthorized)
--@ 27046 27372 | 固定无家长合同的外州路径，学位富余不能代替原镇委员会缔约权限，接收许可也不等于本地居住权 | 仅第6A条与第76章第5条授权例外，不推一般非居民排斥
theorem outsideContract :
    noGeneralDuty false false false = true ∧ noGeneralDuty false false true = false ∧
    outOfState true false false = false ∧ outOfState true false true = true ∧
    outOfState false true true = false := by decide


-- Selected rules concerning the availability of instruction.
abbrev parentFloor (population signers : Nat) := 30 ≤ signers ∨ population ≤ 20 * signers
abbrev fullVote (yes full : Nat) := 2 * full ≤ 3 * yes
abbrev teach (pop signed reqDate enrolledDate yes full : Nat) (teacher : Bool) : Prop :=
  150 ≤ pop ∧ parentFloor pop signed ∧ reqDate < 801 ∧ enrolledDate < 801 ∧
  teacher = true ∧ fullVote yes full
def aslCredit (completed committeeElected : Bool) := completed && committeeElected
abbrev mayStop (students : Nat) := students < 15
def bookChange (notice : Bool) (yes full : Nat) := notice = true ∧ fullVote yes full
--@ 26861 | 书面请求的学生人数下限在校生六百人处切换，人数离散时按至少百分之五检验 | 限公立高中非常规课程，请求与完成报名在此前八月一日以前，不把家长人数当学生数
theorem switchedMinimum (pop signed : Nat) :
    parentFloor pop signed ↔ (if pop < 600 then pop ≤ 20 * signed else 30 ≤ signed) := by
  unfold parentFloor; split <;> omega

--@ 26861 26916 | 公立高中常规课程之外的美式手语课达到第13条门槛可触发开课，外语抵免仍取决于委员会 | 教师合格，课程目的适当，美式手语作为独立语言，区分外语抵免和类似课程的毕业学分
theorem aslCourse (creditElected : Bool) :
    teach 200 10 730 731 6 9 true ∧ ¬teach 200 10 730 801 6 9 true ∧
    aslCredit true creditElected = creditElected ∧ aslCredit false creditElected = false := by
  cases creditElected <;> decide

--@ 26861 | 请求者达到十人并不确保报名人数一直至少十五，十六人降到十四可触发停课权限 | 先符合开课条件并实际开课，后续独立观察，不裁定未曾达到十五人的情形
theorem laterFall :
    teach 200 10 720 730 6 9 true ∧ ¬mayStop 16 ∧ ¬mayStop 15 ∧ mayStop 14 := by decide

--@ 26861 27010 | 条件齐备的开课与更换教材同按全体三分之二，过票后仍可能恰因先前会议未通知不能按本条换书 | 第50条按至少三分之二，会议有效，限这两个程序入口
theorem priorMeeting (yes full : Nat) (notice : Bool) :
    (teach 600 30 701 731 yes full true ∧ ¬bookChange notice yes full) ↔
      fullVote yes full ∧ notice = false := by
  cases notice <;> simp [teach,parentFloor,bookChange]

def loan (pupil policy : Bool) := pupil && policy
def purchase (pupil vote terms used : Bool) := pupil && vote && terms && used
--@ 27003 27006 | 在校生按区政策免费借阅与另购已用或将用教材分开，有借阅条件不代替购书表决 | 校长依监督安排教科书，购买按委员会规则，不审上游采购
theorem independentBooks (vote : Bool) :
    loan true true = true ∧ purchase true vote true true = vote ∧
    purchase true vote true false = false := by
  cases vote <;> decide

def excusedDrill (denomination personal written physician : Bool) :=
  physician || ((denomination || personal) && written)
def exemptPart (covered principal : Bool) := covered && principal
--@ 26918 | 医师书面认定运动有害涵盖军操，家长良心反对军操并书面告知委员会的路径不扩及普通体育动作 | 宗派或家长本人反对持械，限家长书面通知分支，未判断其他豁免
theorem narrowerExcuse (den personal w med : Bool) :
    (excusedDrill den personal w med = true ∧ med = false) ↔
    (den || personal) = true ∧ w = true ∧ med = false := by
  cases den <;> cases personal <;> cases w <;> cases med <;> decide

--@ 26918 26924 | 军操书面通知委员会和性教育部分豁免书面通知校长不能默认互相代替 | 前者家长本人反对，后者主要涉及性教育且已指定部分，豁免后禁止因此处罚
theorem noticeRecipients :
    excusedDrill false true true false = true ∧ exemptPart true false = false ∧
    excusedDrill false true false false = false ∧ exemptPart true true = true := by decide

abbrev workShop (annual : Nat) (inDistrict coop both : Bool) :=
  1 ≤ annual ∧ inDistrict = true ∧ coop = true ∧ both = true
def advisory (otherProcess validCouncilProcess : Bool) := otherProcess || validCouncilProcess
def structureOK (officer team direct publicInfo : Bool) :=
  (officer || team) && direct && publicInfo
--@ 26895 | 学区年内合作举办一次本地联邦及州特殊教育权利讲习会仍不替代按请求提供书面材料 | 一个学区和家长咨询委员会，数量为合格讲习会
theorem materials (requested supplied : Bool) :
    (workShop 1 true true true ∧ ¬(requested = true → supplied = true)) ↔
      requested = true ∧ supplied = false := by
  cases requested <;> cases supplied <;> decide

--@ 26857 | 现有团队可替代新设专员，咨询机制不要求另设教育者委员会，仍须直接报告及网上公开 | 第101条a及b，合格履职另核，未处理五年培训和委员会设立后义务
theorem diversityProcess :
    structureOK false true true true = true ∧ structureOK false true false true = false ∧
    advisory true false = true ∧ advisory false false = false ∧ advisory false true = true := by decide

def applicantBreach (ask solicit require influence : Bool) :=
  ask || solicit || require || influence
def protectedTeacher (suffrage campus schoolHours interferes : Bool) :=
  suffrage || (!(campus && schoolHours) && !interferes)
--@ 26981 26994 | 询问求职者政治立场本身命中限制，受聘后在校内非上课时段且不妨碍履职的提名签署有独立保障 | 第39与44条只筛明列行为，不判罚金或其他救济
theorem applicantAndTeacher :
    applicantBreach true false false false = true ∧
    applicantBreach false false false true = true ∧
    protectedTeacher false true false false = true ∧
    protectedTeacher false false false true = false := by decide

-- Distinguish public-health exclusion from the required response to a referral.
def exclusion (self family exposed ordered : Bool) := (self || family || exposed) && ordered
def immediateReferral (absent noCertificate : Bool) := absent && noCertificate
def examine (absent noCertificate : Bool) := immediateReferral absent noCertificate
def cleared (absent noCert foundSafe : Bool) := examine absent noCert && foundSafe
--@ 27020 27016 | 曾因感染或暴露缺课且无解除证明须立即转交校医，校医须及时检查，检查确认危险已过可以留下 | 第55与54条专门返校路径，另无正在生效的排除依据
theorem safeReturn (safe : Bool) :
    examine true true = true ∧ cleared true true safe = safe ∧ examine true false = false := by
  cases safe <;> decide

def failureStage (absent noCert actuallySent promptlyExamined : Bool) :=
  (immediateReferral absent noCert && !actuallySent, actuallySent && !promptlyExamined)
--@ 27020 27016 | 应转未转与转送后未及时检查是不同缺口，在本例中恰有一个缺口等价于未同时完成转送及及时检查 | 感染缺课后无证返校，转送事实设为校医已收，检查完成有独立证据
theorem referralFailures (sent tested : Bool) :
    ((failureStage true true sent tested).1 ≠ (failureStage true true sent tested).2) ↔
       ¬(sent = true ∧ tested = true) := by
  cases sent <;> cases tested <;> decide

def symptoms (ill signs : Bool) := ill || signs
def healthNotice (sentUnder55A dangerous : Bool) := sentUnder55A && dangerous
def familyNotice (disease defect disabilityNeedingTreatment : Bool) :=
  disease || defect || disabilityNeedingTreatment
--@ 27020 27021 27025 | 仅有家庭暴露而无症状，卫生规定可要求暂停到校却不能自动推出症状处置和确诊通知 | 第55条家庭间暴露仍持续，第55A条与第56条无其他触发
theorem household (order : Bool) :
    exclusion false false true order = order ∧ symptoms false false = false ∧
    healthNotice false true = false ∧ familyNotice false false false = false := by
  cases order <;> decide

--@ 27021 27025 | 因危险疾病按症状条排除须立即通知卫生委员会，另已查明疾病还须通知家长 | 非偏远学校，主管或协作项目主任与学校委员会职责分开
theorem twoNotices :
    symptoms true true = true ∧ healthNotice true true = true ∧ familyNotice true false false = true ∧
    healthNotice true false = false ∧ familyNotice false false true = true := by decide

def religious (written declared : Bool) := written && !declared
--@ 27355 27020 | 无卫生部门宣布的紧急情形或疫情时书面宗教豁免可免入学免疫证明，仍可能因家庭感染及规定暂停到校 | 真诚信仰由家长或监护人书面说明，入学与出勤分开，不核医疗异议
theorem entryAttendance (declared : Bool) :
    (religious true declared = true ∧ exclusion false true false true = true) ↔ declared = false := by
  cases declared <;> decide

def staffing (satisfactory physicians nurses : Bool) := satisfactory && physicians && nurses
abbrev localNurses (valued : Nat) (granted joint : Bool) :=
  joint = false ∧ ¬(valued < 1000000 ∧ granted = true)
--@ 27013 27014 27015 | 获认可的联合聘用同时具备医生和注册护士时免地方任命，只有医生不自动免除护士任命 | 镇、符合第53A条的联合组织，无城市卫生委员会替代，不处理其他具体分工
theorem jointStaff :
    ¬localNurses 1000000 false (staffing true true true) ∧
    localNurses 1000000 false (staffing true true false) ∧
    localNurses 999999 false false ∧ ¬localNurses 999999 true false := by decide

def recovery (enrolled lives clinical criteria : Bool) :=
  (enrolled || lives) && clinical && criteria
def deductNext (required paid : Bool) := required && !paid
--@ 27082 | 住所与当前就读任一满足并过临床及入学标准时须转拨，未付才触发下一财政年度扣减 | 第91条合格康复高中和合格临床评估，学业证明齐备，未模拟金额
theorem transferRecovery (e l p : Bool) :
    deductNext (recovery e l true true) p = true ↔ (e || l) = true ∧ p = false := by
  cases e <;> cases l <;> cases p <;> decide


-- Cross-district programs: statutory labels and financial gates only.
abbrev imbalance (count total : Nat) := 2 * count > total
abbrev isolated (count total : Nat) := 10 * count ≤ 3 * total
abbrev eligiblePlan (count total : Nat) (adopted approved : Bool) :=
  imbalance count total ∧ adopted = true ∧ approved = true
def implementGate (count total : Nat) (adopted approved agreement : Bool) :=
  eligiblePlan count total adopted approved ∧ agreement = true
abbrev goal (count total : Nat) := imbalance count total ∨ isolated count total
--@ 26942 27350 26949 | 三十、五十、五十一的边界在跨区方案与磁校设施的目的筛查中不同，隔离与失衡不可混用 | 百人学校，以原文术语统计，限第37I条首种拨款路径，未作任何个人种族分配
theorem projectTargets :
    goal 30 100 ∧ ¬eligiblePlan 30 100 true true ∧
    ¬goal 50 100 ∧ eligiblePlan 51 100 true true := by decide

--@ 26942 27350 | 失衡学校学生跨区计划已获通过而落实义务门槛尚未过的差集正是缺少规定的协议 | 固定居民就读该校，接收校合格，按第12A条分开测试，不直接判定获得席位
theorem agreementGap (n total : Nat) (agreement : Bool) :
    (eligiblePlan n total true true ∧ ¬implementGate n total true true agreement) ↔
      imbalance n total ∧ agreement = false := by
  cases agreement <;> simp [eligiblePlan,implementGate]

def construction (grant cost : Nat) := 4 * grant ≤ 3 * cost
def program (appropriated incurred reasonable qualified : Bool) :=
  appropriated && incurred && reasonable && qualified
--@ 26949 26950 | 设施建设上限恰好四分之三，达到该限额不能取代项目费用已经发生的核证 | 分开比较设施费第iii项与教育项目报销，只筛拨款入口，不推导必拨
theorem twoMagnetPaths (c : Nat) :
    construction (3*c) (4*c) ∧ ¬construction (3*c+1) (4*c) ∧
    program true false true true = false ∧ program true true true true = true := by
  simp [construction,program]; omega

-- Distances measured in tenths of one mile.
abbrev regionalRide (agreement : Bool) (grade : Nat) := agreement = true ∧ grade ≤ 12
abbrev rideAppeal (grade school stop : Nat) (declined petition : Bool) :=
  grade ≤ 6 ∧ 20 < school ∧ 10 < stop ∧ declined = true ∧ petition = true
abbrev reimburseRide (distance : Nat) (appropriated : Bool) :=
  15 ≤ distance ∧ appropriated = true
--@ 26880 27043 | 区域协议覆盖的七至十二年级学生，即使不满足镇校交通申诉年级条件，区域运送义务仍可存在 | 幼儿园取零，无私人道路等障碍，以第68条的保留语核第16C条
theorem olderPupil (g : Nat) :
    (regionalRide true g ∧ ¬rideAppeal g 21 11 true true) ↔ 6 < g ∧ g ≤ 12 := by
  simp [regionalRide,rideAppeal]; omega

--@ 26880 27043 | 区域接送义务、州报销距离及镇校交通申诉距离分开，恰好一英里半与二英里的结果不同 | 已拨款且其余报销条件齐备，住校距离按常用路线，申诉只开裁量入口
theorem distanceCuts :
    regionalRide true 3 ∧ ¬reimburseRide 14 true ∧ reimburseRide 15 true ∧
    ¬rideAppeal 3 20 11 true true ∧ ¬rideAppeal 3 21 10 true true ∧
    rideAppeal 3 21 11 true true := by decide

abbrev optionalFee (required eligible exempt : Bool) (fee cost : Nat) :=
  required = false ∧ eligible = false ∧ exempt = false ∧ fee ≤ cost
abbrev mealsRule (percent : Nat) (waived vote lost : Bool) :=
  waived = false ∧ (60 ≤ percent ∨ (50 ≤ percent ∧ percent < 60 ∧ vote = false ∧ lost = false))
--@ 27058 27043 | 学校识别比例达六成即使有退出表决也未过豁免，不能以全校免费早餐午餐替代个人交通费资格认定 | 第72A条按整数百分比，无困难豁免，个人联邦免费或减价资格须独立核验
theorem distinctMeals (personalEligible : Bool) :
    mealsRule 60 false true false ∧ ¬mealsRule 59 false true false ∧
    (optionalFee false personalEligible false 1 1 ↔ personalEligible = false) := by
  cases personalEligible <;> decide

def decline (trained vote : Bool) (date : Nat) := trained = true ∧ vote = true ∧ date ≤ 601
--@ 27058 27351 | 同为六月一日表决，五成档餐食项目可满足不迟于当日，择校退出要求严格更早 | 首次合格年且事前培训，择校有听证且多个席位，独立表决
theorem juneDifference (day : Nat) :
    (decline true true day ∧ freshSeats 2 true (some day)) ↔ day = 601 := by
  simp [decline, freshSeats]; omega

def townAppeal (grade school near : Nat) (similar deniedTuition deniedTrip request : Bool) :=
  grade ≤ 6 ∧ 30 < school ∧ near < 30 ∧ similar = true ∧ deniedTuition = true ∧
    (20 < near → deniedTrip = true) ∧ request = true
--@ 27043 | 邻镇等效学校在恰好二英里时可无运输拒绝事实，超过二英里而未到三英里时该事实不可省 | 第68条第二申诉路径，目的校为邻镇，原校距离三英里以上，行政裁量另核
theorem secondAppeal (distance : Nat) :
    townAppeal 6 31 distance true true false true ↔ distance ≤ 20 := by
  simp [townAppeal]; omega

def highSchool (beyondEight directVocational : Bool) := beyondEight && !directVocational
abbrev smallTown (families : Nat) (fourYears : Bool) := families < 500 ∧ fourYears = false
abbrev payTuition (families : Nat) (fourYears resident approved municipal state : Bool) :=
  smallTown families fourYears ∧ resident = true ∧ approved = true ∧ (municipal || state) = true
def altCertificate (refused filed unmet issued : Bool) := refused && filed && unmet && issued
--@ 27034 26858 | 小镇高中替代证书实际签发后等效，教育需要未满足并不自动替代签发 | 合格跨镇中学，州直接资助职业教学排除，申请由居住镇学监转送，批准学校另核
theorem substituteCertificate (issued : Bool) :
    (payTuition 499 false true (highSchool true false) false
       (altCertificate true true true issued) ↔ issued = true) ∧
    ¬payTuition 499 false true (highSchool true true) true false := by
  cases issued <;> decide

def instructionLimit (weeks : Nat) := 10000 + 150 * weeks
abbrev disabilityRoute (families : Nat) (fourYears disabled approved paid : Bool) :=
  smallTown families fourYears ∧ disabled = true ∧ approved = true ∧ paid = true
--@ 26855 27034 | 小镇通常跨镇学费义务与因身体残疾无法到校时的替代教学报销门槛不同，二十周替代上限为一百三十美元 | 第10条每年学费替代及实际授课周交通替代按分计，通常报销可低于上限，仍须满足通常条件
theorem substituteCost :
    disabilityRoute 499 false true true true ∧
    ¬payTuition 499 false true true false false ∧ instructionLimit 20 = 13000 ∧
    ¬disabilityRoute 500 false true true true := by decide

def shortened (emergency vote : Bool) := emergency && vote
abbrev aidCut (required openDays : Nat) (exempt : Bool) :=
  exempt = false ∧ openDays < required
--@ 26982 27008 | 高中因紧急停课获准较短学年并不等于州教育委员会特定豁免，缺日仍可能扣款 | 属第4条维持高中镇，仅一所必开校不足规定天数，180日仅为算例，未核其他减免或扣款比例
theorem emergencyCut (e : Bool) :
    (shortened true true = true ∧ aidCut 180 179 e) ↔ e = false := by
  cases e <;> decide

end MA.Schools50
#print axioms MA.Schools50.languageGap
#print axioms MA.Schools50.completePaper
#print axioms MA.Schools50.overlappingGrounds
#print axioms MA.Schools50.followUp
#print axioms MA.Schools50.newGround
#print axioms MA.Schools50.separateClocks
#print axioms MA.Schools50.lateExit
#print axioms MA.Schools50.admittedBefore
#print axioms MA.Schools50.noPooling
#print axioms MA.Schools50.charterDay
#print axioms MA.Schools50.siblingResidual
#print axioms MA.Schools50.placementLead
#print axioms MA.Schools50.residenceGap
#print axioms MA.Schools50.formerMember
#print axioms MA.Schools50.singleInitiative
#print axioms MA.Schools50.remoteOrders
#print axioms MA.Schools50.virtualCap
#print axioms MA.Schools50.oppositeBounds
#print axioms MA.Schools50.townInstead
#print axioms MA.Schools50.outsideContract
#print axioms MA.Schools50.switchedMinimum
#print axioms MA.Schools50.aslCourse
#print axioms MA.Schools50.laterFall
#print axioms MA.Schools50.priorMeeting
#print axioms MA.Schools50.independentBooks
#print axioms MA.Schools50.narrowerExcuse
#print axioms MA.Schools50.noticeRecipients
#print axioms MA.Schools50.materials
#print axioms MA.Schools50.diversityProcess
#print axioms MA.Schools50.applicantAndTeacher
#print axioms MA.Schools50.safeReturn
#print axioms MA.Schools50.referralFailures
#print axioms MA.Schools50.household
#print axioms MA.Schools50.twoNotices
#print axioms MA.Schools50.entryAttendance
#print axioms MA.Schools50.jointStaff
#print axioms MA.Schools50.transferRecovery
#print axioms MA.Schools50.projectTargets
#print axioms MA.Schools50.agreementGap
#print axioms MA.Schools50.twoMagnetPaths
#print axioms MA.Schools50.olderPupil
#print axioms MA.Schools50.distanceCuts
#print axioms MA.Schools50.distinctMeals
#print axioms MA.Schools50.juneDifference
#print axioms MA.Schools50.secondAppeal
#print axioms MA.Schools50.substituteCertificate
#print axioms MA.Schools50.substituteCost
#print axioms MA.Schools50.emergencyCut
