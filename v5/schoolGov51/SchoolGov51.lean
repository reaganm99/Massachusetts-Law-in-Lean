import Std
namespace MA.SchoolGov51

/- Local statutory predicates. Dates written as mmdd are valid local calendar
   dates in a fixed year. Business days, school days, calendar days and
   anniversaries are separate inputs. Satisfying a gate is not a final award. -/

-- §41 and §105D. Units are days credited by the adjudicator on a specific
-- uninterrupted appointment history. Calendar leave is NOT mechanically
-- converted to school days. In the case below the court supplied 56.
abbrev counted (target absence worked : Nat) := target ≤ target - absence + worked
abbrev persisted (retained : Bool) (target absence worked : Nat) :=
  retained = true ∧ counted target absence worked
abbrev completeFourth (retained : Bool) (full worked : Nat) :=
  retained = true ∧ full ≤ worked
--@ 26984 34993 | 受保护育儿假期间不新计任教日但保留已得日数，补足与强制再满整年两算法的分歧恰在续聘、已补缺且未满整年 | Chaloff 型连续任职，前三年仅一次缺口，缺口不超过总目标，第四年整年要求不少于缺口，无另行提前授予
theorem earnedNotReset (target gap worked full : Nat) (kept : Bool)
    (hg : gap ≤ target) (hf : gap ≤ full) :
    ((persisted kept target gap worked ∧ ¬ completeFourth kept full worked) ∨
      (completeFourth kept full worked ∧ ¬ persisted kept target gap worked)) ↔
    kept = true ∧ gap ≤ worked ∧ worked < full := by
  cases kept <;> simp [persisted,counted,completeFourth] <;> omega

def lateNonrenewal (protectedTeacher written : Bool) (mmdd : Nat) :=
  !protectedTeacher && !(written && decide (mmdd ≤ 615))
def tribunal (professional improper statutory : Bool) :=
  professional && improper && statutory
--@ 26984 26987 34993 | 复现 Chaloff 的五十六日缺口，第四学年补五十五日尚少一日，补五十六日取得身份，随后五月通知不能按未获身份分支处理 | 目标总日数不预定，原案续聘且无前三年有效拒聘，180日为校方抗辩，仲裁救济仍待裁量
theorem chaloff (target : Nat) (ht : 56 ≤ target) :
    ¬ persisted true target 56 55 ∧ persisted true target 56 56 ∧
    ¬ completeFourth true 180 56 ∧ lateNonrenewal true true 515 = false ∧
    tribunal true true true = true := by
  simp [persisted,counted,completeFourth,lateNonrenewal,tribunal]; omega

def grantedWeeks (sameEmployer sameChild : Bool) (a b : Nat) :=
  if sameEmployer && sameChild then decide (a+b ≤ 8) else decide (a ≤ 8 ∧ b ≤ 8)
def protectedNotice (twoWeeks outsideControl prompt : Bool) :=
  twoWeeks || (outsideControl && prompt)
--@ 34993 | 同雇主同一孩子的两名合格员工各休四周未超法定合计，任一追加一周即超；不可控迟告还须尽快告知 | 仅第105D条b最低周数及通知，不否定更优政策，已核雇主、服务和生育条件
theorem sharedLeave (n : Nat) (soon : Bool) :
    (grantedWeeks true true 4 (4+n) = true ↔ n = 0) ∧
    protectedNotice false true soon = soon ∧ protectedNotice false false soon = false := by
  simp [grantedWeeks,protectedNotice]; omega

def corps (accepted goodStanding : Bool) :=
  let leave := accepted && goodStanding
  (leave, false, false, leave)

def preserveRestoration (extended warnedBefore warnedAgain layoffException : Bool) :=
  !layoffException && !(extended && warnedBefore && warnedAgain)
--@ 34993 26986 | 育儿假首次已书面警示但再次延长前未警示，不能只凭超八周剥夺复职保障；和平队无薪假另有退休计时排除 | 雇主同意超期且另有后续延长，警示均指法定清楚说明，已排除同等岗位裁员；和平队例为公校良好在职教师
theorem distinctLeave (warning : Bool) :
    (preserveRestoration true true warning false = true ↔ warning = false) ∧
    preserveRestoration true true false true = false ∧
    corps true true = (true,false,false,true) ∧ (corps false true).1 = false := by
  cases warning <;> decide

def credentialRoute (spouse service inState otherStateGood owesTests : Bool) :=
  spouse && service && inState && otherStateGood && owesTests
abbrev temporary (good owesTests : Bool) (otherYears : Nat) :=
  good = true ∧ owesTests = true ∧ 3 ≤ otherYears
def statusCredit (conditionalService testsPassed : Bool) := conditionalService && testsPassed
--@ 26966 26984 | 合格军属持外州良好证书不足三年仍可落入专门发证义务，普通临时证路径则不满足；任教计时另以考试通过为条件 | 驻麻州且居住麻州的联邦军人配偶，暂未通过考试，普通临时证属裁量，非仅凭军属身份即授职业地位
theorem spouseRoute (years : Nat) (testsLater : Bool) :
    (credentialRoute true true true true true = true ∧
      ¬temporary true true years ∧ statusCredit true testsLater = true) ↔
     years < 3 ∧ testsLater = true := by
  simp [credentialRoute,temporary,statusCredit]

def earlyOption (principal prior : Bool) (service : Nat) :=
  principal && (prior || decide (1 ≤ service))
abbrev serviceStatus (qualified : Bool) (previousYears : Nat) :=
  qualified = true ∧ 3 ≤ previousYears
--@ 26984 26969 26977 | 学校图书管理员与持证学校心理师三年路径和校长建议下的一年提前授予路径不同 | 前两者均为委员会任命且连续完整公校服务，另举合格任课教师无外区身份，聘任持续；监督员及旧43A转引不在结论
theorem earlyIsOptional (years : Nat) :
    (earlyOption true false years = true ∧ ¬serviceStatus true years) ↔
     years = 1 ∨ years = 2 := by
  simp [earlyOption,serviceStatus]; omega

abbrev ordinaryContract (initial : Bool) (years : Nat) :=
  if initial then 1 ≤ years ∧ years ≤ 3 else 3 ≤ years ∧ years ≤ 5
abbrev renewPrincipal (notice lead : Nat) := notice = 0 ∨ lead < 60
--@ 26984 | 未获职业地位教师六月十五日书面不续聘与校长届满前六十日的端点不同，后者逾期自动续一年而非常规三至五年 | 教师逾期视为次年受聘，校长以1表示已通知，排除双方同意缩短合同及其他例外
theorem calendarSplit :
    lateNonrenewal false true 615 = false ∧ lateNonrenewal false true 616 = true ∧
    ¬renewPrincipal 1 60 ∧ renewPrincipal 1 59 ∧ ordinaryContract true 1 ∧
    ¬ordinaryContract false 1 ∧ ordinaryContract false 5 := by decide

def evaluationLate (administrator professional : Bool) (period : Nat) :=
  decide ((if administrator || !professional then 1 else 2) < period)
def developmentGap (annual filed learner language : Bool) :=
  !(annual && filed && (!learner || language))
--@ 26959 26978 | 享职业地位的普通教师隔年评估即使合格，学区年度专业发展计划仍须更新报送，且有英语学习者时须纳入二语习得培训 | 已核其他计划内容和经费，未把管理员评估放宽到两年，协商程序不能取消评估义务
theorem annualGap (filed language : Bool) :
    (evaluationLate false true 2 = false ∧ evaluationLate true true 2 = true ∧
    evaluationLate false false 2 = true ∧ developmentGap true filed true language = true) ↔
    filed = false ∨ language = false := by
  cases filed <;> cases language <;> decide

def endorsement (transition specialTeacher rehabilitation course field : Bool) :=
  (specialTeacher || (transition && rehabilitation)) && course && field
def reimbursement (teacher regulations improves : Bool) := teacher && regulations && improves
--@ 26967 26966 26970 | 持证康复顾问单凭此身份仅入过渡服务签注列名对象，课程与实务缺一不可，签注不自动触发教师学费补助 | 比较签注培训对象最低分支，个人发展续期、能力细则和专业证课程抵用另核，费用补助为地方裁量
theorem specialist (c f : Bool) :
    (endorsement true false true c f = true ∧ endorsement false false true c f = false ∧
     reimbursement false true true = false) ↔ c = true ∧ f = true := by
  cases c <;> cases f <;> decide

def district (municipal regional independentVoc countyVocAg : Bool) :=
  municipal || regional || independentVoc || countyVocAg
def planSatisfied (districtOrCharter priority dept : Bool) :=
  districtOrCharter && priority && dept
def amend (districtOrCharter adverse satisfies : Bool) :=
  districtOrCharter && adverse && !satisfies
--@ 26859 26819 26968 26782 | 独立职业学校在引入定义内，三年方案优先多样化且经认定才纳入视为满足，不能自动代替师资培养项目计划 | 第38G¾条b按后但书覆盖前句的读法，区级不合格与优先认定并存为假设，审批培训项目是另一主体
theorem priorities (confirmed : Bool) :
    (let covered := district false false true false
     (amend covered true (planSatisfied covered true confirmed) = true ↔ confirmed = false) ∧
     planSatisfied covered false confirmed = false) := by
  cases confirmed <;> decide

