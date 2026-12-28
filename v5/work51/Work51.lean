import Std
namespace MA.Work51
/- Massachusetts. Selected local duties and powers. A negative test only
   denies the specified route. Durations and cutoffs are measured on the
   indicated calendar. No rule here determines all federal or contractual rights. -/

-- Access to work, younger workers, and seats.
abbrev canExclude (age bound : Nat) (alreadyBarred hearing danger health morals licensed : Bool) :=
  age < bound ∧ ¬alreadyBarred ∧ hearing ∧
    (danger ∨ health ∨ (morals ∧ ¬(16 ≤ age ∧ age < 18 ∧ licensed)))
--@ 35276 | 两类许可设施的十六至未满十八岁例外只移除品德理由，不移除危险或健康理由 | 危险等为有权人对相应危害的充分性判断，听证为单独前提，限其他法律尚未禁止的职业、工序或方法；例外按含16岁解释，不是肯定就业许可
theorem licensedNotSafe (age : Nat) (ha : 16 ≤ age) (hb : age < 18) (d h m : Bool) :
    canExclude age 18 false true d h m true ↔ d ∨ h := by
  simp [canExclude,ha,hb]

--@ 35276 | 专业判断所定十六岁界与十八岁界在十六岁当日发生分离，不开听证不能据此启动排除 | 许可指第10章27或第128A章3，严格低于所定年龄界
theorem twoAgeOrders :
    ¬canExclude 16 16 false true true false false false ∧
    canExclude 16 18 false true true false false true ∧
    ¬canExclude 16 18 false false true true true false ∧
    ¬canExclude 16 18 false true false false true true ∧
    canExclude 15 16 false true false false true true := by decide

abbrev classDuty (age : Nat) (sixth residence atWork admitted : Bool) :=
  16 ≤ age ∧ age < 18 ∧ ¬sixth ∧ (residence ∨ (atWork ∧ admitted))
def schoolClear (attends weekly unexcused excused physician waived : Bool) :=
  (attends && weekly && (!unexcused || excused)) || (physician && waived)
--@ 35321 | 住所设夜校与工作镇设夜校但无就读授权不等价，例外差域为16至17岁、六年级未达标且住所设校 | 授权条件按紧邻工作镇解释；年龄以已满周岁计。另保留对两处均要求授权的宽修饰读法
theorem schoolModifier (age : Nat) (passed home work : Bool) :
    (classDuty age passed home work false ∧
       ¬(16 ≤ age ∧ age < 18 ∧ ¬passed ∧ (home ∨ work) ∧ false = true)) ↔
      16 ≤ age ∧ age < 18 ∧ ¬passed ∧ home := by simp [classDuty]

--@ 35321 | 仅有校医意见不等于有权人已豁免；逐周证明、缺勤获准和整项豁免不能混算 | 取有权人依校医意见整体豁免时无须普通记录的读法，若仅准一次缺勤仍须正常到校及交表，已核缺勤正当性
theorem weeklyProof :
    ¬schoolClear false false true false true false ∧
    schoolClear false false true false true true ∧
    ¬schoolClear true false true true false false ∧
    schoolClear true true true true false false ∧
    ¬schoolClear true true true false false false := by decide

abbrev processServer (sectionNo : Nat) (directed inspector attendance criminal : Bool) :=
  ((60 ≤ sectionNo ∧ sectionNo ≤ 83) ∨ (90 ≤ sectionNo ∧ sectionNo ≤ 97)) ∧
  directed ∧ (inspector ∨ attendance ∨ criminal)
--@ 35309 35321 35276 | 夜校义务案和危险职业排除案都可由出勤主管依指示送达，中间条号84不自动列入 | 法院或有辖权审判官已签发传票或令状，限指定权限和正整数条号，不判断违法已经成立
theorem schoolProcess :
    classDuty 17 false false true true ∧ processServer 95 true false true false ∧
    canExclude 15 16 false true false true false false ∧ processServer 63 true false true false ∧
    ¬processServer 84 true false true false ∧ ¬processServer 95 false false true false := by decide

def healthNotice (localFactory minor deemed familyOrEmployer department : Bool) :=
  localFactory && minor && deemed && !(familyOrEmployer && department)
--@ 35114 | 当监察员认为有必要告知辖区厂内未成年人的健康问题时，通知监护方或雇主不能代替通知部门 | 不适事实已核，第一组可由家长、监护人或雇主收悉。厂外情形不在本支
theorem dualRecipients (notified notifiedDept : Bool) :
    (healthNotice true true true notified notifiedDept ∧ notified) ↔
      notified ∧ ¬notifiedDept := by
  cases notified <;> cases notifiedDept <;> decide

def useSeat (active feasible unsafeSeat : Bool) :=
  !active || (feasible && !unsafeSeat)
--@ 34986 | 可坐着完成及无合理危险两条件只约束在岗使用，误扩展至空档的差异当且仅当非必要在岗且其一不具备 | 适合座位可供休息，危险指作业状态下可合理预见的危险，未混同座位供给义务和许可使用
theorem seatGap (active possible danger : Bool) :
    (useSeat active possible danger ∧ ¬ (possible ∧ ¬ danger)) ↔
    ¬active ∧ (¬possible ∨ danger) := by
  cases active <;> cases possible <;> cases danger <;> decide

def compulsion (force intimidate triesToPrevent : Bool) := (force || intimidate) && triesToPrevent
def writtenTest (interpreted purpose request criminalException : Bool) :=
  interpreted && purpose && request && !criminalException
--@ 35136 | 威逼与动用武力是阻止或企图阻止就业的两个独立手段；误作并用会漏掉且仅漏掉单手段的阻工 | 行为确指向入职或继续受聘，限此一款，企图不要求既遂
theorem employmentAttempt (force threats stop : Bool) :
    (compulsion force threats stop ∧ ¬(force ∧ threats ∧ stop)) ↔
      stop ∧ force ≠ threats := by
  cases force <;> cases threats <;> cases stop <;> decide

--@ 35148 | 就业测谎禁令涵盖单纯请求书面测谎，刑侦例外及欠缺测谎目的各自足以阻断该支 | 麻州职位含警职申请，测试由考评人解释以测谎，州外进行及弃权非抗辩，刑侦例外仅执法机关依法进行
theorem applicantProtection (purpose exception : Bool) :
    writtenTest true purpose true exception ↔ purpose ∧ ¬exception := by
  cases purpose <;> cases exception <;> decide

