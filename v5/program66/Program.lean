import Std
namespace MA.Program66.Program
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62/Section6
-- https://www.mass.gov/regulations/105-CMR-62000-bedding-upholstered-furniture-and-related-products
-- https://www.mass.gov/regulations/105-CMR-65000-hazardous-substances
-- https://www.mass.gov/regulations/105-CMR-66000-cigarette-and-smokeless-tobacco-products-reports-of-nicotine-ratings
-- https://www.mass.gov/regulations/105-CMR-66100-regulations-implementing-mgl-c270-s22
-- https://www.mass.gov/regulations/105-CMR-66500-minimum-standards-for-retail-sale-of-tobacco-and-electronic-nicotine-delivery-systems
-- https://www.mass.gov/regulations/105-CMR-91000-licensure-of-research-institutions-using-dogs-or-cats-in-research-and-education
-- https://www.mass.gov/regulations/109-CMR-1000-social-science-research-by-outside-agencies-or-persons
-- https://www.mass.gov/regulations/109-CMR-200-general-conditions
-- https://www.mass.gov/regulations/109-CMR-300-access-to-all-records-of-juveniles-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-400-classification-of-youth-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-600-restraints-and-use-of-force-with-youth-detained-by-or-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-800-the-granting-and-revocation-of-conditional-liberty-for-youth-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-900-discharge-of-juveniles-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/201-CMR-1100-new-and-used-motor-vehicle-arbitration
-- https://www.mass.gov/regulations/201-CMR-1800-registration-and-enforcement-of-home-improvement-contractor-program
-- https://www.mass.gov/regulations/251-CMR-100-ethical-standards-professional-conduct-and-disciplinary-procedures
-- https://www.mass.gov/regulations/251-CMR-300-registration-of-psychologists
-- https://www.mass.gov/regulations/251-CMR-400-continuing-education
-- https://www.mass.gov/regulations/267-CMR-300-licensure-requirements-and-procedures
-- https://www.mass.gov/regulations/267-CMR-400-scope-of-practice-and-standards-of-conduct
-- https://www.mass.gov/regulations/268-CMR-300-procedure-for-licensure
-- https://www.mass.gov/regulations/268-CMR-500-professional-standards-and-ethical-codes
-- https://www.mass.gov/regulations/268-CMR-600-discipline
-- https://www.mass.gov/regulations/310-CMR-4400-dep-selection-approval-and-regulation-of-water-pollution-abatement-projects-receiving-financial-assistance-from-the-state-revolving-fund
-- https://www.mass.gov/regulations/310-CMR-4500-dep-selection-approval-and-regulation-of-drinking-water-projects-receiving-financial-assistance-from-the-state-revolving-fund
-- https://www.mass.gov/regulations/310-CMR-900-waterways
-- https://www.mass.gov/regulations/330-CMR-1200-licensing-and-operation-of-pet-shops
-- https://www.mass.gov/regulations/330-CMR-1300-pet-food
-- https://www.mass.gov/regulations/330-CMR-1400-manufacture-sale-and-distribution-of-commercial-feed-other-than-pet-food
-- https://www.mass.gov/regulations/330-CMR-1500-commercial-fertilizer-and-lime
-- https://www.mass.gov/regulations/330-CMR-2000-operation-of-a-guard-dog-business
-- https://www.mass.gov/regulations/330-CMR-2100-supervision-of-milk-pricing-and-supply
-- https://www.mass.gov/regulations/330-CMR-2200-agricultural-preservation-restriction-program
-- https://www.mass.gov/regulations/330-CMR-2500-agricultural-composting-program
-- https://www.mass.gov/regulations/330-CMR-2700-standards-and-sanitation-requirements-for-grade-a-raw-milk
-- https://www.mass.gov/regulations/330-CMR-2800-milk-and-milk-products
-- https://www.mass.gov/regulations/330-CMR-2900-dairy-farmer-tax-credit-program
-- https://www.mass.gov/regulations/330-CMR-300-shipment-of-dogs-into-the-commonwealth
-- https://www.mass.gov/regulations/330-CMR-3000-animal-rescue-and-shelter-organization-regulations
-- https://www.mass.gov/regulations/330-CMR-3100-plant-nutrient-application-requirements-for-agricultural-land-and-non-agricultural-turf-and-lawns
-- https://www.mass.gov/regulations/330-CMR-3400-produce-safety-and-market-access
-- https://www.mass.gov/regulations/330-CMR-3500-regulations-implementing-the-act-to-prevent-cruelty-to-farm-animals

--@ 10110 10111 10112 10113 | 署名心理投诉可由本人或代表签，委员会至少两人，无理可归档，有理可索及时且触及实质的答复 | 其余资料齐，排匿名酌查。后两列独立检验适格投诉有无理由后归档门与已索答的回复门
theorem clinicianReview :
  let f := fun (person agent : Bool) (size : Nat) (merit timely substance : Bool) =>
    ((person || agent) && decide (2 ≤ size),!merit,merit && timely && substance)
  f false true 2 true false true = (true,false,false) ∧
  f true false 1 false true true = (false,true,false) ∧
  f false false 2 false false true = (false,true,false) ∧ f true false 3 true true true = (true,false,true) := by decide

--@ 10114 10115 10116 10118 | 听证前可请调查会。未按要求答复可触发说明令路径，即使调查证据现有及预期均不足可结案，两门有交集，说明令不等于听证后处分 | 限已经请求回复、指控属可罚类型，委员会判断证据充足与有理由相信分开，末位指按1.09(1)普通处分已有听证，仅测必要条件
theorem parallelPowers :
  let f := fun (started finished failed belief now future : Bool) =>
    (!started,!now && !future,failed || belief,finished)
  f false false true false false false = (true,true,true,false) ∧
  f true false false true true true = (false,false,true,false) ∧
  f false false false false false true = (true,false,false,false) ∧
  f true true false true true true = (false,false,true,true) := by decide

--@ 10119 10120 | APA伦理准则偏离本地规范时不按其偏离部分采纳。首次访谈末告知保密限制可满足一般时点，但专程测试须事前告知且意外触及需披露事项须立即告知 | 无记载的暂缓理由，成人来访，已知可能披露在有机会告知前发生，末告迟于两个特别时点，偏离系外部假设
theorem privacyClock :
  let f := fun (conflict testing urgent early : Bool) =>
    (!conflict,early || (!testing && !urgent))
  f false false false false = (true,true) ∧ f true true false false = (false,false) ∧
  f false false true false = (true,false) ∧ f true true false true = (false,true) := by decide

--@ 10121 10123 10126 | 获认可院系的博士项目在授位时或其后三年内获认可满足相应学术时限；卫生服务认证另需实践培养，不足须合格补修 | 非其他指定通道，3.03(2)均足，时间为授位后足年整点，第二项只测专业实践教育门，无互认
theorem doctorate :
  let f := fun (years : Nat) (practice supplement : Bool) =>
    (decide (years ≤ 3),practice || supplement)
  f 3 false false = (true,false) ∧ f 4 true false = (false,true) ∧
  f 2 false true = (true,true) := by decide

--@ 10124 10125 | 受督经验每小时认可督导最多抵十六小时，故三千二百小时至少需二百小时认可督导。每周接触不能替代个人督导与督导在场 | 已完成前置学年，每段四月以上且每周训练不少于16小时，六十月内，时数整。假设督导正式合格且每周个人督导与现场在场分别检验
theorem clinicalHours (hours supervision : Nat) (individual here : Bool) :
  let counted := min hours (supervision*16)
  ((3200 ≤ counted ∧ individual = true ∧ here = true) ↔
    3200 ≤ hours ∧ 200 ≤ supervision ∧ individual = true ∧ here = true) ∧
    (min 3400 (199*16) = 3184) := by
  cases individual <;> cases here <;> simp <;> omega

--@ 10127 | 三位合格推荐人中每名委员个别都能入选，但两位在任委员不能同时供函。每封不超过六月，并有持照心理师与知情者 | 三封独立有效推荐，第三位非委员；固定第一位持证第二位知情，最大函龄按整月，非委员替换者具相同条件
theorem endorsers (age : Nat) :
  let ok := fun (left right : Bool) => age ≤ 6 ∧ ¬ (left = true ∧ right = true)
  ((∀ l, ∃ r, ok l r) ↔ age ≤ 6) ∧ ((∀ r, ∃ l, ok l r) ↔ age ≤ 6) ∧ ¬ok true true := by
    simp [Bool.exists_bool]

--@ 10128 10129 | 认可心理学CPQ满五年良好执照史或ABPP可过相应资历门，州法考仍须过，普通国考默认500与重考间隔三月另测 | 固定共同学术认可等齐备，仅比较两条互认与同期普通重考，2001年4月后无另定且三年内、各年次数合规
theorem psychologyExams :
  let f := fun (abpp cpq : Bool) (years : Nat) (state : Bool) (points gap : Nat) =>
    ((abpp || (cpq && decide (5 ≤ years))) && state,decide (500 ≤ points ∧ 3 ≤ gap) && state)
  f true false 2 false 501 3 = (false,false) ∧ f false true 4 true 500 3 = (false,true) ∧
  f false true 5 true 499 4 = (true,false) ∧ f true false 2 true 510 2 = (true,false) := by decide

--@ 10130 10131 10133 10135 | 心理师续证六十连续分钟一小时且证明经公证，既训者可被要求重训，受保护医疗引诉的拒绝禁因不消灭独立续证条件 | 假设只差一小时、课程认可相关，声明签字，已受合格家暴性暴力训练本次未再训。末列为仅因提供特定医疗受罚而拒证之禁止，限州内合法且合标准
theorem psychologyRenewal :
  let f := fun (minutes : Nat) (notary repeatCourse lawful sound : Bool) =>
    (decide (60 ≤ minutes) && notary && !repeatCourse,lawful && sound)
  f 60 true false true true = (true,true) ∧ f 59 true false true true = (false,true) ∧
  f 60 true true true true = (false,true) ∧ f 60 false false false true = (false,false) := by decide

--@ 10496 10497 10498 | 满十八普通及互认均要申请日有效认证，互认另看外证实质等效。合格毕业尚未考试或待结果可循临证 | 所有案例均合格毕业且其他资料品格费用等齐，第三项仅核3.06(1)(a)与(b)，排恢复认证，非自动许可
theorem provisional :
  let f := fun (age : Nat) (valid equivalent examined result : Bool) =>
    (decide (18 ≤ age) && valid,decide (18 ≤ age) && valid && equivalent,!examined || !result)
  f 18 true false true true = (true,false,false) ∧ f 19 false true true false = (false,false,true) ∧
  f 18 false false false false = (false,false,true) ∧ f 19 true true true true = (true,true,false) := by decide

--@ 10494 10498 10502 10504 | 临证亦须有效持证并用登记姓名，督导不必始终在场但须即时可响应，每周会面且书存记录 | 已具临证者，排3.02，无其他资格，限定获准范围且完全持照督导已评估并允许远端，第二列测即时可用和每周记录
theorem onCall :
  let f := fun (valid name ready weekly record : Bool) =>
    (valid && name,ready && weekly && record)
  f true true false true true = (true,false) ∧ f false true true true true = (false,true) ∧
  f true false true false true = (false,false) ∧ f true true true true false = (true,false) ∧
  f true true true true true = (true,true) := by decide

--@ 10499 10500 | 奇年九月一日过期未续者不得执业，申请退休要证未交回未被停撤并拟所有地域永久退休，退休生效也不得执业 | 固定2027年9月原期且只比较此前与此后，排当日争议，现无续件。申请资格按期前状态，期后与退休状态分开
theorem retirement :
  let f := fun (held clear permanent retired : Bool) (date : Nat) =>
    (held && clear && permanent,held && clear && !retired && decide (date < 20270901))
  f true true true false 20270902 = (true,false) ∧ f true true false false 20270831 = (false,true) ∧
  f true true true true 20270831 = (true,false) ∧ f true false true false 20270831 = (false,false) := by decide

