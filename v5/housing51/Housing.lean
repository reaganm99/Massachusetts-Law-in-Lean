import Std
namespace MA.Housing51

structure Early where
  preparing : Bool := true
  classifiedAfterHearing : Bool := true
  ownersNotified : Bool := true
  publication : Nat := 0
  hearing : Nat := 20
  federalLoanExecuted : Bool := true
  department : Bool := true
  municipal : Bool := true
  determinationPublished : Nat := 22
  determinationMailed : Nat := 25
def Early.ready (r : Early) :=
 r.preparing && r.classifiedAfterHearing && r.ownersNotified &&
 r.federalLoanExecuted && r.department && r.municipal &&
 decide (r.publication+20 ≤ r.hearing) &&
 decide (r.hearing ≤ min r.determinationPublished r.determinationMailed)
def lastFrozen (publication mail : Nat) := max publication mail + 30
def Early.openAt (r : Early) (t : Nat) := r.ready && decide (lastFrozen r.determinationPublished r.determinationMailed < t)
def reviewWindow (publication t : Nat) := publication < t ∧ t ≤ publication+30
--@ 33395 | 只要有一项通知较晚，禁取期间按较晚通知延续，挑战期间仍从决定公告起算 | 双通知均有效且已作，整日结束后始准取得，按次日起三十整日，末日非假日，下同
theorem twoEnds (pub mail : Nat) :
 lastFrozen pub mail - (pub+30) = mail - pub := by unfold lastFrozen;omega
--@ 33395 | 仍可申请纠错的日期不可能已过双通知等待期 | 受侵害者就决定法律错误向萨福克郡开庭的指定法院走特别令状路径，不涉及自动停止执行
theorem noOverlap (r : Early) (t : Nat) (h : reviewWindow r.determinationPublished t) :
 r.openAt t = false := by
 unfold reviewWindow at h
 have q : ¬ lastFrozen r.determinationPublished r.determinationMailed < t := by unfold lastFrozen; omega
 simp [Early.openAt,q]
--@ 33395 | 存在既不能依本款及时挑战又未过禁取期的公告后日期，当且仅当挂号通知晚于决定公告 | 不把等待本身当成延长申请权，实际送达和法定顺延另核
theorem gap (pub mail : Nat) :
 (∃ t, pub<t ∧ ¬reviewWindow pub t ∧ t ≤ lastFrozen pub mail) ↔ mail>pub := by
 unfold lastFrozen reviewWindow
 constructor
 · rintro ⟨t,h,k,m⟩;omega
 · intro h; exact ⟨pub+31,by omega,by omega,by omega⟩
--@ 33395 | 听证报纸公告满二十日、决定公告后三日挂号的具体路径区分两次通知及等待末日 | 记录权利人均先获听证挂号通知，听证后确定属于法定三类之一，联邦临时贷款已签
theorem twoNotices :
 ({} : Early).openAt 55 = false ∧ ({} : Early).openAt 56 = true ∧
 ({publication:=1} : Early).openAt 56 = false ∧
 ({federalLoanExecuted:=false} : Early).openAt 56 = false ∧
 ({municipal:=false} : Early).openAt 56 = false := by decide
def landGate (location approvalNotified : Bool) (r : Early) (t : Nat) :=
 (location, approvalNotified || r.openAt t)
--@ 33395 33396 | 确定地点后可先求有条件控制，不因此取得无条件买地授权；提前取得例外与获批通知各能打开第二道门 | 仅属项目所需范围，普通批准及通知合并输入，例外分支仅审第四十七条列举取得方式，规章估价另计
theorem optionSeparate :
 landGate true false {} 52 = (true,false) ∧ landGate true false {} 56 = (true,true) ∧
 landGate true true {federalLoanExecuted:=false} 52 = (true,true) := by decide
def indemnity (eligible : Bool) (outstanding newLoss valuation : Nat) :=
 eligible=true ∧ 25*(outstanding+newLoss) ≤ valuation
--@ 33348 33395 | 当期合计的未占额度由均衡估值减去既有负担的二十五倍决定 | 以原始估计额计量，同一市镇且既有协议未超限，前置为第四十七条拟取得或清拆土地未作更新用途的损失协议
theorem capacity (old add valuation : Nat) (h : 25*old ≤ valuation) :
 indemnity true old add valuation ↔ 25*add ≤ valuation - 25*old := by simp only [indemnity,true_and];omega
--@ 33348 33395 | 单笔均不过百分之四仍可能不能叠加，既有协议退出后同笔可过，恰四允许 | 仅测准入上界，不判损失实际已发生或政府须担保
theorem aggregate :
 indemnity true 0 3 100 ∧ indemnity true 0 2 100 ∧
 ¬indemnity true 3 2 100 ∧ indemnity true 2 2 100 ∧ ¬indemnity false 0 2 100 := by
 unfold indemnity;decide


structure Filing where
  january : Bool
  inconvenient : Bool
  priorApproval : Bool
  auditorCopy : Bool
  deptCopy : Bool := true
  mayorCopy : Bool := true
def Filing.cmr (f : Filing) := f.deptCopy && f.mayorCopy && (f.january || (f.inconvenient && f.priorApproval))
def Filing.gl (f : Filing) := f.deptCopy && f.mayorCopy && f.auditorCopy && f.january
--@ 33401 15534 | 城市年度报告若按州法向三个机关在一月均已报送，亦满足规章列出的月份和收件人 | 年度活动收支报告内容齐，法定格式符合联邦要求，市长路径，一次报送同时送达，下同
theorem stronger (f : Filing) (h : f.gl = true) : f.cmr = true := by
 simp [Filing.gl] at h
 simp [Filing.cmr,h.1.1.1,h.1.1.2,h.2]
--@ 33401 15534 | 通过规章报送测试但未满足州法的充要条件是共同收件人均有副本，且一月漏州审计长或经许可在其他月份才报送 | 后一项还须一月不便，未断言依规可免法律义务
theorem filingDifference (f : Filing) :
 (f.cmr && !f.gl) = (f.deptCopy && f.mayorCopy &&
  ((f.january && !f.auditorCopy) || (!f.january && f.inconvenient && f.priorApproval))) := by
 rcases f with ⟨a,b,c,d,e,g⟩
 cases e <;> cases g <;> cases a <;> cases d <;> simp [Filing.cmr,Filing.gl]
--@ 33401 15534 | 获准推迟至二月即使三方均收到仍未于一月报送，反之一月漏审计长只欠法定收件人 | 同一份年度报告，规章列举遗漏没有禁止额外发送
theorem twoFailures :
 let feb : Filing := ⟨false,true,true,true,true,true⟩
 let jan : Filing := ⟨true,false,false,false,true,true⟩
 feb.cmr = true ∧ feb.gl = false ∧ jan.cmr = true ∧ jan.gl = false ∧
 ({jan with auditorCopy:=true}).gl = true ∧ ({feb with priorApproval:=false}).cmr = false := by decide
--@ 33401 15534 | 只在二月提交同一份必报年报不可能同时完成一月义务，一月已报再另交补充报告则相容 | 第二份为部门另行要求的报告且按时提交，未把一月不便当一月无法履行
theorem compatibleExtra (f : Filing) (h : f.january = false) :
 f.gl = false ∧ (∃ a : Filing, a.gl = true ∧ a.cmr = true ∧ f.january = false) := by
 refine ⟨by simp [Filing.gl,h], ⟨⟨true,false,false,true,true,true⟩, rfl,rfl,h⟩⟩
def keepThrough (complete claims : Nat) := max (complete+7) (claims+3)
--@ 15534 | 全部索赔终局比项目完成晚四年以上才实际延长七年基线，延长年数恰为超出部分 | 同月同日周年，全部索赔均已终结，未决时不用本式推算销毁日
theorem recordTail (complete claims : Nat) :
 keepThrough complete claims - (complete+7) = claims - (complete+4) ∧
 (complete + 7 < keepThrough complete claims ↔ complete+4<claims) := by unfold keepThrough;omega
def exceptional (wide catastrophe economy publicBenefit : Bool) :=
 if wide then (catastrophe || economy) && publicBenefit else catastrophe || (economy && publicBenefit)
def waive (wide catastrophic economic benefit filed conflict : Bool) :=
 filed && !conflict && exceptional wide catastrophic economic benefit
--@ 15535 | 第三项公共利益证据只管第二项或同时管第一项，条件差异恰为灾难严重困难且公共利益证据不足 | 仅测实体连接词，第二项含当地三种状况之一，独立书面举证义务仍在
theorem conjunctionScope (c e b : Bool) :
 (exceptional false c e b && !exceptional true c e b) = (c && !b) := by
 cases c <;> cases e <;> cases b <;> decide
--@ 33401 15534 15535 | 即使有灾难和特殊公共利益，只要豁免与强制州法抵触，主任的一般豁免两读均不打开 | 以免除一月法定报告义务确属冲突为前提，未将特殊改月许可直接等同一般豁免
theorem mandatoryStatute (wide c e b f : Bool) :
 waive wide c e b f true = false ∧ waive wide true false true true false = true := by
 cases wide <;> simp [waive,exceptional]
