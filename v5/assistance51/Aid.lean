import Std
namespace MA.Assistance51
/- Fixed-source, conditional applications only. Dates use valid YYYYMMDD values where
calendar dates are compared, otherwise consistently ordered instants on the same matter.
The events and amounts are hypothetical unless the annotation says otherwise. -/
inductive Form74 where
 | whole (units : Nat) (oneProperty oneBuyer : Bool)
 | condo | cooperative | other
 deriving DecidableEq
def covered74 (f : Form74) :=
 match f with
 | .whole n a b => decide (1≤n ∧ n≤4) && a && b
 | .condo | .cooperative => true
 | .other => false
--@ 15850 15849 | 整栋四户还要单一物业且同一购买人，五户整栋与其中一套独立产权公寓不可同判 | 整栋各户均为住宅；公寓依183A章、合作社股票须附特定单元使用占有权。这里仅取规章范围，不把合作社等同州法住宅建筑
theorem fourDwelling :
 covered74 (.whole 4 true true)=true ∧ covered74 (.whole 5 true true)=false ∧
 covered74 (.whole 4 true false)=false ∧ covered74 .condo=true ∧ covered74 .cooperative=true := by decide
def transition74 (offer psa : Nat) :=
 (decide (min offer psa ≤ 20251015),decide (min offer psa < 20251015))
--@ 15852 15851 | 规章含十月十五日，若错误地改为严格早于该日，例外结果相反恰在最先签署日为该日 | 有签署报价及买卖协议两件，先签者定日，无其他豁免，第二位是假想的严格比较，原规章为依据
theorem octoberDifference (offer psa : Nat) :
 transition74 offer psa=(true,false) ↔ min offer psa=20251015 := by
 simp [transition74];omega
--@ 15852 15851 | 十月十五日签报价、十月二十日签正式协议适用过渡例外；推迟报价一天即失去该例外 | 同一住宅且实际签约，排除仅有未签意向及其他例外
theorem oneDay :
 transition74 20251015 20251020=(true,false) ∧ transition74 20251016 20251020=(false,false) ∧
 transition74 20251014 20251020=(true,true) := by decide
def builderEscape (newFoundation restNew warranty expressTerms : Bool)
 (signed ready years : Nat) :=
 newFoundation && restNew && warranty && expressTerms && decide (signed<ready ∧ 1≤years)
--@ 15850 15852 | 新建豁免要求连地基全新，首约早于可入住时间并有至少一年完整书面保证 | 以实质完工可入住为时刻，独立于入住证发放；warranty为卖方提出明确书面保证，terms含适法、施工质量和全部规定系统及构件
theorem beforeCompletion :
 builderEscape true true true true 8 9 1=true ∧ builderEscape false true true true 8 9 1=false ∧
 builderEscape true true true true 9 9 2=false ∧ builderEscape true true true false 8 9 1=false ∧
 builderEscape true true true true 8 9 0=false := by decide
def exemptions74 (relative former decree foreclosure inLieu debtRelease trustEstate prior newBuild : Bool) :=
 relative || (former && decree) || foreclosure || inLieu || debtRelease || trustEstate || prior || newBuild
--@ 15852 15850 34545 | 前配偶必须同时符合离婚判令路径，现配偶或规章亲属可独立适用；其他债务重转路径独立 | 前配偶例无其他亲属关系，判令限208章；债务重转限解除债务留置或担保的回转契据，信托限合格亲属安排。州法允许另设有限例外
theorem familyAndDebt :
 exemptions74 false true false false false false false false false=false ∧
 exemptions74 false true true false false false false false false=true ∧
 exemptions74 true false false false false false false false false=true ∧
 exemptions74 false false false false false true false false false=true := by decide
structure Offer where
 beforeCommunication : Bool := false
 condition : Bool := false
 contractBar : Bool := false
 frustrated : Bool := false
 accepted : Bool := true
 auction : Bool := false
 exempt : Bool := false
def noticeObjective (s : Offer) :=
 !s.exempt && ((s.condition && !s.auction) || (s.accepted && s.beforeCommunication))
def documentBan (s : Offer) :=
 !s.exempt && !s.auction && (s.condition || (s.accepted && s.contractBar) || s.frustrated)
--@ 34545 15849 15851 | 同一已接受普通报价，事先传达放弃意图的立规目标与限制性文件测试恰在有事先表示、无条件、无文件限制且未架空检查时出现前真后假 | 第101条限2024年150章第45节增订的检查文本。无另强迫签约，沟通含代理和间接，未将立规义务当作直接民事请求；条文整体适用另审
theorem signalGap (s : Offer) (ok : s.accepted=true) (notSale : s.auction=false)
 (ordinary : s.exempt=false) :
 (noticeObjective s=true ∧ documentBan s=false) ↔
 s.beforeCommunication=true ∧ s.condition=false ∧ s.contractBar=false ∧ s.frustrated=false := by
 simp [noticeObjective,documentBan,ok,notSale,ordinary];grind
--@ 34545 15849 15851 | 已接受报价时有买方无约束的口头放弃意向与接受时另份合同载强制放弃分别命中两支之一 | 第一例是仅提前口头表示、无诱导，第二例指接受时相关文件要求放弃而买方此前未表达意向，均未在报价接受上设条件
theorem contrastingDocuments :
 noticeObjective {beforeCommunication:=true}=true ∧ documentBan {beforeCommunication:=true}=false ∧
 noticeObjective {contractBar:=true}=false ∧ documentBan {contractBar:=true}=true := by decide
def frustrated74 (delay stops reasonable joint : Bool) (estimate limit : Nat) :=
 delay || (stops && !(reasonable && joint && decide (estimate≤limit)))
--@ 15850 15851 | 约定合理修理费阈值保护仅到总估价不超过阈值；不能因此不合理限制安排、取得及审阅检查 | 仅测因不满意而退出被禁止的约款，修理估价合计同币种。另允许合理限制订金返还，不等同禁退交易
theorem aggregateLimit (estimate limit : Nat) :
 (frustrated74 false true true true estimate limit=true ↔ limit<estimate) ∧
 frustrated74 true true true true estimate limit=true := by simp [frustrated74]
def disclosed (offer psa served : Nat) (properActor separateForm seller buyer : Bool) :=
 decide (served≤min offer psa) && properActor && separateForm && seller && buyer
def laterWaiver (compliant receipt pressure : Bool) (accept served choice : Nat) :=
 compliant && receipt && !pressure && decide (max accept served<choice)
--@ 15851 15850 | 最先书面购买合同控制另表披露期限，后续自愿放弃还须接受合规且已收披露，无卖方或代理影响 | 已用规定完整文本并由双方签字，卖方有代理时由代理交付，否则卖方；时刻可分日内先后。非豁免交易
theorem signingOrder :
 disclosed 12 15 12 true true true true=true ∧ disclosed 12 15 13 true true true true=false ∧
 disclosed 12 15 12 true false true true=false ∧ laterWaiver true true false 12 11 12=false ∧
 laterWaiver true true false 12 11 13=true ∧ laterWaiver true true true 12 11 13=false := by decide
def effects74 (business noForm bothBan voidReview licensed sellerSuit inYear : Bool) :=
 (business && noForm,business && (bothBan || voidReview),licensed && (noForm || bothBan || voidReview),
 noForm && sellerSuit && inYear)
--@ 15853 15851 30464 | 营业下不披露的法定不公平行为与可能不公平的架空检查不同；孤立私人交易仍可独立检查一年内证据规则 | 第二位按第一二款同时违反或第四款的保守读法，第三位为所列违反的执照纪律可能性，未在本例列单项违反，第四位限针对卖方的损害诉讼自首约起算，非一般诉讼时效
theorem distinctRemedies :
 effects74 true true false false true false false=(true,false,true,false) ∧
 effects74 true false false true true false false=(false,true,true,false) ∧
 effects74 false true false false false true true=(false,false,false,true) ∧
 effects74 false true false false false true false=(false,false,false,false) := by decide
def sizeADU (first second floor : Nat) := 2*floor≤max first second ∧ floor≤900
def structureADU (sameLot selfContained ownEntry hall safe : Bool) :=
 sameLot && selfContained && (ownEntry || hall) && safe
--@ 24749 15831 | 主屋有两栋时受保护单元以较大者毛面积为基数，九百平方英尺上限与半数同时生效 | 均已按净内墙或分户墙中线等法定口径量取合格层高面积。无第二栋填零。外部独入口或经共用前厅走廊的独入口须安全
theorem floorLimit :
 sizeADU 1500 1800 900 ∧ ¬sizeADU 1600 1799 900 ∧ ¬sizeADU 1900 2400 901 ∧
 structureADU true true false true true=true ∧ structureADU true true false true false=false := by
 unfold sizeADU structureADU;decide
--@ 24749 15831 | 设定面积极大值为九百和较大主屋一半向下取整中的较小者，恰为法定两限复合门槛 | 整平方英尺的算术刻度，不把真实测量的小数面积强行取整，尚须审查其他合法附加条件
theorem floorEquivalent (a b f : Nat) :
 sizeADU a b f ↔ f≤min 900 (max a b/2) := by unfold sizeADU;omega
