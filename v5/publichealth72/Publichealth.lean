import Std
namespace MA.Publichealth72.Publichealth
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section22I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94C/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section111B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section128H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section223
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111N/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter114/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section174D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter270/Section22
-- https://www.mass.gov/regulations/105-CMR-17100-massachusetts-first-responder-training
-- https://www.mass.gov/regulations/105-CMR-18000-the-operation-approval-and-licensing-of-clinical-laboratories
-- https://www.mass.gov/regulations/105-CMR-22300-pediatric-immunization-program-assessment
-- https://www.mass.gov/regulations/105-CMR-22500-nutrition-standards-for-competitive-foods-and-beverages-in-public-schools
-- https://www.mass.gov/regulations/105-CMR-26000-prohibition-against-certain-fishing-in-new-bedford-harbor
-- https://www.mass.gov/regulations/105-CMR-27100-postpartum-depression-screening-and-reporting
-- https://www.mass.gov/regulations/105-CMR-30100-cancer-registry
-- https://www.mass.gov/regulations/105-CMR-30500-confidential-birth-information
-- https://www.mass.gov/regulations/105-CMR-30900-safe-driving
-- https://www.mass.gov/regulations/105-CMR-31500-cremation-of-bodies-received-from-outside-massachusetts
-- https://www.mass.gov/regulations/105-CMR-42000-state-sanitary-code-chapter-iii-farm-labor-camps
-- https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
-- https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
-- https://www.mass.gov/regulations/105-CMR-66100-regulations-implementing-mgl-c270-s22
-- https://www.mass.gov/regulations/105-CMR-72400-implementation-of-mgl-c-94d-the-controlled-substances-therapeutic-act
-- https://www.mass.gov/regulations/105-CMR-72600-temporary-placement-of-kratom-in-schedule-1-pursuant-to-mgl-c-94c-ss-2a
-- https://www.mass.gov/regulations/105-CMR-91000-licensure-of-research-institutions-using-dogs-or-cats-in-research-and-education
-- https://www.mass.gov/regulations/105-CMR-96000-biotechnology-stem-cell-research
-- https://www.mass.gov/regulations/105-CMR-97000-pharmaceutical-and-medical-device-manufacturer-conduct

--@ 4634 4636 4638 | 患者收到充分说明与后续研究捐献的书面同意分别审查。每个单方条件都不能推出另一个。书面同意即便齐备，亦不能凭此推定早先告知及时 | 限定.008(B)的患者随后成为.006(C)所列捐献人，.004审查委员会条件作为有效外部判断。及时告知与书面同意分别取证，未评估医疗或研究行为。
theorem languageAndRecord :
    ∀ notice written board understandable complete : Bool,
      let consent := written && board && understandable && complete
      let both := notice && consent
      (notice = true ∧ both = false ↔
        notice = true ∧ (written = false ∨ board = false ∨ understandable = false ∨ complete = false)) ∧
      (consent = true ∧ both = false ↔
        written = true ∧ board = true ∧ understandable = true ∧ complete = true ∧ notice = false) ∧
      ((∀ notified : Bool, (notified && consent) = consent) ↔ consent = false) := by decide

--@ 4634 4636 | 在仅有已核定为合理的可报销费用时，禁止有偿交易的判断不等同于禁止任何金钱交付。两种编码差集恰为有正额给付且不超过合理报销额 | 仅审.006(A)和(C)(1)的对价条件，主体、明知与研究目的等其余要件已独立成立。用相同单位的整数表示费用和给付，付款专用于报销，超额均属对价，无实物利益。不是捐献许可结论。
theorem reimbursementIsNotPayment (costs paid : Nat) :
    let valuable := costs < paid
    let anyMoney := 0 < paid
    (valuable → anyMoney) ∧
    ((anyMoney ∧ ¬valuable) ↔ 1 ≤ paid ∧ paid ≤ costs) ∧
    ((∀ amount : Nat, (0 < amount ↔ costs < amount)) ↔ costs = 0) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro all
    have h := all 1
    omega
  · intro zero amount
    omega

--@ 4635 4636 | 同一历史事实中，.005(A)所涉明知且唯一目的，也由.006(C)(3)作为后续资格的否定条件使用。误将唯一目的降为任何目的，会额外排除有该目的也有另一独立目的的情形 | 只研究法律主观要素。固定前项明定的案件类型、同一历史事件已知和目的可核。两个意图可以同时存在，其他实体条件外部给定。未命中一项禁止不等于取得许可。
theorem knowinglyAndSoleIntent :
    ∀ knowledge researchPurpose independentOtherPurpose otherRequirements : Bool,
      let earlier := knowledge && researchPurpose && !independentOtherPurpose
      let later := otherRequirements && !earlier
      let broad := knowledge && researchPurpose
      ((earlier && later) = false) ∧
      (later = true ∧ (otherRequirements && !broad) = false ↔
        knowledge = true ∧ researchPurpose = true ∧ independentOtherPurpose = true ∧
        otherRequirements = true) ∧
      ((earlier || later) = false ↔ earlier = false ∧ otherRequirements = false) := by decide

--@ 4634 4637 | 行为主体包括法人。对两个分款均使用明知门时，仅把明知协助和明知的特定目的交易并成合取，会漏掉恰有一个分支成立的案件。再限定为自然人会漏掉法人中的任一已成立分支 | 只对.007两项明知禁止的合并标记，不处理首句一般禁止。取自然人和法人两类互斥主体，活动与目的均为经独立认定的法律事实，排除其他行为分支。未推定处罚、归责或其他合法性。
theorem personsAndProhibitions :
    ∀ corporate knowledge assistance coveredTransaction purpose : Bool,
      let first := knowledge && assistance
      let second := knowledge && coveredTransaction && purpose
      let flagged := first || second
      (flagged = true ∧ (first && second) = false ↔
        knowledge = true ∧ assistance ≠ (coveredTransaction && purpose)) ∧
      (flagged = true ∧ (!corporate && flagged) = false ↔
        corporate = true ∧ knowledge = true ∧ (assistance = true ∨
         (coveredTransaction = true ∧ purpose = true))) := by decide

--@ 3565 3572 | 总则单列核实准确性的必要部分。检查条并列准确完整与查缺两项用途。把并列语句读成每份资料须同时服务两用途，会遗漏单为核准确性所必需的部分；即使补回总则明确的一支，仍会漏掉只为查缺者 | 限已授权登记处人员核查，逐项资料判别。将为保证所报准确完整而必要和为找出漏报而必要分别作为给定事实。仅比较.001(D)目的与.035(A)两种解释的必要范围，未认定开放全部病历或向外披露。
theorem accuracyAndMissingReports :
    ∀ accuracy missing : Bool,
      let cumulative := accuracy && missing
      let byPurpose := accuracy || missing
      let restoreAccuracy := cumulative || accuracy
      (byPurpose = true ∧ cumulative = false ↔ accuracy ≠ missing) ∧
      (accuracy = true ∧ cumulative = false ↔ accuracy = true ∧ missing = false) ∧
      (byPurpose = true ∧ restoreAccuracy = false ↔ accuracy = false ∧ missing = true) := by decide

--@ 3565 3572 3573 | 有核验必要并能由登记处调阅，不意味着登记处能向外再披露。反向看，获准统计用途也不说明该资料必须为核验调取。两种方向分别有见证 | 看同一已上报资料项。内部查档限定.035(A)的准确核验目的，排除其他调阅依据。对外仅取.040(A)(7)的已授权非营利机构代表，目的依.001(E)在所列范围内，并须数据交换协议与附加条件。未认定有义务披露。
theorem inboundAndOutbound :
    ∀ necessary purpose agreement conditions : Bool,
      let inbound := necessary
      let outbound := purpose && agreement && conditions
      (inbound = true ∧ outbound = false ↔
        necessary = true ∧ (purpose = false ∨ agreement = false ∨ conditions = false)) ∧
      (outbound = true ∧ inbound = false ↔
        purpose = true ∧ agreement = true ∧ conditions = true ∧ necessary = false) := by decide

--@ 3567 | 医务人员个人申报例外在于知道医院已报或将报。若只核实际已报，既会让不知情者漏报，也会向只知道将报者多要一份；医院本身的义务不因例外解除 | 固定机构和个人各自满足申报范围，已知已报与已知将报都按事实认定。两种知识在本例互斥且真实，已报与将报按同一报告分开；机构在涉案个人之外另核。
theorem providerKnows :
    ∀ already knowsPast knowsFuture : Bool,
      let factual := (!knowsPast || already) && (!knowsFuture || !already)
      let personal := !(knowsPast || knowsFuture)
      let byReceipt := !already
      (factual = true → ((personal = true ∧ byReceipt = false) ↔
        already = true ∧ knowsPast = false)) ∧
      (factual = true → ((byReceipt = true ∧ personal = false) ↔
        knowsFuture = true)) ∧
      (factual = true → (personal = byReceipt ↔ already = knowsPast ∧ knowsFuture = false)) := by decide