--@ 10513 10516 10517 10518 | 营养师二月二十九生日按三月一日期满，续表费邮戳晚才加迟费；证费和申请费不退 | 既有续期年份2027，州财务部门定费均以自然数输入，只测迟费和原不退金额之和，非推实际费率或按时续成
theorem leapFee (day application license late : Nat) :
  let charge := application + license + if 20270301 < day then late else 0
  (application + license ≤ charge) ∧
  ((charge = application + license) ↔ day ≤ 20270301 ∨ late = 0) := by
    dsimp; split <;> omega

--@ 10515 | 营养师一般三十日书复从委员会按规定发信起算，收到才起算会多放一段；所有回复日不变恰无传递时差 | 挂号或认证、要求回执、最后已知地址，未另行指示，按日序，无顺延；只测期限
theorem correspondence (sent delivered : Nat) (order : sent ≤ delivered) :
  ((∀ reply, (reply ≤ sent+30 ↔ reply ≤ delivered+30)) ↔ delivered = sent) ∧
    (∀ reply, (reply ≤ delivered+30 ∧ ¬reply ≤ sent+30) ↔
      sent+31 ≤ reply ∧ reply ≤ delivered+30) := by
  constructor
  · constructor
    · intro h; specialize h (delivered+30); omega
    · intro h r; omega
  · intro r; omega

--@ 10524 10525 | 无效且不可合理预期受益时建议停服务，未提供服务则不得收款，事前披露费用及付款安排独立 | 第一项仅应然建议，后两列检验收费与披露，不承认已提供就必可收费，假设费用相称
theorem nutrition :
  let f := fun (effective hope served charge fees plan : Bool) =>
    (!effective && !hope,!charge || served,fees && plan)
  f false false true true true true = (true,true,true) ∧ f false true false true true true = (false,false,true) ∧
  f true false true false false true = (false,true,false) := by decide

--@ 10527 10528 10529 | 善意无恶投诉保护、授权培训排无证协助处分事由与紧急停证七日听证各有独立条件 | 同次营养投诉，已定明知且为私利，培训为法定允许例外，普通路径固定多数票与合法听证，紧急另假定即时危险，不推必处分
theorem nutritionCase :
  let f := fun (faith malice training : Bool) (lag : Nat) =>
    (faith && !malice,!training,decide (lag ≤ 7))
  f true false true 8 = (true,false,false) ∧ f true false false 7 = (true,true,true) ∧
  f false true true 3 = (false,false,true) := by decide


--@ 13043 13044 13046 13047 | 宠物店A可售猫狗，B可售鸟，C限非猫狗哺乳类与爬行类；狗猫鸟须官方标识，交付记录与十四日保证通知范围不同 | 只测无需渔猎许可证的狗、鸟、爬行动物。店名店址所有人均符。首列类许可，后两列按合法销售适用标识与交记录、质保通知
theorem classes :
  let f := fun (full middle dog bird : Bool) =>
    let valid := full || (!dog && (!bird || middle))
    (valid,valid && (dog || bird),valid && dog)
  f true false true false = (true,true,true) ∧ f false true true false = (false,false,false) ∧
  f false true false true = (true,true,false) ∧ f false false false true = (false,false,false) ∧
  f false false false false = (true,false,false) := by decide

--@ 13047 13048 13049 | 主管部门已令隔离之狗，其书面解除与兽医认定及证书独立，七历日证明不替代解除，满八周另测 | 限A店、原有症状，现其余健康条件满足，兽医已认定且持证，主管部门未另议，证龄按出售时算
theorem cleared :
  let f := fun (weeks days : Nat) (written : Bool) =>
    (written,decide (days ≤ 7),written && decide (8 ≤ weeks ∧ days ≤ 7))
  f 8 7 false = (false,true,false) ∧ f 8 8 true = (true,false,false) ∧
  f 7 3 true = (true,true,false) ∧ f 8 7 true = (true,true,true) := by decide

--@ 13047 13052 | 十四日内确诊、诊后三日内带齐交回，最迟第十七日；以十四日限交回误排恰末三日且及时者。双方同意才可以替换，故意阻碍另可处分 | 限A店犬猫，买受人自选兽医书证及售证齐，排死亡替证；故意阻碍作为独立事实，处分门限定适格请求
theorem warranty (exam back : Nat) (chron : exam ≤ back) (buyer shop obstruct : Bool) :
  let right := exam ≤ 14 ∧ back ≤ exam+3
  let substitute := right ∧ buyer = true ∧ shop = true
  let ground := right ∧ obstruct = true
  (right → back ≤ 17) ∧
  ((right ∧ ¬ back ≤ 14) ↔ 15 ≤ back ∧ back ≤ 17 ∧ exam ≤ 14 ∧ back ≤ exam+3) ∧
  ((ground ∧ ¬substitute) ↔ right ∧ obstruct = true ∧ (buyer = false ∨ shop = false)) := by
  cases buyer <;> cases shop <;> cases obstruct <;> simp <;> omega

--@ 13050 13051 13177 | 宠物店批次档案自最后售出起两年，救助组织按各自动物安置或死亡算两年，店内副本供授权者合理营业时查 | 两只相隔六月分别售或安置，月龄按首只当月起整月，满期后比较，排另令。末位只核仍须保留时店内备查
theorem records :
  let f := fun (m : Nat) (copy : Bool) =>
    (decide (m < 30),decide (m < 24),decide (30 ≤ m) || copy)
  f 23 false = (true,true,false) ∧ f 26 true = (true,false,true) ∧
  f 26 false = (true,false,false) ∧ f 31 false = (false,false,true) := by decide

--@ 13163 13165 13166 | 入州犬无证，过境或直控表演犬及联邦指定部门控制分别例外；违规默认九十日，立即退运承诺加主管命令始得提前放 | 仅测3.02证明义务与3.04释放路，其他法另存，表演为全程直控，承诺由有权人作出
theorem importDog :
  let f := fun (transit performing federal pledge release : Bool) =>
    let illegal := !(transit || performing || federal)
    (illegal,illegal && !(pledge && release))
  f true false false false false = (false,false) ∧ f false true false false false = (false,false) ∧
  f false false true false false = (false,false) ∧ f false false false true false = (true,true) ∧
  f false false false true true = (true,false) := by decide

--@ 13168 13171 13173 13178 | 寄养家庭不属收容设施，设施照明与日常营业时检查门不能径移，寄养书约至少两年一续并备双方副本 | 固定机构使用的收容所或寄养户，场地按用途互斥，仅测设施检查权、夜间人工照明与寄养文件，不排其他检查
theorem facility :
  let f := fun (foster normal lighting copies : Bool) (months : Nat) =>
    (!foster && normal,foster || lighting,!foster || (copies && decide (months ≤ 24)))
  f true true false true 25 = (false,true,false) ∧ f false true false false 31 = (true,false,true) ∧
  f true false false true 23 = (false,true,true) ∧ f false false true false 29 = (false,true,true) := by decide

--@ 13169 13172 13175 13176 | 救助许可限定组织名不得转让，州内拾失犬立即报告、无特别法至少七历日由管制员保管，外场安置仍受一般照护门 | 固定已查识别并尽寻主，普通非紧急需求自觉察起48小时内求诊，保管方为当地管制员，三列分别比较
theorem displaced :
  let f := fun (named transferred report : Bool) (days hours : Nat) =>
    (named && !transferred,report && decide (7 ≤ days),decide (hours ≤ 48))
  f true true true 7 48 = (false,true,true) ∧ f true false true 6 49 = (true,false,false) ∧
  f false false false 9 20 = (false,false,true) ∧ f true false true 8 48 = (true,true,true) := by decide

--@ 13052 13179 | 员工遭列罪指控时，救助组织紧急停牌明确除外事前通知、停后二十一日内听证；店方立即停牌与事前通知是否并用出现两读 | 假设立即停牌其余条件齐，按通知规则无明示例外或立即特别规则优先并列。店方普通请求期另以通知后书请计，非当然免听证
theorem suspension :
  let f := fun (notice : Bool) (hearing asked : Nat) =>
    (decide (hearing ≤ 21),notice,true,decide (asked ≤ 21))
  f false 21 22 = (true,false,true,false) ∧ f true 22 21 = (false,true,true,true) ∧
  f false 9 10 = (true,false,true,true) := by decide

--@ 13085 13086 13088 13089 | 单运送自由巡逻犬也属经手人，运输须随合格训犬师整两工作日，并任守卫累计四日且本犬一日。车辆不作犬舍，成犬至多同住两只 | 训犬师仅用警犬课程结业路径，其余身份满足，兼任者两门并用。住房均为适宜群养、成犬指逾一岁
theorem guard :
  let f := fun (course : Bool) (training total specific : Nat) (vehicle : Bool) (adult : Nat) =>
    let transport := course && decide (2 ≤ training)
    (transport,transport && decide (4 ≤ total ∧ 1 ≤ specific),!vehicle && decide (adult ≤ 2))
  f true 2 4 0 false 2 = (true,false,true) ∧ f false 3 6 2 false 3 = (false,false,false) ∧
  f true 2 4 1 true 2 = (true,true,false) ∧ f true 1 7 3 false 1 = (false,false,true) := by decide

--@ 13090 13091 13092 | 车辆后与两侧及场址各侧警示均至少六英寸，场内围栏间距不逾五十码，事先书告警消且记录应要求可查 | 各类牌均取最小字高、间距取最大，场址为室外，已按要求列紧急联系人，双方均收书告才真
theorem warningSigns :
  let f := fun (vehicle site gap : Nat) (police fire files : Bool) =>
    (decide (6 ≤ vehicle),decide (6 ≤ site ∧ gap ≤ 50),police && fire,files)
  f 5 6 50 true true false = (false,true,true,false) ∧ f 6 6 51 true false true = (true,false,false,true) ∧
  f 6 7 45 true true true = (true,true,true,true) := by decide


--@ 13094 13099 13100 | 完整州内包装液奶促销申报提前至少三十日。十工作日内仅请求补件可及时回应但按决定定义未发决定，孤立文义仍推无限制批准 | 有效电子减价券、必要补件、原通知完整、无别项停止事由。三个输出为提前申报、及时回应和第十工作日届满按21.07(4)之效果，未推实体价款合法
theorem coupon :
  let f := fun (lead ask determination : Nat) =>
    (decide (30 ≤ lead),decide (ask ≤ 10 ∨ determination ≤ 10),decide (10 < determination))
  f 30 9 12 = (true,true,true) ∧ f 29 11 10 = (false,true,false) ∧
  f 35 11 13 = (true,false,true) ∧ f 31 10 10 = (true,true,false) := by decide

--@ 13094 13100 | 若另设补件暂停，自收件起固定十工作日与暂停后两读推准差集恰为及时请求且迟发决定落入延长窗；所有发文日不变当且仅当请求逾期或暂停零日 | 必要补件已提出，两钟均观察到决定发出日，有效初报，假设整段停时在决定前完成且在届满前合法触发。量化的是算术门，非断定有停时依据
theorem couponDelay (ask pause : Nat) :
  let stop := if ask ≤ 10 then pause else 0
  let strict := fun issued => 10 < issued
  let toll := fun issued => 10+stop < issued
  (∀ d, toll d → strict d) ∧
    (∀ d, (strict d ∧ ¬toll d) ↔ ask ≤ 10 ∧ 11 ≤ d ∧ d ≤ 10+pause) ∧
    ((∀ d, strict d ↔ toll d) ↔ 10 < ask ∨ pause = 0) := by
    intro stop strict toll
    refine ⟨?_,?_,?_⟩
    · intro d; dsimp [strict,toll]; omega
    · intro d; dsimp [strict,toll,stop]; split <;> omega
    · constructor
      · intro h; specialize h (10 + stop); dsimp [strict,toll,stop] at h; split at h <;> omega
      · intro h d; dsimp [strict,toll,stop]; split <;> omega