def exceedsParking (distance spaces : Nat) :=
 if distance≤2640 then decide (0<spaces) else decide (1<spaces)
--@ 24751 15830 15831 15832 | 以最近地界和以附属住房最近位置分别计算，前者单独排除停车要求恰在地界入圈、住房出圈且要求一个额外车位 | 英尺计同一适格站点的半英里半径，非行驶里程，假设距离可达。规章明示地块任一部分，另一支为州法字面位置假说，假定路程输入为直线距离且无其他更近站点
theorem lotVsDwelling (edge home extra : Nat) :
 (exceedsParking edge extra=true ∧ exceedsParking home extra=false) ↔
 edge≤2640 ∧ 2640<home ∧ extra=1 := by
 unfold exceedsParking
 split <;> split <;> simp_all <;> omega
--@ 24751 15832 | 地块最接近点恰在半英里时禁止额外车位，远一英尺只经此条可要求一个，两个均禁 | 单一合格附属住宅，车位含街道内外，非保证所有地方规定均合理
theorem tangentLot :
 exceedsParking 2640 1=true ∧ exceedsParking 2641 1=false ∧ exceedsParking 2641 2=true ∧
 exceedsParking 2640 0=false := by decide
def permitADU (additional allowed overlay mainRequires objective : Bool) :=
 (additional && allowed, !additional && overlay && mainRequires && objective)
--@ 24751 15830 15831 15832 | 同地块额外附属住宅在准建时应特别许可；覆盖区首套仅在主屋也需且标准明确客观无裁量时可能要求 | 第一位为法定应设，第二位是规章洪泛或含水层保护区例外。州法原文禁止单一附属住宅特别许可，形式名称与无裁量实质张力未定
theorem specialPermit :
 permitADU true true false false false=(true,false) ∧ permitADU false true true true true=(false,true) ∧
 permitADU false true true true false=(false,false) ∧ permitADU false true true false true=(false,false) := by decide
def generalInvalid (legitimate related nullifies expensive significant substantial appreciable : Bool) :=
 !legitimate || !related || nullifies || (expensive && !significant) || (substantial && !appreciable)
def dimInvalid (historic general : Bool) (required principal single accessory : Nat) :=
 general || (!historic && decide (min principal (min single accessory) < required))
--@ 15830 15832 | 一般合理性失败会阻却历史区的特别尺寸放宽；普通区最小退界不得比三种比较中最宽松者还严 | 只比较最小退界，排除最低地块面积禁令。历史区在法定例外内，昂贵与实质干扰分别考察显著和可感利益，不合并标准
theorem historicLimits :
 generalInvalid true true false true true true false=true ∧
 generalInvalid true true false false false false false=false ∧
 dimInvalid false false 10 10 15 5=true ∧ dimInvalid true false 10 10 15 5=false ∧
 dimInvalid true true 10 10 15 5=true := by decide
def preExistingADU (prior protectedUnit forcedOwner inconsistent : Bool) :=
 prior && protectedUnit && (forcedOwner || inconsistent)
--@ 24751 15830 15831 15832 | 已经附加的业主自住条件仍不可执行，即便区划不合格，只要其余保护门槛成立 | 先于规章生效获批，限单一受保护附属住宅。未取消建筑、消防、铅害等要求，不把所有既有单元视为自动受保护
theorem oldCondition :
 preExistingADU true true true false=true ∧ preExistingADU true true false true=true ∧
 preExistingADU true false true false=false := by decide
structure Petition where
 interested : Bool := true
 certified : Bool := true
 receiptRequested : Bool := true
 correctDestination : Bool := true
 signed : Bool := true
 namesAddress : Bool := true
 substanceReasons : Bool := true
 interestGivenIfAny : Bool := true
 authority : Bool := true
 pertinentAttachments : Bool := true
def conform73 (p : Petition) :=
 p.interested && p.certified && p.receiptRequested && p.correctDestination && p.signed &&
 p.namesAddress && p.substanceReasons && p.interestGivenIfAny && p.authority && p.pertinentAttachments
def initialResponse (receipt reply : Nat) (approvedExtension : Bool) :=
 receipt≤reply ∧ (reply≤receipt+90 ∨ approvedExtension=true)
--@ 22342 15846 15847 15848 | 可随时提出不等于可用任意递送方式。寄发后三日收到，从收妥算九十日而非邮寄日 | 规章制定、修改或废止。寄总法律顾问处，签字可由指定人，附件指申请人认为相关者。仅检首次答复时间，不判必采纳
theorem petitionFromReceipt :
 conform73 {}=true ∧ conform73 {receiptRequested:=false}=false ∧
 conform73 {authority:=false}=false ∧ initialResponse 3 93 false ∧ ¬initialResponse 0 93 false ∧
 ¬initialResponse 3 94 false := by unfold initialResponse;decide
def extension73 (granted writing certified receipt counselExists copied : Bool) :=
 granted && writing && certified && receipt && (!counselExists || copied)
--@ 15847 15848 | 有代理律师却未抄送时，普通九十日后延期不能只凭机关内部决定判为合规 | 机关时限的书面通知寄申请所列地址、认证邮件并要求回执，例不涉及补正暂停，延期另要求在有效延长期内
theorem copiedCounsel :
 ¬initialResponse 3 97 (extension73 true true true true true false) ∧
 initialResponse 3 97 (extension73 true true true true true true) ∧
 initialResponse 3 97 (extension73 true true true true false false) := by unfold initialResponse extension73;decide
def stateHousing (act : Nat) :=
 decide (act ∈ [200,667,705,689,167])
def project (act : Nat) (addition footprint rebuild otherCovered : Bool) :=
 stateHousing act && (addition || footprint || rebuild || otherCovered)
def mustBefore (covered : Bool) (award : Nat) := covered && decide (20260701 < award)
def lcaWindow (covered : Bool) (award finished start : Nat) :=
 !mustBefore covered award || decide (finished < start)
--@ 15854 15855 15857 | 符合指定资助来源的重建即便没有增加楼层仍落入范围。资金决定恰七月一日和次日，对同刻完成评估开工的时间门槛不同 | 日期按年月日编码，施工与评估先后另以时点计。仅算规章文字触发，十月公布前授款的实际过渡效力另审，章号指75.02逐个列明的各年法，201按不属五种处理
theorem rebuildTime :
 project 705 false false true false=true ∧ project 201 false false true false=false ∧
 lcaWindow true 20260701 10 10=true ∧ lcaWindow true 20260702 10 10=false ∧
 lcaWindow true 20261101 9 10=true := by decide
def lcaScope (extract demolition disposal site operate maintain replace acquire process transport extra : Bool) :=
 extract && demolition && disposal && site && operate && maintain && replace && acquire && process && transport && extra
def lcaPair (issued frameworkGuide requirementsGuide followsGuide framework requirements submitted approved : Bool) :=
 (!issued || (frameworkGuide && requirementsGuide),
  framework && requirements && (!issued || followsGuide) && submitted && approved)
--@ 15854 15855 15856 15857 | 即使机关指南符合两项标准且项目遵循指南，未计运输能耗的全周期仍不完整，未以认可表格在完成时提交亦独立欠缺 | 机关可选择是否发文。第二分量为评估形式与提交，不含范围完整性，既有指南适用，不因时间门槛未触发而排除。未编码ISO文本
theorem issuedGuide :
 lcaScope true true true true true true true true true false true=false ∧
 lcaPair true true true true true true true false=(true,false) ∧
 lcaPair false false false false true true true true=(true,true) ∧
 lcaPair true true false true true true true true=(false,true) := by decide
def writtenWaiver (statutory publicGood aligned request showing grant : Bool) :=
 !statutory && publicGood && aligned && request && showing && grant
def leadWaiver (statute publicGood grant : Bool) := !statute && publicGood && grant
def dataWaiver (exceptional contrary inconsistent grant : Bool) :=
 exceptional && contrary && inconsistent && grant
--@ 15858 15541 15756 15817 | 同为书面特许，未提供可靠书面请求将阻却生命周期及社区投资抵免的程序，铅害条款未列此请求；资料条款还要求特殊情形 | 各由本条有权者签发。statutory分别指相应法规保留的法源，公共利益条件按各条方向认定，不能豁免上位法。仅核本条明文门槛
theorem differentWaivers :
 leadWaiver false true true=true ∧ writtenWaiver false true true false false true=false ∧
 dataWaiver false true true true=false ∧ dataWaiver true true false true=false ∧
 dataWaiver true true true true=true ∧ writtenWaiver true true true true true true=false := by decide
--@ 15857 | 对已确认合格且无有效豁免、施工已知的项目，未过时间门槛恰为七一之后授款且完成不早于动工 | 在评估确有完成时刻且该版本适用的前提下，不确定过渡期间法律后果，不由假设时刻推断现实违约
theorem timingFailure (award finish start : Nat) :
 lcaWindow true award finish start=false ↔ 20260701<award ∧ start≤finish := by
 simp [lcaWindow,mustBefore]
