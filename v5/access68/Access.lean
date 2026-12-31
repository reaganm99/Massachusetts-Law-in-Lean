import Std
namespace MA.Access68.Access
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151B/Section4
-- https://www.mass.gov/regulations/101-CMR-30700-rates-for-psychiatric-day-treatment-center-services
-- https://www.mass.gov/regulations/101-CMR-31500-rates-for-vision-care-services-and-ophthalmic-materials
-- https://www.mass.gov/regulations/101-CMR-31600-rates-for-surgery-and-anesthesia-services
-- https://www.mass.gov/regulations/101-CMR-32000-rates-for-clinical-laboratory-services
-- https://www.mass.gov/regulations/101-CMR-32100-rates-for-homeless-medical-respite-services
-- https://www.mass.gov/regulations/101-CMR-32200-rates-for-durable-medical-equipment-oxygen-and-respiratory-therapy-equipment
-- https://www.mass.gov/regulations/101-CMR-34500-rates-for-temporary-nursing-services
-- https://www.mass.gov/regulations/101-CMR-36200-rates-for-community-support-program-services
-- https://www.mass.gov/regulations/101-CMR-44400-rates-for-certain-substance-use-disorder-services
-- https://www.mass.gov/regulations/104-CMR-2600-organizational-structure-and-citizen-participation
-- https://www.mass.gov/regulations/104-CMR-2700-licensing-and-operational-standards-for-mental-health-facilities
-- https://www.mass.gov/regulations/104-CMR-3100-human-subject-research-authorization-and-monitoring
-- https://www.mass.gov/regulations/104-CMR-3300-designation-and-appointment-of-qualified-mental-health-professionals
-- https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
-- https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
-- https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities
-- https://www.mass.gov/regulations/112-CMR-600-criminal-offender-record-checks
-- https://www.mass.gov/regulations/1141-CMR-3900-chronic-and-rehabilitation-publicly-assisted-rates-of-payment-and-the-fee-for-residential-alcoholism-treatment-programs
-- https://www.mass.gov/regulations/120-CMR-20000-parole-eligibility
-- https://www.mass.gov/regulations/120-CMR-30200-rescission-of-parole-date
-- https://www.mass.gov/regulations/129-CMR-200-uniform-reporting-system-for-health-care-claims-data-sets
-- https://www.mass.gov/regulations/130-CMR-433000-physician-services

--@ 2821 | 长护持照者申报内容变化旧库为三十日，1588号公报财务变化特限两日。按更新特款变窄恰为财务变动后第三至三十日 | 固定库153.011与公报153.012。变动均属旧应申报事项，排新签文件另交，已按规定报告，日差按整日
theorem financialUpdate (financial : Bool) (days : Nat) :
    let oldWindow := days ≤ 30
    let next := days ≤ if financial then 2 else 30
    (next → oldWindow) ∧ ((oldWindow ∧ ¬ next) ↔ financial ∧ 3 ≤ days ∧ days ≤ 30) := by
  cases financial <;> simp <;> omega

--@ 2822 2824 | 无法证明法律能力足以支持不适任路径，错过整改期限只有同时证明无失职与已善意尝试才排除该项，不能排除另一项 | 固定库153.012(A)(1)与.014(A)(B)，取已作不适任认定的切片，机关对已提交证明另行认可。仅可据以行动，不推必然处分
theorem independentCounts :
    let f := fun (capable late noNeglect effort : Bool) =>
      (!capable, late && !(noNeglect && effort), !capable || (late && !(noNeglect && effort)))
    f false true true true = (true,false,true) ∧ f true true true false = (false,true,true) ∧
    f true true false true = (false,true,true) ∧ f true true true true = (false,false,false) := by decide

--@ 2826 | 新版(A)把暂停列入首轮立即书面告知，(B)原列拒绝与撤销在迫近转移时有第二轮，简易暂停的机关转移通知另看条件允许 | 固定库与公报同号153.017。A为要求业主或持照者发通知，B只取明文触发且不推其他路径不用再通知，C按有能力完整履行作二分，假定受领人有能力
theorem noticeLayers :
    let f := fun (denialOrRevocation summary impending feasible : Bool) =>
      (denialOrRevocation,denialOrRevocation || summary,denialOrRevocation && impending,
        summary && feasible)
    f false true true false = (false,true,false,false) ∧ f false true true true = (false,true,false,true) ∧
    f true false true true = (true,true,true,false) ∧ f true false false true = (true,true,false,false) := by decide

--@ 2825 2827 31789 | 限收书面令申诉本身不停止执行。按州法七日和规章十四日单独审时，第八至十四日仅过后者。并取两门时十四日冗余 | 固定库153.015(D)转.018(D)，公报.015(E)转.029(G)，与§71(n)(3)(5)(6)对读。已收令且同一书面申请满足两种形式，未计特殊顺延。并取为假设，不裁晚申请可否受理
theorem appealInterval (d : Nat) :
    let act := d ≤ 7
    let reg := d ≤ 14
    ((reg ∧ ¬act) ↔ 8 ≤ d ∧ d ≤ 14) ∧ ((act ∧ reg) ↔ act) ∧
    (let active := fun (pending rescinded : Bool) => (pending, !rescinded)
     active true false = (true,true) ∧ active false false = (false,true)) := by
  exact ⟨by omega,by omega,by decide⟩

--@ 2829 2833 2836 | 同一有列明定罪而拟增床的持照者，在无十年一般禁业等障碍下，旧五年与新十年扩张禁令分歧要求已满五未满十、无特许、尚未增过且本次至多十二床 | 以定罪日起完整年数为两版平行比较，不溯及。generalBan含经听证不适任及撤拒等153.020事项。仅一次扩额通道，意向、建筑与需求审批均足，非自动准予
theorem expansionWindow (years count : Nat) (exceptional used generalBan : Bool) :
    let can := fun (duration : Nat) =>
      generalBan = false ∧ used = false ∧ 1 ≤ count ∧ count ≤ 12 ∧
      (duration ≤ years ∨ exceptional = true)
    (can 10 → can 5) ∧ ((can 5 ∧ ¬can 10) ↔
      5 ≤ years ∧ years < 10 ∧ exceptional = false ∧ used = false ∧
      generalBan = false ∧ 0 < count ∧ count ≤ 12) := by
  cases exceptional <;> cases used <;> cases generalBan <;> simp <;> omega

--@ 2829 2833 | 仅经正式和解获准续照不解除针对列明定罪的扩张限制。公共卫生委员会明许扩张亦不当然消灭另一独立十年一般禁业，期满仍须证明实质变化 | 固定库153.020及.024(D)，限持照者本人，适格定罪与另经听证不适任结论分时钟，查两种消极障碍。期满证明须足以表明适任且负责
theorem distinctDisabilities :
    let f := fun (conviction hearing : Nat) (permitted changed : Bool) =>
      let existing := decide (10 ≤ hearing) && changed
      let expand := permitted || decide (5 ≤ conviction)
      (existing,expand,existing && expand)
    f 4 12 false true = (true,false,false) ∧ f 4 8 true true = (false,true,false) ∧
    f 5 10 false false = (false,true,false) ∧ f 5 10 false true = (true,true,true) := by decide

--@ 2830 2837 2840 | 申请已收即可无预告检查，按申请经营张贴最近许可证与申请副本也不产生转让权或异址效力 | 限依法按申请经营或普通现执照，检查者已指定，公示栏与检查证书其他要求已足。第三列只查执照本人和地点，不推该申请获准
theorem visibleLicense :
    let f := fun (filed current last copy holder building : Bool) =>
      (filed || current, if filed then last && copy else current,current && holder && building)
    f true false true true true true = (true,true,false) ∧
    f true false true false true true = (true,false,false) ∧
    f false true false false false true = (true,true,false) ∧
    f false true false false true false = (true,true,false) := by decide

--@ 2834 2835 | 仅有第四级照护资质不得在名称用Nursing。多级分类各须可识别单元；名称再含Rehabilitation还须相应照护和书面准字 | 固定第四级或拟增第三级，变更书面同意、名称变更核准及其他条件均另足。首列只查多级分类，第二列按拟定分类审两个用词，不推已经获照
theorem nameGate :
    let f := fun (addThird separateUnit treat permission : Bool) =>
      (!addThird || separateUnit,addThird && treat && permission)
    f false true true true = (true,false) ∧ f true false true true = (false,true) ∧
    f true true true false = (true,false) ∧ f true true true true = (true,true) := by decide

--@ 2838 2839 | 特别项目先需书准，新豁免须困苦、无损、补偿或可接受项目并有书证；旧豁免在不达一般使用要求时须有副本且仍有效 | 仅未许可区域租用，未涉已许可区域。无损合并健康安全及照护容量。新豁免为权限非取得，第三列为旧准明确覆盖且遵守条件
theorem spaceWaiver :
    let f := fun (hard safe compensate accepted approved writing copy standing : Bool) =>
      (accepted && approved, hard && safe && (compensate || (accepted && approved)) && writing,copy && standing)
    f true true false true false true true true = (false,false,true) ∧
    f true true true false false true false true = (false,true,false) ∧
    f true false true true true true true false = (true,false,false) ∧
    f true true false true true true true false = (true,true,false) := by decide

