import Std
namespace MA.Schools51

/- All rules below are local screens. False is not permission under other law.
   A department decision is not inferred from mere eligibility.
   SRO denotes school resource officer. The calendar convention in expiry
   comparisons is the same month and day, with no leap-day issue. -/

def specialAssignment (chief enforcement schoolSafety climate : Bool) :=
  chief && enforcement && schoolSafety && climate
def certificateNeeded (represented specialDuties : Bool) := represented || specialDuties
def serviceGate (issued restricted suspended : Bool) :=
  issued && !restricted && !suspended

--@ 26956 21516 14912 14913 | 警长任命的特别岗位三项职责齐备可满足角色描述，却不能取代学校警官专项证书 | 第37P条a与第6E章第3条b，依规章分开认定角色、任命与执业门槛，不认可无证任命
theorem roleNotLicense :
    specialAssignment true true true true = true ∧
    certificateNeeded false (specialAssignment true true true true) = true ∧
    serviceGate false false false = false ∧
    certificateNeeded true (specialAssignment true true true false) = true := by decide

def serviceReady (issued baseSuspended specialSuspended restricted : Bool) :=
  serviceGate issued restricted (baseSuspended || specialSuspended)
--@ 14913 14918 14916 | 条件证书仍为专项证书，但普通证书停用会自动暂停专项证书，单有专项限制也会挡住执业 | 证书未到期未撤销，条件本身无其他禁令，暂停和限制各自另核
theorem oneWaySuspension (base own restricted : Bool) :
    serviceReady true base own restricted = true ↔
    base = false ∧ own = false ∧ restricted = false := by
  cases base <;> cases own <;> cases restricted <;> decide

-- The only output here is whether a specified textual status exception
-- matches. No authorization, enforcement decision or liability is inferred.
def stateStatus (officer current suspended limited restricted authorized : Bool) :=
  officer && current && !suspended && !limited && !restricted && authorized
def exceptionAt (day : Nat) (federal dutySRO state : Bool) :=
  federal || (if day < 20250805 then dutySRO else state)

--@ 26956 44521 | 同日删去公务中的学校警官身份语句并增加州证身份路径，合并命中改变恰需无联邦共同路径且两身份筛查不同 | 2025年第14章第26和51节，只比较身份例外，不判断证书组合可达性或个案责任
theorem statusCut (fed school state : Bool) :
    exceptionAt 20250804 fed school state ≠ exceptionAt 20250805 fed school state ↔
      fed = false ∧ school ≠ state := by
  cases fed <;> cases school <;> cases state <;> decide

--@ 26956 44521 21507 21517 | 机构警员具有有效且未暂停限制的普通证书并满足法定履职授权时，旧公务专项身份语句删除仍可保持命中 | 第6E章第1条机构人员分支，第4条证书续期另核，两个比较日均具备相应事实
theorem preservedStatus (fed : Bool) :
    exceptionAt 20250804 fed true false =
    exceptionAt 20250805 fed false (stateStatus true true false false false true) := by
  cases fed <;> decide

def ordinaryLive (issueYear year : Nat) := issueYear ≤ year ∧ year < issueYear + 3
--@ 21517 44521 | 三周年前提出续证申请本身不表示第三周年后原证仍有效 | 固定月日，未续发且无其他延效，不判断联邦路径或完整法律后果
theorem unrenewed (year : Nat) :
    ordinaryLive year (year+2) ∧ ¬ordinaryLive year (year+3) ∧
    stateStatus true false false false false true = false := by
  simp [ordinaryLive, stateStatus]

abbrev alternateCapacity (certified assigned : Nat) := assigned < certified
def localDuty (request funded : Bool) := request && funded
def stateConsult (listed consulted shortage : Bool) := listed && consulted && shortage
--@ 26956 14920 | 在已请求且有拨款前提下，州特许学校在本地指派清单内而未在资源不足转州警咨询清单明列，备份人选属鼓励 | 第37P条d和f按文字逐类，单独比较机构资格，不推禁止协助或必增编
theorem schoolKinds :
    localDuty true true = true ∧ stateConsult false true true = false ∧
    stateConsult true true true = true ∧ localDuty true false = false ∧
    ¬alternateCapacity 1 1 ∧ alternateCapacity 2 1 := by decide

def memo (excludesDiscipline excludesEnforcing excludesReplacement excludesPolice : Bool) :=
  excludesDiscipline && excludesEnforcing && excludesReplacement && excludesPolice
def breach (discipline enforce replace traditional police : Bool) :=
  discipline || enforce || replace || (traditional && police)
--@ 26956 14914 | 完整备忘录与申请中的承诺均不使警权处理普通非暴力校纪变为合规 | 仅两处明列禁止，校规执行和替代持证辅导人员为独立分支
theorem complianceGap (police : Bool) :
    memo true true true true = true ∧ breach false false false true police = police ∧
    breach true false false false false = true := by
  cases police <;> decide

def violencePolicy (funded adopted guidelines noTolerance : Bool) :=
  funded && !(adopted && guidelines && noTolerance)
--@ 26917 26956 26948 | 校方制定约会暴力纪律政策不能代替个案处分前的替代措施，也不能指定学校警官充当校内惩戒者 | 假设适用一般处分条款，无特殊指控或例外，个案处理与警方依法处理犯罪分开
theorem policyIsNotRemedy (used documented : Bool) :
    violencePolicy true true true true = false ∧
    breach true false false false false = true ∧
    ((used && documented) = true ↔ used = true ∧ documented = true) := by
  cases used <;> cases documented <;> decide

def deficient (sufficientMemo operations : Bool) := !(sufficientMemo && operations)
def mustInvestigate (reported assertedDefect : Bool) := reported && assertedDefect
def restrictionOption (found considered : Bool) := found && considered
def liftRestriction (underThisRule sufficientMemo operations : Bool) :=
  underThisRule && !deficient sufficientMemo operations
--@ 26956 14922 | 只修备忘录而未补齐操作程序不足以解除本项限制，缺一与两者全缺两种误读的差集恰为仅一件合格 | 对照第37P条和10.13，持证且正在服务，文件充分性由部门认定
theorem twoDocuments (m p : Bool) :
    (deficient m p ≠ (!m && !p) ↔ m ≠ p) ∧
    (liftRestriction true m p = true ↔ m = true ∧ p = true) := by
  cases m <;> cases p <;> decide

--@ 26956 14922 14913 | 收到单缺程序报告须查，不能以报告代替认定或裁量，若已限制则执业门槛落空 | 备忘录其余条款均合格，部门须比较原文并考虑学校和机构影响
theorem investigateFirst :
    mustInvestigate true (deficient (memo true true true true) false) = true ∧
    restrictionOption false true = false ∧ restrictionOption true false = false ∧
    restrictionOption true true = true ∧ serviceGate true true false = false := by decide

def application (complete onTime endorsement trainingAccount background history : Bool) :=
  complete && onTime && endorsement && trainingAccount && background && history
def basic (info officerNoSusp noAdverse passed professional : Bool) :=
  info && officerNoSusp && noAdverse && passed && professional
def conventional (base targeted ordinary : Bool) := base && targeted && ordinary
def conditionalPath (base targeted ordinary appropriate : Bool) :=
  base && !(targeted && ordinary) && appropriate

