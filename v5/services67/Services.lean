import Std
namespace MA.Services67.Services
-- https://www.mass.gov/regulations/101-CMR-41100-rates-for-certain-placement-support-and-shared-living-services
-- https://www.mass.gov/regulations/101-CMR-41200-rates-for-family-transitional-support-services
-- https://www.mass.gov/regulations/101-CMR-41400-rates-for-family-stabilization-services
-- https://www.mass.gov/regulations/101-CMR-41500-rates-for-community-based-day-support-services
-- https://www.mass.gov/regulations/101-CMR-41700-rates-for-certain-elder-care-services
-- https://www.mass.gov/regulations/101-CMR-42200-rates-for-disability-programs-and-services
-- https://www.mass.gov/regulations/101-CMR-42300-rates-for-certain-in-home-basic-living-supports
-- https://www.mass.gov/regulations/101-CMR-61300-health-safety-net-eligible-services
-- https://www.mass.gov/regulations/102-CMR-100-enforcement-standards-and-definitions-for-licensure-or-approval
-- https://www.mass.gov/regulations/104-CMR-2700-licensing-and-operational-standards-for-mental-health-facilities
-- https://www.mass.gov/regulations/104-CMR-2800-licensing-and-operational-standards-for-community-services
-- https://www.mass.gov/regulations/104-CMR-2900-application-for-dmh-services-referral-service-planning-and-appeals
-- https://www.mass.gov/regulations/104-CMR-3000-fiscal-administration
-- https://www.mass.gov/regulations/104-CMR-3200-investigation-and-reporting-responsibilities
-- https://www.mass.gov/regulations/112-CMR-300-interpreter-services-for-the-deaf-and-hard-of-hearing-procedures-and-structures-for-the-provision-of-interpreters-for-the-deaf-and-hard-of-hearing-by-state-agencies
-- https://www.mass.gov/regulations/112-CMR-600-criminal-offender-record-checks
-- https://www.mass.gov/regulations/118-CMR-1400-filing-objections-and-administrative-review
-- https://www.mass.gov/regulations/118-CMR-1500-department-and-employer-registry-related-hiring-and-retention-procedures
-- https://www.mass.gov/regulations/118-CMR-400-screening-of-reports-and-referrals-to-other-agencies
-- https://www.mass.gov/regulations/118-CMR-700-protective-services

--@ 1535 1537 1538 | 精神健康部门直接或签约社区服务，设施代申可有授权或合理认为无申请能力且已请监护。住所、临床、需要和资源均是普通核准必要条件 | 限成人适格类别，排PASRR特殊评估及危急临时服务。第一列代申，第二列另在已受理情况下检一般实质门，不据此推必付
theorem agencyFiling :
  let f := fun (department contract permission capacity petition home clinical need funded : Bool) =>
    ((department || contract) && (permission || (!capacity && petition)),home && clinical && need && funded)
  f false true false false true true true true false = (true,false) ∧
  f true false false true true true true true true = (false,true) ∧
  f false false true true false false true true true = (false,false) := by decide

--@ 1539 1540 1541 1545 | 个案管理与社区服务各生一份书面计划要求。普通指派后二十工作日内评估，特需期可获调整，社区计划须有可量指标及转衔方案 | 无一般延期，有特需时主任依法改为三十工作日。社区与个案管理独立，第二、三列为评估及社区内容合规
theorem dualPlans :
  let f := fun (managed community critical criteria transition : Bool) (lag : Nat) =>
    (managed && community,!managed || decide (lag ≤ if critical then 30 else 20),!community || (criteria && transition))
  f true true false true true 21 = (true,false,true) ∧
  f true true true false true 21 = (true,true,false) ∧
  f false true false true false 33 = (false,true,false) ∧ f true false false false false 20 = (false,true,true) := by decide

--@ 1542 1546 | 两计划收件后二十日未拒绝或未异议分别推定接受；若均及时部分拒绝，仍可适当即行已接受部分。个案另须告知五工作日内会面权 | 固定同日送达有权者，拒绝与异议同义实例。不拒部分明示接受且适合，即行权能与整体推定分开。末列为拟会面是否在个案期限内
theorem concurrence :
  let f := fun (reject meet : Nat) (accepted suitable : Bool) =>
    (decide (20 < reject),accepted && suitable,decide (meet ≤ 5))
  f 20 5 true true = (false,true,true) ∧ f 21 6 true false = (true,false,false) ∧
  f 7 6 true true = (false,true,false) := by decide

--@ 1543 1544 1547 | 个案计划自最近实质修改起一年复核，修改原则上须接受，合同合规或严重或迫切威胁例外。社区计划即使未到年也可因请求须复核 | 已认定修改有必要，限无其他服务周期，社区无其他变化，时点为整月，两个复核期限独立。非免告知
theorem reviewRequests :
  let f := fun (individual localMonths : Nat) (ok contract severe immediate request : Bool) =>
    (decide (12 ≤ individual),ok || contract || severe || immediate,decide (12 ≤ localMonths) || request)
  f 9 6 false true false false true = (false,true,true) ∧
  f 12 4 false false false true false = (true,true,false) ∧
  f 4 12 false false false false false = (false,false,true) := by decide

--@ 1548 1550 | 重新认定不再符临床或需要任一项进入转衔，两种申诉路径分别保留；有效申诉未结前转衔延后 | 已依程序重新认定，非自愿退出。输出为临床和需要争点及当前能否越过上诉等待门，不推当天离开
theorem postponed :
  let f := fun (clinical need filed ended : Bool) =>
    (!clinical,!need,(!clinical || !need) && (!filed || ended))
  f true false true false = (false,true,false) ∧ f false true true true = (true,false,true) ∧
  f false false false false = (true,true,true) ∧ f true true false false = (false,false,false) := by decide

--@ 1549 1548 | 正式自请退出获同意或经合理劝留仍坚持，应退出。无通知脱离则另须认定重联无望及主任同意。情势变更再申请虽推定临床符合，恢复仍取决于需要和可用 | 初次皆已适格，努力与过程已记录，第二列不重复核临床条件，仅设情势变化且无反证。主任认可按两种情况分别给定
theorem discharge :
  let f := fun (formal concurs persists futile needed available : Bool) =>
    let exited := if formal then concurs || persists else futile && concurs
    (exited,exited && needed && available)
  f true false true false true false = (true,false) ∧ f false false true true true true = (false,false) ∧
  f false true false true true true = (true,true) ∧ f true true false false false true = (true,false) := by decide

