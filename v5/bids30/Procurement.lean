import Std
namespace MA.Bids30

/- Each row models ONE procurement method for ONE ordinary application.
   The legal characterization of submission and rendering is parameterized.
   No elapsed day is identified with a working day. -/
def initialNotice (received notified : Nat) (work : Nat → Nat) (written : Bool) :=
 received ≤ notified ∧ work received ≤ work notified ∧ work notified ≤ work received + 15 ∧ written=true

--@ 16827 16836|初审按收件至书面告知的工作日计，恰十五个工作日可落在二十一自然日后，延后一工作日或只口头告知均未过关|示例日历以零点开始每七天前五天工作，非实际假期；不要求告知为齐备结论
theorem workCalendar :
 let work := fun n : Nat => n/7*5+min (n%7) 5
 initialNotice 0 21 work true ∧ ¬ initialNotice 0 22 work true ∧ ¬ initialNotice 0 15 work false := by
 unfold initialNotice;decide

--@ 16827 16836|仅知道自然日间隔至多十五日，在计数单调且每天最多一个工作日的假设下可保证初审时间条件，不能反推收件日就是提交日|按工作日累计函数比较，工作日端点约定外给
theorem sufficientCalendar (w : Nat → Nat) (r n : Nat) (h : r≤n) (limit : n≤r+15)
 (mono : w r ≤ w n) (bounded : w n-w r≤n-r) : initialNotice r n w true :=
 ⟨h,mono,by omega,rfl⟩

/-- Complete application submission is optional. None means no attaching date in this model.
    No deadline under paragraph (2) is asserted until such a date exists. -/
def regDecision (complete : Option Nat) (decision : Nat) : Prop :=
 match complete with
 | none => True
 | some c => c≤decision ∧ decision≤c+60

def cm (stat complete ready decision delivery : Nat) :=
 ready ≤ decision ∧ regDecision (some complete) decision ∧ stat+60≤decision+delivery
def db (stat complete ready decision : Nat) :=
 ready ≤ decision ∧ regDecision (some complete) decision ∧ decision≤stat+60

--@ 35342 16827|若法条向机关作出决定比规章决定晚固定时距，第六十日前的规章决定可兼容；精确界限为早于六十日的天数不超过该时距|同日提交且齐备，已可裁决。delivery为解释变量而非当然的邮递宽限；两种决定若同一则取零
theorem renderingDifference (c d lag : Nat) (early : d<c+60) (notBefore : c≤d) :
 (cm c c c d lag ↔ c+60-d≤lag) ∧ ¬ cm c c c d 0 := by
 simp [cm,regDecision];omega

--@ 35342 16827|同时抵御法条从初次或齐备起算、决定事件合一或滞后的全部读法，唯一稳健时点为齐备后六十日且准备工作届时已完|普通完整申请，初次至齐备之间任意法条起点；仅所列读法，不把定性及时性数字化
theorem robustCM (first c ready d : Nat) (h : first≤c) :
 (∀ stat lag, first≤stat → stat≤c → cm stat c ready d lag) ↔
 (d=c+60 ∧ ready≤c+60) := by
 constructor
 · intro all
   have test := all c 0 h (Nat.le_refl c)
   simp [cm,regDecision] at test;omega
 · rintro ⟨eq,ok⟩ stat lag _ s
   simp [cm,regDecision];omega

--@ 35334 16836|对所有介于初次与齐备日的法条起点都及时，等价于规章决定不早于齐备和准备完成且最迟初次后六十日|普通设计施工，法条和规章的决定视为同一事件；不含尚未齐备的拒绝
theorem robustDB (first c ready d : Nat) (h : first≤c) :
 (∀ stat, first≤stat → stat≤c → db stat c ready d) ↔
 (max c ready≤d ∧ d≤first+60) := by
 constructor
 · intro all
   have test := all first (Nat.le_refl first) h
   simp [db,regDecision] at test;omega
 · rintro ⟨eq,ok⟩ stat f _
   simp [db,regDecision];omega