--@ 26980 14914 14915 | 完整附有背景结果的申请进入审查，不等于警长已认定通过，更不能由结果存在直接推准证 | 同一申请，合规调查按第38R条和外部603 CMR 51另核，已排除其他缺件
theorem resultNotPass (passed : Bool) :
    application true true true true true true = true ∧
    conventional (basic true true true passed true) true true = passed ∧
    application true true true true false true = false := by
  cases passed <;> decide

--@ 14915 14916 | 在部门认可适当的前提下，培训以外全过且至少一项培训未完成才落入培训例外分支 | 测可考虑而非应当颁证，若颁证须附合理且明确补训期限
theorem conditionalOnly (b target regular : Bool) :
    (conditionalPath b target regular true = true ↔
      b = true ∧ conventional b target regular = false) := by
  cases b <;> cases target <;> cases regular <;> decide

def programComplete (juvenile development deescalate diversion hate bias bullying outreach : Bool) :=
  juvenile && development && deescalate && diversion && hate && bias && bullying && outreach
--@ 20827 14915 14919 | 课程即使覆盖前四类仍不能省略反偏见与网络欺凌等内容，持证者培训义务和初次培训证明各自核定 | 第116H条与10.06、10.10，限学习该课程为指定要求，不以缺课纲自动判个人违约
theorem continuingTraining (serving holds finished : Bool) :
    programComplete true true true true true true false true = false ∧
    ((serving || holds) && !finished) = true ↔
      (serving = true ∨ holds = true) ∧ finished = false := by
  cases serving <;> cases holds <;> cases finished <;> decide

def suspensionOption (over90 earliestMissed done : Bool) := over90 && earliestMissed && !done
def restore (thisCause completed : Bool) := thisCause && completed
--@ 14919 14918 14913 | 专项培训超期还要核最早可完成时点，专项恢复不解除独立普通证书暂停 | 仅本项行政暂停路径，未推普通证书也应暂停
theorem notAutomatic :
    suspensionOption true false false = false ∧ suspensionOption true true false = true ∧
    restore true true = true ∧ serviceReady true true false false = false := by decide

def justifiedExtension (prior goodCause commissioner : Bool) (days : Nat) :=
  prior && goodCause && (decide (days ≤ 30) || commissioner)
def filingExtension (written identifies : Bool) (days : Nat) :=
  written && identifies && decide (days ≤ 30)
--@ 14914 14916 | 两个三十日延期门槛仅在条件履行延期另有委员批准且超过三十日时分歧 | 申请延期限规则生效时在职者且逐人书面提出，补训按原期限前有正当理由，均为裁量
theorem separateExtensions (n : Nat) (ok : Bool) :
    filingExtension true true n ≠ justifiedExtension true true ok n ↔ 30 < n ∧ ok = true := by
  cases ok <;> simp [filingExtension,justifiedExtension]

-- Offset from the Division's email, in days. Ties resolved by actual event order.
abbrev petition (day roll served filed : Nat) (mailOK proof : Bool) :=
  day ≤ 21 + roll ∧ served < filed ∧ mailOK = true ∧ proof = true

--@ 14915 14917 | 未获完整认证而个人单独复核时，最后一天先送达警长再提交与同刻提交结果不同 | 电子邮件送达起算，共同申请不在例中，末日非休息日，另核送达证明所列三项
theorem firstServe :
    petition 21 0 100 101 true true ∧ ¬petition 21 0 100 100 true true ∧
    ¬petition 22 0 100 101 true true ∧ ¬petition 21 0 100 101 true false := by decide

def finalDecision (ultimate reviewOver conditionsOver : Bool) :=
  ultimate && reviewOver && conditionsOver
--@ 14912 14917 14918 | 复核已经结束但条件履行期未结且条件未满足，仍不符合最终决定定义 | 最终决定时点独立于复核中可否另加限制，未判一般行政法效力
theorem ongoing (complete : Bool) :
    finalDecision true true complete = complete ∧ finalDecision true false complete = false := by
  cases complete <;> decide

abbrev beforeExpiry (start current : Nat) := current < start + 3
--@ 14916 14918 | 条件证转完整证取首次有条件签发日，若另有追溯生效日，照搬一般三周年公式会在两周年点之间得出不同结果 | 仅比较10.07第六与10.09第三四款，追溯符合政策且已获认可，未判断一般条款优先
theorem twoAnniversaries (recognized issued now : Nat) (prior : recognized ≤ issued) :
    (beforeExpiry issued now ↔ ¬beforeExpiry recognized now) ↔
      recognized + 3 ≤ now ∧ now < issued + 3 := by
  unfold beforeExpiry; omega

--@ 14916 14918 | 追溯一年与条件转证晚一年各导致不同误读，转证完成日也不等同初次签发日 | 假设每年相同月日，转证条件合格，无其他终止
theorem converted :
    ¬beforeExpiry 2023 2026 ∧ beforeExpiry 2024 2026 ∧
    ¬beforeExpiry 2024 2027 ∧ beforeExpiry 2025 2027 := by decide

abbrev deemedHeld (issue now vacate : Nat) := issue < now ∧ now < vacate
abbrev heldHistory (issue now vacate : Nat) (approvedBeforeRules : Bool) :=
  approvedBeforeRules = true ∧ deemedHeld issue now vacate
--@ 14911 14918 | 新规实施不抹去先前批准的授证期间，即使授予决定后来撤销也不能把新规后至撤销前一概视为未持证 | 生效时有证，授证决定至撤销决定取严格内部，未判两端点或当前执业权限
theorem timeline (issue rules now vacate : Nat) (h : issue < rules) (v : rules ≤ now) :
    heldHistory issue now vacate true ↔ now < vacate := by
  simp [heldHistory,deemedHeld]; omega

def checkCycle (employee volunteer contractor contact : Bool) :=
  ((employee || volunteer) && contact, contractor && contact)
def fingerprint (employee regularDriver contact : Bool) :=
  (employee && contact) || regularDriver
--@ 26980 14914 | 对校方而言普通志愿者的周期犯罪记录义务与指纹路径不同，定期接送儿童者另有指纹义务 | 非雇员志愿者及承包工、无特殊替代或重用，不把申请学校警官的背景结果等同指纹
theorem categories :
    checkCycle false true false true = (true,false) ∧
    checkCycle false false true true = (false,true) ∧
    fingerprint false false true = false ∧ fingerprint false true true = true ∧
    application true true true true false true = false := by decide

def charged (qualified redo : Bool) (fee : Nat) :=
  if redo then 0 else if qualified then min fee 55 else min fee 35
--@ 26980 | 已可依赖前雇主适格结论仍另做指纹核验时由新雇主付费，申请人一般上限区分是否第38G条认证 | 单位整美元，联邦尚未调费，无困难补偿，仅给可转嫁额上界
theorem recheck (fee : Nat) :
    charged true true fee = 0 ∧
     (charged false false fee < charged true false fee ↔ 35 < fee) := by
  simp [charged]; omega


-- Four independent questions: whether to screen, whether to disclose,
-- whether an identifiable record may be made, and where a report must go.
def individualOptOut (student parent written beforeOrDuring : Bool) :=
  (student || parent) && written && beforeOrDuring
