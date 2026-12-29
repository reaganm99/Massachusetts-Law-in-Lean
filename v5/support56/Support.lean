import Std
namespace MA.Support56

/- I. Intake, assessment and case closing. -/
abbrev promptTreatment (courteous dignity fair timely : Bool) :=
  courteous=true ∧ dignity=true ∧ fair=true ∧ timely=true
abbrev referral (unmet request direct purchased : Bool) :=
  unmet=true ∧ request=true ∧ (direct=true ∨ purchased=true)
abbrev requestLog (date kind response : Bool) := date=true ∧ kind=true ∧ response=true
abbrev telephoneEquality (deaf access : Bool) := deaf=true → access=true
abbrev openRecord (seeksMore : Bool) := seeksMore=true

--@ 5527 5528 5674 5675 | 转介人获得公正、及时、尊重服务不代替听障电话可及性和逐件记录日期类别及行动 | 仅已提出的未满足需求，听障以规章TTD通道为准，及时为尽快可行为输入，其他要求齐
theorem accessAndRespect (d a : Bool) :
    (promptTreatment true true true true ∧ ¬telephoneEquality d a ↔ d=true ∧ a=false) ∧
    ¬promptTreatment true false true true ∧ ¬promptTreatment true true false true ∧
    referral true true true false ∧ ¬referral true false true false ∧
    ¬requestLog true true false ∧ requestLog true true true := by
  cases d <;> cases a <;> decide

--@ 5674 5675 5677 5678 | 完成信息转介登记与须开个案卷宗在不欲另申服务时分开，自营改用采购补充不改变这一门 | 仅请求已受理且无其他立案事由，个案记录以转介后愿申请其他服务为触发，不要求已经另获批准
theorem registerThenApply (p : Bool) :
    (referral true true false true ↔ referral true true true false) ∧
    (requestLog true true true ∧ ¬openRecord p ↔ p=false) ∧
    ¬referral true true false false := by
  simp [referral, requestLog, openRecord]

abbrev culturalDuty (native respects : Bool) := native=true → respects=true
abbrev higherStandard (state federal : Nat) := if federal<state then state else federal
abbrev refugeeContract (cultural linguistic : Bool) := cultural=true ∧ linguistic=true

--@ 5530 5535 | 原住民文化尊重不因未入部落丧失，适用印第安儿童福利法时较高州保护优先；规章所述难民项目承包者仅有文化能力不够 | 文化义务仅取身份不设会员门，保护层级须同一可比较权利，未以非会员推联邦适格，难民仅取历史项目的双能力条件
theorem moreProtection (s f : Nat) (linguistic : Bool) :
    (higherStandard s f≠f ↔ f<s) ∧
    ¬culturalDuty true false ∧ culturalDuty true true ∧
    (culturalDuty true true ∧ ¬refugeeContract true linguistic ↔ linguistic=false) := by
  simp [higherStandard, culturalDuty, refugeeContract]
  omega

abbrev assessmentPath (reopened fullAssessment update : Bool) :=
  if reopened then update=true else fullAssessment=true
abbrev freshAssessment (written notified refusal recorded collateral : Bool) :=
  written=true ∧ notified=true ∧
    (if refusal then recorded=true else collateral=true)

--@ 5722 5723 5725 | 已评结案再开只要求更新，当事人拒签外联授权经记载可不联系附带来源继续评估，但书面文档和告知仍须 | 先分新案与已评重开；后取须联系外部来源且只有授权障碍的新案，面谈及紧急服务另已履行，无支持即结案例外
theorem reopening (f u : Bool) :
    (assessmentPath true f u ∧ ¬assessmentPath false f u ↔ u=true ∧ f=false) ∧
    freshAssessment true true true true false ∧
    ¬freshAssessment true true false true false ∧ ¬freshAssessment true true true false false ∧
    ¬freshAssessment false true true true false ∧ ¬freshAssessment true false true true false := by
  cases f <;> cases u <;> decide

abbrev visitPlan (adult home child firstAdult firstChild : Nat) :=
  3≤adult ∧ 2≤home ∧ 2≤child ∧ firstAdult≤5 ∧ firstChild≤5
abbrev missedVisits (discussed before reasons result : Bool) :=
  discussed=true ∧ before=true ∧ reasons=true ∧ result=true

--@ 5725 | 住户成人和儿童总会面恰五次仍可能分配不合格，达成两项最低次数只能三加二；首次五个工作日及至少两次家访另检 | 单成人单儿童按人次非日次，儿童首次在现住所，无外居家长；确实无法完成时只测事前督导及记录不视为全免
theorem fiveVisits (a c h : Nat) (total : a+c=5) :
    (visitPlan a h c 5 5 ↔ a=3 ∧ c=2 ∧ 2≤h) ∧
    ¬visitPlan 3 2 2 5 6 ∧ ¬visitPlan 3 1 2 5 5 ∧
    missedVisits true true true true ∧ ¬missedVisits true false true true := by
  simp [visitPlan, missedVisits]
  omega

abbrev autoReview (newCase postDate supported waived : Bool) :=
  newCase=true ∧ postDate=true ∧ supported=true ∧ waived=false
abbrev potentialRevision (initialError newError : Bool) := initialError=true ∨ newError=true
abbrev mayClose (supported investigated : Bool) := supported=true ∧ investigated=true
abbrev requiredClose (refusal legal freshReport : Bool) :=
  refusal=true ∧ legal=false ∧ freshReport=false

--@ 5726 5874 5876 | 支持报告后可结案不等于必须结案，合理努力后仍拒绝且无诉讼或新报告依据才触发该强制支；评估后自动复核另看放弃 | 限1988年12月1日起新案、已调查完成且已评估，无其他强制原因；程序放弃不决定实体，新旧材料均可支持改判
theorem supportAndClose (l r w : Bool) :
    (mayClose true true ∧ ¬requiredClose true l r ↔ l=true ∨ r=true) ∧
    (autoReview true true true w ↔ w=false) ∧ ¬autoReview true false true false ∧
    potentialRevision false true ∧ potentialRevision true false := by
  cases l <;> cases r <;> cases w <;> decide

abbrev ordinaryClosure (consulted reviewed approved letter recourse : Bool) :=
  consulted=true ∧ reviewed=true ∧ approved=true ∧ letter=true ∧ recourse=true
abbrev commitmentEnd (adult achieved : Bool) := adult=true ∨ achieved=true
abbrev textClosure (sought approved declines : Bool) :=
  sought=true ∧ (approved=true ∨ declines=true)
abbrev officePolicy (sought approved custodyReturned dismissed : Bool) :=
  sought=true ∧ (approved=true ∨ (custodyReturned=true ∧ dismissed=true))

--@ 33134 5875 5877 | 已团聚未成年、目的已达且部门提出两项请求，未发生另行返还和撤案时，9.05评注与2017结案政策对继续结案的门差恰在法院不置评 | 固定法院有令、未作批准或驳回但明确基于行政裁量拒绝裁判才算不置评，非拖延；政策为外部对照，非另计ID，不将评注当强制正文
theorem noRuling (requested grant declines : Bool) :
    (textClosure requested grant declines ∧ ¬officePolicy requested grant false false ↔
      requested=true ∧ declines=true ∧ grant=false) ∧
    commitmentEnd false true ∧ ¬commitmentEnd false false ∧
    ¬ordinaryClosure true true true true false ∧ ¬ordinaryClosure true true false true true ∧
    officePolicy true false true true := by
  cases requested <;> cases grant <;> cases declines <;> decide

/- II. Fair hearings. -/
abbrev clients (received applied foster : Bool) :=
  received=true ∨ applied=true ∨ foster=true
abbrev hearingChannel (provider client subjectMatter : Bool) :=
  if provider || !client then 0 else if subjectMatter then 2 else 1
abbrev grievanceClock (filed reviewed : Nat) := filed≤30 ∧ reviewed≤21

--@ 5539 5540 5543 5576 5577 | 寄养父母以该身份属于客户，可听证事项即使误投申诉也应转听证；单纯签约机构自身无权启动两程序 | 只核程序归类，1申诉2听证0排除，另须核适格争议、受影响身份与时间，未把非客户法定个别权利一并排除
theorem disputeChannel (fair : Bool) :
    clients false false true ∧ clients false true false ∧
    (hearingChannel false true fair=2 ↔ fair=true) ∧
    hearingChannel false true false=1 ∧ hearingChannel true true fair=0 := by
  cases fair <;> decide

abbrev extensionRequest (written inTime : Bool) := written=true ∧ inTime=true
abbrev extendible (goodCause consistent : Bool) := goodCause=true ∧ consistent=true
abbrev deadline (day nextBusiness : Nat) (working : Bool) :=
  if working then day else nextBusiness

--@ 5574 5578 | 两段三十日及收件后二十一日用满恰五十一日，合计在限仍可逾单段；非工作日顺延与及时书面延期请求的自动延展不同 | 即交即收、两段末日为工作日的总时长，另示周末第三十日顺延，书面延期只在适用听证办公室规则处、裁决前，不推必批准
theorem twoPeriods (d r : Nat) (h : grievanceClock d r) :
    d+r≤51 ∧ (d+r=51 ↔ d=30 ∧ r=21) ∧
    ¬grievanceClock 31 20 ∧ deadline 30 32 false=32 ∧
    extensionRequest true true ∧ ¬extendible true false := by
  simp [grievanceClock] at h
  simp [grievanceClock, deadline, extensionRequest, extendible]
  omega

abbrev training (years initial annual : Nat) (legal : Bool) :=
  2≤years ∧ 40≤initial ∧ 25≤annual ∧ legal=true
abbrev recusal (prior indirect bias : Bool) := prior=true ∨ indirect=true ∨ bias=true
abbrev impartiality (written replaceOfficer : Bool) := written=true ∧ replaceOfficer=true

--@ 5541 | 首训与年训合计六十五小时不能替代分别四十及二十五，任一过去关联或偏见都触发回避，须书面通知且另派 | 仅量化履行训练要求，末句不合规不妨碍担任的文字保留，不据训练缺口自动撤销裁决，也不以末句豁免偏见
theorem separateTraining (i a : Nat) (h : i+a=65) :
    (training 2 i a true ↔ i=40 ∧ a=25) ∧ ¬training 1 40 25 true ∧
    recusal false true false ∧ recusal true false false ∧ recusal false false true ∧
    ¬impartiality true false := by
  simp [training, recusal, impartiality]
  omega

abbrev appearance (authorized : Bool) (delivery hearing : Nat) :=
  authorized=true ∧ delivery<hearing
abbrev motion (written : Bool) (delivery hearing : Nat) :=
  written=true ∧ delivery≤hearing
abbrev combine (fact law allAgree : Bool) :=
  (fact=true ∨ law=true) ∧ allAgree=true

--@ 5540 5550 5554 5555 | 书面代理出庭通知与书面动议的最后时点不同，听证中可提动议不补当日出庭备案；合并须共同事实或法律与全体同意 | 当日指听证过程中，材料齐全，合并已提议，保密放弃仅限听证；机构为被申诉方时可提动议
theorem jointMotion (d h : Nat) (f l : Bool) :
    (motion true d h ∧ ¬appearance true d h ↔ d=h) ∧
    (combine f l true ∧ ¬combine f l false ↔ f=true ∨ l=true) ∧
    ¬appearance false 1 2 := by
  simp [motion, appearance, combine]
  omega

abbrev absenceGround (absent asked granted : Bool) :=
  absent=true ∧ ¬(asked=true ∧ granted=true)
abbrev withdrawal (written signed : Bool) := written=true ∧ signed=true
abbrev shortNotice (good emergency : Bool) := good=true ∨ emergency=true

--@ 5556 5558 5568 | 仅书面请求书面审尚未获准时缺席仍可触发驳回，不同于已签撤回；缩短排期通知由紧急或正当原因各自支持 | 已收申请、只有缺席这一个可能理由，驳回为酌情，排延期与无障碍例外
theorem noAppearance (g : Bool) :
    (absenceGround true true g ↔ g=false) ∧ ¬absenceGround true true true ∧
    ¬withdrawal true false ∧ shortNotice true false ∧ shortNotice false true := by
  cases g <;> decide

abbrev reopened (beforeDecision notice orderly : Bool) (days : Nat) :=
  beforeDecision=true ∧ notice=true ∧ orderly=true ∧ 10≤days
abbrev transcriptRequest (transcript copy : Bool) := (transcript,copy)

--@ 5559 5560 5567 | 非正式审理仍须有序，决定前必要再开提前十个自然日书面通知；只申请录音副本不触发本人承担文字稿制作费 | 固定无缩期，按至少十日检验，副本只看应提供，未认定免费，无额外补助或法律例外
theorem orderAndRecord (d : Nat) :
    (reopened true true true d ∧ ¬reopened true true false d ↔ 10≤d) ∧
    ¬reopened false true true 10 ∧ ¬reopened true false true 10 ∧
    transcriptRequest false true=(false,true) := by
  simp [reopened, transcriptRequest]

abbrev agencyDecision (sent reversed requested : Bool) :=
  if !sent then 0 else if reversed then 2 else if requested then 1 else 0
abbrev yearlyReport (requests hearings decisions openCases : Bool) :=
  requests=true ∧ hearings=true ∧ decisions=true ∧ openCases=true
abbrev caseData (lag1 lag2 outcome : Bool) :=
  lag1=true ∧ lag2=true ∧ outcome=true

--@ 5573 5542 5575 | 已收原报告的指定机关遇推翻决定须送、其余经请求可送；年度总数齐不代逐案两个间隔及结果公开 | 仅限列名许可机构、ESE、OCA，2须1可，DA另条，数据库公开未给个人档案公开权
theorem reversalAndCounts (r : Bool) :
    (agencyDecision true r false=2 ↔ r=true) ∧ agencyDecision true false true=1 ∧
    agencyDecision false true true=0 ∧ yearlyReport true true true true ∧
    ¬yearlyReport true true true false ∧ ¬caseData true false true ∧ ¬caseData false true true := by
  cases r <;> decide

/- III. Contracts and family supports. -/
abbrev boughtChannel (openReferral referred eligible : Bool) :=
  eligible=true ∧ (openReferral=true ∨ referred=true)
abbrev compliantTerms (general minority access equality : Bool) :=
  general=true ∧ minority=true ∧ access=true ∧ equality=true
abbrev providerDelivery (criteria limitLiability : Bool) := criteria=true ∧ limitLiability=false
abbrev termination (grounds followsContract : Bool) := grounds=true ∧ followsContract=true

--@ 5730 5731 5732 5733 | 部门采购的开放转介可不经直接部门接触；非歧视条款缺失与索取免责书都可违约，有理由仍须依约终止 | 仅适格开放项目，general含服务年度一般条件，minority含语言文化及原住民，违约门以合同已经纳入要求为前提，非自动解约
theorem termsVsPerformance (r : Bool) :
    (boughtChannel true r true ∧ ¬boughtChannel false r true ↔ r=false) ∧
    ¬compliantTerms true true true false ∧ ¬compliantTerms true false true true ∧
    ¬providerDelivery true true ∧ providerDelivery true false ∧
    ¬termination true false ∧ termination true true := by
  simp [boughtChannel, compliantTerms, providerDelivery, termination]

abbrev jointPurchase (funded authorized eligible : Bool) :=
  funded=true ∧ authorized=true ∧ eligible=true
abbrev partnerStatus (town business agency individual : Bool) :=
  (town=true ∨ business=true) ∧ agency=false ∧ individual=false

--@ 5734 5735 5736 | 已获年度授权且服务获部门批准，镇或营利法人可作伙伴，个人或其他州机关可出资却不能仅以此身份作伙伴；咨询建议不代最终批准 | 固定PPPP项目和单一身份，排个人独资与非营利歧义以及同时为供应者，未认定本年已拨款
theorem contributorVsPartner (t b : Bool) :
    (partnerStatus t b false false ↔ t=true ∨ b=true) ∧
    ¬partnerStatus false false true false ∧ ¬partnerStatus false false false true ∧
    jointPurchase true true true ∧ ¬jointPurchase true false true ∧
    ¬jointPurchase false true true := by
  simp [partnerStatus, jointPurchase]

abbrev bidStage (expression commitment : Bool) := expression=true ∨ commitment=true
abbrev bindingStage (executed installments attached incorporated : Bool) :=
  executed=true ∧ installments=true ∧ attached=true ∧ incorporated=false

--@ 5737 5738 | 伙伴正式承诺可免前期意向，意向却不能替代中选后签署的分期明细承诺，需附约而不并入 | 另具签字及期间等明列内容，只测两阶段材料门，7.008(2)编号指向异常依7.009正文，不推其他合同有效性
theorem twoDocuments (i a : Bool) :
    (bidStage i false ∧ ¬bindingStage false true a false ↔ i=true) ∧
    bidStage false true ∧ ¬bindingStage true false true false ∧
    ¬bindingStage true true false false ∧ ¬bindingStage true true true true ∧
    bindingStage true true true false := by
  simp [bidStage, bindingStage]

abbrev agencyAgreement (directed written signed : Bool) :=
  directed=true ∧ written=true ∧ signed=true
abbrev interagency (dispute abuseRisk eligibleHearing : Bool) :=
  (dispute,dispute && abuseRisk,dispute && eligibleHearing)

--@ 5740 5741 | 跨机关归责争议须告知转处，儿童风险使转处不排立即服务，听证权也另保留；合作协议仍须专员指示及签名 | 固定旧机构名称，三位为通知、即时保护保留和原有救济保留，不创设新听证权，非现行转介地址
theorem referralDoesNotBar (risk h : Bool) :
    (interagency true risk h=(true,true,false) ↔ risk=true ∧ h=false) ∧
    interagency true false true=(true,false,true) ∧
    ¬agencyAgreement true true false ∧ ¬agencyAgreement false true true := by
  cases risk <;> cases h <;> decide

abbrev properInformation (sufficient requested signed : Bool) :=
  sufficient=true ∧ (requested=true → signed=true)
abbrev homeNeed (crisis injury maintain : Bool) :=
  (crisis=true ∨ injury=true) ∧ maintain=true
abbrev temporaryHelp (hours days : Nat) (homemaker : Bool) :=
  hours≤(if homemaker then 24 else 10) ∧ days≤30

--@ 5743 5744 5755 5756 | 同一主要照护者暂伤且两类需要都已评估，日十一至二十四小时且连续不超三十日才出现家务支持时长许可而临时照看超限 | 只核两项紧急数额上限，一种服务不能直接替代另一种，未假设可夜宿或实际批准
theorem temporaryHours (hours days : Nat) :
    homeNeed false true true ∧ ¬homeNeed true false false ∧
    (temporaryHelp hours days true ∧ ¬temporaryHelp hours days false ↔
      11≤hours ∧ hours≤24 ∧ days≤30) := by
  simp [temporaryHelp, homeNeed]
  omega

abbrev areaApproval (months weekly : Nat) := 12<months ∨ 10<weekly
abbrev regionalApproval (months weekly : Nat) := 24<months ∨ 30<weekly
abbrev supportPlan (other prevents item reasons written : Bool) :=
  other=true ∧ prevents=true ∧ reasons=true ∧ (item=true → written=true)

--@ 5744 5749 5750 | 家务及家庭支持中的家务劳动两档审批均有独立时间或工时触发，高档必触及低档文字；物品购买另须书面 | 基础半年、一次半年延长另核，未断定须双签或高可替低，家庭支持另取已有服务且可避免替代安置
theorem approvalBand (m w : Nat) :
    (regionalApproval m w → areaApproval m w) ∧
    (areaApproval m w ∧ ¬regionalApproval m w ↔
      (13≤m ∨ 11≤w) ∧ m≤24 ∧ w≤30) ∧
    ¬supportPlan true true true true false ∧ supportPlan true true false true false ∧
    ¬supportPlan false true false true false := by
  simp [regionalApproval, areaApproval, supportPlan]
  omega

abbrev feeExempt (protective caseManagement : Bool) :=
  protective=true ∨ caseManagement=true
abbrev mustTransfer (age : Nat) (singleChore : Bool) := age=60 ∧ singleChore=true
abbrev challenge (adverse transferOnly : Bool) := adverse=true ∧ transferOnly=false

--@ 5745 5751 5757 5780 | 家务、家庭支持、照看和直接向部门申请咨询均须资料充分，必要授权被要求时才出现未签障碍 | 四种同式义务合并证明，假定有权要求且仅此一种授权；不把评估阶段可继续的规定当作已经满足申请门
theorem authorizationDifference (s r : Bool) :
    (properInformation s false false ∧ ¬properInformation s r false ↔
      s=true ∧ r=true) ∧ ¬properInformation false false true ∧
    properInformation true true true := by
  cases s <;> cases r <;> decide

--@ 5746 5752 5758 5779 5781 | 家务、家庭支持、照看及咨询服务为保护性时免浮费，个案管理无需保护性；采购咨询的开放与封闭转介不等价 | 指规章列明必免，其他可能收费，封闭转介个案管理另守部门政策，非支持性托幼
theorem nonprotective (p : Bool) :
    (feeExempt p true ∧ ¬feeExempt p false ↔ p=false) ∧
    boughtChannel true false true ∧ ¬boughtChannel false false true := by
  simp [feeExempt, boughtChannel]

--@ 5747 5750 5753 | 仅收家务劳动到六十岁应转，家务支持或家庭支持的一般拒绝、减少、终止可申听证而单纯年龄移交被排除 | 只测恰满六十时点，非混合原因；不推出其他程序亦禁
theorem transferOnly (n : Nat) (single : Bool) :
    (mustTransfer n single ∧ ¬challenge true true ↔ n=60 ∧ single=true) ∧
    challenge true false ∧ ¬challenge false false := by
  simp [mustTransfer, challenge]

abbrev continuingBaby (protection preventive disability dayCareAbsent : Bool) :=
  protection=true ∨ preventive=true ∨ disability=true ∨ dayCareAbsent=true
abbrev renewedBaby (months hours extensions : Nat) :=
  months≤6+6*extensions ∧ hours≤10
abbrev inHome (age : Nat) (parent coResident : Bool) :=
  16≤age ∧ parent=false ∧ coResident=false

--@ 5755 5756 5759 5760 | 缺合适日托可独立进入持续照看，获批半年续期不扩每周十小时；在家照看付费仍排父母与同住成年人，终止可申听证 | 固定成人同住者、父母含另居，其他非同住者仍须满十六并合规；仅非紧急，无夜宿
theorem continuation (e : Nat) :
    continuingBaby false false false true ∧ continuingBaby false false true false ∧
    (renewedBaby 18 10 e ↔ 2≤e) ∧ ¬renewedBaby 6 11 e ∧
    ¬inHome 18 false true ∧ ¬inHome 18 true false ∧ inHome 16 false false ∧
    challenge true false := by
  simp [continuingBaby, renewedBaby, inHome, challenge]
  omega

abbrev concurrent (own older babies : Nat) (assistant : Bool) :=
  own+older+babies≤6 ∧ (babies≤2 ∨ assistant=true)
abbrev cluster (a b c helper : Bool) :=
  concurrent 3 0 (a.toNat+b.toNat+c.toNat) helper