--@ 1514 1532 | 受托住所由提供者持有产权原则需证。幼教另管者无重复许可，非冲突条款仍适用。仅担保租约须书证且有正当理由可检查 | 州内受托有住户、排其他豁免及纯州办，限产权人或仅作担保两种互斥状态。担保例另固定非幼教
theorem leasedSite :
  let f := fun (owned school conflict cause : Bool) =>
    (owned && !school,!school || !conflict,!owned && !school,!owned && !school && cause)
  f true true false true = (false,true,false,false) ∧
  f true true true false = (false,false,false,false) ∧
  f false false false true = (false,true,true,true) ∧
  f true false false true = (true,true,false,false) := by decide

--@ 1516 1523 | 接受服务本身不剥夺投票权。把任何监护误当明示限制，恰漏成年有监护且未明限者；有协助意愿时受影响者另需该意愿 | 只测28.03明文例外，未裁实际选民资格或监护令效力。已另具选民资格，所求协助合理且中立无胁迫，无另行司法失能认定，测18岁以上个人财务能力推定
theorem ballotSupport (age : Nat) (guardian explicitLimit wants : Bool) :
    let financial := 18 ≤ age
    let voting := financial ∧ ¬(guardian = true ∧ explicitLimit = true)
    let blanket := financial ∧ guardian = false
    ((voting ∧ ¬blanket) ↔ 18 ≤ age ∧ guardian = true ∧ explicitLimit = false) ∧
    ((voting ∧ wants = true ∧ ¬blanket) ↔ 18 ≤ age ∧ guardian = true ∧ explicitLimit = false ∧ wants = true) ∧
    (voting → financial) := by
  cases guardian <;> cases explicitLimit <;> cases wants <;> simp

--@ 1515 1516 1517 1524 | 生活体验有风险不当然排除，限不致不合理危及安全。因依法投诉报复即进虐待列举并有主任报告和人权委员会转查 | 本例有依法投诉。报复或故意过失行为致严重危险作为仅有两类虐待指控，投诉均针对服务；不预断调查结果，末项为需审查转查的指控
theorem complaintDefense :
  let f := fun (unreasonable reprisal culpable serious : Bool) =>
    (!unreasonable,reprisal,reprisal || (culpable && serious))
  f false true false false = (true,true,true) ∧
  f true false true true = (false,false,true) ∧ f false false false true = (true,false,false) := by decide

--@ 1517 1518 | 非紧急或未满足特别条件阻断身体约束。用于惩罚或员工方便独立列为虐待，不因紧急一项满足即豁免 | 仅比较法定禁止与滥用标签，输入为依法确认属于本条情形，既有决策合法性不从部分门槛反推
theorem safeguards :
  let f := fun (urgent conditions punishment convenience : Bool) =>
    (!urgent || !conditions,punishment || convenience)
  f true false true false = (true,true) ∧ f false false false false = (true,false) ∧
  f true false false true = (true,true) ∧ f true true false false = (false,false) := by decide

--@ 1519 1525 1522 | 适用的用药服务须有并实施书面制度，适当同意或法院令分开；档案书面制度也不能替代每人实际建档 | 已定服务范围与其他合规条件，仅查书面且实施、许可根据和档案。不是操作规范
theorem records :
  let f := fun (policy implemented consent order filePolicy filed : Bool) =>
    (policy && implemented,consent || order,filePolicy && filed)
  f true false true false true true = (false,true,true) ∧
  f true true false true true false = (true,true,false) ∧
  f true true false false false true = (true,false,false) := by decide

--@ 1520 | 非雇员及非承包人不得被要求做必要运营或经常照护；住户日常家务可要求，计划内监督职业训练仅允许参加 | 所涉工种互斥，另适用的劳动标准仍保留。末项为训练通道要件，不推出可强制
theorem voluntary :
  let f := fun (resident housekeeping planned supervised : Bool) =>
    (!(resident && housekeeping),planned && supervised)
  f true true true false = (false,false) ∧ f true false true true = (true,true) ∧
  f false false false true = (true,false) := by decide

--@ 1526 1527 | 居所须满足相应分类标准；需监督与需身体协助两类均非独立自保类。直接归受损类可免安置前测试，不能推广至部分受损类 | 已由法定分类程序认定，受损与部分受损互斥。仅比安置前文件与设施合规义务，不对具体个人分类
theorem placement :
  let f := fun (full partialLoss adapted tested : Bool) =>
    (!(full || partialLoss) || adapted,full || tested)
  f true false true false = (true,true) ∧ f false true true false = (true,false) ∧
  f false true false true = (false,true) ∧ f false false false true = (true,true) := by decide

--@ 1528 1529 1530 | 成人与青年危机服务在十八岁相交，恰须两许可类别和两组其他条件各足，不能硬编码互斥。十二岁仍属第三类 | 年龄按实足周岁，限有同一场址的一证多类，临床与其他适用条件为独立给定。只证可受理路径，非同时收治或当然获准
theorem ageOverlap (age : Nat) (first second adult youth : Bool) :
    let a := 18 ≤ age ∧ first = true ∧ adult = true
    let b := 13 ≤ age ∧ age ≤ 18 ∧ second = true ∧ youth = true
    let c := age ≤ 12
    ((a ∧ b) ↔ age = 18 ∧ first = true ∧ second = true ∧ adult = true ∧ youth = true) ∧
    (c → ¬a ∧ ¬b) ∧ (age = 12 → c) := by
  dsimp; grind

--@ 1528 1531 1532 1533 | 多类别可在同址一证，跨址则每址申请。全年每日接收义务逐服务适用，续证须提前九十日，机关逾期与旧证持续可并存 | 两址各独立危机服务且两址均有成人及青年类别，均已有证，无其他失效原因。非闰年仅看整日接收，续期两项只针对首址，未及时申请时不推证效
theorem licenseMatrix :
  let f := fun (licenses left right lead elapsed : Nat) (acted : Bool) =>
    let late := !acted && decide (90 < elapsed)
    (decide (licenses = 2),decide (365 ≤ left ∧ 365 ≤ right),decide (90 ≤ lead),late,late && decide (90 ≤ lead))
  f 1 365 365 90 91 false = (false,true,true,true,true) ∧
  f 2 365 364 89 80 false = (true,false,false,false,false) ∧
  f 2 365 365 91 90 true = (true,true,true,false,false) := by decide