def grandfather (application ongoing preexisting : Bool) := (application || ongoing, preexisting)
--@ 15529 15535 | 在建项目受规章管辖与旧豁免继续有效可并存，新请求不能靠过渡条自动取得效力 | 以2018年4月20日仍有效之批准条件或豁免为准，不推定日期前提出便有效，法定强制义务另核
theorem existingWaiver :
 grandfather false true true = (true,true) ∧ grandfather true false false = (true,false) ∧
 waive true true false false true false = false := by decide
def protections (permanent veteran : Bool) (months actual : Nat) :=
 (permanent && decide (actual ≥ 6), veteran && decide (months ≥ 36))
def seniorityOK (allVets initialPeer initialEmployee : Nat) :=
 allVets=1 ∧ initialPeer < initialEmployee
--@ 33401 | 同城由住房局转任者抵入工龄后可先获六个月保护，后获退伍军人三年特别保护 | 未分类永久职位且两段均实际履职、资格相同，已满六个月的时点之后，任职年限按完整十二个月年度计算
theorem transferred :
 protections true true (4+2) (4+2) = (true,false) ∧
 protections true true (4+32) (4+32) = (true,true) ∧
 protections false true 36 36 = (false,true) := by decide
--@ 33401 | 两个同组同类职位因经费裁减一人，保留非受保护者时不能裁受保护者，两人均受特别保护才按原任命倒序 | 被测者为已满三年的退伍军人，任命时间不同，全员受保护标记为一，仍须第三十一章程序
theorem inverseAppointment (a b : Nat) (h : a < b) :
 seniorityOK 1 a b ∧ ¬seniorityOK 1 b a ∧ ¬seniorityOK 0 a b := by unfold seniorityOK;omega


inductive Use | other | someBusiness | primarilyBusiness deriving DecidableEq
def routing (use : Use) := (use != .other, use == .primarilyBusiness)
--@ 33396 15530 | 含工商业用途即通知，只有主要或专属工商业开发才须转交职责并书面告知申请方 | 工商业包括工业，规章一般署名须结合特别转交条款，未自行设定主要比例
theorem distinctOffices :
 routing .other = (false,false) ∧ routing .someBusiness = (true,false) ∧
 routing .primarilyBusiness = (true,true) := by decide
def request (written institutional : Bool) (taxable filed : Nat) :=
 written && decide (filed ≤ 10) && (institutional || decide (25 ≤ taxable))
--@ 33396 | 无合资格机构请求时第二十五名应税居民恰在头十日书面申请才使州层听证由裁量转强制 | 从提交次日计，人数为本地不重复的参与请求者；不是项目自行举行的首轮市级听证
theorem petitionThreshold (n t : Nat) (h : 0<t) :
 (request true false (n+1) t && !request true false n t) = true ↔ n=24 ∧ 1 ≤ t ∧ t≤10 := by
 simp [request];omega
--@ 33396 | 市长书面请求与居民联署是独立入口，口头联署或第十一日均不足以强制 | 机构限更新局、本市市长或市议会、当地镇委员，未强制仍可举行
theorem publicRequest :
 request true true 0 10 = true ∧ request false false 25 10 = false ∧
 request true false 25 11 = false ∧ request true false 25 10 = true := by decide
def writtenDecision (submitted response : Nat) (inWriting approved reasons : Bool) :=
 inWriting && (approved || reasons) && decide (submitted ≤ response ∧ response ≤ submitted+60)
--@ 33396 | 申请听证的十日与部门书面决定的六十日同从提交计算，末日申请仍仅余五十日 | 符合条件的请求第十日到，未设暂停或自动批准，拒绝必须书面说明理由
theorem simultaneousClock (s : Nat) :
 writtenDecision s (s+10+50) true false true = true ∧
 writtenDecision s (s+10+51) true true false = false ∧
 writtenDecision s (s+60) true false false = false := by simp [writtenDecision] <;> omega
structure Finding where
  boardExists : Bool := true
  boardFinds : Bool := true
  concurs : Bool := true
  ownFinding : Bool := false
  privateAloneFails : Bool := true
  privateOpportunity : Bool := true
  soundFinance : Bool := true
  area : Bool := true
  complete : Bool := true
  relocationApproved : Bool := true
def Finding.ok (f : Finding) :=
 (if f.boardExists then f.boardFinds && f.concurs else f.ownFinding) &&
 f.privateAloneFails && f.privateOpportunity && f.soundFinance && f.area && f.complete && f.relocationApproved
def packageGate (cityHearing mapNotice cityApproval counsel participation endDate otherDocs : Bool) :=
 cityHearing && mapNotice && cityApproval && counsel && participation && endDate && otherDocs
inductive Result | missing | conditional | regular deriving DecidableEq
def stage (f : Finding) (docs mepa : Bool) := if docs && f.ok then
 (if mepa then Result.regular else .conditional) else .missing
--@ 33396 15530 | 已有法定规划委员会且其未认定时，主管机关单独发现不能替代委员会认定；无该委员会可独立认定 | 认定包括本地调查与全域规划一致性，下同。缺项仅指未满足模型门槛
theorem boardAbsent :
 stage {boardFinds:=false,ownFinding:=true} true true = .missing ∧
 stage {boardExists:=false,boardFinds:=false,ownFinding:=true} true true = .regular ∧
 stage {boardExists:=false} true true = .missing := by decide
--@ 33393 33396 33399 15530 | 私营独力不足和给予私营更新最大机会同时为审批所需，立法目的和可行范围要求并未择一 | 模拟个案第48条两发现，既有政府权力或补助须纳入反事实，其他全部认定及材料已具备
theorem enterprise (insufficient opportunity : Bool) :
 stage {privateAloneFails:=insufficient, privateOpportunity:=opportunity} true true = .regular ↔
 insufficient = true ∧ opportunity = true := by cases insufficient <;> cases opportunity <;> decide
--@ 33396 15530 | 仍待环境审查可获附条件批准，未批迁移计划不得直接类推 | 规章一般部门路径，环境审批全完与明确未完且无一期豁免两端，排除复杂分期情形
theorem preconditions :
 stage {} true false = .conditional ∧ stage {} true true = .regular ∧
 stage {relocationApproved:=false} true false = .missing := by decide
--@ 15530 33396 | 州级听证请求未达标准不能补掉地方听证；其余材料齐备仍不能略去历史委员会地图通知、结束日或实质公众参与 | 市议会依法通知后举行，材料各项独立，地图通知属于程序测试，未判决遗漏后果
theorem participation :
 request true false 24 2 = false ∧
 stage {} (packageGate false true true true true true true) true = .missing ∧
 stage {} (packageGate true false true true true true true) true = .missing ∧
 stage {} (packageGate true true true true false true true) true = .missing ∧
 stage {} (packageGate true true true true true false true) true = .missing := by decide
def supporting (clearance spot rehab obsolete necessary spotNecessary feasible adaptable vitality : Bool) :=
 (!clearance || (obsolete && necessary)) && (!spot || spotNecessary) &&
 (!rehab || (feasible && adaptable && vitality))
--@ 33393 33394 15530 | 可同时提出修复及局部清拆，但修复可行不说明个别清拆必要，缺少长期复苏依据亦不足 | 同一项目不同地块，建筑功能过时等法定三情之一及范围必要已证，局部按额外要求审查
theorem mixedPlan (spot vitality : Bool) :
 supporting true true true true true spot true true vitality = true ↔
 spot = true ∧ vitality = true := by simp [supporting]
def housingObjective (predominant lowOrMod : Bool) := !predominant || lowOrMod
--@ 15530 33396 | 以住宅为主兼有商业开发可同时要求中低收入住房目标与商业用途通知而不触发主要工商业转交 | 不推导最低套数，输入已完成主次定性
theorem mixedUse :
 housingObjective true false = false ∧ housingObjective true true = true ∧
 routing .someBusiness = (true,false) := by decide
def terminal (city inArea multi : Bool) (pop : Nat) := city && inArea && multi && decide (150000 < pop)
def delegated (covered allowed area : Bool) := covered && allowed && area
--@ 33394 33399 | 项目区内确为多式联运设施仍须城市人口超过十五万，跨出受托人有权活动地区不能仅靠委托行使 | 只测第四十六条h能力及第五十条项目实施授权，受托为法定公共主体或其委员会、官员
theorem projectTerritory :
 terminal true true true 150000 = false ∧ terminal true true true 150001 = true ∧
 delegated (terminal true true true 150001) true false = false ∧
 delegated (terminal true true true 150001) true true = true := by decide


structure Change where
  boundary : Bool := false
  use : Bool := false
  nowAcquired : Bool := false
  otherwiseSignificant : Bool := false
  utilityEasement : Bool := false
  confirmTitle : Bool := false
  taxForeclosure : Bool := false
  nonbuildableToNeighbor : Bool := false
  squareFeet : Nat := 0
  wayEnded : Bool := false
  publicTransfer : Bool := false
inductive Route | major | minor | exempt deriving DecidableEq
def route (z : Change) :=
 if z.boundary || z.use || z.nowAcquired || z.otherwiseSignificant then Route.major
 else if z.utilityEasement || z.confirmTitle || z.taxForeclosure ||
     (z.nonbuildableToNeighbor && decide (z.squareFeet < 5000)) || z.wayEnded || z.publicTransfer then .exempt
 else .minor
