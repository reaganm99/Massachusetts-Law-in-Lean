import Std
namespace MA.Publichealth71.Publichealth
-- https://www.mass.gov/regulations/105-CMR-12100-to-control-the-radiation-hazards-of-lasers-laser-systems-and-optical-fiber-communication-systems-utilizing-laser-diode-or-light-emitting-diode-sources
-- https://www.mass.gov/regulations/105-CMR-12200-nonionizing-radiation-limits-for-the-general-public-from-non-occupational-exposure-to-electromagnetic-fields-employees-from-occupational-exposure-to-electromagnetic-fields-and-exposure-from-microwave-ovens
-- https://www.mass.gov/regulations/105-CMR-12500-licensing-of-radiologic-technologists
-- https://www.mass.gov/regulations/105-CMR-12700-licensing-of-mammography-facilities
-- https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
-- https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
-- https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
-- https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
-- https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
-- https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
-- https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
-- https://www.mass.gov/regulations/105-CMR-16800-licensure-of-alcohol-and-drug-counselors
-- https://www.mass.gov/regulations/105-CMR-17000-emergency-medical-services-system
-- https://www.mass.gov/regulations/105-CMR-17100-massachusetts-first-responder-training
-- https://www.mass.gov/regulations/105-CMR-17300-mobile-integrated-health-care-and-community-ems-programs
-- https://www.mass.gov/regulations/105-CMR-20000-physical-examination-of-school-children
-- https://www.mass.gov/regulations/105-CMR-20100-head-injuries-and-concussions-in-extracurricular-activities
-- https://www.mass.gov/regulations/105-CMR-20500-minimum-standards-governing-medical-records-and-the-conduct-of-physical-examinations-in-correctional-facilities
-- https://www.mass.gov/regulations/105-CMR-21000-the-administration-of-medications-in-public-and-non-public-schools
-- https://www.mass.gov/regulations/105-CMR-21500-standards-for-school-wellness-committees
-- https://www.mass.gov/regulations/105-CMR-22100-promoting-awareness-of-meningococcal-disease-and-vaccine
-- https://www.mass.gov/regulations/105-CMR-22300-pediatric-immunization-program-assessment
-- https://www.mass.gov/regulations/105-CMR-26000-prohibition-against-certain-fishing-in-new-bedford-harbor
-- https://www.mass.gov/regulations/105-CMR-27000-blood-screening-of-newborns-for-treatable-diseases-and-disorders
-- https://www.mass.gov/regulations/105-CMR-27100-postpartum-depression-screening-and-reporting
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-42500-rights-of-visitation-for-migrant-workers
-- https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
-- https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
-- https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
-- https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
-- https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
-- https://www.mass.gov/regulations/105-CMR-50000-good-manufacturing-practices-for-food
-- https://www.mass.gov/regulations/105-CMR-65000-hazardous-substances
-- https://www.mass.gov/regulations/105-CMR-66000-cigarette-and-smokeless-tobacco-products-reports-of-nicotine-ratings
-- https://www.mass.gov/regulations/105-CMR-66500-minimum-standards-for-retail-sale-of-tobacco-and-electronic-nicotine-delivery-systems
-- https://www.mass.gov/regulations/105-CMR-67000-right-to-know
-- https://www.mass.gov/regulations/105-CMR-67500-state-sanitary-code-chapter-xi-requirements-to-maintain-air-quality-in-indoor-skating-rinks
-- https://www.mass.gov/regulations/105-CMR-70000-implementation-of-mgl-c94c
-- https://www.mass.gov/regulations/105-CMR-72000-list-of-interchangeable-drug-products
-- https://www.mass.gov/regulations/105-CMR-77500-certified-medication-aides-in-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-80200-registration-of-sanitarians
-- https://www.mass.gov/regulations/105-CMR-80300-certification-of-health-officers
-- https://www.mass.gov/regulations/105-CMR-96000-biotechnology-stem-cell-research

--@ 4409 4413 | 卷烟正文与表格的标签集合之差恰在每支大于0.5且不超过1.2毫克。此时表格多一高档而中档仍在。把两份字面标签集取交，任意读数都保留完整正文结果 | 限660.102(B)(4)平均条件实测且应直接分级的一种卷烟。q除以100d是非负有理读数。正文高档取大于1.2，表格大于1/2按分数，两处中档上端均含。标签0至3从无到高，未设高档优先或表格独立法效。州网原件第3、5页
theorem printedCigarette (q d label : Nat) (den : 0 < d) :
    let both := (label = 0 ∧ q < d) ∨ (label = 1 ∧ d ≤ q ∧ q ≤ 20*d) ∨
                (label = 2 ∧ 20*d < q ∧ q ≤ 120*d)
    let text := both ∨ (label = 3 ∧ 120*d < q)
    let form := both ∨ (label = 3 ∧ 50*d < q)
    ((form ∧ ¬text) ↔ (label = 3 ∧ 50*d < q ∧ q ≤ 120*d)) ∧
    ((text ∧ form) ↔ text) ∧
    ((50*d < q ∧ q ≤ 120*d) → (form ↔ label = 2 ∨ label = 3)) := by
  dsimp
  omega

--@ 4410 4413 | 无烟类正文与表格的交集为空恰在每克至少0.01且不足0.1毫克。此区正文保留低档，表上四档均不匹配。把正文低档代回即消除该缺口 | 读数为660.103(F)每克总游离量，q除以100d，d为正。表格低档下端按原件0.1，正文按.01，各含下端，高低之间的中档含上端。这是表上印字的集合，不推无法申报或退件。州网第4、5页
theorem printedSmokeless (q d : Nat) (den : 0 < d) :
    let common := fun label : Nat =>
      (label = 0 ∧ q < d) ∨ (label = 2 ∧ 50*d < q ∧ q ≤ 200*d) ∨
      (label = 3 ∧ 200*d < q)
    let text := fun label => common label ∨ (label = 1 ∧ d ≤ q ∧ q ≤ 50*d)
    let form := fun label => common label ∨ (label = 1 ∧ 10*d ≤ q ∧ q ≤ 50*d)
    (∀ k, form k → text k) ∧
    ((¬∃ k, text k ∧ form k) ↔ (d ≤ q ∧ q < 10*d)) ∧
    (∀ k, (text k ∧ ¬form k) ↔ (k = 1 ∧ d ≤ q ∧ q < 10*d)) := by
  dsimp
  refine ⟨by intro k; omega, ?_, by intro k; omega⟩
  constructor
  · intro h
    have a := not_exists.mp h 0
    have b := not_exists.mp h 1
    have c := not_exists.mp h 2
    have e := not_exists.mp h 3
    simp at a b c e
    omega
  · rintro h ⟨k,hk⟩
    omega

--@ 4408 4409 4410 4411 4413 | 假定仅宣布表格一条分级提示无效。无烟提示单独排除才会在示例恢复两件都有共同标签。只排除卷烟提示不能修复无烟缺口，且两项报告义务均保留 | 同一厂商州内各售一件应报产品，最后对照没有第二件，分别算有共同标签、卷烟表多高档及两件均须报告，1997年之后指定年度。两值分别0.60及0.05，交集口径。有效裁决的范围由假设给出，剩余有效且独立。保留中档卷烟和低档无烟。没有假定实际裁决，若表格只是说明则两件直接从正文
theorem independentCorrections :
    let canFile := fun (cutC cutS soldC soldS : Bool) =>
      let mC := decide (20 < 60 ∧ 60 ≤ 120)
      let lS := decide (1 ≤ 5 ∧ 5 ≤ 50)
      let sharedC := mC && (cutC || decide (20 < 60 ∧ 60 ≤ 120))
      let sharedS := lS && (cutS || decide (10 ≤ 5 ∧ 5 ≤ 50))
      ((!soldC || sharedC) && (!soldS || sharedS), soldC && !cutC && decide (50 < 60), soldC && soldS)
    canFile false false true true = (false,true,true) ∧
    canFile true false true true = (false,false,true) ∧
    canFile false true true true = (true,true,true) ∧
    canFile true true true true = (true,false,true) ∧
    canFile false false true false = (true,true,false) := by decide