def localResidenceBar (listed continuingAction superintendentException : Bool) :=
  listed && continuingAction && !superintendentException
--@ 26959 | 副学监调任与被晋升为助理学监不可因名称近似一律处理为同一居民要求 | 固定 deputy 与 assistant 两职，第38条首段仅测禁止范围，不从例外推出可要求居住
theorem jobNames :
    localResidenceBar true true false = true ∧ localResidenceBar true true true = false ∧
    localResidenceBar true false false = false := by decide

def dueProcessFailure (calendarDays schoolDelay : Nat) (writing grounds records requested : Bool) :=
  decide (90 ≤ calendarDays) && !(writing && grounds && records && (!requested || decide (schoolDelay ≤ 10)))
def primaryDecision (principal assignedFull multiple superintendentOK : Bool) :=
  !principal || (assignedFull && !multiple && superintendentOK)
--@ 26987 26990 | 任教满九十日且请求复核，解聘通知附说明资料齐全后仍须在十个上课日内有合理机会，约阅档案不能救迟 | 一般市镇教师自行书面申请，另约阅档复印，会议合理性除时间外假定满足，排除裁员与不续聘
theorem documentsNotTiming (days school : Nat) :
    (dueProcessFailure days school true true true true = true ∧
      (let written := true; let appointment := true; written && appointment) = true) ↔
    90 ≤ days ∧ 10 < school := by
  simp [dueProcessFailure]

abbrev petitionTeacher (status : Bool) (afterDismissal : Nat) :=
  status = true ∧ afterDismissal ≤ 30
--@ 26987 26984 | 跨校教学的因故解聘不能由单校校长独断，教师三十日仲裁申请与校长十五日复核时限起算对象各异 | 已获地位教师接最终通知与在任校长接拟解聘通知分别计日，申请机会与实际胜诉分开
theorem twoNotices :
    primaryDecision true true true true = false ∧ primaryDecision true true false true = true ∧
    petitionTeacher true 30 ∧ ¬petitionTeacher true 31 ∧
    (15 ≤ (15 : Nat)) ∧ ¬ (16 ≤ (15 : Nat)) := by decide

def suspension (superintendent good simultaneous written : Bool) (advance : Nat) :=
  written && (decide (7 ≤ advance) || (superintendent && good && simultaneous))
def durationOK (beyondMonth consents : Bool) := !beyondMonth || consents
--@ 26991 26987 | 学监因正当理由即刻书面停职不免超一月同意要求，校长无权套用该即时通知例外 | 限书面已列原因，集体协议另核，不套用教师解聘九十日触发条件，停职仲裁只借程序
theorem immediateLimit (consent : Bool) :
    (suspension true true true true 0 = true ∧ suspension false true true true 0 = false ∧
    suspension false false false true 7 = true ∧ durationOK true consent = true) ↔
    consent = true := by
  cases consent <;> decide

def layoffBar (protectedTeacher availableCert incumbentProtected sameOrSimilar lower : Bool) :=
  protectedTeacher && availableCert && (!incumbentProtected || (sameOrSimilar && lower))
def displacementBar (senior credential atLeast : Bool) :=
  senior && !(credential && atLeast)
--@ 26987 26959 26966 | 同类岗位两人资格相等时，被裁禁令中较低资格分支不成立，年资较长者替代禁令也可能不成立 | 两人均有职业地位，现证有效，已依法评定，熟练与优秀不作区分；能否替代另核同资历决胜约定
theorem equalityBetweenBars (c : Bool) :
    layoffBar true c true true false = false ∧
    displacementBar true c true = !c ∧ layoffBar true c false false false = c := by
  cases c <;> decide

def transferDuty (superseded protectedTeacher openSlot certified : Bool) :=
  superseded && (protectedTeacher || (openSlot && certified))
def reductionBar (boston professional consent general change annuity : Bool) :=
  !boston && professional && !(consent || general || change || annuity)
--@ 26989 26992 | 区域新设导致职务替代时有身份者维持聘用，无身份者取决于空缺与证书；地区初始不得减薪和波士顿例外分开 | 比较新区域指定人员与一般市镇薪资修订，未将波士顿范围移至区域工资表，撤区资历顺序另核
theorem newDistrict (slot cert : Bool) (prior salary : Nat) :
    (transferDuty true true slot cert = true ∧ transferDuty true false slot cert = false ∧
     ¬ prior ≤ salary ∧ reductionBar true true false false false false = false) ↔
    (slot = false ∨ cert = false) ∧ salary < prior := by
  cases slot <;> cases cert <;> simp [transferDuty,reductionBar]

abbrev regSalary (yes total : Nat) := 2*total ≤ 3*yes
abbrev collabSalary (yes total : Nat) := total < 2*yes
--@ 26983 | 区域学区和教育合作体接受最低工资的地方拨款机构门槛不同，五家中三家可过后者而不过前者 | 仅1987年后原文条件，双方各自校董批准已过，原文1988、1989年度补助不能当今日拨款
theorem supermajority (yes n : Nat) :
    (collabSalary yes n ∧ ¬regSalary yes n) ↔ n < 2*yes ∧ 3*yes < 2*n := by
  unfold collabSalary regSalary; omega

abbrev repayment (leave paid worked refund : Nat) :=
  0 < leave ∧ leave ≤ 12 ∧ worked ≤ 2*leave ∧
  refund * (2*leave) = paid * (2*leave-worked)
--@ 26985 | 带薪研修假六个月承诺返岗十二个月，履行九个月须返所领四分之一，不能以已超过请假长度即免返 | 任意可四等分薪资，任职资格和事先书面承诺均已核，无舍入；不套用专业组织主席任职假
theorem refund (u : Nat) :
    repayment 6 (4*u) 9 u ∧ (0 < u → ¬ repayment 6 (4*u) 9 0) := by
  unfold repayment; omega

abbrev townDirector (inDistrict approvedBefore : Bool) :=
  inDistrict = false ∧ approvedBefore = true
abbrev groupDirector (towns : Nat) (city allVoted : Bool) :=
  2 ≤ towns ∧ city = false ∧ allVoted = true
abbrev withdrawal (mmdd : Nat) (approved : Bool) := mmdd < 1201 ∧ approved = true
--@ 26960 26962 26963 | 两镇共同聘用职业指导主任可行，含市不可；十一月末表决且获准仍到次年六月底才退出，当年十二月不能直接走非成员镇聘任路径 | 第38A、C、D条，合规镇聘者视同正规教师，未由此推定已有职业地位
theorem joining :
    groupDirector 2 false true ∧ ¬groupDirector 2 true true ∧
    withdrawal 1130 true ∧ ¬withdrawal 1201 true ∧
    ¬townDirector true true ∧ townDirector false true := by decide

abbrev feeCap (base extra salary : Nat) (fullYear : Bool) :=
  base ≤ 2 ∧ (extra = 0 ∨ (fullYear = true ∧ 20*extra ≤ salary))
def officialBan (director superintendent findsTeacher accepts : Bool) :=
  accepts && (director || (superintendent && findsTeacher))
--@ 26995 26965 27042 | 公校教职介绍一般费用及百分之五上界均通过，对收取报酬的职业指导主任和学监仍各有专门禁令 | 首年全年可任，金额整美元，额外费只为取得该职位，主任定罪即时空缺另核，不由上界推合法
theorem feeNotSafe :
    feeCap 2 50 1000 true ∧ ¬feeCap 2 51 1000 true ∧ ¬feeCap 2 1 1000 false ∧
    officialBan true false true true = true ∧ officialBan false true true true = true := by decide

def relative (spouse parent child sibling inlawParentChildSibling : Bool) :=
  spouse || parent || child || sibling || inlawParentChildSibling
def relatedHire (covered assignmentToOwn hiring : Bool) (leadDays : Nat) :=
  covered && (assignmentToOwn || hiring) && decide (leadDays < 14)
--@ 27042 44475 | 校长配偶的兄弟姐妹在校长本校任职须提前两周书面通知委员会，同一人仅派到别校不落该分支 | 只测校长亲属分配，无其他校董及行政人员亲属关系，书面已提供，不判回避义务
theorem priorWriting (n : Nat) :
    (relatedHire (relative false false false false true) true false n = true ∧
     relatedHire true false false n = false) ↔ n < 14 := by
  simp [relative,relatedHire]

-- Distinguish permission to accept the applicant and permission to attend.
def tuitionBarrier (admitted homeApproved exempt : Bool) :=
  admitted && !(homeApproved || exempt)
def causeQuestion (voc applicant direct throughThird : Bool) :=
  voc && applicant && (direct || throughThird)
--@ 27267 27177 | 普通外地职教双批准流程中送出学区未准学费时，学校已录取仍不推出出席，年龄符合也不能补缺 | 部门流程作为外部前提，设独立工业学校日班年龄十五且非例外项目，不将学费审批当专员审批
theorem tuitionNotAdmission (approved : Bool) :
    (tuitionBarrier true approved false = true ∧ 14 < (15:Nat)) ↔ approved = false := by
  cases approved <;> decide