--@ 1534 | 逐址至少年检，正当理由允许无预告，拒绝适法检查可作停撤事由。查储物空间不等于查个人物品 | 仅合法授权人，假定已预告或采用正当理由无预告路径，限查结构或安全的空间；禁止越界和年度频次分检
theorem inspection :
  let f := fun (visits : Nat) (cause notice belongings refused : Bool) =>
    let valid := (cause || notice) && !belongings
    (decide (0 < visits),valid,valid && refused)
  f 0 true false false true = (false,true,true) ∧
  f 1 true false true true = (true,false,false) ∧ f 2 false true false false = (true,true,false) := by decide

--@ 1565 1574 1572 | 以提交日分新旧，现版合同与纯许可项目的日常监督机关不同，同时有两者不适用许可兜底。单指向另一服务对象的投诉不因此进入职员责任程序 | 限区域内非自营、非儿童专项项目，投诉直接提交部门。未达界日输出旧制待查。职员过错指构成或助成危险、违法或不人道条件
theorem complaintScope :
  let f := fun (date : Nat) (contract licensed againstRecipient staffFault : Bool) =>
    let covered := decide (20211126 ≤ date) && (contract || licensed)
    (covered && contract,covered && licensed && !contract,covered && (!againstRecipient || staffFault))
  f 20211125 true true false true = (false,false,false) ∧
  f 20211126 true true true false = (true,false,false) ∧
  f 20220201 false true true true = (false,true,true) ∧
  f 20230201 true false false false = (true,false,true) := by decide

--@ 1567 1568 1573 | 两址张贴与入组书面告知不能替代职员给表、主动提供帮助及应要求实际协助。立即口报负责人仍不替代独立适用的法定报告 | 当前项目职员得知客户要求投诉且有理由认为危险，另已明确有一法定报告义务。负责人后续制表和法定时限另核，书面含有权代表
theorem independentReporting :
  let f := fun (sites : Nat) (written form offer wanted aided oral filed statute : Bool) =>
    (decide (sites = 2) && written,form && offer && (!wanted || aided),(oral || filed) && statute)
  f 2 true true true false false true false false = (true,true,false) ∧
  f 1 true true true true false true false true = (false,false,true) ∧
  f 2 false true true true true false true true = (false,true,true) := by decide

--@ 1566 1568 1571 | 人权委员会提原投诉或提交介入通知即取得当事人身份，书面请求可取经删节卷宗并能及时求复议，不能仅此提客户上诉。非当事人投诉者取得决定摘要 | 客户存活，另列普通投诉者与客户，互无代理。均书面请求，复议及上诉理由合格且无宽限，天数从收到原决定计，未复议也能上诉。全卷路径不排部分取得
theorem committeeRights :
  let f := fun (client committee filed intervened : Bool) (days : Nat) =>
    let party := client || (committee && (filed || intervened))
    (party,filed && !party,party && decide (days ≤ 10),client && decide (days ≤ 10))
  f false true false true 10 = (true,false,true,false) ∧
  f false true true false 11 = (true,false,false,false) ∧
  f false false true false 3 = (false,true,false,false) ∧
  f true false false false 10 = (true,false,true,true) := by decide

--@ 1570 1568 | 补查漏重要事实可作为具体申诉理由。仅略过同行审查豁免卷不触犯阅卷要求。加查后十天出决定与通常三十天按不同起点 | 忽略重要事实与查阅相关卷宗是否完整分别给定。仅测列举首项理由之一，其余理由排除。加查获指示并如期完成，无延期
theorem appealReview :
  let f := fun (peer omitted material extra : Bool) (receipt report decision : Nat) =>
    (!omitted || peer,material,decide (decision ≤ if extra then report + 10 else receipt + 30))
  f true true false false 1 0 31 = (true,false,true) ∧
  f false true true true 1 26 36 = (false,true,true) ∧
  f false false true true 1 13 24 = (true,true,false) := by decide

--@ 5954 5955 5956 | 翻译转介受理范围宽于州行政部门强制适用范围，公立高校适用鼓励路径，私人亦能申请 | 固定申请已交中央转介服务。0普通行政机关，1公立高校，2私人，排除司法及其他主体。不推免费或获派
theorem interpreterScope (kind : Nat) (domain : kind ≤ 2) :
    let process := kind = 0 ∨ kind = 1 ∨ kind = 2
    let required := kind = 0
    let voluntary := kind = 1
    process ∧ ((process ∧ ¬required) ↔ voluntary ∨ kind = 2) ∧
    (voluntary → ¬required) := by dsimp; omega

--@ 5955 5957 5958 | 个人已获批准且具备所需资质仍不能用员工或分包履行手语合同；定期费率复查与有须调整时征询并考虑意见分别测试 | 州机关经委员会合同购买手语服务，其余采购条件满足。知能培训等标准汇为一项；征询含列明组织或继受者。仅看必要条件
theorem interpreterContract :
  let f := fun (approved training staff subcontract review need consulted : Bool) =>
    (approved && training && !staff && !subcontract,review && (!need || consulted))
  f true true true false true false false = (false,true) ∧
  f true true false true true true false = (false,false) ∧
  f true true false false false false false = (true,false) ∧
  f true true false false true true true = (true,true) := by decide

--@ 6220 6221 | 初次申请删除已列名记录以入册满五年，须同时主张两项利益均不再要求排除。申请即触发通知，有监护人另通知 | 年数指完整周年。无先前申请，只看规范格式、优势证据标准已采用的首次申请，通知数量限一名末任雇主、各主体不同，不由资格推删除
theorem removal :
  let f := fun (years : Nat) (population general filed guardian : Bool) =>
    (decide (5 ≤ years) && population && general, if !filed then 0 else if guardian then 4 else 3)
  f 4 true true false true = (false,0) ∧ f 5 true false false true = (false,0) ∧
  f 5 true true true true = (true,4) ∧ f 6 true true true false = (true,3) := by decide

--@ 6222 | 受害人就调查结论请求复议可单凭证据不足；仅程序违反还须有合理可能实质受损。排除项切断两种路径 | 受害人或有权代表，排除初筛、调查员指派、延期、管辖、已有成立认定或复审和移除决定，其余确有不利，非复议获准
theorem prejudice (excluded defect prejudiceRisk unsupported : Bool) :
    let allowed := !excluded && ((defect && prejudiceRisk) || unsupported)
    let tooBroad := !excluded && (defect || unsupported)
    (tooBroad = true ∧ allowed = false) ↔
      excluded = false ∧ defect = true ∧ prejudiceRisk = false ∧ unsupported = false := by
  cases excluded <;> cases defect <;> cases prejudiceRisk <;> cases unsupported <;> decide

