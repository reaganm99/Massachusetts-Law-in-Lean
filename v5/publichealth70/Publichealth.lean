import Std
namespace MA.Publichealth70.Publichealth
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section209
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section94A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section8
-- https://www.mass.gov/regulations/105-CMR-10000-determination-of-need
-- https://www.mass.gov/regulations/105-CMR-12300-tanning-facilities
-- https://www.mass.gov/regulations/105-CMR-12400-provision-of-thyroid-blocking-agents
-- https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-15800-licensure-of-adult-day-health-programs
-- https://www.mass.gov/regulations/105-CMR-16400-licensure-of-substance-use-disorder-treatment-programs
-- https://www.mass.gov/regulations/105-CMR-18000-the-operation-approval-and-licensing-of-clinical-laboratories
-- https://www.mass.gov/regulations/105-CMR-30000-reportable-diseases-surveillance-and-isolation-and-quarantine-requirements
-- https://www.mass.gov/regulations/105-CMR-30900-safe-driving
-- https://www.mass.gov/regulations/105-CMR-31500-cremation-of-bodies-received-from-outside-massachusetts
-- https://www.mass.gov/regulations/105-CMR-36000-tuberculosis-treatment-unit-standards-for-admission-treatment-and-discharge
-- https://www.mass.gov/regulations/105-CMR-36500-standards-for-management-of-tuberculosis-outside-hospitals
-- https://www.mass.gov/regulations/105-CMR-40000-state-sanitary-code-chapter-i-general-administrative-procedures
-- https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
-- https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
-- https://www.mass.gov/regulations/105-CMR-48000-minimum-requirements-for-the-management-of-medical-or-biological-waste-state-sanitary-code-chapter-viii
-- https://www.mass.gov/regulations/105-CMR-50000-good-manufacturing-practices-for-food
-- https://www.mass.gov/regulations/105-CMR-59000-state-sanitary-code-chapter-x-minimum-sanitation-standards-for-food-establishments
-- https://www.mass.gov/regulations/105-CMR-60500-approved-manual-choke-saving-procedures
-- https://www.mass.gov/regulations/105-CMR-66100-regulations-implementing-mgl-c270-s22
-- https://www.mass.gov/regulations/105-CMR-70000-implementation-of-mgl-c94c
-- https://www.mass.gov/regulations/105-CMR-72000-list-of-interchangeable-drug-products
-- https://www.mass.gov/regulations/105-CMR-72100-standards-for-prescription-format-and-security-in-massachusetts
-- https://www.mass.gov/regulations/105-CMR-72400-implementation-of-mgl-c-94d-the-controlled-substances-therapeutic-act
-- https://www.mass.gov/regulations/105-CMR-72600-temporary-placement-of-kratom-in-schedule-1-pursuant-to-mgl-c-94c-ss-2a
-- https://www.mass.gov/regulations/105-CMR-91000-licensure-of-research-institutions-using-dogs-or-cats-in-research-and-education
-- https://www.mass.gov/regulations/105-CMR-92000-establishing-a-uniform-schedule-of-assessments-for-direct-pay-patients-at-the-department-of-public-health-hospitals

--@ 1581 1582 1586 1592 | 申请实际备案比拟定日早，公告所写两个日期之较晚者可能比申请备案后三十天更晚。仅按该公告日判断必须举行听证的请求，会多收哪一段日期有精确界线 | 仅十人组已具资格并适时注册的非紧急普通申请，书面请求。真实备案日经核。起点是同一日历原点，aClose和pClose是两个第三十日逢休至下个开放日的顺延量，假定同法计算。公告文字只供登记，不直接授权延长请求
theorem noticeMismatch (filed proposed aClose pClose submitted : Nat) :
    let legal := filed + 30 + aClose
    let quoted := max legal (proposed + 30 + pClose)
    (submitted ≤ legal → submitted ≤ quoted) ∧
    ((submitted ≤ quoted ∧ ¬ submitted ≤ legal) ↔
      filed + 30 + aClose < submitted ∧ submitted ≤ proposed + 30 + pClose) ∧
    ((∀ t, t ≤ legal ↔ t ≤ quoted) ↔ proposed + pClose ≤ filed + aClose) := by
  dsimp
  refine ⟨by omega,by omega,?_⟩
  constructor
  · intro h
    have eq := h (proposed + 30 + pClose)
    omega
  · intro h t
    omega

--@ 1581 1590 1591 1592 | 备案三十日后举行的听证带来十天的另一登记窗口及两类人的评论期，不重开本句强制命令听证的请求期。预先注册与听证后注册并非同一身份门 | 正式备案日记第零日，另有按时请求并已适当公告的听证在第41日实际举行，截止日均开放。十名合资格纳税人文件齐全，为本案首次登记，登记完成当日稍后交书面请求。另列已登记当事人及一般公众书面评论；已过30日且听证尚未举行时评论是否连续开放本例不问
theorem furtherHearing :
    let f := fun (day : Nat) (allSigned written : Bool) =>
      let enrolled := allSigned && decide ((1 ≤ day ∧ day ≤ 30) ∨ (41 < day ∧ day ≤ 51))
      let partyComment := written && decide (day ≤ 30 ∨ (41 < day ∧ day ≤ 51))
      (enrolled, enrolled && written && decide (day ≤ 30),partyComment,partyComment)
    f 30 true true = (true,true,true,true) ∧
    f 30 true false = (true,false,false,false) ∧
    f 42 true true = (true,false,true,true) ∧
    f 51 false true = (false,false,true,true) ∧
    f 51 true true = (true,false,true,true) ∧
    f 52 true true = (false,false,false,false) := by decide

--@ 1592 1594 31577 | 十名纳税人已提出法定有效请求但尚未开会，未另有听证命令时，孤立采用规章行动前提会少拦截。已指令或已举行时差异消失 | 固定非紧急、在案至少三十天、各类送件评论机会均妥。valid是经单独解释确属法定请求，未从口头或迟交推出。ordered含主任裁量命令；仅比较行动前提，非实际准予申请。首列用登记当事人另交及时书面请求判是否负命令义务
theorem distinctConsequences (valid ordered held timelyRecord : Bool) :
    let regGate := ordered → held
    let lawGate := valid → held
    let combined := regGate ∧ lawGate
    (timelyRecord = true → ¬ordered → ¬(timelyRecord → ordered)) ∧
    ((regGate ∧ ¬combined) ↔ valid ∧ ¬ordered ∧ ¬held) ∧
    ((regGate ↔ combined) ↔ ¬valid ∨ ordered ∨ held) := by
  cases valid <;> cases ordered <;> cases held <;> cases timelyRecord <;> decide

--@ 1592 1614 | 十日通知既要求逐一告知全部当事人又要求在主要服务区公告。场地确实不可行才不强求区内；即使仅区内地点句被判无效，两个通知期限仍须分别满足 | 仅两名登记当事人，时间地点性质齐，日期按提前日计且末日均开放。主管已指定代表主持，地点句失效是假设，不推现实裁判
theorem separateNotices :
    let f := fun (one two publicDays : Nat) (feasible nearby invalid : Bool) =>
      let served := decide (10 ≤ min one two ∧ 10 ≤ publicDays)
      (served,served && (invalid || !feasible || nearby))
    f 10 10 10 true false false = (true,false) ∧
    f 10 10 10 false false false = (true,true) ∧
    f 10 10 10 true false true = (true,true) ∧
    f 10 9 10 true true true = (false,false) ∧
    f 11 10 9 true true true = (false,false) := by decide

--@ 1581 1585 | 经审查的所有权转移在完成审查后三十天前不能生效。书面确认另自通知发出起三十日须送达。合规证明不足被要求资助时按资本值和上一全年净收较高者的5%封顶且提前三十日通知 | 仅105 CMR 100.735本类申请，未撤销或修订且在有效期，已规定资助，已考虑外部因素及给出陈述机会。attest含双签及全部转送；三个时间门和金额门分别测试，不推出已整体生效
theorem clocksAndCeiling :
    let f := fun (elapsed receipt warning capital revenue amount : Nat) (attest : Bool) =>
      (decide (elapsed ≥ 30),attest && decide (receipt ≤ 30),
       decide (30 ≤ warning ∧ 20 * amount ≤ max capital revenue))
    f 29 30 30 900 1000 50 true = (false,true,true) ∧
    f 30 31 30 1000 900 50 true = (true,false,true) ∧
    f 30 30 29 1000 900 50 true = (true,true,false) ∧
    f 30 30 30 1000 900 51 false = (true,false,false) := by decide

--@ 2169 2170 2172 2173 | 区内学校人员的采购计数未附学校请求条件，另列三个沿海地区参与市镇则附该条件。两支企业都须提出请求且只计区外居住员工；地方自愿接收还要表决和齐全函件 | 限相互不交叠的两地假设，zone按规划和十英里共同认定，essex为Cape Ann内Essex镇且不在区内；二者都否即在全部指定辖区外。沿海项另假设市镇参与。学生、员工只看该单列分类，不计算人群去重或实际分配。地方发函已请求并载明数量和接收者，vote为函附表决证明
theorem communityScope :
    let f := fun (zone essex school ask outside vote : Bool) =>
      let place := zone || essex
      (zone || (essex && school),place && ask && outside,place && vote)
    f true false false true true false = (true,true,false) ∧
    f false true false true true true = (false,true,true) ∧
    f false true true false true true = (true,false,true) ∧
    f true false false true false true = (true,false,true) ∧
    f false false true true true true = (false,false,false) := by decide

--@ 2170 2171 | 历史分摊主体中，购电而不持股的合格私营电力公司仍在范围，市营电力机构不进该电力公司路径。分母按同期全州总用量，不按两家量之和重置 | 只核Seabrook关联分支，排另列运营人。私营为本州符合定义者，owner含部分所有权。实际份额例假设两个合格主体，数据由当时指定机关给出，单位数额整除。未主张现时仍应收或经监管机关实际课征
theorem powerCosts :
    let liable := fun (privateFirm owner buys : Bool) => privateFirm && (owner || buys)
    liable true false true = true ∧ liable true true false = true ∧
    liable false true true = false ∧ liable true false false = false ∧
    let charge := fun (total units : Nat) => 1000 * units / total
    charge 100 20 + charge 100 30 = 500 ∧ charge 50 20 + charge 50 30 = 1000 := by decide