def testLowerBound (offenses losses : Nat) := max (500 * offenses) (3 * losses)
--@ 35148 | 只比较三倍工资福利损失与每次五百最低总额，后者提高数额的精确区域为三倍损失小于次数乘五百 | 确有第2款侵害且原告受害，金额同单位美元，已分配无重叠损失，其他损害及诉费另算，未判跨次抵扣方式
theorem testFloor (n lost : Nat) :
    3*lost < testLowerBound n lost ↔ 3*lost < 500*n := by
  unfold testLowerBound
  omega

-- Safety administration and the change of authorizing provision.
def systematicAG (state28 homeService : Bool) := !state28 && !homeService
def enterSix (state28 homeService business : Bool) :=
  !state28 && !homeService && business
def inspectRecords (homeService authorized essential : Bool) :=
  !homeService && authorized && essential
--@ 35199 35270 34982 35094 | 第7章28管辖场所退出第3和第6调查路径而不因该排除自动退出第17条现场必要记录访问；雇主家中家政另排 | 记录指调查必需的工资工时或其他条件，第10限第6调查且场所正作业务用途。只测法定文字，仅考虑记录查看依赖获准入内的路径，不判断令状或同意
theorem separateEntry :
    ¬systematicAG true false ∧ ¬enterSix true false true ∧
    inspectRecords false true true ∧ ¬inspectRecords true true true ∧
    ¬inspectRecords false true false ∧ ¬enterSix false false false := by decide

def agDefault (otherSpecific : Bool) := !otherSpecific
def investigateIndustry (state28 industryHere lawUnderAG : Bool) :=
  !state28 && (industryHere || lawUnderAG)
def overseasInquiry (state28 development improvement : Bool) :=
  !state28 && (development || improvement)
--@ 35150 35250 35270 | 一般执行归属、必须受理工业投诉和境外取材权分开，境外调查须有产业发展或改善条件目的 | 明文特别授权优先，限定非第7章28场所，受诉后仅作必要适当调查或检控，非每案起诉
theorem complaintVsResearch :
    agDefault false ∧ ¬agDefault true ∧ investigateIndustry false true false ∧
    ¬overseasInquiry false false false ∧ overseasInquiry false true false ∧
    ¬investigateIndustry true true true := by decide

abbrev jointCommittee (business labor : Nat) := 0 < business ∧ 0 < labor
--@ 35292 | 两类代表各至少一人时委员会成员总数必至少为二；同样总人数全来自一方仍不合格 | 仅在决定任命后审查代表，劳资分任，未额设法定总数或相等席位
theorem committeeCoverage (business labor : Nat) (h : jointCommittee business labor) :
    2 ≤ business + labor ∧ ¬jointCommittee (business+labor) 0 ∧
    jointCommittee 1 (business+labor-1) := by
  unfold jointCommittee at *
  omega

def mayAssign (commissioner associates assistant : Bool) := commissioner && associates && assistant
--@ 35071 | 分区与派员若将两项批准误当择一，且仅且在主管拟行使职权、两项批准恰缺一项时被误放 | 各批准主体资格已核，核法定权限前提，不据此推知已分区或必须分区
theorem districtApprovals (acts a b : Bool) :
    (acts ∧ (a ∨ b) ∧ ¬mayAssign acts a b) ↔ acts ∧ a ≠ b := by
  cases acts <;> cases a <;> cases b <;> decide

def gift (officialService indirect direct : Bool) := officialService && (indirect || direct)
abbrev inspectorSentence (fine months : Nat) (dismissed : Bool) :=
  dismissed ∧ ((0 < fine ∧ fine ≤ 500 ∧ months = 0) ∨
    (fine = 0 ∧ 0 < months ∧ months ≤ 3))
--@ 35091 | 间接收受职务酬礼时，罚金与监禁两个单独分支均以额外免职为必要，罚金不能替代免职 | 限监察员收礼并已确定职务关联；正额整美元和整月两档展示，未判并科、减免或其他法令
theorem mandatoryRemoval (fine months : Nat) :
    gift true true false ∧ ¬gift false true true ∧
    ¬inspectorSentence fine months false ∧
    (inspectorSentence fine 0 true ↔ 0 < fine ∧ fine ≤ 500) ∧
    (inspectorSentence 0 months true ↔ 0 < months ∧ months ≤ 3) := by
  simp [gift, inspectorSentence]

abbrev papers (lead count : Nat) (boston publicHearing : Bool) :=
  10 ≤ lead ∧ 3 ≤ count ∧ boston ∧ publicHearing
abbrev orderNotice (lead : Nat) (affected heard : Bool) :=
  10 ≤ lead ∧ affected ∧ heard
--@ 35304 | 第6条规则听证须至少提前十日三报且含波士顿，个别命令则核提前通知受影响人并听证 | 两种程序各自独立，三报指三份报纸，至少一份在波士顿出版，未计其他行政法前提
theorem noticeChannels :
    papers 10 3 true true ∧ ¬papers 10 3 false true ∧
    ¬papers 10 2 true true ∧ orderNotice 10 true true ∧ ¬orderNotice 9 true true := by decide

def filingFloor (approval specified filed : Nat) :=
  max (max (approval+30) specified) filed
--@ 35304 22221 35315 | 仅叠加备案要求会使最短十日不服期的最早末日等量后移 | 仅计算第6条规则的备案下界，取批准满三十日和指定日之较晚，实际生效另受公布约束。按日无顺延
theorem filingShift (approval later filed : Nat) :
    (filingFloor approval later filed + 10) - (max (approval+30) later + 10) =
    filed - max (approval+30) later := by
  unfold filingFloor
  omega

abbrev assocsAppeal (start cutoff filed : Nat) :=
  10 ≤ cutoff ∧ start ≤ filed ∧ filed ≤ start+cutoff
abbrev courtAppeal (isOrder aggrieved : Bool) (approved filed : Nat) :=
  isOrder ∧ aggrieved ∧ approved ≤ filed ∧ filed ≤ approved+15
--@ 35315 | 命令的内部不服依通知日起，法院分支依获准之日起且只明列命令，十五日不能挪作内部固定上限 | 已获准的命令、内部期限按表决取至少十日，未设自动中止或否定其他救济
theorem reviewTwoClocks :
    assocsAppeal 3 12 15 ∧ ¬assocsAppeal 3 12 16 ∧
    courtAppeal true true 23 38 ∧ ¬courtAppeal true true 23 39 ∧
    ¬courtAppeal false true 23 38 := by decide

def insurerPath (insuredOrEmployee aggrieved : Bool) := insuredOrEmployee && aggrieved
def chooseRule (departmentFirst difference deptAllows insurerAllows : Bool) :=
  if difference && departmentFirst then deptAllows else insurerAllows