--@ 2832 | 拟关闭前三个时点相互制约，初报和听证分别满足一百二十与九十日仍可能漏掉会前十四日通知。表格合格且通知晚于初报时可留的最长间隔为十六日 | 仅初报恰提前120天，无例外豁免，现场、草案、送达人均符合。时间为初报后经过天数。错过须再排并顺延，不将其他六十日文字作提前许可
theorem closureInterval (notice : Nat) :
    ((∃ hearing : Nat, notice + 14 ≤ hearing ∧ hearing + 90 ≤ 120) ↔ notice ≤ 16) ∧
    (17 + 14 > (30:Nat)) ∧ 30 + 90 ≤ (120:Nat) := by
  exact ⟨by constructor; · rintro ⟨h,e,k⟩; omega
            · intro n; exact ⟨30,by omega⟩,by decide⟩

--@ 2832 | 关闭转移只有两日可选且无增额批准，部分排程可补全恰为已排两日分别不超五且总人数不超十。总数六至十时观察至多五人看不出限额，六人同日则失败 | 持照机构已获关闭日期及方案批准，人员资源足且所有其他个别条件、预告期均合规。未获超五特批，每人恰一次，两日均可。只测两日内安排，不推限额使关闭不可能
theorem transferCompletion (left right rest : Nat) :
    ((∃ u v : Nat, u+v = rest ∧ left+u ≤ 5 ∧ right+v ≤ 5) ↔
      left ≤ 5 ∧ right ≤ 5 ∧ left+right+rest ≤ 10) ∧
    (left+right ≤ 5 → left+right+rest ≤ 10 →
      ∃ u v : Nat, u+v = rest ∧ left+u ≤ 5 ∧ right+v ≤ 5) ∧
    (¬∃ u v : Nat, u+v = rest ∧ 6+u ≤ 5 ∧ v ≤ 5) := by
  have fill (h : left ≤ 5 ∧ right ≤ 5 ∧ left+right+rest ≤ 10) :
      ∃ u v : Nat, u+v = rest ∧ left+u ≤ 5 ∧ right+v ≤ 5 := by
    exact ⟨min rest (5-left),rest - min rest (5-left),by omega⟩
  refine ⟨⟨?_,fill⟩,?_,?_⟩
  · rintro ⟨u,v,h⟩; omega
  · exact fun p q => fill (by omega)
  · rintro ⟨u,v,h⟩; omega

--@ 6541 6542 6543 6545 | 旧理赔章中，达到二千名本州受保人只改变报送频率，二十五万美元保费以下豁免独立。单项视力险与综合险所含视力项目分流 | 2009年7月17日版。限同时为承保机构与第三方付款人，州内签单且成员为州民，保费为年度州内意健险美元，计数为本州受保人，不含其他豁免，零为该理赔不触发
theorem carrierBands :
    let f := fun (date premiums lives : Nat) (standalone : Bool) =>
      if 20090717 ≤ date ∧ 250000 ≤ premiums ∧ standalone = false then
        if 2000 ≤ lives then 12 else 4
      else 0
    f 20100101 249999 2000 false = 0 ∧ f 20100101 250000 1999 false = 4 ∧
    f 20100101 250000 2000 false = 12 ∧ f 20100101 250000 2000 true = 0 ∧
    f 20090716 500000 3000 false = 0 := by decide

--@ 6543 6548 | 小额付款人的理赔和两类调查豁免不自动消灭注册，三份文件可同介质但仍须分开并标明 | 旧制，完整承保机构，调查已采集、均属州民本州保单。第二列只验证未豁免者所交文件分离与标记，容量足且使用合规非邮件介质
theorem exemptionScope :
    let f := fun (premium : Nat) (separate same label : Bool) =>
      let required := decide (250000 ≤ premium)
      ((true,required,required,required), !required || (separate && (!same || label)))
    f 249999 false true false = ((true,false,false,false),true) ∧
    f 250000 false true true = ((true,true,true,true),false) ∧
    f 250000 true true false = ((true,true,true,true),false) ∧
    f 250000 true true true = ((true,true,true,true),true) := by decide

--@ 6544 6546 | 第三方种族民族语言资料须成员或监护人自报并附收集取得计划，委员会处理分析合同的保密保障另判 | 旧制，同一资料同时交委员会签约处理。另计属于66A个人数据时的行政机制要求，不推通过数据门就能披露
theorem memberControl :
    let f := fun (member guardian plan personal assurances : Bool) =>
      ((member || guardian) && plan,personal,assurances)
    f false true true true false = (true,true,false) ∧ f false true false true true = (false,true,true) ∧
    f false false true false true = (false,false,true) ∧ f true false true true true = (true,true,true) := by decide

--@ 6545 6546 | 被退件须十日内重交，另接不符通知要求六十日内订正。若同一日办结且不提前，两个截止日谁先到取决于两起算点相距五十日 | 旧制，分别收到退件与带有具体字段的不符通知。只比截止日先后，未必两项都适用，不推处罚自动发生
theorem correctionClock (returned notified : Nat) :
    (returned+10 ≤ notified+60 ↔ returned ≤ notified+50) ∧
    ((∃ day : Nat, notified ≤ day ∧ returned ≤ day ∧ day ≤ notified+60 ∧ day ≤ returned+10) ↔
      returned ≤ notified+60 ∧ notified ≤ returned+10) := by
  refine ⟨by omega,⟨?_,?_⟩⟩
  · rintro ⟨d,h⟩; omega
  · intro g; exact ⟨max returned notified, by omega⟩

--@ 6545 | 书面催告收件后两周仍无正当理由迟报可按周罚，一年五万上限会使边际周罚归零 | 已发生书面催告事由，限年内已计及新增可计完整周，按每周千元满额示意。周数口径另给，不定首周起算或当然征罚
theorem annualCeiling (weeks previous : Nat) :
    let bill := fun k => min 50000 (1000 * (previous + k))
    (bill (weeks + 1) = bill weeks ↔ 50 ≤ previous + weeks) ∧
    (let gate := fun (elapsed : Nat) (cause : Bool) => 14 < elapsed ∧ cause = false
     ¬gate 14 false ∧ gate 15 false ∧ ¬gate 30 true) := by
  dsimp; exact ⟨by omega,by decide⟩

--@ 6547 | 数据项不用、未采集或不可可靠推导任一可触发指明具体项的通知，通知后免填而年度努力报告仍在 | 旧制，未采集要求承保人与分包者均未记录，不代表任一字段均可拒绝填写。只核所列例外及报告
theorem missingField :
    let f := fun (used captured subCaptured reliable identified : Bool) =>
      let basis := !used || (!captured && !subCaptured) || !reliable
      (basis, basis && identified,basis && identified)
    f true false true true true = (false,false,false) ∧ f true false false true false = (true,false,false) ∧
    f true false false true true = (true,true,true) ∧ f true true true false true = (true,true,true) ∧
    f false true true true true = (true,true,true) := by decide

--@ 7217 7223 7224 7227 | EPSDT对已获事前授权的必要服务可不受本章服务限制，授权不能补足会员资格或完整记录 | 只查本章列明且须事前授权的医师项目，符合必要性，已核保险先付等。输入为会员资格、EPSDT资格、事先取得许可、记录完整和超服务限制。保留其他收款前提
theorem priorCoverage :
    let f := fun (member early prior records over : Bool) =>
      member && prior && records && (early || !over)
    f true true true true true = true ∧ f true false true true true = false ∧
    f true true false true true = false ∧ f true true true false false = false ∧
    f false false true true false = false ∧ f true false true true false = true := by decide

--@ 7219 7220 | 有表价与实际可付不同，固定医学项目转317，双重酬金另排，受薪住院人员下班且在雇主和轮训单位之外的补充收入另判 | 仅医师医学表，第一列为额表章号，第二列仅核机构双付与受薪见习身份，排其他禁付。下班补充分支无重酬
theorem rateAndExclusion :
    let f := fun (duplicate training offDuty employer rotation : Bool) =>
      (317,!duplicate && (!training || (offDuty && !employer && !rotation)))
    f true false false false false = (317,false) ∧ f false true true false false = (317,true) ∧
    f false true true false true = (317,false) ∧ f false true false false false = (317,false) := by decide

--@ 7221 7225 | 逐项审价在一般报告之外还有支持材料，标记为逐项的手术另需手术记录，未列码服务仅触发一般报告不等于逐项审价 | 分别考察三种附件义务，材料可重合，合格出院小结可作一般报告，机关审查充分性另判
theorem claimReports :
    let f := fun (reportFlag individualized unlisted surgical : Bool) =>
      (reportFlag || individualized || unlisted,individualized,surgical && individualized)
    f false false true true = (true,false,false) ∧ f false true false true = (true,true,true) ∧
    f false true false false = (true,true,false) ∧ f false false false true = (false,false,false) := by decide

--@ 7222 | 仅专业部分与两项合报可选，仅技术部分不可。诊所内合报须本人专业投入、设备自有或租用、技术自供或雇员提供 | 同一医师，适用一般部分规则，排特定项目其他禁限，未申报排除
theorem components :
    let f := fun (work equipment supplies prof tech : Bool) =>
      work && prof && (!tech || (equipment && supplies))
    f true true true false true = false ∧ f true false false true false = true ∧
    f true true true true true = true ∧ f false true true true true = false ∧
    f true false true true true = false := by decide

--@ 7216 7230 7233 | 转诊不产生会诊，住院非主治会诊按每病例一次初诊后续复诊。非会诊的另一医师则需另证必要性及随单说明 | 不同服务日且不涉手术包。第三列是非会诊必要服务的送审材料门，未保证付款
theorem consultation :
    let f := fun (requested referral initialUsed necessary note : Bool) =>
      let consultation := requested && !referral
      (consultation && !initialUsed,consultation && initialUsed,!consultation && necessary && note)
    f true true false true true = (false,false,true) ∧ f true false true true true = (false,true,false) ∧
    f true false false false false = (true,false,false) ∧ f false false false true false = (false,false,false) := by decide