--@ 5759 | 助手获批只放宽未满两岁上限，加入助手恰在婴儿至少三且含自家合计不超六时增加可行组合，已有四名年长者则永远无效 | 同一照看者同一时刻，自家孩子均已满两岁，助手实际在帮，不分割成两个照看者，其他资格与部门标准均过
theorem assistantMarginal (o n k : Nat) :
    (concurrent o n k true ∧ ¬concurrent o n k false ↔ 3≤k ∧ o+n+k≤6) ∧
    ((∀ b, concurrent o n b true ↔ concurrent o n b false) ↔ 4≤o+n) := by
  simp only [concurrent, or_true, Bool.false_eq_true, or_false, and_true]
  constructor
  · omega
  constructor
  · intro h
    have := h 3
    omega
  · intro h b
    omega

--@ 5759 | 固定三名年长自家孩子时，三个候选婴儿任取两人的接收或不接收组合在有无获批助手下都可实现，联合只多三人全收一种 | 只看本条人数门，固定监管对象均在场，助手状态是事实参数，非历史修法或实务名额保证
theorem anyPair (a b c h : Bool) :
    (∃ z, cluster a b z h) ∧ (∃ y, cluster a y c h) ∧ (∃ x, cluster x b c h) ∧
    (cluster a b c true ∧ ¬cluster a b c false ↔ a=true ∧ b=true ∧ c=true) := by
  refine ⟨⟨false,?_⟩,⟨false,?_⟩,⟨false,?_⟩,?_⟩ <;>
    cases a <;> cases b <;> cases c <;> cases h <;> decide

abbrev potentialAide (parent expectant primary risk : Bool) :=
  (parent=true ∨ expectant=true ∨ primary=true) ∧ risk=true
abbrev aideQualified (hours : Nat) (supervised recognizes : Bool) :=
  12≤hours ∧ supervised=true ∧ recognizes=true
abbrev sharing (law notice consent : Bool) := law=true ∨ (notice=true ∧ consent=true)
abbrev aideTerm (m : Nat) (written : Bool) := m≤12 ∨ (written=true ∧ m≤18)

--@ 5764 5765 5766 5767 | 处于风险中的准父母可单独进入亲职助理范围，培训至少十二小时且需督导，区域书面延长只增加十三至十八月，拒绝仍可听证 | 仅符合目标群、未断定必授权；法定强制披露另路，背景匹配可行性另核，文化尊重为底线
theorem parentAssistance (m : Nat) :
    potentialAide false true false true ∧ ¬potentialAide true false false false ∧
    aideQualified 12 true true ∧ ¬aideQualified 11 true true ∧ ¬aideQualified 12 false true ∧
    sharing true false false ∧ ¬sharing false true false ∧
    (aideTerm m true ∧ ¬aideTerm m false ↔ 13≤m ∧ m≤18) ∧ challenge true false := by
  simp [potentialAide, aideQualified, sharing, aideTerm, challenge]
  omega

abbrev activeCare (active need referralOK : Bool) :=
  active=true ∧ need=true ∧ referralOK=true
abbrev recheck (months useGap feeGap : Nat) (approved : Bool) :=
  useGap≤6 ∧ feeGap≤6 ∧ (12<months → approved=true)

--@ 5769 5770 5771 5775 | 有未结个案及需要仍须适当转介，服务继续与费用重定两个半年门不能互代，满十二月后继续另须地区主管批准 | 固定110章在案服务，不以收费复核推真有收费；有新情况可能更早，过渡项目另见606规章
theorem twoReviews (m a b : Nat) :
    (recheck m a b true ∧ ¬recheck m a b false ↔
      13≤m ∧ a≤6 ∧ b≤6) ∧
    ¬recheck 10 5 7 true ∧ ¬recheck 10 7 5 true ∧
    ¬activeCare true true false ∧ ¬activeCare true false true ∧ ¬activeCare false true true := by
  simp [activeCare, recheck]
  omega

abbrev incomeGate (meets waived : Bool) := meets=true ∨ waived=true
abbrev candidateFee (foster nonobligated waived : Bool) :=
  foster=false ∧ nonobligated=false ∧ waived=false
abbrev eecExempt (active initialTransition : Bool) :=
  active=true ∨ initialTransition=true

--@ 5772 5774 | 收入豁免不等于家长费豁免，寄养或无扶养义务亲属住所另免；对2026年EEC在案转介，加上个案可收费的旧候选仍不产生正额 | 仅转介成立且在案或首十二月过渡，额外禁止收费来自606 CMR 10.06(4)(b)外部核对，不作固定库计数，排其他服务
theorem otherFeeRule (f r w a t : Bool) :
    incomeGate false true ∧ ¬incomeGate false false ∧
    (candidateFee f r w ∧ ¬eecExempt a t ↔
      f=false ∧ r=false ∧ w=false ∧ a=false ∧ t=false) ∧
    ¬(candidateFee f r w ∧ ¬eecExempt true t) := by
  cases a <;> cases t <;> simp [candidateFee, eecExempt, incomeGate]

abbrev cure (n paidDay : Nat) := n<5 ∧ paidDay≤14
abbrev continuePending (arrears current : Bool) := arrears=true ∧ current=true
abbrev feeDisposition (success : Bool) (days : Nat) :=
  (if success then 1 else 2,decide (days≤14))

--@ 5776 5572 5773 5777 | 依法有费的抽象分支，同财政年第五张迟缴通知不能靠十四日补救，申诉仍可；未保持缴费不获继续，败诉欠缴与胜诉退款另从决定算十四日 | 已习惯性迟缴且无中止延长，付款日均可办，未判第五次与上诉续服的优先；适用2026年免家长费的转介不走欠费门
theorem payToContinue (n d : Nat) (h : 1≤n ∧ n≤5) :
    (¬cure n 14 ↔ n=5) ∧ ¬cure 1 15 ∧
    ¬continuePending true false ∧ ¬continuePending false true ∧ challenge true false ∧
    (feeDisposition true d=(1,true) ∧ feeDisposition false d=(2,true) ↔ d≤14) := by
  simp [cure, continuePending, challenge, feeDisposition]
  omega

abbrev counselingRemedy (denied reduced ended : Bool) :=
  denied=true ∨ reduced=true ∨ ended=true
abbrev shelterGround (runaway threatened homeless : Bool) :=
  runaway=true ∨ threatened=true ∨ homeless=true
abbrev shelterAccess (dept contract other : Bool) := dept=true ∨ contract=true ∨ other=true
abbrev transitionResidence (anonymous always covered : Bool) :=
  anonymous=true ∧ always=true ∧ covered=true
abbrev shelterFee (special approved : Bool) := special=true ∧ approved=true

--@ 5784 5785 5786 5787 | 家内威胁足以独立进入过渡妇女庇护评估，可直接向签约方申请，居所须匿名且全天候；普通免费与特列旧址浮费按特别条分 | 仅固定文本列举三支，非实际地址，其他机关受理后转介为可；特殊收费限暂置指定处家庭，非过渡妇女，未推现行可收费
theorem shelterChoices (h : Bool) :
    shelterGround false true false ∧ shelterGround true false false ∧
    shelterAccess false true false ∧ shelterAccess false false true ∧
    ¬transitionResidence true false true ∧ ¬transitionResidence false true true ∧
    (shelterFee h true ∧ ¬shelterFee false true ↔ h=true) := by
  simp [shelterGround, shelterAccess, transitionResidence, shelterFee]

--@ 5782 5781 5576 5577 | 即便保护性咨询免浮费，单纯减少服务争议仍须作为听证申请处理而不转一般申诉 | 固定客户已不利且具程序适格，非个案管理，其他事项可能走申诉
theorem feeFreeRemedy (r : Bool) :
    (feeExempt true false ∧
      hearingChannel false true (decide (counselingRemedy false r false))=2 ↔ r=true) ∧
    hearingChannel false true false=1 := by
  cases r <;> decide

abbrev mayOmitSpouse (excused divorcing best : Bool) :=
  excused=true ∧ divorcing=false ∧ best=true
abbrev smallPlacement (age : Nat) (agency blood step will approved : Bool) :=
  age≥14 ∨ agency=true ∨ blood=true ∨ step=true ∨ will=true ∨ approved=true
abbrev inquiryGate (report : Bool) (months : Nat) (good waiver memo : Bool) :=
  report=true ∧ (months≥6 ∨ (good=true ∧ waiver=true ∧ memo=true))

--@ 41512 41520 41528 | 成年血亲独自申请收养十岁儿童，血亲门已过仍要另核配偶与调查，五个月居住获豁免仍需报告及备忘 | 配偶在世且能参加，未走慈善机构或一方亲生子女路线，豁免备忘是独立合规要求，非撤销令依据
theorem relativePetition (divorcing report memo : Bool) :
    smallPlacement 10 false true false false false ∧
    ¬smallPlacement 10 false false false false false ∧
    (mayOmitSpouse true divorcing true ∧ inquiryGate report 5 true true memo ↔
      divorcing=false ∧ report=true ∧ memo=true) ∧
    inquiryGate true 6 false false false := by
  simp [smallPlacement,mayOmitSpouse,inquiryGate]

abbrev childWritten (age : Nat) (written : Bool) := age>12 → written=true
abbrev othersDispensed (age : Nat) (bestC : Bool) := age≥18 ∨ bestC=true
abbrev surrenderReady (day witnesses : Nat) (notary selected : Bool) :=
  day≥4 ∧ witnesses≥2 ∧ notary=true ∧ selected=true

--@ 41519 41522 | 照护人依第三条甲款取得最佳利益裁判只免其他人的同意，十三岁仍要本人书面同意；本州交出同意第四日为首个时间点 | 无独立第三条乙款裁判或其他例外，年为字面比较，日从出生日零起算，另假设见证人胜任且已遵守保密及存档
theorem individualConsent (day : Nat) (child : Bool) :
    othersDispensed 13 true ∧ ¬othersDispensed 13 false ∧ othersDispensed 18 false ∧
    (childWritten 13 child ↔ child=true) ∧
    (surrenderReady day 2 true true ↔ day≥4) ∧ ¬surrenderReady 4 2 true false := by
  simp [othersDispensed,childWritten,surrenderReady]

abbrev newspaper (foundHere foundling waived : Bool) (weeks gap : Nat) :=
  foundHere=false ∧ foundling=false ∧ waived=false ∧ weeks=3 ∧ gap≥7
abbrev afterNotice (proper appearedObjected : Bool) := proper=true ∧ appearedObjected=false
abbrev lateAppeal (prior waived dispensed : Bool) (days : Nat) :=
  prior=false ∧ waived=false ∧ dispensed=false ∧ days≤120

--@ 41525 41527 41514 | 应同意者在州内找不到时，连续三周各登一次且末次提前一周，合法通知后无人出席反对可继续；完全无通知另有实际知悉后120日酌准上诉 | 非弃婴且无同意、免除或另加要求，合法通知和无通知分别设案，不将公告直接等同知情
theorem twoNoticePaths (gap days : Nat) :
    (newspaper false false false 3 gap ↔ 7≤gap) ∧
    ¬newspaper false true false 3 7 ∧ afterNotice true false ∧
    ¬afterNotice false false ∧ (lateAppeal false false false days ↔ days≤120) ∧
    ¬lateAppeal false true false 1 := by
  simp [newspaper,afterNotice,lateAppeal]

abbrev filing (nonmarital searched : Bool) := nonmarital=true → searched=true
abbrev fatherNotice (earlyClaim earlyFinding dispensed : Bool) :=
  (earlyClaim=true ∨ earlyFinding=true) ∧ dispensed=false
abbrev filingProof (days : Nat) (sameTimeRegistered : Bool) :=
  days≤5 ∧ sameTimeRegistered=true

--@ 5834 41526 | 非婚生子女由部门职员递状前必查登记，未查出声明也可能因既有父亲裁判触发通知；登记证明与寄母亲挂号通知同步 | 母亲已有效交出，声明或父亲裁判先于交出，排除免同意令；登记五日从登记计，非递状期限
theorem fatherRecord (n : Nat) :
    ¬filing true false ∧ filing true true ∧ fatherNotice false true false ∧
    ¬fatherNotice true true true ∧ (filingProof n true ↔ n≤5) ∧
    ¬filingProof 4 false := by simp [filing,fatherNotice,filingProof]

abbrev offerFine (excluded : Bool) (fine : Nat) := excluded=false ∧ 100≤fine ∧ fine≤1000
abbrev paidFine (excluded : Bool) (fine : Nat) := excluded=false ∧ 5000≤fine ∧ fine≤30000

--@ 41515 | 非豁免者登报招揽与收取安置对价两项单独罚金幅度相离，非金钱对价也可属后者 | 已分别认定行为，仅测单项罚金路径，不论监禁、数罪合并或付费是否合法
theorem adoptionFine (n : Nat) :
    (offerFine false n → ¬paidFine false n) ∧ ¬offerFine true 500 ∧
    paidFine false 5000 ∧ ¬paidFine true 5000 := by
  simp [offerFine,paidFine]
  omega

abbrev designation (requested matched againstBest reasons : Bool) :=
  requested=true → matched=true ∨ (againstBest=true ∧ reasons=true)
abbrev chambersDuty (partyRequest contested othersConsent : Bool) :=
  partyRequest=true ∧ (contested=false ∨ othersConsent=true)

--@ 41529 41533 | 宗教指定有要求但不合最佳利益而未采纳仍须记理由；争议听审仅一方请求不足以要求内庭，公众排除另计 | 假设交出时已有指定，测试法条程序，无宗教分类合宪性或政策适用判断
theorem contestedProcess (reasons consent : Bool) :
    (designation true false true reasons ∧ chambersDuty true true consent ↔
       reasons=true ∧ consent=true) ∧ ¬designation true false false true ∧
    chambersDuty true false false := by simp [designation,chambersDuty]

abbrev seeDocket (judge good : Bool) := judge=true ∧ good=true
abbrev seeNameRecord (petitioner judge good : Bool) :=
  petitioner=true ∨ seeDocket judge good
abbrev nonidentifying (age : Nat) (self written safe : Bool) :=
  written=true ∧ safe=true ∧ ((age≥18 ∧ self=true) ∨ (age<18 ∧ self=false))
abbrev specialCert (requested oldName naturalNames : Bool) :=
  requested=true → oldName=false ∧ naturalNames=false

--@ 41530 41531 41534 41517 | 成年被收养人书面索非识别性生亲医疗资料通过机构门，不因系本人直接开放法院收养索引；新改名案有申请人例外，特种证书另隐旧名 | 固定合格收养机构持有资料，无足够识别线索；非识别查询限本人或养父母，不含第5A报告，特种证应养父母请求
theorem recordChannels (age : Nat) (requester : Bool) :
    (nonidentifying age requester true true ↔
      ((age≥18 ∧ requester=true) ∨ (age<18 ∧ requester=false))) ∧
    ¬nonidentifying 18 true true false ∧ ¬seeDocket false true ∧
    seeNameRecord true false false ∧ ¬specialCert true true false :=
  by simp [nonidentifying,seeDocket,seeNameRecord,specialCert]

abbrev changeReady (publicOK reportRequested records : Bool) :=
  publicOK=true ∧ reportRequested=true ∧ records=true
abbrev readyOld (gate excuse posted : Bool) := gate=true ∧ (excuse=true ∨ posted=true)
abbrev readyNew (gate reason ordered posted : Bool) :=
  gate=true ∧ ((reason=true ∧ ordered=true) → posted=true)
abbrev decemberReturn (entered health probation : Bool) :=
  entered=true → health=true ∧ probation=true

--@ 41516 41517 41518 | 旧制无免公告事由与新制无命公告事由，改名流程门差异恰在其他条件齐全却未公告；入令后十二月回报仍须两机关 | 普通成年单独改名，旧新申请分别在2025年11月25日前后，不跨期；不推实际裁判，排除收养附改名
theorem noticeReform (x y z posted : Bool) :
    let g := decide (changeReady x y z)
    (readyNew g false false posted ∧ ¬readyOld g false posted ↔
       x=true ∧ y=true ∧ z=true ∧ posted=false) ∧
    ¬readyNew true true true false ∧ readyOld true true false ∧
    ¬decemberReturn true true false ∧ ¬decemberReturn true false true := by
  cases x <;> cases y <;> cases z <;> cases posted <;> decide

abbrev recommendation (age : Nat) (special approved harm parents child best : Bool) :=
  (age<12 → special=true ∧ approved=true) ∧ harm=true ∧ parents=true ∧
  (age>12 → child=true) ∧ best=true
abbrev dcfPacket (age : Nat) (signed agency lawyer : Bool) :=
  childWritten age signed ∧ agency=true ∧ lawyer=true

--@ 5835 41536 41519 | 在十二岁精确界点，按开区间读法既无低龄特批要求也不触发超龄签字条件；开放收养建议不替代协议中部门和儿童律师的书面许可 | 仅测试比较符而不裁定生日或整个十二岁期间，已知分离有害、双方家长同意、部门认最佳利益，DCF监护，法院审查另计
theorem contactAge (age : Nat) :
    (recommendation age false false true true false true ∧ dcfPacket age false true true ↔
       age=12) ∧ ¬dcfPacket 12 true true false ∧
    recommendation 11 true true true true false true ∧
    ¬recommendation 13 true true true true false true := by
  simp [recommendation,dcfPacket,childWritten]
  omega

abbrev preEnds (adopt guard : Bool) := adopt=true ∨ guard=true
abbrev postEnforce (age : Nat) (written prior incorporated merged : Bool) :=
  age<18 ∧ written=true ∧ prior=true ∧ incorporated=true ∧ merged=false
abbrev modifyContact (oldQty newQty : Nat) (material necessary newDuty : Bool) :=
  material=true ∧ necessary=true ∧ newQty≤oldQty ∧ newDuty=false

--@ 41522 41536 41537 | 收养令使终止后联系协议失效；另签书面协议获事先法院批准且纳入但未合并时，十八岁界前方可执行，法院修改不得加量或新增义务 | 已完成最终批准和送达代理要求，限执行程序中实质重大变化且修改对最佳利益必要，接触量同单位，具体履行为唯一违约救济
theorem contactChange (age n : Nat) :
    preEnds true false ∧ preEnds false true ∧
    (postEnforce age true true true false ∧ modifyContact 6 n true true false ↔
      age<18 ∧ n≤6) ∧ ¬postEnforce 14 true true true true ∧
    ¬modifyContact 6 4 true true true := by
  simp [preEnds,postEnforce,modifyContact]

abbrev decreeTerms (capacity sworn record unavailable finalText : Bool) :=
  capacity=true ∧ sworn=true ∧ (record=true ∨ unavailable=true) ∧ finalText=true
abbrev decisionEffect (valid otherRestriction breach : Bool) :=
  (valid,valid && !otherRestriction,valid && breach)

--@ 41521 41533 41536 41538 | 两处同一句终局性用语不增加第二个独立条件；联系违约本身不动收养效力，第6C和6D也不剥夺养亲代决权 | 假定有效收养且仅变化违约事实，三位为令有效、代决权保留、违约另处理，固定其他卷宗齐备且法官已认无法取得证明，未排除其他法定途径
theorem finalClause (clause breach : Bool) :
    (decreeTerms true true false true clause ∧ clause=true ↔
      decreeTerms true true false true clause) ∧ ¬decreeTerms true true false false true ∧
    decisionEffect true false breach=(true,true,breach) ∧
    decisionEffect true true breach=(true,false,breach) := by cases breach <;> simp [decreeTerms,decisionEffect]

abbrev formerVested (vested : Bool) (oldRight : Nat) :=
  if vested then oldRight else 0
abbrev localEquivalence (lawful proof : Bool) := lawful=true ∧ proof=true
abbrev relatesBack (joint priorDeath : Bool) (months : Nat) :=
  joint=true ∧ priorDeath=true ∧ months≤3

--@ 41513 41541 41535 | 已证合法外州收养可主张同等财产继受，后次共同收养申请一方死后第三个月可追溯裁定，已归属权益不因此消灭 | 两案相继，仅测第9条同权与第10条既得权益保留；排除日期临界、具体遗产归属及第7条另有规定
theorem secondDecree (months : Nat) :
    localEquivalence true true ∧ ¬localEquivalence true false ∧
    (relatesBack true true months ↔ months≤3) ∧
    formerVested true 100=100 ∧ formerVested false 100=0 := by
  simp [localEquivalence,relatesBack,formerVested]

abbrev livingGate (months : Nat) (waived : Bool) := 12≤months ∨ waived=true
abbrev mustConsider (months age : Nat) (waiveHome waiveAge : Bool) :=
  livingGate months waiveHome ∧ (12≤age ∨ waiveAge=true)
abbrev papers (written signature notified : Bool) :=
  (written=true → signature=true) ∧ (written=false → notified=true)

--@ 5837 5838 | 监护实施仅转引前三项，把它当完整考虑门会多收住所门已过但不到十二岁且未获年龄豁免者；父母未书面同意须依法通知 | 已判断不可返家且无合理收养机会，最佳利益两豁免分别已行使才计；不以漏引推定政策冲突或自动批准
theorem threeNotFour (months age : Nat) (w a : Bool) :
    (livingGate months w ∧ ¬mustConsider months age w a ↔
      livingGate months w ∧ age<12 ∧ a=false) ∧
    ¬papers false false false ∧ papers false false true ∧ ¬papers true false true := by
  cases a <;> cases w <;> simp [mustConsider,livingGate,papers] <;> omega

abbrev subsidyReview (state : Bool) (age : Nat) :=
  age≠(if state then 22 else 21)
abbrev guardReview (age : Nat) (extended : Bool) := age<18 ∨ extended=true
abbrev extensionReview (age : Nat) := age<22

--@ 5545 5833 5840 | 二十一岁终止收养补贴仅州资助一侧可走该听证；监护补贴十八至二十一岁未获延长时终止本身与拒绝延长的听证门相反 | 严格限10.06(5)(d)及(6)(d)年龄例外，其他事项走申诉，未外推已过领取年龄或实际资格
theorem twoAppeals (age : Nat) :
    subsidyReview true 21 ∧ ¬subsidyReview false 21 ∧ ¬subsidyReview true 22 ∧
    (extensionReview age ∧ ¬guardReview age false ↔ 18≤age ∧ age<22) ∧
    guardReview 19 true := by
  simp [subsidyReview,guardReview,extensionReview]
  omega

abbrev adoptionClaim (request agreement decree pay : Nat) (other : Bool) :=
  request<decree ∧ agreement<decree ∧ decree<pay ∧ other=false
abbrev guardianCap (iv receipts other : Bool) (cost : Nat) :=
  if receipts && !other then min cost (if iv then 2000 else 400) else 0

--@ 5830 5841 | 收养一次性报销须终局前请求并完成协议、终局后支付；监护有凭据且无其他可报渠道时两资金上限产生差额恰在合格费超四百 | 两个独立安置，前者特需儿童DCF安置，后者DCF安置的亲属监护且终局后附票，金额整美元为上界，收养无固定同一金额
theorem nonrecurring (d n : Nat) :
    (adoptionClaim d 4 5 6 false ↔ d<5) ∧ ¬adoptionClaim 1 5 5 6 false ∧
    (guardianCap true true false n > guardianCap false true false n ↔ n>400) ∧
    guardianCap true true true n=0 ∧ guardianCap false false false n=0 := by
  simp [adoptionClaim,guardianCap]
  omega

