import Std
namespace MA.Programs69.Programs
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151A/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151A/Section62A
-- https://www.mass.gov/regulations/225-CMR-1000-energy-management-services-ems-contracts-rfp-process
-- https://www.mass.gov/regulations/225-CMR-1300-doer-co2-budget-trading-program-auction-regulation
-- https://www.mass.gov/regulations/225-CMR-1400-renewable-energy-portfolio-standard-class-i
-- https://www.mass.gov/regulations/225-CMR-1500-renewable-energy-portfolio-standard-class-ii
-- https://www.mass.gov/regulations/225-CMR-1600-alternative-energy-portfolio-standard-aps
-- https://www.mass.gov/regulations/225-CMR-1900-energy-management-services-ems-contracts-requests-for-qualification-process
-- https://www.mass.gov/regulations/225-CMR-2000-solar-massachusetts-renewable-target-smart-program
-- https://www.mass.gov/regulations/225-CMR-2100-clean-peak-energy-portfolio-standard-cps
-- https://www.mass.gov/regulations/225-CMR-2400-municipal-fossil-fuel-free-building-construction-and-renovation-demonstration-project
-- https://www.mass.gov/regulations/225-CMR-2500-participation-in-the-green-communities-program-for-municipalities-served-by-municipal-light-plants
-- https://www.mass.gov/regulations/225-CMR-2600-massachusetts-offers-rebates-for-electric-vehicles-mor-ev-program
-- https://www.mass.gov/regulations/225-CMR-2800-solar-massachusetts-renewable-target-smart-program-30
-- https://www.mass.gov/regulations/225-CMR-2900-small-clean-energy-infrastructure-facility-siting-and-permitting
-- https://www.mass.gov/regulations/301-CMR-1000-densely-developed-areas-0
-- https://www.mass.gov/regulations/301-CMR-1200-areas-of-critical-environmental-concern
-- https://www.mass.gov/regulations/301-CMR-1400-conservation-land-tax-credit
-- https://www.mass.gov/regulations/301-CMR-1600-cranberry-bog-renovation-tax-credit
-- https://www.mass.gov/regulations/301-CMR-2000-coastal-zone-management-program
-- https://www.mass.gov/regulations/301-CMR-2600-coastal-pollutant-remediation-program
-- https://www.mass.gov/regulations/301-CMR-500-land-and-parc-programs
-- https://www.mass.gov/regulations/309-CMR-200-introductory-provisions
-- https://www.mass.gov/regulations/310-CMR-1000-wetlands-protection
-- https://www.mass.gov/regulations/310-CMR-1200-adopting-coastal-wetlands-orders-0
-- https://www.mass.gov/regulations/310-CMR-1300-adopting-inland-wetland-orders-0
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-1600-site-assignment-regulations-for-solid-waste-facilities
-- https://www.mass.gov/regulations/310-CMR-1700-part-i-recycling-industries-reimbursement-credit-grant-program
-- https://www.mass.gov/regulations/310-CMR-1900-solid-waste-management
-- https://www.mass.gov/regulations/310-CMR-2100-federal-safe-drinking-water-act-assessment
-- https://www.mass.gov/regulations/310-CMR-2200-drinking-water
-- https://www.mass.gov/regulations/310-CMR-2700-underground-injection-control-regulations
-- https://www.mass.gov/regulations/310-CMR-300-access-to-and-confidentiality-of-department-records-and-files
-- https://www.mass.gov/regulations/310-CMR-3000-hazardous-waste
-- https://www.mass.gov/regulations/310-CMR-3200-land-application-of-sludge-and-septage-0
-- https://www.mass.gov/regulations/310-CMR-3600-massachusetts-water-resources-management-program-0
-- https://www.mass.gov/regulations/310-CMR-4000-massachusetts-contingency-plan
-- https://www.mass.gov/regulations/310-CMR-4200-certification-and-operation-of-environmental-analysis-laboratories-0
-- https://www.mass.gov/regulations/310-CMR-5000-toxics-use-reduction-0
-- https://www.mass.gov/regulations/310-CMR-600-ambient-air-quality-standards-for-the-commonwealth-of-massachusetts
-- https://www.mass.gov/regulations/310-CMR-700-air-pollution-control-0
-- https://www.mass.gov/regulations/310-CMR-7000-environmental-results-program-certification
-- https://www.mass.gov/regulations/310-CMR-7100-industrial-wastewater-regulations-for-photo-processors-and-printers-0
-- https://www.mass.gov/regulations/310-CMR-7200-industrial-wastewater-standard-for-dry-cleaners-0
-- https://www.mass.gov/regulations/310-CMR-7300-amalgam-wastewater-and-recycling-regulations-for-dental-facilities
-- https://www.mass.gov/regulations/310-CMR-7400-removal-and-recycling-of-mercury-added-components-in-vehicles
-- https://www.mass.gov/regulations/310-CMR-7500-collection-recycling-labeling-and-sales-ban-of-mercury-added-products
-- https://www.mass.gov/regulations/310-CMR-7600-disposal-prohibition-of-mercury-added-products-in-solid-waste
-- https://www.mass.gov/regulations/310-CMR-7800-ban-of-covered-products-containing-certain-flame-retardants-0
-- https://www.mass.gov/regulations/314-CMR-400-massachusetts-surface-water-quality-standards
-- https://www.mass.gov/regulations/330-CMR-1000-prevention-of-the-spread-of-rabies
-- https://www.mass.gov/regulations/330-CMR-1100-swine
-- https://www.mass.gov/regulations/330-CMR-1500-commercial-fertilizer-and-lime
-- https://www.mass.gov/regulations/330-CMR-1600-horses
-- https://www.mass.gov/regulations/330-CMR-1800-land-use
-- https://www.mass.gov/regulations/330-CMR-2700-standards-and-sanitation-requirements-for-grade-a-raw-milk
-- https://www.mass.gov/regulations/330-CMR-3000-animal-rescue-and-shelter-organization-regulations
-- https://www.mass.gov/regulations/330-CMR-3200-hemp-production
-- https://www.mass.gov/regulations/330-CMR-500-poultry
-- https://www.mass.gov/regulations/330-CMR-600-seeds-apples-and-potatoes
-- https://www.mass.gov/regulations/330-CMR-900-plant-quarantines
-- https://www.mass.gov/regulations/345-CMR-100-low-level-radioactive-waste-management-plan
-- https://www.mass.gov/regulations/360-CMR-100-adjudicatory-proceedings
-- https://www.mass.gov/regulations/360-CMR-1000-sewer-use
-- https://www.mass.gov/regulations/360-CMR-1100-continuation-of-contract-water-supply
-- https://www.mass.gov/regulations/360-CMR-1200-leak-detection-regulations
-- https://www.mass.gov/regulations/360-CMR-200-enforcement-and-administrative-penalties
-- https://www.mass.gov/regulations/400-CMR-1000-live-theater-tax-credit
-- https://www.mass.gov/regulations/400-CMR-700-national-guard-hiring-tax-credit
-- https://www.mass.gov/regulations/400-CMR-800-cannabis-social-equity-trust-fund-0
-- https://www.mass.gov/regulations/400-CMR-900-qualified-data-centers
-- https://www.mass.gov/regulations/430-CMR-1000-employer-medical-assistance-contribution
-- https://www.mass.gov/regulations/430-CMR-1100-procedures-for-non-monetary-redeterminations-under-mgl-c-151a-ss-71
-- https://www.mass.gov/regulations/430-CMR-1200-seasonal-employment-under-mgl-c-151a-ssss-1-24
-- https://www.mass.gov/regulations/430-CMR-1300-deferral-of-contributions
-- https://www.mass.gov/regulations/430-CMR-1400-workforce-training-fund
-- https://www.mass.gov/regulations/430-CMR-400-benefit-series
-- https://www.mass.gov/regulations/430-CMR-500-employer-requirement-series
-- https://www.mass.gov/regulations/430-CMR-600-waiver-regulations
-- https://www.mass.gov/regulations/453-CMR-300-employment-of-aliens
-- https://www.mass.gov/regulations/454-CMR-2100-right-to-know-law-mgl-c111f
-- https://www.mass.gov/regulations/454-CMR-2600-apprentice-standards
-- https://www.mass.gov/regulations/454-CMR-2800-the-removal-containment-maintenance-or-encapsulation-of-asbestos
-- https://www.mass.gov/regulations/454-CMR-3000-professional-employer-organization-regulations
-- https://www.mass.gov/regulations/456-CMR-1100-definitions
-- https://www.mass.gov/regulations/456-CMR-2000-construction-of-rules-amendment-and-publication
-- https://www.mass.gov/regulations/456-CMR-2400-administration-of-the-transportation-network-driver-labor-relations-law-mgl-c-150f


--@ 13027 13030 13031 | 知情需立即报告的情形宽于调查后须发书面命令的咬抓事实。只有暴露且无咬抓的报告不能由本条直接推出该命令 | 限适格家养动物。市镇提名及部门批准的检查员已完成调查，事实与报告一致；只核10.05(1)路径，不推总处置
theorem inspectorReview (nominated approved bite scratch exposure : Bool) :
    let official := nominated ∧ approved
    let report := exposure ∨ bite ∨ scratch
    let written := official ∧ (bite ∨ scratch)
    (official ∧ report ∧ ¬ written ↔ official ∧ exposure ∧ ¬ bite ∧ ¬ scratch) ∧
    (written → report) := by grind

--@ 13029 13036 | 兽医向居住地书记员交证副本的三十日和检查员向部门交月记录的月末不是一个截止。若同日起算且该月剩余不足三十日，则有前者及时后者迟延的提交日 | 固定两份分别合格、证书、业主副本与留存齐全。剩余天数不含基准日，忽略假日
theorem certificateMonth (left : Nat) :
    ((∃ elapsed : Nat, elapsed ≤ 30 ∧ left < elapsed) ↔ left < 30) ∧
    (left = 30 → ∀ d : Nat, d ≤ 30 ↔ d ≤ left) := by
  constructor
  · constructor
    · rintro ⟨d,hd⟩
      omega
    · intro h
      exact ⟨30, by omega⟩
  · intro h d
    omega

--@ 13033 13034 13036 | 无主与有主两类隔离成本付款主体互换，不改变地点审批、定期观察及签发与解除记录要求 | 固定同项有效隔离且已解除，未涉及其他费用或死亡记录
theorem ownerSwitch (owner municipal observed approved issued released : Bool) :
    let oversight := observed ∧ approved ∧ issued ∧ released
    let route := (owner ∧ ¬ municipal) ∨ (¬ owner ∧ municipal)
    (route ∧ oversight ↔ municipal ≠ owner ∧ observed ∧ approved ∧ issued ∧ released) ∧
    ((route ∧ ¬ oversight) ↔ municipal ≠ owner ∧ (¬ observed ∨ ¬ approved ∨ ¬ issued ∨ ¬ released)) := by grind