def schoolToolOptOut (alternative prescribed signed details reasons : Bool) :=
  alternative && prescribed && signed && details && reasons
def annualScreen (funded districtOpt personalOpt : Bool) :=
  funded && !districtOpt && !personalOpt
--@ 27088 | 学生本人在筛查中书面退出与学区改用替代工具是不同路径，学区仅有替代方案而无署名表格不够 | 第97条a、b、d，限州要求工具，其他同意规则另核
theorem optOutRoutes :
    annualScreen true (schoolToolOptOut true true false true true)
      (individualOptOut true false true true) = false ∧
    annualScreen true (schoolToolOptOut true true false true true)
      (individualOptOut true false true false) = true ∧
    annualScreen true (schoolToolOptOut true true true true true)
      (individualOptOut false false false false) = false := by decide

abbrev aggregateDue (elapsed : Nat) (deidentified : Bool) := elapsed ≤ 90 ∧ deidentified = true
def releaseGate (priorWritten emergency stateRequired : Bool) :=
  priorWritten || emergency || stateRequired
def recordBar (coveredRecord identifying : Bool) := coveredRecord && identifying
--@ 27088 | 医疗紧急例外可跨过保密披露门槛，仍不能推出可留具名答复，九十日汇报另需去标识 | 第97条a和c，时间从筛查完成起算，仅本条文字，不判其他法对披露限制
theorem disclosureIsNotRecording :
    releaseGate false true false = true ∧ recordBar true true = true ∧
    aggregateDue 90 true ∧ ¬aggregateDue 90 false ∧ ¬aggregateDue 91 true := by decide

def mandatedRole (nurse teacher administrator : Bool) := nurse || teacher || administrator
def reporting (role professional reasonable prenatalOnly : Bool) :=
  role && professional && reasonable && !prenatalOnly
def directRoute (immediate : Bool) (hours : Nat) :=
  immediate && decide (hours ≤ 48)
def schoolChannel (staff responsibleNotified directDone : Bool) :=
  directDone || (staff && responsibleNotified)
--@ 33124 33172 27088 | 校护士依职务有法定合理根据时，首次口头报告与四十八小时书面义务并存，不能将筛查保密理解为排除州法必报 | 仅列举职业，直接向部门报告，非单凭产前暴露；独立法定门槛不由使用物质本身推出
theorem professionalReporter (hours : Nat) :
    (releaseGate false false (reporting (mandatedRole true false false) true true false) = true ∧
     directRoute true hours = true) ↔ hours ≤ 48 := by
  simp [releaseGate,reporting,mandatedRole,directRoute]

--@ 33124 33172 | 报知校方负责人员可替代员工本人直接报告但不免负责人员向部门报告，仅通知同事不构成该替代 | 学校员工；校方知情者为主管或指定代理人，非教职以外宗教保密例外
theorem delegated :
    schoolChannel true true false = true ∧ schoolChannel true false false = false ∧
    mandatedRole false false true = true ∧ directRoute false 12 = false ∧
    directRoute true 49 = false ∧ directRoute true 48 = true := by decide

/-
 A packet is modeled even if voluntary. Assume no other barrier and
 all other content and procedural requirements satisfied. "inevitable"
 is a disputed factual premise, NOT an obligation to quote a pupil.
-/
abbrev compatible (required known inevitable included identifies recounts : Bool) :=
  (required = true → known = true → identifies = true) ∧
  (required = true → inevitable = true → recounts = true) ∧
  recordBar (included && recounts) identifies = false

--@ 27088 33172 | 两项书面约束无共同满足方案恰需必报、身份已知、充分描述必然构成筛查陈述记录及禁令覆盖该文书四项齐备 | 第97条c与第51A条a及d，仅在给定文书范围假设下比较，法条没有明定必须逐字转述
theorem packetBoundary (required known inevitable included : Bool) :
    (¬∃ i r : Bool, compatible required known inevitable included i r) ↔
    required = true ∧ known = true ∧ inevitable = true ∧ included = true := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro ab
    apply h
    refine ⟨required && known, required && inevitable, ?_⟩
    cases required <;> cases known <;> cases inevitable <;> cases included <;> simp_all [compatible,recordBar]
  · rintro ⟨rfl,rfl,rfl,rfl⟩ ⟨i,r,hi,hr,hno⟩
    have ii := hi rfl rfl
    have rr := hr rfl rfl
    simp [ii,rr,recordBar] at hno

--@ 27088 33172 | 固定必报且已知身份，独立资料足以如实说明时或法定报告不属该记录时，两种读法各有可满足见证 | 不能删去第51A条d的必备事项，举例不建议现实报告遗漏资料
theorem twoReadings :
    compatible true true false true true false ∧
    compatible true true true false true true ∧
    ¬compatible true true true true true true := by decide

def answerNeeded (mandated relevant protectedException : Bool) :=
  mandated && relevant && !protectedException
--@ 33124 33173 27088 | 已由另一人提交报告时，负责教师仍须就部门相关调查答问，筛查披露州法例外不以本人首报为限 | 第51B条m，保留第51A条j及联邦法，限口头答问，不推可另存识别记录
theorem otherReporter (question : Bool) :
    releaseGate false false (answerNeeded (mandatedRole false true false) question false) = question ∧
    answerNeeded true question true = false := by
  cases question <;> decide

def policeRestriction (relevant mandatory completion consent court emergency weapon : Bool) :=
  !((relevant && mandatory) || completion || consent || court || emergency || weapon)
--@ 26952 27088 33172 | 为完成法定报告的资料共享例外与可额外联系警方不同，后者单独不能替代筛查中的州法必报门槛 | 从受限校方记录向警方提供信息，排除同意及独立报告、紧急或命令；只核明确例外，未判断其他共享依据
theorem specificRecipients :
    policeRestriction false false true false false false false = false ∧
    policeRestriction false false false false false false false = true ∧
    releaseGate false false true = true ∧ releaseGate false false false = false := by decide

-- Department intake following a report from a school.
def response (danger possible : Bool) : Nat :=
  if danger then 2 else if possible then 1 else 0
def screeningWindow (extra : Bool) (businessDays : Nat) :=
  decide (businessDays ≤ if extra then 2 else 1)
--@ 5689 5692 5694 | 需要特定补充资料的普通筛查延期并不把紧急处置的两小时起点移后 | 110 CMR 4.21、4.24、4.26，已属紧急，小时与工作日独立输入
theorem fastRoute :
    response true true = 2 ∧ screeningWindow true 2 = true ∧
    screeningWindow false 2 = false ∧ ¬(3 ≤ (2 : Nat)) := by decide

abbrev emergencyDeadlines (start interim finish : Nat) :=
  start ≤ 2 ∧ interim ≤ 24 ∧ finish ≤ 5
--@ 33173 5694 5696 | 首次接触若早于接报，依接报起算两小时可过而依首次接触起算不可过，恰为差时超过余量 | 两起点是假设性区别；初步安全决定已尽快，最终报告完成工作日相同，仅筛最迟界
theorem shiftedStart (lag start : Nat) :
    (emergencyDeadlines start 23 5 ∧ ¬emergencyDeadlines (lag+start) 24 5) ↔
      start ≤ 2 ∧ 2 < lag + start := by
  unfold emergencyDeadlines; omega