--@ 15531 | 小变更例外以无重大影响为先决条件，改变用途等即使转给公共主体仍进重大路径 | 公共转让与用途变更在同一未拆分变更中，例外仅免本次部门变更审批
theorem usePrevails (z : Change) (h : z.use = true) : route z = .major := by simp [route,h]
--@ 15531 | 不可建设地块转给相邻地所有人正好五千平方英尺不免批，减少一平方英尺可免，改成拟取得则另论 | 无其他例外，按整数面积，第三个案例为独立的地块取得变更
theorem parcelSize :
 route {nonbuildableToNeighbor:=true,squareFeet:=4999} = .exempt ∧
 route {nonbuildableToNeighbor:=true,squareFeet:=5000} = .minor ∧
 route {squareFeet:=4999} = .minor ∧ route {nowAcquired:=true} = .major := by decide
def evidence (r : Route) (resolution outreach hearing conforms municipal : Bool) :=
 match r with
 | .major => outreach && hearing && conforms && municipal
 | .minor => resolution
 | .exempt => true
--@ 15531 33396 | 首次审批没有规划委员会时的替代规则不在重大变更的明列证据中；普通小变更需更新局决议 | 检验最低列举附件，说明目的效果齐，无加要材料；无委员会的处理和第十二点零七条豁免另审
theorem noBoardChange :
 stage {boardExists:=false,ownFinding:=true} true true = .regular ∧
 evidence (route {boundary:=true}) true true true false true = false ∧
 evidence (route {}) true false false false false = true ∧
 evidence (route {}) false false false false false = false := by decide
def appraised (a b payment : Nat) := min a b ≤ payment ∧ payment ≤ max a b
--@ 15532 | 两份独立估价的合法价格闭区间与估价顺序无关；两价相同则唯一 | 未要求追加估价且两份已送部门审批，仅测收购价区间，协商价仍待核准
theorem appraisalBand (a b price : Nat) :
 (appraised a b price ↔ appraised b a price) ∧ (appraised a a price ↔ price=a) := by unfold appraised;omega
--@ 15532 15533 | 普通收购价与处置价若要求相同，同时满足区间和市价下界恰在规划用途下市价不高于较高收购估价时可行 | 同价是附加测试假设，无公益减价批准，两阶段估价独立
theorem unchangedPrice (a b market : Nat) :
 (∃ price, appraised a b price ∧ market ≤ price) ↔ market ≤ max a b := by
 unfold appraised
 constructor
 · rintro ⟨q,_,_⟩;omega
 · intro h;exact ⟨max a b,by omega,h⟩
def appraisalSteps (donation fromPublic tax auction : Bool) (value fee : Nat) (granted : Bool) :=
 (!(donation || fromPublic || tax || auction), !(decide (value < fee) && granted))
--@ 15532 15533 | 一般人捐赠免取得估价但仍须处置估价，费用恰等于价值不触发酌免 | 第一位是须取得估价，第二位是须处置估价，成本较高获豁免例另用普通收购，未判特别必估能否豁免
theorem distinctAppraisals :
 appraisalSteps true false false false 20 20 false = (false,true) ∧
 appraisalSteps false false false false 20 20 true = (true,true) ∧
 appraisalSteps false false false false 20 21 false = (true,true) ∧
 appraisalSteps false false false false 20 21 true = (true,false) := by decide
def condemnation (priceApproval efforts authorized chapter79 : Bool) :=
 let concurrence := priceApproval && efforts
 (concurrence, concurrence && authorized && chapter79)
--@ 15532 33395 33396 33334 | 核准收购价且尽合理购买努力等同部门同意启动征收，不能替代局治理机构授权 | 普通已批更新计划和通知均完备，土地确属所需，仅测第七十九章征收，提前例外与第八十A章另核
theorem noAutomaticTaking :
 condemnation true false true true = (false,false) ∧
 condemnation true true false true = (true,false) ∧
 condemnation true true true true = (true,true) := by decide
def priceGate (price market : Nat) (purpose permission : Bool) :=
 decide (market≤price) || (purpose && permission)
def disposal (qualified agreementApproved priceApproved recorded officialRole : Bool) :=
 qualified && agreementApproved && priceApproved && recorded && !officialRole
--@ 15533 | 公益减价需实际核准，低一元且展示显著公益仍不够；公职人员潜在的职务责任另行排除 | 普通对外处置，非市镇互转，独立估价已计项目益处及使用限制，资格含资金资源，备案含规划或限制声明
theorem lowerPrice (q : Nat) :
 priceGate q (q+1) true false = false ∧ priceGate q (q+1) true true = true ∧
 priceGate q q false false = true ∧ disposal true true true true true = false ∧
 disposal true false true true false = false := by simp [priceGate,disposal]
def rebuilder (federalType authorized funded : Bool) :=
 (true,!federalType || (authorized && funded))
def enforce (approvedRestrictions agreement : Bool) (_title _nearby : Bool) := approvedRestrictions || agreement
--@ 33397 33394 15533 | 联邦机构在有法定改良权限但无经费时，不强加该部分按时开建，仍须规划用途；局已无产权也可执行约定 | 联邦分支仅限法定机构及其有权进行的类型，按独立改良项判断，处置协议其余义务仍须定期
theorem federalWorks :
 rebuilder true true false = (true,false) ∧ rebuilder true true true = (true,true) ∧
 rebuilder false false false = (true,true) ∧ enforce false true false false = true ∧
 enforce true false false false = true := by decide
def prefer49 (displaced wants capable : Bool) := displaced && wants && capable
def prefer59 (years : Nat) (loan former resident capable : Bool) :=
 if (decide (years<5) || loan) && capable then
  if former then 1 else if resident then 2 else 0
 else 0
--@ 33333 33408 33409 | 公益修复工程的租户优先权即使五年已满仍可因项目抵押贷款未清而延续 | 市镇官员已指定有权主体，无特别替代规定，同一法定项目竣工后实足年，原户和本地人均有能力负担同类租金
theorem loanTail (years : Nat) (h : 5 ≤ years) :
 prefer59 years true true false true = 1 ∧ prefer59 years true false true true = 2 ∧
 prefer59 years false true true true = 0 := by
 have hn : ¬years < 5 := by omega
 simp [prefer59,hn]
--@ 33397 33409 | 两条优先分别看更新腾退和修复前最后实际居住，有资格的异地被腾退家庭和留在本楼的原住家庭可形成交叉 | 该工程同时满足两适用范围，均愿意入住且负担能力合格，未对两个优先的位阶作判断
theorem competingFamilies :
 prefer49 true true true = true ∧ prefer59 3 false false false true = 0 ∧
 prefer49 false true true = false ∧ prefer59 3 false true true true = 1 := by decide
--@ 33397 33409 | 若两套优先均被强化为唯一空房的绝对先取权，交叉两户不能同时实现，增加第二套可解 | 外加排他条件用于诊断，未称法条本身保证分房；各户只需一套
theorem simultaneousPreference (capacity : Nat) :
 (∃ a b : Nat, a+b ≤ capacity ∧ (prefer49 true true true = true → a=1) ∧
   (prefer59 3 false true true true = 1 → b=1)) ↔ 2≤capacity := by
 simp [prefer49,prefer59]


def application (approved throughAgency prescribed complete : Bool) :=
 approved && throughAgency && prescribed && complete
def grantNotice (approved costEstimate aidEstimate reasons : Bool) :=
 if approved then costEstimate && aidEstimate else reasons
--@ 33402 33403 33396 | 项目获准后通过更新机构正式申请仍可被拒补助，说明拒绝理由后市镇可选择无补助继续 | 两类计划择一，部门在合理时间内通知，继续还须满足项目实施的其他条件
theorem assistanceNotApproval :
 application true true true true = true ∧ application false true true true = false ∧
 grantNotice false false false true = true ∧ grantNotice false true true false = false ∧
 grantNotice true true false false = false ∧ grantNotice true true true false = true := by decide
def stateRoute (reuse ineligible denied : Bool) := reuse && (ineligible || denied)
def federalRoute (titleOneSigned : Bool) := titleOneSigned
--@ 33404 33405 | 尚未获联邦签约不等于联邦不合格或驳回，等待中可同时没有两条资金入口 | 同一申请且拟作许可再利用，州资助仅必要门槛，政府或非营利经营亦可属商业
theorem pending :
 federalRoute false = false ∧ stateRoute true false false = false ∧
 stateRoute true false true = true ∧ stateRoute false false true = false := by decide
def disregard (narrow funds : Bool) := narrow && !funds
--@ 33405 | 有限非住宅开发特款在联邦款已可用时不能忽略，在未有经费时容许忽略而非强制排除 | 假定唯一可能资格来自该款，无既往拒绝，并以决定不考虑时认定不合格为例
theorem limitedReuse :
 disregard true true = false ∧ disregard true false = true ∧
 stateRoute true (disregard true false) false = true ∧ stateRoute true false false = false := by decide
def fedCap (replace covered : Bool) (grant share net : Nat) :=
 if covered then 6*grant ≤ net ∧ (replace = true ∨ 2*grant ≤ share)
 else 2*grant ≤ share
--@ 33404 | 已由地方将行政规划法律费用作总成本支付时，第六分之一替代或叠加的分歧恰为六倍不过净成本但二倍超过地方份额 | 同一联邦资助更新项目，按替代与双上限两读，未定解释
theorem federalDifference (grant share net : Nat) :
 (fedCap true true grant share net ∧ ¬fedCap false true grant share net) ↔
 6*grant ≤ net ∧ share < 2*grant := by simp [fedCap];omega
