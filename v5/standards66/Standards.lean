import Std
namespace MA.Standards66.Standards
-- https://www.mass.gov/regulations/230-CMR-1300-private-occupation-schools-licensing-of-schools-and-sales-representatives
-- https://www.mass.gov/regulations/230-CMR-1400-facilities-equipment-curriculum-instructors-and-staff
-- https://www.mass.gov/regulations/230-CMR-1500-private-occupational-schools-general-provisions-and-standards-of-practice
-- https://www.mass.gov/regulations/230-CMR-1600-private-occupational-schools-denials-of-licensure-and-disciplinary-action
-- https://www.mass.gov/regulations/230-CMR-200-standard-examinations
-- https://www.mass.gov/regulations/233-CMR-200-definitions-and-individual-registration-requirements
-- https://www.mass.gov/regulations/233-CMR-300-continuing-education-requirements
-- https://www.mass.gov/regulations/233-CMR-400-standards-of-practice-and-professional-conduct
-- https://www.mass.gov/regulations/233-CMR-500-chiropractic-facilities
-- https://www.mass.gov/regulations/234-CMR-400-licensure-and-license-renewal-requirements
-- https://www.mass.gov/regulations/234-CMR-500-requirements-for-the-practice-of-dentistry-dental-hygiene-and-dental-assisting
-- https://www.mass.gov/regulations/234-CMR-700-mobile-and-portable-dentistry
-- https://www.mass.gov/regulations/234-CMR-800-continuing-education
-- https://www.mass.gov/regulations/235-CMR-200-definitions-board-procedures-and-requirements-for-full-licensure
-- https://www.mass.gov/regulations/235-CMR-300-continuing-education
-- https://www.mass.gov/regulations/235-CMR-400-apprenticeship-requirements-and-procedures
-- https://www.mass.gov/regulations/235-CMR-500-standards-of-professional-practice-and-conduct-disciplinary-proceedings
-- https://www.mass.gov/regulations/236-CMR-400-certification-of-operators-of-public-water-systems
-- https://www.mass.gov/regulations/243-CMR-100-disciplinary-proceedings-for-physicians
-- https://www.mass.gov/regulations/243-CMR-200-licensing-and-the-practice-of-medicine
-- https://www.mass.gov/regulations/243-CMR-300-the-establishment-of-and-participation-in-qualified-patient-care-assessment-programs-pursuant-to-mgl-c-112-ss-5-and-mgl-c-111-ss-203
-- https://www.mass.gov/regulations/243-CMR-400-disciplinary-proceedings-for-acupuncturists
-- https://www.mass.gov/regulations/243-CMR-500-the-practice-of-acupuncture
-- https://www.mass.gov/regulations/244-CMR-400-advanced-practice-registered-nursing
-- https://www.mass.gov/regulations/244-CMR-500-continuing-education
-- https://www.mass.gov/regulations/244-CMR-600-approval-of-nursing-education-programs-standards-and-procedures
-- https://www.mass.gov/regulations/244-CMR-700-investigations-complaints-and-board-actions
-- https://www.mass.gov/regulations/244-CMR-800-licensure-requirements
-- https://www.mass.gov/regulations/244-CMR-900-standards-of-conduct-for-nurses
-- https://www.mass.gov/regulations/247-CMR-1000-disciplinary-proceedings
-- https://www.mass.gov/regulations/247-CMR-1100-registration-under-the-controlled-substances-act-mgl-c94c
-- https://www.mass.gov/regulations/247-CMR-1500-continuous-quality-improvement-program
-- https://www.mass.gov/regulations/247-CMR-1600-collaborative-drug-therapy-management
-- https://www.mass.gov/regulations/247-CMR-2000-reporting
-- https://www.mass.gov/regulations/247-CMR-2100-registration-of-outsourcing-facilities
-- https://www.mass.gov/regulations/247-CMR-300-pharmacist-licensure-requirements
-- https://www.mass.gov/regulations/247-CMR-600-licensure-of-pharmacies
-- https://www.mass.gov/regulations/247-CMR-700-wholesale-druggists
-- https://www.mass.gov/regulations/247-CMR-800-pharmacy-interns-and-technicians
-- https://www.mass.gov/regulations/247-CMR-900-professional-practice-standards
-- https://www.mass.gov/regulations/256-CMR-300-licenses
-- https://www.mass.gov/regulations/256-CMR-400-temporary-permits
-- https://www.mass.gov/regulations/256-CMR-500-practice
-- https://www.mass.gov/regulations/256-CMR-900-continuing-education
-- https://www.mass.gov/regulations/257-CMR-200-certification-of-operators-of-wastewater-treatment-facilities
-- https://www.mass.gov/regulations/258-CMR-1200-scope-of-practice
-- https://www.mass.gov/regulations/258-CMR-2000-standards-of-professional-practice-and-conduct
-- https://www.mass.gov/regulations/258-CMR-2200-confidentiality-of-client-communications-and-records
-- https://www.mass.gov/regulations/258-CMR-3000-complaint-procedures-and-grounds-for-disciplinary-action
-- https://www.mass.gov/regulations/258-CMR-3100-continuing-education-requirements
-- https://www.mass.gov/regulations/258-CMR-800-definitions-and-general-provisions
-- https://www.mass.gov/regulations/258-CMR-900-licensure-requirements-and-procedures
-- https://www.mass.gov/regulations/260-CMR-100-definitions-standards-complaint-and-grievance-procedure
-- https://www.mass.gov/regulations/260-CMR-1000-use-and-supervision-of-speech-language-pathology-and-audiology-assistants
-- https://www.mass.gov/regulations/260-CMR-200-application-and-licensing-requirements
-- https://www.mass.gov/regulations/260-CMR-500-renewal-procedures
-- https://www.mass.gov/regulations/260-CMR-700-continuing-education
-- https://www.mass.gov/regulations/265-CMR-1000-insurance-requirements-for-limited-liability-corporations-and-limited-liability-partnerships
-- https://www.mass.gov/regulations/265-CMR-300-procedure-for-registration
-- https://www.mass.gov/regulations/265-CMR-400-apprentice-training-and-registration-requirements
-- https://www.mass.gov/regulations/265-CMR-500-continuing-education
-- https://www.mass.gov/regulations/265-CMR-600-standards-of-practice
-- https://www.mass.gov/regulations/265-CMR-700-professional-competence-and-conduct
-- https://www.mass.gov/regulations/265-CMR-800-complaint-process

--@ 9415 9417 9421 | 异地资历申请，牙医与洁牙师紧接申请前实践或教学各需五年和一年。协会同行评议排除不及医院另处纪律 | 各自相应专业整月，异地有效良好执照及考试等其余条件满足；只算4.02(2)列举报告，不免除其他披露
theorem credentials :
  let f := fun (months : Nat) (association peer hospital : Bool) =>
    (decide (60 ≤ months), decide (12 ≤ months), hospital || (association && !peer))
  f 60 true true false = (true,true,false) ∧ f 59 true true true = (false,true,true) ∧
  f 12 true false false = (false,true,true) ∧ f 11 false false false = (false,false,false) := by decide

--@ 9420 9422 | 洁牙师考试路线全国洁牙两部分与牙校生路线牙科第一部不同，后者另须完成四个整学期，区考与州伦理皆需 | 分别比较两类其他材料完整者，区考含核准替代，专业与全国考试名沿本版原文，非评现行考试产品
theorem student :
  let f := fun (terms : Nat) (hygiene dental regional ethics : Bool) =>
    (hygiene && regional && ethics,decide (4 ≤ terms) && dental && regional && ethics)
  f 4 false true true true = (false,true) ∧ f 3 true true true true = (true,false) ∧
  f 4 true true false true = (false,false) ∧ f 5 true false true false = (false,false) := by decide

--@ 9418 9419 9477 | 限照全职教师或适格机构实习为两种基础，有限照持有人任一登记或实际开方须年度培训，普通牙医续证相同三触发 | 限首次身份及次年第一次续期，三项各为麻州登记、DEA登记及其他法定开方。一般培训不由8.03单独推出年频
theorem faculty (localReg federal orders : Bool) :
  let f := fun (faculty intern qualified : Bool) => faculty || (intern && qualified)
  let annual := localReg || federal || orders
  f true false false = true ∧ f false true false = false ∧ f false true true = true ∧
  (annual = false ↔ localReg = false ∧ federal = false ∧ orders = false) := by
    cases localReg <;> cases federal <;> cases orders <;> decide

--@ 9419 | 实习限照第五次续期前通过考试可继续申请，与同条五年执业上限同读时出现能申请却未获本条年限支持的第六年 | 五份连续完整年度已全职使用，按执业累计上限无考试例外之读法，与通过后解除上限之假设读法对照，申请与准予及合法执业三者分离
theorem internYear (used : Nat) (exam : Bool) :
  let request := used < 5 ∨ exam = true
  let continuing := request ∧ used < 5
  ((request ∧ ¬ continuing) ↔ 5 ≤ used ∧ exam = true) ∧
  (continuing ↔ used < 5) := by cases exam <;> simp <;> omega

--@ 9423 9424 | 非CODA的112章批准助理课程以成绩单申请，936总小时内仍须200临床小时，改走现时认证证明不用同一成绩单 | 2015年元旦后合格申请人，已18岁，教师与其他课程文凭条件满足，排其他证明路径，认证限DANB
theorem diploma :
  let f := fun (total clinical : Nat) (transcript certified : Bool) =>
    certified || (transcript && decide (936 ≤ total ∧ 200 ≤ clinical))
  f 936 199 true false = false ∧ f 935 201 true false = false ∧
  f 936 200 true false = true ∧ f 900 100 false true = true := by decide

--@ 9424 9425 9426 | 2015年起OJT持照常规门与未注册的一次性带教期并读，六个月后须有实际获准的延期且至多再六个月；取得培训资质不等于获批 | 年满18从未行医或登记，无违规、有督导及事前完整通知，首次连续月次从1起。延期请求及4.11(3)适格登记证明已足，实批六月或不批
theorem trainee :
  let f := fun (date month : Nat) (extensionOK : Bool) =>
    (decide (20150101 ≤ date),decide (month ≤ 6) || (extensionOK && decide (month ≤ 12)))
  f 20150101 1 false = (true,true) ∧ f 20260201 6 false = (true,true) ∧
  f 20260301 7 false = (true,false) ∧ f 20260801 12 true = (true,true) ∧
  f 20260901 13 true = (true,false) := by decide

--@ 9427 9428 9475 | 洁牙与助理同逢奇年但三月和十月截止，逾三十日才报地址不延续证期限，临近截止现役另有教育例外 | 普通持照者同在2025年各自续期，非服役者比较两截止日。第三列分别测三十历日，第四列独立测该周期最后九十日内曾现役之4.14(4)例外
theorem renewal :
  let f := fun (md delay : Nat) (service ce : Bool) =>
    (decide (md ≤ 331),decide (md ≤ 1031),decide (delay ≤ 30),service || ce)
  f 331 30 false true = (true,true,true,true) ∧ f 401 31 false false = (false,true,false,false) ∧
  f 1031 32 true false = (false,true,false,true) ∧ f 1101 15 false true = (false,false,true,true) := by decide

--@ 9429 9430 | 处分期终前二月有机会申请复权，已转退休则不再审复权、仍可纪律追究 | 限停牌或退休两状态，常规命令无特准，其他复权文件和继续教育合格，另有公共利益判断
theorem retire :
  let f := fun (retired : Bool) (left : Nat) (interest : Bool) =>
    (!retired && decide (left ≤ 2),retired && interest)
  f false 3 true = (false,false) ∧ f false 2 true = (true,false) ∧
  f true 0 true = (false,true) ∧ f true 0 false = (false,false) := by decide

--@ 9478 9479 9480 | 合格机构主办不救个人理财课程，学分证明续期后四年内须保管且被索应交 | 固定学术课无其他认可路线，主办含批准，按连续正常两年周期且未到周年终点，续期时另已取得足额学分
theorem credit :
  let f := fun (sponsor financial asked : Bool) (months : Nat) =>
    (sponsor && !financial,decide (months < 48),asked && decide (months < 48))
  f true true true 47 = (false,true,true) ∧ f true false false 23 = (true,true,false) ∧
  f false false true 49 = (false,false,false) := by decide

--@ 9418 9419 | 同看45A，考试既由委员会主持又获核准且在第五续前及时通过，排除实习第五年后申请与五年限制间的差；只核准而未主持则仍有文字差 | 合格指定机构内受督实习，首次及各续期恰一年且连续，非教师。只比申请及年限门，未将考试等同于实际授照
theorem clinicalException (used : Nat) (approved administered : Bool)
    (shared : administered = true → approved = true) :
  let mayFile := used < 5 ∨ approved = true
  let lengthOK := used < 5 ∨ administered = true
  (lengthOK → mayFile) ∧
    ((mayFile ∧ ¬ lengthOK) ↔ 5 ≤ used ∧ approved = true ∧ administered = false) := by
    cases approved <;> cases administered <;> simp_all

--@ 9432 9450 | 非州执牙医全资诊所的机构许可门可因52条例外解除，受雇非业主牙医仍触发主任指定，外行最终定价权仍禁止 | 固定执照人签允许非持照者最终定价的协议时取第三列真。只测指定义务不代表主任免除业主责任
theorem ownership :
  let f := fun (owned exception staff pricing : Bool) => (!owned && !exception,staff,pricing)
  f false true true true = (false,true,true) ∧ f false false false false = (true,false,false) ∧
  f true false true false = (false,true,false) := by decide