--@ 2113 2121 2129 2132 | 续办与记录分开。只排除记录句的判决改变联合门的充要条件是续办已过三十日先期门且原本缺记录。把建议寄送地点额外当强制门会另使已过门的非按址文件失败 | 同一申请人证载日届满且未终局决定，合式申请已确认送达。有相关分类设备及记录行为，所查仅.010首句。cut指有管辖法院仅排除此句，未裁判时也测。地址用should按建议读。另有法源和其他表格规则均不在联合门
theorem licenseAndRecords (lead : Nat) (cut records advised : Bool) :
    let base := 30 ≤ lead ∧ records = true
    let kept := 30 ≤ lead ∧ (cut = true ∨ records = true)
    let extra := kept ∧ advised = true
    ((kept ∧ ¬base) ↔ cut = true ∧ records = false ∧ lead ≥ 30) ∧
    ((kept ∧ ¬extra) ↔ advised = false ∧ lead ≥ 30 ∧ (cut = true ∨ records = true)) := by
  dsimp
  cases cut <;> cases records <;> cases advised <;> simp <;> omega

--@ 2175 2192 | 假定仅专项授权条被有效判无效。一般证门仍保留。原专项门由阻却改成未阻却恰在已持证、未获专项授权、未满足联邦专属条件且发生该裁判。纯联邦雇佣不单独豁免 | 限在州内从事专项的同一技师，不另具本职业以外的法定执业权。federal是联邦雇员，sole为仅依雇主指挥或控制。cut是有管辖法院单独排除(B)。不评解释影像等其他禁止
theorem practiceScope :
    ∀ federal sole current authority cut : Bool,
      let excepted := federal && sole
      let base := excepted || (current && authority)
      let kept := excepted || (current && (cut || authority))
      (kept && !base) = (cut && current && !authority && (!federal || !sole)) ∧
      (kept && !current) = (excepted && !current) := by decide

--@ 2180 | 按下一个严格较晚奇数年出生月末日算，2026和2025两张证可同日届满，2027年同月签发的证不在这一日届满 | 均为一月出生，签发在出生月，未暂停或延续。年份按严格较晚奇数年理解，日期按整日含末日。不议续期顺延
theorem oddYearLastDay :
    let endYear := fun year : Nat => if year % 2 = 0 then year + 1 else year + 2
    let active := fun (year day : Nat) => day ≤ endYear year * 10000 + 131
    active 2025 20270131 ∧ active 2026 20270131 ∧ ¬active 2026 20270201 ∧
    active 2027 20270201 ∧ ¬active 2027 20290201 := by decide

--@ 2197 2198 2228 | 有权法院只排除人员要求的转引，临床设备要求仍保留。把这一判决和整条例外混用恰在受约束且缺设备手续时放宽检查 | 已领证机构的一项业务，两项原应同时适用。elsewhere表示另有明文排除整个本项检查，cut为仅排除人员分项。只判本章两项门，不消灭外部法的直接要求
theorem facilityLinks :
    ∀ elsewhere cut personnel equipment : Bool,
      let localGate := elsewhere || (equipment && (cut || personnel))
      let wide := elsewhere || cut || (personnel && equipment)
      (wide && !localGate) = (!elsewhere && cut && !equipment) := by decide

--@ 2234 2301 | 假设有管辖法院判本章另一项独立义务无效。错误删除全章会漏掉第二地址的持证门，恰在该址受医院控制、提供临床服务且未涵盖该址 | 首址已合规。bad为另一独立义务原违反，cut只豁除该义务，非只提出异议。hasCover指该地址在许可覆盖内，没推每址必须领不同证
theorem hospitalPremises :
    ∀ control clinical hasCover bad cut : Bool,
      let second := !control || !clinical || hasCover
      let localGate := second && (cut || !bad)
      let globalGate := cut || (second && !bad)
      (globalGate && !localGate) = (cut && control && clinical && !hasCover) := by decide

--@ 2460 2478 | 转手后第二营业日交与续期提前六十日交的适用期限不同。若一份申请同时满足两门且未提前转让日递交，可选日期存在恰在转让日距届满至少六十日。假定仅转手时钟被有权法院排除，选择集合严格扩大恰在可迟到第三营业日 | 比较同一诊所两个独立申请取同日，非现实中一申请双重适用的认定。转手 day 0 后连续三个营业日，无顺延。已获适格认定，发证前检查或调查已过，另证(B)续期独立限制。仅指定(A)转手时钟被排除
theorem clinicTwoClocks (term : Nat) :
    let joint := fun day : Nat => day ≤ 2 ∧ day + 60 ≤ term
    let remaining := fun day : Nat => day + 60 ≤ term
    ((∃ day, joint day) ↔ 60 ≤ term) ∧
    ((∃ day, remaining day ∧ ¬joint day) ↔ 63 ≤ term) := by
  dsimp
  constructor
  · exact ⟨by rintro ⟨k,h⟩; omega, fun h => ⟨0,by omega⟩⟩
  · exact ⟨by rintro ⟨k,h⟩; omega, fun h => ⟨3,by omega⟩⟩

--@ 2460 2468 2478 | 若有权法院仅排除转手时限而保留适格性，按时或获豁免不够。一个适格性审查与发证前另一检查不可用非此即彼替代 | 转手申请，suitable表示已被认定适格，visit与inquiry分别为另一次许可前检查或调查。后果仅为未被此组必要条件阻却
theorem clinicIntake :
    ∀ cut timely suitable visit inquiry : Bool,
      let pass := (cut || timely) && suitable && (visit || inquiry)
      let merged := (cut || timely) && (suitable || visit || inquiry)
      (merged && !pass) = ((cut || timely) && (suitable != (visit || inquiry))) := by decide

--@ 2595 2596 2625 | 假设仅变更文件规则失效。项目接受过检查或其他调查，仍须另有申请人调查及适格认定。免交变更文件无法弥补这两类调查缺一 | 已发生所有权信息变更，拟同时续期。late仅指所需改件超过三十日，cut为有权法院仅排除该要求，两项调查均含相应肯定认定。分析两个门并列，不推逾期自动拒绝
theorem hospiceSeparateInquiry :
    ∀ cut late inspected otherwise owner : Bool,
      let assess := inspected || otherwise
      let together := (!late || cut) && assess && owner
      (together && late) = (late && cut && owner && assess) ∧
      (together && !inspected) = (!inspected && otherwise && (!late || cut) && owner) := by decide

--@ 2647 2648 2721 | 只判管理机构之要求无效，有履职需要时行政主管仍须亲自在场。指定负责人可满足前一门，不能替代亲自在场 | 有权法院仅排除治理要求。行政主管已经任命，负责人或机构的权能及责任其他条件均已具备。need为履职需要，present为所需期间亲自在场
theorem administratorPresence :
    ∀ board person need present cut : Bool,
      let joint := (board || person || cut) && (!need || present)
      let merged := board || person || cut || !need || present
      (merged && !joint) = ((board || person || cut) != (!need || present)) := by decide

