import Std
namespace MA.Support68.Support
-- https://www.mass.gov/regulations/101-CMR-2000-health-information-exchange
-- https://www.mass.gov/regulations/101-CMR-20400-rates-of-payment-to-resident-care-facilities
-- https://www.mass.gov/regulations/101-CMR-20600-standard-payments-to-nursing-facilities
-- https://www.mass.gov/regulations/101-CMR-30400-rates-for-community-health-centers
-- https://www.mass.gov/regulations/101-CMR-32700-rates-for-ambulance-and-wheelchair-van-services
-- https://www.mass.gov/regulations/101-CMR-32900-rates-for-psychological-and-licensed-independent-behavioral-health-clinician-services
-- https://www.mass.gov/regulations/101-CMR-33000-rates-for-team-evaluation-services
-- https://www.mass.gov/regulations/101-CMR-33700-rates-for-dialysis-treatments-and-home-dialysis-supplies
-- https://www.mass.gov/regulations/101-CMR-33900-rates-for-restorative-services
-- https://www.mass.gov/regulations/101-CMR-35000-rates-for-home-health-services
-- https://www.mass.gov/regulations/101-CMR-35500-rates-for-freestanding-birth-center-services
-- https://www.mass.gov/regulations/101-CMR-36100-rates-for-continuous-skilled-nursing-agency-and-independent-nursing-services
-- https://www.mass.gov/regulations/101-CMR-41600-rates-for-clubhouse-services
-- https://www.mass.gov/regulations/101-CMR-42000-rates-for-adult-long-term-residential-services
-- https://www.mass.gov/regulations/101-CMR-42400-rates-for-certain-developmental-and-support-services
-- https://www.mass.gov/regulations/101-CMR-42500-rates-for-certain-young-parent-support-programs
-- https://www.mass.gov/regulations/101-CMR-42700-rates-for-certain-youth-and-young-adult-support-services
-- https://www.mass.gov/regulations/101-CMR-43100-rates-for-certain-respite-services
-- https://www.mass.gov/regulations/101-CMR-43200-rates-for-certain-lead-agency-services
-- https://www.mass.gov/regulations/101-CMR-45100-rates-for-certain-youth-and-children-services
-- https://www.mass.gov/regulations/101-CMR-51200-nursing-facility-user-fees
-- https://www.mass.gov/regulations/101-CMR-51400-hospital-assessment
-- https://www.mass.gov/regulations/101-CMR-51500-managed-care-organization-services-payor-assessment
-- https://www.mass.gov/regulations/101-CMR-61400-health-safety-net-payments-and-funding
-- https://www.mass.gov/regulations/101-CMR-80100-drug-manufacturer-negotiations-and-accountability

def channel (d : Nat) : Bool := decide (1 ≤ d ∧ d ≤ 3)
def separate (a b : Nat) : Bool :=
  channel a && channel b && (decide (a ≠ 2) || decide (b ≠ 2)) && (decide (a ≠ 1) || decide (b ≠ 1))
def joint (a b : Nat) : Bool :=
  channel a && channel b && (decide (a = 3) || decide (b = 3))

--@ 53 | 旧第三年两句按独立见证读，与2027版至少一个用例双向比较。两个非空用例共九种，分别过七种、五种，差集恰交叉的一发一收 | 同一机构恰两既定合格用例，同时符合旧提供者间直接消息范围。1仅发2仅收3双向，其他义务已足。不将伙伴不同自动算两用例，保留旧问答同用例读法
theorem channelMatrix :
  let pairs := [(1,1),(1,2),(1,3),(2,1),(2,2),(2,3),(3,1),(3,2),(3,3)]
  let oldPass := pairs.filter (fun p => separate p.1 p.2)
  let newPass := pairs.filter (fun p => joint p.1 p.2)
  oldPass.length = 7 ∧ newPass.length = 5 ∧
  oldPass.filter (fun p => !joint p.1 p.2) = [(1,2),(2,1)] ∧
  newPass.all (fun p => separate p.1 p.2) = true := by decide

--@ 53 | 单看任一用例方向，三个值均可补满。任意候选集两读全不变恰好两种交叉配置均不在其中 | 同一二用例抽象。给定集合允许含非法方向值，两门均拒。旧同用例读法已与新方向门相同，不推历史行政结论
theorem useProjection (d : Nat) (allowed : channel d = true) (P : Nat → Nat → Prop) :
    (∃ t, separate d t = true ∧ joint d t = true ∧ separate t d = true ∧ joint t d = true) ∧
    ((∀ a b, P a b → separate a b = joint a b) ↔ ¬P 1 2 ∧ ¬P 2 1) := by
  refine ⟨⟨3,by simp [separate,joint,allowed,show channel 3 = true from by decide]⟩,?_⟩
  constructor
  · intro h
    constructor
    · intro h12; have e := h 1 2 h12; revert e; decide
    · intro h21; have e := h 2 1 h21; revert e; decide
  · rintro ⟨left,right⟩ a b p
    have no12 : ¬(a = 1 ∧ b = 2) := by rintro ⟨rfl,rfl⟩; exact left p
    have no21 : ¬(a = 2 ∧ b = 1) := by rintro ⟨rfl,rfl⟩; exact right p
    apply Bool.eq_iff_iff.mpr
    simp [separate,joint,channel]
    omega

--@ 48 49 50 58 | 参与者须签协议并受使用政策约束，非参与用户仍受政策约束但其直接消息无本系统使用费，且不满足专属服务身份门 | 只比较这两类已获接纳用户，不涉及中介自收费。参与者具体费档另定，签约与遵守政策分别输入
theorem participant :
  let f := fun (member signed rules : Bool) (fee : Nat) =>
    (rules && (!member || signed),member,member || decide (fee = 0))
  f false false true 0 = (true,false,true) ∧ f false false true 5 = (true,false,false) ∧
  f true false true 15 = (false,true,true) ∧ f true true false 1 = (false,true,true) := by decide

--@ 52 | 已有关系的患者选择退出，通知系统或给书面说明满足该项。假设附加本地流程不能代替该项，错按二者均需恰漏单一路径 | 限赞助服务，常规多语言书面告知另足。旧(3)(c)转引(2)有疑，新文明确(3)，仅核(3)(b)直接义务，不判患者最终状态
theorem writtenChoice (reported instructions : Bool) :
    let duty := reported || instructions
    let both := reported && instructions
    (duty = true ∧ both = false ↔ reported ≠ instructions) ∧
      (both = true → duty = true) := by
  cases reported <;> cases instructions <;> decide

