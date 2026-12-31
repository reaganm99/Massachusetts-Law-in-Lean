import Std
namespace MA.Benefit69.Benefit
-- https://www.mass.gov/doc/rate-and-charge-determination-for-certain-intermediate-care-facilities-operated-by-the-department-of-developmental-services-effective-july-1-2013/download
-- https://www.mass.gov/regulations/101-CMR-12900-rate-and-charge-determination-for-certain-intermediate-care-facilities-operated-by-the-department-of-developmental-services
-- https://www.mass.gov/regulations/101-CMR-2100-covid-19-testing-for-staff-at-agency-facilities
-- https://www.mass.gov/regulations/101-CMR-2200-requirement-to-disclose-covid-19-test-results-to-eohhs
-- https://www.mass.gov/regulations/101-CMR-2300-covid-19-and-influenza-vaccinations-for-staff-at-certain-agency-facilities
-- https://www.mass.gov/regulations/101-CMR-30500-rates-for-behavioral-health-services-provided-in-community-behavioral-health-centers
-- https://www.mass.gov/regulations/101-CMR-30600-rates-for-mental-health-services-provided-in-community-health-centers-and-mental-health-centers
-- https://www.mass.gov/regulations/101-CMR-30900-rates-for-certain-services-for-the-personal-care-attendant-program
-- https://www.mass.gov/regulations/101-CMR-31000-rates-for-adult-day-health-services
-- https://www.mass.gov/regulations/101-CMR-31200-rates-for-family-planning-services
-- https://www.mass.gov/regulations/101-CMR-31300-rates-for-freestanding-clinics-providing-abortion-and-sterilization-services
-- https://www.mass.gov/regulations/101-CMR-31900-rates-for-doula-services
-- https://www.mass.gov/regulations/101-CMR-32300-rates-for-hearing-services
-- https://www.mass.gov/regulations/101-CMR-32400-nonpublic-ambulance-service-reimbursement-trust-fund-assessment-and-funding
-- https://www.mass.gov/regulations/101-CMR-33100-prescribed-drugs
-- https://www.mass.gov/regulations/101-CMR-33400-rates-for-prostheses-prosthetic-devices-and-orthotic-devices
-- https://www.mass.gov/regulations/101-CMR-34300-rates-for-hospice-services
-- https://www.mass.gov/regulations/101-CMR-34600-rates-for-certain-substance-related-and-addictive-disorders-programs
-- https://www.mass.gov/regulations/101-CMR-34700-rates-for-freestanding-ambulatory-surgery-center-services
-- https://www.mass.gov/regulations/101-CMR-34900-rates-for-early-intervention-program-services
-- https://www.mass.gov/regulations/101-CMR-35200-rates-for-certain-childrens-behavioral-health-services
-- https://www.mass.gov/regulations/101-CMR-35300-payment-for-primary-care-clinician-plan-services-and-primary-care-aco-participating-primary-care-provider-services
-- https://www.mass.gov/regulations/101-CMR-51600-behavioral-health-access-and-crisis-intervention-trust-fund-surcharge
-- https://www.mass.gov/regulations/101-CMR-61300-health-safety-net-eligible-services
-- https://www.mass.gov/regulations/101-CMR-70100-community-hospital-reinvestment-trust-fund-payments-and-funding
-- https://www.mass.gov/regulations/1141-CMR-4000-non-acute-hospital-publicly-assisted-rates-of-payment-and-the-fee-for-residential-alcoholism-treatment-programs
-- https://www.mass.gov/regulations/1145-CMR-1000-criteria-and-procedures-for-awarding-one-time-grants-to-non-profit-providers-of-elder-care-services
-- https://www.mass.gov/regulations/1145-CMR-2300-payer-reporting-of-total-medical-expenses-and-relative-prices
-- https://www.mass.gov/regulations/1145-CMR-400-rates-for-certain-social-rehabilitation-and-health-care-services-0
-- https://www.mass.gov/regulations/130-CMR-433000-physician-services

--@ 6041 6042 6043 560 562 | 旧制家庭与新制PBFG各限同一组同一期间的一笔自付额。两人各向急性医院发生可计费用时，全部留在共享限额内的费用对与分别套限额的审核器具有相同个人投影，误放恰为两笔各自未超而合计超限 | 旧制限2004年5月7日后适用期，后制另依613.04(8)(c)，假定同住配偶两版均构成同一组并各自适格。无先前余额、药房、自付共付金及特殊机构。零表示本人无当期费用。逐个套限额只是假想，超限不代表违法
theorem individualProjections (limit x y : Nat) :
    let joint := fun a b : Nat => a + b ≤ limit
    let independent := fun a b : Nat => a ≤ limit ∧ b ≤ limit
    ((∃ b, joint x b) ↔ ∃ b, independent x b) ∧
    ((∃ a, joint a y) ↔ ∃ a, independent a y) ∧
    ((independent x y ∧ ¬joint x y) ↔ x ≤ limit ∧ y ≤ limit ∧ limit < x + y) ∧
    (0 < limit → independent limit limit ∧ ¬joint limit limit) := by
  dsimp
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_⟩
  · rintro ⟨b,h⟩; exact ⟨0,by omega⟩
  · rintro ⟨b,h⟩; exact ⟨0,by omega⟩
  · rintro ⟨a,h⟩; exact ⟨0,by omega⟩
  · rintro ⟨a,h⟩; exact ⟨0,by omega⟩
  · omega
  · omega

--@ 6043 562 | 分设限额估出的自付总额不会低于合并值。严格偏高恰为限额与两笔均正且合计超限，即使单笔已经超限也可能有差异 | 两项可计的急性医院费用，无其他扣减。限额实际承担部分只截至本期自付额。不把限额内负担等同机构终局收费或政府实付
theorem excessCharge (limit a b : Nat) :
    let one := min limit (a+b)
    let two := min limit a + min limit b
    one ≤ two ∧ (one < two ↔ 0 < limit ∧ 0 < a ∧ 0 < b ∧ limit < a+b) ∧
    two - one ≤ limit := by
  dsimp; omega

--@ 6042 6043 560 562 | 两版同组同收入同贫困线、均在部分补助共同区间时，后制保费下限改变自付额恰为超过旧差额项。给定候选费用集，自付额内负担全不变恰为下限不增或无人合计超过旧额 | 限统一度量的反事实比较。收入严格超过200%不超过300%，每人均超150%，旧家庭年收入与后制PBFG最低适用收入相同，贫困线亦相同。以金额五倍为整数精度，floor为已按组规模调整的保费额。费用按同一倍率
theorem floorImpact (income line floor : Nat) (eligible : 2 * line < income) (S : Nat → Prop) :
    let original := 2 * (income - 2 * line)
    let revised := max (5 * floor) original
    (original < revised ↔ 5 * floor + 4 * line > 2 * income) ∧
    ((∀ total, S total → min original total = min revised total) ↔
      5 * floor ≤ original ∨ ∀ total, S total → total ≤ original) := by
  dsimp
  refine ⟨by omega, ?_⟩
  constructor
  · intro h
    by_cases bound : 5 * floor ≤ 2 * (income - 2 * line)
    · exact Or.inl bound
    · right
      intro t ht
      have eq := h t ht
      omega
  · intro h t ht
    rcases h with h | h
    · omega
    · have le := h t ht
      omega

--@ 6043 562 | 即使只问是否有超自付额部分的正数费用而不问金额，候选集不变的条件也不同。两限额之间没有候选合计额即可，两限额之上仍可能有负担差异 | 比较上述两组急性医院截额，后额不小于前额。不从有正数部分推断可以报销。例中共同限额先取400后取600
theorem positiveBalance (old revised : Nat) (ordered : old ≤ revised) (S : Nat → Prop) :
    ((∀ t, S t → (0 < t - old ↔ 0 < t - revised)) ↔
      ¬∃ t, S t ∧ old < t ∧ t ≤ revised) ∧
    ((0 < (700 : Nat) - 400 ↔ 0 < (700 : Nat) - 600) ∧
       min 700 400 ≠ (min 700 600 : Nat)) := by
  refine ⟨?_, by decide⟩
  constructor
  · rintro h ⟨t,ht,lo,hi⟩
    have eq := h t ht
    omega
  · intro h t ht
    have bad : ¬(old < t ∧ t ≤ revised) := fun k => h ⟨t,ht,k⟩
    omega

--@ 6043 6046 560 562 | 旧制另一个获准成员或多家获准机构触发病人记录并出具凭证。后制改用多人低收入认定或实际跨机构就医。后制还有一人不超150%则全组无自付额的门 | 限医院，患者自己合格。旧版第二人是否部分核准与新版第二人是否低收入另核。旧版多人分支按另有一人部分获批，多处批准与实际就医另记。新版首位本人超过150%，floorAmt为按规定已算出的正候选额，最后一列是各版本文字跟踪触发，不推无自付额时仍须出示已达额凭证
theorem familyFiles :
    let f := fun (otherApproved multiApproved lowIncome multiUsed : Bool) (otherPct floorAmt : Nat) =>
      (otherApproved || multiApproved,if otherPct ≤ 150 then 0 else floorAmt,lowIncome || multiUsed)
    f false true false false 180 660 = (true,660,false) ∧
    f false false true false 150 660 = (false,0,true) ∧
    f true false true false 151 660 = (true,660,true) ∧
    f false false false true 180 660 = (false,660,true) := by decide

--@ 6044 6046 | 急性医院账龄过一年且无连续催收时，能证明期间曾付款但不规律，在把第二句及权利告知的付款宽读时能申请，却不满足第一句报账常规付款例外。付款须规律的合读消去差集 | 限10.04医院段，费用日责任与账户年龄同起，无延期。书面材料已在申请日交齐。regular指医院可举证有规律，payments含任何可证付款。申请路径与可向基金报账分开，未断定偶尔付款法定足够
theorem interveningPayment (aged pursuit payments regular : Bool) (sub : regular → payments) :
    let ask := ¬aged ∨ pursuit ∨ payments
    let invoice := ¬aged ∨ pursuit ∨ regular
    (invoice → ask) ∧
    ((ask ∧ ¬invoice) ↔ aged ∧ ¬pursuit ∧ payments ∧ ¬regular) ∧
    ((payments → regular) → (ask ↔ invoice)) := by
  dsimp; grind