--@ 6223 | 数据有误异议要求具体说明，双方不一致要把异议随争议数据披露，拒绝查阅异议另计收信后三十日。善意迟延不免行政穷尽 | 数据主体书面提出，两个假想程序并列，未获延长，输出依次为内容异议随附、拒绝异议及时、司法救济未穷尽绝对抗辩。限列明诉因
theorem disclosure :
  let f := fun (specific dispute release exhausted : Bool) (days : Nat) =>
    (specific && dispute && release,decide (days ≤ 30),!exhausted)
  f true true true false 31 = (true,false,true) ∧
  f false true true false 30 = (false,true,true) ∧ f true false true true 32 = (false,false,false) := by decide

--@ 6224 6228 6229 | 许可、签约或资助任一可纳入名册监管。常规复核可索取非明显无关材料，有合规疑虑可另调查，核身份请求须答 | 在职或拟聘照护人员与其适格雇主。定期复核及身份确认请求已作，疑虑来源不限，首项仅看定期调取。末项只指确认身份所需资料
theorem identityRequest :
  let f := fun (licensed contract funded irrelevant doubts requested : Bool) =>
    let covered := licensed || contract || funded
    (covered && !irrelevant,covered && doubts,covered && requested)
  f true false false true false true = (false,false,true) ∧
  f false true false false true false = (true,true,false) ∧
  f false false true true true true = (false,true,true) ∧
  f false false false false true true = (false,false,false) := by decide

--@ 6241 6242 6246 6247 | 信息不足应立即补取；完整信息下照护人责任要素可由任一严重伤害或当然虐待满足。无管辖仍应努力转介，疑涉犯罪另送专组 | 限法定残障人，未命中特别转介路径。管辖以三因素均满足为本例判准。犯罪有合理理由是独立已知量，即使照护人身份仍待查
theorem screening :
  let f := fun (enough caretaker physical emotional inherent criminal : Bool) =>
    let factors := caretaker && (physical || emotional || inherent)
    (!enough,enough && factors,enough && !factors,criminal)
  f false false false true false true = (true,false,false,true) ∧
  f true false true false false true = (false,false,true,true) ∧
  f true true false false true false = (false,true,false,false) ∧
  f true true false true false false = (false,true,false,false) := by decide

--@ 6261 6262 6264 6265 | 已报告确需保护且未结案仍要监测；服务对象拒绝或监护失当可要求向法院申请，不能从须申请推出已无拒绝权 | 限普通保护计划，拒绝或无法同意与监护人无法、不愿、涉案或未尽最佳利益分别给定。拒绝权仅指本条明文，法院命令限正在依令实施。结案后只核监测
theorem protective :
  let f := fun (needed openCase refuses cannot guardianIssue incapacitated order : Bool) =>
    (needed && openCase,needed && openCase && (refuses || cannot || guardianIssue),!incapacitated && !order)
  f true true true false false false false = (true,true,true) ∧
  f true true false true false true false = (true,true,false) ∧
  f true true false false true false true = (true,true,false) ∧
  f true false false false false false false = (false,false,true) := by decide

--@ 1551 | 紧急金钱管理能力评估依法免预告后，十四日内须复评且至少提前七日书面和口头通知，首日后发通知晚于第七日无解 | 按同一规则计算经过日数，紧急原因已说明且记档，后续正常评估，其他保障已足，无期限顺延，两通知均不早于紧急评估日
theorem secondReview (written oral : Nat) :
    (∃ d : Nat, written + 7 ≤ d ∧ oral + 7 ≤ d ∧ d ≤ 14) ↔ max written oral ≤ 7 := by
  constructor
  · rintro ⟨d,h,j,k⟩; omega
  · intro h; exact ⟨14,by omega⟩

--@ 1555 | 直属机构服务部收支超额形成患者用途基金，委员会至少两名非雇员，年报须双送。赤字不产生负基金 | 只计本年超额，排期初余额。委员会已含规定各群体，年报内容齐全。金额同单位，审批及患者小额自用权另核
theorem canteen :
  let f := fun (income cost outside : Nat) (deputy committee : Bool) =>
    (income - cost,decide (2 ≤ outside),deputy && committee)
  f 300 210 2 true false = (90,true,false) ∧
  f 300 300 1 true true = (0,false,true) ∧ f 300 310 3 true true = (0,true,true) := by decide

--@ 1554 1556 | 核准费率设施住宿与社区项目住房不同途径。设施费账单发出后二十一日和社区收费通知后三十日不能交换，社区另须及时先争议 | 机构或项目各为部门自营或签约。社区限非个别采购、非过渡、非另案合并计费，排除未成年人和列明临时项目；七日按收到变更通知，后续内部与地区调解已尽，书面理由足，无逾期受理
theorem twoCharges :
  let f := fun (facility minor respite : Bool) (first commissioner : Nat) =>
    (facility && decide (commissioner ≤ 21),
     !facility && !minor && !respite && decide (first ≤ 7 ∧ commissioner ≤ 30))
  f true false false 5 22 = (false,false) ∧ f false false false 7 22 = (false,true) ∧
  f false false false 8 30 = (false,false) ∧ f true true false 6 21 = (true,false) ∧
  f false true false 5 22 = (false,false) ∧ f false false true 5 22 = (false,false) := by decide

def monthly (wages other cost : Nat) : Nat :=
  min (2 * wages + 3 * other) (min (4 * cost) (4 * (wages + other - 200)))

--@ 1556 | 经常性收入中工资按半、其余按四分之三，再限成本并留二百。若误将工资也按四分之三，结果相同恰为工资零或成本或留存上限已不高于正确初算值 | 整美元输入，四分之一美元输出，使用非负顺次封顶解释。无其他减免或更严上限，仅有经常性收入分支，不含无收入而有资产分支
theorem housingInvariant (w other cost : Nat) :
    (monthly w other cost = monthly 0 (w + other) cost ↔
      w = 0 ∨ 4 * cost ≤ 2 * w + 3 * other ∨ 4 * (w + other - 200) ≤ 2 * w + 3 * other) ∧
    monthly 300 0 900 = monthly 0 300 900 ∧ monthly 600 0 900 < monthly 0 600 900 := by
  unfold monthly
  omega