--@ 35012 35776 | 保险人预防伤害规则与部门规则不同，its归属两读只有在允许结果不同且触发差异条款时改变输出 | §152:64设保险人义务和被保险人或其雇员受不利时请求复核，本式只比较候选优先顺序，不预测机关确认、变更或撤销
theorem rulePronoun (diff d i : Bool) :
    (chooseRule true diff d i ≠ chooseRule false diff d i ↔ diff ∧ d ≠ i) ∧
      insurerPath true true ∧ ¬insurerPath false true := by
  cases diff <;> cases d <;> cases i <;> decide

def agencyReport (required believes treated : Bool) := required && believes && treated
def healthShare (industry communal : Bool) := industry && communal
def forbiddenOmission (reasonable secSixOrEleven omitted : Bool) :=
  reasonable && secSixOrEleven && omitted
--@ 35000 35221 35027 | 部门要求下医生报告可独立于影响社区的工业疾病通报，违反合理的第11条要求另有禁止 | 只取主管要求相信职业归因的主治医师报告与部门向公卫部门迅速报告，排除另列定期清单，不推公开
theorem reportsSplit :
    agencyReport true true true ∧ ¬healthShare true false ∧
    healthShare true true ∧ ¬agencyReport false true true ∧
    forbiddenOmission true true true ∧ ¬forbiddenOmission false true true := by decide

abbrev labDuty (age : Nat) (onsite outOfState : Bool) :=
  15 < age ∧ (onsite ∨ outOfState)
def copyExam (requiredByEmployer completed requested : Bool) :=
  requiredByEmployer && completed && requested
--@ 35011 35147 | 同一雇主要求的体检包括血铅试验，已送外州检测的临床实验室须报告但尚不须依申请给个人副本的精确条件 | 已完成雇主要求的体检，检测结果已出，索取变量指雇员向雇主提出。年龄只核生日整点，不判十五岁又若干月
theorem examAxes (age : Nat) (requested : Bool) :
    (labDuty age false true ∧ ¬copyExam true true requested) ↔
      16 ≤ age ∧ ¬requested := by
  cases requested <;> simp [labDuty, copyExam] <;> omega

def shareReport (lead requestDPH research requestIndustry : Bool) :=
  if lead then (requestDPH && research,false)
  else (requestDPH,requestIndustry)
--@ 35000 35011 | 医师普通职业病报告与实验室铅报告均保密，但对工伤机关的明文请求权及公卫研究例外不同 | 第二坐标只算本条明确列给工伤部的取得路径，未否定其他机关依法取得；同物双重分类另核
theorem confidentialAccess :
    shareReport true true true true = (true,false) ∧
    shareReport false true true true = (true,true) ∧
    shareReport true true false false = (false,false) := by decide

abbrev publicCovered (subject28 agency quasi established : Bool) :=
  subject28 ∨ agency ∨ quasi ∨ established
def detailedComplaint (stateWorker filed written detailed evidence : Bool) :=
  stateWorker && filed && written && detailed && evidence
--@ 35271 21559 13832 | 第7章28对象进入公营保护，独立准公共机构也可覆盖；后者不当然有州雇员向人事主管申诉的特定调查入口 | 仅州雇员本人工作相关、书面详细有证据并向其提交，调查后需书面通知有关人员。未直接据联邦法推出私诉
theorem publicScope :
    publicCovered true false false false ∧ publicCovered false false true false ∧
    detailedComplaint true true true true true ∧ ¬detailedComplaint false true true true true ∧
    ¬detailedComplaint true true true true false := by decide

def validRule (secretaryOk consulted filed : Bool) :=
  secretaryOk && consulted && filed
--@ 20253 35271 22221 | DLS制定公共职业安全规章，咨询不等于批准，另须完成备案方可生效 | 限部门自行按30A制定或修订，非秘书本人权力；咨询在采用前，备案变量含全部先决条件，未涵盖提交州计划
theorem ruleCheckpoints :
    validRule true true true ∧ ¬validRule true false true ∧
    ¬validRule false true true ∧ ¬validRule true true false := by decide

def incorporated (listed atBaseline laterAdopted : Bool) :=
  listed && (atBaseline || laterAdopted)
def departmentProcedure (imminent listed relevantVersion : Bool) :=
  imminent && listed && relevantVersion
--@ 13833 13839 | 紧迫危险程序指向1903而引入版本固定在2024年7月30日，后来改动未在州采纳时不能自动代入 | 限初始文本及候选新增条款，不判替换废止，列举CFR条目及州对应机关依25.02处理，未计算联邦实体义务
theorem versionFreeze :
    departmentProcedure true true (incorporated true true false) ∧
    ¬departmentProcedure true true (incorporated true false false) ∧
    departmentProcedure true true (incorporated true false true) ∧
    ¬departmentProcedure false true (incorporated true true false) := by decide

def accessSteps (controls granted efforts : Bool) := if controls then granted else efforts
def accompany (designated interferes hazard : Bool) := designated && !interferes && !hazard
--@ 13834 | 雇主不掌握安保许可时，以实际获准代替合理努力会误认哪些已尽力但未获准的案件 | 已要求安保许可，实际许可和尽力分别建模。只测试严于条文的误报
theorem clearance (controls granted efforts : Bool) :
    (accessSteps controls granted efforts ∧ ¬granted) ↔
      ¬controls ∧ efforts ∧ ¬granted := by
  cases controls <;> cases granted <;> cases efforts <;> decide

--@ 13834 | 授权代表陪同检查时，只有在干扰或安全风险至少一项存在时，本条的必给机会才不适用 | 已进行现场检查，主管依1903认定风险和干扰，不据此推定必须拒绝陪同
theorem escortCondition (interferes hazard : Bool) :
    ¬accompany true interferes hazard ↔ interferes ∨ hazard := by
  cases interferes <;> cases hazard <;> decide

def posterFailure (ordinary copy allSites maintained : Bool) :=
  !((ordinary || copy) && allSites && maintained)
def survives (valid sameInvalidation : Bool) := valid && !sameInvalidation
--@ 13835 13840 | 适格复印件可以替代原件，漏一个场所仍触发处罚入口，另一条文无效不自动改变该义务 | 雇主已覆盖，张贴在通告常处显眼位置并作防遮蔽措施；不决定实际发罚单或金额
theorem everyWorksite :
    ¬posterFailure false true true true ∧
    (survives true false && posterFailure false true false true) ∧
    posterFailure true false true false := by decide

abbrev reportTimely (fatal severe : Bool) (elapsed : Nat) :=
  (fatal = true → elapsed ≤ 8) ∧ (severe = true → elapsed ≤ 24)