def abate (danger accessible remove replace cover authorized : Bool) :=
 danger && accessible && ((remove && replace) || (cover && authorized))
def loanLead (owner kitchen sleep bath eligibleNow eligibleNext lawful work : Bool) :=
 owner && kitchen && sleep && bath && (eligibleNow || eligibleNext) && lawful && work
--@ 15536 15537 15540 31493 | 仅拆除而没有替换不能单按清除入口，获准封包可独立满足防控目的。住户在完工后立即符合也可通过用途居住筛选 | 住宅业主及有危险含铅的可接触材料。单独烹饪卧寝卫浴。低中收入按债券计划核，合法性另验，清除与封存按可择方法读
theorem coveredPaint :
 abate true true true false false false=false ∧ abate true true false false true false=false ∧
 loanLead true true true true false true true (abate true true false false true true)=true ∧
 loanLead true true true false false true true true=false ∧
 loanLead true true true true false false true true=false := by decide
def percentLead (amount given : Nat) := given≤amount ∧ amount≤2*given
--@ 15540 15541 31493 | 分配额若为奇数，法定高风险份额最少为中点向上取整，内部书面许可不能豁免 | 分母为项目配置总额，分子为服务指定高危地区的机构所获额，同一最小货币单位，无重复。197E明文要求
theorem oddRiskFloor (k : Nat) :
 percentLead (2*k+1) (k+1) ∧ ¬percentLead (2*k+1) k ∧ leadWaiver true true true=false := by
 unfold percentLead leadWaiver
 simp;omega
def riskFile (years : Nat) (stock income prevention : Bool) :=
 decide (years=5) && stock && income && prevention
def rateOK (manual raised actual : Nat) (approved written : Bool) :=
 approved && decide (actual ≤ if written ∧ manual<raised then raised else manual)
--@ 15538 15539 15540 31493 | 高风险指定须考量五年报告发病情况等四因素，手册审批与超限书面加息授权各有作用 | 高危由主管机关判定，无权重分值。利率同一单位，限合法手册，书面增限来自副职或授权人，仅对照利率上限
theorem ratingLead :
 riskFile 4 true true true=false ∧ riskFile 5 true true false=false ∧ riskFile 5 true true true=true ∧
 rateOK 4 6 5 true false=false ∧ rateOK 4 6 5 true true=true ∧ rateOK 4 6 5 false true=false := by decide
def leadPlan (eligible form contact areaHistory funds : Bool) := eligible && form && contact && areaHistory && funds
def routing (filed forwarded review secretary commissioner : Bool) :=
 (filed && forwarded && review, secretary && commissioner)
--@ 15536 15539 31493 | 行政部门已收且转主管，给两人审议机会，与申请人已向秘书和专员双方提交是两个判断 | 例限同时申请机构遴选并求资的社区行动机构。review是机会，非实际同意。转送是否算向专员提交另行给出，不定机构更名与代理效果
theorem dualSubmission :
 leadPlan true true true true false=false ∧
 routing (leadPlan true true true true true) true true true false=(true,false) ∧
 routing true true true true true=(true,true) ∧ routing true false true true true=(false,true) := by decide
def city705 (agencyAsAuthority chapter705 nonprofit cityFinding : Bool) :=
 agencyAsAuthority && chapter705 && nonprofit && cityFinding
def notice705 (interested requested mailed mayors : Bool) (papers : Nat) :=
 (!(interested || requested) || mailed) && mayors && decide (1≤papers)
--@ 15600 15601 | 主管部门在城市担任房屋管理局的705项目，非营利组织虽未被识别为有兴趣，书面请求仍触发寄送且不能代替市长副本与刊发 | 仅核某一非营利组织加公共渠道。材料含资金和领取申请处，寄最后所知地址，市长覆盖全部城市，报纸符合发行范围
theorem noticeCity :
 city705 true true true true=true ∧ city705 true true true false=false ∧
 notice705 false true false true 1=false ∧ notice705 false false false true 1=true ∧
 notice705 true false true false 1=false ∧ notice705 true false true true 0=false := by decide
def eligible705 (charter mayorWritten majorityAttested board designated : Bool) :=
 charter && mayorWritten && majorityAttested && (board || designated)
--@ 15600 15601 15602 | 申请资格须项目城市市长签字同意和经认证的市议会多数票，收一般通知不足；董事会指定官员的书面承诺可替代董事会声明 | 非营利公司按180章成立。同一选址，声明承诺遵守申请征集要求。仅34.03最小项，排序与最终资金决定独立
theorem mayorAndCouncil :
 notice705 true true true true 1=true ∧
 eligible705 true true false true false=false ∧ eligible705 true true true false true=true ∧
 eligible705 true false true true true=false := by decide
def housingData (publicOrSubsidized direct unsecured voucher : Bool) :=
 (publicOrSubsidized && !(direct && unsecured)) || voucher
def trigger61 (withinTerm turnover redetermined resale applicable extra : Bool) :=
 withinTerm && (turnover || redetermined || (resale && applicable) || extra)
--@ 15749 15751 15752 | 直接向家庭给付且无住宅房地产担保，仍可能独立属于列明租金补贴。转售采集取决于机关适用认定，重定租金不取决于它 | 以列举的租金补贴计划及本期补助为限，extra含日程中的其他采集时点，既存无采集合同另核合理努力
theorem voucherGate :
 housingData true true true false=false ∧ housingData true true true true=true ∧
 trigger61 true false false true false false=false ∧
 trigger61 true false true true false false=true ∧ trigger61 false true true true true true=false := by decide
def notice61 (programPurpose sensitive disability voluntary federalOK : Bool) :=
 (!(programPurpose && (sensitive || disability)) || voluntary) && (!disability || federalOK)
--@ 15750 15752 | 为公平住房统计调查残障时，仅声明自愿不足以替代联邦规则；为项目询问年龄也要求自愿答复提示 | sensitive包括种族、族裔、原籍、年龄，disability为向残障人士询问残障的交集示例，24 CFR 100.202(c) 合规独立核
theorem asksAndAnswers :
 notice61 true false true true false=false ∧ notice61 true false true false true=false ∧
 notice61 true true false false true=false ∧ notice61 true true false true true=true := by decide
def obligations61 (canRequest canGranted householdAvailable adultAvailable : Bool)
 (requests grants kind adult : Bool) :=
 (!canRequest || requests) && (!canGranted || grants) && (!householdAvailable || kind) && (!adultAvailable || adult)
def childCounts (ages : List Nat) :=
 ((ages.filter fun n => n<18).length,(ages.filter fun n => n<6).length)
--@ 15751 15752 | 六岁不再计未满六岁但仍计未满十八岁，十八岁两项均除。可获取家庭类别不等于成人少数群体信息必可得 | 以足岁儿童为输入，分别计需要无障碍与其中实际获得者，资料可得性由机关分别确认，不把缺报当零
theorem optionalFields :
 childCounts [5,6,17,18]=(3,1) ∧
 obligations61 true true true false true true true false=true ∧
 obligations61 true true true false true false true false=false := by decide
def incomeMasks (amount median : Nat) :=
 (decide (10*amount≤3*median),decide (2*amount≤median),decide (5*amount≤4*median))
--@ 15751 15752 | 家庭收入落入任两个明定上限的充要条件为不超地区中位数半数；不可把三个原文上限当互斥分档 | 以按家庭规模调整的同一正中位数为基础。未选择最终归档，机关可另指档位
theorem incomeOverlap (amount median : Nat) :
 (let r:=incomeMasks amount median
  (r.1 && r.2.1 || r.1 && r.2.2 || r.2.1 && r.2.2)=true) ↔ 2*amount≤median := by
 simp [incomeMasks]
 omega
def reporting61 (agency designee scheduled : Bool) :=
 (agency || designee) && scheduled
def leg61 (mmdd : Nat) (directed aggregate anonymous : Bool) :=
 decide (mmdd=1231) && (directed || (aggregate && anonymous))
def permittedUse (purpose createsCRA : Bool) := !(purpose || createsCRA)
--@ 15750 15752 15753 15754 | 受托采集并不自动取得上报授权。州机关按十二月三十一日当天向议会报告的文字测试中，通常仅汇总而未去标识不够 | 两项授权分列，日程与形式各已核。2006年第334章首次明确不迟于，后续按年度，可能更宽，议会另有明示指示只对汇总去标识分支测试
theorem collectVsReport :
 reporting61 false true true=true ∧ reporting61 false false true=false ∧
 leg61 1231 false true false=false ∧ leg61 1231 true false false=true ∧
 leg61 1230 false true true=false := by decide
def public61 (personal fipa other : Bool) := !personal || (fipa && other)
--@ 15754 15755 | 议会明示另有要求仍不能解除信用用途禁令，也不能自动允许向公众披露不符公平信息法的个人资料 | 两种联邦禁止按外部法律分类。公共分支只检61.07个人资料明文，保留原件761 CMR 61.05转引号问题
theorem differentAudiences :
 leg61 1231 true false false=true ∧ permittedUse true false=false ∧ permittedUse false true=false ∧
 public61 true false true=false ∧ public61 true true false=false ∧ public61 true true true=true := by decide