--@ 35334 16836|齐备后尚需若干日才可决定时，能兼顾初次提交和齐备起算的充要条件为补齐延迟加剩余准备日数不超六十日|准备日数为项目事实而非法定最低审查期，允许准备当日决定
theorem combinedDelay (first c prep : Nat) (h : first≤c) :
 (∃ d, db first c (c+prep) d) ↔ c-first+prep≤60 := by
 constructor
 · rintro ⟨d,t⟩;simp [db,regDecision] at t;omega
 · intro ok;exact ⟨c+prep,by simp [db,regDecision];omega⟩

--@ 35334 16836|迟齐备恰六十日再需一天准备，初次起算无解而完整起算可解；同一事实不能脱离起算解释认定冲突|假定收齐次日才可决定，法条起点分别取初次与齐备
theorem readinessWitness (f : Nat) :
 (¬∃ d, db f (f+60) (f+61) d) ∧ db (f+60) (f+60) (f+61) (f+61) := by
 constructor
 · rintro ⟨d,h⟩;simp [db,regDecision] at h;omega
 · simp [db,regDecision]

--@ 16827 16836|误把齐备书面告知当作齐备申请提交来启动终审期限，会恰在真实上限之后至误算上限之间错收逾期决定|完整文件提交在先且不晚于告知，决定不早于告知；不推补正日等于告知日
theorem wrongAnchor (c letter d : Nat) (h : c≤letter) (k : letter≤d) :
 (regDecision (some letter) d ∧ ¬regDecision (some c) d) ↔ c+60<d ∧ d≤letter+60 := by
 simp [regDecision];omega

--@ 35334 16836|初审及时不保证最后决定及时，收件、完整提交和法定提交均为第零日，十五日告知后再等六十日就逾期|示例前十五日全部计工作日，两个期限并行，不额外授予审查日
theorem notStacked : initialNotice 0 15 id true ∧ ¬db 0 0 15 75 ∧ db 0 0 15 60 := by
 simp [initialNotice,db,regDecision]

def denialOnIncomplete (missing writtenReasons : Bool) (complete : Option Nat) (decision : Nat) :=
 missing=true ∧ writtenReasons=true ∧ regDecision complete decision

--@ 35334 16836 16838|若初次材料即算法定申请而必交资料未补齐，法定截止前书面拒绝可以满足拒绝要求且规章齐备起算条件未触发|限缺失已足以拒绝的个案；不要求必先等待补齐，初审义务另计
theorem noCompleteDB (s : Nat) :
 denialOnIncomplete true true none (s+60) ∧ s+60≤s+60 ∧ ¬regDecision (some (s+61)) (s+60) := by
 simp [denialOnIncomplete,regDecision]

--@ 35342 16827 16829|若资料不全的拒绝也属于法条全部决定，及时告知尚未齐备不等于允许六十日前拒绝；第六十日可同时满足数值条件|普通初次即法定提交，规章齐备时钟未启动，同一决定事件；未判断定性及时性
theorem earlyDenialCM :
 initialNotice 0 10 id true ∧ denialOnIncomplete true true none 10 ∧ ¬ (0+60≤10) ∧
 denialOnIncomplete true true none 60 ∧ 0+60≤60 := by simp [initialNotice,denialOnIncomplete,regDecision]



/- Ordinary project-specific requests. Facts stand for the corresponding demonstrations,
   not predictions about what inspectors will find. -/