--@ 6041 6042 6044 6046 6047 | 材料齐全无催款或中间付款例外时，独立中心九十日，急性医院一年。三种三十日分别从申请齐备、申诉转达和部门资料齐备起算，不能共用第一时钟 | 仅符合资格定义的两类机构，一年对应365日，无顺延，术语审查范围限资格或覆盖。申诉书面，答复从机构收件起算，书面决定送双方且附理由。末列只比较收到全部资料与申诉转达的起点，二者相差补件天数
theorem threeClocks :
    let f := fun (acute : Bool) (age answer initial supplement result : Nat) =>
      (decide (age ≤ if acute then 365 else 90),decide (initial ≤ 30),
       decide (answer ≤ 30),decide (result ≤ 30),decide (supplement + result ≤ 30))
    f false 90 30 30 30 30 = (true,true,true,true,false) ∧
    f false 91 29 31 34 12 = (false,false,true,true,false) ∧
    f true 91 31 28 34 30 = (true,true,false,true,false) ∧
    f true 366 29 30 35 31 = (false,true,true,false,false) ∧
    f true 365 20 30 20 10 = (true,true,true,true,true) := by decide

--@ 6043 6044 6050 | 历史普通收入分支全免、部分和服务当日MassHealth禁报分开。外州申请人仅紧急或急迫入门。已查且拒申请潜在项目仍可考虑，未满足医疗必要性拒付 | 限整百分比，排特殊计划、困难与其他支付路径。无其他保险及审计不合格。已筛查、告知并协助，declined为未参加且拒绝另申政府项目。第一、二列为分类，第三列是禁报或本条必拒，第四列是拒另申且未触发两阻断
theorem coveragePriority :
    let f := fun (pct : Nat) (resident emergency urgent enrolled necessary declined : Bool) =>
      let eligible := resident || emergency || urgent
      let full := eligible && decide (pct ≤ 200)
      let reduced := eligible && decide (201 ≤ pct ∧ pct ≤ 400)
      let block := enrolled || !necessary
      (full,reduced,block,declined && (full || reduced) && !block)
    f 200 false true false false true true = (true,false,false,true) ∧
    f 201 false false true false true true = (false,true,false,true) ∧
    f 225 false false false false true true = (false,false,false,false) ∧
    f 400 true false false true true false = (false,true,true,false) ∧
    f 401 true false false false true true = (false,false,false,false) ∧
    f 175 true false false false false true = (true,false,true,false) := by decide

--@ 6045 6046 | 金额相同的预付，部分补助与医疗困难百分之二十上限外另有五百及一千两个封顶。紧急或已全免不得强制，不能把请求许可当强制权。余额恰一千与其上还款计划不同 | 旧制例互斥，partialCase与hardship已有相应资格，base为依法确定的扣除额或困难分摊额，仅核可请求的正额，未算预付前基数。末列只核两类符合分期条件的病人付后正余额，1表示须提一年且每月最低25，2表示至少两年
theorem depositAndPlan :
    let f := fun (emergency full partialCase hardship : Bool) (base proposed net : Nat) =>
      let cap := if partialCase then 500 else 1000
      (emergency || full, (partialCase || hardship) && decide (proposed ≤ cap ∧ 5*proposed ≤ base),
       if partialCase || hardship then (if net ≤ 1000 then 1 else 2) else 0)
    f false false true false 5000 501 1000 = (false,false,1) ∧
    f false false false true 5000 501 1001 = (false,true,2) ∧
    f false false false true 6000 1001 1200 = (false,false,2) ∧
    f true false true false 1500 300 900 = (true,true,1) ∧
    f false true false false 0 1 0 = (true,false,0) ∧
    f false false true false 1495 300 1100 = (false,false,2) := by decide

--@ 6046 6048 6049 | 服务区主要使用某一非英语的人口占比达到十分之一触发该语翻译。译文齐仍要在催收政策中写明标牌，且不得在执行计划时按国籍等歧视 | 非空居民总数。其他内容、字号、位置、通知和政策均足，不强求示例用语。bias为已认定的禁止差别，creditSign为政策记明语言、位置、种类、大小。最后一列仅为违规可触发告知后裁量扣款，非自动扣款
theorem signLanguage :
    let f := fun (group total : Nat) (translated creditSign bias : Bool) =>
      let duty := decide (total ≤ 10*group)
      let notice := !duty || translated
      (duty,notice,!notice || !creditSign || bias)
    f 99 1000 false true false = (false,true,false) ∧
    f 100 1000 false true false = (true,false,true) ∧
    f 100 1000 true false false = (true,true,true) ∧
    f 100 1000 true true true = (true,true,true) ∧
    f 101 1000 true true false = (true,true,false) := by decide

--@ 6046 6049 6052 | 修订政策收件九十日复核，接受备案通知后六十日交理事会批准证据。政策获批不能替代执行患者住所或车辆前的个案明示许可。假设单独翻译句失效，仍不能跳过这两种批准 | 历史行政条件。review是收件至复核，proof是通知至举证；已接受备案且无顺延。末列为错误地把独立条失效扩及个案批准门的对照，不推有许可即可执行
theorem trustees :
    let f := fun (review proof : Nat) (policy approval unrelatedInvalid : Bool) =>
      (decide (review ≤ 90),policy && decide (proof ≤ 60),approval,unrelatedInvalid || approval)
    f 90 60 true false true = (true,true,false,true) ∧
    f 90 61 true true false = (true,false,true,true) ∧
    f 91 45 false true true = (false,false,true,true) ∧
    f 75 51 true false false = (true,true,false,false) := by decide

--@ 6050 6051 | 急性医院转送前已知适格或接收方后确定适格均可，尚须无接收同意且违反联邦急救法才入处罚许可。违规账户被审计必拒与罚款裁量分列 | 仅一宗已查明转院个案，适格均属本章免费医疗。联邦违法独立核给，不从无同意推违法。罚额美元。末列为另就账目审计发现不合规，未从转送直接推拒付
theorem transferPenalty :
    let f := fun (known later consent federal auditedFailed : Bool) (fine : Nat) =>
      let gate := (known || later) && !consent && federal
      (gate,gate && decide (0 < fine ∧ fine ≤ 10000),auditedFailed)
    f false true false true false 10000 = (true,true,false) ∧
    f true false false true true 10001 = (true,false,true) ∧
    f true true true true false 4500 = (false,false,false) ∧
    f false true false false true 9000 = (false,false,true) ∧
    f false false false true true 30 = (false,false,true) := by decide

--@ 7 8 10 | DDS经营的适格中间照护机构从2013年7月1日起，对法定项目只负担一部分的病人也按本章核价。核价不授权服务，计价必须受联邦成本原则上限及不得重复或补收约束 | 固定持照ICF，publicPart含全部或部分法定公共给付，day为合法服务年月日。核已接受全额清偿的单笔，amount是拟核额，ceiling为外部已算联邦上限。authorized另有购买机关批准；末列只测所示付款必要门
theorem intermediateScope :
    let f := fun (day : Nat) (operated publicPart authorized topUp : Bool) (amount ceiling : Nat) =>
      let active := operated && publicPart && decide (day ≥ 20130701)
      (active,active && authorized && !topUp && decide (amount ≤ ceiling))
    f 20130630 true true true false 90 100 = (false,false) ∧
    f 20130701 true true true false 100 100 = (true,true) ∧
    f 20130702 false true true false 95 100 = (false,false) ∧
    f 20130703 true false true false 95 100 = (false,false) ∧
    f 20130704 true true false false 95 100 = (true,false) ∧
    f 20130705 true true true false 110 100 = (true,false) ∧
    f 20130706 true true true true 90 100 = (true,false) := by decide

--@ 8 10 11 12 | 同日入出计一日，跨日排除出院日。初步日费率取前两年基数，终值改用费率年；批准需求增加病人日时分母须同步增加，即使成本上升日额也能下降 | 两次住院，例基年已完成调整。终值取常规、辅助、分摊管理成本并以利息支出超收入部分计入，利息未包含在前三项。末项另取相同费率年净增日、成本的已准调整。全为可整除正分母，无另行上限
theorem adjustedDays :
    let f := fun (year flat stay routine ancillary overhead paid earned extra days : Nat) =>
      let count := max 1 stay + 1
      let total := routine + ancillary + overhead + (paid - earned)
      (year-2,flat / count,total / count,(total+extra) / (count+days))
    f 2020 600 2 300 90 60 80 50 80 1 = (2018,200,160,140) ∧
    f 2021 400 0 160 40 100 20 30 100 0 = (2019,200,150,200) ∧
    f 2022 400 1 160 40 100 30 30 150 1 = (2020,200,150,150) := by decide

--@ 9 12 | 120日一份PDF报告，可依书面事由获准延期。首席执行官或首席财务官均可认证，合格年报不能代替完整调价材料；调价决定六十日，书面理由依请求提出 | 签署人限首席执行官或财务官，排其他签字。固定补件截至120日均另齐，extension为获书面理由批准至本例交件日。decision按完整满意申请收件起，报告齐备与决定义务分别测试。第三列为请求时应有书面理由
theorem twoFiles :
    let f := fun (file : Nat) (cause extension ceo cfo material request : Bool) (decision : Nat) =>
      let annual := (decide (file ≤ 120) || (cause && extension)) && (ceo || cfo)
      (annual,material && decide (decision ≤ 60),material && request)
    f 120 false false true false false true 45 = (true,false,false) ∧
    f 121 true true false true true false 60 = (true,true,false) ∧
    f 121 true false true true true true 61 = (false,false,true) ∧
    f 120 false false false false true true 60 = (false,true,true) := by decide