--@ 13038 13041 | 联邦机构控制的例外明指11.04，不能脱离部门授权推定联邦代理检查权限。持证地点的部门定期检查不应因11.04例外一起省去 | 仅比较11.02与11.05(4)至(5)明示路径，不推其他权限。机构控制与代理获授权分立
theorem agentAuthority (control authorized holder : Bool) :
    ((authorized ∨ control) ∧ ¬ authorized ↔ control ∧ ¬ authorized) ∧
    ((holder ∧ ¬ (holder ∧ ¬ control)) ∧ ¬ authorized ↔ holder ∧ control ∧ ¬ authorized) := by grind

--@ 13080 13081 | 骑校拒证复听请求十四日与马匹交易运输拒证十四个工作日可能分离，差异恰在自然日超十四、工作日未超十四的方向 | 当日通知同日收，书面请求符合条件；计算输入为适用日历下已过天数，不主张必须开庭
theorem horseAppeal (calendar business : Nat) (h : business ≤ calendar) :
    (¬ (calendar ≤ 14 ↔ business ≤ 14) ↔ 14 < calendar ∧ business ≤ 14) ∧
    (calendar ≤ 14 → business ≤ 14) := by omega

--@ 13080 13081 13228 | 同日一月核发的骑校、马运与禽运证分别三月底、十月底、十二月底届期。十月届期后到年底前只剩禽运一项 | 用年内月日编码，固定一月一日签发，均无续期、吊销、暂停；比较各截止日终过后
theorem annualTerms (stamp : Nat) :
    ((¬(stamp ≤ 331) ∧ ¬(stamp ≤ 1031) ∧ stamp ≤ 1231) ↔
      1031 < stamp ∧ stamp ≤ 1231) ∧
    (331 < stamp ∧ stamp ≤ 1031 → stamp ≤ 1231) := by omega

--@ 13135 | 乳品监管以最近五次至少三次超标触发暂停，必已达最近四次至少两次的通知线。反向仅在末四次恰二且最早一次未超时失效 | 单一指标、五个不同日的确定结果，按至少理解次数；只看阈值不重复推发函，排除独立触发项
theorem movingThreshold (a b c d e : Bool) :
    let lastFour := b.toNat + c.toNat + d.toNat + e.toNat
    (3 ≤ a.toNat + lastFour → 2 ≤ lastFour) ∧
    (2 ≤ lastFour ∧ ¬ (3 ≤ a.toNat + lastFour) ↔ lastFour = 2 ∧ ¬ a) := by
  cases a <;> simp <;> omega


--@ 13174 | 持输入执照的救援组织，符合地区条件的犬猫主人交付例外限第1款，不能抹去第2款证书要求。证书三十日前下限与签发三十日后失效，按整日瞬时解读仅在第三十日发生差异 | 麻州安置，其他证书要件具备。无中途疾病、无其他失效事由。日期起算和时刻需另查，不宣称实务冲突
theorem rescuePapers (ownerSurrender coveredOrigin : Bool) (age : Nat) :
    let exception := ownerSurrender ∧ coveredOrigin
    ((exception ∧ age ≤ 30 ∧ ¬ (age < 30)) ↔ exception ∧ age = 30) ∧
    (exception ∧ 30 < age → ¬ (age ≤ 30)) := by grind

--@ 13037 13040 13041 | 即时屠宰分支享三项文书豁免需另具运输凭据等要件，超七十二小时须有合格书面延长，USDA主管除外先判断。仅展览分支只免通知 | 假定符合直达定义和其余条件，延长仅指适格理由且获主任书面批准覆盖实际时段。只核行政文书范围
theorem swinePapers (federal exhibit waiver paperwork : Bool) (hours : Nat) :
    let special := ¬ exhibit ∧ paperwork ∧ (hours ≤ 72 ∨ waiver)
    let notice := ¬ federal ∧ ¬ exhibit ∧ ¬ special
    let certificate := ¬ federal ∧ ¬ special
    (certificate ∧ ¬ notice ↔ ¬ federal ∧ exhibit) ∧
    (¬ federal ∧ ¬ exhibit ∧ paperwork ∧ 72 < hours → (¬ certificate ↔ waiver)) := by grind

--@ 13226 13228 | 禽类展览运输许可的例外不消除经常以运输为业者的经营证要求，若无经营证且属经常业务，两者分离 | 只比较已获展览许可运输、一般文书分支和经营许可，不判其他条件
theorem showAndTrade (fair authorized regular licensed papers : Bool) :
    let carriage := papers ∨ fair ∧ authorized
    let trade := regular → licensed
    (carriage ∧ ¬ papers ∧ ¬ trade ↔
      fair ∧ authorized ∧ ¬ papers ∧ regular ∧ ¬ licensed) := by grind

--@ 13227 | 有标价零售蛋广告和散装现场展示分别需等级说明，二者并行时只完成一方会漏掉另一方 | 只核零售标价广告及现场标牌，不替代交付发票和包装义务
theorem eggDisplay (priced bulk advert sign : Bool) :
    ((priced → advert) ∧ (bulk → sign) ↔ ¬ ((priced ∧ ¬ advert) ∨ (bulk ∧ ¬ sign))) ∧
    (priced ∧ bulk ∧ advert → ((priced → advert) ∧ (bulk → sign) ↔ sign)) := by grind

--@ 13232 13233 | 州内分装和州内销售目的共同触发苹果包装标级；马铃薯适用官方等级范围由州内分装、出售等择一即可 | 固定只比较州内分装与州内成交两个状态，成交和原销售目的相符，无另行展示分销。后者只论等级适用，未给其加苹果标志义务
theorem gradingScope (packed sold : Bool) :
    ((packed ∨ sold) ∧ ¬ (packed ∧ sold) ↔ packed ≠ sold) ∧
    (packed ∧ ¬ sold → (packed ∨ sold) ∧ ¬ (packed ∧ sold)) := by grind

--@ 13230 13232 | 苹果受控环境经营者的法人同属人。外州已登记编号但标准低于法定下限时，不满足本地或等同外州任一路的条件恰须另缺州内登记编号 | 仅比较资格入口，州内登记发号另有裁量，非豁免标识或记录
theorem registrationRoutes (individual corporation here external stringent : Bool) :
    ((individual ∨ corporation) ∧ external ∧ ¬ (here ∨ external ∧ stringent) ↔
     (individual ∨ corporation) ∧ external ∧ ¬ here ∧ ¬ stringent) := by grind

--@ 13077 | 一项营养差额超允许值或总指数低于98%即触发不足判定。消费者可寻时分配给州的全额不能代替给消费者的双倍赔付 | 固定正的不足商业价值、金额同单位、消费者身份确定，评估后三个月履行另核
theorem consumerRemedy (value index : Nat) (excess found : Bool) (h : 0 < value) :
    ((excess ∨ index < 98) ∧ ¬ excess ↔ ¬ excess ∧ index ≤ 97) ∧
    ((if found then value * 2 else 0) + (if found then 0 else value * 2) = value * 2) ∧
    ((if found then value * 2 else 0) > 0 ↔ found) := by
  cases found <;> simp <;> grind

--@ 13084 | 未定终止日的公共空地协议，首次可终止日取书面通知满六十日与收获季结束两时点较晚者 | 固定主管部门已通知耕种者。只取公共机关间协议，非短期许可或私人约定
theorem harvestFloor (notice harvest day : Nat) :
    (notice + 60 ≤ day ∧ harvest ≤ day ↔ max (notice + 60) harvest ≤ day) ∧
    (notice + 60 < harvest → ¬ (harvest ≤ notice + 60)) := by omega


--@ 13191 13192 13194 13195 13196 | 麻州持照研究的替代申报方案与替代抽检方案分别成立，满足其一时不能同时免两项；即使同时符合，也不消灭一般三年记录义务 | 两替代输入均含法定批准并实施及相应全部资格条件，记录属持证者须留类别。只检免除范围
theorem researchRecords (inState research licensed reportPlan samplePlan : Bool) (years : Nat) :
    let special := inState ∧ research ∧ licensed
    let reports := special ∧ reportPlan
    let sampling := special ∧ samplePlan
    ((reports ∨ sampling) ∧ ¬ (reports ∧ sampling) ↔ special ∧ reportPlan ≠ samplePlan) ∧
    ((reports ∧ sampling) ∧ ¬ (3 ≤ years) ↔
      special ∧ reportPlan ∧ samplePlan ∧ years ≤ 2) := by
  cases reportPlan <;> cases samplePlan <;> simp <;> grind

--@ 13192 13196 13197 | 供出售的育种生产者须附加保留批号、数量和品种记录，一般记录保留满三年不能自动满足附加要求 | 假定持照且在本州生产，未取32.07(4)关于副本的可疑第5项转引
theorem breederFiles (forSale batch count variety : Bool) (years : Nat) :
    let extra := batch ∧ count ∧ variety
    ((3 ≤ years ∧ ¬ (3 ≤ years ∧ (forSale → extra))) ↔
      3 ≤ years ∧ forSale ∧ (¬ batch ∨ ¬ count ∨ ¬ variety)) := by grind

--@ 13198 13199 | 同一五年窗内三起一般过失，封顶每历年一次时跨三年才到强制撤证计次线。第三次与撤证通知收件日不同时，21日救济和五年禁申不能共用起算点 | 排除联邦允许多记的例外，无其他事件，年序给定非降，裁定和送达符合条件。只核通知后期限，未判停止执行
theorem threeYears (first mid last elapsed lag : Nat) (h : first ≤ mid) (k : mid ≤ last) :
    (first ≠ mid ∧ mid ≠ last ↔ first < mid ∧ mid < last) ∧
    (elapsed ≤ 21 ∧ ¬ (elapsed + lag ≤ 21) ↔ elapsed ≤ 21 ∧ 22 ≤ elapsed + lag) ∧
    (first < mid ∧ mid < last → first + 2 ≤ last) := by omega

--@ 13241 | 拟不发、停用或撤销代理执照和种植者证时，仅理由和听证时间齐全但未挂号或认证邮件仍欠缺本款通知要件 | 固定充分事由且受件适格，另保留听证陈述权及裁量，不宣称形式完备即须撤销
theorem prescribedMail (written reasons scheduled registered certified : Bool) :
    let content := written ∧ reasons ∧ scheduled
    (content ∧ ¬ (content ∧ (registered ∨ certified)) ↔
      written ∧ reasons ∧ scheduled ∧ ¬ registered ∧ ¬ certified) := by grind

--@ 13239 | 黑醋栗果实仅为加工的例外不能涵盖为取种种植而运输；含该目的时不得用同时存在加工目的开脱 | 只建模两项明示用途，对其他目的不判；不讨论任何技术流程
theorem processingOnly (processing planting : Bool) :
    let exception := processing ∧ ¬ planting
    ((processing ∧ ¬ exception) ↔ processing ∧ planting) ∧
    ¬ (planting ∧ exception) := by grind


--@ 9137 9202 | 地方政府两类能源合同，分别仅解除被判无效的规定及整节义务。若后者多含独立他项，套用同一粒度会多留义务 | 两份分别裁判的假设。第10章仅一规定无效、第19章整节无效，两节构造相同，base为各自节外义务数；非推定部分无效即整节无效
theorem brokenUnit (base target sibling : Nat) (positive : 0 < target) :
    ((base + target + sibling - target) - (base + target + sibling - (target + sibling))) = sibling ∧
    (base + target + sibling - target = base + target + sibling - (target + sibling) ↔ sibling = 0) ∧
    base + target + sibling - target < base + target + sibling := by omega