abbrev ordinaryDeadlines (start visit finish : Nat) (extended : Bool) :=
  start ≤ 2 ∧ visit ≤ 3 ∧ (finish ≤ 15 ∨ extended = true)
--@ 33173 5694 5695 5696 | 普通响应初启与入户访问分开，第三工作日访问及时不能补救第三日才启动，延期另看依据 | 首次接触即接报，住所内访问无豁免，无其他延期，只测工作日最迟界
theorem visitNotStart :
    ordinaryDeadlines 2 3 15 false ∧ ¬ordinaryDeadlines 3 3 15 false ∧
    ¬ordinaryDeadlines 2 3 16 false ∧ ordinaryDeadlines 2 3 16 true := by decide

def underAgeChild (born : Bool) (age : Nat) := born && decide (age < 18)
def checks (parent accused connected : Bool) (age : Nat) :=
  parent || accused || (connected && decide (15 ≤ age))
--@ 5690 5665 | 同住者十五岁起进入三类背景查核，未满十五岁仍可能因被指为责任人进入，且是否受查与是否登记家庭身份有别 | 限同住儿童，年龄整岁，未推可认定责任
theorem ageBoundary (age : Nat) (accused : Bool) :
    (checks false accused true age = true ∧ age < 15 ∧ underAgeChild true age = true) ↔
      accused = true ∧ age < 15 := by
  cases accused <;> simp [checks, underAgeChild] <;> omega

def routeFoster (areaExpedient : Bool) := !areaExpedient
def institutionalVisit (responseStarted institution : Bool) := responseStarted && institution
--@ 5689 5691 5698 | 寄养家庭报告须先保障安全，特别调查组主任认为原地区续办更有效率可不移交，机构访问仍另需 | 仅寄养家庭且正式响应已启动，非调查组员工被举报
theorem fosterPath (stay : Bool) :
    (routeFoster stay = false ↔ stay = true) ∧ institutionalVisit true true = true := by
  cases stay <;> decide

def screenReject (notCaretaker exploitation other : Bool) :=
  other || (notCaretaker && !exploitation)
--@ 5692 5700 | 已知非照护者这一事由在筛出与后续无支持两处均受剥削或贩运例外，单纯身份未知不能替代非照护者认定 | 独立阶段对照，其他筛出或无支持事由均不在例内
theorem unknownIsNotNegative (x : Bool) :
    screenReject false x false = false ∧ screenReject true x false = !x := by
  cases x <;> decide

def invalid (frivolous absolute : Bool) := frivolous || absolute
def recordFits (invalidReport marked identifying : Bool) :=
  if invalidReport then marked && !identifying else identifying
--@ 5692 5693 33173 33177 | 无效指控仍在登记表标明无效，严格禁止录入身份，联立可满足恰为做标记且不录可识别内容 | 已在初筛作出无效认定，规章要求记录报告信息按不含识别信息解释，不推可保留既有姓名
theorem invalidEntry (m i : Bool) :
    recordFits (invalid false true) m i = true ↔ m = true ∧ i = false := by
  cases m <;> cases i <;> decide

--@ 5693 33173 33177 | 未宣告无效的普通筛出和已宣告无效在登记识别项上不能使用同一标志 | 初始登记，姓名已报告，无后续清除节点；不把无支持结论自动作无效
theorem notAllScreenOut (i : Bool) :
    recordFits false false i ≠ recordFits true true i := by
  cases i <;> decide

def named (supported identified : Bool) := supported && identified
def listed (supported identified referred substantial : Bool) :=
  named supported identified && referred && substantial
--@ 5704 5706 33173 | 支持且责任人已知时中央登记列名，进一步列入涉嫌责任人名册另需法定转检与实质性证据 | 仅第51B条k款强制转检，不以任意警方联系代替
theorem nestedRegisters (known refer evidence : Bool) :
    (named true known = true ∧ listed true known refer evidence = false) ↔
      known = true ∧ (refer = false ∨ evidence = false) := by
  cases known <;> cases refer <;> cases evidence <;> decide

abbrev allegedNotice (decisionDay referralStamp noticeStamp : Nat) :=
  decisionDay ≤ 20 ∧ referralStamp < noticeStamp
--@ 5702 5704 5706 | 同一已列名案通知的十与二十工作日上限不同，后一通知还必须晚于强制移送 | 完成响应后工作日，已满足双名册条件，严格按移送后计算事件次序，非重新起算二十日
theorem secondNotice (day sent : Nat) :
    (listed true true true true = true ∧ ¬day ≤ 10 ∧ allegedNotice day 50 sent) ↔
      10 < day ∧ day ≤ 20 ∧ 50 < sent := by
  simp [listed,named,allegedNotice]

def agencyCopy (institution supported covered : Bool) := institution && supported && covered
def monitor (inCare placed : Bool) := inCare && placed
--@ 5665 5698 5702 5703 | 受州教育部门单独监管学校内发生事件获支持向其移交报告后，部门仍监督由其安置且在其照护的儿童 | 学校按机构场所，已合法转送且非共同监管，另有机构院方通知不在结论内
theorem oversightPersists (care placed : Bool) :
    (agencyCopy true true true = true ∧ monitor care placed = true) ↔
      care = true ∧ placed = true := by
  simp [agencyCopy,monitor]

def directorCopy (onSite request approved redacted : Bool) :=
  onSite && request && approved && redacted
def registryAccess (approval court expressRoute : Bool) := approval || court || expressRoute
--@ 5702 33176 5705 33177 | 校方主管按校址指控获书面核准的匿名报告副本，不等于自动获准查中央登记 | 专员本人书面核准且隐去报告人姓名，另无独立登记授权、法院令或协议，非一般公开
theorem distinctFiles :
    directorCopy true true true true = true ∧ directorCopy true true true false = false ∧
    registryAccess false false false = false := by decide

def reportNotice (mandated out parentNotice : Bool) :=
  (mandated && out, mandated && !out && parentNotice)
--@ 5701 5702 5693 | 强制报告人收到调查后家长通知副本与普通筛出获书面通知是不同路径 | 适用家长通知者，未给无支持结果移植四十八小时时限
theorem noticeRoutes (out : Bool) :
    (reportNotice true out true).1 ≠ (reportNotice true out true).2 ∧
    reportNotice false out true = (false,false) := by
  cases out <;> decide

def removalGate (seen serious necessary noCourt alternatives : Bool) :=
  seen && serious && necessary && noCourt && alternatives
--@ 5697 33173 | 紧急移出后若将下一开庭日与下一工作日均理解为同一次提交指定日，共同排期恰需两天相同 | 已获现场核准且替代不足，按日期标识符，未断言实际法院日历必异
theorem nextDay (court business : Nat) :
    (∃ file : Nat, removalGate true true true true true = true ∧
      file = court ∧ file = business) ↔ court = business := by
  simp [removalGate]

def repeatReview (separate : Nat) := decide (3 ≤ separate)
def repeatAssignment (openCase sameChild sameCarer : Bool) := openCase && (sameChild || sameCarer)
--@ 5699 33173 | 对同一未结儿童第二次报告可通常交原工作人员，但尚未达到三次不同事件临床复核门槛 | 只比较同一儿童，时机或性质可另派人员，复核按相同家庭独立事件计
theorem secondReport :
    repeatAssignment true true false = true ∧ repeatReview 2 = false ∧
    repeatReview 3 = true := by decide