structure Submission where
  notified : Bool := true
  detailed : Bool := true
  formCompliance : Bool := true
  projectCostInfo : Bool := true
  authorityInfo : Bool := true
  planCapacityInfo : Bool := true
  fairnessInfo : Bool := true
  reasonsWritten : Bool := true
  designerInfo : Bool := true
  managerInfo : Bool := true
  extraRequired : Bool := false
  extraSupplied : Bool := false
  accurate : Bool := true
  approval : Bool := true
  voteRequired : Bool := false
  voteResultsIncluded : Bool := false
  procurementCapacity : Bool := true
  plan : Bool := true
  managementProcedures : Bool := true
  planApprovalAppropriate : Bool := false
  planApproved : Bool := false
  fairCompetition : Bool := true
  fairEvaluation : Bool := true
  fairReporting : Bool := true
  everyStage : Bool := true
  fairSelection : Bool := true
  appropriate : Bool := true
  managerQualifiedRetained : Bool := true
  designerQualifiedRetained : Bool := true
  cost : Nat := 5000000
  remainingIGRequirements : Bool := true

/-- CM = true; designerInfo stands for the specified professional for the chosen route. -/
def papers (cm : Bool) (s : Submission) :=
 s.detailed && s.formCompliance && s.projectCostInfo && s.authorityInfo && s.planCapacityInfo &&
 s.fairnessInfo && s.reasonsWritten && s.designerInfo && (!cm || s.managerInfo) &&
 (!s.extraRequired || s.extraSupplied)

def statutoryShowings (cm : Bool) (s : Submission) :=
 s.approval && (!s.voteRequired || s.voteResultsIncluded) &&
 s.procurementCapacity && s.plan && s.managementProcedures &&
 (!s.planApprovalAppropriate || s.planApproved) && s.fairCompetition && s.fairEvaluation &&
 s.fairReporting && (!cm || (s.everyStage && s.managerQualifiedRetained)) &&
 decide (s.cost≥5000000) && s.appropriate && s.reasonsWritten

def prescribed (cm : Bool) (s : Submission) :=
 s.notified && papers cm s && s.accurate && statutoryShowings cm s &&
 s.fairSelection && s.designerQualifiedRetained && s.remainingIGRequirements

--@ 35342 35334|两个审批条件彼此独立，治理机构已授权合同不能代替适用的公众投票结果，也不能代替在适当场合另需的管理方案批准|仅(a)五项展示，普通申请，默认其他事实已满足
theorem approvals (cm : Bool) :
 statutoryShowings cm {} ∧ ¬statutoryShowings cm { voteRequired := true } ∧
 ¬statutoryShowings cm { planApprovalAppropriate := true } ∧
 statutoryShowings cm { voteRequired := true, voteResultsIncluded := true, planApprovalAppropriate := true, planApproved := true } := by
 cases cm <;> decide

--@ 35334 16834 16837|设计施工申请即使列明技术顾问并达到法条五项展示，不满足规章最低的合格设计人员要求仍不能取得通知|提交的信息真实，不足之处在实质资格；未断言两类专业人必同一
theorem credentials :
 let s : Submission := { designerQualifiedRetained := false }
 papers false s ∧ statutoryShowings false s ∧ ¬prescribed false s := by decide

--@ 35342 16825 16828|风险施工管理已聘合格项目经理仍须在申请中提交经理资料且证明公平遴选，不能以管理能力或评估公平替代|仅展示与材料分离；公平遴选未并入一般评估
theorem managerFile :
 let absent : Submission := { managerInfo := false }
 let unfair : Submission := { fairSelection := false }
 statutoryShowings true absent ∧ ¬papers true absent ∧ papers true unfair ∧ ¬prescribed true unfair := by decide

--@ 35342 35334 16825 16834 16829 16838|附加信息只有在程序明确要求后才计入这组必交材料；补齐资料却答案不实仍落入拒绝路径|extraRequired为已依程序要求的额外资料，papers只判列项，不替代监察长初审结论
theorem addedRequest (cm : Bool) :
 prescribed cm {} ∧ ¬papers cm { extraRequired := true } ∧
 papers cm { extraRequired := true, extraSupplied := true, accurate := false } ∧
 ¬prescribed cm { extraRequired := true, extraSupplied := true, accurate := false } := by
 cases cm <;> decide