--@ 3001 | 接触后档案五个工作日内应更新，未遂联系同样须留签注。仅设定未遂事实不凭空重置明文最近接触时钟。团队笔记须写个人参与和进展 | 限已持证或批准机构，实际接触后一次未遂，elapsed自本次实际接触按工作日，无其他接触或特别规则。attempt是该未遂的签名日期记录。群体辅导总述已足。首列只测更新期限，后三项内容分别另核
theorem contactRecord :
    let f := fun (elapsed : Nat) (attempt participation progress : Bool) =>
      (decide (elapsed ≤ 5),attempt,participation && progress,
       attempt && participation && progress && decide (elapsed ≤ 5))
    f 5 false true true = (true,false,true,false) ∧
    f 5 true true false = (true,true,false,false) ∧
    f 6 true true true = (false,true,true,false) ∧
    f 5 true true true = (true,true,true,true) := by decide

--@ 3001 3145 | 经患者请求，有权察看、获得档案副本及已完成第三方支付报告副本的范围不同。若仅档案副本例外被宣告无效，察看和报告路径维持不变 | 固定有请求且已核其他州法和联邦保密授权；限患者本人或持书面授权的特定受托人。special只表示另核符合本规则指定精神科例外，不推禁止复制。finished是确有既已完成的必需报告。裁判仅是假设
theorem inspectionRight (self written special finished invalid : Bool) :
    let entitled := self || written
    let original := entitled && !special
    let revised := entitled && (!special || invalid)
    (revised = true ∧ original = false ↔
      entitled = true ∧ special = true ∧ invalid = true) ∧
    (entitled = true ∧ original = false ↔ entitled = true ∧ special = true) ∧
    (entitled && finished = true ↔ (self = true ∨ written = true) ∧ finished = true) := by
  cases self <;> cases written <;> cases special <;> cases finished <;> cases invalid <;> decide

--@ 3603 3604 3605 27919 | 已见部分功能减损不自动等于驾驶相关障碍。已可充分矫正或仅有诊断未见实际影响，均不入驾驶相关门。无报告人执照的情形与无实际影响的情形分列 | 限麻州普通D类驾照持有人、许可申请人或完全不在范围者。partial是功能减损已符合定义，effect含可观察实际影响，correctable已能充分纠正。最后一列限在职且具第112章许可的列明理疗师走功能障碍报告途径，去除其他报告路径，善意及报告证据另足。不推应报告或丧失驾照
theorem driverRights :
    let f := fun (license applicant partialLoss effect correctable qualified : Bool) =>
      let relevant := (license || applicant) && partialLoss && effect && !correctable
      (license || applicant, relevant, license && relevant && qualified)
    f true false true false false true = (true,false,false) ∧
    f true false true true true true = (true,false,false) ∧
    f true false true true false false = (true,true,false) ∧
    f true false true true false true = (true,true,true) ∧
    f false true true true false true = (true,true,false) ∧
    f false false true true false true = (false,false,false) := by decide

--@ 3607 3608 | 州外送达火化案件有通常埋葬许可，公共承运另加运输许可，到达许可与公司火化前已收合格证明独立 | 只核本章两个行政前提。ma为本州有权检验人或法医调查员的有效证明，local为死亡辖地有权人的有效证明，均已核所要求内容并送达公司负责人。无其他授权结论
theorem twoPermits :
    let f := fun (burial common transit ma localCert : Bool) =>
      (burial && (!common || transit),ma || localCert)
    f true true false true false = (false,true) ∧
    f true false false false true = (true,true) ∧
    f false false true true true = (false,true) ∧
    f true true true false false = (true,false) := by decide

--@ 2840 2841 | 检查权在收到申请或已核发执照时均有授权。假设仅申请视为同意句失效，直接授予的检查权仍及于已收申请的未发照机构 | 旧153.032对应后153.042，两版153.100均取部分无效。本例申请已送达才称申请状态，检查限有权指派的主管人员，未将法定权源当作可以违反宪法强行入内
theorem inspectionAndConsent :
    let f := fun (applied licensed designated invalid : Bool) =>
      (designated && (applied || licensed), applied && !invalid)
    f true false true true = (true,false) ∧
    f true false true false = (true,true) ∧
    f false true true true = (true,false) ∧
    f true true false false = (false,true) ∧
    f false false true false = (false,false) := by decide

--@ 3381 3383 31937 | 合格患者本人索取已完成报告邮寄副本。州法指示和规章书面同意两门孤立叠加时，联邦提供义务与州门无共同履行恰为到期应提供且缺任一门。联邦优先只移除相冲突的障碍 | 固定普通项目、开单有权且书面、非质控或健康促进项目、本人依法获授权、开单人已先获报告。联邦义务due是外部输入，优先适用限本义务，详见说明。只有完成邮寄或未完成两种动作，欠缺其他程序均排除。指示和同意分列，不假定所有布尔组合实务均有可能
theorem reportPriority (direction written due : Bool) :
    let state := direction ∧ written
    let federal := fun sent : Bool => due → sent
    let localGate := fun sent : Bool => sent → state
    let priorityGate := fun sent : Bool => sent → (state ∨ due)
    (¬(∃ sent, federal sent ∧ localGate sent) ↔ due ∧ (¬direction ∨ ¬written)) ∧
    (∃ sent, federal sent ∧ priorityGate sent) ∧
    ((∀ sent, (federal sent ∧ localGate sent ↔ federal sent ∧ priorityGate sent)) ↔
      ¬(due ∧ (¬direction ∨ ¬written))) := by
  cases direction <;> cases written <;> cases due <;> decide

--@ 3383 31937 | 对照无书面同意、无开单人指示。规则生效与遵行截止不是同日。采用直接获取许可并不推出所有机构都有此联邦给付义务，州法文字障碍和优先后应给分列 | date按合法年月日，固定有效申请刚好达到无延期末日，只有本人索取寄送副本。第一列是新CLIA许可文本已生效，第二列是已达HIPAA遵行期且适用者的义务，第三列是孤立州门，第四列是有该义务而州门不放行。未判两日期间个案
theorem reportTransition :
    let f := fun (date : Nat) (covered direction written : Bool) =>
      let clia := decide (20140407 ≤ date)
      let due := covered && decide (20141006 ≤ date)
      let localGate := direction && written
      (clia,due,localGate,due && !localGate)
    f 20140406 true false false = (false,false,false,false) ∧
    f 20140407 true false false = (true,false,false,false) ∧
    f 20141005 true false false = (true,false,false,false) ∧
    f 20141006 true false false = (true,true,false,true) ∧
    f 20150205 true false false = (true,true,false,true) ∧
    f 20150205 true true true = (true,true,true,false) ∧
    f 20150205 false false false = (true,false,false,false) := by decide

--@ 3383 31937 | 当两个州门最终都补齐，在联邦时限内同时满足孤立两层要求的寄出日存在，恰为两件都不晚于末日。合法延到六十日才增加共同方案的情形由较晚一件的到达日判断 | 固定2015年初有效请求，时钟均从本人请求实收起。无拒绝或更短时限。day1为开单人指示到达日，day2为书面同意到达日，均以经过整天计，日内文书先于寄出且持续有效。延期假设真实不能按时并于首三十日内书面给明理由和最晚日期且仅一次。比较字面交集，不等于可因等候同意而申请延期
theorem mailDeadline (day1 day2 : Nat) :
    let both := fun last : Nat => ∃ sent : Nat, day1 ≤ sent ∧ day2 ≤ sent ∧ sent ≤ last
    (both 30 ↔ max day1 day2 ≤ 30) ∧
    (both 60 ↔ max day1 day2 ≤ 60) ∧
    ((both 60 ∧ ¬both 30) ↔ 30 < max day1 day2 ∧ max day1 day2 ≤ 60) := by
  intro both
  have exactDay (last : Nat) : both last ↔ max day1 day2 ≤ last := by
    constructor
    · rintro ⟨sent,h₁,h₂,h₃⟩
      omega
    · exact fun h => ⟨max day1 day2,by omega,by omega,h⟩
  exact ⟨exactDay 30, exactDay 60, by rw [exactDay,exactDay]; omega⟩

--@ 3381 3382 3383 31937 | 转送时必须记实际承接方并通知原请求人，承接方获准直接报告时仍要把副本发回。最终标识只有实验室名称不足，州法另列地址及主任 | 仅单次普通转送，已获原请求人要求直报，承接方资质齐。name含场所名称且标识另足，more含地址与主任。第一列日志，第二列通知独立，第三列授权与回送，末列报告身份。非患者本人访问
theorem referralRecord :
    let f := fun (log notice allow duplicate name more : Bool) =>
      (log,notice,allow && duplicate,name && more)
    f true true true false true true = (true,true,false,true) ∧
    f false true true true true false = (false,true,true,false) ∧
    f true false false true true true = (true,false,false,true) ∧
    f true true true true true true = (true,true,true,true) := by decide

--@ 3358 3359 31936 | 医生资历仅凭皮肤科证书受相应机构种类限制。连续任职超过三个月另须期内认证。已具资格者的同时任职数在适用2025年4月8日修法口径时放宽至五家 | 固定只持列明皮肤科证书、该证书为主管认可、无其他等效资历。均为独立持证机构，非豁免，工时及其他门均足，整月。任期逾三个月须已及时认证。仅作岗位资格和数量门，依法定修正及州主管解释，旧版3为反事实对照
theorem directorBoundary :
    let f := fun (date count months : Nat) (skin confirmed : Bool) =>
      let cap := if date < 20250408 then 3 else 5
      let qualified := skin && (decide (months ≤ 3) || confirmed)
      (qualified,qualified && decide (count ≤ cap))
    f 20250407 4 4 true true = (true,false) ∧
    f 20250408 4 4 true true = (true,true) ∧
    f 20250408 5 3 true false = (true,true) ∧
    f 20250408 5 4 true false = (false,false) ∧
    f 20250408 6 5 true true = (true,false) ∧
    f 20250408 2 4 false true = (false,false) := by decide