--@ 33404 | 净项目成本恰为地方贡献三倍时两种读法和普通半额上界完全一致 | 以同一币值单位，半额仅是上限
theorem alignedGrant (share g : Nat) (k : Bool) :
 fedCap k true g share (3*share) ↔ fedCap k false g share (3*share) := by
 cases k <;> simp [fedCap] <;> omega
--@ 33403 33404 | 上限分歧有正整数见证且二十期可整除，不靠货币舍入 | 净额一百二十、地方份额三十、估计补助二十，是否可如此筹资另核，不作为已获批项目
theorem grantWitness :
 fedCap true true (20*1) 30 120 ∧ ¬fedCap false true (20*1) 30 120 := by unfold fedCap;decide
def advance (grant prep : Nat) := 4*grant ≤ 3*prep
def firstStateGrant (signed : Bool) (appropriated others cost : Nat) :=
 signed=true ∧ appropriated + others ≥ cost
--@ 33405 33406 | 预支可达筹备估算四分之三，尚缺一单位地方拨款仍不能首发正式补助 | 州助项目合格，预支合同承诺以可得款偿还，其他可用资金贯穿同一项目且不重复计入
theorem preparation (m : Nat) :
 advance (3*m) (4*m) ∧ ¬advance (3*m+1) (4*m) ∧
 ¬firstStateGrant true 69 30 100 ∧ firstStateGrant true 70 30 100 := by
 simp [advance,firstStateGrant] <;> omega
def stateSchedule (net advanced installment : Nat) := 2*(advanced+20*installment)=net
--@ 33406 | 选择先扣预支时，两笔预支差额恰为二十倍每期反向变动，不能在半额之外另领 | 债权签妥，净成本相同且按整数可等分，调整前，限一次扣除
theorem advanceTrade (net a b q r : Nat) (h : stateSchedule net a q) (k : stateSchedule net b r) :
 b-a = 20*(q-r) := by unfold stateSchedule at *;omega
--@ 33406 33404 | 同一四十净成本且地方份额二十时，州合同半净额二十可满足，联邦路径的通常上限仅十 | 两个相互独立项目，前者无预支，后者无第六分之一特别条件
theorem distinctHalves :
 stateSchedule 40 0 1 ∧ ¬fedCap false false 20 20 40 ∧ fedCap false false 10 20 40 := by
 unfold stateSchedule fedCap;decide
def window (cert paid : Nat) (appropriation : Bool) :=
 appropriation=true ∧ cert ≤ paid ∧ paid ≤ cert+30
--@ 33403 33404 33406 | 支付期限从每次认证起算，与工程最终核价不共用起算点 | 两种通道均有当期拨款且确有应付款，未完成致最终核价延迟时按暂估支付，后期仍须调整
theorem perCertification (cert : Nat) :
 window cert (cert+30) true ∧ ¬window cert (cert+31) true ∧ ¬window cert (cert+30) false := by
 simp [window] <;> omega
inductive Fund | federal | renewal | revitalization deriving DecidableEq
def ceilings : Fund → Nat × Nat
 | .federal => (4500000,70000000)
 | .renewal => (1000000,20000000)
 | .revitalization => (4400000,60000000)
def funded (f : Fund) (fiscal cumulative nextPay : Nat) :=
 fiscal+nextPay ≤ (ceilings f).1 ∧ cumulative+nextPay ≤ (ceilings f).2
--@ 33404 33406 | 同一笔新增支出可同时容于两类州助与联邦上限时，最紧组合恰为州助更新年一百万及累计两千万 | 三个互不相加的分账作相同压力测试，年内累计已含于历年累计，州助已计预支
theorem tightest (fy total q : Nat) :
 (funded .federal fy total q ∧ funded .renewal fy total q ∧ funded .revitalization fy total q) ↔
 fy+q ≤ 1000000 ∧ total+q ≤ 20000000 := by simp [funded,ceilings];omega
--@ 33404 33406 | 按年度上限连续支付，更新可满二十年，联邦第十六年和振兴第十四年首次被总额挡住 | 无既往支付、跨多个合格项目组合，按累计总额不重置，不推定有连续预算
theorem yearsAtMaximum :
 funded .renewal 0 (19*1000000) 1000000 ∧
 funded .federal 0 (14*4500000) 4500000 ∧ ¬funded .federal 0 (15*4500000) 4500000 ∧
 funded .revitalization 0 (12*4400000) 4400000 ∧ ¬funded .revitalization 0 (13*4400000) 4400000 := by
 unfold funded ceilings; decide
--@ 33406 | 未超当年额但计入往年获授权预支时总额可刚好越线 | 更新项目，原累计一千九百万元，另有一元未重复计的往年预支，本年尚无支付
theorem priorAdvance :
 funded .renewal 0 19000000 1000000 ∧ ¬funded .renewal 0 (19000000+1) 1000000 := by
 unfold funded ceilings;decide
def rehabilitation (inArea authorized safeHousing : Bool) (already newNotes : Nat) :=
 inArea && authorized && safeHousing && decide (already + newNotes ≤ 20000000)
def directedSale (whole : Bool) (appraisal price debt partCost : Nat) :=
 price=appraisal ∧ (if whole then debt ≤ price else partCost ≤ price)
--@ 33333 33408 33409 | 住宅修复并可回归私有的公益认定不足以绕过每券签署或两千万担保限额 | 指定主体且全部在更新区内，其他合同条件齐，按既担保累计，签署人含依法受权人
theorem dwellingGuarantee :
 rehabilitation true true true 19999999 1 = true ∧
 rehabilitation true true true 19999999 2 = false ∧
 rehabilitation true false true 0 1 = false := by decide
--@ 33409 | 紧急状况结束后指示出售，部门市价低于整项未清债务时不存在恰按市价且守住底价的成交价 | 限该指示路径，部分出售以项目总成本的比例份额化为该部分成本，未把市价读作仅下限
theorem directedMarket (m debt part : Nat) :
 ((∃ q, directedSale true m q debt part) ↔ debt ≤ m) ∧
 ((∃ q, directedSale false m q debt part) ↔ part ≤ m) := by simp [directedSale]
def sinking (guaranteedNotes outstandingMortgage : Bool) (years proceeds : Nat) :=
 (if guaranteedNotes then proceeds else 0,prefer59 years outstandingMortgage true false true)
--@ 33409 | 担保债券未清时出售收入入偿债基金，与抵押贷款未清时租户优先延长可以各自发生 | 两个不同融资事实，均已满五年，原居住者合格，仅测出售收入路径与选择租户规则的独立前提
theorem notSameDebt :
 sinking true false 6 100 = (100,0) ∧ sinking false true 6 100 = (0,1) := by decide
def trust (af low otherBudget follows : Bool) (obligations certified estimate : Nat) :=
 af=true ∧ low=true ∧ (otherBudget=true → follows=true) ∧
 max obligations certified ≤ estimate
--@ 33413 | 信托支出虽不待另拨，仍须行政财政批准；兼获一般预算时项目条件独立拦截 | 为收支错期所需的批准收入估计，累计承诺与认证款重叠而不相加，双方限低收入可负担住房
theorem parallelConditions :
 trust true true false false 100 90 100 ∧ ¬trust false true false false 100 90 100 ∧
 ¬trust true true true false 100 90 100 ∧ trust true true true true 100 90 100 := by
 unfold trust;decide
--@ 33413 | 未超过最新核准估计不保证财年终了实际平衡 | 初始零余额，实际收入少于支出，无其他收入，未用余额依法结转与不足有别
theorem endBalance (actual paid : Nat) (h : actual < paid) :
 trust true true false false paid paid paid ∧ ¬paid ≤ actual := by simp [trust];omega


def replacements (oldLow replacement : Nat) (shortageEnded accessibleNeed : Bool) :=
 replacement=oldLow ∨ shortageEnded=true ∨ (accessibleNeed=true ∧ replacement<oldLow)
def retained (oldLow replacement additional : Nat) :=
 oldLow ≤ replacement + additional
--@ 33350 33371 | 同一全项目的替代套数通过第二十六条k却不满足第三十四条保有量，恰为获例外且其他新增低租套仍不足以补回缺口 | 假设两条均适用，原有均计入被处置数，新增低租和指定替代互不重算，例外认定只免同数条件，非自动批准
theorem coverageGap (n r extra : Nat) (ended need : Bool) :
 (replacements n r ended need ∧ ¬retained n r extra) ↔
 (ended=true ∨ need=true) ∧ r+extra<n := by
 cases ended <;> cases need <;> simp [replacements,retained] <;> omega
--@ 33350 33371 | 减少一套替代以增加无障碍单元时，若另补一套低租可恢复数量兼容；若只增市场价房仍缺一套 | 假定部门已认定减少确有必要，另补单元不被重新分类为指定替代，两类数字是否可区分留审
theorem accessibleReduction :
 replacements 100 99 false true ∧ ¬retained 100 99 0 ∧ retained 100 99 1 ∧
 ¬replacements 100 99 false false := by unfold replacements retained;decide