--@ 55 57 | 有指定日期的机构无电子记录仍要申报有无，有则另报如何连接。核查即使限必要材料仍须正常营业时段和双方同意 | 仅核行政申报内容与审计范围时间。形式进度已足，未推一定审计
theorem declaration :
  let f := fun (hasEHR reported how needed normal agreed : Bool) =>
    (reported && (!hasEHR || how),needed && normal && agreed)
  f false true false true false true = (true,false) ∧
  f true true false true true true = (false,true) ∧
  f true true true true true false = (true,false) ∧ f false false false false true true = (false,false) := by decide

--@ 56 | 通知服务商认证每期最长三年，两期合计不超六年也不能替代分期检验，续期另须重新通过 | 固定两段正整月，续期核必要条件而不推当然批准
theorem renewal (first next : Nat) (qualified : Bool) :
    let perTerm := first ≤ 36 ∧ next ≤ 36 ∧ qualified = true
    let pooled := first + next ≤ 72 ∧ qualified = true
    (perTerm → pooled) ∧ ((pooled ∧ ¬perTerm) ↔
      qualified = true ∧ first + next ≤ 72 ∧ (36 < first ∨ 36 < next)) := by
  dsimp; grind

--@ 61 | 机构连接豁免为二十四个月。持续需要者重申须提前至少三十天，补件逾六十天须拒 | 补件已要求且仅考虑时限拒绝，不推及时即续准
theorem expiry :
  let f := fun (waiverMonths advance supplement : Nat) =>
    (decide (waiverMonths = 24),decide (30 ≤ advance),decide (60 < supplement))
  f 24 30 60 = (true,true,false) ∧ f 24 31 61 = (true,true,true) ∧
  f 36 29 60 = (false,false,false) := by decide

--@ 51 54 59 60 | 社区中心九名与十名合格提供者第四年起点差一年。2021年1月1日小中心罚表仍为零，大中心五千；2022年小中心一千。行政机关可裁量 | 仅给定已到接入日期却未履行且无豁免，年度金额美元。人数只计规定四类确实参与提供服务者，假设此间规模不变，排其他罚项和后续暂缓
theorem communitySchedule :
  let f := fun (date count : Nat) (assessed : Bool) =>
    let large := decide (10 ≤ count)
    let start := if large then 20210101 else 20220101
    let annual := if date < start then 0 else if large then 5000 else 1000
    (annual,if assessed then annual else 0)
  f 20210101 9 true = (0,0) ∧ f 20210101 10 false = (5000,0) ∧
  f 20210101 10 true = (5000,5000) ∧ f 20220101 9 true = (1000,1000) := by decide

--@ 61 62 | 连接豁免被拒不能上诉，可凭新增资料再申请；对罚款争点则须先复核，再按最终决定日三十日内两机关实收为准 | 分离两程序，复核按处罚通知载明日三十日内书面收件，争点明确、证据齐备，另已获(4)(a)决定。只测保全程序，排延期，不断言迟延必被拒
theorem noticeReview :
  let f := fun (waiver newEvidence specified : Bool) (review board office : Nat) =>
    (waiver && newEvidence,!waiver && specified && decide (review ≤ 30 ∧ max board office ≤ 30))
  f true true true 1 1 1 = (true,false) ∧ f true false false 0 0 0 = (false,false) ∧
  f false false true 30 30 31 = (false,false) ∧ f false false true 30 30 30 = (false,true) ∧
  f false false false 10 28 29 = (false,false) := by decide

--@ 151 152 153 | 社区中心常规获准项目在本版起点后按普通公众价格和表价取低，财务或场地并入医院任一阻却独立门诊中心定义 | 限MassHealth另足405.000，按服务日，独立执照、综合门诊已给，排另定日期、个案费、特殊调整。零表示本路径不适用而非应付零
theorem centerFee :
  let f := fun (date publicPrice schedule : Nat) (financial physical : Bool) =>
    if 20230101 ≤ date ∧ financial = false ∧ physical = false then min publicPrice schedule else 0
  f 20221231 89 90 false false = 0 ∧
  f 20230101 89 90 false false = 89 ∧ f 20230101 95 90 false false = 90 ∧
  f 20230101 95 90 false true = 0 ∧ f 20230101 95 90 true false = 0 := by decide

--@ 154 159 | 联邦合格社区中心初次提供牙科只就牙科视为新中心，不当然改变既有医疗行为健康计价分支。MassHealth按本章付款才在此条归为替代支付方法 | 已在2021年6月30日注册或7月1日起成为新合格中心，排中断和另定调整。三列为医疗新中心、牙科新中心与本条归类，不推符合联邦全部条件
theorem dentalIntro :
  let f := fun (since : Nat) (newDental massHealth : Bool) =>
    let fresh := decide (20210701 ≤ since)
    (fresh,fresh || newDental,massHealth)
  f 20210630 true true = (false,true,true) ∧ f 20210701 true true = (true,true,true) ∧
  f 20210601 false false = (false,false,false) := by decide

--@ 155 156 | 保服务调价需机关认证可及性或质量风险，创新另须证明三个月内落地，两种完整申请虽同为六十日处理仍分别起算；创新未落地或实际成本低可追降 | 风险列为已认证，保服务另已证明威胁。创新已属州重点，末列限已获批另测。无当然追降，日起算按各自有效收件
theorem innovations :
  let f := fun (risk quality absent cheaper : Bool) (lead lagOne lagTwo : Nat) =>
    (risk || quality,decide (lead ≤ 3),decide (lagOne ≤ 60 ∧ lagTwo ≤ 60),absent || cheaper)
  f false true false true 3 60 61 = (true,true,false,true) ∧
  f false false false false 3 60 60 = (false,true,true,false) ∧
  f true false true false 2 50 50 = (true,true,true,true) ∧
  f true false false false 4 61 60 = (true,false,false,false) := by decide

--@ 158 | 社区中心公告另限更低罚额时同时受公告和百分之十五外限，公告不低于外限时不再缩减可罚金额集合 | 未提交应交资料，已先行通知，公告限额已折同单位。仅检金额边界，未推必须处罚
theorem reportingCeiling (pay cap sanction : Nat) :
    (100 * sanction ≤ 15 * pay ∧ sanction ≤ cap ↔
      sanction ≤ min (15 * pay / 100) cap) ∧
      ((15 * pay / 100 ≤ cap) → (100 * sanction ≤ 15 * pay → sanction ≤ cap)) := by omega