--@ 13837 | 同一即时结果若同时触发死亡与所列严重事件，单用24小时检验的错误接受区间为第八小时之后至第二十四小时 | 仅在事件、结果、知悉时刻重合且其他适用条件具备时比较向DLS报告时钟。延后结果、29 CFR 1904细节外置
theorem earlierDeadline (elapsed : Nat) :
    (reportTimely false true elapsed ∧ ¬reportTimely true true elapsed) ↔
      8 < elapsed ∧ elapsed ≤ 24 := by
  simp [reportTimely]
  omega

def retaliatory (complaint intendsTestify exercisedRight adverse because : Bool) :=
  (complaint || intendsTestify || exercisedRight) && adverse && because
--@ 13834 13838 | 合格雇员为他人向部门报安全问题和拟作证都可独立进入反报复分支，缺因果不成立 | 行使权利取25.03(5)代表他人向部门按1903合规报告，拟作证限有关程序，报复主体不限雇主。向DLS求救济与185私诉保留各自前提，非据此一概胜诉
theorem safetyRetaliation :
    retaliatory false false true true true ∧ retaliatory false true false true true ∧
    ¬retaliatory true false true true false ∧ ¬retaliatory false false false true true := by decide

def releaseDemand (covered demanded : Bool) := covered && demanded
def releaseVoid (covered demanded executed : Bool) := releaseDemand covered demanded && executed
--@ 35291 | 强制签署石棉暴露赔偿放弃书的要求已经被禁止，拒签只阻断已签文件无效的事实前提 | 仅审查被强求的文件，不裁自愿协议或实际损失。签署输入要求存在相应文件
theorem releaseGap (covered asked signed : Bool) :
    (releaseDemand covered asked ∧ ¬releaseVoid covered asked signed) ↔
      covered ∧ asked ∧ ¬signed := by
  cases covered <;> cases asked <;> cases signed <;> decide

abbrev corePosting (staffed displayed : Nat) := displayed = staffed
abbrev coreFine (value : Nat) := 100 ≤ value ∧ value ≤ 3000
--@ 35264 | 有用工的铸造型芯间逐室张贴时，全厂只张贴一处在两间以上即不足 | 仅计算已张贴的不同用工房间，主管已制定规则。罚额另以已违反规则为前提，不将漏贴一概认定为规则违反
theorem staffedRooms (rooms : Nat) (staffed : 1 ≤ rooms) :
    (¬corePosting rooms 1 ↔ 2 ≤ rooms) ∧
    coreFine 100 ∧ coreFine 3000 ∧ ¬coreFine 99 ∧ ¬coreFine 3001 := by
  unfold corePosting coreFine
  omega

-- Work schedules. Durations are whole minutes. Peaks and totals must be
-- derived from a single actual timecard. No implicit authorization to work.
abbrev modern (day week days : Nat) := day ≤ 480 ∧ week ≤ 2880 ∧ days ≤ 6
abbrev legacy (day : Nat) := day ≤ 480
def townBasis (newAct earlierAct : Bool) :=
  if newAct then 30 else if earlierAct then 31 else 37
--@ 35200 35204 35218 | 未接受任一制度的镇以九小时构成工作日，旧制只列八小时日界；新制另有六日和四十八小时 | 限工人等共同类型，接受新制取代旧制。37是工作日基准非九小时绝对上限，例为7日各6小时，无紧急及另法
theorem townAdoption :
    townBasis true true = 30 ∧ townBasis false true = 31 ∧ townBasis false false = 37 ∧
    legacy 360 ∧ ¬modern 360 (7*360) 7 ∧ modern 480 (6*480) 6 := by decide

--@ 35200 | 每日不超八小时且最多六天时四十八小时周界对真实总工时冗余 | 独立上界证明，单表各日均不超过给定峰值，仅限通常工作，紧急及个别放宽除外
theorem sixDays {peak week days : Nat} (coherent : week ≤ peak*days) :
    modern peak week days ↔ peak ≤ 480 ∧ days ≤ 6 := by
  constructor
  · exact fun h => ⟨h.1,h.2.2⟩
  · rintro ⟨hp,hd⟩
    exact ⟨hp, Nat.le_trans coherent (Nat.mul_le_mul hp hd), hd⟩

def extremeRoute (newTown emergency extraordinary : Bool) :=
  if newTown then emergency else extraordinary
def deemedRequired (direct threatenedLoss futureObstruction : Bool) :=
  direct || threatenedLoss || futureObstruction
def manual (ordinary engineer schoolCustodian : Bool) := ordinary || engineer || schoolCustodian
--@ 35200 35204 35205 | 两制度均纳入公校楼宇看管员，威胁阻止日后就业构成要求；仅属普通紧急时新旧两种镇例外不同 | 限学校在政府部门管辖下、实际超过日界，紧急程度外评，未主张威胁无需证明
theorem custodialPressure :
    manual false false true ∧ manual false true false ∧ deemedRequired false false true ∧
    extremeRoute true true false ∧ ¬extremeRoute false true false := by decide

abbrev redistributed (saturday eachOther : Nat) := saturday + 5*eachOther = 2880
--@ 35206 35200 35204 | 给星期六半假四小时、其余五日等长，恢复四十八小时总数恰要求每日八小时四十八分钟 | 限确为补足而增加，原日界本来适用，33只排除30或31之违反，不豁免30A或独立合同；不必采用相同每日安排
theorem halfSaturday (m : Nat) :
    (redistributed 240 m ∧ ¬legacy m ∧ ¬modern m (240+5*m) 6) ↔ m = 528 := by
  unfold redistributed legacy modern
  omega

abbrev regularTour (part : Bool) (tours peak spread weekly : Nat) :=
  tours ≤ 5 ∧ peak ≤ 480 ∧ spread ≤ 600 ∧ weekly ≤ 2400 ∧ (part = true ∨ 2250 ≤ weekly)
--@ 35201 | 全日制普遍上限加下限迫使恰有五班，兼职可用四班但仍受班长与跨度限制 | 排除列举人员、获人事主管豁免及加班，仅核数量约束，工时必须来自同一表，给定按班总时上界
theorem needFive {t peak spread total : Nat} (coherent : total ≤ t*peak)
    (regular : regularTour false t peak spread total) : t = 5 := by
  have h := Nat.le_trans coherent (Nat.mul_le_mul_left t regular.2.1)
  simp [regularTour] at regular
  omega