--@ 3359 31936 | 固定其他任职数与候选任职集。按主管认定新旧上限比较，任一候选集完全不变恰为没有同时任职四或五家的方案。保留旧表三家门会恰好抹去这两档 | 旧表180.070(A)与修订111D第7节对照，州2025年11月17日通知确认4月8日起五家。非豁免机构，不以两个上限并存的文本外观主张现行矛盾。fixed为确定任职数，S为候选新增数，可以含零
theorem directorInvariant (fixed : Nat) (S : Nat → Prop) :
    let fit := fun (day n : Nat) => fixed + n ≤ if day < 20250408 then 3 else 5
    ((∀ n, S n → (fit 20250407 n ↔ fit 20250408 n)) ↔
      ¬∃ n, S n ∧ (fixed + n = 4 ∨ fixed + n = 5)) ∧
    (∀ n, (fit 20250407 n ∧ fit 20250408 n) ↔ fit 20250407 n) := by
  simp only [show (20250407 : Nat) < 20250408 by decide, if_true, Nat.lt_irrefl, if_false]
  refine ⟨?_,?_⟩
  · constructor
    · rintro h ⟨n,s,k⟩
      have a := h n s
      omega
    · intro h n s
      have g : ¬(fixed+n = 4 ∨ fixed+n = 5) := fun v => h ⟨n,s,v⟩
      omega
  · intro n
    omega

--@ 3359 31936 | 原有任职数不超过三。考察任意k个有标号岗位时，所有聘用与不聘用向量在新旧制都有相同补全可能，恰为固定任职数加k不超过三。无既有任职时首次改变是四维，已有两家时是二维 | 每家独立可选任同一人或另用充足替代人。岗位资格、时间和其他法规均足，无豁免。向量只按选择此人的个数压缩，其余岗位可全取替代人。x为给定位置上的入选个数，0到k都能实现。outside为其余可选岗位数
theorem thresholdProjection (fixed k outside : Nat) (base : fixed ≤ 3) :
    let attainable := fun cap x : Nat =>
      ∃ y : Nat, y ≤ outside ∧ fixed + x + y ≤ cap
    ((∀ x, x ≤ k → (attainable 3 x ↔ attainable 5 x)) ↔ fixed + k ≤ 3) ∧
    ((fixed + k > 3) → ∃ x, x ≤ k ∧ ¬attainable 3 x ∧ attainable 5 x) := by
  intro attainable
  have reduce (cap x : Nat) : attainable cap x ↔ fixed + x ≤ cap := by
    constructor
    · rintro ⟨y,_,hy⟩
      omega
    · exact fun h => ⟨0, Nat.zero_le _,h⟩
  have witness (h : fixed + k > 3) :
      ∃ x, x ≤ k ∧ ¬attainable 3 x ∧ attainable 5 x := by
    refine ⟨4-fixed,by omega,?_⟩
    rw [reduce,reduce]
    omega
  refine ⟨⟨?_,?_⟩,witness⟩
  · intro same
    by_cases large : fixed+k ≤ 3
    · exact large
    exfalso
    obtain ⟨x,hx,ho,hn⟩ := witness (by omega)
    exact ho ((same x hx).mpr hn)
  · intro h x hx
    rw [reduce,reduce]
    omega

--@ 3359 31936 | 固定已有两家、另有甲乙两家。旧制双否、单甲、单乙均可，双是不可；新制四种均可。任一单家任一选择都可由另一家补全 | 仍按前述州主管解释和选择域，任职重叠，均非豁免。不是同一时间必须在四处到场。同一候选人，岗位可由替代者填补。比较两日各自新接受同一组工作，不涉及旧合同追溯
theorem twoOffers :
    let can := fun (date : Nat) (a b : Bool) =>
      2 + a.toNat + b.toNat ≤ if date < 20250408 then 3 else 5
    (∀ a : Bool, ∃ b, can 20250407 a b ∧ can 20250408 a b) ∧
    (∀ b : Bool, ∃ a, can 20250407 a b ∧ can 20250408 a b) ∧
    (∀ a b, (can 20250408 a b ∧ ¬can 20250407 a b) ↔ a ∧ b) ∧
    (∀ a b, can 20250408 a b) := by decide

--@ 3358 3363 3365 | 已任技术科学负责人连续十二个月且在1971至1975年内，理学硕士毕业四年可循旧主任路径转一般主管；一般主管硕士路径另要相关全职三年。两者满足其一还要相应专科两年才入技术主管门 | 限非病理，完整执业年月按区间内最大连续月，全职年数按毕业后且覆盖全部拟管范围，单独专业年不超过全部经历。仅060(C)(1)、115(A)(C)、125(A)(1)，学位与机构合格，未作过渡法规现时核准推论
theorem priorDirector :
    let f := fun (months post full specialty : Nat) =>
      let legacy := decide (months ≥ 12 ∧ post ≥ 4)
      let general := legacy || decide (full ≥ 3)
      (legacy,general,general && decide (specialty ≥ 2))
    f 12 4 2 2 = (true,true,true) ∧
    f 11 4 2 2 = (false,false,false) ∧
    f 12 3 3 1 = (false,true,false) ∧
    f 0 5 3 2 = (false,true,true) := by decide

--@ 3363 3365 | 单科机构申请者有认可理学本科学位和非主修拟任专科24学时，第三年可走一般主管同等学位路径；第四年可过普通理学门，同等路径不再增加该技术主管资格 | 排病理，全部经历都是毕业后本专业全职且覆盖全部领域，学时只计受认可另修专科。限115(E)、(F)及125(A)(2)，无直接专科学位
theorem extraCredits (credits years : Nat) :
    let ordinary := 4 ≤ years
    let equivalence := 24 ≤ credits ∧ 3 ≤ years
    let general := ordinary ∨ equivalence
    (general ∧ ¬ordinary ↔ credits ≥ 24 ∧ years = 3) ∧
    ((general ∧ 4 ≤ years) ↔ ordinary) := by
  dsimp
  omega

--@ 3368 3363 | 六十学时和指定课程履历配合两年经验可经F路径过门。没有该履历时G需四年。升一般主管另需以后新增三年，不能重用前段 | 固定课程分布同时满足两支，经验按毕业后完整年且均有书证，另计的新增三年全部在此前十年内且机构合格。training为F要求的结构课程或合格副学士。排其余资格，按最早满足日分段计
theorem advancement :
    let f := fun (credits years : Nat) (training : Bool) =>
      let required := if training then 2 else 4
      (decide (60 ≤ credits ∧ required ≤ years),decide (60 ≤ credits ∧ required + 3 ≤ years))
    f 60 4 true = (true,false) ∧
    f 60 5 true = (true,true) ∧
    f 60 5 false = (true,false) ∧
    f 59 7 false = (false,false) ∧
    f 60 7 false = (true,true) := by decide

--@ 3370 3371 3363 | 认可考试通过可符合细胞技术人员资格，单凭这一路限本专科带教。转一般主管的考试路径还要近十年新增四年，不是正规学校路径的三年 | 仅165(A)(1)与(C)、115(H)。教育路径另满足大学两年及学科分布，school为合格十二个月训练。years仅计另有资质主管下的合格全职毕业后经验。领域输入只测带教限制，非单项行为授权
theorem professionalScope :
    let f := fun (school exam ownArea : Bool) (years : Nat) =>
      (school || exam,(school || exam) && ownArea,
       (school && decide (years ≥ 3)) || (exam && decide (years ≥ 4)))
    f false true false 3 = (true,false,false) ∧
    f true false true 3 = (true,true,true) ∧
    f false true true 4 = (true,true,true) ∧
    f false false true 5 = (false,false,false) := by decide

--@ 3367 3369 3372 3373 | 人员总量足以覆盖业务量和类别仍不等于带教力量和助理量充足。技术员与见习技术员的监督人文字不同，单独合格主管在场不足以满足技术员首句 | 仅雇佣及监督身份。fixed staffing假设每项需求由外部核足或不足，不给法定比例。技术员已胜任，见习已有指定培训。tech是合格技术人员直接且亲自监督，supervisor是仅有主管资格的同等直接监督。技术员首句与(B)合读，不把(B)当明示放宽
theorem trainees :
    let f := fun (total skilled assistants tech supervisor : Bool) =>
      (total && skilled && assistants,tech,tech || supervisor)
    f true true true false true = (true,false,true) ∧
    f true false true true false = (false,true,true) ∧
    f true true false true true = (false,true,true) ∧
    f false true true false false = (false,false,false) ∧
    f true true true true false = (true,true,true) := by decide

--@ 3356 3378 | 机构证照与当前主管认可、人员证照三者须同时核。有依法授权的其他个人可过特定人员门，不替代机构合规 | 机构须受监管，消防等其他条件皆足。staff含主任与所有技术人员，个人授权取医师、合格主任授予和州法独立授权三路。末列仅人员授权，不涉及技术操作或另行同意
theorem credentials :
    let f := fun (cert current staff physician permission other : Bool) =>
      (cert && current && staff,physician || permission || other)
    f true false true false true false = (false,true) ∧
    f true true true false false true = (true,true) ∧
    f true true true false false false = (true,false) ∧
    f true true false true false false = (false,true) ∧
    f false true true true false false = (false,true) := by decide

--@ 3375 3387 3390 3391 | 设施和一般档案充分之外，另要留存评估、缺陷补救及其日期，供人员和主管机关查阅。一般主管每日审看不替代技术主管每月至少一次正式复核 | 仅档案管理，某月有应记录缺陷和更改。file含内容、性质与日期，daily指全月每日满足，formal是该月正式复核数。其余资料合规
theorem managementFile :
    let f := fun (adequate file team regulator daily : Bool) (formal : Nat) =>
      (adequate && file && team && regulator,daily && decide (1 ≤ formal))
    f true true true false true 1 = (false,true) ∧
    f true false true true true 0 = (false,false) ∧
    f true true true true false 2 = (true,false) ∧
    f true true true true true 1 = (true,true) ∧
    f false true true true false 0 = (false,false) := by decide