abbrev stateReview (otherwiseNot family needs : Bool) :=
  otherwiseNot=true → family=true ∧ needs=true
abbrev renewSubsidy (reentered available terminated died : Bool) :=
  reentered=true ∧ available=true ∧ (terminated=true ∨ died=true)
abbrev successorTransfer (funds background visited standards : Bool) :=
  funds=true ∧ background=true ∧ visited=true ∧ standards=true

--@ 19511 5829 5839 | 已获认定的特需儿童重返替代照护且重新可收养时，养亲死亡或权利终止均可保留后次资格；监护继任转补贴另需家访和背景审查 | 州补贴目标群体固定为否则不能妥为安置或收养者，核定金额另考虑家庭与儿童；继任依7.303末段州资金酌情情形，非自动
theorem subsequentFamily (death endRights : Bool) :
    (renewSubsidy true true endRights death ↔ endRights=true ∨ death=true) ∧
    ¬stateReview true true false ∧ ¬stateReview true false true ∧
    ¬renewSubsidy false true true true ∧ ¬successorTransfer true true false true ∧
    ¬successorTransfer true false true true := by simp [renewSubsidy,successorTransfer,stateReview]

abbrev maCard (resident agreement certified reciprocal : Bool) :=
  resident=true ∧ agreement=true ∧ certified=true ∧ reciprocal=true
abbrev compactTail (years : Nat) (receiving nonlocal active : Bool) :=
  years≥1 ∧ receiving=true ∧ nonlocal=true ∧ active=true

--@ 19512 | 他州协议特需儿童在本州的医疗识别须互惠和认证副本；书面退出满一年生效后当日开始受保存的跨州在领群体只保至援助终止 | 固定DTA备案与年检，退出生效日已领取且州际居住区别均已核实，未判断实际州是否签约
theorem reciprocalAssistance (years : Nat) :
    ¬maCard true true true false ∧ ¬maCard true true false true ∧
    (compactTail years true true true ↔ years≥1) ∧ ¬compactTail 2 true true false := by
  simp [maCard,compactTail]

abbrev prohibitedExclusion (funded means grandfather : Bool) :=
  funded=true ∧ means=true ∧ grandfather=false
abbrev sameTerms (family normal : Bool) := family=normal

--@ 19517 5831 | 收养家庭适用同条件不免一般费用；有拨款且非旧保留类别，仅因收入拒绝违反限制，即使普通家庭也被同样拒绝 | 固定服务合格和部门确实提供，不扩展至1978年7月22日前可按财力拒绝之类别，费用高低另审
theorem equalExclusion (base : Bool) :
    (sameTerms false base ∧ prohibitedExclusion true true false ↔ base=false) ∧
    ¬prohibitedExclusion true true true ∧ ¬sameTerms false true := by
  cases base <;> decide


abbrev fosterForm (refs : Nat) (collateral cori : Bool) :=
  refs≥2 ∧ collateral=true ∧ cori=true
abbrev contractGate (n base extra : Nat) := n≤base ∧ n≤extra
abbrev applicationClose (afterSending secondStart : Nat) (contact uninterested : Bool) :=
  30<afterSending ∧ ((contact=true ∧ uninterested=true) ∨ secondStart+30<afterSending)

--@ 5792 5800 | 合同家庭仍需两名推荐人和调查同意，合同更严的人数上限仅剔除两线之间的安置数；失联重寄通知使第二期限不必等于第六十日 | 已过初筛，人数为假设合同条款，未收完整表，第二起算日分别为已联系或失联后寄信，按整日届满
theorem contractualApplication (n base extra : Nat) :
    (n≤base ∧ ¬contractGate n base extra ↔ extra<n ∧ n≤base) ∧
    ¬fosterForm 1 true true ∧ ¬fosterForm 2 true false ∧ fosterForm 2 true true ∧
    ¬applicationClose 61 34 false false ∧ applicationClose 65 34 false false ∧
    applicationClose 35 34 true true := by
  simp [contractGate,fosterForm,applicationClose]
  omega

abbrev ethics (file placement : Nat) := file<placement
abbrev placementVote (day firstContact : Nat) (written : Bool) :=
  day<firstContact ∧ written=true
abbrev ownArea (best rights noKin related named objects : Bool) :=
  best=true ∧ ((rights=true ∧ noKin=true) ∨ related=true ∨ (named=true ∧ objects=false))
abbrev transferCase (another contracted : Bool) := another=true ∨ contracted=true

--@ 5796 5797 | 部门职员同区安置即使是亲属仍须最佳利益、事前伦理申报与委员会书批，特准后可转其他地区或承包机构 | 州职员已获证，明确有先行安置接触，检查在首次接触前已批准的充分时序，非紧急、非中央办公室，父母反对只封指定支
theorem sameArea (n : Nat) (kin : Bool) :
    (ownArea true false false kin true true ∧ ethics n 5 ↔ kin=true ∧ n<5) ∧
    ownArea true true true false false true ∧ ¬ownArea false true true true true false ∧
    placementVote 2 3 true ∧ ¬placementVote 2 3 false ∧ transferCase false true ∧
    ¬transferCase false false := by cases kin <;> simp [ownArea,ethics,placementVote,transferCase]

abbrev outsideDuty (field assistant counsel : Bool) :=
  field=true ∧ assistant=true ∧ counsel=true
abbrev vendorStaff (written permission : Bool) (day study placement : Nat) :=
  written=true ∧ permission=true ∧ day<study ∧ day<placement

--@ 5798 5799 | 部门职员职责外建立联系须三方事前书准，合同服务人员欲任寄养人仅赶在安置前获准可能已晚 | 单独申请，承包方已书面致信并征询完毕，不将征询视为三人批准
theorem differentRoles (n : Nat) :
    ¬outsideDuty true false true ∧ ¬outsideDuty true true false ∧
    (n<10 ∧ ¬vendorStaff true true n 5 10 ↔ 5≤n ∧ n<10) ∧
    ¬vendorStaff false true 1 5 10 := by
  simp [outsideDuty,vendorStaff]
  omega

abbrev familyTerms (eachParent agent renewed noCorporal privacy : Bool) :=
  eachParent=true ∧ agent=true ∧ renewed=true ∧ noCorporal=true ∧ privacy=true
abbrev assessmentRequired (report homeActor moved corporal urgent : Bool) :=
  (report=true ∧ homeActor=true) ∨ moved=true ∨ corporal=true ∨ urgent=true
abbrev pairedStudy (months days : Nat) (allSteps : Bool) :=
  months≤3 ∧ days≤30 ∧ allSteps=true

--@ 5804 5807 | 年协议载禁体罚和保密不排体罚后强制重评，非家人责任报告单独不强制；合并评估须三月内到期、书面通知后三十日内完成有限重评且做足步骤 | 假定已获证培训，年签与实际履行分开，两个时钟起点分别为开始和书面通知，无其他触发时也可酌评
theorem reviewAfterSignature (months days : Nat) (actor : Bool) :
    familyTerms true true true true true ∧ ¬familyTerms true true false true true ∧
    assessmentRequired false false false true false ∧
    (assessmentRequired true actor false false false ↔ actor=true) ∧
    (pairedStudy months days true ↔ months≤3 ∧ days≤30) ∧ ¬pairedStudy 1 10 false := by
  simp [familyTerms,assessmentRequired,pairedStudy]

abbrev continueLicense (decided sent : Bool) := ¬(decided=true ∧ sent=true)
abbrev resumeTrack (months : Nat) (renewal : Bool) : Nat :=
  if months>6 then 2 else if renewal then 1 else 0
abbrev personalClosure (request meeting confirmation copy : Bool) :=
  request=true ∧ meeting=true ∧ confirmation=true ∧ copy=true

--@ 5806 5809 5810 | 自请关闭书面申请、会面、确认并给副本。六个月内复办随原两年周期择续证或年度重评，超过则新申请；未书面通知续证结果原证继续 | 三轨0年评1续证2新证，非强制撤证，待续证期间的原证延续仅论未关闭户
theorem reopenLicense (months : Nat) :
    ¬personalClosure true false true true ∧ ¬personalClosure true true false true ∧
    (resumeTrack months true ≠ resumeTrack months false ↔ months≤6) ∧
    resumeTrack 7 true=2 ∧ continueLicense true false ∧ ¬continueLicense true true := by
  by_cases h : months>6 <;> simp [personalClosure,resumeTrack,continueLicense,h] <;> omega

abbrev removalDisposition (bestStay : Bool) := (!bestStay,bestStay)
abbrev revocationNotice (reasons fair appealInfo filed : Bool) :=
  reasons=true ∧ (fair=true → appealInfo=true) ∧ filed=true
abbrev removalChallenge (terminated parent sibling appliedNotDenied pending : Bool) :=
  terminated=false ∧ parent=false ∧
    (sibling=true → appliedNotDenied=true ∨ pending=true)
abbrev parentCopy (inFile unrestricted : Bool) := inFile=true ∧ unrestricted=true

--@ 5806 5808 5814 5815 5545 | 复评撤证且未决定留置时须转出，撤证本身可听证、因此转去另一寄养家的移出另被排除；通知副本入档不消除保密限制 | 仅普通寄养人10.06(4)，通知已载停安置、协议终止、返证等，撤证和移出同时才可合并；留置则转特定儿童户
theorem dualDecisions (appealInfo clear : Bool) :
    removalDisposition false=(true,false) ∧ removalDisposition true=(false,true) ∧
    (revocationNotice true true appealInfo true ∧ parentCopy true clear ↔
      appealInfo=true ∧ clear=true) ∧ ¬removalChallenge true false false false false := by
  simp [removalDisposition,revocationNotice,parentCopy,removalChallenge]

abbrev temporaryReview (friend sitter : Bool) := friend=false ∧ sitter=false
abbrev notifyMissing (surrender waived court : Bool) := (!(surrender || waived),court)
abbrev noReturn (decided : Bool) := decided=true

--@ 5811 5812 5814 5545 | 暂时交亲属要先请示，朋友家过夜不在该门内。失踪时父母通知豁免不排法院交付案的少年缓刑办公室通知；失而不返作移出，改安置手足处有例外的例外 | 普通寄养家原非手足户，无其他排除。已申请未拒或拒绝挑战待决可听证，送亲生父母则另排除；双位是父母和缓刑办公室
theorem runawayRemoval (applied pending : Bool) :
    temporaryReview false false ∧ ¬temporaryReview true false ∧
    notifyMissing true false true=(false,true) ∧ notifyMissing false false false=(true,false) ∧
    (noReturn true ∧ removalChallenge false false true applied pending ↔
      applied=true ∨ pending=true) ∧ ¬removalChallenge false true false true true := by
  simp [temporaryReview,notifyMissing,removalChallenge,noReturn]

abbrev medicalPacket (passport complete supplement record alternate : Bool) :=
  passport=true ∧ (complete=true ∨ supplement=true) ∧ (record=true ∨ alternate=true)
abbrev recordTransfer (moveHome moveAgain moved : Bool) :=
  (moveHome=true ∨ moveAgain=true) → moved=true

--@ 5805 5820 | 医护护照缺用药资料可用附页补，但不能以附页替掉护照本身；教育资料可用等效文件，返家或另置护照同行 | 固定安置后且其余资料均在，教育文件完整，未主张补件替代社工及医方填写
theorem passportAsymmetry (passport supplement alt : Bool) :
    (medicalPacket passport false supplement false alt ↔
      passport=true ∧ supplement=true ∧ alt=true) ∧
    ¬recordTransfer true false false ∧ ¬recordTransfer false true false := by
  simp [medicalPacket,recordTransfer]

abbrev healthTraining (social providers : Bool) := social=true ∧ providers=true
abbrev pghFallback (feasible compliant : Bool) := feasible=false ∧ compliant=true
abbrev routineLate (months : Nat) := months>12
abbrev routineSchedule (days : Nat) (promptDental : Bool) := days≤14 ∧ promptDental=true

--@ 5817 5818 5819 5822 | 三岁以上且医牙均超一年须补排，医疗两周内安排、牙科尽快无统一十四日；PGH不可行仍推广守标准者，培训不能只及社工 | 固定七岁且此前医牙同日，按表的例行间隔计，培训为持续定期；不把排程当检查已完成或推广当指定
theorem medicalCalendar (months days : Nat) :
    (routineLate months ∧ ¬routineSchedule days true ↔ months>12 ∧ days>14) ∧
    ¬routineSchedule 10 false ∧ pghFallback false true ∧ ¬pghFallback false false ∧
    ¬healthTraining true false ∧ ¬healthTraining false true := by
  simp [routineLate,routineSchedule,pghFallback,healthTraining]

abbrev urgentAtPlacement (needs hasCard appropriate time : Bool) :=
  (needs && !hasCard, needs && appropriate && time)
abbrev procurement (clear requested arranged documented reported : Bool) :=
  clear=true ∧ requested=true ∧ arranged=true ∧ documented=true ∧ reported=true

--@ 5821 5822 5823 | 安置即需急救而无卡，时间不足不走委托仍须办临时卡；另委托日常就诊应明确职责、照护方安排、索书证并报告健康变化 | 双位为临时卡义务和急救委托许可，只处理采购与记录，不处理治疗同意，假定确有健康变化
theorem healthDelegation (card time : Bool) :
    (urgentAtPlacement true card true time=(true,false) ↔ card=false ∧ time=false) ∧
    urgentAtPlacement true true false true=(false,false) ∧
    ¬procurement false true true true true ∧ ¬procurement true true true false true ∧
    ¬procurement true true true true false := by cases card <;> cases time <;> decide

abbrev civilResponse (serious parentsAct appropriate : Bool) :=
  (serious,!parentsAct && appropriate,false)
abbrev injuryCosts (necessary writtenPrior massPaid : Bool) :=
  necessary=true ∧ writtenPrior=true ∧ massPaid=false

--@ 5825 5826 | 严重伤害需报总法律顾问且司法监护人路线与父母起诉选择关联，工作人员不能自行代诉；寄养额外照护开支须事先书定且未由MassHealth报销 | 假定过失所致并需额外设备，三位为报告、请求任命、部门直接代诉，求偿与费用项目分立
theorem injuryResponse (parents mass : Bool) :
    (civilResponse true parents true=(true,true,false) ∧ injuryCosts true true mass ↔
      parents=false ∧ mass=false) ∧ ¬injuryCosts true false false ∧
    civilResponse true false false=(true,false,false) :=
  by cases parents <;> cases mass <;> decide

abbrev outStateResidence (special unsuitable lessRestrictive contract compact licensed : Bool) :=
  special=true ∧ unsuitable=true ∧ lessRestrictive=false ∧ contract=true ∧
  compact=true ∧ licensed=true
abbrev inpatientSteps (business elapsed : Nat) (immediate referrals : Bool) :=
  business≤5 ∧ elapsed≤30 ∧ immediate=true ∧ referrals=true

--@ 19509 19513 5816 | 部门兼照护监护的住院儿童获不宜续住通知后，五工作日定类型并立即转介、三十日转跨机关组是两钟；特需且寄养不宜也不能省外州设施许可或契约程序 | 第23条取2008章321第8节，三十日不改写成工作日；假定已即启出院规划并判断无更少限制可行方式，排除医疗机构
theorem hospitalToCare (elapsed : Nat) :
    (inpatientSteps 5 elapsed true true ↔ elapsed≤30) ∧ ¬inpatientSteps 6 15 true true ∧
    ¬outStateResidence true true false true false true ∧
    ¬outStateResidence true true false true true false ∧
    ¬outStateResidence true true true true true true := by
  simp [inpatientSteps,outStateResidence]

abbrev reviewPanel (unit others outside : Nat) (worker supervisor : Bool) :=
  unit=1 ∧ others=2 ∧ 1≤outside ∧ outside≤others ∧ worker=false ∧ supervisor=false
abbrev compliantReview (gap : Nat) (notify timePlace heard : Bool) :=
  gap≤6 ∧ notify=true ∧ timePlace=true ∧ heard=true

--@ 19520 5805 | 一名专组加两名其他成员至少一名外部，直接社工不得入席；半年复核且第119章26条程序须预告寄养人时间地点和陈述权 | 两类事件分别履行并不必同日，经验培训及尽量代表性等已核，资格排除不否定参与，限儿童案
theorem fosterReview (outside : Nat) :
    (reviewPanel 1 2 outside false false ↔ 1≤outside ∧ outside≤2) ∧
    ¬reviewPanel 1 2 1 true false ∧ ¬reviewPanel 1 2 1 false true ∧
    ¬compliantReview 6 true true false ∧ ¬compliantReview 7 true true true := by
  simp [reviewPanel,compliantReview]

abbrev yearlyPlacement (sept regions costs endings : Bool) :=
  sept=true ∧ regions=true ∧ costs=true ∧ endings=true
abbrev twiceWelfare (first second racial transition : Bool) :=
  first=true ∧ second=true ∧ racial=true ∧ transition=true

--@ 19513 19514 | 九月一日住宿安置年报满足分区费用和去向不代替半年报中的种族差异与超龄离开状况 | 第23条取2008章176第45节，与章321同号并存；其余内容含减少过度代表措施和全部收件人已固定
theorem twoReportSeries (racial transition : Bool) :
    (yearlyPlacement true true true true ∧ twiceWelfare true true racial transition ↔
      racial=true ∧ transition=true) ∧ ¬twiceWelfare true false true true ∧
    ¬yearlyPlacement false true true true := by simp [yearlyPlacement,twiceWelfare]

abbrev dueTransfer (years : Nat) (unknown unclaimed : Bool) :=
  7≤years ∧ unknown=true ∧ unclaimed=true
abbrev trustDeposit (approved interest : Bool) := approved=true ∧ interest=true
abbrev returnedTrust (principal priorGrowth : Nat) (cert ag : Bool) :=
  if cert && ag then principal + priorGrowth else 0

--@ 19507 19508 | 部门信托须存计息账户，受托人受益者成年后连续失联七年仍无人认领才进年度移交；转财政后新增收益不随核准本金交付 | 固定十一月三十日核算，移交前增长已计入移交额，审计长证明及总检察长书批，两期利息实际值外给
theorem growthBoundary (years principal prior later : Nat) :
    ¬trustDeposit true false ∧ (dueTransfer years true true ↔ years≥7) ∧ ¬dueTransfer 8 false true ∧
    returnedTrust principal prior true true=principal+prior ∧
    returnedTrust principal prior false true=0 ∧
    (returnedTrust principal prior true true=principal+prior+later ↔ later=0) := by
  simp [trustDeposit,dueTransfer,returnedTrust]

abbrev fiscalInspection (federal audit authorizing connected : Bool) :=
  federal=true ∧ (audit=true ∨ authorizing=true ∨ connected=true)
abbrev monthlyLedger (amount certified detailed vouchers : Bool) :=
  amount=true ∧ certified=true ∧ detailed=true ∧ vouchers=true
abbrev part74Listed (sectionNo : Nat) := sectionNo≠23 ∧ sectionNo≠52

--@ 19518 19510 5827 | IV-B月支出须报额并凭细录票据认证；联邦付款稽核查阅不因旧拨款清单列74.23和74.52例外而当然消失 | 第7.131仅就固定州文的45 CFR清单排除两款，不断言旧联邦规范仍在，财务直接关联且无其他保密阻却
theorem fiscalAudit (n : Nat) :
    (¬part74Listed n ↔ n=23 ∨ n=52) ∧ fiscalInspection true true false false ∧
    fiscalInspection true false true false ∧ ¬fiscalInspection false true true true ∧
    ¬monthlyLedger true true true false ∧ ¬monthlyLedger true false true true := by
  simp [part74Listed,fiscalInspection,monthlyLedger]
  omega


abbrev schoolChild (age : Nat) (diploma : Bool) := 3≤age ∧ age≤21 ∧ diploma=false
abbrev writtenMandate (voluntary specific : Bool) := voluntary=false ∨ specific=true
abbrev emergencyReferral (delay : Nat) (emergency : Bool) := emergency=true ∧ delay≤7
abbrev bothDistricts (shifting old newDistrict : Bool) :=
  shifting=true → old=true ∧ newDistrict=true

--@ 5843 5844 5845 | 志愿安置未明授特殊教育亲权不消失转介程序，紧急先入住须一周内转介，教育责任将变更时书面通知新旧两学区 | 固定未毕业且有特教需要，delay仅表示入住后转介，排除事前已转介，不将旧术语当现行教育法定义
theorem schoolMove (age delay : Nat) :
    (schoolChild age false ∧ emergencyReferral delay true ↔
      3≤age ∧ age≤21 ∧ delay≤7) ∧ ¬schoolChild 18 true ∧
    ¬writtenMandate true false ∧ ¬emergencyReferral 1 false ∧
    ¬bothDistricts true true false ∧ ¬bothDistricts true false true := by
  simp [schoolChild,emergencyReferral,writtenMandate,bothDistricts,and_assoc]

abbrev splitIEP (total day : Nat) (setDay : Bool) :=
  if setDay then (day,total-day) else (total/2,total/2)
abbrev agencyBinding (director designee : Bool) := director=true ∨ designee=true

--@ 5843 5844 5846 | 502.5日校需求另因非教育原因住校，有无日费率两法给同样分摊当且仅当所定日费率为住宿全价一半；签字仍独立 | 固定两机构、IEP会议具备成员、适用旧分类，收费单位可细分使总费为偶数，日费不超过总费，输出学区和部门
theorem residentialCost (half day : Nat) (h : day≤2*half) :
    (splitIEP (2*half) day true = splitIEP (2*half) day false ↔ day=half) ∧
    (splitIEP (2*half) day true).1 + (splitIEP (2*half) day true).2 = 2*half ∧
    agencyBinding false true ∧ ¬agencyBinding false false := by
  simp [splitIEP,agencyBinding]
  omega

abbrev stateVisit (days : Nat) (ends vacation : Bool) :=
  ends=true ∧ (days<30 ∨ (30<days ∧ vacation=true))
abbrev compactPresumption (days : Nat) (ends : Bool) := ends=true ∧ days≤30
abbrev stayRequest (study supervise : Bool) := study=true ∨ supervise=true

--@ 5848 5850 | 有定期的社会访问仅以州定义两项积极分支测试，相对全国第九规章第四段三十日以内推定，恰在第三十日漏触发；监督或调查请求另列 | 目的明确且非安置，均无请求时才比较；假期例外为州文超过三十日且全在假期；不把沉默当成必须适用公约
theorem visitBoundary (days : Nat) (vac : Bool) :
    (compactPresumption days true ∧ ¬stateVisit days true vac ↔ days=30) ∧
    ¬stateVisit 5 false true ∧ stateVisit 31 true true ∧
    stayRequest true false ∧ stayRequest false true := by
  cases vac <;> simp [compactPresumption,stateVisit,stayRequest] <;> omega