--@ 35201 35208 | 五天每次八小时但跨九小时一分的排班，州普通班跨度合格而接受33B的市镇普通跨度不合格 | 比较不同雇主下同一时表，不合并制度，后者未额外授权。兼职仅从州周下限豁免
theorem spanDiff :
    regularTour false 5 480 541 2400 ∧ ¬(541 ≤ (540:Nat)) ∧
    regularTour true 4 480 600 1920 ∧ ¬regularTour false 4 480 600 1920 ∧
    ¬regularTour true 4 480 601 1920 := by decide

def classBreach (covered alike regroup hoursEqual : Bool) :=
  covered && alike && !regroup && !hoursEqual
abbrev determination (posted heard : Nat) := 30 ≤ posted ∧ 15 ≤ heard
--@ 22255 35201 21559 | 人事职位各实质属性相同的跨机构同班别不能仅因地点设不同时数；预告三十日不替代事前十五日听证 | regroup为有其他合法分组依据；限职位及班别均在两法范围，披露项目完整、公告先于听证，提前量均从生效日倒算
theorem sameClass :
    classBreach true true false false ∧ ¬classBreach true true false true ∧
    determination 30 15 ∧ ¬determination 30 14 ∧ ¬determination 29 15 := by decide

def scheduleExempt (cleaner teacher : Bool) := cleaner || teacher
def payExempt (fullTravel teacher : Bool) := fullTravel || teacher
abbrev requestedPremium (request excluded : Bool) (tour week : Nat) :=
  request ∧ ¬excluded ∧ (480 < tour ∨ 2400 < week)
--@ 35201 35202 | 清洁员列于通常工时豁免但未因此自动免于加班给付，处于完全差旅状态则可反向分离 | 普通州员工，无其他例外，有权人请求，超界部分哪怕一分钟也触发一点五倍率，非整班重算
theorem exemptionLists :
    scheduleExempt true false ∧ requestedPremium true (payExempt false false) 481 2300 ∧
    ¬scheduleExempt false false ∧ ¬requestedPremium true (payExempt true false) 481 2300 ∧
    ¬requestedPremium false false 540 2600 ∧ ¬requestedPremium true (payExempt false true) 540 2600 := by decide

-- A single tour closes the week. Count minutes lying after either cap once.
def beyond (limit used : Nat) := used - limit
def unionExcess (previous last : Nat) := max (beyond 480 last) (beyond 2400 (previous+last))
--@ 35202 | 先前累计不超过周限时，最后一班落在班限或周限后的分钟并集等于超过剩余两限中较小者的部分 | 先前无未处理班次，最后一班均为适格请求，同一分钟只计一次的解释，时薪乘1.5，全周其他给付另计
theorem lastTour (p l : Nat) (h : p ≤ 2400) :
    unionExcess p l = l - min 480 (2400-p) ∧
    ((beyond 480 l + beyond 2400 (p+l)) > unionExcess p l ↔
      480 < l ∧ 2400 < p+l) := by
  unfold unionExcess beyond
  omega

abbrev policeAvg (weeks minutes : Nat) := 1 ≤ weeks ∧ weeks ≤ 8 ∧ minutes = 2400*weeks
abbrev policeExcess (request : Bool) (weeks minutes daily normal : Nat) :=
  request ∧ (2400*weeks < minutes ∨ normal < daily)
--@ 35203 35202 | 两周44和36小时可使周均正好40，不能仅查第一周就断定警员周均超额；日超仍独立触发 | 州制服警察或陆上环境警察，主管确定两周且请求，另查任意连续七日最多五个正常工作日。对照普通雇员周限
theorem averageWindow :
    policeAvg 2 (2640+2160) ∧ ¬policeAvg 9 (9*2400) ∧
    requestedPremium true false 480 2640 ∧ ¬policeExcess true 2 4800 540 540 ∧
    policeExcess true 2 4800 541 540 := by decide

abbrev planE (yes seats : Nat) := 2*seats ≤ 3*yes
def municipal (A B C : Bool) := if C then 3 else if B then 2 else if A then 1 else 0
--@ 35207 35208 35209 | Plan E看全体议员三分之二，采纳C排除A、B，采纳B排除A；不能按出席人数替代 | 合法表决、席位基数明确且均为同一城市，上述数字代表A、B、C，未将C解释成统一40小时上限
theorem successiveAcceptance :
    ¬planE 5 9 ∧ planE 5 7 ∧ planE 6 9 ∧
    municipal true true false = 2 ∧ municipal true true true = 3 ∧
    municipal true false false = 1 := by decide

def allowedA (authorized emergency necessity : Bool) := authorized && emergency && necessity
def allowedB (authorized : Bool) := authorized
--@ 35207 35208 | 已超共同周上限时，B可授权而A不满足的精确差域为有权人批准且紧急或法定公共必要决定至少一项缺失 | 非警消教师等豁免，比较独立采纳制度，额外工作均应获加班报酬，不从A或B推出具体倍率
theorem emergencyDifference (a e n : Bool) :
    (allowedB a ∧ ¬allowedA a e n) ↔ a ∧ (¬e ∨ ¬n) := by
  cases a <;> cases e <;> cases n <;> decide

def weeklyMunicipal (permanent forced : Bool) (limit actual : Nat) :=
  if permanent && forced then actual-limit else 0
--@ 35209 35208 | 采纳C而排除B的地方，依法另定37.5小时常规周上限时，38小时已出现30分钟1.5倍资格 | 限正式员工、被要求超时，未直接把此前B的上限移入C，无独立其他法结论
theorem thirtyEight :
    municipal false true true = 3 ∧ weeklyMunicipal true true 2250 2280 = 30 ∧
    weeklyMunicipal true false 2250 2280 = 0 ∧ weeklyMunicipal false true 2250 2280 = 0 := by decide

abbrev bloodTime (covered cancer : Bool) (used asked : Nat) := covered ∧ cancer ∧ used+asked ≤ 8
abbrev organTime (covered foreseeable practicable : Bool) (used asked lead : Nat) :=
  covered ∧ used+asked ≤ 30 ∧ (if foreseeable then lead ≥ 7 else practicable = true)
--@ 35210 35211 | 癌症研究中心献全血的八小时与器官捐献三十日分别核，后者可预见须提前七日 | 州县或各自已采纳的地方雇员，同日历年，有要求时证明已齐，均带薪。未从献血推定器官捐献或反向折算
theorem donorMeasures :
    bloodTime true true 7 1 ∧ ¬bloodTime true false 7 1 ∧ ¬bloodTime true true 8 1 ∧
    organTime true true false 29 1 7 ∧ ¬organTime true true true 29 1 6 ∧
    organTime true false true 29 1 0 ∧ ¬organTime true false true 29 2 0 := by decide