--@ 2847 2857 | 有权法院仅排除可能罚款的文字，不消灭向两方通知的义务。主管有肯定调查结论且仅漏送一方，误把两者当可互替会刚好漏检 | 调查结论合并合理理由、法定报告人及拒报或未报。cut为假设已排除罚款依据。仅比较依本条的罚款可能性与通知门，不表达实际处罚，也不要求一定两份不同纸件
theorem missingReport :
    ∀ finding attorney board cut : Bool,
      let joint := !finding || (attorney && board)
      let one := !finding || attorney || board
      let exposure := finding && !cut
      (one && !joint) = (finding && (attorney != board)) ∧
      (!joint && !exposure) = (finding && cut && (!attorney || !board)) := by decide

--@ 2869 2871 | 假设有管辖法院只排除发证义务。学生实际上仍持合式完成证明而机构拒收时，拒收门保留。曾有发证义务不等于实际已发 | 学生已成功完成，持合式文件并提交和签发在本例同时成立。accept仅指接受作为培训证据，不判断能力考试或就业资格
theorem twoActors :
    ∀ issued accept cut : Bool,
      let both := (cut || issued) && (!issued || accept)
      (both && !issued) = (!issued && cut) ∧
      (cut && !both) = (cut && issued && !accept) := by decide

--@ 2874 2875 2876 2894 | 新增独立地点与旧址续期均要求提前三十日。两件同日交取较早一个界限。假定仅旧址续办时限被有权法院排除，所有可选日不变恰在新址开业不晚于旧证届满 | 完整签署且所需资料齐的两份申请，独立登记而共用递交日。起算时点距两个事件至少三十日，不涉及假日或顺延。调查的只是两个时钟
theorem secondLocation (start expiry : Nat) (a : 30 ≤ start) (_b : 30 ≤ expiry) :
    let both := fun day : Nat => day + 30 ≤ start ∧ day + 30 ≤ expiry
    (∀ day, both day ↔ day + 30 ≤ min start expiry) ∧
    ((∀ day, both day ↔ day + 30 ≤ start) ↔ start ≤ expiry) := by
  dsimp
  refine ⟨by intro day; omega, ?_⟩
  constructor
  · intro h
    have last := h (start - 30)
    omega
  · intro h day
    omega

--@ 3167 3168 3169 | 仅申请人宣誓条失效，并不解除部门对已知无证执业事件的移送义务。移送三类适当对象满足一种即可，不能改成全送 | 有管辖法院仅排除宣誓条，事件为独立已确认的无证行为。三类布尔值分别为适当的地方检察官、总检察长或其他适当执法机关收到移送。不以漏签推无证执业
theorem distinctAddressees :
    ∀ cut sworn localDA general other : Bool,
      let before := sworn && (localDA || general || other)
      let kept := (cut || sworn) && (localDA || general || other)
      (kept && !before) = (cut && !sworn && (localDA || general || other)) ∧
      (kept && !localDA && !general) = ((cut || sworn) && !localDA && !general && other) := by decide

--@ 3170 3173 3174 3196 3176 | 仅次址展示规则被判无效，仍需在总部公开展示。对已属系统的非紧急例行运送主体，若因无急症而漏判全章，刚好在总部未展示或未被排除的次址缺副本时出错 | 两个对象分别为已核实同样属EMS系统的救护车服务和仅属EMS提供者的个人。serv为前者，急症是当次运送属性。仅前者受该展示条约束，含例行运送，具有总部及一个其他营业地点。cut为有管辖法院仅排除其他地点副本门，不从目的条推任何非紧急运送均属EMS
theorem scheduledTransport :
    ∀ serv emergency headquarters branch cut : Bool,
      let display := headquarters && (cut || branch)
      let full := !serv || display
      let narrowed := !serv || !emergency || display
      (narrowed && !full) = (serv && !emergency && (!headquarters || (!cut && !branch))) ∧
      (full && !display) = (!serv && (!headquarters || (!cut && !branch))) := by decide

--@ 3310 3320 | 只排除每两年复训子项，另一项三年期仍在。初训同日且只做一次首轮复训，合并两项检查的可选日扩大恰在第二周年之后至第三周年。整条都移除则会误放更迟的日期 | 假设法院仅判心肺复训子项无效，初训另已完成。两门均以既成初训为起点，只取首轮上限且可提前，暂不处理提前对后续周期影响。t按共用日期序号，second和third是各周年日
theorem courseWindows (t second third : Nat) (order : second < third) :
    let before := t ≤ second ∧ t ≤ third
    let left := t ≤ third
    ((left ∧ ¬before) ↔ second < t ∧ t ≤ third) ∧
    ((¬left) ↔ third < t) ∧
    (∃ s, second < s ∧ s ≤ third) := by
  dsimp
  exact ⟨by omega,by omega,⟨third,order,by omega⟩⟩

--@ 3341 3342 3466 3468 | 学校另有遵循规章精神的门。流动项目仅书证要求被判无效、学校仅遵循精神项被宣告不可执行各有不同影响。流动项目可过而学校未过的差集分成两支 | 分别对流动医疗项目与学校考察相同真值，非同一机构共用裁判。流动项目的裁决须有管辖法院，学校不可执行要有效宣告。请求已附文件在内的全套条件，不把可以豁免写成必须准予
theorem waiverSplit :
    ∀ hard safe repair written spirit cutWriting cutSpirit : Bool,
      let basic := hard && safe && repair
      let mobile := basic && (cutWriting || written)
      let school := basic && written && (cutSpirit || spirit)
      (mobile && !school) = (basic && ((cutWriting && !written) || (written && !cutSpirit && !spirit))) ∧
      (school && !mobile) = false := by decide

--@ 3435 3437 3440 3454 | 即时收押筛查与警员在场条件独立。若法院只判筛查的记录子句无效，受训者及时筛查仍须满足，警员也不因该判决获得在场依据 | 州管章内设施，同一收押人，裁判只涉及本章.100所引记录要求。timeOK含入门即做且在进入一般收押人群之前，guard指检查时在场，保留房间隐私其余条件，security指安全上确有必要
theorem intakePrivacy :
    ∀ timeOK trained record cut guard security : Bool,
      let checked := timeOK && trained && (cut || record)
      let room := !guard || security
      let before := timeOK && trained && record && room
      (checked && room && !before) = (cut && !record && trained && timeOK && (!guard || security)) ∧
      (guard && !security && checked && room) = false := by decide

--@ 3494 3495 3497 3498 | 承认对特定付款人仅信息要求的个案适用无效。付款门仍计。恰在纳费身份、上一财年达到一百万且本期另有医师费时，错误并入医师费会增大计费基数 | 同一付款人直接向合格门诊手术中心支付，上一州财年数据可得，数值为整数美元。center仅为定义内设施费，professional只为医生报酬，均在期间内，无打包或调整。仅基础金额差，未算费率。按指定裁判不牵连其余条文，不推其他审计要求免除
theorem assessmentBase (prior center professional : Nat) (subject cut filed : Bool) :
    let covered := subject = true ∧ 1000000 ≤ prior
    let basis := if subject && decide (1000000 ≤ prior) then center else 0
    let mistaken := if subject && decide (1000000 ≤ prior) then center + professional else 0
    let info := cut = true ∨ filed = true
    ((basis < mistaken) ↔ covered ∧ 0 < professional) ∧
    ((info ∧ ¬ filed = true ∧ basis > 0) ↔ cut = true ∧ filed = false ∧ covered ∧ center > 0) := by
  dsimp
  cases subject <;> cases cut <;> cases filed <;> simp <;> split <;> omega