--@ 261 264 | 运输费表工伤扩及地面，政府采购可就已授权未列项目或特殊情形另约，也可就经中介安排者选择签约 | 新版服务日。两种人群分开，非政府工伤买方不从本条取得特约路径；另足合格主体，单看允许另约的门
theorem travel :
  let f := fun (date : Nat) (government ground authorized listed exceptional broker : Bool) =>
    let scope := decide (20250926 ≤ date) && (government || ground)
    (scope,scope && government && authorized && (!listed || exceptional),scope && government && authorized && broker)
  f 20250926 false true true false true true = (true,false,false) ∧
  f 20260328 false false true true false true = (false,false,false) ∧
  f 20260328 true true true false false true = (true,true,true) ∧
  f 20260328 true true true true true false = (true,true,false) := by decide

--@ 262 266 267 | 持照非政府救护提供者获补充款后依请求提供用途证明，缺交可罚；独立违反付款条件可拒减扣，减额可及继受或共同利益者 | 以已认定违反327.05条件为单独输入，不由缺件推定。仅核触发及减额延伸，须通知等程序另足，公营者仅作补充路径反例
theorem ambulance :
  let f := fun (city licensed paid request missing breach successor common : Bool) =>
    let np := !city && licensed
    (np && paid && request && missing,np && breach,np && breach && (successor || common))
  f false true true true true false true true = (true,false,false) ∧
  f false true true false false true true false = (false,true,true) ∧
  f false true true true false true false false = (false,true,false) ∧
  f true true false true false false false false = (false,false,false) := by decide

--@ 269 270 271 273 | 2025版合格心理评估普通公众报价不超过14348美分时，列明两项费表差异被取低规则完全吸收，超过则有差异 | 固定2025年4月25日后非工伤、未满21岁MassHealth、合格心理学家，分别假设普通90791-AH或附合格CANS的90791-HA-AH。报价同一，仅测费表非服务选择
theorem rateDifference (price : Nat) :
    (min price 14348 = min price 15848 ↔ price ≤ 14348) ∧
    min price 15848 - min price 14348 = min (price - 14348) 1500 ∧
    (min (15000 : Nat) 15848 - min 15000 14348) = 652 := by omega

--@ 274 | 以正式程序替代逐协议报批仍需报服务和费率范围，州机关另须证明采购和形式要求。一般单位不能因不是州机关跳过共通条件 | 只核请求批准的材料必要条件，核心五项均已合并判断，特别采购条件按808卷另核
theorem preferred :
  let f := fun (core state procurement formal services rates : Bool) =>
    let valid := core && (!state || procurement)
    (valid,valid && formal && services && rates)
  f true false false true true false = (true,false) ∧
  f true true false true true true = (false,false) ∧ f true true true true true true = (true,true) ∧
  f false false true true true true = (false,false) := by decide

--@ 276 277 278 280 | 教育评估须认证教育人员，表价与公众价取低扣第三方金额，成本申报另须执行主管或财务主管认证 | 政府已授权团队评估，其他教育标准及合同均已足。金额同一单位且抵扣未超，第二列计价独立假定合格，不另计书面报告，第三列为报告认证人身份
theorem education :
  let f := fun (date retail rate credit : Nat) (educator director cfo : Bool) =>
    (decide (20260301 ≤ date) && educator,min retail rate - credit,director || cfo)
  f 20260301 180 200 30 true false true = (true,150,true) ∧
  f 20260720 200 175 20 true false false = (true,155,false) ∧
  f 20260720 200 175 20 false true false = (false,155,true) := by decide

def bothDirections (a : Nat) : Prop := a ≠ 1 ∧ a ≠ 2
def faq (a b : Nat) : Prop :=
  channel a = true ∧ channel b = true ∧ (bothDirections a ∨ bothDirections b)

--@ 53 | 旧读若同用例见证则全域恰等新门。任意候选集内，分项与同项两种读法必过者的交集恰为新版，可能通过的并集恰为分项门 | 只合并这两种解释，无概率权重。限两个非空、共同适格的既定用例，非法输入两门都拒绝，不推同一话题或行政结论
theorem interpretation (a b : Nat) (eligible : Prop) :
    (faq a b ↔ joint a b = true) ∧
    ((eligible ∧ faq a b ∧ separate a b = true) ↔ eligible ∧ joint a b = true) ∧
    ((eligible ∧ (faq a b ∨ separate a b = true)) ↔ eligible ∧ separate a b = true) := by
  have old : faq a b ↔ joint a b = true := by
    simp [faq,bothDirections,joint,channel]
    omega
  have subsumed : joint a b = true → separate a b = true := by
    simp [joint,separate,channel]
    omega
  grind

--@ 269 270 271 273 | 排除工伤、满足服务日且属CANS目标年龄时，同报价两列计价差为正恰须报价超过低表价 | 比较门仅限未满21岁MassHealth共同人群，目标年龄按定义中用途取，不是独立禁付规则。年龄超出或日期不适用转核其他条
theorem assessmentDomain (date age price : Nat) (industrial : Bool) :
    let pair := date ≥ 20250425 ∧ age < 21 ∧ industrial = false
    ((pair ∧ min price 14348 < min price 15848) ↔
      industrial = false ∧ 20250425 ≤ date ∧ age ≤ 20 ∧ 14348 < price) := by dsimp; grind

--@ 295 296 298 299 | 透析费表起点后，政府买方另购居家用品转322，另购相关化验政府或工伤买方均转320。后者身份本身不触发前者转引 | 仅按337.04和.05的明示转引，政府含采购服务的政治分区。工伤买方设非政府。非转引不推不能另购
theorem listedCross :
  let f := fun (date : Nat) (government industrial supplies lab : Bool) =>
    let current := decide (20260717 ≤ date)
    (current && government && supplies,current && (government || industrial) && lab)
  f 20260717 false true true true = (false,true) ∧
  f 20260717 true false true false = (true,false) ∧
  f 20260716 true false true true = (false,false) ∧ f 20260718 true false true true = (true,true) := by decide

--@ 300 302 | 透析结算中准许药费原则已含，明列类别分付并不改变州政府和工伤买方均不得参与年度联邦坏账结算 | 仅费项分类，特殊类别指337.06明引337.03(3)，支付条件另足。坏账限CMS与提供者在财年末协商的结算，末列为是否违反参与禁令
theorem settlement :
  let f := fun (exceptional governmental industrial joins : Bool) =>
    (!exceptional,exceptional,(governmental || industrial) && joins)
  f true true false true = (false,true,true) ∧ f false false true true = (true,false,true) ∧
  f true false true false = (false,true,false) := by decide