--@ 3402 3403 3405 | 许可范围内有经认可项目的专业才触发本条成功完成义务，以前从无获准项目而新设时另有一年入组期。仅假设入组宽限句失效不波及两年留档 | 既有持证机构。newly为适格且首次新设，申请新证与获准其他豁免排除。成功义务只测覆盖，不把入组期作为完成期。months为新项目设立后经过月，最后一列另就该机构已有成绩记录考察保存期，held为实际留档整月
theorem firstProgram :
    let f := fun (licensed existsProgram newly invalid : Bool) (months held : Nat) =>
      let due := licensed && existsProgram
      (due,due && newly && !invalid && decide (months ≤ 12),decide (24 ≤ held))
    f true false false false 0 24 = (false,false,true) ∧
    f true true true false 12 23 = (true,true,false) ∧
    f true true true false 13 24 = (true,false,true) ∧
    f true true true true 12 24 = (true,false,true) ∧
    f false true true false 9 23 = (false,false,false) := by decide

--@ 3404 | 同一专业最近四轮中有三次不合格已能触及限制许可裁量，即使并非连续三次。只有最近两次不合格也可涉及整改请求而不到撤限门 | 输入仅为同一专业官方已确定的四次结果，按由早及晚。第三列为最近一次后检验补救计划的两次连续门，非曾经触发与否。第四列只测已撤限后的恢复证明门，不推出当然恢复
theorem attendance :
    let f := fun (a b c d : Bool) (successes months : Nat) =>
      (decide (3 ≤ a.toNat+b.toNat+c.toNat+d.toNat),
       (a && b && c) || (b && c && d), c && d,decide (successes ≥ 2 ∧ months ≤ 6))
    f true false true true 2 6 = (true,false,true,true) ∧
    f true true false true 2 7 = (true,false,false,false) ∧
    f false false true true 1 5 = (false,false,true,false) ∧
    f false true true true 2 6 = (true,true,true,true) := by decide

--@ 3536 3557 3558 | 工作场所发病明显超常，即使未列名，知悉的医护也应立即报告。卫生部门另代劳动部门收取法定报告须有指定。仅前一报告不当然抵销另一制度义务 | 固定疾病事实已由有关部门按同类背景认定。above指超出通常程度，know为法定主体已知。末列仅核有指定且同时符合劳动制度的代收资格，非自动完成
theorem workplaceReport :
    let f := fun (above know listed designated employment : Bool) =>
      (above && know,above && know && listed,designated && employment)
    f true true false true true = (true,false,true) ∧
    f true true true false true = (true,true,false) ∧
    f true false true true true = (false,false,true) ∧
    f false true true true false = (false,false,false) := by decide

--@ 3538 3550 3554 | 以相应实验室报告替代地方报告须有实际按规定向州报告且该病主要由此认定。常规复核可排除现场报告义务却未必已经有可替代的州报告。实验室在外州仍受居民分支约束 | 一个州内认定且两表均列的患者，医疗人员负地方报告；核直接向州报告、地方替代和州居民对应的实验室责任。reflex含按常规另有应报告复核，不立任何技术标准。stateFiled为已依规定完成。末列另测同一居民属性的独立拟报记录，elapsed以法定触发后小时计，非stateFiled的迟延时间
theorem localSubstitute :
    let f := fun (resident reflex primary stateFiled : Bool) (elapsed : Nat) =>
      (!reflex,primary && stateFiled,resident,resident && decide (elapsed ≤ 24))
    f true true true false 24 = (false,false,true,true) ∧
    f true true true true 25 = (false,true,true,false) ∧
    f true false false true 23 = (true,false,true,true) ∧
    f false false true true 24 = (true,true,false,false) := by decide

--@ 3355 3550 3551 | 公卫重要且经指定结果的表式和间隔门与300.170直接报告门并行。医院年度汇报不能替代逐件二十四小时限和特别事件五工作日联系 | 固定适用三条的独立行政义务，机构已向主管作180.044指定报告，usesForm含主管表式及时段，contact含实验室联系人和其他资料。五日输入仅为另获依法须报的特别认定，无技术判断。不推信赖关系免责
theorem overlappingReports :
    let f := fun (usesForm contact hospital annual : Bool) (hours working : Nat) =>
      (usesForm,contact && decide (hours ≤ 24),decide (working ≤ 5),!hospital || annual)
    f true false true true 24 5 = (true,false,true,true) ∧
    f true true true false 24 5 = (true,true,true,false) ∧
    f true true false false 25 6 = (true,false,false,true) ∧
    f false true true true 24 5 = (false,true,true,true) := by decide

--@ 3545 3546 | 同一医护另负孕妇或未满十八岁流感相关死亡报告，二十四小时内报州。另一类疑似事件则需立即联系所在地或直接联系州，向居住地单报未必足 | 两宗独立事件，第一例无其他三项事由，第一项为已怀疑或确认死亡，第二例为已知有法定关联的疑似事件。双方所在地与患者住地不同，均用合格媒介；二十四小时不视为立即
theorem destinations :
    let f := fun (age hours : Nat) (pregnant state localSite immediate : Bool) =>
      ((decide (age < 18) || pregnant) && state && decide (hours ≤ 24),
       immediate && (localSite || state))
    f 17 24 false true false false = (true,false) ∧
    f 18 0 false true false true = (false,true) ∧
    f 24 24 true true false false = (true,false) ∧
    f 16 0 false false true true = (false,true) ∧
    f 26 25 true true false false = (false,false) := by decide

--@ 3547 3555 | 兽医和地方委员会都可能须向农业部门报告，另向卫生机关的列明确诊报告只在兽医路径。州内实验室主管知悉列明人员事件须立即电话报，不因已向农业机关报而免 | 同一人员分别为兽医或地方委员会成员且另可兼任州内指定机构管理职。固定已知符合法定标准的家畜疑似事件，confirmed为另已确诊特列事实。manager含已知法定人员事件。仅分报送主体和渠道，排其他身份
theorem addressees :
    let f := fun (vet board confirmed manager phone : Bool) (elapsed : Nat) =>
      (vet || board,vet && confirmed && decide (elapsed ≤ 24),!manager || phone)
    f true false true true false 24 = (true,true,false) ∧
    f false true true false false 1 = (true,false,true) ∧
    f true true true true true 25 = (true,false,true) ∧
    f true false false true true 1 = (true,false,true) ∧
    f false false false true false 1 = (false,false,false) := by decide

--@ 3553 3556 | 结果阴性并非一概无报告义务。固定列明两类中一类单独即报，另一类有同期阳性才报。相同二十四小时内，对已知临床疑似活动病例的直接报告另有触发 | 第一层限来自本州居民、无主管另定项目、仅300.173(2)或(1)两类中的阴性，standalone为前者，paired为依法核定的同期事实。第二层是另案已知有临床疑似的法定报告主体。非诊疗判断，未推阴性意味着临床疑似
theorem administrativeCategories :
    let f := fun (standalone paired knowledge : Bool) (hours : Nat) =>
      ((standalone || paired) && decide (hours ≤ 24),knowledge && decide (hours ≤ 24))
    f true false false 24 = (true,false) ∧
    f false false true 23 = (false,true) ∧
    f false true true 24 = (true,true) ∧
    f true true true 25 = (false,false) := by decide

--@ 3563 3564 3632 | 已报法定个案后地方及州有执行权限。返工与返校均依300.200；满足列明最低要求仍非解除所有额外限制。一般程序由州强制执行，地方机关为倡导，拘押例外另计 | 限普通案件，排300.210(A)(3)，reported包含符合300.200的疑似报告，minimum由主管另定且已核，extra为确有附加且未满足要求。末两列只核一般程序的明文层次，不免除其他强制法源
theorem scopeOfOrder :
    let f := fun (reported minimum extra custody state : Bool) =>
      (reported,minimum && !extra,!custody && state,!custody && !state)
    f true true true false true = (true,false,true,false) ∧
    f true true false false false = (true,true,false,true) ∧
    f false false false true true = (false,false,false,false) ∧
    f true false false false true = (true,false,true,false) := by decide

--@ 3564 | 紧迫情形口头令仍要尽早且二十四小时内转书面。非住所还需自开始起尽快且十日内取得法院令。申诉未终结且令未撤时申诉本身不停止效力 | 仅州授权人员对普通人群个案，非区域令，已教育并先争取自愿、适用最小限制、通知救济、其余要件齐。时间均已尽快，两时钟分别自发令和实际开始。末列限原令合法未过期、继续有危险且救济在途
theorem proceduralRights :
    let f := fun (urgent away rescinded : Bool) (hours days : Nat) =>
      (urgent && decide (hours ≤ 24), !away || decide (days ≤ 10), !rescinded)
    f true true false 24 10 = (true,true,true) ∧
    f true true true 25 10 = (false,true,false) ∧
    f false true true 24 11 = (false,false,false) ∧
    f true false false 24 11 = (true,true,true) := by decide

--@ 3564 | 非住所场所服务动物准入是使用者的明确权利，有需要的普通照护人员仍需授权才可进入。居住地不同不取消两边均适用的可行残障考虑义务 | 仅州令且适用(H)，假定使用服务动物，有一般照护人员另求入。authorized为机构已经许可，possible指考虑该残障确实可行，第三列仅为(H)(2)的禁止，未推其他地方可自由进入
theorem differentVisitors :
    let f := fun (away authorized possible : Bool) => (away,possible,away && !authorized)
    f true false true = (true,true,true) ∧
    f true true false = (true,false,false) ∧
    f false false true = (false,true,false) := by decide

--@ 3564 3626 31868 | 活动病例并不当然有传染性。活动、拒绝或不能接受且因而构成严重危险的特别程序另列，即使被羁押也不因一般人群排除而当然免除。第94A(a)还看未住院和签证主体 | 仅判断隔离程序选择与可提出法定证明。notReceiving限不能或不愿接受，danger含因果。board含委员会或成员，医生均为本州有执照且有两名时共同签。不是命令住院依据的完整审查
theorem certification :
    let f := fun (active notReceiving danger hospitalized board custody : Bool) (physicians : Nat) =>
      let special := active && notReceiving && danger
      (special,!custody && !special,special && !hospitalized && (board || decide (2 ≤ physicians)))
    f true true true false false true 2 = (true,false,true) ∧
    f true true true false false false 1 = (true,false,false) ∧
    f true true true true true false 1 = (true,false,false) ∧
    f true false true false true false 2 = (false,true,false) ∧
    f false true true false true true 2 = (false,false,false) := by decide