--@ 9433 9448 | 书面专科免费广告，已具专科资质仍须实务限所列专科、列持照业主和免费项目比较价值 | 固定已具ADA认可专科毕业与应考资格，主体非专业公司，具体项目、期间、真实性与其他要求齐全
theorem specialty (limited owner value : Bool) :
  let general := owner && value
  (general = true ∧ (limited && general) = false) ↔
    owner = true ∧ value = true ∧ limited = false := by
  cases limited <;> cases owner <;> cases value <;> decide

--@ 9434 9435 9473 | 两个移动服务场所各贴照且各无障碍，CDC及职业安全义务不因没有影像设备消失，有该设备另受州规 | 固定合法MDF经营、同一持照人，逐址逐项，姓名牌另足，无额外个人许可待贴，影像只测规制范围
theorem locations :
  let f := fun (first second accessA accessB cdc osha equipment : Bool) =>
    (first && second,accessA && accessB,cdc && osha,equipment)
  f true false true true true true false = (false,true,true,false) ∧
  f true true true false true false true = (true,false,false,true) ∧
  f true true true true false true false = (true,true,false,false) := by decide

--@ 9436 9442 | 处方权限先排非牙医，再检本人用与近亲，紧急仅解除后者专门障碍 | 仅二类、州登记牙医或无处方权的普通牙助，近亲限配偶，固定已属牙科正当目的及通常执业，非授权用药建议
theorem restricted :
  let f := fun (dentist personal family emergency : Bool) =>
    dentist && !personal && (!family || emergency)
  f true false true false = false ∧ f true false true true = true ∧
  f true true false true = false ∧ f false false false true = false := by decide

--@ 9437 9469 9471 | 公共卫生场所注册洁牙师未先检查，合作书或一般监督常令可各自支撑卫生服务，移动运营许可仍要独立申请且不可转让 | 2011年2月20日后新开，非仅筛检或紧急出诊等例外。有效许可、品行资格、费用另足，最后一列仅测能否凭本人所办许可运营
theorem outreach :
  let f := fun (setting wca order general own : Bool) =>
    (setting && (wca || (order && general)),setting && own)
  f true false true true false = (true,false) ∧ f true true false false true = (true,true) ∧
  f true false true false true = (false,true) ∧ f false true true true true = (false,false) := by decide

--@ 9439 9440 9441 | 表第8项同为一般监督，OJT额外要一年内过考，委给未够格者可受纪律追究 | 与正式培训牙助对照，课程满足双方，已作委派，监督人为州持照牙医，按合法考试在完成后整月取11与13，未推操作流程
theorem delegated :
  let f := fun (general ojt passed : Bool) (months : Nat) =>
    let qualified := !ojt || (passed && decide (months ≤ 12))
    (general && qualified,!qualified)
  f true false false 13 = (true,false) ∧ f true true true 13 = (false,true) ∧
  f false true true 11 = (false,false) ∧ f true true true 11 = (true,false) := by decide

--@ 9443 | 未成年人末次治疗后七年和成年后三年取较晚，新增保护期非空恰在距成年超过四年 | 统一以周年计，未触发更长专门保留，末次治疗至成年恰整数年，给出七周年过后可能仍须保管之见证
theorem youthFiles (toAdult : Nat) :
  let endYear := max 7 (toAdult+3)
  (7 < endYear ↔ 4 < toAdult) ∧
    ((∃ y, 7 ≤ y ∧ y < endYear) ↔ 5 ≤ toAdult) := by
    refine ⟨by omega,?_,?_⟩
    · rintro ⟨y,h,k⟩
      omega
    · intro h
      exact ⟨7,by decide,by omega⟩

--@ 9443 9444 | 完整牙科病历请求含收费记录与保险信息，摘要不够，欠治疗费不能挡，法定福利证明目的另须免费 | 同一患者书面请求并及时出示合理证明，按112章12CC；普通复制费预设合理且不超成本及其他上限，除保险信息外记录齐，三十天内均假定合理
theorem benefitFiles :
  let f := fun (benefit paidTreatment complete insurance copyCharge : Bool) (days : Nat) =>
    let meets := complete && insurance && decide (days ≤ 30) && (!benefit || !copyCharge)
    (meets,meets && !paidTreatment)
  f true false true true false 30 = (true,true) ∧ f true true true true true 29 = (false,false) ∧
  f false false true true true 28 = (true,true) ∧ f true false false true false 12 = (false,false) ∧
  f true true true false false 11 = (false,false) ∧ f true true true true false 31 = (false,false) := by decide

--@ 9445 9446 9447 | 急务入职培训与年训并要，送院后宣告死亡仍须七日内书报，收缺陷书须逐项写措施及时间表合规日 | 同一执业场所已有转送事件与检查，书报以电子邮件，整改限两项缺陷、按机关定期提交，后项假设其余均完整，仅测是否漏第二项
theorem facility :
  let f := fun (hire annual : Bool) (lag : Nat) (second steps schedule finish : Bool) =>
    (hire && annual,decide (lag ≤ 7),second && steps && schedule && finish)
  f true false 7 true true true true = (false,true,true) ∧
  f false true 8 true true false true = (false,false,false) ∧
  f true true 6 false true true true = (true,true,false) := by decide

--@ 9449 9472 9473 | 外州无麻州办公室的移动牙医须另报本地代理，主任变更30日通知与设施无障碍、牙医及洁牙师各守职业伦理并行 | 二人共同提供服务，各自伦理标准固定为ADA 2004与ADHA 2006，许可与其他联系资料已足
theorem mobileOffice :
  let f := fun (localOffice agent : Bool) (change : Nat) (access ada hygiene : Bool) =>
    (localOffice || agent,decide (change ≤ 30),access,ada && hygiene)
  f false false 30 true true false = (false,true,true,false) ∧
  f true false 31 false true true = (true,false,false,true) ∧
  f false true 29 true false true = (true,true,true,false) := by decide

--@ 9378 9405 9402 | 单人执业豁免按代班累计营业日计算，普通25、残疾60、育儿90，超额预批与现场核查权并存 | 所有其他独立性条件成立，代班日不重叠、同一登记期，证明充分，不同时适用两种特别假，核查限营业时间内查豁免
theorem substitutes :
  let f := fun (days : Nat) (disability parent advance business : Bool) =>
    (advance || decide (days ≤ if parent then 90 else if disability then 60 else 25),business)
  f 25 false false false true = (true,true) ∧ f 26 false false false true = (false,true) ∧
  f 60 true false false true = (true,true) ∧ f 61 true false false true = (false,true) ∧
  f 90 false true false false = (true,false) ∧ f 91 false true true true = (true,true) := by decide

--@ 9378 9405 | 两位代班人逐个都能取得零到全额，逐人检查全无误放恰在允许排班集合没有超总额的方案 | 同一单人执业者一个登记期，确有不重叠足额营业日且无额外预批，仅比较累计门，额度取上例三档
theorem shifts (quota : Nat) (plans : Nat → Nat → Prop) :
  (∀ a, a ≤ quota → ∃ b, b ≤ quota ∧ a + b ≤ quota) ∧
  (∀ b, b ≤ quota → ∃ a, a ≤ quota ∧ a + b ≤ quota) ∧
  ((∀ a b, plans a b → a ≤ quota → b ≤ quota → a+b ≤ quota) ↔
    ¬ ∃ a b, plans a b ∧ a ≤ quota ∧ b ≤ quota ∧ quota < a+b) := by
  refine ⟨fun a h => ⟨0,by omega,h⟩,fun b h => ⟨0,by omega,by omega⟩,?_,?_⟩
  · rintro h ⟨a,b,f,i,j,k⟩
    exact Nat.not_lt_of_ge (h a b f i j) k
  · intro h a b f i j
    exact Nat.le_of_not_lt fun k => h ⟨a,b,f,i,j,k⟩

--@ 9380 9381 | 脊医互认用外州证明替代全国成绩须满三年且按发照当日实质等效，仍要品行文件 | 1998年后外州有效良好执照，委员会合理要求书证，其他申请材料俱全，无直接交全国成绩
theorem reciprocity :
  let f := fun (years : Nat) (thenEq nowEq evidence : Bool) =>
    (decide (3 ≤ years) && thenEq && evidence,nowEq && evidence)
  f 3 true false true = (true,false) ∧ f 3 false true true = (false,true) ∧
  f 2 true true true = (false,true) ∧ f 4 true true false = (false,false) := by decide

--@ 9382 9383 9385 9386 | 初证次年三月末效满而续期可于四月一日申请，缺学分须申请前已书面获免；全年单课须每节至少两次点名 | 仅比较续期申请触发非活跃，不判原证四月一日执业。课程其他要求合格，免除为病因已申请且获书面通知，其余续件齐全
theorem april :
  let f := fun (md hours checks : Nat) (prior : Bool) =>
    (decide (md ≤ 331),decide (401 < md) || !(prior || decide (12 ≤ hours ∧ 2 ≤ checks)))
  f 401 12 2 false = (false,false) ∧ f 331 12 1 false = (true,true) ∧
  f 401 10 2 true = (false,false) ∧ f 402 14 2 true = (false,true) := by decide

--@ 9383 9410 | 非活跃超过五年复归另要州法考、期间外州执业证明。复归前由机构安排该人执业可构成机构处分事由 | 同一在册者，其余恢复材料已足，处分判断限尚非活跃时，恢复申请并无当然批准
theorem inactive :
  let f := fun (years : Nat) (test abroad allProof arranged : Bool) =>
    (decide (years ≤ 5) || (test && (!abroad || allProof)),arranged)
  f 5 false true false true = (true,true) ∧ f 6 true true false true = (false,true) ∧
  f 6 true false false false = (true,false) ∧ f 7 false true true false = (false,false) := by decide

--@ 9387 9388 9389 | 脊医专属主要业务不能交未登记者，职域外禁项本人也不做；辅助单独实施的例外未消除持照在场要求 | 比较禁止的妇科内诊、主业务授权与辅助门。例外含专业判断、合理时间、必要记录，其他资格均足，只比较法定授权
theorem boundaries :
  let f := fun (registered excluded present adjunct exception : Bool) =>
    (registered && !excluded,present && (adjunct || exception))
  f true true true true false = (false,true) ∧ f false false true false true = (false,true) ∧
  f true false false false true = (true,false) ∧ f true false true false false = (true,false) := by decide

--@ 9391 9443 | 同一儿童同日各接受一次牙科与脊医服务，按18岁成年，第14个生日前牙科最低保管到期年龄较晚，此后至成年相同 | 整岁生日就诊，独立记录仅一次服务，未触发更长规定，仅比较两个专业规则
theorem childComparison (age : Nat) (minor : age < 18) :
  let dental := max (age+7) 21
  let manual := if age < 2 then 9 else age+7
  (manual < dental ↔ age < 14) ∧ (manual = dental ↔ 14 ≤ age ∧ age < 18) := by
    dsimp
    split <;> omega

--@ 9392 9393 9394 9395 | 过度服务足为处分事由，收费另成不当；无伤害的重复过失也有明文依据，委员会听证后多数表决为另一步 | 限所列充分事由，不用单次普通过失反推免责，排重大等特别类型。末列仅一般处分路径
theorem excess :
  let f := fun (over billed : Bool) (negligence : Nat) (hearing majority : Bool) =>
    let ground := over || decide (2 ≤ negligence)
    (ground,over && billed,ground && hearing && majority)
  f true false 0 true true = (true,false,true) ∧ f true true 1 false true = (true,true,false) ∧
  f false false 2 true false = (true,false,false) ∧ f false true 0 true true = (false,false,false) := by decide

--@ 9396 9397 9398 9399 | 脊医虚构机构关联广告与福利索赔重大虚假分开；介绍报酬明文联邦许可可排，广告副本最低两年 | 广告与索赔分场景，报酬为诱使推荐，未将其他抗辩扩及全案，按已满整月
theorem claims :
  let f := fun (falseAffiliation material reward permitted : Bool) (months : Nat) =>
    (falseAffiliation,material,reward && !permitted,decide (months < 24))
  f true false true true 23 = (true,false,false,true) ∧ f false true true false 24 = (false,true,true,false) ∧
  f true true false false 25 = (true,true,false,false) := by decide

--@ 9400 | 六人门只修饰就业分支；错误共用人数门漏掉的恰是少于六人的歧视性拒诊或限制 | 仅本条，示例为因失明限制服务，就业行为另已独立认定违法，主体为持照人，不作151B雇员总数推定
theorem treatment (count : Nat) (denied restrictedAccess job : Bool) :
  let equalService := denied = true ∨ restrictedAccess = true
  let literal := equalService ∨ (6 ≤ count ∧ job = true)
  let filtered := 6 ≤ count ∧ (equalService ∨ job = true)
  ((literal ∧ ¬ filtered) ↔ count < 6 ∧ equalService) ∧ (filtered → literal) := by
    by_cases h : 6 ≤ count <;> simp [h, Nat.not_lt.mpr, Nat.lt_of_not_ge] <;> grind