--@ 3567 3571 | 诊断在外地而后首次接触本机构时，若一律套诊断后180日，会在诊断时限之后且首次接触时限以内误判逾期。在仅允许接触后报送的模型里，两个时钟的差集非空恰在首次接触晚于诊断 | 固定.010范围，本地机构确实另有申报义务，符合.030的外部先行条件，允许接触当日申报、末日计入。补充材料另有及时送达要求，不重新起算180日。
theorem firstContactNotDiagnosis (diagnosis first : Nat) (order : diagnosis ≤ first) :
    let start := max first (diagnosis + 181)
    let lateOnlyByDiagnosis := fun reported : Nat =>
      first ≤ reported ∧ reported ≤ first + 180 ∧ diagnosis + 180 < reported
    (∀ reported, lateOnlyByDiagnosis reported ↔ start ≤ reported ∧ reported ≤ first + 180) ∧
    ((∃ reported, lateOnlyByDiagnosis reported) ↔ diagnosis < first) := by
  dsimp
  constructor
  · intro reported
    omega
  constructor
  · rintro ⟨day,h⟩
    omega
  · intro gap
    exact ⟨first + 180, by omega⟩

--@ 3573 | 家长本人申请须交经认证出生证副本。家长为指定人申请写的是年龄证明。假设经认证出生证充分、另有独立认可的年龄证明时，把两条都改为前者，变化恰在指定人身份文件合格且仅备其他年龄证明 | 同一未成年人、家长另签署两份合格申请，指定人一件明确指定收件人。按.040(A)(2)与(6)，两件身份材料独立核验，其他门槛齐备。仅比较条文中的许可条件，其他年龄证明是否实际认可待另核。
theorem birthCertificateVersusAge :
    ∀ certified alternative parentId recipientId : Bool,
      let direct := parentId && certified
      let byDesignation := recipientId && (certified || alternative)
      let rigid := recipientId && certified
      (byDesignation = true ∧ rigid = false ↔
        recipientId = true ∧ certified = false ∧ alternative = true) ∧
      (direct = true ∧ byDesignation = false ↔
        parentId = true ∧ certified = true ∧ recipientId = false) ∧
      (direct = true → rigid = byDesignation) := by decide

--@ 3573 | 两申请同时从同一套年龄材料取证。若指定路径允许经认可的其他年龄证明，可能通过的组合恰比统一要求出生证多出“家长直取不通过、指定对象受领通过”。单独观察任何一路的可能值，均为可通过或不通过 | 固定两件各自的签署、认证、身份与指定条件合格，同一情景内年龄证据共用，跨情景可变化。独立被认可的替代证明可用是假设，统一要求出生证是假想改写。通过指证据条件，未预测机关行使裁量。
theorem familyProjections :
    ∀ parentOK agentOK : Bool,
      let contextual := fun (p a : Bool) =>
        ∃ cert other : Bool, p = cert ∧ a = (cert || other)
      let uniform := fun (p a : Bool) => ∃ cert : Bool, p = cert ∧ a = cert
      (contextual parentOK agentOK ↔ (parentOK = true → agentOK = true)) ∧
      (uniform parentOK agentOK ↔ parentOK = agentOK) ∧
      (contextual parentOK agentOK ∧ ¬uniform parentOK agentOK ↔
        parentOK = false ∧ agentOK = true) ∧
      (∃ a, contextual parentOK a) ∧ (∃ a, uniform parentOK a) ∧
      (∃ p, contextual p agentOK) ∧ (∃ p, uniform p agentOK) := by decide

--@ 3573 | 家长委托他人时，部门见证要求家长出示合格证件，公证是签名认证的另一支。即使走公证，仍须另核收件人证件。将公证扩张成免除收件人证件会多放一类，反向把家长现场证件强加给公证分支也会多拒一类 | 限.040(A)(6)、(B)、(C)对部门收件条件的核验。notarized 表示外部合法公证，未论公证人能否无证件办理。家长现场出示与收件人出示相互独立。
theorem witnessDoesNotIdentifyRecipient :
    ∀ witness parentProof notarized recipientProof : Bool,
      let signed := (witness && parentProof) || notarized
      let eligible := signed && recipientProof
      let loose := (witness && parentProof && recipientProof) || notarized
      let excess := eligible && parentProof
      (loose = true ∧ eligible = false ↔ notarized = true ∧ recipientProof = false) ∧
      (eligible = true ∧ excess = false ↔
        notarized = true ∧ recipientProof = true ∧ parentProof = false) := by decide

--@ 3573 | 相片与签字或记号必须同属一份身份证件。把两份证件的不同要素拼在一起核验，只有两件各缺相反一项时才会放宽结果 | 只审.040(C)要求的两个明列要素，两份证件除所问字段外合格且同属一人，签字和记号合为一项。未评价其他法定证件。
theorem pictureAndMark :
    ∀ pictureA markA pictureB markB : Bool,
      let actual := (pictureA && markA) || (pictureB && markB)
      let joined := (pictureA || pictureB) && (markA || markB)
      (actual = true → joined = true) ∧
      (joined = true ∧ actual = false ↔
        (pictureA = true ∧ markA = false ∧ pictureB = false ∧ markB = true) ∨
        (pictureA = false ∧ markA = true ∧ pictureB = true ∧ markB = false)) := by decide

--@ 31344 3573 | 考虑上位法与其余授权后，若两人各自另有资格，统一出生证要求仍会删掉一种联合证据结果。若指定受领人欠缺独立上位依据，改写对任一材料组合都无影响。若仅家长直取欠依据，改写可改变一份档案而未必改变可达集合 | 把第111章111B节关于书面请求与另行释放的依据分别作为已审定的外部事实。未认定家长自动属于监护人或可无条件指定他人，未假定.040允许越过上位法。档案共同，年龄证明的两种形式均有可能。
theorem upperRuleProjection :
    ∀ parentGround recipientGround : Bool,
      let ordinary := fun (p a : Bool) =>
        ∃ cert alt : Bool, p = (parentGround && cert) ∧ a = (recipientGround && (cert || alt))
      let narrow := fun (p a : Bool) =>
        ∃ cert : Bool, p = (parentGround && cert) ∧ a = (recipientGround && cert)
      ((∀ p a, ordinary p a ↔ narrow p a) ↔
       parentGround = false ∨ recipientGround = false) ∧
      ((∀ cert alt : Bool, (recipientGround && (cert || alt)) = (recipientGround && cert))
         ↔ recipientGround = false) ∧
      (ordinary false true ∧ ¬narrow false true ↔
        parentGround = true ∧ recipientGround = true) := by decide

--@ 31344 3565 3573 | 授权资料披露与研究结果不得识别参与者是两个关口。若单看已核准目的和数据交换条件，仍会漏掉研究公开了身份的情形。未公开身份也不反向赋予资料取得权 | 固定同一受托研究还符合癌症统计的.040(A)(7)范围，主体与机关授权已独立确认，无其他披露途径。仅区分部门是否可给资料和研究是否识别当事人，不裁判其他隐私规则。
theorem studyVersusRelease :
    ∀ purpose agreement terms identifies : Bool,
      let disclosed := purpose && agreement && terms
      let checks := disclosed && !identifies
      (disclosed = true ∧ checks = false ↔
        purpose = true ∧ agreement = true ∧ terms = true ∧ identifies = true) ∧
      (identifies = false ∧ checks = false ↔
        identifies = false ∧ (purpose = false ∨ agreement = false ∨ terms = false)) := by decide

--@ 4416 44582 4417 | 被引州法分别出现会员期限与场地租期两个90日，且个人仍要符合正式会员条件。只核场地将漏掉会员期限太短或个人与正式会员条件有别者。宗教场所例外只解除第一个90日门 | 仅比较.003引入的会员团体定义、州法的书面租赁分支及.100(B)(1)的个人资格。固定非公共建筑、非自有场地、普通会员单独在场，均无其他适用障碍。租期以连续日计，会员门看章程规定而非个人已经历天数。
theorem separateNinetyDays (memberTerm leaseDays : Nat) (worship regularTerms : Bool) :
    let organization := worship = true ∨ 90 ≤ memberTerm
    let leased := 90 ≤ leaseDays
    let allGates := organization ∧ leased ∧ regularTerms = true
    (leased ∧ ¬allGates ↔
      90 ≤ leaseDays ∧ ((worship = false ∧ memberTerm < 90) ∨ regularTerms = false)) ∧
    (worship = true → (allGates ↔ 90 ≤ leaseDays ∧ regularTerms = true)) ∧
    (allGates → 90 ≤ leaseDays) := by
  cases worship <;> cases regularTerms <;> simp <;> omega

--@ 4414 4416 4418 44582 | 将州法所引户外定义按“不能被围合”的结构能力读取，再与规章所说已经装上围挡时视为封闭取交。若只核现场已有围挡，两种审核只在具备围合能力、现场未围合且其他门均通过时不同 | 仅测试解释敏感性。按.003引入第270章22节定义。把能力解释当作较严假设，.200(1)是单向排除，未安装不单独充分。固定外部认定空气条件成立，现场围合的结构必有能力，.001允许另有地方限制，不视为实际获得吸烟许可。
theorem capabilityAndActualWalls :
    ∀ capable installed separated noMigration localBan : Bool,
      let consistent := !installed || capable
      let current := !installed && separated && noMigration && !localBan
      let both := current && !capable
      (current = true ∧ both = false ↔
        capable = true ∧ installed = false ∧ separated = true ∧
        noMigration = true ∧ localBan = false) ∧
      (consistent = true → (both = true ↔
        capable = false ∧ separated = true ∧ noMigration = true ∧ localBan = false)) ∧
      (localBan = true → (both = current ∧ current = false)) := by decide