--@ 12 | 灾损超保险或额外费用未受偿仍受保险不足及管理过失排除。调价生效取完整申请所在季度首日和成本发生日较晚者，可早于申请日 | 仅裁量批准且材料完备的案件计算生效日。排除输入含法定因果，日期为有效民历。没有主张始终追溯。零表示未过门
theorem disasterQuarter :
    let f := fun (excess uncovered inadequate negligent : Bool) (quarter cost : Nat) =>
      if (excess || uncovered) && !(inadequate || negligent) then max quarter cost else 0
    f true false false false 20181001 20180912 = 20181001 ∧
    f false true false false 20181001 20181115 = 20181115 ∧
    f true true true false 20181001 20180901 = 0 ∧
    f true false false true 20181001 20180913 = 0 ∧
    f false false false false 20181001 20181020 = 0 := by decide

--@ 13 14 16 | 三十日内机构可向DALA申诉作为或不作为。已申诉不排另经通知启动行政复查。若仅本机构某情形的转移成本文件要求被独立宣告无效，不能据此撤去通知和理由要求 | 已有不利事实且时钟起点由外部给出，逾期只说本期限未足。拟转成本，拟案材料齐全，按提前至少三十日读。复查已完成时另查书面决定及理由。第三列为错误以在诉挡复查，末列是转移文件门
theorem rateRemedies :
    let f := fun (appeal lead : Nat) (pending notice written reasons affected : Bool) =>
      (decide (appeal ≤ 30),notice,notice && !pending,written && reasons,
       affected || decide (lead ≥ 30))
    f 30 29 true true true false false = (true,true,false,false,false) ∧
    f 30 29 true true false true true = (true,true,false,false,true) ∧
    f 31 30 false true true true false = (false,true,true,true,true) ∧
    f 26 31 true false true true false = (true,false,false,true,true) := by decide

--@ 5995 5996 5998 | 非急性医院历史费率排除第39章慢性康复机构及直接签约的Medicaid住院管理式照护。受助患者的一般住院与Title XIX下行政日的适用门不全同 | 1996年10月1日后本章适用期，固定受助、合格医院与相应住院服务，direct指符合列明全部组合的管理式照护，administrative已符合行政日定义。后两列是对应两渠道的计价范围
theorem historicCoverage :
    let f := fun (date : Nat) (rehab direct administrative titleXIX : Bool) =>
      let scope := decide (date ≥ 19961001) && !(rehab || direct)
      (scope,scope && !administrative,scope && administrative && titleXIX)
    f 19960930 false false false true = (false,false,false) ∧
    f 19961001 false false false false = (true,true,false) ∧
    f 19961002 true false false true = (false,false,false) ∧
    f 19961002 false true true true = (false,false,false) ∧
    f 19961002 false false true false = (true,false,false) ∧
    f 19961002 false false true true = (true,false,true) := by decide

--@ 5998 | 40.04列明的1996与1997两套行政日常规服务支付封顶，在固定同一乘积时，仅当乘积超过111美元才产生差额。附属服务未用这两档上限 | 固定PAF乘核定费用的结果p按整美分计，不假定两年实际PAF相同或法规追溯生效。附属费用亦取相同乘积
theorem dayCaps (p : Nat) :
    let older := min 11100 p
    let later := min 11327 p
    (older ≠ later ↔ 11100 < p) ∧
    (later - older = min 227 (p - 11100)) ∧
    (later < p ↔ p > 11327) := by
  dsimp; omega

--@ 5997 6012 | 过渡期两段450报表到1997年元旦，随后季度末三十日，两份且另有必要通告文件时须齐备。选择减PAF时逐月五个百分点累计封顶五成，机关收到合规材料日起恢复 | 固定适用旧年度完整资料要求，通告限定为已依法发出且认定对定价必要。过渡日期为有效提交年月日，后者为经过日数，均无顺延。后两输入为独立逾期情形，月数从行政表决适用期给定，不把减率写成自动罚
theorem lateReports :
    let f := fun (date days copies months : Nat) (circular restored : Bool) =>
      (decide (date ≤ 19970101 ∧ copies ≥ 2),decide (days ≤ 30 ∧ copies ≥ 2) && circular,
       if restored then 0 else min 50 (months*5))
    f 19970101 31 2 1 true false = (true,false,5) ∧
    f 19970102 30 2 2 true false = (false,true,10) ∧
    f 19961228 29 1 11 true false = (false,false,50) ∧
    f 19961229 29 2 8 false true = (true,false,0) := by decide

--@ 5996 6001 6003 | 普通DMH或DPH医院合格完整1993年为基年，其他存续机构取1996年已认可基年。1993不满全年按首次RFR基年，未具既定基年的新院另取首个完整成本年且资料不足可另评 | 不推真实费率。第一列为择定年份，第二列为可以另行审查资料的标记。新院限1996尚未运作且无既定年度，非新院的首次资料均为整年，排另行指派
theorem baseYear :
    let f := fun (newFacility stateDept complete93 inadequate : Bool) (recognized first full : Nat) =>
      (if newFacility then full else if !complete93 then first else if stateDept then 1993 else recognized,
       newFacility && inadequate)
    f false true true false 1984 1984 1984 = (1993,false) ∧
    f false false true false 1984 1984 1984 = (1984,false) ∧
    f false true false false 1995 1995 1995 = (1995,false) ∧
    f true false false true 0 1996 1997 = (1997,true) ∧
    f true false false false 0 1996 1997 = (1997,false) := by decide

--@ 5999 6000 | 旧1996住宿项目费先按运营、资本及营运资本之和减劳动成本回收，再按原RFR与修订后核准毛收比计算。另改单独RFR不重算。法院书面贫困减额才令州补差，机构须特许 | 仅核规章回列算式，不作生效追溯。固定其他法定条件，无补收，费用与毛收同单位且可整除。ordered为有权机关有效书面减额令，reduced低于全额，approved指供方另具特许。前两列为适用费率及误用修订分子，末两列为个人负担与具证供方州补差
theorem residential :
    let f := fun (op capital working labor revised gross price reduced : Nat) (ordered approved : Bool) =>
      let rate := price * (op + capital + working - labor) / gross
      let patient := if ordered then reduced else rate
      (rate, price*revised/gross, patient, if approved then rate-patient else 0)
    f 80 20 10 10 120 200 400 150 true true = (200,240,150,50) ∧
    f 80 20 10 10 120 200 400 150 false true = (200,240,200,0) ∧
    f 80 20 10 10 120 250 400 150 true false = (160,192,150,0) := by decide

--@ 6004 6005 | 联邦规定补助两条路径共有Medicaid住院占比不低于1%门。一条用全州加权均值加加权标准差含等号，另一条低收入指标严超25%。第二条不增资格当且仅当在其满足时第一门也够或未过1% | 精确基点整数，州均值和标准差另按法定统计输入，低收入指标已按40.11独立核算。只比资格请求，不推重复补助
theorem shareMethods (rate mean sigma low : Nat) :
    let first := 100 ≤ rate ∧ mean + sigma ≤ rate
    let either := 100 ≤ rate ∧ (mean + sigma ≤ rate ∨ 2500 < low)
    (first → either) ∧
    ((either ↔ first) ↔ (2500 < low → rate < 100 ∨ mean + sigma ≤ rate)) ∧
    ((either ∧ ¬first) ↔ 100 ≤ rate ∧ rate < mean + sigma ∧ 2500 < low) := by
  dsimp; omega

--@ 6004 6006 6007 | 精神病院与州属特殊人群医院均严格超45%和50%且过1%门。前者另有至少局部封闭病区门。两类单独对照时均不得因无支付能力拒人 | 两个假设主体各具所属专门服务、特殊积极照护和联邦匹配资格，低收入与未偿百分比分别独立核为相同基点。第二院不因无封闭病区被本门排除
theorem inpatientStandards :
    let f := fun (med low unpaid : Nat) (allAccess locked : Bool) =>
      let ok := allAccess && decide (100 ≤ med ∧ 4500 < low ∧ 5000 < unpaid)
      (ok && locked,ok)
    f 100 4501 5001 true false = (false,true) ∧
    f 100 4501 5001 true true = (true,true) ∧
    f 100 4500 5001 true true = (false,false) ∧
    f 100 4501 5000 true true = (false,false) ∧
    f 99 4501 5001 true true = (false,false) ∧
    f 100 4501 5001 false true = (false,false) := by decide

--@ 6004 6006 | 同一合格精神病院的联邦及特别补助总和受一个扣除支付后余额限制。只限两笔各自不超过该余额会漏计，固定既有一笔时，后笔至多取特别补助测算与剩余额度之小 | 成本与支付同一年度口径，前笔已核且不超总限额。wanted为已按特别补助条款测出的预计未偿成本。只证在保持前笔不变情况下的后笔可用上界，不推实际分配先后
theorem combinedShare (cost med patient first wanted ask : Nat)
    (ok : first + med + patient ≤ cost) :
    let cap := cost - med - patient
    let allowance := min wanted (cap - first)
    (ask ≤ allowance ↔ ask ≤ wanted ∧ ask + first + med + patient ≤ cost) ∧
    (allowance < min wanted cap ↔ 0 < first ∧ cap < first + wanted) := by
  dsimp; omega

--@ 6008 6009 6010 6011 | 调价算术错误属全年途径，新增服务仅前九个月。借调价反转实质判断不受理。另有三十日申诉且不挡有通知的依职权复核。即使新增服务时间句单独失效，不取消复核和申诉 | 旧费率年，月序自一至十二，申请书证各齐。无其他调价事由，算术错误仅指PAF或住宿费。已受不利处置，day为申诉经过日。若标记失效则仅假定适用该案九个月门被除去，不虚构裁判。末列为在诉亦可依通知复核
theorem reviewTracks :
    let f := fun (month day : Nat) (arithmetic newService reversal removed notice : Bool) =>
      let adjust := !reversal && (arithmetic || (newService && (removed || decide (month ≤ 9))))
      (adjust,decide (day ≤ 30),notice)
    f 10 30 true false false false true = (true,true,true) ∧
    f 10 30 false true false false true = (false,true,true) ∧
    f 10 30 false true false true true = (true,true,true) ∧
    f 9 31 false true false false false = (true,false,false) ∧
    f 9 12 true false true true true = (false,true,true) := by decide