abbrev schoolInstitution (fullYear foster other : Bool) :=
  fullYear=false ∧ foster=false ∧ other=false
abbrev homeProgram (months : Nat) (controls schoolResidential notice valid : Bool) :=
  months≤6 ∧ controls=true ∧ schoolResidential=false ∧ notice=true ∧ valid=true
abbrev hostSite (school24 : Bool) := if school24 then 0 else 1

--@ 5848 5851 5853 | 学校只管教学、家庭全天住宿的跨州项目，学校的教育机构属性不延伸到家庭；采用预备报告不超六月，通知时及安置全程须有效许可 | 固定学校可满足义务教育、无杂项服务，学校0家庭1，父母全权控制，家庭需证，转家另属新安置
theorem hostFamily (months : Nat) :
    schoolInstitution false false false ∧ ¬schoolInstitution true false false ∧
    hostSite false=1 ∧ (homeProgram months true false true true ↔ months≤6) ∧
    ¬homeProgram 1 true false false true ∧ ¬homeProgram 1 false false true true ∧
    ¬homeProgram 1 true true true true := by simp [schoolInstitution,homeProgram,hostSite]

abbrev hospital (acute discharges replacement outpatient : Bool) :=
  acute=true ∧ discharges=true ∧ replacement=false ∧ outpatient=false
abbrev ancillaryOnly (incidental ends : Bool) := incidental=true ∧ ends=true
abbrev maternityException (medical deliveryOnly : Bool) := medical=true ∧ deliveryOnly=true

--@ 5848 5850 5852 | 单为急性病住院且附带照管随疗程终止，两条排除可并行；疗毕仍供替代照管则不能只凭设施名称排除，孕产之家还核分娩时段 | 只比较定义与7.505具体排除门，未将7.503(6)的其他医疗设施泛词直接覆盖全部混合机构，非治疗建议
theorem medicalHome (ends deliveryOnly : Bool) :
    hospital true true false false ∧ ancillaryOnly true true ∧
    ¬hospital true false true false ∧ (ancillaryOnly true ends ↔ ends=true) ∧
    (maternityException true deliveryOnly ↔ deliveryOnly=true) ∧
    ¬maternityException false true := by simp [hospital,ancillaryOnly,maternityException]

abbrev parentTriggers (agency voluntary changed noncustodial : Bool) :=
  agency=true ∨ voluntary=true ∨ (changed=true ∧ noncustodial=true)
abbrev noDelay (trial unfit concerns : Bool) := trial=true ∧ unfit=false ∧ concerns=false
abbrev delayFilter (trigger prohibited : Prop) := trigger ∧ ¬prohibited

--@ 5850 5854 | 原文中的机构安置、变更原判给原无监护父母与请求调查，均不可机械推出能在Xaden事实下暂扣永久监护待公约调查 | 过滤器只是排除一类错误，未证明允许迟延；Knox已认不适格与案件待决构成区分；未裁定有疑虑未达不适格标准时的处理
theorem parentPlacement (unfit concerns : Bool) :
    let trigger := parentTriggers true false false false ∨ stayRequest true false
    (trigger ∧ ¬delayFilter trigger (noDelay true unfit concerns) ↔
       unfit=false ∧ concerns=false) ∧
    ¬parentTriggers false false false true ∧ parentTriggers false false true true ∧
    ¬noDelay true true false := by
  simp [delayFilter,parentTriggers,stayRequest,noDelay]

abbrev independentIncoming (dept agency : Bool) := dept=false ∧ agency=false
abbrev designatedPlan (dept agency administrator : Bool) :=
  (dept=true ∨ agency=true) ∧ administrator=true
abbrev unrelatedBar (agency noncitizen priorStudy : Bool) :=
  agency=false ∧ ¬(noncitizen=true ∧ priorStudy=true)

--@ 5855 5856 19359 | 入州指名书面交出不等于可独立办理，经认可机构安置仍要管理员批准；非公民事先持证机构家访仅破第6(c)该禁门 | 非亲属收养，指名和独立为不同维度，旧机构名和第28A章交叉引用仅按文本取门，不从法定例外推出获批
theorem identifiedAdoption (agency approval : Bool) :
    (¬independentIncoming false agency ∧ ¬designatedPlan false agency approval ↔
      agency=true ∧ approval=false) ∧
    unrelatedBar false false true ∧ ¬unrelatedBar false true true ∧
    ¬designatedPlan false false true := by cases agency <;> cases approval <;> decide

abbrev ordinaryExempt (sender receiver : Bool) := sender=true ∧ receiver=true
abbrev sendingType (international caused : Bool) :=
  (international=false ∧ caused=true)
abbrev incomingPermit (related application bond : Bool) :=
  related=true ∨ (application=true ∧ bond=true)

--@ 5850 5857 5858 33154 | 私人非机构监护人送法定亲属的通常例外须双端符合；境外出生不排州际因送，直接跨国入州则另核第36条书面和保证 | 分情形，普通例外不含外州法院专为本州收养任命监护；跨国案私人送非亲家庭、未事先完成收养，无其他豁免
theorem borders (caused : Bool) :
    ordinaryExempt true true ∧ ¬ordinaryExempt true false ∧
    ¬ordinaryExempt false true ∧ (sendingType false caused ↔ caused=true) ∧
    ¬sendingType true true ∧ ¬incomingPermit false true false ∧
    ¬incomingPermit false false true := by simp [ordinaryExempt,sendingType,incomingPermit]

abbrev placementMove (familyMoves childMoves runaway : Bool) :=
  (familyMoves && childMoves && !runaway,runaway && childMoves)
abbrev parentalMoveOnly (parentMoves childStays : Bool) :=
  parentMoves=true ∧ childStays=true

--@ 5859 5860 5812 | 原州内寄养，父母单独迁州不触发；儿童随寄养家庭迁州与失踪自行越境分入安置和返还两轨，失踪本地即时报告仍须做 | 固定跨州目的地为缔约州，双位为7.512迁州与7.513返留转引，旧附录编号只作路由，不断言当前返还程序
theorem childMoves (lost : Bool) :
    parentalMoveOnly true true ∧ placementMove false false false=(false,false) ∧
    placementMove true true false=(true,false) ∧
    (placementMove false true lost=(false,true) ↔ lost=true) ∧
    notifyMissing false true true=(false,true) := by cases lost <;> decide

abbrev authorizedRoute (deputy designee : Bool) := deputy=true ∨ designee=true
abbrev outbound (ma other privateOrg licensed adoption costs health : Bool) :=
  ma=true ∧ other=true ∧ (privateOrg=true → licensed=true) ∧
    (adoption=true → costs=true ∧ health=true)
abbrev incoming (publicMember bond application approval : Bool) :=
  (publicMember=true ∨ (bond=true ∧ application=true)) ∧ approval=true

--@ 5849 5861 5863 | 私人机构外送收养须提前书告两管理员并附执照、费用及医疗背景；缔约州公署送入免保证与特定申请，却不免预先书准 | 部门转办经副专员办公室，已出生，核若干必要文件，7.516缺层级的(a)(b)按(3)(a)(b)，另假定其他要求齐全
theorem documentException (bond application approval : Bool) :
    authorizedRoute false true ∧ ¬authorizedRoute false false ∧
    ¬outbound true false true true true true true ∧
    ¬outbound true true true false true true true ∧
    ¬outbound true true true true true false true ∧
    (incoming true bond application approval ∧ ¬incoming false bond application approval ↔
      approval=true ∧ (bond=false ∨ application=false)) := by
  cases bond <;> cases application <;> cases approval <;> decide

abbrev receivingCost (covered : Bool) (rate units : Nat) := if covered then rate*units else 0
abbrev senderBackstop (shift defaulted : Bool) := shift=false ∨ defaulted=true
abbrev placingLaw (conflict custody retained : Bool) :=
  conflict=true ∨ custody=false ∨ retained=false

--@ 5862 5864 5865 | 接收州认定给付类别，寄养率取麻州；对外合同移转后第三人违约仍由本州发送方兜底，安置法冲突时接收州优先 | 仅本州外送，金额为同费率单位乘积；他州本地保护权不因一般照护管辖留存而消失，刑罚另循行使州
theorem paymentAndLaw (covered defaulted : Bool) (rate units : Nat) :
    (senderBackstop true defaulted ↔ defaulted=true) ∧
    (receivingCost covered rate units=0 ↔ covered=false ∨ rate=0 ∨ units=0) ∧
    ¬placingLaw false true true ∧ placingLaw true true true ∧
    placingLaw false false true := by cases covered <;> simp [receivingCost,senderBackstop,placingLaw,Nat.mul_eq_zero]

abbrev endGround (adopt adult supports released concurrence : Bool) :=
  adopt=true ∨ adult=true ∨ supports=true ∨ (released=true ∧ concurrence=true)
abbrev continuedFinance (stillHere need adopted released concurrence : Bool) :=
  stillHere=true ∧ need=true ∧ adopted=false ∧ ¬(released=true ∧ concurrence=true)

--@ 5863 5864 5868 | 预期因身心障碍十八后仍需安置时，法定成年给出终止根据却不自动切断入州先决财务协议；获准解除和收养分别排除 | 假定接收州已达成年且仍在麻州需援助，测试7.516(6)特别协议和一般管辖及终止门，非确定给付
theorem majorityDifference (released approval : Bool) :
    endGround false true false false false ∧
    (continuedFinance true true false released approval ↔
      released=false ∨ approval=false) ∧
    ¬continuedFinance true true true false false ∧
    ¬endGround false false false true false := by
  cases released <;> cases approval <;> decide

abbrev curePlacement (violated corrected ended : Bool) :=
  violated=true → corrected=true ∨ ended=true
abbrev twoViolations (applies sentInBreach : Bool) :=
  (applies && sentInBreach, applies && sentInBreach)

--@ 5866 5867 5868 | 适用公约却违法送置，双州安置法违规；须纠正或终止，但无四类事由不能用单方终止代替纠正 | 假定持续安置、无其他事由，行政转介仍酌情，未判断刑责，关闭可行性还需别的条件
theorem correctionOnly (corrected ended : Bool) :
    twoViolations true true=(true,true) ∧
    (curePlacement true corrected ended ∧
      (ended=true → endGround false false false false false) ↔
      corrected=true ∧ ended=false) := by cases corrected <;> cases ended <;> decide

abbrev studyDisclosure (requested localTerms : Bool) := requested=true ∧ localTerms=true
abbrev interstateAppeal (aggrieved action omission : Bool) :=
  aggrieved=true ∧ (action=true ∨ omission=true)

--@ 5863 5869 5870 | 受请三十日内完成家庭研究及建议，与按本州同等条件交资料分立；部门不作为不因没有积极决定当然失去听证入口 | 限适格受损者、部门为接收机构，10.00程序另核；保密不因可听证而消失
theorem silenceAndStudy (d : Nat) (terms : Bool) :
    (¬(d≤30 ∧ studyDisclosure true terms) ↔ 30<d ∨ terms=false) ∧
    interstateAppeal true false true ∧ ¬interstateAppeal false true true := by
  cases terms <;> simp [studyDisclosure,interstateAppeal]


abbrev homeJurisdiction (age months : Nat) (fromBirth : Bool) :=
  (age<6 ∧ fromBirth=true) ∨ (age≥6 ∧ months≥6)
abbrev recentHome (months : Nat) (absent parentRemains : Bool) :=
  months≤6 ∧ absent=true ∧ parentRemains=true
abbrev independentChange (otherLost declined maNow : Bool) :=
  (otherLost=true ∨ declined=true) ∧ maNow=true

--@ 41374 41381 | 出生不足六月按从出生居住；整六月连续期间计入暂离，离州后原家州六个月内合格父母仍居可留入口，但不能无视他州先判 | 定义中的合格照顾者固定，起诉前连续居住，变更仅就实质相符他州判决的必要门，非宣布最终管辖
theorem homeClock (n : Nat) :
    homeJurisdiction 5 5 true ∧ ¬homeJurisdiction 5 4 false ∧
    homeJurisdiction 6 6 true ∧
    (recentHome n true true ∧ ¬recentHome n true false ↔ n≤6) ∧
    ¬independentChange false false true ∧ ¬independentChange true true false := by
  simp [homeJurisdiction,recentHome,independentChange]

abbrev addressDuty (shelter protect waiver : Bool) :=
  shelter=false ∧ ¬(protect=true ∧ waiver=true)
abbrev documentsDue (known already : Bool) := known=true ∧ already=false
abbrev joinService (joined process alternate : Bool) :=
  joined=true → process=true ∨ alternate=true

--@ 41382 41383 | 住所位于受暴者庇护所时必须免披露，其他有保护必要者尚需酌准；材料他方已交不妨后加当事人时另行通知 | 初份答辩附宣誓书，免地址须记理由，已交同一份认证材料，追加后的其他通知依法院指定
theorem protectedAddress (w : Bool) :
    ¬addressDuty true false false ∧ (addressDuty false true w ↔ w=false) ∧
    ¬documentsDue true true ∧ documentsDue true false ∧
    ¬joinService true false false ∧ joinService true false true := by
  cases w <;> decide

abbrev urgentNotice (present emergency : Bool) := present=true ∧ emergency=true
abbrev outsideNotice (days : Nat) (urgent waiver submitted complete : Bool) :=
  submitted=true ∨ (urgent=true ∧ waiver=true) ∨
    (complete=true ∧ (urgent=true ∨ 20≤days))

--@ 41381 41384 41385 | 他州未服从管辖之争方，普通通知与紧急例外在文书齐全时只差不足二十日；免时长不等于免通知 | 固定第2(a)(3)(ii)急需保护、人在州内，免通知另需法院按规则期限酌准，纯遗弃(i)不按(ii)；听取意见权另审
theorem twentyDayNotice (days : Nat) :
    urgentNotice true true ∧ ¬urgentNotice false true ∧
    (outsideNotice days true false false true ∧
      ¬outsideNotice days false false false true ↔ days<20) ∧
    ¬outsideNotice 3 true false false false ∧ outsideNotice 3 true true false false ∧
    outsideNotice 1 false false true false := by simp [urgentNotice,outsideNotice]

abbrev declineForum (before improper wrongful inconvenient better : Bool) :=
  before=true ∧ (improper=true ∨ wrongful=true ∨ (inconvenient=true ∧ better=true))
abbrev remoteEvidence (party guardian court : Bool) :=
  party=true ∨ guardian=true ∨ court=true
abbrev travelCost (directed wishes just : Bool) :=
  (directed=true ∨ wishes=true) ∧ just=true

--@ 41386 41387 41388 | 仅本州不便而无他州更便不足以依不便条款拒行管辖；当事人自愿返州可分担交通费，亦可由监护诉讼代表在外州取证 | 已有管辖仍在裁判前，交通酌令另一方出资，未推远程证言豁免到场义务，作出决定须通知相关法院
theorem forumAndTravel (better : Bool) :
    (declineForum true false false true better ↔ better=true) ∧
    declineForum true false true false false ∧ ¬declineForum false true true true true ∧
    travelCost false true true ∧ ¬travelCost false true false ∧
    remoteEvidence false true false := by simp [declineForum,travelCost,remoteEvidence]

abbrev requestChild (pending custody : Bool) := pending=true ∧ custody=true
abbrev appearanceVeto (hearing probable mental physical : Bool) :=
  hearing=true ∧ probable=true ∧ (mental=true ∨ physical=true)
abbrev evidenceReturn (hearing investigation certified : Bool) :=
  (hearing=true ∨ investigation=true) → certified=true

--@ 41375 41376 | 向外请求带同儿童与受外州请求命儿童出州分向处理；后者听证后有精神或身体危险相当理由即禁强令，调查资料仍走认证转交 | 两个方向的独立案件，前者固定法院要求实际管领者到庭，后者固定在州内且无其他危险原因
theorem appearanceSafety (mental physical : Bool) :
    requestChild true true ∧ ¬requestChild true false ∧
    (appearanceVeto true true mental physical ↔ mental=true ∨ physical=true) ∧
    ¬evidenceReturn false true false ∧ evidenceReturn true false true := by
  simp [appearanceVeto,requestChild,evidenceReturn]

abbrev sameEnforcement (certified competent filed : Bool) :=
  certified=true ∧ competent=true ∧ filed=true
abbrev charges (violated necessary : Bool) := violated=true ∧ necessary=true
abbrev foreignRecognition (nations conforms : Bool) := nations=true ∧ conforms=true

--@ 41377 41379 | 他州认证判决向有权法院备案取同等执行，追支出须违反致本州执行必要；他国实质相符裁判应承认不靠同一备案前提 | 不排除联邦承认义务，只审这两条分别明定的效果，不推他国裁判直接执行
theorem recognitionTracks (filed : Bool) :
    (sameEnforcement true true filed ↔ filed=true) ∧ ¬sameEnforcement false true true ∧
    foreignRecognition true true ∧ ¬foreignRecognition true false ∧
    ¬charges true false ∧ charges true true := by simp [sameEnforcement,foreignRecognition,charges]

abbrev serviceScope (supportive related : Bool) := supportive=true ∧ related=true
abbrev evidenceBroad (covered concerned localWrong : Bool) :=
  covered=true ∧ concerned=true ∧ localWrong=false
abbrev evidenceParty (covered parent child localWrong : Bool) :=
  covered=true ∧ parent=true ∧ child=true ∧ localWrong=false
abbrev joinderDone (age : Nat) (otherwise : Bool) := decide (14≤age) || otherwise

--@ 18908 41380 41427 41430 | 对同一监护争议，仅比较涉及亲子即排除与亲子均为当事人才排除两证据子句，差别恰在未满十四且未另加入、认定受保护且本地例外不成立 | 2025年11月5日起，唯一儿童、家长为当事人且已履行209C第5(e)条，服务仅取与治疗相关的支持服务；不推出证据可采或两法冲突
theorem partyBoundary (age : Nat) (other covered bad : Bool) :
    serviceScope true true ∧ ¬serviceScope true false ∧
    (evidenceBroad covered true bad ∧
      ¬evidenceParty covered true (joinderDone age other) bad ↔
      age<14 ∧ other=false ∧ covered=true ∧ bad=false) := by
  cases other <;> cases covered <;> cases bad <;>
    simp [serviceScope,evidenceBroad,evidenceParty,joinderDone]

--@ 41380 41427 41430 | 已适用涉及型排除时，另叠当事人型排除对合并规则的总结果完全不变，即使孤立两条触发不相同 | 固定二法确实共同适用且各当事方案件必涉及二人，未假定所有案件均兼属两章，合并为任一排除即阻断
theorem additionalShield (age : Nat) (other parent covered bad : Bool) :
    (evidenceBroad covered true bad ∨
     evidenceParty covered parent (joinderDone age other) bad) ↔
      evidenceBroad covered true bad := by
  constructor
  · rintro (h|h)
    · exact h
    · exact ⟨h.1,rfl,h.2.2.2⟩
  exact Or.inl

abbrev foreignGround (removal ban bad : Bool) :=
  (removal=true ∨ ban=true) ∧ bad=false
abbrev continuity (change probable removal ban : Bool) :=
  change=true ∧ probable=true ∧ (removal=true ∨ ban=true)
abbrev actualRemoval (taken seeking bad : Bool) :=
  taken=true ∧ seeking=true ∧ bad=false

--@ 41308 33134 | 外州禁止性别肯定服务但未实际带走儿童，仍可能同时触发不得据法改监护和须考量停疗；第119章关于已移走儿童的特定阻却不触发 | 2025年11月5日以后，分别比较离婚改令与照护保护程序，特定行为无麻州虐待等例外；地方例外只解除阻却，不定结果
theorem differentObjects (bad : Bool) :
    (foreignGround false true bad ∧ continuity true true false true ↔ bad=false) ∧
    ¬actualRemoval false true false ∧ actualRemoval true true false ∧
    ¬actualRemoval true true true ∧ ¬continuity false true true true := by
  simp [foreignGround,continuity,actualRemoval]

abbrev attorneyShield (sole unlawful clientRisk lawyerRisk legal rules : Bool) :=
  sole=true ∧ (unlawful=true ∨ clientRisk=true ∨ lawyerRisk=true) ∧
  legal=true ∧ rules=true

--@ 42084 | 因外州潜在责任而惩戒，只有律师一侧有风险也可能进保护门，仍须系唯一理由、合本州法及职业标准 | 固定麻州持证律师正在为相关服务的准客户提供咨询，比较特定免惩戒而非所有民事抗辩
theorem clientCounsel (sole rules : Bool) :
    (attorneyShield sole false false true true rules ↔ sole=true ∧ rules=true) ∧
    ¬attorneyShield true true true true false true ∧
    attorneyShield true false true false true true := by simp [attorneyShield]

abbrev parentCase (interested practicable : Bool) :=
  (interested,interested && practicable)
abbrev venue (childCounty priorParties openEarlier priorCounty : Bool) :=
  childCounty=true ∨ (priorParties=true ∧ openEarlier=true ∧ priorCounty=true)
abbrev foreignParentage (competent judgment bilateral lawful : Bool) :=
  (competent=true ∧ judgment=true) ∨ (bilateral=true ∧ lawful=true)

--@ 41401 41403 41429 | 有利害者可请求确认母子关系，但适用普通亲子程序时，外地合法双亲承认阻止重诉；先案未驳回才可另用原区 | 本州居住、一子同一亲子关系，当地法院管辖另满足，外地裁判或合法承认分别独立，未及欺诈撤销
theorem parentageForum (openCase bilateral : Bool) :
    parentCase true true=(true,true) ∧
    (venue false true openCase true ∧ ¬foreignParentage false false bilateral true ↔
      openCase=true ∧ bilateral=false) ∧ foreignParentage true true false false ∧
    ¬venue false false true true := by simp [parentCase,venue,foreignParentage]

abbrev attendance (days : Nat) (excluded : Bool) := days≤300 ∧ excluded=false
abbrev outsiderSuit (days : Nat) (husband : Bool) := days>300 ∨ husband=true
abbrev afterDivorceAck (days : Nat) (affidavit notarized : Bool) :=
  notarized=true ∧ (days≤300 → affidavit=true)

--@ 41430 41431 | 离婚后三百日内出生，前夫推定加入、非丈夫自称父亲提诉限制与另认父母需否认书同界；既判非父母例外只在此解除强制加入 | 固定受孕及出生时均非该丈夫的原告，生育者及前夫有权共同签否认书，两签已公证，排除死亡婚姻撤销及其他推定
theorem threeHundred (d : Nat) :
    (attendance d false ↔ ¬outsiderSuit d false) ∧
    (afterDivorceAck d false true ↔ d>300) ∧
    ¬attendance 300 true ∧ afterDivorceAck 300 true true ∧
    ¬afterDivorceAck 301 true false := by
  simp [attendance,outsiderSuit,afterDivorceAck]

abbrev parentalDefault (defaulted absent service sufficient : Bool) :=
  (defaulted=true ∨ absent=true) ∧ service=true ∧ sufficient=true
abbrev trialClosure (partyRequest : Bool) := partyRequest=true
abbrev fileRestriction (goodOrder negative : Bool) := goodOrder=true ∨ negative=true
abbrev appointedRepresentation (contested justice : Bool) :=
  contested=true ∧ justice=true