def levels (quarter year : Nat) := (repeatReview quarter,repeatReview year)
--@ 33173 | 三个月三件触发区域及年度两级门槛，跨越三个月仅年内满三件仍需地区复核 | 同一儿童独立事件，分别取滚动三月和一年，不确定跨年起止日由外部给定
theorem twoTeams (q y : Nat) (h : q ≤ y) :
    (levels q y = (false,true) ↔ q < 3 ∧ 3 ≤ y) ∧
    (repeatReview q = true → repeatReview y = true) := by
  simp [levels,repeatReview]; omega

def notification (bothDA bothLocal advocate : Bool) := bothDA && bothLocal && advocate
def aggregate (count kind dispositions recipients : Bool) := count && kind && dispositions && recipients
--@ 33173 19521 19515 | 已完成重复报告复核且季度汇报充分仍可能遗漏立即告知，当两地检察官与儿童倡导办公室均已收到时仅取决于两地警方 | 接收完整复核后，住所和事件发生地不同，各路均按时，季度四项均已核实
theorem differentReports (localPolice : Bool) :
    (levels 3 3 = (true,true) ∧ aggregate true true true true = true ∧
      notification true localPolice true = false) ↔ localPolice = false := by
  cases localPolice <;> decide


-- Conditions for schools and teachers. The tests describe separate duties,
-- not predictions of a student's learning, disability, or clinical needs.
def coach (physicalDisability current aha redCross otherDPH : Bool) :=
  physicalDisability || (current && (aha || redCross || otherDPH))
def provider (current cpr aed meetsStandard : Bool) :=
  current && cpr && aed && meetsStandard
def eventCompliance (sponsored deviceReady staffReady : Bool) :=
  !sponsored || (deviceReady && staffReady)
def football (publicSecondary interscholastic physicianEmployed emergencyCourse : Bool) :=
  !(publicSecondary && interscholastic) || physicianEmployed || emergencyCourse
abbrev facility (num : Nat) (instruction : Bool) := instruction = true → 1 ≤ num

--@ 27002 26854 27019 | 学校委员会多数票可取消健康课的心肺复苏教学，既不免一般教练的认证也不能删减校内急救员的双项培训 | 第1条只讨论课程票决，第47A条普通教练无身体残障，证书有心肺复苏而无设备培训
theorem voteIsLocal (majority : Bool) :
    (majority = true → coach false false true false false = false) ∧
    coach false true true false false = true ∧ provider true true false true = false := by
  cases majority <;> decide

--@ 27002 27017 27019 | 在已有合格出勤医生与现场设备的校际橄榄球赛中，具身体残障的教练免持心肺复苏证书仍不能代替急救员 | 公校中学队校办比赛，医生并非兼任合格设备操作员，教练仅免心肺复苏证书，不代判豁免
theorem personnelGap (ready : Bool) :
    (football true true true false = true ∧ coach true false false false false = true ∧
      eventCompliance true true ready = false) ↔ ready = false := by
  cases ready <;> decide

--@ 27017 27019 | 有设备和合格急救员的校办比赛并不自动满足公校校际橄榄球赛的指派义务，缺口恰为两条人员路径均落空 | 不将心肺复苏及除颤培训当作第111C章第6条完整课程，委员会员工医生另核
theorem reverseGap (physician emergency : Bool) :
    (eventCompliance true true (provider true true true true) = true ∧
     football true true physician emergency = false) ↔ physician = false ∧ emergency = false := by
  cases physician <;> cases emergency <;> decide

--@ 27019 | 两处教学场地设备合计达标却逐处不合格恰为总计达两台且有一处零台，课外活动可用性另计 | 两处均授课且无已准困难豁免，不计零件或无法使用设备
theorem noAveraging (x y : Nat) :
    (2 ≤ x + y ∧ ¬(facility x true ∧ facility y true)) ↔
     2 ≤ x+y ∧ (x = 0 ∨ y = 0) := by
  simp only [facility, true_implies]; omega

def protection (staff goodFaith unpaid gross wilful wanton : Bool) :=
  staff && goodFaith && unpaid && !(gross || wilful || wanton)
--@ 27019 | 合格在编急救员善意无偿施救时，重大过失、故意不当和恣意不当任一项即可排除本条保护 | 仅施救行为或遗漏所致，未判侵权责任或其他免责
theorem careException (g w k : Bool) :
    protection true true true g w k = false ↔ g = true ∨ w = true ∨ k = true := by
  cases g <;> cases w <;> cases k <;> decide

abbrev storage (risks equipped : Nat) (secure locked nurse authorizedOnly : Bool) :=
  risks ≤ equipped ∧ secure = true ∧ locked = false ∧ nurse = true ∧ authorizedOnly = true
def selfUse (respiratory allergy cystic diabetes rules : Bool) :=
  (respiratory || allergy || cystic || diabetes) && rules
--@ 27018 | 校方允许符合规章的致命过敏学生自用仍可能漏掉一处高危地，全部覆盖但上锁亦不满足允许储存条件 | 四项输入分别已核相应疾病和药物配对；计数仅限不同高危地点，单一一致安保措施
theorem atRisk (n : Nat) :
    selfUse false true false false true = true ∧
    ¬storage (n+1) n true false true true ∧
    ¬storage (n+1) (n+1) true true true true ∧
    storage (n+1) (n+1) true false true true := by
  simp [selfUse, storage]

def eyeGear (hazard teacher pupil visitor approvedIndustrial worn : Bool) :=
  !(hazard && (teacher || pupil || visitor)) || (approvedIndustrial && worn)
--@ 27023 | 指定危险作业课堂的访客虽非教师和学生，仍要实际佩戴合格工业护眼装备 | 属职业实训焊接，危险认定另给，未从未列一般课程推出豁免
theorem guest (approved worn : Bool) :
    eyeGear true false false true approved worn = true ↔
      approved = true ∧ worn = true := by
  simp [eyeGear]

def adopted (commonwealth committee trustees : Bool) :=
  if commonwealth then trustees else committee
def sterilization (accepted preRequested : Bool) (cost : Nat) :=
  if accepted && preRequested then cost else 0
--@ 27024 | 同有管乐借用，学区委员会已接受而州特许校董事会未接受时，前者申请人负担整笔费用，差额为正恰需发放前请求且费用正数 | 两校分别适用第55D条b，消毒告知独立于灭菌请求；未生效时零仅为本条未分配
theorem preIssue (cost : Nat) (requested : Bool) :
    sterilization (adopted false true false) requested cost >
     sterilization (adopted true true false) requested cost ↔ requested = true ∧ 0 < cost := by
  cases requested <;> simp [sterilization,adopted]

def examGroup (publicSchool approved equal request : Bool) :=
  publicSchool || (approved && equal && request)
def exemptExam (written religious communicableOK : Bool) :=
  written && religious && communicableOK
def examDuty (group exemption : Bool) := group && !exemption
def teachingExemption (written sincereConflict : Bool) := written && sincereConflict