-- Public contracts. Distinguish authorization in fact from the contract wording.
def dayException (highway agNeeds : Bool) := highway && agNeeds
def clauseException (highway inserted commissionerNeeds : Bool) :=
  highway && inserted && commissionerNeeds
--@ 35200 35212 | 重建公路日超八小时，在已载明例外的合同时，服务条与合同条两项必要性意见差异恰在总检察长和主管意见不同 | 限公路部门或其承包人、非紧急、无其他例外。只比日限，合同许可不独自产生实际工作许可
theorem highwayOfficials (highway a c : Bool) :
    dayException highway a ≠ clauseException highway true c ↔ highway ∧ a ≠ c := by
  cases highway <;> cases a <;> cases c <;> decide

def breachTrack (otherwiseApplies ballot legislative inSession conflict : Bool) :=
  otherwiseApplies && !ballot && !(legislative && inSession) && !conflict
def missingClause (applies supplies included : Bool) := applies && !supplies && !included
--@ 35212 35215 35217 | 工时条款遗漏导致的无效分支不延至单纯物料采购、选票印送、会期议事印装或与30A、33A不相容部分 | 限34要求的合同，州或适格市镇，非会期的同类议事业务不凭会期例外免除，其他无效事由另核
theorem contractExceptions :
    missingClause (breachTrack true false true false false) false false ∧
    ¬missingClause (breachTrack true true false false false) false false ∧
    ¬missingClause (breachTrack true false true true false) false false ∧
    ¬missingClause (breachTrack true false false false true) false false ∧
    ¬missingClause true true false := by decide

def section35 (applies role violation : Bool) := applies && role && violation
abbrev schedulePenalty (fine months : Nat) :=
  (0 < fine ∧ fine ≤ 1000 ∧ months = 0) ∨ (fine ≤ 1000 ∧ months = 6)
--@ 35216 35215 | 冲突排除阻断相应35处罚入口。正额罚金上限一千，监禁原文写六个月，亦可并处 | 列明主体确犯30、31或34，限明文量刑形式不推实际判罚；按月足额展示，其他量刑法未计
theorem contractFine :
    section35 true true true ∧ ¬section35 (breachTrack true false false false true) true true ∧
    schedulePenalty 1000 6 ∧ schedulePenalty 0 6 ∧ schedulePenalty 1000 0 ∧
    ¬schedulePenalty 1001 0 := by decide

abbrev validCancel (written effectiveListed : Bool) (otherLead agentLead : Nat) :=
  written ∧ effectiveListed ∧ 15 ≤ otherLead ∧ 15 ≤ agentLead
def gapEnds (valid replacement : Bool) := valid && !replacement
--@ 35213 | 保险终止通知须送对方和授标人且各提前十五日；有效取消有接续保险时不据此推出合同自动终止 | 书面载明生效日，其余取消要件满足，取消是唯一可能缺口。授标前证明与履约存续分开，挂号回执只是法定充分途径
theorem twoAddresses :
    validCancel true true 15 15 ∧ ¬validCancel true true 15 14 ∧
    ¬validCancel true false 30 30 ∧ gapEnds true false ∧ ¬gapEnds true true := by decide

def worksTerms (publicBuilding publicWorks : Bool) :=
  (publicBuilding || publicWorks,publicWorks)
--@ 35213 35214 | 两条工程清单对比，只有属于公共建筑而不属公共工程的输入才出现明列保险而未明列后备警察工资条款 | 保留建筑是否也属工程的解释，禁止由假设差域推定实际有此合同；工资对照为该市镇正式警察通行率
theorem buildingScope (building works : Bool) :
    ((worksTerms building works).1 ∧ ¬(worksTerms building works).2) ↔
      building ∧ ¬works := by
  cases building <;> cases works <;> decide

def vacation12 (manualWorker permanent within30 excluded36 : Bool) :=
  manualWorker && permanent && within30 && !excluded36
def halfDay (manualWorker permanent certified dispensable special : Bool) :=
  manualWorker && (permanent || certified) && dispensable && !special
--@ 35205 35217 35219 35223 | 同为受第30条覆盖的州劳动者，经认证但非永久的恰能在无须当日服务时获周六半假却不能据第38条获十二日年假 | 排除第92章65例外。第38条人员经32与36调整。只在已属劳动者的共同范围比较两假
theorem differentLeave (perm cert dispensable : Bool) :
    (halfDay true perm cert dispensable false ∧ ¬vacation12 true perm true false) ↔
      ¬perm ∧ cert ∧ dispensable := by
  cases perm <;> cases cert <;> cases dispensable <;> decide

--@ 35205 35217 35219 | 第38条十二日带薪年假的人员范围随第32与36条变化，公校楼宇看管员可经纳入，州机构厨房服务则有明确排除 | 设永久州雇员、有第30条一般资格且仅核列举调整，不判其他年假来源，按工作日
theorem adjustedVacation :
    vacation12 (manual false false true) true true false ∧
    ¬vacation12 (manual false false true) true true true ∧
    ¬vacation12 (manual true false false) true true true := by decide

def dayWorkViolation (covered possible provided : Bool) := covered && possible && !provided
--@ 35224 | 将可行性前提删去会且仅会误报受覆盖但不可行又未实行日工制的任务 | 仅限州或代州用工的列举劳动者，可行性与日工制分类外评，不把日工制释为全面禁止夜班
theorem dayWorkException (employee possible provided : Bool) :
    (employee ∧ ¬provided ∧ ¬dayWorkViolation employee possible provided) ↔
     employee ∧ ¬possible ∧ ¬provided := by
  cases employee <;> cases possible <;> cases provided <;> decide

abbrev institutionalOT (lower actual : Nat) := lower < actual ∧ actual ≤ 2400
def institutionEmergency (director danger extraordinary capture : Bool) :=
  director && (danger || extraordinary || capture)
--@ 35220 | 州机构厨房工不因36排除30等就退出39，另法37.5小时下工作39小时不能据40小时上限拒付加班 | 第39条列举人员，紧急由相应负责人要求，患者在押人风险、异常紧急或追捕三类独立。未判具体倍率
theorem institutionalLimit :
    institutionalOT 2250 2340 ∧ ¬institutionalOT 2400 2340 ∧
    institutionEmergency true false false true ∧ ¬institutionEmergency false true false false ∧
    ¬institutionEmergency true false false false := by decide

def veteranStatus (general substitute acceptedProof trainingOnly : Bool) :=
  (general || substitute || acceptedProof) && !trainingOnly