--@ 41432 41433 41392 41393 | 亲子认定案缺席仍须合法送达与充分证据；请求排除公众不必然封卷，否定亲子裁判另触发卷宗限制 | 非陪审，按清楚且令人信服标准评价证据；普通公众查卷，不含法定查阅人及地址另封，委任律师只核争议探视等独立条件
theorem proofAndFiles (service sufficient : Bool) :
    (parentalDefault false true service sufficient ↔ service=true ∧ sufficient=true) ∧
    trialClosure true ∧ ¬fileRestriction false false ∧ fileRestriction false true ∧
    ¬appointedRepresentation false true ∧ appointedRepresentation true true := by
  simp [parentalDefault,trialClosure,fileRestriction,appointedRepresentation]

abbrev beforeBirth (bearing representative agency : Bool) :=
  bearing=true ∨ representative=true ∨ agency=true
abbrev finalStatus (born : Bool) := born=true
abbrev enforceSupport (temp judgment execution lien : Bool) :=
  (temp=true ∨ judgment=true) ∧ (execution=true ∨ lien=true)

--@ 41394 41399 | 普通产前诉须由法定主体启动，出生前不得终判亲子但临时抚养令也可用执行及留置手段 | 代表与IV-D均代拟生育者，排除代孕特则，固定临时抚养令确已发出并满足执行条件
theorem prenatalSupport (temp : Bool) :
    beforeBirth false true false ∧ ¬beforeBirth false false false ∧
    ¬finalStatus false ∧
    (enforceSupport temp false true true ↔ temp=true) ∧
    enforceSupport true false false true := by simp [beforeBirth,finalStatus,enforceSupport]

abbrev changeCustody (substantial best : Bool) := substantial=true ∧ best=true
abbrev changeSupport (gap departed same unjust existingBest health : Bool) :=
  (gap=true ∧ ¬(departed=true ∧ same=true ∧ unjust=true ∧ existingBest=true)) ∨ health=true
abbrev preserved (owedState before : Bool) := owedState=true ∧ before=true
abbrev laterCase (laterDivorce superseded unpaid : Bool) :=
  (laterDivorce && superseded, laterDivorce && superseded && unpaid)

--@ 41402 41404 41405 | 旧偏离事实未变仍须复核不当性与现令最佳利益，医疗保障缺口单独要求修改；后婚灭令的公助欠款例外与后离婚新令替代但可追旧欠分轨 | 三种独立时序，非同一家庭连续适用，先亲子裁判后结婚才用第23(a)，抚养修订排除IV-D特殊程序及新反证
theorem supportModification (health best : Bool) :
    (changeSupport true true true true best health ↔ best=false ∨ health=true) ∧
    changeSupport false false false false false true ∧
    ¬changeCustody false true ∧ ¬preserved false true ∧ preserved true true ∧
    laterCase true true true=(true,true) := by cases health <;> cases best <;> decide

abbrev sharedParenting (agreed joint communication : Bool) :=
  agreed=true ∨ (joint=true ∧ communication=true)
abbrev moreParents (claimants : Nat) (best : Bool) := 2≤claimants ∧ best=true
abbrev emergencyFindings (pattern serious : Bool) (days : Nat) :=
  (pattern=true ∨ serious=true) → days≤90

--@ 41408 41390 | 有三位竞争请求人且认定最佳利益，可判超过二位家长，不等同可直接授共同监护；虐待模式或严重事件认定后发令另有九十日书面事实义务 | 已衡量法定因素，独立双亲案仅测试共同监护必要门，未以单方保护令替代事实认定，推定反证另核
theorem multipleParents (d : Nat) :
    moreParents 3 true ∧ ¬moreParents 3 false ∧ ¬sharedParenting false true false ∧
    sharedParenting true false false ∧
    (emergencyFindings false true d ↔ d≤90) ∧ ¬emergencyFindings true false 91 := by
  simp [moreParents,sharedParenting,emergencyFindings]

abbrev complaintForm (joint usable : Bool) := joint=true ∧ usable=true
abbrev juvenile (prior joined : Bool) := prior=true ∧ joined=true
abbrev sixMonthTransfer (fileMonth : Nat) (eligible : Bool) :=
  fileMonth<6 ∧ eligible=true

--@ 41406 41428 | 三法院共同制备可自行填写的表格不扩大少年法院管辖，第119章第24条先案并合才走该支；裁撤后六个月期满前另诉才依第3(e)续令 | 亲子和抚养，不含少年法院其他管辖依据，月份为确定的届满节点，另诉由适格方在法定法院
theorem juvenileTransfer (m : Nat) :
    ¬complaintForm true false ∧ complaintForm true true ∧
    ¬juvenile false true ∧ ¬juvenile true false ∧ juvenile true true ∧
    (sixMonthTransfer m true ↔ m<6) ∧ ¬sixMonthTransfer 2 false := by
  simp [complaintForm,juvenile,sixMonthTransfer]


abbrev basicSupport (age : Nat) (home dependent : Bool) :=
  age<18 ∨ (age<21 ∧ home=true ∧ dependent=true)
abbrev educationOrder (age : Nat) (home educationDependent eligibleStudy : Bool) :=
  21≤age ∧ age<23 ∧ home=true ∧ educationDependent=true ∧ eligibleStudy=true
abbrev anotherChild (duty performs : Bool) := duty=true ∧ performs=true

--@ 41389 41434 | 住父母家靠其扶养的一般年龄责任与二十一至不满二十三因学就养者的教育酌令分离；已履行的其他子女责任无令仍计 | 非婚生，教育费仅限本科以内，依能力，另一子女已认负担，酌令不是自动延长
theorem studentOrder (age : Nat) :
    (¬basicSupport age true true ∧ educationOrder age true true true ↔
      21≤age ∧ age<23) ∧ ¬educationOrder 21 true true false ∧
    anotherChild true true ∧ ¬anotherChild true false := by
  simp [basicSupport,educationOrder,anotherChild]
  omega

abbrev tryRescind (days : Nat) (priorMissed notarized courtPetition : Bool) :=
  days≤60 ∧ priorMissed=false ∧ (notarized=true ∨ courtPetition=true)
abbrev orderTesting (rescinded genetic protectedParent donor : Bool) :=
  rescinded=true ∧ genetic=true ∧ protectedParent=false ∧ donor=false
abbrev continuedDuty (good court : Bool) := ¬(good=true ∧ court=true)

--@ 41391 41397 | 七月新版及时撤销且以遗传为据才触发该检测路径，六十日内已参与相关程序却未当场撤销不能照常重开；争议期间义务不自动暂停 | 2025年7月1日起，法定通知管辖具备，限普通非婚亲子争议，排除捐赠人和25、27、28至28P既有法定关系，欺诈等一年另诉不计
theorem acknowledgmentRoute (d : Nat) (basis : Bool) :
    (tryRescind d false true false ∧ orderTesting true basis false false ↔
      d≤60 ∧ basis=true) ∧ ¬tryRescind 45 true false true ∧
    ¬orderTesting true true true false ∧ ¬orderTesting true true false true ∧
    continuedDuty true false := by simp [tryRescind,orderTesting,continuedDuty]

abbrev remotePhone (iv good verified : Bool) := iv=true ∧ good=true ∧ verified=true
abbrev warrantResponse (found imminent : Bool) := (found,found,found && imminent)
abbrev testPresumption (pct : Nat) (independent : Bool) :=
  independent=true ∧ pct≥97

--@ 41395 41396 41397 | 同一IV-D亲子诉有保护请求，发现未结逮捕令即报并判紧迫性，证人电话证言另核正当理由与身份，百分之九十七检测不能替代受孕期事实证明 | 普通遗传认定诉，检测无及时书面异议且已满足可靠性条件；三位是报执法、判危险、因紧迫再报执行，不从统计直接定亲子
theorem differentEvidence (verified : Bool) (pct : Nat) :
    warrantResponse true false=(true,true,false) ∧ warrantResponse true true=(true,true,true) ∧
    (remotePhone true true verified ∧ testPresumption pct true ↔
      verified=true ∧ 97≤pct) ∧ ¬testPresumption 99 false := by
  simp [warrantResponse,remotePhone,testPresumption]

abbrev deFactoTime (life residence : Nat) :=
  24≤residence ∧ (36≤residence ∨ 2*life≤5*residence)
abbrev urgentScreen (age pleading standing : Nat) :=
  age<18 ∧ pleading≤60 ∧ standing≤60
abbrev adverseStanding (service waiver foster butFor : Bool) :=
  (service=true ∧ waiver=false) ∨ (foster=true ∧ butFor=true)

--@ 41407 | 事实父母共同居所默认门分三段，五年内至少两年，五到七年半至少生命四成，以上至少三年；六十日双审与寄养不利推定各自独立 | 生命及同居期用整月且不舍入四成，极特殊正当理由酌短除外，未成年在生者、三年服役及书面同意随状事实已核，非身份结论
theorem deFactoCurve (life r : Nat) :
    (deFactoTime life r ↔ if life≤60 then 24≤r else
       if life≤90 then 2*life≤5*r else 36≤r) ∧
    urgentScreen 17 60 60 ∧ ¬urgentScreen 17 60 61 ∧
    adverseStanding true true true true ∧ ¬adverseStanding true true true false := by
  simp [deFactoTime,urgentScreen,adverseStanding]
  split
  · omega
  · split <;> omega

abbrev donorStatus (contributed consent intent : Bool) :=
  contributed=true ∧ ¬(consent=true ∧ intent=true)
abbrev reproductiveConsent (record earlier joint : Bool) :=
  record=true ∨ earlier=true ∨ joint=true
abbrev treatmentParent (consent intent withdrew : Bool) :=
  consent=true ∧ intent=true ∧ withdrew=false
abbrev proxyScope (assisted surrogate : Bool) := assisted=true ∧ surrogate=true

--@ 41400 41409 41410 | 提供配子者有同意和为父母意图即不落捐赠人定义；无共同签录仍可依法院确认既有约定；代孕另轨 | 第27条限非代孕辅助生殖，认定已有优势证据，无撤回及离婚特则；不从捐赠本身推亲权，不涉及医学操作
theorem donorIntent (intent consent : Bool) :
    (¬donorStatus true consent intent ↔ treatmentParent consent intent false) ∧
    reproductiveConsent false true false ∧ ¬reproductiveConsent false false false ∧
    proxyScope true true ∧ ¬proxyScope true false := by
  cases intent <;> cases consent <;> decide

abbrev ageEligibility (sur intended births : Nat) (evaluation consultations : Bool) :=
  decide (21≤sur ∧ 21≤intended ∧ 1≤births) && evaluation && consultations
abbrev agreementFormal (a resident inState written signed timely notary : Bool) :=
  a && (resident || inState) && written && signed && timely && notary
abbrev termsMet (responsibility autonomy exitInfo : Bool) :=
  responsibility && autonomy && exitInfo
abbrev preFilter (a b c : Bool) := a && b && c
abbrev lateFilter (a b c : Bool) := a || b || c
abbrev sectionVector (age : Nat) (sealedByNotary exitInfo : Bool) :=
  let a := ageEligibility age 27 1 true true
  let b := agreementFormal a true false true true true sealedByNotary
  (a,b,termsMet true true exitInfo)

--@ 41411 41412 41413 41421 41424 | 遗传代孕事前确认第28K条三项全满足门中A被B吸收，事后补认第28N条按或字直读B被A吸收；两种连接词分歧恰是既非全真也非全假 | A资格、B形式含B(ii)引A、C内容，比较抽出的子句而非同日两案；后者另须一致且自愿知情，能否实际执行另判
theorem nestedConnectives (a b c : Bool) (dependency : b=true → a=true) :
    preFilter a b c=(b && c) ∧ lateFilter a b c=(a || c) ∧
    (preFilter a b c ≠ lateFilter a b c ↔
      (a,b,c)=(false,false,true) ∨ (a,b,c)=(true,false,false) ∨
      (a,b,c)=(true,false,true) ∨ (a,b,c)=(true,true,false)) := by
  cases a <;> cases b <;> cases c <;> first | decide | contradiction | exact False.elim (Bool.false_ne_true (dependency rfl))

--@ 41411 41412 41413 41424 | 仅改年龄二十或二十一、签名公证与终止权提示三项即可在条文核对层构造四组异值，并保留两组同值 | 单一预定家长二十七岁，代孕者曾育一人，评估和独立咨询均具，固定本州连接及其余要求，未假定欠资格协议可生效
theorem sixVectors :
    sectionVector 20 true true=(false,false,true) ∧
    sectionVector 21 false false=(true,false,false) ∧
    sectionVector 21 false true=(true,false,true) ∧
    sectionVector 21 true false=(true,true,false) ∧
    sectionVector 20 false false=(false,false,false) ∧
    sectionVector 21 true true=(true,true,true) ∧
    lateFilter true false true=true ∧ lateFilter false false false=false := by decide

abbrev validateOrdinary (a b c voluntary : Bool) (days : Nat) :=
  preFilter a b c=true ∧ voluntary=true ∧ days≤60
abbrev lateCandidate (a b c voluntary allAgree occurred born : Bool) :=
  lateFilter a b c=true ∧ voluntary=true ∧ allAgree=true ∧ occurred=true ∧ born=false
abbrev noValidation (born validated : Bool) := born=true ∧ validated=false

--@ 41421 41424 41408 | 事前申请各条件齐备须六十日内决定，事后补认必须在出生前且一致；已出生仍未确认改走最佳利益、法定六因素及签时意图 | 区分必须与酌情，均已按优势证明自愿理解，迟延未自动丧失管辖，不凭文字分歧预测法院
theorem validationPhases (d : Nat) (born : Bool) :
    (validateOrdinary true true true true d ↔ d≤60) ∧
    (lateCandidate true true true true true true born ↔ ¬noValidation born false) ∧
    ¬lateCandidate true true true true false true false ∧
    ¬lateCandidate true true true true true false false ∧
    moreParents 3 true := by cases born <;> simp [validateOrdinary,preFilter,lateCandidate,lateFilter,noValidation,moreParents]

abbrev spouseParty (marriedAtExecution joins : Bool) :=
  marriedAtExecution=true → joins=true
abbrev continuesAgreement (signed thenMarried contrary : Bool) :=
  signed=true ∧ thenMarried=true ∧ contrary=false
abbrev continuingForum (today stop : Nat) (custody otherwise : Bool) :=
  today<min stop 180 ∧ (custody=true → otherwise=true)

--@ 41412 41414 41415 | 签时已有配偶须参约，签后结婚默认不损效力；协议法院连续专管至较早终止日或产后180日之前，也不自创监护管辖 | 无反向明定，签约后事件，法院已受理，按产后日且终止日已知，配偶为代孕方配偶
theorem marriageAfter (d stop : Nat) :
    ¬spouseParty true false ∧ spouseParty false false ∧ continuesAgreement true true false ∧
    (continuingForum d stop false false ↔ d<stop ∧ d<180) ∧
    ¬continuingForum 2 60 true false := by
  simp [spouseParty,continuesAgreement,continuingForum]
  omega

abbrev noticeQuit (window written allParties genetic notarized : Bool) :=
  window=true ∧ written=true ∧ allParties=true ∧ (genetic=true → notarized=true)
abbrev reimbursementThrough (costDay endDay : Nat) (covered : Bool) :=
  covered=true ∧ costDay≤endDay

--@ 41416 41422 41421 | 首次移转前两类终止的明文签证条件之差在未公证，终止日止可报开支继续；已确认遗传协议另送法院撤令 | 无欺诈及特别约定，只比较两条的书面全员通知条件，未推完整终止，不涉及医学建议
theorem quitDifference (notary : Bool) (costDay : Nat) :
    (noticeQuit true true true false notary ∧ ¬noticeQuit true true true true notary ↔
      notary=false) ∧ ¬noticeQuit false true true true true ∧
    (reimbursementThrough costDay 5 true ↔ costDay≤5) := by
  cases notary <;> simp [noticeQuit,reimbursementThrough]

abbrev issuePacket (agreement affidavit attorneys : Bool) :=
  agreement=true ∧ affidavit=true ∧ attorneys=true
abbrev substantialDeviation (technical substantial : Bool) :=
  technical=true ∧ substantial=true
abbrev immediateVesting (born geneticOwn reserved : Bool) :=
  born=true ∧ geneticOwn=false ∧ reserved=false
abbrev fallbackFiling (failed proof : Bool) (days : Nat) :=
  failed=true ∧ proof=true ∧ days≤60

--@ 41394 41417 41419 41423 | 妊娠型可产前请求裁判但出生始享亲权，缺证明的技术偏差另核实质符合；已确认遗传型预定家长不报生育，代孕方可于产后六十日内补报 | 第14条有本章特则保留，前者非代孕方遗传且无28H至J阻却，后者原确认令有证明，不主张两案同一程序
theorem preBirthOrder (d : Nat) :
    ¬finalStatus false ∧ issuePacket true true true ∧ ¬issuePacket true true false ∧
    substantialDeviation true true ∧ ¬substantialDeviation true false ∧
    ¬immediateVesting false false false ∧ immediateVesting true false false ∧
    (fallbackFiling true true d ↔ d≤60) ∧ ¬fallbackFiling false true 5 := by
  simp [finalStatus,issuePacket,substantialDeviation,immediateVesting,fallbackFiling]

abbrev afterDeath (provides : Bool) (transfer birth : Nat) :=
  provides=true ∧ (transfer≤36 ∨ birth≤45)
abbrev dualDeadline (provides : Bool) (transfer birth : Nat) :=
  provides=true ∧ transfer≤36 ∧ birth≤45

--@ 41425 | 遗传型协议明定本人移转前死亡仍可认亲，三十六月移转与四十五月出生二择一；误作双门只漏其中一线，间隔恰九个月两算法相同 | 固定28M和28N无相反规定，时间是同一月刻度的比较，九个月纯数学假设，不作医疗或典型时长推断
theorem posthumousParent (given : Bool) (t b : Nat) :
    (afterDeath given t b ∧ ¬dualDeadline given t b ↔
      given=true ∧ ((t≤36 ∧ b>45) ∨ (t>36 ∧ b≤45))) ∧
    (afterDeath given t (t+9) ↔ dualDeadline given t (t+9)) := by
  cases given <;> simp [afterDeath,dualDeadline] <;> omega

abbrev performance (medical surrogateBlocks validated parentBlocks : Bool) :=
  medical=false ∧ ((surrogateBlocks=true ∧ validated=true) ∨ parentBlocks=true)

--@ 41413 41426 | 遗传型代孕违约不得强令医疗决定，代孕者妨碍亲权行使的具体履行支明确要求已确认，预定家长拒担出生即起义务另支 | 比较第28P(c)文字入口，不从未列确认条件直接推出未确认协议可执行，尊重28C(c)自主及法定例外
theorem asymmetricRemedies (validated : Bool) :
    (performance false true validated false ↔ validated=true) ∧
    performance false false validated true ∧ ¬performance true true true true := by
  simp [performance]


abbrev channels (federal dept : Bool) := federal=true ∨ dept=true
abbrev clearDirections (federal dept both : Bool) :=
  federal=true ∧ dept=true ∧ both=true
abbrev noBias (related coveredTrait denial : Bool) := ¬(related=true ∧ coveredTrait=true ∧ denial=true)
abbrev evenHanded (eligibility amount referralEq : Bool) :=
  eligibility=true ∧ amount=true ∧ referralEq=true

--@ 4725 4726 4991 | 同一申请人因残障而被拒不符禁止歧视，SNAP可向两系统任一或同时提出，现金项目仅同资格同金额而转介有别仍不够 | 固定歧视因果，不穷尽受保护类别及MCAD路径，说明义务在表示有意投诉时，不以地址推现行递交方式
theorem parallelRights (dept : Bool) :
    ¬noBias true true true ∧ channels true false ∧ channels false true ∧ channels true true ∧
    (clearDirections true dept true ↔ dept=true) ∧ ¬clearDirections true true false ∧
    ¬evenHanded true true false := by simp [noBias,channels,clearDirections,evenHanded]

abbrev fileWindow (days : Nat) (extended : Bool) := days≤180 ∨ extended=true
abbrev investigativeMinimum (office incident ground : Bool) :=
  office=true ∧ incident=true ∧ ground=true
abbrev toWrite (oral unable hesitant : Bool) :=
  oral=true ∧ (unable=true ∨ hesitant=true)
abbrev parallelTimes (work calendar : Nat) := work≤10 ∧ calendar≤10

--@ 4727 4728 | 一百八十日内即使材料不全可受理，缺机构、事件、理由任一则不满足调查必要门；口述不愿成文转交十工作日与信息请求十日未必同到期 | SNAP指定投诉路径，延期已获准且有效才计，独立两请求，不把必要信息当充分决定或按结案日计算
theorem discriminationIntake (d : Nat) (office ground : Bool) :
    (fileWindow d false ∧ ¬investigativeMinimum office true ground ↔
      d≤180 ∧ (office=false ∨ ground=false)) ∧ fileWindow 181 true ∧
    toWrite true false true ∧ toWrite true true false ∧
    ¬parallelTimes 8 11 ∧ parallelTimes 8 10 := by
  cases office <;> cases ground <;> simp [fileWindow,investigativeMinimum,toWrite,parallelTimes]

abbrev demographicRoute (voluntary alternate : Bool) :=
  voluntary=true ∨ alternate=true
abbrev refusal (able clear required : Bool) := able=true ∧ clear=true ∧ required=true
abbrev qcRestore (cooperates eligible : Bool) := cooperates=true ∧ eligible=true

--@ 4729 4735 4763 | 自愿种族资料留空改用其他采集方式，不因这一步构成拒绝合作；质控必需信息可给又明确拒给者，重申还要恢复合作和其他条件 | SNAP按固定州文，是否允许某具体替代采集法另审；单次错过面谈未固定为明确拒绝
theorem unansweredQuestion (clear : Bool) :
    demographicRoute false true ∧ ¬demographicRoute false false ∧
    ¬refusal true true false ∧ (refusal true clear true ↔ clear=true) ∧
    ¬qcRestore false true ∧ ¬qcRestore true false := by
  simp [demographicRoute,refusal,qcRestore]

abbrev adaQualified (eligible directThreat use actionBased : Bool) :=
  eligible=true ∧ directThreat=false ∧ ¬(use=true ∧ actionBased=true)
abbrev separateService (needed effective : Bool) := needed=true ∧ effective=true
abbrev mustAdjust (necessary fundamental : Bool) := necessary=true ∧ fundamental=false

--@ 4730 4999 | SNAP与现金福利规章共同的必要调整义务以未证根本改变为限，分设服务需必要且同效；当前违法使用与据此行动须并看 | 固定另有实质限制且合理调整后符合基本资格，无仅被视作残障的争议，不对具体威胁或行为认定作判断
theorem disabilityLimits (basis fundamental : Bool) :
    (adaQualified true false true basis ∧ mustAdjust true fundamental ↔
      basis=false ∧ fundamental=false) ∧ ¬adaQualified true true false false ∧
    ¬separateService false true ∧ ¬separateService true false := by
  cases basis <;> cases fundamental <;> decide