--@ 12 6008 6009 | 两类调价书证齐后均限六十日决定，但ICF调价书面理由依请求，旧非急性医院调价应有理由。另属医院行政复核则决定还须书面 | 分别在各自有效期间独立采同样事实，书面理由亦满足普通理由要求。依请求一列限有请求而无理由或只有口头说明的差别，不把未明确书面当作肯定许可口头。日数按收齐后经过日
theorem explanations :
    let f := fun (elapsed : Nat) (request reason written decisionWritten : Bool) =>
      (decide (elapsed ≤ 60) && (!request || (reason && written)),
       decide (elapsed ≤ 60) && reason,decisionWritten && reason)
    f 60 false false false true = (true,false,false) ∧
    f 60 true true false true = (false,true,true) ∧
    f 60 true true true false = (true,true,false) ∧
    f 61 true true true true = (false,false,true) := by decide

--@ 254 255 257 | 自2021年7月季度起，州内持牌非政府救护机构的管理式照护并不排除征收。还须有联邦批准通知才可实施。应税额从急救地面毛收按坏账、慈善、折价扣减 | 日期为有效季度首日，eligible含依111C持牌。常规最近完整年度具代表性且已申报，三种扣减互不重叠且合计不超收入。末列为乘年度核准基点的毛责任万分子，既往多退少补另核
theorem assessmentBase :
    let f := fun (date : Nat) (government eligible _managed approved : Bool) (gross bad charity discount bp : Nat) =>
      let inside := decide (20210701 ≤ date) && eligible && !government
      let enabled := inside && approved
      (inside,enabled,if enabled then bp * (gross-bad-charity-discount) else 0)
    f 20210401 false true false true 120 10 4 6 500 = (false,false,0) ∧
    f 20210701 false true true false 120 10 4 6 500 = (true,false,0) ∧
    f 20210701 false true true true 120 10 4 6 500 = (true,true,50000) ∧
    f 20211001 false true false true 120 10 4 6 500 = (true,true,50000) ∧
    f 20211001 true true false true 120 10 4 6 500 = (false,false,0) := by decide

--@ 257 259 | 第一次获批启动时，按批准和季末之较后加四十五日，比孤立只按季末读，处罚迟付时间门恰在季末加四十五日之后到批准加四十五日含当日有差异 | 单笔全清，其他季度及书面延展排除；approval为认可的获批日，已收到通知且当日实施，payment不早于审批。假定机关指定到期日分别采用两读，实际迟付罚依指定日且有裁量
theorem firstAuthorization (approval quarter payment : Nat) (starts : approval ≤ payment) :
    let later := max approval quarter + 45
    let simple := quarter + 45
    ((payment > simple ∧ ¬payment > later) ↔
      quarter + 45 < payment ∧ payment ≤ approval + 45) ∧
    (approval ≤ quarter → later = simple) ∧
    (payment ≤ later → payment - approval ≤ 45 ∨ approval < quarter) := by
  dsimp; omega

--@ 257 258 259 | 九月二十日前含当日报收入才触发九月底告知总额这条明文门。认证可由总裁作出，关联企业账册亦可被要求。未足额或迟付已罚均可触发给付扣留意向通知，记录不合规本身不在这两门 | 固定义务主体且本案仅缺关联账册而非未报征费额。记录被明确索取。认证者固定为总裁或无权人员。末列为可裁量扣留且如拟行须通知，非已扣留
theorem billingAndWithholding :
    let f := fun (september : Nat) (president records unpaid priorPenalty : Bool) =>
      (decide (september ≤ 20),president && records,unpaid || priorPenalty)
    f 20 true true false false = (true,true,false) ∧
    f 21 true false false false = (false,false,false) ∧
    f 20 false true true false = (true,false,true) ∧
    f 19 true true false true = (true,true,true) := by decide

--@ 257 259 260 | 转让后本金由法定承继方承担，处罚决定另有可转及的裁量。假设该裁量句单独失效，本金仍不因而免。先充本金后充罚款，余款对两项的分配可精确分界 | 既定转让且唯有一个承继方，无其他争议。前两列为承继本金及据本规定另可及的罚款。后两列是已依法由同一付款人承接全部两项时的独立分配检查，不将可承接推成当然承接
theorem successor (debt fine paid : Nat) (moved invalid : Bool) :
    let principal := debt - paid
    let penalty := fine - (paid - debt)
    let assumed := if moved then debt else 0
    let attach := moved ∧ ¬invalid
    (moved → invalid → assumed = debt ∧ ¬attach) ∧
    principal + penalty = debt + fine - paid ∧
    (penalty < fine ↔ 0 < fine ∧ debt < paid) ∧
    (principal > 0 → penalty = fine) := by
  dsimp
  constructor
  · grind
  · omega

--@ 259 | 迟付先按到期余额最多百分之三，随后每月对未清额含既有处罚再最多百分之三。先还本金不等于清除已生罚款 | 仅测首次及再逾期满一月主管均决定按顶征收。无中间付款或已实际抵扣，单位足供整除，不推取整规则
theorem penaltyBase :
    let f := fun (principal : Nat) =>
      let first := 3*principal/100
      (first,3*(principal+first)/100,3*principal/100)
    f 10000 = (300,309,300) ∧ f 20000 = (600,618,600) := by decide

--@ 553 554 555 | 年度计费人上一可用财年应征款至少一百万。管理机构为未满六十五岁Medicaid受益人所付重新纳入，可使整个次年付款人跨过门槛。六十五岁不走此例外 | 固定本州急性医院服务，合格非公共计费人，普通合格款加单笔Medicaid。无Medicare交叠、低额排除或其他特例。为管理机构与普通计费人的比较，不推每一年度金额相同
theorem payerBoundary (ordinary particular age : Nat) (managed : Bool) :
    let basic := ordinary ≥ 1000000
    let real := ordinary + (if managed ∧ age < 65 then particular else 0) ≥ 1000000
    (basic → real) ∧
    ((real ∧ ¬basic) ↔ managed ∧ age < 65 ∧ ordinary < 1000000 ∧ 1000000 ≤ ordinary + particular) := by
  dsimp; grind

--@ 553 554 555 556 557 | 医院或手术中心混合总额合同分摊须二月一日前含当日申报，年中重大变更需新方法并提前至少四十五日。即使已有接受方法也要交合理所需资料，审核只查遵法使用方法和报数时未重审方法选择 | 限516.03(6)的重大且确需调整情形。各列分别为原申报、新申报、报告合规、按516.04(2)接受方法路径的有限审核合规。转引疑点见说明，无推论未接受时必罚
theorem allocating :
    let f := fun (md advance : Nat) (notice requested data followed correct : Bool) =>
      (decide (md ≤ 201),notice && decide (advance ≥ 45),!requested || data,followed && correct)
    f 201 45 true true true true true = (true,true,true,true) ∧
    f 202 44 true true false true true = (false,false,false,true) ∧
    f 131 45 false false false false true = (true,false,true,false) ∧
    f 201 48 true true true true false = (true,true,true,false) := by decide

--@ 556 557 558 | 查出重大差错须调整。书面说明寄出后反对限十五工作日且理由和证据缺一不可，裁定寄出后付款另计三十日。即使仅额外资料要求单独失效也不解除异议附件义务 | 固定主管已书面详告及付款人已书面提出异议，无获准延展。末列对照错误地允许用其他资料义务失效代替异议证据。付款期限假设仍有款项应付，按通常经过日计
theorem objecting :
    let f := fun (work pay : Nat) (reason proof otherRemoved : Bool) =>
      let ok := reason && decide (work ≤ 15)
      (ok && proof,decide (pay ≤ 30),ok && (proof || otherRemoved))
    f 15 30 true true false = (true,true,true) ∧
    f 16 28 true true true = (false,true,false) ∧
    f 14 31 false true false = (false,false,false) ∧
    f 15 31 true false true = (false,false,true) := by decide

--@ 574 575 576 577 | 本项再投资基金排除急性医院招标合同项，执照与床位多数及相对价格低于中位数120%均需。财政拨款获准时2017年和2018至2021年指定转入额不同。实际有款与转入表分列 | 限2016年十月以后，输入为州财年，转入额单位百万且取足额拨款。供款表外零仅指无所列指定转入。SRP以等度量比较。拨付另假定条件全足，无跨年推定
theorem trustWindow :
    let f := fun (fy beds total srp median : Nat) (licensed tender appropriated funded : Bool) =>
      let allocation := if !appropriated then 0 else if fy == 2017 then 5 else if 2018 ≤ fy ∧ fy ≤ 2021 then 10 else 0
      let inside := licensed && !tender && decide (2*beds > total ∧ 5*srp < 6*median)
      (allocation,inside && funded)
    f 2017 51 100 119 100 true false true true = (5,true) ∧
    f 2018 51 100 120 100 true false true true = (10,false) ∧
    f 2021 50 100 100 100 true false true true = (10,false) ∧
    f 2020 51 100 119 100 true true true true = (10,false) ∧
    f 2019 51 100 119 100 true false false true = (0,true) ∧
    f 2022 51 100 119 100 true false false false = (0,false) := by decide