--@ 1557 | 设施正式离院或连续未经准假六个月与社区无意返回的离开不同。设施满一年、项目至少六十日的留存门不得通用 | 只测个人物品确已遗留时定义与最低留存期，不推可出售。月份自未经准假起，满年与经过日数自依定义离院或离开起，通知及其他法律另计
theorem belongings :
  let f := fun (facility formal noReturn year : Bool) (absent days : Nat) =>
    let left := if facility then formal || decide (6 ≤ absent) else noReturn
    (left,left && (if facility then year else decide (60 ≤ days)))
  f true false true false 5 0 = (false,false) ∧ f true false false false 8 60 = (true,false) ∧
  f true true false true 0 366 = (true,true) ∧ f false false true false 0 60 = (true,true) ∧
  f false false false false 0 61 = (false,false) := by decide

--@ 1558 | 儿童精神服务附加费调整异议自拟调整函寄出十五工作日内附各项理由与全套支持文件。支付自决定函寄出三十日内，非自收到 | 已属适格缴费人、无宽延、书面。两段以各自法定单位算，分别测试即使是否及时仍已出决定的案例
theorem adjustment :
  let f := fun (objection mail received paid : Nat) (grounds papers : Bool) =>
    (decide (objection ≤ 15) && grounds && papers,decide (paid ≤ mail + 30),decide (paid ≤ received + 30))
  f 15 31 34 63 true true = (true,false,true) ∧
  f 16 31 34 61 true true = (false,true,true) ∧ f 15 31 34 60 true false = (false,true,true) := by decide

--@ 5960 5961 5966 5967 5968 | 定期服务志愿者有潜在无人监督接触即须核查，其他人员扩大须认证加裁量。无记录证明四十五工作日内作适合依据且须存档，开工另须已核准 | 限州听障委员会资助或运营项目，按112卷独立文本。无记录书面结果已回，按经过工作日第一至四十五日含末日，不保证此后无效或允许跳过其他核查
theorem suitability :
  let f := fun (contact cert extend cleared recorded : Bool) (days : Nat) =>
    let covered := contact || (cert && extend)
    (covered,covered && decide (days ≤ 45),covered && !cleared,covered && !recorded)
  f true false false false true 45 = (true,true,true,false) ∧
  f false true false true true 45 = (false,false,false,false) ∧
  f false true true true false 46 = (true,false,false,true) ∧
  f false false true false false 1 = (false,false,false,false) := by decide

--@ 5969 5970 5971 5976 | B表所列无武器入室罪与C表所列事后从犯进入附加复核的年限门分别十年和五年。有十六岁以下含当龄或以六十五岁以上含当龄为主不能豁免；准予豁免仍须复核 | 固定有潜在无人监督接触，单一既判且C类已排可变归类问题，无其他书面评估路径。自最终处分计。最后输出只核附加复核步骤，不作聘用结论
theorem exemptions :
  let f := fun (tableB : Bool) (yrs youngest : Nat) (mainlyOld granted review : Bool) =>
    let ageGate := decide (16 < youngest) && !mainlyOld
    let gate := (granted && ageGate) || decide ((if tableB then 10 else 5) ≤ yrs)
    (ageGate,gate,gate && review)
  f true 5 17 false false true = (true,false,false) ∧
  f false 5 17 false false true = (true,true,true) ∧
  f true 10 16 false false false = (false,true,false) ∧
  f true 4 17 false true false = (true,true,false) ∧
  f false 4 22 true false true = (false,false,false) := by decide

--@ 5972 5973 5974 | 一般统计定期复核与积极记录员工被指伤害客户的即时报告并行。决定依据依要求另交，披露记录仍限获认证者 | 只核112卷原文的指定人员报告、复核和记录披露必要条件，不把报告等同于披露完整记录。统计复核已到期，未计罚则
theorem oversight :
  let f := fun (periodic positive allegation request certified sends : Bool) =>
    let immediate := positive && allegation
    (periodic,immediate,immediate && request,!sends || certified)
  f false true true false false true = (false,true,false,false) ∧
  f true true true true false false = (true,true,true,true) ∧
  f true false true false true true = (true,false,false,true) := by decide

--@ 6244 | 六十岁起与十八岁以下的法定转介都不吸收长期照护机构分支。若错用互斥分派，精确漏件域是机构内年龄两端 | 限118卷4.05(1)即时分送，按定义已属长期设施的住民或患者。假设年龄优先只送一处，不断言现实漏报
theorem parallelReferral (years : Nat) (resident : Bool) :
    let youth := years < 18
    let older := years ≥ 60
    let onlyHealth := resident = true ∧ ¬youth ∧ ¬older
    ¬(older ∧ youth) ∧ ((resident = true ∧ ¬onlyHealth) ↔
      resident = true ∧ (years < 18 ∨ years ≥ 60)) := by
  dsimp
  grind

--@ 6244 6248 | 多机关照护的成人案件须选接触足够且最高效者。并行调查不当然触发暂停通知，先行或取代则须通知 | 委员会已选定外部受转机关并进入成人保护调查。监督另核，只比选任及干预步骤，刑事移送另核
theorem intervention :
  let f := fun (contacts best joint first replaceCase : Bool) =>
    (contacts && best,joint || replaceCase || first,first || replaceCase)
  f true false false false false = (false,false,false) ∧
  f true true true false false = (true,true,false) ∧
  f true true false true false = (true,true,true) ∧
  f false true false false true = (false,true,true) := by decide

--@ 590 591 592 | 旧照护规则中持批准书者也属持证人。生效前一刻有效者遇生效日不得仅因换制失效；适用时应有包括残障在内的反歧视书面声明 | 按102卷历史版本，限1997年5月1日的过渡门，旧无终止事由不依赖续期。被停撤、获新许可或明拒后仅表示不再援过渡。次列仅测获保护旧证的声明欠缺
theorem priorApproval :
  let f := fun (license approval stopped issued express required statement : Bool) =>
    let continued := (license || approval) && !stopped && !issued && !express
    (continued,continued && required && !statement)
  f false true false false false true false = (true,true) ∧
  f true false false true false true false = (false,false) ∧
  f false true false false true true true = (false,false) ∧
  f true false false false false false false = (true,false) := by decide

--@ 593 594 | 家庭日托儿童在场时经常出入者即使不是同户成员也进入不利行为背景标准。日常合理时段检查与投诉检查授权有别 | 102卷历史文本，固定办公机构员工、受规制项目和合理时点，不测违法认定。出入者非申请人、经营者或助理。投诉已收，末列仅核专门授权
theorem daycare :
  let f := fun (household regular present authorized : Bool) =>
    (household || (regular && present),true,authorized)
  f false true true false = (true,true,false) ∧
  f false true false true = (false,true,true) ∧ f true false false false = (true,true,false) := by decide