abbrev caseContents (notices responses verification appeal : Bool) :=
  notices=true ∧ responses=true ∧ verification=true ∧ appeal=true
abbrev clientAccess (written proper staff business : Bool) :=
  written=true ∧ proper=true ∧ staff=true ∧ business=true
abbrev officeAccess (central manual hours : Bool) :=
  hours=true ∧ (central=true ∨ manual=true)

--@ 4731 4732 4733 | 案卷须含通知答复、核验和听证材料，合格书面请求在职员监督下查阅；办公室公开手册不等于公开个案，州计划仅列中央等机关 | 已有答复及听证，申请和叙事材料在案，排除可保密信息，公众仅比较列明两类文书及地方与中央
theorem SNAPRecords (staff : Bool) :
    ¬caseContents true true true false ∧ ¬caseContents true false true true ∧
    (clientAccess true true staff true ↔ staff=true) ∧ ¬clientAccess true false true true ∧
    officeAccess false true true ∧ ¬officeAccess false false true ∧ officeAccess true false true := by
  simp [caseContents,clientAccess,officeAccess]

abbrev aideAccess (chosen designated own : Bool) := (chosen,designated && own)
abbrev correctionPossible (inaccurate : Bool) := inaccurate=true
abbrev conversation (privateSetting respect compatibleDisclosure : Bool) :=
  privateSetting=true ∧ respect=true ∧ compatibleDisclosure=true

--@ 4990 4992 4993 4995 | 现金福利自选陪同不直接替代本人指定的卷宗代表，挑战不准确资料与部门可更正分开，个别披露须合保密 | 首位为接洽陪同，次位仅测指定代表查本人卷；可更正不推必须，私下交谈和尊重另核
theorem representationScope (designated : Bool) :
    (aideAccess true designated true=(true,false) ↔ designated=false) ∧
    aideAccess true true false=(true,false) ∧ correctionPossible true ∧
    ¬conversation true true false ∧ ¬conversation false true true :=
  by cases designated <;> decide

abbrev languageAccess (other asl need own : Bool) :=
  (other || asl,(other || asl) && need && !own)
abbrev individualPayee (count : Nat) (form : Bool) := count≤1 ∧ form=true
abbrev cashCard (other granteeName payeeName : Bool) :=
  other=true → granteeName=true ∧ payeeName=true

--@ 4734 4996 | 即使英语为首语，使用美语手语仍触发两项目口译权；需要且选择合规自带口译与告知权分开 | SNAP与现金项目共同范围，现金自带符合政策，两位为口译权、部门供给，不把未主动请求当作放弃
theorem signLanguage (need own : Bool) :
    (languageAccess false true need own=(true,true) ↔ need=true ∧ own=false) ∧
    languageAccess true false true true=(true,false) ∧
    languageAccess false false true false=(false,false) := by
  cases need <;> cases own <;> decide

--@ 4997 5006 4988 | 现金卡代领人可改但不可同时两名，签给代领人须双姓名；明知购买彩票违规须返还所用全额 | 持卡者为已认定现金受助人，假定全笔违规支出，另行取消资格属可能，非SNAP购食
theorem payeeLimit (names : Nat) (knowing : Bool) (spent : Nat) :
    (individualPayee names true ↔ names≤1) ∧ ¬individualPayee 1 false ∧
    ¬cashCard true true false ∧ ¬cashCard true false true ∧
    ((if knowing then spent else 0)=0 ↔ knowing=false ∨ spent=0) := by
  cases knowing <;> simp [individualPayee,cashCard]

abbrev formsOffered (citizen : Bool) (ageNext : Nat) := citizen=true ∧ ageNext≥18
abbrev registrationHelp (refused sentNeutral : Bool) :=
  (!refused,sentNeutral)
abbrev snapTransmission (days : Nat) := days≤5

--@ 4738 5160 | 两项目表格分发均包括选举日满十八的公民，拒绝帮助不解政治中立；SNAP完整表递送另有五日文字期限 | 仅比较申请或变址等既有分发表述，不排十六岁预登记及自动登记法，不从现金条款沉默推出无另行法定期限
theorem registrationBoundary (ageNext days : Nat) :
    (formsOffered true ageNext ∧ ¬snapTransmission days ↔ 18≤ageNext ∧ 5<days) ∧
    ¬formsOffered false 18 ∧ registrationHelp true true=(false,true) ∧
    registrationHelp false true=(true,true) := by
  simp [formsOffered,snapTransmission,registrationHelp]

abbrev denialReferral (denied possible informed : Bool) :=
  (denied=true ∧ possible=true) → informed=true
abbrev cashGate (categorical financial verified : Bool) :=
  categorical=true ∧ financial=true ∧ verified=true
abbrev earnedReport (delta : Nat) (reported : Bool) :=
  delta≥100 ∧ reported=false
abbrev qcRequest (program requested : Bool) := program=true ∧ requested=true

--@ 4987 5002 5003 5004 | 现金项目资格两门外需核验，拒绝须告其他可能项目；同源工资变动不足百元或本月已报不等于免答正当质控请求 | 单次月变动可能影响资格或金额，首次达到门槛须十日内报，排除临时增收回调，不扩大至SNAP报告周期
theorem dutyToRespond (delta : Nat) (reported : Bool) :
    ¬cashGate true true false ∧ ¬denialReferral true true false ∧
    (qcRequest true true ∧ ¬earnedReport delta reported ↔
      delta<100 ∨ reported=true) ∧ ¬qcRequest false true := by
  cases reported <;> simp [cashGate,denialReferral,qcRequest,earnedReport]

abbrev cashNotice (amount reason cite appeal : Bool) :=
  amount=true ∧ reason=true ∧ cite=true ∧ appeal=true
abbrev appealReceipt (days : Nat) := days≤90
abbrev keepCash (received period : Nat) (waived presumptive : Bool) :=
  received≤period ∧ waived=false ∧ presumptive=false

--@ 4994 5037 5038 5039 4682 4692 | 书面减额通知须有理由、法引和听证说明；十日通知窗后至第九十日仍可申诉却错过按时接收续付门，推定资格改判另排 | 正式通知和寄出同日，假定及时通知期十日且无休息日顺延、豁免、其他变化；续付可能追缴，未将九十日误作续付期
theorem appealVsMaintenance (days : Nat) :
    ¬cashNotice true true false true ∧ ¬cashNotice true true true false ∧
    (appealReceipt days ∧ ¬keepCash days 10 false false ↔ 10<days ∧ days≤90) ∧
    ¬keepCash 3 10 false true ∧ ¬keepCash 3 10 true false := by
  simp [cashNotice,appealReceipt,keepCash]
  omega

abbrev shortStay (days : Nat) (temporary : Bool) := temporary=true ∧ days≤90
abbrev homelessMeal (permanent mailing approved fns : Bool) :=
  (permanent=false ∨ mailing=false) ∧ approved=true ∧ fns=true
abbrev thirdPurchase (permission eligibleFood household : Bool) :=
  permission=true ∧ eligibleFood=true ∧ household=true
abbrev cardPurchase (knowledge consent ownCard : Bool) :=
  knowledge=true ∧ consent=true ∧ ownCard=true

--@ 4722 4723 4724 | 暂住他人家不超九十日是无家可归定义一支，无固定邮址另可进特供餐；家庭可让别人代购家庭食品，不以有厨房为受益条件 | 已具资格，非永久住所与邮址二择一，固定公私非营利场所同时获州或地方及FNS许可，不将某定义支当完整门
theorem shelterMeal (days : Nat) :
    (shortStay days true ∧ ¬shortStay days false ↔ days≤90) ∧ homelessMeal true false true true ∧
    homelessMeal false true true true ∧ ¬homelessMeal false true true false ∧
    thirdPurchase true true true ∧ ¬thirdPurchase true true false := by
  simp [shortStay,homelessMeal,thirdPurchase]

abbrev applicationAgent (unable written adult informed : Bool) :=
  unable=true ∧ written=true ∧ adult=true ∧ informed=true
abbrev obtainingAgent (named onCard : Bool) := named=true ∧ onCard=true
abbrev onlyAdult (eligibleOnly noOther needed : Bool) :=
  eligibleOnly=true ∧ noOther=true ∧ needed=true

--@ 4756 4757 4758 4759 4761 | 代申、领取与购买分角色，书面代申的知情成人不凭此代购；欺诈排除期逐角色核唯一能任成人、无人可替及需要 | 非机构户，无职员商户，领取已指定并列卡，代购另须本人名卡与家庭完全知情同意，唯一能任不等于全权
theorem rolesSeparate (needBuy card : Bool) :
    applicationAgent true true true true ∧ ¬applicationAgent true false true true ∧
    ¬obtainingAgent true false ∧ onlyAdult true true true ∧ ¬onlyAdult true false true ∧
    (onlyAdult true true needBuy ∧ cardPurchase true true card ↔
      needBuy=true ∧ card=true) := by simp [applicationAgent,obtainingAgent,onlyAdult,cardPurchase]

abbrev facilityAgent (center designated : Bool) := center=true ∧ designated=true
abbrev agentExclusion (institution falseInfo knowing misuse : Bool) (months : Nat) :=
  institution=false ∧ ((falseInfo=true ∧ knowing=true) ∨ misuse=true) ∧ months≤12

--@ 4760 4762 | 设施指定员工可为住户代表，普通代表失格支不直接覆治疗中心或集体住所；不当使用独立于故意错报 | 仅测361.370实体和一年上限，普通已提前三十日双通知并有证据，非强制处罚
theorem facilityDifference (m : Nat) :
    facilityAgent true true ∧ ¬facilityAgent true false ∧
    ¬agentExclusion true true true true 6 ∧ ¬agentExclusion false true false false 6 ∧
    (agentExclusion false false false true m ↔ m≤12) := by
  simp [facilityAgent,agentExclusion]

abbrev recognizable (name address signed : Bool) :=
  name=true ∧ address=true ∧ signed=true
abbrev ssaOffice (allSSI recent pending : Bool) :=
  allSSI=true ∧ recent=false ∧ pending=false
abbrev dtaDay (business : Bool) (minutes next : Nat) :=
  if business && decide (minutes≤1020) then 0 else next

--@ 4741 4742 4743 4750 | 非SSA普通渠道收到可识别申请，工作日17时整计当日、过点顺延，纯SSI户可走SSA且近三十日未申请也无待决才进该处理支 | 固定姓名地址责任人签字，SSA以收到签署申请计普通日，无转寄误差，next为真实下一工作日偏移
theorem filingDay (minute next : Nat) (pos : 0<next) :
    recognizable true true true ∧ ¬recognizable true false true ∧
    ssaOffice true false false ∧ ¬ssaOffice true false true ∧ ¬ssaOffice true true false ∧
    (dtaDay true minute next=0 ↔ minute≤1020) ∧ dtaDay false 900 next=next := by
  simp [recognizable,ssaOffice,dtaDay]
  omega

abbrev sameDayMail (phone wantsMail declinesVisit written : Bool) :=
  (phone=true ∧ wantsMail=true ∧ declinesVisit=true) ∨ written=true
abbrev withdrawalStep (before confirmed reason recorded reapply : Bool) :=
  before=true ∧ confirmed=true ∧ (reason=true → recorded=true) ∧ reapply=true
abbrev applyTogether (members applying : Nat) := members=applying
abbrev mixedHouse (members applyingOrReceiving : Nat) :=
  0<applyingOrReceiving ∧ applyingOrReceiving<members

--@ 4745 4746 4747 4748 | 全体申请现金可同步申请，部分申请的混合户不靠该全员门；书面索表可独立触发当日寄表，决定前撤回须确认并告重申权 | 非公共援助定义仅测(B)支，无既领现金，实际获益按SNAP标准，撤回人未给理由不要求补造
theorem applicationPath (n : Nat) :
    (mixedHouse 3 n ↔ n=1 ∨ n=2) ∧
    (mixedHouse 3 n → ¬applyTogether 3 n) ∧ sameDayMail false false false true ∧
    ¬sameDayMail true false true false ∧ withdrawalStep true true false false true ∧
    ¬withdrawalStep true false false false true := by
  simp [mixedHouse,applyTogether,sameDayMail,withdrawalStep]
  omega

abbrev expedite (inclusive : Bool) (income assets shelter : Nat) (destitute : Bool) :=
  ((if inclusive then income≤150 else income<150) ∧ assets≤100) ∨
  destitute=true ∨ income+assets<shelter

--@ 4894 | SNAP加急州文不超过150与联邦首支少于150，统一其余输入后总门有差恰在收入150、流动资产至多100、非贫困农工支、住用成本未超两项之和 | 固定可比月总收入及资产整美元，住用含州标公用费，联邦仅比较首门，其他支作同值输入；非最终资格或联邦禁止加快
theorem federalBoundary (i a s : Nat) (migrant : Bool) :
    (expedite true i a s migrant ∧ ¬expedite false i a s migrant ↔
      i=150 ∧ a≤100 ∧ migrant=false ∧ s≤i+a) ∧
    expedite true 150 100 250 false ∧ ¬expedite false 150 100 250 false ∧
    expedite false 150 100 251 false ∧ expedite true 151 101 253 false := by
  cases migrant <;> simp [expedite] <;> omega

abbrev expeditedRepeat (qualifies postponedDone sinceNormal : Bool) :=
  qualifies=true ∧ (postponedDone=true ∨ sinceNormal=true)
abbrev issueEBT (d : Nat) (fast : Bool) := d≤(if fast then 7 else 30)
abbrev authorityOverride (sufficient cancels : Bool) :=
  sufficient=true ∧ cancels=false
abbrev screenDay (filed screened : Nat) := filed=screened

--@ 4740 4749 4778 4893 4895 4737 4736 | 申报当日筛查，合格首申加急七日较通常三十日排除第八至三十日才发EBT情形；复核再加急还有补证或中间普通认证门 | 已有国会足额拨款且无联邦减暂停取消，完整直申排除晚识别与回签，日为历日，复核支仅说可能
theorem twoIssuances (d : Nat) :
    authorityOverride true false ∧ ¬authorityOverride true true ∧
    ¬screenDay 1 2 ∧ (issueEBT d false ∧ ¬issueEBT d true ↔ 8≤d ∧ d≤30) ∧
    expeditedRepeat true false true ∧ expeditedRepeat true true false ∧
    ¬expeditedRepeat true false false := by
  simp [authorityOverride,screenDay,issueEBT,expeditedRepeat]
  omega

abbrev allSSIClock (receiptDTA : Nat) (fast : Bool) :=
  if fast then receiptDTA+7 else 30
abbrev returnedForm (received : Nat) (special : Bool) :=
  received + (if special then 6 else 7)

--@ 4750 4895 | 纯SSI户在SSA签收普通时钟先跑，加急从部门收到才跑；另案电话补齐回签且不能指定代表无需到场，较通常七日再缩一天 | SSA同日为零，固定及时转送、未漏筛且申请齐备；回签案非SSA，特例要求两个条件均真
theorem returnedTiming (gap receipt : Nat) :
    allSSIClock gap true=gap+7 ∧ allSSIClock gap false=30 ∧
    returnedForm receipt true+1=returnedForm receipt false := by
  simp [allSSIClock,returnedForm]

abbrev travelFunds (income advance : Nat) (wage : Bool) :=
  income + (if wage then advance else 0)
abbrev newSource (after before : Nat) := after≤25 ∧ before≤25
abbrev initialIdentity (document collateral : Bool) :=
  document=true ∨ collateral=true
abbrev deferredSecond (inside outside destitute : Bool) :=
  inside=true ∧ (outside=true ∨ destitute=true)
abbrev laterDate (workingDeadline cycle : Nat) := max workingDeadline cycle

--@ 4894 4896 4897 4898 | 贫困季节农工新收入前三十及后十日各至多25，旅行垫款筛选不计但书定预支工资计金额；外州证据可缓到第三月前 | 固定其他要件、每月至少发薪、已收收入不含垫款、身份可信核对及登记要求另已满足，七工作日已折成日期再与周期首日取晚
theorem migrantDocuments (base advance deadline cycle : Nat) :
    newSource 25 25 ∧ ¬newSource 24 26 ∧ initialIdentity false true ∧
    (travelFunds base advance true=travelFunds base advance false ↔ advance=0) ∧
    deferredSecond true false true ∧ ¬deferredSecond true false false ∧
    ¬deferredSecond false true true ∧
    (laterDate deadline cycle=cycle ↔ deadline≤cycle) := by
  simp [newSource,initialIdentity,travelFunds,deferredSecond,laterDate]
  omega


abbrev tiedAdults (age : Nat) (parent controls foster : Bool) :=
  (age<22 ∧ parent=true) ∨ (age<18 ∧ controls=true ∧ foster=false)
abbrev ordinaryHead (adult minor control : Bool) :=
  adult=true ∧ (minor=true → control=true)
abbrev fosterHouse (included : Bool) (payment : Nat) :=
  (if included then payment else 0,false)

--@ 4751 4753 4755 | 寄养未成年人例外使非亲属管领者不靠管领强制并户；排除时政府寄养费不计且不能另户，纳入后计非劳动收入 | 固定非亲属政府寄养，户主仅通常选择且户内有未成年人，不用劳动违约重定规则，二位为收入和另户资格
theorem fosterHousehold (amount age : Nat) :
    (tiedAdults age false true false ∧ ¬tiedAdults age false true true ↔ age<18) ∧
    tiedAdults 21 true false false ∧ ¬ordinaryHead true true false ∧
    fosterHouse false amount=(0,false) ∧ fosterHouse true amount=(amount,false) := by
  simp [tiedAdults,ordinaryHead,fosterHouse]

abbrev seniorSeparate (age income standard : Nat) (disabled : Bool) :=
  age≥60 ∧ disabled=true ∧ income*100≤165*standard
abbrev requiredProof (ssi permanent obvious : Bool) :=
  ssi=true ∨ (permanent=true ∧ obvious=false)
abbrev travelWaiver (ableAgent canVisit ageBarrier : Bool) :=
  ableAgent=false ∧ canVisit=false ∧ ageBarrier=true

--@ 4751 4752 4765 | 满六十且重残者在他人收入不超165%线可分户，办公室面谈豁免另须无人可到且不能委托；SSI依据须核验 | 固定同住他人为非亲、替其买食做饭者，已核残障至不能自备，收入按法定排除后，年龄按申请月末，排除其他困难
theorem seniorWaiver (income n : Nat) :
    (seniorSeparate 60 income (20*n) true ↔ income≤33*n) ∧
    ¬seniorSeparate 59 0 100 true ∧ requiredProof true false true ∧
    ¬requiredProof false true true ∧ ¬travelWaiver true false true ∧
    travelWaiver false false true := by
  simp [seniorSeparate,requiredProof,travelWaiver]
  omega

abbrev earningsAdded (disqualified : Bool) (earned cash : Nat) :=
  if disqualified then earned else cash
abbrev roomer (lodging compensation meals : Bool) :=
  lodging=true ∧ compensation=true ∧ meals=false
abbrev sharedCost (share canTrace : Nat) (traceable : Bool) :=
  if traceable then canTrace else share

--@ 4754 4875 4876 4877 | 不供餐收费房客个人收入不并入，给本户现金另计；欠交社安号失格成员即使同属非户员仍全计其可计收入 | 非分类资格，比较无转付者，费用可区分按实、不可区分示两人各半，无其他并户关系，不套合法非公民特则
theorem excludedPerson (income half : Nat) :
    roomer true true false ∧ ¬roomer true true true ∧
    (earningsAdded true income 0 = earningsAdded false income 0 ↔ income=0) ∧
    sharedCost half (2*half) false=half ∧ sharedCost half (2*half) true=2*half := by
  simp [roomer,earningsAdded,sharedCost]

abbrev boarder (meals charge maximum : Nat) := meals>2 ∧ charge≥maximum
abbrev businessCost (paid maximum actual : Nat) := min paid (max maximum actual)

--@ 4755 4870 | 每日三餐的非营业包食宿人可辨餐费达到最高配额才过合理对价，经营成本择更高合格额但封顶直接收款 | 未纳入提供户，直接付房东款不入收款，实际成本有单据且可辨；固定库一两餐分数残缺不采用
theorem boarderNet (paid maximum actual : Nat) :
    boarder 3 maximum maximum ∧
    (paid-businessCost paid maximum actual=0 ↔ paid≤maximum ∨ paid≤actual) ∧
    businessCost paid maximum actual≤paid := by
  simp [boarder,businessCost]
  omega

abbrev remoteInterview (phone home scheduled : Bool) :=
  phone=true ∨ (home=true ∧ scheduled=true)
abbrev waiverConsequence (regularLength chosenLength : Nat) (verified : Bool) :=
  chosenLength=regularLength ∧ verified=true
abbrev missedStep (missed notified noContact : Bool) :=
  missed=true ∧ notified=true ∧ noContact=true

--@ 4764 4765 4766 4767 4768 4777 | 非SSA首申，免到场可电话或预约家访，不能免核验或缩短认证；失约须告重约责任，无须证明正当理由，无再联系另入三十日拒绝支 | 固定通常口径，无二十四月末特则，撤回与明确拒绝配合除外；未主张当前所有人必须现场办理
theorem interviewNotCertification (length : Nat) (followUp : Bool) :
    remoteInterview true false false ∧ ¬remoteInterview false true false ∧
    ¬waiverConsequence length length false ∧ ¬waiverConsequence (length+1) length true ∧
    (missedStep true true followUp ↔ followUp=true) ∧ ¬missedStep true false true := by
  simp [remoteInterview,waiverConsequence,missedStep]

abbrev questionSource (oral form known : Bool) :=
  oral=true ∨ form=true ∨ known=true
abbrev completeInquiry (relevant privateTalk resolved advises : Bool) :=
  relevant=true ∧ privateTalk=true ∧ resolved=true ∧ advises=true
abbrev verificationBasis (document third : Bool) := document=true ∨ third=true
abbrev bestData (exhausted thirdFailed : Bool) := exhausted=true ∧ thirdFailed=true

--@ 4769 4770 4771 4772 4773 | 申请自相矛盾或与口述不符须给解释机会，面谈不能仅查完整性；外人不配合致穷尽可计总收入核查时改用最佳资料 | 非加急非分类，疑问应逐户审，不依族裔加码，不从支出超收入直接拒绝；第三方失败不同于本人拒绝
theorem conflictingInformation (oral known : Bool) :
    (questionSource oral false known ↔ oral=true ∨ known=true) ∧
    ¬completeInquiry true true false true ∧ ¬completeInquiry false true true true ∧
    verificationBasis false true ∧ ¬bestData false true ∧ bestData true true := by
  simp [questionSource,completeInquiry,verificationBasis,bestData]

abbrev homeCheck (insufficient scheduled : Bool) := insufficient=true ∧ scheduled=true
abbrev anotherContact (rejected alternate visit : Bool) :=
  rejected=true → alternate=true ∨ visit=true
abbrev recordReason (question rejected why proof replacement : Bool) :=
  (question=true → why=true ∧ proof=true) ∧ (rejected=true → replacement=true)
