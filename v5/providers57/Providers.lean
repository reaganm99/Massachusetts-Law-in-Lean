import Std
namespace MA.Providers57.Providers
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section14A
-- https://www.mass.gov/regulations/130-CMR-401000-independent-clinical-laboratory-services
-- https://www.mass.gov/regulations/130-CMR-402000-vision-care-services
-- https://www.mass.gov/regulations/130-CMR-405000-community-health-center-services
-- https://www.mass.gov/regulations/130-CMR-410000-outpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-411000-psychologist-services
-- https://www.mass.gov/regulations/130-CMR-412000-renal-dialysis-clinic-services
-- https://www.mass.gov/regulations/130-CMR-413000-speech-and-hearing-center-services
-- https://www.mass.gov/regulations/130-CMR-415000-acute-inpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-417000-psychiatric-day-treatment-program-services
-- https://www.mass.gov/regulations/130-CMR-418000-substance-use-disorder-treatment-services
-- https://www.mass.gov/regulations/130-CMR-421000-family-planning-agency-services
-- https://www.mass.gov/regulations/130-CMR-425000-psychiatric-inpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-429000-mental-health-center-services
-- https://www.mass.gov/regulations/130-CMR-434000-psychiatric-outpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-435000-chronic-disease-and-rehabilitation-inpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-440000-early-intervention-services
-- https://www.mass.gov/regulations/130-CMR-447000-acupuncture-services
-- https://www.mass.gov/regulations/130-CMR-448000-community-behavioral-health-center-services
-- https://www.mass.gov/regulations/130-CMR-449000-correctional-facility-services
-- https://www.mass.gov/regulations/130-CMR-455000-urgent-care-clinic-services
-- https://www.mass.gov/regulations/130-CMR-456000-long-term-care-services
-- https://www.mass.gov/regulations/130-CMR-458000-homeless-medical-respite-services
-- https://www.mass.gov/regulations/130-CMR-461000-community-support-program-services
-- https://www.mass.gov/regulations/130-CMR-462000-licensed-independent-behavioral-health-clinician-services
-- https://www.mass.gov/regulations/130-CMR-463000-doula-services
-- https://www.mass.gov/regulations/130-CMR-464000-program-of-assertive-community-treatment-services

def prison (program billing enrolled listed imd : Bool) :=
  (program && billing, enrolled && listed && !imd)
def eligible (age : Nat) (foster medicare : Bool) :=
  (decide (age < 21 ∨ (18 ≤ age ∧ age < 26 ∧ foster = true)), decide (age < 65) && !medicare)
def route (letter days : Nat) (ready : Bool) :=
  decide (0 < days ∧ ((letter = 2 ∧ days ≤ 30) ∨ (letter = 3 ∧ days ≤ 90 ∧ ready = true)))
def paths (number : Bool) (age days : Nat) (foster medicare ready : Bool) :=
  let e := eligible age foster medicare
  (e.1 && route (if number then 3 else 2) days ready, e.2 && route (if number then 4 else 3) days ready)
--@ 7436 7437 7438 7439 7441 7447 | 参加矫正机构还须通用规章且非IMD；.403按编号转引与.412按项目名对接在释放前第30、31、90日结果不同，65岁及Medicare资格限示范 | 已合法羁押判定后或服刑、四类计划之一且已参保，设施属所列三类且在本址，CFS2起按完整日测两类个案管理，D无正面清单；仅查路由
theorem custodyRoutes :
    prison true false true true false = (false,true) ∧ prison true true true true true = (true,false) ∧
    paths false 25 30 true true true = (true,false) ∧ paths false 26 30 true true true = (false,false) ∧
    paths false 20 31 false false true = (false,true) ∧ paths true 20 31 false false true = (true,false) ∧
    paths false 64 90 false false true = (false,true) ∧ paths true 64 90 false false true = (false,false) ∧
    paths false 65 30 false false true = (false,false) ∧ paths false 20 30 false false false = (true,false) := by decide

--@ 7438 7447 | 四类合格计划下示范个案管理经编号查找漏掉的恰为已核准且非Medicare适格、未满65、释放前1至90日 | 固定其余资格达标，不假定.403改写也不把D理解为涵盖释放后服务，示范项目检索限定.412内
theorem lookupLoss (age days : Nat) (foster medicare ready : Bool) :
    ((paths false age days foster medicare ready).2 = true ∧ (paths true age days foster medicare ready).2 = false ↔
    age < 65 ∧ medicare = false ∧ 0 < days ∧ days ≤ 90 ∧ ready = true) := by
  simp [paths,eligible,route,and_assoc]

def resultDay (answer inspected required written : Bool) (days : Nat) :=
  answer && (!required || inspected) && written && decide (days ≤ 60)
def continued (notice hours reportOK cause : Bool) :=
  let review := notice && hours
  (review && !reportOK, review && !reportOK && cause)
def sitePlan (deficiency timely steps schedule endDate : Bool) :=
  !deficiency || (timely && steps && schedule && endDate)
--@ 7440 7443 7444 7446 | 入网补件和必要勘查完成才起60日书面通知钟；运营期间合理通知审查漏报可撤销，有理由可从轻；突检无通知发现缺陷仍需计划 | answer含完整申请与补齐材料，合理时点，固定.450程序满足且只有报告不合规，sitePlan只查期限内容，不推接受
theorem facilityReview :
    resultDay true false false true 60 = true ∧ resultDay true false true true 1 = false ∧
    resultDay true true true true 61 = false ∧ continued true true false false = (true,false) ∧
    continued true true false true = (true,true) ∧ continued false true false true = (false,false) ∧
    sitePlan true true true true false = false ∧ sitePlan true true true true true = true := by decide

def outsourced (member contract basic extra titleVI files approved federal : Bool) :=
  contract && basic && (member || (extra && titleVI)) && files && approved && federal
--@ 7442 7445 7452 | 非参保承包人书面合同须另保证Title VI，索赔仍由设施提交并受两章与联邦限额 | 外包为设施未自营项目，basic含服务与费用，extra含其余条款，approved为.449和.450支付门槛，federal指未触发联邦限制，非一律要求全额联邦分摊
theorem contracted :
    outsourced false true true true false true true true = false ∧
    outsourced true true true false false true true true = true ∧
    outsourced true true true true true false true true = false ∧
    outsourced false true true true true true false true = false ∧
    outsourced false true true true true true true false = false := by decide

def manager (degree : Bool) (years : Nat) (qualifiedSupervisor casework documented formalContact : Bool) :=
  (degree || decide (2 ≤ years) || qualifiedSupervisor) && casework && documented && formalContact
def referral (member guardian confidential original caseCopy otherCopy : Bool) :=
  (member || guardian) && confidential && original && caseCopy && otherCopy
--@ 7448 7449 7450 7451 | 相关学历、两年经验或合格上级可达个案经理资格，仍须个别问题审查、正式定期监督留档；转介留原件并书面许可和双份类目副本 | 经验限列举工种，固定一般原则也已审查，个案管理转介至社区提供者，信息必要、保密且其余法令满足，C与D为两类内容非两份物理文件
theorem custodyStaff :
    manager false 1 true true true true = true ∧ manager false 1 false true true true = false ∧
    manager false 2 false true true true = true ∧ manager true 0 false false true true = false ∧
    manager true 2 true true false true = false ∧ referral false true true true true true = true ∧
    referral false false true true true true = false ∧ referral true false true false true true = false ∧
    referral true true true true true false = false := by decide

def homelessTarget (homeless frequent chronic : Bool) := (homeless && frequent) || chronic
def cspEntry (clinical eligible billing target : Bool) := clinical && eligible && billing && target
def cspPlan (qualifies need referred : Bool) (days : Nat) :=
  if qualifies then decide (days ≤ 14) else !need || referred
--@ 7621 7643 7644 7645 7652 | 医疗喘息转入CSP-HI：长期无家可归可独立落入定义，另一路须频用急性服务；两者均受.450及临床标准，初评两周，入口不符且有需要则转介 | HUD长期口径与有关机关频用口径外给，各自取同一分类；非EAEDC，会员类型已核，非管理医疗，不以定义单独推定给付
theorem targetCsp :
    cspEntry true true true (homelessTarget true false true) = true ∧
    cspEntry true true true (homelessTarget true false false) = false ∧
    cspEntry true true true (homelessTarget true true false) = true ∧
    cspEntry false true true true = false ∧ cspEntry true false true true = false ∧
    cspEntry true true false true = false ∧ cspPlan true true false 14 = true ∧
    cspPlan true true true 15 = false ∧ cspPlan false true false 0 = false ∧ cspPlan false true true 0 = true := by decide

def partner (years : Nat) (billing names assurances medical housing : Bool) :=
  let application := names && assurances
  (application, application && billing && decide (2 ≤ years) && medical && housing)
def branch (parent satellite identified : Bool) := parent && satellite && identified
--@ 7620 7623 7624 7647 | 双外部伙伴时入网申请列名承诺与启用前两份MOU区分，两年经验与通用门槛并用；CSP-HI伙伴是卫星点时母站不合格波及卫星 | 两个独立外部实体，MOU含职责，所有地点已填，无共址，其他必要条件满足。仅看.461.405母站向下传导，不作反向推论
theorem partnered :
    partner 2 true true true true false = (true,false) ∧ partner 2 true true true false true = (true,false) ∧
    partner 1 true true true true true = (true,false) ∧ partner 2 false true true true true = (true,false) ∧
    partner 2 true true true true true = (true,true) ∧ partner 2 true false true true true = (false,false) ∧
    branch false true true = false ∧ branch true true true = true ∧ branch true true false = false := by decide

def acuteScreen (beds licensed used lag : Nat) (equity lowBarrier judgment : Bool) :=
  (decide (beds < 2 * licensed ∧ beds < 2 * used),
    decide (lag ≤ 2) && equity && lowBarrier && judgment)
def writtenAccess (format language cannotRead oral feasible preferred : Bool) :=
  format && language && (!cannotRead || (oral && (!feasible || preferred)))
--@ 7621 7629 7641 | 急性医院许可及实际专用床位均须严格过半；转出两日内公平低障碍筛查并记录专业判断；替代格式语言及不能阅读者口头说明 | 其余认证满足，床位限所列种类，排除特殊机构，筛查以合格医院转介为条件；口头说明取可行提供偏好语种的明确子域
theorem initialAccess :
    acuteScreen 100 50 50 2 true true true = (false,true) ∧ acuteScreen 100 52 50 2 true true true = (false,true) ∧
    acuteScreen 100 52 51 2 true true true = (true,true) ∧ acuteScreen 100 52 51 3 true true true = (true,false) ∧
    acuteScreen 100 52 51 2 false true true = (true,false) ∧ writtenAccess true true true false true true = false ∧
    writtenAccess true true true true true false = false ∧ writtenAccess true true true true true true = true ∧
    writtenAccess false true true true true true = false := by decide

def respiteSite (minimum : Nat) (clinical line supervisor : Bool) :=
  decide (2 ≤ minimum) && (clinical || line) && supervisor
def protectedFile (necessary member guardian law complete : Bool) :=
  law && complete && (!necessary || member || guardian)
--@ 7630 7631 7632 | 喘息每址全天两人下限，临床人员离场须值班线或支援及合格督导；完整记录且依法需披露授权时本人或法定监护人文件 | minimum为每地点任一时段最小值，督导为持证硕士以上且训练经验合格，非紧急支持；不把授权充分化
theorem eachSite :
    respiteSite 1 true true true = false ∧ respiteSite 2 false true true = true ∧
    respiteSite 2 false false true = false ∧ respiteSite 2 true false false = false ∧
    protectedFile true false true true true = true ∧ protectedFile true false false true true = false ∧
    protectedFile false false false true false = false := by decide

def paidHold (first back today prior : Nat) (declines nonInstitution vacant : Bool) :=
  decide (first ≤ today ∧ today < back ∧ prior + (today - first) < 15) && !declines && !nonInstitution && vacant
def returnPath (days : Nat) (ready eligible left need discharged requests space : Bool) :=
  (decide (days ≤ 15) && ready && eligible && left && need,
   decide (15 < days) && discharged && requests && left && space)
--@ 7633 7634 7635 7636 | 医疗离开当天起、返回日不计，院际转移不重启；十五日内通知且仍适格须接回，超限出组后余期有容量才入另一路酌收 | 单次全程，原地点仍需服务且通知留床手续齐备，prior为同服务期间既用日；.415(C)节录仅用于酌收，A/B例外据PDF物理页22
theorem leave :
    paidHold 1 1 1 0 false false true = false ∧ paidHold 1 16 15 0 false false true = true ∧
    paidHold 1 16 16 0 false false true = false ∧ paidHold 1 18 16 0 false false true = false ∧
    paidHold 1 18 15 1 false false true = false ∧ paidHold 1 3 1 0 true false true = false ∧
    paidHold 1 3 1 0 false false false = false ∧ returnPath 15 true true true true false true true = (true,false) ∧
    returnPath 16 true true true true true true true = (false,true) ∧
    returnPath 16 true true true true true true false = (false,false) := by decide

--@ 7634 7635 | 若误把院间转移日当新起点，额外保床日恰是原第16日起且仍在转院后前15日、已转院且未返回的日期 | 首次离开无前耗用，连续医疗假，保床无其他排除；仅模拟错误程序
theorem transferCut (first change back day : Nat) (h : first ≤ change) :
    (paidHold change back day 0 false false true = true ∧ paidHold first back day 0 false false true = false ↔
      change ≤ day ∧ day < back ∧ first + 15 ≤ day ∧ day < change + 15) := by
  simp [paidHold]
  omega

def planned (prev hours : Nat) (requested plan sameRoom records : Bool) :=
  requested && plan && sameRoom && records && decide (24 ≤ hours ∧ 24 * prev + hours ≤ 192)
def unplanned (hours : Nat) (afterOvernights : Bool) := (min (hours / 24) 2, afterOvernights)
--@ 7637 7638 7639 | 书面政策须覆盖两类非医疗假；计划假按连续24小时日且合计八日，未计划付两日与连两夜后次日可出组分开 | 计划仅整日或短于一日样本，prev同期间已用日，事先请求、医疗安排、原床房不另住及记录，未计划只取一段连续离开
theorem nonMedical :
    planned 0 23 true true true true = false ∧ planned 7 24 true true true true = true ∧
    planned 7 48 true true true true = false ∧ planned 7 24 false true true true = false ∧
    planned 7 24 true true false true = false ∧ unplanned 36 true = (1,true) ∧ unplanned 72 true = (2,true) ∧
    (fun (medical plannedPolicy unexpected : Bool) => medical && plannedPolicy && unexpected) true true false = false := by decide

def siteResponses (defect demanded : Bool) :=
  (defect,defect,defect && demanded)
def respiteQI (data visit annual feedback : Bool) := data && visit && annual && feedback
def sanctions (found violation process : Bool) := found && violation && process
--@ 7626 7628 7640 7651 7691 | 喘息和CSP突检发现缺陷均启动改进计划，PACT另需要求；喘息年度QI和受查独立，提交计划不当然免行政措施 | 三项目现场检查，输出为提交义务；假设机关已确认现场违规且.450程序允许的处分权，不推必处罚，feedback含患者调查
theorem plansOnInspection :
    siteResponses true false = (true,true,false) ∧ siteResponses true true = (true,true,true) ∧
    siteResponses false false = (false,false,false) ∧ sitePlan true false true true true = false ∧
    respiteQI true true false true = false ∧ respiteQI true true true false = false ∧
    respiteQI true true true true = true ∧ sanctions true true true = true ∧ sanctions true true false = false := by decide

def priced (code : Nat) (allowed : Bool) := if allowed then some code else none
def cspTravel (community engagement direct : Bool) := community && (engagement || direct)
def serviceRate (project : Nat) (qualified travel : Bool) :=
  if project = 0 then priced 321 (qualified && !travel)
  else if project = 1 then priced 362 qualified else priced 430 (qualified && !travel)
--@ 7627 7642 7650 7659 7689 7690 | 喘息交通成本与PACT外展路时不能走各服务费表，CSP社区行程因接洽或直接服务可入362但非代付交通费 | project为喘息、CSP、PACT三选，travel在喘息仅取交通开支，在另两项仅取员工路时；CSP qualified由行程条件计算；fee号仅路由
theorem travelRates :
    serviceRate 0 true true = none ∧ serviceRate 0 true false = some 321 ∧
    serviceRate 1 (cspTravel true false true) true = some 362 ∧
    serviceRate 1 (cspTravel true true false) true = some 362 ∧
    serviceRate 1 (cspTravel false true true) true = none ∧
    serviceRate 2 true true = none ∧ serviceRate 2 true false = some 430 := by decide

def transitionCare (inpatient custody support necessary : Bool) :=
  (!custody && (!inpatient || support), !inpatient || (support && necessary))
--@ 7659 7700 | 住院内CSP转衔支持例外仍遇羁押排除，PACT在院服务限必要出院计划或协调 | 急性住院，support为同一回归社区出院计划；PACT只查.419(A)服务范围，不推羁押者付款；不含房租
theorem planning :
    transitionCare true false true true = (true,true) ∧ transitionCare true true true true = (false,true) ∧
    transitionCare true false false true = (false,false) ∧ transitionCare true false true false = (true,false) := by decide

def incident (serious eventHoliday nextBusiness : Bool) (hours : Nat) :=
  !serious || (if eventHoliday then nextBusiness else decide (hours ≤ 24))