--@ 304 305 306 | 康复收费适用期内，普通提供者到学校或家中属于外访，费率为诊所的115%，康复中心及言语听力中心不加成。工伤另转 | 普通价不限制，服务获准，排特别合同，学校与家庭以外只设在办公室。输入诊所费百单位，首列为本表是否适用，第二列仅示该表计算
theorem outsideFee :
  let f := fun (date : Nat) (worker school home center speech : Bool) =>
    (decide (20250606 ≤ date) && !worker,if (school || home) && !center && !speech then 115 else 100)
  f 20250606 false true false false false = (true,115) ∧
  f 20250606 false false true false true = (true,100) ∧
  f 20250606 true false true false false = (false,115) ∧
  f 20250605 false true false true false = (false,100) := by decide

--@ 342 344 384 386 | 连续技术护理不沿用一般居家表。两路径均取各自表价与公众价之低，2026年10月9日新版连续护理日期门不能移给一般服务 | 假设适格、获准、无其他抵扣；费表值为同单位示意输入。零仅表示相应版本起点未到。排合同特项，无护理建议
theorem homeDates :
  let f := fun (date usual home continuous : Nat) (special : Bool) =>
    if special then (if 20261009 ≤ date then min usual continuous else 0)
    else if 20230701 ≤ date then min usual home else 0
  f 20261008 72 70 80 false = 70 ∧ f 20261008 72 70 80 true = 0 ∧
  f 20261009 72 70 80 true = 72 ∧ f 20261009 65 70 80 false = f 20261009 65 70 80 true := by decide

--@ 343 346 388 | 认证居家机构的直接照护人员陪护安保费用可申请向前调价，连续护理机构另有申请路径；合理必要成本按同期服务单位而非人数均摊 | 已确认安保对应可报销到户服务、最近申报复核完成。仅测试两类主体的各表资格和给定正整除算例，不推自动获准
theorem prospective :
  let f := fun (home csn future valid : Bool) (cost units persons : Nat) =>
    (home && future && valid,(home || csn) && future && valid,cost / units,cost / persons)
  f true false true true 600 300 120 = (true,true,2,5) ∧
  f false true true true 800 400 200 = (false,true,2,4) ∧
  f true true false true 600 300 120 = (false,false,2,5) := by decide

--@ 364 365 | 独立生育中心须另获公共卫生许可且不依医院许可运营。新表仅限设施部分，扣其他支付，另计专业费排出 | 限2026年2月13日起一般政府购买、低风险且条件另足，独立人员记录已给。零仅为本表不计，未推其他权源。金额示例
theorem component :
  let f := fun (date : Nat) (licensed hospital professional : Bool) (gross other : Nat) =>
    if 20260213 ≤ date ∧ licensed = true ∧ hospital = false ∧ professional = false then gross - other else 0
  f 20260213 true false false 700 240 = 460 ∧
  f 20260213 true true false 700 200 = 0 ∧ f 20260213 true false true 700 200 = 0 ∧
  f 20260212 true false false 700 200 = 0 := by decide

--@ 534 535 536 | 护理机构第二组有三种独立入口，非营利三万九千床日和87%利用率不可合并。新机构待定及豁免未修时保原组，季度仅计非Medicare日，二组日费为三成 | 原组为一组，special代表非营利持续照护社区或非营利住宅设施。年度床日和利用率均是Medicaid，季度days是非Medicare日。示意日费十单位，不计临时重定
theorem bedFee :
  let f := fun (special nonprofit pending blocked : Bool) (annual usage days : Nat) =>
    let criteria := special || (nonprofit && decide (39000 ≤ annual)) || decide (87 ≤ usage)
    let second := criteria && !pending && !blocked
    (criteria,second,days * if second then 3 else 10)
  f false true false false 39000 85 30 = (true,true,90) ∧
  f false false false false 38000 87 30 = (true,true,90) ∧
  f false false false false 39000 86 30 = (false,false,300) ∧
  f true true true false 1000 25 20 = (true,false,200) ∧
  f false true false true 40000 87 20 = (true,false,200) := by decide

def hospitalBasis (beds ip op : Nat) : Nat :=
  if beds < 355 then 1645 * ip + 910 * op else 810 * ip + 1620 * op

--@ 540 541 542 | 第二类安全网急性医院跨三百五十五床分组，两类收入费率方向相反。总额不变当且仅当住院基数乘167等于门诊基数乘142 | 固定医院财年2026表，假设执照及多数指定病床条件符合、豁免识别日2022年10月1日。CHIA的2022配员床数反事实，仅非新院2019非公共收入基数，输出万分之一金额，未舍入
theorem hospitalBalance (ip op : Nat) :
    (hospitalBasis 354 ip op = hospitalBasis 355 ip op ↔ 167 * ip = 142 * op) ∧
    (hospitalBasis 354 ip op < hospitalBasis 355 ip op ↔ 167 * ip < 142 * op) ∧
    hospitalBasis 354 142 167 = hospitalBasis 355 142 167 ∧
    hospitalBasis 354 100 100 > hospitalBasis 355 100 100 := by
  simp [hospitalBasis]
  omega

--@ 547 548 549 552 | 2025评估年度州内Medicaid服务排双重参保和65岁起，全年已付恰二十亿仍属二组8%，超则三组0.5%。前月旧附费未消灭，2026不得直接沿用该表 | 仅州内组织、州内参保及合格州内支付，其他排除均无。基数为指定月合格实付，全年分组量独立给定。输出为旧附费留存门及2025按万分之一单位计算额，表外留空
theorem annualBand :
  let f := fun (year age annual paid : Nat) (dual : Bool) =>
    (decide (year < 2025),if year = 2025 ∧ age < 65 ∧ dual = false then
      some (paid * if annual ≤ 2000000000 then 800 else 50) else none)
  f 2024 62 1600000000 200 false = (true,none) ∧
  f 2025 64 2000000000 200 false = (false,some 160000) ∧
  f 2025 64 2000000001 200 false = (false,some 10000) ∧
  f 2025 65 2000000000 200 false = (false,none) ∧
  f 2025 63 2000000000 200 true = (false,none) ∧ f 2026 60 2000000000 200 false = (false,none) := by decide

abbrev nearStay (critical : Bool) (hours : Nat) : Prop := hours ≤ if critical then 24 else 72

--@ 567 570 | 小额门诊乘系数计额与入院附近不付条件可重叠。先排除再计额与小额先行相异恰为本版适用、正数不超二十美元且处于相应窗口 | 服务日2025年10月1日起，普通或关键可及性医院。入院前小时数按含端点，正系数，输出为未乘系数美分基数，非可执行索赔；大额统一转核
theorem stayOverlap (date cents hours : Nat) (critical : Bool) :
    let small := date ≥ 20251001 ∧ cents ≤ 2000
    let blocked := nearStay critical hours
    let first := if small then cents else 0
    let second := if small ∧ ¬blocked then cents else 0
    (first ≠ second ↔ date ≥ 20251001 ∧ 0 < cents ∧ cents ≤ 2000 ∧
      ((critical = true ∧ hours ≤ 24) ∨ (critical = false ∧ hours ≤ 72))) := by
  cases critical <;> simp [nearStay] <;> split <;> split <;> omega