--@ 15753 15754 | 无议会相反明示时，通过年报日期与信息形式并未碰触两类禁止的精确条件 | 指按日文字、汇总且去标识，其他隐私保护另核。议会报告者和信用使用者在此为同一主体
theorem reportConjunction (n : Nat) (g d p r : Bool) :
 (leg61 n false g d && permittedUse p r)=true ↔
 n=1231 ∧ g=true ∧ d=true ∧ p=false ∧ r=false := by simp [leg61,permittedUse,and_assoc]
def investPeriod (year date : Nat) (extended : Bool) :=
 decide (2014≤year ∧ 20140101≤date) && (extended || decide (year≤2025 ∧ date≤20251231))
def investPool (personal corp : Nat) := personal+corp≤15000000
--@ 15811 23329 23598 | 延续立法下2026年仍过适用期门槛，个人和公司年度额度共用一千五百万，分别不过限不保证合计有效 | 62章6M取2012年第238章插入的抵免分支及其后修法。两章2025起年度上限相同，2024年第150章106节阻止到期，日历纳税年度例
theorem extendedInvestment :
 investPeriod 2026 20260102 false=false ∧ investPeriod 2026 20260102 true=true ∧
 investPool 8000000 7000000 ∧ ¬investPool 8000000 7000001 := by unfold investPool investPeriod;decide
def capPartner (amount pool : Nat) (cannotAllocate permission : Bool) :=
 50000≤amount ∧ (40*amount≤pool ∨ (cannotAllocate && permission)=true)
--@ 23329 23598 | 以满额可用额度计，无个别上限豁免时每家五万至三十七万五千美元闭区间 | 已确认可用个人及企业合计上限为一千五百万。cap豁免仅读上限，按整美元，满足金额不保证批准
theorem partnerBand (n : Nat) :
 capPartner n 15000000 false false ↔ 50000≤n ∧ n≤375000 := by
 simp [capPartner];omega
def quota (total gateway rural support : Nat) (lackGateway lackRural : Bool) :=
 support≤2 ∧ (lackGateway=true ∨ 3*total≤10*gateway) ∧ (lackRural=true ∨ total≤5*rural)
--@ 23329 23598 | 十一名伙伴须四个门户、三个乡村。乡村合格申请不足的例外不放宽同时在列的支持组织数量 | 仅考人数含坐落或服务，允许同一组织具备双重地域条件。按分项认定不足，区域一揽子例外读法未裁断
theorem quotaCeil :
 quota 11 4 3 2 false false ∧ ¬quota 11 3 3 2 false false ∧ ¬quota 11 4 2 2 false false ∧
 quota 11 4 2 2 false true ∧ ¬quota 11 4 2 3 false true := by unfold quota;decide
def application68 (cdc cip approved progress nofa schedule feasible effective expertise : Bool) :=
 if cdc then cip || (approved && progress) else nofa && schedule && feasible && effective && expertise
def subsequent68 (useProgress planProgress : Bool) := useProgress && planProgress
--@ 15811 15813 23329 23598 | 获准旧计划但没有执行进展材料不能走替代申请通道；后次拨给另需核使用进展。支持组织须给实施能力材料 | 普通社区开发公司提交新合格计划亦是一条路径。支持组织按符合通知含完整服务明细的提案，非两个类型任选。竞争评价另核
theorem plans68 :
 application68 true false true false true true true true true=false ∧
 application68 true false true true false false false false false=true ∧
 application68 false true true true true true true true false=false ∧
 subsequent68 false true=false ∧ subsequent68 true false=false ∧ subsequent68 true true=true := by decide
def extension68 (file expiry : Nat) (expect writtenFormat limits : Bool) :=
 file+90≤expiry ∧ (expect && writtenFormat && limits)=true
--@ 15814 23329 23598 | 若等到满三年方能确认未用完，申请日不可能再符合提前九十天的规章窗口。按预期不足则存在合规日期 | 以三年期满日作基点，已折算日数，非由规章消灭立法权利。申请延一年还需书面批准。两种时间语义保留
theorem lateKnowledge (file expiry : Nat) (h : expiry≤file) :
 ¬extension68 file expiry true true true ∧ extension68 910 1000 true true true ∧
 ¬extension68 911 1000 true true true := by
 simp [extension68];omega
def revocable68 (afterTwo : Bool) (award committed : Nat) (breach inadequate other : Bool) :=
 afterTwo && (decide (2*committed<award) || breach || inadequate || other)
def records68 (accurate related staff engaged business inspect copy : Bool) :=
 accurate && (!(related && (staff || engaged) && business) || (inspect && copy))
--@ 15815 15816 23329 23598 | 两年后承诺额达到一半不独立触发撤销，但经查证违反查账复制义务可以另成事由 | 承诺按两周年时点，非实收。正常营业时在委聘审计员要求查阅相关完整资料的场合，假定违规获机关正式认定。非自动撤销
theorem copying68 :
 records68 true true false true true true false=false ∧ records68 true true false false true true false=true ∧
 revocable68 true 100000 50000 false false false=false ∧
 revocable68 true 100000 50000 true false false=true ∧
 revocable68 true 100000 49999 false false false=true ∧
 revocable68 false 100000 49999 true true true=false := by decide
def credit68 (dollars tax : Nat) (carry : Bool) :=
 let credit:=if dollars<1000 then 0 else 50*dollars
 let excess:=credit-tax
 (min credit tax, if carry then 0 else excess, if carry then excess else 0)
--@ 23329 23598 | 其余合格的单笔现金从999增至1000美元，抵免跃至500美元；多余部分可选退或结转，不能两取 | 两类税人相同条文分算。输入投资为整美元，税负与输出为美分。结转至随后五年可用余额，不含后续逐年抵扣
theorem thousandGate :
 credit68 999 30000 true=(0,0,0) ∧ credit68 1000 30000 true=(30000,0,20000) ∧
 credit68 1000 30000 false=(30000,20000,0) := by decide
--@ 23329 23598 | 单笔达到门槛时，当期抵扣、可退、可结转三项金额守恒且后两者至少一项为零 | 限同一税人一笔投入且有足额核准额度，无复合分摊和其他抵免。超额退款不另加利息，结转额度不保证实际可耗尽
theorem creditConservation (investment tax : Nat) (carry : Bool) (h : 1000≤investment) :
 let s:=credit68 investment tax carry
 s.1+s.2.1+s.2.2=50*investment ∧ (s.2.1=0 ∨ s.2.2=0) := by
 cases carry <;> simp [credit68,show ¬investment<1000 by omega] <;> omega

/- G.L. c.23B §33. We separate (i) an income classification under the
   default definitions, (ii) the instrument for one award, and (iii) the
   constraints on amounts across funded units or projects. These projections
   do not declare eligibility, available funds, or a right to an award. -/
abbrev low33 (income median : Nat) := 5*income ≤ 4*median
abbrev moderate33 (income median : Nat) := 4*median ≤ 5*income ∧ 20*income ≤ 27*median
abbrev instrument33 (awarded grant : Bool) (income median : Nat) :=
 awarded = true →
 ((low33 income median → grant = true) ∧ (moderate33 income median → grant = false))

--@ 20400 | 把两项自住业主默认定义分别照录为闭区间，交集恰为收入等于适用地区中位数的百分之八十 | 已核一至三户、自有产权和主要居所；取同一正中位数及同一金额单位，未引入取整或调整表。保留上下文要求另解的法定例外
theorem healthyAtEighty (income median : Nat) :
 (low33 income median ∧ moderate33 income median) ↔ 5*income = 4*median := by
 unfold low33 moderate33
 omega

--@ 20400 | 已核资格并决定给一笔援助时，两类指令的单一工具选择恰在百分之八十不可同时满足；尚未决定给付时无此矛盾 | 固定独栋自住，无其他出租身份。单笔只取补助或零息递延贷款；测试原文逐项触发，未断言该解释或互斥性为唯一法律读法
theorem singleInstrumentFailure (income median : Nat) (awarded : Bool) :
 (¬ ∃ grant : Bool, instrument33 awarded grant income median) ↔
 awarded = true ∧ 5*income = 4*median := by
 rw [← healthyAtEighty]
 simp [instrument33, Bool.exists_bool]
 grind

--@ 20400 | 按低收入先判与按中收入先判两种候选协调法，对已给付且在百分之一百三十五内的自住户，工具不同正好在百分之八十 | 只比较两种假设的单一工具选择，不预测机关实际优先；布尔值真为补助，假为贷款
theorem priorityBoundary (income median : Nat) (upper : 20*income ≤ 27*median) :
 (decide (low33 income median) ≠ decide (¬ moderate33 income median)) ↔
 5*income = 4*median := by
 simp [low33, moderate33, upper]
 omega