--@ 9403 9391 | 病人档案审查另有法定明许时不受同行评审四年和现证两门阻却，电子档案每周备份和异地副本义务仍在 | 同一档案，四年含诊疗记录计费，无年限豁免，法定许可不推出无限制阅档
theorem reviewer :
  let f := fun (years : Nat) (active express copy offsite : Bool) =>
    (express || (active && decide (4 ≤ years)),copy && offsite)
  f 3 false true true false = (true,false) ∧ f 4 true false true true = (true,true) ∧
  f 5 false false false true = (false,false) := by decide

--@ 9405 9407 9408 9409 | 多地址设施须毗连相通，营利公司股东任一类满一成即具名，十月末年续与无预告营业时间检查各自独立 | 两址且两种股票百分整数，已定为同一普通机构，不判接连即可合证；续期与发照分时，不含过期补件
theorem corporate :
  let f := fun (connect : Bool) (a b md : Nat) (openNow : Bool) =>
    (connect,decide (10 ≤ a ∨ 10 ≤ b),decide (md ≤ 1031),openNow)
  f false 9 10 1031 true = (false,true,true,true) ∧ f true 9 9 1101 true = (true,false,false,true) ∧
  f true 11 1 1030 false = (true,true,true,false) := by decide

--@ 9512 | 每名至多带二人与持照人数除学徒数不大于二分之一，两读只在学徒数恰好双倍时同时成立，其余正人数恰一读允许 | 单址单雇主，正整数L与A，全部督导仅为持照配镜师且实际在场，比较比例文字，不判执法采用后一读
theorem direction (L A : Nat) (staff : 0 < L) (trainees : 0 < A) :
  let per := A ≤ 2*L
  let fraction := 2*L ≤ A
  ((per ∧ fraction) ↔ A = 2*L) ∧
  ((per ∧ ¬ fraction) ↔ A < 2*L) ∧
  ((fraction ∧ ¬ per) ↔ 2*L < A) ∧
  (per ∨ fraction) ∧ ((per ∧ fraction) → 2 ≤ A ∧ 1 ≤ L) := by dsimp; omega

--@ 9512 | 按每人至多带二人，两址分别合格推出全雇主合格，反向误放恰在一址超额而另一址足以抵销时 | 各人只在一址、无人重复，同一雇主无第三址，满足其余监督义务，地点人数正时适用
theorem stores (p q i j : Nat) :
  let both := i ≤ 2*p ∧ j ≤ 2*q
  let allStaff := i+j ≤ 2*(p+q)
  (both → allStaff) ∧
  ((allStaff ∧ ¬ both) ↔
    (2*p < i ∧ i-2*p + j ≤ 2*q) ∨ (2*q < j ∧ j-2*q + i ≤ 2*p)) := by
    dsimp
    omega

--@ 9512 | 两址各一名持照者与四名学徒，每址至少一人时总量许可一三、二二、三一，逐址仅二二；只看单一学徒却都可去任一址 | 四人各选左或右，按首句读法，取平衡分配及失衡见证；每人资格、合同和登记另足，非制度变化事实
theorem roster :
  let n := fun (a b c d : Bool) => a.toNat + b.toNat + c.toNat + d.toNat
  let localOK := fun (l : Nat) => l ≤ 2 ∧ 4-l ≤ 2
  (∀ l : Nat, 1 ≤ l → l ≤ 3 → (localOK l ↔ l = 2)) ∧
    (∀ x, localOK (n x x (!x) (!x))) ∧
    (¬ localOK (n true true true false)) ∧ (¬ localOK (n false false false true)) := by
    exact ⟨by dsimp; omega,by decide,by decide,by decide⟩

--@ 9491 9493 9508 9512 9520 | 双登记学徒在光学企业由仅具验光资格且拥有并经营该店者督导，通常三职业清单和雇佣条件仍不能补上企业指定只列前两职的缺口 | 已满17岁，先申请已获证，另雇一名持照配镜师，排替换隐形镜与其他例外。按企业指定从严与将(3)读为特许比对，适格在场及书面手续俱足
theorem supervisor :
  let f := fun (board division direct employee owned optometrist : Bool) =>
    let base := board && division && direct && employee
    (base && !optometrist,base && (!optometrist || owned))
  f true true true true true true = (false,true) ∧ f true true true true false true = (false,false) ∧
  f true true true true false false = (true,true) ∧ f true false true true true true = (false,false) ∧
  f true true true false true false = (false,false) := by decide

--@ 9494 9495 9496 | 配镜师一年认可学校加学徒须同时达2100小时与18个月，纯学徒须4200小时及三年；可比州外证加核准实考另走，申请中重要变动均须书报 | 固定不满两年学制，校年为是否完成一年，州外证其余良好状态等资料具备，其余考试要求已足
theorem licensePaths :
  let f := fun (school : Bool) (hours months : Nat) (comparable practical changed : Bool) =>
    ((school && decide (2100 ≤ hours ∧ 18 ≤ months)) || decide (4200 ≤ hours ∧ 36 ≤ months),
      comparable && practical,changed)
  f true 2100 17 true true true = (false,true,true) ∧ f true 2100 18 true false false = (true,false,false) ∧
  f false 4200 35 false true true = (false,false,true) ∧ f false 4200 36 false false true = (true,false,true) := by decide

--@ 9497 9498 9499 9500 9519 | 生日届满可当日续，姓名变动须三十日内书报且不宽展，届满未满两年申请恢复另要逾期费及按比例教育 | 初期从2024年5月2日起，未退让停牌，比较2026年当日与次日，普通迟延无退休迁居，最后两列为迟延路径附加件门及改名换证门
theorem birthday :
  let f := fun (date lag : Nat) (lateFee proRata original identity : Bool) =>
    (decide (date ≤ 20260502),decide (lag ≤ 30),decide (date > 20260502) && lateFee && proRata,original && identity)
  f 20260502 31 false false true true = (true,false,false,true) ∧
  f 20260503 30 true false true false = (false,true,false,false) ∧
  f 20260503 45 true true false true = (false,false,true,false) := by decide

--@ 9502 9504 9505 | ABO、NCLE、委员会认可或COA课程任一路仍需连续五十分钟方计一单位，保存含本周期连续两期 | 仅一单位课程，教育内容合格，COA指其认证项目提供或主办，周期编号本期0
theorem unitHours :
  let f := fun (minutes : Nat) (abo ncle board coa : Bool) (period : Nat) =>
    (decide (50 ≤ minutes) && (abo || ncle || board || coa),decide (period < 2))
  f 49 true false false false 0 = (false,true) ∧ f 50 false true false false 1 = (true,true) ∧
  f 55 false false false true 2 = (true,false) ∧ f 50 false false false false 0 = (false,true) := by decide

--@ 9508 9509 9510 9511 | 外地学徒转入仍须开工前申请并满17岁，既有时数认可须详细书证及等效；年课堂150小时计入总额，课堂与督导须全科 | 一整年，书证与等效仅是可给抵免，学徒协议另足。课堂与实操不重叠，第三项为本年计入小时
theorem classTime :
  let f := fun (age : Nat) (early proof same complete : Bool) (classroom work : Nat) =>
    (decide (17 ≤ age) && early,proof && same,classroom+work,complete && decide (150 ≤ classroom))
  f 17 true true true true 150 1250 = (true,true,1400,true) ∧
  f 16 true true false true 149 1251 = (false,false,1400,false) ∧
  f 18 false false true false 151 1300 = (false,false,1451,false) := by decide

--@ 9512 9513 9514 9518 | 受雇持证配镜师和学徒徽章标记不同，提前解除即使由学徒提出也须向两处报两类时数与状态 | 同一雇主双方基础姓名编号均足，雇主无配镜师号，提前终止已成立。两收件者为委员会和学徒管理部门，均用书面
theorem badges :
  let f := fun (role employer board division allHours status : Bool) =>
    (role,employer,board && division && allHours,board && division && status)
  f true false true false true true = (true,false,false,false) ∧ f false true true true false true = (false,true,false,true) ∧
  f true true true true true false = (true,true,true,false) := by decide

--@ 9516 9517 9521 | 学徒无有效处方配镜投诉应查；服务档案本人和委员会书面索取收费不同，结案不解除其他法律保密，末次咨询后至少五年保存 | 已注册学徒，投诉已提出，收费仅按5.03比较一般合理复制费，排其他免收。未结案无授权披露等例外
theorem files :
  let f := fun (prescription agency fee disposed other : Bool) (years : Nat) =>
    (!prescription,!agency || !fee,!disposed || other,decide (years < 5))
  f false true true true true 4 = (true,false,true,true) ∧ f false false true false false 5 = (true,true,true,false) ∧
  f true true false true false 3 = (false,true,false,true) := by decide

--@ 9531 9532 9533 9535 | 供水运营考试及升级申请缺件各留180天，考试结果书告不退卷，合格后另申请以书面政策时限计，升级决定入会议记录及申请书 | 留件期内取179及181日，两种缺件申请合并测试。政策限期假定30，无豁免，末列为升级决定另已记会议记录时是否也记在申请书
theorem operators :
  let f := fun (elapsed sinceResult : Nat) (application written returned : Bool) =>
    (decide (elapsed < 180),written && !returned,decide (sinceResult ≤ 30),application)
  f 179 31 false true false = (true,true,false,false) ∧ f 181 31 true true false = (false,true,false,true) ∧
  f 30 30 false false true = (true,false,true,false) := by decide

--@ 9534 9536 | 证书奇年末到期，周期中三级升四级按原十五小时，独立持三四两证按高二十，差集恰十五至十九 | 持证者须展示，未同时有升级及多证，按既有2025年末续期周期，非宽免，无另令重考
theorem upgrades (hours : Nat) :
  let f := fun (date : Nat) (gradeChange : Bool) =>
    date ≤ 20251231 ∧ (if gradeChange then 15 else 20) ≤ hours
  ((f 20251231 true ∧ ¬ f 20251231 false) ↔ 15 ≤ hours ∧ hours < 20) ∧
    ¬ f 20260101 true := by simp

--@ 9767 9768 9769 9770 9772 | 对外宣称CRNA须专门授权，初始资格另要良好有效麻州RN照，实际执业须维持认证，兼有CNM不能合并续费 | 两种列名类别，其他资历齐，第二列仅CRNA称谓，第三列限已有合法授权者，末列双类别各费缴清
theorem advanced :
  let f := fun (good authorized certified paidA paidB : Bool) =>
    (good,authorized,authorized && certified,paidA && paidB)
  f false false false true true = (false,false,false,true) ∧
  f true true false true false = (true,true,false,false) ∧
  f true true true false true = (true,true,true,false) := by decide

--@ 9773 9792 | 直接护理的APRN仅服务政府设施可免，兼营私营业务则每件十万、年度三十万各自达标，违反可作纪律事由 | 金额千美元，已进入一般直接护理范围，政府设施含州县市及联邦及代表设施服务，末列为仅就本项的违规门
theorem malpractice (each year : Nat) (sole : Bool) :
  let met := sole = true ∨ (100 ≤ each ∧ 300 ≤ year)
  (¬ met ↔ sole = false ∧ (each < 100 ∨ year < 300)) ∧
    ((300 ≤ year ∧ ¬ met) ↔ sole = false ∧ 300 ≤ year ∧ each < 100) := by
    cases sole <;> simp <;> omega

--@ 9774 9777 9502 | 继续教育一单位配镜按至少连续五十分钟，护士按六十，五十至五十九恰有差异；护理三个CEU与两学期学时折算相同 | 对照两类持照人均须继续教育的情形，假设各有同等合格课程，按首个完整接触学时门，不将一州专业间互认
theorem minutes (elapsed : Nat) :
  ((50 ≤ elapsed ∧ ¬ 60 ≤ elapsed) ↔ 50 ≤ elapsed ∧ elapsed ≤ 59) ∧
    3*10 = (2*15 : Nat) := by omega

--@ 9780 9782 9783 9784 9786 | 州内护理项目三级逐步批准，全准状态未在复核且认可通知后三月内被收件可请求免访，母校丧失认证可触发复核，决定后三月另须书告两方 | 假设已有前两级、认可已取得、申请其余条件足，复核状态由外部给出，最后项为决定通知同时到达两方的时限检验
theorem status :
  let f := fun (full review parent : Bool) (elapsed notice : Nat) =>
    (full && !review && decide (elapsed ≤ 3),!parent,decide (notice ≤ 3))
  f true false true 3 4 = (true,false,false) ∧ f true true false 1 1 = (false,true,true) ∧
  f false false true 1 2 = (false,false,true) ∧ f true false true 4 3 = (false,false,true) := by decide

--@ 9785 9786 | 招生较近三年均值增长至少两成须预先批准且提前六个月书请，持续初考通过率低于八成另给复核事由 | 只变人数，均值正不舍入，例固定三年各50、51、50，百分比整数，持续性已定，无其他事由
theorem growth :
  let f := fun (students months rate : Nat) =>
    let ask := decide (15*students ≥ 6*(50+51+50))
    (ask,ask && decide (months < 6),decide (rate < 80))
  f 60 4 79 = (false,false,true) ∧ f 61 5 80 = (true,true,false) ∧
  f 61 6 79 = (true,false,true) := by decide

--@ 9787 9788 9789 | 治理改变须先批且告知学生和申请人，更名提前三十日，停办另告两类人并于最后学生毕业或转走时终止 | 同一项目依次三次变动，前后通知各用不同收件事实，记录安排与剩余材料已足
theorem closeCourse :
  let f := fun (approved students applicants : Bool) (notice : Nat) (current pending last : Bool) =>
    (approved && students && applicants,decide (30 ≤ notice),current && pending,last)
  f true true false 29 true true false = (false,false,true,false) ∧
  f false true true 30 true false true = (false,true,false,true) ∧
  f true true true 31 true true true = (true,true,true,true) := by decide