--@ 570 | 同为二十美元且距入院四十八小时，普通院与关键可及性医院落入相反不付窗口；该金额不进入门诊均费样本，不等于绝对不得给付 | 仅按小额与时间筛选；其他纳入条件已足。均费样本按来源年度，不推实际系数
theorem averageSample :
  let f := fun (critical : Bool) (cents lag : Nat) =>
    let excluded := decide (lag ≤ if critical then 24 else 72)
    (decide (2000 < cents) && !excluded,decide (cents ≤ 2000) && !excluded,excluded)
  f false 2000 48 = (false,false,true) ∧ f true 2000 48 = (false,true,false) ∧
  f false 2001 73 = (true,false,false) ∧ f true 2001 23 = (false,false,true) := by decide

--@ 571 572 | 社区中心按日单次规则有两项独立例外，同日行为健康与普通门诊组合、同日新伤病需再诊。即使次数通过，报告任一卷不符仍可暂拒 | 固定两次均在PPS内的同人同日服务。后列限欠报未补正且已通知，不由可拒推必拒或给付金额
theorem secondVisit :
  let f := fun (pair incident filedOne filedTwo notified : Bool) =>
    (pair || incident,(!filedOne || !filedTwo) && notified)
  f true false false true true = (true,true) ∧ f false true true true true = (true,false) ∧
  f false false true true true = (false,false) ∧ f false true true false false = (true,false) := by decide

--@ 569 | 资金留存上限与支付短缺调整分离，年度资金十分之一上限按整数额取整，恰够十单位才容许保留一个单位 | 只取明确2026财年起(3)(a)权限，非逐院留存或必留。最小单位按给定输入，不规定实务舍入
theorem fundReserve (fund reserved : Nat) :
    (10 * reserved ≤ fund ↔ reserved ≤ fund / 10) ∧
    ((∃ n : Nat, 0 < n ∧ 10 * n ≤ fund) ↔ 10 ≤ fund) := by
  refine ⟨by omega,⟨?_,?_⟩⟩
  · rintro ⟨n,h,j⟩; omega
  · exact fun h => ⟨1,by omega⟩

--@ 583 584 585 | 目标价值拟定两道三十日门各算，公布最终价值一百八十日内转介，事后补签直接排除转介 | 限已认定高价、失败书面通知注明资格、报价完整且合理机会已给。其他程序已足，三时钟分别为通知至启动、陈述机会至定稿、最终公布至转介。notice含给厂商副本，仅权限门槛
theorem referenceWindow :
  let f := fun (first second since : Nat) (signed later notice : Bool) =>
    let gate := !signed && decide (30 ≤ first ∧ 30 ≤ second)
    (gate,gate && !later && notice && decide (since ≤ 180))
  f 30 30 180 false false true = (true,true) ∧ f 30 30 181 false false true = (true,false) ∧
  f 29 31 12 false false true = (false,false) ∧ f 31 29 10 false false true = (false,false) ∧
  f 30 30 1 false true true = (true,false) ∧ f 30 30 100 false false false = (true,false) := by decide

--@ 585 586 | 转介可向委员会提供有关定价的非公开资料，共享不自动变成公开记录，明示保密标注另判 | 仅厂商在直接谈判中提交的非公开资料。第二列为非公开保护，第三列为标注触发的保密处理。首列只核依转介特款共享
theorem pricingRecords :
  let f := fun (referred relevant marked : Bool) => (referred && relevant,true,marked)
  f true true false = (true,true,false) ∧ f true true true = (true,true,true) ∧
  f false true false = (false,true,false) := by decide

--@ 584 587 | 已公布目标价值不填补个案必要性、付款资格或价格决定，自动把目标值当作给付价与保留原决定的差异有确界 | 有效目标价值，输入分别为按其他权源独立认定的必要性、给付资格和已定费率。只比较价格替换，不推实际付款
theorem noRateSubstitution (necessary eligible : Bool) (target rate : Nat) :
    let actual := (necessary,eligible,rate)
    let replacePrice := (necessary,eligible,target)
    (actual ≠ replacePrice ↔ rate ≠ target) ∧
    actual.1 = necessary ∧ actual.2.1 = eligible := by simp

--@ 540 541 | 急性医院严格多数门与配员三百五十五门不能混用，恰半数即使达到配员分界也不进入该急性医院分支 | 同属豁免第二类安全网医院样例，许可依c.111 §51。total为全部病床，selected为指定四类合计，staff按2022报数独立输入，0代表两分组均不入
theorem acuteSplit :
  let f := fun (licensed : Bool) (selected total staff : Nat) =>
    if licensed ∧ total < 2*selected then (if staff < 355 then 4 else 3) else 0
  f true 200 400 355 = 0 ∧ f true 201 400 355 = 3 ∧
  f true 201 400 354 = 4 ∧ f false 201 400 354 = 0 := by decide

def clubRate (date prior cap : Nat) (adult publicBuyer island : Bool) : Option Nat :=
  if adult && publicBuyer && decide (date ≥ 20260101) then
    some (min cap (if island then 10314 else if prior ≤ 29 then 8216 else if prior ≤ 70 then 7898 else 5889))
  else none

--@ 426 427 428 | 成年政府购买会所服务，前财年指定日均人数跨两阶使日表下降，较低报价可掩盖降阶，岛县分支不随人数跳变 | 服务日，整数日均，适格且另有授权，报价与他付可接受额的较低者以分计，不含其他来源实付抵扣。岛县专档优先为解释输入
theorem clubBreaks (cap : Nat) :
    (clubRate 20260101 70 cap true true false = clubRate 20260101 71 cap true true false ↔ cap ≤ 5889) ∧
    clubRate 20260101 29 12000 true true false = some 8216 ∧
    clubRate 20260101 30 12000 true true false = some 7898 ∧
    clubRate 20260101 71 12000 true true true = some 10314 ∧
    clubRate 20251231 29 12000 true true false = none ∧
    clubRate 20260101 29 12000 false true false = none := by
  refine ⟨?_,by decide⟩
  simp only [clubRate, Bool.and_self, Bool.true_and, decide_eq_true_eq, ge_iff_le]
  split <;> simp <;> omega