--@ 3523 3528 | 仅某一其他条款对婴儿的适用被有权法院排除。付款对象仍按出生地点分流。误删整章恰好漏掉其中一方 | 已有合格服务且合理费用为正，非该账单句遭排除。只比较.008所指对象集合，不推向别处开账必然违法。cut为个案适用排除，wide为错误整章排除
theorem billingRemains :
    ∀ home cut : Bool,
      let hospital := !home
      let parents := home
      let wideP := !cut && home
      let wideH := !cut && !home
      (hospital != parents) = true ∧
      (parents && !wideP) = (home && cut) ∧
      (hospital && !wideH) = (!home && cut) := by decide

--@ 3530 3532 3533 3534 | 提供者仅用指定工具并合规报送理赔即可免直接年报。即使提供者本案直接报送义务被裁判排除，承保人报告仍须独立判断。无裁判时双方如都不直送，各自间接途径必须合格 | 均在本章范围，提供者筛查发生于六个月内，承保人已收到合格理赔。cut为有权法院仅排除提供者本案直接报送义务。假定适用判决消除特定直接障碍。承保人直送按3月1日前含当日合式，间接按实际准则，不解释.005末句转引
theorem annualReporting :
    ∀ listed providerClaim direct cut directCarrier viaCenter : Bool,
      let provider := direct || cut || (listed && providerClaim)
      let carrier := directCarrier || viaCenter
      let file := provider && carrier
      (file && !direct && !cut && !directCarrier) =
        (listed && providerClaim && viaCenter && !direct && !cut && !directCarrier) ∧
      (cut && !file) = (cut && !directCarrier && !viaCenter) := by decide

--@ 3665 3715 | 租约书面转给占有人和专罐专用同时成立才落入供油例外。仅以其一为足的检查恰好误放两种单项成立情形，另一条被裁定无效不移除本条 | 仅判屋主在本条下的义务。separate含只供这一单元，contract为书面租约明确要求由占有人供油。cut为其他独立规定被宣告无效。末项为误删整章与条文差异
theorem oilAndAgreement :
    ∀ separate contract cut : Bool,
      let duty := !(separate && contract)
      let eitherException := !(separate || contract)
      let globalDrop := !cut && duty
      (duty && !eitherException) = (separate != contract) ∧
      (duty && !globalDrop) = (cut && (!separate || !contract)) := by decide

--@ 4003 4021 | 若仅附加停车面积的短语被判无效，其他宽度和面积规则仍在。总面积和宽度双门的变化带为宽至少25且总面积1200至不足1400 | 开发型家庭营地原文.28并列句、款、短语，假设裁判只去掉附加面积部分，土地可自由分配且满足其他条件，面积以平方英尺、宽度以英尺计非负整数。不处理是否真可分
theorem siteRequirements (width area : Nat) :
    let whole := width ≥ 25 ∧ area ≥ 1200 + 200
    let left := width ≥ 25 ∧ area ≥ 1200
    ((left ∧ ¬whole) ↔ width ≥ 25 ∧ 1200 ≤ area ∧ area < 1400) ∧
    ((¬left) ↔ width < 25 ∨ area < 1200) := by
  dsimp
  omega

--@ 4046 4047 4104 4115 4194 | 两个体系中单独去掉一项要求的效果具有独立性。DYS的床单数量条失效，不免除换用时清洗。矫正机构若仅阻燃要求失效，也不能消灭清洗或无毒要求 | 两个各自章内场所，均为换人且无其他不合规。cutA与cutB分别假定法院只判上述各项无效，clean为两边共同情形，good为矫正机构毯无毒，liner限床单数量，其他条件齐
theorem twoInstitutions :
    ∀ cutA cutB clean liner fire good : Bool,
      let youth := clean && (cutA || liner)
      let correction := clean && good && (cutB || fire)
      (youth && !correction) = (clean && (liner || cutA) && (!good || (!fire && !cutB))) ∧
      (correction && !youth) = (clean && good && (cutB || fire) && !cutA && !liner) := by decide

--@ 4400 4405 | 儿童可复用饮食容器任一日期条件均能触发下架。假设有权法院只将零售端条件宣告违法且该子项确实可分，差集恰为旧制品在七月门槛后含当日零售 | 固定含双酚A并满足产品范围，实际制造与零售日均为2011年，以年内日序计。两时点不倒置，1月7日为7，7月1日为182。只考察同一件产品，假设零售分支可单独处理，不认定裁判事实
theorem containerDates (made sold : Nat) (valid : 1 ≤ made ∧ made ≤ sold ∧ sold ≤ 365) :
    let base := 7 ≤ made ∨ 182 ≤ sold
    let left := 7 ≤ made
    ((base ∧ ¬left) ↔ made ≤ 6 ∧ 182 ≤ sold) ∧
    ((base ∧ ¬(7 ≤ made ∧ 182 ≤ sold)) ↔
      (made ≤ 6 ∧ sold ≥ 182) ∨ (7 ≤ made ∧ sold ≤ 181)) ∧
    ((base ∧ ¬left) → 176 ≤ sold - made) := by
  dsimp
  omega

--@ 4427 4428 4435 | 仅包装要求被宣告不可执行，不影响折价券的要约或兑付禁令。假定未实际兑付，忽略要约刚好漏掉确实折价且已要约的情况 | 普通州内零售，未涉及试样，价格差含免费。cut为仅包装销售门无法执行。只比较本组的要约接受或兑现与包装要求，不推折价本身一概禁止
theorem couponOrSale :
    ∀ cut offered below wrapped : Bool,
      let sale := cut || wrapped
      let joint := sale && !(below && offered)
      (sale && !joint) = ((cut || wrapped) && below && offered) ∧
      (cut && !joint) = (cut && below && offered) := by decide

--@ 4444 4452 4463 | 只排除调校记录签字门，人员熟悉要求不受影响。若把两种排放条件误用合取，在只满足其一时才可能漏查人员条件 | 室内滑冰场业主，固定属所述燃料设备。两项气体存在性为已核档案输入。cut为仅签字要求失效，operator为承担该项工作的人员符合资格。限章内行政门，其他条件齐
theorem operatorScope :
    ∀ first second operator signedLog cut : Bool,
      let inScope := first || second
      let missed := inScope && (!operator || (!cut && !signedLog))
      let narrow := first && second && (!operator || (!cut && !signedLog))
      (missed && !narrow) = ((first != second) && (!operator || (!cut && !signedLog))) ∧
      (cut && missed) = (cut && inScope && !operator) := by decide

--@ 4535 4536 4540 | 初次资格与续办证明须分开。假设初次考试条独立违反上位法而失效，续办材料仍要求再认证考试与现行护理助理证。过续办材料门不表示已续办 | 同一人两个审查时点。初次年龄教育等其余条件齐。cut仅代表初次考试项与联邦法、联邦规章或州法冲突已被确认，排互认路径。exam为初次通过且在一年内，recert为完整两项再认证材料，fee为已实收，其他资料齐
theorem renewalEvidence :
    ∀ cut exam recert cna fee : Bool,
      let entry := cut || exam
      let renewal := recert && cna && fee
      let spread := (cut || recert) && cna && fee
      (entry && spread && !renewal) = (cut && !recert && cna && fee) ∧
      (!entry && renewal) = (!cut && !exam && recert && cna && fee) := by decide