--@ 7228 7229 7232 | 诊所与医院门诊各按每医师每日一次，而家访的日限按每会员。分医师核与总量核不一致恰为两医师各有一次 | 同会员同日，逐场景比较两个医生的就诊次数。无EPSDT等排除、无额外处理、无不同付款对象重复申报，按家访句未列每医师作总量读
theorem visitScope (a b : Nat) :
    let office := a ≤ 1 ∧ b ≤ 1
    let outpatient := a ≤ 1 ∧ b ≤ 1
    let home := a + b ≤ 1
    ((office ∧ outpatient ∧ ¬home) ↔ a = 1 ∧ b = 1) ∧
      (home → office ∧ outpatient) := by dsimp; omega

--@ 7231 | 护理机构与休养院普通月访限一次，紧急例外不取消同月必要复诊改按后续照护申报 | 限同一会员，首列为访问次数门，第二列是必要复诊的代码类别义务。假设入住手续另足
theorem restVisits :
    let f := fun (count : Nat) (emergency follow : Bool) =>
      (decide (count ≤ 1) || emergency,follow)
    f 2 false true = (false,true) ∧ f 2 true true = (true,true) ∧
    f 2 true false = (true,false) ∧ f 1 false false = (true,false) := by decide

--@ 7235 7236 7237 | 产科逐项计价始终可选，包价必须是主提供方且达六次产前、分娩、一次产后。额外服务单列 | 全程服务均属给付范围，主方亲做或依规则协调。不含助产士主责而医师剖宫产混合路径，输出为逐项可选与包价可选，不同时领
theorem obstetricClaim :
    let f := fun (primary delivery extra : Bool) (pre post : Nat) =>
      (true,primary && delivery && !extra && decide (6 ≤ pre ∧ 1 ≤ post))
    f true true false 6 1 = (true,true) ∧ f true true false 5 2 = (true,false) ∧
    f false true false 7 1 = (true,false) ∧ f true false false 6 1 = (true,false) ∧
    f true true true 6 1 = (true,false) ∧ f true true false 7 0 = (true,false) := by decide

--@ 7226 7241 7242 | 未满21岁治疗适用CANS初评及九十日更新，医师或精神专科护理师每次合规评估另有数据申报义务 | 限个人、团体或家庭治疗，其他资格及每两年认证有效，第二列按持续复核周期判断是否逾期，第三列为已做指定评估应报。21以上例未做该评估
theorem reviewData :
    let f := fun (age days : Nat) (physician pcns done : Bool) =>
      let needed := (physician || pcns) && decide (age < 21)
      (needed,needed && decide (90 < days),(physician || pcns) && done)
    f 20 90 true false true = (true,false,true) ∧ f 20 91 false true false = (true,true,false) ∧
    f 21 90 true false false = (false,false,false) ∧ f 20 60 false true true = (true,false,true) := by decide

--@ 7248 7228 | 戒烟咨询十二个月无预批最多十六次，初次咨询合计限两次。合格同日诊所双报例外不放宽累计上限 | 个别和团体合并，初次为其中子集。每次时长及监督要求另足，第三列核同日一般排除的特例，非建议次数或治疗
theorem sessionCap :
    let f := fun (individual group first : Nat) (qualifies : Bool) =>
      (decide (individual + group ≤ 16),decide (first ≤ 2),qualifies)
    f 8 8 2 true = (true,true,true) ∧ f 9 8 2 true = (false,true,true) ∧
    f 7 9 3 true = (true,false,true) ∧ f 7 7 1 false = (true,true,false) := by decide

--@ 7256 7228 | 未满二十一岁涂氟加报诊费须非唯一项目，同址还须能独立识别的显著诊察，仅有另一项目不够 | 同一医师，州法权限、培训证明、时限均足。排其他同日例外、儿童特别豁免和重复访问，仅看可合报门
theorem addVisit :
    let f := fun (age : Nat) (sole separate : Bool) => decide (age < 21) && !sole && separate
    f 20 false true = true ∧ f 20 true false = false ∧ f 20 false false = false ∧
    f 21 false true = false := by decide

--@ 1493 | 其他办公室的指定为可变项，不代替中央、区域办公室和可说明本州服务取得方式的资源指南 | 只核组织必要项与定期指南两项内容，无特定发布日期
theorem guideCoverage :
    let f := fun (head area additional map routes : Bool) =>
      (head && area,additional,map && routes)
    f true true false true true = (true,false,true) ∧ f true false true true true = (false,true,true) ∧
    f true true true true false = (true,true,false) := by decide

--@ 1508 1509 | 普通探视暂停限风险门且须告知权益官，同一事实不能把该款暂停权直接移给律师会面。负责事实调查者不能兼任冲突职务 | 分别核27.13(6)(c)与(e)，主任依既往行使情况认定近期严重风险且更少限制方案徒劳。实施暂停时须通知，权益官冲突另核。其他权源未判
theorem visitor :
    let f := fun (ordinary risk futile imposed investigator : Bool) =>
      (ordinary && risk && futile,ordinary && imposed,!investigator)
    f true true true true false = (true,true,true) ∧
    f false true true false false = (false,false,true) ∧
    f true true false false true = (false,false,false) ∧
    f true true true true true = (true,true,false) := by decide

--@ 1509 | 权益委员会多数按成员去重，消费者同时为倡导者时逐身份加总会误放。利益书面通知并非该条自动扣票 | 机构由部门运营，成员限消费者、倡导者与无列明身份者，双方重合仅数一次，无第三类亲属。未评价其他回避要求
theorem committeeUnion (total consumers advocates overlap : Nat)
    (real : overlap ≤ consumers ∧ overlap ≤ advocates ∧ consumers+advocates ≤ total+overlap) :
    let person := total < 2*(consumers+advocates-overlap)
    let tags := total < 2*(consumers+advocates)
    (person → tags) ∧ ((tags ∧ ¬person) ↔
      total < 2*(consumers+advocates) ∧ 2*(consumers+advocates) ≤ total+2*overlap) ∧
    (tags ∧ ¬person → 0 < overlap) ∧
    (let reported := fun (interest writing : Bool) => !interest || writing
     reported true false = false ∧ reported true true = true) := by
  dsimp; exact ⟨by omega,by omega,by omega,by decide⟩

--@ 1510 | 未经许可离场，列明司法类别或指定民事类别且高危立即归类，其他取合理等待与午夜点的较早者 | 限本条列明两类部门机构患者、仍未归，分钟为距离场时间，合理期限由有权者确定。未建模返回与后续通知
theorem absence :
    let f := fun (forensic high : Bool) (deadline midnight : Nat) =>
      if forensic || high then 0 else min deadline midnight
    f false false 70 30 = 30 ∧ f false false 20 120 = 20 ∧
    f true false 90 80 = 0 ∧ f false true 90 80 = 0 := by decide

--@ 1559 1561 1562 | 部门合同机构或部门披露私密资料任一可触发前置审查；涉及未成年人时经验与知识必须同一委员兼有，不能拆给两人 | 仅人类受试者权利审批，无其他范围门，董事会仅列两名可能适格者，另有成员且其他构成已足。使命判断和事先批准独立条件，输出为所选门
theorem ethicsSeat :
    let f := fun (site disclosure mission prior knowA expA knowB expB : Bool) =>
      let childMember := (knowA && expA) || (knowB && expB)
      (site || disclosure, mission && prior && childMember, (knowA || knowB) && (expA || expB))
    f true false true true true false false true = (true,false,true) ∧
    f false true true true false false true true = (true,true,true) ∧
    f true true false true true true true false = (true,false,true) ∧
    f true true true false false true true true = (true,false,true) := by decide

--@ 1560 1563 | 不能自主合法同意者即使代表书面同意，本人非言语反对也必须停止。自愿同意文件门与停止命令相互独立 | 仅直接参与者的拒绝权，排正式豁免，已评估理解能力并告知服务不与参与挂钩。反对为参与后的本人表示，不推无反对即可继续
theorem objection (incapable own surrogate verbal gesture : Bool) :
    let document := if incapable then surrogate else own
    let stop := verbal || gesture
    (document = true ∧ stop = true ↔
      ((incapable ∧ surrogate) ∨ (¬incapable ∧ own)) ∧ (verbal ∨ gesture)) ∧
    (incapable → surrogate → gesture → document = true ∧ stop = true) := by
  cases incapable <;> simp <;> grind

--@ 1575 1576 | 同一持证医师具备提出申请的身份不当然具备批准权限，后者还需获指定。专科资格与半年训练是指定资历的替代入口 | 限c.112 §2医师，医疗工作人员、普通指定无特别豁免。仅区分§12(a)和(b)资格，法定表格、理解要求及其他实体前提另核，不断言应收治
theorem roleNotMerged :
    let f := fun (board monthsOK enrolled privilege designated : Bool) =>
      let credentials := (board || monthsOK || enrolled) && privilege
      (true,credentials,credentials && designated)
    f true false false true false = (true,true,false) ∧
    f false true false true true = (true,true,true) ∧
    f false false true true true = (true,true,true) ∧
    f true true false false false = (true,false,false) := by decide

--@ 1577 1578 | CJCC二级有效证可视同取得指定，一级不能靠此项；三年期满前两个月完成续证证明不等于已经续证 | 只看33.03(18)与33.04(2)(a)的凭证入口，固定无其他指定。月为完整相对月，续期申请按时另核，不采用有争议的候选人外部转引
theorem deemedQualification :
    let f := fun (second : Bool) (elapsed submitted : Nat) (renewed : Bool) =>
      (decide (submitted + 2 ≤ 36),second && (decide (elapsed < 36) || renewed))
    f true 35 34 false = (true,true) ∧ f true 36 34 false = (true,false) ∧
    f false 24 34 false = (true,false) ∧ f true 35 35 false = (false,true) ∧
    f true 36 34 true = (true,true) := by decide