--@ 596 597 | 限拟罚款并已送制裁通知，复议七日与正式听证答辩二十一日分列。及时复议不延履行期限且不免制裁通知张贴 | 102卷历史文本，同日送达两种告知，复议合格式，听证申请及答辩同日，按给定经过日计，张贴显著性另足。未推逾期自动放弃
theorem postedNotice :
  let f := fun (reconsider hearing actual due : Nat) (posted : Bool) =>
    (decide (reconsider ≤ 7),decide (hearing ≤ 21),decide (actual ≤ due) && posted)
  f 7 22 9 8 true = (true,false,false) ∧ f 8 21 8 8 false = (false,true,false) ∧
  f 7 21 8 8 true = (true,true,true) := by decide

--@ 1498 1499 | 第七类青少年机构初次十三至十八岁，已在内满十九岁可另获准完成。只持第六类成人单元收治未成年人许可不能代替第七类 | 限须证合同项目，自愿身份，其他适用条件及必经部门同意既定，无适当较小限制替代。只测许可、年龄及既有个案例外
theorem residentialAge :
  let f := fun (seven : Bool) (age : Nat) (previous approval : Bool) =>
    (seven && !previous && decide (13 ≤ age ∧ age ≤ 18),seven && previous && approval && decide (age = 19))
  f true 18 false false = (true,false) ∧ f false 17 false true = (false,false) ∧
  f true 19 false true = (false,false) ∧
  f true 19 true true = (false,true) ∧ f true 19 true false = (false,false) := by decide

--@ 1499 1505 | 公校适龄青少年入机构后计划分别考量特教方案或一般教育需求。项目设在州立医院地界或与住院单元同楼即另须分设三类空间 | 两个教育分支均已认适宜，服务计划其他条件已足。末列只核项目、厨房、就餐三类设施，非空间安全评价
theorem schoolPlan :
  let f := fun (special plan needs grounds building : Bool) (separateKinds : Nat) =>
    ((if special then plan else needs),!(grounds || building) || decide (separateKinds = 3))
  f true false true true false 3 = (false,true) ∧ f false false true false true 2 = (true,false) ∧
  f false true false false false 0 = (false,true) ∧ f true true false true true 3 = (true,true) := by decide

--@ 1503 | 机构间转移须接收方主任批准。成年自愿非紧急另要书面同意与提前六日通知；紧急即时转移另看后二十四小时 | 成人自愿身份，排附条件自愿和有效免通知。紧急指主任认定危及安全健康生命且原设施无法恰当处置，须立即转移，其他通知要求另核
theorem transferNotice :
  let f := fun (approved danger unable consent : Bool) (days hours : Nat) =>
    let urgent := danger && unable
    approved && (if urgent then decide (hours ≤ 24) else consent && decide (6 ≤ days))
  f true true false false 0 10 = false ∧ f true true true false 0 24 = true ∧
  f false true true false 0 18 = false ∧ f true false false true 6 0 = true ∧
  f true true true false 0 25 = false := by decide

def hardshipBand (r : Nat) : Option Nat :=
  if r ≤ 2050 then some 10 else
  if r ≤ 3050 then some 15 else
  if r ≤ 4050 then some 20 else
  if r ≤ 6050 then some 30 else
  if 6051 < r then some 40 else none

--@ 563 | 医疗困难费用比例档按十分之一百分点网格给定，逐字表恰在贫困线605.1%缺档。两侧明确为30和40 | 只检2024固定文本及2026官网同一表，不假定政策实际按此网格舍入。缺行不推拒付、更不赋零
theorem exactGrid (r : Nat) :
    (hardshipBand r = none ↔ r = 6051) ∧
    hardshipBand 6050 = some 30 ∧ hardshipBand 6052 = some 40 := by
  refine ⟨?_,by decide,by decide⟩
  unfold hardshipBand
  grind

def passes (pct income bills : Nat) : Bool := decide (pct * income < 100 * bills)
def fill (candidate r : Nat) : Nat := (hardshipBand r).getD candidate

--@ 563 | 若向左或向右补表，严格超额门结论不同恰为缺档且费用大于三成而不超过四成，等于四成仅左补通过 | 同额单位，自付费用已属可计项目且相关材料齐备，居民、次数和其他资格另满足。具体例以贫困线千分之一为一单位，收入6051、费用2000
theorem gapDecision (r income bills : Nat) :
    (passes (fill 30 r) income bills ≠ passes (fill 40 r) income bills ↔
      r = 6051 ∧ 30 * income < 100 * bills ∧ 100 * bills ≤ 40 * income) ∧
    passes (fill 30 6051) 6051 2000 = true ∧ passes (fill 40 6051) 6051 2000 = false := by
  refine ⟨?_,by decide,by decide⟩
  by_cases h : r = 6051
  · subst r
    change (passes 30 income bills ≠ passes 40 income bills ↔ _)
    simp [passes]
    omega
  · obtain ⟨v,hv⟩ : ∃ v, hardshipBand r = some v := by
      cases e : hardshipBand r with
      | none => exact False.elim (h ((exactGrid r).1.mp e))
      | some v => exact ⟨v,rfl⟩
    simp [h,fill,hv]

--@ 560 563 | 十二个月内仅可两次困难申请，收入不超405%须另收一般申请决定。材料齐后协助者五工作日内提交，否则不能就本来可付账单催收 | 当地居民，完整困难申请，全额条件另查。一般申请决定已含完整提交。是否本来可付为独立反事实，按收款请求含账单和电话在内，非全面债务免除
theorem filingProtection :
  let f := fun (prior ratio lag : Nat) (determined payable collection : Bool) =>
    (decide (prior < 2),decide (4050 < ratio) || determined,decide (5 < lag) && payable && collection)
  f 1 4050 5 false false true = (true,false,false) ∧
  f 1 4051 6 false true true = (true,true,true) ∧
  f 2 4000 6 true false true = (false,true,false) ∧ f 0 4050 6 true true false = (true,true,false) := by decide

--@ 559 560 561 564 | HSN限合格急性医院或社区中心。符合其他条件时，急诊坏账仅前者可报，紧急护理坏账可两类；均不能替其他付款人或报非必要服务 | 只看2024年4月1日起该文本一般门。急诊与紧急护理为不同服务；另行各足服务场所、病人、无保险、未付、收款程序及证明，非免赔额及共同负担
theorem badDebtGate :
  let f := fun (date : Nat) (hospital center emergency other necessary : Bool) =>
    decide (20240401 ≤ date) && necessary && !other && (hospital || (center && !emergency))
  f 20240401 true false true false true = true ∧
  f 20240401 false true true false true = false ∧
  f 20240501 false true false false true = true ∧ f 20240501 false true false true true = false ∧
  f 20240501 true false true false false = false ∧ f 20240331 true false false false true = false := by decide