--@ 4417 44582 | 临时人员不因身份当然算团体雇员。若其同时符合受邀来客的陪同登记条件，仅从正面名单推断就会漏掉A项的独立在场禁止 | 固定一位非会员进入团体室内且不在.100(C)分区，在场其他人均满足要求。临时雇员以实际在场身份认定，受邀登记字段与陪同持续性独立。只比较.100(A)(2)(4)、(B)与州法相应身份限制。
theorem employeeOrGuest :
    ∀ temporary invited accompanied logged : Bool,
      let guest := invited && accompanied && logged
      let actual := guest && !temporary
      (guest = true ∧ actual = false ↔
        temporary = true ∧ invited = true ∧ accompanied = true ∧ logged = true) ∧
      ((invited && !temporary) = true ∧ actual = false ↔
        invited = true ∧ temporary = false ∧ (accompanied = false ∨ logged = false)) := by decide

--@ 3573 | 若改为每份申请可各自附上或不附出生证，分别审查，两个口径均能实现全部四种联合结果。同一未成年人并不意味着两份材料必然相同 | 保留两件各自合法其余条件。从两个收件卷各自证明是否齐备的角度改动模型，允许卷间材料不同且不共享。仅为说明前一命题对共享假设的依赖。
theorem separateEvidenceFiles :
    ∀ parentOK agentOK : Bool,
      (∃ directCert delegatedCert alternative : Bool,
        parentOK = directCert ∧ agentOK = (delegatedCert || alternative)) ∧
      (∃ directCert delegatedCert : Bool,
        parentOK = directCert ∧ agentOK = delegatedCert) := by decide

--@ 3573 | 同一套年龄材料由两件申请共用时，改写保持每一份档案结果相同的充要条件是没有任何可独立替代出生证的年龄证明。是否认可替代证明必须另有依据 | 固定其余授权与两件签署、身份材料全部合格。hasAlternative 只表示候选替代材料是否提交，accepted 表示它是否经独立确认足以证明年龄。认证出生证本身有效。
theorem alternativeProofIsAnAssumption :
    ∀ accepted : Bool,
      let original := fun (cert hasAlternative : Bool) => cert || (hasAlternative && accepted)
      ((∀ cert hasAlternative, original cert hasAlternative = cert) ↔ accepted = false) ∧
      ((∃ cert hasAlternative, cert = false ∧ original cert hasAlternative = true)
        ↔ accepted = true) := by decide

--@ 31528 3501 3502 | 同一公校校内销售，按第111章223(c)(2)和定义将售货机规则覆盖竞争饮料，与仅按规章分项中的食品窄读比较。窄读遗漏恰在放学超过30分钟、未加严、属受管饮料、售货机销售时。对其他行不改变结果 | 比较105 CMR 225.100(A)(1)(2)窄读与将(2)按州法列举品类协调的读法。仅限放学后销售时段，排(A)(3)(4)、联邦供餐及无糖碳酸水。售货机指食品或饮料的同一交易方式，食品与饮料在窄读中互斥。未判州法30分表述本身的含义。
theorem vendingBeverage (minutes : Nat) (vending beverage extended : Bool) :
    let ordinary := minutes ≤ 30 ∨ extended = true
    let narrow := ordinary ∨ (vending = true ∧ beverage = false)
    let inclusive := ordinary ∨ vending = true
    (narrow → inclusive) ∧
    (inclusive ∧ ¬narrow ↔
      31 ≤ minutes ∧ extended = false ∧ vending = true ∧ beverage = true) ∧
    (vending = true → inclusive) := by
  cases vending <;> cases beverage <;> cases extended <;> simp <;> omega

--@ 31528 3501 3502 | 对竞争食品，售货机全时要求与活动及特定果蔬两类全时排除可交叠。若活动优先仍保留果蔬分歧，则两种果蔬优先次序的结果只在非活动、售货机、符合果蔬条件时不同 | 仅就(A)(2)(3)(4)文字对照。modeled 是已排除联邦供餐等定义例外的竞争食品，普通时段门由另一项给定。假设活动项优先作为一个解释方案，不判州法是否排除较细果蔬分类。
theorem eventAndFruit :
    ∀ modeled ordinary vending event produce : Bool,
      let positive := modeled && vending
      let negative := modeled && (event || produce)
      let exemptionFirst := modeled && !event && !produce && (ordinary || vending)
      let vendingOverProduce := modeled && !event && (vending || (ordinary && !produce))
      (positive = true ∧ negative = true ↔
        modeled = true ∧ vending = true ∧ (event = true ∨ produce = true)) ∧
      (vendingOverProduce = true ∧ exemptionFirst = false ↔
        modeled = true ∧ event = false ∧ vending = true ∧ produce = true) ∧
      (exemptionFirst = true → vendingOverProduce = true) := by decide

--@ 3502 31528 | 售货机中商品纳入一般营养标准，并不表示任何机器都必须提供果蔬。两种机器例外是并集，若误用交集，影响的仅是恰具一个例外特征的地点 | 仅比较法规(D)(2)地点义务与州法售货机一般规范的不同对象。限本来有售食地点且符合其他前提的机器，饮料专售作为明文排除标签单独核对。未把果蔬豁免当作取消全部地点义务的理由。
theorem vendingScopeNotOffering :
    ∀ unrefrigerated beveragesOnly : Bool,
      let duty := !(unrefrigerated || beveragesOnly)
      let tooBroad := !(unrefrigerated && beveragesOnly)
      (duty = true → tooBroad = true) ∧
      (tooBroad = true ∧ duty = false ↔ unrefrigerated ≠ beveragesOnly) ∧
      (unrefrigerated = true → duty = false) := by decide

--@ 3304 3307 3308 | 制定职责所称若干警员不能等同于所有警员。若把该群体一并纳入，会把主要做文书行政工作的人员及实际持证并从事急救响应的人员也纳入。把持证与在岗两项从合取误改为析取，又会漏掉一类转岗者 | 限.010所称警务人员和.040、.050的具体范围。固定地方警察部门成员，除文职排除外满足第111章201节义务。在岗指从事EFR工作，持证与在岗事实独立，未判持证失效或其他培训制度。
theorem departmentAndWorker :
    ∀ clerical certified working : Bool,
      let ordinary := !clerical && !(certified && working)
      let tooNarrow := !clerical && !(certified || working)
      (ordinary = false ↔ clerical = true ∨ (certified = true ∧ working = true)) ∧
      (ordinary = true ∧ tooNarrow = false ↔ clerical = false ∧ certified ≠ working) ∧
      (tooNarrow = true → ordinary = true) := by decide

--@ 3308 3309 | 由州或其地方分支任命的专职与临时救生员均适用首次受雇后15日的外限。若错误地对临时人员改用一般年度外限，额外容许的日序从16到周年日 | 在.040范围内且适用标准均已独立确认，临时与永久互斥。首日到周年日的日数由历法输入，允许首日与边界日，不判断尽快义务。
theorem temporaryAndPermanent (anniversary days : Nat) (temporary : Bool) (year : 365 ≤ anniversary) :
    let proper := days ≤ 15
    let broad := if temporary then days ≤ anniversary else days ≤ 15
    (proper → broad) ∧
    ((broad ∧ ¬proper) ↔ temporary = true ∧ 16 ≤ days ∧ days ≤ anniversary) := by
  cases temporary <;> simp <;> omega

--@ 3343 3345 3348 | 适用时才须另行申领实验室执照，不表示无需遵守共同最低标准。将医院核准证与独立执照两类申请压成任一材料即可时，只有提交了另一类而缺本类且共同条件已过的档案被误放 | 取.001的运营与适用时许可之区分，具体依据.003和.030(A)。仅有第51节持牌医院控制的单位与普通独立单位两类，排除专项计划、等效认定与豁免。只检查申报材料种类与共同门槛，不推定核准。
theorem twoFilingTracks :
    ∀ controlled baseline applicationForApproval applicationForLicense : Bool,
      let required := if controlled then applicationForApproval else applicationForLicense
      let actual := baseline && required
      let merged := baseline && (applicationForApproval || applicationForLicense)
      (actual = true → merged = true) ∧
      (merged = true ∧ actual = false ↔
        baseline = true ∧
          ((controlled = true ∧ applicationForApproval = false ∧ applicationForLicense = true) ∨
           (controlled = false ∧ applicationForApproval = true ∧ applicationForLicense = false))) := by decide