--@ 35329 35340 16826 16835 16828 16837|监察长另定的适用要求未满足时，达到明列最低项不产生必须批准结论|§12与§21提供制定依据，外部有效附加条件输入，未判具体新增条件合法性
theorem moreThanMinimum (cm : Bool) :
 let s : Submission := { remainingIGRequirements := false }
 statutoryShowings cm s ∧ papers cm s ∧ ¬prescribed cm s := by cases cm <;> decide

def resubmission (noNotice reasonsGiven corrected responded : Bool) :=
 noNotice && reasonsGiven && (corrected || responded)
def mustIssueOnReview (permitted meets : Bool) := permitted && meets

--@ 35342 35334 16829 16838|对拒绝理由作出回应即使未纠正也可进入重交审查；重交资格与重审后必须批准分离|未获通知且理由已书面提供，已按程序递交详细材料，不设法条未明定的自动展期
theorem responseOnly (meets : Bool) :
 let resubmit := resubmission true true false true
 resubmit=true ∧ (mustIssueOnReview resubmit meets ↔ meets=true) ∧
 ¬resubmission true true false false := by simp [resubmission,mustIssueOnReview]

inductive RecordKind where | application | outcome | internal deriving DecidableEq
inductive Access where | publicRecord | notYet | otherLaw deriving DecidableEq
def publicStatus (kind : RecordKind) (issued : Bool) : Access :=
 match kind with
 | .application => .publicRecord
 | .outcome => if issued then .publicRecord else .otherLaw
 | .internal => if issued then .otherLaw else .notYet

--@ 16825 16834|申请资料在决定前已属公共记录，监察长内部卷宗仍受暂时限制；拒绝签发后结果公开但不能推断一切内部材料必公开|区分申请与内部工作记录；otherLaw表示本规则不足决定其他公开义务，不裁一般保密例外
theorem classifiedAccess :
 publicStatus .application false = .publicRecord ∧ publicStatus .internal false = .notYet ∧
 publicStatus .outcome true = .publicRecord ∧ publicStatus .internal true = .otherLaw := by decide

def meetsExperience (registered : Bool) (years : Nat) :=
 decide (if registered then years≥5 else years≥7)
--@ 35338 35341 35342 16828|相当规模与复杂程度建筑施工监督经验相同时，仅在五至六年间，州注册建筑师或工程师与非注册人员能否跨过项目经理资历门槛有差异|适用§2对派任个人的定义，独立性及其他资质另查；内部员工也受资格要求
theorem credentialWindow (years : Nat) :
 (meetsExperience true years ≠ meetsExperience false years) ↔ years=5 ∨ years=6 := by
 simp [meetsExperience];omega

abbrev properOrder (manager designer filed : Nat) := manager<designer ∧ manager<filed ∧ designer<filed
--@ 35341 35342 16825|若以严格事件序号安排，经理到位与递交申请之间必须至少容纳一次独立的设计人采购，递交前同有二者仍可能次序错误|序号表示事件先后，同一天可有多步，绝非两个自然日法定等待；独立性外给
theorem roomForDesigner (m f : Nat) :
 (∃ d, properOrder m d f) ↔ m+2≤f := by
 constructor
 · rintro ⟨d,h⟩;unfold properOrder at h;omega
 · intro h;exact ⟨m+1,by unfold properOrder;omega⟩

def designers (designerVsFirm designerVsManager managerVsFirm : Bool) :=
 designerVsFirm && designerVsManager && managerVsFirm
--@ 35338 35341|设计人对施工管理公司及项目经理都独立，仍不保证项目经理对施工管理公司独立|独立关系按对称、非传递的资格事实输入
theorem independence : ¬designers true true false ∧ designers true true true := by decide



inductive Entity where
 | dcamm | port | mbta | water | college | umass | highway | other
 deriving DecidableEq, Repr