--@ 4549 4552 4566 4575 4578 4592 | 分别针对两职业的裁判不得互相传递。两人都在次年一月十五日内递交，只有第一人所属规章的学时门被单独排除时，第一人因裁判受益且第二人仍因学时不足受阻恰在两人均少于十二学时 | 假定有管辖法院在第一案排除该职业继续教育门及其附随证明，在第二案仅排除独立他项，余项保留。两个普通续期年度，计各自认可学时，申请时材料费用及其余必要条件具足，无延期或其他豁免，仅比较按时递交与学时
theorem twoProfessionals (first second hoursA hoursB : Nat) :
    let before := first ≤ 15 ∧ 12 ≤ hoursA
    let kept := second ≤ 15 ∧ 12 ≤ hoursB
    ((first ≤ 15 ∧ ¬before ∧ second ≤ 15 ∧ ¬kept) ↔
      max first second ≤ 15 ∧ max hoursA hoursB < 12) ∧
    ((first ≤ 15 ∧ kept ∧ ¬before) ↔ max first second ≤ 15 ∧ hoursA < 12 ∧ hoursB ≥ 12) := by
  dsimp
  omega

--@ 2142 | 一般条款排除仍有明文取回。只交个人无线专用附件不足。符合批准条件亦不代表已收批准，不能单据此越过开业门 | 105 CMR 122.025(A)至(C)，限新设完整申请。imported指.021(A)(1)到(16)，extra涵盖本款附加材料，fcc为原件足证联邦正当批准。经营门只看通知及实际收州主管批准，排除后接的.100文本
theorem wirelessFile :
    ∀ imported extra fcc notice received : Bool,
      let grant := imported && extra && fcc
      let operation := notice && received
      let mistaken := extra && fcc
      (mistaken && !grant) = (!imported && extra && fcc) ∧
      (grant && !operation) = (imported && extra && fcc && (!notice || !received)) := by decide

--@ 2142 | 只按(D)印本的and读，两时点取较晚。若认为任一届满即须重批，则取较早。两种读法在所有日子给同结果恰在两个届满日相同 | 第一无效日起按整日已届满，联邦日期已综合法定拟制。比较两种(D)触发解释，不把等待第二事件读成可不持其他有效证件开展活动。排除本段后的.100
theorem dualExpiry (localEnd federalEnd : Nat) :
    let both := fun t : Nat => localEnd ≤ t ∧ federalEnd ≤ t
    let either := fun t : Nat => localEnd ≤ t ∨ federalEnd ≤ t
    (∀ t, (either t ∧ ¬both t) ↔ min localEnd federalEnd ≤ t ∧ t < max localEnd federalEnd) ∧
    ((∀ t, both t ↔ either t) ↔ localEnd = federalEnd) := by
  dsimp
  refine ⟨by intro t; omega,?_⟩
  constructor
  · intro h
    have early := h (min localEnd federalEnd)
    omega
  · intro h t
    omega

--@ 2150 | 生产日按日历日计，十月五日以后与六日以前恰好分割；强制采用指定检测程序的日期门与前者同域。误用严格大于六日会独漏六日当天 | 1971年十月的器具，其他条件已核，(C)后句should不作为同样强制性依据。(D)印作122.040，未校改为.240，故只作适用日期判断
theorem historicProduction (day : Nat) (october : 1 ≤ day ∧ day ≤ 31) :
    ((day > 5) ↔ (¬ day < 6)) ∧ ((day > 5) ↔ day ≥ 6) ∧
    ((day ≥ 6 ∧ ¬ day > 6) ↔ day = 6) ∧
    (day < 6 → day ≤ 5 ∧ 1 ≤ day) := by omega

--@ 2235 2236 2239 | 院内无偿提供病患照护的学生也在工作人员范围。即使主管认可特定例外，不能从(B)的交叉引用推出(A)也被排除 | 限定已领证医院；person为本院员工，student为实际无偿提供照护者，只含这两类。examined表示主管已最终认可(B)所涉.1005例外，general为(A)更广保护条件，specific为(B)门。独立输入不判所有组合现实可行
theorem unpaidCoverage :
    ∀ person student examined general specific : Bool,
      let inCoverage := person || student
      let gate := !inCoverage || (general && (specific || examined))
      let blanket := !inCoverage || examined || (general && specific)
      let staffOnly := !person || (general && (specific || examined))
      (blanket && !gate) = (inCoverage && examined && !general) ∧
      (staffOnly && !gate) = (!person && student && (!general || (!specific && !examined))) := by decide

--@ 2340 2341 2343 | 仅提供被定义排除的输血支持不能满足移植项目谓词。将儿科项目的拟设漏掉，会漏掉未开办而确有拟设的资格门；误把支持当项目也会扩大适用 | 只审医院主办儿科项目的三级儿科许可。既有或拟设的完整项目条件均外部核定。onlySupport为另有仅用于输血支持的业务。假设不会因这一业务本身形成项目
theorem supportOnly :
    ∀ current intended onlySupport licensed : Bool,
      let gap := (current || intended) && !licensed
      let narrow := current && !licensed
      let wide := (current || intended || onlySupport) && !licensed
      (gap && !narrow) = (!current && intended && !licensed) ∧
      (wide && !gap) = (!current && !intended && onlySupport && !licensed) := by decide

--@ 2346 2348 | 医院执照续期与认证失败通知两事并存，合并文件符合两道时间要求恰在续期时点处于收到通知后四十八小时内。未从交件时间合格推出认证状态恢复 | 限已运行的项目，设医院收到失去认证通知，书面报告不能先于收到。本例同件可合并，交齐主管索取材料。只计算申请和书面报告的时点，不推一定撤销或一定拒续
theorem programClocks (renewal receipt : Nat) :
    let accepted := fun hour : Nat => hour = renewal ∧ receipt ≤ hour ∧ hour ≤ receipt + 48
    (∃ hour, accepted hour) ↔ receipt ≤ renewal ∧ renewal ≤ receipt + 48 := by
  dsimp
  constructor
  · rintro ⟨t,ht⟩
    omega
  · intro h
    exact ⟨renewal, rfl, h⟩

--@ 2447 2448 2704 | 州许可的院外透析单元，特定施行人员的资格门与机构协议、即时取得要求相互独立。仅有协议不能免除人员门，改由医生也不消除即时取得要求 | 固定合格协议对象、透析相关目的、院外场所，仅比较医生与依法注册的护士。trained为护士专项合格，available为医生在十五分钟内可响应，immediate为临用前即时取得。其他协议后果、同意等已满足，不改写.410(B)印作106的转引。不作医疗建议
theorem dialysisAgreement :
    ∀ physician trained available contract immediate : Bool,
      let personnel := physician || (trained && available)
      let joint := personnel && contract && immediate
      (contract && !joint) = (contract && (!immediate || (!physician && (!trained || !available)))) ∧
      (physician && !joint) = (physician && (!contract || !immediate)) := by decide

--@ 3945 3948 3952 | 一般目的写游泳或跳水区，具体条只将非跳水目的进入跳水区纳入该项备置门。特定海滩地方规则冲突时，仅有监护人要求与持续直接看护仍不能替代不许下水 | 固定计划覆盖的未成年人、不善游或有风险、自然海滩，非泳池。dive指仅为跳水进入跳水区，其余在所列用途内。ordinance为防水流风险的指定海滩地方规则冲突，guardian为监护人要求使用。冲突时按.020(C)只判运营限制，非冲突时只判.120(A)备置分支，不取消其他义务
theorem localBeach :
    ∀ dive ordinance guardian barred watched : Bool,
      let availability := !ordinance && !dive
      let special := !ordinance || !guardian || (barred && watched)
      let relaxed := !ordinance || !guardian || watched
      (!ordinance && !availability) = (!ordinance && dive) ∧
      (relaxed && !special) = (ordinance && guardian && watched && !barred) := by decide