--@ 27026 26854 | 书面真诚宗教异议可排除疾病课程及相关惩罚，但对相应体检免除还取决于传染病法合规 | 按同一家长分别作出两项申请，公校常规体检，冲突和宗教根据均已认定
theorem exemptionDifference (compliant : Bool) :
    (teachingExemption true true = true ∧
     examDuty (examGroup true false false false) (exemptExam true true compliant) = true) ↔
    compliant = false := by
  cases compliant <;> decide

abbrev posture (group : Bool) (grade tests : Nat) :=
  group = true → 5 ≤ grade → grade ≤ 9 → tests ≥ 1
--@ 27026 | 私校学生年度姿势检查数不足的分支同时需要逐人请求、获准且无种族肤色入学歧视、五至九年级及次数零 | 已排除个别免除，不提供体检的私校仍须通知和建议咨询
theorem privatePupil (app fair individual : Bool) (grade tests : Nat) :
    ¬posture (examGroup false app fair individual) grade tests ↔
      app = true ∧ fair = true ∧ individual = true ∧ 5 ≤ grade ∧ grade ≤ 9 ∧ tests = 0 := by
  cases app <;> cases fair <;> cases individual <;> simp [posture,examGroup] <;> omega

abbrev visionPass (days : Nat) (recent approved trained : Bool) :=
  days ≤ 30 ∧ recent = true ∧ approved = true ∧ trained = true
def fullExam (failed diagnosis : Bool) := failed || diagnosis
def guidelineTarget (funded : Bool) (indicators : Nat) := funded && decide (1 ≤ indicators)
--@ 27026 27027 | 通过视力筛查且按时提交证明仍可能因已诊断发育迟缓须交全面眼检证明，单一学习障碍潜在指标不能替代该诊断 | 幼儿园入学当日为零，近十二个月资格已核，指南经费和潜在指标仅描述筛查目标
theorem delayNotIndicator (diagnosed : Bool) :
    (visionPass 30 true true true ∧ ¬visionPass 31 true true true ∧
     guidelineTarget true 1 = true ∧ fullExam false diagnosed = true) ↔ diagnosed = true := by
  cases diagnosed <;> decide

abbrev initialTraining (months hours : Nat) := months ≤ 6 ∧ 2 ≤ hours
abbrev recurringTraining (hours3yr : Nat) := 2 ≤ hours3yr
--@ 27086 | 三年培训总时数已达两小时仍未按时完成新员培训恰为首六个月不足两小时 | 2014年第284章第12节，已拨款并实施，公校新聘持证人员，前六个月培训在同一三年期，非个案注意义务
theorem firstSix (early later : Nat) :
    (recurringTraining (early+later) ∧ ¬initialTraining 6 early) ↔
    early < 2 ∧ 2 ≤ early+later := by
  unfold recurringTraining initialTraining; omega

abbrev fundingFloor (baseA baseB paymentA paymentB : Nat) :=
  1300000 ≤ paymentA+paymentB ∧ baseA ≤ paymentA ∧ baseB ≤ paymentB
--@ 27086 | 同号另一条军属教育补偿即使达到总额下限也可能低于单一市镇的历史下限 | 2014年第173章第1节，仅两市镇且无增量，按美元，未计算另增资金分配比例
theorem distinctEnactments :
    650001 + 649999 = 1300000 ∧ ¬fundingFloor 650000 650000 650001 649999 ∧
    fundingFloor 650000 650000 650000 650000 ∧
    recurringTraining 2 ∧ ¬initialTraining 7 2 := by decide

def timing (middle high : Nat) := decide (0 < middle && 0 < high)
def resources (curricula guidance training : Bool) := curricula && guidance && training
--@ 27089 27090 | 两学段各在适当学年授课可满足灭绝种族史的学段门槛，另项反偏见资源只有课程仍不够 | 各学段均不止一年，框架和内容已核；资源由部门提供，非要求每校每年教授
theorem differentActors :
    timing 1 1 = true ∧ timing 2 0 = false ∧
    resources true false false = false ∧ resources true true true = true := by decide

def mediaDutyGap (offered usesDiversionContent : Bool) :=
  offered && !usesDiversionContent
def project (covered eligibleGroup declined : Bool) := covered && eligibleGroup && declined
--@ 26897 26856 | 拒绝特定小组公民项目须提供个人机会；历史课程含数字媒体分析不自动满足另行开设媒体素养课的内容门槛 | 适格公校八年级，个别项目仍需校长批准，鼓励开课和选课内容分开
theorem opportunity (content : Bool) :
    (project true true true = true ∧ project true false true = false ∧
      mediaDutyGap false content = false ∧ mediaDutyGap true content = true) ↔
     content = false := by
  cases content <;> decide

abbrev requiredDriver (enroll requests votes : Nat) :=
  150 ≤ enroll ∧ (30 ≤ requests ∨ enroll ≤ requests * 20) ∧ 6 ≤ 3*votes
def bothModes (classroom regularWheel outsideWheel : Bool) :=
  classroom && (regularWheel || outsideWheel)
--@ 26863 26861 | 六百名学生时家长书面请求最低三十人，满足第13条的驾教课必须含实车但可全在正常课时外 | 恰三名委员会成员，投票均有效，先期登记时限及证书和其他课程要件均满足
theorem driving (count : Nat) :
    (requiredDriver 600 count 2 ∧ bothModes true false true = true ∧
     bothModes true false false = false) ↔ 30 ≤ count := by
  simp [requiredDriver,bothModes]; omega

def signal (crossing about approved safePlace : Bool) :=
  (crossing || about) && approved && safePlace
def station (superintendent designee : Bool) := superintendent || designee
def discontinue (durable floor clean painted snowFree maintained : Bool) :=
  !(durable && floor && clean && painted && snowFree && maintained)
--@ 27004 27051 | 站点即使经指定交通官批准仍可能因未清理积雪可停用，学生可在路边示意即将横过却不得站在车道 | 第48A条示意不等于指挥交通，第71A条地点授权无其他法律障碍，停用为裁量
theorem roadside (clear : Bool) :
    (station false true = true ∧ discontinue true true true true clear true = true ∧
     signal false true true true = true ∧ signal false true true false = false) ↔
     clear = false := by
  cases clear <;> decide

abbrev elected (votes dateMD : Nat) := 3 ≤ votes ∧ dateMD < 601
def chairRights (grant : Bool) := (false,grant)
abbrev budgetHearing (publicationDays copyHours present members : Nat) :=
  7 ≤ publicationDays ∧ 48 ≤ copyHours ∧ members < 2 * present
--@ 26974 26975 | 学生主席选出严格早于六月一日；获准出席闭门会议仍无投票权，预算听证就通知和副本各有最低时长 | 五名学生顾问均投有效票，日期用月日，法定人数在本例两种成员口径均足，不裁定是否计入非投票成员
theorem studentVoice :
    elected 3 531 ∧ ¬elected 3 601 ∧ chairRights true = (false,true) ∧
    budgetHearing 7 48 4 6 ∧ budgetHearing 7 48 4 5 ∧
    ¬budgetHearing 7 47 4 6 ∧ ¬budgetHearing 6 48 4 6 := by decide