--@ 33350 33371 | 没有例外时恰等原数即满足最低保有量，反向以多一套反驳严格同数 | 同一项目且全部新低租单元都被列作指定替代，严格同数是否应作保底另读
theorem exactOrMinimum (n : Nat) :
 (∀ r, replacements n r false false → retained n r 0) ∧
 retained n (n+1) 0 ∧ ¬replacements n (n+1) false false := by
 simp [replacements,retained]
--@ 33350 33371 | 若要求净减至少一套且无额外补回，不可能又保原有总量 | 外加净减为必要的事实假设，部门可选择例外不等于强制净减，未声称两法不可协调
theorem forcedLoss (n : Nat) : ¬∃ r, r<n ∧ retained n r 0 := by
 unfold retained;omega
def restriction (waived taxRequired infeasible perpetual : Bool) :=
 waived || perpetual || (taxRequired && infeasible)
def hardshipPrice (value price : Nat) (continuedLow publicInterest department publication : Bool) :=
 price=value ∨ (price<value ∧ continuedLow=true ∧ publicInterest=true ∧ department=true ∧ publication=true)
--@ 33350 | 要求税收抵免与永久限制妨碍符合税务要求须合取，单有融资用途不能解除永续约定 | 第k款第七项，融资必要的一般豁免须实际作出，仅审期限，未推定可免除其他法定权利
theorem taxException :
 restriction false true false false = false ∧ restriction false false true false = false ∧
 restriction false true true false = true ∧ restriction true false false false = true := by decide
--@ 33350 33371 | 资格竞争采购省去单独处置征求，不免处置前估价和低价决定理由差额的中央登记公告 | 走k与q且第三十四条适用，先公告土地可处置及最低低收入套数并选出开发商，部门已认可流程，按估价值或更低测
theorem dualApproval (price diff : Nat) (h : 0<diff) :
 hardshipPrice (price+diff) price true true true true ∧
 ¬hardshipPrice (price+diff) price true true true false ∧
 ¬hardshipPrice (price+diff) price false true true true := by simp [hardshipPrice];omega
def obligationShare (original part obligations proceeds other : Nat) :=
 0<original ∧ part≤original ∧ part*obligations ≤ original*(proceeds+other)
--@ 33350 33409 | 部分出售中债务比例保底可用其他资金补齐，区别于修复项目按成本比例保底 | 前者以原始成本比例分摊本息并专款信托，后者按当前指示出售条款要求市价；两个程序分别测试
theorem proportionalProtection :
 ¬obligationShare 100 25 80 19 0 ∧ obligationShare 100 25 80 19 1 ∧
 ¬directedSale false 19 19 80 25 ∧ directedSale false 25 25 80 25 := by
 unfold obligationShare directedSale; decide
def specialStock (program705 safeInventory findings vacancy noFault dds dmh : Bool) :=
 safeInventory && findings && (if program705 then vacancy && noFault else dds && dmh)
--@ 33350 | 第七〇五章单位看至少两年空置及无责，另两类看两机关书面确认，不能互替 | p款，两方财务与改作判断先行符合，周边库存未显著减少，其他两类仅限第六八九和一六七章，确认涵不适用及过时
theorem distinctStock :
 specialStock true true true (decide (23≥24)) true true true = false ∧
 specialStock true true true (decide (24≥24)) true false false = true ∧
 specialStock false true true true true true false = false ∧
 specialStock false true true false false true true = true := by decide
def priorityBid (r permanent feasible : Bool) (income ami : Nat) :=
 r && permanent && feasible && decide (5*income < 4*ami)
def priceAtSelection (priority : Bool) (highest : Nat) := if priority then 1 else highest
--@ 33350 | 低于地区中位收入八成和正好八成分属门槛两侧，无合适优先投标方时改按最高价 | p款，统一最低方案为单一收入类别，不推定较宽方案没有覆盖较低收入户；唯一合格者约束可执行，美金
theorem dollarSale (k : Nat) (h : 0<k) :
 priceAtSelection (priorityBid true true true (4*k-1) (5*k)) 100000 = 1 ∧
 priceAtSelection (priorityBid true true true (4*k) (5*k)) 100000 = 100000 := by
 simp [priceAtSelection,priorityBid] <;> omega
def retainedRights (finance eligibility informed : Bool) :=
 !((finance || eligibility) && informed)
def forbiddenReason (evict cut rescreen newAdmission : Bool) := evict || cut || rescreen || newAdmission
--@ 33371 | 融资或项目资格例外以通知及评论机会为界，不能由此直接重筛既有租户或按新入住处理 | 采用通知覆盖两支的读法，权利变量仅问维持原保障的一般规则，融资须为项目可行所必需，重筛原因为重建本身
theorem continuingTenant :
 retainedRights true false false = true ∧ retainedRights true false true = false ∧
 retainedRights false false true = true ∧ forbiddenReason false false true false = true ∧
 forbiddenReason false false false true = true := by decide
def cooperate (oneArea authorized : Bool) (other : Nat) := oneArea && authorized && decide (other>0)
def regional (a b dept contract : Bool) := a && b && dept && contract
--@ 33334 33383 33399 | 两局在其中一局辖内合作无需因此成立区域住房局，更新委托仍受受托人地域约束 | 两地案例，区域设立与撤销均需各市镇官员同意及部门批准合同，合作项目符合本章，未测试代为行权决议
theorem regionalAgency :
 cooperate true true 1 = true ∧ regional true false true true = false ∧
 regional true true true true = true ∧ delegated true true false = false := by decide


def countable (waiverCarried validWaiver : Bool) (restricted released : Nat) :=
 restricted + (if waiverCarried && validWaiver then released else 0)
--@ 33332 33350 | 定义中明列的合同及用地限制若不随第七项融资豁免放宽，无同数例外时会排掉恰足额方案 | 全部免项单位确属本项目原拟替代低租，融资必要并获准免两份文书，第三十四条总量另算
theorem definitionWaiver (restricted released : Nat) (h : 0 < released) :
 replacements (restricted+released) (countable true true restricted released) false false ∧
 ¬replacements (restricted+released) (countable false true restricted released) false false := by
 simp [countable,replacements];omega
--@ 33332 33350 33371 | 一百套中九十九套有合同和土地限制，另一套免两文书但保低租时保有量可过而定义有分歧；若仅免永续，两读俱过 | 低租地位需依其他有效条件维持，适用第三十四条时审查替代实施机制，未确认个案豁免权限
theorem countOrTerm :
 retained 100 99 1 ∧ countable false true 99 1 = 99 ∧ countable true true 99 1 = 100 ∧
 restriction false true true false = true ∧ countable false false 100 0 = 100 ∧
 countable true false 100 0 = 100 := by unfold retained;decide
def transferOffer (age : Nat) := (decide (age≤10),decide (age>7))
def acceptedInTime (voidOnRemoval : Bool) (age : Nat) :=
 (transferOffer age).1 && !(voidOnRemoval && (transferOffer age).2)
--@ 15661 | 把移出名单进一步解释为消灭要约恰在第八至十日改变原本及时的结果 | 单一书面适配调房善因要约，起点相同，未延长，按经过日计，消灭效果是另加解释假设
theorem extinguishment (age : Nat) :
 (acceptedInTime false age && !acceptedInTime true age) = true ↔ 8≤age ∧ age≤10 := by
 simp [acceptedInTime,transferOffer];omega
def grievance (tenant lhaAffected adverse meaningOnly otherHouse : Bool) :=
 tenant && lhaAffected && adverse && !meaningOnly && !otherHouse
def adverseNotice (proposal available grounds hearingInfo : Bool) :=
 !proposal || (grounds && (!available || hearingInfo))
--@ 15661 15736 15739 | 调房名单移除若被认定为拟议不利行为，具体错误事实可走申诉入口，抽象解释七天与十天不能走该入口 | 本租户主张本局违反租约或居住条件规则并受损，第一例文书证明第七日已接受却被移除；不裁定调房当然可申诉
theorem interpretationExcluded :
 (transferOffer 7).2 = false ∧ grievance true true true false false = true ∧
 grievance true true true true false = false ∧ grievance true true true false true = false ∧
 adverseNotice true true true false = false ∧ adverseNotice true false true false = true := by decide
inductive Matter | lease | voucher | other deriving DecidableEq
def inTime (matter : Matter) (notice actual constructive writtenAction : Nat) (main designated : Bool) :=
 let start := if matter == .other then min actual constructive else notice
 let days := if matter == .other then 14 else 7
 (main || (matter == .other && designated)) && decide (start ≤ writtenAction ∧ writtenAction ≤ start+days)
def mandatoryLate (excuse prejudice : Bool) := excuse && !prejudice
--@ 15736 15741 15661 | 对实际按时接受却被错记的申诉，知悉移除次日计算十四日，不能套调房的七日或终租七日 | 假设属其他事项，书面邮寄或递交在指定地址，较早明知应知日为第八日，非终止租约争议
theorem separateClocks :
 inTime .other 8 8 8 22 false true = true ∧ inTime .other 8 8 8 23 true false = false ∧
 inTime .lease 8 8 8 22 true false = false ∧ inTime .voucher 8 8 8 15 false true = false ∧
 inTime .voucher 8 8 8 15 true false = true := by decide