--@ 7644 7648 7683 7687 | CSP和PACT实际或潜在重大危害按发生在休假日切换时钟；误按发现日的程序与发生日口径不同当且仅当两天类别及两时钟真假均不同 | 假日含周末，取事故发生即知或可在下一营业日报送的情形；假日按特别句，排除提前报争议
theorem discoveryVsEvent (event discovery next : Bool) (hours : Nat) :
    (incident true event next hours ≠ incident true discovery next hours ↔
    event ≠ discovery ∧ next ≠ decide (hours ≤ 24)) ∧
    incident true false true 25 = false ∧ incident true true true 25 = true ∧ incident false false false 50 = true := by
  cases event <;> cases discovery <;> cases next <;> simp [incident]

def cspSupervision (assigned licensedMaster psychologist trained reviewed recorded available : Bool) :=
  assigned && (licensedMaster || psychologist) && trained && reviewed && recorded && available
def cspRefer (policy authorization retained forwarded : Bool) :=
  policy && authorization && retained && forwarded
--@ 7653 7654 7656 7657 7658 | CSP逐人主责、持证硕士行为临床师或持证心理师的训练及监督记录可调取；转介书面政策不代替书面授权留原送副 | 训练经验含服务对象领域，固定正式定期监督及审查个案和通则；转介属必要保密共享且政策含持续协调
theorem cspContinuity :
    cspSupervision true false true true true true true = true ∧
    cspSupervision true true false false true true true = false ∧
    cspSupervision false true true true true true true = false ∧
    cspSupervision true true true true true false true = false ∧
    cspSupervision true true true true true true false = false ∧
    cspRefer true true true false = false ∧ cspRefer true false true true = false ∧
    cspRefer false true true true = false ∧ cspRefer true true true true = true := by decide

def cspHours (weekly : Nat) (courtProgram courtClosed adjusted ordinary closedCall : Bool) :=
  decide (40 ≤ weekly) && (if courtProgram then courtClosed || adjusted else ordinary && closedCall)
def pactHours (weekday holiday : Nat) (continuous assigned afterSafety knowledge : Bool) :=
  decide (12 ≤ weekday ∧ 8 ≤ holiday) && continuous && assigned && afterSafety && knowledge
--@ 7655 7696 | CSP普通开放及值班与住房法庭TPP例外，PACT周内12周末8且全天响应、班内危机含原队员班后须安全方案与了解需求 | CSP保留.413(A)州内至少一址40小时并看当前时点可及；PACT按非节假工作日与周末最低时数，安全适宜媒介
theorem aroundClock :
    cspHours 40 false true false true false = false ∧ cspHours 40 true true false false false = true ∧
    cspHours 39 true true true true true = false ∧ pactHours 12 8 true true true true = true ∧
    pactHours 11 8 true true true true = false ∧ pactHours 12 7 true true true true = false ∧
    pactHours 12 8 true false true true = false ∧ pactHours 12 8 true true false true = false := by decide

def pactPayment (mass dmh ownSite pid member clinical billing : Bool) :=
  mass && dmh && ownSite && pid && member && clinical && billing
--@ 7682 7684 7685 7686 | PACT州内DMH认证、当日有效PIDSL及独立网点入网不由同所有人移转；另核会员类型、临床标准与.450 | 持证社区地址及普通非管理医疗，pid含当日计费参与，非EAEDC，只给必要条件
theorem newProvider :
    pactPayment true true true true true true true = true ∧
    pactPayment true true false true true true true = false ∧
    pactPayment true false true true true true true = false ∧
    pactPayment true true true true true false true = false ∧
    pactPayment true true true true true true false = false := by decide

def pactReview (numbered : Bool) (md leadership sanction citation : Nat) (records notice hrs : Bool) :=
  let report := decide (md ≤ 930 ∧ leadership ≤ 30 ∧ sanction ≤ 10 ∧ citation ≤ 15)
  notice && hrs && !(if numbered then records else report)
--@ 7687 7688 7697 | PACT九月底年报及30/10/15日三时钟，.407(A)报告要求指向记录条.416，与按.406报告名查找在记录齐全年报逾期时分叉 | 仅报告分支查找，MMDD合法且当年，领导变更、获悉人员制裁、机构引证均发生；合理通知运营期间，不判制裁效力
theorem reportRoutes :
    pactReview true 1001 30 10 15 true true true = false ∧ pactReview false 1001 30 10 15 true true true = true ∧
    pactReview false 930 30 10 15 false true true = false ∧ pactReview true 930 30 10 15 false true true = true ∧
    pactReview false 930 31 10 15 true true true = true ∧ pactReview false 930 30 11 15 true true true = true ∧
    pactReview false 930 30 10 16 true true true = true ∧ pactReview false 930 30 10 16 true false true = false := by decide

def director (years management : Nat) (licensed psychiatrist : Bool) :=
  (licensed || psychiatrist) && decide (2 ≤ years ∧ 1 ≤ management)
def supervision (chief teamDoctor retains : Bool) :=
  (chief || teamDoctor, chief && retains)
--@ 7693 7694 7699 | PACT主任两年治疗含一年管理及资格二选一；精神科医师单独监督可满足.412主任职责例外，不自动满足.413主任临床监督与.418留档字面合取 | 合格证及直接经验限列举领域，比较同一普通队员的两款，不裁定临床与一般监督同义，也不宣称现实冲突
theorem supervisionSplit :
    director 2 1 false true = true ∧ director 2 0 true false = false ∧ director 1 1 true true = false ∧
    supervision false true true = (true,false) ∧ supervision true false false = (true,false) ∧
    supervision true false true = (true,true) := by decide

def exam (months : Nat) (hasDoctor advised assists declines documented reason records policy : Bool) :=
  let recent := decide (months ≤ 12)
  (policy && (recent || advised) && (hasDoctor || assists) && (!declines || (documented && reason)),
   (recent && records) || (declines && documented && reason))
--@ 7695 7697 7698 | PACT多学科入组政策、十二月内无体检须建议、无医生须协助；拒检记偏好与已述理由可满足体检记录分支 | months向前回溯，reason为所述理由无遗漏，records仅指近期体检报告；不推其他付款门槛
theorem decliningExam :
    exam 13 false true true true true true false true = (true,true) ∧
    exam 13 false true false true true true false true = (false,true) ∧
    exam 13 true false true true true false false true = (false,false) ∧
    exam 12 true false false false false false true true = (true,true) ∧
    exam 12 true false false false false false true false = (false,true) := by decide

def doulaPath (age clients providers : Nat) (training formal approved active billing : Bool) :=
  decide (18 ≤ age) && training && (formal || decide (3 ≤ clients ∧ 2 ≤ providers)) && approved && active && billing
--@ 7671 7674 | 州内陪产员年龄与机关培训不可由经验取代，经验须过去五年三位不同既往客户与两位不同持证观察者推荐并经批准 | 计数只含合模板，formal含认证或培训证明与声明，active为服务日参与；保留.450；不含州外
theorem doulaExperience (age clients providers : Nat) :
    (doulaPath age clients providers true false true true true = true ↔
      18 ≤ age ∧ 3 ≤ clients ∧ 2 ≤ providers) ∧
    doulaPath 18 2 4 true false true true true = false ∧ doulaPath 18 0 0 true true true true true = true ∧
    doulaPath 18 3 2 false false true true true = false ∧ doulaPath 18 3 2 true false true true false = false := by
  simp [doulaPath]

def adoption (months : Nat) (recommended direct necessary : Bool) :=
  decide (months < 12) && recommended && direct && necessary
def visitHours (hours : Nat) (prior qualified : Bool) :=
  qualified && (decide (hours ≤ 8) || prior)
def extraEPSDT (qualified medicallyNeeded prior : Bool) := qualified && medicallyNeeded && prior
--@ 7672 7675 7676 7677 7679 7680 | 收养婴儿未满一岁、授权范围内专业推荐及直接服务；同人同围产期访视8小时免授权，超出含EPSDT路径仍要事先授权，不消除其他限制 | 101 CMR 319费表另算，单人非交通，当日适格，正整时，排分娩次数问题；EPSDT资格外给，不表示所有8小时内服务要授权
theorem visitLimit (h : Nat) (qualified prior : Bool) :
    (visitHours h true qualified = true ∧ visitHours h false qualified = false ↔
      qualified = true ∧ 8 < h) ∧
    adoption 11 true true true = true ∧ adoption 12 true true true = false ∧
    adoption 0 false true true = false ∧ visitHours 8 false true = true ∧
    visitHours 9 prior false = false ∧ extraEPSDT true true false = false ∧ extraEPSDT true true true = true := by
  cases qualified <;> simp [adoption,visitHours,extraEPSDT]

def hearing (denied modified written : Bool) (days : Nat) := (denied || modified) && written && decide (days ≤ 30)
def doulaFile (years : Nat) (signed releaseToOther authorizedAgency consent : Bool) :=
  decide (6 ≤ years) && signed && (!releaseToOther || authorizedAgency || consent)
--@ 7680 7681 | 陪产事前授权修改也可在收到后30日内书面申请听证；有签名的访视记录最少六年，向MassHealth授权用途披露免会员签署 | 修改和拒绝两类通知均有理由，截止日为营业日，不替代610送达规则；签名指陪产员，排其他更长保留期
theorem doulaHearing :
    hearing false true true 30 = true ∧ hearing true false true 31 = false ∧ hearing true false false 2 = false ∧
    doulaFile 6 true true true false = true ∧ doulaFile 6 true true false false = false ∧
    doulaFile 5 true true true true = false ∧ doulaFile 6 false true true true = false := by decide

def psychGate (psych billing eligible enrolled medicare license specialty : Bool) :=
  billing && eligible && enrolled && medicare && license && (!psych || specialty)
--@ 6821 6823 6824 7660 7662 7663 | 心理师与独立行为临床师在州内均核通用规范、可覆盖会员、当日参加、Medicare资格和各自执照，心理师另有限定专业 | 后者取列明三类持证者，specialty只指心理师专长，非EAEDC，专门计划限制另审
theorem clinicalProviders (psych : Bool) :
    psychGate psych true true true true true false = !psych ∧
    psychGate psych true true true false true true = false ∧
    psychGate psych true false true true true true = false ∧
    psychGate psych false true true true true true = false ∧
    psychGate psych true true true true true true = true := by cases psych <;> decide

def familyConsult (minutes : Nat) (scheduled guardian childTreated nonclient personal : Bool) :=
  decide (30 ≤ minutes) && scheduled && guardian && childTreated && nonclient && personal
--@ 6822 6825 7661 7664 | 两职业家庭咨询均属本人服务，预约家长或监护人且儿童正在治疗，家长非客户并满半小时 | 单一寄养家长也是列举对象；另固定其非适格会员、咨询是治疗必要组成以符合.411.414(H)，不含家庭治疗
theorem consultDefinition :
    familyConsult 30 true true true true true = true ∧ familyConsult 29 true true true true true = false ∧
    familyConsult 30 true true true false true = false ∧ familyConsult 30 true true true true false = false ∧
    familyConsult 30 true true false true true = false := by decide

def clinicianDenied (experimental facilityApproved nonmedical paidByFacility government billsUninsured : Bool) :=
  experimental || ((facilityApproved || nonmedical) && paidByFacility) || government || !billsUninsured
--@ 6826 6827 7665 7666 | 两职业研究实验单独排除，机构已付还要求属核准或非医疗主业之一，县等给付或可比未投保者惯例不收费亦各排除 | 同一服务，government为州县市已付或将付，不把机构费率是否包含该服务当作条件；只列本组排除项
theorem dualPay (approved nonmedical paid : Bool) :
    (clinicianDenied false approved nonmedical paid false true = true ↔
      (approved = true ∨ nonmedical = true) ∧ paid = true) ∧
    clinicianDenied true false false false false true = true ∧
    clinicianDenied false false false false true true = true ∧
    clinicianDenied false false false false false false = true := by
  simp [clinicianDenied]

def testOrder (qualified physician center eaedc : Bool) :=
  qualified && (!eaedc || physician || center)
def techGate (qualified ordered direct evaluated report forwarded noCharge : Bool) :=
  qualified && ordered && direct && evaluated && report && forwarded && noCharge
--@ 6830 6831 6828 7700 | PACT心理测评引入411条件；EAEDC目的下独立非医师且不在社区中心的通常合格下单者不足，必须亲评并免费送综合报告，评分解释报告已包干 | 例取独立心理师和中心心理师，避开非中心医师的句法歧义，均负责提供服务；direct含本人互动施测评分，排技师例外
theorem pactTesting :
    testOrder true false false false = true ∧ testOrder true false false true = false ∧
    testOrder true false true true = true ∧ testOrder false false true true = false ∧
    techGate true true true true true true false = false ∧ techGate true true true false true true true = false ∧
    techGate true true true true true true true = true := by decide

def examRecord (months years extended : Nat) (declineFile examReport complete : Bool) :=
  (declineFile || (examReport && decide (months ≤ 6))) && complete && decide (max 6 extended ≤ years)
--@ 6832 7669 7697 | 心理治疗与独立行为临床记录体检六个月，PACT十二个月；有报告无拒检且保留与记录合规时差异精确为7到12月 | completed为各自其余记录；体检向前整月，extended为其他法更长期限，保留从服务日，非心理测评
theorem clinicalRecords (months : Nat) :
    ((exam months true true true false false false true true).2 = true ∧
      examRecord months 6 6 false true true = false ↔ 7 ≤ months ∧ months ≤ 12) ∧
    examRecord 13 6 6 true false true = true ∧ examRecord 1 6 7 false true true = false := by
  simp [exam,examRecord]
  omega

def clinicalLimit (qualified necessity withinLimit child authorization : Bool) :=
  qualified && necessity && (withinLimit || (child && authorization))
def rate329 (qualified : Bool) (allowed charge : Nat) := if qualified then min charge allowed else 0
--@ 6828 6829 7667 7668 | 两职业特别EPSDT路径突破服务数量限制需医学必要且预授权，仍按329最高费约束诊疗完整成本 | child为.450.140适格，固定其他门槛通过；仅算同一次的收费与最高费较低上界，0指不走本路径
theorem rateCeiling (fee charge : Nat) :
    rate329 (clinicalLimit true true false true true) fee charge ≤ fee ∧
    rate329 (clinicalLimit true true false true false) fee charge = 0 ∧
    clinicalLimit true false false true true = false := by
  simp [rate329,clinicalLimit]
  omega

/- Medical leave. The elapsed leave day is one-based, not the date of return.
   A physical reservation and a bill are separate observables. -/
def jointScope (actual day : Nat) (medicareLevel dphHospital : Bool) :=
  medicareLevel && dphHospital && decide (0 < day ∧ day ≤ actual ∧ actual ≤ 10)
def hospitalLimit (chronic : Bool) : Nat := if chronic then 10 else 20
def prohibitBed (chronic : Bool) (estimate : Nat) := decide (hospitalLimit chronic < estimate)
def requireOriginal (early : Bool) (estimate : Nat) := early || decide (estimate ≤ 20)
def hospitalStep (chronic form call chart : Bool) (workday : Nat) :=
  (!chronic || form) && call && chart && decide (workday ≤ 2)
def literalOK (chronic early : Bool) (estimate : Nat) (held filed : Bool) :=
  (!prohibitBed chronic estimate || !held) && (!requireOriginal early estimate || held) &&
    (decide (estimate ≤ 20) || !filed)
def literalModel (chronic early : Bool) (estimate : Nat) :=
  ∃ held filed, literalOK chronic early estimate held filed = true

--@ 6873 6893 7286 7303 7558 7577 | 两种住院的医疗假定义都含实际至多十日；同为实住八日、周一报告、第三天预估仍十一日，慢病院按字面禁留、护理院须留，急性院不走禁留 | 固定DPH持证、Medicare医院级、预计与实际区分，表与电话记录完备；仅测试.425(B)(3)或.424(B)(4)的即时禁令、.426(A)留床及禁报三项，非整法结论
theorem wardExample :
    jointScope 8 3 true true = true ∧ jointScope 11 3 true true = false ∧
    hospitalStep true true true true 1 = true ∧ hospitalStep true false true true 1 = false ∧
    hospitalStep false false true true 2 = true ∧ hospitalStep false false true true 3 = false ∧
    literalOK true false 11 true false = false ∧ literalOK true false 11 false false = false ∧
    literalOK false false 11 true false = true ∧ literalOK false true 21 true false = false ∧
    literalOK false true 21 false false = false ∧ literalOK false false 21 false false = true := by decide

--@ 6893 7303 7577 | 在共同适用域内三项约束无共同动作，当且仅当慢病或康复院预估11至20日，或任一院预估超过20日且尚在初始自动留床时段 | 已通知，固定实际1至10日在院、原床空置可用，early截止第二工作日营业结束；同一床，禁留任一床当然及原床，未含其他肯定性留床义务
theorem bedCut (chronic early : Bool) (estimate : Nat) :
    ¬literalModel chronic early estimate ↔
      (chronic = true ∧ 11 ≤ estimate ∧ estimate ≤ 20) ∨ (20 < estimate ∧ early = true) := by
  cases chronic <;> cases early <;> simp [literalModel,literalOK,prohibitBed,hospitalLimit,requireOriginal,
    Bool.exists_bool] <;> omega