--@ 3626 3627 3628 3634 | 项目可通过协议或书面政策授权管理收治。无法继续门诊且有持续不遵从时的收治范围，与因拒绝而形成威胁的双重报告范围可不同 | 已确认活动病例，未从活动推传染。infectious为另认定的可传播状态，fail限持续不能或不愿，threat含因果，out为门诊不可行或不宜。只核360.200(A)(1)，不推强制。只有合法实际授权文书才记是
theorem programReach :
    let f := fun (contract policy infectious fail out threat : Bool) =>
      (contract || policy,infectious && fail && out,infectious && fail && threat)
    f true false true true false true = (true,false,true) ∧
    f false true true true true false = (true,true,false) ∧
    f false false true true true true = (false,true,true) ∧
    f true true false true true true = (true,false,false) := by decide

--@ 3628 3629 3634 | 非自愿收治以前，最小限制和自愿机会缺一不可。符合程序仍须在有共同问题和社会心理障碍时安排相应服务。付款困难不构成拒绝权 | 固定360.200(A)(1)法定情形，其他法定程序和适当性审查已过。physician与nurse为符合法条且已指定的两种监督主体。insured只描述有无第三方支付，不改变无力支付不得拒绝，末列为仅因无力而拒是否合规
theorem minimumSafeguards :
    let f := fun (least opportunity social physician nurse _insured denied : Bool) =>
      (least && opportunity,social && (physician || nurse),!denied)
    f true false true true false false true = (false,true,false) ∧
    f false true false false true true false = (false,false,true) ∧
    f true true true false true false false = (true,true,true) ∧
    f true true true false false true true = (true,false,false) := by decide

--@ 3556 3631 3636 | 机构在入院或认定时通知项目，知悉后另有二十四小时州报告。向社区出院要联同项目，指定个管、出院计划人员和医护开会，有需要时还要监测护士 | 固定住院机构负责人知悉已确认或临床疑似病例，具体材料齐。不取小时宽限代替入院或认定当时。caseMgr要求地方委员会指定的注册护士，其他参会者、后续计划及协作均齐
theorem dischargeNotice :
    let f := fun (knownOnArrival atEntry atRecognition caseMgr needed nurse : Bool) (hours : Nat) =>
      (if knownOnArrival then atEntry else atRecognition,decide (hours ≤ 24),
       caseMgr && (!needed || nurse))
    f true false true true false false 24 = (false,true,true) ∧
    f false false true true true false 24 = (true,true,false) ∧
    f false false true false true true 25 = (true,false,false) ∧
    f true true false true true true 10 = (true,true,true) := by decide

--@ 3631 3634 3635 | 已感染而非活动状态仍有指定标准义务，不等于确诊或临床疑似活动病例的监督与协作门。两条不能按是否具有传染性切分 | 以仅潜伏、已确诊活动、临床疑似活动三类互斥事实代入，状态外部确定，不作医疗判断。潜伏仅考察遵守指定标准，活动另核法定监督及合作。传染性不作为分流依据
theorem managementBranches :
    let f := fun (latent confirmed suspected standards supervision cooperation : Bool) =>
      (latent && !standards,
       (confirmed || suspected) && (!standards || !supervision || !cooperation))
    f true false false false true true = (true,false) ∧
    f true false false true false false = (false,false) ∧
    f false true false true false true = (false,true) ∧
    f false false true true true false = (false,true) := by decide

--@ 4302 4303 4304 4306 | 住宅居民普通废物排除，家庭锐器另管。小规模产生者排除家庭使用者且每三十日不到五十磅。2012年7月1日起家庭锐器另有市政废物禁令 | 仅法规归类。home为居民私人住所产生者，sharp仅指家庭锐器。非住宅均为本章定义的废物。other为因其他材料而受专门危废法管制的混合物，排终了处置，排未开封另列项目。日期之前只表示明定生效门未过
theorem privateDwelling :
    let f := fun (home sharp other : Bool) (day pounds : Nat) =>
      let scope := (!home || sharp) && !other
      (scope,scope && !home && decide (pounds < 50),scope && sharp && decide (20120701 ≤ day))
    f true false false 20120701 1 = (false,false,false) ∧
    f true true false 20120630 1 = (true,false,false) ∧
    f true true false 20120701 1 = (true,false,true) ∧
    f false false false 20120701 49 = (true,true,false) ∧
    f false false false 20120701 50 = (true,false,false) ∧
    f false false true 20120701 49 = (false,false,false) := by decide

--@ 4307 4313 | 收集站有直接提取书面协议的自助点仅获特列文书豁免，初开前检查和检查完三十日内地方机关报告仍须。日志供查阅也不豁免 | 限合格中心，agreed仅指符合(E)直接提取协议，第三项只核480.500(A)(3)特定确认义务，第四项仅核(I)合理时间两机关查阅；普通中心及非豁免点相关记录均适用
theorem kioskRecords :
    let f := fun (kiosk agreed inspected documented publicAccess : Bool) (days : Nat) =>
      (inspected,decide (days ≤ 30), (kiosk && agreed) || documented,publicAccess)
    f true true false false false 31 = (false,false,true,false) ∧
    f true true true false true 30 = (true,true,true,true) ∧
    f true false true false true 30 = (true,true,false,true) ∧
    f false true true false true 31 = (true,false,false,true) := by decide

--@ 4311 4312 4313 | 一般异地委托文件，收货确认三十日与单证375日、日志三年分开。电子凭据限可下载主管核准本。较长联邦保存要求不因州期限已满失效 | 固定出运与承运接收同日，非关联方自运。仅电子路径，paper为经签署普通运单保存天数，record为对应回单保存天数，log为日志完整年，federal为依法另需运单保存天数。late为第30天尚未获可下载本须报，非晚报即合规
theorem separateFiles :
    let f := fun (download paper record log federal : Nat) =>
      (decide (download > 30),decide (max 375 federal ≤ paper ∧ 375 ≤ record),decide (3 ≤ log))
    f 30 375 375 2 0 = (false,true,false) ∧
    f 31 375 375 3 380 = (true,false,true) ∧
    f 31 380 374 3 380 = (true,false,true) ∧
    f 30 380 375 3 380 = (false,true,true) := by decide

--@ 4303 4310 4311 4312 | 其他资格已足时，产生量门严格小于五十与运输量门至多五十并不相同。关联交接时双方签原件的文件路径另从交付处起算 | 仅行政分类，两个三十日统计量由主管独立核定，不假定同一批次或不受其他规定。限非家庭非收集站、自有且属许可类别、州内、无地方或环保另限；专业关联关系已核，包括实际产生的子公司，不含普通客户。末列仅核得以原件代跟踪表的情形，其他义务仍在
theorem accountingPeriods :
    let f := fun (generated moved retained : Nat) (affiliate signed : Bool) =>
      let small := decide (generated < 50)
      let eligible := small && decide (moved ≤ 50)
      (small,eligible,eligible && affiliate && signed && decide (retained ≥ 375))
    f 49 50 375 true true = (true,true,true) ∧
    f 50 50 375 true true = (false,false,false) ∧
    f 49 51 375 true true = (true,false,false) ∧
    f 49 48 374 true true = (true,true,false) ∧
    f 49 48 375 false true = (true,true,false) ∧
    f 49 48 375 true false = (true,true,false) := by decide

--@ 4314 4316 | 替代方案裁量批准须申请已接受、研究认可、专组核准。异地再依州内外分主管许可。即使仅研究句被宣布无效，不解除异地许可门 | 仅行政资格。申请签名等其他手续足，地点均已确定，off假为原地。不涉及任何处置方法；未推机关应签批
theorem separateAgencies :
    let f := fun (file research group off out localOK remoteOK invalid : Bool) =>
      file && (research || invalid) && group && (!off || (if out then remoteOK else localOK))
    f true false true false false false false true = true ∧
    f true false true true false false true true = false ∧
    f true true true true true true false false = false ∧
    f true true true true true false true false = true ∧
    f false true true true false true false false = false ∧
    f true true false true false true false false = false := by decide

--@ 4031 4039 4040 3646 | 州营公共浴场不适用五日常规报送例，但超标仍应立即报且自核验不晚十二小时。即使仅常规报告句失效，超标和收到执法令后七日书面听证请求仍须分审 | 限本章公共浴场；五日从收到结果，小时从核验，另有根据其余有效条款送达的普通卫生令且无特别程序。第四列为申请期限，非必须申诉。第三列地方全年结果报州截止十月三十一日。无技术类判断
theorem beachOrder :
    let f := fun (state invalid high prompt : Bool) (days hours monthDay filed : Nat) =>
      (state || invalid || decide (days ≤ 5),!high || (prompt && decide (hours ≤ 12)),
        decide (monthDay ≤ 1031),decide (filed ≤ 7))
    f true false true false 6 1 1031 7 = (true,false,true,true) ∧
    f false false false false 6 13 1101 7 = (false,true,false,true) ∧
    f false true true true 6 13 1031 8 = (true,false,true,false) ∧
    f false false true true 5 12 1031 7 = (true,true,true,true) := by decide

--@ 3948 3953 3954 3956 | 非人工水域适用，禁止拒收家长自备设备。损坏即通知，另有口头许可后二十四小时内记录门。如仅记录时限失效，仍不解除即时通知和索阅政策 | 仅适格营地使用非人工浴场且为风险未成年人，参加普通游泳活动。实际收到家长提供物且已获口头许可，time为记录齐全所需小时。无技术建议，末列为已索阅政策须提供。假定人工例外时各列为无该章触发
theorem parentChoice :
    let f := fun (natural damaged notify requested invalid : Bool) (time : Nat) =>
      (natural,natural && damaged && !notify,
       natural && damaged && !invalid && decide (time > 24),natural && requested)
    f true true true true false 25 = (true,false,true,true) ∧
    f true true false true true 25 = (true,true,false,true) ∧
    f true true true false false 24 = (true,false,false,false) ∧
    f false true false true false 25 = (false,false,false,false) := by decide