def memorial (qualified policeFire inspectionPolice cityTown : Bool) :=
  (qualified && !policeFire && !inspectionPolice,qualified && policeFire && cityTown)
--@ 22380 35226 | 第31章退伍资格可经勋章替代或资格证明，纯后备训练排除；市镇警消进入可酌给带薪假，不同于一般公职不得要求纪念日工作 | 替代路径其余定义满足，资格证明为列举勋章且人事主管满意，另列执行警务的检查人员无该项警消裁量推论
theorem memorialRoles :
    memorial (veteranStatus false true false false) false false true = (true,false) ∧
    memorial (veteranStatus false false true false) true false true = (false,true) ∧
    memorial true false true true = (false,false) ∧ ¬veteranStatus false false false true := by decide

abbrev noTermination (stateOrMunicipal veteran overseas : Bool) (elapsed : Nat) :=
  stateOrMunicipal ∧ veteran ∧ overseas ∧ 1 ≤ elapsed ∧ elapsed ≤ 30
def privatePreference (privateFirm vet surviving spouse honorable full causal : Bool) :=
  privateFirm && (vet || surviving || (spouse && honorable && full && causal))
--@ 35227 | 州或市镇退伍军人海外服役回返后的最低禁解雇期限，若从回返日误作第一日则漏掉第三十日 | 取次日起的完整日数，正日差，其他条件具备。仅核保证的最短期限，不据此许可第三十一日解雇
theorem protectionCounting (elapsed : Nat) :
    (noTermination true true true elapsed ∧ ¬(elapsed+1 ≤ 30)) ↔ elapsed = 30 := by
  simp [noTermination]
  omega

--@ 35228 | 若将退伍者配偶的优待要件另加给遗属，恰漏掉不能满足三项联合条件的合格遗属 | 私营非公雇主，申请人非本人退伍，遗属身份已审定。三条件为荣誉退役、VA百分百残疾及法定成因。优先是许可
theorem survivingSpouse (honorable full causal : Bool) :
    (privatePreference true false true false honorable full causal ∧
      ¬privatePreference true false false true honorable full causal) ↔
       ¬honorable ∨ ¬full ∨ ¬causal := by
  cases honorable <;> cases full <;> cases causal <;> decide

def applicationBar (citizen government rail supported affected : Bool) :=
  citizen && (government || (rail && supported)) && affected
--@ 35225 | 若只查政府部门，就业申请保护将恰漏掉有政府关联的街道铁路部门中的合格受影响申请 | 本州公民，受影响缘于原籍、种族或肤色，关联指政府运营、所有、控制或资助。只核本条，不排除其他保护
theorem railwayApplication (citizen government rail supported affected : Bool) :
    (applicationBar citizen government rail supported affected ∧
      ¬(citizen ∧ government ∧ affected)) ↔
     citizen ∧ ¬government ∧ rail ∧ supported ∧ affected := by
  cases citizen <;> cases government <;> cases rail <;> cases supported <;> cases affected <;> decide

def millHoliday (required necessary sundayLawful : Bool) :=
  required && !(necessary && sundayLawful)
def retail50 (listed sunday legalHoliday christmas afterSundayChristmas : Bool) :=
  listed && ((sunday && !legalHoliday && !christmas) || afterSundayChristmas)
def retail13 (newYear october veterans : Bool) (minute : Nat) :=
  newYear || (october && decide (720 < minute)) || (veterans && decide (780 < minute))
def forcedRetail (covered forced punishedRefusal : Bool) := covered && (forced || punishedRefusal)
abbrev retailFine (offense : Bool) (fine : Nat) := offense ∧ fine ≤ 1000
--@ 33890 33882 35116 | 法定节日排除一般周日零售豁免，圣诞逢周日的次日例外另列。十月第二周一过午与十一月十一日过下午一点不同 | 只算第50项和第13条列举的三个免限日期在非周日的情形，加第50项周日和圣诞节次日对照，依豁免营业仍禁强迫及拒绝报复，罚额按180A上限一千。排除138章酒类与其他许可，时刻按严格过点
theorem holidayRoutes :
    ¬retail50 true true true false false ∧ ¬retail50 true true false true false ∧
    retail50 true false true false true ∧
    retail13 false true false 721 ∧ ¬retail13 false false true 721 ∧
    retail13 false false true 781 ∧ forcedRetail (retail13 true false false 600) false true ∧
    retailFine (forcedRetail (retail50 true true false false false) true false) 1000 ∧
    ¬retailFine (forcedRetail (retail50 true true false false false) true false) 1001 := by decide

--@ 35245 | 工厂法定假日即使周日可以合法做该工作，非绝对必要时要求出勤仍落入罚则 | 二者均满足才排除本项，罚金上限一千五百，未把零售营业豁免套给工厂
theorem holidayNotOptional (necessary lawful : Bool) :
    millHoliday true necessary lawful ↔ ¬necessary ∨ ¬lawful := by
  cases necessary <;> cases lawful <;> decide




-- The actual start includes publication. 'filed' denotes completed §5 filing,
-- including the necessary statements. Calendar units, no weekends or tolling.
def commencement (approval specified filed published : Nat) :=
  max (filingFloor approval specified filed) published
abbrev finalDay (approval specified filed published window : Nat) :=
  commencement approval specified filed published + window
--@ 35304 22221 22343 22345 35315 | 普通规则若未考虑公报公布日，内部不服最后日恰在公布迟于备案及规定日期时提前，差额等于公布迟延 | 适用第30A章第5和6条的第149章第6条规则，非紧急非费率。备案含法定报表，时限已表决且不少于十日，节假日与中止外置
theorem publicationDelay (approved specified filed published window : Nat) :
    finalDay approved specified filed published window -
      (filingFloor approved specified filed + window) =
      published - filingFloor approved specified filed ∧
    (filingFloor approved specified filed + window <
      finalDay approved specified filed published window ↔
      approved+30 < published ∧ specified < published ∧ filed < published) := by
  unfold finalDay commencement filingFloor
  omega

--@ 35304 22221 22343 22345 35315 | 完成备案后若公报延至第42日，按生效日才开放的假设，误用第31日起算会过早开放及提前关闭 | 第1日批准，第31日指定且此前第20日完整备案。内部申诉采用最短十日，核第35日、第45日和公布不晚于第31日的对照
theorem publicationExample :
    assocsAppeal (filingFloor 1 31 20) 10 35 ∧
    ¬assocsAppeal (commencement 1 31 20 42) 10 35 ∧
    ¬assocsAppeal (filingFloor 1 31 20) 10 45 ∧
    assocsAppeal (commencement 1 31 20 42) 10 45 ∧
    finalDay 1 31 20 28 10 = 41 ∧ finalDay 1 31 20 42 10 = 52 := by decide