--@ 13094 13096 13097 | 持牌次经销商仅送家庭或同时低于二十批发账户及二十万美元月均可免报告，不能绕过另以每次到货25箱计的零售商换供通知 | 同一经营者兼零售门店，报表门按次经销商资格，换供按门店，主管已要求，突增紧急需要即时补货时改事后两周内报
theorem dealer :
  let f := fun (home urgent : Bool) (accounts sales cases deadline : Nat) =>
    (home || decide (accounts < 20 ∧ sales < 200000),
      decide (25 ≤ cases) && !urgent,decide (25 ≤ cases ∧ deadline ≤ 14) && urgent)
  f true false 0 230000 25 19 = (true,true,false) ∧
  f false true 19 199999 25 14 = (true,false,true) ∧
  f false true 20 199999 25 15 = (false,false,false) ∧
  f false false 18 200000 24 9 = (false,false,false) := by decide

--@ 13098 13100 13101 | 批发价低于推定最低成本可先证实更低实际成本；促销低于成本或掠夺性任一可致否决，牌照制裁先给公平听证机会 | 成本已按法确定，不主张证低即可低于实际成本。三项独立门，限确有违规才比较制裁程序，拒券不等于罚证
theorem pricing :
  let f := fun (proof below predator hearing : Bool) =>
    (proof && !below,below || predator,hearing)
  f true false true false = (true,true,false) ∧ f true true false true = (false,true,true) ∧
  f false false false true = (false,false,true) ∧ f true false false true = (true,false,true) := by decide


--@ 13053 13054 13056 13058 | 商业宠粮分发须注册，风味称谓须可检或宠物能辨且标明来源，成分表连贯同字号独立检验 | 固定非例外宠粮，来源包括名称与成分匹配，风味字号等足，成分完整
theorem flavors :
  let f := fun (registered test sensory source joined uniform : Bool) =>
    (registered,(test || sensory) && source,joined && uniform)
  f true false true true false true = (true,true,false) ∧ f false true false true true true = (false,true,true) ∧
  f true true true false true false = (true,false,false) ∧ f true false false true true true = (true,false,true) := by decide

--@ 13057 13059 13060 | 宠粮保证分析禁止滑动区间，联邦正式或临时列色且按其条件才给出本证据路，犬猫热量须另栏按公斤且宣誓证明 | 不推无列名即不安全。固定已声称热量，用正确方法及其他要素齐，家庭单位仅属可加
theorem calories :
  let f := fun (sliding final provisional follows apart kilo affidavit : Bool) =>
    (!sliding,(final || provisional) && follows,apart && kilo && affidavit)
  f true true false true true true true = (false,true,true) ∧ f false false true false true false true = (true,false,false) ∧
  f false false true true false true true = (true,true,false) ∧ f false true false true true true false = (true,true,false) := by decide

--@ 13062 13063 13064 13066 | 普通商品饲料分发需注册，主展示面净重净容净数任一，品牌不能进原料栏且所列原料字号一致 | 非定制及其他豁免，注册与标签各审，名称适当、不涉其他标示缺陷
theorem display :
  let f := fun (filed weight volume count branded uniform : Bool) =>
    (filed,weight || volume || count,!branded && uniform)
  f true false true false true true = (true,true,false) ∧ f false false false true false true = (false,true,true) ∧
  f true false false false false false = (true,false,false) ∧ f true true false false false true = (true,true,true) := by decide

--@ 13067 13069 | 含添加剂的定制料同受常人可懂指示义务；商业料标签获批前可被要求举证安全及有效，不是提交指示本身即足 | 第一分量两种主体均比较，第二分量限商业料审批、已符合其余义务，未索证不代表监管者确认安全
theorem labelReview :
  let f := fun (lay requested safe effective : Bool) => (lay,!requested || (safe && effective))
  f true true false true = (true,false) ∧ f false false false false = (false,true) ∧
  f true true true false = (true,false) ∧ f true true true true = (true,true) := by decide

--@ 13072 13073 13075 | 属农业石灰材料时分发须登记，散装要交货单，袋装须外附显著标签，均列生产或分销者资料及品牌 | 只测经确定的中和土壤酸性钙镁产品，无其他品类重合，商标等作为品牌，其他资料另足
theorem bulk :
  let f := fun (registered loose slip tag brand : Bool) =>
    (registered,(if loose then slip else tag) && brand)
  f false true true false true = (false,true) ∧ f true true false true true = (true,false) ∧
  f true false false true false = (true,false) ∧ f true false false true true = (true,true) := by decide

--@ 13076 | 半年检查费按每吨0.15美分字面与按每吨15美分假设作比较，五美元最低费下两算相同恰不超33整吨 | 限普通商业肥料非制造商交易、包装超过十磅，整数吨、金额百分之一美分，不取整，不判主管实收
theorem inspectionFee (tons : Nat) :
  let cents := max 50000 (15*tons)
  let dollars := max 50000 (1500*tons)
  (cents ≤ dollars) ∧ ((cents = dollars) ↔ tons ≤ 33) ∧
    ((cents = 50000) ↔ tons ≤ 3333) := by dsimp; omega


--@ 13105 13116 | 五名不同农业保留地所有人书请会议须六十日内召开且通知早于会至少十四日，同日兼作区域复核听证时指引另需力求提前二十一日邮发 | 两类重合纯属假设，同时发给全体，第三列测邮发时间目标非保证收件或断定善意，少于五人不排主动召开
theorem aprMeeting :
  let f := fun (owners elapsed gap : Nat) =>
    (decide (5 ≤ owners),decide (elapsed ≤ 60 ∧ 14 ≤ gap),decide (21 ≤ gap))
  f 5 60 14 = (true,true,false) ∧ f 4 48 21 = (false,true,true) ∧
  f 6 61 24 = (true,false,true) ∧ f 5 57 13 = (true,false,false) := by decide

--@ 13106 13107 13108 13109 | 跨两镇单宗申请可一份，分送两镇，活跃农园且完整送达触发部门评估。ALPC优先考虑保育、适用性与两种市场价值 | 固定委员确在另行评估，申请已交专员，申请内容完整与分送分测。第三位只检既有估价时必考虑的要素，非批准条件
theorem twoTowns :
  let f := fun (east west farm complete resource soils market ag : Bool) =>
    (east && west,farm && complete,resource && soils && market && ag)
  f true false true true true true true false = (false,true,false) ∧
  f true true false true true true true true = (true,false,true) ∧
  f true true true false false true true true = (true,false,false) ∧
  f true true true true true true true true = (true,true,true) := by decide

--@ 13110 13112 13116 | 转让前会议先于通知，优先购买权下含非受限地块通常要书面分摊；若原APR另明与规章矛盾的要求依APR | 限明含会前置的APR，已收购买要约、分摊相关。假设冲突仅涉可另约的分摊内容且APR明许免分摊，书告与其他材料齐，非凌驾成文法
theorem parcelSale (meeting notified : Nat) (apportioned excepted : Bool) :
  let default := meeting < notified ∧ apportioned = true
  let amended := meeting < notified ∧ (apportioned = true ∨ excepted = true)
  (default → amended) ∧ ((amended ∧ ¬default) ↔
      meeting < notified ∧ apportioned = false ∧ excepted = true) := by
    cases apportioned <;> cases excepted <;> simp

--@ 13111 13115 | 特别许可完整申请九十日内审，拒绝须书告听证权，可设请求期限不超二十一日。及时受理后委员会决定而非听证官终决 | 固定受影响所有人，已纳入c.20第23(c)期限，假设书面决定订具体天数，发收同日，无延展，第二列检有效期限下及时请求
theorem denial :
  let f := fun (review cap response : Nat) (rights committee : Bool) =>
    (decide (review ≤ 90),rights && decide (cap ≤ 21 ∧ response ≤ cap),committee)
  f 90 21 21 true false = (true,true,false) ∧ f 91 20 21 true true = (false,false,true) ∧
  f 70 22 9 true true = (true,false,true) ∧ f 43 18 18 false false = (true,false,false) := by decide

--@ 13115 | 行使农业优先购买权三工作日书告，收到后十工作日可求听证，听证后十五工作日终决。另有两期合计少于九十日的书面延长同意要求 | 通知用认证邮件已附权告，收件起算按业主收到机关决定，合理听证期另足。最后两段为转让权下协议行权与完成买卖天数
theorem purchase :
  let f := fun (issue ask final window sale : Nat) =>
    (decide (issue ≤ 3 ∧ ask ≤ 10 ∧ final ≤ 15),decide (window + sale < 90))
  f 3 10 15 60 30 = (true,false) ∧ f 2 11 14 50 39 = (false,true) ∧
  f 4 8 16 60 50 = (false,false) ∧ f 3 9 15 45 44 = (true,true) := by decide

--@ 13113 13114 | 仅质疑农业适宜性不能自行解除永久限制，须交对价说明和估价，合规检查可预告进入；违规答复书面依通知期 | 所有者同时申请解除且被查，三列分检申请件、授权检查有先行通知、已送达违规书告下答复。未用OCR缺字处推议决票数
theorem releaseReview :
  let f := fun (consideration appraisal prior written : Bool) (period delivered : Nat) =>
    (consideration && appraisal,prior,written && decide (delivered ≤ period))
  f true false true true 9 9 = (false,true,true) ∧ f true true false true 9 10 = (true,false,false) ∧
  f false true false false 20 12 = (false,false,false) := by decide

--@ 13117 13118 13119 13121 | 农业单元需主要农业且正常业务有销售，缺项足作拒登记事由。单元上有效登记才有列明许可豁免，新登另须开业前三十日送地方卫生部门并举证 | 固定其余拒绝事由均无，登记为另给状态。前一年未登记，限同日完成送件与证明，不排其他法
theorem unit :
  let f := fun (primary sales registered : Bool) (lead : Nat) =>
    (!(primary && sales),primary && sales && registered,decide (30 ≤ lead))
  f true false false 30 = (true,false,true) ∧ f true true false 29 = (false,false,false) ∧
  f true true true 31 = (false,true,true) ∧ f false true false 17 = (true,false,false) := by decide


--@ 13155 13156 13159 23312 | 牛奶抵免按2023年起授权基数八百万，若仍取规章固定六百万封顶，与同步改顶只在计入月数十至十二个月有差。相较旧基数且旧顶，保留旧顶的新基数只在无触发或全年触发时金额不变 | 2022税年与随后税年，日期指纳税年度开始日。按百万美元金额乘十二避免舍入。授权上限等于计算基数作输入，保持触发月数及产量不变，未假定新法须用足或实际发了多少
theorem dairyCeiling (start months : Nat) (range : months ≤ 12) :
  let base := if 20230101 ≤ start then 8 else 6
  let unchanged := min (6*months) 72
  let retained := min (base*months) 72
  let adapted := min (base*months) (base*12)
  (unchanged ≤ retained ∧ retained ≤ adapted) ∧
  ((retained ≠ adapted) ↔ 20230101 ≤ start ∧ 10 ≤ months) ∧
  ((retained = unchanged) ↔ start < 20230101 ∨ months = 0 ∨ months = 12) ∧
  (start = 20230101 → months = 12 → retained = 72 ∧ adapted = 96) := by
  dsimp; split <;> omega