--@ 35607 35609 27267 27221 | 申请人年龄已被专员独立考虑时，若同时有学校引发的第三方口头查问，单核直接询问恰在无直接而有间接时漏判 | 学校满足职训定义且申请未终结，已有独立资料不是后续学校发问的抗辩，归责事实外给
theorem indirect (direct third : Bool) :
    (causeQuestion true true direct third ≠ causeQuestion true true direct false) ↔
    direct = false ∧ third = true := by
  cases direct <;> cases third <;> decide

def specialistStatus (appointed library psychologist certified : Bool) (years : Nat) :=
  appointed && (library || (psychologist && certified)) && decide (3 ≤ years)
--@ 26969 26977 26984 | 比较图书管理员与心理师的特别任职条款，心理师持证为独立条件，即使服务年限已满也须单核 | 市镇学校委员会任命，连续完整三学年且续聘，限特别条款适用性；非排除第41条一般文字及证书法
theorem licensureGate (n : Nat) (cert : Bool) :
    specialistStatus true true false false n ≠ specialistStatus true false true cert n ↔
    3 ≤ n ∧ cert = false := by
  cases cert <;> simp [specialistStatus]

def differentiated (employedUnder38A assignedByGroup : Bool) :=
  employedUnder38A && !assignedByGroup
def teacherAppointment (effective38A : Bool) := effective38A
--@ 26960 26962 26984 | 合规镇聘职业指导主任视为教师并不直接等于具三年职业身份 | 单镇而非联合聘用，任职持续，以一般三年门槛为假定，无其他任教年资或提前授予
theorem deemedTeacher (years : Nat) :
    (teacherAppointment (differentiated true false) = true ∧
      ¬serviceStatus (teacherAppointment (differentiated true false)) years) ↔
    years < 3 := by
  simp [teacherAppointment,differentiated,serviceStatus]

def reliefDenied (improper punitive nominal consequential outsideComp : Bool) :=
  improper && (punitive || nominal || consequential || outsideComp)
--@ 26987 34993 | 仲裁重审即使认定解聘不当，仍不得因育儿假被不当处理在该程序中另给惩罚性赔偿，复职补薪并非必给 | 仅第42条仲裁可选项，不排除法定其他救济，不把 Chaloff 发回裁决当作具体金钱数额判决
theorem reliefScope (punitive : Bool) :
    reliefDenied true punitive false false false = punitive ∧
    reliefDenied true false true false false = true ∧
    reliefDenied true false false false false = false := by
  cases punitive <;> decide

abbrev proStrength (renewInIndividual trainingBoth : Bool) :=
   renewInIndividual = true ∧ trainingBoth = true
--@ 26967 26978 | 含两类技能培训的学区发展计划不能替代签注续期纳入个人计划的规定 | 对照过渡与孤独症签注的共同续期要求，不测试个人已完成续证
theorem dualPlans :
    ¬proStrength false true ∧ ¬proStrength true false ∧ proStrength true true := by decide


-- Regional districts. Count affirmative members, not votes cast, whenever
-- the statute refers to all members. All relevant groups are nonempty.
abbrev majority (yes total : Nat) := total < 2*yes
abbrev twoThirds (yes total : Nat) := 2*total ≤ 3*yes
abbrev planner (meeting : Bool) (select school : Nat) :=
  meeting = true ∨ (majority select 5 ∧ majority school 7)
abbrev expenseCap (prior cost : Nat) := 1000*cost ≤ prior
--@ 26869 | 五名行政委员与七名校董各自过半，合计七票仍可能失败；上年估值千分之一是专门筹划经费上界 | 委员均有效投票，镇民大会另一许可路径独立，假设三人无薪筹划委员会组成合规
theorem planningVote (k : Nat) :
    planner false 3 4 ∧ ¬planner false 4 3 ∧ planner true 0 0 ∧
    expenseCap (1000*k) k ∧ ¬expenseCap (1000*k) (k+1) := by
  simp [planner,majority,expenseCap]

def study (fiscal educational construction costs financing sent : Bool) :=
  fiscal && educational && construction && costs && financing && sent
def recommendationGap (recommend : Bool) (alternatives detailed : Nat) :=
  recommend && decide (detailed < alternatives)
def duplicates (operating member same permission : Bool) :=
  operating && member && same && !permission
--@ 26870 26871 | 即使可行性研究和报告完成，两项建议仅备一份对应方案仍缺，职业与一般区域可双重成员不免重复课程审批 | 一份只覆盖一项，协议其他要素外核，同类职业教育且职业学区已在运作
theorem alternatives (permission : Bool) :
    (study true true true true true true = true ∧ recommendationGap true 2 1 = true ∧
      recommendationGap false 0 0 = false ∧ duplicates true true true permission = true) ↔
    permission = false := by
  cases permission <;> decide

abbrev openMeeting (delay : Nat) := delay ≤ 30
abbrev representative (delay : Nat) := 35 ≤ delay ∧ delay ≤ 50
def formation (a b : Bool) := a && b
--@ 26875 26869 | 收同一建议的开放式镇会和代表制镇选均不能以同一延迟日满足两个时窗，各镇通过与筹划组织瑕疵另核 | 两镇，法定格式及部门批准齐备，明列可治愈瑕疵仅筹建组成，未补救投票程序错误
theorem incompatibleDates (n : Nat) :
    ¬ (openMeeting n ∧ representative n) ∧ openMeeting 30 ∧ representative 35 ∧
    representative 50 ∧ formation true false = false := by
  simp [openMeeting, representative, formation]; omega

abbrev byTown (a n b m : Nat) := majority a n ∧ majority b m
abbrev pooled (a n b m : Nat) := majority (a+b) (n+m)
--@ 26875 26873 26876 | 两镇各自过半必推出汇总过半，反向差集在一镇过半余量严格超过另一镇不足数且后者未过半 | 指设立与另案第16条n债务选举的文字合并读法，均仅计有效投票，非同一事项的可选计法
theorem pooledBoundary (a n b m : Nat) :
    (pooled a n b m ∧ ¬byTown a n b m) ↔
    (2*a ≤ n ∧ n-2*a < 2*b-m) ∨ (2*b ≤ m ∧ m-2*b < 2*a-n) := by
  unfold pooled byTown majority; omega

abbrev memberLease (initial extension : Nat) (districtOption : Bool) :=
  initial ≤ 20 ∧ (extension = 0 ∨ (districtOption = true ∧ extension ≤ 20))
abbrev ordinaryLease (years : Nat) := years ≤ 25
--@ 26872 26876 | 成员镇校舍协议可设二十年并由区域选择再延二十年，普通教育房地租赁二十五年上限不能直接套到初始期 | 只比较第14C与16条q的期限谓词，保留重合时特别条款解释，非裁断四十年可执行
theorem leaseSpread (years : Nat) :
    ((ordinaryLease years ∧ ¬memberLease years 0 false) ↔ 20 < years ∧ years ≤ 25) ∧
    memberLease 20 20 true ∧ ¬memberLease 20 20 false ∧ ¬ordinaryLease 40 := by
  simp [memberLease,ordinaryLease]; omega

abbrev electorate (requiresVote : Bool) (yes members : Nat) :=
  requiresVote = true ∨ twoThirds yes members
abbrev debtNotice (delay : Nat) (elapsed : Bool) := delay ≤ 7 ∧ elapsed = true
abbrev electionNotice (posting publication : Nat) := 10 ≤ posting ∧ 10 ≤ publication
--@ 26873 26876 | 区域协议未要求公投也可由全体九人六票改走公投，公投公告及张贴均至少十日前，原路径另有七日书面和六十日等待 | 已授权单一债务，elapsed 表示六十日已届满，第16条n对d的用途期限转引不在此决定等待期是否重叠
theorem debtChoice :
    electorate false 6 9 ∧ ¬electorate false 5 9 ∧ electorate true 0 9 ∧
    debtNotice 7 true ∧ ¬debtNotice 7 false ∧ ¬debtNotice 8 true ∧
    electionNotice 10 10 ∧ ¬electionNotice 10 9 := by decide

abbrev vocationalDebt (agreed : Bool) (total noDisapproval fundingDay : Nat) :=
  agreed = true ∧ twoThirds noDisapproval total ∧ fundingDay ≤ 90
abbrev life (years useful : Nat) := years ≤ 30 ∧ years ≤ useful
--@ 26876 26885 | 一镇反对不必阻断三镇职业学区债务，另两镇须及时承担全部债务且不能把份额回推给反对镇 | 协议明列该备选路径，六十日内一镇多数反对，合同明确排除其分摊；期限取三十年与项目寿命中较短者
theorem rejectButProceed (days years useful : Nat) :
    (vocationalDebt true 3 2 days ∧ ¬vocationalDebt true 3 1 days ∧
    life years useful) ↔ days ≤ 90 ∧ years ≤ min 30 useful := by
  simp [vocationalDebt,twoThirds,life]; omega

def mustNotify (generalDistrict vacancyDistrict : Bool) := generalDistrict || vacancyDistrict
abbrev clerkFails (regular vacancy : Bool) (mmdd : Nat) (details : Bool) :=
  mustNotify regular vacancy = true ∧ (415 < mmdd ∨ details = false)
--@ 26874 | 仅补空缺也走全区双年州选举时四月十五日仍须提供姓名和邮址，选举形式授权不能代替书记通知 | 所有地区均另须指定书记，只核明列触发情形
theorem vacancy :
    ¬clerkFails false true 415 true ∧ clerkFails false true 416 true ∧
    clerkFails false true 415 false ∧ ¬clerkFails false false 416 false := by decide