--@ 564 565 | 急诊坏账服务后一百二十天才可核销，另须持续催收一百二十日，核销后九十日内交。催收晚起使服务时钟不充分，逾千元未退件另须挂号终告 | 非低收入无保险，急性医院通常路径，催收连续合格，从服务日零计。前两门均以已满计算；实际未履行挂号等其他要求仍不能申报
theorem writeOff :
  let f := fun (start write file amount : Nat) (returned : Bool) =>
    (decide (120 ≤ write),decide (start + 120 ≤ write),decide (write ≤ file ∧ file ≤ write + 90),
      decide (1000 < amount) && !returned)
  f 1 120 210 1000 false = (true,false,true,false) ∧
  f 3 123 214 1001 false = (true,true,false,true) ∧
  f 4 124 214 1200 true = (true,true,true,false) := by decide

--@ 566 | 低收入患者可以被请求而不能被强制预付，金额同时受免赔额两成与五百元约束。余款恰千元仍须至少一年免息且月最低款不超二十五，超过须至少两年 | 美元整数，非困难另一路，给定余款为实际付后正数。末列仅测明确计划要求，不作两年路径有无其他月限推断
theorem deposits :
  let f := fun (deductible ask balance months minimum : Nat) (compulsory interest : Bool) =>
    (!compulsory && decide (5 * ask ≤ deductible ∧ ask ≤ 500),
     !interest && if balance ≤ 1000 then decide (12 ≤ months ∧ minimum ≤ 25) else decide (24 ≤ months))
  f 2500 500 1000 40 25 false false = (true,true) ∧
  f 2500 500 1000 40 25 true false = (false,true) ∧
  f 2200 441 1001 23 25 false false = (false,false) ∧
  f 3500 501 1000 40 26 false false = (false,false) := by decide

def twoChecks (m h : Nat) : Prop := m ≤ 1750 ∧ h ≤ 1750
def oneLimit (m h : Nat) : Prop := m + h ≤ 1750

--@ 560 561 | 成人常规牙科同一财政年两项目分别设顶与新版合并设顶，单看任一项目都有且只有0至1750美元，合看删去恰为单项各足而合计超额者 | 当年原余额完整、整数美元给付候选，先MassHealth后HSN，21岁以上非DDS，均普通计入且不得超付，HSN另属合格中心非重复项目。区间只指限额门，分别设顶为假设审查器，非旧法
theorem dentalProjection (v m h : Nat) :
    ((∃ s, twoChecks v s) ↔ v ≤ 1750) ∧ ((∃ s, oneLimit v s) ↔ v ≤ 1750) ∧
    ((∃ s, twoChecks s v) ↔ v ≤ 1750) ∧ ((∃ s, oneLimit s v) ↔ v ≤ 1750) ∧
    (oneLimit m h → twoChecks m h) ∧
    ((twoChecks m h ∧ ¬oneLimit m h) ↔ m ≤ 1750 ∧ h ≤ 1750 ∧ 1750 < m + h) := by
  unfold twoChecks oneLimit
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩
  all_goals first | (rintro ⟨s,hs⟩; omega) | (intro hv; exact ⟨0,by omega⟩) | omega

--@ 560 561 | 两路候选金额分别可在0到各自给定界内取整、再截1750。合并限制完全冗余当且仅当截后两界之和不超1750。两路都取900即失效 | 候选矩形纯粹是检查输入假设，不用独立性推真实申请。金额非费率表匹配结论，零允许该路无支付。按2026文本，排DDS及特殊项目
theorem dentalBox (p q : Nat) :
    ((∀ m h, m ≤ p → h ≤ q → twoChecks m h → oneLimit m h) ↔
      min p 1750 + min q 1750 ≤ 1750) ∧ twoChecks 900 900 ∧ ¬oneLimit 900 900 := by
  unfold twoChecks oneLimit
  refine ⟨⟨?_,?_⟩,by decide⟩
  · intro h
    exact h (min p 1750) (min q 1750) (by omega) (by omega) (by omega)
  · intros; omega

--@ 560 561 | 仅测新文本已经达到上限的拒付条款，先前两路之和已达而本路未达时，只查本路会漏掉拒付门 | 先前金额按官方确定同一年度累计，待申为合格中心的普通计入正额，其他条件均满足。不解过渡期，不从未达推应全付或分付，日期只取服务日
theorem reached (age date earlier hsn : Nat) :
    let scope := 21 ≤ age ∧ 20260801 ≤ date
    let full := scope ∧ 1750 ≤ earlier + hsn
    let limited := scope ∧ 1750 ≤ hsn
    ((full ∧ ¬limited) ↔ 21 ≤ age ∧ 20260801 ≤ date ∧ hsn < 1750 ∧ 1750 ≤ earlier + hsn) ∧
    ((limited → full) ∧ 1750 ≤ 900 + 850 ∧ 850 < 1750) := by
  dsimp
  omega

--@ 401 402 404 | 政府购买紧急寄养安置在该版按服务日适用，儿童至二十二岁且不超过四十五日，不能由有费率推已获授权；已属提供者还须按要求提供共同控制实体的相关成本记录 | 仅检紧急寄养家庭定义的年龄和期间、购买授权和成本查阅。其他资格已足，记录与报告成本相关，非全部账簿
theorem shelter :
  let f := fun (date age days : Nat) (purchased approved common requested : Bool) =>
    let rate := purchased && decide (20260701 ≤ date ∧ age ≤ 22 ∧ days ≤ 45)
    (rate,rate && approved,common && requested)
  f 20260701 22 45 true false true true = (true,false,true) ∧
  f 20260630 22 45 true true true false = (false,false,false) ∧
  f 20260702 22 46 true true true true = (false,false,true) ∧
  f 20261013 23 44 true true false true = (false,false,false) := by decide