--@ 5982 5983 5985 5987 | 历史康复院费表适用于公共援助负担一部分的合格门诊，1997财年沿用既有成本费用比。禁止把原价或复制支付无条件加回 | 仅自1996年10月1日适用的历史表，排另定或直接合同、特殊机构及上限启动。基准财年1993审后成本60收费100，分母非零，无调减及合同替代。金额示意
theorem historicCare :
    let f := fun (date price : Nat) (aid duplicate : Bool) =>
      if 19961001 ≤ date ∧ aid ∧ duplicate = false then some (price*60/100) else none
    f 19961001 150 true false = some 90 ∧ f 19960930 150 true false = none ∧
    f 19961001 150 false false = none ∧ f 19961001 150 true true = none := by decide

--@ 5984 | 纸质、电子与审计报表副本分别核，若已施行累计调减，连续不交达十档封顶，换年度不能绕过既有降价 | 仅历史计价，累计档数为已认定输入，非断言每案必罚。原日费一百单位，年度更价时仍未完全补交
theorem incompleteAdjustment (steps candidate : Nat) :
    let held := 100 - min 50 (5*steps)
    (held = 50 ↔ 10 ≤ steps) ∧ (min held candidate = candidate ↔ candidate ≤ held) ∧
    (let copies := fun (paper electronic audit : Nat) => 2 ≤ paper ∧ 1 ≤ electronic ∧ 2 ≤ audit
     copies 2 1 2 ∧ ¬copies 3 0 2 ∧ ¬copies 2 2 1) := by
  dsimp; exact ⟨by omega,by omega,by decide⟩

--@ 5988 | 所有非比例负担调整先过住院日百分之一门，总款不超过合格成本扣两类实付的余额 | 固定历史年总住院一万天，合格成本1000，Medicaid已付600、无险者已付100，额外款按各类型合计。只核必要条件
theorem dshCeiling :
    let f := fun (medDays one two : Nat) =>
      decide (10000 ≤ 100*medDays ∧ one+two+600+100 ≤ 1000)
    f 99 1 1 = false ∧ f 100 150 150 = true ∧ f 100 151 150 = false := by decide

--@ 5989 | 无关调价请求可并项，合计须严格超过1%而每项允许恰0.1%。两项都未独立过门却可合并的充要条件 | 总病人照护成本10000单位。两项均有法定依据、必要性、时点与费用证明，未含基年，计入条件非必准
theorem groupedRequests (i j : Nat) :
    let single := fun n => 100 < n
    let pooled := 10 ≤ i ∧ 10 ≤ j ∧ 100 < i+j
    ((pooled ∧ ¬single i ∧ ¬single j) ↔
     (10 ≤ i ∧ i ≤ 100) ∧ (10 ≤ j ∧ j ≤ 100) ∧ 101 ≤ i+j) ∧
    (10+90 ≤ (100:Nat) ∧ 10+91 > (100:Nat) ∧ 9+95 > (100:Nat) ∧ 9 < (10:Nat)) := by
  dsimp; omega

--@ 5989 | 住院日费调价普通申请从初准九十日，灾损及政府新要求按发生成本后六十日；机械错误与一般事项生效点不同 | 历史申请，莫将初准日起的总日数移给例外。另足其他证明。生效点按特别句优先，机械错误率起日为0，其余天数相对起日
theorem rateClocks :
    let f := fun (special error : Bool) (filed cost quarter : Nat) =>
      (if special then decide (cost ≤ filed ∧ filed ≤ cost+60) else decide (filed ≤ 90),
        if error then 0 else if special then cost else max quarter cost)
    f true false 110 50 92 = (true,50) ∧ f true false 90 29 0 = (false,29) ∧
    f false true 90 29 0 = (true,0) ∧ f false false 90 29 0 = (true,29) := by decide

--@ 5990 | 专许住宿项目正常费用按费率因子，适格法院减至较低额后州款补差，不能再向个人重复收取 | 历史规则，原价与核准价同为200，因子四分之三未改，法院有书面认定且个人照令支付。缺许可时只排本项
theorem residentialFee :
    let f := fun (permitted : Bool) (paid : Nat) =>
      if permitted then some (paid,200*3/4-paid) else none
    f true 150 = some (150,0) ∧ f true 60 = some (60,90) ∧
    f false 60 = none := by decide

--@ 5991 5992 5994 | 历史三十日内申诉待决并不阻止机关另审。说明材料公告不能替代向院方与购买人发出有理由书面通知 | 固定已有过时费率线索、审查有必要，首列为申请时钟，第二列为另审通知门，末列为存在细化材料公告。起算由外部确定
theorem reviewWhilePending :
    let f := fun (days : Nat) (hospital buyer reasons bulletin : Bool) =>
      (decide (days ≤ 30),hospital && buyer && reasons,bulletin)
    f 30 true true true false = (true,true,false) ∧
    f 30 true false true true = (true,false,true) ∧ f 31 true true true true = (false,true,true) ∧
    f 14 true true false true = (true,false,true) := by decide

--@ 204 206 209 211 | 视力费表包括工伤，手术费表排出工伤。普通政府项目同数值报价及表价，实际申报额低于两者时第三重限价才改变结果 | 仅共同适用日期、两种项目分别独立可比报价，非批购，无另行调整或特别服务日。比较本表金额计算式，不推低报视力可超申请支付
theorem threePrices (usual schedule actual : Nat) :
    let normal := min usual schedule
    let submitted := min actual (min schedule usual)
    (submitted < normal ↔ actual < schedule ∧ actual < usual) ∧
    (let routes := fun (industrial government : Bool) => (industrial || government,government && !industrial)
     routes true false = (true,false) ∧ routes false true = (true,true)) := by
  dsimp; exact ⟨by omega,by decide⟩

--@ 210 211 213 | 星标费码切换特表须同时契合指定服务，报价或实报低于两表时看不出表切换。实习医师身份排除该医师路径 | 仅依法合格并符合政府购买条件的医师，职责和州法条件另足。假定同一星标代码符合特殊计费语境，普通和特殊表价为抽象值，排额外修饰。不推覆盖资格或表价高低
theorem flaggedFee :
    let f := fun (trainee star context : Bool) (usual submitted normal alternative : Nat) =>
      if trainee then none else some (min (min usual submitted) (if star && context then alternative else normal))
    f false true true 90 85 100 120 = some 85 ∧ f false true false 90 85 100 120 = some 85 ∧
    f false false true 150 140 100 120 = some 100 ∧ f false true true 150 140 100 120 = some 120 ∧
    f true true true 150 140 100 120 = none := by decide

--@ 230 231 232 | 医师经营机构对外提供服务方可走独立机构直报。可比无险者从不收费或工伤不落入该表。不能改由医师代独立机构开单 | 仅行政申报，已独立于医院和医师办公地点，无其他排除。版本共同范围，直报列不是获得给付的充分条件
theorem independentBilling :
    let f := fun (offers privateBilling worker proxyClaim : Bool) =>
      (offers,offers && privateBilling && !worker && !proxyClaim)
    f true true false false = (true,true) ∧ f true true false true = (true,false) ∧
    f true false false false = (true,false) ∧ f false true false false = (false,false) ∧
    f true true true false = (true,false) := by decide

--@ 242 244 | 设备购置费四候选比较，处理费只加在优选供货价，增加后不一定改变最低价 | 2026年3月1日起合格非工伤采购，四项均有效，处理费已按适用百分比精确折额，排另定日期。比较适用处理费前后的购置式
theorem handling (ordinary preferred rebate schedule fee : Nat) :
    let cap := min ordinary (min rebate schedule)
    let f := fun n => min cap (preferred+n)
    (f 0 < f fee ↔ 0 < fee ∧ preferred < ordinary ∧ preferred < rebate ∧ preferred < schedule) ∧
      f fee - f 0 = min fee (cap-preferred) := by
  dsimp; omega

--@ 245 246 | 行动辅助系统修复附加须纠正性且及时，维护性排除。每合格笔千美元中八成回投提速，受领后应要求另备证明，双资格补款也触发 | 限登记提供者，其他联邦、报告、资质和核验条件均足。已获合格附加款，另笔补款分开输入，最后列限请求后证明，未构造技术流程
theorem reinvestment :
    let f := fun (corrective timely supplement request : Bool) (repairs : Nat) =>
      let award := if corrective && timely then 1000*repairs else 0
      (award,award*80/100,(decide (0 < award) || supplement) && request)
    f true true false true 2 = (2000,1600,true) ∧ f false true false true 1 = (0,0,false) ∧
    f true false true true 1 = (0,0,true) ∧ f true true false false 1 = (1000,800,false) := by decide

--@ 235 245 | 成本资料缺交，跨两类不同应付额用同一罚额时必须受较小基数所限 | 两独立提供者，各有未交法定义务，购买方均已依规定预告，等额酌罚是假设，金额同单位，未叠加处罚
theorem commonSanction (lab device amount : Nat) :
    (100*amount ≤ 15*lab ∧ 100*amount ≤ 15*device ↔
      20*amount ≤ 3*(min lab device)) ∧
    (20*amount ≤ 3*(min lab device) → 40*amount ≤ 3*(lab+device)) := by omega