--@ 20400 | 在同一正中位数为十万的假设下，收入八万两种工具均无法单独满足两项命令，减一单位只需补助、加一单位只需贷款 | 只测原始比率，非任何城市已公布的调整后收入表；八万若未获款则不启动任何一项指令
theorem healthyWitness :
 ¬ instrument33 true true 80000 100000 ∧ ¬ instrument33 true false 80000 100000 ∧
 instrument33 true true 79999 100000 ∧ ¬ instrument33 true false 79999 100000 ∧
 ¬ instrument33 true true 80001 100000 ∧ instrument33 true false 80001 100000 ∧
 instrument33 false true 80000 100000 := by simp [instrument33,low33,moderate33]

abbrev dueEvent (grant transferOrRefinance : Bool) (elapsed : Nat) :=
 grant = false ∧ transferOrRefinance = true ∧ elapsed < 36
--@ 20400 | 两个收入顺序方案在重叠户导致不同的三周年前还款事件筛选，当且仅当三周年前出售或再融资 | 以足月作比较，限中收入贷款与补助，首个事件，先前无免除。只测最早还款触发条件，不断言到期金额或催收
theorem beforeForgiveness (event : Bool) (elapsed : Nat) :
 (dueEvent (decide (¬ moderate33 80000 100000)) event elapsed ∧
  ¬ dueEvent (decide (low33 80000 100000)) event elapsed) ↔
 event = true ∧ elapsed < 36 := by
 simp [dueEvent, low33, moderate33]

def forgive33 (months : Nat) (applied held repaired noImproperEviction : Bool)
    (first second third : Nat) :=
 36 < months ∧ applied = true ∧ held = true ∧ repaired = true ∧
 noImproperEviction = true ∧ first ≤ 500 ∧ second ≤ 500 ∧ third ≤ 500
--@ 20400 | 小房东三年涨幅按各年百分之五逐年限制，三年平均替代会错误放行总和不超十五但至少一年超五的申请 | 三年后已申请，持续持有、及时修缮、无无因驱逐且机关认定条件成立；按非负基点，不用复合收益率。不套给中收入自住户或大房东
theorem annualNotMean (r s t : Nat) :
 (r+s+t ≤ 1500 ∧ ¬ forgive33 37 true true true true r s t) ↔
 r+s+t ≤ 1500 ∧ (500 < r ∨ 500 < s ∨ 500 < t) := by
 simp [forgive33]
 omega

-- The guidance applies the average to each project. One household is
-- not allowed to offset a different project's per-unit average.
abbrev unit33 (waiver : Bool) (amount : Nat) := amount ≤ 50000 ∨ waiver = true
abbrev projectTwo (wx wy : Bool) (x y : Nat) :=
 0 < x ∧ 0 < y ∧ unit33 wx x ∧ unit33 wy y ∧ x+y ≤ 100000
--@ 20400 | 单单元项目即使取得必要性豁免，单套平均上限仍独立约束，豁免完全不改变可行金额 | 指引按项目求均值，豁免只免个别上限，整美元；假定另有足额资金且门户市份额满足
theorem singletonRedundant (x : Nat) (w : Bool) :
 (unit33 w x ∧ x ≤ 50000) ↔ x ≤ 50000 := by
 unfold unit33
 grind

--@ 20400 | 同一双单元项目仅第一套获个别上限豁免，新增的可行对恰为第一套过五万、第二套为正、合计不超十万 | 以项目两套均获非零拨款、同一门户市楼宇为例，已核必要性和实际豁免，其他预算与条件不变
theorem twoUnitChange (x y : Nat) :
 (projectTwo true false x y ∧ ¬ projectTwo false false x y) ↔
 50000 < x ∧ 0 < y ∧ x+y ≤ 100000 := by
 simp [projectTwo, unit33]
 omega

--@ 20400 | 双套中第一套六万与第二套五万分别可行，但拼接不可行 | 同一项目第一套上限经豁免，六万可配四万，五万可配五万。仍有每项目平均限制
theorem withinProjectWitness :
 projectTwo true false 60000 40000 ∧ projectTwo true false 50000 50000 ∧
 ¬ projectTwo true false 60000 50000 := by decide

-- Four one-unit projects exhaust the program pool in the model. Slots
-- A and B are in Gateway Municipalities, C and D elsewhere. Only the
-- §33(e)(2) portfolio condition is switched off for the comparison.
structure Portfolio where
 a : Nat
 b : Nat
 c : Nat
 d : Nat
inductive Slot where
 | gatewayA | gatewayB | otherC | otherD
def atSlot (p : Portfolio) : Slot → Nat
 | .gatewayA => p.a
 | .gatewayB => p.b
 | .otherC => p.c
 | .otherD => p.d
def portfolio33 (share : Bool) (p : Portfolio) : Prop :=
 p.a ≤ 50000 ∧ p.b ≤ 50000 ∧ p.c ≤ 50000 ∧ p.d ≤ 50000 ∧
 p.a+p.b+p.c+p.d = 100000 ∧ (share = true → 2*(p.a+p.b) ≥ 100000)
abbrev projection33 (share : Bool) (slot : Slot) (x : Nat) :=
 ∃ p : Portfolio, portfolio33 share p ∧ atSlot p slot = x

--@ 20400 | 四个单单元候选项目的每个可得金额集合，在启用和删除门户市资金半数要求两种测试下都恰为零至五万美元 | 固定门户两户、其他两户、十万美元支出无余，零指未入选，单套无豁免，其他条件固定；删除一款是受控比较，非实际修法
theorem everySlot (share : Bool) (slot : Slot) (x : Nat) :
 projection33 share slot x ↔ x ≤ 50000 := by
 constructor
 · rintro ⟨p,h,rfl⟩
   unfold portfolio33 atSlot at *
   cases slot <;> simp_all
 · intro hx
   cases slot
   · exact ⟨⟨x,50000-x,x,50000-x⟩, by simp [portfolio33]; omega, rfl⟩
   · exact ⟨⟨50000-x,x,50000-x,x⟩, by simp [portfolio33]; omega, rfl⟩
   · exact ⟨⟨x,50000-x,x,50000-x⟩, by simp [portfolio33]; omega, rfl⟩
   · exact ⟨⟨50000-x,x,50000-x,x⟩, by simp [portfolio33]; omega, rfl⟩

--@ 20400 | 在同一四项目模型中，抽取门户市和非门户市各一个项目联合检查仍看不出份额条件，两个金额可任意组合 | 取第一、第三项目，各组内部对称。实际资格、预算、相互关联及房修估价均已外给
theorem crossProjection (share : Bool) (x y : Nat) :
 (∃ p : Portfolio, portfolio33 share p ∧ p.a = x ∧ p.c = y) ↔
 x ≤ 50000 ∧ y ≤ 50000 := by
 constructor
 · rintro ⟨p,h,rfl,rfl⟩
   exact ⟨h.1,h.2.2.1⟩
 · rintro ⟨hx,hy⟩
   exact ⟨⟨x,50000-x,y,50000-y⟩, by simp [portfolio33]; omega, rfl,rfl⟩

--@ 20400 | 只看两个非门户项目已经足以看出份额错漏。无此项时各五万内可任意拼接，有此项时合计至多五万 | 四个候选单单元项目全额分配十万美元，允许零，不存在第五项目或其他支出；份额按资金而非获益人数
theorem otherPair (share : Bool) (x y : Nat) :
 (∃ p : Portfolio, portfolio33 share p ∧ p.c = x ∧ p.d = y) ↔
 x ≤ 50000 ∧ y ≤ 50000 ∧ (share = true → x+y ≤ 50000) := by
 constructor
 · rintro ⟨p,h,rfl,rfl⟩
   cases share <;> simp [portfolio33] at h ⊢ <;> omega
 · rintro ⟨hx,hy,hxy⟩
   exact ⟨⟨50000-x,50000-y,x,y⟩, by cases share <;> simp [portfolio33] at hxy ⊢ <;> omega, rfl, rfl⟩

--@ 20400 | 两个门户项目各一万、另两项目各四万，单套和平均上限均通过，门户份额只有五分之一 | 四个项目合计十万，均为一套，无个别豁免，假设事实，不表示政府曾实施删除条件的制度
theorem fourWayCounterexample :
 portfolio33 false ⟨10000,10000,40000,40000⟩ ∧
 ¬ portfolio33 true ⟨10000,10000,40000,40000⟩ := by
 simp [portfolio33]

-- The SJC considered the disjunction in Schlesinger, 409 Mass. 514,
-- 517–522 (1991). Nelson, 446 Mass. 525, 536 (2006), states the test.
-- It is a necessary threshold and does not decide remedy or damages.
abbrev privacyDisjunctive (u substantial serious : Prop) := u ∨ substantial ∨ serious
abbrev privacyThreshold (u substantial serious : Prop) := u ∧ (substantial ∨ serious)

--@ 41738 | 将不合理、实质、严重误作三选一，比判例要求多放行的恰是不合理与强度达标只成立其中一项 | 第214章1B，取Schlesinger原告读法作对照，Nelson第536页确认必要条件。强度为实质或严重，三项均为外部判断，不自动决定责任与救济
theorem privacyXor (u substantial serious : Prop) :
 (privacyDisjunctive u substantial serious ∧ ¬ privacyThreshold u substantial serious) ↔
 (u ∧ ¬ substantial ∧ ¬ serious) ∨ (¬ u ∧ (substantial ∨ serious)) := by
 unfold privacyDisjunctive privacyThreshold
 grind