def phasedOK (chronic early : Bool) (estimate : Nat) (held filed : Bool) :=
  (early || !prohibitBed chronic estimate || !held) && (!requireOriginal early estimate || held) &&
    (decide (estimate ≤ 20) || !filed)
--@ 6893 7303 7577 | 若禁令解释为只及初始两工作日后，急性院矛盾消失，慢病院仍在其后11至20日预估区间无解 | early指自动留床期，报账自超20日通知日起即禁，未把通知自动当作终止实际保留
theorem temporalRepair (chronic early : Bool) (estimate : Nat) :
    (¬∃ held filed, phasedOK chronic early estimate held filed = true) ↔
      chronic = true ∧ early = false ∧ 11 ≤ estimate ∧ estimate ≤ 20 := by
  cases chronic <;> cases early <;> simp [phasedOK,prohibitBed,hospitalLimit,requireOriginal,
    Bool.exists_bool] <;> omega

def paymentRead (chronic early : Bool) (estimate : Nat) (held filed : Bool) :=
  (!requireOriginal early estimate || held) && (!filed || (held && !prohibitBed chronic estimate && decide (estimate ≤ 20)))
--@ 6893 7303 7577 | 若假设只限制报账，全部输入可保床不申报；这仍不能自动调和两类医院的报账边界 | 反事实解释测试，满足的是留床及账务三项，没有把must not reserve改判为正式账务规则
theorem accountingOnly (chronic early : Bool) (estimate : Nat) :
    paymentRead chronic early estimate true false = true ∧
    paymentRead true false 11 true true = false ∧ paymentRead false false 11 true true = true := by
  simp [paymentRead,prohibitBed,hospitalLimit]

def equalBill (estimate : Nat) :=
  paymentRead true false estimate true true = paymentRead false false estimate true true
--@ 6893 7303 7577 33004 | 其他条件完全相同且均为短期医疗离院，按两院各自预估线作报账上限会恰在11至20日破坏§14A同等性；候选域不含该段才全不变 | 以可申报作为比较报销的必要入口，非真实给付；§14A未指定天数，不能仅据平等得出统一10或20
theorem equalHospitalClass (domain : Nat → Prop) :
    (∀ estimate, domain estimate → equalBill estimate) ↔
    ¬∃ estimate, domain estimate ∧ 11 ≤ estimate ∧ estimate ≤ 20 := by
  have boundary (e : Nat) : equalBill e ↔ e ≤ 10 ∨ 20 < e := by
    simp [equalBill,paymentRead,prohibitBed,hospitalLimit]
    rw [Bool.eq_iff_iff]
    simp
    omega
  constructor
  · rintro h ⟨e,he,hlo,hhi⟩
    have := (boundary e).mp (h e he)
    omega
  · intro h e member
    apply (boundary e).mpr
    by_cases l : e ≤ 10
    · exact .inl l
    · right
      apply Nat.lt_of_not_ge
      intro upper
      exact h ⟨e,member,by omega,upper⟩

def sameDay (outpatient inpatient laterOther : Bool) :=
  (outpatient && (!inpatient || laterOther), inpatient)
def simpleBar (outpatient inpatient : Bool) := (outpatient && !inpatient,inpatient)
--@ 6775 7273 | 急性与精神科门诊同日住院禁付，先门诊后在另一院住院有特别双付分支；把一般禁令置前遗漏恰为两服务实际发生且符该顺序 | 麻州合规成人，当日不出院，另一院直接收住而非经原院急诊入院，laterOther含异院与时序；特款优先为解释选择
theorem priorVisit (outpatient inpatient laterOther : Bool) :
    (sameDay outpatient inpatient laterOther ≠ simpleBar outpatient inpatient ↔
      outpatient = true ∧ inpatient = true ∧ laterOther = true) := by
  cases outpatient <;> cases inpatient <;> cases laterOther <;> decide

def reachable (priority first second : Bool) :=
  ∃ a b, (if priority then sameDay a b true else simpleBar a b) = (first,second)
--@ 6775 7273 | 在两家机构可各自提供或不提供服务、同时发生必为异院合格先后序的域，硬禁与例外优先的每家可付款真假集合相同，联合恰差双付 | 状态为两家机构、各一服务，关心是否有该笔给付；候选中可无该服务，非固定事实下可自由选择，非真实历史修法
theorem hospitalPairs (a b : Bool) :
    ((∃ k, reachable true a k) ↔ ∃ k, reachable false a k) ∧
    ((∃ k, reachable true k b) ↔ ∃ k, reachable false k b) ∧
    (reachable true a b ∧ ¬reachable false a b ↔ a = true ∧ b = true) := by
  cases a <;> cases b <;> simp [reachable,sameDay,simpleBar,Bool.exists_bool]

def chapter (managed verified coverage billing : Bool) := (!managed,verified && coverage && billing && !managed)
def psychHospital (inpatient participates dmh contract medicare accreditation : Bool) :=
  participates && dmh && contract && medicare && (!inpatient || accreditation)
--@ 7075 7077 7078 7079 7267 7269 7270 7271 | 精神科住院门诊每日查管理医疗参加，转入后两章均排；两章均查会员类型、通用规范及州内私院服务日资格，住院另列联合委员会认证 | contract各指入网付款方法或参加条件，专业质量必要性另足，仅查明列条件，非管理医疗拒付、非EAEDC
theorem psychSites :
    chapter false true true true = (true,true) ∧ chapter true true true true = (false,false) ∧
    chapter false false true true = (true,false) ∧ chapter false true false true = (true,false) ∧
    chapter false true true false = (true,false) ∧ psychHospital true true true true true false = false ∧
    psychHospital false true true true true false = true ∧ psychHospital true true true true true true = true ∧
    psychHospital false false true true true true = false := by decide

def roomBoard (leaves died enteredToday privateRoom medical : Bool) :=
  (!(leaves || died) || enteredToday) && (!privateRoom || medical)
def privateRate (inState admin : Bool) (contract average dailyAdmin : Nat) :=
  if inState then contract else if admin then dailyAdmin else average
def borderGate (emergency border nearer prior : Bool) (miles : Nat) :=
  emergency || (border && nearer) || (prior && decide (50 < miles))
--@ 7076 7082 7083 7084 7273 | 死亡算出院，同日入院免房膳排除，单间仍须必要；私院州内合同州外日均或行政日，州外住院仍核.450.109；精神科门诊另有50英里授权路径 | 按日而非小时，州外住院例有适格提供者，门诊临界例普通非边境会员；另测所列边境社区且更近
theorem borderAndRoom :
    roomBoard false true false false false = false ∧ roomBoard false true true false false = true ∧
    roomBoard true false true true false = false ∧ roomBoard true false true true true = true ∧
    privateRate true false 100 90 40 = 100 ∧ privateRate false false 100 90 40 = 90 ∧
    privateRate false true 100 90 40 = 40 ∧ (fun (ok : Bool) => if ok then privateRate false true 100 90 40 else 0) false = 0 ∧
    borderGate false false false true 50 = false ∧ borderGate false false false true 51 = true ∧
    borderGate false true true false 12 = true ∧ borderGate true false false false 55 = true := by decide

def necessity (dsm cleared acute danger improves prevents : Bool) :=
  dsm && cleared && acute && danger && (improves || prevents)
def continuedStay (age reviewDay : Nat) (criteria severeReaction stabilizing : Bool) :=
  if age < 21 then criteria && decide (reviewDay < 30) else criteria || severeReaction || stabilizing
def youthScreen (team court : Bool) := team || court
--@ 7081 7084 7090 | 21岁起入院必要性可取防退化；续院即使不再满足原标准可因严重药物反应或需稳定；未满21预筛或法定法院令且续院审查须早于第30日 | dsm含须且能响应干预，其他初始条件齐，年龄不跨界，成人排持续或新发问题，青年初次复核，团队续审与入院预筛分列
theorem inpatientStages :
    necessity true true true true false true = true ∧ necessity true true true false true true = false ∧
    continuedStay 21 30 false true false = true ∧ continuedStay 21 30 false false true = true ∧
    continuedStay 20 29 false true true = false ∧ continuedStay 20 29 true false false = true ∧
    continuedStay 20 30 true false false = false ∧ youthScreen false true = true ∧ youthScreen false false = false := by decide

def treatment (age calendar stay reviewDay : Nat) (managerInvolved written : Bool) :=
  (decide (21 ≤ age) || managerInvolved) && written &&
  decide (calendar ≤ 3 ∧ reviewDay = min stay 7)
def dischargePlan (hours working : Nat) (expected department : Bool) :=
  department && decide (hours ≤ 24) && (!expected || decide (working ≤ 3))
def privacy (permission staffTold : Bool) := permission && staffTold
--@ 7089 7091 7094 7095 | 有指定个案经理的未满21住院者治疗计划协作三日历日、短住出院即复核，出院筛查24小时与三工作日启动另算，跨机构披露须签名及告知涉密工作人员 | 预计需后续服务，第一轮治疗复核，书面计划留档，privacy仅比较两必要条件，排越章附加文本
theorem planningClocks :
    treatment 20 3 6 6 true true = true ∧ treatment 20 3 6 7 true true = false ∧
    treatment 20 3 8 7 false true = false ∧ treatment 21 4 8 7 false true = false ∧
    dischargePlan 24 3 true true = true ∧ dischargePlan 25 2 true true = false ∧
    dischargePlan 24 4 true true = false ∧ privacy false true = false ∧ privacy true false = false ∧
    privacy true true = true := by decide

def cans (psych trainedCurrent reports : Bool) (psychResident pmhnp : Bool) :=
  (psychResident || (psych && pmhnp)) && trainedCurrent && reports
def outCans (age gap : Nat) (initial qualified reported : Bool) :=
  decide (21 ≤ age) || (initial && qualified && reported && decide (gap ≤ 90))
--@ 6891 6892 7086 7087 7268 7280 7284 | 两种住院CANS均双年认证逐次上报，住院医共通，精神院明确列PMHNP-BC；精神科门诊未满21初评治疗前完成且90日内更新并报告 | 仅比较精神科住院医与不另具有专科护士身份的PMHNP-BC明列资格；门诊按持续治疗且实际评估，21岁排除只是年龄入口
theorem youthReport :
    cans true true true false true = true ∧ cans false true true false true = false ∧
    cans false true true true false = true ∧ cans false false true true false = false ∧
    cans true true false true false = false ∧ outCans 20 90 true true true = true ∧
    outCans 20 91 true true true = false ∧ outCans 20 90 true true false = false ∧ outCans 21 91 false false false = true := by decide

def outage (length age : Nat) (regular extraordinary exhausted : Bool) :=
  regular && (decide (length ≤ 30) || (decide (age < 21 ∨ 65 ≤ age) && extraordinary && exhausted))
def refusal (available delay determined family informed neglect : Bool) :=
  (available && delay) || (determined && (family || (informed && neglect)))
--@ 7076 7092 7093 6887 | 精神私院准备出院且无安置时行政日30天以上酌付另需低于21或至少65且穷尽并证明特殊困难；精神与急性共同拒绝安置排除含告知院方门槛 | length第几日，regular含经常努力及文档，独立测试后续合适安置已出现，determined含合理距离；医院过失分支亦含医师
theorem longWait (age : Nat) :
    (outage 31 age true true true = true ↔ age < 21 ∨ 65 ≤ age) ∧
    outage 30 60 true false false = true ∧ outage 31 65 true true false = false ∧
    outage 31 20 false true true = false ∧ refusal true true false false false false = true ∧
    refusal true false true false false true = false ∧ refusal true false true false true true = true ∧
    refusal true false true true false false = true := by
  simp [outage,refusal]

def inpatientBenefit (medical epsdt authorized : Bool) :=
  (medical && epsdt, medical && epsdt && authorized)
--@ 7085 7277 6883 | 精神住院EPSDT本条写医疗必要与资格，精神门诊与急性住院突破限制的明文路径另列事先授权 | 第一输出只查.425.411文字，不推可免其他授权；后两条同一子条件并列对读
theorem priorConditions (medical epsdt authorized : Bool) :
    ((inpatientBenefit medical epsdt authorized).1 ≠ (inpatientBenefit medical epsdt authorized).2 ↔
      medical = true ∧ epsdt = true ∧ authorized = false) := by
  cases medical <;> cases epsdt <;> cases authorized <;> decide

def ageRoute (age day : Nat) (exception : Bool) :=
  if age < 21 then decide (day ≤ 30) || exception else decide (45 < day) && exception
def universalBar (age day : Nat) (exception : Bool) :=
  ageRoute age day exception && decide (45 < day)
--@ 7291 7296 | 若机械把前45行政日排除套到所有年龄而未按未满21岁专款分流，会拦住首30日及有特殊困难且穷尽时的第31至45日 | day为同一住院或转换后续住正序行政日，后段为酌付入口，机关公告92与93支持年龄分流；无其他排除，非实际拒付
theorem youthfulGap (age day : Nat) (exception : Bool) (pos : 0 < day) :
    (ageRoute age day exception = true ∧ universalBar age day exception = false ↔
      age < 21 ∧ 1 ≤ day ∧ (day ≤ 30 ∨ (31 ≤ day ∧ day ≤ 45 ∧ exception = true))) := by
  by_cases young : age < 21 <;> cases exception <;> simp [ageRoute,universalBar,young] <;> omega

def pause92 (date : Nat) := decide (20210101 ≤ date ∧ date ≤ 20210331)
def pause93 (date : Nat) := decide (20210331 ≤ date ∧ date ≤ 20210630)
def adultScreen (extension : Bool) (date day : Nat) (base : Bool) :=
  base && (decide (45 < day) || pause92 date || (extension && pause93 date))
--@ 7291 7296 | 2021年公告93相对92新增通过前45日门槛的恰为4月1日至6月30日的合格成年人在窗口内服务，3月31日两公告日期重合无增量 | 仅.407(G)执行暂停比较，合法服务日YYYYMMDD，年龄至少21，base含.412后段和.413所需事实，其他政策冻结，非新增实际付款
theorem extensionCut (date day : Nat) (base : Bool) :
    (adultScreen true date day base ≠ adultScreen false date day base ↔
      base = true ∧ day ≤ 45 ∧ 20210331 < date ∧ date ≤ 20210630) := by
  cases base
  · simp [adultScreen]
  · rw [ne_eq,Bool.eq_iff_iff]
    simp [adultScreen,pause92,pause93]
    omega

--@ 7291 7296 | 特定成年服务集逐笔完全不受93延展影响当且仅当不存在旧窗结束后新窗内尚处前45日的其他合格记录 | 已限其他必要条件全足，固定年龄及同一入院或转换，未建模年龄转换或其他公告
theorem unchangedBy93 (eligibleSet : Nat → Nat → Prop) :
    (∀ date day, eligibleSet date day → adultScreen true date day true = adultScreen false date day true) ↔
    ¬∃ date day, eligibleSet date day ∧ day ≤ 45 ∧ 20210331 < date ∧ date ≤ 20210630 := by
  constructor
  · rintro h ⟨date,day,member,h1,h2,h3⟩
    exact (extensionCut date day true).mpr ⟨rfl,h1,h2,h3⟩ (h date day member)
  · intro h date day member
    apply Classical.byContradiction
    intro differs
    exact h ⟨date,day,member,((extensionCut date day true).mp differs).2⟩

def adultAdmin (age days total : Nat) (family extraordinary exhausted regular refusalFound : Bool) :=
  decide (21 ≤ age ∧ 45 < days) && extraordinary && exhausted && regular &&
    !refusalFound && (!family || decide (total ≤ 30))
--@ 7291 7296 7297 7302 | 普通成人首45行政日不付，之后须困难穷尽、经常努力且无拒收等排除；Family Assistance无保费补助的30住院日上限若涵盖行政日则门槛无交集 | 排除临时暂停，单次入院非转换，total含全部行政日，文义比较不推合同涵盖范围
theorem nestedCaps (age days total : Nat) (h : days ≤ total) :
    adultAdmin age days total true true true true false = false ∧
    adultAdmin 21 46 50 false true true true false = true ∧
    adultAdmin 21 45 50 false true true true false = false ∧
    adultAdmin 21 46 50 false true true true (refusal true false true false true true) = false := by
  simp [adultAdmin,refusal]
  omega

def chronicNeed (safe ordered daily constant noCheaper : Bool) :=
  (safe && ordered && (daily || constant)) || noCheaper
def rehabLevel (multidisciplinary goals skilled director maintenance : Bool) :=
  multidisciplinary && goals && skilled && director && !maintenance
def returnFirst (acuteNeeded chronic rehab screening first : Bool) :=
  !acuteNeeded && (chronic || rehab) && screening && first
def conference (first subsequent : Nat) (team record : Bool) :=
  decide (first ≤ 7 ∧ subsequent ≤ 14) && team && record
--@ 7293 7294 7295 7298 | 续住核慢病双路径或康复多学科非纯维持路径，急性治疗结束后循原机构条件与筛查回首空床；康复全员会议7和14日 | 其余.450.204、Medicare及康复潜力满足；每次只取原机构所属一路，ordered含记录，constant限医院特有，会议与回院分列
theorem backFromAcute :
    returnFirst false (chronicNeed true true false true false) false true true = true ∧
    returnFirst false (chronicNeed false false false false true) false true true = true ∧
    returnFirst true true false true true = false ∧ returnFirst false false (rehabLevel true true true true true) true true = false ∧
    returnFirst false false (rehabLevel true true true true false) true true = true ∧
    conference 7 14 true true = true ∧ conference 8 14 true true = false ∧ conference 7 15 true true = false := by decide