def fiscalConflict (accountant treasurer assistant money : Bool) :=
  accountant && (treasurer || assistant || money)
def regularBook (votes orders proceedings permanent : Bool) :=
  votes && orders && proceedings && permanent
--@ 26877 26936 | 区域秘书与财务官可同任并不解除兼任镇会计类职务人员的收支禁令，地方永久簿册若仅记票决仍欠命令及程序 | 分开区域任命与一般校董会秘书，不据此假定两类秘书都是同一人
theorem separation (accountant : Bool) :
    fiscalConflict accountant true false false = accountant ∧
    fiscalConflict true false false true = true ∧ regularBook true false false true = false := by
  cases accountant <;> decide

abbrev annualAudit (publicSession director recipient : Bool) (days : Nat) :=
  publicSession = true ∧ director = true ∧ recipient = true ∧ days ≤ 10
def periodicAudit (executives committees : Bool) := executives && committees
--@ 26877 26883 | 区域年度会计师报告公开接收并十日内送指定主体，仍可能不满足周期审计向各市镇校董会送达的要求 | 比较两个接收人清单，不认定属于同一次审计，法定地方首长均已收到
theorem recipients (allBoards : Bool) :
    (annualAudit true true true 10 ∧ ¬annualAudit true true true 11 ∧
      periodicAudit true allBoards = false) ↔ allBoards = false := by
  cases allBoards <;> decide

def bonusRate (formed k : Nat) :=
  if 1993 < formed && 1 ≤ k && k ≤ 5 then 60-10*k else 0
def localBase (cost debt otherAid bonus : Nat) := cost+debt-(otherAid+bonus)
--@ 26881 26878 | 1993财年后成立区域学区的五年奖励总额在人数恒定时为每人150美元，第六年本项为零，对应筹款基数差额可计算 | 成立后首财年为一，按第16D条g，预算收入未抵至负数，其他资助和现行拨款条件另核
theorem decliningScale (n cost debt : Nat) (h : 50*n ≤ cost+debt) :
    bonusRate 1993 1 = 0 ∧ bonusRate 1994 6 = 0 ∧
    (bonusRate 1994 1 + bonusRate 1994 2 + bonusRate 1994 3 +
       bonusRate 1994 4 + bonusRate 1994 5)*n = 150*n ∧
    localBase cost debt 0 (bonusRate 1994 1 * n) + 50*n = cost + debt := by
  simp [bonusRate,localBase]; omega

abbrev ordinaryPass (board members towns total : Nat) :=
  twoThirds board members ∧ twoThirds towns total
abbrev reallocation (towns total old revised : Nat) :=
  towns = total ∧ old ≤ revised
--@ 26878 | 委员会及地方拨款机构各过全体三分之二可通过年度预算，重新分配法定出资总和还要全体成员同意且不得减总额 | 同例成员均有效表决，未推重分配可改变次年出资
theorem unanimous :
    ordinaryPass 6 9 2 3 ∧ ¬reallocation 2 3 300 300 ∧
    ¬reallocation 3 3 300 299 ∧ reallocation 3 3 300 300 := by decide

abbrev oldCert (elapsed date : Nat) := elapsed ≤ 30 ∧ date ≤ 430
abbrev secondCert (elapsed : Nat) := elapsed ≤ 7
--@ 26878 26879 | 年度原始核证和削减后重证均有三十日，而未通过后改定预算重证只有七日；原始另不得晚于四月底 | 分别自通过预算或减额投票起算，三种不同事件，非将不成立原始日期输入实案
theorem certificationGap (elapsed date : Nat) :
    (oldCert elapsed date ∧ ¬secondCert elapsed ∧ elapsed ≤ 30) ↔
      7 < elapsed ∧ elapsed ≤ 30 ∧ date ≤ 430 := by
  unfold oldCert secondCert; omega

abbrev canSkip (n previous revised : Nat) := 3 ≤ n ∧ revised ≤ previous
def inferred (n prev nextAmt : Nat) (elapsed noMeeting narrow : Bool) :=
  elapsed && noMeeting && decide (3 ≤ n) && (!narrow || decide (nextAmt ≤ prev))
--@ 26878 | 四十五日未开会的拟制赞成若受前句既有拨款限制，两读法异判恰为三镇以上、届满未会且先前金额不足 | 第16B条修订预算，宽读取同段三成员范围但不取金额限制，不裁定拟制是否可增同年分摊
theorem noMeeting (n old revised : Nat) (expired absent : Bool) :
    inferred n old revised expired absent true ≠ inferred n old revised expired absent false ↔
    expired = true ∧ absent = true ∧ 3 ≤ n ∧ old < revised := by
  cases expired <;> cases absent <;> simp [inferred] <;> omega

--@ 26878 | 三镇一票赞成一票反对且另一镇未开会，先前九十改为一百时是否算拟制票会改变预算三分之二结论 | 只算阈值，第三镇在窄读下未计票并不等同实际反对，保留无决和行政处理
theorem outcomeVote :
    (1 + (if inferred 3 90 100 true true true then 1 else 0) : Nat) < 2 ∧
    twoThirds (1 + (if inferred 3 90 100 true true false then 1 else 0)) 3 ∧
    ¬canSkip 3 90 100 ∧ canSkip 3 100 100 ∧ ¬canSkip 2 100 100 := by decide

abbrev recommit (members no : Nat) := 3 ≤ members ∧ members < 3*no
abbrev specialMeeting (members no : Nat) := members = 2 ∧ 1 ≤ no
--@ 26878 | 全员明示二元表决时，至少三镇重证未过正好对应反对严格多于三分之一，两镇则转特别全区会议 | 假定有有效反对票，排除未开会、弃权及其他推定，另行全区会议按出席投票者多数计
theorem absenceMatters (members yes no : Nat) (all : yes+no=members) (hm : 2 ≤ members) :
    (¬twoThirds yes members ↔ recommit members no ∨ specialMeeting members no) := by
  unfold twoThirds recommit specialMeeting; omega

def excessScaled (balance operating capital : Nat) :=
  20*balance - (operating+capital)
--@ 26879 | 未占用余额仅超过下一财年营运和预算资本合计的百分之五部分冲减分摊，漏掉资本导致多扣恰需有资本且已超营运基准 | 金额以二十分之一美元表示结果，输入整美元，未决定非整单位舍入
theorem missingCapital (balance operating capital : Nat) :
    excessScaled balance operating capital < excessScaled balance operating 0 ↔
    0 < capital ∧ operating < 20*balance := by
  unfold excessScaled; omega

abbrev localControl (totalVote bindingLine over : Bool) :=
  totalVote = true ∧ bindingLine = false ∧ over = false
abbrev revision (afterMeeting notAssessed : Bool) (information reported recertDelay : Nat) :=
  afterMeeting = true ∧ notAssessed = true ∧ information ≤ 1031 ∧ reported ≤ 1201 ∧ recertDelay ≤ 30
--@ 26879 26926 | 年会后重证且未课税时可免另行镇会按新额计税，但并未授权镇机关给校董拨款附强制科目 | 限第16B½条信息、报告和重证均按时，区分无约束建议，未把迟报自动解释为无效
theorem budgetAutonomy :
    revision true true 1031 1201 30 ∧ ¬revision true true 1101 1201 30 ∧
    localControl true false false ∧ ¬localControl true true false := by decide

abbrev deposit (permission : Bool) (amount prior valuation current : Nat) :=
  (20*amount ≤ prior ∨ permission = true) ∧ 20*(current+amount) ≤ valuation
abbrev fundVote (yes members localYes localTotal : Nat) :=
  majority yes members ∧ majority localYes localTotal
--@ 26886 26879 | 专员可以批准高于上年分摊百分之五的稳定基金年度存入额，却不能突破均衡估值百分之五的时点上限 | current 已含利息，未把第16B½条超额结余基数移植到本基金
theorem fundLimits (amount prior valuation current : Nat) :
    (deposit true amount prior valuation current ∧ ¬deposit false amount prior valuation current) ↔
    prior < 20*amount ∧ 20*(current+amount) ≤ valuation := by
  simp [deposit]; omega

--@ 26886 26876 | 稳定基金两道多数可成立却不足以动用，学校建筑借款用途仍要全体委员三分之二 | 已有借款合格用途，第16条k年度报告仍须增列基金余额和收支
theorem spendingVote :
    fundVote 5 9 2 3 ∧ ¬twoThirds 5 9 ∧ twoThirds 6 9 ∧
    (let balance := true; let movements := false
     (balance && movements) = false) := by decide

def receiptRoute (regional accepted nonresident foster : Bool) :=
  (regional || accepted) && (nonresident || foster)
--@ 26882 27056 | 相同非居民学费及州拨寄养生补偿在区域规则与市镇接受制之间的专户触发差集 | 比较第16D½和第71F各自主体，不推资金混同或其他财务法豁免
theorem differentTreasuries (accepted tuition foster : Bool) :
    receiptRoute true false tuition foster ≠ receiptRoute false accepted tuition foster ↔
    accepted = false ∧ (tuition = true ∨ foster = true) := by
  cases accepted <;> cases tuition <;> cases foster <;> decide