def protectedHistory (limit conviction custody last : Nat) : Prop :=
  limit ≤ min conviction custody ∧ limit ≤ last

--@ 5964 35600 | 申请表要求披露的轻罪，刑满与定罪取较迟日期并且检查最近任何定罪。州法双三年与规章孤立双五年产生差别恰为两时钟均过三年且至少一项未过五年 | 对照112 CMR 6.06(3)与c.151B §4(9)(iii)，MCDHH供应商适格雇佣的后续询问。距今整年，不取最近定罪恰在边界，不含无定罪、列举轻罪首犯、封存或抹消。无监禁用定罪年距代入
theorem twoLookbacks (conviction custody last : Nat) :
    let longer := protectedHistory 5 conviction custody last
    let shorter := protectedHistory 3 conviction custody last
    (longer → shorter) ∧
    ((shorter ∧ ¬ longer) ↔
      3 ≤ min conviction custody ∧ 3 ≤ last ∧ (min conviction custody < 5 ∨ last < 5)) ∧
    ((shorter ∨ longer) ↔ shorter) := by
  dsimp [protectedHistory]; omega

--@ 5964 35600 | 两处五改三不能只更新其中一处。定罪六年前且四年前刑满只改最近定罪窗仍漏，旧案八年前另有四年前定罪只改刑满窗仍漏 | 同一雇主后续询问，比较针对指定已执行轻罪的雇主不得问门。不推其余定罪也被禁止询问。日期为已过完整年数且离边界，其他明列例外另排
theorem oneClockPatch :
    let f := fun (conviction done last : Nat) =>
      let age := min conviction done
      (decide (3 ≤ age ∧ 3 ≤ last),decide (3 ≤ age ∧ 5 ≤ last),
        decide (5 ≤ age ∧ 3 ≤ last),decide (5 ≤ age ∧ 5 ≤ last))
    f 6 4 6 = (true,true,false,false) ∧ f 8 8 4 = (true,false,true,false) ∧
    f 4 4 4 = (true,false,false,false) ∧ f 6 2 6 = (false,false,false,false) := by decide

--@ 5964 35600 | 概括刑史栏不得将依法不答算作缺项，即使首次表有职业性例外也保留第九款禁问。合并读法下旧五年字面门恒冗余 | 雇主首次书面申请的候选轻罪，另有形式适格的不受保护问题可回答。special表示法定可破首次表一般禁令，firstListed只指列名轻罪首次定罪；记录未封存。只核可问边界
theorem initialForm (elapsed last : Nat) (special firstListed : Bool) :
    let stale := 5 ≤ elapsed ∧ 5 ≤ last
    let current := 3 ≤ elapsed ∧ 3 ≤ last
    let canAsk := special = true ∧ firstListed = false ∧ ¬current
    (canAsk ∧ ¬stale ↔ canAsk) ∧
    (current → ¬canAsk) ∧ (firstListed → ¬canAsk) ∧
    (let complete := fun (answered withheld : Bool) => answered || withheld
     complete false true = true ∧ complete false false = false) := by
  dsimp; refine ⟨?_,?_,?_,by decide⟩ <;> grind

--@ 5964 5965 | 司法社区服务或工作释放参与者按第六条披露，负责官员另需书面认定无不可接受风险或全程监督，漏签与两条件皆无均失败 | 仅MCDHH或受托机构该两项目，disclosed限依法允许的完整作答。这些参与者不预设全部成立雇佣关系，不替代其他准入条件
theorem supervisedRole :
    let f := fun (disclosed writing acceptable supervised : Bool) =>
      disclosed && writing && (acceptable || supervised)
    f true true false true = true ∧ f true true true false = true ∧
    f true false true true = false ∧ f false true false true = false ∧
    f true true false false = false := by decide

--@ 6276 6277 6278 | 普通矫正所六十日门与按月三十日衔接，缓刑违反返回按原判全期，若只按余额会改变半期数。达标前中断且不服刑的天数另加 | 120 CMR 200历史规则。限六个月以内整月、无最低强制、无其他抵减的分段判决，按原始相对起算点，已服时间未重复计入。示例中断均在门槛前
theorem wholeTerm :
    let f := fun (months interruption : Nat) =>
      if months*30 < 60 then none else some ((months*30)/2 + interruption)
    f 1 0 = none ∧ f 2 0 = some 30 ∧
    f 6 9 = some 99 ∧ f 4 9 = some 69 := by decide

--@ 6279 6284 | 混合并行普通按较晚日期，矫正所服刑中获立即执行州刑则按州刑，二算法有差恰为普通矫正所日较迟 | 仅比较两类既定结构的算法，假定各分量均可假释，给定经校正绝对日期。立即执行为特别结构，非同时适用两个结果
theorem forthwith (house state : Nat) :
    let ordinary := max state house
    (ordinary ≠ state ↔ state < house) ∧ (ordinary - state = house-state) := by dsimp; omega

--@ 6277 6280 6282 | 服刑中新罪与余额并行时按重算各分量最迟者，另有民事收容不在普通州刑最低期公式上追加天数 | 仅非终身普通州刑，适用已核的法定抵减，无特别禁令。第一列为民事收容并存时州刑单项，第二列只取另案两项新刑分量之最晚日，不计算原刑是否须另候。非实际释放或民事离院
theorem componentDates :
    let f := fun (minimum credit start otherNew : Nat) =>
      let day := start + (minimum-credit)
      (day,max day otherNew)
    f 300 10 100 370 = (390,390) ∧ f 300 10 100 410 = (390,410) ∧
    f 300 0 100 410 = (400,410) := by decide

--@ 6281 6283 | 假释期间新罪，违令状先送达才过该并行时点门；既判连续的同类新罪却不与原刑合并计算。分段或1988年后接终身另有排除 | 假释期间新罪与另两类独立测试。先后按事件序，连续例给定有效判决，未推并行必准或单独计算即准释
theorem consecutiveExclusions :
    let f := fun (parole split life : Bool) (served imposed eligibility committed date : Nat) =>
      (parole && decide (served < imposed),
       parole || (split && decide (committed < eligibility)) || (life && decide (19880101 ≤ date)))
    f true false false 1 2 90 60 20200101 = (true,true) ∧
    f true false false 2 2 90 60 20200101 = (false,true) ∧
    f false true false 1 2 60 60 20200101 = (false,false) ∧
    f false true false 1 2 61 60 20200101 = (false,true) ∧
    f false false true 1 2 60 60 19871231 = (false,false) ∧
    f false false true 1 2 60 60 19880101 = (false,true) := by decide

--@ 6286 | 孕期立即资格条文取母或胎儿利益，仍须治疗医师证明且写明情况和提前释放如何回应，不由孕期本身推得 | 仅本条文件门，已递交，另足法定条件，无冲突禁令。只核是否具该项资格，不推准假释
theorem earlyReview :
    let f := fun (physician mother child condition explanation : Bool) =>
      physician && (mother || child) && condition && explanation
    f true true false true true = true ∧ f true false true true true = true ∧
    f true true true false true = false ∧ f true true true true false = false ∧
    f false true true true true = false := by decide

--@ 6313 6314 | 可假释终身判决撤期由全体委员会多数表决，听证组不能自行决定。未撤期而近期释放应尽快书面通知，普通二十一日不替代 | 确有多数投票无平局、全体七人示例，日期按全体决定起算，已书面说明理由与救济告知。尽快以外部已认定事实输入
theorem rescissionNotice :
    let f := fun (votes release delay : Nat) (prompt : Bool) =>
      let revoke := decide (7 < votes*2)
      (revoke, if !revoke && decide (release ≤ 21) then prompt else decide (delay ≤ 21))
    f 4 10 21 false = (true,true) ∧ f 4 10 22 true = (true,false) ∧
    f 3 10 5 false = (false,false) ∧ f 3 10 1 true = (false,true) ∧
    f 3 22 21 false = (false,true) := by decide

--@ 7239 7244 7223 | 受雇之合格听力师过主体门，指定单项另免该门。物理医学则须处方且雇员服务有相应执照，列明须预批的代码不得用事后批准弥补 | 分别核同一医师下辖的两类非医师服务。听力师资格包括依426.404认可的认证，物理医学限列明治疗师。首列是听力特款门，第二列为另一须预批项目，其他给付条件已足
theorem twoDisciplines :
    let f := fun (employed certified licensed exempt prescribed prior : Bool) =>
      (exempt || (employed && certified), employed && licensed && prescribed && prior)
    f true true true false true false = (true,false) ∧
    f true true true false false true = (true,false) ∧
    f false false true true true true = (true,false) ∧
    f true false true false true true = (false,true) ∧
    f true true true false true true = (true,true) := by decide

--@ 7233 7240 | 同日准合报初次会诊与敏感性测试，不能据以重置每案一次或每会员年一次的两只计数器 | 同一适格提供者与会员。一个案件可以跨年，一年可有不同案件。两列按本案既往初次会诊数与本年度既付次数过滤，第三列为两项均过。排其他特别豁免
theorem sameDate :
    let f := fun (episode annual : Nat) =>
      (episode == 0,annual == 0,episode + annual == 0)
    f 0 0 = (true,true,true) ∧ f 0 1 = (true,false,false) ∧
    f 1 0 = (false,true,false) ∧ f 1 1 = (false,false,false) := by decide