--@ 26974 26975 | 假定主席不在场时，把非投票主席计入成员基数与排除两种算法的多数门槛不同，恰在出席人数二倍等于增员后基数 | 仅计算两种解释的差集，不断言法律实际要求纳入或排除；其他时长均达标
theorem quorumDifference (n present : Nat) :
    (budgetHearing 7 48 present n ∧ ¬budgetHearing 7 48 present (n+1)) ↔
    2 * present = n+1 := by
  unfold budgetHearing; omega

abbrev advisory (accepted : Bool) (month size doctors parents : Nat) :=
  accepted = true → month = 6 ∧ size = 11 ∧ 1 ≤ doctors ∧ 7 ≤ parents
--@ 26976 26974 | 六月正是接受该法的性教育顾问委员会任命月份，同日才选学生顾问主席却已迟，前者不能少于七名家长 | 第38O条仅测必要条件，医生和家长资格可重合与否或超过指定数目是否成立均不判
theorem advisoryDates :
    advisory true 6 11 1 7 ∧ ¬advisory true 5 11 1 7 ∧
    ¬advisory true 6 11 1 6 ∧ ¬elected 4 601 := by decide


-- Distance is expressed in tenths of a mile. The DESE materials
-- mentioned here are external controls, outside the frozen denominator.
abbrev homeDistance (tenths : Nat) := ¬ tenths < 15
abbrev publicTransitDistance (tenths : Nat) := 15 < tenths
abbrev residentCategory (tenths : Nat) := 15 ≤ tenths
abbrev guideExample (tenths : Nat) := tenths > 15
--@ 27067 27068 | 正好一点五英里通过第7A条住所距离排除测试及居民规章距离门槛，但不进第7B条公共交通严格距离分支和指南列举例 | 以十分之一英里计，通常路线等于行政认定距离，规章与指南均外核；不把示例以外一概推为不可报销
theorem exactlyOneHalf (m : Nat) :
    (homeDistance m ∧ residentCategory m ∧ ¬publicTransitDistance m ∧ ¬guideExample m) ↔
    m = 15 := by
  unfold homeDistance residentCategory publicTransitDistance guideExample; omega

abbrev homeGate (distance trips : Nat) (form : Bool) :=
  homeDistance distance ∧ trips ≤ 2 ∧ form = true
abbrev asWritten (distance trips mean cap : Nat) (form : Bool) :=
  homeGate distance trips form ∧ ¬ (3 * cap ≤ 4 * mean)
abbrev ifMinimum (distance trips mean cap : Nat) (form : Bool) :=
  homeGate distance trips form ∧ 3 * cap ≤ 4 * mean
--@ 27067 | 第7A条e内层否定与将七成五当下限的假设算法恰在住所距离、频次和申报前置项均通过时异判 | 共同假设能按要求真实证明相应数值，排除法令校车学区，载客平均数与容量同比放大，不把改写当现行法
theorem usageReversal (m trips mean cap : Nat) (form : Bool) :
    ((asWritten m trips mean cap form ∧ ¬ifMinimum m trips mean cap form) ∨
    (ifMinimum m trips mean cap form ∧ ¬asWritten m trips mean cap form)) ↔
    homeGate m trips form := by
  by_cases h : 3 * cap ≤ 4 * mean <;> simp [asWritten, ifMinimum, h]

--@ 27067 27068 | 同一二十座校车十四人与十五人的文字门槛逆转，未过第7A条该项亦不使恰好一点五英里的支出自动转进第7B条 | 排除历史最低补偿、校车令与其他资格，非对真实行政给付的结论
theorem noFallback :
    asWritten 15 2 14 20 true ∧ ¬asWritten 15 2 15 20 true ∧
    ifMinimum 15 2 15 20 true ∧ ¬publicTransitDistance 15 := by decide

abbrev estimate (enrolled count : Nat) := 10 * count ≤ enrolled
def allowedTransit (count daily days payable : Nat) :=
  min (count * min daily 20 * days) payable
--@ 27068 | 实际人数难以确定时估计人数上限与每人每日二十分、实际付款额均独立，不能先放宽人数再靠总额修正 | 整数人、天、美分，公共运输有资格且未由第7A条报销，十日示例
theorem transitCaps :
    estimate 109 10 ∧ ¬estimate 109 11 ∧
    allowedTransit 10 23 10 2200 = 2000 ∧ allowedTransit 10 23 10 1800 = 1800 := by decide

def agreementNeeded (adequate reasonable safe schoolSystem exclusiveSeparate : Bool) :=
  adequate && reasonable && safe && !(schoolSystem && exclusiveSeparate)
--@ 27069 | 民间运营者运力足、价格合理且安全时仅自营学校仍不能略去校车不竞争协议，另须该系统独立专营 | 第7C条仅讨论营运援助，不把例外扩至购买补助或普通报销
theorem dedicated (separate : Bool) :
    agreementNeeded true true true true separate = !separate ∧
    agreementNeeded true true false false separate = false := by
  cases separate <;> decide

def restoreAmount (checking agency cap : Nat) := min agency (cap-checking)
def validRoute (direct warrant : Bool) := !direct && warrant
--@ 27001 | 学生活动支票账户按上限补足恰需代管账户余额覆盖差额，即使金额充足仍不得直接存入所收活动款 | 已建两账户，已投票设定最高余额，按拨款令周期补足，期初无超限，校长担保和年审另核
theorem transferBalance (balance agency cap : Nat) (h : balance ≤ cap) :
    (balance + restoreAmount balance agency cap = cap ↔ cap ≤ balance+agency) ∧
    balance + restoreAmount balance agency cap ≤ cap ∧
    validRoute true true = false ∧ validRoute false true = true := by
  simp [validRoute,restoreAmount]; omega

abbrev community (voted : Bool) (received used more : Nat) :=
  voted = true ∧ used+more ≤ received ∧ used+more ≤ 10000
--@ 27053 27001 | 社区学校项目有余款也不能未经追加拨款超年度一万美元，学生账户余额上限则由投票决定 | 两项分别专款，社区项目事先已指定，材料支出，假设学生账户合法上限一万一
theorem separateCaps :
    community true 11000 9900 100 ∧ ¬community true 11000 9900 101 ∧
    restoreAmount 9900 1200 11000 = 1100 := by decide

def property (boston interferes communityPurpose : Bool) :=
  !boston && !interferes && communityPurpose
def adultProgram (unused : Bool) := unused
def ownReceipts (accepts paid programCost : Bool) := accepts && paid && programCost
--@ 27050 27052 27055 | 波士顿被排除于第71条，而空闲体育馆成人健身计划另有第71B条；第71E条专户用途还要独立接受 | 仅比较这三项依据，假设节目依规成立且款项入账，未断言波士顿已接受或经营
theorem differentAuthority (accepted : Bool) :
    (property true false true = false ∧ adultProgram true = true ∧
     ownReceipts accepted true true = true) ↔ accepted = true := by
  cases accepted <;> decide

def tuitionFund (accepted nonresident fosterState : Bool) :=
  accepted && (nonresident || fosterState)
--@ 27056 27055 | 只接受非居民学费和寄养生州补偿专户条款不等于接受成人教育项目专户 | 市镇分别接受，非居民学费和州寄养生补偿均须交财务官，未判断两者之间能否互用
theorem accountVotes :
    tuitionFund true true false = true ∧ tuitionFund true false true = true ∧
    ownReceipts false true true = false ∧ ownReceipts true true false = false := by decide