def chronicProvider (eligible billing enrolled medicare licensed full : Bool) :=
  eligible && billing && enrolled && medicare && licensed && full
def consider (miles : Nat) (near approvedResidence unavailable usual benefit : Bool) :=
  (near && decide (miles ≤ 50)) || approvedResidence || (unavailable && usual && benefit)
def chronicRate (prior compatible : Bool) (other negotiated : Nat) :=
  if prior then some (if compatible then other else negotiated) else none
--@ 7285 7287 7288 7289 | 州内慢病院含当日参加、许可或运营及全额清偿；州外边界50英里等只是审查申请入口，另须事前许可，系统不兼容时协商 | 会员类型和.450另核，near包括所列六州与会员邻近同一州，协商指与州内中位或加权均值相当，州外其余资格已足
theorem outsideCare :
    chronicProvider true true true true true true = true ∧ chronicProvider true true true true true false = false ∧
    chronicProvider false true true true true true = false ∧ chronicProvider true false true true true true = false ∧
    consider 50 true false false false false = true ∧ consider 51 true false false false false = false ∧
    consider 70 false false true true true = true ∧ consider 70 false true false false false = true ∧
    chronicRate false true 80 95 = none ∧ chronicRate true false 80 95 = some 95 ∧ chronicRate true true 80 95 = some 80 := by decide

def takeHome (available managed correctClaim : Bool) :=
  !available && !managed && correctClaim
def blood (chronic whole processing : Bool) := (!whole && processing, processing && !chronic && !whole)
--@ 7290 7291 6879 7272 | 慢病院出院带药无法直取且不用管理合同方可另列合规表；急性住院、精神门诊的全血与处理成本区分，慢病处理费计入费率 | 一次一类项目，全血本身排除仅就急性住院精神门诊；输出分别为血液处理成本项目、明确列作可偿且未在本条要求包干
theorem itemized :
    takeHome false false true = true ∧ takeHome false true true = false ∧ takeHome true false true = false ∧
    takeHome false false false = false ∧ blood false true false = (false,false) ∧
    blood false false true = (true,true) ∧ blood true false true = (true,false) := by decide

def notifyAndAppeal (memberRefuses adminOnly : Bool) :=
  (memberRefuses || !adminOnly, true, true, memberRefuses || !adminOnly, !memberRefuses)
def requestAfterReview (offered decided : Bool) := !offered || decided
--@ 7299 7300 6888 7088 | 慢病必要性通知三类对象与听证资格不等同，急性同期复核有再议权时先取得决定，精神住院拒绝另走收到后30日书面请求 | 输出依次为慢病通知会员、院、主治和本类专款下会员、医院请求，拒妥善安置、仅行政必要、二者均否互斥；不排其他款
theorem reviewParties :
    notifyAndAppeal true false = (true,true,true,true,false) ∧
    notifyAndAppeal false true = (false,true,true,false,true) ∧
    notifyAndAppeal false false = (true,true,true,true,true) ∧ requestAfterReview true false = false ∧
    requestAfterReview true true = true ∧ requestAfterReview false false = true ∧
    hearing true false true 30 = true ∧ hearing true false true 31 = false := by decide

def planners (date total excluded fte : Nat) (chronic filed : Bool) :=
  if chronic && (decide (date < 19840101) || filed) then true
  else decide (total ≤ fte * 60 + (if chronic then 0 else excluded))
--@ 6890 7301 | 每60床出院规划员比例，急性院剔除产科及特殊单元；慢病院1984年起，已申请全部或特定单元改护理院执照则专款例外 | 固定无比例特许，fte已含准计外援，取整人配置，没有把申请等同获批；只看此比例
theorem planningStaff (total excluded fte : Nat) :
    (planners 20260301 total excluded fte false false ≠ planners 20260301 total excluded fte true false ↔
      60 * fte < total ∧ total ≤ 60 * fte + excluded) ∧
    planners 19840101 61 0 1 true true = true ∧ planners 19840101 61 0 1 true false = false ∧
    planners 19831231 61 0 1 true false = true := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [planners]
  omega

def hospitalDay (intensive needsInpatient certified eligible program billing : Bool) :=
  intensive && !needsInpatient && certified && eligible && program && billing
def localFees (outside programOK excluded : Bool) (origin state : Nat) :=
  if programOK && !excluded then some (if outside then origin else state) else none
--@ 6895 6897 7274 7278 | 精神医院门诊日疗须先获认证且适用417和450，门诊每周不足但无需全时住院者另核会员类型 | 仅本州精神医院门诊，固定.434条件、非管理医疗，认证完成时间在提供前
theorem dayProgram :
    hospitalDay true false true true true true = true ∧ hospitalDay true true true true true true = false ∧
    hospitalDay true false false true true true = false ∧ hospitalDay true false true false true true = false ∧
    hospitalDay true false true true false true = false ∧ hospitalDay true false true true true false = false := by decide

def specialDay (session duplicate face family evaluation : Bool) (minutes : Nat) :=
  !session && !duplicate && ((family && face) || evaluation) && decide (60 ≤ minutes)
def maintenance (social vocational recreation chronic needsIntensive : Bool) :=
  social && vocational && recreation && chronic && !needsIntensive
--@ 6896 6900 6901 6904 | 州外按所在州费表仍排功能维持及重复服务，另计家庭指导须非日疗时段一小时面对面；评估以综合入组前访视论 | maintenance固定维持社区技能的组合且因慢性精神疾病致残，其他资格已核，100与80仅示例费率
theorem dayFees :
    localFees true true (maintenance true true true true false) 100 80 = none ∧
    localFees true (specialDay false false true true false 60) false 100 80 = some 100 ∧
    specialDay true false true true false 60 = false ∧ specialDay false true true true false 60 = false ∧
    specialDay false false false true false 60 = false ∧ specialDay false false true true false 59 = false ∧
    specialDay false false false false true 60 = true := by decide

def resource (direct agreement primaryLinks : Bool) := (direct || agreement) && (agreement || (direct && primaryLinks))
def responseGate (months : Nat) (regressed other : Bool) := decide (4 ≤ months) || regressed || other
def endCase (goals stopped less : Bool) := (goals || stopped,(goals || stopped) && less)
--@ 6902 6903 6905 6913 | 社区中心自营并有初级照护联系可视为转介合规，四月无进展等只给复核权限，定期复核已达全部目标或无实质收益则须出组并按需准备降级 | 限CHC运营，agreement含全套转介条件，direct为中心提供所需服务；无进展不推丧失实质收益
theorem reviewNotExit :
    resource true false true = true ∧ resource true false false = false ∧ resource false true false = true ∧
    responseGate 4 false false = true ∧ responseGate 3 false false = false ∧ responseGate 1 true false = true ∧
    endCase false false true = (false,false) ∧ endCase true false true = (true,true) ∧
    endCase false true false = (true,false) := by decide

def dayHead (bachelorRN : Bool) (experience afterDegree : Nat) :=
  decide (5 ≤ experience ∧ (if bachelorRN then 5 else 2) ≤ afterDegree)
def teamGate (qualified psychiatrist certified applying : Bool) :=
  qualified && psychiatrist && (certified || applying)
def entryDay (domains : Nat) (evaluation document mental higher involuntary : Bool) :=
  decide (2 ≤ domains) && evaluation && document && mental && !higher && !involuntary
--@ 6906 6907 6908 6909 6910 | 日疗主任全职经验5年，护理本科与通常硕士取得学位后年数不同；跨学科含资格精神科医师、访谈和记录，四领域中至少二项显著受损仍排更高需求或非自愿 | 排职业治疗双学位，经验均合规，applying含可申请资格且在申请，固定其他不适合因素均否
theorem psychDayEntry :
    dayHead false 5 2 = true ∧ dayHead true 5 2 = false ∧ dayHead true 5 5 = true ∧
    teamGate true true false true = true ∧ teamGate true false true true = false ∧
    entryDay 1 true true true false false = false ∧ entryDay 2 true true true false false = true ∧
    entryDay 2 true true true true false = false ∧ entryDay 2 true false true false false = false ∧
    entryDay 2 false true true false false = false ∧ entryDay 2 true true true false true = false := by decide

def firstPlan (tenth monthEnd : Nat) (front oral written documented : Bool) :=
  (if tenth ≤ monthEnd then front else !front) && (oral || written) && documented
def reviews (days : Nat) (weekly team recording : Bool) :=
  weekly && team && recording && decide (days ≤ 90)
def operations (annual filed policy meetings : Bool) := annual && filed && policy && meetings
--@ 6899 6911 6912 6915 6916 | 十访节点和首月末取先，口头同意仍须记录；个案每周且团队90日，书面政策含失访跟进，月会与年度财报分别检查 | front指排程采用第十访完成后节点，两事件不同时比较，不主张提前计划无效；年度报表固定Uniform及CHIA，meetings含留档
theorem dayDeadlines :
    firstPlan 11 30 true true false true = true ∧ firstPlan 35 30 true true false true = false ∧
    firstPlan 35 30 false true false true = true ∧ firstPlan 11 30 true true false false = false ∧
    reviews 90 true true true = true ∧ reviews 91 true true true = false ∧ reviews 90 false true true = false ∧
    operations true true true true = true ∧ operations false true true true = false ∧
    operations true true false true = false ∧ operations true true true false = false := by decide

def requestExam (months days : Nat) (done resisted reasons : Bool) :=
  decide (months ≤ 6) || (done && decide (days ≤ 30)) || (resisted && reasons)
def fileFee (adequate paid : Bool) := (!adequate && !paid,!adequate && paid)
--@ 6914 7276 7282 | 日疗与精神门诊超过六月无近期体检则请求后三十日内安排检查，抵触或拒检应记原因；精神门诊材料不足分未付拒付与已付视为多付 | 体检仅查期限及推迟理由留档，不以延期等同完成；门诊已付依.410(A)用will，未推实际收回
theorem delayedExam :
    requestExam 7 30 true false false = true ∧ requestExam 7 31 true false false = false ∧
    requestExam 7 31 false true true = true ∧ requestExam 7 31 false true false = false ∧
    fileFee false false = (true,false) ∧ fileFee false true = (false,true) := by decide

def personalConsult (minutes : Nat) (personal needed external : Bool) :=
  personal && needed && external && decide (30 ≤ minutes ∧ minutes ≤ 60)
def sampleCommittee (clinical psychiatrist core onCall : Bool) (visits : Nat) (hospital crisis : Bool) :=
  (clinical && psychiatrist && core && onCall,decide (50 < visits) && !hospital && !crisis)
--@ 7279 7281 7283 | 精神门诊委员会需主任或指定人、精神医师与所涉各专业代表，运营时精神医师值班；十二月超过50访且无住院或广泛危机干预时抽样复核；个案会谈30至60分钟 | 抽样为额外触发，初90日及终止另审；会谈限充分记录并且其他沟通不足的外部专业人员当面会议
theorem outpatientReview :
    personalConsult 30 true true true = true ∧ personalConsult 60 true true true = true ∧
    personalConsult 61 true true true = false ∧ personalConsult 29 true true true = false ∧
    sampleCommittee true true true true 50 false false = (true,false) ∧
    sampleCommittee true true true true 51 false false = (true,true) ∧
    sampleCommittee true false true true 51 true false = (false,false) ∧
    sampleCommittee true true true false 51 false true = (false,false) := by decide

def planGap (age months : Nat) (urgent flawed : Bool) :=
  let youth := decide (age < 21)
  let quick := if flawed then youth && urgent else youth || urgent
  decide (months ≤ (if quick then 6 else 12))
--@ 7169 | 精神健康中心未满21或BHUC任一即可触发半年更新，把两者误并为且会恰放过应适用短期的一类单支且超过6至12月 | 按月末完整月完成更新，无临床提前指征；成人BHUC同时受一般12月时取交集，错误编码纯属假设
theorem clinicalXor (age months : Nat) (urgent : Bool) :
    (planGap age months urgent true = true ∧ planGap age months urgent false = false ↔
      6 < months ∧ months ≤ 12 ∧ ((age < 21 ∧ urgent = false) ∨ (21 ≤ age ∧ urgent = true))) := by
  by_cases under : age < 21 <;> cases urgent <;> simp [planGap,under] <;> omega

def youthFile (days : Nat) (cbhc certified documented : Bool) :=
  certified && documented && decide (days ≤ (if cbhc then 90 else 180))
--@ 7169 7176 7424 7431 | 精神健康中心与社区行为健康中心未成年及20岁持续治疗的CANS更新与记录分别180、90日，合格且留档时逐日差在91至180 | 固定未满21且初评已做；CBHC另有半年治疗计划，非同一时钟
theorem cansDifference (days : Nat) :
    (youthFile days false true true = true ∧ youthFile days true true true = false ↔
    91 ≤ days ∧ days ≤ 180) ∧ youthFile 90 true true false = false ∧ youthFile 90 false false true = false := by
  simp [youthFile]
  omega

def mhSite (sameTax own compliance consent : Bool) :=
  (sameTax || own,compliance && consent)
def cbSite (individual location medicare pid dualLicense certificate waiver : Bool) :=
  individual && location && medicare && pid && dualLicense && certificate && waiver
--@ 7157 7161 7179 7416 7417 | 精神中心异税号卫星须单申，同税号仍须独立达标且远程需同意；CBHC逐址申请且州内、Medicare、PIDSL、双领域许可、药瘾认证及CLIA豁免 | 比较单个卫星，母站已申请；sameTax仅指.405首句独立申请触发，CBHC取诊所途径
theorem distinctLocations :
    mhSite true false false true = (true,false) ∧ mhSite false false true true = (false,true) ∧
    mhSite false true true false = (true,false) ∧ cbSite false true true true true true true = false ∧
    cbSite true true true true true true false = false ∧ cbSite true true true true true true true = true := by decide

def extraMember (eligible billing epsdt necessary authorization : Bool) :=
  eligible && billing && epsdt && necessary && authorization
def homeVisit (employee agreed pos compliant : Bool) := employee && agreed && pos && compliant
--@ 7159 7168 7180 7413 7415 7423 7434 | 两中心对适格儿童突破数量限制须医学必要并事先授权，社区面访仍需受雇者、适宜且共同约定地点与POS | CBHC通用.450，MHC相应通用限制，固定.450.140与各自会员计划；非EAEDC，EPSDT不取消记录账务
theorem communityVisit :
    extraMember true true true true true = true ∧ extraMember false true true true true = false ∧
    extraMember true true true true false = false ∧ extraMember true false true true true = false ∧
    homeVisit true true true true = true ∧ homeVisit true true false true = false ∧
    homeVisit false true true true = false ∧ homeVisit true false true true = false := by decide

def designated (hours extended blocks otp : Nat) (coverage : Bool) :=
  decide (40 ≤ hours ∧ 8 ≤ extended ∧ 2 ≤ blocks ∧ 1 ≤ otp) && coverage
def cbAppointments (intake urgent medication followup : Nat) (live agreements : Bool) :=
  decide (intake ≤ 24 ∧ urgent ≤ 48 ∧ medication ≤ 72 ∧ followup ≤ 14) && live && agreements
--@ 7173 7174 7428 7429 | 独立BHUC每周正常及延时、每月周末两段、至少一家OTP协议与闭诊值守；CBHC另核24/48/72小时和14日、真人值守及必要外援协议 | 四小时合格段，排CHC运营，前二时钟从初联，药物自首次诊断预约且有指征；其他预约按日历，非假日，均指提供可约时段
theorem urgentAccess :
    designated 48 8 2 1 true = true ∧ designated 48 7 2 1 true = false ∧
    designated 48 8 1 1 true = false ∧ designated 48 8 2 0 true = false ∧
    cbAppointments 24 48 72 14 true true = true ∧ cbAppointments 25 48 72 14 true true = false ∧
    cbAppointments 24 49 72 14 true true = false ∧ cbAppointments 24 48 73 14 true true = false ∧
    cbAppointments 24 48 72 15 true true = false ∧ cbAppointments 24 48 72 14 false true = false ∧
    cbAppointments 24 48 72 14 true false = false := by decide

def directHour (minutes : Nat) (employee licensed peer reviewed signed : Bool) :=
  decide (60 ≤ minutes) && employee && (licensed || peer) && reviewed && signed
def supervisorFile (formal retained : Bool) := formal && retained
--@ 6918 6926 7158 7171 7414 7426 7178 7433 | SUD、MHC、CBHC全职未独立持照者每周至少一小时直接持续监督，机关雇员督导资格二选一且临床图表审阅及笔记签署；后两章明列正式监督与督导人存档 | 同一监督规范三处并列；固定远程方式，非兼职比例，peer须认证；CBHC对若干项用will，本命题只查各章文字符合
theorem sharedSupervision (minutes : Nat) (licensed peer : Bool) :
    (directHour minutes true licensed peer true true = true ↔
      60 ≤ minutes ∧ (licensed = true ∨ peer = true)) ∧
    directHour 60 false true true true true = false ∧ directHour 60 true true false false true = false ∧
    directHour 60 true true false true false = false ∧ supervisorFile false true = false ∧
    supervisorFile true false = false ∧ supervisorFile true true = true := by
  simp [directHour,supervisorFile]