--@ 4041 4044 4053 | 行政机关对公共机构提出建议、对列举事项制定规则，与适用设施保障使用权是不同义务。已尽机关义务不能补正住民或员工的使用欠缺。外包给他人运营时漏查，恰在外包且至少一组未获全天保障时发生 | 固定机关对所列事项均有义务、设施为州青少年服务部门自行或委托运营且属于公共机构范围。使用权按.112的两组全体分别核验，场所分开，不推定其他救济。
theorem adviceAndMandate :
    ∀ advised rules outsourced residents staff : Bool,
      let agency := advised && rules
      let checked := residents && staff
      let mistaken := outsourced || checked
      (agency = true ∧ (agency && checked) = false ↔
         advised = true ∧ rules = true ∧ (residents = false ∨ staff = false)) ∧
      (mistaken = true ∧ checked = false ↔ outsourced = true ∧
         (residents = false ∨ staff = false)) ∧
      (checked = true ∧ (agency && checked) = false ↔
         checked = true ∧ (advised = false ∨ rules = false)) := by decide

--@ 3492 3494 3495 | 只看普通医院执照或名称会放宽附加评估的收款方范围。限定麻州急症医院和门诊手术中心两类，普通医院支付还要满足急症及床位要件，中心则另看参与条件。两类不能互借资格 | 限定付款人已过上一财年的资格门，支付为本次核定时期内相应服务的直接支付。hospital表示在州内且医院持有所列执照，否则为州内专营中心，assumedEligible 表示对应的医保参与资质要求。只审收款方，排除其他豁免。
theorem coveredFacility :
    ∀ hospital acute bedMajority assumedEligible : Bool,
      let valid := (hospital && acute && bedMajority) || (!hospital && assumedEligible)
      let broad := hospital || assumedEligible
      (valid = true → broad = true) ∧
      (broad = true ∧ valid = false ↔
         hospital = true ∧ (acute = false ∨ bedMajority = false)) ∧
      (valid = true ∧ assumedEligible = false →
         hospital = true ∧ acute = true ∧ bedMajority = true) := by decide

--@ 3494 3495 | 计算前一财年百万门槛时，误将所有医疗补助支付一概排除，恰在受领人未满65岁、原额不足百万而加入该笔后达线时改变付款人资格判断 | 仅限管理式医疗组织向合格收款方的单笔支付，年龄为相应时点已满周岁，金额为整体美元，未触发其他身份、保险或成本排除。只问资质门，不把历史支付重新当本期基数。
theorem underSixtyFive (age prior added : Nat) :
    let included := prior + (if age < 65 then added else 0)
    (prior < 1000000 ∧ 1000000 ≤ included ↔
      age ≤ 64 ∧ prior < 1000000 ∧ 1000000 - prior ≤ added) ∧
    (1000000 ≤ prior → 1000000 ≤ included) := by
  dsimp
  split <;> omega

--@ 3495 | 付款安排重大变化，重新申报至少在生效前45天，机关审查期为收件后90天。恰提前45天递交时，仍有45个日序可及时审查而已晚于生效日。要保证全部及时审查日均不晚于生效日至少须提前90天 | 固定.100(F)重大变化确须重定分配法，收件与申报同日。复核可当日完成，截止含末日。未据此认定须在审查完成前停用或超过时限视为同意。
theorem filingAndReview (lead decision : Nat) (timely : 45 ≤ lead) :
    (decision ≤ 90 ∧ lead < decision ↔
       lead + 1 ≤ decision ∧ decision ≤ 90) ∧
    ((∀ day : Nat, day ≤ 90 → day ≤ lead) ↔ 90 ≤ lead) ∧
    (90 - lead ≤ 45 ∧ (90 - lead = 45 ↔ lead = 45)) := by
  refine ⟨by omega,?_,by omega⟩
  constructor
  · intro h
    exact h 90 (Nat.le_refl 90)
  · intro h day bounded
    omega

--@ 3496 | 通知寄出后的异议期为15个工作日，决定书寄出后的付款期另按30日。若前者错用自然日、后者错用通知寄出日，两个误拒区间相互独立 | 固定两份通知已先后有效寄出、无展期、书面异议充分。异议发生在决定书之前，work为已过工作日数由外部日历给出，其他为自第一次邮寄起的日历日数。
theorem businessDaysAndFinalLetter (work objection outcome paid : Nat)
    (order : work ≤ objection ∧ objection ≤ outcome ∧ outcome ≤ paid) :
    let timely := work ≤ 15 ∧ paid ≤ outcome + 30
    let wrong := objection ≤ 15 ∧ paid ≤ 30
    (wrong → timely) ∧
    ((timely ∧ ¬wrong) ↔ work ≤ 15 ∧ paid ≤ outcome + 30 ∧
       (16 ≤ objection ∨ 31 ≤ paid)) ∧
    (timely → paid - outcome ≤ 30) := by
  dsimp
  omega

--@ 4520 4523 4524 | 项目对象以获认证者为界，但表格归档要求指向所有已提交表格。把这一范围缩到批准者，恰会漏掉已提交且未获批而两处归档不全的案件。部门保管与病历副本各不可省 | 历史版.001(B)项目范围与.004、.005的文书流程。固定申请者已完成医师层面的适格评估，表格已提交且三人小组已裁决。批准不等于实际参与。本题仅讨论归档，未判办证或治疗。
theorem recordsIncludeDeniedForms :
    ∀ approved departmentFile patientCopy : Bool,
      let both := departmentFile && patientCopy
      let participantsOnly := !approved || both
      (participantsOnly = true ∧ both = false ↔
        approved = false ∧ (departmentFile = false ∨ patientCopy = false)) ∧
      (both = true → participantsOnly = true) ∧
      ((departmentFile || patientCopy) = true ∧ both = false ↔
        departmentFile ≠ patientCopy) := by decide

--@ 4593 4596 4598 | 许可范围和申请条使用犬或猫，过渡条写犬与猫。若将后者严格读为兼有，与按列举类别读取相比，关于过渡范围的不同判断恰在只使用其一且生效时仍不符合要求的机构 | 限生效日即适用的研究机构。.001许可对象以犬或猫为界，对其他动物的人道目标不扩大申请范围。对.004(B)比较两种语义，不认定任一为有效解释或等同当前豁免。
theorem dogOrCatAndTransition :
    ∀ dog cat outstanding : Bool,
      let subject := dog || cat
      let narrow := outstanding && dog && cat
      let broad := outstanding && subject
      (narrow = true → broad = true) ∧
      (broad = true ∧ narrow = false ↔ outstanding = true ∧ dog ≠ cat) ∧
      (subject = true ∧ (dog && cat) = false ↔ dog ≠ cat) := by decide

--@ 4596 4598 | 对兼具两类动物且符合过渡前提的机构，180日合规期加获准延期最多240日，并不推迟60日申请限期。若误用合规期统一核申请，漏检窗口长度为120日加获准延期日数 | 仅限生效日存续机构，若延期则假设已书面陈明理由并由主管机关批准，延期为零包括未获准。日序从生效日起，允许末日。仅比较三项期间。
theorem transitionNotFilingExtension (extension filed compliance : Nat) (bound : extension ≤ 60) :
    let deadline := 180 + extension
    let legal := filed ≤ 60 ∧ compliance ≤ deadline
    let combined := filed ≤ deadline ∧ compliance ≤ deadline
    (deadline ≤ 240 ∧ deadline - 60 = 120 + extension) ∧
    (legal → combined) ∧
    ((combined ∧ ¬legal) ↔ 61 ≤ filed ∧ filed ≤ deadline ∧ compliance ≤ deadline) := by
  dsimp
  omega

--@ 4527 4530 31123 22340 | 特别法所列五项认定加先行考量，不能代替普通紧急程序中免予预告及陈述机会的两项认定。固定即时必要性已明载，精确区分满足一组而另一组尚待证的条件 | 以.001及.004为据单中的披露字段，按第94C章2A(c)保留第30A章3节免程序认定门来读。紧迫性与保全必要性肯定，prior表示此前已完成法定考量，后三个否定门分别核另表列入、例外、排除。interest是特定程序对公益不利的另证。只测材料充分性，不断言另证不存在或命令无效。
theorem orderAndWaiver :
    ∀ prior elsewhere exception excluded interest : Bool,
      let order := prior && !elsewhere && !exception && !excluded
      let waiver := interest
      let audit := order && waiver
      (order = true ∧ audit = false ↔ prior = true ∧ elsewhere = false ∧
        exception = false ∧ excluded = false ∧ interest = false) ∧
      (waiver = true ∧ audit = false ↔ interest = true ∧
        (prior = false ∨ elsewhere = true ∨ exception = true ∨ excluded = true)) ∧
      ((∀ evidence : Bool, (order && evidence) = order) ↔ order = false) := by decide