def survives (sameRule sameApplication invalid : Bool) :=
  !(invalid && sameRule && sameApplication)
def contributor (regional teaching : Bool) := regional && !teaching
--@ 26884 26888 | 若仅另一个人情形中的适用被判无效，区域学区为非教学人员设缴费退休制度的义务不因此消失 | 第16I条仅按可分性测试，假定失效范围确定，未认定存在该裁判，受第32章适用规定约束
theorem severed (teaches : Bool) :
    (survives true false true && contributor true teaches) = !teaches ∧
    survives false true true = true ∧ survives true true true = false := by
  cases teaches <;> decide

-- External control: 603 CMR 41.05(3)(d), revised budget after disapproval.
def ruleVote (elapsed voted : Bool) (old revised : Nat) :=
  elapsed && !voted && decide (revised ≤ old)
--@ 26878 | 窄读未开会与规章未投票的积极拟制门槛仍不同，既有拨款充足时在开会未票或仅两成员时有差异 | 603 CMR 41.05第3款d仅外核，期满无延后有效票，票须经开会，排除初次镇会散会推定及其他独立事由
theorem silenceModes (n old revised : Nat) (met voted : Bool)
    (valid : voted = true → met = true) :
    (ruleVote true voted old revised = true ∧
      inferred n old revised true (!met) true = false) ↔
    voted = false ∧ revised ≤ old ∧ (met = true ∨ n < 3) := by
  cases met <;> cases voted <;> simp_all [ruleVote,inferred] <;> omega

abbrev amended (n yes : Nat) (increase allIncreasedApprove : Bool) :=
  twoThirds yes n ∧ (increase = true → allIncreasedApprove = true)
--@ 26878 | 已通过预算后再提增加单镇分摊的修正，即使其余两镇都同意仍不能绕过该镇同意 | 外核603 CMR 41.05第5款，三成员在同一财年，已过区域表决，明确反对排除无票拟制
theorem individualVeto :
    twoThirds 2 3 ∧ ¬amended 3 2 true false ∧ amended 3 2 true true ∧
    ruleVote true true 100 101 = false := by decide


-- Instruction, special accounts and cross-town attendance.
def salesDeposit (regional accepts board localMaj : Bool) (receipts : Nat) :=
  (if regional then board && localMaj else accepts) && decide (receipts ≤ 15000)
abbrev kitchenTerms (equipment : Nat) (salary : Bool) := equipment ≤ 5000 ∧ salary = false
abbrev lunchRules (daily school : Nat) := school < 10*daily
def netFood (sales expenses : Nat) := sales-expenses
--@ 26890 26951 | 学生经营餐饮若兼具烹饪课程和商业示范资格，年度专项收入与逐月净额转账是两种基数，十个百分点恰未触发余学年规则 | 假设同一项目双重资格且当年仅当月有收入，净额先扣支出，不裁定两个账户间资金可否先入后转
theorem foodOverlap :
    salesDeposit true false true true 15000 = true ∧
    kitchenTerms 5000 false ∧ ¬kitchenTerms 5001 false ∧ ¬kitchenTerms 100 true ∧
    netFood 15000 4000 = 11000 ∧ ¬lunchRules 10 100 ∧ lunchRules 11 100 := by decide

abbrev separatelyKept (gross net retained : Nat) :=
  retained = gross ∧ retained+net = gross
--@ 26890 26951 | 若又要求全部实收持续原封保留且不准双重记账，则不可能另行转出同笔正净额，差集恰为销售额大于成本 | 额外持续保留仅为反事实，原条文允许烹饪项目用途支出，不断言两个专户必冲突
theorem imposedFreeze (gross cost : Nat) :
    (¬∃ k, separatelyKept gross (netFood gross cost) k) ↔ cost < gross := by
  simp [separatelyKept,netFood]; omega

abbrev materials (interest principalUsed lower upper : Nat) :=
  principalUsed = 0 ∧ 10*(lower+upper) = 9*interest ∧ lower = upper
--@ 26899 | 只以全年利息九成且两学段对半的方案，利息每二十单位须各支九单位，不能动本金补奇数 | 已接受设立，金额整单位，按九成授权全用而非强制用足
theorem equalShares (k x y : Nat) :
    materials (20*k) 0 x y ↔ x=9*k ∧ y=9*k := by
  unfold materials; omega

abbrev tvBudget (pupils dollars : Nat) (range : Bool) :=
  range = true ∧ dollars ≤ pupils
abbrev tvRepaid (paid back aggregate : Nat) (agreement funded : Bool) :=
  agreement = true ∧ funded = true ∧ 2*back = paid ∧ aggregate ≤ 250000
def tvContentBar (ad sect church election : Bool) := ad || sect || church || election
abbrev trustExpense (available proposed : Nat) := proposed ≤ available
--@ 26865 26867 26868 | 教育电视地方预算每生一元与州报销一半不替代信托基金可用余额约束，且足额资金也不能赞助商业广告 | 有书面共担协议和拨款，州合计不超二十五万美元，信托为另一路，未解总额不足时分摊
theorem television :
    tvBudget 500 500 true ∧ ¬tvBudget 500 501 true ∧
    tvRepaid 500 250 250000 true true ∧ ¬tvRepaid 500 250 250001 true true ∧
    ¬trustExpense 500 501 ∧ trustExpense 500 500 ∧ tvContentBar true false false false = true := by decide

def transmission (representatives members : Nat) :=
  decide (members = 12 ∧ representatives ≥ 7)
abbrev annualBook (accurate : Bool) (month : Nat) := accurate = true ∧ month = 12
--@ 26865 26867 | 十二人教育电视执行委员会的出资系统代表至少七名，与每年十二月信托账目报告不能互替 | 委员任命及资金已核，项目财政报销另以十一月二十日为界
theorem twoMonths :
    transmission 6 12 = false ∧ transmission 7 12 = true ∧
    ¬annualBook true 11 ∧ annualBook true 12 := by decide

def eveningNeeded (certificated : Nat) := decide (20 ≤ certificated)
abbrev highNeededAt50000 (qualified signers : Nat) :=
  50 ≤ signers ∧ signers ≤ qualified
def advanceCap (bound boston reimbursed : Bool) : Nat :=
  if bound then 0 else if boston then 5 else if reimbursed then 20 else 25
--@ 26891 26892 26898 | 镇内合格就业证达二十人触发次学年四十晚路径，恰五万人城市夜间高中则另看五十名合资格居民请愿，不能推出学生本人有到课义务 | 两例分别判断，不解人口更高城市，学生收费为单课程且零仅表示该授权不能收
theorem eveningDistinction :
    eveningNeeded 19 = false ∧ eveningNeeded 20 = true ∧
    ¬highNeededAt50000 60 49 ∧ highNeededAt50000 50 50 ∧
    advanceCap true false false = 0 ∧ advanceCap false true false = 5 ∧
    advanceCap false false true = 20 ∧ advanceCap false false false = 25 := by decide

abbrev eligibleMinor (age hours : Nat) (permit vacationsOnly : Bool) :=
  age < 16 ∧ 6 ≤ hours ∧ permit = true ∧ vacationsOnly = false
abbrev requestExemption (first second : Nat) := first < 200 ∧ second < 200
def mandatoryAgain (accepted : Bool) (total : Nat) := accepted && decide (200 ≤ total)
--@ 26900 | 两年各未满二百才可申请继续学校豁免，获准后再满二百即恢复，假期专职人员不能计入 | 已接受1919年法，先前曾强制开办，核过两年指定记录，按许可及每日时长筛人
theorem exemptions :
    eligibleMinor 15 6 true false ∧ ¬eligibleMinor 15 6 true true ∧
    ¬eligibleMinor 16 8 true false ∧ requestExemption 199 199 ∧
    ¬requestExemption 200 199 ∧ mandatoryAgain true 200 = true := by decide

abbrev continuationHours (unemployed longSession : Bool) (attended : Nat) :=
  if unemployed && longSession then 20 ≤ attended else 4 ≤ attended
def equivalence (regular requested discretion : Bool) :=
  regular && (requested || discretion)
def returnHome (under16 crossTown unemployed approved : Bool) :=
  under16 && crossTown && unemployed && approved
--@ 26901 26904 26900 | 曾在外镇就业者暂时失业，在有二十课时时段下每周四小时已不够，符合条件可要求回居住地；家长申请时正规教育可抵 | 一直负有到课义务且未满十六，未决双地点协调和短课时时段，未将可要求解释为自动移转
theorem jobLoss (hours : Nat) :
    (continuationHours false true hours ∧ ¬continuationHours true true hours ∧
     returnHome true true true true = true ∧ equivalence true true false = true) ↔
    4 ≤ hours ∧ hours < 20 := by
  simp [continuationHours,returnHome,equivalence]

abbrev townTuition (requiredElsewhere fixed : Bool) (fee average : Nat) :=
  requiredElsewhere = true ∧ fixed = true ∧ fee ≤ average
def publicStatus (established externalSite approved : Bool) :=
  (established, externalSite && approved)