--@ 429 | 会所补件逾期未交且已事先预告，酌罚百分之十五的上界对不可整除的分金额必须向下取整 | 书面索要额外资料，第22日未交，政府购买方支付为分整数，无其他违约。仅核上限，非必罚
theorem clubReporting (paid penalty : Nat) :
    (100 * penalty ≤ 15 * paid ↔ penalty ≤ (3 * paid)/20) ∧
    (let gate := fun (elapsed : Nat) (notified : Bool) => elapsed > 21 ∧ notified = true
     ¬gate 21 true ∧ ¬gate 22 false ∧ gate 22 true ∧ ¬(100*16 ≤ 15*101)) := by
  exact ⟨by omega, by decide⟩

def slide (quarter h : Nat) : Nat :=
  if 358 ≤ h then 0 else if 348 ≤ h then 50 else if 338 ≤ h then 100
  else if 328 ≤ h then 150 else if 20261001 ≤ quarter ∧ h ≤ 300 then 800 else 300

--@ 85 | 护理人员每患者日平均工时已取百分位，两个季度表的降幅差仅在3.00及以下为五百基点。任意候选集所有结果相同恰无该段 | 仅2025年10月及2026年10月起季度两表，后表按2026年12月18日重报文本。比较同一归一工时输入的基点，不推旧表已有相同舍入
theorem staffingRevision (h : Nat) (P : Nat → Prop) :
    slide 20261001 h = slide 20251001 h + (if h ≤ 300 then 500 else 0) ∧
    ((∀ a, P a → slide 20251001 a = slide 20261001 a) ↔ ∀ a, P a → 301 ≤ a) := by
  constructor
  · unfold slide; grind
  · constructor
    · intro eqs a use
      have e := eqs a use
      unfold slide at e
      grind
    · intro hP a use
      have e := hP a use
      simp [slide,show ¬a ≤ 300 by omega]

--@ 85 | 恰3.005平局两侧指向不同档，原商在3.004与3.006时最近百分位则已区分 | 分子为季度护理有效总小时，分母一千患者日。平局按进一或舍去两种演示，未当成法定舍入方向
theorem halfTie :
    let low := fun (hours : Nat) => slide 20261001 ((100 * hours + 499)/1000)
    let high := fun (hours : Nat) => slide 20261001 ((100 * hours + 500)/1000)
    low 3004 = 800 ∧ high 3004 = 800 ∧ low 3005 = 800 ∧ high 3005 = 300 ∧
    low 3006 = 300 ∧ high 3006 = 300 := by decide

def dcc (revised : Bool) (days pct a b c d : Nat) : Nat :=
  if days < 5000 ∨ (revised = true ∧ 400 ≤ a ∧ 400 ≤ b ∧ 400 ≤ c ∧ 400 ≤ d)
  then 0 else min 500 (50 * (75 - pct))

--@ 84 85 | 对同一2026费率年，新增高工时豁免改变DCC降额恰为至少五千日、费用商不足75且四季每季达4.00。单季3.99即使年均达4.00也未必豁免 | 比较旧版针对2026年10月的预定条款与重报版。2025年MA Medicaid日数、整数费用百分比、按206.13(3)统一取整的四季百分位工时。按时如实报、每档护理及运营标准基点、无额外豁免
theorem dccChange (days pct a b c d : Nat) :
    (dcc false days pct a b c d ≠ dcc true days pct a b c d ↔
      5000 ≤ days ∧ pct < 75 ∧ 400 ≤ a ∧ 400 ≤ b ∧ 400 ≤ c ∧ 400 ≤ d) ∧
    dcc true 5000 74 399 401 400 400 = 50 ∧ dcc true 4999 74 399 401 400 400 = 0 ∧
    dcc true 5000 74 400 400 400 400 = 0 ∧ dcc false 5000 60 400 400 400 400 = 500 := by
  refine ⟨?_,by decide⟩
  simp [dcc]
  split <;> split <;> omega

def cut (r : Bool) (a b c d : Nat) := decide (0 < dcc r 5000 74 a b c d)

--@ 84 85 | 仍被下调的四季工时历史，旧预定表十六种变成十五种，删去四个4.00。任取三个季度的投影却始终全满 | 5000日、74%、每季独立限3.99或4.00。投影是给定有降额结果后可相容的输入历史，不是降额概率或一季的法律结果。每季可用2000患者日对应7980或8000小时
theorem threeQuarterView :
    let vals := [399,400]
    let histories := vals.flatMap fun a => vals.flatMap fun b => vals.flatMap fun c =>
      vals.map fun d => (a,b,c,d)
    (histories.filter fun (a,b,c,d) => cut false a b c d).length = 16 ∧
    (histories.filter fun (a,b,c,d) => cut true a b c d).length = 15 ∧
    (histories.filter fun (a,b,c,d) => cut false a b c d && !cut true a b c d) =
      [(400,400,400,400)] ∧
    [true,false].all (fun r => vals.all fun a => vals.all fun b => vals.all fun c =>
      vals.any fun d => cut r d a b c && cut r a d b c && cut r a b d c && cut r a b c d) = true := by decide

--@ 64 73 74 | 有标准费率的护理院住宿单元转入护理章，部分州补贴仍要排除部分Medicare及Medicaid办公室直接合约。无既定费率从住宿费用章看 | 两章共同适用日，合格住民，非工业事故。第二列仅204.01指向206且206自身范围也满足，未裁定没有既定率时206一般句是否并行适用。第三列仅204指向已有率的章
theorem facilityRoute :
    let f := fun (established publicFunding medicare direct : Bool) =>
      (publicFunding && !established,established && publicFunding && !medicare && !direct,
        established)
    f true true false false = (false,true,true) ∧ f true true false true = (false,false,true) ∧
    f true true true false = (false,false,true) ∧ f false true false false = (true,false,false) := by decide

--@ 65 68 77 | 住宿与护理资本日费共有九成利用率下限，给定一万可用床日，从八千至九千日的变化不影响分母系数，超过才改变 | 使用日数与最大可用床日之比。仅比较比例部分，同一利用率输入。床数独立，旧住宿及护理用建成容量，2027住宿更新为平均许可容量。非新增、无特别补调
theorem fixedDenominator (days : Nat) :
    let used := fun d => max 9000 d
    (used days = used 8000 ↔ days ≤ 9000) ∧
    used 9001 > used 9000 ∧ 100 * used 8000 ≠ 95 * used 8000 := by
  dsimp; omega