--@ 15741 | 应知较早可把明知后第十四日推至通常时限之外；正当迟延且无不利时应予额外时间 | 限其他事项，未发现正当事由或存在不利不能推定丧失一切酌情许可
theorem shouldKnow (real should : Nat) (h : should < real) :
 inTime .other 0 real should (real+14) true false = false ∧
 mandatoryLate true false = true ∧ mandatoryLate true true = false := by
 simp [inTime,mandatoryLate,Nat.min_eq_right (Nat.le_of_lt h)];omega
def hearingDue (settled _attended : Bool) := !settled
def publicHearing (requested orderedClosed : Bool) := requested && !orderedClosed
def inspectCopy (namesRemoved personalDeleted : Bool) := namesRemoved && personalDeleted
--@ 15741 | 非正式会议缺席不消灭未解决事项的听证，默认闭门与决定脱敏后公开可以并存 | 申诉已合法启动，听证员可另令不公开，未删完个人标识的副本不按本款供查阅
theorem processAccess :
 hearingDue false false = true ∧ hearingDue false true = true ∧
 publicHearing false false = false ∧ publicHearing true true = false ∧ publicHearing true false = true ∧
 inspectCopy true false = false ∧ inspectCopy true true = true := by decide
def boardReview (matter : Matter) (reasons : Bool) (days : Nat) :=
 matter != .lease && reasons && decide (days ≤ 14)
def executiveReview (material written byGrievant : Bool) (days : Nat) :=
 material && written && byGrievant && decide (days ≤ 14)
--@ 15741 | 终租正当理由排除本局委员会复查，券计划终止不因亦属终止而被排除，州复查另需实质改动 | 复查理由为事实支持、适法或可申诉性之一，局或当事人可请求第一轮，下一轮由申诉人书面请求
theorem reviewChain :
 boardReview .lease true 14 = false ∧ boardReview .voucher true 14 = true ∧
 boardReview .other false 14 = false ∧ executiveReview false true true 14 = false ∧
 executiveReview true true false 14 = false ∧ executiveReview true true true 14 = true := by decide
def delayReason (requestDay decisionDay : Nat) := requestDay + 45 < decisionDay
--@ 15741 | 委员会决定超过四十五日才额外说明无不当延迟理由，不自动撤销；州复查十四日另从寄送算 | 申请和决定同日寄送，各段走到末日，四十五日从申请日起
theorem twoReviewPeriods (start : Nat) :
 ¬ delayReason (start+14) (start+59) ∧ delayReason (start+14) (start+60) ∧
 executiveReview true true true ((start+74) - (start+60)) = true ∧
 executiveReview true true true ((start+75) - (start+60)) = false := by
 simp [delayReason,executiveReview] <;> omega
def binds (party sameCircumstances courtDetermination : Bool) :=
 party && sameCircumstances && !courtDetermination
--@ 15736 15741 33371 | 同一情形申诉决定只约束双方且让位于有管辖权法院的裁断，不得作为另一租户的有约束力解释 | 第三十四条不创设独立行政上诉，未申诉本身不影响该法院管辖，未论其他受理条件
theorem effectOfDecision :
 binds true true false = true ∧ binds false true false = false ∧
 binds true false false = false ∧ binds true true true = false := by decide
def agenda (common grievable individual : Bool) :=
 (common && !grievable,common && !(grievable && individual))
--@ 15742 15736 15741 | 组织和居民议程明文排除的外延仅在涉及共同利益且可申诉却非个别事项时有差异 | 仅比较字面条件，是否存在此类事项另审；不将纯粹规章含义自动判为可申诉
theorem agendaDifference (c g i : Bool) :
 (!(agenda c g i).1 && (agenda c g i).2) = (c && g && !i) := by
 cases c <;> cases g <;> cases i <;> decide
def tenantPosting (emergency : Bool) (hours : Nat) := if emergency then 48 ≤ hours else 168 ≤ hours
def residentPosting (days : Nat) (web hall office : Bool) :=
 decide (7 ≤ days) && web && hall && office
--@ 15742 | 租户组织紧急通知的四十八小时足够规则不能直接套给住房局一般征求意见的七日规则 | 例按同一时刻相隔整日，无其他专门要求，场所与内容齐，组织紧急路径确实无法提前七日；只测充分情形
theorem publicNotice :
 tenantPosting true 48 ∧ ¬tenantPosting false 48 ∧
 residentPosting 2 true true true = false ∧ residentPosting 7 false true true = false ∧
 residentPosting 7 true true true = true := by unfold tenantPosting;decide
def hiring (external internal tied member worsens : Bool) :=
 (external && !internal, tied && member && !worsens)
--@ 15736 15742 33371 | 同等资质居民优先若加剧少数群体显著代表不足则不适用，招聘通知仍需发布 | 一名承租人和无居民资格外人竞争同一职位，开放外招且无内部晋升政策，假定重建后本项保护仍适用
theorem hiringEquality :
 hiring true false true true false = (true,true) ∧ hiring true false true true true = (true,false) ∧
 hiring true false false true false = (true,false) := by decide


def planning (inTown proper : Bool) (_created : Bool) := inTown && proper
def repay (specific laterFunds sameUse : Bool) := specific && laterFunds && sameUse
--@ 33341 33342 33344 | 地方一般规划权限不待机构成立，补助借款条款另要求本地已成立机构，单纯规划权限不等于可借款 | 规划事项在境内且属列举事项，第二十条依本条专门门槛，不测其他借款权
theorem beforeOrganization (created : Bool) :
 planning true true created = true ∧ (planning true true created && created) = created := by
 simp [planning]
--@ 33342 33406 | 为拟议项目备申请件的款项后来获得同用途资金才触发地方款返还测试，不将一般年行政费用自动纳入；州预支另行偿还 | 后到款足额可供使用，州预支还款看用于启动项目的可用款，事例二者用途分离
theorem laterFunds :
 repay true true true = true ∧ repay true true false = false ∧ repay false true true = false ∧
 advance 75 100 := by unfold advance;decide
def assistedGap (cost nontemporary outright _temporary _reimbursed : Nat) :=
 cost - (nontemporary + outright)
--@ 33344 | 已有财政援助的项目按第二款计差额，临时贷款及报销类款项并不缩小缺口 | 只算该款非临时和非报销直接资助，互不重叠，未将缺口定为应借额度
theorem interim (cost fixed grants bridge repayable : Nat) :
 assistedGap cost fixed grants bridge repayable = assistedGap cost fixed grants 0 0 ∧
 assistedGap 100 40 30 30 0 = 30 ∧ assistedGap 100 70 30 0 0 = 0 := by
 unfold assistedGap;omega
def cityLimits (pop valuation projects loss relocation : Nat) :=
 100*(projects+loss) ≤ (if pop>150000 then 7 else 6)*valuation ∧ 200*relocation ≤ valuation
--@ 33344 33345 33394 | 城市人口越过十五万时两项工程债及损失债合计由百分之六升至七，和枢纽人口边界重合，迁移债独立 | 同一城市，均衡估值以同一货币单位，项目及损失数含存量，迁移限额为千分之五，不推及镇
theorem cityThreshold (pop : Nat) :
 cityLimits pop 200 12 2 1 ↔ terminal true true true pop = true := by
 unfold cityLimits terminal;split <;> simp_all
--@ 33345 33348 33344 33395 | 早期取地损失协议可经百分之四门槛，日后融资却和项目存量共触百分之六上限 | 二十条第四项损失实际全部发生且土地未用，估值未变，原协议均合规，借款不等于担保
theorem twoCapacityLimits :
 indemnity true 0 8 200 ∧ cityLimits 150000 200 4 8 0 ∧
 ¬cityLimits 150000 200 5 8 0 ∧ ¬cityLimits 150001 200 0 0 2 := by
 unfold indemnity cityLimits;decide
def projectTiming (serial12 : Bool) (first last : Nat) :=
 first≤last ∧ (if serial12 then first≤5 ∧ last≤25 else last≤20)
--@ 33344 33345 | 第一二项序列债可用首五年末二十五年例外，安置及提前损失债仍卡二十年 | 自债券或票据日期起算整数周年，第四十四章其余要求假定满足
theorem durationException :
 projectTiming true 5 25 ∧ ¬projectTiming true 6 25 ∧
 ¬projectTiming false 5 21 ∧ projectTiming false 5 20 := by unfold projectTiming;decide
def mhfa (leasedCost amount contracted year : Nat) (mortgage : Bool) :=
 1 ≤ year ∧ year ≤ 40 ∧ mortgage=true ∧ 100*amount ≤ 6*leasedCost ∧ contracted+amount ≤ 190000
--@ 33372 | 百分之六以租入部分为基数，与每年全州十九万元并受约束，哪条先到取决于已有合同 | 替代或迁移住房，抵押贷款未清、审计长批准认证，当年无需扣上年超额结余
theorem limitedLease :
 mhfa 1000000 60000 130000 40 true ∧ ¬mhfa 1000000 60001 120000 40 true ∧
 ¬mhfa 1000000 60000 130001 40 true ∧ ¬mhfa 1000000 60000 130000 41 true ∧
 ¬mhfa 1000000 60000 130000 1 false := by unfold mhfa;decide
--@ 33372 33409 | 第四十一年度仍有抵押贷款不延长年度供款，但另一项修复租户优先可延长 | 分别为融资局与修复两个不同法定项目，均在竣工后满四十年而贷款未清
theorem loanDurations (n : Nat) (h : 40≤n) :
 ¬mhfa 1000000 1000 0 (n+1) true ∧ prefer59 n true false true true=2 := by
 have q : ¬n<5 := by omega
 simp [mhfa,prefer59,q];omega