--@ 9790 9792 9793 9795 9807 | 委员会职员代立案，职员已立案时违反执业标准给出处分事由，驳回后新证重开排正式裁判听证，提示信可公开 | 固定持照者有被控违反9.03，已查证与仅指控分开，驳回非当然，前两项为成立事由及可重开，提示信仅测公开属性，未认定违反，不必处分
theorem complaint :
  let f := fun (staff breach fresh formal letter : Bool) =>
    (staff && breach,staff && fresh && !formal,letter)
  f true false true false true = (false,true,true) ∧ f true true true true false = (true,false,false) ∧
  f true true false false true = (true,false,true) := by decide

--@ 9794 9795 9803 | 立即且严重危险并必要可授权紧急停牌，收令生效，搬家未转寄可按投递失败日拟收；地址更新三十日另算 | 所有案件均为严重危险，固定程序与书证已足，比较直接紧急令与已发令时点，不含三工作日异议路径，已失址且无人实际签收
theorem service :
  let f := fun (immediate necessary deem : Bool) (today attempt change : Nat) =>
    (immediate && necessary,deem && decide (attempt ≤ today),decide (30 < change))
  f true true true 4 4 31 = (true,true,true) ∧ f true false false 4 1 35 = (false,false,true) ∧
  f false true false 6 2 12 = (false,false,false) ∧ f true true true 3 4 28 = (true,false,false) := by decide

--@ 9797 9798 9799 | 退学时良好且已达等同PN课程的原RN生可用专门证件走PN报考，不能替代RN毕业；加拿大既往执照另走等效互认 | 已有品行等条件，限美国RN课程毕业或良好退学，直送材料各齐；加拿大另为互认分类，非必批
theorem practical :
  let f := fun (graduate withdrew equivalent canada comparable : Bool) =>
    (graduate,withdrew && equivalent,canada && comparable)
  f false true true false false = (false,true,false) ∧ f false true false true true = (false,false,true) ∧
  f true false false true false = (true,false,false) := by decide

--@ 9801 9910 9430 9802 | 已退休者护士与药师可拒审复权，牙科规定不审；护理若进入恢复程序，旧培训仅在未被另令重修时免新课 | 分专业平行比较，不断言可复执或获批，培训专指已获认可家庭与性暴力培训，复权材料其余完整
theorem retiredApplicants :
  let f := fun (reviewN reviewP prior newOrder : Bool) =>
    (reviewN,reviewP,false,reviewN && (!prior || newOrder))
  f true false true false = (true,false,false,false) ∧ f true true true true = (true,true,false,true) ∧
  f false true false false = (false,true,false,false) ∧ f true false false false = (true,false,false,true) := by decide

--@ 9804 9911 9937 | 生殖或性别肯定服务引诉，护士提供或协助，药师与药房另明列配药；合法性和专业水准双门不能错写为任选其一 | 2026年按固定文本，各主体分别在本职范围，已证关联及服务定义，限初证或续期单一拒因。配药仅编码明列词，未排提供或协助涵盖其他行为
theorem shield (provided assisted dispensed lawful standard : Bool) :
  let nurse := provided = true ∨ assisted = true
  let drug := nurse ∨ dispensed = true
  let barred := drug ∧ lawful = true ∧ standard = true
  let loose := drug ∧ (lawful = true ∨ standard = true)
  ((loose ∧ ¬ barred) ↔ drug ∧ lawful ≠ standard) ∧
    ((barred ∧ ¬ nurse) ↔ dispensed = true ∧ provided = false ∧ assisted = false ∧
      lawful = true ∧ standard = true) := by
    cases provided <;> cases assisted <;> cases dispensed <;> cases lawful <;> cases standard <;> decide

--@ 9852 9853 9854 9855 9870 | 药事通信经查值得处理才属投诉，调查会先于正式程序且要告知议题；虚假重大登记材料听证认定可停撤，另违成文政策也可处分 | 调查材料已收齐，行政登记项限委员会核发者，固定程序开始时序，非必开会或必责
theorem conference :
  let f := fun (merit begun noticed falseForm finding policy : Bool) =>
    (merit && !begun && noticed,falseForm && finding,policy)
  f true false true true false true = (true,false,true) ∧
  f true true true true true false = (false,true,false) ∧ f false false true false false false = (false,false,false) := by decide

--@ 9879 9881 9889 | 本州药房严重事件报告不替代质量计划年训，计划说明在店而事件档可异地，向州申报档从备案起另留五年 | 同日两类报告，已及时上报，保管按周年，第三列测双重保管，年度序列培训固定每年一次或遗漏，事件记录均可检索
theorem quality :
  let f := fun (years : Nat) (onSite annual : Bool) =>
    (onSite && annual,decide (years < 2),decide (years < 5))
  f 1 false true = (false,true,true) ∧ f 2 true true = (true,false,true) ∧
  f 4 true false = (false,false,true) ∧ f 5 true true = (true,false,false) := by decide

--@ 9888 9889 9894 | 误发导致严重伤害，州内自发现伤害关系起七工作日，非居民向州内误发以发现误发起算，后者明确排通则 | 20.02(5)并读20.07(3)，错误先发现且伤害已发生，正确格式且同时有效送达，收件日和发现日以连续工作日序号
theorem reports (mistake injury filed : Nat) (h : mistake ≤ injury) :
  let here := filed ≤ injury + 7
  let away := filed ≤ mistake + 7
  (away → here) ∧ ((here ∧ ¬away) ↔ mistake+7 < filed ∧ filed ≤ injury+7) ∧
    ((∀ d, (d ≤ injury+7 ↔ d ≤ mistake+7)) ↔ mistake=injury) := by
  refine ⟨by omega,by omega,?_,?_⟩
  · intro eq
    have t := (eq (injury+7)).mp (Nat.le_refl _)
    omega
  · intro eq
    simp [eq]

--@ 9892 9929 | 店方变更负责人申请可满足十四日通知，卸任者本人另报；申请新负责人和持证方均须签字 | 限本州辞任，同日起算，店方只走变更表路径，签字外材料齐，历日，仅看20.05本条的十四日，另见leaving并入十日
theorem manager :
  let f := fun (store person : Nat) (newSignature holder : Bool) =>
    (decide (store ≤ 14) && newSignature && holder,decide (person ≤ 14))
  f 14 15 true true = (true,false) ∧ f 13 14 false true = (false,true) ∧
  f 16 16 true true = (false,false) ∧ f 14 14 true true = (true,true) := by decide

--@ 9891 9893 9894 | 非居民指定类别亦受监测报送、缺陷七日、年度或索取清单与更换高管三十日材料约束 | 固定非居民无菌制备药房已涉在州内发出所列缺陷品及独立二至五类处方，第三列资料已完整。仅列程序，无技术建议
theorem parallelNotice :
  let f := fun (monitor annual requested : Bool) (defect officers : Nat) =>
    (monitor,annual || requested,decide (defect ≤ 7),decide (officers ≤ 30))
  f false true false 7 31 = (false,true,true,false) ∧ f true false true 8 30 = (true,true,false,true) ∧
  f true false false 9 33 = (true,false,false,false) := by decide

--@ 9884 9885 9886 | 协同协议须书面签署，医院与临终关怀批准机关不同，不限制医疗委员会审查 | 合格药师及医生，医院医疗执行委员会和临终机构医疗主任各含受托人，其他资质内容已足，审查本有权限
theorem agreements :
  let f := fun (signed hospital hospice review : Bool) => (signed && hospital,signed && hospice,review)
  f true true false true = (true,false,true) ∧ f true false true true = (false,true,true) ∧
  f false true true true = (false,false,true) := by decide

--@ 9896 9897 9898 | 本州外包机构两年内未受FDA检查可考虑临登，非居民缺近期检查不能以临登补足且须有503B注册 | 其余申请齐备，本州仅测裁量入口，州外仅测正式申请所列条件，未涉及制备操作
theorem inspection :
  let f := fun (resident recent federal : Bool) => (resident && !recent,!resident && federal && recent)
  f true false true = (true,false) ∧ f false false true = (false,false) ∧
  f false true false = (false,false) ∧ f false true true = (false,true) := by decide

--@ 9897 9899 9900 9901 | 2026年核发的正式或临登均需关注2027年末，临登转换优先结束，缺503B是拒续事由，即时或严重风险可酌认不适 | 固定临登未停撤，全照续期另测，不认定所有临登都能续，风险按任一列举主体且已成立
theorem expiration :
  let f := fun (date : Nat) (converted federal immediate serious : Bool) =>
    (decide (date ≤ 20271231),decide (date ≤ 20271231) && !converted,!federal,immediate || serious)
  f 20271230 true true true false = (true,false,false,true) ∧
  f 20280101 false false false true = (false,false,true,true) ∧
  f 20270601 false true false false = (true,true,false,false) := by decide

--@ 9903 9904 9905 | 州内外包机构变更股权超过百分之五才触发该项事后十四日书报，关停和适格移交各要提前十四日 | 股权变动无其他报因，闭店与州内向另一已登机构移交分别寄认证信，无另准，时间单位日
theorem change :
  let f := fun (percent after closure transfer : Nat) =>
    (decide (5 < percent ∧ 14 < after),decide (14 ≤ closure),decide (14 ≤ transfer))
  f 5 15 13 14 = (false,false,true) ∧ f 6 15 14 13 = (true,true,false) ∧
  f 7 14 20 14 = (false,true,true) := by decide

--@ 9906 9934 9935 | 外包机构和药房迁址均提前九十日申请且迁址前获准，前置日数另准缩短不替代批准，药房原地改建也需先批准 | 州内普通药房与州内已登外包分别提出同样申请，费用图件和各自材料已足，无其他例外，末列仅原址药房情形
theorem relocation :
  let f := fun (lead : Nat) (shorter granted remodel : Bool) =>
    ((decide (90 ≤ lead) || shorter) && granted,remodel)
  f 90 false false true = (false,true) ∧ f 89 true true false = (true,false) ∧
  f 89 false true true = (false,true) ∧ f 92 false true true = (true,true) := by decide

--@ 9921 9925 9926 9927 | 本州两类专门许可各须配门店证，机构类独立满足其对应门，申请又须机构相关牌证副本。三种申请均须一般资料 | 分别考察无菌、复杂非无菌与机构类，假设各类专件均齐，首三列限申请，后两列限已持证，不涉及技术
theorem classes :
  let f := fun (general copies store sterile complex institutional : Bool) =>
    (general,general,general && copies,institutional || (store && sterile),store && complex)
  f true false false true true false = (true,true,false,false,false) ∧
  f true true false false true true = (true,true,true,true,false) ∧
  f false true true true true false = (false,false,false,true,true) := by decide

--@ 9922 9928 9936 | 非居民门店信誉证明三个月与检查两年分开，即便齐备仍须临牌实质合规与可达完全合规，不适格仍可考虑 | 最近证明及检查按整月避边界，其他申请件齐，无额外检查指令，严重威胁只标考虑事由，不推必拒
theorem provisional :
  let f := fun (status audit : Nat) (substantial prospect threat : Bool) =>
    (decide (status ≤ 3 ∧ audit ≤ 24) && substantial && prospect,threat)
  f 2 23 true true true = (true,true) ∧ f 4 23 true true false = (false,false) ∧
  f 2 25 true true true = (false,true) ∧ f 1 20 true false false = (false,false) := by decide

--@ 9930 9931 9932 9933 | 州内药房易主兼改名关店并依法另作移交，各事前通知独立，改名则事后十四日。原条移交指引与后续实题有错位 | 在同一交易日分别发生，原主通知与新主申请各行，闭店与移交认证信、改名授权文书齐，无另准，未把转引章号自动更正
theorem transfer :
  let f := fun (seller buyer close move rename : Nat) =>
    (decide (14 ≤ seller ∧ 14 ≤ buyer),decide (14 ≤ close ∧ 14 ≤ move),decide (rename ≤ 14))
  f 14 13 18 14 10 = (false,true,true) ∧ f 15 14 14 12 15 = (true,false,false) ∧
  f 14 14 14 14 14 = (true,true,true) := by decide

--@ 9943 9944 | 技术员年满18而学员16可，超过一年或1500小时后，延长、未满18、未满500小时任一例外；成年前超限者成年后30日申请另算 | 毕业或在读等其他要求已足，年限用整月避周年点，第三列限已满18者申请义务已逾期，未推实际许可
theorem traineeLimit :
  let f := fun (age months hours days : Nat) (extra before : Bool) =>
    (decide (18 ≤ age),decide (16 ≤ age) && (decide (months ≤ 12 ∧ hours ≤ 1500) ||
     extra || decide (age < 18 ∨ hours < 500)),before && decide (18 ≤ age ∧ 30 < days))
  f 17 13 1501 0 false true = (false,true,false) ∧
  f 18 14 499 31 false true = (true,true,true) ∧ f 18 14 500 30 false true = (true,false,false) ∧
  f 18 10 1501 4 true false = (true,true,false) := by decide