--@ 41738 | Schlesinger的零散办公推销电话经法院认定既不实质也不严重，不合理性留而不决仍足以排除门槛；原告的读法会让该问题决定结果 | 忠实保留未决输入，未断言侵扰合理。以该案强度判断为前提，没有从年均来电数推定通用阈值
theorem phoneCase (unreasonable : Prop) :
 ¬ privacyThreshold unreasonable False False ∧
 (privacyDisjunctive unreasonable False False ↔ unreasonable) := by
 simp [privacyThreshold, privacyDisjunctive]

--@ 41738 | 合理但严重的搜查与不合理却轻微的打扰分别走向错误析取的两个多收分支 | 两种情形为Schlesinger第518页说理方向的假设输入。搜查已满足宪法及其他合理性要求，不是对特定行为裁决
theorem pairedPrivacyErrors :
 privacyDisjunctive False True True ∧ ¬ privacyThreshold False True True ∧
 privacyDisjunctive True False False ∧ ¬ privacyThreshold True False False := by
 simp [privacyThreshold,privacyDisjunctive]

--@ 15754 41738 | 住房统计未经去标识并非当然跨过民事隐私门槛。报告格式本身不合且未达侵扰门槛的条件可分解为缺聚合或去标识，且缺不合理性或强度 | 议会未另指示，12月31日报告。仅比较61.06(2)与1B，保留其他适用保护。独立的侵扰判断不从资料形式自动推出
theorem confidentialityVsPrivacy (aggregate anonymous : Bool) (u s t : Prop) :
 (leg61 1231 false aggregate anonymous = false ∧ ¬ privacyThreshold u s t) ↔
 (aggregate = false ∨ anonymous = false) ∧ (¬ u ∨ (¬ s ∧ ¬ t)) := by
 cases aggregate <;> cases anonymous <;> simp [leg61,privacyThreshold] <;> grind

abbrev personal66 (traceable publicRecord excluded : Bool) :=
 traceable && !publicRecord && !excluded
abbrev external66 (authority consent entitled : Bool) :=
 authority || (consent && entitled)
--@ 15752 15755 26655 26656 | 即使受访者自愿回答，向外部人员提供可识别住房资料仍须另有授权，或有权访问者同意这次提供。一般收集同意不代替后者 | 限持有人向非雇员提供的普通路径，排除急诊、执照名单、本人请求等特别程序，资料可关联个人且不属公开记录或其他排除
theorem collectionNotConsent (authority consent entitled : Bool) :
 (personal66 true false false = true ∧ notice61 true true false true true = true ∧
   external66 authority consent entitled = false) ↔
 authority = false ∧ (consent = false ∨ entitled = false) := by
 cases authority <;> cases consent <;> cases entitled <;> decide

def dashboard (production controlled mobile downpayment otherIndividual : Bool) :=
 production && controlled && !(mobile || downpayment || otherIndividual)
--@ 20382 15749 15751 | 同一流动租金券可列入住房资料采集却被明文排除在资助仪表板外；项目券不因同属租金援助就触发流动券排除 | 明定计划内、机关管理、对照项目为受控的住房生产或保存资助，排除个人贷款，保密属性可另获隐去，不假定可公开家庭资料
theorem voucherDashboard :
 housingData false true true true = true ∧ dashboard true true true false false = false ∧
 dashboard true true false false false = true ∧ dashboard true true false true false = false ∧
 dashboard true true false false true = false := by decide

abbrev withheld29 (covered provenance secret commercial financial relates : Bool) :=
 covered && provenance && (secret || commercial || financial) && relates
--@ 20396 | 住房项目有公开资金字段时也不能从单位受补助推得整份企业文件公开或整卷保密，项目贷款中的相关商业或财务片段不必另证商业秘密 | 仅测第29条联邦社区开发整笔拨款经地方贷给营利实体方案，限定申请或受助企业经营或竞争资料和法列经办人；仪表板另按项目及属性审查
theorem commercialSlice (secret commercial financial related : Bool) :
 (withheld29 true true secret commercial financial related = true ∧
  ¬ withheld29 true true secret false false related = true) ↔
 secret = false ∧ related = true ∧ (commercial = true ∨ financial = true) := by
 cases secret <;> cases commercial <;> cases financial <;> cases related <;> decide

abbrev reports31 (governor generalCourt financeRequired financeIncluded
    comptroller waysMeans fairClerks fairChairs website : Bool) :=
 (governor && generalCourt && (!financeRequired || financeIncluded),
  comptroller && waysMeans, fairClerks && fairChairs && website)

--@ 20398 21962 20407 | 同一年度组织报告交州长与议会且补齐财政机关要求、审计长向两院拨款委员会交基金余额，仍可能遗漏基金活动成效报告的指定主席或网站 | 固定内容、期限齐备，第三项两院书记和住房联席委员会主席收件，公开为另项要求；分列不同主体，余额按年末口径
theorem threeAudiences :
 reports31 true true true true true true true false true = (true,true,false) ∧
 reports31 true true true false true true true true true = (false,true,true) ∧
 reports31 true true true true true false true true true = (true,false,true) ∧
 reports31 true true false false true true true true false = (true,true,false) := by decide

def fairOnTime (due filed posted : Bool) (date : Nat) :=
 !due || (filed && posted && decide (date ≤ 701))
--@ 20398 | 尚未轮到综合公平住房报告的年份，基金补充报告依然每年须交。一般年度组织报告和基金余额通报不能替代该项 | 同年以月日编码，报告分送两院书记和住房联席主席，网站另须公开且未给公开时限定日。基金余额另由审计长向拨款委员会报告
theorem annualSupplement (day : Nat) (submitted online : Bool) :
 (fairOnTime false submitted online day = true ∧ fairOnTime true submitted online day = false) ↔
 submitted = false ∨ online = false ∨ day > 701 := by
 cases submitted <;> cases online <;> simp [fairOnTime]

--@ 20398 20400 20401 | 同日分别完整提交健康住宅计划、资金支出与公平住房基金补充报告时，只有公平住房项仍守期的日期恰为七月一日 | 固定同年均应报告，提交时点取合法日期、各收件机关及网站齐备，不把健康住宅项目统计当基金开支明细
theorem adjacentReporting (md : Nat) :
 (fairOnTime true true true md = true ∧ ¬ md ≤ 630 ∧
  ((md / 100 = 6 ∧ md % 100 ≤ 30) ∨ (md / 100 = 7 ∧ 1 ≤ md % 100))) ↔ md = 701 := by
 simp [fairOnTime]
 omega

def gift34 (purpose privateGift conditional recourse : Bool) :=
 purpose && (!privateGift || (!conditional && !recourse))
--@ 20408 20401 | 一般可受赠不等于可把附条件或有追索权的私人捐款计入健康住宅基金；公平住房基金条文未重述这两项 | 固定符合机关职责、解决宜居问题、私人组织或个人赠款，只比明列门槛。不同用途基金不得挪用，未推定其他基金必须接受
theorem earmarkedGift (conditions recourse : Bool) :
 (gift34 true false conditions recourse = true ∧ gift34 true true conditions recourse = false) ↔
 conditions = true ∨ recourse = true := by
 cases conditions <;> cases recourse <;> decide

-- General Laws, chapter 23B. Conditions below intentionally keep the
-- separate programs, authorities and document types apart.
abbrev gateway33 (population : Nat) (lowerIncome lowerDegree : Bool) :=
 35000 < population ∧ population < 250000 ∧ lowerIncome = true ∧ lowerDegree = true
--@ 20339 20400 | 门户市资金比例所引用的定义严格排除三万五千和二十五万两个端点，收入及学士以上比例须同时低于州平均 | 纯分类输入，统计来源及统计期另核，不依此替换行政认定。楼在该市，非仅服务该地
theorem endpointsGateway (n : Nat) (i d : Bool) :
 ((35000 ≤ n ∧ n ≤ 250000 ∧ i = true ∧ d = true) ∧ ¬ gateway33 n i d) ↔
 (n = 35000 ∨ n = 250000) ∧ i = true ∧ d = true := by
 unfold gateway33
 grind

def seasonal (islands barnstable berkshire : Bool) (pct : Nat) :=
 islands || (barnstable && decide (3500 < pct)) || (berkshire && decide (4000 < pct))
--@ 20399 | 相同季节住房占比只触发巴恩斯特布尔而不触发伯克希尔强制指定的区间为高于百分之三十五到百分之四十含上端 | 百分点以基点计，按法列咨询后核定的比率；Dukes和Nantucket另行自动指定，仍应由地方立法机构投票接受或否决，保留其他酌定与豁免
theorem seasonalGap (pct : Nat) :
 (seasonal false true false pct = true ∧ seasonal false false true pct = false) ↔
 3500 < pct ∧ pct ≤ 4000 := by simp [seasonal]