def preIssue (estimated balance months : Nat) := months≤12 ∧ 20*balance ≤ 3*estimated
def postGrant (cost balance : Nat) (excessOnly : Bool) := excessOnly=true ∨ 10*balance ≤ cost
--@ 33373 | 施工或取得合同签署交付前百分之十五与交付且已拨补助后百分之十不能通用，超估部分有窄例外 | 分别按发行时部门估计和确定成本，余额不含续发，最后一例仅测试确属超出补助时估价部分的票据
theorem phaseLimits :
 preIssue 100 15 12 ∧ ¬preIssue 100 15 13 ∧ ¬postGrant 100 15 false ∧
 postGrant 100 10 false ∧ postGrant 100 15 true := by unfold preIssue postGrant;decide
def guaranty (signed facsimile filed authorized _laterDeparture : Bool) :=
 authorized && (signed || (facsimile && filed))
--@ 33340 33373 | 独立州担保例外下，事先签名授权存档的摹印与亲签均可，签后交付前离职不破坏签名 | 临时票据，核每张合资格签署人，仅测试签名，未由一般机构债推州债
theorem signatureSurvives (left : Bool) :
 guaranty false true true true left=true ∧ guaranty true false false true left=true ∧
 guaranty false true false true left=false ∧ guaranty true false true false left=false := by simp [guaranty]
def availableNotes (global project cost grant : Nat) :=
 global≤128000000 ∧ project≤cost ∧ project≤grant
--@ 33373 33374 33375 | 联邦已出资部分即便来源可合法接收也不能在补充资助中再计入，州全局及项目票据限制仍独立 | 无再融资或特别例外，余额均为计入本条的正常票据，项目资助额假定恰为未融资部分
theorem supplementary :
 availableNotes 128000000 40 100 (100-60) ∧
 ¬availableNotes 128000001 40 100 (100-60) ∧
 ¬availableNotes 128000000 41 100 (100-60) := by unfold availableNotes;decide
def exceptionalRefund (exceeds advised notFeasible approved : Bool) (term : Nat) :=
 exceeds && advised && notFeasible && approved && decide (term ≤ 12)
def projectBlock (still specialOnly newStateBonds : Bool) := still && specialOnly && newStateBonds
--@ 33373 33361 | 不利债市下特殊再融资最长十二个月，凭该例外才能发行者尚存时可阻却另一个须用州债的项目批准 | 部门已定续发会越线、州财长已作不利且发债不可行判断，第三十一条路径，非整个项目领域冻结
theorem crossProject :
 exceptionalRefund true true true true 12 = true ∧ exceptionalRefund true true true true 13 = false ∧
 exceptionalRefund true false true true 12 = false ∧
 projectBlock true true true = true ∧ projectBlock false true true = false ∧ projectBlock true false true = false := by decide


def authorityRule (organized includedRegion : Bool) := organized || includedRegion
--@ 33351 33383 | 本无当地住房局的市镇，一经纳入获批成立的区域局，既有相关住房权利即转归区域局 | 仅限老人和低收入家庭住房，该合同包含本地且已依法组织，单有跨区合作不足
theorem vested :
 authorityRule false (regional true true true true) = true ∧
 authorityRule false (regional false true true true) = false := by decide
def localPlan (owns leases manages eligible : Bool) := (owns || leases || manages) && eligible
def auditRun (performed : Nat) (noBids waiver : Bool) := performed≤5 ∨ (noBids=true ∧ waiver=true)
--@ 33358 33357 | 仅管理一个符合持续援助资格的项目也不满足免年度计划条件，每两年交书面报告不能替代年计划 | 存量只含一个项目，资格按第三十二或三十四条，不以当年实际收款替代资格
theorem annualPlan :
 localPlan false false true true=true ∧ localPlan true true false false=false ∧
 localPlan false false false true=false := by decide
--@ 33358 | 同一外部审计人连续第五次可行，第六次仅招不到多家合格投标者仍不足 | 同一局，按已连续进行的约定程序数，部门须确已准许豁免
theorem auditorSwitch :
 auditRun 5 false false ∧ ¬auditRun 6 true false ∧ auditRun 6 true true := by unfold auditRun;decide
def civilService (executive continuous : Bool) (original promoted : Nat) :=
 !executive && continuous && decide (original+promoted ≥ 60)
--@ 33335 33358 33401 | 住房局非执行主任晋升不断年资满五年可享分离程序，执行主任排除；更新局永久员工另看六个月履职 | 仅测试特别程序，不把享受保护等同正式分类，连续月数为完整月，第三十一章程序另审
theorem employmentTests :
 civilService false true 59 1=true ∧ civilService true true 59 1=false ∧
 civilService false false 59 1=false ∧ protections true false 7 7=(true,false) := by decide
def mandamus (valid refused superiorHere : Bool) := valid && refused && superiorHere
def relocationCost (mandatory essential reasonable : Bool) := mandatory && essential && reasonable
--@ 33336 33340 | 机构拒付有效判决可在所在地县高等法院求令其司库支付，不能径直以州为机构债务人或扣押机构财产 | 只测强制令授权，不代表法院必须签发；无另行州担保
theorem judgment :
 mandamus true false true=false ∧ mandamus true true false=false ∧ mandamus true true true=true := by decide
--@ 33336 | 运输设施移除系项目要求且继续公共承运确有必要才进入合理支出偿还 | MBTA 或铁路公司，设施限法定种类，案例道路外另设线路是否必要由外部认定
theorem carrier :
 relocationCost true true true=true ∧ relocationCost true false true=false ∧
 relocationCost false true true=false := by decide
def returnProject (conveyed cured future : Bool) := conveyed && cured && future
--@ 33337 | 因重大违约依约转交联邦后，仅补救全部原违约而未确认日后履约仍不足以触发尽快返还 | 第十一条贷款或年度供款合同含再转让义务，补救和将来合规均按联邦认可，非抵押
theorem reconvey :
 returnProject true true false=false ∧ returnProject true true true=true ∧
 returnProject false true true=false := by decide
def salePar (par price : Nat) (byVote expressDelegation : Bool) :=
 (byVote || expressDelegation) && decide (price≥par)
--@ 33338 33347 | 地方政府可购买并持有机构债券并不当然授权发行局低于面值出售 | 直接新发，表决或表决明确授权经办人，市政援助条的无对价许可不扩及发行局低价发行
theorem parCheck (q : Nat) :
 salePar (q+1) q true false=false ∧ salePar q q false true=true ∧ salePar q q false false=false := by
 simp [salePar]
def facsimiles (hand rest : Nat) (allAuthorized : Bool) :=
 2≤hand+rest ∧ 1≤hand ∧ (rest>0 → allAuthorized=true)
--@ 33338 33373 | 机构票据需两签的充分形式与州担保摹印授权不能互代 | 二人签署，余者摹印各自手签书面授权在相应机关备案，未认定未满足充分形式一律无效
theorem twoSignatures :
 ¬facsimiles 0 2 true ∧ facsimiles 1 1 true ∧ ¬facsimiles 1 1 false ∧
 guaranty false true true true true=true := by unfold facsimiles;decide
def optionCredit (own old : Nat) (assigned : Bool) := own + if assigned then old else 0
def retainTitle (price credit cash : Nat) := credit + cash < price
--@ 33355 33339 | 农村住房选择购买权受让人须计前手摊还款，未全清时房屋所有权仍归局，不因地基私有必然失去财产免税 | 对局在私人土地建造的房屋，入住中按租约价行权，信用额仅限摊还建房成本的支付
theorem ruralOption :
 retainTitle 100 (optionCredit 20 30 false) 50 ∧ ¬retainTitle 100 (optionCredit 20 30 true) 50 ∧
 retainTitle 100 (optionCredit 20 30 true) 49 := by unfold retainTitle optionCredit;decide
def lieu (agreed : Bool) (a b c rate charge : Nat) :=
 agreed=true ∨ 300*charge ≤ (a+b+c)*rate
--@ 33339 | 非协议代税额按取得年前三个年度减免后估值平均计，市镇和局协商确定免受该上界拘束 | 非重估路径，税率按百分数单位，非指房屋恢复一般纳税
theorem taxAgreement :
 lieu false 80 100 120 2 2 ∧ ¬lieu false 80 100 120 2 3 ∧ lieu true 80 100 120 2 3 := by
 unfold lieu;decide
def sectionLimit (whole sameProvision sameApplication : Bool) :=
 sameProvision && (whole || sameApplication)
--@ 33343 33350 33371 | 仅针对某项适用的无效判决不因可分割条文本身扩至同条其他适用或另一条 | 以两项重建测试作纯假设，无实际无效认定，不断言其余规定经法院独立确认为有效
theorem severed :
 sectionLimit false true false=false ∧ sectionLimit true false true=false ∧
 sectionLimit false true true=true ∧ retained 100 100 0 ∧ replacements 100 100 false false := by
 unfold sectionLimit retained replacements;decide


def aidClass (island : Bool) (gross area county : Nat) :=
 if island then 2*gross<3*county else 5*gross≤4*area