--@ 9138 12432 | 由代理人主持的配额拍卖仍须为能源厅发售，成交早于分配年亦不能提前该批配额首次可用于合规的年份 | 取定义和主持权限，假定其他拍卖条件满足、代理身份真实，未判实际可冲抵数量
theorem auctionRoles (dept agent offered : Bool) (auction vintage year : Nat) (h : auction ≤ year) :
    ((dept ∨ agent) ∧ offered ∧ ¬ dept ↔ agent ∧ offered ∧ ¬ dept) ∧
    ((auction ≤ year ∧ ¬ (vintage ≤ year)) ↔ year < vintage) := by grind

--@ 9153 9159 9166 9172 9179 9185 9215 9221 | 同产品在2025与2026四道供电最低线间，跨年均达标等于逐维取高线，实际组合不等于任一年度。各有单年通行例 | 固定2020年后签订且无豁免，单位基点，I类总、II类废物、APS、CPS四项；按表且无后续调整，不含II类可再生和分项、替代缴款。资源自愿参加不取消售电方义务
theorem crossingStandards (one waste alt peak : Nat) :
    let checks := fun i w a p : Nat => (3000 ≤ i ∧ 350 ≤ w ∧ 650 ≤ a ∧ 400 ≤ p)
    let prev := fun i w a p : Nat => (2700 ≤ i ∧ 370 ≤ w ∧ 625 ≤ a ∧ 550 ≤ p)
    (checks one waste alt peak ∧ prev one waste alt peak ↔
     3000 ≤ one ∧ 370 ≤ waste ∧ 650 ≤ alt ∧ 550 ≤ peak) ∧
    (prev 2700 370 625 550 ∧ ¬ checks 2700 370 625 550) ∧
    (checks 3000 350 650 400 ∧ ¬ prev 3000 350 650 400) := by dsimp; omega

--@ 9172 9221 | 同一主管厅分别管理四标准，不意味着审查公告时钟同步。II类可再生公告须提前两年，CPS审查若2024恰完成一次，首次最长间隔内有四个不同合规年的公告年度 | 固定2025至2028四个公告年，各年以8月31日截止，不主张实际公告时间或四年不得提前审查。其他两项不套该公告义务
theorem separateCalendars (compliance admin : Nat) (h : compliance = admin + 2) :
    (2024 < admin ∧ admin ≤ 2024 + 4 ↔
      compliance = 2027 ∨ compliance = 2028 ∨ compliance = 2029 ∨ compliance = 2030) := by omega

--@ 9165 9178 9191 9227 9221 | 四标准分别遭部分无效时，其他适用均获可分性保障只需各自可独立生效；2050年届满后的清洁峰值最低线不再由此保留 | 给定四个独立裁判和各标准未涉裁判的另项，仅核明文保留保障。2026年起，前三项假定继续有效，无延长峰值最低线的修法
theorem independentPortfolio (one two alt peak : Bool) (year : Nat) :
    let other := one ∧ two ∧ alt
    let cps := peak ∧ year ≤ 2050
    (other ∧ ¬ (other ∧ cps) ↔ one ∧ two ∧ alt ∧ (¬ peak ∨ year > 2050)) := by grind

--@ 9203 9214 9269 9286 | 新旧太阳能激励项目由厅分管。各有一名参与者或未参与者，剩余独立要求对至少一人继续有约束的情况下，合并成一份共同受约束名单恰会错在单侧参加并保留 | 新旧分别假定个别条款无效。以各自另一项要求能独立实施为保留保障；分开两台机组，不预设同机双资格，或旧制仍接受新申请
theorem successorCohorts (oldUnit newUnit independentOld independentNew : Bool) :
    let first := oldUnit ∧ independentOld
    let second := newUnit ∧ independentNew
    ((first ∨ second) ∧ ¬ (first ∧ second) ↔
      (oldUnit ∧ independentOld ∧ (¬ newUnit ∨ ¬ independentNew)) ∨
      (newUnit ∧ independentNew ∧ (¬ oldUnit ∨ ¬ independentOld))) := by grind


--@ 9155 9168 9181 9217 9205 9271 9138 | 六个项目同由厅主管，拍卖另有授权代理主持路径；以六项主管职权必须与拍卖主持者同一为限会漏掉纯代理主持 | 六项分别为I类与II类、APS、CPS、旧新太阳能。各参数为向厅配置该项管理权，不以法条未提及断言禁止日常委托
theorem portfolioMandates (one two aps cps solar successor auctionDOER auctionAgent : Bool) :
    let mandated := one ∧ two ∧ aps ∧ cps ∧ solar ∧ successor
    (mandated ∧ (auctionDOER ∨ auctionAgent) ∧ ¬ (mandated ∧ auctionDOER) ↔
     one ∧ two ∧ aps ∧ cps ∧ solar ∧ successor ∧ auctionAgent ∧ ¬ auctionDOER) := by grind

--@ 9231 9242 9243 | 市镇即使遇示范项目十席上限，单市供区中仍可独立过绿色社区的收费证据门；无市营附加费证据时恰需私营户及付款证明 | 已有十个不同获批市镇且席位条款未受另项无效影响。新申请市镇，供区限一个市镇，厅受理的两套证明各自完整，保留其他准入条件
theorem separateMunicipalRoutes (seated properties investor : Nat) (signed verified : Bool) (h : seated = 10) :
    let eligibility := 0 < properties ∧ (signed ∨ (0 < investor ∧ verified))
    (¬ (seated + 1 ≤ 10) ∧ eligibility ∧ ¬ signed ↔
     0 < properties ∧ 0 < investor ∧ verified ∧ ¬ signed) := by grind

--@ 9245 9247 9248 | MOR-EV申请人和车辆使用人可不同。两人同意期各自达标恰看较短承诺期，车辆跨万磅时仅36至47个月区间改变结论 | 居所证明及其他要求已足，适格分离主体，按整磅和连续整月计。假定不相关条款无效但持有期独立。违规后是否追回由厅裁量
theorem pairedOwners (pounds applicant user : Nat) :
    let owner := fun limit : Nat => limit ≤ applicant ∧ limit ≤ user
    let span := min applicant user
    (owner (if pounds ≤ 10000 then 36 else 48) ↔
      (if pounds ≤ 10000 then 36 else 48) ≤ span) ∧
    (owner 36 ∧ ¬ owner 48 ↔ 36 ≤ span ∧ span ≤ 47) := by dsimp; split <;> omega

--@ 9289 9290 9291 9302 | 主管厅管理统一许可制不等于厅代地方收件。适格申请人选择合并申报时，地方在2026年夏季可自选提前开放，10月强制受理后提前选择不再改变该门的结果 | 七月一日起经过自然日计，92日为十月一日。无关条款失效不影响可独立运作门，未选者仍可单办，不享此制重新审理。非实体批准
theorem summerElection (elapsed : Nat) (elect independent doer : Bool) :
    let intake := fun early : Bool => doer ∧ independent ∧ elect ∧ (early ∨ 92 ≤ elapsed)
    ((intake true ↔ intake false) ↔
      ¬ doer ∨ ¬ independent ∨ ¬ elect ∨ 92 ≤ elapsed) := by grind

--@ 10723 10738 10677 10710 | 两个抵税可分性条款第二句写310，改作301的目标差异恰在原章或字面章且没有另一独立适用保护时。10、12章按同样校正不变 | 单一目标，author为编号，同一有管辖权法院判无效，第一句保留。extra仅指第二句另列的可独立生效适用，不判他章真实效力，不替法规改字
theorem remainderPointer (chapter author : Nat) (workable : Bool) (h : chapter = 10 ∨ chapter = 12 ∨ chapter = 14 ∨ chapter = 16) :
    let literal := if 14 ≤ chapter then 310 else 301
    let extra := chapter = 16 ∧ workable
    ((author = literal ∨ extra ↔ author = 301 ∨ extra) ↔
     chapter = 10 ∨ chapter = 12 ∨ extra ∨ (author ≠ 310 ∧ author ≠ 301)) := by
  dsimp
  split <;> grind

--@ 10739 10743 10909 10916 10932 | 独立湿地标准不随海岸方案一并失效；海岸具体规范与政策有分歧时，在可适用政策且主管依法解冲并指定适用时才改变基准，内陆申请人与发证者责任仍并列 | 固定冲突内二选一、法律允许且政策相关，其他条款无效。海岸和内陆为两件申请，内陆设计施工合规与发证条件充分分别判断
theorem coastPolicy (czm resolved applyCZM policy specific applicant issuer : Bool) :
    let result := if czm ∧ resolved ∧ applyCZM then policy else specific
    ((result ≠ specific) ↔ czm ∧ resolved ∧ applyCZM ∧ policy ≠ specific) ∧
    (¬ czm → ((result ∧ applicant ∧ issuer) ↔ specific ∧ applicant ∧ issuer)) := by
  dsimp
  split <;> grind

--@ 10759 10761 10762 10763 | 海岸污染补助由海岸办公室管理。合格水域市镇首长申报，公有前提同时限制合格道路及船艇设施两支。漏括号恰会放行私人船艇设施 | 固定已识别非点源、财政承诺、办公室要求文件全备，其他条款无效。措施为手册措施或委员会认可替代，非裁定应获款
theorem watershedSite (chief municipal roadway ramp standard accepted : Bool) :
    let file := chief ∧ (standard ∨ accepted)
    let right := file ∧ municipal ∧ (roadway ∨ ramp)
    let wrong := file ∧ ((municipal ∧ roadway) ∨ ramp)
    (wrong ∧ ¬ right ↔ chief ∧ (standard ∨ accepted) ∧ ¬ municipal ∧ ramp) := by grind

--@ 10806 10810 10814 | LAND与PARC均有年度和滚动两轨。地方依请求免费取得指南不以当期开放为前提，土地权属归口则取决于资助种类 | 假定另一规定无效。只计两种受理窗口和取得项目权属载明要求，不推资格，保留公平安置义务
theorem parksAccess (annual rolling requested land conserv recreation : Bool) :
    let proper := if land then conserv else recreation
    (requested ∧ ¬ (annual ∨ rolling) ↔ requested ∧ ¬ annual ∧ ¬ rolling) ∧
    (proper ∧ ¬ (conserv ∧ recreation) ↔
      (land ∧ conserv ∧ ¬ recreation) ∨ (¬ land ∧ recreation ∧ ¬ conserv)) := by
  dsimp
  split <;> grind

--@ 10697 10701 10702 10704 | 环境重点区指定须经听证；即便另项被判无效，按最晚补件日同日起算45日首审、30日公告和60日决定也不能推出固定135日总上限 | 给定决定前的听证、公告合规，公告在首审后，假定余项未判无效。只证明三项钟，不将公告、听证或批准推定为自动
theorem hearingGap (gap : Nat) :
    let review := 45
    let notice := review + gap
    let hearing := notice + 30
    let decision := hearing + 60
    review ≤ 45 ∧ notice + 30 ≤ hearing ∧ decision ≤ hearing + 60 ∧
    (135 < decision ↔ 0 < gap) := by dsimp; omega