abbrev assistantOffer (hard offer collateral visit : Bool) :=
  hard=true → offer=true ∨ collateral=true ∨ visit=true

--@ 4774 4775 4776 | 取证困难且文件不足，第三人不可靠被拒后可请另指或改预约家访，仍须记明疑点、证据和改用来源理由 | 非州外空房成本，例中已请求替代联系人，住户不必面交，家访仅两项必要门
theorem alternateProof (scheduled : Bool) :
    (homeCheck true scheduled ↔ scheduled=true) ∧ ¬homeCheck false true ∧
    anotherContact true true false ∧ ¬anotherContact true false false ∧
    assistantOffer true false true false ∧ ¬recordReason true true true true false ∧
    ¬recordReason true true false true true := by
  simp [homeCheck,anotherContact,recordReason,assistantOffer]

abbrev promptDenial (days : Nat) (statement deadlineInfo helped : Bool) :=
  10≤days ∧ days≤30 ∧ statement=true ∧ deadlineInfo=true ∧ helped=true
abbrev householdDelay (daysGiven : Nat) (missing assisted : Bool) :=
  missing=true ∧ assisted=true ∧ daysGiven≥10
abbrev askFault (days : Nat) (done : Bool) := 30<days ∧ done=false

--@ 4777 4779 4780 4781 | 同日访谈索证材料未交，具告知协助条件可在十到三十日拒绝；超期未决查归责，缺协助或未给满十日不据此归责申请人 | 同日申请与首索证；拒绝时点、经过第三十日仍未决分别检查，其他义务均完成，不含再排面谈特则
theorem tenDaysToVerify (days : Nat) :
    (promptDenial days true true true ↔ 10≤days ∧ days≤30) ∧
    ¬promptDenial 10 true false true ∧ ¬householdDelay 9 true true ∧
    ¬householdDelay 14 true false ∧ askFault 31 false ∧ ¬askFault 30 false := by
  simp [promptDenial,householdDelay,askFault]

abbrev dayThirty (day : Nat) (missing details help : Bool) :=
  day=30 ∧ (missing=true → details=true ∧ help=true)
abbrev secondRefusal (verification reapply missing help : Bool) :=
  verification=true → reapply=true ∧ missing=true ∧ help=true
abbrev resultAtSixty (firstHouse secondHouse complete : Bool) :=
  (!complete && secondHouse, !complete && secondHouse && !firstHouse)
abbrev retroDate (firstHouse : Bool) := if firstHouse then 1 else 0

--@ 4782 4783 4784 4785 | 第六十日未决，资料不足且第二段归户才须拒，第一段归部门还须发拒信；若后获准，第一段归责区分申请日或补齐月 | 先发第三十日待决信。双位为第六十日立即拒与另发拒信，非第二段已判不合格，追溯0申请日1完成月，申请月本有资格
theorem twoFaults (first second : Bool) :
    ¬dayThirty 30 true false true ∧ ¬secondRefusal true false true true ∧
    (resultAtSixty first second false=(true,true) ↔ first=false ∧ second=true) ∧
    resultAtSixty true true false=(true,false) ∧ resultAtSixty first second true=(false,false) ∧
    retroDate false=0 ∧ retroDate true=1 := by cases first <;> cases second <;> decide

abbrev cashPA (allGrant fep ssiRest : Bool) := allGrant=true ∨ fep=true ∨ ssiRest=true
abbrev categorical (allAuthorized institutional disqualified : Bool) :=
  allAuthorized=true ∧ institutional=false ∧ disqualified=false
abbrev countDirect (owed diverted : Bool) := owed=true ∧ diverted=true
abbrev workExcuse (subject complies : Bool) := subject=true ∧ complies=true

--@ 4861 4862 4863 4868 | 全领TAFDC是PA户不自动排除分类资格剔除，单人失格可破后者；转付房租仍计，现金劳动门应受且履行才进该豁免 | 固定合格TAFDC组合且失格限365.180(B)列举事由，只比所列分支，不代表所有福利可得
theorem cashNotAutomatic (bar : Bool) :
    cashPA false true false ∧ (cashPA true false false ∧
      ¬categorical true false bar ↔ bar=true) ∧
    countDirect true true ∧ ¬workExcuse true false ∧ workExcuse true true := by
  cases bar <;> decide

abbrev PACert (reviewMonth : Nat) := min 12 (reviewMonth+1)
abbrev reviewNotice (byEleven : Bool) := byEleven=false
abbrev changeReport (toldPA grantOnly : Bool) := toldPA=true ∨ grantOnly=true
abbrev PAInform (altered shortened : Bool) := altered=true ∨ shortened=true

--@ 4864 4865 4866 4867 | 预定PA复核次月与十二月取先，第十一月前后未实际复核另看终止通知，告PA经办可算已报但缩期仍须告户 | 月份以本次认证为原点，固定至第十一月末仍未复核一案，已报限非津额变动，非直接停发
theorem PAChange (m : Nat) :
    (PACert m=12 ↔ 11≤m) ∧ reviewNotice false ∧ ¬reviewNotice true ∧
    changeReport true false ∧ PAInform false true ∧ PAInform true false := by
  simp [PACert,reviewNotice,changeReport,PAInform]
  omega

abbrev transitionAmount (oldAmount recalc : Nat) (overIncome : Bool) :=
  if overIncome then 0 else max oldAmount recalc
abbrev TBAAllowed (failedWork cashViolation fraud : Bool) :=
  failedWork=false ∧ cashViolation=false ∧ fraud=false

--@ 4869 | 五个月TBA期间重算，未超收入者仅更高额改变当前给付，超收入关闭不能直接套取高 | 旧额已按停TAFDC月排除现金补助等核出，非因违约关闭，零仅编码关闭，无复核增额滞后
theorem transitionFloor (oldAmount recalc : Nat) :
    (transitionAmount oldAmount recalc false=oldAmount ↔ recalc≤oldAmount) ∧
    transitionAmount 50 20 true=0 ∧ ¬TBAAllowed true false false ∧
    ¬TBAAllowed false false true := by
  simp [transitionAmount,TBAAllowed]
  omega

abbrev shelterExtra (meals formerIncludesAbuser : Bool) (already : Nat) :=
  meals=true ∧ formerIncludesAbuser=true ∧ already=0
abbrev qualifyingFacility (meals exceptions : Nat) := 2*meals>3 ∧ exceptions=0
abbrev treatedResident (qualified applies authorizes : Bool) :=
  qualified=true ∧ applies=true ∧ authorizes=true

--@ 4755 4878 4879 4881 | 每日两餐超半数仍有机构例外；受暴者供餐庇护所与原施暴者同认证户可另领限月一次；合格治疗中心本人申请及授权划付另核 | 比较两个独立例外，庇护所居民已有其他资格，原户须调整，中心限第365.610文字路径，不推统一代理
theorem institutionalExceptions (already : Nat) :
    qualifyingFacility 2 0 ∧ ¬qualifyingFacility 1 0 ∧ ¬qualifyingFacility 2 1 ∧
    (shelterExtra true true already ↔ already=0) ∧ ¬shelterExtra true false 0 ∧
    treatedResident true true true ∧ ¬treatedResident true true false := by
  simp [qualifyingFacility,shelterExtra,treatedResident]

abbrev groupResidence (capacity : Nat) (cert blindDisabled : Bool) :=
  capacity≤16 ∧ cert=true ∧ blindDisabled=true
abbrev expeditedGroup (verifiedFacility identity : Bool) :=
  verifiedFacility=true ∧ identity=true
abbrev agentDeparture (spent early : Bool) (half : Nat) :=
  if spent then (if early then half else 0) else half*2

--@ 4880 4882 4883 4884 4896 | 一般集居许可容量至多十六，住户加急先核身份也要核机构；已代领且使用后离开按周期过半分半额或零，未用全给 | 已满足非营利、失明或残障等，非青少年家长项目，机构代理路径，额为偶数可分单位，不用另案每月十六号替周期
theorem groupCycle (capacity half : Nat) :
    (groupResidence capacity true true ↔ capacity≤16) ∧
    ¬expeditedGroup false true ∧ ¬expeditedGroup true false ∧
    (agentDeparture true true half=agentDeparture true false half ↔ half=0) ∧
    agentDeparture false false half=2*half := by
  simp [groupResidence,expeditedGroup,agentDeparture]
  omega

abbrev facilityRisk (knowing wrong loss over : Bool) :=
  (knowing && wrong,loss || over)
abbrev restrictionTrigger (stateLost federalDisqualification : Bool) :=
  stateLost=true ∨ federalDisqualification=true
abbrev groupSurvival (treatment selfCertified otherwise : Bool) :=
  treatment=false ∧ selfCertified=true ∧ otherwise=true
abbrev sanction (belief usda : Bool) := (belief,usda)

--@ 4885 4886 4887 4888 4889 | 机构知情虚报与损失超发责任有别，仅怀疑须报不先处分；联邦取消资格暂停代理或州认证丧失时，集居本人认证仍可能保留 | 固定机构代理，处罚不包括追索规则间未决关系，受影响者不得移交福利给该机构，治疗中心另排；终止仍有不合格通知
theorem suspendedAgent (selfCert : Bool) :
    facilityRisk false true true false=(false,true) ∧ sanction true false=(true,false) ∧
    restrictionTrigger true false ∧ restrictionTrigger false true ∧
    (groupSurvival false selfCert true ↔ selfCert=true) ∧
    ¬groupSurvival true true true := by simp [facilityRisk,sanction,restrictionTrigger,groupSurvival]

abbrev studying (half breakNow enrolledNext : Bool) :=
  half=true ∧ (breakNow=true → enrolledNext=true)
abbrev studentCalculation (grant costs : Nat) (averaged : Bool) :=
  (grant-costs,if averaged then 0 else grant)

--@ 4890 4891 4892 | 至少半时且下期已注册，短假不改学生身份；已均摊收入不重算资产，奖学金可用必要学费部分剔除 | 固定大专且其余项目资格另审，第二坐标仅展示已均摊分支与假设原额基线，不裁定其余资金必计
theorem collegeAward (grant costs : Nat) :
    studying true true true ∧ ¬studying true true false ∧
    (studentCalculation grant costs true=(0,0) ↔ grant≤costs) ∧
    studentCalculation 120 100 true=(20,0) := by
  simp [studying,studentCalculation]
  omega


abbrev reportPair (amount limit : Nat) (sourceChanged : Bool) :=
  (decide (amount>limit),sourceChanged && decide (amount>0))
abbrev applyStandard (renew adjust : Nat) := min renew adjust
abbrev jointDuty (report timely correct : Bool) := report=true ∧ timely=true ∧ correct=true

--@ 4907 4908 4909 | 换工且增收，知变动十日门与首收款十日门分离恰在正增额不超阈值；部门按先到节点换标准 | 限366.110(A)非特别户且新标准确有变化，金额阈值外给，部门调整与续期同一日轴
theorem reportTwoClocks (increase threshold renew adjust : Nat) :
    (reportPair increase threshold true=(false,true) ↔ 0<increase ∧ increase≤threshold) ∧
    (applyStandard renew adjust=renew ↔ renew≤adjust) ∧ ¬jointDuty true true false := by
  simp [reportPair,applyStandard,jointDuty]
  omega

abbrev clarify (age : Nat) (report conflict matchData : Bool) :=
  (age<60 ∧ report=true) ∨ conflict=true ∨ matchData=true
abbrev medicalThird (verified needsContact : Bool) := verified=true ∧ needsContact=false

--@ 4910 4911 | 非本人来源医疗费已核但调整还需更多信息，涉及重大矛盾须追查不当然允许联系家庭调额；六十日时普通追查门失效 | 认证期内有医疗扣减权，A门假定若实须报，数据匹配另列，未设追查方式
theorem investigateNotAdjust (age : Nat) :
    (clarify age true false false ↔ age<60) ∧
    clarify age false true false ∧ clarify 60 false false true ∧
    ¬medicalThird true true ∧ medicalThird true false := by simp [clarify,medicalThird]

abbrev massPA (lead : Nat) := if lead≥30 then 0 else 1
abbrev reductionNotice (mass modified : Bool) (lead : Nat) :=
  mass=true ∨ modified=true ∨ 10≤lead
abbrev changeIndividual (mass cut shortened : Bool) := mass=true ∨ cut=true ∨ shortened=true

--@ 4912 4913 4914 4915 | PA整体调额使SNAP减少，已知金额满三十日则当月生效，免普通十日事先通知仍须个别通知 | 0当月1次月表最迟，不免尽早告知；普通缩期另须告，无其他例外
theorem massReduction (lead : Nat) :
    (massPA lead=1 ↔ lead<30) ∧ reductionNotice true false 0 ∧
    ¬reductionNotice false false 9 ∧ changeIndividual true true false ∧
    changeIndividual false false true := by
  simp [massPA,reductionNotice,changeIndividual]

abbrev modifiedNotice (signed sufficient rights : Bool) (work : Nat) :=
  signed=true ∧ sufficient=true ∧ rights=true ∧ work≤5
abbrev restoredLevel (waive timely good : Bool) := waive=false ∧ (timely=true ∨ good=true)
abbrev earlyChange (legal newFacts newAppeal mass : Bool) :=
  legal=true ∨ (newFacts=true ∧ newAppeal=false) ∨ mass=true

--@ 4916 4917 4949 4950 | 自报签字且独立充分仍须保留救济及必要时五工作日续额；迟请有正当理由恢复，新变动再及时申诉可挡该例外 | 固定非整体、认证未满，首次在普通过渡期内或已认正当事由，空栏非放弃，新事实已另告，法律例外限书面初断
theorem laterHearing (work : Nat) (appeal : Bool) :
    (modifiedNotice true true true work ↔ work≤5) ∧ ¬modifiedNotice true false true 1 ∧
    restoredLevel false false true ∧ ¬restoredLevel false false false ∧
    (earlyChange false true appeal false ↔ appeal=false) := by
  simp [modifiedNotice,restoredLevel,earlyChange]

abbrev massContinuation (timely waive arithmetic federal : Bool) :=
  timely=true ∧ waive=false ∧ (arithmetic=true ∨ federal=true)
abbrev endPrior (decision expiry : Nat) := min decision expiry

--@ 4912 4917 4949 4950 | 整体调整异议在未放弃及时请求外还需计算错误或联邦适用争议，续额受认证届满截断 | 固定双条时限均满足，认证尚有效，排除后续另有整体变化等提前例外，争议未裁实体
theorem contestedMass (day expiry : Nat) (math law : Bool) :
    (massContinuation true false math law ↔ math=true ∨ law=true) ∧
    ¬massContinuation true true true true ∧
    (endPrior day expiry<day ↔ expiry<day) := by
  simp [massContinuation,endPrior]
  omega

abbrev renewDay (months lag finalDay : Nat) :=
  if months≤2 then lag≤15 else finalDay≤15
abbrev accessDay (months last normal : Nat) :=
  if months≤2 then last+30 else normal

--@ 4919 4920 4921 | 一两月认证初告期满按收信后十五日申请及末次发放后三十日参与，三月普通户改用末月十五日和下月正常日 | 固定非PA，短户初告、长户倒数第二月另告，参与上限假设各自及时履责且合格，时间变量分开
theorem shortCertification (lag normal last : Nat) :
    (renewDay 2 lag 16 ∧ ¬renewDay 3 lag 16 ↔ lag≤15) ∧
    (accessDay 2 last normal=accessDay 3 last normal ↔ last+30=normal) := by
  simp [renewDay,accessDay]

abbrev renewalRights (timely complete eligible before : Bool) :=
  (timely && complete && eligible,before && eligible)
abbrev inStateService (certified withinState : Bool) := certified=true ∧ withinState=true

--@ 4918 4922 4923 | 错过及时线但期满前申请，次月合格时失去不断发权却不折算，州内搬迁连续服务只及认证户 | 面试核验齐备，无终止通知后十五日另支。迟件按初申，第二位是次月免折算
theorem lateRenewal (ok : Bool) :
    (renewalRights false true ok true=(false,true) ↔ ok=true) ∧
    renewalRights true true true true=(true,true) ∧
    inStateService true true ∧ ¬inStateService false true := by cases ok <;> decide

abbrev recoverMonth (loss notice discovery appeal : Nat) (proof reversed : Bool) :=
  proof=true ∧ (reversed=true ∨ min notice (min discovery appeal)≤loss+12)
abbrev afterReversal (eligible : Bool) (full received : Nat) := (eligible,full-received)

--@ 4924 4925 4926 4930 4981 | 过往月有资格，普通错额按最早告知发现申诉回推十二月，法院推翻失格不受限；现不合格仍补差但不复籍 | 同月初计序，错额仅实参月，申诉在月初，单月正损失无抵扣，推翻限适格法院
theorem reverseExclusion (n full received : Nat) :
    (recoverMonth 0 n 14 13 true false ↔ n≤12) ∧ recoverMonth 0 n 14 13 true true ∧
    ¬recoverMonth 0 1 1 1 false true ∧
    (afterReversal false full received=(false,0) ↔ full≤received) := by
  simp [recoverMonth,afterReversal]
  omega

abbrev pendingSum (determined initial : Bool) (amount debt : Nat) :=
  if determined then (if initial then amount else amount-debt) else 0
abbrev restorationRequest (day : Nat) := day≤90
abbrev restorationNotice (amount offset method hearing : Bool) :=
  amount=true ∧ offset=true ∧ method=true ∧ hearing=true

--@ 4927 4928 4929 | 认定即自动补，争额九十日听证期间按部门额给付；未清债抵扣和追溯首发例外同额当且仅当零债或零额 | 已通知权利且恢复前或中申请，不涉及机关否定资格路径、终止债或后裁改额
theorem initialOffset (amount debt : Nat) :
    (pendingSum true true amount debt=pendingSum true false amount debt ↔ amount=0 ∨ debt=0) ∧
    restorationRequest 90 ∧ ¬restorationRequest 91 ∧ ¬restorationNotice true false true true := by
  simp [pendingSum,restorationRequest,restorationNotice]
  omega

abbrev splitRecipient (original here : Nat) (located reasonable : Bool) :=
  (located && decide (2*here>original),!reasonable)

--@ 4931 4932 | 原户分离后有可定位过半组才舍原户主后备支；合理请求分期改变另发整额方式，不改受领户 | 现合格，原户主与唯一多数户分离，第二位为另发一笔，未计抵扣
theorem restorationSplit (n : Nat) :
    splitRecipient (2*n) n true false=(false,true) ∧
    splitRecipient (2*n+1) (n+1) true true=(true,false) ∧
    splitRecipient (2*n+1) (n+1) false true=(false,false) := by
  simp [splitRecipient]
  omega

abbrev disasterExtra (authorized spent unable lost : Bool) (cap : Nat) :=
  if authorized && !spent && (unable || lost) then cap else 0

--@ 4933 4934 4935 | 灾前常规已发不耗灾期一次机会，无法采购或已购食物损失可另发户型最高额，已发灾补不得再领 | 特定FNS授权期内，声明、身份、收入和其他要件已核，无新授权，spent仅本期灾发
theorem disasterPeriod (cap : Nat) (unable lost : Bool) (h : 0<cap) :
    (disasterExtra true false unable lost cap>0 ↔ unable=true ∨ lost=true) ∧
    disasterExtra true true true true cap=0 ∧ disasterExtra false false true true cap=0 := by
  cases unable <;> cases lost <;> simp [disasterExtra,h]

abbrev ssiGate (size age : Nat) (earns ssa : Bool) :=
  (decide (size=1),decide (size=1) && decide (age≥18) && !earns && ssa)

--@ 4936 4937 | SSI单人项目门宽于CAP，成年无劳动收入仍须经SSA申请；有收入不据此排除通常路径 | 固定已领SSI、未婚、分餐及其余条件，首位为豁免对象限制，未判具体豁免或通常资格
theorem bayStateCAP (age : Nat) :
    (ssiGate 1 age false true=(true,true) ↔ 18≤age) ∧
    ssiGate 1 22 false false=(true,false) ∧ ssiGate 1 22 true true=(true,false) ∧
    ssiGate 2 22 false true=(false,false) := by simp [ssiGate]


abbrev appealEntry (affected dissatisfied oral written : Bool) :=
  affected=true ∧ dissatisfied=true ∧ (oral=true ∨ written=true)
abbrev fairWindow (age : Nat) (current certified : Bool) :=
  age≤90 ∨ (current=true ∧ certified=true)
abbrev dismissal (timely withdrawn absent good : Bool) :=
  timely=false ∨ withdrawn=true ∨ (absent=true ∧ good=false)

--@ 4939 4942 4943 4945 | 明确口头即入门，认证内争现额可越九十日旧事门，未撤回但无正当理由缺席仍须驳回 | 固定影响参与且本人表达清楚，过往比较仅既往损失，排除另拒恢复案、撤回反悔和特别程序
theorem currentNotHistoric (age : Nat) (good : Bool) :
    appealEntry true true true false ∧ ¬appealEntry false true true true ∧
    (fairWindow age true true ∧ ¬fairWindow age false true ↔ 90<age) ∧
    (dismissal true false true good ↔ good=false) ∧ dismissal false false false true := by
  simp [appealEntry,fairWindow,dismissal]

abbrev languageAppeal (informed available adjourn : Bool) (notice ask : Nat) :=
  informed=true ∧ adjourn=true ∧ notice≥7 ∧ (ask≥7 → available=true)
abbrev helpForm (oral asked form assist : Bool) :=
  oral=true → form=true ∧ (asked=true → assist=true)

--@ 4940 4944 4951 | 正好提前一周告知且同日请求翻译时，延期权与提供翻译两门均须顾及；口头申诉按请协助填表 | 户主本人不流利、非加急，首项含申请时书面告权，延期为告知至少一次机会，不推迟请可一概拒绝
theorem interpreterRequest (n : Nat) :
    (languageAppeal true false true 7 n ↔ n<7) ∧
    ¬languageAppeal true true false 7 7 ∧ ¬languageAppeal true true true 6 7 ∧
    ¬helpForm true true true false ∧ helpForm true false true false := by
  simp [languageAppeal,helpForm]

abbrev groupedFair (solePolicy disputed : Bool) := solePolicy=true ∧ disputed=false
abbrev combinedADH (related notice lostAppeal : Bool) :=
  related=true ∧ notice=true ∧ lostAppeal=true
abbrev adjournADH (lead delay count : Nat) := 10≤lead ∧ delay≤30 ∧ count=0
abbrev ADHDeadline (delay : Nat) := 90+delay

--@ 4941 4968 4969 | 争个体事实挡政策集体听证，关联事实追款案可事先告知后合并，改用九十日及一次延期上限 | 合并限求超额金额，已告金额不可再听、期日提前三十日书面通知，期限自通知日算
theorem twoConsolidations (delay : Nat) (related : Bool) :
    ¬groupedFair true true ∧ (combinedADH related true true ↔ related=true) ∧
    ¬combinedADH true true false ∧ ¬adjournADH 9 10 0 ∧ ¬adjournADH 10 10 1 ∧
    (adjournADH 10 delay 0 ↔ ADHDeadline delay≤120) := by
  simp [groupedFair,combinedADH,adjournADH,ADHDeadline]
  omega