--@ 4355 4356 4357 4359 | 有正当理由依法书面通知可禁售，另有法定刑事规定且情况支持时两程序并行并非相斥。即使仅无人场所张贴替代句失效，不抹去刑事途径 | 固定有合理根据、理由载明且标识义务已足，served是在场时送有权对象。criminal为另法明确的适用要件齐备，非本条创设犯罪，第三列为两项均可考虑且情形确需并行。失效为假设
theorem notExclusive :
    let f := fun (present served posted invalid criminal warranted : Bool) =>
      let embargo := if present then served else posted && !invalid
      (embargo,criminal,embargo && criminal && warranted)
    f false false true false true true = (true,true,true) ∧
    f false false true true true true = (false,true,false) ∧
    f true false true false true true = (false,true,false) ∧
    f true true false false true false = (true,true,false) ∧
    f true true false false false true = (true,false,false) := by decide

--@ 4376 4377 | 顾问组可设且可采十二人，成员结构是建议。固定十二席互斥类别、当局代表取二、另至少二名卫生官和三名业界，其他至多五席。折去行业建议句最多八席 | 全有指定团体提名，核推荐组合，不推法定人数或委员任免无效。假设仅行业人数建议失效，十二席及另外两项仍作推荐口径
theorem advice (officers industry others : Nat)
    (fill : officers + 2 + industry + others = 12) (h : 2 ≤ officers) :
    (3 ≤ industry → others ≤ 5) ∧ others ≤ 8 ∧
    (others = 8 ↔ officers = 2 ∧ industry = 0) ∧
    (5 < others → industry < 3) := by omega

--@ 4381 4382 4383 | 1980年7月1日起至少25座的餐馆须保留培训人员名单。仅一家适用失效不使同规模另一家免除名单义务 | 历史范围，日期有效且两家均为餐馆，invalidA限司法决定对第一家适用无效，不判断培训方法或当前其他依据
theorem seating :
    let f := fun (day first second : Nat) (invalidA : Bool) =>
      (decide (day ≥ 19800701 ∧ first ≥ 25) && !invalidA,decide (day ≥ 19800701 ∧ second ≥ 25))
    f 19800630 25 25 false = (false,false) ∧
    f 19800701 25 24 false = (true,false) ∧
    f 19800701 25 25 true = (false,true) ∧
    f 19800702 24 25 false = (false,true) := by decide

--@ 4414 4419 | 专业场所烟草研究的主管通知和指定受试者合规文件均足，仍不能排除地方进一步限制 | 仅比较661章研究路径与一个明确适用且合法的地方禁令。固定医疗或科学研究且有室内吸烟事项，文件指主管指定材料，不推联邦标准或活动本身合规
theorem retainedLocal :
    let f := fun (lab notified proof stricter : Bool) =>
      (lab && notified && proof,lab && notified && proof && !stricter)
    f true true true true = (true,false) ∧
    f true true true false = (true,true) ∧
    f true true false false = (false,false) ∧
    f true false true false = (false,false) ∧
    f false true true false = (false,false) := by decide

--@ 4469 4485 | 申请人与已登记者均应在录用前审查相关岗位，只有已登记者另有明知既往违法拒登或撤登不得雇用的明文限制。仅预审案卷出示要求抵触上位法不使两门失效 | 依法须审查的新雇员，责任目的唯一且可接触列明岗位，pre为雇前筛查，known为明知该雇员曾因违法而被拒登记或撤登，已受主管索件。失效仅作假设。输出为已履行预审、该项雇佣禁止、档案应请求要求是否满足
theorem employmentReview :
    let f := fun (registered pre known evidence invalid : Bool) =>
      (pre,registered && known,invalid || evidence)
    f false false true false false = (false,false,false) ∧
    f true true true false true = (true,true,true) ∧
    f true false false false true = (false,false,true) ∧
    f true true false false false = (true,false,false) ∧
    f false true true true false = (true,false,true) := by decide

--@ 4470 | 获有效集中保存许可并通知州主管不同于个人无须另存。教学研究者须另向州及联邦登记机关提交机构资料。集中存放也不缩短两年期 | 固定已登记人员在依法登记、维护其记录的机构内任教，notice为集中许可通知，state和federal为个人豁免所需资料，末列为选择集中保存时同时满足可供调阅及自制备起期限的情形
theorem recordCustody :
    let f := fun (permit notice state federal inspectable : Bool) (months : Nat) =>
      (permit && notice,state && federal,permit && notice && inspectable && decide (months ≥ 24))
    f true true true false true 24 = (true,false,true) ∧
    f false true true true true 24 = (false,true,false) ∧
    f true false false false true 25 = (false,false,false) ∧
    f true true true true false 25 = (true,true,false) ∧
    f true true true true true 23 = (true,true,false) := by decide

--@ 4473 4476 | 州主管收到特定档案请求须先通知。专项请求须电话再挂号信，身份无另法不得向赞助方转告。监测资料另以适格请求和用途控制 | 固定联邦已准项目与特定案，已先电话通知研究者和赞助企业，mail是及时以挂号信续告且在开放前。原研究者持有的资料不得公开，不是在此核准州机关开放。监测资料另由执业者按书面程序请求且可行，care或selfReview为本人的合法照护或自查，排其他权限
theorem purposeBound :
    let f := fun (mail statutory discloseIdentity care selfReview : Bool) =>
      (mail && (!discloseIdentity || statutory),care || selfReview)
    f true false true true false = (false,true) ∧
    f true true true false true = (true,true) ∧
    f false true true false false = (false,false) ∧
    f true false false false false = (true,false) := by decide

--@ 4474 | 样品文书中患者姓名的动物产品例外不及从业者姓名地址与日期。厂方包装已具指定内容者无需重列该部分，人的理解要求不因此消失 | 仅比较标签法律义务，单份、其余行政手续合格，core为从业者姓名地址及日期，printed为厂方已给全附加信息。清楚易懂仅核对自然人病患，非医疗用途判断
theorem labelRights :
    let f := fun (veterinary name core printed added accessible : Bool) =>
      (core && (veterinary || name), printed || added,veterinary || accessible)
    f true false true true false false = (true,true,true) ∧
    f true true false false true true = (false,true,true) ∧
    f false false true true false true = (false,true,true) ∧
    f false true true true false false = (true,true,false) ∧
    f false true true false false true = (true,false,true) := by decide

--@ 4489 4491 4492 4500 | 未满足联邦主列条件也可能依已核州附列入表。即使仅单厂单价排除被宣布失效，州已认定必要但未证实等效的排除仍在。仅有相同的通用名不等于联邦路径成立 | 仅核文字入列，不判断具体品项或药房行为。same为同通用或化学名称，equiv为官方已认定完全等效，additional为已列州附表，未列时仅可考虑不计。missing为主管已判必要而尚未确证的情形，排专利侵害。single含唯一制造者及单一价格
theorem twoLists :
    let f := fun (same equiv additional missing single invalid : Bool) =>
      let main := same && equiv
      (main, (main || additional) && !missing && (!single || invalid))
    f true false true false false false = (false,true) ∧
    f true false false false false false = (false,false) ∧
    f true true false false true false = (true,false) ∧
    f true true false false true true = (true,true) ∧
    f true false true true true true = (false,false) := by decide

--@ 4466 4509 4510 | 紧急情形下可免电子形式，不豁免其他文书。二至五类的口头处方补文以七工作日和较短联邦期共同控制，未归其他类别的处方药第六类不触发本项 | 仅作事后文书稽核，紧急情形与口头授权其余程序均已认定，类别由法定清单外部核准。other只取已归二至五类，否则固定为未入其他类的处方药。days为工作日，federal为另依法计算联邦书面期限已满足，不推一般核准或具体做法
theorem followupDocument :
    let f := fun (emergency other federal : Bool) (days : Nat) =>
      (emergency,!other,other && (!federal || decide (days > 7)))
    f true true false 7 = (true,false,true) ∧
    f true true true 8 = (true,false,true) ∧
    f true true true 7 = (true,false,false) ∧
    f true false false 8 = (true,true,false) ∧
    f false true true 7 = (false,false,false) := by decide

--@ 4508 4513 | 同一处方两次实际部分给付的记录义务各自独立，代录亦可，请求时须供开方人调阅。仅外州首期日期句假定失效不取消后次记录或原药房门 | 仅审文书。州外开方地址明确，首交和续次按开出后日历天计，患者已分别请求，其他联邦州法另足；firstNote、nextNote均含部分标志及数量且可供请求调阅。前两列各自期限和身份，第三列为两次实际已给付的记录齐备，非完整许可
theorem consecutiveRecords :
    let f := fun (first second : Nat) (same firstNote nextNote invalid : Bool) =>
      (invalid || decide (first ≤ 5), same && decide (second ≤ 30),firstNote && nextNote)
    f 5 30 true true false false = (true,true,false) ∧
    f 6 30 false true true true = (true,false,true) ∧
    f 6 30 true false true false = (false,true,false) ∧
    f 5 31 true true true false = (true,false,true) := by decide

--@ 4521 4522 4523 4524 4525 | 州历史研究计划须先获伦理审查。合格医师认证、书面同意与三人复审各自必要。省略参与标准的指引仍不完整，认证文件须保存 | 仅限94D所述行政文书，监管者须定方案和参与两类准则，项目及个体实体资格已另核。licensed为112章第2节有执照的签署医师，consent为已依法知情并以指定表签署，医生已报其他条件，panel为三名主管委任医师已决定批准并通知。file含主管存档和病历副本，固定未向公众开放，排其他法定披露
theorem reviewPanel :
    let f := fun (protocol participation board licensed consent panel file : Bool) =>
      (protocol && participation,board && licensed && consent && panel,file)
    f true false true true true true true = (false,true,true) ∧
    f true true false true true true true = (true,false,true) ∧
    f true true true false true true true = (true,false,true) ∧
    f true true true true false true false = (true,false,false) ∧
    f true true true true true false true = (true,false,true) ∧
    f true true true true true true false = (true,true,false) := by decide

--@ 4529 4530 4531 4532 | 应急令有效期内，产品依法列名或自称受管产品任一路即可落入定义。商业机构持有或分发触发紧急危险认定，持市政证者另有停证裁量。临时列级不等于必然停证 | 仅分析2026年8月28日至2027年8月27日这一设定期间及起点前或一周年后对照，不判断周年当天。early为截至案日已有使期限提前终止的认定。named是实际落入列项，represented为对外标为此类。排司法停止及后续替代。主管和程序另适格，只核应急令本身
theorem emergencyPeriod :
    let f := fun (day : Nat) (early named represented business possession distribution municipal : Bool) =>
      let order := decide (20260828 ≤ day ∧ day < 20270828) && !early && (named || represented)
      let trigger := order && business && (possession || distribution)
      (order,trigger,trigger && municipal)
    f 20260827 false true false true true false true = (false,false,false) ∧
    f 20260828 false false true true true false true = (true,true,true) ∧
    f 20261201 false true false true false true false = (true,true,false) ∧
    f 20261201 false true false false true false true = (true,false,false) ∧
    f 20261201 true true false true true true true = (false,false,false) ∧
    f 20270829 false true false true true true true = (false,false,false) := by decide