--@ 3514 22333 22340 | 以.002明指的第2节审查，前置听证及通知的两项免除认定均见于文本，但超过三个月时仍须查通知、听证、备案。若错改用第3节的陈述机会，判断相异恰在超过三个月、另两项齐全而这两种参与程序结论不同 | 固定.002明文载有即时保全必要性和事前告知、听证有违公益认定，适用第2节。只问这两项认定与继续期间门。假设其他审批和书面理由已满足。各程序变量取法定三个月内已完成。第3节仅作误套比较，不把参与方式视为事实独立或断言该规章何日失效。
theorem hearingPathIsNotCommentPath :
    ∀ beyond notice hearing views filed : Bool,
      let hearingPath := !beyond || (notice && hearing && filed)
      let commentPath := !beyond || (notice && views && filed)
      (hearingPath ≠ commentPath ↔
        beyond = true ∧ notice = true ∧ filed = true ∧ hearing ≠ views) ∧
      ((∀ participation : Bool, (!beyond || (notice && participation && filed)) = true) ↔
       beyond = false) ∧
      (hearingPath = false ↔ beyond = true ∧
        (notice = false ∨ hearing = false ∨ filed = false)) := by decide

--@ 4530 4531 31123 22340 | 紧急命令适用第3节却另设一年上限。把普通三个月附条件门也叠加到特别期限上，差异只在第3至第11个月周年点、未提前终止且未在普通期限内完成后续程序。若普通手续齐备或至第3个月周年点已终止，这一误叠加对所有周年点均无影响 | 比较第2A(c)(ii)替代或累加第3节期限门的两种读法，不裁定孰优。以规章给定的生效日为同一起点，按每月同日初且第三、十二月周年恰已届满来离散化。stop是首次已终止的观察点，无提前终止取12。已完成有效初始程序，其余手续均独立满足。
theorem specialOneYear (month stop : Nat) (regularized : Bool) :
    let term := month < 12 ∧ month < stop
    let cumulative := term ∧ (month < 3 ∨ regularized = true)
    (cumulative → term) ∧
    ((term ∧ ¬cumulative) ↔
       3 ≤ month ∧ month ≤ 11 ∧ month < stop ∧ regularized = false) ∧
    ((∀ n : Nat, n < 12 ∧ n < stop → n < 3 ∨ regularized = true) ↔
       regularized = true ∨ stop ≤ 3) := by
  dsimp
  refine ⟨fun h => h.1, ?_, ?_⟩
  · cases regularized <;> simp <;> omega
  constructor
  · intro all
    have third := all 3
    by_cases h : stop ≤ 3
    · exact .inr h
    · have hh := third (by omega)
      exact .inl (hh.resolve_left (by omega))
  · intro cond n prior
    rcases cond with h | h
    · exact .inr h
    · exact .inl (by omega)

--@ 3530 3531 3532 | 年度报告不等于逐年直接交表。跨两个服务年度把年报目的替换为每年直送，在两年原分别满足且至少一年仅依合格间接途径时误拒。若改把两个年份合并，又会放过恰好一年未满足者 | 每年各一次属于范围的筛查，产妇本人为病人，均在产后六个月内。直送含合规代理且按上一日历年度于次年3月1日前含当日递交。claim为合规持续报送承保人，listed为该年度仅使用指定工具。排除实际提交但不合规的边界。只论年度报告法律口径。
theorem annualPurposeAcrossTwoYears :
    ∀ firstFile firstClaim firstListed nextFile nextClaim nextListed : Bool,
      let one := firstFile || (firstClaim && firstListed)
      let two := nextFile || (nextClaim && nextListed)
      let years := one && two
      (years = true ∧ (firstFile && nextFile) = false ↔
        one = true ∧ two = true ∧
        ((firstFile = false ∧ firstClaim = true ∧ firstListed = true) ∨
         (nextFile = false ∧ nextClaim = true ∧ nextListed = true))) ∧
      ((one || two) = true ∧ years = false ↔ one ≠ two) ∧
      ((firstFile && nextFile) = true → years = true) := by intro firstFile; cases firstFile <;> decide

--@ 3530 3531 3532 3533 | 收到筛查理赔、理赔属于承保范围、提供者间接报送三个问题分别判断。把收件一概当作承保人须间接报送的理赔会扩大未承保项，把向独立第三方的鼓励提交代替向承保人提交又会错误免除直送 | 已确认同一年度归属，理赔均属产后期限内患者本人，提供者仅使用指定工具。carrier指.003完整定义已成立，submitted仅指按准则报送且承保人已收件，非承保人则无该路径。third指单独向获准第三方的记录。只审.005(B)理赔对象，不结论年度零申报。
theorem receiptAndCoverage :
    ∀ carrier submitted covered third : Bool,
      let received := carrier && submitted
      let reportable := received && covered
      let conflated := received || third
      (received = true ∧ reportable = false ↔
        carrier = true ∧ submitted = true ∧ covered = false) ∧
      (conflated = true ∧ received = false ↔
        third = true ∧ (carrier = false ∨ submitted = false)) ∧
      ((received = true ∧ reportable = false) →
       ¬(conflated = true ∧ received = false)) := by decide

--@ 3590 3593 3598 3599 31558 | 行政、统计或研究的用途范围是第一道限制，不能直接当成给研究者可识别资料的授权。法定书面请求及保密协议仍不能推出研究批准，反之批准也不能代替保密协议 | 固定仅经临时研究途径、受24B限制的可识别出生资料，排除法定强制、部门必要公务及不可识别资料。purpose为专属研究用途且公共卫生目的成立，written为已提交指定书面申请，approval为已经批准，signed为研究者已签合格保密协议。其余材料、范围、最小化另核。
theorem researchIsNotAHandover :
    ∀ purpose written approved signed : Bool,
      let statute := purpose && written && signed
      let release := statute && approved
      (purpose = true ∧ release = false ↔ purpose = true ∧
        (written = false ∨ approved = false ∨ signed = false)) ∧
      (statute = true ∧ release = false ↔
        purpose = true ∧ written = true ∧ signed = true ∧ approved = false) ∧
      ((approved && written && purpose) = true ∧ release = false ↔
        purpose = true ∧ written = true ∧ approved = true ∧ signed = false) := by decide

--@ 31558 3599 | 不足五人的单元格事先书面批准仅影响小单元限制，不能解除不得识别个人和须为汇总的要求。误把例外读成总豁免仅在已批准但存在识别风险或非汇总时改变判断 | 研究人员公开研究报告，正整数表示最小单元人数。identifies一并涵盖可能识别、可预见识别或直接识别。排除地图、额外限制及其他转披露。例外仅作为小单元条件，未假设批准可合法发给违规报告。
theorem smallCellIdentity (smallest : Nat) (positive : 0 < smallest) (aggregate identifies approved : Bool) :
    let safe := aggregate = true ∧ identifies = false
    let smallCleared := 5 ≤ smallest ∨ approved = true
    let review := safe ∧ smallCleared
    let blanket := (safe ∧ 5 ≤ smallest) ∨ approved = true
    (review → blanket) ∧
    ((blanket ∧ ¬review) ↔
      approved = true ∧ (identifies = true ∨ aggregate = false)) ∧
    ((review ∧ ¬(safe ∧ 5 ≤ smallest)) ↔
      1 ≤ smallest ∧ smallest ≤ 4 ∧ approved = true ∧ safe) := by
  cases aggregate <;> cases identifies <;> cases approved <;> simp <;> omega

--@ 3595 3596 3597 | 同一外部组织申请统计汇总资料，单元抑制改变所引程序。两种审核门可能互不包含。单纯把抑制当作放宽，恰好漏掉有限集手续齐全但未满足公开或预先取得限制的案件 | 限外部合格政府机构或非政府组织，目的、费用、格式等齐备，排除其他法律和法院限制。对未抑制集的.050书面协议含再披露约束，对已抑制集用.060(B)。authority表示另获公共卫生机关资格，若该资格在实际主体上不可能则取否。仅测.065明确转引，.030(D)不禁止与积极授权分开。
theorem suppressionChangesTheRoute :
    ∀ applied minimal agreement released authority embargo : Bool,
      let limited := applied && minimal && agreement
      let releasedRoute := released || (authority && embargo)
      ((limited = true ∧ releasedRoute = false) ↔
        applied = true ∧ minimal = true ∧ agreement = true ∧ released = false ∧
        (authority = false ∨ embargo = false)) ∧
      ((releasedRoute = true ∧ limited = false) ↔
        (released = true ∨ (authority = true ∧ embargo = true)) ∧
        (applied = false ∨ minimal = false ∨ agreement = false)) ∧
      ((∀ suppressed : Bool, (if suppressed then releasedRoute else limited) = limited)
        ↔ limited = releasedRoute) := by intro applied; cases applied <;> decide

--@ 32084 4643 4648 | 州法以联邦已披露且州可取得为界，规章以已披露且部长年度转交为界。承认已转交即能取得，按州法限制规章时，仅在联邦已报、州可取得而未转交且没有独立排除时与单读规章不同 | 双方共同适用的一笔至少50美元的市场活动，金额、主体、时间、受款人已核。仅比较两段州文本，preempted为联邦先占等独立排除，由外部确定。取得包括已收到同一信息。保持此事实关系，不判断该差集现实存在或主管部门实际要求。
theorem federalAvailabilityAndReceipt :
    ∀ reported available delivered preempted : Bool,
      let statutory := !preempted && !(reported && available)
      let regulatory := !preempted && !(reported && delivered)
      (delivered = true → available = true) →
        (statutory = true → regulatory = true) ∧
        (regulatory = true ∧ statutory = false ↔
          reported = true ∧ available = true ∧ delivered = false ∧ preempted = false) ∧
        ((statutory && regulatory) = statutory) := by decide