--@ 577 578 579 580 | 医院收款后的按索取提交用途证明与审计后提交报告各有触发。即使仅审计后报告句单独失效，不交用途证明仍可触发裁量扣留，意向已定须通知 | 已收基金者，假设主管已要求独立审计，是否已完成为输入。报告包括发现、建议、推进方案、格式和首席财务官或执行主任认证，其余条件皆足。最后一列是本款扣减路径已可用且选用时的通知要求
theorem auditConsequence :
    let f := fun (requested uses finished report removed chosen : Bool) =>
      let a := requested && !uses
      let b := finished && !removed && !report
      (a,b,a || b,chosen && (a || b))
    f true false true true false true = (true,false,true,true) ∧
    f false false true false false false = (false,true,true,false) ∧
    f true false true false true true = (true,false,true,true) ∧
    f false false true false true false = (false,false,false,false) ∧
    f false false false false false false = (false,false,false,false) := by decide

--@ 6027 6028 6029 | 2011年起本章私营支付人年报路径，指定年度附加费排名前十二或指定机构合约。分客户交附加费时要报所有客户。公共市镇则人口严格超六万并已采纳32B，另有机关协定途径 | 仅取2011年4月1日起原版。私营固定为授权事故与健康险支付方，payer是附加费身份且按公司排名，contract含项目和对象条件，设已分客户缴。另一个主体为市镇，第三列是有权依协定供数，不推全体强制
theorem annualPayers :
    let f := fun (date rank pop : Nat) (payer contract adopted agreement : Bool) =>
      let active := decide (date ≥ 20110401)
      let city := adopted && decide (60000 < pop)
      (active && ((payer && decide (rank ≤ 12)) || contract),city,active && city && agreement)
    f 20110331 10 60000 true true true true = (false,false,false) ∧
    f 20110401 12 60000 true false true true = (true,false,false) ∧
    f 20110401 13 60001 true false true true = (false,true,true) ∧
    f 20110401 13 60001 false true true false = (true,true,false) ∧
    f 20110401 10 90000 false false false true = (false,false,false) := by decide

--@ 6029 6031 | 必报医生团体相对价格时，恰3%单报，未满部分也按是否标准费表分组汇总；把两家小团体合计后再测会错误拆出两个单报对象 | 仅同一支付人同州内医生团体、同年度一次测份额。全款为医生团体支付且无州外团体。三类依次为单报、非标准汇总、标准汇总。后两例均假设金额同分母一千
theorem groupSize :
    let f := fun (amount total : Nat) (standard : Bool) =>
      let separate := decide (100*amount ≥ 3*total)
      (separate,!separate && !standard,!separate && standard)
    f 30 1000 false = (true,false,false) ∧
    f 19 1000 true = (false,false,true) ∧ f 12 1000 false = (false,true,false) ∧
    f (19+12) 1000 false = (true,false,false) ∧ f (19+12) 1000 true = (true,false,false) := by decide

--@ 6029 6032 | 补充资料依十五工作日、另定日期或书面有因获准延期核定；拒收须改交至接收。拒不更正的强制步骤从书面通知收到后另算两周 | 固定错件遭拒，accepted表示已获接收通知，raw为指定或有效通告设定的替代工作日，没有则零。书面延期有因并已批，取较晚新期。只测未改错误路径，不把23.03(3)(b)争议转引当成已触发具体罚额
theorem reportingTracks :
    let f := fun (elapsed raw extended fromNotice : Nat) (accepted : Bool) =>
      let base := if raw == 0 then 15 else raw
      (decide (elapsed ≤ max base extended),!accepted,!accepted && decide (fromNotice > 14))
    f 16 0 0 14 false = (false,true,false) ∧
    f 16 16 0 15 false = (true,true,true) ∧
    f 20 13 20 16 true = (true,false,false) ∧
    f 15 10 0 20 true = (false,false,false) := by decide

--@ 6033 6034 6035 6037 | 学区购买未受其他章节调价的健康顾问服务受本章约束。无书面协议时，说明与拟议费率不可少，已有特定供应者才须列名。另须提交约定预算，核价不等于服务获授权 | 1999年1月起已依法落入机关核价权限。school指州内学区，另一方固定为私人。无书面合同的情形，不推采购本身有效。后三栏只核文件，不推必经批准
theorem consultantRequest :
    let f := fun (school other named supplied terms price budget : Bool) =>
      let scope := school && !other
      let details := terms && price && (!named || supplied)
      (scope,scope && details,scope && details && budget)
    f true false false false true true true = (true,true,true) ∧
    f true false true false true true true = (true,false,false) ∧
    f true false true true true true false = (true,true,false) ∧
    f true false true true true false true = (true,false,false) ∧
    f true true true true true true true = (false,false,false) ∧
    f false false false false true true true = (false,false,false) := by decide

--@ 6034 6036 6037 | 关联交易不得超对方成本与可比价中较低者。有一年历史成本的计划经核后，通胀因素排除固定项。将固定项一并上涨时，费率分子的准确偏差只取决于调整系数及固定支出 | 独立检查关联交易申报价。另限调整后成本内已含所有可核费用，未纳超标；无新增谈判项。fixed依定义核定，factor为非负加成基点。收入抵减与正分母另固定，未取整或截断
theorem relatedCosts (invoice related market variableCost fixed factor : Nat) :
    let allowed := invoice ≤ min related market
    let legal := (10000+factor)*variableCost + 10000*fixed
    let allCost := (10000+factor)*(variableCost+fixed)
    (allowed ↔ invoice ≤ related ∧ invoice ≤ market) ∧
    allCost = legal + factor*fixed ∧
    (allCost = legal ↔ factor = 0 ∨ fixed = 0) := by
  dsimp
  have calcEq : (10000 + factor) * (variableCost + fixed) =
      (10000 + factor) * variableCost + 10000 * fixed + factor * fixed := by
    rw [Nat.mul_add, Nat.add_mul 10000 factor fixed, Nat.add_assoc]
  exact ⟨by omega,calcEq,by rw [calcEq, Nat.add_eq_left, Nat.mul_eq_zero]⟩

--@ 6035 6038 6039 6040 | 已核计划复核须通知供应者和所有购买机关。通告可另指必要材料，如一名受托机构的文件义务被限案排除，不替代另一方交件或通知 | 两个州内机关购买。供应者收到合理索件和通告，本例仅就文件规定对单个财务中介适用被假定裁判无效。复核是否通知三方与两人提交分别核。未主张通知即改价
theorem allPurchasers :
    let f := fun (provider first second intermediary excused filed : Bool) =>
      let notified := provider && first && second
      (notified,provider && (first || second) && !notified,(intermediary || excused) && filed)
    f true true false true false true = (false,true,true) ∧
    f true false true false true false = (false,true,false) ∧
    f false true true false true true = (false,false,true) ∧
    f true true true false false true = (true,false,false) ∧
    f true true true false true true = (true,false,true) := by decide

--@ 161 166 337 354 | 儿童门诊行为服务费排除青年流动危机、精神健康及早干预。对应另章的日期与提供者门仍须各自满足，不能一被排除就改套另章 | 比较付款机关的单项费率表，四类互斥。流动危机须属合格CBHC行为急救，精神健康须是规定中心门诊，早干预为普通项目且日期在表内，儿童一般服务排另定日期。otherGate为相应机构适格
theorem serviceRouting :
    let f := fun (date : Nat) (crisis mental early specialty otherGate : Bool) =>
      let general := !(crisis || mental || early) && decide (date ≥ 20250901)
      (general,crisis && otherGate && decide (date ≥ 20250815),
        mental && otherGate && decide (date ≥ 20250901),early && !specialty && otherGate)
    f 20250815 true false false false true = (false,true,false,false) ∧
    f 20250815 false true false false true = (false,false,false,false) ∧
    f 20250901 false true false false true = (false,false,true,false) ∧
    f 20250901 false false true true true = (false,false,false,false) ∧
    f 20250901 false false true false true = (false,false,false,true) ∧
    f 20250901 true false false false false = (false,false,false,false) ∧
    f 20250901 false false false false true = (true,false,false,false) := by decide

--@ 164 169 357 | 305专项年报须前一财年获政府支付且全年运作，352规定的年报不能一并缩限。306合理补件不限全年。305与306合并受让人承接原合规责任 | 同一集团三种自具资格项目对照。首列仅305.04(3)不及一般成本报告。第二列只核352年报及书面要求后21日内补件是否齐。第三列是306被合理索取而未交。末列限实际转移营业且已有原方合规责任，非仅股权投资
theorem inheritedRecords :
    let f := fun (paid entire annual requested filed transfer : Bool) (days : Nat) =>
      (paid && entire,annual && (!requested || (filed && decide (days ≤ 21))),
       requested && !filed,transfer)
    f true false true true true true 22 = (false,false,false,true) ∧
    f false true true false false false 12 = (false,true,false,false) ∧
    f true true true true true false 21 = (true,true,false,false) ∧
    f true true true true false true 5 = (true,false,true,true) ∧
    f false false false false true true 12 = (false,false,false,true) := by decide

--@ 324 339 357 | 346及349通常年报同为财年后第五月十五日，349另列其他资料表。346书面另索补料寄出后21日仍未完整满足即排相关成本，不能用352不明写寄出一项来重置时钟 | 固定三项目均适用且无豁免，346为2026年7月1日起指定服务且正式发布后，349为早干预非特殊。年报、问卷及认证齐，other为349被另索的表齐。末两列仅为未明示寄出时采用书面请求日期或实际收到假设的352时效对照，补交内容皆完整
theorem programReports :
    let f := fun (monthDay send receipt : Nat) (other : Bool) =>
      let annual := decide (monthDay ≤ 515)
      (annual,annual && other,decide (send > 21),decide (send ≤ 21),decide (receipt ≤ 21))
    f 515 22 20 false = (true,false,true,false,true) ∧
    f 516 21 19 true = (false,false,false,true,true) ∧
    f 514 22 22 true = (true,true,true,false,false) ∧
    f 515 21 21 true = (true,true,false,true,true) := by decide