--@ 2442 | 以暂缓资格代替重要发现通知，会错放有重要发现却没有暂缓的人，也可能错误要求无重要发现者接受本项通知。通知在需要时还不够 | 只比较向当事人披露和补充支持义务的布尔门。signif、deferred、needs均由适格人员独立依法认定。未解释筛查、检测或诊疗
theorem noticeIndependent :
    ∀ signif deferred told needs counsel referral : Bool,
      let support := !needs || counsel || referral
      let proper := !signif || (told && support)
      let proxy := !deferred || (told && support)
      (proper != proxy) = ((signif != deferred) && (!told || (needs && !counsel && !referral))) ∧
      (signif && told && !proper) = (signif && told && needs && !counsel && !referral) := by decide

--@ 2445 | 法律所列两类项目均须同一合格机构批准并监督。如果两个机构分别只做一项，分散检查会误过，除非一方本身同时满足两项 | 只审(A)的机构责任和授权结构。两个机构均合格且各自独立，按原文单一机构作严格同一主体解读。未涉及如何开展项目或专业判断
theorem committeeEvidence :
    ∀ aApproval aOversight bApproval bOversight : Bool,
      let eitherBoard := (aApproval && aOversight) || (bApproval && bOversight)
      let splitEvidence := (aApproval || bApproval) && (aOversight || bOversight)
      (splitEvidence && !eitherBoard) =
        ((aApproval && !aOversight && !bApproval && bOversight) ||
         (!aApproval && aOversight && bApproval && !bOversight)) := by decide

--@ 3478 3480 | 学校初次入学告知，目的条把家长或监护人与未成年学生关联。若把实条的或字按无条件替代来读，成年学生未收而只给家长构成精确差集 | 限适格学校普通初次入学，十八岁含当日，排除.220.700所覆盖者，approved内容合适。比较两种收件人读法，不断言目的条优先或允许绕过成年学生。只取.001在.200之前文字
theorem noticeAtEighteen :
    ∀ adult excepted parent student approved : Bool,
      let grouped := excepted || (approved && ((adult && student) || (!adult && parent)))
      let loose := excepted || (approved && (parent || (adult && student)))
      (loose && !grouped) = (!excepted && approved && adult && parent && !student) ∧
      (grouped && !loose) = false := by decide

--@ 3516 3517 | 区域捕捞禁令不取决于个体已证超标。用实测超标代替一区禁捕测试会错漏未确证超标的非饵鱼，也会把饵鱼例外抹去 | 仅比较一区事件中鱼类捕捞行为与可食部分已认定超标的实体标准。proven指已有独立证据。未把污染推定改作自动超标或当作反证，不推任何食用许可
theorem catchAndQuality :
    ∀ bait proven caught : Bool,
      let taking := caught && !bait
      let substitute := caught && proven
      (taking && !substitute) = (caught && !bait && !proven) ∧
      (substitute && !taking) = (bait && proven && caught) := by decide

--@ 3518 3521 3522 | 可选项目未获选择并不取消先行告知可选性的要求。偶然发现的情况不因载入宣传册就成为可选或强制项目 | 已在适格范围且所需册子须发给家长或监护人，合规册子含强制事项、可选项目和指定非项目介绍，onlyByproduct只指材料而未改变法定分类。仅判告知而非任何医疗行为
theorem optionalDisclosure :
    ∀ selected mandatory optionalInfo brochure onlyByproduct : Bool,
      let complete := mandatory && optionalInfo && brochure
      let loose := mandatory && brochure && (!selected || optionalInfo)
      let promoted := onlyByproduct && brochure
      (loose && !complete) = (mandatory && brochure && !selected && !optionalInfo) ∧
      (promoted && complete) = (onlyByproduct && mandatory && optionalInfo && brochure) := by decide

--@ 4317 4318 | 用目的条中的为销售而经营取代适用条会漏掉无销售的适用州内分发活动，也会错误纳入另章管辖活动。以营利与否代替二者也不等价 | 仅取州内从事食品分发的活动。forSale指属于所述经营销售，other指活动本身归590。利润有无是独立条件。不以宽释条款免除明确排除
theorem scopeNotSale :
    ∀ forSale other profit : Bool,
      let subject := !other
      (subject && !forSale) = (!other && !forSale) ∧
      (forSale && !subject) = (other && forSale) ∧
      ((subject != profit) && (subject != forSale)) = ((profit == forSale) && (other == profit)) := by decide

--@ 4397 4398 4399 4400 | 只看四份明文列举，毒性与危害清单同域。刺激物表与禁售表互不包含，同列于两表的只有指定保温材料；据危害直接判禁售会多收两项 | 限各表逐项对读，common为甲醛或鼻烟任一种，insulation为所列材料，child为含指定成分且满足其一日期门的儿童容器。四种身份互斥。未列只表示本列举未收，不推安全性或别法效果
theorem notAllHazardsBanned :
    ∀ common insulation child : Bool,
      let consistent := !(common && insulation) && !(child && (common || insulation))
      let toxic := common || insulation || child
      let irritant := common || insulation
      let hazardous := child || common || insulation
      let banned := insulation || child
      consistent = true →
        toxic = hazardous ∧ (irritant && banned) = insulation ∧
        (hazardous && !banned) = common ∧ (banned && !irritant) = child := by decide

--@ 4438 | 列名依据中，落入通类但没有通类认定者不能只凭第三支认定走非通类路线。把两种认定当作可互换，精确多纳两类情形 | 仅(A)的三种理由，direct为已在源表，category为通类成员，proper和accident分别为履行各自程序及相应证据标准的主管认定，不判实际列名或其他独立依据
theorem listReasons :
    ∀ direct category proper accident : Bool,
      let matched := direct || (category && proper) || (!direct && !category && accident)
      let loose := direct || proper || accident
      (loose && !matched) =
        (!direct && ((category && !proper && accident) || (!category && proper && !accident))) := by decide

--@ 4437 4439 | 仅俗名获主管保密认定时，制表人可在资料表省略，直接取得的其他雇主在标签上亦有此项依据，但不能把它扩展为后者在表上也有同一项依据 | 限已认证为俗名的交易名称，非化学名称本身，无其他身份字段的认定。分别只判.020(A)两项明示依据。approved为已作出认定，submitted仅递交申请，不推其他披露责任被免
theorem nameOnly :
    ∀ trade chemical submitted approved preparer direct : Bool,
      let grant := trade && !chemical && approved
      let sheet := grant && preparer
      let label := grant && (preparer || direct)
      let pending := trade && !chemical && submitted && preparer
      (label && !sheet) = (trade && !chemical && approved && direct && !preparer) ∧
      (pending && !sheet) = (trade && !chemical && submitted && preparer && !approved) := by decide

--@ 4475 | 只在本节所列器具与第二或第三类两档范围内，两档均可触发九十日上限。错误要求两档同时成立会恰好漏掉已超上限的两个单档分支 | 每笔文书仅属一档，用互异代码2与3，days为正整数。只检查本条上限，外部其他限制独立；标题残段不计，原件第32页取正文
theorem supplyLimit (schedule days : Nat) :
    let over := (schedule = 2 ∨ schedule = 3) ∧ 90 < days
    let both := schedule = 2 ∧ schedule = 3 ∧ 90 < days
    ((over ∧ ¬both) ↔ 2 ≤ schedule ∧ schedule ≤ 3 ∧ 91 ≤ days) ∧
    ((over ∧ schedule ≠ 2) ↔ schedule = 3 ∧ 90 < days) := by
  dsimp
  omega