def resident (cbhc : Bool) (year : Nat) (principal licensed accredited : Bool) :=
  principal && licensed && accredited && (if cbhc then decide (2 ≤ year) else decide (2 = year))
--@ 7170 7172 7425 7427 | 两类中心均需至少一名州许可且专业认证或合资格精神科医师，额外医师文字为第二年与至少第二年，逐字筛选差从第三年起 | 仅比对额外精神科医师的住院培训年资，非认定高年资医师实际不能执业，假定其他处方注册等齐备
theorem residentYear (year : Nat) :
    (resident true year true true true = true ∧ resident false year true true true = false ↔ 3 ≤ year) ∧
    resident true 3 false true true = false ∧ resident false 2 true false true = false := by
  simp [resident]
  omega

def referralPolicy (written reviewEach consent original copy direct active : Bool) :=
  written && reviewEach && consent && original && copy && direct && active
def dischargedReview (professionals : Nat) (chair recorded eachCase : Bool) :=
  decide (2 ≤ professionals) && chair && recorded && eachCase
--@ 7177 7432 7176 7431 7166 7421 7175 7430 | 两中心转介入组逐项跨专业审查政策，外转有授权留原送副，实际提供人直接申报且当日参加；离组逐案审查另需主任及另两人 | 两中心同类路径，固定会员完整转介，授权为本人或监护人书面，非仅抽样；professionals为已指派两人可选合格池，recorded含报告组成
theorem referralSequence :
    referralPolicy true true true true true true true = true ∧
    referralPolicy true false true true true true true = false ∧
    referralPolicy true true true true false true true = false ∧
    referralPolicy true true true true true false true = false ∧
    referralPolicy true true true true true true false = false ∧
    dischargedReview 2 true true true = true ∧ dischargedReview 1 true true true = false ∧
    dischargedReview 2 true true false = false := by decide

def correction (attested : Bool) (md : Nat) (notice openHours deficient timely : Bool) :=
  (notice && openHours && !(attested && decide (md ≤ 930)), !deficient || timely)
--@ 6922 6923 6924 7162 7163 7167 7419 7422 | SUD和MHC九月底年证迟交可被通知审查发现，CBHC同样区分通知审查与随时突检；三者现场缺陷均触发逐项限时计划 | CBHC仅复用不合规后的审查权及突检义务，不借另外两条的年报日；前项为合理时段审查后可能撤销且程序满足，后项含计划内容
theorem separateChecks :
    correction true 930 true true true false = (false,false) ∧
    correction true 1001 true true true true = (true,true) ∧
    correction false 930 false true true false = (false,false) ∧
    correction false 930 true true false false = (true,true) ∧
    correction false 930 true false false false = (false,true) := by decide

def encounter (bundles soap enhanced iop : Nat) (support registration : Bool) :=
  (decide (bundles + soap + enhanced + iop ≤ 1), support && !registration)
def feeClass (cbhc outstate : Bool) (origin : Nat) :=
  if cbhc then 305 else if outstate then origin else 306
--@ 7164 7165 7181 7420 7435 | 指定BHUC与CBHC按306或305，同一日套餐与三类密集项目互斥，合格同伴专员可同日，单独登记不得另列；州外MHC另转所在州 | 成年个人，前四项为申领次数，support为另符条件的一次同伴专员、registration仅登记；州外例只选费表，不推套餐可用
theorem oneBundle :
    encounter 1 0 0 0 true false = (true,true) ∧ encounter 1 1 0 0 true false = (false,true) ∧
    encounter 0 0 1 1 false false = (false,false) ∧ encounter 2 0 0 0 false true = (false,false) ∧
    encounter 1 0 0 0 false true = (true,false) ∧ feeClass true false 80 = 305 ∧
    feeClass false false 80 = 306 ∧ feeClass false true 80 = 80 := by decide

def sudProvider (eligibleMedicare enrolledMass enrolledMedicare dph bySite billing : Bool) :=
  (!eligibleMedicare || enrolledMedicare) && enrolledMass && dph && bySite && billing
def coordination (pregnant arranged assessment signed referralAttendance : Bool) :=
  (!pregnant || arranged) && assessment && signed && referralAttendance
--@ 6917 6920 6921 6925 6927 | 州内公私物质使用项目逐址入网，Medicare仅适格类别强制；阿片治疗项目孕期协调与评估签核、咨询记录签名及转介到访记录分开 | enrolledMass含有效PIDSL，dph为许可或批准，评估取负责人或合格指定人审签路线，未涉及临床建议
theorem substance :
    sudProvider false true false true true true = true ∧ sudProvider true true false true true true = false ∧
    sudProvider true true true false true true = false ∧ sudProvider true true true true false true = false ∧
    sudProvider true true true true true false = false ∧ coordination true false true true true = false ∧
    coordination false false true true true = true ∧ coordination true true true false true = false ∧
    coordination true true true true false = false := by decide

def rssFee (day cap usual other : Nat) (outstate : Bool) :=
  if day ≤ 90 then some (if outstate then other else min cap usual) else none
--@ 6928 6929 6930 | ASAM3.1同一照护期前90天，州内按适用最高与惯常费用较低额，州外按当地表仍受期间限制 | 第day天从1算，乙州表与惯常费用相同的示例，假设其他条件满足，不推91天之后其他项目
theorem residential (day cap usual : Nat) :
    (rssFee day cap usual usual false ≠ rssFee day cap usual usual true ↔
    day ≤ 90 ∧ cap < usual) := by
  by_cases covered : day ≤ 90 <;> simp [rssFee,covered] <;> omega

def chcGate (billing eligible participating number required license medicaid rates : Bool) :=
  billing && eligible && participating && number && (!required || license) && medicaid && rates
def price304 (listed : Bool) (specific alternative : Nat) := if listed then specific else alternative
--@ 6634 6636 6637 6649 | 州外CHC当日参加、会员类型、机构号、当地要求时持证及Medicaid与核价；本章304未列最高额的可付项目改走适用费规 | 分开算州外资格与普通费率路由，未把304套在州外；非EAEDC，州外服务许可另审
theorem otherStateHealth :
    chcGate true true true true false false true true = true ∧ chcGate true true true true true false true true = false ∧
    chcGate true true false true false false true true = false ∧ chcGate true false true true false false true true = false ∧
    chcGate false true true true false false true true = false ∧ price304 false 40 44 = 44 ∧ price304 true 40 44 = 40 := by decide

def languageDuty (group total : Nat) (regular : Bool) :=
  regular && decide (10 * group ≥ total)
def familiar (onsite visits oncall known documented : Bool) :=
  (onsite || (visits && oncall)) && known && documented
--@ 6640 6643 6644 6646 | 常用非英语语言群占总会员一成即须雇懂该语人员；医生短期外访仍值班，能读档不等同熟悉病情 | group只计该群且总数非零，人员为执业人员或翻译，不推不同语言须不同人；固定无乡村豁免、就诊记录含原因
theorem languageBoundary (group total : Nat) :
    (languageDuty group total true = true ∧ languageDuty group (total+1) true = false ↔
       total = 10 * group) ∧ languageDuty 10 100 false = false ∧
    familiar false true true true true = true ∧ familiar false true false true true = false ∧
    familiar true false false false true = false ∧ familiar true false false true false = false := by
  simp [languageDuty,familiar]
  omega

def siteScope (child adult ob written noChild : Bool) :=
  adult && ob && (child || (written && noChild))
def twoOf (p i o : Bool) := (p && i) || (p && o) || (i && o)
def replacement (isolated qualified privileges backup : Bool) := isolated && qualified && privileges && backup
--@ 6640 6641 6782 | CHC儿科年龄群例外要事前书面，隔离地区家庭医生替产科仍核住院接生权限与后备；HLHC费率总句三取二和分句逐项读法对照 | 其他服务均满足，排另种豁免，儿科例固定不服务对应群体；两类机构分列，不推HLHC可拒供第三项
theorem serviceMix :
    siteScope false true true true true = true ∧ siteScope false true true false true = false ∧
    replacement true true true true = true ∧ replacement true true false true = false ∧
    twoOf false true true = true ∧ (false && true && true) = false ∧ twoOf true false false = false := by decide

def integrated (independent selfBills premises referred central quality : Bool) :=
  (referred || (premises && !(independent && selfBills))) && central && quality
def agencyIntegration (central transfer duplicate : Bool) := (central || transfer) && !duplicate
--@ 6642 6645 6648 6996 | 非雇员亦非承包商自行收费虽在院内不作现场，转介网络可补，中心实际开展列项服务仍需中央记录及质量计划；内设家庭计划机构还可有信息转移机制 | 其余服务均由中心承担，quality含书面评估及缺陷纠正复核；家庭机构路径另足院内转介，不免CHC义务
theorem onPremises :
    integrated true true true false true true = false ∧ integrated true true true true true true = true ∧
    integrated false false true false false true = false ∧ integrated false false true false true false = false ∧
    agencyIntegration false true false = true ∧ agencyIntegration true true true = false := by decide

def contact (onsite realPhone agreement : Bool) := onsite || (realPhone && agreement)
def agencyEmergency (backup written displayed : Bool) := backup && written && displayed
--@ 6647 6997 | CHC全天现场或非单纯录音电话加书面全天后备协议；家庭计划机构另要求开始时书面告知和醒目公示号码 | 按各自主体，电话须符合实际值班服务，非断言一定人工接线
theorem backup :
    contact true false false = true ∧ contact false true true = true ∧ contact false false true = false ∧
    contact false true false = false ∧ agencyEmergency true true false = false ∧
    agencyEmergency true false true = false ∧ agencyEmergency true true true = true := by decide

def groupClinic (tobacco qualified listed : Bool) := if tobacco then qualified else listed
def counseling (eachPre eachPost annualPre annualPost : Nat) :=
  decide (eachPre ≤ 2 ∧ eachPost ≤ 2 ∧ annualPre ≤ 4 ∧ annualPost ≤ 4)
--@ 6635 6651 | CHC戒烟小组可用专门合格人员而非通常五类；HIV检测前后咨询每次各二、每年各四不能合并额度 | 仅分组及次数，annual为同会员日历年已含本次，each取各检测最大值
theorem groupException :
    groupClinic true true false = true ∧ groupClinic false true false = false ∧
    counseling 2 2 4 4 = true ∧ counseling 3 1 3 1 = false ∧ counseling 2 2 5 2 = false ∧
    counseling 1 1 1 5 = false := by decide

def globalOB (visits practitioners : Nat) (delivery staff extraSalary licensed : Bool) :=
  decide (6 ≤ visits ∧ practitioners = 1) && delivery && staff && !extraSalary && licensed
def postpartum (weeks : Nat) (home : Bool) := decide (weeks ≤ 6) && !home
--@ 6652 6653 6655 6656 | CHC整体产科费至少六产前访，同一分娩仅报一人，另收医院同项薪资排除；助产士产后限六周且不在家，额外检查按项 | 固定合格CNM在有许可医院经阴道分娩、产后照护及管理达标；不合整体费仍可就其他合规服务逐项，非重复支付
theorem maternity :
    globalOB 6 1 true true false true = true ∧ globalOB 5 1 true true false true = false ∧
    globalOB 6 2 true true false true = false ∧ globalOB 6 1 true true true true = false ∧
    globalOB 6 1 true true false false = false ∧ postpartum 6 false = true ∧ postpartum 7 false = false ∧
    postpartum 1 true = false ∧ (fun (extra whole : Bool) => extra || !whole) true true = true := by decide

def procedureGate (onlySterilization multiple butFor physician hospital form : Bool) :=
  !(onlySterilization || (multiple && butFor)) && physician && hospital && form
--@ 6654 6884 | CHC及急性住院子宫切除，唯一绝育目的或多目的中无绝育即不会实施均排除；持证医师医院HI-1不消除目的限制 | 表格为适用部分按程序签日，固定医院属各自类型；多目的且非决定原因仅通过这些必要条件
theorem mixedPurpose :
    procedureGate true false false true true true = false ∧ procedureGate false true true true true true = false ∧
    procedureGate false true false true true true = true ∧ procedureGate false true false true true false = false := by decide

def freeDecision (age : Nat) (competent institution coercion misleading : Bool) :=
  decide (18 ≤ age) && competent && !institution && !coercion && !misleading
--@ 6657 6786 7006 6779 | CHC、医院门诊、家庭计划机构绝育同意时满18并排机构化与无能力，强迫与误导待遇各自禁止，门诊一般条也及其他服务 | 医院门诊固定持证医师，误导固定提供者行为；对机构化及能力的认定外给，不推联邦分担资格
theorem choiceRights :
    freeDecision 18 true false false false = true ∧ freeDecision 17 true false false false = false ∧
    freeDecision 18 true true false false = false ∧ freeDecision 18 false false false false = false ∧
    freeDecision 18 true false true false = false ∧ freeDecision 18 true false false true = false := by decide

def timing (elapsed expected : Nat) (premature surgery : Bool) :=
  if premature || surgery then decide (72 ≤ elapsed) && (!premature || decide (30 ≤ expected))
  else decide (720 ≤ elapsed ∧ elapsed ≤ 4320)
def interpreterNeeded (form spoken : Bool) := !form || !spoken
--@ 6658 6787 6881 7007 | 四个项目绝育同意通常30至180日，早产或紧急腹部手术另须72小时且早产还查预产日提前30日；表单或口述任一不懂须译员 | 正常按完整24小时日，特殊例仅取少于30日且不重合；排分娩中、求取流产或影响意识状态下取得，另足披露与复述
theorem consentTime :
    timing 720 0 false false = true ∧ timing 4320 0 false false = true ∧
    timing 719 0 false false = false ∧ timing 4344 0 false false = false ∧
    timing 72 29 true false = false ∧ timing 72 30 true false = true ∧ timing 71 35 true false = false ∧
    timing 72 0 false true = true ∧ interpreterNeeded false true = true ∧ interpreterNeeded true false = true := by decide

def consentDoc (age code : Nat) (interpreted signed atConsent laterDoctor : Bool) :=
  decide (18 ≤ age ∧ code = if age ≤ 20 then 18 else 21) &&
    (!interpreted || signed) && atConsent && laterDoctor
--@ 6659 6788 6882 7008 | 四个项目均按18至20与21起选CS表；需要译员时也须同意时签日，手术医师术后另签 | 固定同意至手术年龄不跨组，atConsent含会员与取得人，其他证明及分发另足
theorem correctForm :
    consentDoc 20 18 true true true true = true ∧ consentDoc 21 18 false false true true = false ∧
    consentDoc 21 21 false false true true = true ∧ consentDoc 20 18 true false true true = false ∧
    consentDoc 21 21 true true true false = false ∧ consentDoc 20 18 false false false true = false := by decide

def crossRequest (urgent risk closer approved unavailable entered lawful certified : Bool) :=
  lawful && certified && (urgent || risk || closer || (approved && unavailable && entered))
--@ 6773 6789 6790 6791 | 州外门诊流产.436(D)引.404(B)(1)，紧急或返州危险或基于医嘱确定外州更易得时例外；仅靠普通事先批准路径另核州内不可得与编号 | 取合法持证医师医学必要、CPA-2(D)保留路径，排其他地域例外，普通(g)本身已含批准，不能循环推出免批；非医疗或联邦给付判断
theorem abortionReferral :
    crossRequest true false false false false false true true = true ∧
    crossRequest false true false false false false true true = true ∧
    crossRequest false false true false false false true true = true ∧
    crossRequest false false false true false true true true = false ∧
    crossRequest false false false true true true true true = true ∧
    crossRequest true false false false false false true false = false := by decide

def familySite (participates licensed doctor certified fullRange billing : Bool) :=
  participates && (licensed || doctor) && certified && fullRange && billing
def communityWork (education outreach : Nat) (remind referred : Bool) :=
  decide (2 ≤ education ∧ 1 ≤ outreach) && remind && referred
--@ 6983 6986 6988 6991 6992 6993 | 州内家庭机构当天参加与完整服务认证，设施许可或注册医师监督，社区教育两种、外展另至少一种、年访提醒与必要转介 | 固定适格地点，教育与外展分别数条款方法，必要服务在场内不可得，.450通用规范另查
theorem comprehensive :
    familySite true false true true true true = true ∧ familySite true true false true true true = true ∧
    familySite true false false true true true = false ∧ familySite true true true true false true = false ∧
    familySite true true true true true false = false ∧ communityWork 2 1 true true = true ∧
    communityWork 2 0 true true = false ∧ communityWork 1 2 true true = false ∧
    communityWork 2 1 false true = false ∧ communityWork 2 1 true false = false := by decide

def annualVisit (number : Nat) (history exam indicated labs advice permanent surgery calls : Bool) :=
  decide (number ≤ 1) && history && exam && (!indicated || labs) && advice && (!permanent || surgery) && calls
--@ 6984 6989 6990 6998 7003 | 年度综合访含病史、体检、指征化验和咨询；倾向永久方法须谈手术；初访年访同一会员全年只付其一，电话也需记录 | 化验含转介，固定其他项目充分，number为同年初访和年访之和，calls含理由行动及六年留存
theorem annual :
    annualVisit 1 true true true true true true true true = true ∧
    annualVisit 2 true true true true true true true true = false ∧
    annualVisit 1 true true true false true true true true = false ∧
    annualVisit 1 true true true true true true false true = false ∧
    annualVisit 1 true true true true true false false false = false := by decide