inductive Method where | cm | db deriving DecidableEq, Repr
def exempt (mbtaInserted : Bool) (method : Method) : Entity → Bool
 | .port | .water => true
 | .mbta => mbtaInserted
 | .dcamm | .college | .umass => method == .cm
 | .highway => method == .db
 | .other => false

def ordinary (isEligible : Bool) (value : Nat) (mbtaInserted : Bool) (m : Method) (e : Entity) :=
 isEligible && decide (value ≥ 5000000) && !exempt mbtaInserted m e

--@ 35342 35334 16824 16833|按规章定义随(d)名单更新的读法，2004至2015两条普通申请路径排除范围的改变恰只涉及MBTA|名单逐字分类，2004章193第27条和2015章46第113至114条另存会期法；机构继受关系另判
theorem namedChange (e : Entity) (m : Method) :
 (ordinary true 5000000 false m e ≠ ordinary true 5000000 true m e) ↔ e=.mbta := by
 cases m <;> cases e <;> decide

--@ 35342 35334 16824 16833|两套现行文本名单交集严格为港务局、水资源局及MBTA，高速公路部门与三家建筑类机构不可交叉借用豁免|限明文列举的名称，不处理改组或项目特别法
theorem namedIntersection (e : Entity) :
 (exempt true .cm e=true ∧ exempt true .db e=true) ↔ e=.port ∨ e=.water ∨ e=.mbta := by
 cases e <;> decide

--@ 35340 35342 35334|设计施工规则制定的咨询清单明引第4条第d款，若改用第16条名单则漏掉三类并增加一类|只判断按豁免名录列入的依据；仍可通过其他必要参与者路径咨询
theorem consultationDiff (e : Entity) :
 (exempt true .cm e ≠ exempt true .db e) ↔ e=.dcamm ∨ e=.college ∨ e=.umass ∨ e=.highway := by
 cases e <;> decide

--@ 35326 35331 16823 16832 16824 16833|造价追加到恰好五百万触发普通项目申请范围的变化，仅在项目与主体合格且未被该方式豁免时发生|以该次估算为准，假定选择该方式并请求通知，不将范围外等同全面免审
theorem breakPoint (eligible : Bool) (m : Method) (e : Entity) (value : Nat) :
 (ordinary eligible (value+1) true m e ≠ ordinary eligible value true m e) ↔
 (eligible=true ∧ exempt true m e=false ∧ value=4999999) := by
 unfold ordinary
 cases eligible <;> cases exempt true m e <;> simp <;> omega

/-- DB scope sensitivity. The section 15 heading's literal range does not include §16.
    Applied only under a stipulated import, not a silent emendation. -/
def worksReading (under39M under34 building : Bool) := (under39M || under34) && !building
--@ 35331 35332 35334 16832 16833|若引入§15项目定义，§14公共工程与§16(d)文字中的建筑项目不能在同一项目上同时成立；不能把两句未经解释就一并要求|§15首句自限1至8，3.03明引其中主体定义，是否外推项目定义未决；只检验重叠假设
theorem categoryIssue (road work building : Bool) :
 ¬(worksReading road work building=true ∧ building=true) := by
 cases building <;> simp [worksReading]

abbrev exemptSchedule (annual : Bool) (modified : Option Nat) (filed result : Nat) :=
 annual=true ∧ (∀ change, modified=some change → filed=change) ∧ filed≤result ∧ result≤filed+60
--@ 35342 35334|年度重报与变更即时重报是独立要求，若打算用同一提交满足二者，同年早于年报变更会使单用年报失败|两法(d)；时点粒度给定，立即按同一时点测试，首次程序审批六十日，修正快审未设具体天数
theorem sameSubmission (change annual result : Nat) (earlier : change<annual)
 (ok : annual≤result) (limit : result≤annual+60) :
 exemptSchedule true none annual result ∧ ¬exemptSchedule true (some change) annual result := by
 simp [exemptSchedule];omega