--@ 9945 9947 9948 | 四名辅助中一认证技术员与一实习生，认证失效改按普通技术员计，四人门失守而三人门保留；本人执照届满另禁执业 | 单药师，实习生0至2，普通技术员补齐人数，无重复身份，不碰不足三人的读法；两年生日到期后未续证者仅测本人执业
theorem staffing :
  let f := fun (cert interns : Nat) (valid : Bool) =>
    (decide (2 ≤ cert ∨ interns = 2 ∨ (1 ≤ cert ∧ 1 ≤ interns)),decide (1 ≤ cert+interns),valid)
  f 1 1 true = (true,true,true) ∧ f 0 1 true = (false,true,true) ∧
  f 0 2 true = (true,true,true) ∧ f 0 0 true = (false,false,true) ∧ f 1 0 false = (false,true,false) := by decide

--@ 9945 9947 | 四人中恰一认证转普通，四人配比从允许转不允许恰在转前合格类别人数合计恰二人 | 固定一位药师，四名持证辅助有一人必从认证降为普通，另有零至二名实习生，其他人类别不变
theorem staffingChange (cert interns : Nat) (one : 1 ≤ cert) (bound : interns ≤ 2) (cap : cert+interns ≤ 4) :
  let passes := fun (c : Nat) => 2 ≤ c ∨ interns = 2 ∨ (1 ≤ c ∧ 1 ≤ interns)
  ((passes cert ∧ ¬ passes (cert-1)) ↔ cert+interns = 2) ∧
  (passes (cert-1) → passes cert) ∧ cert ≤ 4 := by dsimp; omega

--@ 9972 9892 | 同一负责人辞任书报，十日与十四历日累积时后者时间门冗余；只判十四日多放恰第十一至十四日，店方另报不变 | 本州药房，无起算顺延争议，事件日零且十日亦作历日，均为本人有效书报到达及独立店报。不主张法律冲突
theorem leaving (person shop : Nat) :
  let dual := person ≤ 10 ∧ person ≤ 14 ∧ shop ≤ 14
  let simple := person ≤ 14 ∧ shop ≤ 14
  (dual ↔ person ≤ 10 ∧ shop ≤ 14) ∧
  ((simple ∧ ¬dual) ↔ 11 ≤ person ∧ person ≤ 14 ∧ shop ≤ 14) ∧
  ((∀ d, (d ≤ 10 ∧ d ≤ 14 ∧ shop ≤ 14) ↔ (d ≤ 14 ∧ shop ≤ 14)) ↔ 14 < shop) := by
    refine ⟨by omega,by omega,?_,?_⟩
    · intro h
      have k := h 11
      omega
    · intro h d
      omega

--@ 9972 | 预期缺席满三十日的临时负责人，计划内事先任命，突发则五日内；本人不能同时管理两个零售药房 | 任命人已注册，提前为假取当日起，末列仅核并任，其他职责另足
theorem absence :
  let f := fun (duration elapsed : Nat) (planned before second : Bool) =>
    (decide (30 ≤ duration),before || (!planned && decide (elapsed ≤ 5)),!second)
  f 30 5 true false false = (true,false,true) ∧ f 30 5 false false true = (true,true,false) ∧
  f 31 6 false false false = (true,false,true) ∧ f 29 0 true true false = (false,true,true) := by decide

--@ 9907 9909 | 药师按预定考试日年满18，非认可毕业生外国证书副本与官方通知并用；补发后寻回原件须还副本 | 实习品行与其他申请要求另足，后项独立测持证后事件
theorem exam :
  let f := fun (age : Nat) (approved degree copy confirmed duplicate recovered : Bool) =>
    (decide (18 ≤ age) && (if approved then degree else copy && confirmed),duplicate && recovered)
  f 18 false false true false false true = (false,false) ∧
  f 18 true true false false true true = (true,true) ∧ f 17 false false true true true false = (false,false) := by decide

--@ 9940 9941 | 特定批发商须州委员会、公共卫生部门和联邦三处登记，代理检查报告十五日内交副本，听证或协议另开停撤入口 | 固定受管批发业务且已有违规，未推必然处分
theorem wholesale :
  let f := fun (board health federal : Bool) (days : Nat) (hearing agree : Bool) =>
    (board && health && federal,decide (days ≤ 15),hearing || agree)
  f true true false 15 false true = (false,true,true) ∧ f true true true 16 false false = (true,false,false) ∧
  f false true true 8 true false = (false,true,true) := by decide

--@ 9951 9969 9970 9973 | 外州药房邮寄入州一般遵州执业法，9.21另明确排除；不得损及完整性且仍负检查费用与交件 | 固定本州许可的非居民或州内普通药房，均在州内市场营业，第一列为本项邮寄政策，第二列为9.21，第三列限9.24外州费用门
theorem mailed :
  let f := fun (foreign intact policy docs : Bool) => (intact && policy,!foreign,foreign,docs)
  f true true true false = (true,false,true,false) ∧ f true false true true = (false,false,true,true) ∧
  f false true false true = (false,true,false,true) := by decide

--@ 9952 9953 9963 | 出院床边配送须患者同意且自由选店，转方请求不收费且及时，广告误导另禁 | 合法可转处方，患者已请求，直接交本人，非特殊禁转，时效以不延误给定
theorem freedom :
  let f := fun (consent choice fee timely misleading : Bool) =>
    (consent && choice,!fee && timely,!misleading)
  f true false false true false = (false,true,true) ∧ f true true true true false = (true,false,true) ∧
  f false true false false true = (false,false,false) := by decide

--@ 9955 9966 9967 | 缺指定急救品时须转介最近可用地点，实际新疗程领取时须先审、咨询并给材料，受训代员可提咨询邀请却不能代行 | 非住院、非拒绝咨询，已提出请求，新开方领取或完全缺货二择，最后列受训技师仅代邀请，排其他指令
theorem counsel :
  let f := fun (stock nearest prior intern sheet trained : Bool) =>
    (!stock && nearest,stock && prior && intern && sheet,stock && trained)
  f false true false false false true = (true,false,false) ∧
  f true false true false true true = (false,false,true) ∧ f true false true true true true = (false,true,true) := by decide

--@ 9956 9957 9958 | 重复使用分装器须患者方请求且不能装入别店原发品，合规包装每种另需制度，紧急包只可供批准类别机构 | 同一药房三类服务各自独立，准备空间等要求已足，不涉及配制技术
theorem patientChoice :
  let f := fun (ask foreign policyOne policyTwo approved : Bool) =>
    (ask && !foreign,policyOne && policyTwo,approved)
  f true true true true true = (false,true,true) ∧ f true false true false true = (true,false,true) ∧
  f false false true true false = (false,true,false) := by decide

--@ 9959 9960 9961 | 自动领取须自由选择且运营全时可咨询，处理自动化和机构设备制度清单对保密的明列不同，机构须适格且有患者专单 | 仅比所列制度项目，其他法保密另在，不推9.11默示放行；三类适用前提各足
theorem privacy :
  let f := fun (choice always privacy facility order rest : Bool) =>
    (choice && always && privacy && rest,rest,privacy && facility && order && rest)
  f true true false true true true = (false,true,false) ∧ f false true true true true true = (false,true,true) ∧
  f true true true false true true = (true,true,false) ∧ f true false true true true false = (false,false,false) := by decide

--@ 9962 9964 9965 | 未交付后曾回库且可能涉召回，排除具体批次与有效医患关系各是独立条件，退货记录至少两年可取 | 固定其他专业判断及文书条件已足，非技术处置建议
theorem returned :
  let f := fun (excluded relationship authentic : Bool) (months : Nat) =>
    (excluded && relationship && authentic,decide (months < 24))
  f false true true 12 = (false,true) ∧ f true false true 23 = (false,true) ∧
  f true true true 25 = (true,false) ∧ f true true false 30 = (false,false) := by decide

--@ 9968 9971 9973 9974 | 药房常备可查执业法与温控偏离应对制度，检查无需前告；普通二十一日整改与退回七日再交各算 | 一并被查缺，两项均须列明负责人、措施与预期日，无特别期限，规定签字另足，退回因另项不合格
theorem correction :
  let f := fun (law policy listsBoth : Bool) (plan revised : Nat) =>
    (!law || !policy,listsBoth && decide (plan ≤ 21),decide (revised ≤ 7))
  f false true true 21 8 = (true,true,false) ∧ f true false false 19 7 = (true,false,true) ∧
  f false false true 22 5 = (true,false,true) := by decide

--@ 9709 9710 9712 9713 | 曾持医师证者亦入程序，指控后听证依801规则，代理出庭视作接受送达，非多缺额四人同意及每类罚款至一万 | 已发指控且举办听证，第一列仅程序与代理送达，听证官非成员，罚款只测单类美元上限
theorem physicians :
  let f := fun (prior standard counsel : Bool) (votes amount : Nat) =>
    (prior && standard && counsel,decide (4 ≤ votes),decide (amount ≤ 10000))
  f true true false 4 10000 = (false,true,true) ∧ f true true true 3 10001 = (true,false,false) ∧
  f true false true 5 9000 = (false,true,true) := by decide

--@ 9743 9745 9746 9747 | 原针灸持照人匿名投诉可查不必查，指控后听证另依801，多缺额情形以多数替四票 | 现在或曾持照，委员会已办公开指控程序时才取后两项，假设两缺且在席五人按在席过半，听证官非成员
theorem anonymous :
  let f := fun (former investigate standard vacancies : Bool) (votes : Nat) =>
    (former && investigate,standard,decide ((if vacancies then 3 else 4) ≤ votes))
  f true true true true 3 = (true,true,true) ∧ f true true true false 3 = (true,true,false) ∧
  f true false false false 2 = (false,false,false) := by decide

--@ 9716 9717 9718 9719 | 海外医学校全证须等同学历且须申请费，个人支票在五元两表述交叠，续证日前提交且停牌期不可续 | 学历等同由机关认定，其他条件满足；金额为抽象其他应付费用美分，无另令。续期另有学分或豁免并完成材料
theorem checks :
  let f := fun (education fee : Bool) (amount : Nat) (before suspended : Bool) =>
    (education && fee,decide (amount ≤ 500 ∧ 500 ≤ amount),before && !suspended)
  f true false 500 true false = (false,true,true) ∧ f true true 501 false false = (true,false,false) ∧
  f false true 499 true true = (false,false,false) := by decide

--@ 9730 9731 9732 9734 | 评估计划每年至少更新并改时提交，可分委员会但各至少一治理成员；保密须本章制作且与评审相关 | 两个委员会，记录限本章制作且涉及评审时已标识，其他法律限制另存，保密不排纪律单元依法使用已标识资料，纪律单元按委员会定义纳入
theorem reviewFiles :
  let f := fun (annual submitted left right generated related : Bool) =>
    (annual && submitted,left && right,generated && related)
  f false true true true true true = (false,true,true) ∧ f true true true false true false = (true,false,false) ∧
  f true false false true false true = (false,false,false) := by decide

--@ 9735 9737 9739 | 双方章程均须列问题行为报告，受损提供者辅导可委外监看，不能替代5F报告程序及年度书面提示 | 正常机构非特例，内部和报告均代表两套章程，外部须安排且跟踪。固定有受聘医务人员
theorem bylaws :
  let f := fun (hospital staff inside arrange monitor duty annual : Bool) =>
    (hospital && staff,inside || (arrange && monitor),duty && annual)
  f true true false true true false true = (true,true,false) ∧
  f true false false true false true true = (false,false,true) ∧
  f false true true false false true false = (false,true,false) := by decide

--@ 9738 9739 | 患者权利通常可入院后二十四小时内书告，本HMO会员进其控制机构须入会及入院双告，文书协助不替医师告知；歪曲篡改另禁 | 适格机构，固定非事先收到，入院当日按小时且0为当时，另有应知情同意治疗，内容理解及记录其他条件已足
theorem membership :
  let f := fun (member controlled enrolled : Bool) (lag : Nat) (physician distortion : Bool) =>
    (if member && controlled then enrolled && decide (lag = 0) else decide (lag ≤ 24),physician && !distortion)
  f true true false 0 true false = (false,true) ∧ f true true true 1 true false = (false,true) ∧
  f true false false 24 false false = (true,false) ∧ f true true true 0 true true = (true,false) := by decide

--@ 9736 9740 | 雇员制HMO仍须依3.08季报，三类指定事件不看通常预期，其余严重后果另要通常不可预期 | 指定前三类已核事实，第四类非前三且死亡或法定损害，未推过错，首报列姓名非必需
theorem incidents (specific severe expected : Bool) :
  let required := specific = true ∨ (severe = true ∧ expected = false)
  let narrow := (specific = true ∨ severe = true) ∧ expected = false
  ((required ∧ ¬narrow) ↔ specific = true ∧ expected = true) ∧ (narrow → required) := by
    cases specific <;> cases severe <;> cases expected <;> decide

--@ 9741 9742 | 同一医师任护理院医务主任与另在诊所任职，两机构审查不互替。前者须任前问询及至少每两年，后者主医院按后到日起三十日书复 | Ⅰ级院及51条诊所，麻州主医院任职资质明确，书复在上岗前取得，时间均为正日数，申请时已知90日内审毕
theorem hospitalReply :
  let f := fun (first : Bool) (months requested decided replied : Nat) =>
    (first && decide (months ≤ 24),decide (replied ≤ max requested decided + 30))
  f true 25 10 30 60 = (false,true) ∧ f true 24 30 10 61 = (true,false) ∧
  f false 22 10 21 48 = (false,true) := by decide