--@ 26902 26903 26901 26904 | 继续学校即使利用既有机构仍属公校体系，只有异镇强制到课例才进入本居住镇付费规则，费额不得高于全州人均维护费 | 已获部门场地核准，专员定额，转回本镇且已无异镇义务为独立假设，不凭校址推出付款
theorem townPayment (avg : Nat) :
    publicStatus true true true = (true,true) ∧ publicStatus true true false = (true,false) ∧ townTuition true true avg avg ∧
    ¬townTuition false true avg avg ∧ ¬townTuition true true (avg+1) avg := by
  simp [publicStatus,townTuition]

abbrev forfeiture (estimate lost returned : Nat) :=
  lost = 2*estimate ∧ 5*returned = 3*lost
--@ 26905 26900 | 依法须办却拒拨经费，扣减为估算两倍，其中五分之三交校董会，故返款而非净扣额超过估算 | 应付州款足额，估算为五的正倍数，返款依法专用，非本镇自由收入
theorem netLoss (k : Nat) (h : 0 < k) :
    forfeiture (5*k) (10*k) (6*k) ∧ 5*k < 6*k ∧
    10*k-6*k < 5*k := by
  unfold forfeiture; omega

def extendedSubmission (need vote : Bool) := need && vote
def servicesReady (need vote written approved standard feeRule : Bool) :=
  extendedSubmission need vote && written && approved && standard && feeRule
def separateCash (cash fees allotment : Nat) := cash+fees+allotment
--@ 26906 26907 26908 | 延时服务需求及设立票决触发书面计划，已获书面批准仍不能省略家长分摊规则，捐赠场地不计现金专户 | 主管机关标准另核，列举三类现金，未规定家长具体金额
theorem serviceFunding (fee : Bool) :
    (extendedSubmission true true = true ∧ servicesReady true true true true true fee = false ∧
      separateCash 15 20 5 = 40) ↔ fee = false := by
  cases fee <;> decide

abbrev borrowBridge (written upfront localOK : Bool) (loan grant : Nat) :=
  written = true ∧ upfront = true ∧ localOK = true ∧ loan ≤ grant
abbrev refunding (months additional : Nat) := months < 12 ∧ months + additional ≤ 12
--@ 26909 26908 | 联邦拨款垫支借据即使在额度内，短债换发仍须自原始发行一年内到期，不能重置一年 | 本镇书面合同、垫付和地方批准齐备，按整月同日并无闰日，收到拨款后另须优先偿债
theorem maturity (months extra : Nat) (small : months < 12) :
    (borrowBridge true true true 500 500 ∧ extra ≤ 12 ∧ ¬refunding months extra) ↔
      extra ≤ 12 ∧ 12 < months+extra := by
  simp [borrowBridge,refunding,small]

def lectures (competent topic localBook : Bool) :=
  (competent && topic,competent && topic && localBook)
def summerCredit (summer regular : Bool) := !summer && regular
--@ 26912 26913 | 暑期科学讲座可聘适任人员及介绍本地图书，若作为暑假学校开课则不得强制或计作法定出席 | 仅交叉已获授权的自然科学课和当地公共图书资料，不把欠缺参考书当作不得聘人
theorem optionalSummer :
    lectures true true true = (true,true) ∧ lectures true true false = (true,false) ∧
    summerCredit true true = false := by decide

abbrev bargain (funds approved : Bool) (expense : Nat) :=
  funds = true ∧ (expense ≤ 25000 ∨ approved = true)
def generalLegal (funds generalPurpose : Bool) := funds && generalPurpose
--@ 26943 26944 | 集体谈判律师费恰两万五千美元无需本条额外批准，超过且未经事前批准则只按一般律师条文会漏检 | 地方学校教育拨款内，指定市长、市经理或镇行政机关，按实际聘用用途适用，不能靠改名绕过
theorem counsel (n : Nat) (approval : Bool) :
    (generalLegal true true = true ∧ ¬bargain true approval n) ↔
    25000 < n ∧ approval = false := by
  cases approval <;> simp [generalLegal,bargain]

abbrev bureau (city : Bool) (people : Nat) := city = true ∧ 100000 < people
def exhibit (national state foreign schools : Bool) := (national || state || foreign) && schools
--@ 26972 27011 | 市人口恰十万不达公关联络局授权门槛，但全国州或海外展览中的公校工作展示另有权限 | 仅第38K特设职位豁免路径，不认为普通展示均需设局
theorem outreach :
    ¬bureau true 100000 ∧ bureau true 100001 ∧ ¬bureau false 120000 ∧
    exhibit false false true true = true ∧ exhibit false false false true = false := by decide

def closures (supervised veto qualified : Bool) := supervised && !veto && qualified
def siteAuthority (town meeting : Bool) := town && meeting
def protectedGift (corporation purpose : Bool) := corporation && purpose
--@ 27049 27060 27061 | 镇会决定校址不改变学校支持捐赠的公司管理权，也不推翻校董对学监因教师会议停课的反对票 | 依法在镇设立公司，馈赠专供办学，校园属管辖且会议本属第73条范围，三种权限独立
theorem localPowers (veto : Bool) :
    siteAuthority true true = true ∧ protectedGift true true = true ∧
    closures true veto true = !veto := by
  cases veto <;> decide


-- Superintendency unions, innovation schools and public school exercises.
def townMemberBar (townMember ownTown participating : Bool) :=
  townMember && (ownTown || participating)
abbrev unionDuty (towns schools : Nat) (allBelow : Bool) :=
  allBelow = true ∧ 2 ≤ towns ∧ schools ≤ 75 ∧ (25 ≤ schools ∨ 4 ≤ towns)
abbrev adjust (necessary : Bool) (schools : Nat) :=
  necessary = true ∧ schools ≤ 75
--@ 27036 27037 27012 | 三个低估值镇合计不足二十五校时一般强制联合门槛未过，部门必要调整可另免下限，四镇则原已无需下限 | 各镇均低于二百五十万美元，排除等额及高额自愿加入，调整不减既有补助，联合不解除成员镇校董任职禁令
theorem schoolCounts (n : Nat) :
    (¬unionDuty 3 n true ∧ unionDuty 4 n true ∧ adjust true n ∧
      townMemberBar true false true = true) ↔ n < 25 := by
  simp [unionDuty,adjust,townMemberBar]; omega

abbrev dissolve (townYes total : Nat) (dept : Bool) :=
  majority townYes total ∧ dept = true
def exitForChange (vote innovation governance : Bool) :=
  vote && (innovation || governance)
--@ 27036 27083 | 单镇为筹建创新学校退出不以联合解散获准为先决条件，但退出投票本身不授权新校 | 镇校董已多数表决，创新学校正式批准另需全额委员会多数，其他镇表决不作为本镇退出条件
theorem differentElectorates :
    exitForChange true true false = true ∧ exitForChange true false false = false ∧
    ¬dissolve 2 3 false ∧ ¬majority 3 7 := by decide

def representatives (size : Nat) := min size 3
abbrev removeSuper (yes total : Nat) (dept : Bool) :=
  twoThirds yes total ∧ dept = true
abbrev payMember (voting yes : Nat) := majority yes voting
--@ 27038 27012 27036 | 三镇各五名校董时联合会合计九席，六票另经部门同意可罢免学监；给校董报酬按投票成员镇计 | 联合内各镇选定规定代表且均参加，镇会已授权，联合解散另按各镇规则
theorem representation :
    representatives 5 + representatives 5 + representatives 5 = 9 ∧
    removeSuper 6 9 true ∧ ¬removeSuper 6 9 false ∧ ¬removeSuper 5 9 true ∧
    payMember 3 2 ∧ ¬payMember 3 1 := by decide

abbrev unionContract (initial proposed years : Nat) :=
  years = 3 ∧ initial ≤ proposed
abbrev floor4 (salary : Nat) := 11000 ≤ salary
abbrev travelRequired (salary : Nat) := salary ≤ 11600
--@ 27038 27039 26984 | 学监任内拟减薪即使不低于第四服务年最低表也不满足联合合同，11600美元本人差旅由应补到可补界限 | 假设续任三年合同首年即第四服务年，实际费用无争议，年度可限600，普通委员会六年上限不得替代联合三年
theorem contractFloor :
    floor4 11500 ∧ ¬unionContract 11600 11500 3 ∧
    ¬unionContract 11600 11600 6 ∧ travelRequired 11600 ∧ ¬travelRequired 11601 := by decide

def compensatedTown (member vote : Bool) := member && vote
--@ 27012 | 镇会多数同意付校董报酬仍不使其有资格在本镇任教，同一成员也不能到本镇参加的联合体任学监 | 任期内，未测试离任后资格和另有法定限制
theorem compensationNotAppointment (vote : Bool) :
    compensatedTown true vote = vote ∧ townMemberBar true true false = true ∧
    townMemberBar true false true = true := by
  cases vote <;> decide

def remain (enrolled chooses : Bool) := enrolled && chooses
abbrev sameAllocation (pupilRate ordinary : Nat) (reducedForGiving : Bool) :=
  pupilRate = ordinary ∧ reducedForGiving = false
--@ 27083 | 转型时选择留下的在读生保留资格，校外筹款使总收入相同亦不能抵销被削减的区内生均拨款 | 两校比较基数明确，按同一生均口径，筹款所致因果外给
theorem giftsCannotOffset (original raised : Nat) (pos : 0 < raised) (b : raised ≤ original) :
    remain true true = true ∧ remain false true = false ∧
    original-raised < original ∧ original-raised + raised = original ∧ ¬sameAllocation (original-raised) original true := by
  simp [remain,sameAllocation]; omega