--@ 310 311 | Medicaid安宁疗护住院日上限跨全部患者合计，列明豁免日从分子剔除。错误把豁免日留在分子恰在其跨过总日数五分之一时误判 | 仅核一个合格提供者十二个月。总日数含所有选择该照护的Medicaid患者，普通与暂息的住院日互斥。免日限定义所列AIDS患者的住院日。不是个人照护禁令，无医疗判断
theorem hospiceTotals (ordinary respite exempt total : Nat)
    (covered : exempt ≤ ordinary + respite) (valid : ordinary + respite ≤ total) :
    let law := 5*(ordinary + respite - exempt) ≤ total
    let uncut := 5*(ordinary+respite) ≤ total
    (uncut → law) ∧
    ((law ∧ ¬uncut) ↔ total < 5*(ordinary+respite) ∧ 5*(ordinary+respite) ≤ total + 5*exempt) ∧
    (exempt = 0 → (law ↔ uncut)) ∧
    ordinary + respite - exempt ≤ total := by
  dsimp; omega

--@ 310 311 312 314 | 安宁疗护服务州执照与联邦认证必须同有，联邦质量报告适用费率不同于未交成本资料的降率。若只有后者独立失效，不抹去质量分类 | 2025年十月起且无另定时点。合格者费用条件已足。missing为未向Center交应报资料，主管已决定采用且事前通知，按降15%原文。第三列按给定质量档起点每百单位的降后数，零为本章不适用
theorem hospiceRates :
    let f := fun (date : Nat) (state federal quality missing removed : Bool) =>
      let gate := state && federal && decide (date ≥ 20251001)
      (gate,gate && quality,if gate then (if missing && !removed then 85 else 100) else 0)
    f 20250930 true true true false false = (false,false,0) ∧
    f 20251001 true false true false false = (false,false,0) ∧
    f 20251001 false true true false false = (false,false,0) ∧
    f 20251001 true true false false false = (true,false,100) ∧
    f 20251001 true true true true false = (true,true,85) ∧
    f 20251001 true true false true true = (true,false,100) := by decide

--@ 249 327 328 329 | 工伤付款人适用听力服务表，却不适用独立手术中心表。住院医院内设施与通常在办公室完成的项目也排除。适格中心仅计设施费，三项取低 | 同一付款人下两类不同费用，非工伤限政府受助。固定听力项目合格，手术服务另符付款机关条件，非医院机构有州许可和参加资格，无特殊日期和个别定价。价格顺序为常规、实报与表额。零为未用本表
theorem differentPurchasers :
    let f := fun (date : Nat) (worker hospital office : Bool) (usual actual listed : Nat) =>
      let center := !worker && !hospital && !office && decide (date ≥ 20260501)
      (decide (date ≥ 20251201),if center then min usual (min actual listed) else 0)
    f 20260501 true false false 70 60 90 = (true,0) ∧
    f 20251130 false false false 70 60 90 = (false,0) ∧
    f 20251201 false false false 70 60 90 = (true,0) ∧
    f 20260501 false true false 70 60 90 = (true,0) ∧
    f 20260501 false false true 70 60 90 = (true,0) ∧
    f 20260501 false false false 70 60 90 = (true,60) ∧
    f 20260501 false false false 50 60 90 = (true,50) ∧
    f 20260501 false false false 70 60 55 = (true,55) := by decide

--@ 359 360 361 362 | PCC及初级保健ACO两类匹配服务日在册提供者的合格访问均加十美元。一般ACO身份不足。加成不豁免未交资料的最高15%且须预告门 | 比较单一合法基础费用的已准项目，匹配计划与提供者合同另核，PCC和primaryACO两条不重叠。其他ACO不按本条单独增加。末列为相应机关仅支付这十元追加款时拟征一美元的罚则条件
theorem matchedProvider :
    let f := fun (pcc anyACO primaryACO enrolled missing prior : Bool) =>
      let enhanced := enrolled && (pcc || (anyACO && primaryACO))
      let extra := if enhanced then 1000 else 0
      (extra,missing && prior && decide (100*100 ≤ 15*extra))
    f true false false true true true = (1000,true) ∧
    f false true true true true false = (1000,false) ∧
    f false true false true true true = (0,false) ∧
    f false true true false true true = (0,false) ∧
    f true false false true false true = (1000,false) := by decide

--@ 282 283 285 287 288 | 2017年公布文本中单笔普通多来源按四项取低，品牌优选但无必要认证者走三项，340B特定供方按其实际取得金额另加费用，不因该项另加管理费 | 仅药费支付行政比较。具资格的受助人或工伤患者，普通处方、不涉特殊品类与创新协议。联邦顶、州顶、AAC和通常价均有。费用单位美分，340B路径另设实际购价且只算支付式。普通及优选仍须查总额
theorem drugPayment :
    let f := fun (federal state acquisition usual purchase : Nat) =>
      let preferred := min usual (min (state+1002) (acquisition+1002))
      (min (federal+1002) preferred,preferred,purchase+1002)
    f 998 2498 2098 3300 600 = (2000,3100,1602) ∧
    f 1500 798 1098 2300 300 = (1800,1800,1302) ∧
    f 1550 1498 1398 1950 698 = (1950,1950,1700) := by decide

--@ 283 285 287 | 两笔均属331.04(1)且有联邦顶时，逐笔均不超联邦顶加适用费用，二者构成全篮时总额门恒不再收紧。将一笔换为(3)下的品牌优选项，删去合计门漏放恰在优选超出其联邦基准且超幅超过普通一项余量 | 同一合计期，联邦总额按每笔对应联邦顶与州调剂费之和，同口径折扣返还之前核，不含其他款。first是普通实际金额，second是另一笔未获医疗必要性认证的优选拟付。尚须符合各自的其余上限
theorem federalSlack (a b first second : Nat) (ok : first ≤ a + 1002) :
    let federal := a+1002+b+1002
    (second ≤ b+1002 → first+second ≤ federal) ∧
    (federal < first+second ↔ b+1002 < second ∧ a+1002-first < second-(b+1002)) := by
  dsimp; omega

--@ 285 | 在未获医疗必要性认证的多来源药款上，对两笔独立上限x、y与总限额C，合计门既保留每个一维投影又改变联合集合，恰当且仅当max(x,y)≤C且C<x+y | 每笔可能拟付为不超各自上限的非负整分，假定无其他款或其他款已扣除。仅为上限可行域，不主张下限、实际支付表或交易自由。另定上限模型之外的最低支付要求不在此例
theorem aggregateCriterion (x y cap : Nat) :
    let legal := fun a b : Nat => a ≤ x ∧ b ≤ y ∧ a+b ≤ cap
    let sameX := ∀ a, a ≤ x → ∃ b, legal a b
    let sameY := ∀ b, b ≤ y → ∃ a, legal a b
    let removed := ∃ a b, a ≤ x ∧ b ≤ y ∧ ¬legal a b
    ((sameX ∧ sameY ∧ removed) ↔ max x y ≤ cap ∧ cap < x+y) ∧
    ((¬removed) ↔ x+y ≤ cap) := by
  dsimp
  constructor
  · constructor
    · rintro ⟨h,k,⟨a,b,ha,hb,hn⟩⟩
      obtain ⟨q,hq⟩ := h x (Nat.le_refl _)
      obtain ⟨p,hp⟩ := k y (Nat.le_refl _)
      omega
    · intro h
      exact ⟨fun a ha => ⟨0,by omega⟩,fun b hb => ⟨0,by omega⟩,x,y,by omega⟩
  · constructor
    · intro h
      by_cases small : x+y ≤ cap
      · exact small
      · exact False.elim (h ⟨x,y,by omega⟩)
    · rintro h ⟨a,b,ha,hb,hbad⟩
      omega

--@ 282 285 287 | 具体两笔一普通一优选，各有998分联邦顶且费为1002分。逐笔最高2000与3100，总额4000。第二笔可超其单笔联邦基准，但另一笔余量不够就过不了总额，不能先扣返还救济 | 历史费率条件见drugPayment，两个上限均由州单笔公式算。假设两笔为考察期全部受限款，供应方全额结清。rebate只用于错误的净后口径对照，非真实采购数据
theorem beforeRebates :
    let f := fun (a b rebate : Nat) =>
      let individual := decide (a ≤ 2000 ∧ b ≤ 3100)
      (individual,individual && decide (a+b ≤ 4000),individual && decide (a+b-rebate ≤ 4000))
    f 2000 3100 1100 = (true,false,true) ∧
    f 900 3100 0 = (true,true,true) ∧
    f 901 3100 0 = (true,false,false) ∧
    f 2000 2000 0 = (true,true,true) ∧
    f 2001 1400 0 = (false,false,false) := by decide

--@ 283 284 285 | 已指定采购价调查时取可得最低值，无可得报价转批发购价。未指定调查时优先全国均价。未按时报送者如主管已选择逐月减率并预告，第三个月减十五个百分点 | 固定调查有价则两份均有，未指定调查时全国均价有值。另核适用行政减率，支付机关有权要求此信息，限最初三月；只计算比例不改变采购价。暂不处理舍入
theorem acquisition :
    let f := fun (designated surveyed : Bool) (left right national wholesale month : Nat) =>
      (if !designated then national else if surveyed then min left right else wholesale,
       100-5*month)
    f true true 260 310 255 340 1 = (260,95) ∧
    f true false 0 0 255 340 2 = (340,90) ∧
    f false false 0 0 255 340 3 = (255,85) := by decide

--@ 290 291 292 | 七月后特定个别计价器具对净价上的最高加成按定制、预制、现货分别70%、50%、40%，且受通常费限制。ABC或BOC任一可过认证门，排工伤 | 2026年7月1日含当日，特定单一类别器具，无其他日期、计费及授权例外。供应者合法执业且满足参加条件。通常价依州内非公共付费最低。各列给最高可付界乘百，零仅表不适用
theorem markupCeiling :
    let f := fun (day : Nat) (abc boc injured : Bool) (aac usual : Nat) =>
      let inside := decide (20260701 ≤ day) && (abc || boc) && !injured
      let limit := fun p => if inside then min (100*usual) (p*aac) else 0
      (limit 170,limit 150,limit 140)
    f 20260701 true false false 100 200 = (17000,15000,14000) ∧
    f 20260701 false true false 100 143 = (14300,14300,14000) ∧
    f 20260630 true false false 100 200 = (0,0,0) ∧
    f 20260701 false false false 100 200 = (0,0,0) ∧
    f 20260701 true true true 100 200 = (0,0,0) := by decide