--@ 13155 13156 13159 23312 | 若法条低于仅作全年资格门、规章不高于用来计月，无跌破而有相等月份才与无此门的金额有差；已跌破时把每月都改严格亦可少算 | 农场价与法定市场价相同、价格齐备，旧基数六百万，金额单位五十万美元，不排其他资格门。三种政策阅读，不推均为法律
theorem threshold (below tied : Nat) (year : below + tied ≤ 12) :
  let formula := below+tied
  let gated := if 0 < below then formula else 0
  ((formula ≠ gated) ↔ below = 0 ∧ 0 < tied) ∧
    ((below < gated) ↔ 0 < below ∧ 0 < tied) ∧
    (gated ≤ 12) := by
  dsimp; split <;> omega

--@ 13160 23312 | 抵免大于税额时退还全额差，零税额且正抵免落入两支而金额相合。规章三项逐列只在税额与抵免相等且正时都未中 | 自然金额，已经核准抵免，不计利息。零税分支按字面覆盖零抵免，等额时用一般相抵补足仅为计算对照
theorem refund (tax credit : Nat) :
  let listed := credit < tax ∨ tax = 0 ∨ tax < credit
  ((¬listed) ↔ credit = tax ∧ 0 < tax) ∧
  (tax = 0 → tax < credit → credit-tax = credit) ∧
  (tax < credit → tax + (credit-tax) = credit ∧ tax-credit = 0) ∧
  (tax = credit → tax-credit = 0 ∧ credit-tax = 0) := by
  dsimp; omega

--@ 13157 13158 13159 | 奶业抵免申报次年一月十五日前含当天；差异双方各五工作日，确定数额与名单报税务机关均一月底前，不能由补正另起月末 | 生产记录被通知有异，回复足证，先定后报。2024年度，日期为次年有效月日编码，工作日独算，无顺延
theorem monthEnd :
  let f := fun (disclose reply answer determine send : Nat) =>
    (decide (disclose ≤ 115),decide (reply ≤ 5 ∧ answer ≤ 5),decide (determine ≤ 131 ∧ send ≤ 131))
  f 115 5 5 130 131 = (true,true,true) ∧ f 116 4 6 129 131 = (false,false,true) ∧
  f 112 5 4 131 201 = (true,true,false) := by decide

--@ 13161 | 上一年款额纠错申请须十月一日内足四分之一署名，转呈十工作日、委员会三十日认定；如举行听证则通知后七到二十一日，确认有错另十工作日重算 | 前一年度，四十户，以十户恰足避开取整；书面具结且内容有效，分别自法定事件起算，按已选择听证且有错的案件
theorem correction :
  let f := fun (date signed transmit decision hearing recalc : Nat) =>
    (decide (date ≤ 1001 ∧ 4*signed ≥ 40),decide (transmit ≤ 10 ∧ decision ≤ 30),
     decide (7 ≤ hearing ∧ hearing ≤ 21),decide (recalc ≤ 10))
  f 1001 10 10 30 7 11 = (true,true,true,false) ∧ f 930 9 11 20 21 10 = (false,false,true,true) ∧
  f 1002 10 8 31 6 9 = (false,false,false,true) := by decide


--@ 13122 13125 13130 | 注册奶场对接触岗位实际患传染病者或携带者禁工，雇方连疑似也受限。大规模改造挤奶中心须开工前送批 | 仅职业资格及规划，假定岗位涉及法定对象，疑似而未证实时第一列指未由现有事实确认劳动者一侧禁止。非诊断
theorem employment :
  let f := fun (ill carrier suspected : Bool) (file start : Nat) =>
    (ill || carrier,ill || carrier || suspected,decide (file < start))
  f false false true 1 3 = (false,true,true) ∧ f false true false 2 2 = (true,true,false) ∧
  f true false false 4 7 = (true,true,true) := by decide

--@ 13132 13133 13140 | 州外奶场来州销售仍看州登记，续证至少提前三十日。州内每六月必检，州外同周期是可检 | 州内外普通流通适法场景且无证转让，第一项只测有效证，第三项仅为必检周期，排申请另触发的检查
theorem milkFarms :
  let f := fun (outside registered : Bool) (lead gap : Nat) =>
    (registered,decide (30 ≤ lead),outside || decide (gap ≤ 6))
  f true false 30 7 = (false,true,true) ∧ f false true 29 7 = (true,false,false) ∧
  f false true 30 6 = (true,true,true) := by decide

--@ 13131 13137 13138 | 奶场证即时停牌与书令送达分开，拒查得即时停，建议停牌令现场决定生效，张贴时不在场证主仍需送副本；用场地张贴作替代送达另要通常方式失败及住所未知 | 假定书令及授权齐，确已选择拒查即停且证主不在，第三项仅测替代张贴资格，不推所有张贴均完成送达
theorem dairyOrder :
  let f := fun (refusal onsite failed unknown : Bool) =>
    (refusal,refusal && onsite,failed && unknown)
  f true true false true = (true,true,false) ∧ f true true true false = (true,true,false) ∧
  f true false true true = (true,false,true) ∧ f false false false false = (false,false,false) := by decide

--@ 13139 13151 13152 | 奶场一般违规书面声明纠正后一周内检查，查明足够即复证；奶站听证可打指定电话，复证申请却要书面且全纠正、合发证条件也只是可复 | 农场排27.18(2)，已书申且检查时间与结论独立。奶站已停许可，申请形式统一为书面或合规电话，非将听证当复证
theorem reinstatement :
  let f := fun (lag : Nat) (justified written telephone corrected eligible : Bool) =>
    (decide (lag ≤ 7),justified,written || telephone,written && corrected && eligible)
  f 8 true false true true true = (false,true,true,false) ∧ f 7 false true false true true = (true,false,true,true) ∧
  f 5 true true false true false = (true,true,true,false) := by decide

--@ 13142 13143 13144 13145 | 场方采用PMO附录排A等，厂方章取最新定义但排D等，不因转引单为监管奶场适用，特定州外加工厂排除 | 只比农场附录A或B、厂方定义D或其他未排且无本地替代者。限州外成品入州厂，其排除条件为只加工所列超巴氏或无菌产品，避混合产品推断
theorem milkReferences :
  let f := fun (appendixA solelyFarm excluded defD : Bool) =>
    (!appendixA,!solelyFarm && !excluded && !defD)
  f true false false false = (false,true) ∧ f false false false true = (true,false) ∧
  f false true false false = (true,false) ∧ f true false true false = (false,false) := by decide

--@ 13146 13148 13149 13150 | 奶站合理时段出示身份可查，即时健康危险得紧急停，写明理由与生效日等另检，张贴生效不等于送达 | 许可接收站，授权者，前两门分开。已作停证时比较命令要件，名称地点齐，未把28.07(1)(e)疑似错误转引当作明确送达依据
theorem station :
  let f := fun (id reasonable danger posted reasons date : Bool) =>
    (id && reasonable,danger && posted,reasons && date)
  f true true true true true false = (true,true,false) ∧ f false true true false true true = (false,false,true) ∧
  f true false true true false true = (false,true,false) := by decide

--@ 13153 | 非获证厂乳品违法流通的首次和二次罚金范围仅重合一千，二次与后续罚金重合五千，后续另列至少六月监禁 | 限条载事由与罚则文字，已认定次数且无其他处罚，不能由罚金额反推次数或实际量刑
theorem milkPenalty (fine : Nat) :
  let first := 500 ≤ fine ∧ fine ≤ 1000
  let second := 1000 ≤ fine ∧ fine ≤ 5000
  let subsequent := fun months => fine = 5000 ∧ 6 ≤ months
  ((first ∧ second) ↔ fine = 1000) ∧
   ((second ∧ subsequent 6) ↔ fine = 5000) ∧ ¬subsequent 5 := by dsimp; omega


--@ 13137 13149 | 奶场建议即时停证令按现场决定生效、奶站即时停证令按现场张贴生效。若前者较早，统一按张贴恰漏掉决定至张贴之前 | 两主体各自适格授权者已决定并随后张贴，使用同一整数时标比较(1)(e)原词，不推建议令等同于最终执法令或已送达
theorem postingClock (onsite posting observation : Nat) (ordered : onsite ≤ posting) :
  let farm := onsite ≤ observation
  let station := posting ≤ observation
  (station → farm) ∧ ((farm ∧ ¬station) ↔ onsite ≤ observation ∧ observation < posting) ∧
    ((∃ t, onsite ≤ t ∧ ¬posting ≤ t) ↔ onsite < posting) := by
  refine ⟨by omega,by omega,?_,?_⟩
  · rintro ⟨t,h⟩; omega
  · intro h; exact ⟨onsite,by omega⟩


--@ 13182 13183 | 农地有指南不问面积应依指南计划，无指南时十英亩起须有替代计划。授权人也在31.03范围 | 限主管经营者本人施用或授权签约，不将十英亩门槛延伸为其他义务豁免，末列为合同授权者进入31.03
theorem acre :
  let f := fun (acres : Nat) (guide delegated : Bool) =>
    (guide,!guide && decide (10 ≤ acres),delegated)
  f 9 true false = (true,false,false) ∧ f 10 false true = (false,true,true) ∧
  f 9 false true = (false,false,true) ∧ f 11 true true = (true,false,true) := by decide

--@ 13184 13185 13187 | 非农草坪按检测不足或新建首季两路，检测限本单元三年内。零售商分陈与11乘17英寸告示不因适用任一路而免 | 仅第一次，排后续须检测，固定合法实验室、已判不足、新建为裸地。零售牌短长边分开，文字位置合规，未核操作
theorem lawnNotice :
  let f := fun (age : Nat) (same established first separate : Bool) (width height : Nat) =>
    ((same && decide (age ≤ 3)) || (established && first),separate && decide (11 ≤ width ∧ 17 ≤ height))
  f 3 true false false true 11 17 = (true,true) ∧ f 4 true false false true 12 16 = (false,false) ∧
  f 1 false true true false 12 18 = (true,false) ∧ f 1 false true false true 11 17 = (false,true) := by decide

--@ 13181 13186 | 非专业为非受雇收费或不属任职工作；按该析取去除记档义务后，须记档恰同时满足两正项，错写合取会多纳入恰一正项者 | 仅非农草坪31.07所称植物营养物，适用者逐次记档且至少三年。是否收费受托与工作职责给定，未断言四类事实都存在
theorem professional (hire job : Bool) (months : Nat) :
  let duty := ¬ (hire = false ∨ job = false)
  let wide := ¬ (hire = false ∧ job = false)
  (duty ↔ hire = true ∧ job = true) ∧
    ((wide ∧ ¬duty) ↔ hire ≠ job) ∧
    ((¬(duty → 36 ≤ months)) ↔ hire = true ∧ job = true ∧ months < 36) := by
  cases hire <;> cases job <;> simp

--@ 13189 13190 | 研究教育用途可向部门申请豁免不等于获准，若另有不服罚款向行政争议部门十日内上诉 | 已定法定用途，具名研究者或教育机构，另受正式罚款通知，限本章罚款，未认定豁免溯及
theorem researchPetition :
  let f := fun (researcher school correct : Bool) (lag : Nat) =>
    (researcher || school,correct && decide (lag ≤ 10))
  f true false false 3 = (true,false) ∧ f false true true 11 = (true,false) ∧
  f false false true 10 = (false,true) := by decide

--@ 13201 13209 | 农产品合格豁免以三年合计直接售给合格用户严格过半、总额严格不足调整上限三倍，不可把逐年均须满足当等价 | 三年统一计价，金额上限已按2011基年调整。仅零售食品商，州内或距产地至多275英里为合格，其他买家为普通批发
theorem harvest :
  let localBuyer := fun (ma : Bool) (miles : Nat) => ma || decide (miles ≤ 275)
  let eligible := fun (direct other limit : Nat) => decide (other < direct ∧ direct + other < 3*limit)
  localBuyer false 275 = true ∧ localBuyer false 276 = false ∧ localBuyer true 300 = true ∧
  eligible (1+5+6) (6+2+3) 8 = true ∧ eligible (3*1) (3*6) 8 = false ∧
  eligible 12 12 9 = false ∧ eligible 13 11 8 = false := by decide