--@ 20399 | 季节性社区的全年住宅须主要居所满十月，适价所用收入上限严格排除相等，两个测试不能替代 | 仅测主要居所的居住月份和收入输入。实际可负担性、主管副职经咨询设定额度以及地方决定均已外给
theorem seasonalResidence (months income limit : Nat) :
 ((10 ≤ months ∧ income ≤ limit) ∧ ¬ (10 ≤ months ∧ income < limit)) ↔
 10 ≤ months ∧ income = limit := by omega

abbrev waterEligibility (owner fuel : Bool) (income poverty : Nat) :=
 owner = true ∧ (2*income < 3*poverty ∨ fuel = true)
--@ 20390 | 在联邦贫困线百分之一百五十恰好相等时，业主仍可依一户两户供暖补助资格分支进入，收入路径单独不足 | 同一非负年额，两分支均限业主，拨款和其他申请条件另给，非自动发放
theorem separateFuel (owner fuel : Bool) (i line : Nat) (atLimit : 2*i = 3*line) :
 waterEligibility owner fuel i line ↔ owner = true ∧ fuel = true := by
 simp [waterEligibility, atLimit]

abbrev waterCaps (bill award total available admin appropriation : Nat) :=
 4*award ≤ bill ∧ total ≤ available ∧ 10*admin ≤ appropriation
--@ 20390 | 单户给付恰四分之一且行政费恰十分之一仍可能超福利拨款。可用福利款、总拨款、年度账单分别为基数 | 行政比例已认定合理，例中总拨款一千、福利款九百，其他家庭给付外给，未推定必须开足行政费用
theorem waterBudgets :
 waterCaps 400 100 900 900 100 1000 ∧ ¬ waterCaps 400 100 901 900 100 1000 ∧
 ¬ waterCaps 400 101 900 900 100 1000 ∧ ¬ waterCaps 400 100 900 900 101 1000 := by
 unfold waterCaps; decide

abbrev localBoard (n elected appointed willing poor : Nat) :=
 3*(elected + appointed) = n ∧ (0 < appointed → 3*willing < n) ∧
 elected ≤ willing ∧ n ≤ 3*poor ∧ elected+appointed+poor ≤ n
--@ 20388 | 十二席中三名民选加一名任命官员与至少四名贫困居民代表能满足数字要求的前提，是合理可得且愿任的民选者恰好三名 | 一人一席，已核现职或代表、民主遴选和剩余社区群体资格，任命官员专指填补人数，不将可计入误为必须任命
theorem appointmentFallback (available poor : Nat) :
 localBoard 12 3 1 available poor ↔ available = 3 ∧ 4 ≤ poor ∧ poor ≤ 8 := by
 unfold localBoard
 omega

abbrev quarter (units lowAtEntry : Nat) :=
 2 ≤ units ∧ lowAtEntry ≤ units ∧ units ≤ 4*lowAtEntry
--@ 20391 20393 | 非合作社出租项目在合同期间每一时点按初始入住低收入计算，恰好两套合格时总套数为二至八，九套时两套不再够 | 每时点取当前出租且初始入住时合格的套数。仅测至少两套与四分之一的必要条件，贷款可行性及持续符合另核
theorem entryShare (n : Nat) :
 quarter n 2 ↔ 2 ≤ n ∧ n ≤ 8 := by unfold quarter; omega

abbrev loan27 (designated mixed minimum needed fundingCheck security : Bool)
    (units low : Nat) := (designated = true ∨ mixed = true) ∧
 minimum = true ∧ needed = true ∧ fundingCheck = true ∧ security = true ∧ quarter units low
--@ 20391 20393 | 不能把第26条的混合收入及改善衰败地区两项政策目标写成第27条两项并列必备条件；误读会漏掉只满足一路的项目 | 对照受资助建设目标的误译，未从政策本身创造资格。给定贷款最小必要、住房需求、资金来源评估与有效担保，八套中两套初住合格
theorem alternativeAreas (area mixed : Bool) :
 (loan27 area mixed true true true true 8 2 ∧ ¬ (area = true ∧ mixed = true)) ↔
 area ≠ mixed := by
 cases area <;> cases mixed <;> simp [loan27, quarter]

--@ 20391 20393 | 忽略获准扣除会把原属低收入家庭错分到上限以上，差集为总收入超过上限但不超上限加扣除额 | 普通租赁初住，扣除由部门就非配偶被扶养人及医疗核定且不超总额。高于低收入上限不自动属中收入
theorem deductions (gross allowed top : Nat) (valid : allowed ≤ gross) :
 (gross - allowed ≤ top ∧ ¬ gross ≤ top) ↔
 top < gross ∧ gross ≤ top + allowed ∧ allowed ≤ gross := by omega

--@ 20394 15831 15832 | HousingWorks的半英里交通偏好含线路，不能借此直接禁止附属住宅额外车位。线路进圈而所有法定车站在圈外时两指标不同 | 限基础设施服务地点与地块最近点重合、适格站点已穷尽，车位仅一个。偏好不等于资助，其他偏好另计
theorem routeNotStation (station route : Nat) :
 ((station ≤ 2640 ∨ route ≤ 2640) ∧ exceedsParking station 1 = false) ↔
 route ≤ 2640 ∧ 2640 < station := by
 unfold exceedsParking
 split <;> simp_all <;> omega

--@ 20394 | 主管可在开放期外酌给项目不足以替代每年至少一次公开征集。把开放期限当成拨款唯一窗口会误拒合法的期外授权 | 仅查征集和授权时段，给定符合条件、公开采购已核。无期外授权的场景不作当然禁止推论
theorem outsideAward (calls : Nat) (inside special : Bool) :
 ((1 ≤ calls ∧ (inside = true ∨ special = true)) ∧ ¬ (1 ≤ calls ∧ inside = true)) ↔
 1 ≤ calls ∧ inside = false ∧ special = true := by
 cases inside <;> cases special <;> simp <;> omega

def localAdvance (finance site need likely : Bool) (optionOrDeposit permission : Bool) :=
 finance && site && need && likely && (optionOrDeposit || permission)
--@ 20384 | 开发前无息垫款中购买选择权或合同订金不同于直接支付购买价，后者另须事前批准；两路仍须融资、适址、需求及低收入用途认定 | 已获拨款和合格地方机关，限本条列举支付分支。不得把垫款视为赠款，后续按指定债券或票据收益偿还
theorem advancePurpose (f s n l permission : Bool) :
 (localAdvance f s n l true permission = true ∧ localAdvance f s n l false permission = false) ↔
 f = true ∧ s = true ∧ n = true ∧ l = true ∧ permission = false := by
 cases f <;> cases s <;> cases n <;> cases l <;> cases permission <;> decide

def serviceRecord (designation revoked filed revokeSent : Bool) :=
 (designation && !revoked, (!designation || filed) && (!revoked || revokeSent))
--@ 20410 21325 | 住房债券事项授权后又已撤销时，授权备案并不替代撤销通知，当前授权状态与备案完整性须分列 | 给定能依法受托的办公室官员，以秘书正式生效的授撤事实为输入。仅检第9条向州务卿书面备案及撤销通知，不判断未通知对第三人信赖的效力
theorem revocationRecord :
 serviceRecord true false false false = (true,false) ∧
 serviceRecord true true true false = (false,false) ∧
 serviceRecord true true true true = (false,true) := by decide

abbrev readAsNew (legislation contextOverride oldAgency : Bool) :=
 legislation && !contextOverride && oldAgency
--@ 20383 21325 31493 15536 | 对旧机构称谓的一般替代条文明列一般法与特别法，不能仅靠该句就机械改写铅害贷款旧规章的机构名 | 以原法DHCD或社区事务部为旧称，仅检查自动替代条件。197E已直接写新机关，其他过渡效力或授权仍可成立
theorem referenceScope (exception old : Bool) :
 (readAsNew true exception old = true ∧ readAsNew false exception old = false) ↔
 exception = false ∧ old = true := by simp [readAsNew]

--@ 20409 21325 | 只套用第8条列举的特别职位排除而漏掉第6A章副职和部门负责人排除，会多要求其适用章31 | 仅测第8条一般句及第二款职务和6A第16G½(b)的专门任免排除。特别职位指第二款任命，其他法律排除外给，非顾问
theorem appointedRoles (head specialOffice otherException : Bool) :
 ((otherException = false ∧ specialOffice = false) ∧
  ¬ (otherException = false ∧ specialOffice = false ∧ head = false)) ↔
 head = true ∧ specialOffice = false ∧ otherException = false := by
 cases head <;> cases specialOffice <;> cases otherException <;> decide

--@ 20406 | 残障住房联合工作组按法定类别满编八席，其中残障社群和生产管理专家各两名都必须不是州雇员 | 各席由不同个人担任，三类员工合计四席，其他任命资格和事先咨询均已满足。并未认定融资机构雇员必为州雇员
theorem taskForce (community experts : Nat) (communityEmployee expertEmployee : Bool) :
 ((1+1+2+community+experts=8 ∧ community ≥ 2 ∧ experts ≥ 2) ∧
  ¬ (community=2 ∧ experts=2 ∧ communityEmployee=false ∧ expertEmployee=false)) ↔
 community=2 ∧ experts=2 ∧ (communityEmployee=true ∨ expertEmployee=true) := by
 cases communityEmployee <;> cases expertEmployee <;> simp <;> omega