--@ 11808 11809 11810 20001 20002 | 同一取水人同一水源的两处原有日均量各自未超线，合计仍可跨强制登记线。两档登记明文在总量恰十万时均不命中 | 历史登记，未下调阈值、无豁免、另一独立条款失效，固定连续三个月92日恒定整加仑，保留其他法定义务。不推今天可新办或无其他义务
theorem joinedSource (first second : Nat) (h : first ≤ 100000) (k : second ≤ 100000)
    (v : 10000 < first + second) :
    let total := first + second
    let mandatory := 100000 < total ∧ 9000000 ≤ 92 * total
    let elective := 10000 < total ∧ total < 100000
    (mandatory ↔ 100000 - first < second) ∧
    (¬ mandatory ∧ ¬ elective ↔ total = 100000) ∧
    (mandatory → second ≠ 0 ∧ first ≠ 0) := by dsimp; omega

--@ 11810 11811 20001 | 已获书面认可的非消耗部分与其他水源调入量不计入该水源原有取水量。把二者计入的误差区间可由剩余容量求出，非消耗量仍须通知 | 取与上题相同92日窗口，已按同一人归集，两个扣除部分互不相交。只审超过基础阈值判断及非消耗量通知，不论续办
theorem excludedAmounts (net nonUse imports : Nat) :
    (100000 < net + nonUse + imports ∧ ¬ (100000 < net) ↔
      net ≤ 100000 ∧ 100000 - net < nonUse + imports) ∧
    (net ≤ 100000 ∧ 0 < nonUse → 0 < nonUse + imports ∧ ¬ (100000 < net)) := by omega

--@ 11226 9172 | 旧设施资格程序要求在1997年12月31日前已有运行，供电合同则含2009年元旦。即使废物电量比例正落在2025、2026两标准之间，也须区分两个日期门 | 既定符合Class II其他认证条件且无变更。整数日期用年月日编码；只算此资格路径和明列的最低线，不推未通过此路径即无其他路径
theorem twoDates (operating contract basis : Nat) :
    let linked := operating < 19971231 ∧ 20090101 ≤ contract
    ((linked ∧ basis ≥ 350 ∧ ¬ (linked ∧ basis ≥ 370)) ↔
      operating ≤ 19971230 ∧ 20090101 ≤ contract ∧ 350 ≤ basis ∧ basis ≤ 369) ∧
    (operating = 19971231 → ¬ linked) := by omega

--@ 11113 | 污水残余物专门制度的选址例外在与固废共同处置时被收回。一般固废监管范围与选址门不同，达到小型设施上限仍可能在一般监管范围 | 固定有固废业务，residual为已满足被引制度的残余物，small为依法评级每小时一吨以下或等于，排除其他例外，分别看选址适用及一般监管目的
theorem assignmentCarveback (residual together small : Bool) :
    let assignment := ¬ (residual ∧ ¬ together) ∧ ¬ small
    ((residual ∧ assignment) ↔ residual ∧ together ∧ ¬ small) ∧
    (together ∧ ¬ assignment ↔ together ∧ small) := by grind

--@ 11137 11147 | 回收业补助有五项承诺目标，材料来源两种可以兼有。无关要求失效不免除其他承诺。只取单一来源会排除同时使用者 | 固定合格经营者，目标中区分原料类型的均按同一材料组合审查，其余目标已满足。仅奖励意向范围，不推领取权
theorem circularFeed (unprocessed feed barrier throughput demand value policy : Bool) :
    let objectives := barrier ∧ throughput ∧ demand ∧ value ∧ policy
    (objectives ∧ (unprocessed ∨ feed) ∧ ¬ (unprocessed ≠ feed) ↔
      unprocessed ∧ feed ∧ barrier ∧ throughput ∧ demand ∧ value ∧ policy) := by grind

--@ 11425 11434 11435 | 一项受列举特征在无豁免时已足够，但不能据无此特征排除列名商品。指定商品拟弃而未实际丢弃也可进入列名路径 | 按一般列名和急性列名两份法定名单参数审查其指定普通商业品，不处理个别样品鉴定。固定无其他豁免、无其他触发
theorem separateListings (character ordinary acute discarded intended : Bool) :
    let subject := character ∨ ((ordinary ∨ acute) ∧ (discarded ∨ intended))
    ((subject ∧ ¬ (character ∨ discarded)) ↔
      ¬ character ∧ (ordinary ∨ acute) ∧ intended ∧ ¬ discarded) := by grind

--@ 11465 11466 | A类一般要求不因特定回收许可豁免而消失。适格小量者月内两批单独均未超200而合计超限的精确区间，未超者仍核绩效 | 同一历月、同一极小量主体；非急性、其他明列条件满足、无其他特别分支。只释许可和绩效要求，非技术处理建议
theorem monthlyClassA (first second : Nat) (standards : Bool) (h : first ≤ 200) (k : second ≤ 200) :
    let pass := first + second ≤ 200 ∧ standards
    (¬ pass ↔ 200 - first < second ∨ ¬ standards) ∧
    (200 < first + second → 0 < first ∧ 0 < second) := by grind

--@ 11472 11434 11435 | 拟构成处置的回收物走B1专项的三项要件，两个列名入口择一即可，未曾使用和通常土地用途必须同时成立 | 只定专项入口，未入者仍保留30.201、211和231(1)及章内其他适用要求，进入者另验许可路径
theorem firstClass (one two unused usual : Bool) :
    let eligible := (one ∨ two) ∧ unused ∧ usual
    (eligible ∧ ¬ (one ∧ two) ↔
      (one ≠ two) ∧ unused ∧ usual) ∧ (¬ usual → ¬ eligible) := by grind

--@ 11475 11484 11500 11509 | B2、B3、B4、C四案分别核本类有效授权或其他完整规范路径。单设通用两支时，四案中唯B4可能因专门例外被错拒 | 固定四种依法须核证的活动，许可证须覆盖且在有效期，otherwise为各案均满足其余完整替代条件。special为B4第1款c的指定类别、小量身份及合规三项均足。不论其他条件
theorem fourthException (two three four last otherwiseOK designated verySmall follows : Bool) :
    let common := otherwiseOK ∨ (two ∧ three ∧ four ∧ last)
    let actual := otherwiseOK ∨ (two ∧ three ∧ (four ∨ (designated ∧ verySmall ∧ follows)) ∧ last)
    ((actual ∧ ¬ common) ↔
      ¬ otherwiseOK ∧ two ∧ three ∧ ¬ four ∧ last ∧ designated ∧ verySmall ∧ follows) := by grind

--@ 11524 11525 | 需附页的交运记录须在运出前同时完成主表和附表。表格二选一的错误测试能放过漏表或逾期补交 | 固定负有该义务的产生者和适用纸质表单版本2019年7月1日。比较两个填写完毕时点，不涉及电子例外或运输方法
theorem paperTrail (main supplement exitAt : Nat) (needed : Bool) :
    let timely := main < exitAt ∧ (needed → supplement < exitAt)
    (needed → (timely ↔ max main supplement < exitAt)) ∧
    ((main < exitAt ∨ supplement < exitAt) ∧ ¬ timely ↔
      (main ≥ exitAt ∧ supplement < exitAt) ∨
      (main < exitAt ∧ needed ∧ supplement ≥ exitAt)) := by grind

--@ 11550 11551 | 家庭或极小产生者任一来源即可触发主办人标准。活动开放48小时与结束后特定用途24小时是两个上限，总计不逾72不足 | 仅主办人临时活动期限，给定法定目的，不含常设中心及其他义务
theorem eventClocks (home small : Bool) (run tail : Nat) :
    let valid := (home ∨ small) ∧ run ≤ 48 ∧ tail ≤ 24
    (valid → run + tail ≤ 72) ∧
    ((home ∨ small) ∧ run + tail ≤ 72 ∧ ¬ valid ↔
      (home ∨ small) ∧ run + tail ≤ 72 ∧ (49 ≤ run ∨ 25 ≤ tail)) := by grind

--@ 11413 11414 | 外国进口普通管制废物进入本州时立即进入适用要求。按以后登记日起算恰漏入境至登记前半开区间 | 已确定属于universal waste且为管理人。登记时间仅作程序误差对照，并非额外法定要求
theorem importClock (entry record now : Nat) (foreignSource : Bool) :
    let real := foreignSource ∧ entry ≤ now
    let late := foreignSource ∧ record ≤ now
    ((real ∧ ¬ late) ↔ foreignSource ∧ entry ≤ now ∧ now < record) ∧
    (record ≤ entry → real → late) := by grind


--@ 11632 11655 11680 11757 11758 | 三类设施各有专项，但普通非政府业主或运营者无论是否兼类均进入财务保证范围。将三类误作互斥会漏掉兼类者 | 只取填埋、土地处理或容器贮存中实际参与的处理贮存处置设施，排除30.580、590及901其他例外；政府免财保不推免各专项
theorem facilities (owner operator landfill unit storage sovereign : Bool) :
    let one := (landfill ∧ ¬ unit ∧ ¬ storage) ∨ (unit ∧ ¬ landfill ∧ ¬ storage) ∨ (storage ∧ ¬ unit ∧ ¬ landfill)
    let general := (owner ∨ operator) ∧ (landfill ∨ unit ∨ storage) ∧ ¬ sovereign
    (general ∧ ¬ one ↔ (owner ∨ operator) ∧ ¬ sovereign ∧
       ((landfill ∧ unit) ∨ (unit ∧ storage) ∨ (storage ∧ landfill))) := by grind

--@ 11699 11709 11717 11718 | 单纯承运者无需仅因承运身份适用设施选址要求，仍与设施申请人同负取得和保持执照的说服责任；能力和持续守法缺一均不满足该门 | 仅非豁免承运申请及设施申请。区分选址和指定废物陆上处置限制，不以条件齐备推发证
theorem licensingProof (facility carrier competent compliant : Bool) :
    let license := facility ∨ carrier
    let missing := license ∧ ¬ (competent ∧ compliant)
    (missing ∧ ¬ facility ↔ carrier ∧ ¬ facility ∧ (¬ competent ∨ ¬ compliant)) ∧
    (facility → license) := by grind

--@ 11652 11705 11706 | 临时堆放期限制取决于机关保护性判断及实际行使。另两类明令禁止行为不能由限期裁量解除 | 仅法律效果。water含人工或天然水域及其下土地法定处置，listed含法定地下地点的废物或盛载物放置，不涉技术做法
theorem distinctProhibitions (necessary appropriate imposed water listed : Bool) :
    let order := (necessary ∨ appropriate) ∧ imposed
    (¬ order ∧ (water ∨ listed) ↔
      ((¬ necessary ∧ ¬ appropriate) ∨ ¬ imposed) ∧ (water ∨ listed)) ∧
    (necessary → ¬ imposed → ¬ order) := by grind