--@ 13209 13205 13208 | 获调整豁免仍禁止掺假或错标出售，记录须活动当时制作、签署注明日期且至少存两年，强制包装标签载农场名与完整地址 | 已定获豁免农场，仍须保存的记录、适用标签食品，均在州内。另有其他义务
theorem exemptFarm :
  let f := fun (bad mislabeled made signed : Bool) (months : Nat) (name address : Bool) =>
    (!(bad || mislabeled),made && signed && decide (24 ≤ months),name && address)
  f false true true true 24 true false = (false,true,false) ∧
  f true false true false 29 true true = (false,false,true) ∧
  f false false true true 23 true true = (true,false,true) := by decide

--@ 13203 13204 | 涵盖农场雇季节员工及其主管也须聘时及至少逐年培训，合理时段检查另含自愿登记受检农场 | 受训者固定接触涵盖产品或负责监督，第二项为通常入场权，非豁免、非特别检查
theorem produceStaff :
  let f := fun (covered opted hire : Bool) (gap : Nat) (reasonable : Bool) =>
    (!covered || (hire && decide (gap ≤ 12)),(covered || opted) && reasonable)
  f true false false 8 true = (false,true) ∧ f false true false 19 true = (true,true) ∧
  f true false true 13 false = (false,false) ∧ f true false true 12 true = (true,true) := by decide

--@ 13206 13207 | 农场无人时显著张贴命令，不服者按令书请听证自部门提供后二十一日；以迟后实际看到日为起算会使示例不同 | 已合法发令、厂址张贴算提供的假设，令载事由及救济，固定迟四日得知，排送达瑕疵及另有顺延
theorem postedFarm :
  let f := fun (day : Nat) (written : Bool) =>
    (written && decide (day ≤ 21),written && decide (day ≤ 25))
  f 21 true = (true,true) ∧ f 22 true = (false,true) ∧ f 26 true = (false,false) ∧
  f 10 false = (false,false) := by decide

--@ 13210 13212 13215 | 州内蛋鸡临时饲养目的的限时例外须任意二十四小时不超六且任意三十日不超二十四，发现违规可转检察长 | 固定适用农场主明知行为、无其他例外、已在合法检查中观察。只读35.06正文首段，排混入的35.07
theorem henFarm :
  let f := fun (daily rolling : Nat) =>
    let spared := decide (daily ≤ 6 ∧ rolling ≤ 24)
    (spared,!spared)
  f 6 24 = (true,false) ∧ f 5 25 = (false,true) ∧ f 7 20 = (false,true) := by decide

--@ 13213 13214 | 州内蛋品销售明知或应知上游违规与善意信赖保证或书面认证的抗辩分开。总括认证还要求全品合规 | 限明知交易、产品确涉适用违规。信赖与应知是否并存交个案，第三列为另批两品销售能否用全品声明内容门
theorem eggSeller :
  let f := fun (knew should good guarantee certificate first second : Bool) =>
    (knew || should,good && (guarantee || certificate),first && second)
  f false true false true false true false = (true,false,false) ∧
  f false false true false true true true = (false,true,true) ∧
  f true false false false true false true = (true,false,false) := by decide


--@ 5469 5470 5480 5481 | 曾受拘留者的部门档案请求者也进入一般记录章，但符合公共目的研究定义的请求转入外部研究章，不从记录章直接得访问权 | 固定已离所，外部人员采用访谈、调查问卷及档案查阅，研究目的唯一变量，非研究时仅为普通请求
theorem former :
  let f := fun (former publicPurpose requester : Bool) =>
    (former && requester && !publicPurpose,former && publicPurpose)
  f true true true = (false,true) ∧ f true false true = (true,false) ∧
  f true true false = (false,true) := by decide

--@ 5471 5472 5473 | 少年参加研究需本人同意，未满十八另需监护同意，报酬细节报审不代替明确书面准许，部门雇员则不得收报酬 | 固定在所直接接触研究，拟付青年报酬，依法告知且其余审查齐。三列分为同意、报酬申报兼书准、员工收款合规
theorem consent :
  let f := fun (age : Nat) (self guardian details written staffPaid : Bool) =>
    (self && (guardian || decide (18 ≤ age)),details && written,!staffPaid)
  f 17 true false true true true = (false,true,false) ∧ f 18 true false true false false = (true,false,true) ∧
  f 17 false true false true false = (false,false,true) ∧ f 16 true true true true false = (true,true,true) := by decide

--@ 5476 5478 5485 5486 | 部门雇员与签约者受约束，告知和培训并行。外人查阅须留含授权人日志，违反本编且违反66A时进入所列制裁风险 | 固定持档场所由部门雇员管理，访问者仅外部或履职内部，日志其余项目齐，制裁为可能，非认定其他法责任
theorem audit :
  let f := fun (notice training outsider author also : Bool) =>
    let gap := outsider && !author
    (notice && training,gap,gap && also)
  f true false true false true = (false,true,true) ∧ f true true true false false = (true,true,false) ∧
  f false true false false true = (false,false,false) ∧ f true true true true true = (true,false,false) := by decide

--@ 5482 5484 | 司法强制索档时易识别且非公开等排除的资料须合理告知或合法扣留通知；多次无果后遮除个人资料才提供 | 仅管理的少年档案，排情报、评估与刑事记录，合法不告知与失联不交叠。第三项要求遮除按明确多次未能联系，非直接命令公开
theorem personal :
  let f := fun (identified publicRecord notified lawful attempts : Bool) =>
    let personal := identified && !publicRecord
    (personal,!personal || notified || lawful,personal && attempts)
  f true false false false true = (true,false,true) ∧ f true true false false true = (false,true,false) ∧
  f true false false true false = (true,true,false) ∧ f false false false false true = (false,true,false) := by decide

--@ 5475 5487 5488 5489 5491 5492 | 法院交付后须分类，评估与最严重交付罪行的建议量纳入，公开分类表每年审，未满十四不得硬件保安安置 | 比较仅候审和正式交付。适格员工，已考虑既往及轻重，第三项为指定安置只过年龄门，分类表公开复核独立
theorem placement :
  let f := fun (committed assessed highest published annual : Bool) (age : Nat) =>
    (committed && assessed && highest,published && annual,committed && decide (14 ≤ age))
  f false true true true true 15 = (false,true,false) ∧
  f true true true true false 13 = (true,false,false) ∧ f true true false false true 14 = (false,false,true) ∧
  f true true true true true 14 = (true,true,true) := by decide

--@ 5498 5499 | 部门及同址服务项目才适用本章力控限制，运输机械束缚例外。须有危险且无可能有效替代、雇员专训，任一不足均不能通过 | 限程序安全场景，仅测必要门，非同址服务商另受发牌机构规范，排除不等于允许。其余降级措施已尽
theorem protections :
  let f := fun (direct together transit danger alternative trained : Bool) =>
    let applies := (direct || together) && !transit
    (applies,applies && danger && !alternative && trained)
  f false true false true true true = (true,false) ∧ f false false false true false true = (false,false) ∧
  f true false true true false true = (false,false) ∧ f true false false true false false = (true,false) ∧
  f false true false true false true = (true,true) := by decide

--@ 5505 5519 5523 | 条件自由撤销须先考虑合理替代含分级回应，正式解除交付的个案管理与向每位依法有权者及时告知另判 | 两个不同时间节点，已正式交付。前列仅核程序必要条件，第二为部门人员适用范围，末列两个适格受告人
theorem discharge :
  let f := fun (alternatives steps manager person family : Bool) =>
    (alternatives && steps,manager,person && family)
  f true false true true true = (false,true,true) ∧ f true true false true false = (true,false,false) ∧
  f false false true false true = (false,true,false) := by decide


--@ 4597 4598 4599 4603 | 犬猫机构初次预定使用及续期均至少提前六十日，年度报告另在三十日线，机构留档三年 | 州办研究机构新计划，未落入生效过渡，续期另按发证后下一六月三十日，单独考察每项期限，不推迟报必失待决延续
theorem renewal :
  let f := fun (first renew report stored : Nat) =>
    (decide (60 ≤ first),decide (60 ≤ renew),decide (30 ≤ report),decide (3 ≤ stored))
  f 60 59 31 3 = (true,false,true,true) ∧ f 59 60 29 4 = (false,true,false,true) ∧
  f 61 61 30 2 = (true,true,true,false) := by decide

--@ 4601 4602 4604 | 所有权改变七日口报，追加文件自索取三十日内收到，每年每设施检查至少四次。检查报告按公开档案由专员保管 | 固定已及时申请及口报后被要求补正，检查为合适时间，公开性限检查报告，次数按两址非合并
theorem inspections :
  let f := fun (oral asked arrived left right : Nat) (publicRecord held : Bool) =>
    (decide (oral ≤ 7 ∧ arrived ≤ asked+30),decide (4 ≤ left ∧ 4 ≤ right),publicRecord && held)
  f 7 11 41 4 4 true false = (true,true,false) ∧ f 8 14 42 3 5 true true = (false,false,true) ∧
  f 5 8 39 6 5 false true = (false,true,false) := by decide

--@ 4605 | 整改期最长六十日，十日内复议书请且专员十日未处按驳回，非紧急期间停止进度，紧急时不停止，因此六十日令可在通常第七十日到期 | 固定第七日有效收件、原令未改且无作为至期满，文件送达与递交同日，按整日区间，仅比较最后可整改日
theorem toll (limit day : Nat) (valid : 7 < limit ∧ limit ≤ 60) :
  let normal := day ≤ limit+10
  let urgent := day ≤ limit
  ((normal ∧ ¬urgent) ↔ limit < day ∧ day ≤ limit+10) ∧
   (normal → day ≤ 70) ∧ (limit = 60 → day = 70 → normal ∧ ¬urgent) := by dsimp; omega

--@ 4606 4607 | 行政处分以前先考通知程序，收通知三十日内申请、申请后二十一日内答辩、开听十五日前通知；处分资格还须不适格与不合公益 | 已发由专员签具的有效书面行动通知，期限分别从各时点计，后一列仅查两实体认定，不推必处分
theorem notice :
  let f := fun (ask answer lead : Nat) (unfit against : Bool) =>
    (decide (ask ≤ 30 ∧ answer ≤ 21 ∧ 15 ≤ lead),unfit && against)
  f 30 21 15 true false = (true,false) ∧ f 29 22 20 true true = (false,true) ∧
  f 31 18 15 false true = (false,false) ∧ f 25 20 14 true true = (false,true) := by decide

--@ 4614 4619 | 受训员工充足且有照护背景者监督，不能替代机构授权个人或委员会监督合规兼作联络人 | 角色可以重叠，第一项为照护管理，第二项为制度联络
theorem oversight :
  let f := fun (adequate background person panel liaison : Bool) =>
    (adequate && background,(person || panel) && liaison)
  f true true false false true = (true,false) ∧ f false true false true true = (false,true) ∧
  f true true true false true = (true,true) ∧ f true false true false false = (false,false) := by decide

--@ 4421 4422 4424 4425 | 仅列配料不推特征口味。实际特征口味在普通零售店禁止销售、宣传且须张贴禁售告示，合规吸烟吧限现场消费例外 | 已依法判定非烟草风味，限州内普通店与符合法律的吸烟吧，假设联邦另足，宣传只测拟售禁止商品这一门，末列为特定告示义务
theorem retail :
  let f := fun (taste bar site : Bool) =>
    let blocked := taste && !(bar && site)
    (blocked,blocked,!bar)
  f true false true = (true,true,true) ∧ f true true false = (true,true,false) ∧
  f true true true = (false,false,false) ∧ f false false false = (false,false,true) := by decide