def clinicalAudit (initial interval samples : Nat) (physician allAnnual : Bool) :=
  decide (initial ≤ 3 ∧ interval ≤ (if physician then 12 else 6) ∧ 4 ≤ samples) && allAnnual
def voice (board advisory employed : Bool) := (board || advisory) && !employed
--@ 6987 6999 7000 | 全员年评不代替上岗三月内现场、医师年评及NP和PA半年评，病历样本年四次；消费者董事或咨询组且不得同时受雇 | initial与interval为首轮与后续整月，书面报告另足，消费者取单代表
theorem agencyVoice :
    clinicalAudit 3 12 4 true true = true ∧ clinicalAudit 3 12 4 false true = false ∧
    clinicalAudit 3 6 4 false true = true ∧ clinicalAudit 4 6 4 true true = false ∧
    clinicalAudit 3 6 3 false true = false ∧ clinicalAudit 3 6 4 false false = false ∧
    voice true false true = false ∧ voice false true false = true ∧ voice false false false = false := by decide

def fees (visitLimit highest labCharge labRate cost itemRate : Nat) :=
  (min visitLimit highest, min labCharge labRate, min cost itemRate)
def fertility (diagnosis treatment agencyLab : Bool) := diagnosis && !treatment && !agencyLab
--@ 6650 6774 6994 7002 7004 7005 | 不孕诊断与治疗分开，家庭机构相关化验另有专门排除；滑动最高档、外送化验收费和避孕用品低采购价分别约束 | 诊断例非化验，agencyLab是.433(B)相关化验独立申报，用品只测低价，费率数值为假设上界
theorem diagnosticPayment :
    fertility true false false = true ∧ fertility false true false = false ∧ fertility true false true = false ∧
    fees 100 80 50 44 25 30 = (80,44,25) ∧ fees 50 80 40 45 25 30 = (50,40,25) := by decide

def urgentSite (eligible billing active independent contract license inPerson : Bool) :=
  eligible && billing && active && independent && contract && license && inPerson
def urgentPay (listed necessary excluded radiology lab : Bool) :=
  if listed && necessary && !excluded then some (if radiology then 318 else if lab then 320 else 317) else none
--@ 7540 7541 7542 7543 7544 7547 7548 | UCC州内门诊限独立非医院、持证有约、当日参加及合格会员面访；医学必要且列码仍受个案排除，费表分三类 | 排除固定为非付情形，独立含记录人员预算，.450另核；317普通和318放射320检验各取互斥项目
theorem urgentClinic :
    urgentSite true true true true true true true = true ∧ urgentSite true true true false true true true = false ∧
    urgentSite true true true true true true false = false ∧ urgentSite true true false true true true true = false ∧
    urgentSite true false true true true true true = false ∧ urgentSite false true true true true true true = false ∧
    urgentPay true true true false false = none ∧ urgentPay true true false false false = some 317 ∧
    urgentPay true true false true false = some 318 ∧ urgentPay true true false false true = some 320 := by decide

def claimFile (ic listedReport unlisted report evidence : Bool) (years : Nat) :=
  (!(ic || listedReport || unlisted) || report) && (!ic || evidence) && decide (6 ≤ years)
def freeCopy (pcp consent ownCopy doctorCopy contactInfo notified names : Bool) :=
  ownCopy && (if pcp then (!consent || doctorCopy) && contactInfo else notified && names)
--@ 7545 7546 7556 | 个案定价、列明报告及未列码均需详报，个案另附证据，至少六年记录；会员免费副本之外按有无主医及同意分流 | 证据须机关认可，doctorCopy限传真或电子，无主医时通知机关并列本市或邻市参保人选，非主张所有未列码可付
theorem urgentFiles :
    claimFile false false true false true 6 = false ∧ claimFile true false false true false 6 = false ∧
    claimFile false true false true false 6 = true ∧ claimFile false false false false false 5 = false ∧
    freeCopy true true true false true true true = false ∧ freeCopy true false true false true false false = true ∧
    freeCopy false false true false false true false = false ∧ freeCopy false false true false false true true = true := by decide

def inhouse (listed written site calibrated controls clia qc : Bool) :=
  listed && written && site && calibrated && controls && clia && qc
def component (anatomical professional collection : Bool) := (!professional || anatomical) && !collection
--@ 6660 6661 6662 7550 7551 7552 | CHC与UCC均需授权人书面请求存档、本处操作、校准与日控、认证和质量控制；专业部分限解剖类例外，常规采备不另付 | 固定医学必要且不触及401其他排除，qc含能力验证，按相应手册第六章，各自全程条件并列
theorem labClaims :
    inhouse true true true true true true true = true ∧ inhouse true false true true true true true = false ∧
    inhouse true true false true true true true = false ∧ inhouse true true true true false true true = false ∧
    inhouse true true true true true false true = false ∧ component false true false = false ∧
    component true true false = true ∧ component true false true = false := by decide

def directLab (hospital memberId providerId nameAddress returned : Bool) :=
  if hospital then (nameAddress && returned,true) else (memberId && providerId,false)
--@ 6663 7553 6807 | CHC和UCC外送附双方识别号且不得由本处报，医院门诊外送告知处方人实验室名址并回传结果且仅转出方有权报 | 固定合格转入实验室；第二位只表示申报主体，不把前两章should强化为must
theorem whoBills :
    directLab false true true false false = (true,false) ∧ directLab false true false true true = (false,false) ∧
    directLab true false false true true = (true,true) ∧ directLab true true true false true = (false,true) := by decide

def ordinaryLab (quantity standard discounted : Nat) (uniform concurrent : Bool) :=
  if decide (40 ≤ quantity) && uniform && concurrent then standard else min standard discounted
def labRecord (order separatePrep : Bool) (years : Nat) := order && !separatePrep && decide (6 ≤ years)
--@ 6803 6804 6805 6806 | 医院门诊化验通常最低费剔除同型同时同项至少40的批量优惠；不得独计常规采备，合规书面请求，向处方人报告结果后留六年 | 同次采购同型标本，固定其余仅一种常规价格，未计算实付；记录含401.417内容
theorem bulkCut (quantity regular offer : Nat) :
    (ordinaryLab quantity regular offer true true ≠ min regular offer ↔ 40 ≤ quantity ∧ offer < regular) ∧
    ordinaryLab 45 120 60 false true = 60 ∧ labRecord true false 6 = true ∧
    labRecord true true 6 = false ∧ labRecord false false 6 = false ∧ labRecord true false 5 = false := by
  by_cases big : 40 ≤ quantity <;> simp [ordinaryLab,labRecord,big] <;> omega

def imaging (order approved equipment technician radiologist technicalOut bothOut : Bool) :=
  order && approved && ((radiologist && ((equipment && technician) || technicalOut)) || bothOut)
def chcSeparate (splitComponent sameSitting partOfOther : Bool) :=
  !splitComponent && !(sameSitting && partOfOther)
--@ 6664 6665 6666 7554 7555 | 两类中心放射总价须书面医牙请求及设备批准，内部双组件、仅技术外包、双项外包三路；CHC禁止拆件和同次附属SP另报 | 非脊医，外包须书面且有证Medicare合格，内部人员为雇用且资质足，列码现场，SP为单独程序标识
theorem imageContract :
    imaging true true true true true false false = true ∧ imaging true true false false true true false = true ∧
    imaging true true false false false false true = true ∧ imaging true true true true false false false = false ∧
    imaging false true true true true false false = false ∧ imaging true false false false false false true = false ∧
    chcSeparate true false false = false ∧ chcSeparate false true true = false ∧ chcSeparate false false true = true := by decide

def ekgClaims (written equipment atCenter home interpreted noVisit : Bool) :=
  (written && equipment && (atCenter || home), written && equipment && atCenter && interpreted && noVisit)
--@ 6667 6668 6669 | CHC心电图.452明列居家，.453(A)再限在中心。其余书面医嘱、设备、雇用医师解读及单项不报诊费均足时合取分歧恰为纯居家 | 固定心电单项，前项仅.451与.452筛选，不能独立推出可获偿，后项是再叠加.453
theorem homeTracing (written equipment atCenter home : Bool) :
    ((ekgClaims written equipment atCenter home true true).1 = true ∧
      (ekgClaims written equipment atCenter home true true).2 = false ↔
      written = true ∧ equipment = true ∧ atCenter = false ∧ home = true) := by
  cases written <;> cases equipment <;> cases atCenter <;> cases home <;> decide

def audioCheck (months reviews : Nat) (screen written listed quiet separateVisit : Bool) :=
  (screen || written) && listed && quiet && !separateVisit && decide (months ≤ 6 ∧ 2 ≤ reviews)
--@ 6670 6671 6672 | CHC纯音测听EPSDT评估听检免单独请求要求，其他须书面指征，仪器半年校准、每年两次质量评估，单做不得报诊费 | 固定人员受训、设备及记录合规，筛查只排本章请求，独立一般条件未免
theorem hearingTest :
    audioCheck 6 2 true false true true false = true ∧ audioCheck 6 2 false false true true false = false ∧
    audioCheck 7 2 false true true true false = false ∧ audioCheck 6 1 false true true true false = false ∧
    audioCheck 6 2 false true true true true = false := by decide

def medical340 (covered excluded pos notified : Bool) := covered && !excluded && !pos && notified
def applies468 (covered pharmacy office : Bool) := covered && pharmacy && !office
def oral (routine vaccine radio prior : Bool) := !routine && (prior || vaccine || radio)
--@ 6673 6675 6771 6808 6809 | 340B资格、非排除、医疗路径非药房POS及事前通知与医院药房配发可并存，办公室给药另排；CHC普通口服药授权例外仍受常规包干 | 固定覆盖机构OPA登记获准，CHC书面，医院.461(B)与.468(A)分开配发地点及计费渠道，药品实际可付另审
theorem dispensing :
    medical340 true false false true = true ∧ applies468 true true false = true ∧
    medical340 true false true true = false ∧ medical340 true true false true = false ∧
    applies468 true false true = false ∧ oral false true false false = true ∧
    oral false false true false = true ∧ oral true true true true = false ∧ oral false false false false = false := by decide

def tobacco (groups individual intake minutes : Nat) (first : Bool) :=
  decide (groups + individual ≤ 16 ∧ intake ≤ 2 ∧ (if first then 45 else 30) ≤ minutes)
def pain (sessions : Nat) (changed prior : Bool) := decide (sessions ≤ 20) || (changed && prior)
--@ 6677 6785 6679 6793 | CHC与门诊医院戒烟12月组个合16且入组至多二，个别初45后30；疼痛针刺年20以上变化和授权并用 | 固定合格人员且其他条件满足，戒烟为免授权路径、次数含本次，针刺超额只看明示可能性
theorem cycleLimits :
    tobacco 12 4 2 45 true = true ∧ tobacco 12 4 2 44 true = false ∧ tobacco 12 4 2 30 false = true ∧
    tobacco 13 4 2 30 false = false ∧ tobacco 12 4 3 30 false = false ∧ pain 20 false false = true ∧
    pain 21 true false = false ∧ pain 21 false true = false ∧ pain 21 true true = true := by decide

def teaching (condition diabetic diet diabetesBoard : Bool) := (condition && diet,diabetic && diabetesBoard)
def varnish (age : Nat) (trained supervised others enhance : Bool) :=
  let valid := decide (age < 21) && trained && supervised && !enhance
  (valid,valid && others)
--@ 6678 6680 6681 | CHC健康教育按项目分资格：护士营养与糖尿病自管认证不同；未满21涂氟另需培训及医师监督，单项不另加诊费且禁牙科增强费 | 固定注册护士、适用病况含前期糖尿病、非其他人员路径，涂氟有留证且州法允许，诊费仅指该排除
theorem nurseTasks :
    teaching true true true false = (true,false) ∧ teaching true true false true = (false,true) ∧
    varnish 20 true true false false = (true,false) ∧ varnish 20 true true true false = (true,true) ∧
    varnish 21 true true true false = (false,false) ∧ varnish 20 true true true true = (false,false) := by decide

def cares (age residence emergencyVisits minutes : Nat) (medical patternAbsent school social : Bool) :=
  decide (age < 21 ∧ residence ≤ 6) && medical &&
    (((decide (2 ≤ emergencyVisits) || patternAbsent || school) && social) || decide (120 < minutes))
--@ 6682 6820 | 两处CARES临床入口要求未满21且未连续住院超六月，医疗复杂性与风险或超两小时熟护并用，风险内协调困难证据及社会需求均要 | medical含两名儿科亚专科及至少一人治疗合格病况，急诊180日非计划，social为实际影响管理，熟护连续且居家安全所需，固定认证与余项
theorem caresThreshold (minutes : Nat) :
    (cares 20 6 2 minutes true false false false = true ↔ 120 < minutes) ∧
    cares 20 6 2 120 true false false true = true ∧ cares 20 6 1 120 true false false true = false ∧
    cares 20 6 1 120 true true false true = true ∧ cares 20 7 2 121 true true true true = false ∧
    cares 21 1 2 121 true true true true = false ∧ cares 20 6 2 121 false true true true = false := by
  simp [cares]

def emergencyLog (hand stamp record log : Bool) := (hand || stamp) && (record || log)
def observation (startEnd purpose ordering necessary recovery concurrent : Bool) :=
  startEnd && purpose && ordering && necessary && !recovery && !concurrent
def observationClaim (eligible quality logged separately : Bool) := eligible && quality && logged && separately
--@ 6770 6772 6778 6780 6783 | 合格会员急诊无需预批但须手写或时戳时长可查，转留观须起止目的及医嘱人、必要性和完整记录，常规恢复及同步治疗不得另报 | 设一次急诊后门诊留观25小时，非独立留观室，未另遇住院冲突；不推所有超24小时获付
theorem hospitalObservation :
    emergencyLog false true false true = true ∧ emergencyLog false false true true = false ∧
    observationClaim true true true (observation true true true true false false) = true ∧
    observationClaim false true true true = false ∧ observationClaim true true false true = false ∧
    observation true true true true false true = false ∧ observation true true true true true false = false ∧
    observation true false true true false false = false := by decide

def acuteIn (eligible necessary dph agreement medicare active umApplies umDone : Bool) :=
  eligible && necessary && dph && agreement && medicare && active && (!umApplies || umDone)
def acuteRate (admin date days rate : Nat) := if admin = 1 && date < 19911001 then none else some (days * rate)
--@ 6872 6874 6875 6876 6877 6878 6683 6781 | 急性住院会员、必要性与本州服务日资格，利用管理适用时必须满足，CHC与门诊相同转引；1991年10月起行政日合同日费全额 | 营业合同率外给，普通服务示例也恰为日费；行政日只用费率函数另由.415验资格，早期none表示本条日期外
theorem inpatientFee :
    acuteIn true true true true true true true false = false ∧ acuteIn true true true true true true false false = true ∧
    acuteIn true false true true true true true true = false ∧ acuteIn true true false true true true true true = false ∧
    acuteIn false true true true true true true true = false ∧ acuteRate 1 19910930 1 200 = none ∧
    acuteRate 1 19911001 2 200 = some 400 ∧ acuteRate 0 20260301 2 350 = some 700 := by decide


/- FY 2027 enacted item 4000-0601, leave eligibility supplied independently.
   A physically reserved bed cannot be assigned to a new resident. A vacant
   unreserved bed and a formally reserved bed are separate states. -/
def bedAction (chronic early qualified : Bool) (estimate : Nat) (held filed reassigned : Bool) :=
  literalOK chronic early estimate held filed && !(held && reassigned) && !(qualified && reassigned)
--@ 6893 7303 7577 | 在预算项是否适用外给、未保留也可暂空的模型下，增设不得改配并不改变留床及报账的可行投影 | 预算4000-0601作为额外约束，未计原文ID；只补禁改配，不等同于完整预算执行或宣布其他条款失效
theorem budgetProjection (chronic early qualified : Bool) (estimate : Nat) (held filed : Bool) :
    (∃ reassigned, bedAction chronic early qualified estimate held filed reassigned = true) ↔
      literalOK chronic early estimate held filed = true := by
  constructor
  · rintro ⟨r,h⟩
    simp only [bedAction,Bool.and_eq_true] at h
    exact h.1.1
  · intro h
    exact ⟨false,by simp [bedAction,h]⟩

def reassignmentCandidate (chronic early qualified : Bool) (estimate : Nat) :=
  ∃ held filed, bedAction chronic early qualified estimate held filed true = true
--@ 6893 7303 7577 | 预算禁改配改变本模型允许的改配动作当且仅当离院另符该预算项、初始期已过且预估超二十日 | 不从实际天数推定预算资格，旧模型无额外禁改配；改配前须不保留，其他返回权或禁令未进入此增量比较
theorem reassignmentDelta (chronic early qualified : Bool) (estimate : Nat) :
    (reassignmentCandidate chronic early false estimate ∧ ¬reassignmentCandidate chronic early qualified estimate) ↔
      qualified = true ∧ early = false ∧ 20 < estimate := by
  cases early <;> cases qualified <;>
    simp [reassignmentCandidate,bedAction,literalOK,requireOriginal] <;> omega

def obsGate (hour : Nat) (documented order notRoutine reimbursableOther : Bool) :=
  let basic := documented && order && notRoutine && reimbursableOther
  (basic,basic && decide (24 < hour))