--@ 11757 11758 11759 11760 | 新设施财保的60日等待按最后满足的要件计，形式通知的受件人也须独立合规。关停成本用最高节点而非平均 | 1988年7月起非豁免新设施，应缴款，审批与首款证据日合并为较晚者，所有前项已完成。director仅核30.902原文受件人，不对现实寄送地址作建议
theorem financeClock (estimate mechanism senior day earlyCost peakCost : Nat) (director : Bool)
    (c : earlyCost ≤ peakCost) :
    let last := max estimate (max mechanism senior)
    (director ∧ estimate+60 ≤ day ∧ mechanism+60 ≤ day ∧ senior+60 ≤ day ↔
     director ∧ last+60 ≤ day) ∧
    (max earlyCost peakCost = peakCost) ∧
    (earlyCost + peakCost < 2 * peakCost ↔ earlyCost < peakCost) := by cases director <;> simp <;> omega

--@ 11322 11323 11758 | 依财保规定提交的证明属公开记录，不得依一般保密章保密。即使他项失效且剩余规则能独立执行，一般章也未扩张该类保密范围 | 核30.901(1)与一般规则的适用边界，ordinary指若无专门排除时一般规则已具法律依据；保留其他法律及对其他文书的遮蔽
theorem openAssurance (ordinary proofFile survives : Bool) :
    let byGeneral := survives ∧ ordinary ∧ ¬ proofFile
    (proofFile → ¬ byGeneral) ∧
    ((survives ∧ ordinary ∧ ¬ byGeneral) ↔ survives ∧ ordinary ∧ proofFile) := by grind

--@ 11882 11889 | 现场修复废水离场时叠加修复废弃物制度。即便已满足现场要求，接收者未经任一种法定授权仍缺第二道门 | 取应对人员，另无适用例外。仅验离场时许可或批准门及两组法定适用范围
theorem exportedWater (base leaves licensed permitted approved : Bool) :
    let destination := licensed ∨ permitted ∨ approved
    (base ∧ ¬ (base ∧ (leaves → destination)) ↔
     base ∧ leaves ∧ ¬ licensed ∧ ¬ permitted ∧ ¬ approved) := by grind

--@ 11900 | 特别项目中公共机构与其他申请者的支持函门不同。许可可以只延分级期或指定综合响应期，不能将任一路延期推成另一路 | 限公共主体以及合格个人或承租人；项目标准及年费另审，延期均以机关实际核定为准
theorem projectRelief (body eligible tenant letter tier extended : Bool) :
    let person := body ∨ ((eligible ∨ tenant) ∧ letter)
    (person ∧ ¬ letter ↔ body ∧ ¬ letter) ∧
    ((person ∧ (tier ∨ extended) ∧ ¬ (tier ∧ extended)) ↔
      (body ∨ ((eligible ∨ tenant) ∧ letter)) ∧ tier ≠ extended) := by grind

--@ 11931 11935 | 下游地块身份的维持将合理准入与自愿采取行动后的守法条件分开。业权或占有触发前者，自选行动触发后者 | 已提交身份文件且不致害、其他要求已足。年费限制系该制度目的，仅在要求活动进行中考察，不推减免费金额
theorem downgradientAccess (owner possessor access acts compliant : Bool) :
    let maintain := ((owner ∨ possessor) → access) ∧ (acts → compliant)
    (¬ maintain ↔ ((owner ∧ ¬ access) ∨ (possessor ∧ ¬ access) ∨ (acts ∧ ¬ compliant))) ∧
    (¬ acts ∧ possessor → (maintain ↔ access)) := by grind

--@ 11861 11941 11964 11981 12128 12129 | 仅威胁也可达到报告门，未列名但符合法定特征也可能进入。已充分监管的具体例外可使解决方案章与初步响应范围分开 | 已核通知时间、性质数量及知情等条件；固定无其他报送途径和例外。未判例外使机关权限归零，site与disposal site限定另核
theorem reportGate (release threat listed characteristic otherwiseDue adequate : Bool) :
    let preliminary := (release ∨ threat) ∧ (listed ∨ characteristic) ∧ otherwiseDue
    let solution := preliminary ∧ ¬ adequate
    (preliminary ∧ ¬ solution ∧ ¬ release ∧ ¬ listed ↔
      threat ∧ characteristic ∧ otherwiseDue ∧ adequate ∧ ¬ release ∧ ¬ listed) := by grind

--@ 11980 11981 12037 | 即时、一般减害和公用事业减害措施不只在初步阶段受规范。综合阶段识别急迫情况须即时响应，不因处于后段而脱离程序 | 固定应报且符合法定急迫判据，三类措施各自适用标准，未推每一案必做三类
theorem nonPreliminary (initial immediate abate utility urgent : Bool) (h : urgent → immediate) :
    let activity := immediate ∨ abate ∨ utility
    (activity ∧ ¬ (initial ∧ activity) ↔
      ¬ initial ∧ (immediate ∨ abate ∨ utility)) ∧
    (urgent ∧ ¬ initial → activity ∧ ¬ (initial ∧ activity)) := by grind

--@ 12036 12047 12060 12070 | 一期报告后尚需评估或实施才进综合阶段。完成二期无永久方案须三期；完成四期且为达方案仍须运维才进五期，后者不能由四期完成单独推出 | 取同一场地已按序作业，各完成节点为历史事实，permanent为二期完成时状态；仅讨论阶段V，临时方案后服务另核
theorem stagedAssessment (report assess implement phaseTwo permanent phaseFour upkeep : Bool) :
    let active := report ∧ (assess ∨ implement)
    let iii := active ∧ phaseTwo ∧ ¬ permanent
    let v := active ∧ phaseFour ∧ upkeep
    (iii ∧ phaseFour ∧ ¬ v ↔
      report ∧ (assess ∨ implement) ∧ phaseTwo ∧ ¬ permanent ∧ phaseFour ∧ ¬ upkeep) := by grind

--@ 10830 12037 12079 | 必须响应的场地仍需风险评价，进入综合程序还要持证专业人。技术理由可支持略去个别评估要素，不能免报告提交 | 持证者被推定知悉法规，假定另项无效而职业规则可独立执行。固定须评价的综合响应者，justified为已获充分支持的可省评估要素
theorem justifiedLimit (licensed risk element justified submitted : Bool) :
    let common := licensed ∧ risk
    let correct := common ∧ (element ∨ justified) ∧ submitted
    let over := common ∧ ((element ∧ submitted) ∨ justified)
    (over ∧ ¬ correct ↔ licensed ∧ risk ∧ justified ∧ ¬ submitted) := by grind

--@ 12172 12185 | 州追偿与受令人的合理履行费用偿还申请可分离。适用期内年费缴清且正履行者被排出前一程序，后者仍需指定书面令及争议或抗辩 | 1993年10月1日后发生州响应费用，已含利息且属年费所涉期间，排除特别追偿；仅程序门不推责任及给付
theorem costDirections (paid performing written disputes defense limitation : Bool) :
    let state := ¬ (paid ∧ performing)
    let petition := written ∧ (disputes ∨ defense ∨ limitation)
    ((¬ state ∧ petition) ↔
      paid ∧ performing ∧ written ∧ (disputes ∨ defense ∨ limitation)) ∧
    (¬ written → ¬ petition) := by grind

--@ 12177 12183 | 通常担保登记程序的21日已知所有者通知门与紧迫财产流失时的单方诉讼路径并存，允许启动诉讼不推无需通知 | 仅以所有者身份已知姓名地址，非其他财产权人；损失情形仅取明示例，法院准否另论
theorem lienRoutes (knownDays : Nat) (intends danger : Bool) :
    let notice := intends ∧ 21 ≤ knownDays
    let expedited := intends ∧ danger
    (notice ∧ expedited ↔ 21 ≤ knownDays ∧ intends ∧ danger) ∧
    (expedited ∧ ¬ notice ↔ knownDays ≤ 20 ∧ intends ∧ danger) := by grind


--@ 12197 12204 | 技术援助金有裁量，所有相关场地仍应告知可用情况。参与计划场地还须征求回应并在相关且实质时纳入意见 | status含风险、进程和参与机会等，fundingInfo即告知可用状况，可为无名额，未把获款当作公开参与前提
theorem publicInvolvement (status fundingInfo plan heard material included : Bool) :
    let communication := status ∧ fundingInfo
    let full := communication ∧ (plan → heard ∧ (material → included))
    ((communication ∧ ¬ full) ↔ status ∧ fundingInfo ∧ plan ∧ (¬ heard ∨ (material ∧ ¬ included))) := by grind

def roundOK (sameSite sameApplicant first second : Bool) : Prop :=
  ((sameSite = true) → ¬ (first ∧ second)) ∧ ((sameApplicant = true) → ¬ (first ∧ second))

--@ 12205 | 同轮两项独立申请仅核两道一项上限。每项单独均可取两值，但两项同得被排除恰在同场地或同申请人时 | 两申请及场地各自适格、充足经费、无其他限制；不同申请号，非一项跨多场地，不推实际给付或概率
theorem grantPairs (site org first second : Bool) :
    (roundOK site org first second ↔
      ¬ first ∨ ¬ second ∨ (¬ site ∧ ¬ org)) ∧
    (∃ right, roundOK site org first right) ∧
    (∃ left, roundOK site org left second) ∧
    (¬ roundOK site org true true ↔ site ∨ org) := by
  refine ⟨?_, ⟨false, ?_⟩, ⟨false, ?_⟩, ?_⟩ <;> unfold roundOK <;> grind

--@ 12205 12206 | 有资助资格的受影响群体也须获奖时具法律收款能力，不能不合理限制参与，也不得涉同址责任或执行应对。别处获款与本址不同轮时不受同轮上限 | 固定符合地域和活动条件，含可能责任和法律列举的其他行动人，按受影响者团体、地方政府或特定供水公法人，资金有余
theorem grantStanding (affected entity bars liable otherAction earlierRound : Bool) :
    let clear := affected ∧ entity ∧ ¬ bars ∧ ¬ liable ∧ ¬ otherAction
    let available := earlierRound ∧ clear
    ((affected ∧ earlierRound ∧ ¬ available) ↔ affected ∧ earlierRound ∧
      (¬ entity ∨ bars ∨ liable ∨ otherAction)) := by grind

--@ 12205 | 其他来源款项不直接冲减单笔最高额，仍受总成本约束。另有款项完全不改变可申请金额集合恰在成本余量足够，或无他款 | 固定同一项目，其他来源不超总成本，按同一最小货币单位，金额非负，0表示未给付，只看两个上界
theorem grantAmount (other cost cap : Nat) (h : other ≤ cost) :
    ((∀ request : Nat, (request ≤ cap ∧ request ≤ cost ↔
       request ≤ cap ∧ request + other ≤ cost)) ↔
     other = 0 ∨ cap ≤ cost - other) := by
  constructor
  · intro same
    specialize same (min cost cap)
    omega
  · intro bound request
    omega


def regularAppeal (days : Nat) (allowed : Bool) : Prop := days ≤ 10 ∨ (days ≤ 30 ∧ allowed)
def languageAppeal (days : Nat) (allowed missing caused : Bool) : Prop :=
  regularAppeal days allowed ∨ (missing ∧ (days ≤ 60 ∨ (60 < days ∧ caused)))