--@ 4423 4430 4434 | 2019年12月11日前已营业且守当时许可的专门店，后无地方要求时保留市证例外；固定非流动经营及同意突检仍须 | 按该日及以后经营，地方规则适格且不抵触，第一项为必须持市证。已获原许可条件输入独立于在营日期
theorem grandfather :
  let f := fun (opened : Nat) (old localRule fixed consented : Bool) =>
    (decide (20191211 ≤ opened) || !old || localRule,fixed && consented)
  f 20191210 true false false true = (false,false) ∧ f 20191211 true false true true = (true,true) ∧
  f 20191105 true true true false = (true,false) ∧ f 20191001 false false true true = (true,true) := by decide

--@ 4422 4426 | 专门店入店和购买均验二十一岁，不因不买而免前者；远程另查数据库与交付成年签收、分表限制 | 照片证件有效，远程仅查本款最低验证要件，不推交易渠道本身获准，限用另足，实体与远程作不同场景
theorem access :
  let f := fun (age : Nat) (entry sale db : Bool) (recipient : Nat) (separate : Bool) =>
    (entry && decide (21 ≤ age),sale && decide (21 ≤ age),decide (21 ≤ age ∧ 21 ≤ recipient) && db && separate)
  f 21 true false true 20 true = (true,false,false) ∧ f 20 true true true 21 true = (false,false,false) ∧
  f 30 false true true 25 false = (false,true,false) ∧ f 33 true true true 21 true = (true,true,true) := by decide

--@ 4427 4428 4429 | 折价或免费券禁止接受，原厂包装与儿童防护封装要求并存 | 固定明知、商品为含尼古丁液体，标价正，报价含用券，未推等价券当然可用
theorem packageSale :
  let f := fun (list paid : Nat) (factory child : Bool) =>
    (decide (paid < list),factory && child)
  f 5 0 true true = (true,true) ∧ f 5 5 true false = (false,false) ∧
  f 5 4 false true = (true,false) := by decide

--@ 4432 4433 | 有合理理由相信拒查或逾期未改可发停止令，不直接等同紧急免事前程序；紧急令遵从后书请另有送达后七日 | 限地方机关、紧急须公共健康确需略过普通程序，末列另以有效紧急令是否遵从及书请期限测，未推罚款
theorem localOrder :
  let f := fun (refused late urgent necessary complied : Bool) (days : Nat) =>
    (refused || late,urgent && necessary,complied && decide (days ≤ 7))
  f true false false true true 8 = (true,false,false) ∧ f false true true true true 7 = (true,true,true) ∧
  f false false true true false 5 = (false,true,false) := by decide


--@ 12577 12578 12579 12596 | 大池塘高水位下无既有有效授权的新建构筑物须先书面授权，既有有效范围内同材同址同尺度维修无需修证 | 不属立法豁免或9.05(3)等其他例外。第一项限新建开工门，第二项仅测另案维修依旧证无需申请
theorem waters :
  let f := fun (below : Bool) (issued start : Nat) (valid same : Bool) =>
    (!below || decide (issued < start),valid && same)
  f true 4 4 true true = (false,true) ∧ f true 3 4 false true = (true,false) ∧
  f true 8 5 true false = (false,false) := by decide

--@ 12580 12587 12590 | 适用性确认向部门同时送当地所列四方，首次申请时缴不可退费，未索更多资料时收件与评论截止较晚者加六十日 | 单镇有港务长，四方含规划、保护、地方官、港务长，其余通知齐，固定无费减免
theorem determination :
  let f := fun (copies : Nat) (fee : Bool) (receipt close ruling : Nat) =>
    (decide (copies = 4) && fee,decide (ruling ≤ max receipt close+60))
  f 4 true 5 21 81 = (true,true) ∧ f 3 true 5 21 82 = (false,false) ∧
  f 4 false 25 21 85 = (false,true) := by decide

--@ 12581 12597 | 获准地方项目的小型住宅附属物无州授权时须地方年度申请，已录且有效的州许可证随产权变更自动转，除非另约 | 同一建筑分别测地方申请要求与有州证时转让，产权已登记，排临时浮体港务长许可证
theorem harbor :
  let f := fun (program license recorded exception : Bool) =>
    (program && !license,license && recorded && !exception)
  f true false false false = (true,false) ∧ f true true true false = (false,true) ∧
  f true true true true = (false,false) ∧ f false true false false = (false,false) := by decide

--@ 12582 12601 | 公害可求纠正，特定危航构筑物须促清除。证失效后高水位下除有利公益外应拆，以上则要求显著损害 | 首两项行政权限与义务，末项另以已收书面指示的原持有人为主体，高低二分排等线，不混合救济
theorem removal :
  let f := fun (nuisance danger below benefit harm : Bool) =>
    (nuisance,danger,if below then !benefit else harm)
  f true false true false false = (true,false,true) ∧ f true true true true false = (true,true,false) ∧
  f false false false false true = (false,false,true) ∧ f true false false false false = (true,false,false) := by decide

--@ 12583 12603 12604 | 一般许可证和试验项目规则均自2014年5月23日施行，前者限非商业小规模临水住宅附属，后者最小影响才可酌发 | 比较同期两个独立申请，限9.29、9.30特定路径，排过渡案。其他条件另足，未将生效日等同实际签发日
theorem effective :
  let f := fun (d : Nat) (commercial accessory minimal : Bool) =>
    (decide (20140523 ≤ d) && !commercial && accessory,decide (20140523 ≤ d) && minimal)
  f 20140522 false true true = (false,false) ∧ f 20140523 false true false = (true,false) ∧
  f 20260201 true true true = (false,true) := by decide

--@ 12585 12586 12588 | 大型复杂项目经请应先咨询；仅由临水及其合格附属用途组成仍属临水，混入他用、开听证或拒绝则必须书面决定 | 唯一待判用途已分三类，其余均临水，排另有书面评论而仅草案路径。第二项为必须决定，未禁止自愿发
theorem waterDependent :
  let f := fun (ask water accessory hearing deny : Bool) =>
    (ask,!(water || accessory) || hearing || deny)
  f true false true false false = (true,false) ∧ f false false false false false = (false,true) ∧
  f false true false true false = (false,true) ∧ f true true false false true = (true,true) := by decide

--@ 12589 12598 12599 | 初次一般三十年，特别延长单一地类涨潮覆盖地六十五、填筑潮地九十九；续证再受原期限制且书请附图 | 主管按普通或延长另判，不取混合地块和无定期例外，其他适用要求均足
theorem termLimit :
  let f := fun (extended filled written : Bool) (original years : Nat) =>
    let cap := if extended then (if filled then 99 else 65) else 30
    (decide (years ≤ cap),written && decide (years ≤ min cap original))
  f false false true 28 30 = (true,false) ∧ f true false true 65 66 = (false,false) ∧
  f true true true 99 99 = (true,true) ∧ f true false false 65 61 = (true,false) := by decide

--@ 12591 12588 | 州内十居民适格组至少五人在当地且全员已评论并具结，书面决定后廿一日内送达上诉，不能等最终发证重启 | 留十名的路径，固定非临水要书面决定且发证晚十日，均以认可方式同时送三方。已履其他程序
theorem petition :
  let f := fun (localCount comments affidavits days : Nat) =>
    let group := decide (5 ≤ localCount ∧ comments = 10 ∧ affidavits = 10)
    (group,group && decide (days ≤ 21),group && decide (days ≤ 31))
  f 5 10 10 22 = (true,false,true) ∧ f 4 10 10 11 = (false,false,false) ∧
  f 6 10 9 20 = (false,false,false) ∧ f 5 10 10 21 = (true,true,true) := by decide

--@ 12592 12600 | 1984年1月1日以后证和图须六十日内登记否则无效，登记后三十日内书报且须早于开工；登记及时不保后两门 | 现行普通新证，单一地块，登记与开工时间序数，无其他无效事由，未将书报迟延推为当然无效
theorem recordGrant :
  let f := fun (registered notice works : Nat) =>
    (decide (60 < registered),decide (notice ≤ registered+30 ∧ notice < works))
  f 60 90 90 = (false,false) ∧ f 61 80 91 = (true,true) ∧ f 60 90 91 = (false,true) ∧
  f 45 76 92 = (false,false) := by decide

--@ 12593 12599 | 工完六十日与发证五年两线取早，完工在工期内也不能把最后六十日径加在五年末 | 固定无延长、无另定期限，五周年已换算日序、完工不晚于该日，申请不早于完工，限合规证请求，工程师材料已足
theorem finish (done limit : Nat) (ontime : done ≤ limit) :
  ((∀ date, done ≤ date → (date ≤ done+60 ∧ date ≤ limit ↔ date ≤ done+60)) ↔
    done+60 ≤ limit) := by
  constructor
  · intro h; specialize h (done+60) (by omega); omega
  · intro h d g; omega

--@ 12594 12595 | 紧急授权工程三十日延长可由地区主管书准，申请三十日延长却须专员，常规豁免另需无合理替代与减损补偿等 | 假设紧急事由延续至第31天，两个延期申请分别审批。后项另案已听证且必要性与书面认定齐
theorem emergency :
  let f := fun (regional commissioner none mitigate compensate : Bool) =>
    (regional,commissioner,none && mitigate && compensate)
  f true false true true false = (true,false,false) ∧ f false true false true true = (false,true,false) ∧
  f true true true true true = (true,true,true) := by decide


--@ 12605 12606 12607 12608 | 位于已填潮地且不属港口指定或特别环境区项目可过类别门，但湿地及环境审查与地方区划合规均需 | 固定适用湿地法、MEPA、地方区划，其他牌照门足，区划证明由适格官员出具书记签，不含特殊排除
theorem tidelands :
  let f := fun (previous wet review zoning : Bool) =>
    (previous,previous && wet && review && zoning)
  f true false true true = (true,false) ∧ f true true false true = (true,false) ∧
  f true true true false = (true,false) ∧ f true true true true = (true,true) := by decide

--@ 12609 12610 12612 | 保留公共使用与进入权、保留航用适宜性和可用性分查。公共码头限制外部步行通行须确有必要且写入牌照 | 固定州潮地在用且有公众权，必要限显著经营妨碍或码头安全，第三项即使通过仍须独立满足前两项
theorem publicWay :
  let f := fun (use access available suitable secure interfering stated : Bool) =>
    (use && access,available && suitable,(secure || interfering) && stated)
  f true false true true true false true = (false,true,true) ∧
  f true true true false true false false = (true,false,false) ∧
  f true true true true false true true = (true,true,true) := by decide

--@ 12611 12613 | 扩建相较基准泊位增十触发码头专项设计门，但只增九也不免一般工程师安全证明。总泊位超五十另有建议 | 固定既有码头增建结构，基准为法规生效时，排另定港口计划。第三项为通常建议数量，不代安全要求
theorem marina :
  let f := fun (initial now : Nat) (certified : Bool) =>
    (decide (initial + 10 ≤ now),certified,decide (initial+10 ≤ now ∧ 50 < now))
  f 41 50 false = (false,false,false) ∧ f 40 50 true = (true,true,false) ∧
  f 41 51 false = (true,false,true) := by decide

--@ 12614 | 航道低水基准超过二十英尺时，指定港区内或重要商业航行且不能合理移入，才过此限制 | 固定非ACEC且无其他例外，非工程指示
theorem depth (feet : Nat) (port major feasible : Bool) :
  let observed := feet ≤ 20 ∨ port = true ∨ (major = true ∧ feasible = false)
  ((¬observed) ↔ 20 < feet ∧ port = false ∧ (major = false ∨ feasible = true)) := by
  cases port <;> cases major <;> cases feasible <;> simp