--@ 4638 | 即使本章对生育目的治疗没有规定禁止，提供者仍负处置资讯义务。若把不禁止误读为免告知，会在及时性、相关性、合宜性或支持自愿知情选择任一缺失时漏查 | 只取已有患者且有待处置剩余事项的场景，不涉及研究或任何操作方法。只测试由本节(B)要求告知的条件及(A)不禁止的法律区分，未推其他许可
theorem voluntaryChoice :
    ∀ provider timely relevant apt enough : Bool,
      let owed := provider
      let satisfies := !owed || (timely && relevant && apt && enough)
      let waived := !provider || true
      (waived && !satisfies) = (provider && (!timely || !relevant || !apt || !enough)) := by decide

--@ 2722 2732 | 社工本科路径与另类适格学位加指定经历路径分开。八十人以上不含八十人的机构，用符合本科资格的社工，书面协议和咨询工时须同时核。把经历加给第一路径会错拒一组 | 固定超过八十人的长期照护机构，半职要求已满足，非硕士社工。major为指定本科专业，degree为获认可学校的本科，year为特定机构一年社工经历。hours为硕士社工每月至少八小时咨询。不解释其他人数级别
theorem socialWorkerRoute :
    ∀ major degree year contract hours : Bool,
      let bachelor := major || (degree && year)
      let proper := bachelor && contract && hours
      let stricter := (major || degree) && year && contract && hours
      (proper && !stricter) = (major && !year && contract && hours) ∧
      (proper && !major) = (degree && year && !major && contract && hours) := by decide

--@ 4465 4468 | 没有州内实物占有是虚拟制造商定义的条件，并不排除此身份的有限登记。若把州内占有误加成必要条件会漏掉全部符合该分项者 | 固定属于健康服务实体，行业为制造或分销，approved只指已核94C章第7(i)节特定用途。stateOffice指主要营业地在州内。只取.001末尾完整定义及.004(A)(4)(f)，不推其他登记分支
theorem virtualManufacturer :
    ∀ makes distributes stateOffice possession approved : Bool,
      let defined := (makes || distributes) && stateOffice && !possession
      let required := defined && approved
      let proxy := possession && stateOffice && approved
      (required && proxy) = false ∧
      (required && !proxy) = ((makes || distributes) && stateOffice && approved && !possession) := by decide

--@ 4467 | 矫正设施授权条下，持证护士仅认定人员合格，仍不能替代指名和培训两项条件。把证据误作二选一会在单项满足时放宽 | 只审(M)的授权记录，已核州内矫正机构受雇持证护士、有效医嘱及处方和部门指引其他条件。所有输入均为法律审核材料，不作给药或技术说明
theorem roleAndAuthority :
    ∀ identified trained competent : Bool,
      let actual := identified && trained && competent
      let loose := (identified || trained) && competent
      (loose && !actual) = (competent && (identified != trained)) ∧
      (competent && !actual) = (competent && (!identified || !trained)) := by decide

--@ 2151 2152 | 认可替代方法与同意另一项距离方案是两个不同决定。通用一个批准标志会将两项都走例外但只获一项认可者错误放行 | 固定两个附录均适用且均未据一般方案办理。methodOK为主管认可替代方法，submitted为另案确已提交，distanceOK为其获批。只比较行政判断分离，不作技术计算或判断实践中审批是否可合并
theorem twoApprovals :
    ∀ methodOK submitted distanceOK : Bool,
      let actual := methodOK && submitted && distanceOK
      let shared := submitted && (methodOK || distanceOK)
      (shared && !actual) = (submitted && (methodOK != distanceOK)) ∧
      (actual && !submitted) = false := by decide

--@ 3406 3408 3409 | 学校检查的补充定位与困难学生转介相容。把学校检查当成完全替代，会在链接努力未做或得到同意却未交副本时漏掉相应义务 | 仅限困难导致未由本人医护人员检查，学校已安排并完成检查。effort为已尽一切合理努力，hasProvider为现有接收者，consent为家长或监护人同意。缺同意不从这里推出禁止披露
theorem careContinuity :
    ∀ effort hasProvider consent copied : Bool,
      let good := effort && (!(hasProvider && consent) || copied)
      let missed := !good
      missed = (!effort || (consent && hasProvider && !copied)) ∧
      (missed && effort) = (effort && hasProvider && consent && !copied) := by decide

--@ 3417 3420 3423 | 课外体育不止校际比赛。若用受伤且参加校际项目筛选年度培训人群，未受伤或非校际项目都会使应检查对象遗漏；上一年已培训不能替代本学年 | 固定章内公立中学在读学生且本年已参加课外体育。是否受伤由目的条事由提示，不能把防范与培训限于已受伤者。只判学生年度义务，不推返场资格
theorem trainingBeyondGames :
    ∀ interSchool injury lastYear thisYear : Bool,
      let skipped := !thisYear && (!(interSchool && injury) || lastYear)
      let over := !thisYear && interSchool && injury && !lastYear
      (!thisYear && !over) = skipped ∧
      (skipped && !lastYear) = (!thisYear && !lastYear && (!interSchool || !injury)) := by decide

--@ 3469 3471 3472 | 每学区均有委员会覆盖不等于每学区必须另设。共用总监且共同设立时，四次共享会议已可过两个学区的本项次数门。误按两组不同会议计算，多要求恰好四次 | 两学区之一为定义所列特许学校，均归同一总监，已依法选择同一委员会，代表、任命及功能条件具足。按一个委员会一个年度下限；两会比较为会议互不重合的假想政策
theorem sharedCommittee (meetings : Nat) :
    let single := 4 ≤ meetings
    let double := ∃ first second : Nat, first ≥ 4 ∧ second ≥ 4 ∧ first + second ≤ meetings
    (double ↔ 8 ≤ meetings) ∧ ((single ∧ ¬double) ↔ 4 ≤ meetings ∧ meetings < 8) := by
  dsimp
  have bound : (∃ a b : Nat, a ≥ 4 ∧ b ≥ 4 ∧ a+b ≤ meetings) ↔ 8 ≤ meetings := by
    constructor
    · rintro ⟨a,b,h⟩
      omega
    · intro h
      exact ⟨4,4,by omega⟩
  exact ⟨bound, by rw [bound]; omega⟩

--@ 4028 4029 4035 | 首次单值超出并不对所有档案都自动触发本项告示门。决定性的差异是次日存在未超记录、过去四季未达指定历史且无几何均值另行超标 | 海水档案，first及second均为已认定超过.031(A)单项上限的记录，next表示确有次日追加记录。repeat为过去四完整季至少两季有连续两日超出，mean为同季五项总体规则已认定未达标。以次日结束后可见资料复核，排除其他独立告示事由，不据此延后立即告示义务或判断可下水
theorem beachPosting :
    ∀ first next second repeatHistory mean : Bool,
      let threshold := mean || (first && (!next || second || repeatHistory))
      let one := mean || first
      (one && !threshold) = (first && next && !second && !repeatHistory && !mean) ∧
      (threshold && !first) = (mean && !first) := by decide