--@ 13684 13685 35525 35560 | 首选语言缺件分支给普通十日和已准延长的三十日测试增加哪些及时请求，精确分成11至30日未准延长、31至60日、超过60日有因三段 | 仅个人且主要和首选同为法列语言，缺双语件，邮寄日计，排除4.15四项及其他例外。allowed为普通延长获准，caused为缺件致迟。及时拟制区别于通常良因
theorem languageWindows (days : Nat) (allowed missing caused : Bool) :
    (languageAppeal days allowed missing caused ∧ ¬ regularAppeal days allowed ↔
      missing ∧ ((11 ≤ days ∧ days ≤ 30 ∧ ¬ allowed) ∨
                 (31 ≤ days ∧ days ≤ 60) ∨ (61 ≤ days ∧ caused))) := by
  unfold languageAppeal regularAppeal
  grind

--@ 13684 13685 35525 35560 | 对确无首选语通知者，补充因果事实不改变及时性恰在60日内。第36日即使无普通延长也视为及时，61日起则可区分 | 固定语言、当事人和其他例外同上；普通延长结果不随此次比较变。仅及时性，非裁定实体资格
theorem languageInvariant (days : Nat) (extension : Bool) :
    ((languageAppeal days extension true true ↔ languageAppeal days extension true false) ↔ days ≤ 60) ∧
    languageAppeal 36 false true false ∧ ¬ regularAppeal 36 true ∧
    languageAppeal 61 false true true ∧ ¬ languageAppeal 61 false true false := by
  unfold languageAppeal regularAppeal
  grind

--@ 13689 13691 35560 | 书面双语遗漏的致迟良因与听证口译暂缓可以分别发生；先前未申请不能剥夺当庭需要但无译员者的暂缓权 | 列名语种的个人，固定无法有效以英语沟通，不推自动撤销或实体胜诉。附加语种的万人或半个百分点门另判
theorem interpreterStay (missing caused request present prior : Bool) :
    let textCause := missing ∧ caused
    let stay := request ∧ ¬ present
    (stay ∧ ¬ (prior ∧ stay) ↔ request ∧ ¬ present ∧ ¬ prior) ∧
    (textCause ∧ ¬ stay ↔ missing ∧ caused ∧ (¬ request ∨ present)) ∧
    (stay ∧ ¬ textCause ↔ request ∧ ¬ present ∧ (¬ missing ∨ ¬ caused)) := by grind

--@ 13635 13639 13701 | 非金额重核面谈允许代理与法律协助，另行请求重议需初决寄发满30日至一年内且未申请复核。口头陪同不能替代书面重议 | 同人两程序，重议限受第39(b)决定影响当事人，副本理由均齐全。排除依职权重议，一年截止按适用日历折算，不停止上诉期限
theorem reconsideration (days anniversary : Nat) (sent reviewed accompanied : Bool) :
    let motion := sent ∧ ¬ reviewed ∧ 30 ≤ days ∧ days ≤ anniversary
    (accompanied ∧ ¬ motion ↔
     accompanied ∧ (¬ sent ∨ reviewed ∨ days ≤ 29 ∨ anniversary < days)) := by grind

--@ 13693 13695 13757 | 故意未准确申报且到期未付的计息范围内，申请免追偿不暂停计息。即使追偿不公平，申请者有过错仍不能获免 | 已终局，次日起计算，故意误报案固定有过错。无过错另须违背福利目的或违反公平，由申请人举证，是否获免与申请不同
theorem waiverAndInterest (days : Nat) (fault defeats equity filed : Bool) :
    let waived := ¬ fault ∧ (defeats ∨ equity)
    let error := 0 < days ∧ ¬ filed
    (fault → ¬ waived) ∧
    (0 < days ∧ ¬ error ↔ 0 < days ∧ filed) ∧
    (equity ∧ ¬ waived ↔ equity ∧ fault) := by grind

--@ 13705 13707 | 工资报酬审查中关闭证明期限至少九十日，雇主预定结束更晚时沿用较晚者。另获延期时的重叠和反转边界 | 仅雇主给职工的报酬，合格证已发，主任实际准许续展；按原期届满后再加90日或获准修订日取晚
theorem closureDuration (initial revised : Nat) :
    let expiry := max 90 initial
    let lengthened := max (expiry + 90) revised
    (180 ≤ lengthened) ∧ (lengthened = expiry + 90 ↔ revised ≤ expiry + 90) ∧
    (expiry = 90 ↔ initial ≤ 90) := by dsimp; omega

--@ 13713 | 既无以往兼职也不满足紧迫离职路径时，残障资料及留在劳动力市场仍能独立支持限时。超出实际能力的工时与恰好等于的拒绝保护不同 | 仅第4.45(3)、(4)(b)，固定其他资格、积极求职且适岗可用；未超过时仅此保护不触发，非自动取消
theorem disabilityHours (qualified proof remains : Bool) (ability offer : Nat) :
    let limited := qualified ∧ proof ∧ remains
    let refusal := limited ∧ ability < offer
    ((limited ∧ ability ≤ offer ∧ ¬ refusal) ↔
       qualified ∧ proof ∧ remains ∧ offer = ability) ∧
    (refusal → remains ∧ offer ≠ ability) := by grind

--@ 13719 | 副业离职的推定扣除有八周收入条件和固定期末周截断；另有兼职受收入冲减期间不能继续叠加推定扣除 | 既定适用失格原因和触发，固定期并处紧接失业阶段，计入八周者每周均达到周给付额。前案仅作规则来由
theorem subsidiaryWork (weeks current last : Nat) (back : Bool) :
    let deduction := weeks < 8 ∧ current ≤ last ∧ ¬ back
    ((weeks < 8 ∧ ¬ deduction) ↔ weeks ≤ 7 ∧ (last < current ∨ back)) ∧
    (current = last → ¬ back → (deduction ↔ weeks < 8)) := by grind

--@ 13725 | 替代基期有两入口。主要基期工资不足时无需另过九成与一年资料门。工资足时把含等号写成严格小于，错误恰在九成端点 | 资料分支固定有理由相信且满足主任判断、按事实金额比较，按年截止而非一律365日
theorem alternatePeriod (primary other : Nat) (short timelyEvidence : Bool) :
    let useAlt := short ∨ (10 * primary ≤ 9 * other ∧ timelyEvidence)
    let strict := short ∨ (10 * primary < 9 * other ∧ timelyEvidence)
    (useAlt ∧ ¬ strict ↔ ¬ short ∧ timelyEvidence ∧ 10 * primary = 9 * other) ∧
    (short → useAlt) := by grind

--@ 13733 13734 13735 | 教育服务追溯请求第六周、通常书面机会第二整周和开始工作第四整周不同。过早给付另需机构书面不提供通知 | 固定按完整周首日开学，整数周序，普通非替补且未受聘，其他要件固定。四周前仅验必要条件，不据此判应付款
theorem schoolReturn (offer start claim payment : Nat) (negativeLetter : Bool) :
    let regular := offer ≤ 2 ∧ start ≤ 4
    let process := claim ≤ 6 ∧ (payment < 4 → negativeLetter)
    ((process ∧ ¬ regular) ↔
      claim ≤ 6 ∧ (4 ≤ payment ∨ negativeLetter) ∧ (3 ≤ offer ∨ 5 ≤ start)) := by grind

--@ 13645 13647 | 决定季节资格的申请提前至少60日，整个经营季不足20周。季外请求另限普通工资，不能以雇主合格代替劳动者季内条件 | 仅全企业季节路径，不取职能独立工种，排除同主连续转岗。1993年1月1日后开始给付年度，未论普通工资是否足额
theorem seasonalWindow (lead weeks : Nat) (offSeason : Bool) :
    let entry := 60 ≤ lead ∧ weeks < 20
    (entry ∧ offSeason ∧ ¬ (lead > 60 ∧ weeks ≤ 20) ↔
      lead = 60 ∧ weeks ≤ 19 ∧ offSeason) ∧
    (lead ≥ 60 ∧ weeks = 20 → ¬ entry) := by grind

--@ 13650 13653 13658 | 一季度普通缴费同时满足三分之一与34%时后者冗余，仅按34%则在150单位可多放一单位。训练缴费不可沿用该延期 | 应缴主体已按时报清其余款及申报，训练款独立，排除14J特别税，限第一季，未填补第二季缺字
theorem deferredFraction (amount delay training : Nat) :
    ((3 * delay ≤ amount ∧ 100 * delay ≤ 34 * amount ∧ training = 0) ↔
      3 * delay ≤ amount ∧ training = 0) ∧
    (100 * 51 ≤ 34 * 150 ∧ ¬ (3 * 51 ≤ (150 : Nat))) := by omega

--@ 13620 13623 13752 | 2014年后仅受预扣税章规制的雇主也可进入工资登记，两章同时涵盖时，即使无医疗应缴款亦不免申报；电子传递另有批准例外 | 仅第10.04以151A引入的医疗路径和第5.23一般工资登记，固定季度，other为主任准许且实际使用其他报法
theorem employerPaths (ui withholding payment electronic other : Bool) :
    let register := ui ∨ withholding
    let fileOK := electronic ∨ other
    ((register ∧ ¬ ui) ↔ withholding ∧ ¬ ui) ∧
    ((register ∧ ui ∧ ¬ payment ∧ ¬ fileOK) ↔
      ui ∧ ¬ payment ∧ ¬ electronic ∧ ¬ other) := by grind

--@ 13746 | 员工租赁客户账户记账，通知租赁公司须在给付月结束后；季度工资申报制度不把通知日改为季末之后 | 固定当月不在季度末，无额外日限推定，季末仅作错误起算参照，申报提交日由主任另定
theorem leasedNotice (month quarter issued : Nat) (h : month < quarter) :
    ((month < issued ∧ ¬ (quarter < issued)) ↔ month + 1 ≤ issued ∧ issued ≤ quarter) ∧
    (∃ n, month < n ∧ ¬ (quarter < n)) := by exact ⟨by omega,month+1,by omega⟩


--@ 13685 13687 | 30日封顶例外有四路。仅在迟收或未收两支单独提供依据时，是否迅速请求才改变结论。机关直接劝阻和雇主威吓的法定因果另核 | 日数已超过30，排除语言拟制。late为逾30日收到，absent为未收但已知签发。阻吓参数均含法定因果，未判必获听证
theorem capExceptions (discouraged threatened late absent : Bool) :
    let exception := fun prompt : Bool => discouraged ∨ (late ∧ prompt) ∨ (absent ∧ prompt) ∨ threatened
    ((exception true ∧ ¬ exception false) ↔
      ¬ discouraged ∧ ¬ threatened ∧ (late ∨ absent)) := by grind



--@ 13550 13586 13607 13598 | 三类税收程序若特定适用被否定，明文保留同条其他人或情况的适用。公平基金仅写其他规定，明确文字保障差异恰在同条异对象 | 固定个别适用无效，比较明文覆盖，不推第四项同条适用当然丧失
theorem programRemainder (sameProvision differentPerson differentFacts : Bool) :
    let express := ¬ sameProvision ∨ differentPerson ∨ differentFacts
    let fund := ¬ sameProvision
    ((express ∧ ¬ fund) ↔ sameProvision ∧ (differentPerson ∨ differentFacts)) ∧
    (fund → express) := by grind