--@ 66 71 | 在前期无扣减且本期费用商合格时，2027年住宿章先取高再限涨恰回到上期基准，候选价高低及105美元底线均不改变该步。旧版同一基准则多89分 | 按固定库2025年12月版零降幅与89分限涨、对照重报2027年1月新版(1)(c)(d)文本。当前及时且至少80%、无其他调价，基准相同作反事实，均不低于105美元。未推实际连续年度涨幅
theorem noGrowth (base proposed pct : Nat) (minimum : 10500 ≤ base) (meets : 80 ≤ pct) :
    let high := max proposed (max base 10500)
    let latest := if high > base then base else high
    let prior := min (high + (if 80 ≤ pct then 89 else 0)) (base+89)
    latest = base ∧ prior = base+89 ∧ latest < prior ∧
    (latest - base) * 29677 = 0 := by
  dsimp
  split <;> omega

--@ 69 80 | 同一提前量申请报表延期，住宿费表与护理费表均有三十日时长上限却有不同提前量，精确分歧在提前十五至二十九日 | 适格提供方亲办、证明特殊情形不能按期交，申请正日数，未变更截止日。只核可批条件
theorem filingExtension (lead length : Nat) (direct exceptional : Bool) (pos : 0 < length) :
    let rc := direct ∧ exceptional ∧ 15 ≤ lead ∧ 1 ≤ length ∧ length ≤ 30
    let nf := direct ∧ exceptional ∧ 30 ≤ lead ∧ length ≤ 30
    (nf → rc) ∧ ((rc ∧ ¬nf) ↔
      direct ∧ exceptional ∧ length ≤ 30 ∧ 15 ≤ lead ∧ lead < 30) := by
  dsimp; grind

--@ 70 81 | 两类费率申诉都从报送州务卿算，迟收通知不会按该句重启时钟。护理费申诉待决仍可改价、索补 | 相应受不利影响提供者向DALA提出，经过自然日，不涉及假日顺延等外部规则。后两列只表达206章特许
theorem rateAppeal :
    let f := fun (receipt lag : Nat) (nursing pending : Bool) =>
      (decide (receipt + lag ≤ 30),decide (lag ≤ 30),nursing && pending,nursing && pending)
    f 6 25 false false = (false,true,false,false) ∧ f 6 25 true false = (false,true,false,false) ∧
    f 6 24 true true = (true,true,true,true) := by decide

--@ 78 | 市镇所有且运营的护理机构认证公共支出申请，自提交成本报表至申请、申请至机关决定分别六十日，合计一百二十日不够判断 | 申请自愿，决定含准、驳、修。时钟以实际提交计，不以Medicare批准起算，不推联邦配款
theorem municipality (request answer : Nat) (owned operated : Bool) :
    let proper := owned ∧ operated ∧ request ≤ 60 ∧ answer ≤ 60
    let combined := owned ∧ operated ∧ request + answer ≤ 120
    (proper → combined) ∧
    ((combined ∧ ¬proper) ↔ combined ∧ (60 < request ∨ 60 < answer)) ∧
    (request + answer = 120 → (proper ↔ owned ∧ operated ∧ request = 60)) := by
  dsimp; grind

--@ 79 | 灾后十五日内决定能否三十日内返回，认定不能重开须协助转出。可续付原机构止于第三十日或实际转出，以先到者为限 | 仅临时疏散、接收机构合同与通报留痕均足，假设可重开或已依不能重开结论办完出院。无其他额外给付，按日观察出院后状态
theorem disaster :
    let f := fun (determined today : Nat) (canReturn discharged : Bool) =>
      (decide (determined ≤ 15),!canReturn,
       decide (determined ≤ 15 ∧ today ≤ 30) && !discharged && canReturn,false)
    f 15 30 true false = (true,false,true,false) ∧ f 15 31 true false = (true,false,false,false) ∧
    f 14 15 false true = (true,true,false,false) ∧ f 15 24 true true = (true,false,false,false) ∧
    f 16 24 true false = (false,false,false,false) := by decide

--@ 82 | 家中直接临时转入并三十日内返家，二十二岁生日门从日增250切至130，超期或非入院时主要支付方则两档均失 | 2022年10月1日起，共同有效版服务日，住期间无生日。医疗资格另足，无冲突加项，天数按入院日期差
theorem homeReturn :
    let f := fun (age days : Nat) (primary direct home : Bool) =>
      if primary ∧ direct ∧ home ∧ days ≤ 30 then if age < 22 then 250 else 130 else 0
    f 21 30 true true true = 250 ∧ f 22 30 true true true = 130 ∧
    f 21 31 true true true = 0 ∧ f 21 10 false true true = 0 ∧
    f 22 1 true false true = 0 ∧ f 21 10 true true false = 0 := by decide

--@ 83 87 | 获批特定康复日额486，额外150要求成本严格高出平均一倍且另批，不能再领同日复杂照护加项。后项独立受两日期较迟者和600上限约束 | 固定符合专业机构与入住条件，同人同日，已过生效点且证据齐，输入康复日额实领与其他单项审批。超额为EOHHS认可的正数，日期为入院、批复、计价日。approved依分支分别指150增额或复杂照护批准，审批日期同理。主项已适用且排同日其他禁止项，仅算指定两项
theorem paymentsInteraction :
    let f := fun (special approved : Bool) (cost avg excess entry approvedDay today : Nat) =>
      let base := if special then 486 else 0
      let supplement := if special ∧ approved ∧ 2*avg < cost ∧ approvedDay ≤ today then 150 else 0
      let other := if ¬special ∧ approved ∧ max entry approvedDay ≤ today then min 600 excess else 0
      (base+supplement,other)
    f true true 200 100 710 10 12 13 = (486,0) ∧ f true true 201 100 710 10 12 13 = (636,0) ∧
    f false true 201 100 710 10 14 13 = (0,0) ∧ f false true 201 100 710 14 10 13 = (0,0) ∧
    f false true 201 100 710 10 14 14 = (0,600) ∧ f false true 201 100 510 14 10 14 = (0,510) := by decide

--@ 76 | 儿科护理加率以拟定加权值为分母弥合差额。拟定100与原额115时加15%，拟定115则不触发 | 固定各自版的加权既算，正数，样例恰整基点，非儿科规则不推，故未混入历史高Medicaid比例
theorem pediatricGap :
    let f := fun (reference revised : Nat) =>
      if revised < reference then some ((reference - revised)*10000 / revised) else none
    f 115 100 = some 1500 ∧ f 115 115 = none ∧ f 115 125 = none ∧
    f 125 100 = some 2500 ∧ f 125 80 = some 5625 := by decide

--@ 471 481 527 | 青年父母、青年支持及儿童服务费表起始日递进，三种适格服务同日采购时，任意时间段不可能出现青年父母表已适用而另两项日期未过 | 已核三项各自服务类别，限三版服务日期门与各自独立授权，未到日起只能说该版未适用，不推无其他旧表
theorem childStart (date : Nat) :
    let f := fun (day : Nat) (parents youth children : Bool) =>
      (parents && decide (20260701 ≤ day), youth && decide (20250701 ≤ day), children && decide (20250101 ≤ day))
    (f date true true true = (false,true,true) ↔ 20250701 ≤ date ∧ date < 20260701) ∧
    ((f date true true true).1 = true → (f date true true true).2 = (true,true)) := by
  simp; omega