--@ 35342 16824 16827|风险施工管理豁免机构程序送审次日可以通过(d)的数值时限，即使该时点过早而不能满足(c)普通项目最低期限|只作期限对比，规章项目申请排除豁免机构；不把程序批准等同取得项目通知
theorem separateProcedure (s : Nat) :
 exempt true .cm .mbta ∧ exemptSchedule true none s (s+1) ∧ ¬(s+60≤s+1) := by
 simp [exemptSchedule,exempt]

def procurementGate (approvedProcedures noticeReceived twoPhase : Bool) (m : Method) (e : Entity) :=
 (if exempt true m e then approvedProcedures else noticeReceived) && twoPhase
--@ 35342 35334 16828 16837|机构程序已获准或普通项目已收通知都不替代两阶段选拔，缺任一适用环节不能通过合并筛查|比较既定审批和后续采购路径，不额外要求开工前完成全部采购，例外项目另查
theorem procurementStillRequired (a n : Bool) (m : Method) (e : Entity) :
 ¬procurementGate a n false m e := by simp [procurementGate]

abbrev issuedToUse (issued received used : Nat) := issued≤received ∧ received<used
--@ 35342 35334 16824 16828 16833 16837|普通程序中签发书面批准已早于使用但仍未通过接收条件，当且仅当使用不晚于接收时点|使用须在收到后，细分事件序号，同日可先收后用；仅取已签发且实际收到的轨迹
theorem transmission (i r u : Nat) (sent : i≤r) (reliance : i<u) :
 (¬issuedToUse i r u ↔ u≤r) ∧ i<u := by unfold issuedToUse;omega

abbrev cmShort (suitable : Nat) := suitable<3
abbrev dbShort (identified : Nat) := identified<2
--@ 35342 35334 35343 35335|同样数量且全被列入候选时，只有恰两家会使风险施工管理人数不足而设计施工人数足够|§5(f)不足须重招或转149章，§17(f)不足须重招并重作资格征询；不推达到人数即须授标
theorem shortlist (n : Nat) : (cmShort n ∧ ¬dbShort n) ↔ n=2 := by
 unfold cmShort dbShort;omega

def dbEligible (rating : Nat) := rating=0 ∨ rating=1
def phaseOneScale (rating : Nat) := rating=1 ∨ rating=2 ∨ rating=3
--@ 35335|设计施工第17条d项列举的综合评级中，能直接进入f项可收建议书邀请等级的仅有advantageous，不能擅自把not advantageous映为highly advantageous|0至3按高度有利、有利、不利、不可接受编码；仅字面交集，未消解用语错位
theorem ratingMismatch (g : Nat) : (phaseOneScale g ∧ dbEligible g) ↔ g=1 := by
 unfold phaseOneScale dbEligible;omega

abbrev summaryWindow (trigger filed : Nat) := trigger≤filed ∧ filed≤trigger+70
--@ 16830|若合同解除和工程完成都出现，要求同一报告同时满足两个假设起点，仅在两事件相距不超过七十日才可行|只作起点不明的稳健性分析，不主张原文or产生双重义务，完工定义另给，需按规定表格公开
theorem projectEnd (termination completion : Nat) (h : termination≤completion) :
 (∃ f, summaryWindow termination f ∧ summaryWindow completion f) ↔ completion≤termination+70 := by
 constructor
 · rintro ⟨f,x,y⟩;unfold summaryWindow at *;omega
 · intro k;exact ⟨completion,by unfold summaryWindow;omega⟩


/-- Uniform result of testing both statutory starts. A concrete request uses just one method. -/
abbrev safeDB (first complete ready d : Nat) :=
 ∀ start, first≤start → start≤complete → db start complete ready d
abbrev safeCM (first complete ready d : Nat) :=
 ∀ start lag, first≤start → start≤complete → cm start complete ready d lag