--@ 9750 9751 9752 | 针灸学校入学在2009年六月三十日后需至少一门科学课带实验，认可课程和实习均要，品行人须非亲属且熟知三年 | 其他学历足，排特殊豁免，不把偏好本州针灸师当必须
theorem preparation :
  let f := fun (entry : Nat) (lab study internship kin : Bool) (years : Nat) =>
    (decide (entry ≤ 20090630) || lab,study && internship,!kin && decide (3 ≤ years))
  f 20090630 false true false false 3 = (true,false,true) ∧
  f 20090701 false true true true 5 = (false,true,false) ∧ f 20100101 true true true false 2 = (true,true,false) := by decide

--@ 9753 9754 9757 | 处理后撤回没收两费与不准应考退考试费对照，首个次次年生日落入十五个月则再延一年；草本学分不达标未必挡普通续 | 撤回或不准二选一，另测获证者完整学分30及常规条件均足，草本不足部分仍可计常规，排十五个月正端点
theorem birthdayShift :
  let f := fun (withdrew : Bool) (months herb : Nat) =>
    (!withdrew,if months ≤ 15 then 3 else 2,decide (10 ≤ herb))
  f true 14 9 = (false,3,false) ∧ f false 16 10 = (true,2,true) ∧ f false 20 8 = (true,2,false) := by decide

--@ 9756 9745 | 保证疗效本身使广告不合公共利益，无法举证的优越主张另挡，任一可入投诉而匿名调查仍酌情 | 其他广告条件已足，指控持照人，末列为匿名调查实际选择，无处分推断
theorem publicity :
  let f := fun (guarantee superiority proof elect : Bool) =>
    (guarantee || (superiority && !proof),elect)
  f true true true false = (true,false) ∧ f false true false true = (true,true) ∧
  f false true true false = (false,false) := by decide

--@ 10218 10220 10221 10224 | 独立临床社工可自主执业，LSW督导LSWA可行却不能仅持该证督导LSW，四人上限与每35小时一小时并用 | 领导者或为独立临床或为LSW且无高级资格。受雇者做获准非临床服务，助理限收集需求，兼职折算且每月最低满足
theorem team :
  let f := fun (independent : Bool) (size hours supervision : Nat) =>
    let times := decide (size ≤ 4 ∧ hours ≤ 35*supervision)
    (independent,times && independent,times)
  f false 4 35 1 = (false,false,true) ∧ f true 5 35 1 = (true,false,false) ∧
  f true 4 36 1 = (true,false,false) ∧ f true 3 70 2 = (true,true,true) := by decide

--@ 10222 10225 10226 10236 | 超出能力而知情履行与未尽审慎均足，疾病致失能时仅要约也禁，违反即有处分依据却未必已受罚 | 已知或应知合并，限执照社工，第一列为已做而失当，第二列为失能要约或实施，第三列限两项构成的违规
theorem competence :
  let f := fun (act offer below known illness : Bool) =>
    let negligent := act && (below || known)
    let impaired := illness && (act || offer)
    (negligent,impaired,negligent || impaired)
  f true false false true false = (true,false,true) ∧ f false true true true true = (false,true,true) ∧
  f true false true false true = (true,true,true) ∧ f false false false true true = (false,false,false) := by decide

--@ 10227 10228 | 对曾服务者的性关系企图与一般社交门不同，现有或潜在客户已知第三人亦进后者风险评估 | 独立事件，现有或潜在者合并，曾咨询者为此前客户，普通关系只判本条列举的剥削或可识别伤害风险
theorem contact :
  let f := fun (current former known risk : Bool) =>
    (current || former,(current || known) && risk)
  f false true false true = (true,false) ∧ f false false true true = (false,true) ∧
  f true false false false = (true,false) ∧ f true false false true = (true,true) := by decide

--@ 10229 10233 10312 | 同一团队社工协助歧视性服务亦禁，听力师研究歧视直接入职业规则，社工研究另查同意保密等法律 | 固定因残障，研究未必同时是专业服务，社工研究列仅就20.12明确的外部义务，其余反歧视法另在
theorem discriminating :
  let f := fun (direct aid research consentBreach : Bool) =>
    (direct || aid,direct || research,consentBreach)
  f false true false false = (true,false,false) ∧ f false false true false = (false,true,false) ∧
  f true false true true = (true,true,true) ∧ f false false false true = (false,false,true) := by decide

--@ 10230 10237 10239 10242 10258 10259 | 州县市职员仅以公职服务且无另法要求可免照，仍受客户会谈保密，首次末应告知或专业理由记录延迟 | 假设无其他豁免，专门公职或持照人，延迟最终已告且收悉亦记录。第一列为执照门，第二列只判本章明纳，第三列限告知门
theorem confidentiality :
  let f := fun (license government other immediate reason recorded : Bool) =>
    let exempt := government && !other
    (license || exempt,license || exempt,immediate || (reason && recorded))
  f false true false false true false = (true,true,false) ∧ f false true true true false false = (false,false,true) ∧
  f true false true false true true = (true,true,true) := by decide

--@ 10230 10231 10240 10241 | 同一诊疗信息，无书面许可时为延续服务向同事最小披露不及诉讼作证；客户本人阅档不可无由拒绝 | 事先说明、无异议、接收人合格负保密与连续性责任、披露必要。另无135B等授权，法院命令为独立输入，阅档无其他例外
theorem clients :
  let f := fun (advance objects minimal court refuse : Bool) =>
    (advance && !objects && minimal,court,refuse)
  f true false true false true = (true,false,true) ∧ f true true true true false = (false,true,false) ∧
  f false false true false false = (false,false,false) ∧ f true false false true true = (false,true,true) := by decide

--@ 10232 10234 10235 | 广告外加费须不能合理按原价、已告及事先知情书允。应要求告知保险耗尽，私人牟利需知情书允但合法追索服务费另排 | 索取者为客户，书允为对应行为的独立许可，追索限135A(d)授权范围，未推其他披露合法
theorem fees :
  let f := fun (unforeseen told signed asked privateConsent debt : Bool) =>
    (unforeseen && told && signed,asked,privateConsent || debt)
  f true true false true false true = (false,true,true) ∧
  f false true true false false false = (false,false,false) ∧ f true true true true false false = (true,true,false) := by decide

--@ 10243 10244 | 匿名书诉可酌查与任何投诉应查在匿名案交会，两读差集恰匿名且未选择查者；初判有据另须索书面回应 | 投诉实质均适格，分别按匿名特别规则优先与一般全称，未把两者当并存矛盾，末项将索请条件限已调查且初判有据，未强制被诉人一定答复
theorem grievances (anon elected merit : Bool) :
  let handled := anon = false ∨ elected = true
  ((True ∧ ¬handled) ↔ anon = true ∧ elected = false) ∧
    ((handled ∧ merit = true) ↔ merit = true ∧ (anon = true → elected = true)) := by
    cases anon <;> cases elected <;> cases merit <;> decide

--@ 10249 10250 10251 | 社工教育课程内容门不能替代批准，拒绝后书面求复核可补相关材料。已修课程证明含本期留两期 | 固定有效课程及另一申请均为社工实践相关，前两列测第二门的获准或拒绝后书面请求权
theorem courseReview :
  let f := fun (content denied written : Bool) (period : Nat) =>
    (content && !denied,denied && written,decide (period < 2))
  f true true true 1 = (false,true,true) ∧ f true true false 0 = (false,false,true) ∧
  f true false false 2 = (true,false,false) := by decide

--@ 10254 10261 10262 10263 | 认证社工硕博、普通社工认可社工学士、助理相关专科或六十学分为不同学历门 | 此处毕业层级独立输入，限定本州认可院校及各自专业认证，不采用其他学历经验或国外路径，学分同属服务专业
theorem education :
  let f := fun (accredited grad bsw associate : Bool) (credits : Nat) =>
    (accredited && grad,accredited && bsw,accredited && (associate || decide (60 ≤ credits)))
  f true true false false 60 = (true,false,true) ∧ f true false true false 59 = (false,true,false) ∧
  f true false false true 54 = (false,false,true) ∧ f false true true true 64 = (false,false,false) := by decide

--@ 10264 10267 10268 | 外州互认既查学历经验又查业务范围，申请重大变动须报与法定受保护服务引诉本身不得拒照可并存 | ASWB成员，其他互认材料满足，假设发生投诉确属重要变更，受保护定义与本州合法且专业条件齐，全不代表获准
theorem changes :
  let f := fun (requirements scope changed assistance lawful standard : Bool) =>
    (requirements && scope,changed,assistance && lawful && standard)
  f true false true true true true = (false,true,true) ∧ f true true true true false true = (true,true,false) ∧
  f false true true true true true = (false,true,true) := by decide

--@ 10265 10266 | 闰日生社工原证至少24月而后到三月一日，2024年2月28日核发到2026年3月1日仍可普通续，次日改走恢复 | 生于闰年二月二十九日，续件与费另足，仅给同一到期日前后，未裁恢复实质条件
theorem leap :
  let f := fun (date : Nat) => (decide (date ≤ 20260301),decide (20260301 < date ∧ date < 20270301))
  f 20260228 = (true,false) ∧ f 20260301 = (true,false) ∧
  f 20260302 = (false,true) ∧ f 20270303 = (false,false) := by decide

--@ 10305 10311 10312 | 听力助理头衔须反映权限，督导下可辅助筛查不能作解释；未授权透露身份资料另违伦理 | 有效助理证，排其他授权与法定披露，所涉资料可识别
theorem screening :
  let f := fun (scope supervised interpret disclose : Bool) =>
    (scope,supervised && !interpret,!disclose)
  f true true true false = (true,false,true) ∧ f false true false true = (false,true,false) ∧
  f true false false true = (true,false,false) := by decide

--@ 10306 10308 10309 | 听力与言语执照申请伪证，纪律事由与正式听证后多数可责分层 | 固定委员会已认需裁判程序，听证含30A与801规则，无其他违规，票数按有表决权人数过半且决定认定
theorem panel :
  let f := fun (fraud hearing : Bool) (yes votes : Nat) =>
    (fraud,fraud && hearing && decide (votes < 2*yes))
  f true true 3 6 = (true,false) ∧ f true true 4 6 = (true,true) ∧
  f true false 5 6 = (true,false) ∧ f false true 5 6 = (false,false) := by decide

--@ 10313 10314 10316 10319 | 双专业各填领照表各全费，互认仍须有效外照与品行书证且报既往处分 | 只比一人双申请，所需其他材料与适用考试已足，费数按完整申请及执照费组合，已被合理要求品行文件
theorem dualLicenses :
  let f := fun (forms fees : Nat) (current proof disclosed : Bool) =>
    (decide (2 ≤ forms ∧ 2 ≤ fees),current && proof && disclosed)
  f 1 2 true true true = (false,true) ∧ f 2 1 false true true = (false,false) ∧
  f 2 2 true false true = (true,false) ∧ f 2 2 true true false = (true,false) := by decide

--@ 10317 10318 10323 | 听力专业两年生日届期，逾期到表费另加费，教育核验可及最近前两轮 | 表费同收，固定生日本月第15日，前期序号从1起，另须续期教育声明
theorem receipt :
  let f := fun (day cycle : Nat) (attested : Bool) =>
    (decide (15 < day),decide (cycle ≤ 2),attested)
  f 15 2 false = (false,true,false) ∧ f 16 3 true = (true,false,true) ∧ f 10 1 true = (false,true,true) := by decide

--@ 10406 10407 10436 | 助听服务有限组织断保立即停业，五工作日内另报，及时报告不解除停业，注册高管可被索证与受处分 | 固定LLC、仍断保，已要求证明，未及时通报的持照高管有处分风险，不裁罚
theorem interruption :
  let f := fun (businessDays : Nat) (active proof : Bool) =>
    (active,decide (5 < businessDays),!proof)
  f 2 true false = (true,false,true) ∧ f 5 false true = (false,false,false) ∧
  f 6 false true = (false,true,false) := by decide

--@ 10409 10412 10413 | 奇年四月一日届期前须送续件，若逾期费以届满日为应到日，当天交有不满足事前而未晚于当天的窄差，期间新申不折费 | 固定2026年十月发证，表费同日送到，无顺延；只比迟收费字面与固定正额费用对半收费时之差，不认定实际收费日
theorem hearingDate (day cost : Nat) :
  let timely := day < 20270401
  let late := 20270401 < day
  ((¬ timely ∧ ¬ late) ↔ day = 20270401) ∧
    (0 < cost → cost / 2 < cost) := by dsimp; omega

--@ 10411 10414 10415 10433 | 姓名住址变更向官方电邮三十日，漏合法收址有缺席判决风险，重复新申请各收费且证费申请费不退 | 同一注册者另提全新申请两次，单位费用统一，无特殊退款权及特别延限
theorem cost :
  let f := fun (changed : Nat) (process : Bool) (fee licenseFee : Nat) =>
    (decide (changed ≤ 30),!process,2*fee+licenseFee)
  f 30 true 20 100 = (true,false,140) ∧ f 31 false 10 120 = (false,true,140) ∧
  f 24 false 15 70 = (true,true,100) := by decide