--@ 474 484 530 | 青年与家庭项目分属独立购买方，未交资料时各自罚额受15%和事先通知限制，三笔上限合计不能代替逐笔审查 | 425、427、451分别支付100、200、300单位，各有逾期未提交的独立义务。零表示该笔不罚。未建模并罚或恢复扣款，仅各自权限
theorem noPenaltyPooling :
    let f := fun (a b c : Nat) (p q r : Bool) =>
      let permit := fun (v cap : Nat) (warn : Bool) => v = 0 ∨ (warn = true ∧ 100*v ≤ 15*cap)
      (decide (permit a 100 p ∧ permit b 200 q ∧ permit c 300 r),decide (100*(a+b+c) ≤ 15*600))
    f 15 30 45 true true true = (true,true) ∧ f 16 29 45 true true true = (false,true) ∧
    f 15 30 45 true false true = (false,true) ∧ f 15 0 45 true false true = (true,true) := by decide

--@ 446 449 466 469 | 成人长期住宿和发展支持均按七月服务日启动新费表，两项共用认证人时财务主管与执行主任皆可，成本资料须覆盖受共同控制主体 | 两项均属政府购买，2026年7月起，只示同一提供者共用认证人，假设资料真实并经法定具结。分别有受控关联方且已索要其成本资料，非关联主体除外
theorem relatedRecords :
    let f := fun (day : Nat) (chief finance longRelated supportRelated : Bool) =>
      let cert := decide (20260701 ≤ day) && (chief || finance)
      (cert && longRelated,cert && supportRelated)
    f 20260701 false true true false = (true,false) ∧ f 20260701 true false false true = (false,true) ∧
    f 20260701 false false true true = (false,false) ∧ f 20260630 true true true true = (false,false) ∧
    f 20260701 true false true true = (true,true) := by decide

--@ 501 504 506 509 | 喘息服务和牵头机构两份补件若共用一天递交，能同时达标恰在两书面要求相距不超过二十一日，一方期限不能自动顺延 | 2025年7月1日起的两笔独立政府采购，均已触发EOHHS书面请求。第一请求为零，允许请求当日交，不接受提前交作答，未核签署和年度报告
theorem joinedDeadline (date apart : Nat) :
    ((∃ day : Nat, 20250701 ≤ date ∧ day ≤ 21 ∧ apart ≤ day ∧ day ≤ apart + 21) ↔
     20250701 ≤ date ∧ apart ≤ 21) := by
  constructor
  · rintro ⟨day,h⟩; omega
  · intro h; exact ⟨apart,by omega⟩

--@ 534 535 536 | 两组按非Medicare日与三成费率合并计征时，总额相同恰为第二组增十日抵第一组少三日的比例。固定总床日若调组则不再不变 | 机构已依法分组，固定首组日费十单位，同一费率期间、不舍入、未触发重新定价。只测非Medicare床日的计征算术，不推自行调组
theorem weightedDays (i j nextI nextJ : Nat) :
    let billed := fun (a b : Nat) => 10*a + 3*b
    (billed i j = billed (i+3) nextJ ↔ j = nextJ+10) ∧
    (i+j = nextI+nextJ → (billed i j = billed nextI nextJ ↔ i = nextI ∧ j = nextJ)) ∧
    billed i (j+10) = billed (i+3) j := by
  dsimp; omega
end MA.Support68.Support
#print axioms MA.Support68.Support.channelMatrix
#print axioms MA.Support68.Support.useProjection
#print axioms MA.Support68.Support.participant
#print axioms MA.Support68.Support.writtenChoice
#print axioms MA.Support68.Support.declaration
#print axioms MA.Support68.Support.renewal
#print axioms MA.Support68.Support.expiry
#print axioms MA.Support68.Support.communitySchedule
#print axioms MA.Support68.Support.noticeReview
#print axioms MA.Support68.Support.centerFee
#print axioms MA.Support68.Support.dentalIntro
#print axioms MA.Support68.Support.innovations
#print axioms MA.Support68.Support.reportingCeiling
#print axioms MA.Support68.Support.travel
#print axioms MA.Support68.Support.ambulance
#print axioms MA.Support68.Support.rateDifference
#print axioms MA.Support68.Support.preferred
#print axioms MA.Support68.Support.education
#print axioms MA.Support68.Support.interpretation
#print axioms MA.Support68.Support.assessmentDomain
#print axioms MA.Support68.Support.listedCross
#print axioms MA.Support68.Support.settlement
#print axioms MA.Support68.Support.outsideFee
#print axioms MA.Support68.Support.homeDates
#print axioms MA.Support68.Support.prospective
#print axioms MA.Support68.Support.component
#print axioms MA.Support68.Support.bedFee
#print axioms MA.Support68.Support.hospitalBalance
#print axioms MA.Support68.Support.annualBand
#print axioms MA.Support68.Support.stayOverlap
#print axioms MA.Support68.Support.averageSample
#print axioms MA.Support68.Support.secondVisit
#print axioms MA.Support68.Support.fundReserve
#print axioms MA.Support68.Support.referenceWindow
#print axioms MA.Support68.Support.pricingRecords
#print axioms MA.Support68.Support.noRateSubstitution
#print axioms MA.Support68.Support.acuteSplit
#print axioms MA.Support68.Support.clubBreaks
#print axioms MA.Support68.Support.clubReporting
#print axioms MA.Support68.Support.staffingRevision
#print axioms MA.Support68.Support.halfTie
#print axioms MA.Support68.Support.dccChange
#print axioms MA.Support68.Support.threeQuarterView
#print axioms MA.Support68.Support.facilityRoute
#print axioms MA.Support68.Support.fixedDenominator
#print axioms MA.Support68.Support.noGrowth
#print axioms MA.Support68.Support.filingExtension
#print axioms MA.Support68.Support.rateAppeal
#print axioms MA.Support68.Support.municipality
#print axioms MA.Support68.Support.disaster
#print axioms MA.Support68.Support.homeReturn
#print axioms MA.Support68.Support.paymentsInteraction
#print axioms MA.Support68.Support.pediatricGap
#print axioms MA.Support68.Support.childStart
#print axioms MA.Support68.Support.noPenaltyPooling
#print axioms MA.Support68.Support.relatedRecords
#print axioms MA.Support68.Support.joinedDeadline
#print axioms MA.Support68.Support.weightedDays