--@ 13589 13594 | 社会公平基金受助同时要求许可阶段身份和法定类别之一。违约变现所得先抵含罚款未偿额，余额与未偿欠额不能并存 | 非市镇申请人，三资格已各自匹配个人或企业；收回部分归基金，不判是否必发或余额最终归属
theorem equityFund (licenseStage priority business participant : Bool) (sale debt : Nat) :
    let entered := licenseStage ∧ (priority ∨ business ∨ participant)
    ((entered ∧ ¬ priority) ↔ licenseStage ∧ ¬ priority ∧ (business ∨ participant)) ∧
    (sale - debt = 0 ∨ debt - sale = 0) ∧
    (min sale debt + (sale - debt) = sale) := by grind

--@ 13911 13912 14012 14065 | 150E调查明确纳入裁决程序，宽释目标为150E。第24章另有150F目的，仅凭24章就套用150E调查定义会在何处越过明文 | 仅比两个宽释指令和明列调查入口，保留一般30A定义与其他入口，不推特别条款排尽一般规则
theorem laborMandates (refE part24 investigation : Bool) :
    let explicit := refE ∧ investigation
    let broaden := (refE ∨ part24) ∧ investigation
    (broaden ∧ ¬ explicit ↔ part24 ∧ investigation ∧ ¬ refE) ∧
    (refE ∧ part24 → (explicit ↔ investigation)) := by grind

--@ 13362 13363 13365 | 委员会持续监测与预案征求意见不同于容量不足时的临时行动。集中选址还要通知和听证机会 | 核公开程序。unavailable为委员会判断无现有或预期可用设施，central为认定须集中，保留许可裁量，不涉技术部署
theorem publicPlan (monitor circulated unavailable central notice opportunity : Bool) :
    let standing := monitor ∧ circulated
    let allSteps := standing ∧ ((unavailable ∧ central) → notice ∧ opportunity)
    ((standing ∧ ¬ allSteps) ↔
      monitor ∧ circulated ∧ unavailable ∧ central ∧ (¬ notice ∨ ¬ opportunity)) := by grind

--@ 13356 13357 13360 13361 | 州分类要求叠加联邦分类，去程合规不能取代回州保证所需事前通知和生产者同意 | 仅法规门，agreement为受许可方协议且条款均满足，安全和监管合规另作既定事实。回州固定为外州处理者请求和原生产者回收，协议和其他条件已足，不推州承担占有或损失
theorem separateAssurance (federal state agreement notice licensedReturn : Bool) :
    let outbound := federal ∧ state ∧ agreement
    let returning := notice ∧ licensedReturn
    (outbound ∧ ¬ returning ↔ federal ∧ state ∧ agreement ∧ (¬ notice ∨ ¬ licensedReturn)) ∧
    (¬ state → ¬ outbound) := by grind

--@ 13364 13367 | 经营者在移交前每财政年度开始前缴费，与原产生者的特定重新包装费用不同主体。财政年首日才缴不满足提前 | 仅有证存续期的年度款及111H设施的明列费用，给定两方独立且确有费用。未判移交日当天归属
theorem operatorAndGenerator (pay start transfer : Nat) (generatorPaid : Bool) :
    let annual := start < transfer → pay < start
    (generatorPaid ∧ ¬ annual ↔ generatorPaid ∧ start < transfer ∧ start ≤ pay) ∧
    (pay = start ∧ start < transfer → ¬ annual) := by grind


--@ 13408 13521 13528 | 水务执法跨版以措施日期而非违法日为准，进入行政裁判后律师签署通常构成出庭但可明示相反 | 固定机关权限内违法且在制裁前已发生，生效日参数化，不推处罚金额
theorem authorityDates (violation act effective : Nat) (signed disclaimer : Bool) (h : violation ≤ act) :
    (((effective ≤ act) ≠ (effective ≤ violation)) ↔ violation < effective ∧ effective ≤ act) ∧
    ((effective ≤ act ∧ signed ∧ ¬ (signed ∧ ¬ disclaimer)) ↔
      effective ≤ act ∧ signed ∧ disclaimer) := by grind

--@ 13425 13440 11050 | 水务系统内既已受州标准约束的餐饮厨房，建筑内管道设备不抵法定隔油装置，另有维护要求。误抵扣只会错放欠缺法定装置者 | 假定该场所确受两套规定且不涉豁免或替代批准，按直接或间接排入划管辖。只核义务，不涉工艺
theorem kitchenDevices (direct indirect required internal maintained : Bool) :
    let scope := direct ∨ indirect
    let right := scope ∧ required ∧ maintained
    let credit := scope ∧ (required ∨ internal) ∧ maintained
    (credit ∧ ¬ right ↔ (direct ∨ indirect) ∧ internal ∧ maintained ∧ ¬ required) := by grind

--@ 13406 13426 13505 13520 13523 | 水务局五套可分性条款中三套明文另保其他独立适用，两套仅明文保留其他可生效规定。差集限于同条另一独立适用 | 按单一适用被判无效的明确用词，未断言遗漏部分无效。11、12中的effect按上下文作影响理解
theorem waterSeverance (rule : Nat) (independent otherProvision otherUse : Bool)
    (h : rule = 1 ∨ rule = 2 ∨ rule = 10 ∨ rule = 11 ∨ rule = 12) :
    let explicit := independent ∧ (otherProvision ∨ ((rule = 1 ∨ rule = 2 ∨ rule = 10) ∧ otherUse))
    let basic := independent ∧ otherProvision
    (explicit ∧ ¬ basic ↔ rule ≤ 10 ∧ independent ∧ ¬ otherProvision ∧ otherUse) := by grind

--@ 12347 12371 | 双数年首次报告不直接触发该年计划。少于十名全职者例外的两层条件要求主管指定优先群及报告，产品与工序仅相近仍不足 | 只取大用量者、双数年报告已到期，优先群要求主管认定，similar为合组的两项必要相似性。另保留其他营业形态
theorem prioritySegment (staff : Nat) (first similar marked : Bool) (h : marked → similar) :
    let due := ¬ first ∧ (10 ≤ staff ∨ marked)
    (due ∧ staff < 10 ↔ ¬ first ∧ staff ≤ 9 ∧ similar ∧ marked) ∧
    (first → ¬ due) := by grind

--@ 12347 12373 12374 12378 12379 | 已完成一份计划且两次更新才同时打开环境管理体系与节约计划两种替代。选择后者不能在下一双数年连续再选 | 既定按期履行，首份在0年，更新在2和4，节约计划首选在6。之后按时回归原计划并附进展，其他条件给定
theorem alternatePlans (completed updates : Nat) :
    let common := 1 ≤ completed ∧ 2 ≤ updates
    let repeatAt := 6 + 4
    (common ∧ updates ≤ 2 ↔ 0 < completed ∧ updates = 2) ∧
    (6 + 2 < repeatAt ∧ repeatAt = 10) := by dsimp; omega

--@ 12387 12388 12389 | 室外公众可进入的空气，指定细颗粒物与铅按现场体积报告。只把一个列入例外会影响另一类，达标亦不授权显著恶化 | 固定质量体积测量，参数为6.04所指标准。只谈报告类别，非具体测量方案；室外或可达各自单独不足
theorem ambientExceptions (outside accessible fine lead : Bool) :
    let actual := outside ∧ accessible ∧ (fine ∨ lead)
    let corrected := outside ∧ accessible ∧ ¬ fine ∧ ¬ lead
    ((actual ∨ corrected) ↔ outside ∧ accessible) ∧
    (actual ∧ ¬ fine ↔ outside ∧ accessible ∧ lead ∧ ¬ fine) ∧ ¬ (actual ∧ corrected) := by grind


--@ 12439 12441 12443 12445 12450 12452 | 影印冲洗和干洗都在ERP体系，核证日历却不同。合格冲洗店开业起60日内须一次认证，通常适格干洗店另须年度认证。原文两类豁免分别审查 | 前者无水务局许可证且仅比较商业场地或自动设备，免除项目合并为photoExempt。后者满足7.26(10)至(16)且未调整时表，工业洗衣排除限72章，不断言连带免70章
theorem facilityDates (commercial automated photoExempt industrial : Bool) (days : Nat) :
    let once := (commercial ∨ automated) ∧ ¬ photoExempt
    let dryIn72 := ¬ industrial
    ((once ∧ ¬ (days ≤ 60) ∧ ¬ dryIn72) ↔
      (commercial ∨ automated) ∧ ¬ photoExempt ∧ 61 ≤ days ∧ industrial) ∧
    (commercial ∧ ¬ photoExempt → once) := by grind

--@ 12441 12455 12457 | 牙科经营者认证另有专门时间表，例外包含无相关废水、无日常放置或移除行为以及满足受纳机构认证及联邦要求三类 | 按规定生效后，异常急诊归入无日常处理，potw要求满足年度或两年一期，联邦部分独立。仅判断该章门
theorem dentalExemptions (waste routine annual biennial federal : Bool) :
    let exception := ¬ waste ∨ ¬ routine ∨ ((annual ∨ biennial) ∧ federal)
    ((¬ exception ∧ (annual ∨ biennial)) ↔
     waste ∧ routine ∧ (annual ∨ biennial) ∧ ¬ federal) ∧
    (federal ∧ annual → exception) := by grind

--@ 12441 12462 12464 | 车辆含汞组件章适用对象含经销商，70.03(1)(g)7列举另列三类认证者。两名单差集是未兼其余身份的经销商 | 仅核该列举，废料商须接收报废车辆，第74章其他认证要求另核，不推经销商豁免
theorem dealerRoles (dealer maker recycler scrap receives : Bool) :
    let named := maker ∨ recycler ∨ (scrap ∧ receives)
    ((dealer ∨ named) ∧ ¬ named ↔
      dealer ∧ ¬ maker ∧ ¬ recycler ∧ (¬ scrap ∨ ¬ receives)) := by grind

--@ 12471 12472 12478 | 灯具制造商可用登记年费满足收集计划门，但产品标签告知仍须含有汞和寿终处理两项。只有年费且漏标仍不过联合门 | 仅指定产品本身为有意添加的灯，不取含可拆灯的另一产品，排除标签和销售豁免。年费视为足额合规，其他标签形式内容给定
theorem lampDisclosure (plan fee content endUse : Bool) :
    let pass := (plan ∨ fee) ∧ content ∧ endUse
    (fee ∧ ¬ pass ↔ fee ∧ (¬ content ∨ ¬ endUse)) ∧
    (pass ∧ ¬ plan ↔ ¬ plan ∧ fee ∧ content ∧ endUse) := by grind