--@ 35334 16836 16838|设计施工若初次即法定提交，首次材料不全且六十一日后才齐备，则等待齐备批准无解，但此前书面拒绝并不必然迟延|假定可按缺失必需资料作拒绝，不把初审告知自动算拒绝，首次审查独立于重交
theorem denialVersusApproval (first complete : Nat) (late : first+60<complete) :
 (¬∃ d, safeDB first complete complete d) ∧
 (∃ rejection, first≤rejection ∧ rejection≤first+60 ∧ rejection<complete ∧
  denialOnIncomplete true true none rejection) := by
 constructor
 · rintro ⟨d,h⟩
   have t := (robustDB first complete complete d (by omega)).mp h
   omega
 · exact ⟨first+60,by simp [denialOnIncomplete,regDecision,late]⟩

--@ 35342 16827 16829|风险施工管理原申请在第六十日被拒后重交，若新申请齐备即日重新起算，稳健日期相对旧申请恰推迟两次提交的间隔；旧轮审批日不能复用|完整首件因未满足实质要求被拒，理由已书面给出且回应；重交另起时钟是假设，不声称法定重置
theorem freshAttempt (first second : Nat) (h : first+60<second) :
 resubmission true true false true ∧ safeCM first first first (first+60) ∧
 safeCM second second second (second+60) ∧ ¬safeCM second second second (first+60) ∧
 (second+60)-(first+60)=second-first := by
 unfold safeCM
 rw [robustCM first first first _ (by omega), robustCM second second second (second+60) (by omega),
   robustCM second second second (first+60) (by omega)]
 simp [resubmission];omega

--@ 35334 16836 16838|设计施工一次拒绝后新申请若重新计时可准时，沿用首次提交则必超时；两项初审即便都及时也无法选择哪种解释|普通申请两轮均齐备，第一次因未满足其他要求拒绝；重交已回应，工作日示例前五日全工作
theorem twoRounds :
 initialNotice 0 5 id true ∧ initialNotice 61 66 id true ∧
 db 0 0 5 60 ∧ resubmission true true true false ∧
 db 61 61 66 70 ∧ ¬db 0 61 66 70 := by simp [initialNotice,db,regDecision,resubmission]

end MA.Bids30
#print axioms MA.Bids30.workCalendar
#print axioms MA.Bids30.sufficientCalendar
#print axioms MA.Bids30.renderingDifference
#print axioms MA.Bids30.robustCM
#print axioms MA.Bids30.robustDB
#print axioms MA.Bids30.combinedDelay
#print axioms MA.Bids30.readinessWitness
#print axioms MA.Bids30.wrongAnchor
#print axioms MA.Bids30.notStacked
#print axioms MA.Bids30.noCompleteDB
#print axioms MA.Bids30.earlyDenialCM
#print axioms MA.Bids30.approvals
#print axioms MA.Bids30.credentials
#print axioms MA.Bids30.managerFile
#print axioms MA.Bids30.addedRequest
#print axioms MA.Bids30.moreThanMinimum
#print axioms MA.Bids30.responseOnly
#print axioms MA.Bids30.classifiedAccess
#print axioms MA.Bids30.credentialWindow
#print axioms MA.Bids30.roomForDesigner
#print axioms MA.Bids30.independence
#print axioms MA.Bids30.namedChange
#print axioms MA.Bids30.namedIntersection
#print axioms MA.Bids30.consultationDiff
#print axioms MA.Bids30.breakPoint
#print axioms MA.Bids30.categoryIssue
#print axioms MA.Bids30.sameSubmission
#print axioms MA.Bids30.separateProcedure
#print axioms MA.Bids30.procurementStillRequired
#print axioms MA.Bids30.transmission
#print axioms MA.Bids30.shortlist
#print axioms MA.Bids30.ratingMismatch
#print axioms MA.Bids30.projectEnd
#print axioms MA.Bids30.denialVersusApproval
#print axioms MA.Bids30.freshAttempt
#print axioms MA.Bids30.twoRounds