--@ 10416 10418 10420 | 十八岁申请者须书面承诺，指定导师非雇主须同雇主，且不能同时带第二人。自学已过而州考失利下次可免重修 | 资格学历、导师签字均足，未替代课程，第二列限指定自学，末列为已通过自学后州考失败
theorem certified :
  let f := fun (age : Nat) (pledge owner coworker busy course failed : Bool) =>
    (decide (18 ≤ age) && pledge && (owner || coworker) && !busy,course,course && failed)
  f 18 true false true true true true = (false,true,true) ∧
  f 17 true true false false false false = (false,false,false) ∧
  f 18 true false true false true false = (true,true,false) := by decide

--@ 10419 10420 10421 10439 | 学徒全职初三十日在场督导、前六十日家访陪同分开。仅家访还须客户要求、说明限制且约时 | 第一天同为初聘与学徒起点，居家验配，助手陪同为指定合资格者，前两列为义务及陪同合规，末列只测客户程序，另持续督导
theorem visits :
  let f := fun (day : Nat) (accompanied ask disclose schedule : Bool) =>
    (decide (day ≤ 30),decide (60 < day) || accompanied,ask && disclose && schedule)
  f 30 true true true true = (true,true,true) ∧ f 31 false true true true = (false,false,true) ∧
  f 60 false true false true = (false,false,false) ∧ f 61 false true true false = (false,true,false) := by decide

--@ 10423 10424 10425 10426 | 教育内容超过基础仍须续申签证，困难豁免首期后连续可再申请两期，收复议决定起二十一日书诉不自动获准继续执业 | 指原决定收件，首次豁免已届满，续免理由仍足，第四列仅测已请求且委员会实际同意的上诉期执业
theorem deferred :
  let f := fun (advanced signed : Bool) (additional day : Nat) (granted : Bool) =>
    (advanced && signed,decide (additional ≤ 2),decide (day ≤ 21),decide (day ≤ 21) && granted)
  f true false 2 21 false = (false,true,true,false) ∧ f true true 3 20 true = (true,false,true,true) ∧
  f false true 1 22 false = (false,true,false,false) := by decide

--@ 10430 10431 | 三十日试用可直接交还，或及时认证邮寄取消并寄后十日内退货，误将实物一律卡在试用期会漏掉的精确集合 | 州内合法购买，售单已载试用与退款保证，收货日零，未维修、无损坏，书面在退货前或当天寄，无其他救济论断
theorem returnWindow (letter goods : Nat) (order : letter ≤ goods) :
  let direct := goods ≤ 30
  let notice := letter ≤ 30 ∧ goods ≤ letter + 10
  (((direct ∨ notice) ∧ ¬ direct) ↔ letter ≤ 30 ∧ 31 ≤ goods ∧ goods ≤ letter + 10) ∧
    ((direct ∨ notice) → goods ≤ 40) ∧
    (notice → goods-letter ≤ 10) := by dsimp; omega

--@ 10430 | 维修离手每满24小时暂停一日，三整日后及时取回，原第三十一日可直接退，第34日不满足；列明可留服务费上限二成 | 离手期在首周后、可取当天取回，单计合格验配费用且有书面解释，不含额外保修和损坏，未界定有争议的第四日起算
theorem repair :
  let f := fun (delay days price fee : Nat) =>
    (decide (delay ≤ 30 + days),min fee (price / 5))
  f 31 3 1000 230 = (true,200) ∧ f 34 3 1000 160 = (false,160) ∧
  f 31 0 1200 350 = (false,240) := by decide

--@ 10428 10431 10432 10434 10435 | 邮送不免前条条件，完整票据与永久标签都载序号，服务与年度校验证明有独立留档要求 | 州内持照者已测试且售出，四年内可索，其他保固与标签项目齐备，6.03合规外部给定，仅证四个独立条件
theorem receipts :
  let f := fun (postal bill mark calibration : Bool) (years : Nat) =>
    (postal,bill && mark,calibration,decide (years < 4))
  f false true true false 3 = (false,true,false,true) ∧ f true false true true 3 = (true,false,true,true) ∧
  f true true false true 5 = (true,false,true,false) := by decide

--@ 10438 10440 10441 10442 | 具名投诉表可由代理签，初判有据后回复请求可酌发但发出书函后必须回应，资料要求限相关且获授权 | 缺签只测表格，不排匿名调查；已接受必要调查，答复须书面及时涵盖实质
theorem response :
  let f := fun (signed proxy merit asked relevant authorized : Bool) =>
    (signed || proxy,merit && asked,asked && relevant && authorized)
  f false true true false true false = (true,false,false) ∧
  f true false true true true false = (true,true,false) ∧ f false false true true true true = (false,true,true) := by decide

--@ 10441 10444 | 现时不足证不等于将来也不足，未主张可罚事项或无理各有独立结案路；仅凭当下不足证过早结案的精确差集 | 正在调查适格书诉，只核两条所列结案事由，不推必须结案
theorem disposition (merit now later actionable : Bool) :
  let actual := merit = false ∨ (now = false ∧ later = false) ∨ actionable = false
  let early := merit = false ∨ now = false ∨ actionable = false
  (actual → early) ∧ ((early ∧ ¬actual) ↔
    merit = true ∧ now = false ∧ later = true ∧ actionable = true) := by
  cases merit <;> cases now <;> cases later <;> cases actionable <;> decide

--@ 10183 10184 10185 10189 | 非专科国际毕业者一般途径需核准证明，互认资格另足者可不持该证明并按原领证时及格线，考试每年至少一次 | 非AVMA校，互认以持外州证并获等效认证为输入，排专科豁免。假设州法考试及面试等通过，70与75均为假设分数，末列仅测年度供考
theorem credentialsAbroad :
  let f := fun (reciprocal certificate : Bool) (score sessions : Nat) =>
    ((reciprocal || certificate) && decide ((if reciprocal then 70 else 75) ≤ score),decide (1 ≤ sessions))
  f true false 70 1 = (true,true) ∧ f false true 70 2 = (false,true) ∧
  f false false 80 1 = (false,true) ∧ f false true 75 0 = (true,false) := by decide

--@ 10186 10188 10194 | 过期或非活跃仍执业有受罚风险，展示确不可行的在业者须随持有效证卡，自称专科另需专科资格 | 均仍在业且发布专科广告，三列分测处罚风险事由、证卡及自称资格，无其他广告瑕疵
theorem veterinaryCard :
  let f := fun (expired inactive card specialist : Bool) =>
    (expired || inactive,!expired && !inactive && card,specialist)
  f false true true true = (true,false,true) ∧ f true false true false = (true,false,false) ∧
  f false false false true = (false,false,true) ∧ f false false true false = (false,true,false) := by decide

--@ 10190 10196 | 宣告紧急时外州兽医与慈善或政府关联且仅救急可免临证，仍须治疗前获同意。普通临证另验督导四年及良好状态 | 固定承认的外辖区有效牌、紧急声明有效。第二列只测紧急例外加同意，第三列另测普通六个月证有效期内，诊查等另足，待调查者由委员会个案判
theorem disasterWork :
  let f := fun (linked solely consent : Bool) (years : Nat) (standing : Bool) =>
    (linked && solely,linked && solely && consent,decide (4 ≤ years) && standing && consent)
  f true true false 5 true = (true,false,false) ∧ f true false true 4 true = (false,false,true) ∧
  f true true true 3 true = (true,true,false) ∧ f false true true 4 false = (false,false,false) := by decide

--@ 10200 10201 10202 | 政府所开兽医课程须增进能力才视为核准，同时须存时间地点等凭据，不能完成因法定困难书请才可酌免或延 | 第一列视为核准，第二列兼凭据，第三列以独立未达学时事由与书请判断，未假定已经批准
theorem learning :
  let f := fun (improves whenWhere hardship written : Bool) =>
    (improves,improves && whenWhere,hardship && written)
  f true false false true = (true,false,false) ∧ f false true true true = (false,false,true) ∧
  f true true true false = (true,true,false) := by decide

--@ 10205 10207 10208 | 考前至少45日申请，年考至少两次，市政二级百分之66及格而三级65，及格后已上岗但资历不足获受训资格，任主管另需核准 | 固定百分制整题、已宣誓且实际参加，前两列为两项独立程序门，后两列是受训及用此证任主管之许可，未判充分发证
theorem operatorExam :
  let f := fun (lead count correct : Nat) (third inexperienced approval : Bool) =>
    let trainee := decide ((if third then 65 else 66) ≤ correct) && inexperienced
    (decide (45 ≤ lead),decide (2 ≤ count),trainee,trainee && approval)
  f 45 2 65 false true true = (true,true,false,false) ∧
  f 45 2 65 true true false = (true,true,true,false) ∧
  f 44 1 66 false true true = (false,false,true,true) ∧
  f 47 3 75 true false true = (true,true,false,false) := by decide

--@ 10207 | 查卷请求自成绩通知三十日内，正式异议材料自查卷后三十日内，两者均过关且查卷时书明意图才满足这组门；合计六十日内不充分 | 固定查卷与请求同日，限特定题目，书面与收件均无争议。只比较期限和意图，举证充分性另核
theorem testChallenge (request papers : Nat) (intent : Bool) :
  let both := request ≤ 30 ∧ papers ≤ 30 ∧ intent = true
  (both → request + papers ≤ 60) ∧
  ((request + papers ≤ 60 ∧ ¬both) ↔
   request + papers ≤ 60 ∧ (30 < request ∨ 30 < papers ∨ intent = false)) ∧
  (29+31 ≤ 60 ∧ ¬(31 ≤ 30)) := by
  cases intent <;> simp <;> omega

--@ 10205 10210 | 主管应急资格须书面陈明必要并宣誓、获区域同意与多数票，运维合同公司员工或经理不得获授，最长六月不得续 | 限特定设施、通常无该资格且有正当理由的主管申请，无其他路径，只判可授门，不推当然获得
theorem temporaryChief :
  let f := fun (file regional majority firm renewal : Bool) (months : Nat) =>
    file && regional && majority && !firm && !renewal && decide (months ≤ 6)
  f true true true false false 6 = true ∧ f false true true false false 6 = false ∧
  f true true true true false 6 = false ∧ f true false true false false 5 = false ∧
  f true true true false true 1 = false ∧ f true true true false false 7 = false := by decide

--@ 10209 10213 10214 10215 | 七级体系中四级市政厂副主管可低一级，五级厂则不行。主管均同级，资历虚报证无效 | 正式证已按级别及类别发给且其余有效要件齐，排应急等特例。低级指同类低一级或由五级转4M，只比较同级及低一级
theorem deputy :
  let f := fun (grade : Nat) (lower accurate : Bool) =>
    let issued := decide (1 ≤ grade ∧ grade ≤ 7) && accurate
    (issued && !lower,issued && (!lower || decide (grade ≤ 4)))
  f 4 true true = (false,true) ∧ f 5 true true = (false,false) ∧
  f 5 false true = (true,true) ∧ f 4 false false = (false,false) := by decide

--@ 10211 10212 | 活跃者前历年升级考试及格折满十小时，仍欠续费可撤证，未撤前违规事由与撤后书面考试复任分开 | 固定有此续证义务的活跃者，无其他撤证事由。第二项只判已经被撤后的笔试门，非必撤
theorem upgrade :
  let f := fun (hours : Nat) (passed paid revoked retest : Bool) =>
    ((!passed && decide (hours < 10)) || !paid,!revoked || retest)
  f 9 true true false false = (false,true) ∧ f 10 false false true false = (true,false) ∧
  f 9 false true true true = (true,true) ∧ f 10 false true false false = (false,true) := by decide

--@ 10206 10216 | 闭环系统免持证要求，非豁免无证负责人分支按每日2500算民事罚款上界，豁免不排另有明知虚报 | 一次持续违法，只核法院民事罚上界，不与刑罚或行政处罚叠加。虚报限另有2.03必需申请，自成一项另判
theorem civilLimit :
  let f := fun (closed credential falseStatement : Bool) (days : Nat) =>
    (if !closed && !credential then 2500*days else 0,falseStatement)
  f true false true 4 = (0,true) ∧ f false false false 3 = (7500,false) ∧
  f false true true 1 = (0,true) := by decide


--@ 9322 9327 9334 | 私立职业学校法定九类免牌与第十类书面有效豁免分别免许可，未免且无牌不得收款，另有机构明确要求时只解除该项禁令 | 只比较许可要求与15.01(2)收款禁令。第十类条件皆足、未撤回，外部要求不免整体牌照
theorem schoolExemption :
  let f := fun (category grant written licensed ordered : Bool) =>
    let need := !category && !(grant && written)
    (need,need && !licensed && !ordered)
  f false true false false false = (true,true) ∧ f false true true false false = (false,false) ∧
  f true false false false false = (false,false) ∧ f false false false false true = (true,false) := by decide

--@ 9323 9324 9326 | 续校牌提前60日及材料充分才保留待决效力，欠财力认证或担保即不满足本续申请路径，提高担保另限三十日内补足 | 限已到原届期且未作终局决定，普通二年无撤销或替代证明，材料随申请同时到，另取提高担保事件，非担保取消
theorem pendingSchool :
  let f := fun (lead delay : Nat) (proof security : Bool) =>
    (decide (60 ≤ lead) && proof && security,decide (delay ≤ 30))
  f 60 31 true true = (true,false) ∧ f 59 30 true true = (false,true) ∧
  f 61 20 false true = (false,true) ∧ f 70 35 true false = (false,false) := by decide