--@ 6783 | 医院留观并非超过24小时即不予报销；预算把超过24小时留观列入医疗假，门诊付款门槛可过而该特别纳入条件未到的边界 | 例为符合其他要件的急性院门诊留观，仅对照预算纳入，不推.426全款适用，不由后一位推断禁改配或实际付费
theorem observationBoundary (hour : Nat) :
    ((obsGate hour true true true true).1 = true ∧ (obsGate hour true true true true).2 = false ↔ hour ≤ 24) ∧
    obsGate 25 false true true true = (false,false) := by
  simp [obsGate]

/- Route tags are chapter numbers. Zero denotes the hospital agreement. -/
inductive Department | early | home | adultDay | foster | dayPsych | dental
def chargeRoute (svc : Department) (acute : Bool) : Nat × Nat :=
  let rules := match svc with
    | .early => 440 | .home => 403 | .adultDay => 404 | .foster => 408 | .dayPsych => 417 | .dental => 420
  (rules, if acute && rules != 440 then 0 else rules)
def homeAgency (medicare requested supplied : Bool) := medicare && (!requested || supplied)
--@ 6794 6795 6796 6797 6798 6799 6776 | 六项院办服务从非急性改为急性，适用服务规范不变，付款路径只在早期干预不变；居家健康机构另须Medicare认证和应要求交证明 | 两类均已满足各自登记，精神日疗另已登记，0是医院协议而非零费率，未推服务可付
theorem routeSwitch (svc : Department) :
    (chargeRoute svc true = chargeRoute svc false ↔ svc = .early) ∧
    (chargeRoute svc true).1 = (chargeRoute svc false).1 ∧
    homeAgency false false true = false ∧ homeAgency true true false = false ∧
    homeAgency true false false = true := by
  cases svc <;> simp [chargeRoute,homeAgency]

def eiProgram (operates billing annual signed : Bool) (effective service : Nat) :=
  operates && billing && annual && signed && decide (effective ≤ service)
def speechEi (licensed ccc fellow educator assessment worksWith attended : Bool) :=
  licensed && (ccc || fellow) && attended && (!educator || (assessment && worksWith))
--@ 7355 7358 7359 7360 7361 | 本州早期干预看运作与结算规范、年度审查函和协议生效日；语言病理师执照加证书或临床见习，发展教育人员仅可协作评筛，缺席拒付 | 持续协议已完成申请，评估与入组筛查合称assessment，见习指授证前临床年，教育人员的搭档为该合格语言病理师
theorem eiSpeech :
    eiProgram true true true true 301 301 = true ∧ eiProgram true true true true 301 300 = false ∧
    eiProgram true true false true 301 302 = false ∧ eiProgram false true true true 301 302 = false ∧
    speechEi true false true false false false true = true ∧ speechEi false true false false true true true = false ∧
    speechEi true true false true true true true = true ∧ speechEi true true false true false true true = false ∧
    speechEi true true false true true false true = false ∧ speechEi true true false true true true false = false := by decide

def eiReview (mo day years : Nat) (exam interp community coordinator ratio : Bool) :=
  (decide (mo < 6) || (exam && decide (day ≤ 90))) && (interp || community) &&
  coordinator && ratio && decide (4 ≤ years)
def eiRate (usual cap : Nat) (translation travel : Bool) :=
  if translation || travel then 0 else min usual cap
--@ 7362 7363 7365 | 既有检查恰六月须90日内再查，翻译不能随时提供则须联系社区；服务协调员和人员比例记录离项后至少四年，翻译差旅不另付 | 例有语言需要、可完成体检，排除无法完成时提交尝试记录分支；含DPH资料，四年非通用销毁许可，0表示附加项
theorem eiEvidence :
    eiReview 5 91 4 false false true true true = true ∧ eiReview 6 91 4 true true false true true = false ∧
    eiReview 6 90 4 true false true true true = true ∧ eiReview 6 90 4 true false false true true = false ∧
    eiReview 6 90 3 true true false true true = false ∧ eiReview 6 90 4 true true false true false = false ∧
    eiRate 70 90 false false = 70 ∧ eiRate 100 90 false false = 90 ∧ eiRate 70 90 true false = 0 ∧
    eiRate 70 90 false true = 0 := by decide

def eiHours (previous staff duration : Nat) := decide (previous + staff * duration ≤ 10)
def eiVisit (home : Bool) (num minutes : Nat) :=
  decide (num ≤ (if home then 2 else 1) ∧ minutes ≤ 120)
--@ 7356 7364 | 多学科评估把三人同时工作误算成一人，在此前累计加一次时长不超十但累计加三倍超十时误放；同日同码居家可二次，中心个访一次 | 十二月按人时整小时核，含评估与测评，不含筛查。居家包括符合定义的托育场所，次数含本次，限每次120分钟
theorem staffClock (prior hours : Nat) :
    (eiHours prior 1 hours = true ∧ eiHours prior 3 hours = false ↔
      prior + hours ≤ 10 ∧ 10 < prior + 3 * hours) ∧
    eiHours 8 3 1 = false ∧ eiHours 8 1 1 = true ∧ eiVisit true 2 120 = true ∧
    eiVisit false 2 120 = false ∧ eiVisit true 2 121 = false := by
  simp [eiHours,eiVisit]

def continueTx (days solo groups : Nat) (renewed assessed special evidence weekly : Bool) :=
  renewed && assessed && special && evidence && weekly && decide (days ≤ 60 ∧ solo ≤ 1 ∧ groups ≤ 1)
--@ 6800 6801 6802 | 连续治疗每60天书面续转，维持治疗实际执行需特定安全或效果需要及当时记录，同类每日个访与团体可各一，另有每周记录 | 已有起初书面转诊与综合评估、合资质治疗师，.408(E)另核，天数为相邻续签间隔；不将教学另收费
theorem therapyClock :
    continueTx 60 1 1 true true true true true = true ∧ continueTx 61 1 1 true true true true true = false ∧
    continueTx 60 2 0 true true true true true = false ∧ continueTx 60 1 1 true true false true true = false ∧
    continueTx 60 1 1 true true true false true = false ∧ continueTx 60 1 1 true true true true false = false := by decide

def playCare (directed onCall multidisciplinary gameTherapy nonmedical : Bool) :=
  directed && onCall && multidisciplinary && gameTherapy && !nonmedical
def caseMeet (management legal other active noAlternative documented : Bool) :=
  management && !legal && other && active && noAlternative && documented
--@ 6810 6811 6812 6813 6817 | 医院门诊多学科和全时精神科值班，合格游戏治疗不属娱乐但非医疗项目整体仍排；跨机构个案会面还须双方参与及无替代方式并记录 | gameTherapy限指定场合以游戏替代语言表达，other为外机构专业人员面谈，legal为法庭证言；固定临床医务主管和其余资质
theorem playTherapy :
    playCare true true true true false = true ∧ playCare true true true true true = false ∧
    playCare true true true false false = false ∧ playCare true false true true false = false ∧
    playCare false true true true false = false ∧ caseMeet true false true true true true = true ∧
    caseMeet true true true true true true = false ∧ caseMeet true false true true false true = false ∧
    caseMeet true false true false true true = false ∧ caseMeet true false true true true false = false := by decide

def cansAudit (age days visits : Nat) (cert initial record reported review emergency : Bool) :=
  (emergency || decide (21 ≤ age) || (cert && initial && record && review && decide (days ≤ 90))) &&
  (!initial || reported) && (emergency || decide (visits ≤ 4))
--@ 6814 6815 6816 6818 | 未满21初评CANS与90日更新需记录与抽审，四访内计划，每次已做须上报；急诊筛查仅免必做 | 固定抽审样本且无治疗者参与审议，非急诊已治疗，visits是完成计划访次，急诊只筛查未启动治疗，reported包括所有评次
theorem cansReview :
    cansAudit 20 90 4 true true true true true false = true ∧ cansAudit 20 91 4 true true true true true false = false ∧
    cansAudit 20 90 5 true true true true true false = false ∧ cansAudit 20 90 4 true true false true true false = false ∧
    cansAudit 20 90 4 true true true true false false = false ∧ cansAudit 21 91 4 false false false false false false = true ∧
    cansAudit 20 0 0 false false false false false true = true ∧ cansAudit 20 0 0 true true true false true true = false := by decide

def sameDayMH (diagnosis individual family : Bool) (crisis : Nat) (justified : Bool) :=
  !(diagnosis && (individual || family || decide (0 < crisis))) &&
  (justified || !(individual && family || (individual || family) && decide (0 < crisis)))
--@ 6817 | 精神门诊同日个体与家庭模式允许叠加但受同周临床理由限制，诊断与任一治疗互斥，危机心理治疗可多次 | 一人一日且本周只此日，三类治疗均视为模式，其他无重复，justified含单一方法必要而不足，个案与家庭咨询不计治疗
theorem modalityConflict (diagnosis individual family : Bool) (crisis : Nat) :
    (sameDayMH diagnosis individual family crisis true = false ↔
      diagnosis = true ∧ (individual = true ∨ family = true ∨ 0 < crisis)) ∧
    sameDayMH false true true 0 false = false ∧ sameDayMH false true true 0 true = true ∧
    sameDayMH false false false 2 false = true := by
  cases diagnosis <;> cases individual <;> cases family <;> simp [sameDayMH]

/- Vision services. Optical strengths are positive hundredths of a diopter. -/
def lensTiming (start finish order delivery : Nat) (dispensing : Bool) :=
  let service := if dispensing then delivery else order
  decide (start ≤ service ∧ service ≤ finish)
def visionCare (quality member licensed active correctCode : Bool) :=
  quality && member && licensed && active && correctCode
def eyeFile (written dated signed free loggedBoth reasons fitting dispensing : Bool) :=
  written && dated && signed && free && loggedBoth && reasons && !(fitting && dispensing)
--@ 6576 6577 6578 6579 6585 6586 | 同一副镜的验配按订货日、配发按交付日核服务日参加资格；终止日在期间内会改变路径，且同人不得双取。处方须签字免费副本、记录两日及缺检事由 | 本州持牌验光师，参加首尾日含当日且从订货前持续，会员合格、质量与必要性另核，按医嘱已检查但有一项例行程序因特殊情况未作
theorem orderTiming (finish order delivery : Nat) :
    (lensTiming 0 finish order delivery false = true ∧ lensTiming 0 finish order delivery true = false ↔
      order ≤ finish ∧ finish < delivery) ∧
    visionCare true true true true true = true ∧ visionCare false true true true true = false ∧
    visionCare true false true true true = false ∧ visionCare true true false true true = false ∧
    eyeFile true true true true true true true true = false ∧ eyeFile true true true true true true true false = true ∧
    eyeFile true true true true false true false true = false ∧ eyeFile true true true true true false false true = false := by
  simp [lensTiming,visionCare,eyeFile]

def ocularPlace (dispense restricted request requestFiled consult benefit dualFile : Bool) :=
  (!restricted || dispense) && request && requestFiled && dualFile && (!dispense || (consult && benefit))
def opticalRate (hospital dispense supplier : Bool) :=
  if hospital && !dispense then 0 else if supplier then 1 else 315
--@ 6580 6587 6581 6819 | 州立护理设施内视力服务的一般排除对配发留例外，仍须指定请求、会商受益及双处留存；急性医院普通视力走协议，配发走315，光学供应商材料价格另据合同 | 设同时为州立机构和护理院，固定检查结果具备；费率另比较医院门诊、普通独立机构与供应商采购三个反事实，0医院协议1供应合同，非金额
theorem dispensingSite :
    ocularPlace true true true true true true true = true ∧ ocularPlace false true true true true true true = false ∧
    ocularPlace true true true true false true true = false ∧ ocularPlace true true true true true false true = false ∧
    ocularPlace false false true true false false true = true ∧ ocularPlace true false true true true true false = false ∧
    opticalRate true true false = 315 ∧ opticalRate true false false = 0 ∧
    opticalRate false false false = 315 ∧ opticalRate false true true = 1 := by decide

def eyePA (age : Nat) (amblyopic monocular marked : Bool) :=
  marked || (decide (21 ≤ age) && !amblyopic && !monocular)
def eyePay (limits necessary epsdt pa mandatory ic report acceptable : Bool) :=
  necessary && (limits || (epsdt && pa)) && (!mandatory || pa) && (!ic || (report && acceptable))
--@ 6582 6583 6584 | 成人聚碳酸酯片弱视或单眼免该项预批，另有指定仍需；儿童EPSDT必要性加预批可越服务上限，个案计价仍需机关认可详报证据 | 仅考察明示PA两路，IC与聚碳酸酯为并列测试，EPSDT不覆盖非服务限制、非自动许可
theorem eyeAuthorization :
    eyePA 20 false false false = false ∧ eyePA 21 false false false = true ∧
    eyePA 21 true false false = false ∧ eyePA 21 false true false = false ∧ eyePA 21 true false true = true ∧
    eyePay false true true true true true true true = true ∧ eyePay false true true false false true true true = false ∧
    eyePay true true true true true true true false = false ∧ eyePay true true false false true false true true = false := by decide

def powerTest (sphere cylinder : Nat) := decide (75 ≤ sphere ∨ 50 ≤ cylinder)
def powerBug (sphere cylinder : Nat) := decide (75 ≤ sphere ∧ 50 ≤ cylinder)
def regularPair (age months sphere cylinder : Nat) :=
  powerTest sphere cylinder && decide ((if age < 21 then 12 else 24) ≤ months)
def axisChange (cyl angle : Nat) :=
  decide ((100 ≤ cyl ∧ 3 ≤ angle) ∨ (cyl = 75 ∧ 5 ≤ angle) ∨ (cyl = 50 ∧ 10 ≤ angle))
--@ 6589 6590 | 首副镜度数析取错作合取会漏且仅漏两条单支，常规换镜按21岁分12与24月，提前改方轴位3、5、10度三档 | 单纯正度数百分之一D，常规和仅轴位变化分支分开，后者无其他度数变更，非遗失、维修、备用或EPSDT例外
theorem prescriptionXor (sphere cylinder : Nat) :
    (powerTest sphere cylinder = true ∧ powerBug sphere cylinder = false ↔
      (75 ≤ sphere ∧ cylinder < 50) ∨ (sphere < 75 ∧ 50 ≤ cylinder)) ∧
    regularPair 20 12 75 0 = true ∧ regularPair 21 12 75 0 = false ∧ regularPair 21 24 0 50 = true ∧
    axisChange 100 3 = true ∧ axisChange 75 3 = false ∧ axisChange 75 5 = true ∧
    axisChange 50 5 = false ∧ axisChange 50 10 = true := by
  simp [powerTest,powerBug,regularPair,axisChange]
  omega

def tinted (absorption : Nat) (pathology habit continueRx onlyComplaint recorded : Bool) :=
  decide (absorption ≤ 25) && (pathology || (habit && continueRx)) && !onlyComplaint && recorded
def bifocalSplit (record makeFails adjustFails impairment advanced hazard asymmetry : Bool) :=
  record && (makeFails || adjustFails || impairment || advanced || hazard || asymmetry)
--@ 6591 6592 6595 | 指定粉色片吸收至多25且病理或惯用并医嘱继续，单诉畏光不足；代双焦的两副须六选一并记录，不含隐形渐进镜 | 比较两种眼镜限制，advanced与impairment指相应适应困难，渐进型另遭排除，不是备用镜
theorem lensOptions :
    tinted 25 true false false false true = true ∧ tinted 26 true true true false true = false ∧
    tinted 25 false true true false true = true ∧ tinted 25 false true true true true = false ∧
    tinted 25 false true false false true = false ∧ tinted 25 true true true false false = false ∧
    bifocalSplit true false false false false true false = true ∧ bifocalSplit true false false false false false true = true ∧
    bifocalSplit false true true true true true true = false ∧ bifocalSplit true false false false false false false = false := by decide

def spare (error astig : Nat) (aphakia prior record : Bool) :=
  (aphakia || decide (700 < error ∨ 300 < astig)) && prior && record
def contacts (error unequal : Nat) (postOp cone extended record : Bool) :=
  (postOp || cone || decide (700 < error ∨ 300 < unequal)) && !extended && record
--@ 6593 6594 6595 | 排除白内障术后、无晶体、圆锥角膜及长戴时，备用镜与普通隐形镜资格条件差异仅在共同度数不超7D且散光和屈光参差恰一项超3D | 以百分之一D量值比较两个必要条件，备用已预批作为反事实控制，实际不得由此倒推预批，非治疗性且其余预批另核
theorem lensCut (power astig anis : Nat) :
    (spare power astig false true true ≠ contacts power anis false false false true ↔
      power ≤ 700 ∧ ((astig ≤ 300 ∧ 300 < anis) ∨ (300 < astig ∧ anis ≤ 300))) ∧
    spare 701 0 false false true = false ∧ contacts 701 0 false false true true = false := by
  rw [ne_eq,Bool.eq_iff_iff]
  simp [spare,contacts]
  omega

def independentTest (member compliance active licensed cms ownNumber controls proficiency : Bool) :=
  member && compliance && active && licensed && cms && ownNumber && controls && proficiency
def labOutside (temporary unavailable wholly qualifyingParent homeLicense clia general : Bool) :=
  (temporary || unavailable || (wholly && qualifyingParent)) && homeLicense && clia && general