--@ 7238 | 眼科综合检查无记录例外时，二十岁到二十一岁会将十八个月的间隔挡住；有例外时两者同过。综合项目和筛查同做不能再单报筛查 | 同一会员和医师，前次综合就诊间隔取不在边界的整月。另无EPSDT等特别授权。第二列为就综合及同做事实审查后，该次筛查能否另过次数及合报门
theorem examBundles :
    let f := fun (age months screenings : Nat) (recorded combined : Bool) =>
      (recorded || decide ((if age < 21 then 12 else 24) ≤ months),
        !combined && decide (screenings < 2))
    f 20 18 0 false true = (true,false) ∧ f 21 18 0 false false = (false,true) ∧
    f 21 18 0 true true = (true,false) ∧ f 21 30 2 false false = (true,false) ∧
    f 20 6 1 true false = (true,true) := by decide

--@ 7243 | 慢性病转介确认联邦资格独立于本次州付款门。住院仅常规维持不够，初次或并发症可过本门，急性住院有独立路径 | 仅条文列明费用。慢性例均在治疗，非慢性例限急性。州门不表示联邦资格或实际付款，不代签转介
theorem distinctReferrals :
    let f := fun (chronic inpatient first complication : Bool) =>
      (chronic,inpatient && (!chronic || first || complication))
    f true true false false = (true,false) ∧ f true true true false = (true,true) ∧
    f true true false true = (true,true) ∧ f true false true true = (true,false) ∧
    f false true false false = (false,true) := by decide

--@ 7245 7225 7221 | 有未另分类代码就不能走未列项目路径。没有代码时，未列项目报告仍必需，而逐项审价支持文件取决于是否另标逐项审价 | 限确实无专用代码，尝试以未列项目报送，未另要求手术报告。第一列是代码门，第二列为整体材料门连同代码门，不推定逐项价
theorem catchAllCode :
    let f := fun (fallback report individual support : Bool) =>
      (!fallback,!fallback && report && (!individual || support))
    f true true true true = (false,false) ∧ f false false false true = (true,false) ∧
    f false true false false = (true,true) ∧ f false true true false = (true,false) ∧
    f false true true true = (true,true) := by decide

--@ 7234 7246 7247 7265 | 独立私营与团体身份足以区分三种护理提供者的一般个人参与路径和医师助理须入含医师团体的路径。后者不能直接收款，即使已有督导 | 证照及州内资料足，无机构双付，团体若有则是雇主，均非机构所雇。同构组织事实分别套四类，前三类仅考察独立个人参与组织门，末两列是助理个人与团体付款主体门
theorem fourProviderClasses :
    let f := fun (solo group hasPhysician supervision : Bool) =>
      let ordinary := solo || group
      let assistant := group && hasPhysician && supervision
      (ordinary,ordinary,ordinary,false,assistant)
    f true false false true = (true,true,true,false,false) ∧
    f false true false true = (true,true,true,false,false) ∧
    f false true true false = (true,true,true,false,false) ∧
    f false true true true = (true,true,true,false,true) ∧
    f false false false false = (false,false,false,false,false) := by decide

--@ 7246 | 非独立执业的认证执业护士自己不能报，个人雇主医师例外需要既非专业公司执业又非团体成员，即使获准报主项仍不能另报两人磋商 | 已有雇佣关系、符合执业范围与(B)其余条件，报单符合450.301(B)，有适用许可证才可过门。三列为本人、雇主、单独磋商
theorem employerClaim :
    let f := fun (professional group licensed : Bool) =>
      (false,licensed && !(professional || group),false)
    f false false true = (false,true,false) ∧ f true false true = (false,false,false) ∧
    f false true true = (false,false,false) ∧ f false false false = (false,false,false) := by decide

--@ 7249 7250 7222 | 影像既读再释，前次在异院作出不能补足本次书面请求，同院重复不付；异院合格也不得仅报技术部分 | 医院内同一片、既读且原摄制与原解读地一致。本次申报仅专业部分或仅技术部分，执照、批准、设备和记录另足，无特殊机构结算
theorem secondReading :
    let f := fun (sameHospital written professionalOnly : Bool) =>
      (written && !sameHospital, written && !sameHospital && professionalOnly)
    f false false true = (false,false) ∧ f true true true = (false,false) ∧
    f false true false = (true,false) ∧ f false true true = (true,true) := by decide

--@ 7257 7236 7234 | 产科合格主提供方可委托合规替班者完成组成部分；仅有一般外科资格的他人不能领该包价，认证助产士仍须满足独立参加条件 | 三列独立场景。present首列表示具备一般医师手术本人参与要求，排单一特例；后两列则表示直接履行约定部分，或由合规替班者履行。主责医师与助产士各自已具资料、质量与访次数，后者另查团体或私人执业。申报日用分娩日
theorem primaryRole :
    let f := fun (present primary covered eligibleGroup rightDay : Bool) =>
      let global := primary && (present || covered) && rightDay
      (present,global,global && eligibleGroup)
    f false true true true true = (false,true,true) ∧
    f false true true false true = (false,true,false) ∧
    f true false false true true = (true,false,false) ∧
    f true true false true false = (true,false,false) := by decide

--@ 7258 7228 | 同日同址普通诊查与处置二取一时付较高金额。若另有显著可识别且独立给付的诊查，两种口径的金额差恰为较低一项 | 同一医师同一会员。排产科、列明特例、包内服务、折减及其他限制。假设两项分别适格，独立诊查按假设可合报，只证局部金额
theorem officePair (visit service : Nat) :
    let ordinary := max visit service
    let both := visit + service
    both - ordinary = min visit service ∧
    (both = ordinary ↔ visit = 0 ∨ service = 0) := by dsimp; omega

--@ 7259 | 一次多项只取最大基础单位，时长栏只填应付分钟。把两项基础数相加仅较小者非零时才改变基数，把基础数夹进时长栏只要有一项非零就出错 | 抽象非负计费单位，缺基础值以零计，同一连续申报。只比较表单数值及基数，不设单位价及倍数
theorem billUnits (first second minutes : Nat) :
    let base := max first second
    ((first + second ≠ base) ↔ 0 < min first second) ∧
    ((minutes + base ≠ minutes) ↔ first ≠ 0 ∨ second ≠ 0) ∧
    first + second - base = min first second := by dsimp; omega

--@ 7266 | CARES启动时须未满二十一且连续住院不逾六月，另须第一组与第二或第三组条件。已分配别家须谢绝并转回，未分配者取得同意方走分配路径 | 单一项目，已核验系统。年龄按周岁和连续居住按整月切片。各组医学条件为外部输入，下列分配义务只针对已合资格者，不省附件M及告知手续
theorem assignmentDuties :
    let f := fun (age duration : Nat) (one two three other consent : Bool) =>
      let eligible := decide (age < 21 ∧ duration ≤ 6) && one && (two || three)
      (eligible,eligible && other,eligible && !other && consent)
    f 20 6 true false true true true = (true,true,false) ∧
    f 20 6 true true false false true = (true,false,true) ∧
    f 20 6 true true false false false = (true,false,false) ∧
    f 20 7 true true true false true = (false,false,false) ∧
    f 21 1 true true true false true = (false,false,false) ∧
    f 20 1 false true true false true = (false,false,false) := by decide

def payableMonth (live other : Nat) : Nat := if 1 ≤ live ∧ 2 ≤ live + other then 1 else 0

--@ 7266 | CARES两月合并会在各月都不合格但至少两项且有实时互动时多算一次，在各月都合格时少算一次。仅一月合格时两种算法均得一笔 | 同一人、同一持续分配且获认证的提供者，非住院，逐日资格持续，两月都无其他提供者。live按符合会员及家长或监护人实时参与的不同合格服务数，other排直接医疗与重复服务。只计月费笔数
theorem calendarBoundary (live₁ other₁ live₂ other₂ : Nat) :
    let each := payableMonth live₁ other₁ + payableMonth live₂ other₂
    let pooled := payableMonth (live₁ + live₂) (other₁ + other₂)
    (pooled > each ↔ each = 0 ∧ 0 < live₁ + live₂ ∧
      2 ≤ live₁ + live₂ + other₁ + other₂) ∧
    (pooled < each ↔ each = 2) ∧ (each = 1 → pooled = 1) ∧
    payableMonth 1 0 + payableMonth 0 1 = 0 ∧ payableMonth 1 1 = 1 := by
  refine ⟨?_,?_,?_,by decide,by decide⟩ <;> simp only [payableMonth] <;>
    grind

--@ 2828 2822 | 适任听证中依法请求调查者有无现照均须审。缺法律能力证明足成单项不适任，亦可由组合认定，不需两路兼具。新版列明听证的该审查句未再写按请求 | 同一针对原被许可方的合格听证，限旧.019(A)(B)与新.029(C)共同列入者，能力缺失经听证认定。第一、二列为两条明文触发，第三列限实际完成调查后维持原不适任决定的两据。无请求不推不得审
theorem reviewOnRequest :
    let f := fun (requested _licensed capacity combination : Bool) =>
      ((requested,true), !capacity || combination)
    f true true false false = ((true,true),true) ∧
    f true false true true = ((true,true),true) ∧
    f true false true false = ((true,true),false) ∧
    f false true true false = ((false,true),false) := by decide

--@ 3687 | 外墙平开窗取周界最宽处，恰十六分之一英寸符合间隙门。超过时有效附加窗可过第三门，但无法替代玻璃和开闭条件 | 限平开窗，间隙单位为三十二分之一英寸。严密安装与防渗另足，玻璃列含完整密封。排双悬窗与门的提取字符不明处
theorem housingWindow (left right : Nat) (glass operable storm : Bool) :
    let direct := glass ∧ operable ∧ max left right ≤ 2
    let alternatives := glass ∧ operable ∧ (max left right ≤ 2 ∨ storm)
    (alternatives ∧ ¬direct ↔ glass ∧ operable ∧ storm ∧ (2 < left ∨ 2 < right)) ∧
    (max left right = 2 → (direct ↔ glass ∧ operable)) := by
  dsimp; grind