--@ 4621 4622 4623 4624 | 目的句与实际自费门有别。列名医院的无保险无公助贫困患者需直接付款时属于两者。另有部分保险仍负共保款者可过适用门，同时必须剔除保险已负担的金额 | 先查贫困、无公助资格的门诊，排扣除额争议。covered为商业保险实付，share为自付共保款，self为此外未获付须本人直接缴的费用，整美元。账单只含这三项，法定资格及其余门槛均另核。第三列为进入后续评估的金额，非应付数。负面对照为未列名且无其他权源的医院
theorem purposeAndScope :
    let f := fun (listed insured : Bool) (covered share self : Nat) =>
      let direct := decide (share > 0 ∨ self > 0)
      let total := covered + share + self
      (listed && !insured && direct,listed && direct,
       if listed && direct then total - covered else 0)
    f true false 0 0 250 = (true,true,250) ∧
    f true true 200 50 0 = (false,true,50) ∧
    f true true 200 0 50 = (false,true,50) ∧
    f true true 250 0 0 = (false,false,0) ∧
    f false false 0 0 250 = (false,false,0) := by decide

--@ 4625 4630 | 四人家庭一万三千至一万三千九百九十九同档。按1978基数直接代入公式和查表，所得月上限仅在年收入一万三千五百时相等。整美元收费过两个测试的判断分歧有精确区间 | 仅重算历史附表A这一行以及原始公式，不推定今日账单或法定舍入。年收入为经调整整美元，费为本月一笔拟计上限测试额，排其他限制。将月金额乘十二消去分数，不设取整
theorem scheduleMidpoint (income fee : Nat) (lo : 13000 ≤ income) (hi : income ≤ 13999) :
    let budget := (12500 * 92 * 8) / 10000
    let table := 205
    let direct := 12 * (fee + budget) ≤ income
    let listed := fee ≤ table
    (income - 12 * budget = 12 * table ↔ income = 13500) ∧
    (listed ∧ ¬direct ↔ fee ≤ 205 ∧ income < 11040 + 12 * fee) ∧
    (direct ∧ ¬listed ↔ 206 ≤ fee ∧ 11040 + 12 * fee ≤ income) ∧
    ((∀ charge : Nat, (12 * (charge + budget) ≤ income ↔ charge ≤ table)) ↔
      13500 ≤ income ∧ income ≤ 13511) := by
  dsimp
  refine ⟨by omega, by omega, by omega, ?_⟩
  constructor
  · intro h
    have a := h 205
    have b := h 206
    omega
  · intro h charge
    omega

--@ 4627 | 同一决定必须先于或同时作成才可送达。若严格要求例外案仍须服务前书面交付，事后作成路径不再有时序解；把交付也随例外放宽则恰在事后决定时出现新序列 | 限已触发(B)(1)至(3)任一例外，申请后时间按离散序号且决定与书面交付可同刻，排另作临时决定、其后改算及其他法源。非例外对照仍要求事前完成。放宽纯属解释比较，无实际裁断
theorem noticeChronology (decision care : Nat) (exceptional : Bool) :
    let permitted := decision < care ∨ (exceptional = true ∧ care < decision)
    let strict := ∃ sent : Nat, permitted ∧ decision ≤ sent ∧ sent < care
    let relaxed := ∃ sent : Nat, permitted ∧ decision ≤ sent ∧ (sent < care ∨ exceptional = true)
    (strict ↔ decision < care) ∧
    ((relaxed ∧ ¬strict) ↔ exceptional = true ∧ care < decision) := by
  dsimp
  have h : (∃ n : Nat, (decision < care ∨ exceptional = true ∧ care < decision) ∧
      decision ≤ n ∧ n < care) ↔ decision < care := by
    constructor
    · rintro ⟨n, _, a, b⟩
      omega
    · intro a
      exact ⟨decision, Or.inl a, Nat.le_refl _, a⟩
  refine ⟨h, ?_⟩
  rw [h]
  constructor
  · rintro ⟨⟨_, h1, _, _⟩, h2⟩
    exact h1.resolve_left h2
  · rintro ⟨u,v⟩
    exact ⟨⟨decision, Or.inr ⟨u,v⟩, Nat.le_refl _, Or.inr u⟩, by omega⟩
--@ 4608 4609 4610 | 室内与室外均须有饮用水。可靠供电的本款门另以遵守其他条款确需为前提。室内通常情形的温度下限与室外防寒庇护的触发点分列，室内辅助通风在八十华氏度正好触发 | 限州规单独的福利检查，假定已持照、过渡期已过且无偏离批准、通常情形的犬猫住所。整华氏度为已记录环境值。power只为电力具备，need是独立法定需要；第三列为室内低温不达标，后两列为额外义务的触发。遮阳防雨等均另核
theorem shelterAudit :
    let f := fun (indoor water power need : Bool) (temp : Nat) =>
      (water,!need || power,indoor && decide (temp < 55),
       !indoor && decide (temp < 55),indoor && decide (80 ≤ temp))
    f true false true true 54 = (false,true,true,false,false) ∧
    f false true false true 54 = (true,false,false,true,false) ∧
    f false true false false 55 = (true,true,false,false,false) ∧
    f true true true false 79 = (true,true,false,false,false) ∧
    f true true true false 80 = (true,true,false,false,true) ∧
    f false false true true 80 = (false,true,false,false,false) := by decide

--@ 4611 4615 | 共同圈舍即使有足够休息面也不许犬猫合住。同一只成猫和其幼猫同处虽不落入非母成猫禁令，仍触发抬高并可同时容纳全体的休息面要求。繁殖群例外不取消这一要求 | 仅比较一猫独居或一幼猫与另一只合住。youngPair指幼猫加一只成年动物，dog为另一只属犬。其余性情、健康、性别及空间等条件另足，colony指永久维持的繁殖群，不把猫犬合住当作例外。仅第二列为本款休息面检查
theorem pairWelfare :
    let f := fun (youngPair dog dam colony raised : Bool) (capacity : Nat) =>
      let pairCats := youngPair && !dog
      ((!youngPair || (!dog && (dam || colony))),
       (!pairCats || raised) && decide (capacity ≥ (if pairCats then 2 else 1)))
    f true true false true true 2 = (false,true) ∧
    f true false true false false 2 = (true,false) ∧
    f true false false true true 1 = (true,false) ∧
    f true false false false true 2 = (false,true) ∧
    f true false false true true 2 = (true,true) ∧
    f false false false false false 1 = (true,true) := by decide

--@ 4611 4612 4613 4614 4616 | 即便同一只犬连续两日的喂养、清洁、活动、观察四类总次均够两次，逐日各门仍可分别不达标。直接督导下代观察被容许，但不满足人员数量或专业监督时不能用次数替代 | 持照机构的两整日普通成年犬福利记录。无特别营养需求，按通常必要频率恰为每日一次，运动的定期性另合格。每类前一日次数为输入，两日该类共两次。观察者均为代班者，direct为受负责照护者直接督导，staff为受训人员充足且监督者背景合格。仅作记录审查
theorem dailyLedger (feed clean exercise observe : Nat) (direct staff : Bool)
    (fe : feed ≤ 2) (cl : clean ≤ 2) (ex : exercise ≤ 2) (ob : observe ≤ 2) :
    let daily := fun n : Nat => 1 ≤ n ∧ 1 ≤ 2 - n
    (daily feed ∧ daily clean ∧ daily exercise ∧ daily observe ∧
        direct = true ∧ staff = true ↔
      feed + clean = 2 ∧ feed = clean ∧ exercise = 1 ∧ observe = 1 ∧
        (staff && direct) = true) ∧
    (daily 2 ∨ daily 0 ↔ False) := by
  dsimp
  cases direct <;> cases staff <;> simp <;> omega

--@ 4616 4617 | 移送发生在同一持照机构两处或跨机构时，明显痛苦触发特别照护要求。既有常规记录和兽医督导都充分也不消除该义务 | 例举一只犬的行政检查。within指同一机构两处，across为跨机构，distress为可见明显痛苦。第一列为特别门要求尽快提供必要兽医照护，第二列为常规项目督导与记录审查。未触发特别门不排除其他义务
theorem welfareRecords :
    let f := fun (within across distress supervised records : Bool) =>
      ((within || across) && distress,supervised && records)
    f true false true true true = (true,true) ∧
    f false true true true false = (true,false) ∧
    f true false false false true = (false,false) ∧
    f false false true true true = (false,true) ∧
    f false true false true false = (false,false) := by decide

--@ 4618 4620 | 对必须事先批准的个案，若法院仅宣布机构存档句无效，文书审查结果发生改变恰在已事先获书面批准但未归档。事后补签不因此成为事先批准 | 假设适用偏离审批，审批主体与伦理、福利实体准则均已另核。prior仅为时间条件，written表示确有正式书面文书，filed指其可在机构存档中查到。局部失效纯为假设
theorem approvalFiling (prior written filed : Bool) :
    let before := prior && written && filed
    let after := prior && written
    (before ≠ after ↔ prior = true ∧ written = true ∧ filed = false) ∧
    (prior = false → after = false) := by
  cases prior <;> cases written <;> cases filed <;> decide