def extreme (gross area : Nat) := 10*gross ≤ 3*area
--@ 33381 33350 | 创新项目普通地区八成收入含等号，第26条优先招标对象用低于，两者差异恰在八成 | 假设两项目收入及基数经核后数值一致，无岛县例外，投标只面向这一类，未跨条代入定义
theorem eighty (n m : Nat) :
 (aidClass false n m m ∧ priorityBid true true true n m=false) ↔ 5*n=4*m := by
 simp [aidClass,priorityBid];omega
--@ 33381 | 南塔克特与杜克斯郡以各郡中位数的一倍半为严格上界，通常地区极低收入必然落入中低收入 | 通常地区同一家庭调整后HUD基数，岛县例仅比较郡口径，不默认郡值与地区值相等
theorem islands (income area county : Nat) :
 (extreme income area → aidClass false income area county) ∧
 ¬aidClass true (3*county) area (2*county) ∧ aidClass true 149 90 100 := by
 simp [extreme,aidClass] <;> omega
def deemed (written justified : Bool) (days : Nat) := !(written && justified && decide (days≤60))
--@ 33381 33396 | 创新报告六十天无合格否决视为批准；城市更新六十天书面通知义务并未提供同一默示批准句 | i款报告，理由限部门依据报告或其他可靠资料合理认定违法，完整期间无其他及时否决
theorem silence :
 deemed true true 60=false ∧ deemed true true 61=true ∧ deemed false true 60=true ∧
 writtenDecision 0 60 false true false=false := by decide
def maxRelocation (committed cost2000 : Nat) := committed ≤ min 25000000 cost2000
def requestNeeded (existsAgency requested : Bool) := !existsAgency || requested
--@ 33376 | 危机安置补助总额受两千套实际建造成本与二千五百万中较低者约束，当地有更新局还需该局请求 | 仅合同入口，部门须另行认定紧急缺房和逐项目需要，未把两千套用作直接套数上限
theorem emergencyCap :
 maxRelocation 24000000 24000000 ∧ ¬maxRelocation 25000000 24000000 ∧
 ¬maxRelocation 25000001 26000000 ∧ requestNeeded true false=false ∧
 requestNeeded false false=true := by unfold maxRelocation;decide
def purposes (clear lowIncome elderly disabled : Bool) :=
 (clear || lowIncome,clear || elderly || disabled)
def services (established covered need : Bool) := established && covered && need
--@ 33349 33377 33382 33379 | 不清拆也可构成低收入老人住房公益，符合第三十九条项目并不自动使其获配协调员 | 第三十八条老人目的满足，已建立服务计划，分派仍依部门认定必要性，未由公益直接推出征收或入住
theorem separateNeed :
 purposes false true true false = (true,true) ∧ services true true false = false ∧
 services true true true = true := by decide
def director (consulted qualifiedDisabled expertise : Bool) :=
 (consulted, qualifiedDisabled || expertise)
--@ 33378 33379 | 局主任候选人有住房专长即可进入明文优先支，不能替代任前咨询，也不替代协调员方案制定与评估的机构咨询 | 第一位为已咨询消费者代表，第二位为优先类别，不判两优先间排名；方案另有五类咨询对象
theorem twoPreferences :
 director true true false=(true,true) ∧ director true false true=(true,true) ∧
 director false false true=(false,true) := by decide
def rental (approvedScale localShortage clauseFitness : Bool) (rent comparable years : Nat) :=
 approvedScale && localShortage && clauseFitness && decide (rent≤comparable ∧ years≤10)
--@ 33388 33389 | 全州租助立法判断不能替代当地同类型低租供应不足认定；可比租金等号及十年上限可同时取到 | 租用普通住房，项目分散居住目标不等于个案认定，已核最高租金表及适居认证条件，底本十年句含排字问题
theorem localSupply :
 rental true false true 100 100 10=false ∧ rental true true true 100 100 10=true ∧
 rental true true true 101 100 10=false ∧ rental true true true 100 100 11=false := by decide

end MA.Housing51
#print axioms MA.Housing51.twoEnds
#print axioms MA.Housing51.noOverlap
#print axioms MA.Housing51.gap
#print axioms MA.Housing51.twoNotices
#print axioms MA.Housing51.optionSeparate
#print axioms MA.Housing51.capacity
#print axioms MA.Housing51.aggregate
#print axioms MA.Housing51.stronger
#print axioms MA.Housing51.filingDifference
#print axioms MA.Housing51.twoFailures
#print axioms MA.Housing51.compatibleExtra
#print axioms MA.Housing51.recordTail
#print axioms MA.Housing51.conjunctionScope
#print axioms MA.Housing51.mandatoryStatute
#print axioms MA.Housing51.existingWaiver
#print axioms MA.Housing51.transferred
#print axioms MA.Housing51.inverseAppointment
#print axioms MA.Housing51.distinctOffices
#print axioms MA.Housing51.petitionThreshold
#print axioms MA.Housing51.publicRequest
#print axioms MA.Housing51.simultaneousClock
#print axioms MA.Housing51.boardAbsent
#print axioms MA.Housing51.enterprise
#print axioms MA.Housing51.preconditions
#print axioms MA.Housing51.participation
#print axioms MA.Housing51.mixedPlan
#print axioms MA.Housing51.mixedUse
#print axioms MA.Housing51.projectTerritory
#print axioms MA.Housing51.usePrevails
#print axioms MA.Housing51.parcelSize
#print axioms MA.Housing51.noBoardChange
#print axioms MA.Housing51.appraisalBand
#print axioms MA.Housing51.unchangedPrice
#print axioms MA.Housing51.distinctAppraisals
#print axioms MA.Housing51.noAutomaticTaking
#print axioms MA.Housing51.lowerPrice
#print axioms MA.Housing51.federalWorks
#print axioms MA.Housing51.loanTail
#print axioms MA.Housing51.competingFamilies
#print axioms MA.Housing51.simultaneousPreference
#print axioms MA.Housing51.assistanceNotApproval
#print axioms MA.Housing51.pending
#print axioms MA.Housing51.limitedReuse
#print axioms MA.Housing51.federalDifference
#print axioms MA.Housing51.alignedGrant
#print axioms MA.Housing51.grantWitness
#print axioms MA.Housing51.preparation
#print axioms MA.Housing51.advanceTrade
#print axioms MA.Housing51.distinctHalves
#print axioms MA.Housing51.perCertification
#print axioms MA.Housing51.tightest
#print axioms MA.Housing51.yearsAtMaximum
#print axioms MA.Housing51.priorAdvance
#print axioms MA.Housing51.dwellingGuarantee
#print axioms MA.Housing51.directedMarket
#print axioms MA.Housing51.notSameDebt
#print axioms MA.Housing51.parallelConditions
#print axioms MA.Housing51.endBalance
#print axioms MA.Housing51.coverageGap
#print axioms MA.Housing51.accessibleReduction
#print axioms MA.Housing51.exactOrMinimum
#print axioms MA.Housing51.forcedLoss
#print axioms MA.Housing51.taxException
#print axioms MA.Housing51.dualApproval
#print axioms MA.Housing51.proportionalProtection
#print axioms MA.Housing51.distinctStock
#print axioms MA.Housing51.dollarSale
#print axioms MA.Housing51.continuingTenant
#print axioms MA.Housing51.regionalAgency
#print axioms MA.Housing51.definitionWaiver
#print axioms MA.Housing51.countOrTerm
#print axioms MA.Housing51.extinguishment
#print axioms MA.Housing51.interpretationExcluded
#print axioms MA.Housing51.separateClocks
#print axioms MA.Housing51.shouldKnow
#print axioms MA.Housing51.processAccess
#print axioms MA.Housing51.reviewChain
#print axioms MA.Housing51.twoReviewPeriods
#print axioms MA.Housing51.effectOfDecision
#print axioms MA.Housing51.agendaDifference
#print axioms MA.Housing51.publicNotice
#print axioms MA.Housing51.hiringEquality
#print axioms MA.Housing51.beforeOrganization
#print axioms MA.Housing51.laterFunds
#print axioms MA.Housing51.interim
#print axioms MA.Housing51.cityThreshold
#print axioms MA.Housing51.twoCapacityLimits
#print axioms MA.Housing51.durationException
#print axioms MA.Housing51.limitedLease
#print axioms MA.Housing51.loanDurations
#print axioms MA.Housing51.phaseLimits
#print axioms MA.Housing51.signatureSurvives
#print axioms MA.Housing51.supplementary
#print axioms MA.Housing51.crossProject
#print axioms MA.Housing51.vested
#print axioms MA.Housing51.annualPlan
#print axioms MA.Housing51.auditorSwitch
#print axioms MA.Housing51.employmentTests
#print axioms MA.Housing51.judgment
#print axioms MA.Housing51.carrier
#print axioms MA.Housing51.reconvey
#print axioms MA.Housing51.parCheck
#print axioms MA.Housing51.twoSignatures
#print axioms MA.Housing51.ruralOption
#print axioms MA.Housing51.taxAgreement
#print axioms MA.Housing51.severed
#print axioms MA.Housing51.eighty
#print axioms MA.Housing51.islands
#print axioms MA.Housing51.silence
#print axioms MA.Housing51.emergencyCap
#print axioms MA.Housing51.separateNeed
#print axioms MA.Housing51.twoPreferences
#print axioms MA.Housing51.localSupply