--@ 6561 6562 6563 6564 6565 6575 | 本州同主检验室须分别登记、合格会员、质量控制及全专业能力验证；州外临时需求、州内无替或合格州内机构全资子公司，仍须所在地执照认证及一般州外规则 | 固定无医院关联、州外另足登记，temporary含.450.109所述需要，unavailable由机关判定，general独立核.109与其他限制
theorem labBorders :
    independentTest true true true true true true true true = true ∧
    independentTest true true true true true false true true = false ∧
    independentTest true true true true true true true false = false ∧
    independentTest false true true true true true true true = false ∧
    labOutside false false true true true true true = true ∧ labOutside false false false true true true true = false ∧
    labOutside true false false false true true true = true ∧ labOutside false true false false true true true = true ∧
    labOutside false true true true true true false = false := by decide

def labScope (necessary infertility diagnostic full epsdt pa : Bool) :=
  necessary && (!infertility || diagnostic) && (full || (epsdt && pa))
def panelPay (performed requested : Bool) := !performed && !requested
def priceLab (unlisted ic description : Bool) :=
  if unlisted || ic then (if description then some 1 else none) else some 320
--@ 6566 6567 6568 6572 6573 6574 | 独立化验必要且不育检测须诊断用途，儿童免服务限制另需授权；组合已做或被请求任一即禁拆，未列及IC均需说明转个案 | 其他排除与资质合规，full只指一般服务限制，panel为确属组合项目；定价1为个案考量320为费表，不推金额
theorem labPricing :
    labScope true true true true false false = true ∧ labScope true true false true false false = false ∧
    labScope false false false false true true = false ∧ labScope true false false false true true = true ∧
    labScope true false false false true false = false ∧ panelPay true false = false ∧ panelPay false true = false ∧
    priceLab false false false = some 320 ∧ priceLab true false false = none ∧ priceLab false true true = some 1 := by decide

def testRecord (workdays years : Nat) (whoId both access : Bool) :=
  whoId && both && access && decide (workdays ≤ 1 ∧ 6 ≤ years)
def referredBill (hospital referring testing : Bool) :=
  if hospital then !testing else !referring
--@ 6569 6571 6807 | 同一检验由独立机构转出时转出方禁报，医院门诊转出则仅转出方可报。两套申报主体筛选共同允许的仅为双不报；独立路径一天回传，双留六年 | 切换转出主体的反事实，非同时适用；独立转出确实无能力，全资子公司合址保存兼可调取，时钟为完工后工作日及向处方人报告后年数
theorem referralInversion (referring testing : Bool) :
    (referredBill true referring testing = true ∧ referredBill false referring testing = true ↔
      referring = false ∧ testing = false) ∧
    testRecord 1 6 true true true = true ∧ testRecord 2 6 true true true = false ∧
    testRecord 1 5 true true true = false ∧ testRecord 1 6 true true false = false := by
  cases referring <;> cases testing <;> decide

def dialysis (eligible general active licensed medicare separateNum : Bool) :=
  eligible && general && active && licensed && medicare && separateNum
def threeFees (usual filed cap : Nat) := min usual (min filed cap)
--@ 6834 6835 6836 6837 | 同主的本州院外透析点仍需各有专号、当日参加、执照及Medicare，收费上界若漏实际报额会且仅会在其严格低于另两档时抬高 | 均在州内营业，会员资格与450分核，usual为通常价，cap为费表，未把最高额当实际给付
theorem dialysisCeiling (usual filed cap : Nat) :
    (threeFees usual filed cap < min usual cap ↔ filed < usual ∧ filed < cap) ∧
    dialysis true true true true true true = true ∧ dialysis true true true true true false = false ∧
    dialysis true true true true false true = false ∧ dialysis false true true true true true = false ∧
    dialysis true false true true true true = false := by
  simp [threeFees,dialysis]
  omega

def hearingSite (outside licensed asha general member independent employed risk easier custom : Bool) :=
  licensed && asha && general && member && (if outside then risk || easier || custom else independent && employed)
def hearingCost (ic time skill severity third practice : Bool) (usual filed cap : Nat) :=
  if ic then (if time && skill && severity && third && practice then some 1 else none)
  else some (threeFees usual filed cap)
--@ 6839 6841 6842 6843 6844 6845 | 听力中心州内非医院且专业人员不分报，州外返州危险、外州更可及或通常跨州三路；两地仍需州证、ASHA及450.212，常规三价取低，IC另核五因素 | 固定听力服务，employed指具资质且不另账，非劳动关系，easier为机关据医学意见判断；个案输出1表示资料齐非金额
theorem hearingBorders :
    hearingSite false true true true true true true false false false = true ∧
    hearingSite false true true true true false true true true true = false ∧
    hearingSite true true true true true false false false false true = true ∧
    hearingSite true true true true true false false false false false = false ∧
    hearingSite true true false true true true true true true true = false ∧
    hearingCost false false false false false false 80 57 64 = some 57 ∧
    hearingCost true true true true true false 80 57 64 = none ∧
    hearingCost true true true true true true 80 57 64 = some 1 := by decide

def speechClaim (solo groups years : Nat) (stopped auth direct evalDay written effective weekly : Bool) :=
  (decide (solo + groups ≤ 35) && !stopped || auth) && direct && !evalDay &&
    written && effective && weekly && decide (4 ≤ years)
--@ 6846 6848 6849 6850 6851 | 十二月语疗个别加团体超35或第三方停付继续即需预批，评估当日不另付治疗；被监督者服务排除，转诊与疗效、每周记录、至少四年分别检验 | 其他指定PA及排除已核，每类型当日各至多一次，转诊为完整书面，四年自服务日且不排除通则加严
theorem speechClaimCut :
    speechClaim 30 5 4 false false true false true true true = true ∧
    speechClaim 31 5 4 false false true false true true true = false ∧
    speechClaim 30 5 4 true false true false true true true = false ∧
    speechClaim 31 5 4 true true true false true true true = true ∧
    speechClaim 31 5 4 true true true true true true true = false ∧
    speechClaim 31 5 4 true true false false true true true = false ∧
    speechClaim 31 5 4 true true true false true false true = false ∧
    speechClaim 31 5 3 true true true false true true true = false := by decide

def acuPlan (member billing active licensed needles dry : Bool) :=
  if member && billing && active && licensed && needles && !dry then some 317 else none
def acuRecord (years : Nat) (report writtenReferral ongoing plan : Bool) :=
  report && writtenReferral && (!ongoing || plan) && decide (6 ≤ years)
--@ 7401 7402 7403 7404 7405 7406 7409 7412 | 本州持证针刺为合格会员服务，干针不走317；首次电话不能取代书面报告，病历需转诊及多次时更新计划，服务后至少六年 | 固定疼痛治疗、其余排除和授权另足，needles为金属针刺，dry为刺激肌结干针，report含定期复评，317只指费表
theorem acuPractice :
    acuPlan true true true true true false = some 317 ∧ acuPlan true true true true true true = none ∧
    acuPlan false true true true true false = none ∧ acuPlan true true false true true false = none ∧
    acuRecord 6 true true true true = true ∧ acuRecord 6 false true true true = false ∧
    acuRecord 6 true false false false = false ∧ acuRecord 6 true true true false = false ∧
    acuRecord 5 true true true true = false := by decide

def acuYear (count : Nat) (pa epsdt otherWithin : Bool) :=
  (decide (count ≤ 20) || pa) && (otherWithin || (epsdt && pa))
def acuContest (elapsed : Nat) (modified denied written : Bool) :=
  (modified || denied) && written && decide (elapsed ≤ 30)
--@ 7407 7410 7411 | 针刺日历年总量20以上需预批，EPSDT免其他服务限制也需预批；修改或拒绝均可在收到通知后30日内书面请求听证 | 一般内州有医学必要，count含本次，otherWithin仅为服务限制，未计其他规则的延期或通知无效
theorem acuReview :
    acuYear 20 false false true = true ∧ acuYear 21 false true true = false ∧ acuYear 21 true false true = true ∧
    acuYear 20 false true false = false ∧ acuYear 21 true true false = true ∧
    acuContest 30 true false true = true ∧ acuContest 30 false true true = true ∧
    acuContest 31 true false true = false ∧ acuContest 30 false true false = false := by decide

/- Compare the general frequency screen on its own with the same screen
   plus just the axis branch of .428(D), on qualifying prescriptions. -/
def earlyAxis (age months sphere cylinder rotation : Nat) :=
  regularPair age months sphere cylinder ||
    (powerTest sphere cylinder && axisChange cylinder rotation)
def axisExposed (age months sphere cylinder rotation : Nat) :=
  (sphere ≥ 75 ∨ cylinder ≥ 50) ∧ months < (if age < 21 then 12 else 24) ∧
    ((100 ≤ cylinder ∧ 3 ≤ rotation) ∨ (cylinder = 75 ∧ 5 ≤ rotation) ∨ (cylinder = 50 ∧ 10 ≤ rotation))
--@ 6589 6590 | 同一批正度数处方加入改方轴位提前换镜后结果全不变，恰当且仅当没有达最低度数、未到通常换镜月数且轴位变动达对应档位者 | 仅比较一般筛选与加入法定例外的程序，非历史修法；固定原处方有效、除轴位外度数不变，其他特殊情形不在域内
theorem samePrescriptions (candidates : Nat → Nat → Nat → Nat → Nat → Prop) :
    (∀ a m s c r, candidates a m s c r →
      regularPair a m s c = earlyAxis a m s c r) ↔
    ¬∃ a m s c r, candidates a m s c r ∧ axisExposed a m s c r := by
  have cut (a m s c r : Nat) :
      regularPair a m s c ≠ earlyAxis a m s c r ↔ axisExposed a m s c r := by
    rw [ne_eq,Bool.eq_iff_iff]
    simp [regularPair,earlyAxis,powerTest,axisChange,axisExposed]
    omega
  constructor
  · rintro h ⟨a,m,s,c,r,mem,boundary⟩
    exact ((cut a m s c r).mpr boundary) (h a m s c r mem)
  · intro h a m s c r mem
    apply Classical.byContradiction
    intro diff
    exact h ⟨a,m,s,c,r,mem,(cut a m s c r).mp diff⟩
end MA.Providers57.Providers
#print axioms MA.Providers57.Providers.custodyRoutes
#print axioms MA.Providers57.Providers.lookupLoss
#print axioms MA.Providers57.Providers.facilityReview
#print axioms MA.Providers57.Providers.contracted
#print axioms MA.Providers57.Providers.custodyStaff
#print axioms MA.Providers57.Providers.targetCsp
#print axioms MA.Providers57.Providers.partnered
#print axioms MA.Providers57.Providers.initialAccess
#print axioms MA.Providers57.Providers.eachSite
#print axioms MA.Providers57.Providers.leave
#print axioms MA.Providers57.Providers.transferCut
#print axioms MA.Providers57.Providers.nonMedical
#print axioms MA.Providers57.Providers.plansOnInspection
#print axioms MA.Providers57.Providers.travelRates
#print axioms MA.Providers57.Providers.planning
#print axioms MA.Providers57.Providers.discoveryVsEvent
#print axioms MA.Providers57.Providers.cspContinuity
#print axioms MA.Providers57.Providers.aroundClock
#print axioms MA.Providers57.Providers.newProvider
#print axioms MA.Providers57.Providers.reportRoutes
#print axioms MA.Providers57.Providers.supervisionSplit
#print axioms MA.Providers57.Providers.decliningExam
#print axioms MA.Providers57.Providers.doulaExperience
#print axioms MA.Providers57.Providers.visitLimit
#print axioms MA.Providers57.Providers.doulaHearing
#print axioms MA.Providers57.Providers.clinicalProviders
#print axioms MA.Providers57.Providers.consultDefinition
#print axioms MA.Providers57.Providers.dualPay
#print axioms MA.Providers57.Providers.pactTesting
#print axioms MA.Providers57.Providers.clinicalRecords
#print axioms MA.Providers57.Providers.rateCeiling
#print axioms MA.Providers57.Providers.wardExample
#print axioms MA.Providers57.Providers.bedCut
#print axioms MA.Providers57.Providers.temporalRepair
#print axioms MA.Providers57.Providers.accountingOnly
#print axioms MA.Providers57.Providers.equalHospitalClass
#print axioms MA.Providers57.Providers.priorVisit
#print axioms MA.Providers57.Providers.hospitalPairs
#print axioms MA.Providers57.Providers.psychSites
#print axioms MA.Providers57.Providers.borderAndRoom
#print axioms MA.Providers57.Providers.inpatientStages
#print axioms MA.Providers57.Providers.planningClocks
#print axioms MA.Providers57.Providers.youthReport
#print axioms MA.Providers57.Providers.longWait
#print axioms MA.Providers57.Providers.priorConditions
#print axioms MA.Providers57.Providers.youthfulGap
#print axioms MA.Providers57.Providers.extensionCut
#print axioms MA.Providers57.Providers.unchangedBy93
#print axioms MA.Providers57.Providers.nestedCaps
#print axioms MA.Providers57.Providers.backFromAcute
#print axioms MA.Providers57.Providers.outsideCare
#print axioms MA.Providers57.Providers.itemized
#print axioms MA.Providers57.Providers.reviewParties
#print axioms MA.Providers57.Providers.planningStaff
#print axioms MA.Providers57.Providers.dayProgram
#print axioms MA.Providers57.Providers.dayFees
#print axioms MA.Providers57.Providers.reviewNotExit
#print axioms MA.Providers57.Providers.psychDayEntry
#print axioms MA.Providers57.Providers.dayDeadlines
#print axioms MA.Providers57.Providers.delayedExam
#print axioms MA.Providers57.Providers.outpatientReview
#print axioms MA.Providers57.Providers.clinicalXor
#print axioms MA.Providers57.Providers.cansDifference
#print axioms MA.Providers57.Providers.distinctLocations
#print axioms MA.Providers57.Providers.communityVisit
#print axioms MA.Providers57.Providers.urgentAccess
#print axioms MA.Providers57.Providers.sharedSupervision
#print axioms MA.Providers57.Providers.residentYear
#print axioms MA.Providers57.Providers.referralSequence
#print axioms MA.Providers57.Providers.separateChecks
#print axioms MA.Providers57.Providers.oneBundle
#print axioms MA.Providers57.Providers.substance
#print axioms MA.Providers57.Providers.residential
#print axioms MA.Providers57.Providers.otherStateHealth
#print axioms MA.Providers57.Providers.languageBoundary
#print axioms MA.Providers57.Providers.serviceMix
#print axioms MA.Providers57.Providers.onPremises
#print axioms MA.Providers57.Providers.backup
#print axioms MA.Providers57.Providers.groupException
#print axioms MA.Providers57.Providers.maternity
#print axioms MA.Providers57.Providers.mixedPurpose
#print axioms MA.Providers57.Providers.choiceRights
#print axioms MA.Providers57.Providers.consentTime
#print axioms MA.Providers57.Providers.correctForm
#print axioms MA.Providers57.Providers.abortionReferral
#print axioms MA.Providers57.Providers.comprehensive
#print axioms MA.Providers57.Providers.annual
#print axioms MA.Providers57.Providers.agencyVoice
#print axioms MA.Providers57.Providers.diagnosticPayment
#print axioms MA.Providers57.Providers.urgentClinic
#print axioms MA.Providers57.Providers.urgentFiles
#print axioms MA.Providers57.Providers.labClaims
#print axioms MA.Providers57.Providers.whoBills
#print axioms MA.Providers57.Providers.bulkCut
#print axioms MA.Providers57.Providers.imageContract
#print axioms MA.Providers57.Providers.homeTracing
#print axioms MA.Providers57.Providers.hearingTest
#print axioms MA.Providers57.Providers.dispensing
#print axioms MA.Providers57.Providers.cycleLimits
#print axioms MA.Providers57.Providers.nurseTasks
#print axioms MA.Providers57.Providers.caresThreshold
#print axioms MA.Providers57.Providers.hospitalObservation
#print axioms MA.Providers57.Providers.inpatientFee
#print axioms MA.Providers57.Providers.budgetProjection
#print axioms MA.Providers57.Providers.reassignmentDelta
#print axioms MA.Providers57.Providers.observationBoundary
#print axioms MA.Providers57.Providers.routeSwitch
#print axioms MA.Providers57.Providers.eiSpeech
#print axioms MA.Providers57.Providers.eiEvidence
#print axioms MA.Providers57.Providers.staffClock
#print axioms MA.Providers57.Providers.therapyClock
#print axioms MA.Providers57.Providers.playTherapy
#print axioms MA.Providers57.Providers.cansReview
#print axioms MA.Providers57.Providers.modalityConflict
#print axioms MA.Providers57.Providers.orderTiming
#print axioms MA.Providers57.Providers.dispensingSite
#print axioms MA.Providers57.Providers.eyeAuthorization
#print axioms MA.Providers57.Providers.prescriptionXor
#print axioms MA.Providers57.Providers.lensOptions
#print axioms MA.Providers57.Providers.lensCut
#print axioms MA.Providers57.Providers.labBorders
#print axioms MA.Providers57.Providers.labPricing
#print axioms MA.Providers57.Providers.referralInversion
#print axioms MA.Providers57.Providers.dialysisCeiling
#print axioms MA.Providers57.Providers.hearingBorders
#print axioms MA.Providers57.Providers.speechClaimCut
#print axioms MA.Providers57.Providers.acuPractice
#print axioms MA.Providers57.Providers.acuReview
#print axioms MA.Providers57.Providers.samePrescriptions