--@ 4640 4643 4648 32084 | 把保护正当商业秘密的目标直接变成任何保密主张均免报告，会扩大规章的真实研究排除。对满足其他门槛的研究项目，差异恰在仅缺成果可发表性或专业价值两项条件中至少一项者。反向看，真实研究排除不以另有商业秘密为必需 | 只比较州规章的市场活动定义与假想保密免报。固定50美元及以上且属于其他报告范围，项目满足真实研究定义中除成果可发表和专业价值外的各项条件。排除临床试验、营销部门设计资助、混合用途、联邦先占及其他例外。trade为声称保密，不裁定秘密性质。第6节所报资料的公开与受保护的其他细节分开，不判州法是否允许规章所有排除。
theorem publishingAndConfidentiality :
    ∀ publishable value trade : Bool,
      let genuine := publishable && value
      let report := !genuine
      let improvised := report && !trade
      (report = true ∧ improvised = false ↔
        trade = true ∧ (publishable = false ∨ value = false)) ∧
      (report = false ∧ trade = false ↔
        publishable = true ∧ value = true ∧ trade = false) ∧
      ((∀ secret : Bool, (report && !secret) = report) ↔ genuine = true) := by decide

--@ 3822 3823 3720 31389 | 移工民权项下的本人出入保障不以分住为条件，接待来访则有分住文字。州法以雇主为比较人，规章以经营者为比较人。把两身份统一会在两项分住事实不同的行改变至少一项文字保障 | 固定雇佣期间一名移工，普通访客非工作日午间进住所，另有足够合格工人独立满足营地定义。经营者可能是独立承包人。设两比较人仅各一人，不从身份相同以外推分住事实。只问明列保障，未命中不推可拒。
theorem employerAndOperator :
    ∀ sameRole apartEmployer apartOperator : Bool,
      let personalEntry := true
      let visitStatute := apartEmployer
      let visitRule := apartOperator
      (sameRole = true → apartEmployer = apartOperator) →
        (visitStatute ≠ visitRule ↔ sameRole = false ∧
          ((apartEmployer = true ∧ apartOperator = false) ∨
           (apartEmployer = false ∧ apartOperator = true))) ∧
        ((visitStatute || visitRule) = true ∧ (visitStatute && visitRule) = false ↔
          visitStatute ≠ visitRule) ∧
        (personalEntry = true ∧ (visitStatute || visitRule) = false ↔
          apartEmployer = false ∧ apartOperator = false) := by decide

--@ 3720 3822 3823 | 营地的两人门包含家属，延长探视的多数门使用工人。把家属误纳投票分母，原始计票不变时只会错失多数，恰在工人过半而超出量不超过家属数时。误计后仍过半至少有两票且家属少于工人。出现错失的票型存在，当且仅当至少一位工人且非工人家属达到奇数工人时一名、偶数工人时两名。单靠工人过半不能推出实际延长 | 限全部可计营地居住者均实际在住且与经营者分户，恰有 workers 名合资格工人和 family 名非工人家属，不另有工人。普通访客非工作日上午九点，排除法定不限时人员。只核经营者依.100(A)按投票延长的途径，票数为工人赞成票。
theorem residentMajority (workers family votes : Nat)
    (population : 2 ≤ workers + family) (ballots : votes ≤ workers) :
    let majority := workers < 2 * votes
    let household := workers + family < 2 * votes
    (household → majority ∧ 2 ≤ votes ∧ family < workers) ∧
    ((majority ∧ ¬household) ↔
       1 ≤ 2 * votes - workers ∧ 2 * votes - workers ≤ family) ∧
    ((∃ n : Nat, n ≤ workers ∧ workers < 2 * n ∧ 2 * n ≤ workers + family)
      ↔ 0 < workers ∧ (2 - workers % 2 ≤ family)) ∧
    ((∃ operatorDecision : Bool, majority ∧ operatorDecision = true) ↔ majority) ∧
    ¬(∀ operatorDecision : Bool, majority ∧ operatorDecision = true) := by
  dsimp
  refine ⟨by omega, by omega, ?_, ?_, ?_⟩
  · constructor
    · rintro ⟨n,h⟩
      omega
    · intro h
      exact ⟨workers / 2 + 1, by omega⟩
  · exact ⟨fun ⟨_,h,_⟩ => h, fun h => ⟨true,h,rfl⟩⟩
  · intro h
    have absurdDecision := (h false).2
    contradiction

--@ 3823 3824 3829 | 记者与履行探视保障公务的卫生部门来访均不受小时限制，但只有后者明确排除本人终止。将两种例外合并，恰会忽略已向记者亲自口头终止的情形 | 固定同一工人已分住，各来访在非工作日最低时段外，身份互斥，记者不兼公务，部门专为保障探视。对照普通个人在未获延时下的最低保障。终止仅指本人对该访客已口头传达。不推一般拒入权。
theorem outsideHoursNotTermination :
    ∀ press department oral : Bool,
      let exemptHours := press || department
      let protectedOut :=  department || (press && !oral)
      (press = true → department = false) →
        (exemptHours = true ∧ protectedOut = false ↔ press = true ∧ oral = true) ∧
        ((∀ stopped : Bool, (department || (press && !stopped)) = exemptHours) ↔
          press = false) := by decide

--@ 3607 3608 32827 32845 | 收件地来源和死亡地是两个门。即便死于州内，也可能由州外运回。只用死亡地筛出州外件会错分恰一地域标志成立的记录。固定死于州内且普通埋葬许可已到手，误分漏检额外运输凭证的条件可精确列出 | 在麻州由合格公司受理，死亡地按第114章44节，来源按315.100、.200接收自州外。第9节所指适用规则已经合法成文并交付，其他手续另核。carrier指公共承运。跨境运回只是一种事实假设，未认定特定运输合法。
theorem originIsNotPlaceOfDeath :
    ∀ diedOutside receivedOutside carrier transit : Bool,
      let reception := !receivedOutside || !carrier || transit
      let mistaken := !diedOutside || !carrier || transit
      (receivedOutside ≠ diedOutside ↔
        ((receivedOutside = true ∧ diedOutside = false) ∨
          (receivedOutside = false ∧ diedOutside = true))) ∧
      (mistaken = true ∧ reception = false ↔
        receivedOutside = true ∧ diedOutside = false ∧ carrier = true ∧ transit = false) ∧
      (reception ≠ mistaken ↔
        receivedOutside ≠ diedOutside ∧ carrier = true ∧ transit = false) := by decide

--@ 3608 32827 | 州内死亡后自州外运回，.200列举的证明内容不能替代州内死亡分支的亲自查问和独立48小时门。满足其余条件后，尚缺项恰为未亲自查问或未及48小时且无时间例外 | 固定公司负责人已收到有权检验人的证明，已查看遗体并认为无进一步检查或司法调查必要。州内死亡的普通许可证及运输条件满足。inquiry表示同一证明亦确认亲自查问，exception表示州法明列的等待例外已独立核定。以整小时为观察点。
theorem certificateAndWaiting (hours : Nat) (inquiry exception : Bool) :
    let waiting := 48 ≤ hours ∨ exception = true
    let further := inquiry = true ∧ waiting
    (¬further ↔ inquiry = false ∨ (hours ≤ 47 ∧ exception = false)) ∧
    ((∀ elapsed : Nat, inquiry = true ∧
       (48 ≤ elapsed ∨ exception = true)) ↔
       inquiry = true ∧ exception = true) ∧
    ((further ∧ hours < 48) ↔ inquiry = true ∧ exception = true ∧ hours < 48) := by
  dsimp
  refine ⟨?_,?_,?_⟩
  · cases inquiry <;> cases exception <;> simp <;> omega
  · constructor
    · intro all
      exact ⟨(all 0).1, (all 0).2.resolve_left (by decide)⟩
    · exact fun h _ => ⟨h.1,Or.inr h.2⟩
  · cases inquiry <;> cases exception <;> simp <;> omega

--@ 3603 3605 27919 | 分类目录面向医务人员及登记官，并不限制执法人员的法定报告路径。调查记载可作为执法人员的单独证据来源，不能因此替代医务人员的观察或物证。仅有可能影响的类别，仍不能替代本人的实际影响和不可充分矫正门 | 固定普通许可持有人，限驾驶相关障碍分支，报告人为执业中合格医务人员或执法人员且身份互斥。类别成立、合理依据善意和报告其余内容另核，investigation含调查且在报告中说明。只测报告证据和规章分类门，不裁判停牌、医疗结论或实际义务。
theorem designationIsNotPersonalEvidence :
    ∀ police observed investigation actual correctable : Bool,
      let relevant := actual && !correctable
      let source := observed || (police && investigation)
      let gates := relevant && source
      let enlarged := relevant && (observed || investigation)
      (gates = true ∧ observed = false ↔
        actual = true ∧ correctable = false ∧ police = true ∧
        investigation = true ∧ observed = false) ∧
      (enlarged = true ∧ gates = false ↔
        actual = true ∧ correctable = false ∧ police = false ∧
        investigation = true ∧ observed = false) ∧
      (source = true ∧ gates = false ↔
        source = true ∧ (actual = false ∨ correctable = true)) := by decide