--@ 89 91 92 102 104 105 | 两部人员规则对同一常规在场工作人员分别以单位和身份定界。州营医院无接触可能者也在23.04文书范围；21.04另列由主管指定的其他机构。休假两边均排除 | 分别按2020生效的21章与2024公布的23章行政文字，不推实际在同日执行。机构均在EOHHS内，stateSite限州营医院或州营集体照护，extra限其他仅依21指定地点。排临时人员和其他资格。risk由外部依21条件核定
theorem personnelRules :
    let f := fun (withinAgency stateSite extra onsite risk leave : Bool) =>
      let attending := withinAgency && onsite && !leave
      (attending && (stateSite || extra) && risk,attending && stateSite)
    f true true false true false false = (false,true) ∧
    f true false true true true false = (true,false) ∧
    f true true false true true true = (false,false) ∧
    f true true false false false false = (false,false) ∧
    f true true false true true false = (true,true) ∧
    f false false false true true false = (false,false) := by decide

--@ 92 93 | 不能据无症状免除既有行政义务。实施细则下已认定不合规的机关雇员进入处分范围，承包人员则不能在该处工作。州派临时人员例外先查 | 限既在列人员且适用机构，临时例只限州派人员。违约按主管已发适用指引外部核给。未核医疗事实或规定操作，处分含解雇可能性，未推一定解雇
theorem employmentConsequences :
    let f := fun (_symptoms temporary contractor underGuidance : Bool) =>
      let breach := !temporary && underGuidance
      (breach && !contractor,breach && contractor)
    f false false false true = (true,false) ∧
    f true false false true = (true,false) ∧
    f false false true true = (false,true) ∧
    f true true false true = (false,false) ∧
    f false false true false = (false,false) := by decide

--@ 95 96 97 98 99 | 资料提供者须应EOHHS明确请求交付定义内可识别结果，向体系内机构再转交有权限而非必转。其他公共机关的既有权限另存 | 固定原21、22章有效语境，只核行政数据关系。vendor含依法受约束并提供结果者。held指主管已合法持有，inside是合资格下属机构，law含16章保密门，other为另法既有权限。不以法外渠道代替交付
theorem identifiable :
    let f := fun (vendor identified request held inside law other : Bool) =>
      (vendor && identified && request,held && identified && inside && law,other)
    f true true true true true false false = (true,false,false) ∧
    f true true false true true true true = (false,true,true) ∧
    f true false true true true true true = (false,false,true) ∧
    f true true true true false true true = (true,false,true) ∧
    f false true true true true true false = (false,true,false) := by decide

--@ 104 105 106 | 拒绝者签署拒绝及已获信息的声明可进入例外，仍须满足主管规定的替代要求。机构另须保存规定证明并按指引报告。缺声明和缺替代履行不是同一后果 | 限23.04有效范围，统一假设两项均完成并有合格文件或两项均拒。declines指定后一分支。statement包括亲签和风险信息确认，mitigation为主管已认定履行。kept包括按主管另定文书指引保持档案。末列只测机构文档及报送
theorem declaration :
    let f := fun (declines statement mitigation kept reported : Bool) =>
      let exception := declines && statement
      (!declines || (exception && mitigation),exception,
       (!declines || statement) && kept && reported)
    f true true false true true = (false,true,true) ∧
    f true false true true true = (false,false,false) ∧
    f true true true false true = (true,true,false) ∧
    f false false false true true = (true,false,true) ∧
    f false false false true false = (true,false,false) := by decide

--@ 7261 7262 7263 | 表格语言与取同意人员使用的语言，有一种不懂即需口译。错作两种均不懂会在两个单支都漏报。给付文书门的误放还须其余门已足而口译或当时签注未足 | 限有自主能力的成年MassHealth会员及433.456、457、458列明的行政给付程序。两项均为不理解输入，use指有效提供口译，signed含同意当时签名及日期。base含适用、知情自愿其余程序及全部无关文书门。只问此给付门，非全面有效性
theorem languageAccess (form oral use signed base : Bool) :
    let actual := form ∨ oral
    let wrong := form ∧ oral
    let pass := fun required : Prop => base ∧ (required → use ∧ signed)
    ((actual ∧ ¬wrong) ↔ form ≠ oral) ∧
    (pass actual → pass wrong) ∧
    ((pass wrong ∧ ¬pass actual) ↔
      base ∧ form ≠ oral ∧ (¬use ∨ ¬signed)) ∧
    ((pass actual ↔ pass wrong) ↔ (¬base ∨ form = oral ∨ (use ∧ signed))) := by
  cases form <;> cases oral <;> cases use <;> cases signed <;> cases base <;> decide

--@ 7262 7263 | 两种单支分别取没有口译与虽有口译却漏签，均会被错误合取审核器放过。双阳时同拒，双阴时同过。有口译签注不能补残障沟通安排 | 同意文书其余条件齐，包括当事人与取同意者签字、后续医师签字、交付、存档及申请。accessible为另有需要时已作有效沟通安排，输入不理解按原始沟通事实
theorem independentBarriers :
    let f := fun (form oral use signed accessible : Bool) =>
      let covered := use && signed
      (form || oral,accessible && (!(form || oral) || covered),
        accessible && (!(form && oral) || covered))
    f true false false false true = (true,false,true) ∧
    f false true true false true = (true,false,true) ∧
    f true true false false true = (true,false,false) ∧
    f false false false false true = (false,true,true) ∧
    f true true true true false = (true,false,false) ∧
    f true false true true true = (true,true,true) := by decide

--@ 7261 7263 | 追溯资格不免除取同意日年龄和表式条件。18至20与21以上分表，多方请款须各自附完整副本 | 只按麻州给付文本，不推联邦分担，排所有其他不适格。age按取同意日，表号18或21，他值为无效。固定433.458(D)(1)普通情形、两家分别请款，两份均需各附副本，不落(D)(2)特别记录
theorem formsByAge :
    let f := fun (age form : Nat) (_retro first second : Bool) =>
      let valid := decide (18 ≤ age ∧ ((age ≤ 20 ∧ form = 18) ∨ (21 ≤ age ∧ form = 21)))
      (valid,valid && first && second)
    f 17 18 true true true = (false,false) ∧
    f 18 18 true true true = (true,true) ∧
    f 20 21 true true true = (false,false) ∧
    f 21 18 false true true = (false,false) ∧
    f 21 21 true true false = (true,false) ∧
    f 21 21 false false true = (true,false) ∧
    f 24 99 false true true = (false,false) := by decide

--@ 7260 | 在合法前提下，医疗必要性路径不额外要求遇害报案，另一条涉及强奸或乱伦时六十日内报执法机关或公共卫生机构之一即过该门。不得误导权益独立 | 仅限MassHealth 433.455(A)(B)给付和告知，不涉及处置或许可。必要性已由适格人员依法判定。victim仅指明列情形，days为自事件起已过日数，压力或权益误导独立核。无推断违者必拒，其他州法及给付手续另核
theorem independentBenefits :
    let f := fun (lawful necessary victim police publicHealth pressure mislead : Bool) (days : Nat) =>
      (lawful && (necessary || (victim && (police || publicHealth) && decide (days ≤ 60))),
       pressure || mislead)
    f true true false false false false true 90 = (true,true) ∧
    f true false true true false false false 60 = (true,false) ∧
    f true false true false true true false 60 = (true,true) ∧
    f true false true true true false false 61 = (false,false) ∧
    f false true true true true false false 20 = (false,false) := by decide

--@ 7264 | 单一绝育目的与多重目的中不可缺少的绝育动机均排除给付。一般告知路径仅交表不能代替口头告知，兼有其他目的也不能代替因果审查 | 仅核HI-1行政记录，排既往不育、紧急与追溯例外。固定本人无代表，签署有日期且在事前，written包括当面递表，butFor是外部因果输入，末列为排除和文书均过门
theorem distinctIntent :
    let f := fun (sole plural butFor oral written signed : Bool) =>
      let denied := sole || (plural && butFor)
      let notice := oral && written && signed
      (denied,notice,!denied && notice)
    f true false true true true true = (true,true,false) ∧
    f false true true true true true = (true,true,false) ∧
    f false true false true true true = (false,true,true) ∧
    f false true false false true true = (false,false,false) ∧
    f false false false true false true = (false,false,false) := by decide

--@ 176 188 225 6033 | 工伤付款的PCA和成人日间照护可各入表。PCA内含指定相关管理职责，成人日间照护和公共项目助产陪伴涵盖全部相关管理职责，过渡生活计划另转一般核价 | 固定PCA日期在309.03内，日间照护日按有效年月日，助产陪伴自2023年12月8日起无特殊日期。三个项目各自供方适格，首二项非工伤即公共受助，第三项工伤例中仅非公共故不进319公共门。过渡生活仅限非工伤政府支付，另无适用专章且已属一般核价权限。否定只表示未由本句明确包入，非允许额外收费
theorem includedDuties :
    let f := fun (day : Nat) (injury designated transition related : Bool) =>
      let pca := !transition && related && designated
      let adult := related && decide (20250701 ≤ day)
      let doula := related && !injury && decide (20231208 ≤ day)
      (pca,adult,doula,transition && !injury)
    f 20250701 true true false true = (true,true,false,false) ∧
    f 20250701 false false false true = (false,true,true,false) ∧
    f 20250630 false true true true = (false,false,true,true) ∧
    f 20231207 false true false true = (true,false,false,false) ∧
    f 20231208 false true false false = (false,false,false,false) := by decide