--@ 4020 | 家庭型营地两年宽限仅保护生效日已领证且已存在者面对新增要求，之后领证不能重置起点 | 历史过渡条文，比较生效日起第十二和第二十五月，固定无另行特许，不推实际生效日或现存宽限
theorem campgroundTransition :
    let f := fun (licensed existing newRule : Bool) (elapsed : Nat) =>
      licensed && existing && newRule && decide (elapsed < 24)
    f true true true 12 = true ∧ f true true true 25 = false ∧
    f true false true 12 = false ∧ f false true true 12 = false ∧
    f true true false 12 = false := by decide

--@ 4025 4026 4030 | 海滩开放不因收费而失公共属性，住宅协会共用亦在范围内。地点审批由州经营与否分流，不能把收费或非免费直接当成由州审批 | 同一主管辖区，非游泳池。三类仅限向公众开放、协会共同使用及无其他公共或半公共路径的私人海滩。私人实例非州经营，不判断章外义务。首列为范围，次为地方权限，末为州权限
theorem beachJurisdiction :
    let f := fun (openToAll association _fee stateRun : Bool) =>
      let covered := openToAll || association
      (covered,covered && !stateRun,covered && stateRun)
    f true false true false = (true,true,false) ∧
    f true false false false = (true,true,false) ∧
    f true false true true = (true,false,true) ∧
    f false true false false = (true,true,false) ∧
    f false false false false = (false,false,false) := by decide

--@ 4144 | 监管设施主管的即时通报触发不限确知，已有理由相信亦可；对象含雇员及在押人员，范围包括符合条件的带原情形 | 仅.169向主管部门即时通知义务，限条文明列传播范围，事实输入为主管对所列状况的认识。无即时触发不排其他义务
theorem notificationScope :
    let f := fun (staff inmate known basis illness carrier : Bool) =>
      (staff || inmate) && (known || basis) && (illness || carrier)
    f true false false true false true = true ∧
    f false true true false true false = true ∧
    f false false true true true true = false ∧
    f false true false false true false = false ∧
    f true false true true false false = false := by decide

--@ 316 317 319 | 九十日且独家才过固定期专门门，个人不受普通最高价限制不当然豁免全机构成本表。仅雇固定期者改交财报，两年资料义务保留 | 履行于公报发布后的2022年普通服务。已登记且仅两名雇员，逐人合同期限与独家事实独立。各列为第一名受普通限价、须交成本表、须改交财报、至少有一人须留专门证明。排旅行人员及合同工
theorem singleEmployeeAndAgency :
    let f := fun (a b : Nat) (ax bx : Bool) =>
      let first := ax && decide (90 ≤ a)
      let second := bx && decide (90 ≤ b)
      (!first,!(first && second),first && second,first || second)
    f 89 90 true true = (true,true,false,true) ∧ f 90 89 true true = (false,true,false,true) ∧
    f 90 90 true true = (false,false,true,true) ∧ f 90 90 true false = (false,true,false,true) ∧
    f 89 89 true true = (true,true,false,false) := by decide

--@ 316 317 318 | 十二小时协议同价按八比四加权，另列关联管理费也计入总单价。只查最终到账会漏掉报价或账单先已超限的情形 | 2022年公报后HSA1护理设施工作日示例，两班按每小时7103与7529美分，双方约定单价制且无加班差价、假日、旅行或固定期例外。以三次各自每小时总额判定，后续救济另论
theorem proposalMatters (bid bill received : Nat) :
    let bad := fun (n : Nat) => 8 * 7103 + 4 * 7529 < n * 12
    ((bad bid ∨ bad bill ∨ bad received) ∧ ¬bad received ↔
      received ≤ 7245 ∧ (7245 < bid ∨ 7245 < bill)) ∧
    ¬bad 7245 ∧ bad (7200 + 46) := by
  dsimp; omega

--@ 320 2873 2878 | 更名或并购转登记章判断，单纯改名不等于多数产权转手。分次交易不合并时同一笔恰半不触发该初次登记提前三十日门 | 单次独立交易，百分制表决与实质权益同份额。不推无其他通知，无承继争议，申请完整。第二列为转让事件，第三列为发生转让且申请提前不足
theorem transferReference :
    let f := fun (rename acquisition : Bool) (percent lead : Nat) =>
      let transfer := decide (50 < percent)
      (rename || acquisition || transfer,transfer,transfer && decide (lead < 30))
    f true false 0 1 = (true,false,false) ∧ f false true 50 29 = (true,false,false) ∧
    f true true 51 29 = (true,true,true) ∧ f false true 51 30 = (true,true,false) := by decide

--@ 171 172 173 | 日间中心准入评估费须在新生效日后或当天、参与条件合格且不与医院财务或实体一体，评估至少一小时。仅有表价不代替授权 | H2012-U1首次完整评估，时长至多60分钟。合格临床人员、目标及到访等条件另足。第一列只看本版与机构、活动定义，第二列加入购买方授权，单位每小时美分。排其他计价
theorem evaluationPrice :
    let f := fun (day duration : Nat) (publicAid workers enrolled financial physical approval : Bool) =>
      let inScope := decide (20260313 ≤ day ∧ 60 ≤ duration) && (publicAid || workers) &&
        enrolled && !(financial || physical)
      (inScope, if inScope && approval then some 8235 else none)
    f 20260312 60 true false true false false true = (false,none) ∧
    f 20260313 60 false true true false false false = (true,none) ∧
    f 20260313 60 true false true false false true = (true,some 8235) ∧
    f 20260314 59 true false true false false true = (false,none) ∧
    f 20260314 60 true false true true false true = (false,none) ∧
    f 20260314 60 true false true false true true = (false,none) := by decide

--@ 237 238 239 | 无家可归暂住照护政府采购，机构资格、授权、服务日起点少一不可。两种合规非医疗休假按日费额相同，且不得另加管理费 | 新价从2025年1月3日起，按日美分，参与条件已按458章核给。各次分别具备计划内或意外休假实体条件。none只表该版该路径不成立，不是否定旧版及其他途径
theorem respiteLeave :
    let f := fun (day : Nat) (qualified approval planned : Bool) (admin : Nat) =>
      let code := if planned then "UD" else "U1"
      let covered := decide (20250103 ≤ day) && qualified && approval && (admin == 0)
      (code,if covered then some 25544 else none)
    f 20250103 true true true 0 = ("UD",some 25544) ∧
    f 20250103 true true false 0 = ("U1",some 25544) ∧
    f 20250102 true true true 0 = ("UD",none) ∧
    f 20250103 true false true 0 = ("UD",none) ∧
    f 20250103 false true false 0 = ("U1",none) ∧
    f 20250103 true true false 1 = ("U1",none) := by decide

--@ 391 392 393 | 社区支持的无家可归专门路径分两支，无家且经常使用规定的急性医疗服务，或符合联邦长期无家定义。日费取通常公众收费与2835美分之低者 | H2016-HK，固定政府购买，社区支持服务、合格机构与授权另足，排一般十五分钟项目和其他专门修饰。仅核专门定义、日期和日价
theorem communityHousing :
    let f := fun (day usual : Nat) (homeless frequent chronic : Bool) =>
      if day ≥ 20250401 && ((homeless && frequent) || chronic) then some (min usual 2835) else none
    f 20250331 3000 true true false = none ∧ f 20250401 2500 true false true = some 2500 ∧
    f 20250401 3000 true true false = some 2835 ∧
    f 20250401 2500 true false false = none ∧ f 20250401 2500 false true false = none := by decide

--@ 174 240 394 | 政府同购日间、暂住、社区三类服务，迟缺共同成本资料与只缺社区额外合理要求导致不同的可罚组合。先期告知还须逐项核 | 同一购买方与三个适格提供者，对照三方均合规或均缺957章材料的两种场景。仅社区方另有合理资料要求，假定拟罚各自支付额15%，无其他资料义务。不推必罚
theorem reportingPattern :
    let f := fun (cost extra dayNotice respiteNotice communityNotice : Bool) =>
      (!cost && dayNotice,!cost && respiteNotice,!(cost && extra) && communityNotice)
    f true false true true true = (false,false,true) ∧ f true true true true true = (false,false,false) ∧
    f false true true false true = (true,false,true) ∧ f false true false true false = (false,true,false) ∧
    f true false true true false = (false,false,false) := by decide

--@ 512 514 | 合格提供者政府采购的同一项目，先对公众通常收费和表价取低，第三方款再抵。误用已排除滑动收费作上限时，差异可被足额抵销完全遮住 | 限2025年3月28日之后、购买方授权及全部协议条件成立。公众通常价非滑动费，滑动费非本案给付。按同单位金额余额最低零，排向客户追收与多期上限，不推特殊项目价
theorem outsidePayment (usual schedule sliding offset : Nat) :
    let lawful := min usual schedule
    let capped := min lawful sliding
    (lawful - offset ≠ capped - offset ↔
      sliding < min usual schedule ∧ offset < min usual schedule) ∧
    (lawful - offset ≥ capped - offset) := by dsimp; omega

--@ 513 | 政府此前财政年度已付指定项目且项目经营整年，才走特别年度报表门。另有要求时还须按指定期限交补充表，不能只交普通成本表 | 限登记适格机构有政府采购，排其他项目及独立报送依据，UFR已含依法所需分表。时点均在适用版本以后。第二列仅表示此项特别义务有欠缺
theorem annualAudit :
    let f := fun (priorPaid fullYear report requested timely : Bool) =>
      let annual := priorPaid && fullYear
      (annual,annual && !(report && (!requested || timely)))
    f true true true true false = (true,true) ∧
    f true true true false false = (true,false) ∧
    f true true false false false = (true,true) ∧
    f false true false true false = (false,false) ∧
    f true false false true false = (false,false) := by decide