--@ 34223 4599 4600 | 初领与续领均按法定50美元审查。若两张证各签发一次，总额100美元；即使合计刚好100美元也不能替代各证发出前各付50美元。已付续费不能推出到期后自动延续，及时申请、到期前未处理及其后尚无终止事件均须另查 | 限一家机构的首证和紧接的一次续领。金额为分别归属两次发证前的美元，各笔恰额，排除跨笔抵扣、找零、退款；总额错配是假想校验。现证到期为签发后下一个6月30日，续领已正式提交、报告合式。lead为申请提前日数，acted为到期前已处理，ended为其后有续改停撤。仅审.021(D)旧证延续，未将沉默当成签发新证。
theorem feeIsNotAutomaticRenewal (initial renewal lead : Nat) (acted ended : Bool) :
    let bothPaid := initial = 50 ∧ renewal = 50
    let carry := 60 ≤ lead ∧ acted = false ∧ ended = false
    (bothPaid → initial + renewal = 100) ∧
    ((initial + renewal = 100 ∧ ¬bothPaid) ↔
       initial + renewal = 100 ∧ initial ≠ renewal) ∧
    ((bothPaid ∧ ¬carry) ↔
       initial = 50 ∧ renewal = 50 ∧ (lead ≤ 59 ∨ acted = true ∨ ended = true)) ∧
    (carry → ¬(acted = true ∨ ended = true)) := by
  cases acted <;> cases ended <;> simp <;> omega

--@ 34223 4599 4600 | 对已缴法定续费且申请、报告均在到期前收到的案件。将申请和报告期限互换会双向错判，漏判申请迟交或误拒报告及时。即使申请达60日门且旧证处于延续期，报告亦需单核30日门 | 首证将于其后第一个6月30日到期，必要授权、缴费、表式有效。以提前日数计。只在机关未先处理且无后来列举终止事件时比较。下列延续门按timely filed仅看申请本身读取，若迟交报告使申请亦不成立，最后一项只展示文义差，未认定旧证有效。
theorem renewalReportTiming (lead report renewal : Nat) :
    let paid := renewal = 50
    let allChecks := paid ∧ 60 ≤ lead ∧ 30 ≤ report
    let swapped := paid ∧ 30 ≤ lead ∧ 60 ≤ report
    ((allChecks ∧ ¬swapped) ↔
      renewal = 50 ∧ 60 ≤ lead ∧ 30 ≤ report ∧ report ≤ 59) ∧
    ((swapped ∧ ¬allChecks) ↔
      renewal = 50 ∧ 30 ≤ lead ∧ lead ≤ 59 ∧ 60 ≤ report) ∧
    ((paid ∧ 60 ≤ lead ∧ ¬allChecks) ↔
      renewal = 50 ∧ 60 ≤ lead ∧ report < 30) := by
  dsimp
  omega

--@ 4593 4597 4598 4602 34223 | 总则把许可对象的犬或猫与持证机构其他动物的福利范围分列。将许可门扩成任一动物会错及仅有其他动物者。反向把检查相关记录的范围缩到犬猫会漏掉已申领机构内单为其他动物的记录 | 仅抽象核对行政许可对象和检查记录的类别，不讨论操作。other取犬猫之外有感知的非人动物。机构资格、用途和记录关联性另核，filed表示已申请或已持证；检查员已获授权。只取该机构确有其他动物时的相关记录。
theorem animalsAndInstitutions :
    ∀ dog cat other filed : Bool,
      let needs := dog || cat
      let allAnimals := needs || other
      let otherRecords := filed && other
      ((allAnimals = true ∧ needs = false) ↔
        other = true ∧ dog = false ∧ cat = false) ∧
      ((needs = true ∧ otherRecords = true) ↔
        filed = true ∧ other = true ∧ (dog = true ∨ cat = true)) ∧
      ((∀ underReview : Bool, (underReview && other) = false) ↔ other = false) := by decide

--@ 3343 3345 3348 | 把“适用时才须持照”的限制从许可一项移到整个运营合规判断会放宽医院附属单位的共同标准。反之，去掉该限制会多加一道独立执照门。两种错误不会落在同一档案 | 只比.001中限定语的修饰范围。排除所有豁免与特别计划。由已持第51节执照医院控制并已获核准证者按.003及.030无需本章独立执照；其他为需独立执照者。common含核准手续在内的其余适用标准，license为另有独立执照。只论法律文件关系。
theorem conditionalLicenseAndOperation :
    ∀ hospital common license : Bool,
      let reading := common && (hospital || license)
      let wide := hospital || (common && license)
      let strict := common && license
      (wide = true ∧ reading = false ↔ hospital = true ∧ common = false) ∧
      (reading = true ∧ strict = false ↔
        hospital = true ∧ common = true ∧ license = false) ∧
      (hospital = false → (wide = strict ∧ strict = reading)) ∧
      ((∀ value : Bool, (common && (hospital || value)) = (common && value)) ↔
        hospital = false ∨ common = false) := by decide

--@ 3304 3307 3308 | 主管部门制定标准的职责与每名警员是否属于指定培训范围分层。若将本案该警员无培训义务推作部门可免制定，恰在标准缺失且该警员为文职或持证在岗应急人员时漏检 | 固定整个州另有法定对象，部门负有制定标准职责。只看一名地方警员，qualified为该警员本人已满足适用培训，standards为全州部门职责已履行。其余排除不在案；未从部门未履职推出个人义务失效。
theorem dutyToSetAndDutyToAttend :
    ∀ standards clerical certified working qualified : Bool,
      let covered := !clerical && !(certified && working)
      let correct := standards && (!covered || qualified)
      let mistaken := !covered || (standards && qualified)
      (correct = true → mistaken = true) ∧
      (mistaken = true ∧ correct = false ↔
        standards = false ∧ (clerical = true ∨
          (certified = true ∧ working = true))) ∧
      ((∀ trained : Bool, (standards && (!covered || trained)) = standards) ↔
        standards = false ∨ covered = false) := by decide

--@ 3573 31344 | 限定可用情景集，同一情景内共用年龄证据。设家长直取与指定受领均另有依据。出现“两个逐人集合分别不变而联合集合改变”的充要条件，是情景集中既允许无有效证明、又允许仅有认可替代证明、还允许有认证出生证的情景 | 前两份申请各有独立上位授权且其他材料齐备。四个布尔量分别表示现实或假设资料集允许哪些证据组合，不假定四种必然均能发生。比较.040(A)(2)(6)有认可替代的读法与双路径只收认证出生证的假想改写。
theorem restrictedFamilyOfEvidence :
    ∀ emptyFile altOnly certOnly pair : Bool,
      let reachable := fun (c a : Bool) =>
        if c then (if a then pair else certOnly)
        else (if a then altOnly else emptyFile)
      let flexible := fun (p r : Bool) =>
        ∃ c a : Bool, reachable c a = true ∧ p = c ∧ r = (c || a)
      let rigid := fun (p r : Bool) =>
        ∃ c a : Bool, reachable c a = true ∧ p = c ∧ r = c
      let parentSame := ∀ p, (∃ r, flexible p r) ↔ (∃ r, rigid p r)
      let recipientSame := ∀ r, (∃ p, flexible p r) ↔ (∃ p, rigid p r)
      let jointSame := ∀ p r, flexible p r ↔ rigid p r
      parentSame ∧
      (recipientSame ↔ altOnly = false ∨
        (emptyFile = true ∧ (certOnly = true ∨ pair = true))) ∧
      (jointSame ↔ altOnly = false) ∧
      (parentSame ∧ recipientSame ∧ ¬jointSame ↔
        emptyFile = true ∧ altOnly = true ∧ (certOnly = true ∨ pair = true)) ∧
      (rigid false false ∧ ¬flexible false false ↔
        emptyFile = false ∧ altOnly = true) := by
  intro emptyFile altOnly certOnly pair
  cases emptyFile <;> cases altOnly <;> cases certOnly <;> cases pair <;> simp [Bool.forall_bool, Bool.exists_bool]

--@ 31779 31344 3573 | 第70节医院查阅与卫生部披露属两条路径。病人书面授权律师查阅医院病历，即便满足该查阅门，也不能代替登记处释放信息时所需的请求、认证和领件人身份证明 | 固定成年病人，未受精神卫生部门控制的合格医院，病历和肿瘤登记信息来源相关但分由两处保管，医院端仅查阅。院方查阅仅查是否交付病人书面授权。仅比较.040(A)(4)患者本人指定路径，独立核上位依据，不包括其他授权。下列hospital为70节书面授权，request为本人签署要求向该律师披露的请求。
theorem hospitalInspectionAndDepartmentRelease :
    ∀ hospital request attested recipientId : Bool,
      let department := request && attested && recipientId
      (hospital = true ∧ department = false ↔
        hospital = true ∧ (request = false ∨ attested = false ∨ recipientId = false)) ∧
      (hospital = true → ((∀ identity : Bool, (request && attested && identity) = false)
        ↔ request = false ∨ attested = false)) ∧
      ((hospital && request && attested) = true →
        (department = true ↔ recipientId = true)) := by decide