--@ 193 194 198 199 225 | 两张2025年5月表各有地点和主体门。综合计划服务须在相应机构，另一表要求持州证独立门诊并满足购买者准入。陪伴服务则不因两处均在外而排除 | 同一政府付款方，三个已属相应服务项目并分别有明确列项、无另定时点的请求。前者综合机构其余能力已具，独缺社区教育能力为edu假，后者其余执照规范齐。site为相应机构场所，clinic为独立门诊内且符合许可。participates对前两者取相同独立审批结果。陪伴供方另已适格。不推服务授权
theorem separateSettings :
    let f := fun (day : Nat) (edu site clinic participates : Bool) =>
      let applies := decide (20250501 ≤ day) && participates
      (applies && site && edu,applies && clinic,decide (20231208 ≤ day))
    f 20250501 true true true true = (true,true,true) ∧
    f 20250501 false true true true = (false,true,true) ∧
    f 20250501 true true false true = (true,false,true) ∧
    f 20250501 true false false true = (false,false,true) ∧
    f 20250501 true true true false = (false,false,true) ∧
    f 20250430 true true true true = (false,false,true) := by decide

--@ 322 324 326 | 即使对一家机构仅通用认证签字门被裁判排除，书面追加材料和关联方调阅义务仍独立。工伤费率适用不等于私人保险人可直接行使政府购买者的15%处罚权 | 已属合格经营机构，服务日限本版，无特殊项目；workers真时只有工伤私人保险人，否则只有政府采购者。两种书面索取均已送达并生效。timely为从寄出日起21天内资料齐，假时直至审查仍未交。signed为执行主任或首席财务官依伪证责任认证，records为交共董公司资料。仅测因未交追加材料而拟处罚且已有预告、金额在界内
theorem agencyRecords :
    let f := fun (day : Nat) (workers exempt signed timely records : Bool) =>
      let priced := decide (20260701 ≤ day)
      (priced, priced && (signed || exempt) && timely && records,
       priced && !workers && !timely)
    f 20260701 false true false false true = (true,false,true) ∧
    f 20260701 true true false false true = (true,false,false) ∧
    f 20260701 true true false true true = (true,true,false) ∧
    f 20260701 false false false true true = (true,false,false) ∧
    f 20260701 false true false true false = (true,false,false) ∧
    f 20260630 false true true true true = (false,false,false) := by decide

--@ 92 93 105 106 | 两套指引授权都明列频率。23.05还明列场所指定和文书要求，21.04的其他机构指定归秘书。无后者的指定不能只因有指引把其他机构人员直接纳入21.04 | 按各自版本分列，不推21.05未明列即禁止。extra为合格EOHHS机构但非21.04(1)(a)至(c)、23.04(1)(2)。普通分支固定为州营医院。人员常规在场、有接触可能且无排除。前两列为文字明列的指引主题，后二列为适用场所，未假定23指引能扩出23.04
theorem enumeratedGuidance :
    let f := fun (frequency site documents extra secretary : Bool) =>
      (frequency, frequency || site || documents, !extra || secretary, !extra)
    f true false false true false = (true,true,false,false) ∧
    f false true false true false = (false,true,false,false) ∧
    f false true false true true = (false,true,true,false) ∧
    f false false true false false = (false,true,true,true) ∧
    f false false false false true = (false,false,true,true) := by decide

--@ 193 196 198 199 201 | 两个购买机关各付一家不同项目的合格机构，未报资料时15%只计各自付款。普通与独立门诊两张表不能跨机关共用预告或罚款余量 | 已过2025年5月1日。机关甲只付合格计划机构1000，乙只付持照独立门诊400。分别有依957 CMR 6核定且至今未交的必交资料。拟处罚额均为正整数，前两列是各自预告及金额门，第三列是错误合并预告与罚额的对照。不推强制处罚
theorem independentNotices :
    let f := fun (a b : Nat) (first second : Bool) =>
      (first && decide (a * 100 ≤ 15 * 1000),second && decide (b * 100 ≤ 15 * 400),
       (first || second) && decide ((a+b)*100 ≤ 15*(1000+400)))
    f 150 60 true true = (true,true,true) ∧
    f 149 61 true true = (true,false,true) ∧
    f 151 59 true true = (false,true,true) ∧
    f 150 60 true false = (true,false,true) ∧
    f 149 59 false true = (false,true,true) ∧
    f 149 62 true true = (true,false,false) := by decide

--@ 6043 562 | 两期均取共享额。各人只有零与一笔正数两种候选时，两人各自投影不变而联合可行集扩张，恰为两笔单独都在旧额内且合计在旧额之上新额以内 | 旧家庭与PBFG固定同组，两笔为各自符合两版条件的急性医院费用。旧额和后额由两版另核，固定后额不低。可行只指费用全在自付额内。四候选全纳入，例取400与600，非真实费用
theorem changeOfThreshold (old revised x y : Nat) (h : old ≤ revised) :
    let solo := fun d a b : Nat => a + 0 ≤ d ∨ a + b ≤ d
    let changed := fun a : Nat => a ≤ revised ∧ ¬ a ≤ old
    (((solo old x y ↔ solo revised x y) ∧ (solo old y x ↔ solo revised y x) ∧
      (changed 0 ∨ changed x ∨ changed y ∨ changed (x+y))) ↔
       x ≤ old ∧ y ≤ old ∧ old < x+y ∧ x+y ≤ revised) ∧
     ((250 : Nat) ≤ 400 ∧ 250 + 250 > 400 ∧ 250 + 250 ≤ 600) := by
  refine ⟨?_, by decide⟩
  dsimp
  omega
end MA.Benefit69.Benefit
#print axioms MA.Benefit69.Benefit.individualProjections
#print axioms MA.Benefit69.Benefit.excessCharge
#print axioms MA.Benefit69.Benefit.floorImpact
#print axioms MA.Benefit69.Benefit.positiveBalance
#print axioms MA.Benefit69.Benefit.familyFiles
#print axioms MA.Benefit69.Benefit.interveningPayment
#print axioms MA.Benefit69.Benefit.threeClocks
#print axioms MA.Benefit69.Benefit.coveragePriority
#print axioms MA.Benefit69.Benefit.depositAndPlan
#print axioms MA.Benefit69.Benefit.signLanguage
#print axioms MA.Benefit69.Benefit.trustees
#print axioms MA.Benefit69.Benefit.transferPenalty
#print axioms MA.Benefit69.Benefit.intermediateScope
#print axioms MA.Benefit69.Benefit.adjustedDays
#print axioms MA.Benefit69.Benefit.twoFiles
#print axioms MA.Benefit69.Benefit.disasterQuarter
#print axioms MA.Benefit69.Benefit.rateRemedies
#print axioms MA.Benefit69.Benefit.historicCoverage
#print axioms MA.Benefit69.Benefit.dayCaps
#print axioms MA.Benefit69.Benefit.lateReports
#print axioms MA.Benefit69.Benefit.baseYear
#print axioms MA.Benefit69.Benefit.residential
#print axioms MA.Benefit69.Benefit.shareMethods
#print axioms MA.Benefit69.Benefit.inpatientStandards
#print axioms MA.Benefit69.Benefit.combinedShare
#print axioms MA.Benefit69.Benefit.reviewTracks
#print axioms MA.Benefit69.Benefit.explanations
#print axioms MA.Benefit69.Benefit.assessmentBase
#print axioms MA.Benefit69.Benefit.firstAuthorization
#print axioms MA.Benefit69.Benefit.billingAndWithholding
#print axioms MA.Benefit69.Benefit.successor
#print axioms MA.Benefit69.Benefit.penaltyBase
#print axioms MA.Benefit69.Benefit.payerBoundary
#print axioms MA.Benefit69.Benefit.allocating
#print axioms MA.Benefit69.Benefit.objecting
#print axioms MA.Benefit69.Benefit.trustWindow
#print axioms MA.Benefit69.Benefit.auditConsequence
#print axioms MA.Benefit69.Benefit.annualPayers
#print axioms MA.Benefit69.Benefit.groupSize
#print axioms MA.Benefit69.Benefit.reportingTracks
#print axioms MA.Benefit69.Benefit.consultantRequest
#print axioms MA.Benefit69.Benefit.relatedCosts
#print axioms MA.Benefit69.Benefit.allPurchasers
#print axioms MA.Benefit69.Benefit.serviceRouting
#print axioms MA.Benefit69.Benefit.inheritedRecords
#print axioms MA.Benefit69.Benefit.programReports
#print axioms MA.Benefit69.Benefit.hospiceTotals
#print axioms MA.Benefit69.Benefit.hospiceRates
#print axioms MA.Benefit69.Benefit.differentPurchasers
#print axioms MA.Benefit69.Benefit.matchedProvider
#print axioms MA.Benefit69.Benefit.drugPayment
#print axioms MA.Benefit69.Benefit.federalSlack
#print axioms MA.Benefit69.Benefit.aggregateCriterion
#print axioms MA.Benefit69.Benefit.beforeRebates
#print axioms MA.Benefit69.Benefit.acquisition
#print axioms MA.Benefit69.Benefit.markupCeiling
#print axioms MA.Benefit69.Benefit.personnelRules
#print axioms MA.Benefit69.Benefit.employmentConsequences
#print axioms MA.Benefit69.Benefit.identifiable
#print axioms MA.Benefit69.Benefit.declaration
#print axioms MA.Benefit69.Benefit.languageAccess
#print axioms MA.Benefit69.Benefit.independentBarriers
#print axioms MA.Benefit69.Benefit.formsByAge
#print axioms MA.Benefit69.Benefit.independentBenefits
#print axioms MA.Benefit69.Benefit.distinctIntent
#print axioms MA.Benefit69.Benefit.includedDuties
#print axioms MA.Benefit69.Benefit.separateSettings
#print axioms MA.Benefit69.Benefit.agencyRecords
#print axioms MA.Benefit69.Benefit.enumeratedGuidance
#print axioms MA.Benefit69.Benefit.independentNotices
#print axioms MA.Benefit69.Benefit.changeOfThreshold