--@ 12615 12616 12617 12618 12619 | 非临水用途在州潮地通常不得不合理减损、应留合理份额且公益优先。纯基础设施免前三款，仍须适当补偿减损及滨海政策一致 | 固定海岸非DPA，州有潮地且有构筑，设施专门措施包含适当开敞空间，适宜性已外判。后项为相应实体门
theorem infrastructure :
  let f := fun (infra retained share publicOnly mitigation coastal : Bool) =>
    coastal && (if infra then mitigation else retained && share && publicOnly)
  f true false false false true true = true ∧ f true true true true true false = false ∧
  f false true true false true true = false ∧ f false true true true false true = true ∧
  f true true true true false true = false := by decide

--@ 12272 12273 12274 | 集污项目预计流量中1995年7月1日已存部分至少85%，指定中心获准可例外；一般项目按评价数值排序，资料不足可不评 | 总流量正，排另定评分，分值为按书面标准已算值，假定高分在先，比较另一合格项目分值70，第三项限前两门均足
theorem ranking :
  let f := fun (old total : Nat) (center approved complete : Bool) (points : Nat) =>
    let ready := decide (85*total ≤ 100*old) || (center && approved)
    (ready,!complete,ready && complete && decide (70 < points))
  f 17 20 false false true 71 = (true,false,true) ∧ f 84 100 true false true 80 = (false,false,false) ∧
  f 80 100 true true false 90 = (true,true,false) ∧ f 83 100 true true true 66 = (true,false,false) := by decide

--@ 12278 12290 | 两类基金获准贷款均须MEPA门且争议或公益判断之一触发听证。若改合取，全部候选项目结果不变恰没有其余满足、无听证且单支为真的项目 | 限两基金共同门，排其他听证依据，P为给定固定项目集，公益与争议均为部门判断，第三第四输入为环境合规及有无听证
theorem hearings (P : Bool → Bool → Bool → Bool → Prop) :
  (∀ a b c h, P a b c h →
    (c = true ∧ ((a = true ∨ b = true) → h = true) ↔
     c = true ∧ ((a = true ∧ b = true) → h = true))) ↔
  ¬(∃ a b, P a b true false ∧ a ≠ b) := by
  constructor
  · rintro eq ⟨a,b,e,d⟩
    specialize eq a b true false e
    cases a <;> cases b <;> simp_all
  · intro no a b c h e
    have v : P a b true false → a = b := fun pe => Classical.byContradiction fun ne => no ⟨a,b,pe,ne⟩
    cases a <;> cases b <;> cases c <;> cases h <;> simp_all

--@ 12279 12291 | 两类项目五万以上含本数合同采用调整版平权条文，DBE积极努力覆盖三类分包不设此门，预期未达任一目标须及时书报 | 前者为受助地方单位，后者为适格借款人，均获贷。分包固定适格，末列为已有合理理由时的报告触发，不将努力等同达标
theorem equity :
  let f := fun (price : Nat) (effort federal state : Bool) =>
    (decide (50000 ≤ price),effort,federal || state)
  f 49999 false true false = (false,false,true) ∧ f 50000 true false true = (true,true,true) ∧
  f 42000 true false false = (false,true,false) ∧ f 51500 false true true = (true,false,true) := by decide


--@ 12282 12283 12284 | 非地方政府公共水系统，常年居民用接管十五或定期服务常住人口二十五任一即过社区定义，仍需项目权限，通常筑坝另排；机构预留额另途 | 固定非政府主体，项目为普通合规饮水改善或仅筑坝，主管无另定且无其他排除，不推实际资助
theorem drinking :
  let f := fun (links people : Nat) (authorized dam aside : Bool) =>
    let publicSystem := decide (15 ≤ links ∨ 25 ≤ people)
    (publicSystem,publicSystem && authorized && !dam && !aside)
  f 14 25 true false false = (true,true) ∧ f 15 24 true false false = (true,true) ∧
  f 14 24 true false false = (false,false) ∧ f 16 40 true true false = (true,false) ∧
  f 17 30 true false true = (true,false) := by decide

--@ 12285 12292 12280 | 饮水意向名单可用六月底前筹资具体排期与十月十五日前递交计划，申请阶段须有授权或承诺。治污地方政府申请明确要求授权证据 | 固定高优先级已满足，进度获认，第三项另案治污，申请权证明另足，仅比较资金证明。历月日编码
theorem funding :
  let f := fun (authorization commitment : Bool) (scheduled filing : Nat) =>
    ((authorization || commitment || decide (scheduled ≤ 630)) && decide (filing ≤ 1015),
      authorization || commitment,authorization)
  f false false 630 1015 = (true,false,false) ∧ f false true 701 1015 = (true,true,false) ∧
  f true false 701 1016 = (false,true,true) ∧ f false false 701 910 = (false,false,false) := by decide

--@ 12271 12275 12287 | 镇属地方政府单位，2017意向名单起两基金指定项目均有额外补助路径。治污接入水资源局须缴或承诺入场费，饮水另验优先项、最佳实践和联邦要求时负担力 | 前者仅列举考虑范围，其余门已定，后者仅饮水指定项目另案，年度限制与主体共同，受合同援助上限、无立法特许，不保补助
theorem additional :
  let f := fun (year : Nat) (paid promised priority bmp federal affordable : Bool) =>
    let active := decide (2017 ≤ year)
    (active && (paid || promised),active && priority && bmp && (!federal || affordable))
  f 2016 true false true true true true = (false,false) ∧
  f 2017 false true true true true false = (true,false) ∧
  f 2018 false false true true false false = (false,true) ∧
  f 2019 true false true false true true = (true,false) := by decide

--@ 12277 12289 12288 | 治污争议或复杂要求全面计划，饮水评估报告列替代方案及对用户影响，列入计划并获事前书准才有证前费用例外 | 固定无另定。饮水项目有充分书请、必要费用为报告编制，书准日早于开工和授贷且保持在单，不等于承诺授贷
theorem advance :
  let f := fun (complex disputed alternatives impact listed : Bool) (prior start loan : Nat) =>
    (complex || disputed,alternatives && impact,listed && decide (prior < start ∧ prior < loan))
  f true false false true true 7 9 7 = (true,false,false) ∧
  f false true true true false 3 5 6 = (true,true,false) ∧
  f false false true false true 3 4 7 = (false,false,true) := by decide

--@ 12591 22315 | 十人居民申诉途径，删去五人本地门槛，任意指定至多五名外地州居民的参加与否组合均不变。指定六人全参加才首现差别 | 限c.91单镇环境损害参与。固定十本地十外地均为州居民且已及时评论。其余条件均足，无额外签名，提交人满足宣誓及代理要求。匿名同质，给定k名外地人中任意r名参加，比较剩余席位能否补满
theorem residentProjection (k r : Nat) (inSet : r ≤ k) (bound : k ≤ 10) :
    let feasible := fun (quota chosen : Nat) =>
      ∃ residents more : Nat, residents ≤ 10 ∧ more+k ≤ 10 ∧ residents+more+chosen = 10 ∧ quota ≤ residents
    feasible 0 r ∧ (feasible 5 r ↔ r ≤ 5) ∧
    ((∀ n, n ≤ k → (feasible 0 n ↔ feasible 5 n)) ↔ k ≤ 5) := by
  dsimp
  refine ⟨⟨10-r,0,by omega⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩
  · rintro ⟨l,m,h⟩; omega
  · intro h; exact ⟨10-r,0,by omega⟩
  · intro agreement
    obtain ⟨l,m,h⟩ := (agreement k (by omega)).mp ⟨10-k,0,by omega⟩
    omega
  · intro h n hn
    exact ⟨fun _ => ⟨10-n,0,by omega⟩,fun _ => ⟨10-n,0,by omega⟩⟩

--@ 13155 13156 13159 23312 | 2023全十二个月触发而实发八百万。若仅随授权改基数并保留六百万封顶，比实绩少两百万 | 单位美元。全年实发输入来自MDAR 2024年报第11页，限整体总额，独立于个户单价舍入。不由法定上限推出必须用尽
theorem realizedCredit :
    let authorized := 8000000
    let actual := 8000000
    let whole := 12 * authorized / 12
    let retained := min whole 6000000
    whole = actual ∧ retained = 6000000 ∧ actual - retained = 2000000 := by decide
--@ 12591 22315 | 同一修法的任意混合人群投影。指定十人以内，加入五人本地门槛后，恰删去六名以上本地缺席或六名以上外地参加的状态。任意至多五人投影不变 | 限c.91单镇环境损害参与。十本地十外地均州居民且及时评论，恰取十人，具结和代理等其余均足。任一组内人名可互换，l和k为指定人数，u和r为其中参加人数
theorem mixedResidents (l k u r : Nat) (pool : l+k ≤ 10) (inL : u ≤ l) (inK : r ≤ k) :
    let possible := fun (floor : Nat) => ∃ x y : Nat,
      x+l ≤ 10 ∧ y+k ≤ 10 ∧ u+r+x+y = 10 ∧ floor ≤ u+x
    possible 0 ∧ (¬possible 5 ↔ 6 ≤ l-u ∨ 6 ≤ r) ∧ (l+k ≤ 5 → possible 5) := by
  dsimp
  have fill : (∃ x y : Nat, x+l ≤ 10 ∧ y+k ≤ 10 ∧ u+r+x+y = 10 ∧ 5 ≤ u+x) ↔
      l-u ≤ 5 ∧ r ≤ 5 := by
    constructor
    · rintro ⟨x,y,h⟩; omega
    · intro h
      by_cases fits : l ≤ u+r
      · exact ⟨10-u-r,0,by omega⟩
      · exact ⟨10-l,l-u-r,by omega⟩
  rw [fill]
  refine ⟨?_,by omega,by omega⟩
  by_cases fits : l ≤ u+r
  · exact ⟨10-u-r,0,by omega⟩
  · exact ⟨10-l,l-u-r,by omega⟩

--@ 7987 8009 | 新车与保护期内旧车在州内展示即须黄色十点字标识。普通车车窗与摩托显处车身不同，厂商供给与经销商放置分别检验 | 首位按7N½或仍在保护期7N¼车辆。仅在展示门适用时看两方标识义务，其他资料另足
theorem window :
  let f := fun (fresh covered bike supplied glass body yellow : Bool) (size : Nat) =>
    (fresh || covered,supplied,(if bike then body else glass) && yellow && decide (10 ≤ size))
  f true false true true true false true 10 = (true,true,false) ∧
  f false true false false true false true 10 = (true,false,true) ∧
  f true false false true true false true 9 = (true,true,false) ∧
  f false false false false false false false 8 = (false,false,false) := by decide

--@ 8010 8011 | 上历年有二手保修案获受理即须一月底报销量，特殊情况兼公益、符合目的才可能酌免，未实际免仍须报 | 限前一历年，已作相关认定，第三项为未被有效豁免而迟报。豁免参数仅指该条
theorem usedReport :
  let f := fun (cases jan : Nat) (extraordinary publicGoal purpose granted : Bool) =>
    let may := extraordinary && publicGoal && purpose
    (decide (0 < cases),may,decide (0 < cases ∧ 31 < jan) && !(may && granted))
  f 1 32 true true true false = (true,true,true) ∧
  f 3 32 true true true true = (true,true,false) ∧
  f 1 31 true false true false = (true,false,false) ∧
  f 0 32 false true true false = (false,false,false) := by decide

--@ 8056 8060 | 自住一至四户既有楼业主或其授权租客，超过一千美元家装协议须书面并首页载注册号。恰满一千不触发这两款 | 非公寓分户产权，个人业主或该楼租客，普通适用住宅工程，金额整美元。末位仅核这两款，不推其他注册标示要求消失
theorem homeOwner :
  let f := fun (units price : Nat) (title authorized written front : Bool) =>
    let owner := (title || authorized) && decide (1 ≤ units ∧ units ≤ 4)
    let duty := owner && decide (1000 < price)
    (owner,duty,!duty || (written && front))
  f 4 1001 false true true false = (true,true,false) ∧
  f 5 2000 true false false false = (false,false,true) ∧
  f 1 1000 true false false false = (true,false,true) ∧
  f 2 1500 false false true false = (false,false,true) := by decide