abbrev hearingLimit (delay : Nat) := 60+delay
abbrev increasedOn (requestAge gap : Nat) (normal : Bool) :=
  gap≤10 ∨ (normal=true ∧ requestAge+gap≤60)
abbrev upholdCopy (upheld copy review : Bool) := copy=true ∧ (upheld=true → review=true)

--@ 4946 4955 4956 4957 | 依请延期可把六十日决定通知上限推至九十日，胜诉增发超十日按正常周期例外仍写请求后六十日；维持另告司法审查 | 仅文义比较，不推实际延期扩展给付例外；增发情形无延期，requestAge指收到决定距请求日数
theorem deadlinesDiverge (n lag : Nat) :
    (hearingLimit n≤90 ↔ n≤30) ∧
    (increasedOn lag 11 true ↔ lag≤49) ∧ ¬increasedOn 0 11 false ∧
    ¬upholdCopy true true false ∧ ¬upholdCopy false false true := by
  simp [hearingLimit,increasedOn,upholdCopy]
  omega

abbrev conferenceDay (later : Bool) (working : Nat) := later=true ∨ working≤2
abbrev keepHearing (withdrawn : Bool) := withdrawn=false
abbrev expediteMove (depart normal : Nat) := depart<normal
abbrev afterDeparture (before restored sent : Bool) :=
  before=false → restored=true ∧ sent=true

--@ 4947 4948 4956 | 拒加急争议会议原则两工作日内安排，缺席未撤回仍听；拟提前离州须加速，胜诉来不及恢复仍须补发及寄决定 | 固定必要性已核，排除正常听证驳回事由；前一门限会议安排，后门为未能离州前补发
theorem imminentMove (leave normal : Nat) :
    conferenceDay true 3 ∧ ¬conferenceDay false 3 ∧ keepHearing false ∧
    (¬expediteMove leave normal ↔ normal≤leave) ∧
    ¬afterDeparture false true false ∧ ¬afterDeparture false false true := by
  simp [conferenceDay,keepHearing,expediteMove,afterDeparture]

abbrev fairParticipants (agency family rep stake initial translated : Bool) :=
  agency=true ∧ (family=true ∨ rep=true) ∧ stake=false ∧ initial=false ∧ translated=true
abbrev silenceAdvice (warned : Bool) := warned=true

--@ 4952 4953 4967 | 通常听证家庭可委代表，与机构出席及独立主持并行，双语须全译；失格程序引入并另告可拒答 | 固定有出席且需双语的两类程序，不涉及缺席裁断，主持无其他介入
theorem bilingualProceeding (rep initial : Bool) :
    (fairParticipants true false rep false initial true ↔ rep=true ∧ initial=false) ∧
    ¬fairParticipants true true true false false false ∧
    ¬fairParticipants true true false true false true ∧ ¬silenceAdvice false := by
  simp [fairParticipants,silenceAdvice]

abbrev evidentiaryUse (recorded protectedInfo contest : Bool) :=
  recorded=true ∧ protectedInfo=false ∧ contest=true
abbrev publicCopy (safe names addresses : Bool) :=
  safe=true ∧ names=false ∧ addresses=false

--@ 4954 4955 4958 | 入卷仍不能用受保护或不可质证材料，内部可用也不意味可连姓名地址公开 | 仅裁决依凭必要条件，公开另核360.400，姓名住址含其他公众，非代表人查卷
theorem recordBoundary (protectedInfo contest : Bool) :
    (evidentiaryUse true protectedInfo contest ↔ protectedInfo=false ∧ contest=true) ∧
    ¬evidentiaryUse false false true ∧ ¬publicCopy true true false ∧
    ¬publicCopy true false true ∧ ¬publicCopy false false false := by
  simp [evidentiaryUse,publicCopy]

abbrev connectedDebt (direct nowAdult thenAdult : Bool) :=
  direct=true ∨ (nowAdult=true ∧ thenAdult=true)
abbrev allowedRecovery (first second amount : Nat) := first+second≤amount

--@ 4959 4961 | 旧户超领时已成年且现入他户触发连带路径，两人各负全额不准两笔都全收 | 旧户故意超发且两人当时均成年，现户未自行超发，无其他共同责任人或余款，建账不等于实收
theorem twoDebtors (amount : Nat) (adult : Bool) :
    (connectedDebt false true adult ↔ adult=true) ∧
    allowedRecovery amount 0 amount ∧ allowedRecovery 0 amount amount ∧
    (allowedRecovery amount amount amount ↔ amount=0) := by
  simp [connectedDebt,allowedRecovery]
  omega

abbrev intentionalDebt (received correct months : Nat) :=
  if months≤72 then received-correct else 0
abbrev omittedDeduction (reported omitted : Nat) := reported*4+omitted*5
abbrev accruedValue (fns claim : Nat) := min fns claim

--@ 4961 4963 | 故意漏报部分不扣两成，超过六年不入账；户破产时机构以FNS同等地位参加分配 | 同月同日计，收入各输入为五美元份，已知应领额不在此重算；破产仅模拟FNS对本债可分额上界与未偿额，不裁实际优先顺序
theorem limitationDebt (received correct pay missing : Nat) :
    (intentionalDebt received correct 72=intentionalDebt received correct 73 ↔ received≤correct) ∧
    omittedDeduction pay missing=4*(pay+missing)+missing ∧
    accruedValue pay (intentionalDebt received correct 73)=0 ∧
    accruedValue pay (intentionalDebt received correct 72)≤pay := by
  simp [intentionalDebt,omittedDeduction,accruedValue]
  omega

abbrev collectionTrigger (outstanding : Bool) (receipt : Nat) :=
  outstanding=true ∧ 10<receipt
abbrev agreementWarning (returnedDay : Nat) := 30<returnedDay

--@ 4961 4976 | 同日寄出和起算、交回即收到，未清偿时协议三十日警语所述情形包含于十日启动门，并入不扩大，替换会漏十一至三十日 | 固定有ADH认定、继续参保、无例外、签回有效；警语仅条件非三十日宽限，不推真实扣款时点
theorem letterAbsorption (day : Nat) :
    ((collectionTrigger true day ∨ agreementWarning day) ↔ collectionTrigger true day) ∧
    ((collectionTrigger true day ∧ ¬agreementWarning day) ↔ 11≤day ∧ day≤30) ∧
    ¬collectionTrigger false 31 ∧ agreementWarning 31 := by
  simp [collectionTrigger,agreementWarning]
  omega

abbrev monthlyFloor (intentional : Bool) (tens : Nat) :=
  if intentional then max (2*tens) 20 else max tens 10

--@ 4961 4962 4976 | 故意自动扣减与协议最低额以二成或二十取高，恰为非故意常规分期底线两倍；一百处由固定额转比例 | 基数按十美元份且等于制裁前额度，债与可扣给付充足，无舍入、末次不足或特别减免
theorem floorKink (n : Nat) :
    monthlyFloor true n=2*monthlyFloor false n ∧
    (monthlyFloor true n=20 ↔ n≤10) ∧ (monthlyFloor true n=2*n ↔ 10≤n) := by
  simp [monthlyFloor]
  omega

abbrev broadIntent (purpose knowing willing deceit : Bool) :=
  purpose=true ∧ (knowing=true ∨ willing=true ∨ deceit=true)
abbrev finalProof (clear knowing willing deceit : Bool) :=
  clear=true ∧ knowing=true ∧ willing=true ∧ deceit=true
abbrev pendingIPV (ordinary alleged : Nat) (expired pending : Bool) :=
  if expired then 0 else if pending then ordinary else ordinary-alleged

--@ 4965 4973 4974 | and/or宽读在终局合取证据门下无增量；迹象足启动不等于已可认定，待决不因涉嫌追缴调整但仍受期满影响 | 非待决为假设直接扣减基线，假设具体故意漏报、资格目的、已有适当警告，证据强度独立，非给and/or下唯一解释，排除法院路径
theorem finalFiltersIntent (k w d clear : Bool) (ordinary alleged : Nat) :
    ((broadIntent true k w d ∧ finalProof clear k w d) ↔ finalProof clear k w d) ∧
    (broadIntent true true false false ∧ ¬finalProof true true false false) ∧
    pendingIPV ordinary alleged false true=ordinary ∧ pendingIPV ordinary alleged true true=0 ∧
    (pendingIPV ordinary alleged false true=pendingIPV ordinary alleged false false ↔ ordinary=0 ∨ alleged=0) := by
  simp [broadIntent,finalProof,pendingIPV]
  grind

abbrev warningForm (bold english spanish others : Bool) :=
  bold=true ∧ english=true ∧ spanish=true ∧ others=true
abbrev hearingGate (evidence rightLanguage : Bool) (warning suspected lead : Nat) :=
  evidence=true ∧ rightLanguage=true ∧ warning<suspected ∧ 30≤lead

--@ 4964 4966 4968 4971 | 启动证据存在、申请时突出多语警示也不替代涉嫌日前适语实收，ADH书面预告另须提前三十日 | 固定每次均有书面、邮寄方式和其他内容具备，只证必要门，未授权仅凭此开听
theorem earlierWarning (w day lead : Nat) :
    warningForm true true true true ∧ ¬warningForm true true false true ∧
    (hearingGate true true w day lead ↔ w<day ∧ 30≤lead) ∧
    ¬hearingGate true false 0 1 30 ∧ ¬hearingGate false true 0 1 30 := by
  simp [warningForm,hearingGate]

abbrev replacementADH (days : Nat) (finding good : Bool) :=
  days≤10 ∧ finding=true ∧ good=true
abbrev oldFinding (clear intent : Bool) := clear=true ∧ intent=true

--@ 4971 4972 4974 | ADH缺席不降清楚且令人信服标准；成立后十日内陈述理由获主任认可则旧决失效重听 | 自排定听证日计，只核按时提出支，不裁迟延补救，intent合并知情自愿和欺骗意图
theorem absentRespondent (d : Nat) :
    ¬oldFinding false true ∧ ¬oldFinding true false ∧
    (replacementADH d true true ↔ d≤10) ∧ ¬replacementADH 10 true false := by
  simp [replacementADH,oldFinding]

abbrev waiverSigned (returned accused same head : Bool) :=
  returned=true ∧ accused=true ∧ (same=true ∨ head=true)
abbrev afterFinding (prior : Nat) : Option Nat :=
  if prior=0 then some 12 else if prior=1 then some 24 else none
abbrev stateRecognition (outOfState snap ipv : Bool) :=
  outOfState=true ∧ snap=true ∧ ipv=true

--@ 4970 4975 4977 | 放弃听证须有效交回，非同一户主另签，无须承认，计一次使既有一次者到二十四月，外州SNAP故意失格亦维持 | 2016-12-30后普通SNAP故意案，排除特别处罚和代签，none为永久；不推跨州如何累计前次
theorem signedWaiver (same head : Bool) :
    (waiverSigned true true same head ↔ same=true ∨ head=true) ∧
    ¬waiverSigned false true true true ∧ afterFinding 0=some 12 ∧
    afterFinding 1=some 24 ∧ afterFinding 2=none ∧
    stateRecognition true true true ∧ ¬stateRecognition true false true := by
  simp [waiverSigned,afterFinding,stateRecognition]

abbrev legalReferral (civil criminal : Bool) := civil=true ∨ criminal=true
abbrev courtSanction (guilty contrary : Bool) := guilty=true ∧ contrary=false
abbrev nextCycle (month : Nat) := month+1
abbrev orderedLimit (days : Nat) (contrary : Bool) := contrary=true ∨ days≤45

--@ 4975 4978 4979 4980 | 移诉不等判责，法院命令日与部门获知日的首次可行次月在同月获知时一致，迟达还须核四十五日及法院相反命令 | 固定现合格、常规故意案、次月均可行，分开比较月序与命令后天数，不将两起点同时硬套
theorem orderVsReceipt (orderMonth receiptMonth days : Nat) :
    legalReferral true false ∧ legalReferral false true ∧ ¬courtSanction false false ∧
    ¬courtSanction true true ∧
    (nextCycle orderMonth=nextCycle receiptMonth ↔ orderMonth=receiptMonth) ∧
    (¬orderedLimit days false ↔ 45<days) ∧ orderedLimit days true := by
  simp [legalReferral,courtSanction,nextCycle,orderedLimit]


abbrev supplementalNext (newMember otherCertified tooLate : Bool)
    (drop reported normal : Nat) : Option Nat :=
  if ((newMember && !otherCertified) || decide (50≤drop)) && decide (20<reported) && tooLate
  then some (max 10 normal) else none

--@ 4911 | 月内二十日后已赶不上调整，新增未在他户认证成员或总收入变动至少五十择一才进专门补发，次月截止取十日与常规日之晚 | 确实增额，净收入未降到零，none只排除(A)(2)末句，不排常规与其他补发
theorem lateSupplement (normal drop reported : Nat) :
    (supplementalNext true true true drop reported normal=some (max 10 normal) ↔
      50≤drop ∧ 20<reported) ∧
    supplementalNext true false true 49 21 14=some 14 ∧
    supplementalNext false false true 50 21 7=some 10 ∧
    supplementalNext false false true 50 20 7=none ∧
    supplementalNext true false false 60 21 7=none := by
  simp [supplementalNext]

abbrev inTimeAgreement (send transit : Nat) := send+transit≤10
abbrev debitSeen (receipt cycle : Nat) := 10<cycle ∧ cycle<receipt

--@ 4961 4976 | 邮途可使第十日寄回仍错十日收到门，假设签收立即改还款方式，十一至三十日签收也可能未遇实际按月扣减节点 | 交回取寄回作敏感性对照，非裁定法定交回日；未清偿、等日先签收，单一给付节点且协议获准立刻改方式
theorem lateLetterNoDebit (delay cycle : Nat) :
    (¬inTimeAgreement 10 delay ↔ 0<delay) ∧ ¬agreementWarning 10 ∧
    collectionTrigger true 20 ∧ ¬agreementWarning 20 ∧
    (debitSeen 20 cycle ↔ 11≤cycle ∧ cycle≤19) ∧ ¬debitSeen 20 25 := by
  simp [inTimeAgreement,agreementWarning,collectionTrigger,debitSeen]
  omega

abbrev firstPossible (month ready : Nat) := max (month+1) ready

--@ 4968 4975 | ADH决定寄出与收到后的首个可行月即便跨月仍可重合，恰在共同可行下界已不早于收后次月或当月收到 | 条文分别指执行决定与个人失格起算；两者共用可行下界为对照假设，非两道实务指令必同一对象
theorem implementationMonth (sent received ready : Nat) (h : sent≤received) :
    (firstPossible sent ready=firstPossible received ready ↔
      sent=received ∨ received+1≤ready) ∧ firstPossible 2 4=firstPossible 3 4 ∧
    firstPossible 2 3≠firstPossible 3 3 := by
  simp [firstPossible]
  omega

end MA.Support56
#print axioms MA.Support56.accessAndRespect
#print axioms MA.Support56.registerThenApply
#print axioms MA.Support56.moreProtection
#print axioms MA.Support56.reopening
#print axioms MA.Support56.fiveVisits
#print axioms MA.Support56.supportAndClose
#print axioms MA.Support56.noRuling
#print axioms MA.Support56.disputeChannel
#print axioms MA.Support56.twoPeriods
#print axioms MA.Support56.separateTraining
#print axioms MA.Support56.jointMotion
#print axioms MA.Support56.noAppearance
#print axioms MA.Support56.orderAndRecord
#print axioms MA.Support56.reversalAndCounts
#print axioms MA.Support56.termsVsPerformance
#print axioms MA.Support56.contributorVsPartner
#print axioms MA.Support56.twoDocuments
#print axioms MA.Support56.referralDoesNotBar
#print axioms MA.Support56.temporaryHours
#print axioms MA.Support56.approvalBand
#print axioms MA.Support56.authorizationDifference
#print axioms MA.Support56.nonprotective
#print axioms MA.Support56.transferOnly
#print axioms MA.Support56.continuation
#print axioms MA.Support56.assistantMarginal
#print axioms MA.Support56.anyPair
#print axioms MA.Support56.parentAssistance
#print axioms MA.Support56.twoReviews
#print axioms MA.Support56.otherFeeRule
#print axioms MA.Support56.payToContinue
#print axioms MA.Support56.shelterChoices
#print axioms MA.Support56.feeFreeRemedy
#print axioms MA.Support56.relativePetition
#print axioms MA.Support56.individualConsent
#print axioms MA.Support56.twoNoticePaths
#print axioms MA.Support56.fatherRecord
#print axioms MA.Support56.adoptionFine
#print axioms MA.Support56.contestedProcess
#print axioms MA.Support56.recordChannels
#print axioms MA.Support56.noticeReform
#print axioms MA.Support56.contactAge
#print axioms MA.Support56.contactChange
#print axioms MA.Support56.finalClause
#print axioms MA.Support56.secondDecree
#print axioms MA.Support56.threeNotFour
#print axioms MA.Support56.twoAppeals
#print axioms MA.Support56.nonrecurring
#print axioms MA.Support56.subsequentFamily
#print axioms MA.Support56.reciprocalAssistance
#print axioms MA.Support56.equalExclusion
#print axioms MA.Support56.contractualApplication
#print axioms MA.Support56.sameArea
#print axioms MA.Support56.differentRoles
#print axioms MA.Support56.reviewAfterSignature
#print axioms MA.Support56.reopenLicense
#print axioms MA.Support56.dualDecisions
#print axioms MA.Support56.runawayRemoval
#print axioms MA.Support56.passportAsymmetry
#print axioms MA.Support56.medicalCalendar
#print axioms MA.Support56.healthDelegation
#print axioms MA.Support56.injuryResponse
#print axioms MA.Support56.hospitalToCare
#print axioms MA.Support56.fosterReview
#print axioms MA.Support56.twoReportSeries
#print axioms MA.Support56.growthBoundary
#print axioms MA.Support56.fiscalAudit
#print axioms MA.Support56.schoolMove
#print axioms MA.Support56.residentialCost
#print axioms MA.Support56.visitBoundary
#print axioms MA.Support56.hostFamily
#print axioms MA.Support56.medicalHome
#print axioms MA.Support56.parentPlacement
#print axioms MA.Support56.identifiedAdoption
#print axioms MA.Support56.borders
#print axioms MA.Support56.childMoves
#print axioms MA.Support56.documentException
#print axioms MA.Support56.paymentAndLaw
#print axioms MA.Support56.majorityDifference
#print axioms MA.Support56.correctionOnly
#print axioms MA.Support56.silenceAndStudy
#print axioms MA.Support56.homeClock
#print axioms MA.Support56.protectedAddress
#print axioms MA.Support56.twentyDayNotice
#print axioms MA.Support56.forumAndTravel
#print axioms MA.Support56.appearanceSafety
#print axioms MA.Support56.recognitionTracks
#print axioms MA.Support56.partyBoundary
#print axioms MA.Support56.additionalShield
#print axioms MA.Support56.differentObjects
#print axioms MA.Support56.clientCounsel
#print axioms MA.Support56.parentageForum
#print axioms MA.Support56.threeHundred
#print axioms MA.Support56.proofAndFiles
#print axioms MA.Support56.prenatalSupport
#print axioms MA.Support56.supportModification
#print axioms MA.Support56.multipleParents
#print axioms MA.Support56.juvenileTransfer
#print axioms MA.Support56.studentOrder
#print axioms MA.Support56.acknowledgmentRoute
#print axioms MA.Support56.differentEvidence
#print axioms MA.Support56.deFactoCurve
#print axioms MA.Support56.donorIntent
#print axioms MA.Support56.nestedConnectives
#print axioms MA.Support56.sixVectors
#print axioms MA.Support56.validationPhases
#print axioms MA.Support56.marriageAfter
#print axioms MA.Support56.quitDifference
#print axioms MA.Support56.preBirthOrder
#print axioms MA.Support56.posthumousParent
#print axioms MA.Support56.asymmetricRemedies
#print axioms MA.Support56.parallelRights
#print axioms MA.Support56.discriminationIntake
#print axioms MA.Support56.unansweredQuestion
#print axioms MA.Support56.disabilityLimits
#print axioms MA.Support56.SNAPRecords
#print axioms MA.Support56.representationScope
#print axioms MA.Support56.signLanguage
#print axioms MA.Support56.payeeLimit
#print axioms MA.Support56.registrationBoundary
#print axioms MA.Support56.dutyToRespond
#print axioms MA.Support56.appealVsMaintenance
#print axioms MA.Support56.shelterMeal
#print axioms MA.Support56.rolesSeparate
#print axioms MA.Support56.facilityDifference
#print axioms MA.Support56.filingDay
#print axioms MA.Support56.applicationPath
#print axioms MA.Support56.federalBoundary
#print axioms MA.Support56.twoIssuances
#print axioms MA.Support56.returnedTiming
#print axioms MA.Support56.migrantDocuments
#print axioms MA.Support56.fosterHousehold
#print axioms MA.Support56.seniorWaiver
#print axioms MA.Support56.excludedPerson
#print axioms MA.Support56.boarderNet
#print axioms MA.Support56.interviewNotCertification
#print axioms MA.Support56.conflictingInformation
#print axioms MA.Support56.alternateProof
#print axioms MA.Support56.tenDaysToVerify
#print axioms MA.Support56.twoFaults
#print axioms MA.Support56.cashNotAutomatic
#print axioms MA.Support56.PAChange
#print axioms MA.Support56.transitionFloor
#print axioms MA.Support56.institutionalExceptions
#print axioms MA.Support56.groupCycle
#print axioms MA.Support56.suspendedAgent
#print axioms MA.Support56.collegeAward
#print axioms MA.Support56.reportTwoClocks
#print axioms MA.Support56.investigateNotAdjust
#print axioms MA.Support56.massReduction
#print axioms MA.Support56.laterHearing
#print axioms MA.Support56.contestedMass
#print axioms MA.Support56.shortCertification
#print axioms MA.Support56.lateRenewal
#print axioms MA.Support56.reverseExclusion
#print axioms MA.Support56.initialOffset
#print axioms MA.Support56.restorationSplit
#print axioms MA.Support56.disasterPeriod
#print axioms MA.Support56.bayStateCAP
#print axioms MA.Support56.currentNotHistoric
#print axioms MA.Support56.interpreterRequest
#print axioms MA.Support56.twoConsolidations
#print axioms MA.Support56.deadlinesDiverge
#print axioms MA.Support56.imminentMove
#print axioms MA.Support56.bilingualProceeding
#print axioms MA.Support56.recordBoundary
#print axioms MA.Support56.twoDebtors
#print axioms MA.Support56.limitationDebt
#print axioms MA.Support56.letterAbsorption
#print axioms MA.Support56.floorKink
#print axioms MA.Support56.finalFiltersIntent
#print axioms MA.Support56.earlierWarning
#print axioms MA.Support56.absentRespondent
#print axioms MA.Support56.signedWaiver
#print axioms MA.Support56.orderVsReceipt
#print axioms MA.Support56.lateSupplement
#print axioms MA.Support56.lateLetterNoDebit
#print axioms MA.Support56.implementationMonth