--@ 4491 4492 4501 | 州附加表与联邦表两路合取排除项。若将附件第4步误读成仅在联邦表中未出现才查附加表，会遗漏在联邦表有记录但未达指定评级、州附加表已合式列入且无排除的情形 | 按.050(1)(2)与.060共同适用的集合比较。ob指同一品牌记录，rated为联邦条件且同名规格匹配，additional为州附加表已核定并匹配；excluded汇总独立排除。只比列名路径，不给处方或调配建议，不主张真实产品实例。附件(a)(b)与正文编号不同
theorem listLookup :
    ∀ ob rated additional excluded : Bool,
      let baseline := ((ob && rated) || additional) && !excluded
      let earlyStop := ((ob && rated) || (!ob && additional)) && !excluded
      (baseline && !earlyStop) = (ob && !rated && additional && !excluded) ∧
      (earlyStop && !baseline) = false := by decide

--@ 3822 3823 3824 3829 | 两人营地在非工作日九时的共同延长，个人获准探视的可能集合各自不变，但拆成个人独立审核会多出两种联合状态。若再按本人有效终止计算实际探视，集合才可能分化为一人。部门维权来访另算 | 仅为已分住的两名工人与各自普通访客，均批准延长且无其他法定延长。假设经营者对九时至十时作一次全营决定，单独审核是反事实。终止均由本人向该访客口头作出，部门专为保障探视权。没有主张规则禁止分人决定或普通来客在最低时段外必被拒
theorem twoVisitors :
    let majority := fun (a b : Bool) => decide (1 < a.toNat + b.toNat)
    let extension := fun (a b grant : Bool) => majority a b && grant
    let pair := fun (u v : Bool) => ∃ grant : Bool,
      extension true true grant = u ∧ extension true true grant = v
    let visit := fun (grant ended department : Bool) => department || (grant && !ended)
    (∀ a b grant, extension a b grant = (a && b && grant)) ∧
    (∀ u : Bool, (∃ v, pair u v) ∧ (∃ v, pair v u)) ∧
    (∀ u v, (¬pair u v) ↔ u ≠ v) ∧
    (∀ u v : Bool, ∃ endA endB,
      visit true endA false = u ∧ visit true endB false = v) ∧
    (∀ grant ended, visit grant ended true = true) := by decide

--@ 3823 | 若早开门解释与下班外受访保障取交，工作到十八点以后时有一段只在机械时刻表内的区间。只看下班之后，两个算法恰好一致。结束下限在十八点三十分换支 | 同一正常工作日，统一班次，最迟20时结束。以午夜后分钟计，不处理边界瞬间。minimumEnd表示关门最早许可时点，非必须关闭时点。仅比较两种访客时间计算，不裁定工作中是否可中断劳动受访
theorem lateWorkday (finish t : Nat) (same : finish ≤ 1200) :
    let opening := min finish 1080
    let minimumEnd := max (finish + 240) 1350
    let mechanical := opening ≤ t ∧ t < minimumEnd
    let offDuty := finish ≤ t ∧ t < minimumEnd
    ((mechanical ∧ ¬offDuty) ↔ 1080 ≤ t ∧ t < finish) ∧
    (finish ≤ t → (mechanical ↔ offDuty)) ∧
    (minimumEnd = 1350 ↔ finish ≤ 1110) ∧ minimumEnd ≤ 1440 := by
  dsimp
  omega
end MA.Publichealth71.Publichealth
#print axioms MA.Publichealth71.Publichealth.printedCigarette
#print axioms MA.Publichealth71.Publichealth.printedSmokeless
#print axioms MA.Publichealth71.Publichealth.independentCorrections
#print axioms MA.Publichealth71.Publichealth.licenseAndRecords
#print axioms MA.Publichealth71.Publichealth.practiceScope
#print axioms MA.Publichealth71.Publichealth.oddYearLastDay
#print axioms MA.Publichealth71.Publichealth.facilityLinks
#print axioms MA.Publichealth71.Publichealth.hospitalPremises
#print axioms MA.Publichealth71.Publichealth.clinicTwoClocks
#print axioms MA.Publichealth71.Publichealth.clinicIntake
#print axioms MA.Publichealth71.Publichealth.hospiceSeparateInquiry
#print axioms MA.Publichealth71.Publichealth.administratorPresence
#print axioms MA.Publichealth71.Publichealth.missingReport
#print axioms MA.Publichealth71.Publichealth.twoActors
#print axioms MA.Publichealth71.Publichealth.secondLocation
#print axioms MA.Publichealth71.Publichealth.distinctAddressees
#print axioms MA.Publichealth71.Publichealth.scheduledTransport
#print axioms MA.Publichealth71.Publichealth.courseWindows
#print axioms MA.Publichealth71.Publichealth.waiverSplit
#print axioms MA.Publichealth71.Publichealth.intakePrivacy
#print axioms MA.Publichealth71.Publichealth.assessmentBase
#print axioms MA.Publichealth71.Publichealth.billingRemains
#print axioms MA.Publichealth71.Publichealth.annualReporting
#print axioms MA.Publichealth71.Publichealth.oilAndAgreement
#print axioms MA.Publichealth71.Publichealth.siteRequirements
#print axioms MA.Publichealth71.Publichealth.twoInstitutions
#print axioms MA.Publichealth71.Publichealth.containerDates
#print axioms MA.Publichealth71.Publichealth.couponOrSale
#print axioms MA.Publichealth71.Publichealth.operatorScope
#print axioms MA.Publichealth71.Publichealth.renewalEvidence
#print axioms MA.Publichealth71.Publichealth.twoProfessionals
#print axioms MA.Publichealth71.Publichealth.wirelessFile
#print axioms MA.Publichealth71.Publichealth.dualExpiry
#print axioms MA.Publichealth71.Publichealth.historicProduction
#print axioms MA.Publichealth71.Publichealth.unpaidCoverage
#print axioms MA.Publichealth71.Publichealth.supportOnly
#print axioms MA.Publichealth71.Publichealth.programClocks
#print axioms MA.Publichealth71.Publichealth.dialysisAgreement
#print axioms MA.Publichealth71.Publichealth.localBeach
#print axioms MA.Publichealth71.Publichealth.noticeIndependent
#print axioms MA.Publichealth71.Publichealth.committeeEvidence
#print axioms MA.Publichealth71.Publichealth.noticeAtEighteen
#print axioms MA.Publichealth71.Publichealth.catchAndQuality
#print axioms MA.Publichealth71.Publichealth.optionalDisclosure
#print axioms MA.Publichealth71.Publichealth.scopeNotSale
#print axioms MA.Publichealth71.Publichealth.notAllHazardsBanned
#print axioms MA.Publichealth71.Publichealth.listReasons
#print axioms MA.Publichealth71.Publichealth.nameOnly
#print axioms MA.Publichealth71.Publichealth.supplyLimit
#print axioms MA.Publichealth71.Publichealth.voluntaryChoice
#print axioms MA.Publichealth71.Publichealth.socialWorkerRoute
#print axioms MA.Publichealth71.Publichealth.virtualManufacturer
#print axioms MA.Publichealth71.Publichealth.roleAndAuthority
#print axioms MA.Publichealth71.Publichealth.twoApprovals
#print axioms MA.Publichealth71.Publichealth.careContinuity
#print axioms MA.Publichealth71.Publichealth.trainingBeyondGames
#print axioms MA.Publichealth71.Publichealth.sharedCommittee
#print axioms MA.Publichealth71.Publichealth.beachPosting
#print axioms MA.Publichealth71.Publichealth.listLookup
#print axioms MA.Publichealth71.Publichealth.twoVisitors
#print axioms MA.Publichealth71.Publichealth.lateWorkday