--@ 31557 31344 3573 | 单看研究目的和项目内部授权会漏掉两种独立限制。登记处不能向研究代表交出社会保障号码的任何部分，材料即使不含号码，研究报告仍不得让人可识别 | 限获批研究项目授权代表走.040(A)(10)，不向家庭申请推广。use表仅用于医疗或科学研究，necessary及conforms分别核24A的项目必要性与严格符合。identifies包括姓名或可关联个人资料。这里只查选定披露门，不推项目批准足以公开资料。
theorem researchDataAndPublication :
    ∀ use necessary conforms fragment identifies : Bool,
      let project := use && necessary && conforms
      let acquisition := project && !fragment
      let both := acquisition && !identifies
      (project = true ∧ both = false ↔
        project = true ∧ (fragment = true ∨ identifies = true)) ∧
      (acquisition = true ∧ both = false ↔
        project = true ∧ fragment = false ∧ identifies = true) ∧
      ((project && !identifies) = true ∧ both = false ↔
        project = true ∧ identifies = false ∧ fragment = true) := by decide

--@ 4640 4643 4648 32084 | 同时满足州法已报字段应公开与总则保护正当秘密的目标是可能的，只要必报字段本身不含必须保护的内容。保护范围限于额外细节时，省略这些细节即可。若保护内容不可分地属于必报字段，按两个绝对要求同时编码便不可实现 | 仅做保密目标被刚性编码的可满足性试验。.009所述已确定须报告的营销给付，不属于真实研究免报；可能涉及另一项真实研究的保密细节。requiredSecret仅为四项法定字段与保护内容是否不可分的外部输入。extraSecret为补充项目资料。法定义务不要求附上额外资料。未认定实际存在交集或法律本身矛盾。
theorem requiredFieldsAndProtectedDetails :
    ∀ requiredSecret extraSecret : Bool,
      let possible := fun (required extra : Bool) =>
        required = true ∧ (required && requiredSecret) = false ∧
        (extra && extraSecret) = false
      ((∃ required extra : Bool, possible required extra) ↔ requiredSecret = false) ∧
      (possible true false ∧ ¬possible true true ↔
        requiredSecret = false ∧ extraSecret = true) ∧
      ((∀ extra : Bool, possible true extra) ↔
        requiredSecret = false ∧ extraSecret = false) := by decide

--@ 31344 3573 | 把两道上位授权和可达证据情景一起变化。逐人可能结果均保持而联合集合不同，恰在两路各另有上位依据，且无有效证明、仅有认可替代证明、持认证出生证三类档案各自可行时 | 同一未成年人，两个独立签章的合格请求。primary和second是上位授权，跨情景固定。同一情景共用年龄材料，跨情景可行组合由四个开关给出。假想收紧为两个收件人均须认证出生证。可行性和认可替代证明另需事实支持，不推断机关决定。
theorem gateAndEvidenceTogether :
    ∀ primary second emptyFile altOnly certOnly pair : Bool,
      let admissible := fun (c a : Bool) =>
        if c then (if a then pair else certOnly)
        else (if a then altOnly else emptyFile)
      let result := fun (flexible p r : Bool) =>
        ∃ c a : Bool, admissible c a = true ∧
          p = (primary && c) ∧ r = (second && (c || (flexible && a)))
      let pEqual := ∀ p, (∃ r, result true p r) ↔ (∃ r, result false p r)
      let rEqual := ∀ r, (∃ p, result true p r) ↔ (∃ p, result false p r)
      let jointEqual := ∀ p r, result true p r ↔ result false p r
      (pEqual ∧ rEqual ∧ ¬jointEqual ↔
        primary = true ∧ second = true ∧ emptyFile = true ∧ altOnly = true ∧
        (certOnly = true ∨ pair = true)) := by
  intro primary second emptyFile altOnly certOnly pair
  cases primary <;> cases second <;> cases emptyFile <;> cases altOnly <;> cases certOnly <;> cases pair <;> simp [Bool.forall_bool, Bool.exists_bool]
end MA.Publichealth72.Publichealth
#print axioms MA.Publichealth72.Publichealth.languageAndRecord
#print axioms MA.Publichealth72.Publichealth.reimbursementIsNotPayment
#print axioms MA.Publichealth72.Publichealth.knowinglyAndSoleIntent
#print axioms MA.Publichealth72.Publichealth.personsAndProhibitions
#print axioms MA.Publichealth72.Publichealth.accuracyAndMissingReports
#print axioms MA.Publichealth72.Publichealth.inboundAndOutbound
#print axioms MA.Publichealth72.Publichealth.providerKnows
#print axioms MA.Publichealth72.Publichealth.firstContactNotDiagnosis
#print axioms MA.Publichealth72.Publichealth.birthCertificateVersusAge
#print axioms MA.Publichealth72.Publichealth.familyProjections
#print axioms MA.Publichealth72.Publichealth.witnessDoesNotIdentifyRecipient
#print axioms MA.Publichealth72.Publichealth.pictureAndMark
#print axioms MA.Publichealth72.Publichealth.upperRuleProjection
#print axioms MA.Publichealth72.Publichealth.studyVersusRelease
#print axioms MA.Publichealth72.Publichealth.separateNinetyDays
#print axioms MA.Publichealth72.Publichealth.capabilityAndActualWalls
#print axioms MA.Publichealth72.Publichealth.employeeOrGuest
#print axioms MA.Publichealth72.Publichealth.separateEvidenceFiles
#print axioms MA.Publichealth72.Publichealth.alternativeProofIsAnAssumption
#print axioms MA.Publichealth72.Publichealth.vendingBeverage
#print axioms MA.Publichealth72.Publichealth.eventAndFruit
#print axioms MA.Publichealth72.Publichealth.vendingScopeNotOffering
#print axioms MA.Publichealth72.Publichealth.departmentAndWorker
#print axioms MA.Publichealth72.Publichealth.temporaryAndPermanent
#print axioms MA.Publichealth72.Publichealth.twoFilingTracks
#print axioms MA.Publichealth72.Publichealth.adviceAndMandate
#print axioms MA.Publichealth72.Publichealth.coveredFacility
#print axioms MA.Publichealth72.Publichealth.underSixtyFive
#print axioms MA.Publichealth72.Publichealth.filingAndReview
#print axioms MA.Publichealth72.Publichealth.businessDaysAndFinalLetter
#print axioms MA.Publichealth72.Publichealth.recordsIncludeDeniedForms
#print axioms MA.Publichealth72.Publichealth.dogOrCatAndTransition
#print axioms MA.Publichealth72.Publichealth.transitionNotFilingExtension
#print axioms MA.Publichealth72.Publichealth.orderAndWaiver
#print axioms MA.Publichealth72.Publichealth.hearingPathIsNotCommentPath
#print axioms MA.Publichealth72.Publichealth.specialOneYear
#print axioms MA.Publichealth72.Publichealth.annualPurposeAcrossTwoYears
#print axioms MA.Publichealth72.Publichealth.receiptAndCoverage
#print axioms MA.Publichealth72.Publichealth.researchIsNotAHandover
#print axioms MA.Publichealth72.Publichealth.smallCellIdentity
#print axioms MA.Publichealth72.Publichealth.suppressionChangesTheRoute
#print axioms MA.Publichealth72.Publichealth.federalAvailabilityAndReceipt
#print axioms MA.Publichealth72.Publichealth.publishingAndConfidentiality
#print axioms MA.Publichealth72.Publichealth.employerAndOperator
#print axioms MA.Publichealth72.Publichealth.residentMajority
#print axioms MA.Publichealth72.Publichealth.outsideHoursNotTermination
#print axioms MA.Publichealth72.Publichealth.originIsNotPlaceOfDeath
#print axioms MA.Publichealth72.Publichealth.certificateAndWaiting
#print axioms MA.Publichealth72.Publichealth.designationIsNotPersonalEvidence
#print axioms MA.Publichealth72.Publichealth.feeIsNotAutomaticRenewal
#print axioms MA.Publichealth72.Publichealth.renewalReportTiming
#print axioms MA.Publichealth72.Publichealth.animalsAndInstitutions
#print axioms MA.Publichealth72.Publichealth.conditionalLicenseAndOperation
#print axioms MA.Publichealth72.Publichealth.dutyToSetAndDutyToAttend
#print axioms MA.Publichealth72.Publichealth.restrictedFamilyOfEvidence
#print axioms MA.Publichealth72.Publichealth.hospitalInspectionAndDepartmentRelease
#print axioms MA.Publichealth72.Publichealth.researchDataAndPublication
#print axioms MA.Publichealth72.Publichealth.requiredFieldsAndProtectedDetails
#print axioms MA.Publichealth72.Publichealth.gateAndEvidenceTogether