abbrev screenPlan (convene review yes : Nat) (newSchool impact : Bool) :=
  convene ≤ 30 ∧ review ≤ 30 ∧ twoThirds yes 3 ∧ (newSchool = true → impact = true)
abbrev planBody (delay size : Nat) (roles : Bool) :=
  delay ≤ 30 ∧ size ≤ 11 ∧ roles = true
--@ 27083 | 创新校初筛两个三十日起点分开，申请交学监与初筛组收到同日时不能叠加，获接纳后另起三十日组至多十一人 | 设同日收件，委员会三人组成及各角色已核，拒绝或退回书面理由另核
theorem separateReceipts :
    screenPlan 20 30 2 true true ∧ ¬screenPlan 20 31 2 true true ∧
    ¬screenPlan 20 30 2 true false ∧ screenPlan 20 30 2 false false ∧
    planBody 30 11 true ∧ ¬planBody 30 12 true := by decide

def parentPool (org nominees : Bool) := !(org && nominees)
abbrev convertedPlan (teachers yes voteDays transmit : Nat) (secret : Bool) :=
  secret = true ∧ voteDays ≤ 30 ∧ twoThirds yes teachers ∧ transmit ≤ 7
--@ 27083 | 组织未提名可走社区家长志愿者分支，转换学校教师匿名投票过普通多数仍可能未过三分之二 | 九名教师均投票，创新计划组已多数通过，成功后七日内送校董，未把家长来源替代工会提名
theorem conversionVoting :
    parentPool true false = true ∧ parentPool true true = false ∧
    majority 5 9 ∧ ¬convertedPlan 9 5 30 7 true ∧
    convertedPlan 9 6 30 7 true ∧ ¬convertedPlan 9 6 30 8 true := by decide

abbrev negotiation (elapsed selection hearing closeDelay : Nat) (agreed : Bool) :=
  40 ≤ elapsed ∧ agreed = false ∧ selection ≤ 3 ∧ hearing ≤ 14 ∧ closeDelay ≤ 14
--@ 27083 | 新校四十日协商届满无果可申请仲裁，三日选任和两处十四日不能以总日数抵销 | 按整日届满，设已申请，听证时限自选任、决定时限自听证结束，非转换路径
theorem sequence :
    negotiation 40 3 14 14 false ∧ ¬negotiation 40 4 13 14 false ∧
    ¬negotiation 39 3 14 14 false ∧ ¬negotiation 40 3 14 14 true := by decide

abbrev initialVote (members yes elapsed years : Nat) (afterHearing : Bool) :=
  afterHearing = true ∧ majority yes members ∧ elapsed ≤ 60 ∧ years ≤ 5
def escalate (substantial : Bool) (failed years : Nat) :=
  let multiple := substantial && decide (2 ≤ failed)
  (multiple && decide (2 ≤ years), multiple && decide (3 ≤ years))
--@ 27083 | 创新校显著未达多项目标时，限制或暂停已过时间门槛而终止尚未过的差集恰在满两年未满三年 | 已获授权且正在运营，完整年计，校董依学监建议认定，保留可合理纠正时另行修改的裁量
theorem remedies (failed years : Nat) (substantial : Bool) :
    escalate substantial failed years = (true,false) ↔
    substantial = true ∧ 2 ≤ failed ∧ years = 2 := by
  cases substantial <;> simp [escalate] <;> omega

abbrev extend (stakeholders newWaiver teacherOk : Bool) (years yes n : Nat) :=
  stakeholders = true ∧ (newWaiver = true → teacherOk = true) ∧ years ≤ 5 ∧ majority yes n
--@ 27083 | 全额七席仅三赞成时出席者多数仍不足，延期若含新的合同豁免还须教师通过，初次授权须先公听 | 到期前程序符合第o款，延期未成可另向州委员会请求，非自动终止或自动续签
theorem secondAuthorization :
    majority 3 5 ∧ ¬initialVote 7 3 60 5 true ∧ initialVote 7 4 60 5 true ∧
    ¬initialVote 7 4 60 5 false ∧ ¬extend true true false 5 4 7 ∧
    extend true false false 5 4 7 := by decide

-- Constitutional controls are supplied as separate predicates. A statutory
-- screen alone is never presented as determining constitutionality.
abbrev silent (seconds : Nat) (announced activity : Bool) :=
  seconds ≤ 60 ∧ announced = true ∧ activity = false
def preSession (committee before voluntary parent : Bool) :=
  committee && before && voluntary && parent
def leydenGate (officialPractice : Bool) := !officialPractice
--@ 26893 26894 | 课前自愿和家长批准四项文字齐备仍不能绕过 Leyden 同型官方宗教活动限制，第一堂课宣布静默须另核一分钟与无活动 | 同型指案中由校董会安排的校内集体仪式，非限制纯私人祈祷；第1A条取个人思考版本而非1979年旧法
theorem twoPeriods (official : Bool) :
    (preSession true true true true = true ∧ leydenGate official = false ∧
     silent 60 true false ∧ ¬silent 61 true false ∧ ¬silent 30 true true) ↔
    official = true := by
  cases official <;> decide

def readingExemption (written conscience : Bool) := written && conscience
def officialReading (prescribed devotional : Bool) := prescribed && devotional
def displayText (sectBook : Bool) := !sectBook
--@ 26921 26894 | 已获家长书面良心异议的学生不须参加，仍不能凭可退出就满足学校指定宗教式读经的宪法约束 | Schempp 及 Leyden 作外部裁判条件，另分课堂教材偏袒教派禁令，非评论世俗教学用途
theorem optOutInsufficient (written : Bool) :
    readingExemption written true = written ∧ officialReading true true = true ∧
    officialReading false true = false ∧ displayText true = false := by
  cases written <;> decide

def festival (holiday educational : Bool) := holiday && educational
def virtueEffort (best ageCapacity constitutionalContext : Bool) :=
  best && ageCapacity && constitutionalContext
def memorial (regular lastBefore partPatriotic : Bool) :=
  regular && lastBefore && partPatriotic
--@ 26919 26922 26923 | 节庆教育指引可以制定，仍不替代五月最后周一前末次正规课部分爱国活动，也不从德育努力推出学生信仰义务 | 第30条仅测试尽力且按年龄能力讲解宪政关系；第32条非全课要求，未判具体内容合宪
theorem instructions :
    festival true true = true ∧ virtueEffort true true true = true ∧
    memorial true false true = false ∧ memorial true true true = true := by decide

abbrev flagMissing (supplied : Bool) (feet : Nat) (usMade : Bool) :=
  supplied = false ∧ (feet < 2 ∨ usMade = false)
def display (storm inside outside : Bool) := if storm then inside else outside
def plaque (conspicuous exactWords : Bool) := conspicuous && exactWords
--@ 27044 27045 | 可选铭牌合格仍不替代未获旗帜供应校舍的两英尺和本国制造要求，风暴上课日须室内展示 | 材料及装置合格，各班和集会场所另核，未涉及罚则执行或铭牌合宪
theorem optionalPlaque :
    plaque true true = true ∧ flagMissing false 1 true ∧ ¬flagMissing false 2 true ∧
    display true false true = false ∧ display true true false = true := by decide

def penaltyText (teacherFailed failedToCause : Bool) (weeks : Nat) :=
  decide (2 ≤ weeks) && (teacherFailed || failedToCause)
def pressure (studentCompelled teacherCompelled : Bool) :=
  studentCompelled || teacherCompelled
--@ 27044 | 连续两周未使学生宣誓的罚则机械读取与不得强迫学生宣誓可在教师本人已宣誓时同时触发审查 | 仅按失败是结果义务的压力测试，Doe 及1977咨询意见外核，未判现实罚款成立，未把师生自愿行为作强制
theorem noCompelledPledge (weeks : Nat) :
    (penaltyText false true weeks = true ∧ pressure true false = true ∧
    pressure false false = false) ↔ 2 ≤ weeks := by
  simp [penaltyText,pressure]

-- External federal controls. One student aged 17, ordinary assisted public
-- secondary school, no parental consent after a written requester opt-out.
def parity (civilData militaryData civilCampus militaryCampus : Bool) :=
  (civilData == militaryData) && (civilCampus == militaryCampus)
def titleTwenty (request parentOpt : Bool) := request && !parentOpt
def titleTenBar (request parentOpt studentOpt parentConsent : Bool) :=
  request && (parentOpt || studentOpt) && !parentConsent
abbrev harmonized (stateEquality disclose other must block : Bool) :=
  (stateEquality = true → disclose = other) ∧
  (must = true → disclose = true) ∧ (block = true → disclose = false)
--@ 27079 | 公校征募信息同等提供，固定十七岁且家长未另行同意，联邦两处独立读取无二元共同解恰为已请求、仅学生提出书面保留 | 仅共同字段姓名，假定州法比对对象可同步调整，不把两处文字并读当司法结论，法条互释及其他隐私权另核
theorem studentOnly (request parentOpt studentOpt : Bool) :
    (¬∃ disclose other, harmonized true disclose other
      (titleTwenty request parentOpt) (titleTenBar request parentOpt studentOpt false)) ↔
    request = true ∧ parentOpt = false ∧ studentOpt = true := by
  cases request <;> cases parentOpt <;> cases studentOpt <;>
    simp [harmonized,titleTwenty,titleTenBar]