--@ 8058 8059 | 无批准重大偏离方案受建筑法规强制改变例外，列明启动事由以外仍可主动启动，基金申请未决不阻。每项违例二千、令后三十日独立 | 已登记普通承包人，重大偏离且无其他列明事由。基金求偿均未决。后两列在另经程序认定两项违例并科行政罚的条件下检金额及付款期
theorem homePenalty :
  let f := fun (consent required own : Bool) (first second delay : Nat) =>
    let cause := !consent && !required
    (cause,cause || own,decide (first ≤ 2000 ∧ second ≤ 2000),decide (delay ≤ 30))
  f false true true 2100 1900 30 = (false,true,false,true) ∧
  f true false false 1900 2000 31 = (false,false,true,false) ∧
  f false false false 2000 2000 30 = (true,true,true,true) := by decide

--@ 4392 4393 4395 4401 | 仅在州内法规适用域，联邦列禁或儿童适用危险玩具可入禁类，普通危险品标签不合另按家庭儿童用途或适用包装判为错标 | 排功能性豁免。联邦直接列禁、本地玩具定义为仅有两种禁类来源。固定危险品，家庭或儿童用途及适用包装合并为参数，无优先冲突
theorem labelBan :
  let f := fun (withinState childToy federal family missing : Bool) =>
    (withinState && (childToy || federal),withinState && (childToy || family) && missing)
  f true true false false false = (true,false) ∧ f true false false true true = (false,true) ∧
  f true false true false true = (true,false) ∧ f false true true true true = (false,false) := by decide

--@ 4403 4404 | 零售买家退回现已禁售商品时，非自行改造且不同意等价替换，原含税价与合理退回运费均偿，不含原运费和利息。替换由提出者负担 | 固定经销商愿提供合格等价替换且同意时已完成，不涉修改，买家本人退，原销售时是否已禁不影响。比较计入原运费及利息的夸大
theorem repurchase (sale tax ship interest back expense : Nat) (consents : Bool) :
  let owed := if consents then expense else sale+tax+back
  let padded := if consents then expense else sale+tax+back+ship+interest
  (consents = true → owed = expense) ∧
    ((owed < padded) ↔ consents = false ∧ (0 < ship ∨ 0 < interest)) ∧
    (consents = false → sale+tax ≤ owed) := by
  cases consents <;> simp <;> omega

--@ 4385 4386 4387 | 为机构整修床具即触发许可号标示，标签合规与应检查员要求出示证照相互独立 | 普通持证床具场所，固定依法完成整修，标签易查且另项齐。首位仅机构委托分支另无特别使用史，次位固定无背面印字及工厂贴签外的条件均足，末位已备查且已受检查要求
theorem bedding :
  let f := fun (institution number secured plain produced : Bool) =>
    (institution,(!institution || number) && secured && plain,produced)
  f true false true true true = (true,false,true) ∧
  f true true true true false = (true,true,false) ∧
  f false false true false true = (false,false,true) ∧
  f false false true true true = (false,true,true) := by decide

--@ 4388 | 床具水损后通知与放行分开，二十四小时内报告不自动解除销售、移离、改动内容物禁令 | 已由业主报告，放行独立输入，均在处置前观察。只看本款，不以适用性推断已有放行
theorem damaged :
  let f := fun (lag : Nat) (released sale removal change : Bool) =>
    (decide (lag ≤ 24),released || !(sale || removal || change))
  f 24 false false false true = (true,false) ∧ f 25 true true true false = (false,true) ∧
  f 12 false false true false = (true,false) ∧ f 20 false false false false = (true,true) := by decide
--@ 4407 4408 4409 4410 | 仅经销与换标分装厂商不同。后者在州内销售卷烟及无烟产品须十二月一日逐类报，漏报无牌品或子品牌各自可失败 | 取2018版实施后。每类各一无牌品和一子品牌，其余齐，非只供州外。布尔量分列报送触发、适用日期和两类覆盖检查
theorem tobaccoReport :
  let f := fun (repacker : Bool) (decDay : Nat) (first second third fourth : Bool) =>
    (repacker,decide (decDay = 1),first && second,third && fourth)
  f true 1 true false true true = (true,true,false,true) ∧
  f true 15 true true false true = (true,false,true,false) ∧
  f false 1 true true true true = (false,true,true,true) := by decide

--@ 4417 4420 | 会所单室招揽公众或不满足陪同留场兼具名登记即触发禁烟，经营者连续三个违例日各罚累计六百。未到通常五张罚单门槛 | 适格会所单室、一普通非会员，另无适格来宾路径，非出租、分区或临工。固定有禁烟义务时管理人违规且自身非吸烟，每日一张，无当地另规，未推必吊销
theorem club :
  let f := fun (openDoor stays signed : Bool) (days : Nat) =>
    let ban := openDoor || !(stays && signed)
    let citations := if ban then days else 0
    (ban,100 * min citations 1 + 200 * min (citations-1) 1 + 300*(citations-2),decide (5 ≤ citations))
  f true true true 3 = (true,600,false) ∧ f false true false 5 = (true,1200,true) ∧
  f false false true 2 = (true,300,false) ∧ f false true true 6 = (false,0,false) := by decide

--@ 4420 | 管理者首次与第二次间隔十八个月、第三次在第二次后十九个月，第三次仍属三百，另五次严重不合规门须看首次起算 | 真实连续次序、日期按首日后整月，五个不同日期各一次均当日处罚。排更严地方规定，避整二年边界。首列为第三次适用三百，次列为到第五次时五次均在首起两年内
theorem repeats :
  let f := fun (second third fifth : Nat) =>
    (decide (second < 24 ∧ third < second+24),decide (fifth < 24))
  f 18 37 40 = (true,false) ∧ f 17 18 23 = (true,true) ∧
  f 19 46 48 = (false,false) := by decide
end MA.Program66.Program
#print axioms MA.Program66.Program.clinicianReview
#print axioms MA.Program66.Program.parallelPowers
#print axioms MA.Program66.Program.privacyClock
#print axioms MA.Program66.Program.doctorate
#print axioms MA.Program66.Program.clinicalHours
#print axioms MA.Program66.Program.endorsers
#print axioms MA.Program66.Program.psychologyExams
#print axioms MA.Program66.Program.psychologyRenewal
#print axioms MA.Program66.Program.provisional
#print axioms MA.Program66.Program.onCall
#print axioms MA.Program66.Program.retirement
#print axioms MA.Program66.Program.leapFee
#print axioms MA.Program66.Program.correspondence
#print axioms MA.Program66.Program.nutrition
#print axioms MA.Program66.Program.nutritionCase
#print axioms MA.Program66.Program.classes
#print axioms MA.Program66.Program.cleared
#print axioms MA.Program66.Program.warranty
#print axioms MA.Program66.Program.records
#print axioms MA.Program66.Program.importDog
#print axioms MA.Program66.Program.facility
#print axioms MA.Program66.Program.displaced
#print axioms MA.Program66.Program.suspension
#print axioms MA.Program66.Program.guard
#print axioms MA.Program66.Program.warningSigns
#print axioms MA.Program66.Program.coupon
#print axioms MA.Program66.Program.couponDelay
#print axioms MA.Program66.Program.dealer
#print axioms MA.Program66.Program.pricing
#print axioms MA.Program66.Program.flavors
#print axioms MA.Program66.Program.calories
#print axioms MA.Program66.Program.display
#print axioms MA.Program66.Program.labelReview
#print axioms MA.Program66.Program.bulk
#print axioms MA.Program66.Program.inspectionFee
#print axioms MA.Program66.Program.aprMeeting
#print axioms MA.Program66.Program.twoTowns
#print axioms MA.Program66.Program.parcelSale
#print axioms MA.Program66.Program.denial
#print axioms MA.Program66.Program.purchase
#print axioms MA.Program66.Program.releaseReview
#print axioms MA.Program66.Program.unit
#print axioms MA.Program66.Program.dairyCeiling
#print axioms MA.Program66.Program.threshold
#print axioms MA.Program66.Program.refund
#print axioms MA.Program66.Program.monthEnd
#print axioms MA.Program66.Program.correction
#print axioms MA.Program66.Program.employment
#print axioms MA.Program66.Program.milkFarms
#print axioms MA.Program66.Program.dairyOrder
#print axioms MA.Program66.Program.reinstatement
#print axioms MA.Program66.Program.milkReferences
#print axioms MA.Program66.Program.station
#print axioms MA.Program66.Program.milkPenalty
#print axioms MA.Program66.Program.postingClock
#print axioms MA.Program66.Program.acre
#print axioms MA.Program66.Program.lawnNotice
#print axioms MA.Program66.Program.professional
#print axioms MA.Program66.Program.researchPetition
#print axioms MA.Program66.Program.harvest
#print axioms MA.Program66.Program.exemptFarm
#print axioms MA.Program66.Program.produceStaff
#print axioms MA.Program66.Program.postedFarm
#print axioms MA.Program66.Program.henFarm
#print axioms MA.Program66.Program.eggSeller
#print axioms MA.Program66.Program.former
#print axioms MA.Program66.Program.consent
#print axioms MA.Program66.Program.audit
#print axioms MA.Program66.Program.personal
#print axioms MA.Program66.Program.placement
#print axioms MA.Program66.Program.protections
#print axioms MA.Program66.Program.discharge
#print axioms MA.Program66.Program.renewal
#print axioms MA.Program66.Program.inspections
#print axioms MA.Program66.Program.toll
#print axioms MA.Program66.Program.notice
#print axioms MA.Program66.Program.oversight
#print axioms MA.Program66.Program.retail
#print axioms MA.Program66.Program.grandfather
#print axioms MA.Program66.Program.access
#print axioms MA.Program66.Program.packageSale
#print axioms MA.Program66.Program.localOrder
#print axioms MA.Program66.Program.waters
#print axioms MA.Program66.Program.determination
#print axioms MA.Program66.Program.harbor
#print axioms MA.Program66.Program.removal
#print axioms MA.Program66.Program.effective
#print axioms MA.Program66.Program.waterDependent
#print axioms MA.Program66.Program.termLimit
#print axioms MA.Program66.Program.petition
#print axioms MA.Program66.Program.recordGrant
#print axioms MA.Program66.Program.finish
#print axioms MA.Program66.Program.emergency
#print axioms MA.Program66.Program.tidelands
#print axioms MA.Program66.Program.publicWay
#print axioms MA.Program66.Program.marina
#print axioms MA.Program66.Program.depth
#print axioms MA.Program66.Program.infrastructure
#print axioms MA.Program66.Program.ranking
#print axioms MA.Program66.Program.hearings
#print axioms MA.Program66.Program.equity
#print axioms MA.Program66.Program.drinking
#print axioms MA.Program66.Program.funding
#print axioms MA.Program66.Program.additional
#print axioms MA.Program66.Program.advance
#print axioms MA.Program66.Program.residentProjection
#print axioms MA.Program66.Program.realizedCredit
#print axioms MA.Program66.Program.mixedResidents
#print axioms MA.Program66.Program.window
#print axioms MA.Program66.Program.usedReport
#print axioms MA.Program66.Program.homeOwner
#print axioms MA.Program66.Program.homePenalty
#print axioms MA.Program66.Program.labelBan
#print axioms MA.Program66.Program.repurchase
#print axioms MA.Program66.Program.bedding
#print axioms MA.Program66.Program.damaged
#print axioms MA.Program66.Program.tobaccoReport
#print axioms MA.Program66.Program.club
#print axioms MA.Program66.Program.repeats