--@ 2153 2154 2155 2156 2168 | 有资质且训练合格者监督下的疾病治疗例外和普通会员制设施分开。没有单次收费也可属顾客。仅假设首检期限对该设施失效，不会一并免掉书面投诉后的检查或规章中未成年顾客限制 | 单一用途，不以混合设备推整间豁免。therapy指确属合格光疗设备且有执照提供者为治病而用，trained为具备指定培训且本人用或监督。membership为明确附送使用权，无任何其他收费，成年按实足岁。无另令或批准。首列仅是第三十一日尚未首检触发的逾期，未进行其他检查。不涉及.015(A)至(C)，.015(D)的医师设备例外另核，保留上位法约束
theorem ordinaryMembership :
    let f := fun (therapy trained membership written invalid : Bool) (age : Nat) =>
      let applies := !(therapy && trained)
      (applies && !invalid,applies && written,applies && membership && decide (age < 18))
    f false false true true true 17 = (false,true,true) ∧
    f false false true false false 18 = (true,false,false) ∧
    f false true false true false 17 = (true,true,false) ∧
    f true true true true false 17 = (false,false,false) ∧
    f true false true true false 17 = (true,true,true) := by decide

--@ 2895 2898 2899 2900 | 成人日间项目的规章既及拟办也及在营者，不因此允许凭首次申请即营运。2015年1月2日前在营的过渡项目及时申请待决时才在本例获替代效力。共同申请人可由一人签署并证明其余均收副本 | 均在麻州，按单一拟服务对象测试，尚未获许可的拟办者未开业。唯一服务对象，除年龄外项目定义全足，限社区非居住项目。场景一采用固定文本回看2015年5月2日，已按时于5月1日提交齐备申请及合规声明，无其他缺失，未获执照。场景二的签署测试独立于前述完整性假定，至少两名共同申请人，均用规定表并承诺伪证责任，one为单人签署
theorem dayProgram :
    let f := fun (operating proposed : Bool) (age start : Nat) (pending one copies allSigned : Bool) =>
      let scope := (operating || proposed) && decide (age ≥ 18)
      (scope,scope && operating && decide (start < 20150102) && pending,
       scope && (allSigned || (one && copies)))
    f true false 18 20150101 true true true false = (true,true,true) ∧
    f true false 18 20150102 true true true false = (true,false,true) ∧
    f true false 18 20150101 false true false false = (true,false,false) ∧
    f false true 18 20150612 true false false true = (true,false,true) ∧
    f false true 17 20150612 true true true false = (false,false,false) ∧
    f false false 22 20150612 true true true false = (false,false,false) := by decide

--@ 2153 2167 | 在治疗疾病、许可与培训条件均另足时，狭读医师的专门设备豁免不及非医师提供者，不能直接推到设施例外。若把两处主体都改读为医师，设施筛选改变恰在合格提供者没有医师身份时 | 仅比较两个用词，自身使用同一合格设备，资格与治疗权限独立交由主管核定，不主张存在依法可独立行事的非医师案例。排.015(A)至(C)，无混用。第一列为设施豁免，第二列为设备本身的(D)项豁免，不推最终许可判断
theorem providerOrPhysician (provider physician training : Bool) (narrow : physician = true → provider = true) :
    let facility := provider && training
    let equipment := physician && training
    (equipment = true → facility = true) ∧
    (facility ≠ equipment ↔ provider = true ∧ training = true ∧ physician = false) := by
  cases provider <;> cases physician <;> cases training <;> simp_all

--@ 31511 2155 | 每次实际使用均须签署确认。先前六个月内签过，可不重复签指定表；若另签合格确认即可同时过两门。仅看规章指定表会漏的恰是已签旧表且本次两种确认都没有的情形。若本次只接受同时符合两者的合一文件，叠加重签条件永不改变每次确认门 | 成年人同一普通设施每次实际使用，已给合格警告并完成其他义务。old指在前六个月内同人签妥指定表，避开边界。form为本次事前重签且内容和手续另足法定已阅读理解确认，other是本次另签法定确认且非该表。不把免重复签当禁止重签，文书可分与合一均为条件模型。合同单独签续另论
theorem signatureLayers (old form other : Bool) :
    let statutory := form || other
    let regulatory := old || form
    ((regulatory && statutory) = true ↔ form = true ∨ (old = true ∧ other = true)) ∧
    ((regulatory && !statutory) = true ↔ old = true ∧ form = false ∧ other = false) ∧
    ((statutory && !regulatory) = true ↔ other = true ∧ form = false ∧ old = false) ∧
    (other = false → (regulatory && statutory) = statutory) := by
  cases old <;> cases form <;> cases other <;> decide

--@ 31511 2155 | 在三次事件中第一日签约但未计划当日使用，次日首次使用并签指定表，次月复访。若仅检查两次使用时的指定表，即使没有签约时与复访时两次书面确认仍通过。补齐两次可同时通过 | 2026年4月1日仅为远程独立签约，已取得警告，无更早签表，4月2日签合一文书，5月2日再次使用。合同日与再访日的确认均为独立合格书面确认，不是指定表。仅考察使用前签指定表这一款，假定所有另须提供的警告、签章与备案均妥。三次事件非三次实际使用
theorem repeatCustomer :
    let f := fun (contract first repeatVisit : Bool) =>
      let before := fun (recent signed : Bool) => recent || signed
      let initial := before false first
      let again := before first false
      (initial && again,contract && first && repeatVisit)
    f false true false = (true,false) ∧
    f true true false = (true,false) ∧
    f false true true = (true,false) ∧
    f true true true = (true,true) ∧
    f true false true = (false,false) := by decide
end MA.Publichealth70.Publichealth
#print axioms MA.Publichealth70.Publichealth.noticeMismatch
#print axioms MA.Publichealth70.Publichealth.furtherHearing
#print axioms MA.Publichealth70.Publichealth.distinctConsequences
#print axioms MA.Publichealth70.Publichealth.separateNotices
#print axioms MA.Publichealth70.Publichealth.clocksAndCeiling
#print axioms MA.Publichealth70.Publichealth.communityScope
#print axioms MA.Publichealth70.Publichealth.powerCosts
#print axioms MA.Publichealth70.Publichealth.contactRecord
#print axioms MA.Publichealth70.Publichealth.inspectionRight
#print axioms MA.Publichealth70.Publichealth.driverRights
#print axioms MA.Publichealth70.Publichealth.twoPermits
#print axioms MA.Publichealth70.Publichealth.inspectionAndConsent
#print axioms MA.Publichealth70.Publichealth.reportPriority
#print axioms MA.Publichealth70.Publichealth.reportTransition
#print axioms MA.Publichealth70.Publichealth.mailDeadline
#print axioms MA.Publichealth70.Publichealth.referralRecord
#print axioms MA.Publichealth70.Publichealth.directorBoundary
#print axioms MA.Publichealth70.Publichealth.directorInvariant
#print axioms MA.Publichealth70.Publichealth.thresholdProjection
#print axioms MA.Publichealth70.Publichealth.twoOffers
#print axioms MA.Publichealth70.Publichealth.priorDirector
#print axioms MA.Publichealth70.Publichealth.extraCredits
#print axioms MA.Publichealth70.Publichealth.advancement
#print axioms MA.Publichealth70.Publichealth.professionalScope
#print axioms MA.Publichealth70.Publichealth.trainees
#print axioms MA.Publichealth70.Publichealth.credentials
#print axioms MA.Publichealth70.Publichealth.managementFile
#print axioms MA.Publichealth70.Publichealth.firstProgram
#print axioms MA.Publichealth70.Publichealth.attendance
#print axioms MA.Publichealth70.Publichealth.workplaceReport
#print axioms MA.Publichealth70.Publichealth.localSubstitute
#print axioms MA.Publichealth70.Publichealth.overlappingReports
#print axioms MA.Publichealth70.Publichealth.destinations
#print axioms MA.Publichealth70.Publichealth.addressees
#print axioms MA.Publichealth70.Publichealth.administrativeCategories
#print axioms MA.Publichealth70.Publichealth.scopeOfOrder
#print axioms MA.Publichealth70.Publichealth.proceduralRights
#print axioms MA.Publichealth70.Publichealth.differentVisitors
#print axioms MA.Publichealth70.Publichealth.certification
#print axioms MA.Publichealth70.Publichealth.programReach
#print axioms MA.Publichealth70.Publichealth.minimumSafeguards
#print axioms MA.Publichealth70.Publichealth.dischargeNotice
#print axioms MA.Publichealth70.Publichealth.managementBranches
#print axioms MA.Publichealth70.Publichealth.privateDwelling
#print axioms MA.Publichealth70.Publichealth.kioskRecords
#print axioms MA.Publichealth70.Publichealth.separateFiles
#print axioms MA.Publichealth70.Publichealth.accountingPeriods
#print axioms MA.Publichealth70.Publichealth.separateAgencies
#print axioms MA.Publichealth70.Publichealth.beachOrder
#print axioms MA.Publichealth70.Publichealth.parentChoice
#print axioms MA.Publichealth70.Publichealth.notExclusive
#print axioms MA.Publichealth70.Publichealth.advice
#print axioms MA.Publichealth70.Publichealth.seating
#print axioms MA.Publichealth70.Publichealth.retainedLocal
#print axioms MA.Publichealth70.Publichealth.employmentReview
#print axioms MA.Publichealth70.Publichealth.recordCustody
#print axioms MA.Publichealth70.Publichealth.purposeBound
#print axioms MA.Publichealth70.Publichealth.labelRights
#print axioms MA.Publichealth70.Publichealth.twoLists
#print axioms MA.Publichealth70.Publichealth.followupDocument
#print axioms MA.Publichealth70.Publichealth.consecutiveRecords
#print axioms MA.Publichealth70.Publichealth.reviewPanel
#print axioms MA.Publichealth70.Publichealth.emergencyPeriod
#print axioms MA.Publichealth70.Publichealth.purposeAndScope
#print axioms MA.Publichealth70.Publichealth.scheduleMidpoint
#print axioms MA.Publichealth70.Publichealth.noticeChronology
#print axioms MA.Publichealth70.Publichealth.shelterAudit
#print axioms MA.Publichealth70.Publichealth.pairWelfare
#print axioms MA.Publichealth70.Publichealth.dailyLedger
#print axioms MA.Publichealth70.Publichealth.welfareRecords
#print axioms MA.Publichealth70.Publichealth.approvalFiling
#print axioms MA.Publichealth70.Publichealth.ordinaryMembership
#print axioms MA.Publichealth70.Publichealth.dayProgram
#print axioms MA.Publichealth70.Publichealth.providerOrPhysician
#print axioms MA.Publichealth70.Publichealth.signatureLayers
#print axioms MA.Publichealth70.Publichealth.repeatCustomer