def advanceOrder (allVoted chargeable : Bool) := allVoted && chargeable
abbrev treasury (approved attending authorized : Bool) (months : Nat) :=
  approved = true ∧ attending = true ∧ authorized = true ∧ months ≤ 3
--@ 27007 27054 | 来年获拨款后可提前订购一般物料与特殊教育学费获授权后财务官须支付不同，学费期间另限三个月 | 区域学区前者须全体成员市镇已拨款，后者为第71B章批准项目在读学生，两个独立标的
theorem prepayBound (m : Nat) :
    (advanceOrder true true = true ∧ advanceOrder false true = false ∧
    ¬treasury true true true m) ↔ 3 < m := by
  simp [advanceOrder,treasury]

def plan (need written consent standards : Bool) := need && written && consent && standards
abbrev jointStart (approved : Nat) (date : Nat) := 2 ≤ approved ∧ date ≤ 19590101
def labelRule (omitted charterRequires distinguishes : Bool) :=
  !omitted || (charterRequires && distinguishes)
--@ 27062 27064 27066 27072 | 两市镇书面方案获准且校名可省略初级字样，仍不能在1959年元旦之后新设实质上的初级学院 | 两市镇各自表决通过，1959年元旦当天仅未触发第81条，存续和其他法另核
theorem laterBar :
    plan true true true true = true ∧ labelRule true true true = true ∧
    jointStart 2 19590101 ∧ ¬jointStart 2 19590102 ∧ ¬jointStart 1 19590101 := by decide

abbrev localPayment (offers resident certificate : Bool) (price cost : Nat) :=
  offers = false ∧ resident = true ∧ certificate = true ∧ price ≤ cost
--@ 27063 27072 | 假定既有课程合法存续，居住地未开课且出具证明时，外地收费不可高于实际成本，不受新设时间判断替代 | 第76条市镇代付为裁量，未从第81条推出学院可存续
theorem costLimit (cost : Nat) :
    localPayment false true true cost cost ∧ ¬localPayment false true true (cost+1) cost ∧
    ¬localPayment true true true cost cost ∧ ¬jointStart 2 19600101 := by
  simp [localPayment,jointStart]

abbrev lunchDue (accepted : Bool) (start : Nat) := accepted = true ∧ start < 720
abbrev freeHalfHour (beginMinute : Nat) (assigned : Bool) :=
  600 ≤ beginMinute ∧ beginMinute + 30 ≤ 780 ∧ assigned = false
def sale (pupil teacher reasonable : Bool) := (pupil || teacher) && reasonable
def uniforms (foodService buildingService : Bool) := foodService || buildingService
--@ 27071 27057 27005 | 供应合理价格午餐与可支出餐服费均不能替代已接受市镇教师的无值勤午休，十二点半起整半小时尚可，晚一分钟不满足 | 教师上岗早于正午，独立校餐雇员负责备餐经手和供应，衣物购买养护为裁量
theorem lunchBreak :
    sale false true true = true ∧ uniforms true false = true ∧
    lunchDue true 719 ∧ ¬lunchDue true 720 ∧ ¬lunchDue false 719 ∧
    freeHalfHour 750 false ∧ ¬freeHalfHour 751 false ∧ ¬freeHalfHour 750 true := by decide


end MA.Schools51
#print axioms MA.Schools51.roleNotLicense
#print axioms MA.Schools51.oneWaySuspension
#print axioms MA.Schools51.statusCut
#print axioms MA.Schools51.preservedStatus
#print axioms MA.Schools51.unrenewed
#print axioms MA.Schools51.schoolKinds
#print axioms MA.Schools51.complianceGap
#print axioms MA.Schools51.policyIsNotRemedy
#print axioms MA.Schools51.twoDocuments
#print axioms MA.Schools51.investigateFirst
#print axioms MA.Schools51.resultNotPass
#print axioms MA.Schools51.conditionalOnly
#print axioms MA.Schools51.continuingTraining
#print axioms MA.Schools51.notAutomatic
#print axioms MA.Schools51.separateExtensions
#print axioms MA.Schools51.firstServe
#print axioms MA.Schools51.ongoing
#print axioms MA.Schools51.twoAnniversaries
#print axioms MA.Schools51.converted
#print axioms MA.Schools51.timeline
#print axioms MA.Schools51.categories
#print axioms MA.Schools51.recheck
#print axioms MA.Schools51.optOutRoutes
#print axioms MA.Schools51.disclosureIsNotRecording
#print axioms MA.Schools51.professionalReporter
#print axioms MA.Schools51.delegated
#print axioms MA.Schools51.packetBoundary
#print axioms MA.Schools51.twoReadings
#print axioms MA.Schools51.otherReporter
#print axioms MA.Schools51.specificRecipients
#print axioms MA.Schools51.fastRoute
#print axioms MA.Schools51.shiftedStart
#print axioms MA.Schools51.visitNotStart
#print axioms MA.Schools51.ageBoundary
#print axioms MA.Schools51.fosterPath
#print axioms MA.Schools51.unknownIsNotNegative
#print axioms MA.Schools51.invalidEntry
#print axioms MA.Schools51.notAllScreenOut
#print axioms MA.Schools51.nestedRegisters
#print axioms MA.Schools51.secondNotice
#print axioms MA.Schools51.oversightPersists
#print axioms MA.Schools51.distinctFiles
#print axioms MA.Schools51.noticeRoutes
#print axioms MA.Schools51.nextDay
#print axioms MA.Schools51.secondReport
#print axioms MA.Schools51.twoTeams
#print axioms MA.Schools51.differentReports
#print axioms MA.Schools51.voteIsLocal
#print axioms MA.Schools51.personnelGap
#print axioms MA.Schools51.reverseGap
#print axioms MA.Schools51.noAveraging
#print axioms MA.Schools51.careException
#print axioms MA.Schools51.atRisk
#print axioms MA.Schools51.guest
#print axioms MA.Schools51.preIssue
#print axioms MA.Schools51.exemptionDifference
#print axioms MA.Schools51.privatePupil
#print axioms MA.Schools51.delayNotIndicator
#print axioms MA.Schools51.firstSix
#print axioms MA.Schools51.distinctEnactments
#print axioms MA.Schools51.differentActors
#print axioms MA.Schools51.opportunity
#print axioms MA.Schools51.driving
#print axioms MA.Schools51.roadside
#print axioms MA.Schools51.studentVoice
#print axioms MA.Schools51.quorumDifference
#print axioms MA.Schools51.advisoryDates
#print axioms MA.Schools51.exactlyOneHalf
#print axioms MA.Schools51.usageReversal
#print axioms MA.Schools51.noFallback
#print axioms MA.Schools51.transitCaps
#print axioms MA.Schools51.dedicated
#print axioms MA.Schools51.transferBalance
#print axioms MA.Schools51.separateCaps
#print axioms MA.Schools51.differentAuthority
#print axioms MA.Schools51.accountVotes
#print axioms MA.Schools51.prepayBound
#print axioms MA.Schools51.laterBar
#print axioms MA.Schools51.costLimit
#print axioms MA.Schools51.lunchBreak