--@ 315 316 317 | 临时护理普通限价的版本起点按服务日，旅行加成还要求必须迁入临时住所且由机构负担住宿费用，单付餐费不能替代。上限高于普通价19.7% | 已登记机构提供给适格医院的非固定期雇员，服务、书面协议等合规且无其他加成。限文本明示日期范围，不判公报前实际执行；示例以假设普通上限10000美分比较整数，不依实际表价、不估舍入
theorem travelPrice :
    let f := fun (day normal quote : Nat) (requiredMove lodging _meals : Bool) =>
      if day < 20211001 then none else
      let factor := if requiredMove && lodging then 1197 else 1000
      some (decide (1000 * quote ≤ factor * normal))
    f 20210930 10000 11970 true true false = none ∧
    f 20211001 10000 11970 true true false = some true ∧
    f 20220701 10000 11971 true true true = some false ∧
    f 20220701 10000 11970 true false true = some false ∧
    f 20220701 10000 11970 false true true = some false ∧
    f 20220701 10000 10000 false false false = some true := by decide

--@ 511 512 513 | 指定项目年度报送不能仅按工伤等费率范围推算。服务日符合新费表仍须另核机构资格、此前财政年度获政府支付及经营整年 | 费率列比较公助与工伤，机构均供政府购买，资质含州执照和联邦认证，无其他障碍。第二列按已生效的政府报送条文核指定项目，独立于个别服务日期。此前财政年度位于新规后，付款输入限政府实际支付
theorem coverageAndReport :
    let f := fun (day : Nat) (publicAid workers federal state priorPaid fullYear : Bool) =>
      let eligible := federal && state
      (eligible && (publicAid || workers) && decide (20250328 ≤ day),
        eligible && priorPaid && fullYear)
    f 20250327 false true true true false true = (false,false) ∧
    f 20250328 false true true true false true = (true,false) ∧
    f 20260328 true false true true true true = (true,true) ∧
    f 20260328 true false true true true false = (true,false) ∧
    f 20260328 false true true false false false = (false,false) ∧
    f 20260328 false true false true false false = (false,false) := by decide

--@ 5964 35600 | 给定任意待审核的后续询问集合，三年与五年门逐案完全不变当且仅当没有一例的最短已过年数落在三至不满五 | 延用twoLookbacks的适用和端点假设。三个年距分别为定罪、刑满、最近定罪。集合由外部给定，允许为空；仅比较雇主对此项能否要求披露，不推录用结果
theorem stableHistories (selected : Nat → Nat → Nat → Prop) :
    (∀ c r l, selected c r l → (protectedHistory 3 c r l ↔ protectedHistory 5 c r l)) ↔
      ¬ ∃ c r l, selected c r l ∧ 3 ≤ min (min c r) l ∧ min (min c r) l < 5 := by
  constructor
  · rintro h ⟨c,r,l,hc,hl,hu⟩
    have hs := h c r l hc
    unfold protectedHistory at hs
    omega
  · intro h c r l hc
    have hn : ¬ (3 ≤ min (min c r) l ∧ min (min c r) l < 5) :=
      fun e => h ⟨c,r,l,hc,e⟩
    unfold protectedHistory
    omega

--@ 7246 7265 | 同一服务地点与给付事实下，两种护理提供者各款的机构联系句仅后者明列承包。按否定条件间取或，区别仅在非雇员承包者另获付款；按两项都须排除，区别反在未另获付款时 | 限433.433(B)(2)和.473(B)(2)两句的独立读法比较，假设本人和团体身份一致，elsewhere表示另从该机构取得本服务报酬。未纳通用双薪禁止、其他法令和执业关系解释，不能推出允许重复收费
theorem contractorDifference (employee contractor elsewhere : Bool) :
    let broadNurse := employee = false ∨ elsewhere = false
    let broadSpecialist := (employee = false ∧ contractor = false) ∨ elsewhere = false
    let strictNurse := employee = false ∧ elsewhere = false
    let strictSpecialist := employee = false ∧ contractor = false ∧ elsewhere = false
    (broadSpecialist → broadNurse) ∧ (strictSpecialist → strictNurse) ∧
    ((broadNurse ∧ ¬broadSpecialist) ↔ employee = false ∧ contractor ∧ elsewhere) ∧
    ((strictNurse ∧ ¬strictSpecialist) ↔ employee = false ∧ contractor ∧ elsewhere = false) := by
  cases employee <;> cases contractor <;> cases elsewhere <;> decide
end MA.Access68.Access
#print axioms MA.Access68.Access.financialUpdate
#print axioms MA.Access68.Access.independentCounts
#print axioms MA.Access68.Access.noticeLayers
#print axioms MA.Access68.Access.appealInterval
#print axioms MA.Access68.Access.expansionWindow
#print axioms MA.Access68.Access.distinctDisabilities
#print axioms MA.Access68.Access.visibleLicense
#print axioms MA.Access68.Access.nameGate
#print axioms MA.Access68.Access.spaceWaiver
#print axioms MA.Access68.Access.closureInterval
#print axioms MA.Access68.Access.transferCompletion
#print axioms MA.Access68.Access.carrierBands
#print axioms MA.Access68.Access.exemptionScope
#print axioms MA.Access68.Access.memberControl
#print axioms MA.Access68.Access.correctionClock
#print axioms MA.Access68.Access.annualCeiling
#print axioms MA.Access68.Access.missingField
#print axioms MA.Access68.Access.priorCoverage
#print axioms MA.Access68.Access.rateAndExclusion
#print axioms MA.Access68.Access.claimReports
#print axioms MA.Access68.Access.components
#print axioms MA.Access68.Access.consultation
#print axioms MA.Access68.Access.visitScope
#print axioms MA.Access68.Access.restVisits
#print axioms MA.Access68.Access.obstetricClaim
#print axioms MA.Access68.Access.reviewData
#print axioms MA.Access68.Access.sessionCap
#print axioms MA.Access68.Access.addVisit
#print axioms MA.Access68.Access.guideCoverage
#print axioms MA.Access68.Access.visitor
#print axioms MA.Access68.Access.committeeUnion
#print axioms MA.Access68.Access.absence
#print axioms MA.Access68.Access.ethicsSeat
#print axioms MA.Access68.Access.objection
#print axioms MA.Access68.Access.roleNotMerged
#print axioms MA.Access68.Access.deemedQualification
#print axioms MA.Access68.Access.historicCare
#print axioms MA.Access68.Access.incompleteAdjustment
#print axioms MA.Access68.Access.dshCeiling
#print axioms MA.Access68.Access.groupedRequests
#print axioms MA.Access68.Access.rateClocks
#print axioms MA.Access68.Access.residentialFee
#print axioms MA.Access68.Access.reviewWhilePending
#print axioms MA.Access68.Access.threePrices
#print axioms MA.Access68.Access.flaggedFee
#print axioms MA.Access68.Access.independentBilling
#print axioms MA.Access68.Access.handling
#print axioms MA.Access68.Access.reinvestment
#print axioms MA.Access68.Access.commonSanction
#print axioms MA.Access68.Access.twoLookbacks
#print axioms MA.Access68.Access.oneClockPatch
#print axioms MA.Access68.Access.initialForm
#print axioms MA.Access68.Access.supervisedRole
#print axioms MA.Access68.Access.wholeTerm
#print axioms MA.Access68.Access.forthwith
#print axioms MA.Access68.Access.componentDates
#print axioms MA.Access68.Access.consecutiveExclusions
#print axioms MA.Access68.Access.earlyReview
#print axioms MA.Access68.Access.rescissionNotice
#print axioms MA.Access68.Access.twoDisciplines
#print axioms MA.Access68.Access.sameDate
#print axioms MA.Access68.Access.examBundles
#print axioms MA.Access68.Access.distinctReferrals
#print axioms MA.Access68.Access.catchAllCode
#print axioms MA.Access68.Access.fourProviderClasses
#print axioms MA.Access68.Access.employerClaim
#print axioms MA.Access68.Access.secondReading
#print axioms MA.Access68.Access.primaryRole
#print axioms MA.Access68.Access.officePair
#print axioms MA.Access68.Access.billUnits
#print axioms MA.Access68.Access.assignmentDuties
#print axioms MA.Access68.Access.calendarBoundary
#print axioms MA.Access68.Access.reviewOnRequest
#print axioms MA.Access68.Access.housingWindow
#print axioms MA.Access68.Access.campgroundTransition
#print axioms MA.Access68.Access.beachJurisdiction
#print axioms MA.Access68.Access.notificationScope
#print axioms MA.Access68.Access.singleEmployeeAndAgency
#print axioms MA.Access68.Access.proposalMatters
#print axioms MA.Access68.Access.transferReference
#print axioms MA.Access68.Access.evaluationPrice
#print axioms MA.Access68.Access.respiteLeave
#print axioms MA.Access68.Access.communityHousing
#print axioms MA.Access68.Access.reportingPattern
#print axioms MA.Access68.Access.outsidePayment
#print axioms MA.Access68.Access.annualAudit
#print axioms MA.Access68.Access.travelPrice
#print axioms MA.Access68.Access.coverageAndReport
#print axioms MA.Access68.Access.stableHistories
#print axioms MA.Access68.Access.contractorDifference