abbrev appeal40 (denied conditioned uneconomic : Bool) (elapsed : Nat) :=
 (denied = true ∨ (conditioned = true ∧ uneconomic = true)) ∧ elapsed ≤ 20
--@ 20405 24777 | 对已批准但附条件的综合许可，必须达到建造或经营不经济才进入申请人复审；错误地把批准一律排除会漏掉二十日内的该分支 | 已递合格说明，按通知日后起算，排除其他顺延和特别程序。住房上诉委员会听取不等于获胜
theorem committeeEntry (bad : Bool) (days : Nat) :
 (appeal40 false true bad days ∧ ¬ appeal40 false false bad days) ↔
 bad = true ∧ days ≤ 20 := by simp [appeal40]

--@ 20405 24777 | 五人委员会全员投票至少三票。双方有效同意延期后裁决可跨三十日时限，但仍须通知秘书说明理由 | 假定三名由秘书任命、另两名由州长任命且专席资格齐备，受理和听证及时，agreed指有效延期覆盖例中裁决日，例中只考虑已延期的通知义务，未将延期等同不通知
theorem extendedDecision (votes elapsed : Nat) (agreed notice : Bool) (valid : votes ≤ 5) :
 ((2*votes > 3+2 ∧ (elapsed ≤ 30 ∨ agreed = true)) ∧
   ¬ (elapsed ≤ 30 ∨ (agreed = true ∧ notice = true))) ↔
 3 ≤ votes ∧ votes ≤ 5 ∧ 30 < elapsed ∧ agreed = true ∧ notice = false := by
 cases agreed <;> cases notice <;> simp <;> omega

-- Section 36 uses a different program from Healthy Homes. The effective
-- dates and the distinction between designation and completed-project
-- credit approval matter to what can be concluded.
abbrev conversion36 (units market years : Nat) (priorOffice primary : Bool) :=
 units ≥ 2 ∧ market ≤ units ∧ 5*market ≥ 4*units ∧ years ≥ 5 ∧
 priorOffice = true ∧ primary = true
--@ 20403 | 商转住项目六套至少五套市价，同时要求改造前符合办公出租或可出租及启用满五年。四套市价加满五年也不足 | 主要为住宅，先前非住宅不动产及改造条件均已核，2026年合格窗口，仅判定义输入
theorem conversionThreshold (market years : Nat) :
 conversion36 6 market years true true ↔ 5 ≤ market ∧ market ≤ 6 ∧ 5 ≤ years := by
 unfold conversion36
 simp
 omega

abbrev eligibleCredit (certified approved : Bool) (notice taxYear cost amount : Nat) :=
 certified = true ∧ approved = true ∧ notice = taxYear ∧ 10*amount ≤ cost
--@ 20403 23312 23618 | 完整方案满九十日未处理所涉项目认可不能当税惠获批。即便后来独立获批，年度取书面完工通知年，买地价不得充开发成本 | 个人或企业各自合格、其他资格及细项限制已核，独立授权另作输入，金额同单位。2025至2029内测试，未把十分之一当必须核给的固定比例
theorem taxIsSeparate :
 ¬ eligibleCredit false false 2026 2026 1000000 100000 ∧
 ¬ eligibleCredit true false 2026 2026 1000000 100000 ∧
 ¬ eligibleCredit true true 2027 2026 1000000 100000 ∧
 eligibleCredit true true 2027 2027 1000000 100000 ∧
 ¬ eligibleCredit true true 2027 2027 1000000 100001 := by
 unfold eligibleCredit
 decide

--@ 20403 23312 23618 | 将购置价并入可抵免成本造成的误放金额恰为法定成本十分之一以上而不超错误计算上限 | 开发成本由主管认定且已分配给项目全部住宅，固定2026完工通知和同年授权，其他上限不拘束，分别测试个人与企业规则
theorem purchaseInflation (cost purchase credit : Nat) :
 (eligibleCredit true true 2026 2026 (cost+purchase) credit ∧
  ¬ eligibleCredit true true 2026 2026 cost credit) ↔
 cost < 10*credit ∧ 10*credit ≤ cost+purchase := by
 simp [eligibleCredit]
 omega

end MA.Assistance51
#print axioms MA.Assistance51.fourDwelling
#print axioms MA.Assistance51.octoberDifference
#print axioms MA.Assistance51.oneDay
#print axioms MA.Assistance51.beforeCompletion
#print axioms MA.Assistance51.familyAndDebt
#print axioms MA.Assistance51.signalGap
#print axioms MA.Assistance51.contrastingDocuments
#print axioms MA.Assistance51.aggregateLimit
#print axioms MA.Assistance51.signingOrder
#print axioms MA.Assistance51.distinctRemedies
#print axioms MA.Assistance51.floorLimit
#print axioms MA.Assistance51.floorEquivalent
#print axioms MA.Assistance51.lotVsDwelling
#print axioms MA.Assistance51.tangentLot
#print axioms MA.Assistance51.specialPermit
#print axioms MA.Assistance51.historicLimits
#print axioms MA.Assistance51.oldCondition
#print axioms MA.Assistance51.petitionFromReceipt
#print axioms MA.Assistance51.copiedCounsel
#print axioms MA.Assistance51.rebuildTime
#print axioms MA.Assistance51.issuedGuide
#print axioms MA.Assistance51.differentWaivers
#print axioms MA.Assistance51.timingFailure
#print axioms MA.Assistance51.coveredPaint
#print axioms MA.Assistance51.oddRiskFloor
#print axioms MA.Assistance51.ratingLead
#print axioms MA.Assistance51.dualSubmission
#print axioms MA.Assistance51.noticeCity
#print axioms MA.Assistance51.mayorAndCouncil
#print axioms MA.Assistance51.voucherGate
#print axioms MA.Assistance51.asksAndAnswers
#print axioms MA.Assistance51.optionalFields
#print axioms MA.Assistance51.incomeOverlap
#print axioms MA.Assistance51.collectVsReport
#print axioms MA.Assistance51.differentAudiences
#print axioms MA.Assistance51.reportConjunction
#print axioms MA.Assistance51.extendedInvestment
#print axioms MA.Assistance51.partnerBand
#print axioms MA.Assistance51.quotaCeil
#print axioms MA.Assistance51.plans68
#print axioms MA.Assistance51.lateKnowledge
#print axioms MA.Assistance51.copying68
#print axioms MA.Assistance51.thousandGate
#print axioms MA.Assistance51.creditConservation
#print axioms MA.Assistance51.healthyAtEighty
#print axioms MA.Assistance51.singleInstrumentFailure
#print axioms MA.Assistance51.priorityBoundary
#print axioms MA.Assistance51.healthyWitness
#print axioms MA.Assistance51.beforeForgiveness
#print axioms MA.Assistance51.annualNotMean
#print axioms MA.Assistance51.singletonRedundant
#print axioms MA.Assistance51.twoUnitChange
#print axioms MA.Assistance51.withinProjectWitness
#print axioms MA.Assistance51.everySlot
#print axioms MA.Assistance51.crossProjection
#print axioms MA.Assistance51.otherPair
#print axioms MA.Assistance51.fourWayCounterexample
#print axioms MA.Assistance51.privacyXor
#print axioms MA.Assistance51.phoneCase
#print axioms MA.Assistance51.pairedPrivacyErrors
#print axioms MA.Assistance51.confidentialityVsPrivacy
#print axioms MA.Assistance51.collectionNotConsent
#print axioms MA.Assistance51.voucherDashboard
#print axioms MA.Assistance51.commercialSlice
#print axioms MA.Assistance51.threeAudiences
#print axioms MA.Assistance51.annualSupplement
#print axioms MA.Assistance51.adjacentReporting
#print axioms MA.Assistance51.earmarkedGift
#print axioms MA.Assistance51.endpointsGateway
#print axioms MA.Assistance51.seasonalGap
#print axioms MA.Assistance51.seasonalResidence
#print axioms MA.Assistance51.separateFuel
#print axioms MA.Assistance51.waterBudgets
#print axioms MA.Assistance51.appointmentFallback
#print axioms MA.Assistance51.entryShare
#print axioms MA.Assistance51.alternativeAreas
#print axioms MA.Assistance51.deductions
#print axioms MA.Assistance51.routeNotStation
#print axioms MA.Assistance51.outsideAward
#print axioms MA.Assistance51.advancePurpose
#print axioms MA.Assistance51.revocationRecord
#print axioms MA.Assistance51.referenceScope
#print axioms MA.Assistance51.appointedRoles
#print axioms MA.Assistance51.taskForce
#print axioms MA.Assistance51.committeeEntry
#print axioms MA.Assistance51.extendedDecision
#print axioms MA.Assistance51.conversionThreshold
#print axioms MA.Assistance51.taxIsSeparate
#print axioms MA.Assistance51.purchaseInflation