--@ 27079 | 将学生书面保留另解为州校方也须保留同一字段，两方一致不提供仍可保持校内访问机会相等；若非军事一方已固定可取则需另核 | 仅验证替代协调解释下的存在性，不把零披露当作禁止征募人员入校
theorem linkedAlternatives :
    parity false false true true = true ∧ parity true false true true = false ∧
    harmonized true false false false true ∧ ¬harmonized true false true false true := by
  unfold harmonized; decide


def title20Limit (age : Nat) (parent student : Bool) :=
  if age < 18 then parent else student
def title10Limit (parent student : Bool) := parent || student
--@ 27079 | 在十七岁以上且全无后续同意时，联邦独立文字保留门槛的差异随十八岁切换，未满时学生单提，成年时家长单提 | 只核军方请求姓名的保留者集合，成年后第十编若须按第二十编协调则分歧消失；未判成年代理权
theorem eighteenthBirthday (age : Nat) (parent student : Bool) :
    (title20Limit age parent student ≠ title10Limit parent student) ↔
      (age < 18 ∧ parent = false ∧ student = true) ∨
      (18 ≤ age ∧ parent = true ∧ student = false) := by
  cases parent <;> cases student <;> simp [title20Limit,title10Limit]

abbrev inPerson (requested : Bool) (events : Nat) :=
  requested = true → 1 ≤ events
--@ 27079 | 非军方与军方均零招募活动虽有校内机会相同，受资助学区收到军方适格请求后另有每学年一次线下活动门槛 | 仅十七岁以上招募目的，联邦第十编503条c项外核，假定无其他到校渠道或场次
theorem equalZero :
    parity true true false false = true ∧ ¬inPerson true 0 ∧
    inPerson false 0 ∧ inPerson true 1 := by decide

def membership (committeeMember teacherRoles : Bool) (size : Nat) :=
  committeeMember && teacherRoles && decide (size ≤ 11)
abbrev decision (yes full : Nat) := 2*yes > full
--@ 27083 | 十一名计划委员六票可过多数，同票数若移到十一名转换教师的三分之二表决会失败 | 投票全集相同仅指计数；两类法定表决人各自合格且全员投票，无缺席口径问题
theorem differentVotes (yes n : Nat) :
    (membership true true n = true ∧ decision yes n ∧ ¬twoThirds yes n) ↔
    n ≤ 11 ∧ n < 2*yes ∧ 3*yes < 2*n := by
  simp [membership,decision,twoThirds]

abbrev suspensionProcess (immediate good bySuper timely : Bool) (before : Nat) :=
  timely = true ∧ (7 ≤ before ∨ (immediate = true ∧ good = true ∧ bySuper = true))
def questioningBar (teacher preNotice warned : Bool) := teacher && preNotice && !warned
--@ 26991 | 即使学监已满足即时停职文字例外，事先讯问教师仍须告知调查中可有律师代表 | 仅第42D条通知路径，timely指即刻书面列明原因，律师在场与有权告知分开
theorem interview (warned : Bool) :
    (suspensionProcess true true true true 0 ∧ questioningBar true true warned = true) ↔
      warned = false := by
  cases warned <;> decide

abbrev reviseBudget (elapsed : Nat) (extension : Bool) :=
  elapsed ≤ 30 ∨ (extension = true ∧ elapsed ≤ 45)
abbrev lateValid (requiredPassed beforeRevision approves : Bool) :=
  requiredPassed = true ∧ beforeRevision = true ∧ approves = true
--@ 26878 | 专员同意延长十五日使重新审议在第三十一至四十五日才改变时限结果，地方逾期赞成能否采纳另看是否已修订 | 603 CMR 41.05第3款i另核，实际延长期已全额批准，未把延期赋给地方表决
theorem additionalDays (days : Nat) :
    (reviseBudget days true ∧ ¬reviseBudget days false ∧
    lateValid true true true ∧ ¬lateValid true false true) ↔
    30 < days ∧ days ≤ 45 := by
  simp [reviseBudget,lateValid] <;> omega

end MA.SchoolGov51
#print axioms MA.SchoolGov51.earnedNotReset
#print axioms MA.SchoolGov51.chaloff
#print axioms MA.SchoolGov51.sharedLeave
#print axioms MA.SchoolGov51.distinctLeave
#print axioms MA.SchoolGov51.spouseRoute
#print axioms MA.SchoolGov51.earlyIsOptional
#print axioms MA.SchoolGov51.calendarSplit
#print axioms MA.SchoolGov51.annualGap
#print axioms MA.SchoolGov51.specialist
#print axioms MA.SchoolGov51.priorities
#print axioms MA.SchoolGov51.jobNames
#print axioms MA.SchoolGov51.documentsNotTiming
#print axioms MA.SchoolGov51.twoNotices
#print axioms MA.SchoolGov51.immediateLimit
#print axioms MA.SchoolGov51.equalityBetweenBars
#print axioms MA.SchoolGov51.newDistrict
#print axioms MA.SchoolGov51.supermajority
#print axioms MA.SchoolGov51.refund
#print axioms MA.SchoolGov51.joining
#print axioms MA.SchoolGov51.feeNotSafe
#print axioms MA.SchoolGov51.priorWriting
#print axioms MA.SchoolGov51.tuitionNotAdmission
#print axioms MA.SchoolGov51.indirect
#print axioms MA.SchoolGov51.licensureGate
#print axioms MA.SchoolGov51.deemedTeacher
#print axioms MA.SchoolGov51.reliefScope
#print axioms MA.SchoolGov51.dualPlans
#print axioms MA.SchoolGov51.planningVote
#print axioms MA.SchoolGov51.alternatives
#print axioms MA.SchoolGov51.incompatibleDates
#print axioms MA.SchoolGov51.pooledBoundary
#print axioms MA.SchoolGov51.leaseSpread
#print axioms MA.SchoolGov51.debtChoice
#print axioms MA.SchoolGov51.rejectButProceed
#print axioms MA.SchoolGov51.vacancy
#print axioms MA.SchoolGov51.separation
#print axioms MA.SchoolGov51.recipients
#print axioms MA.SchoolGov51.decliningScale
#print axioms MA.SchoolGov51.unanimous
#print axioms MA.SchoolGov51.certificationGap
#print axioms MA.SchoolGov51.noMeeting
#print axioms MA.SchoolGov51.outcomeVote
#print axioms MA.SchoolGov51.absenceMatters
#print axioms MA.SchoolGov51.missingCapital
#print axioms MA.SchoolGov51.budgetAutonomy
#print axioms MA.SchoolGov51.fundLimits
#print axioms MA.SchoolGov51.spendingVote
#print axioms MA.SchoolGov51.differentTreasuries
#print axioms MA.SchoolGov51.severed
#print axioms MA.SchoolGov51.silenceModes
#print axioms MA.SchoolGov51.individualVeto
#print axioms MA.SchoolGov51.foodOverlap
#print axioms MA.SchoolGov51.imposedFreeze
#print axioms MA.SchoolGov51.equalShares
#print axioms MA.SchoolGov51.television
#print axioms MA.SchoolGov51.twoMonths
#print axioms MA.SchoolGov51.eveningDistinction
#print axioms MA.SchoolGov51.exemptions
#print axioms MA.SchoolGov51.jobLoss
#print axioms MA.SchoolGov51.townPayment
#print axioms MA.SchoolGov51.netLoss
#print axioms MA.SchoolGov51.serviceFunding
#print axioms MA.SchoolGov51.maturity
#print axioms MA.SchoolGov51.optionalSummer
#print axioms MA.SchoolGov51.counsel
#print axioms MA.SchoolGov51.outreach
#print axioms MA.SchoolGov51.localPowers
#print axioms MA.SchoolGov51.schoolCounts
#print axioms MA.SchoolGov51.differentElectorates
#print axioms MA.SchoolGov51.representation
#print axioms MA.SchoolGov51.contractFloor
#print axioms MA.SchoolGov51.compensationNotAppointment
#print axioms MA.SchoolGov51.giftsCannotOffset
#print axioms MA.SchoolGov51.separateReceipts
#print axioms MA.SchoolGov51.conversionVoting
#print axioms MA.SchoolGov51.sequence
#print axioms MA.SchoolGov51.remedies
#print axioms MA.SchoolGov51.secondAuthorization
#print axioms MA.SchoolGov51.twoPeriods
#print axioms MA.SchoolGov51.optOutInsufficient
#print axioms MA.SchoolGov51.instructions
#print axioms MA.SchoolGov51.optionalPlaque
#print axioms MA.SchoolGov51.noCompelledPledge
#print axioms MA.SchoolGov51.studentOnly
#print axioms MA.SchoolGov51.linkedAlternatives
#print axioms MA.SchoolGov51.eighteenthBirthday
#print axioms MA.SchoolGov51.equalZero
#print axioms MA.SchoolGov51.differentVotes
#print axioms MA.SchoolGov51.interview
#print axioms MA.SchoolGov51.additionalDays