--@ 12479 12480 12483 | 不再按原用途使用且符合法定废物定义才是报废产品。即使一般处置路径合格，明知送含汞多部件产品仍须事前安排或对方书面承担 | 只审报废产品中第76.05(3)场景。固定法定接收机构，安排含自己已完成，书面承诺须覆盖法定责任，保留其他管理规则
theorem writtenAssumption (unused solid hazardous compliant arranged letter : Bool) :
    let endLife := unused ∧ (solid ∨ hazardous)
    let delivery := endLife ∧ compliant ∧ (arranged ∨ letter)
    (endLife ∧ compliant ∧ ¬ delivery ↔
      unused ∧ (solid ∨ hazardous) ∧ compliant ∧ ¬ arranged ∧ ¬ letter) ∧
    (delivery → unused) := by grind

--@ 12489 12491 | 受管产品销售，制造日在2021年12月31日前的库存另有例外。误含当天会错放临界日且不享二手或再生材料例外者 | 固定制造或零售商，涉指定物质及受管产品销售，排除整车、电子等其他豁免，再生参数要求因再生料而触及标准
theorem inventoryDay (made : Nat) (usedProduct recycled : Bool) :
    let active := ¬ (made < 20211231 ∨ usedProduct ∨ recycled)
    let later := ¬ (made ≤ 20211231 ∨ usedProduct ∨ recycled)
    ((active ∧ ¬ later) ↔ made = 20211231 ∧ ¬ usedProduct ∧ ¬ recycled) := by grind

--@ 11253 11297 11307 11321 | 涉政府单位饮水规则的适用无效时，与地下水规则一般适用无效时，独立余项均保留。仅针对私人适用判决时两条明示触发可分开 | 仅核文字。地下水范围排除单纯饮用、生产或监测井的建造修复，用水规则仅核主管基于认可资料的权限，未断言其他执法权消失
theorem applicationSeverance (government independent authorized covered : Bool) :
    let supply := government ∧ independent ∧ authorized
    let ground := independent ∧ covered
    ((ground ∧ ¬ supply) ↔ independent ∧ covered ∧ (¬ government ∨ ¬ authorized)) ∧
    (ground ∧ authorized → (supply ↔ government)) := by grind


--@ 13778 13787 13854 13882 13909 | 劳工规章四种不一致保障中两项限各自成文法，一项及全州法，一项再及联邦法。联邦单独新增保护的边界与另章司法无效门分开 | 实质不一致已由相应有权者认定，分别是假设的同类裁判。stateOther排除两部具名法，judicial为另案有管辖权法院直接判无效。只比明文不及其余救济
theorem laborSeverance (wages workplace stateOther federal unconstitution judicial : Bool) :
    let three := wages ∨ unconstitution
    let twentyOne := workplace ∨ unconstitution
    let twentyEight := wages ∨ workplace ∨ stateOther ∨ unconstitution
    let twentySix := twentyEight ∨ federal
    ((twentySix ∧ ¬ twentyEight) ↔
      federal ∧ ¬ wages ∧ ¬ workplace ∧ ¬ stateOther ∧ ¬ unconstitution) ∧
    ((twentyEight ∧ ¬ (three ∨ twentyOne)) ↔
      stateOther ∧ ¬ wages ∧ ¬ workplace ∧ ¬ unconstitution) ∧
    (judicial ∧ ¬ twentySix → ¬ (three ∨ twentyOne ∨ twentyEight)) := by grind

--@ 10972 10994 11020 11252 12774 | 环保规章中两种湿地命令和地表水条文写规定无效，21章另明列适用无效，15章还写特定情形不适用。混并三类事件会在哪些情形误判明文保留触发 | 编号12、13、21、15为310 CMR，编号4为314 CMR。仅看独立他项未受裁判，caseOnly指单独判适用无效，inapt为仅特定情形不适用；不作一般效力反推
theorem validityEvent (chapter : Nat) (voidRule caseOnly inapt : Bool)
    (h : chapter = 4 ∨ chapter = 12 ∨ chapter = 13 ∨ chapter = 15 ∨ chapter = 21) :
    let triggered := voidRule ∨ (chapter = 21 ∧ caseOnly) ∨ (chapter = 15 ∧ inapt)
    let wide := voidRule ∨ caseOnly ∨ inapt
    (wide ∧ ¬ triggered ↔ ¬ voidRule ∧
      ((chapter ≤ 13 ∧ (caseOnly ∨ inapt)) ∨
       (chapter = 21 ∧ inapt ∧ ¬ caseOnly) ∨ (chapter = 15 ∧ caseOnly ∧ ¬ inapt))) := by grind

--@ 11770 12238 12333 | 按个案适用被判无效，环境管理三章的独立他项与同条异用明文覆盖并非同心。仅按情形触发和只保护他项各有一处收窄 | 固定仅针对人或情形之一的适用无效，另一适用能独立生效；42章只取明确的针对人路径，32章取明确的其他规定路径。文本差异不推否定其余保护
theorem nonnestedSavings (person otherRule independent : Bool) :
    let thirtyTwo := independent ∧ otherRule
    let fortyTwo := independent ∧ person
    let fifty := independent
    ((fifty ∧ ¬ thirtyTwo ∧ ¬ fortyTwo) ↔ independent ∧ ¬ person ∧ ¬ otherRule) ∧
    ((thirtyTwo ≠ fortyTwo) ↔ independent ∧ (otherRule ≠ person)) := by grind

end MA.Programs69.Programs
#print axioms MA.Programs69.Programs.inspectorReview
#print axioms MA.Programs69.Programs.certificateMonth
#print axioms MA.Programs69.Programs.ownerSwitch
#print axioms MA.Programs69.Programs.agentAuthority
#print axioms MA.Programs69.Programs.horseAppeal
#print axioms MA.Programs69.Programs.annualTerms
#print axioms MA.Programs69.Programs.movingThreshold
#print axioms MA.Programs69.Programs.rescuePapers
#print axioms MA.Programs69.Programs.swinePapers
#print axioms MA.Programs69.Programs.showAndTrade
#print axioms MA.Programs69.Programs.eggDisplay
#print axioms MA.Programs69.Programs.gradingScope
#print axioms MA.Programs69.Programs.registrationRoutes
#print axioms MA.Programs69.Programs.consumerRemedy
#print axioms MA.Programs69.Programs.harvestFloor
#print axioms MA.Programs69.Programs.researchRecords
#print axioms MA.Programs69.Programs.breederFiles
#print axioms MA.Programs69.Programs.threeYears
#print axioms MA.Programs69.Programs.prescribedMail
#print axioms MA.Programs69.Programs.processingOnly
#print axioms MA.Programs69.Programs.brokenUnit
#print axioms MA.Programs69.Programs.auctionRoles
#print axioms MA.Programs69.Programs.crossingStandards
#print axioms MA.Programs69.Programs.separateCalendars
#print axioms MA.Programs69.Programs.independentPortfolio
#print axioms MA.Programs69.Programs.successorCohorts
#print axioms MA.Programs69.Programs.portfolioMandates
#print axioms MA.Programs69.Programs.separateMunicipalRoutes
#print axioms MA.Programs69.Programs.pairedOwners
#print axioms MA.Programs69.Programs.summerElection
#print axioms MA.Programs69.Programs.remainderPointer
#print axioms MA.Programs69.Programs.coastPolicy
#print axioms MA.Programs69.Programs.watershedSite
#print axioms MA.Programs69.Programs.parksAccess
#print axioms MA.Programs69.Programs.hearingGap
#print axioms MA.Programs69.Programs.joinedSource
#print axioms MA.Programs69.Programs.excludedAmounts
#print axioms MA.Programs69.Programs.twoDates
#print axioms MA.Programs69.Programs.assignmentCarveback
#print axioms MA.Programs69.Programs.circularFeed
#print axioms MA.Programs69.Programs.separateListings
#print axioms MA.Programs69.Programs.monthlyClassA
#print axioms MA.Programs69.Programs.firstClass
#print axioms MA.Programs69.Programs.fourthException
#print axioms MA.Programs69.Programs.paperTrail
#print axioms MA.Programs69.Programs.eventClocks
#print axioms MA.Programs69.Programs.importClock
#print axioms MA.Programs69.Programs.facilities
#print axioms MA.Programs69.Programs.licensingProof
#print axioms MA.Programs69.Programs.distinctProhibitions
#print axioms MA.Programs69.Programs.financeClock
#print axioms MA.Programs69.Programs.openAssurance
#print axioms MA.Programs69.Programs.exportedWater
#print axioms MA.Programs69.Programs.projectRelief
#print axioms MA.Programs69.Programs.downgradientAccess
#print axioms MA.Programs69.Programs.reportGate
#print axioms MA.Programs69.Programs.nonPreliminary
#print axioms MA.Programs69.Programs.stagedAssessment
#print axioms MA.Programs69.Programs.justifiedLimit
#print axioms MA.Programs69.Programs.costDirections
#print axioms MA.Programs69.Programs.lienRoutes
#print axioms MA.Programs69.Programs.publicInvolvement
#print axioms MA.Programs69.Programs.grantPairs
#print axioms MA.Programs69.Programs.grantStanding
#print axioms MA.Programs69.Programs.grantAmount
#print axioms MA.Programs69.Programs.languageWindows
#print axioms MA.Programs69.Programs.languageInvariant
#print axioms MA.Programs69.Programs.interpreterStay
#print axioms MA.Programs69.Programs.reconsideration
#print axioms MA.Programs69.Programs.waiverAndInterest
#print axioms MA.Programs69.Programs.closureDuration
#print axioms MA.Programs69.Programs.disabilityHours
#print axioms MA.Programs69.Programs.subsidiaryWork
#print axioms MA.Programs69.Programs.alternatePeriod
#print axioms MA.Programs69.Programs.schoolReturn
#print axioms MA.Programs69.Programs.seasonalWindow
#print axioms MA.Programs69.Programs.deferredFraction
#print axioms MA.Programs69.Programs.employerPaths
#print axioms MA.Programs69.Programs.leasedNotice
#print axioms MA.Programs69.Programs.capExceptions
#print axioms MA.Programs69.Programs.programRemainder
#print axioms MA.Programs69.Programs.equityFund
#print axioms MA.Programs69.Programs.laborMandates
#print axioms MA.Programs69.Programs.publicPlan
#print axioms MA.Programs69.Programs.separateAssurance
#print axioms MA.Programs69.Programs.operatorAndGenerator
#print axioms MA.Programs69.Programs.authorityDates
#print axioms MA.Programs69.Programs.kitchenDevices
#print axioms MA.Programs69.Programs.waterSeverance
#print axioms MA.Programs69.Programs.prioritySegment
#print axioms MA.Programs69.Programs.alternatePlans
#print axioms MA.Programs69.Programs.ambientExceptions
#print axioms MA.Programs69.Programs.facilityDates
#print axioms MA.Programs69.Programs.dentalExemptions
#print axioms MA.Programs69.Programs.dealerRoles
#print axioms MA.Programs69.Programs.lampDisclosure
#print axioms MA.Programs69.Programs.writtenAssumption
#print axioms MA.Programs69.Programs.inventoryDay
#print axioms MA.Programs69.Programs.applicationSeverance
#print axioms MA.Programs69.Programs.laborSeverance
#print axioms MA.Programs69.Programs.validityEvent
#print axioms MA.Programs69.Programs.nonnestedSavings