def publicVisit (applies reasonable working suspicion hazard : Bool) :=
  applies && reasonable && (working || suspicion || hazard)
--@ 35270 35271 13832 13834 34982 | 第7章28场所被排除于第6条调查，依第6½条和规章另有检查途径，不依赖员工工作事由时，可依据疑似违规或一般义务违反启动 | 州部门场所，排除第6条路径，时段合理性另审，需通行许可时已获准。危害指有理由相信违反一般义务，未裁令状或强制进入
theorem alternativeAuthority (reasonable suspicion hazard : Bool) :
    (¬enterSix true false false ∧
      publicVisit (decide (publicCovered true false false false)) reasonable false suspicion hazard) ↔
        reasonable ∧ (suspicion ∨ hazard) := by
  cases reasonable <;> cases suspicion <;> cases hazard <;> decide

def prerequisites (papers estimate noEffect setsRates small : Bool) :=
  papers && (estimate || noEffect) && (setsRates || small)
--@ 22343 22221 35304 | 第6条非费率规则只交两份认证文本仍不足，财政说明与小企业文件分别阻断生效，零影响声明可替代估算 | 已符合格式及其他法定条件，未把小企业文件内容不足当作没有提交，按非紧急普通规则计算
theorem filingsComplete (estimate noEffect small : Bool) :
    (¬prerequisites true estimate noEffect false small ↔
      (¬estimate ∧ ¬noEffect) ∨ ¬small) ∧
      prerequisites true false true false true := by
  cases estimate <;> cases noEffect <;> cases small <;> decide

-- Highway and emergency cases are outside this model. For an ordinary public
-- works contract, compare the required text with a harmonized construction.
abbrev section33 (sat rest : Nat) :=
  sat < 480 ∧ 480 < rest ∧ redistributed sat rest
abbrev personal30 (sat rest : Nat) :=
  modern (max sat rest) (sat + 5*rest) 6 ∨ section33 sat rest
abbrev literal34 (sat rest : Nat) :=
  modern (max sat rest) (sat + 5*rest) 6
--@ 35200 35206 35212 35215 35217 | §33补时例外按明文只给§30时，雇用限制和合同八小时条款的差异恰在周六缩短且其余五日等长补足48小时 | 市镇已接受30，适格承包劳动者，确给周六半假且只为补足。非紧急、非公路，已排除34C和36，另无33A、33B、33C适用，不推实际合同必采独立解释
theorem saturdayDifference (sat rest : Nat) :
    (personal30 sat rest ∧ ¬literal34 sat rest) ↔
      sat < 480 ∧ sat + 5*rest = 2880 := by
  unfold personal30 literal34 section33 redistributed modern
  omega

--@ 35200 35206 35212 | 星期六四小时及另五日各八小时四十八分钟，明列补时与合同条款独立执行有分歧，共同解释则消失 | 具体合格工人确享周六半假，§34中的约定已写入，例外是否随§30读入另作假设。差异不等于法律同时命令相反行为
theorem saturdayWitness :
    personal30 240 528 ∧ ¬literal34 240 528 ∧
    (literal34 240 528 ∨ section33 240 528) ∧
    literal34 240 480 ∧ ¬personal30 240 529 := by decide

end MA.Work51
#print axioms MA.Work51.licensedNotSafe
#print axioms MA.Work51.twoAgeOrders
#print axioms MA.Work51.schoolModifier
#print axioms MA.Work51.weeklyProof
#print axioms MA.Work51.schoolProcess
#print axioms MA.Work51.dualRecipients
#print axioms MA.Work51.seatGap
#print axioms MA.Work51.employmentAttempt
#print axioms MA.Work51.applicantProtection
#print axioms MA.Work51.testFloor
#print axioms MA.Work51.separateEntry
#print axioms MA.Work51.complaintVsResearch
#print axioms MA.Work51.committeeCoverage
#print axioms MA.Work51.districtApprovals
#print axioms MA.Work51.mandatoryRemoval
#print axioms MA.Work51.noticeChannels
#print axioms MA.Work51.filingShift
#print axioms MA.Work51.reviewTwoClocks
#print axioms MA.Work51.rulePronoun
#print axioms MA.Work51.reportsSplit
#print axioms MA.Work51.examAxes
#print axioms MA.Work51.confidentialAccess
#print axioms MA.Work51.publicScope
#print axioms MA.Work51.ruleCheckpoints
#print axioms MA.Work51.versionFreeze
#print axioms MA.Work51.clearance
#print axioms MA.Work51.escortCondition
#print axioms MA.Work51.everyWorksite
#print axioms MA.Work51.earlierDeadline
#print axioms MA.Work51.safetyRetaliation
#print axioms MA.Work51.releaseGap
#print axioms MA.Work51.staffedRooms
#print axioms MA.Work51.townAdoption
#print axioms MA.Work51.sixDays
#print axioms MA.Work51.custodialPressure
#print axioms MA.Work51.halfSaturday
#print axioms MA.Work51.needFive
#print axioms MA.Work51.spanDiff
#print axioms MA.Work51.sameClass
#print axioms MA.Work51.exemptionLists
#print axioms MA.Work51.lastTour
#print axioms MA.Work51.averageWindow
#print axioms MA.Work51.successiveAcceptance
#print axioms MA.Work51.emergencyDifference
#print axioms MA.Work51.thirtyEight
#print axioms MA.Work51.donorMeasures
#print axioms MA.Work51.highwayOfficials
#print axioms MA.Work51.contractExceptions
#print axioms MA.Work51.contractFine
#print axioms MA.Work51.twoAddresses
#print axioms MA.Work51.buildingScope
#print axioms MA.Work51.differentLeave
#print axioms MA.Work51.adjustedVacation
#print axioms MA.Work51.dayWorkException
#print axioms MA.Work51.institutionalLimit
#print axioms MA.Work51.memorialRoles
#print axioms MA.Work51.protectionCounting
#print axioms MA.Work51.survivingSpouse
#print axioms MA.Work51.railwayApplication
#print axioms MA.Work51.holidayRoutes
#print axioms MA.Work51.holidayNotOptional
#print axioms MA.Work51.publicationDelay
#print axioms MA.Work51.publicationExample
#print axioms MA.Work51.alternativeAuthority
#print axioms MA.Work51.filingsComplete
#print axioms MA.Work51.saturdayDifference
#print axioms MA.Work51.saturdayWitness