--@ 406 407 408 456 416 417 418 | 家庭过渡及残障项目外转的是弹性经费管理服务，转往家庭稳定费表。管理交易按2084美分，过渡项目经费本金另按实际证据个案核定 | 按PDF双栏重组名称，选择单次管理且费用充足，政府购买、其他资金及审批已足，单列未抵减的合格本金。低于各自服务日起点只标本版不管
theorem flexibleRoute :
  let f := fun (date invoice : Nat) (transition admin : Bool) =>
    if date < (if transition then 20260701 else 20260101) then none
    else if admin then some (414,2084)
    else if transition then some (412,invoice) else none
  f 20260701 5700 true true = some (414,2084) ∧
  f 20260701 5700 true false = some (412,5700) ∧
  f 20260101 5700 false true = some (414,2084) ∧
  f 20260630 5700 true true = none := by decide

--@ 409 419 459 | 过渡、稳定与残障提供者各自受书面补件后二十一日约束。三笔同日提交同时及时的最晚日由最早请求决定 | 已分别承担三项目报告义务，文件各异且均已被书面要求，首日已归一，提交不早于全部请求。未推共享履行或自动处罚
theorem parallelReports (family stable disability sent : Nat) :
    (sent ≤ family + 21 ∧ sent ≤ stable + 21 ∧ sent ≤ disability + 21 ↔
      sent ≤ min family (min stable disability) + 21) ∧
    ((sent ≤ max family (max stable disability) + 21 ∧
        ¬(sent ≤ family + 21 ∧ sent ≤ stable + 21 ∧ sent ≤ disability + 21)) ↔
      min family (min stable disability) + 21 < sent ∧ sent ≤ max family (max stable disability) + 21) := by omega

--@ 421 423 461 463 | 社区日间与居家支持分属不同强度表。共同适用后各一单位，日间A级高于D级，居家相反。两处均由A改D合计只差24美分 | 政府购买，每单位十五分钟，按美分；指定等级为各自独立输入，不代表同等需求。报价足够，无抵扣或调整。两表适用日分开
theorem assignedLevel :
  let f := fun (date : Nat) (aDay aHome : Bool) =>
    (if 20250701 ≤ date then (if aDay then 1649 else 576) else 0) +
    (if 20260701 ≤ date then (if aHome then 1254 else 2303) else 0)
  f 20260701 true true = 2903 ∧ f 20260701 false false = 2879 ∧
  f 20260701 true true - f 20260701 false false = 24 ∧
  f 20260630 true true = 1649 ∧ f 20260701 true false = 3952 ∧ f 20260701 false true = 1830 := by decide

def intakeFee (service quote : Nat) (direct recorded online : Bool) : Nat :=
  if direct && recorded && !online && decide (20260101 ≤ service) then
    min quote (if 20270101 ≤ service then 17816 else 8524)
  else 0

--@ 431 432 433 | 老年保护报告受理一件，按两版费表同一报价跨年，金额不变恰为非直接录入或举报人自助网上提交或报价不超8524美分 | 固定有资质的ASAP机构为适格客户，报价指有效取低基数，无其他付款抵扣。不含其他类型受理和费用。比较2026年末和2027年1月1日公布表，非本轮已经生效的断言
theorem intakeInvariant (quote : Nat) (direct recorded online : Bool) :
    (intakeFee 20261231 quote direct recorded online = intakeFee 20270101 quote direct recorded online ↔
      direct = false ∨ recorded = false ∨ online = true ∨ quote ≤ 8524) ∧
    intakeFee 20270101 20000 true true false - intakeFee 20261231 20000 true true false = 9292 ∧
    intakeFee 20270101 10000 true true false = 10000 := by
  refine ⟨?_,by decide,by decide⟩
  cases direct <;> cases recorded <;> cases online <;> simp [intakeFee] <;> omega
end MA.Services67.Services
#print axioms MA.Services67.Services.agencyFiling
#print axioms MA.Services67.Services.dualPlans
#print axioms MA.Services67.Services.concurrence
#print axioms MA.Services67.Services.reviewRequests
#print axioms MA.Services67.Services.postponed
#print axioms MA.Services67.Services.discharge
#print axioms MA.Services67.Services.leasedSite
#print axioms MA.Services67.Services.ballotSupport
#print axioms MA.Services67.Services.complaintDefense
#print axioms MA.Services67.Services.safeguards
#print axioms MA.Services67.Services.records
#print axioms MA.Services67.Services.voluntary
#print axioms MA.Services67.Services.placement
#print axioms MA.Services67.Services.ageOverlap
#print axioms MA.Services67.Services.licenseMatrix
#print axioms MA.Services67.Services.inspection
#print axioms MA.Services67.Services.complaintScope
#print axioms MA.Services67.Services.independentReporting
#print axioms MA.Services67.Services.committeeRights
#print axioms MA.Services67.Services.appealReview
#print axioms MA.Services67.Services.interpreterScope
#print axioms MA.Services67.Services.interpreterContract
#print axioms MA.Services67.Services.removal
#print axioms MA.Services67.Services.prejudice
#print axioms MA.Services67.Services.disclosure
#print axioms MA.Services67.Services.identityRequest
#print axioms MA.Services67.Services.screening
#print axioms MA.Services67.Services.protective
#print axioms MA.Services67.Services.secondReview
#print axioms MA.Services67.Services.canteen
#print axioms MA.Services67.Services.twoCharges
#print axioms MA.Services67.Services.housingInvariant
#print axioms MA.Services67.Services.belongings
#print axioms MA.Services67.Services.adjustment
#print axioms MA.Services67.Services.suitability
#print axioms MA.Services67.Services.exemptions
#print axioms MA.Services67.Services.oversight
#print axioms MA.Services67.Services.parallelReferral
#print axioms MA.Services67.Services.intervention
#print axioms MA.Services67.Services.priorApproval
#print axioms MA.Services67.Services.daycare
#print axioms MA.Services67.Services.postedNotice
#print axioms MA.Services67.Services.residentialAge
#print axioms MA.Services67.Services.schoolPlan
#print axioms MA.Services67.Services.transferNotice
#print axioms MA.Services67.Services.exactGrid
#print axioms MA.Services67.Services.gapDecision
#print axioms MA.Services67.Services.filingProtection
#print axioms MA.Services67.Services.badDebtGate
#print axioms MA.Services67.Services.writeOff
#print axioms MA.Services67.Services.deposits
#print axioms MA.Services67.Services.dentalProjection
#print axioms MA.Services67.Services.dentalBox
#print axioms MA.Services67.Services.reached
#print axioms MA.Services67.Services.shelter
#print axioms MA.Services67.Services.flexibleRoute
#print axioms MA.Services67.Services.parallelReports
#print axioms MA.Services67.Services.assignedLevel
#print axioms MA.Services67.Services.intakeInvariant