--@ 9323 9328 9329 9333 | 续照时原批准到期，教室与教学设备均需现批准，核定地址与建筑消防两份报告另为开课门 | 限续后同址无例外替代，输入为续后新批准，地址列对比是否列证，原批准一律已在续照时失效，实质安全另足
theorem facilities :
  let f := fun (room equipment place building fire : Bool) =>
    (room && equipment,place && building && fire,room && equipment && place && building && fire)
  f true false true true true = (false,true,false) ∧ f true true true false true = (true,false,false) ∧
  f true true false true true = (true,false,false) ∧ f true true true true true = (true,true,true) := by decide

--@ 9331 9332 | 突发代课未批准者受十五校日与单课两成双限，不能代替普通职员事先尽调与获批 | 仅一课程单次突发，每校日一次，三个月内无其他代课、通知记录齐、无特别许可或禁止。普通职员另审
theorem substitute :
  let f := fun (days total : Nat) (vetted approved : Bool) =>
    (decide (days ≤ 15 ∧ days*5 ≤ total),vetted && approved)
  f 15 75 true false = (true,false) ∧ f 15 74 true true = (false,true) ∧
  f 16 100 false true = (false,false) ∧ f 11 55 true true = (true,true) := by decide

--@ 9334 9335 9339 | 网站有牌照查询链接仍不得自称学院或暗示主管机关背书，颁发文凭须另送样与取得条件 | 已持牌校有单独网站，仅颁发一种文凭，无联属或别的误导
theorem schoolMarketing :
  let f := fun (link college endorsed sample requirements : Bool) =>
    (link,!college && !endorsed,sample && requirements)
  f true true false true false = (true,false,false) ∧ f true false true true true = (true,false,true) ∧
  f false false false false true = (false,true,false) ∧ f true false false true true = (true,true,true) := by decide

--@ 9337 9338 | 超两千须加财教披露，2017年4月1日之后项目第五校日完成前与百分之五完成前须同时满足才在额外退学机会窗，资助未决入读后部分遭拒另须书面给退出机会 | 仅需批准且总时超过80小时的项目，金额美元整，比例按同长课时，场景签约和开课同日。后两列均排既有法权利与退款额
theorem beforeFive :
  let f := fun (date cost days used hours : Nat) (aidDenied : Bool) =>
    (decide (2000 < cost),decide (20170401 < date ∧ days < 5 ∧ 20*used < hours),
      decide (20170401 < date) && aidDenied)
  f 20170401 2000 3 4 100 true = (false,false,false) ∧ f 20170402 2001 3 5 100 true = (true,false,true) ∧
  f 20170402 1999 5 5 120 false = (false,false,false) ∧ f 20260901 2000 4 4 100 false = (false,true,false) := by decide

--@ 9337 | 无正式退出者自最早期末起三十日内确认生效日、确认后四十五日内给清算与应退，两段合规必在七十五日内，反向遗漏段限 | 限停止到课而未按程序退出，期末后才作确认。生效日本身另按最后活动等基准，非按确认日；排正常退出
theorem noShow (decided paid : Nat) (order : decided ≤ paid) :
  let staged := decided ≤ 30 ∧ paid ≤ decided + 45
  (staged → paid ≤ 75) ∧
  ((paid ≤ 75 ∧ ¬ staged) ↔ (paid ≤ 75 ∧ 30 < decided) ∨
    (paid ≤ 75 ∧ decided < paid-45)) ∧
    (paid = 75 → (staged ↔ decided = 30)) := by dsimp; omega

--@ 9340 9342 | 学生书诉十日内书复，违此可为处分事由。若实际处分，除非明确豁免适及同主体其他牌，事先书告另检 | 无其他事由，第二列仅在被处分样本测其他牌效力，末列在处分时测事先通知。假定事实既定且其余听证等法定程序另足
theorem schoolComplaint :
  let f := fun (d : Nat) (writing sanctioned exception notified : Bool) =>
    (decide (10 < d) || !writing,sanctioned && !exception,!sanctioned || notified)
  f 10 true false false false = (false,false,true) ∧ f 11 true true false true = (true,true,true) ∧
  f 6 false true true false = (true,false,false) ∧ f 14 false false false false = (true,false,true) := by decide

--@ 9345 9346 9347 9348 | 命题服务方可兼承考务，仍需独立考务合同、法定查账条款与州法管辖，考生直付给服务方或州且费不退 | 固定兼任方确具独立服务资格。付款另用两个允许收款类，排拆分费用，末位指退费发生
theorem examVendor :
  let f := fun (contract access stateLaw vendor state refund : Bool) =>
    (contract && access && stateLaw,(vendor || state) && !refund)
  f true true true false true false = (true,true) ∧ f false true true true false false = (false,true) ∧
  f true false true false false false = (false,false) ∧ f true true false true false true = (false,false) := by decide


private def traineeLocations : List (Bool × Bool × Bool × Bool) :=
  [false,true].flatMap fun a =>
    [false,true].flatMap fun b =>
      [false,true].flatMap fun c =>
        [false,true].map fun d => (a,b,c,d)

private def allowed (localCap a b c d : Bool) : Bool :=
  let s := a.toNat + b.toNat + c.toNat + d.toNat
  if localCap then decide (s = 2) else decide (1 ≤ s ∧ s ≤ 3)

private def family (mode : Bool) :=
  traineeLocations.filter fun (a,b,c,d) => allowed mode a b c d

--@ 9512 | 四位具名学徒两址均非空，总数模型十四解，分址六解，误放八解。任意两位的四种排法都能补全，前三位恰失全同址两种 | 两址各一名持照督导，按每人上限二。固定前两与前三，由加法置换对称性可重命名。仅是计数与投影，非实际录用或概率
theorem projections :
  (family false).length = 14 ∧ (family true).length = 6 ∧
  ((family false).filter fun (a,b,c,d) => !allowed true a b c d).length = 8 ∧
  (∀ m a b : Bool, ∃ c d : Bool, allowed m a b c d = true) ∧
  (∀ a b c : Bool, (∃ d : Bool, allowed false a b c d = true) ∧
     ((∃ d : Bool, allowed true a b c d = true) ↔ ¬ (a = b ∧ b = c))) := by
    decide
end MA.Standards66.Standards
#print axioms MA.Standards66.Standards.credentials
#print axioms MA.Standards66.Standards.student
#print axioms MA.Standards66.Standards.faculty
#print axioms MA.Standards66.Standards.internYear
#print axioms MA.Standards66.Standards.diploma
#print axioms MA.Standards66.Standards.trainee
#print axioms MA.Standards66.Standards.renewal
#print axioms MA.Standards66.Standards.retire
#print axioms MA.Standards66.Standards.credit
#print axioms MA.Standards66.Standards.clinicalException
#print axioms MA.Standards66.Standards.ownership
#print axioms MA.Standards66.Standards.specialty
#print axioms MA.Standards66.Standards.locations
#print axioms MA.Standards66.Standards.restricted
#print axioms MA.Standards66.Standards.outreach
#print axioms MA.Standards66.Standards.delegated
#print axioms MA.Standards66.Standards.youthFiles
#print axioms MA.Standards66.Standards.benefitFiles
#print axioms MA.Standards66.Standards.facility
#print axioms MA.Standards66.Standards.mobileOffice
#print axioms MA.Standards66.Standards.substitutes
#print axioms MA.Standards66.Standards.shifts
#print axioms MA.Standards66.Standards.reciprocity
#print axioms MA.Standards66.Standards.april
#print axioms MA.Standards66.Standards.inactive
#print axioms MA.Standards66.Standards.boundaries
#print axioms MA.Standards66.Standards.childComparison
#print axioms MA.Standards66.Standards.excess
#print axioms MA.Standards66.Standards.claims
#print axioms MA.Standards66.Standards.treatment
#print axioms MA.Standards66.Standards.reviewer
#print axioms MA.Standards66.Standards.corporate
#print axioms MA.Standards66.Standards.direction
#print axioms MA.Standards66.Standards.stores
#print axioms MA.Standards66.Standards.roster
#print axioms MA.Standards66.Standards.supervisor
#print axioms MA.Standards66.Standards.licensePaths
#print axioms MA.Standards66.Standards.birthday
#print axioms MA.Standards66.Standards.unitHours
#print axioms MA.Standards66.Standards.classTime
#print axioms MA.Standards66.Standards.badges
#print axioms MA.Standards66.Standards.files
#print axioms MA.Standards66.Standards.operators
#print axioms MA.Standards66.Standards.upgrades
#print axioms MA.Standards66.Standards.advanced
#print axioms MA.Standards66.Standards.malpractice
#print axioms MA.Standards66.Standards.minutes
#print axioms MA.Standards66.Standards.status
#print axioms MA.Standards66.Standards.growth
#print axioms MA.Standards66.Standards.closeCourse
#print axioms MA.Standards66.Standards.complaint
#print axioms MA.Standards66.Standards.service
#print axioms MA.Standards66.Standards.practical
#print axioms MA.Standards66.Standards.retiredApplicants
#print axioms MA.Standards66.Standards.shield
#print axioms MA.Standards66.Standards.conference
#print axioms MA.Standards66.Standards.quality
#print axioms MA.Standards66.Standards.reports
#print axioms MA.Standards66.Standards.manager
#print axioms MA.Standards66.Standards.parallelNotice
#print axioms MA.Standards66.Standards.agreements
#print axioms MA.Standards66.Standards.inspection
#print axioms MA.Standards66.Standards.expiration
#print axioms MA.Standards66.Standards.change
#print axioms MA.Standards66.Standards.relocation
#print axioms MA.Standards66.Standards.classes
#print axioms MA.Standards66.Standards.provisional
#print axioms MA.Standards66.Standards.transfer
#print axioms MA.Standards66.Standards.traineeLimit
#print axioms MA.Standards66.Standards.staffing
#print axioms MA.Standards66.Standards.staffingChange
#print axioms MA.Standards66.Standards.leaving
#print axioms MA.Standards66.Standards.absence
#print axioms MA.Standards66.Standards.exam
#print axioms MA.Standards66.Standards.wholesale
#print axioms MA.Standards66.Standards.mailed
#print axioms MA.Standards66.Standards.freedom
#print axioms MA.Standards66.Standards.counsel
#print axioms MA.Standards66.Standards.patientChoice
#print axioms MA.Standards66.Standards.privacy
#print axioms MA.Standards66.Standards.returned
#print axioms MA.Standards66.Standards.correction
#print axioms MA.Standards66.Standards.physicians
#print axioms MA.Standards66.Standards.anonymous
#print axioms MA.Standards66.Standards.checks
#print axioms MA.Standards66.Standards.reviewFiles
#print axioms MA.Standards66.Standards.bylaws
#print axioms MA.Standards66.Standards.membership
#print axioms MA.Standards66.Standards.incidents
#print axioms MA.Standards66.Standards.hospitalReply
#print axioms MA.Standards66.Standards.preparation
#print axioms MA.Standards66.Standards.birthdayShift
#print axioms MA.Standards66.Standards.publicity
#print axioms MA.Standards66.Standards.team
#print axioms MA.Standards66.Standards.competence
#print axioms MA.Standards66.Standards.contact
#print axioms MA.Standards66.Standards.discriminating
#print axioms MA.Standards66.Standards.confidentiality
#print axioms MA.Standards66.Standards.clients
#print axioms MA.Standards66.Standards.fees
#print axioms MA.Standards66.Standards.grievances
#print axioms MA.Standards66.Standards.courseReview
#print axioms MA.Standards66.Standards.education
#print axioms MA.Standards66.Standards.changes
#print axioms MA.Standards66.Standards.leap
#print axioms MA.Standards66.Standards.screening
#print axioms MA.Standards66.Standards.panel
#print axioms MA.Standards66.Standards.dualLicenses
#print axioms MA.Standards66.Standards.receipt
#print axioms MA.Standards66.Standards.interruption
#print axioms MA.Standards66.Standards.hearingDate
#print axioms MA.Standards66.Standards.cost
#print axioms MA.Standards66.Standards.certified
#print axioms MA.Standards66.Standards.visits
#print axioms MA.Standards66.Standards.deferred
#print axioms MA.Standards66.Standards.returnWindow
#print axioms MA.Standards66.Standards.repair
#print axioms MA.Standards66.Standards.receipts
#print axioms MA.Standards66.Standards.response
#print axioms MA.Standards66.Standards.disposition
#print axioms MA.Standards66.Standards.credentialsAbroad
#print axioms MA.Standards66.Standards.veterinaryCard
#print axioms MA.Standards66.Standards.disasterWork
#print axioms MA.Standards66.Standards.learning
#print axioms MA.Standards66.Standards.operatorExam
#print axioms MA.Standards66.Standards.testChallenge
#print axioms MA.Standards66.Standards.temporaryChief
#print axioms MA.Standards66.Standards.deputy
#print axioms MA.Standards66.Standards.upgrade
#print axioms MA.Standards66.Standards.civilLimit
#print axioms MA.Standards66.Standards.schoolExemption
#print axioms MA.Standards66.Standards.pendingSchool
#print axioms MA.Standards66.Standards.facilities
#print axioms MA.Standards66.Standards.substitute
#print axioms MA.Standards66.Standards.schoolMarketing
#print axioms MA.Standards66.Standards.beforeFive
#print axioms MA.Standards66.Standards.noShow
#print axioms MA.Standards66.Standards.schoolComplaint
#print axioms MA.Standards66.Standards.examVendor
#print axioms MA.Standards66.Standards.projections
