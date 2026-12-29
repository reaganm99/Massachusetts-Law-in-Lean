import Std
namespace MA.Rights57

abbrev programAgency (blind disability : Bool) (age : Nat) :=
  (blind,disability || decide (age≥65))
abbrev sspFiled (filedSSA : Bool) (g : Bool × Bool) :=
  (filedSSA && g.1, filedSSA && g.2)
abbrev paymentCategory (blind disabled : Bool) (age agedRate blindRate disabledRate : Nat) :=
  max (if 65≤age then agedRate else 0)
    (max (if blind then blindRate else 0) (if disabled then disabledRate else 0))

--@ 4652 4654 4659 4660 20902 32938 | 联邦老残盲申请按所申类别兼作州申请，盲与老残分掌不叠加，兼符合类别取高；六十五岁整新增年龄支不必然增额 | 双位为盲委与DTA权限路径，已向SSA申请全部符合类别，固定联邦资格和同一生活安排，费率外给，未裁何机构实际寄款
theorem categoriesNotAdded (age a b d : Nat) :
    (sspFiled true (programAgency true false age)=(true,true) ↔ 65≤age) ∧
    sspFiled false (programAgency true true age)=(false,false) ∧
    (paymentCategory true true 64 a b d=paymentCategory true true 65 a b d ↔
      a≤b ∨ a≤d) := by
  simp [sspFiled,paymentCategory]
  omega

abbrev sspRoute (ssi incomeOnly : Bool) (inc base state : Nat) :=
  ssi=true ∨ (incomeOnly=true ∧ inc<base+state)
abbrev statutoryBand (ssi needs disqualifyingTransfer : Bool) :=
  if disqualifyingTransfer then 0 else if ssi then 2 else if needs then 1 else 0

--@ 20899 32935 4652 4653 4654 | 盲与老残两法对SSI合格与仅收入超额分别写应给和可给，申请前两年为获资格处分财产挡两支，收入单因支另有严格上界 | 取同构规则，2为一般应给支1为按需可给支0为该支不通，已居州、需求和其余法定门固定；不将州补身份独作排除SNAP理由
theorem transferBeforeFiling (base excess standard : Nat) (bar : Bool) :
    (sspRoute false true (base+excess) base standard ↔ excess<standard) ∧
    ¬sspRoute false false base base standard ∧
    (statutoryBand true true bar=statutoryBand false true bar ↔ bar=true) ∧
    statutoryBand true true false=2 ∧ statutoryBand false true false=1 := by
  cases bar <;> simp [sspRoute,statutoryBand]

abbrev sspFinancial (resourcesOK : Bool) (inc base rate : Nat) :=
  resourcesOK=true ∧ inc<base+rate
abbrev cashStandard (inc base rate : Nat) := rate-(inc-base)
abbrev monthPayment (cents : Nat) := if cents=0 then 0 else max 100 cents

--@ 4663 4664 4665 4666 4669 | SSP单因收入不获SSI且资源过关时，月度扣减后正额与收入门等价；正额不足一美元抬升，不把零额抬升 | 金额均美分，收入为K分部计入后值，资源依SSA的L分部预判，类别居住及单人标准已定，未套特殊联邦居住计法
theorem monthlyCentGate (inc base rate : Nat) (h : 0<rate) :
    (sspFinancial true inc base rate ↔ 0<monthPayment (cashStandard inc base rate)) ∧
    ¬sspFinancial false inc base rate ∧
    (monthPayment (cashStandard inc base rate)>cashStandard inc base rate ↔
      0<cashStandard inc base rate ∧ cashStandard inc base rate<100) ∧
    monthPayment (cashStandard 112281 99400 12882)=100 ∧
    monthPayment (cashStandard 112282 99400 12882)=0 := by
  simp [sspFinancial,monthPayment,cashStandard]
  split <;> omega

abbrev residentSSP (present intends : Bool) := present=true ∧ intends=true
abbrev supportedHousing (certified provider otherRent fixed : Bool) :=
  certified=true ∧ provider=true ∧ otherRent=false ∧ fixed=true
abbrev sspStart (only : Bool) (filing ssiStart : Nat) := if only then filing+1 else ssiStart

--@ 4653 4661 4662 4667 | SSP单领自SSI申请次月一日起，与随SSI起付月份相同有精确条件；无固定地址不单独阻却州内定居，G型须排其他租助 | 月份连续序数，比较无家可归B型与另一已认证GAFC的G型，不将居所要求等于固定地址，类别及收入条件另核
theorem timingAndResidence (filing ssi : Nat) :
    (sspStart true filing ssi=sspStart false filing ssi ↔ filing+1=ssi) ∧
    residentSSP true true ∧ ¬residentSSP true false ∧
    supportedHousing true true false true ∧ ¬supportedHousing true true true true := by
  simp [sspStart,residentSSP,supportedHousing]

abbrev sspRecipient (age : Nat) (ssa unable : Bool) :=
  if ssa then 2 else if age<18 ∨ unable=true then 1 else 0
abbrev reportChange (only relevant : Bool) (days : Nat) :=
  only=true ∧ relevant=true → days≤10
abbrev verifyReview (facts disability cause : Bool) :=
  facts=true ∧ (disability=true ∨ cause=true)

--@ 4657 4658 | SSP单领资格或金额相关变动十历日门与部门定期审查分立，残障程序正当事由不免其他核验 | 固定部门已定本次复核且确需残障流程；非单领仅排327.160义务，不排联邦报告
theorem reviewAndReporting (days : Nat) :
    (reportChange true true days ∧ verifyReview true false true ↔ days≤10) ∧
    reportChange false true days ∧ ¬verifyReview false true true ∧
    ¬verifyReview true false false := by simp [reportChange,verifyReview]

--@ 4670 | SSA代领人优先沿用，缺此时未满十八要求指定，满十八仍可能因不能管理而指定 | 0不触发两支1须指定2沿用，不能管理含不能指示管理，不推成年即有能力
theorem designatedPayee (age : Nat) (unable : Bool) :
    sspRecipient age true unable=2 ∧
    (sspRecipient age false unable=1 ↔ age<18 ∨ unable=true) ∧
    sspRecipient 18 false true=1 ∧ sspRecipient 18 false false=0 := by
  simp [sspRecipient]
  grind

abbrev hearingAuthority (stateAdmin departmentSSP federalSSI : Bool) :=
  (stateAdmin && departmentSSP,federalSSI)
abbrev appearanceAllowed (dept doh priorReview : Bool) :=
  (dept=true ∨ doh=true) ∧ priorReview=false

--@ 4656 4675 4678 4702 32938 | 州管SSP决定与SSA的SSI决定即使同案也分流，部门律师受请可出席不获事先审决权 | 州管SSP限定，第二位仅标SSA专属部分，律师仅代表部门利益，不把独立性禁令限于律师
theorem decisionsSeparate (state federal : Bool) :
    (hearingAuthority true state federal=(true,true) ↔ state=true ∧ federal=true) ∧
    hearingAuthority true false true=(false,true) ∧
    appearanceAllowed false true false ∧ ¬appearanceAllowed true true true ∧
    ¬appearanceAllowed false false false := by simp [hearingAuthority,appearanceAllowed]

abbrev delegationRoute (state governmental federalTerms : Bool) :=
  state=true ∧ governmental=true ∧ federalTerms=true
abbrev blindFederal (ssaApproves terms : Bool) := ssaApproves=true ∧ terms=true
abbrev timelyAdvance (lead estimated paid audits : Nat) :=
  0<lead ∧ estimated=paid ∧ audits=1

--@ 20901 20903 32937 | 老残项目州管可委政府实体，盲项协议须满足联邦条件，联邦代付时月前预拨估额与财政年审计分别核 | 仅测法条授权组合，已选联邦代付盲项且协议生效的年度，lead为首日前日数，按一年一次建模，不主张现实仍走此路
theorem twoAdministrationModes (lead estimate : Nat) :
    ¬delegationRoute false true true ∧ ¬delegationRoute true false true ∧
    delegationRoute true true true ∧ ¬blindFederal true false ∧
    (timelyAdvance lead estimate estimate 1 ↔ lead>0) ∧
    ¬timelyAdvance 1 estimate (estimate+1) 1 ∧ ¬timelyAdvance 1 estimate estimate 0 := by
  simp [delegationRoute,blindFederal,timelyAdvance]

abbrev julyRate (rise additional : Nat) (meetsBudget consistent : Bool) :=
  if meetsBudget || consistent then rise else rise+additional

--@ 32936 20900 | 老残补助加联邦额七月调整若触及一月预算门或经类别调整相符，只留指数涨幅；盲项同率转引因而对额外百分比不敏感 | 已有拨款且涨幅非负，额外比例已推荐并拨，比较百分率传递，不断言老残合并基数等于盲项州额或当年实调
theorem indexedBlindRate (rise extra : Nat) (meets consistent : Bool) :
    (julyRate rise extra meets consistent=julyRate rise 0 meets consistent ↔
      meets=true ∨ consistent=true ∨ extra=0) := by
  cases meets <;> cases consistent <;> simp [julyRate]

abbrev assistRule (necessary desirable : Bool) := necessary=true ∨ desirable=true
abbrev blindScope (sectionNo : Nat) := 129≤sectionNo ∧ sectionNo≤149
abbrev useFile (direct : Bool) := direct=true

--@ 20909 32943 32940 | 两条制规授权均含可取但非必要支，盲委限第129至149条，老残项目不得以可取性替换档案直接关联门 | 只问行政目的文字必要条件，不认定授权足以制具体规章或免其他隐私法
theorem ruleVsDisclosure (s : Nat) :
    (blindScope s ∧ assistRule false true ↔ 129≤s ∧ s≤149) ∧
    assistRule false true ∧ ¬useFile false ∧ ¬assistRule false false := by
  simp [blindScope,assistRule,useFile]

abbrev sspFuneral (resources cost balance payment : Nat) :=
  resources<cost ∧ cost≤3500 ∧ payment≤min 1100 balance
abbrev disasterReplacement (fire disaster beyond exhausted : Bool) :=
  (disaster=true ∨ (fire=true ∧ beyond=true)) ∧ exhausted=true
abbrev restE (licensed fixed institutional : Bool) := licensed=true ∧ fixed=true ∧ institutional=false
abbrev restHomeRelief (scheduled : Bool) (aid rate : Nat) := scheduled=true ∧ aid<rate

--@ 4672 5156 32941 | 老残州补受领人丧葬费总额与未清额分别限门，付款不超一千一百；自宅失火换物另先用尽其他资源 | 限适格殡葬机构、可用资源不足，死亡者已领，按州申请表再限欠额；两类均酌给，遗产可追偿，火灾非本人可控
theorem specialGrantCaps (amount : Nat) :
    (sspFuneral 2400 3500 1100 amount ↔ amount≤1100) ∧
    ¬sspFuneral 2400 3501 1101 1000 ∧ ¬sspFuneral 3000 3500 500 501 ∧
    ¬disasterReplacement true false true false ∧ disasterReplacement true false true true := by
  simp [sspFuneral,disasterReplacement]

--@ 32942 4661 | 合格养老院特殊拨款只及通常帮助不足既定费率；州居住E类认定本身不说明不足 | 收取固定费的持证机构，排除Title XIX设施，另核法定费率，等额无不足，可付本人或机构，保留旧章费率转引
theorem restHomeGap (aid rate : Nat) :
    restE true true false ∧ ¬restE true true true ∧
    (restHomeRelief true aid rate ↔ 0<rate-aid) ∧ ¬restHomeRelief false 0 rate ∧
    ¬restHomeRelief true rate rate := by
  simp [restE,restHomeRelief]
  omega

abbrev blindHealth (ssi stateEligible financialOnly healthMeans : Bool) :=
  ssi=true ∨ stateEligible=true ∨ (financialOnly=true ∧ healthMeans=true)
abbrev institutionalVoucher (signed institution inspection : Bool) :=
  signed=true ∨ (institution=true ∧ inspection=true)
abbrev generalBill (months : Nat) (signed : Bool) := months≤6 ∧ signed=true

--@ 20904 20906 19472 | 盲医援现金双门外仅因收入资源不合者仍有医疗财力支；适格机构书面开放查账可替代凭证签字，普通DTA账单另有六个月门 | 两项目分别核，盲医援限定居民；普通账单自服务月末，排旧117章24A特则，查账限全体合理时间，非认定同一供应商受冲突要求
theorem blindMedicalVoucher (means : Bool) :
    (blindHealth false false true means ↔ means=true) ∧
    ¬blindHealth false false false true ∧ institutionalVoucher false true true ∧
    ¬institutionalVoucher false false true ∧ ¬generalBill 6 false ∧
    generalBill 6 true ∧ ¬generalBill 7 true := by
  simp [blindHealth,institutionalVoucher,generalBill]

abbrev blindFalse (knowing falseFact purpose fraudulentReceipt : Bool) :=
  (knowing=true ∧ falseFact=true ∧ purpose=true) ∨ fraudulentReceipt=true
abbrev aidFalse (knowing falseFact purpose duty materialHidden : Bool) :=
  knowing=true ∧ (falseFact=true ∨ (duty=true ∧ materialHidden=true)) ∧ purpose=true
abbrev barredVendor (paid established clericalOnly : Bool) (start now : Nat) :=
  paid=true ∧ established=true ∧ clericalOnly=false ∧ start≤now ∧ now<start+3
abbrev returnDue (unentitled demand : Bool) := unentitled=true ∧ demand=true

--@ 20905 19471 20907 19473 | 明知为请款有披露义务却隐瞒重大事实可进DTA不披露支，盲项另列诈领；两项目供应商三年排除分别从违规、定罪起 | 分案对照，仅比无虚假陈述且未诈领的明知遗漏，与另有已认定违规且已取款案，排除纯笔误，整年取周年间内部点，定罪较违规迟一年
theorem separateVendorWindows (yr : Nat) (duty : Bool) :
    (aidFalse true false true duty true ↔ duty=true) ∧
    ¬blindFalse true false true false ∧ blindFalse false false false true ∧
    (barredVendor true true false 0 yr ∧ barredVendor true true false 1 yr ↔ yr=1 ∨ yr=2) ∧
    ¬barredVendor true true true 0 yr := by
  simp [aidFalse,blindFalse,barredVendor]
  omega

--@ 20908 19474 20907 19473 | 两项目纯文书行政错误抗辩经专员认可可排三年禁入，但无权得款者受催仍须向州库归还 | 限既已收款、抗辩获认、两条款各自所辖案，另无其他追缴争议；不从禁入排除推免债
theorem demandSurvives (demand : Bool) (time : Nat) :
    (returnDue true demand ∧ ¬barredVendor true true true 0 time ↔ demand=true) ∧
    ¬returnDue false true ∧ ¬barredVendor false true false 0 time := by
  simp [returnDue,barredVendor]

abbrev rateRecovery (fraud : Bool) (grantTens : Nat) :=
  if fraud then max 20 (2*grantTens) else max 10 grantTens
abbrev activeCase (recoupment : Bool) (after : Nat) := recoupment=true ∨ 0<after
abbrev pendingExcess (upheld paid : Bool) (excess : Nat) :=
  if upheld && paid then excess else 0

--@ 4673 4674 5168 5171 5172 | 听证维持部分只追确定多付额；SSP过付追缴后归零仍在案，非故意按十元或一成取高，故意按二十元或二成 | 过付额由决定给定，标准额按十美元份，无同意加收且债及给付足够，部分维持未归因故意时不代定档，零给付另测在案状态
theorem recoveryNotClosure (grant wrong : Nat) :
    pendingExcess true true wrong=wrong ∧ pendingExcess false true wrong=0 ∧
    (rateRecovery false grant=10 ↔ grant≤10) ∧ (rateRecovery true grant=20 ↔ grant≤10) ∧
    activeCase true 0 ∧ ¬activeCase false 0 := by
  simp [pendingExcess,rateRecovery,activeCase]
  omega


abbrev auxCovered (tafdc eaedc excluded : Bool) :=
  (tafdc=true ∨ eaedc=true) ∧ excluded=false
abbrev baseResponse (answer refer : Bool) := answer=true ∨ refer=true
abbrev complaintChannel (written dissatisfied remains escalate : Bool) :=
  (dissatisfied && written,dissatisfied && !written && remains && escalate)
abbrev complaintRights (appeal review : Bool) := appeal=true ∧ review=true

--@ 5161 5162 5163 5164 5165 | 现金两项目适用，表达不满后书面要审查回信，口头解释仍不服且要上提才有主管三方讨论，两路均告听证与无听证复核 | 5162仅取尾部706.000范围，限适格申请人或客户，不用错切目录标题；转管理不代替分路要求
theorem complaintChannels (insists escalate : Bool) :
    auxCovered true false false ∧ auxCovered false true false ∧
    baseResponse false true ∧ complaintChannel true true insists escalate=(true,false) ∧
    (complaintChannel false true insists escalate=(false,true) ↔ insists=true ∧ escalate=true) ∧
    complaintChannel false false true true=(false,false) ∧ ¬complaintRights true false := by
  simp [auxCovered,baseResponse,complaintChannel,complaintRights]

abbrev overEBT (accessed : Bool) (paid due : Nat) := accessed=true ∧ paid>due
abbrev canOffset (over under promptBoth : Bool) :=
  over=true ∧ under=true ∧ promptBoth=true
abbrev makeWholeExempt (month : Nat) := month≤1

--@ 5166 5167 | 未动用电子现金不作多发，另一月少发即使存在也不能据此抵销；两项能及时查明方可抵，补正款支付和次月不计收入或资产 | 本笔整笔未动用，少发来自另一月，排除部分动用争议，月0为支付月，后续仅排本条豁免
theorem untouchedTransfer (paid due : Nat) (prompt : Bool) :
    (overEBT true paid due ∧ ¬overEBT false paid due ↔ due<paid) ∧
    ¬canOffset false true true ∧ (canOffset true true prompt ↔ prompt=true) ∧
    makeWholeExempt 1 ∧ ¬makeWholeExempt 2 := by
  simp [overEBT,canOffset,makeWholeExempt]

abbrev investigation (possible medical : Bool) := (possible,medical,false)
abbrev ordinaryRestart (declined complete : Bool) :=
  declined=true ∨ complete=true
abbrev investigativeAmount (agreed : Bool) (arranged regular : Nat) :=
  if agreed then arranged else regular

--@ 5168 5169 5170 5171 5173 | 多发有合理欺诈可能须转BSI，普通经办不得自行查，另有医疗商疑似滥用报MassHealth；普通追缴待获知拒查或查毕，BSI约定额优先 | 仅通常支，排除行政失格例外，未给无回复视为完成，金额限审查后约定扣减；第三位为普通经办能否查客户欺诈
theorem referralNotRecovery (done medical : Bool) (n base : Nat) :
    investigation true medical=(true,medical,false) ∧
    (ordinaryRestart false done ↔ done=true) ∧ ordinaryRestart true false ∧
    (investigativeAmount true n base=investigativeAmount false n base ↔ n=base) := by
  simp [investigation,ordinaryRestart,investigativeAmount]

abbrev recoverClosed (amount : Nat) (fraud again : Bool) :=
  amount≥125 ∨ fraud=true ∨ again=true
abbrev arrearsMethod (former employed recoup wage : Bool) :=
  if former && employed then wage=true else recoup=true ∨ wage=true
abbrev agreementAssignment (included disclosed : Bool) := included=true ∧ disclosed=true

--@ 5171 5174 5175 5176 19458 | 结案后小额与再领时追缴不同，BSI已认欺诈消除差异；受雇前户逾欠须工资转付，协议含让与及须告知调阅工资信息 | 部门阈值不高于125，正债，当前户逾约按扣给付或工资，未将让与入约当立刻执行；转付限法定可扣范围
theorem closedDebtGate (amount : Nat) (fraud : Bool) :
    (recoverClosed amount fraud true ∧ ¬recoverClosed amount fraud false ↔
      amount<125 ∧ fraud=false) ∧
    ¬arrearsMethod true true true false ∧ arrearsMethod false true true false ∧
    ¬agreementAssignment true false ∧ ¬agreementAssignment false true := by
  simp [recoverClosed,arrearsMethod,agreementAssignment]

abbrev suspendedActive (sixtyDebt monthly requested : Bool) (days : Nat) :=
  sixtyDebt=true ∨ (monthly=true ∧ 30≤days) ∨ requested=true
abbrev suspensionAgain (wrongPerson everDue : Bool) :=
  wrongPerson=true ∨ everDue=false
abbrev employerTiming (sinceNotice sentAfterPay fee : Nat) :=
  3<sinceNotice ∧ sentAfterPay≤3 ∧ fee≤1

--@ 19458 | 初已书面暂停的工资让与，月欠三十日或累计六十日额可恢复；后来补齐不能单独支持再停，雇主收通知后三日内的发薪不启动 | 已确定债务，按月、无自请提前，everDue包括通知时及以后，排另核欠款计算错误，工资支付为首个达标期
theorem thirtyOrSixty (days : Nat) :
    (suspendedActive false true false days ↔ 30≤days) ∧
    suspendedActive true false false 0 ∧ suspendedActive false false true 0 ∧
    ¬suspensionAgain false true ∧ suspensionAgain true true ∧
    ¬employerTiming 3 3 1 ∧ employerTiming 4 3 1 ∧ ¬employerTiming 4 4 1 := by
  simp [suspendedActive,suspensionAgain,employerTiming]

abbrev counselCollection (clerk : Bool) (fee : Nat) := clerk=true ∧ 0<fee
abbrev cashDeduct (grant demand : Nat) := grant-demand
abbrev regularAmount (standardTens : Nat) (higher : Bool) (agreed : Nat) :=
  if higher then max standardTens agreed else standardTens

--@ 5177 5175 | 法院书记官通知欠律师费转引扣款方法，不能只凭方法转引套用多发每月标准一成 | 固定现金足额，以扣欠费全额对照假设一成算法，未裁实际分月；多发排除判令、约定、听证定额
theorem methodNotAmount (grant fee standard : Nat) (h : fee≤grant) (g : standard≤grant) :
    (counselCollection true fee ↔ 0<fee) ∧ ¬counselCollection false fee ∧
    (cashDeduct grant fee=cashDeduct grant (regularAmount standard false 0) ↔ fee=standard) := by
  simp [counselCollection,cashDeduct,regularAmount]
  omega

abbrev cashIntent (purpose deliberate misled withheld : Bool) :=
  purpose=true ∧ deliberate=true ∧ (misled=true ∨ withheld=true)
abbrev administrativeStart (reason courtDetermined : Bool) :=
  reason=true ∧ courtDetermined=false
abbrev penaltyAdvice (atApplication current : Bool) := atApplication=true ∧ current=true
abbrev postponeCash (lead duration previous : Nat) :=
  lead≥10 ∧ duration≤30 ∧ previous=0

--@ 5178 5180 5181 5182 | 为保资格故意隐瞒可入故意违规，已有理由而非法院已判时可立行政程序；申请及在领书面警示不替代提前改期说明 | 排放弃、无其他故意行为，已成为在领者，测预告须载明的一次改期界限，不把启动理由当证明
theorem suspicionNotVerdict (lead : Nat) (court : Bool) :
    cashIntent true true false true ∧ ¬cashIntent true false true true ∧
    (administrativeStart true court ↔ court=false) ∧ ¬penaltyAdvice true false ∧
    (postponeCash lead 30 0 ↔ 10≤lead) ∧ ¬postponeCash 11 30 1 ∧
    ¬postponeCash 11 31 0 := by
  simp [cashIntent,administrativeStart,penaltyAdvice,postponeCash]

abbrev hearingNotice (adh : Bool) (lead : Nat) := if adh then 30≤lead else 10≤lead
abbrev combinedClaim (facts prior warning : Bool) :=
  facts=true ∧ prior=true ∧ warning=true
abbrev decisionOK (lead length : Nat) := lead+length≤90
abbrev benefitAppeal (combined waiver consent : Bool) :=
  combined=false ∧ waiver=false ∧ consent=false

--@ 4693 5182 5183 5184 5187 | 关联追款合并后用三十日预告和九十日决定，普通预告通过而合并未过恰十至二十九日；合并影响再听金额及调整额告知 | 两事件均同日寄出与收件，未求加速，无延期；一般与特别门分别测，事实关联且已告金额后果，新额仅测权利告知例外
theorem noticeGap (lead delay : Nat) :
    (hearingNotice false lead ∧ ¬hearingNotice true lead ↔ 10≤lead ∧ lead≤29) ∧
    (decisionOK 30 delay ↔ delay≤60) ∧ ¬combinedClaim true true false ∧
    ¬benefitAppeal true false false ∧ benefitAppeal false false false := by
  simp [hearingNotice,decisionOK,combinedClaim,benefitAppeal]
  omega

abbrev ordinaryAbsence (lag day : Nat) := day≤lag+10
abbrev specialAbsence (day : Nat) := day≤10
abbrev selectAbsence (adh : Bool) (lag day : Nat) :=
  if adh then specialAbsence day else ordinaryAbsence lag day
abbrev findingStands (preponderance directorGoodCause : Bool) :=
  preponderance=true ∧ directorGoodCause=false

--@ 4695 5182 5184 5185 | 普通申诉缺席通知与现金失格原排期的十日门相差恰在第十一日至通知后十日；按明示特别优先，后一程序不随通知滞后变 | 固定无故缺席先开失格听证，原排期日零，普通书面通知滞后lag，均无顺延；仅测按时提出理由，优势证据认定后主任认可则撤销重开
theorem specialClock (lag day : Nat) :
    (selectAbsence false lag day ∧ ¬selectAbsence true lag day ↔
      11≤day ∧ day≤lag+10) ∧
    (selectAbsence true lag day ↔ selectAbsence true 0 day) ∧
    selectAbsence false 3 12 ∧ ¬selectAbsence true 3 12 ∧
    ¬findingStands true true ∧ ¬findingStands false false := by
  simp [selectAbsence,ordinaryAbsence,specialAbsence,findingStands]
  omega

abbrev cashWaiver (returned accused same grantee : Bool) :=
  returned=true ∧ accused=true ∧ (same=true ∨ grantee=true)
abbrev cashPenalty (previous : Nat) : Option Nat :=
  if previous=0 then some 6 else if previous=1 then some 12 else none
abbrev carriedPenalty (tanF ipv : Bool) (prior : Nat) :=
  if tanF && ipv then cashPenalty prior else some 0

--@ 5179 5186 5188 | 及时签回不以认罪为要，非受款人须补签，每次放弃加一认定；州外TANF故意违规沿用本州六、十二月或永久档 | 普通现金项目，prior给定已依法确认的前次，不加外州重复计数，未判跨州累计，0为本支无罚none为永久
theorem priorWaiver (prior : Nat) (same signed : Bool) :
    (cashWaiver true true same signed ↔ same=true ∨ signed=true) ∧
    ¬cashWaiver false true true true ∧
    (carriedPenalty true true prior=none ↔ 2≤prior) ∧
    cashPenalty 0=some 6 ∧ cashPenalty 1=some 12 ∧
    carriedPenalty true false prior=some 0 := by
  simp [cashWaiver,carriedPenalty,cashPenalty]
  grind

abbrev felonyPair (date amount : Nat) :=
  (decide (1000≤amount ∧ 19951111≤date),decide (1000≤amount ∧ 19960501≤date))
abbrev multistateTen (date : Nat) (falseResidence sameTime : Bool) :=
  19960926≤date ∧ falseResidence=true ∧ sameTime=true

--@ 5179 | 重罪诈骗满千元时两项目终身门仅在1995年11月11日至1996年4月30日不同；跨州虚报居所十年另自定罪起 | 按有效公历日期整序，前两位是TAFDC、EAEDC，固定已定罪受领者，非两亲特别情形，另案为意图同时多州领款
theorem staggeredBars (date amount : Nat) :
    (felonyPair date amount=(true,false) ↔ 1000≤amount ∧ 19951111≤date ∧ date<19960501) ∧
    multistateTen 19960926 true true ∧ ¬multistateTen 19960925 true true ∧
    ¬multistateTen 19960926 true false := by
  simp [felonyPair,multistateTen]
  omega

abbrev courtPath (civil criminal : Bool) := civil=true ∨ criminal=true
abbrev excludeCash (found otherwiseOrdered : Bool) := found=true ∧ otherwiseOrdered=false
abbrev beforeIfPossible (possible priorWritten : Bool) := possible=true → priorWritten=true
abbrev reversedCash (eligible : Bool) (lost : Nat) := (eligible,lost)

--@ 5189 5190 5191 5192 | 可移送民刑程序不等于失格，法院另命可排常规失格，可能时先书面告；撤销后有资格才复籍，但须补所失 | 现参保无递延案，启动为命令后首个可行月，另案为合格法院推翻，无其他损失原因
theorem reverseDisqualification (eligible : Bool) (lost : Nat) :
    courtPath false true ∧ courtPath true false ∧ ¬excludeCash false false ∧
    ¬excludeCash true true ∧ ¬beforeIfPossible true false ∧
    (reversedCash eligible lost=(false,0) ↔ eligible=false ∧ lost=0) := by
  simp [courtPath,excludeCash,beforeIfPossible,reversedCash]


abbrev ordinaryGrant (tafdc : Bool) (n : Nat) :=
  (decide (0<n),if (if tafdc then 10 else 2)≤n then n else 0)
abbrev recoupedCash (residue : Nat) := if residue=0 then 0 else max 2 residue

--@ 5193 5171 | 普通TAFDC十元与EAEDC两元门在二至九元产生有领身份相同而月款不同，TAFDC追缴后另有小额支付文字 | 整美元，追缴仅测正余额二至九，归零仅测试在案，未推不足二元如何扣补；与SSP一元底线分开
theorem paymentWithoutExit (n : Nat) :
    (ordinaryGrant true n≠ordinaryGrant false n ↔ 2≤n ∧ n<10) ∧
    ordinaryGrant true 2=(true,0) ∧ ordinaryGrant false 2=(true,2) ∧
    recoupedCash 2=2 ∧ activeCase true 0 := by
  simp [ordinaryGrant,recoupedCash,activeCase]
  split <;> split <;> omega

abbrev forwardChecks (named inMA : Bool) := named=true ∧ inMA=true
abbrev transportWaiver (inaccessible homeFar bankFar disabledBarrier : Bool) :=
  inaccessible=true ∧ (homeFar=true ∨ bankFar=true ∨ disabledBarrier=true)
abbrev defaultDeposit (active abuse waived : Bool) :=
  active=true ∧ abuse=false ∧ waived=false
abbrev vendorNeeded (failure mismanage asks authorized : Bool) :=
  failure=true ∨ mismanage=true ∨ asks=true ∨ authorized=true

--@ 19452 5194 5201 5202 | 指示支票转入本人州内账户的选择权与活跃账户直存规则分立；受暴共同持有人例外独立于交通豁免，无例外不履行转代付 | TAFDC有其他受养人且保有部分给付，实际代付限可行且主管核准；距离按逾一英里，交通门为可酌免，不解决所有上位冲突
theorem depositSanction (abuse grantWaiver : Bool) :
    forwardChecks true true ∧ ¬forwardChecks false true ∧
    transportWaiver true false true false ∧ ¬transportWaiver false true true true ∧
    (¬defaultDeposit true abuse grantWaiver ↔ abuse=true ∨ grantWaiver=true) ∧
    vendorNeeded true false false false ∧ ¬vendorNeeded false false false false := by
  cases abuse <;> cases grantWaiver <;> decide

abbrev unaccessed (incarcerated error : Bool) (hours : Nat) :=
  incarcerated=true ∨ (error=true ∧ hours≤48)
abbrev restorationPeriod (days months : Nat) := 90≤days ∧ months≤6
abbrev highBalance (amount : Nat) (completed : Bool) :=
  (decide (amount>4000),if !completed && decide (5000≤amount) then amount-5000 else 0)

--@ 5166 5195 | 未动用现金排多发定义仍可进特定追回，误发四十八小时与羁押支不同；未完成复核时四千至五千的通知与实扣不同 | 全额未动用、羁押已核并致不合格，错误限部门或银行；90日未动后恢复仅测期限，余额统一作规章口径，另须三十日联系
theorem inactiveCash (hours amount : Nat) :
    ¬overEBT false amount 0 ∧ (unaccessed true false hours ∧ ¬unaccessed false true hours ↔ 48<hours) ∧
    restorationPeriod 90 6 ∧ ¬restorationPeriod 89 1 ∧ ¬restorationPeriod 90 7 ∧
    (highBalance amount false=(true,0) ↔ 4000<amount ∧ amount≤5000) ∧
    highBalance 5001 false=(true,1) ∧ highBalance 5001 true=(true,0) := by
  simp [overEBT,unaccessed,restorationPeriod,highBalance]
  omega

abbrev checkID (photo : Bool) (count : Nat) (matched : Bool) :=
  matched=true ∧ (if photo then 2 else 3)≤count
abbrev replacementRequest (returned signed : Bool) (days : Nat) :=
  returned=true ∨ (4≤days ∧ signed=true)
abbrev replacementOrder (cashed denial stopRequested : Bool) :=
  if cashed then denial=true else stopRequested=true

--@ 5196 5197 5199 | 兑现无照片须三证；未退回遗失支票四日含票日且签表方可求补，已兑现另须否认背书签表，未兑先请求止付 | 兑现仅证件数和收款人核对，签名登记等另须满足；没有本人或指定人兑现证据，遗失非疑失窃，前后两张表不同
theorem checkForms (n : Nat) :
    (checkID true n true ∧ ¬checkID false n true ↔ n=2) ∧
    ¬checkID false 3 false ∧ ¬replacementRequest false false 4 ∧
    replacementRequest true false 2 ∧ replacementRequest false true 4 ∧
    ¬replacementOrder true false true ∧ replacementOrder false false true := by
  simp [checkID,replacementRequest,replacementOrder]
  omega

abbrev ordinaryReplace (negotiated lost returned corrected : Bool) (days : Nat) :=
  negotiated=false ∧ ((lost=true ∧ 4≤days) ∨ (returned=true ∧ corrected=true))
abbrev shelterPending (replaced : Bool) (face invoice : Nat) :=
  if replaced then (face-invoice,0) else (0,invoice)

--@ 5197 5198 5200 | 退回即能申请不等于必须补，未纠正投递障碍挡住退回支；等待救急食宿票据在补发时冲抵，不补则转多发 | 退回非遗失，未满三十日，无本人或代理兑现证据，救急另案已确实需要且票据不超过票面
theorem returnedCheck (face invoice : Nat) (h : invoice≤face) :
    replacementRequest true false 1 ∧ ¬ordinaryReplace false false true false 1 ∧
    ordinaryReplace false false true true 1 ∧ ¬ordinaryReplace true true false true 5 ∧
    (shelterPending true face invoice).1+invoice=face ∧
    (shelterPending false face invoice).2=invoice := by
  simp [replacementRequest,ordinaryReplace,shelterPending]
  omega

abbrev managerRent (subsidized written code : Bool) :=
  subsidized=true ∧ written=true ∧ code=true
abbrev landlordRent (months : Nat) (written inspected code : Bool) :=
  2≤months ∧ written=true ∧ inspected=true ∧ code=true
abbrev residentRent (written code : Bool) := written=true ∧ code=true
abbrev rentAmount (rent grant : Nat) (certified : Bool) :=
  rent≤grant ∧ certified=true

--@ 19450 19451 5206 5207 | 补贴住房管理方和领取人书请两路不借房东连续两月欠租门，均需书面合规；房东另须检查，代付须足合同额并不超给付 | 各算孤立授权，未推必须行使。主管、主管机构证明与其他条件已齐，非波士顿，未判不合格房屋申诉
theorem threeRentRoutes (months rent grant : Nat) :
    (managerRent true true true ∧ residentRent true true ∧
      ¬landlordRent months true true true ↔ months<2) ∧
    ¬landlordRent 2 true false true ∧ ¬managerRent true true false ∧
    (rentAmount rent grant true ↔ rent≤grant) ∧ ¬rentAmount rent grant false := by
  simp [managerRent,residentRent,landlordRent,rentAmount]

abbrev adversePresumption (unpaid emergency dispute : Bool) :=
  unpaid=true ∧ emergency=false ∧ dispute=false
abbrev mismanagement (months : Nat) (threat : Bool) := 1≤months ∧ threat=true
abbrev vendorRequestNotices (receipt disposition : Bool) :=
  receipt=true ∧ disposition=true

--@ 5201 5203 5208 19451 | 一月危及安全的失管认定与房东书请两月门不同，正当争议或紧急情形排仅凭欠费推定；收到商请与处理结果均须书告 | 固定按月欠租的同一持续期，无其他推定事实，危害与期间须独立证明，不以一个月欠租推直接向房东付款或排其他救济
theorem oneMonthNotTwo (months : Nat) (dispute : Bool) :
    (mismanagement months true ∧ ¬landlordRent months true true true ↔ months=1) ∧
    (adversePresumption true false dispute ↔ dispute=false) ∧
    ¬adversePresumption true true false ∧ vendorNeeded false true false false ∧
    ¬vendorRequestNotices true false ∧ ¬vendorRequestNotices false true := by
  simp [mismanagement,landlordRent,adversePresumption,vendorNeeded,vendorRequestNotices]
  omega

abbrev voluntaryVendor (written filed endWritten : Bool) :=
  written=true ∧ filed=true ∧ endWritten=false
abbrev advanceBalance (advance : Bool) (grant amount : Nat) :=
  if advance then grant-amount else grant
abbrev housingPlan (rent annualCost grant : Nat) :=
  12*rent+annualCost≤12*grant

--@ 5193 5204 5205 5206 | 自愿代付书请入档延续至书面终止，租金合同额加能源年费月均受总额限；预支扣同笔补助，另给额不据此扣 | 年额可整除十二、已获供应商安排，无强制事由，非FEP，未承诺部分租付可代替合同额
theorem utilitiesWithinGrant (rent monthly grant payment : Nat) (h : payment≤grant) :
    voluntaryVendor true true false ∧ ¬voluntaryVendor true true true ∧
    (housingPlan rent (12*monthly) grant ↔ rent+monthly≤grant) ∧
    (advanceBalance true grant payment=advanceBalance false grant payment ↔ payment=0) := by
  simp [voluntaryVendor,housingPlan,advanceBalance]
  omega

abbrev advanceRequired (violation ends low finalRent fep waived : Bool) :=
  ¬(violation=true ∨ ends=true ∨ low=true ∨ finalRent=true ∨ fep=true ∨ waived=true)
abbrev writtenEnd (prior monthEarly byDate : Bool) :=
  byDate=true ∧ (prior=true → monthEarly=true)
abbrev qcMinimum (selected interview proof : Bool) :=
  selected=true → interview=true ∧ proof=true

--@ 5209 5210 | 按规章已核安全违规、停助、款少、末租已付、FEP或豁免均可去掉提前一个月门，不能去掉最迟终止日书告 | 前四项各按条文核实，末租限租约，另有客户状态及听证通知，非商户可得无条件延付权
theorem sameDayNotice (fep waived : Bool) :
    (advanceRequired false false false false fep waived ↔ fep=false ∧ waived=false) ∧
    ¬advanceRequired true false false false false false ∧ writtenEnd false false true ∧
    ¬writtenEnd true false true ∧ ¬writtenEnd false false false := by
  cases fep <;> cases waived <;> decide

--@ 5212 | 资格与金额质量抽查一旦选中，给核验材料仍不能替代亲自访谈，反向亦然 | 限TAFDC与EAEDC受款人，未列所有合作事项，不把未抽中视为免其他项目核验
theorem qcNotDocumentsAlone (interview proof : Bool) :
    (qcMinimum true interview proof ↔ interview=true ∧ proof=true) ∧
    qcMinimum false interview proof ∧ ¬qcMinimum true false true := by simp [qcMinimum]


abbrev bothCash (tafdc eaedc : Bool) := tafdc=true ∨ eaedc=true
abbrev financed (appropriated means categorical : Bool) :=
  appropriated=true ∧ means=true ∧ categorical=true
abbrev initialAdvice (summaryOral summaryWritten infoOral infoWritten : Bool) :=
  (summaryOral=true ∨ summaryWritten=true) ∧ infoOral=true ∧ infoWritten=true

--@ 4982 4985 5029 | 州内两类现金项目资金条件与财务、非财务门须分开；一门不足不能据全州可用性越过 | 人在州内，不按辖区改变门槛，限定两项目各自测试而非兼领，无资格裁决或年度预算估计
theorem appropriationAndMerits (means category : Bool) :
    bothCash true false ∧ bothCash false true ∧
    (financed true means category ↔ means=true ∧ category=true) ∧
    ¬financed false true true := by simp [bothCash,financed]

abbrev inquiryToFile (signed dated : Bool) := signed=true ∧ dated=true
abbrev openCase (filed disposed : Bool) := filed=true ∧ disposed=false
abbrev registrationBlock (required registered : Bool) := required=true ∧ registered=false
abbrev denialStep (notice heard : Bool) := notice=true ∧ heard=true

--@ 5011 5012 5013 5022 | TAFDC摘要可口或书，询问权利条件须口且书；应登记而未登记可申请但不得批准，拒绝还须通知与合理陈述机会 | 限c.6法定义务独立已认定且未履行的新福利申请，尚未终结；heard为机会，不要求已经陈述
theorem fileNotApprove (written : Bool) :
    (initialAdvice true false true written ↔ written=true) ∧
    ¬inquiryToFile true false ∧ inquiryToFile true true ∧ openCase true false ∧
    registrationBlock true false ∧ ¬denialStep true false ∧ ¬registrationBlock true true := by
  simp [initialAdvice,inquiryToFile,openCase,registrationBlock,denialStep]

abbrev intakeDue (hours interviewDays : Nat) (log ask steps : Bool) :=
  hours≤24 ∧ interviewDays≤7 ∧ log=true ∧ ask=true ∧ steps=true
abbrev completedIntake (recorded signed identified : Bool) :=
  recorded=true ∧ signed=true ∧ identified=true
abbrev missedCash (misses : Nat) := if misses=1 then 1 else if misses≥2 then 2 else 0
abbrev initialInterview (needed present : Bool) := needed=true → present=true

--@ 5013 5014 5015 | 不能及时做完须二十四小时完成登记急需询问等、七日内排追加访谈，首次缺席重排，第二次拒；完成访谈表还须签名核身 | 二十四小时已排周末节假日，七日为历日，限定要面谈且无另有理由的支，未推一概线下
theorem secondAppointment (hours : Nat) :
    (intakeDue hours 7 true true true ↔ hours≤24) ∧ ¬intakeDue 24 8 true true true ∧
    initialInterview false false ∧ ¬initialInterview true false ∧
    ¬completedIntake true false true ∧ missedCash 1=1 ∧ missedCash 2=2 := by
  simp [intakeDue,initialInterview,completedIntake,missedCash]

abbrev transferOffice (before favorable : Bool) (delay : Nat) :=
  before=true ∧ favorable=true → delay≤10
abbrev recordDecision (supported immediate explanation calculation income : Bool) :=
  supported=true ∧ immediate=true ∧ explanation=true ∧ (income=true → calculation=true)

--@ 5016 5017 5036 | 待决跨辖区搬迁仍归原办公室完成，获准十日内建立并转；拒因收入超限还须说明计算，所有决定须有卷内事实 | 非主动撤回，拒信理由法条及申诉说明同测，计算额外门只比拒绝，不推其他决定免说明
theorem pendingOfficeMove (delay : Nat) (income : Bool) :
    (transferOffice true true delay ↔ delay≤10) ∧ transferOffice true false delay ∧
    (recordDecision true true true false income ↔ income=false) ∧
    ¬recordDecision false true true true true := by simp [transferOffice,recordDecision]

abbrev needOptions (appears snap : Bool) := (appears && !snap,appears && snap)
abbrev verificationBarrier (immediate verified : Bool) :=
  immediate=false ∧ verified=false
abbrev cardTimely (working : Nat) := working≤1

--@ 5015 5008 5009 | 显见合格且缺食的急需例外可在未齐证时进入，按SNAP表象在食品券与加急电子给付间分流，临时医疗卡另按一个工作日 | 已请求且核需，食品两路仅测授权选择，未推实际到账时点和最终SNAP资格；表格跨列按702.125(F)正文
theorem immediateFood (snap : Bool) :
    ¬verificationBarrier true false ∧ verificationBarrier false false ∧
    (needOptions true snap=(true,false) ↔ snap=false) ∧
    (needOptions true snap=(false,true) ↔ snap=true) ∧
    needOptions false snap=(false,false) ∧ cardTimely 1 ∧ ¬cardTimely 2 := by
  cases snap <;> decide

abbrev phoneProof (today : Bool) (mail : Nat) := today=true ∧ mail≤3
abbrev maintenanceLimit (increase notified : Bool) (lag : Nat) :=
  (if increase then 19 else 14) +
    (if notified then lag-(if increase then 10 else 8) else 0)
abbrev contactWorker (business access : Bool) := business=true → access=true

--@ 19463 5007 5008 5009 5035 | 营业时间电话应能接经办，索证口告当日并三历日内补书；变址和增额分别十四与十九日，漏告不给机关延期 | TAFDC在领、需核验、非提前求给付，当日邮出且索证充分；lag自通知次日至收齐，均在三十日内，写入档案为终点
theorem differentDelays (lag : Nat) (h : lag≤30) :
    ¬contactWorker true false ∧ phoneProof true 3 ∧ ¬phoneProof true 4 ∧
    maintenanceLimit true false lag=19 ∧
    (maintenanceLimit true true lag=maintenanceLimit false true lag+3 ↔ 10≤lag) ∧
    maintenanceLimit false true lag≤36 := by
  simp [contactWorker,phoneProof,maintenanceLimit]
  omega

abbrev initialDecision (verified decided : Nat) :=
  if verified≤22 then decided≤30 else decided≤verified+8
abbrev extendCash (byDay : Nat) (written reason : Bool) :=
  byDay≤30 ∧ written=true ∧ reason=true
abbrev secondDecision (only : Bool) (sinceDenial afterComplete : Nat) :=
  only=true ∧ sinceDenial≤30 ∧ afterComplete≤8

--@ 5019 5021 | 初审二十二日交齐应三十日内决定，第二十三日进首八日延展可至三十一日；再十五日须书面及时有理且需批准 | 普通按时口书告知，获首延且完整资料日不晚第三十日，无缺席和拒领，决定为给付或寄拒信
theorem stepInDeadline (d : Nat) (lo : 22≤d) (hi : d≤30) :
    (initialDecision d 31 ↔ 23≤d) ∧ ¬initialDecision 22 31 ∧
    initialDecision 30 38 ∧ extendCash 30 true true ∧ ¬extendCash 30 false true ∧
    ¬extendCash 31 true true ∧ d+8≤38 := by
  simp [initialDecision,extendCash]
  omega

abbrev noNewApplication (only : Bool) (days : Nat) := only=true ∧ days≤30
abbrev revisedStart (termination meets : Nat) := max termination meets

--@ 5017 5019 5020 5021 | 仅因缺证拒绝，三十历日内补齐无须重申，八日再决定；合计三十八日不能代替逐段门 | 自拒信算，拒信须列缺件并告再决，原申请日起重审不等于自该日实付，未排除另行申诉
theorem cureTwoPeriods (elapsed delay : Nat) :
    (secondDecision true elapsed delay ↔ noNewApplication true elapsed ∧ delay≤8) ∧
    (secondDecision true elapsed delay → elapsed+delay≤38) ∧
    ¬secondDecision true 31 7 ∧ ¬secondDecision true 29 9 ∧ ¬noNewApplication false 5 := by
  simp [secondDecision,noNewApplication]
  omega

abbrev selectedInterview (department interview signed : Bool) :=
  department=true → interview=true ∧ signed=true
abbrev fullReview (interview signed : Bool) := interview=true ∧ signed=true
abbrev reviewVerify (prior change : Bool) := prior=false ∨ change=true

--@ 5023 5024 5025 5026 | 部门已定启动复核，访谈选定才要求与每案一律须完成签字两种读法，仅在未选且未访谈或缺签时有别 | 按702.220与.230(A)构造条件及无条件两读，非授权免访谈结论。核验项限已知会变收入与未核项目
theorem reviewModal (dept attended signature : Bool) :
    (selectedInterview dept attended signature ∧ ¬fullReview attended signature ↔
      dept=false ∧ (attended=false ∨ signature=false)) ∧
    reviewVerify true true ∧ reviewVerify false false := by
  cases dept <;> cases attended <;> cases signature <;> decide

abbrev restoredReview (missing changed : Bool) (day : Nat) :=
  missing=true ∧ changed=true ∧ day≤30
abbrev unavailable (third tookSteps noControl : Bool) :=
  (third=true ∧ tookSteps=true) ∨ noControl=true
abbrev alternatePeriod (respond finish : Nat) := respond≤20 ∧ finish≤30

--@ 5027 5030 | 在领索证二十日说明第三人依赖且尽力可加十日，终止后仅缺证须补期间变化项，合格追溯至终止与齐资格之晚 | 固定第二十日满给延展，无其他可接受原因，给足不利通知，未走申诉，changed表变化项已齐
theorem reviewCure (ended meets : Nat) :
    unavailable true true false ∧ ¬unavailable true false false ∧
    alternatePeriod 20 30 ∧ ¬alternatePeriod 21 29 ∧ ¬restoredReview true false 20 ∧
    restoredReview true true 30 ∧ (revisedStart ended meets=ended ↔ meets≤ended) := by
  simp [unavailable,alternatePeriod,restoredReview,revisedStart]
  omega

abbrev mustVerify (unknown frequent doubt : Bool) :=
  unknown=true ∨ frequent=true ∨ doubt=true
abbrev eachContact (regular informed consent : Bool) :=
  if regular then informed=true else consent=true
abbrev mustHelp (aware uncontrollable : Bool) :=
  aware=true ∧ uncontrollable=true

--@ 5028 5029 5032 5033 5034 | 已核稳定事实可沿用但出现矛盾须再核；常规法定调取告知不逐次同意，普通第三人逐次书面，无法自行取得的非可控事项另须协助 | 复核时已核身份与常变收入对照，排原件遗失及其他特则；regular限702.320来源目的，不解除一般保密
theorem contactConsent (doubt : Bool) :
    (mustVerify false false doubt ↔ doubt=true) ∧ mustVerify false true false ∧
    eachContact true true false ∧ ¬eachContact false true false ∧
    ¬eachContact true false true ∧ mustHelp true true ∧ ¬mustHelp false true := by
  simp [mustVerify,eachContact,mustHelp]

abbrev stateClinician (doctor nurseMidwife pregnancyOnly : Bool) :=
  doctor=true ∨ (nurseMidwife=true ∧ pregnancyOnly=true)
abbrev recordOnly (examMissed releaseMissing good : Bool) :=
  (examMissed=true ∨ releaseMissing=true) ∧ good=false
abbrev clarifyOrder (author another : Nat) := author<another

--@ 5010 5031 | EAEDC残障审查无正当事由缺检可依现有资料认定，资料模糊先询原报告人，合格助产士仅列妊娠限定诊断 | 医师资格已独立核，缺检不当然认定不合格，次序指两次联系时点，不作医疗判断
theorem doctorSequence (first later : Nat) :
    ¬stateClinician false true false ∧ stateClinician false true true ∧
    recordOnly true false false ∧ ¬recordOnly true true true ∧
    (clarifyOrder first later ↔ first<later) ∧ ¬clarifyOrder later later := by
  simp [stateClinician,recordOnly,clarifyOrder]

abbrev jobStatute (overEighteen identified excepted : Bool) :=
  overEighteen=true ∧ identified=true ∧ excepted=false
abbrev jobReg (atLeastEighteen skills workExcuse requested : Bool) :=
  atLeastEighteen=true ∧ skills=true ∧ workExcuse=false ∧ requested=false
abbrev placementRecord (identified placedBefore placedBy60 : Bool) :=
  (identified && !placedBefore,identified && !placedBy60)

--@ 19459 19460 32928 5015 | 转就业计划超过十八和至少十八的文字门差异限精确界点；临时给付前未就业与六十日未就业分别触发书面说明 | 合格技能且已识别、已完成评估，无旧203条号例外、治疗、教育或工作豁免；不推整岁全年差异，假设两计划都适用且就业适当全时
theorem jobPaths (older atLeast : Bool) (h : older=true → atLeast=true) :
    (jobReg atLeast true false false ∧ ¬jobStatute older true false ↔
      atLeast=true ∧ older=false) ∧
    ¬jobReg true true false true ∧ placementRecord true false true=(true,false) ∧
    placementRecord true false false=(true,true) ∧
    (jobStatute older true false → jobReg atLeast true false false) := by
  cases older <;> cases atLeast <;> simp_all [jobStatute,jobReg,placementRecord]

abbrev placeholder (third week33 single infant excluded : Bool) :=
  (!excluded && (third || infant),!excluded && ((week33 && single) || infant))
abbrev graceFailure (valid verified : Bool) := valid=false ∨ verified=false

--@ 19461 4989 | 三个月临时号两种文字条件，婴儿与共同例外可消除第三孕期与单领第三十三周之差，成人仅宽支命中有精确条件 | 固定字面周次及单领身份，infant为未满四月另一申请类别，例外已分别核而同值；仅临时号入口，不判福利可领或中止与终止等同
theorem provisionalNumber (third week single baby exc : Bool) :
    (placeholder third week single baby exc=(true,false) ↔
      exc=false ∧ baby=false ∧ third=true ∧ (week=false ∨ single=false)) ∧
    placeholder third week single true false=(true,true) ∧
    placeholder third week single baby true=(false,false) ∧
    graceFailure false false ∧ ¬graceFailure true true := by
  cases third <;> cases week <;> cases single <;> cases baby <;> cases exc <;> decide


abbrev sspExclude (receives : Bool) (income : Nat) := if receives then 0 else income
abbrev aidCombination (tafdc eaedc ssp : Bool) :=
  ¬((tafdc=true ∧ eaedc=true) ∨ ((tafdc=true ∨ eaedc=true) ∧ ssp=true))
abbrev ssiIncrement (deducting own : Bool) (need pay personal share : Nat) :=
  if deducting then (if own then need-personal else share) else pay

--@ 4655 4984 5041 | DTA管理不等可兼领，选SSI州补后本人不兼两现金、其收入对余户剔除；转申SSI时原现金补助计入额另分三路 | 本人已获双资格可选择TAFDC或SSI州补，三项按各自表增量，share为已等分户额，个人收入不超过增量，非等待SSDI结果
theorem electOneProgram (income pay need share : Nat) :
    ¬aidCombination true false true ∧ ¬aidCombination false true true ∧
    aidCombination true false false ∧ sspExclude true income=0 ∧
    ssiIncrement false false need pay income share=pay ∧
    (ssiIncrement true false need pay income share=ssiIncrement true true need pay income share ↔
      share=need-income) := by
  simp [aidCombination,sspExclude,ssiIncrement]

abbrev adviseVSB (tafdc maybeVsb : Bool) :=
  (tafdc && maybeVsb,!tafdc && maybeVsb)
abbrev interimCash (eaedc ucGranted : Bool) := ¬(eaedc=true ∧ ucGranted=true)
abbrev seekComp (absentParent good violent : Bool) :=
  violent=false ∧ (absentParent=false ∨ good=false)

--@ 5040 5042 32934 | 退伍军人非联邦援助潜在合格，TAFDC给选择，EAEDC先求申请；已获失业补助资格等待期另挡EAEDC，暴力受害人免专门求偿 | EAEDC续领还需书面不合格通知；末项限TAFDC，good已确认非合作正当理由，未替任何人作资格认定
theorem veteransChoice (maybeV : Bool) :
    (adviseVSB true maybeV≠adviseVSB false maybeV ↔ maybeV=true) ∧
    ¬interimCash true true ∧ interimCash false true ∧
    ¬seekComp false false true ∧ ¬seekComp true true false ∧ seekComp true false false := by
  cases maybeV <;> decide

abbrev thirdParty (expected assigned pending priorNotice : Bool) :=
  (expected=true → assigned=true) ∧ (pending=true → priorNotice=true)
abbrev payerLast (insurer department paid recovered : Nat) :=
  insurer<department ∧ recovered≤paid
abbrev cooperationMedical (helped good : Bool) := helped=true ∨ good=true

--@ 5043 5090 19477 | 伤病第三方赔付可预期要求转让，和解敲定前须书告；医疗追索非合作正当事由不直接免除这些条件，服务方先求保险且州已付后上限另算 | 固定两项目交叠且已提出理赔，区分受领人与提供方，付款额按同一服务，未决其他联邦代位限制
theorem insuranceTiming (paid recovered : Nat) :
    cooperationMedical false true ∧ ¬thirdParty true false true true ∧
    ¬thirdParty true true true false ∧ ¬payerLast 1 1 paid 0 ∧
    (payerLast 1 2 paid recovered ↔ recovered≤paid) := by
  simp [cooperationMedical,thirdParty,payerLast]

abbrev swornDetails (name ssn : Bool) (other : Nat) :=
  name=true ∧ (ssn=true ∨ 2≤other)
abbrev supportFloor (share quarter : Nat) := max share quarter
abbrev sanctionDomain (grantee teen : Bool) := (grantee || teen,grantee)
abbrev workCare (available commute interruption noFault : Bool) :=
  available=false ∨ commute=false ∨ (interruption=true ∧ noFault=true)

--@ 19443 5080 5081 | 每名可能非监护家长须姓名并有社安号或至少两项；拒转让时受领人与非受领少年父母受罚范围不同，非合作减额下限另算 | 单名、已宣誓无正当事由，其他为不同合格事项数，非合作门假设已另认，quarter为标准四分之一；双位为少年母子和户内其余人
theorem supportInformation (count share q : Nat) :
    (swornDetails true true count ∧ ¬swornDetails true false count ↔ count<2) ∧
    ¬swornDetails false true 6 ∧ sanctionDomain true false=(true,true) ∧
    sanctionDomain false true=(true,false) ∧
    (supportFloor share q=share ↔ q≤share) := by
  simp [swornDetails,sanctionDomain,supportFloor]
  omega

abbrev parentLeaves (parent father purpose : Bool) := (parent && purpose,father && purpose)
abbrev assistanceTheft (value : Nat) (direct knowledge retained : Bool) :=
  if direct || (knowledge && retained) then (if 100≤value then 25000 else 1000) else 0

--@ 5091 19475 | 以家庭取得援助为目的离家，父亲在两文本均命中，非父亲的另一家长不由父亲文字命中 | 限亲子身份已核，规章写parent、一般法写father，未用规章扩大刑事责任，不作合宪性结论
theorem abandonmentScope (father intent : Bool) :
    (parentLeaves true father intent=(true,false) ↔ father=false ∧ intent=true) ∧
    parentLeaves true true true=(true,true) ∧ parentLeaves false false true=(false,false) := by
  cases father <;> cases intent <;> decide

--@ 19480 | 盗取与明知为己留存两支同受百元罚金上限突变，未证知情的单纯留存不进该支 | 限部门给付财物，值为美元，0仅表示未触发，非实判或监禁期限
theorem retainedFunds (amount : Nat) :
    assistanceTheft amount true false false=assistanceTheft amount false true true ∧
    (assistanceTheft amount false true true=25000 ↔ 100≤amount) ∧
    assistanceTheft amount false false true=0 := by simp [assistanceTheft]

abbrev cashWork (days : Nat) (exempt foster good : Bool) :=
  60≤days ∧ exempt=false ∧ foster=false ∧ good=false
abbrev ssdRequest (medical applied requested appealed : Bool) :=
  medical=true ∧ applied=true ∧ (requested=true → appealed=true)

--@ 4998 5045 5049 5058 | 领满六十日工作要求受豁免和正当理由过滤；残障父母须按要求申请及申诉，托育缺通勤覆盖另可主张理由 | 单亲，非寄养特例，已核满足残障标准，要求申诉限确有拒绝。缺通勤覆盖只测可主张，good为已认可
theorem sixtyDayWork (days : Nat) (appeal : Bool) :
    (cashWork days false false false ↔ 60≤days) ∧ ¬cashWork 60 false true false ∧
    workCare true false false true ∧ ¬cashWork 60 false false true ∧
    (ssdRequest true true true appeal ↔ appeal=true) ∧ ssdRequest true true false false := by
  simp [cashWork,ssdRequest,workCare]

abbrev screenEDP (age : Nat) (created supportOnly : Bool) :=
  16≤age ∧ (created=true ∨ supportOnly=false)
abbrev waitAssessment (claim potential agrees : Bool) :=
  claim=true ∧ potential=true ∧ agrees=true
abbrev tempWaiver (duration : Nat) (reviewed : Bool) :=
  duration≤6 ∧ reviewed=true

--@ 5000 5046 | 新订计划或非仅支持性修订年满十六须给筛查机会；自称学习障碍非单独暂停处罚充分条件，家暴暂免另限六个月并到期复核 | 仅EDP事件，无同时资格复查；等评估限通知拟罚且筛查有迹并同意完成，家暴暂免已酌准非永久
theorem twoPauses (age : Nat) (agrees : Bool) :
    (screenEDP age false false ↔ 16≤age) ∧ ¬screenEDP 16 false true ∧
    (waitAssessment true true agrees ↔ agrees=true) ∧ ¬waitAssessment true false true ∧
    tempWaiver 6 true ∧ ¬tempWaiver 7 true ∧ ¬tempWaiver 6 false := by
  simp [screenEDP,waitAssessment,tempWaiver]

abbrev strikeScope (parent onlyChild : Bool) := parent=true ∨ onlyChild=true
abbrev scheduleProof (submitted afterAppointment : Nat) := submitted≤60 ∧ afterAppointment≤30
abbrev immunCause (belief medical consult refusal : Bool) :=
  belief=true ∨ medical=true ∨ (consult=true ∧ refusal=true)

--@ 5050 5051 | 罢工整户制裁依家长或唯一儿童身份；另案免疫不合规则及双亲，两段证明时限不可互借 | 罢工已认、非恢复期；免疫假定列举书面文件，consult为已咨询医生，refusal为所列风险理由书面拒绝，不作医疗建议
theorem sanctionUnits (onlyChild : Bool) :
    (strikeScope false onlyChild ↔ onlyChild=true) ∧ strikeScope true false ∧
    scheduleProof 60 30 ∧ ¬scheduleProof 59 31 ∧
    ¬immunCause false false false true ∧ immunCause false false true true := by
  simp [strikeScope,scheduleProof,immunCause]

abbrev independentTeen (age : Nat) (spouse dcf graduated : Bool) :=
  spouse=true ∨ (graduated=true ∧ ((age<18 ∧ dcf=true) ∨ age=18 ∨ age=19))
abbrev eadcAge (age : Nat) (waiting denied : Bool) :=
  65≤age ∧ (waiting=true ∨ denied=true)
abbrev rehabEvidence (active report letter : Bool) := active=true ∧ report=true ∧ letter=true

--@ 5057 | 少年父母高中毕业且不与配偶同住，未满十八的普通支仍须DCF确认，满十八或十九该支不再要求 | 固定所需技能目标，排除十七岁特别评估，DCF含毕业及无已知障碍，不主张自动批准
theorem independentLiving (n : Nat) (h : n<20) :
    (independentTeen n false false true ↔ 18≤n) ∧
    independentTeen 17 false true true ∧ independentTeen 17 true false false := by
  simp [independentTeen]
  omega

--@ 5044 5092 5093 | 六十五且待SSI或后获拒可走EAEDC老年支，参加MRC另有绕开医疗标准支，首申须双证 | 后者限积极参加，材料为基础报告和签字顾问说明，其他资格已独立满足；待审和获拒分别用表与拒信
theorem rehabilitationPath (age : Nat) (denied : Bool) :
    (eadcAge age false denied ↔ 65≤age ∧ denied=true) ∧ eadcAge 65 true false ∧
    ¬rehabEvidence true false true ∧ ¬rehabEvidence true true false ∧
    rehabEvidence true true true := by simp [eadcAge,rehabEvidence]

abbrev evidenceListed (findings elapsed expected corroborating : Nat) :=
  3≤findings ∧ 15<elapsed ∧ 30≤expected ∧ 2≤corroborating
abbrev ordinaryDuration (days : Nat) (significant : Bool) :=
  60≤days ∧ significant=true
abbrev unlisted (notListed documented aboveNominal : Bool) (expected : Nat) :=
  notListed=true ∧ documented=true ∧ aboveNominal=true ∧ 30≤expected

--@ 5059 5060 5061 | 一项列举证据三加二且超过十五日、预期至少三十日；未列举基础工作另有三十日门，都不替代六十日一般时长比较 | 仅703.192(A)(1)材料数量与两独立备选分支，已核项目与程度，未满65；不裁推定是否覆盖一般期限，不作诊断
theorem evidenceDuration (days : Nat) :
    (evidenceListed 3 16 days 2 ∧ ¬ordinaryDuration days true ↔ 30≤days ∧ days<60) ∧
    (unlisted true true true days ∧ ¬ordinaryDuration days true ↔ 30≤days ∧ days<60) ∧
    ¬evidenceListed 3 15 60 2 ∧ ¬evidenceListed 2 16 60 3 ∧
    ¬unlisted false true true 60 := by simp [evidenceListed,ordinaryDuration,unlisted]


abbrev weeklySNA (parentRule : Bool) (a b : Nat) :=
  (30≤a ∨ 30≤b) ∧ (parentRule=true → 55≤a+b)
abbrev slotSNA (l u h : Nat) := l≤h ∧ h≤u
abbrev snaProjection (parentRule : Bool) (l u h : Nat) :=
  slotSNA l u h ∧ ∃ b, slotSNA l u b ∧ weeklySNA parentRule h b
abbrev snaEntry (cyclical categorical active : Bool) :=
  cyclical=true ∧ categorical=true ∧ active=false
abbrev singleSNA (age hours : Nat) := if age<6 then 20≤hours else 30≤hours

--@ 5149 | SNA双亲与两照护亲属均有人满三十，双亲另须合计五十五。各人周工时同域上下限且上限至少三十，两边一维投影相同当且仅当两端之和至少五十五 | 只核工时。双方均身份合格、无残障，NPA首个周期已发、TANF分类且无在领TAFDC，其他资格与拨款固定；两种家庭非同案两裁
theorem snaProjectionExact (l u : Nat) (hl : l≤u) (hu : 30≤u) :
    ((∀ h, snaProjection true l u h ↔ snaProjection false l u h) ↔ 55≤l+u) ∧
    (∀ rule a b, weeklySNA rule a b ↔ weeklySNA rule b a) := by
  constructor
  · constructor
    · intro eq
      have q : snaProjection false l u l := by
        refine ⟨⟨(Nat.le_refl _), hl⟩, u, ⟨hl,(Nat.le_refl _)⟩, Or.inr hu, ?_⟩
        simp
      obtain ⟨_,b,⟨_,hb⟩,_,tot⟩ := (eq l).mpr q
      have := tot rfl
      omega
    · intro sum h
      constructor
      · rintro ⟨ok,b,inB,someHigh,_⟩
        exact ⟨ok,b,inB,someHigh,by simp⟩
      · rintro ⟨⟨lo,hi⟩,_⟩
        exact ⟨⟨lo,hi⟩,u,⟨hl,(Nat.le_refl _)⟩,Or.inr hu,fun _ => by omega⟩
  · intro rule a b
    simp only [weeklySNA, Nat.add_comm b a, or_comm]

--@ 5149 | 合计五十五门对整张合格工时对表无效果当且仅当共同下限至少二十五；下限二十上限三十五仍有联合差异 | 每人可独立取闭区间任一整数周工时，上限至少三十；比较两分支门函数，未证明实际岗位、行为变化或制度修订
theorem snaJointExact (l u : Nat) (hl : l≤u) (hu : 30≤u) :
    ((∀ a b, slotSNA l u a → slotSNA l u b →
      (weeklySNA true a b ↔ weeklySNA false a b)) ↔ 25≤l) ∧
    weeklySNA false 20 30 ∧ ¬weeklySNA true 20 30 ∧
    weeklySNA true 20 35 ∧ weeklySNA true 35 30 := by
  refine ⟨?_, by decide⟩
  constructor
  · intro same
    by_cases h : 25≤l
    · exact h
    have t := (same l 30 ⟨(Nat.le_refl _),hl⟩ ⟨by omega,hu⟩).mpr
      ⟨Or.inr (Nat.le_refl _),by simp⟩
    have := t.2 rfl
    omega
  · intro floor a b ha hb
    simp [weeklySNA]
    unfold slotSNA at ha hb
    omega

--@ 5149 | 单亲最幼子从五到六岁，周二十到二十九小时单独失去此工时门；双亲二十七加二十八说明总时足也可失格 | 仅该月SNA业务条件，首个周期、无在领TAFDC、分类另核，收入上限及拨款未判
theorem snaOtherGate (h : Nat) :
    (singleSNA 5 h ∧ ¬singleSNA 6 h ↔ 20≤h ∧ h<30) ∧
    ¬weeklySNA true 27 28 ∧ ¬snaEntry false true false ∧
    ¬snaEntry true true true ∧ snaEntry true true false := by
  simp [singleSNA,weeklySNA,snaEntry]

abbrev canadianPath (born residence : Bool) (percent : Nat) :=
  born=true ∧ residence=true ∧ 50≤percent
abbrev placeProof (tafdc question governmental : Bool) :=
  if tafdc then question=true → governmental=true else governmental=true
abbrev certificationStatement (signed citizenship : Bool) :=
  signed=true ∧ citizenship=true

--@ 5073 5074 5075 | 加拿大出生且入境后保持居住的专门支含百分之五十端点；另案美国本土出生公民可疑时TAFDC才触发核验，EAEDC另核 | 两路径分别固定已确认身份，百分比仅取规章文字，公民核验只比较唯一可用政府出生证明，签署门单列，不认定联邦移民身份
theorem documentsByProgram (n : Nat) (question : Bool) :
    (canadianPath true true n ↔ 50≤n) ∧ ¬canadianPath true false 50 ∧
    (placeProof true question false ∧ ¬placeProof false question false ↔ question=false) ∧
    ¬certificationStatement false true := by cases question <;> simp [canadianPath,placeProof,certificationStatement]

abbrev statusCheck (app review changed questionable : Bool) :=
  app=true ∨ review=true ∨ changed=true ∨ questionable=true
abbrev reportStatus (order applied deniedForStatus : Bool) :=
  order=true ∧ applied=true ∧ deniedForStatus=true
abbrev eaDisclosure (consent : Bool) := consent=true
abbrev statusAdvice (adversePossible certainty : Bool) := adversePossible=true ∧ certainty=false

--@ 5076 5077 5078 5079 | 两项目复核或身份变化须查，地位无法验证不等已知违法；EAEDC未经同意披露禁止与专员报告文字分层，非公民须告潜在不利 | 仅文本门，order指已见法定终局文件或认定，亲自申请且因违法居留被拒；worker与专员分开，不裁联邦适用或实际报送义务
theorem verificationNotReporting (changed order : Bool) :
    (statusCheck false false changed false ↔ changed=true) ∧
    statusCheck false true false false ∧ ¬reportStatus false true true ∧
    ¬reportStatus order false true ∧ (reportStatus order true true ↔ order=true) ∧
    ¬eaDisclosure false ∧ statusAdvice true false ∧ ¬statusAdvice false false := by
  simp [statusCheck,reportStatus,eaDisclosure,statusAdvice]

abbrev careMeans (constant institutional : Bool) (income : Nat) :=
  constant=true ∧ institutional=true ∧ income≤1500
abbrev caretaker (adult child : Nat) (related custody cause : Bool) :=
  18≤adult ∧ child<18 ∧ related=false ∧ (custody=true ∨ cause=true)
abbrev tempParticipation (age youngest : Nat) (included exempt cause : Bool) :=
  included=true ∧ 15≤youngest ∧ age<60 ∧ exempt=false ∧ cause=false

--@ 5094 5132 | 须在家持续照护且无此将机构化仍受被照护者月收入门；一千五百恰可过而多一不行 | EAEDC，按受照护者可计收入，医师信及地址变化复核已满足；704.340重复抽取按PDF物理26页正文读，不沿错题名
theorem constantCare (income : Nat) :
    (careMeans true true income ↔ income≤1500) ∧
    ¬careMeans false true 0 ∧ ¬careMeans true false 0 ∧
    careMeans true true 1500 ∧ ¬careMeans true true 1501 := by simp [careMeans]

--@ 5095 5096 5097 | EAEDC同住非列举亲属照护户，最幼十五岁触发TEMP时照护者满六十另免；无监护权须核严重危害等正当理由 | 限唯一未满十八儿童、照护者在受助单元、无其他豁免，资格类别与最终义务分开，两个正当理由不同
theorem caretakerTEMP (age child : Nat) :
    (caretaker age child false false true ∧ tempParticipation age child true false false ↔
      18≤age ∧ age<60 ∧ 15≤child ∧ child<18) ∧
    ¬caretaker 30 16 false false false ∧ ¬tempParticipation 30 16 false false false ∧
    ¬tempParticipation 60 16 true false false := by
  simp [caretaker,tempParticipation]
  omega

abbrev ageAlternative (affidavit tried : Bool) := affidavit=true ∧ tried=true
abbrev temporaryIdentity (noneAvailable authorized signed dated : Bool) :=
  noneAvailable=true ∧ authorized=true ∧ signed=true ∧ dated=true
abbrev eaResidence (present plansExit enteredForAid school unrebutted : Bool) :=
  present=true ∧ plansExit=false ∧ enteredForAid=false ∧ (school=true → unrebutted=false)

--@ 5098 5099 5100 5101 | 年龄宣誓替代须先尽力，身份临时声明须特定授权人；无居住时长门，专为援助入州排除、就学推定可反驳 | 仅EAEDC，非单凭住院，现居住另证，无家也可；认定前仍须依法补永久身份，不把推定作不可反驳
theorem shelterStatement (authorized rebutted : Bool) :
    ¬ageAlternative true false ∧
    (temporaryIdentity true authorized true true ↔ authorized=true) ∧
    (eaResidence true false false true (!rebutted) ↔ rebutted=true) ∧
    ¬eaResidence true false true false false := by
  simp [ageAlternative,temporaryIdentity,eaResidence]


abbrev bridge (month : Nat) (child earnings works : Bool) :=
  month<12 ∧ child=true ∧ earnings=true ∧ works=true
abbrev cardUse (listed covered : Bool) := listed=true ∧ covered=true
abbrev serviceInfo (age : Nat) (tafdc : Bool) := (decide (age<21),tafdc)
abbrev limitedOnly (alreadyMassHealth : Bool) := alreadyMassHealth=false

--@ 5140 5141 5142 5143 | TAFDC因工作增收终止后特定十二月桥接从失格月算，卡须列名且服务获保，未满二十一预防机会与自愿计划生育告知不同 | 月0为失格月且仍有工作与合龄子女；服务告知限另案当前TAFDC，EAEDC有限医疗另排已领MassHealth，未推迟于十二月必停
theorem healthBridge (m : Nat) :
    (bridge m true true true ↔ m<12) ∧ ¬bridge 11 true true false ∧
    ¬cardUse true false ∧ ¬cardUse false true ∧ serviceInfo 21 true=(false,true) ∧
    serviceInfo 20 true=(true,true) ∧ ¬limitedOnly true := by
  simp [bridge,cardUse,serviceInfo,limitedOnly]

abbrev reimbursement (eligible incurred denial paid notified : Nat)
    (covered payer proof : Bool) :=
  eligible≤incurred ∧ denial<paid ∧ paid<notified ∧ covered=true ∧ payer=true ∧ proof=true
abbrev actualPaid (qualifies : Bool) (paid : Nat) := if qualifies then paid else 0

--@ 5145 | 错拒后翻案，医疗交通等须本应承保，发生日和付款窗独立；合格账单已付额可超过费率 | 固定TAFDC拒绝后获翻案，假设交通服务已依MassHealth规则获保，申请人付款、证据及审批齐，日期取付款窗内部点，不解释端点
theorem expenseTwoClocks (paid rate : Nat) :
    reimbursement 2 2 5 6 8 true true true ∧
    ¬reimbursement 2 1 5 6 8 true true true ∧ ¬reimbursement 2 3 5 9 8 true true true ∧
    ¬reimbursement 2 3 5 6 8 false true true ∧
    (actualPaid true paid=min paid rate ↔ paid≤rate) := by
  simp [reimbursement,actualPaid]
  omega

abbrev foodReferral (asked wants processed : Bool) :=
  asked=true ∧ (wants=true → processed=true)
abbrev cashCategorical (oneTA oneSSI twoTA twoSSI : Bool) :=
  (oneTA=true ∨ oneSSI=true) ∧ (twoTA=true ∨ twoSSI=true)
abbrev incomeForSNAP (other grant : Nat) := other+grant

--@ 5015 5147 5148 | 现金申领须问是否合办SNAP，两人一领现金一领SSI可过全员支，分类不把可计现金从收入剔除 | 限TAFDC、两人户，365.180其他条件与剔除项已核，现金均可计，无收入变化直接推实发额
theorem askAndCount (other grant : Nat) :
    foodReferral true false false ∧ ¬foodReferral false false false ∧
    ¬foodReferral true true false ∧ cashCategorical true false false true ∧
    ¬cashCategorical true false false false ∧
    (incomeForSNAP other grant=other ↔ grant=0) := by
  simp [foodReferral,cashCategorical,incomeForSNAP]

abbrev relocate (days amount : Nat) (independent previously signed vendor : Bool) :=
  days≥60 ∧ amount≤1000 ∧ independent=true ∧ previously=false ∧ signed=true ∧ vendor=true
abbrev rentAllowance (cost structured subsidized : Bool) :=
  if cost && !structured && !subsidized then 40 else 0

--@ 5057 5150 5159 5201 | 十九岁结构化居所已满六十日且可独立生活，迁居永久住房可申请最多一千商付；现住该项目仍不入租金四十支 | 假设高中毕业技能齐备，十二月未领迁居款、有签单和主管批准；租金比较为在领者已负担费用，仅按规章，另查年度拨款
theorem moveNotRent (days : Nat) :
    independentTeen 19 false false true ∧
    (relocate days 1000 true false true true ↔ days≥60) ∧
    ¬relocate 60 1000 true true true true ∧ ¬relocate 60 1000 true false true false ∧
    rentAllowance true true false=0 ∧ rentAllowance true false false=40 ∧
    vendorNeeded false false false true := by
  simp [independentTeen,relocate,rentAllowance,vendorNeeded]

abbrev childBack (days : Nat) (asked advance noOverlap returnLetter : Bool) :=
  (if days≤30 ∧ asked=true ∧ advance=true ∧ noOverlap=true then 180*days else 0,
    decide (days>30) && noOverlap && returnLetter)
abbrev referralDCF (request need : Bool) := request=true ∨ need=true
abbrev infantEquipment (months : Nat) (other before : Bool) :=
  months≤6 ∧ other=false ∧ before=false

--@ 5152 5153 5154 | 仍由机构监护返亲属家，连续三十日可给五十四元票券，三十一日起进入同居资格门；两路均防寄养费重领 | 亲属正领且提出、其余合格，天数为预计连续日，两路分别预告确认或书证返家及停付，票券按分，不推无须预算复核
theorem childVisitCutoff (d : Nat) :
    childBack 30 true true true false=(5400,false) ∧
    childBack 31 true false true true=(0,true) ∧
    childBack d true true false true=(0,false) ∧
    (childBack d false true true true=(0,true) ↔ d>30) := by
  simp [childBack]

--@ 5151 5155 | 发现家庭保护需要触发转介不待申请；婴儿设备一次给付则须出生后六个月内请求且无其他来源 | 固定合格新生儿、已知需要，比较转介和设备不同触发，非DCF承诺服务
theorem requestedInfant (month : Nat) :
    referralDCF false true ∧ ¬referralDCF false false ∧
    (infantEquipment month false false ↔ month≤6) ∧
    ¬infantEquipment 6 true false ∧ ¬infantEquipment 6 false true := by
  simp [referralDCF,infantEquipment]

abbrev edpInfo (care transport duty cause enroll : Bool) :=
  care=true ∧ transport=true ∧ duty=true ∧ cause=true ∧ enroll=true
abbrev planAuthorized (rules goal skills available : Bool) :=
  rules=true ∧ goal=true ∧ skills=true ∧ available=true
abbrev selfStudy (consistent progress time attendance : Bool) (hours : Nat) :=
  consistent=true ∧ progress=true ∧ time=true ∧ attendance=true ∧ 12≤hours

--@ 5213 5214 5216 5217 5220 | 告参加要求还须说明托育交通及正当事由；自筹职业培训纳入已批EDP仍受资源、进展、出勤和每周最低十二小时门 | 现有客户一般技能培训，无例外、其他核验和签署齐，支持资格另依707.210，不推免费培训
theorem ownTraining (hours : Nat) :
    ¬edpInfo true false true true true ∧ ¬planAuthorized true true true false ∧
    (selfStudy true true true true hours ↔ 12≤hours) ∧
    ¬selfStudy true false true true 15 ∧ ¬selfStudy true true true false 15 := by
  simp [edpInfo,planAuthorized,selfStudy]

abbrev jobAttendance (attended cause progress : Bool) :=
  (attended=true ∨ cause=true) ∧ progress=true
abbrev rehabAttendance (required cause : Bool) (done work provider : Nat) :=
  if required then cause=true ∨ work≤done else provider≤done
abbrev independenceExpense (rent training debtApproved : Bool) :=
  rent=true ∨ training=true ∨ debtApproved=true

--@ 5218 5225 5216 | 求职准备出勤有正当事由仍须进展，职康免工作者则按服务商排定时数，不直接等于免到课 | 计划已批并有资源，求职项目非单凭出勤合格，职康例无缺席事由，按完成时数核对
theorem attendanceException (done work provider : Nat) :
    jobAttendance false true true ∧ ¬jobAttendance false true false ∧
    (rehabAttendance true false done work provider ∧ ¬rehabAttendance false false done work provider ↔
      work≤done ∧ done<provider) := by simp [jobAttendance,rehabAttendance]

abbrev eligibleMinor (lives studying status : Bool) (income line : Nat) :=
  lives=true ∧ studying=true ∧ status=true ∧ income≤2*line
abbrev endCare (studyEnd : Nat) := min studyEnd 6

--@ 5228 5229 | 非客户领SSI未成年家长求学托育转介须同住父母、全日制并核父母收入至多两倍贫困线；另一路结案前已培训者托育取六个月与结课之先 | 两支不混，前者限高中或HiSET、合身份，贫困线人数外核；后者满足持续参与且无其他转介
theorem educationalSupport (income line finish : Nat) :
    (eligibleMinor true true true income line ↔ income≤2*line) ∧
    ¬eligibleMinor true false true 0 line ∧ ¬eligibleMinor false true true 0 line ∧
    (endCare finish=6 ↔ 6≤finish) := by
  simp [eligibleMinor,endCare]
  omega

abbrev enterSite (scheduled completed : Nat) := scheduled≥20 ∧ completed≥40
abbrev siteHours (hours : Nat) (fullAvailable training : Bool) :=
  hours≥30 ∨ (fullAvailable=false ∧ training=true ∧ hours≥20)
abbrev publicService (campaign : Bool) (permitted needed other : Nat) :=
  campaign=false ∧ permitted+other≥needed

--@ 5221 5222 | 支持工作岗前周排二十且完成四十后进场，三十小时岗位不可得时可合并培训但仍需二十现场；社区服务因联邦限制不足另补 | 组合培训已达到全时且承办者合格，另案社区时数为已达法定可做量，排除竞选办公室
theorem communityHours (n k : Nat) :
    enterSite 20 40 ∧ ¬enterSite 20 39 ∧
    (siteHours n false true ∧ ¬siteHours n true true ↔ 20≤n ∧ n<30) ∧
    (publicService false 18 30 k ↔ 12≤k) ∧ ¬publicService true 18 30 12 := by
  simp [enterSite,siteHours,publicService]
  omega

abbrev sanctionExtent (edpFails serviceFails : Nat) :=
  (decide (2≤edpFails),decide (2≤serviceFails))
abbrev restoreStart (requested weeks : Nat) : Option Nat :=
  if weeks<2 then none else if requested≤5 then some 0 else some requested

--@ 5226 5227 | 两次计划未履行进入强制公益，公益再犯才及整户；恢复满足连续两周工时后，五日内请求可追至失格日，逾期从请求日 | 不同次数分别计，限普通受款人无延期豁免或正当事由，早请求后补足，迟请求例已满两周，0为失格日
theorem resumeWork (d : Nat) :
    sanctionExtent 2 1=(true,false) ∧ sanctionExtent 2 2=(true,true) ∧
    restoreStart d 1=none ∧ (restoreStart d 2=some 0 ↔ d≤5) ∧
    restoreStart 15 2=some 15 := by
  simp [sanctionExtent,restoreStart]
  grind

abbrev followUp (employed seeking accepted : Bool) (sinceClose : Nat) :=
  (employed=true ∨ seeking=true) ∧ accepted=true ∧ sinceClose≤12
abbrev trackYears (months : Nat) (coaching transport : Bool) :=
  12≤months ∧ coaching=true ∧ transport=true

--@ 5224 19462 32927 | 自愿就职后服务资格自结案起至多十二月，合同跟踪自就业起至少一年，同一起点也只有十二月同时卡在两界 | 资格另须机关决定、经费与承办接收，假设同一项目亦在培训计划内、含工作指导交通，时长比较未推服务必须持续一年
theorem trackingNotEligibility (m : Nat) :
    (followUp true false true m ∧ trackYears m true true ↔ m=12) ∧
    ¬followUp true true false 1 ∧ ¬trackYears 12 true false := by
  simp [followUp,trackYears]
  omega

abbrev fepCount (staff participants : Nat) :=
  participants≤1 ∨ participants*10≤staff
abbrev employerEntry (signed pending excluded : Bool) :=
  signed=true ∧ pending=false ∧ excluded=false
abbrev newPost (newPosition displacement : Bool) (hours standard : Nat) :=
  newPosition=true ∧ displacement=false ∧ 35≤hours ∧ hours≤40 ∧ hours≤standard

--@ 5231 5232 5233 5223 | FEP一般人数上限一成但任何规模可雇一人，二人至少原有二十人；新岗不挤占且三十五至四十小时另受标准周约束 | 既有员工数为确定基数，无专员破格；雇主门仅测试所列可拒事由不存在，不保证录用或安置
theorem oneSeatException (staff hours : Nat) :
    fepCount staff 1 ∧ (fepCount staff 2 ↔ 20≤staff) ∧
    ¬employerEntry true true false ∧ ¬newPost false false 35 40 ∧
    (newPost true false hours 37 ↔ 35≤hours ∧ hours≤37) := by
  simp [fepCount,employerEntry,newPost]
  omega

abbrev employerNet (hours : Nat) (late breach : Bool) :=
  if breach then 0 else if late then 150*hours else 250*hours
abbrev fepAsset (hours : Nat) := 100*hours

--@ 5223 5235 5236 | 前九月与后三月雇主每小时净额差一美元，个人账户两期均一美元且离开给付；查实雇主违规须扣待报销 | 均按美分，前后相同工时，非追索已付，个人账户不裁违规影响
theorem fixedPersonalCredit (hours : Nat) :
    employerNet hours false false+fepAsset hours=350*hours ∧
    employerNet hours true false+fepAsset hours=250*hours ∧
    employerNet hours false true=0 := by
  simp [employerNet,fepAsset]
  omega


abbrev liveInState (present vacation : Bool) := present=true ∧ vacation=false
abbrev dualParticipation (twoHouse twoStates shelter : Bool) :=
  (twoHouse=true ∨ twoStates=true) ∧ shelter=false
abbrev verifyResidence (unusual impossible : Bool) := ¬(unusual=true ∧ impossible=true)
abbrev residencePaper (physical boxOnly : Bool) := physical=true ∧ boxOnly=false

--@ 4786 4787 4788 4789 | 居住先于财务门，州内营地可居而度假不算，邮箱不独证住址；新到等特殊且难合理核实可免初核，双领另有庇护例外 | 已有居住事实、非固定地址非当然免核；双领仅检测本条障碍，庇护须另合365.550
theorem residenceBeforeAssets (impossible : Bool) :
    liveInState true false ∧ ¬liveInState true true ∧ ¬residencePaper false true ∧
    (verifyResidence true impossible ↔ impossible=false) ∧ verifyResidence false true ∧
    dualParticipation true false false ∧ ¬dualParticipation true true true := by
  simp [liveInState,residencePaper,verifyResidence,dualParticipation]

abbrev citizenVerification (question document : Bool) := question=true → document=true
abbrev noncitizenVerification (verified willing : Bool) :=
  (verified && willing,!willing)
abbrev perMember (a b : Bool) := a=true ∨ b=true
abbrev nativeStateRoute (territory treaty residence : Bool) (percent : Nat) :=
  territory=true ∧ treaty=true ∧ residence=true ∧ 50≤percent

--@ 4790 4791 4792 | SNAP一人未证非公民资格不当然阻其余人申请，拒供后停止追问；公民资料可疑时才触发该核验门 | 仅规章受理与举证，假设具签署声明，noncitizen双位为核验通过及停止追问，不决定联邦身份资格或移民后果
theorem applyWithoutAnother (question : Bool) :
    (citizenVerification question false ↔ question=false) ∧
    noncitizenVerification false false=(false,true) ∧
    noncitizenVerification false true=(false,false) ∧
    perMember false true ∧ ¬perMember false false := by simp [citizenVerification,noncitizenVerification,perMember]

--@ 4793 5075 | 加拿大出生且持续居住同一文字前提，SNAP专门路径另列越境条约权，现金专门路径未列该项 | 两项仅肯定路径，出生地仅选加拿大，假设百分比事实，不推联邦待遇或条约权与其他事实独立可实现
theorem separateTreatyCondition (percent : Nat) (treaty : Bool) :
    (canadianPath true true percent ∧ ¬nativeStateRoute true treaty true percent ↔
      50≤percent ∧ treaty=false) ∧
    (canadianPath true true percent ↔ nativeStateRoute true true true percent) := by
  cases treaty <;> simp [canadianPath,nativeStateRoute]

abbrev lawfulEntry (inspected terms : Bool) := inspected=true ∧ terms=true
abbrev historicalRoute (lawful member spouse remarried priorMember : Bool) (day : Nat) :=
  lawful=true ∧ 19640805≤day ∧ day≤19750507 ∧
    (member=true ∨ (priorMember=true ∧ spouse=true ∧ remarried=false))

--@ 4790 4794 4795 | 库中东南亚特定部族协助路径要求合法居留及协助时点，未再婚遗属可借已故成员，重新结婚改变此分支 | 固定协助符合越战救援定义，spouse仅遗属，日期为有效公历，合法居留仅示合法入境未违条件一路，不当作2025联邦改法后现行资格
theorem historicalSpouse (day : Nat) :
    lawfulEntry true true ∧ ¬lawfulEntry true false ∧
    (historicalRoute true false true false true day ↔ 19640805≤day ∧ day≤19750507) ∧
    ¬historicalRoute true false true true true 19750507 ∧
    ¬historicalRoute false true false false false 19640805 := by
  simp [lawfulEntry,historicalRoute]

abbrev legacyABAWD (age youngest : Nat) (general pregnant : Bool) :=
  18≤age ∧ age<50 ∧ 18≤youngest ∧ general=false ∧ pregnant=false
abbrev revisedAge (age youngest : Nat) := 18≤age ∧ age≤64 ∧ 14≤youngest
abbrev monthlyActivity (work training search : Nat) :=
  work≥20 ∨ (work+training≥20 ∧ 2*search<20)

--@ 4797 4798 4799 | 库中ABAWD旧年龄与未成年同住门和2026州指南两门并比，新增候选恰在五十起或最幼十四至十七并满足其余门 | 固定申请人照顾同住最幼子，非孕、无地区与一般豁免，年龄至64，按指南只换两门；活动限旧规单一路径，非实判失格
theorem replacementAges (age youngest : Nat) :
    (revisedAge age youngest ∧ ¬legacyABAWD age youngest false false ↔
      18≤age ∧ age≤64 ∧ 14≤youngest ∧ (50≤age ∨ youngest<18)) ∧
    ¬legacyABAWD 30 18 true false ∧ ¬legacyABAWD 30 18 false true ∧
    monthlyActivity 0 20 9 ∧ ¬monthlyActivity 0 20 10 := by
  simp [revisedAge,legacyABAWD,monthlyActivity]
  omega

abbrev generalWorkerExempt (hours earnings rate : Nat) :=
  30≤hours ∨ 30*rate≤earnings
abbrev voluntaryUnemployed (hours earnings rate : Nat) :=
  hours<20 ∨ earnings<20*rate
abbrev applicantQuit (quit : Nat) (good : Bool) := quit≤60 ∧ good=false

--@ 4798 4800 4801 | 自愿离职失业定义的时薪两项用或，一般工作豁免也用或，工时少于二十却周酬达三十倍可同时符合两个文字定义，豁免阻失格前提 | 取按小时受雇者，单位同一法定时薪，离职前另份工作已满足，托育连通勤不可用须另核正当理由，不把定义重叠当处罚
theorem highPaidPartTime (hours rate : Nat) (h : 0<rate) :
    (generalWorkerExempt hours (30*rate) rate ∧ voluntaryUnemployed hours (30*rate) rate ↔ hours<20) ∧
    workCare true false false true ∧ ¬applicantQuit 60 true ∧ ¬applicantQuit 61 false := by
  simp [generalWorkerExempt,voluntaryUnemployed,workCare,applicantQuit]
  omega

abbrev snapStudent (age : Nat) (half esolOnly : Bool) :=
  18≤age ∧ age<50 ∧ half=true ∧ esolOnly=false
abbrev studentParent (child : Nat) (care fullSingle : Bool) :=
  child<6 ∨ (child<12 ∧ (care=false ∨ fullSingle=true))
abbrev selfEmployedStudent (hours weekly rate : Nat) :=
  20≤hours ∧ 20*rate≤weekly
abbrev ssnBaby (nextReview : Nat) := max nextReview 6
abbrev ssnProcess (supplied applied validate : Bool) :=
  supplied=true ∨ applied=true ∨ validate=true

--@ 4802 4803 | 半时高校学生身份年龄十八至四十九，单亲全日制独立支在照料充分时新增六至十一岁；自营工作须同时达时数和周酬 | 已负责照料、无其他学生例外，ESOL为独修非学分，周均已调，未用学生一门推全户资格
theorem studentParentGap (age : Nat) :
    (studentParent age true true ∧ ¬studentParent age true false ↔ 6≤age ∧ age<12) ∧
    snapStudent 49 true false ∧ ¬snapStudent 50 true false ∧ ¬snapStudent 30 true true ∧
    ¬selfEmployedStudent 20 199 10 ∧ ¬selfEmployedStudent 19 200 10 := by
  simp [studentParent,snapStudent,selfEmployedStudent]
  omega

--@ 4805 4989 | 婴儿暂不能提供社安号申请证明，SNAP以复核与出生月后六月取晚，不能套现金临时号三月门；SSA确认已申请或请求核旧号另列 | 固定普通非加急SNAP，现金对照从初生同月起且适格，未推期满不查正当事由
theorem infantSNAP (review : Nat) :
    (ssnBaby review=6 ↔ review≤6) ∧ 3<ssnBaby review ∧
    ssnProcess false true false ∧ ssnProcess false false true ∧
    ¬ssnProcess false false false := by
  simp [ssnBaby,ssnProcess]
  omega

abbrev valueNonliquid (market secured : Nat) (home returnPlan : Bool) :=
  if home && returnPlan then 0 else market-secured
abbrev accessibleJoint (indivisible consentRefused shelter formerConsent : Bool) :=
  ¬((indivisible=true ∧ consentRefused=true) ∨ (shelter=true ∧ formerConsent=true))
abbrev meansOnInterview (liquid equity limit : Nat) := liquid+equity≤limit

--@ 4806 4808 4810 4820 | 需测资产者以初访时权益净额计，暂因就业离家有返回意图可排住宅；共同产权一般须不可分且拒同意，受暴庇护另有前户特则 | 比同值非住宅及暂离住所，市价不少于担保；共有另案无部分可用，formerConsent为须前户共有人同意
theorem accessibleEquity (value debt cash limit : Nat) (h : debt≤value) :
    valueNonliquid value debt true true=0 ∧
    (meansOnInterview cash (valueNonliquid value debt false false) limit ↔ cash+value≤limit+debt) ∧
    accessibleJoint true false false false ∧ ¬accessibleJoint true true false false ∧
    ¬accessibleJoint false false true true := by
  simp [valueNonliquid,meansOnInterview,accessibleJoint]
  omega

abbrev screeningRules (cat disqualified older : Bool) (income threshold : Nat) :=
  cat=false ∨ disqualified=true ∨ (older=true ∧ threshold<income)
abbrev transferBan (excess : Nat) (fair same : Bool) :=
  if fair || same then 0 else
    if excess<250 then 1 else if excess<1000 then 2 else if excess<3000 then 6
    else if excess<5000 then 9 else 12

--@ 4796 4807 4811 | 非SSI老残户过分类线会引出担保归算、资产和转让审查，分类并非绝对排除；故意转让净超额五千起十二月，市价或同户另排 | 三门共有限域，假定相同收入及同属三条失格事由，担保人收入另未计；正整数美元净超额，已证目的、无其他例外，未以分类状态替代实际失格审查
theorem transferSchedule (excess income threshold : Nat) :
    (screeningRules true false true income threshold ↔ threshold<income) ∧
    screeningRules true true false 0 threshold ∧
    (transferBan excess false false=12 ↔ 5000≤excess) ∧
    transferBan 999 false false=2 ∧ transferBan 1000 false false=6 ∧
    transferBan 4999 false false=9 ∧ transferBan 5000 true false=0 ∧ transferBan 5000 false true=0 := by
  simp [screeningRules,transferBan]
  grind

abbrev grossAnticipated (received possible : Nat) (time amount excluded : Bool) :=
  received+(if time && amount && !excluded then possible else 0)
abbrev proofLastResort (thirdFailed noneOther : Bool) :=
  thirdFailed=true ∧ noneOther=true
abbrev cashGiftExcluded (responsible restricted : Bool) :=
  responsible=false ∧ restricted=true

--@ 4812 4813 4815 4821 4822 | 已收计入，未来款只计金额及月份合理确定的非排除部分，非义务人限用途现金排除；第三人拒配合仍须无别证才用最佳资料 | 已收均可计，未来仅单笔，专用现金限条列生活支出，不作一般赠与免计，首申非加急
theorem certaintyBeforeCounting (received possible : Nat) (timing amount : Bool) :
    (grossAnticipated received possible timing amount false=received ↔
      timing=false ∨ amount=false ∨ possible=0) ∧
    cashGiftExcluded false true ∧ ¬cashGiftExcluded true true ∧
    ¬proofLastResort true false ∧ proofLastResort true true := by
  cases timing <;> cases amount <;> simp [grossAnticipated,cashGiftExcluded,proofLastResort]

abbrev ordinaryIncomeGate (older : Bool) (gross net maxGross maxNet : Nat) :=
  (older=false → gross≤maxGross) ∧ net≤maxNet
abbrev categoryIncomeGate (pa : Bool) (gross catMax : Nat) :=
  pa=true ∨ gross≤catMax

--@ 4812 4828 4836 4854 4855 4857 | 非分类老残仅净额，普通户总净双门；分类PA两者免，SNAP专属TANF服务仍有其分类总额线，与概括免测文字分层 | 限收入门，按户型年度分别给普通总额、净额、分类总额上限，排除额已扣，不以收入门推实领；依364具体支读363概述
theorem specialGrossLimit (gross net g n cat : Nat) :
    (ordinaryIncomeGate true gross net g n ∧ ¬ordinaryIncomeGate false gross net g n ↔
      g<gross ∧ net≤n) ∧
    (categoryIncomeGate true gross cat ∧ ¬categoryIncomeGate false gross cat ↔ cat<gross) ∧
    categoryIncomeGate false cat cat := by
  simp [ordinaryIncomeGate,categoryIncomeGate]
  omega


abbrev monthTransfers (ssp : Bool) (months : Nat) := if ssp then months else 2*months

--@ 4668 5193 | SSP每月一次而两现金通常分两期，连续足月的支付次数差等于月数；同为月额不能推到账频率相同 | 比不同项目，固定月月正额达到最低门，无补发、商付、FEP、替换预支或扣回，不推分期等额
theorem installments (months : Nat) :
    monthTransfers false months-monthTransfers true months=months ∧
    (monthTransfers true months=monthTransfers false months ↔ months=0) := by
  simp [monthTransfers]
  omega

abbrev actionReady (nonFinancial complete documents : Bool) :=
  nonFinancial=true ∧ complete=true ∧ documents=true
abbrev initialMonths (now later : Bool) :=
  (!now && later,now || later)
abbrev generalPeriod (months : Nat) (allSpecial contacted waived : Bool) :=
  (months≤12 ∨ allSpecial=true) ∧ (contacted=true ∨ waived=true)

--@ 4786 4816 4817 4818 4839 | 齐件审查时申请月不合格而次月可领用同一申请，认证仍从申请月起算，普通十二月因此最多十一月可领 | 常规首申不延期，后续全期合格，双位为首月拒且后月批及至少一月合格；按期已联系，排特殊长认证和核验缓办
theorem deniedFirstMonth (months : Nat) :
    ¬actionReady false true true ∧ ¬actionReady true true false ∧
    initialMonths false true=(true,true) ∧
    (generalPeriod (months+1) false true false ↔ months≤11) ∧
    ¬generalPeriod 12 false false false := by
  simp [actionReady,initialMonths,generalPeriod]

abbrev noProration (expiry filingDeadline request due : Nat)
    (noticed supplied : Bool) :=
  (noticed=true ∧ expiry<filingDeadline) ∨
  (request+10≤due ∧ expiry<due ∧ supplied=true)
abbrev expirationTiming (months issued : Nat) :=
  if months≤2 then issued=0 else issued=months-1

--@ 4819 4844 | 短认证期初发到期通知，续期申请期限落在期后可免折算；书索缺件另须给足十日并跨期且交齐 | 第0表示期初，第1起为认证月份，长户按倒数第二月，限已收通知、书面明确期限且其他资格齐，无PA联审
theorem prorationException (due : Nat) :
    expirationTiming 2 0 ∧ expirationTiming 4 3 ∧ ¬expirationTiming 4 4 ∧
    noProration 30 31 25 33 true false ∧
    (noProration 30 30 25 due true true ↔ 35≤due) ∧
    ¬noProration 30 30 20 30 true true := by
  simp [expirationTiming,noProration]
  omega

abbrev previousPay (changed irregular : Bool) :=
  if changed then 0 else if irregular then 8 else 4
abbrev converted (weekly : Bool) (amount : Nat) :=
  if weekly then 4333*amount else 2167*amount
abbrev timeIncome (oneOff : Bool) (amount : Nat) := if oneOff then (0,amount) else (amount,0)

--@ 4822 4823 4824 4825 4833 | 变化已可预见不能自动沿用四周，非重复整笔列资产；整月周付与等值双周付按收入和支出规定系数折算，舍入前相差周额千分之一 | 变量月可选八周仅作一种可能，整笔无资产排除，普通当月到付不均摊，非贫困农工，结果放大千倍，不推实领变化
theorem frequencyConversion (weekly : Nat) :
    previousPay true true=0 ∧ previousPay false true=8 ∧ previousPay false false=4 ∧
    timeIncome true weekly=(0,weekly) ∧
    converted false (2*weekly)=converted true weekly+weekly ∧
    (converted false (2*weekly)=converted true weekly ↔ weekly=0) := by
  simp [previousPay,timeIncome,converted]
  omega

abbrev childIncomeMonth (passThrough : Bool) (received : Nat) :=
  if passThrough then received+1 else received
abbrev supportHistory (months : Nat) (current arrears : Nat) :=
  if 3≤months then current+arrears else current

--@ 4824 4826 4830 | 一般预期收入收月计，TAFDC特定至多五十转付按次月；另看付方支持费扣除满三月历史纳欠费，未满估计排欠费 | 4826尾部实际364.360正文，限定库中文字及所指历史转付，普通未均摊；付方为等额可比月均且义务不变，不把收付混成同户
theorem supportPaidReceived (month current arrears : Nat) :
    childIncomeMonth true month=childIncomeMonth false month+1 ∧
    (supportHistory 2 current arrears=supportHistory 3 current arrears ↔ arrears=0) := by
  simp [childIncomeMonth,supportHistory]

abbrev expenseForecast (recent changed : Nat) (certain : Bool) :=
  if certain then changed else recent
abbrev billNow (billed carry : Nat) := billed-carry
abbrev expenseVerification (medical question useful : Bool) :=
  useful=true ∧ (medical=true ∨ question=true)
abbrev reimbursementNet (billed covered : Nat) := billed-covered

--@ 4830 4831 4832 4834 | 当前账单排过去结转和保险偿付；医疗额能产生扣减即须核验，普通其他项另需可疑；可合理确定变化时不机械沿上月账 | 已付或应付给户外者、非均摊，结转及偿付互不重叠，核验限金额，未裁医学必要性
theorem currentBill (bill carry covered next : Nat) (question : Bool) :
    reimbursementNet (billNow bill carry) covered=bill-(carry+covered) ∧
    expenseForecast bill next true=next ∧ expenseForecast bill next false=bill ∧
    (expenseVerification true question true ∧ ¬expenseVerification false question true ↔
      question=false) ∧ ¬expenseVerification true true false := by
  simp [reimbursementNet,billNow,expenseForecast,expenseVerification]
  omega

abbrev bracketMedical (inclusive : Bool) (d : Nat) :=
  if 190<d then d-35 else if (if inclusive then 35≤d else 35<d) then 155 else 0
abbrev runMedical (inclusive : Bool) (d : Nat) :=
  if 35<d then bracketMedical inclusive d else 0

--@ 4829 4835 | 只抽医疗扣减F段会令三十五下界含否产生一处差，执行E段小于等于即跳G后完全相同，且与明列表一致 | 普通非贫困农工、合格老残、扣偿后已取整美元；敏感性只改下界，上界按表含一百九十，非立法冲突
theorem medicalGuard (d : Nat) :
    (bracketMedical true d≠bracketMedical false d ↔ d=35) ∧
    runMedical true d=runMedical false d ∧
    runMedical true d=bracketMedical false d ∧
    runMedical true 35=0 ∧ runMedical true 36=155 ∧ runMedical true 190=155 ∧
    runMedical true 191=156 := by
  simp [bracketMedical,runMedical]
  grind

abbrev expenseCategory (longPeriod firstYear wholeTerm : Bool) :=
  wholeTerm=true ∨ (longPeriod=true ∧ firstYear=true)
abbrev shelterAmount (elder : Bool) (rent utility half cap : Nat) :=
  if elder then rent+utility-half else min cap (rent+utility-half)

--@ 4829 4833 4835 | 二十四月以上认证首年一次医疗费可选余下首年均摊；住用费超预净额一半后，老残免封顶产生差异恰在超额大于上限 | 两步分立，wholeTerm为摊至认证结束，未列一次全扣选择。半额已依法计算，SUA按对应期外给，未领无家住用扣减
theorem shelterAndMedical (rent utility half cap : Nat) :
    expenseCategory true true false ∧ ¬expenseCategory true false false ∧
    expenseCategory false false true ∧
    (shelterAmount true rent utility half cap≠shelterAmount false rent utility half cap ↔
      half+cap<rent+utility) := by
  simp [expenseCategory,shelterAmount]
  omega

abbrev netShare (cents : Nat) := ((3*cents)/10+99)/100
abbrev largeBenefit (eight extra net : Nat) := eight+extra-netShare net
abbrev lesserAward (allMembers eligibleOnly : Nat) := min allMembers eligibleOnly

--@ 4837 | 九人户净收入三成先截至分再向上取整美元，恰超整数的千分之几未必进位；另案混合户取两次算额之小 | 九人满额等于八人额加一人增量，核算输入为分，零仅表无正额；混合户两步金额已依法给出，不重判身份
theorem centBeforeCeiling (m n : Nat) :
    netShare 1000=3 ∧ netShare 1001=3 ∧ netShare 1004=4 ∧
    (largeBenefit m n 1001=0 ↔ m+n≤3) ∧
    (lesserAward m n=m ↔ m≤n) := by
  simp [netShare,largeBenefit,lesserAward]
  omega

abbrev certFarm (months : Nat) (stable predictable : Bool) :=
  stable=true ∧ predictable=true ∧ months≤12
abbrev farmHome (ownsHere homeBase : Bool) := !ownsHere && homeBase
abbrev migrantEmployment (hours pay rate : Nat) := hours<30 ∧ pay<30*rate

--@ 4840 4872 4873 | 居民农工整年固定薪且变动可预期性符合可认证至一年；流动农工无本州房可排唯一外州居所，房产收入另计且未达工时及收入仍须登记 | 可预测指不太可能改变，固定合格居所，劳动限无其他豁免且工资低于或恰等门，未用一项资产排除推全部排除
theorem migrantFarm (n rate : Nat) :
    (certFarm n true true ↔ n≤12) ∧ ¬certFarm 12 true false ∧
    farmHome false true=true ∧ farmHome true true=false ∧
    ¬migrantEmployment 29 (30*rate) rate := by
  simp [certFarm,farmHome,migrantEmployment]

abbrev annualSchool (renew short hourly piece : Bool) :=
  renew=true ∧ short=true ∧ hourly=false ∧ piece=false
abbrev eligibilityAverage (annual other : Nat) := annual/12+other
abbrev farmOffset (gross loss other : Nat) :=
  if gross≥1000 then other-loss else other

--@ 4825 4874 | 可续年度教师合同工资集中在学期，非计时计件按十二月给资格月均；加其他收入后与九个月平均的差可精算 | 示例全年收入三十六的整数倍，排除贫困户，发放基础可另不均匀分摊，不推停课期免所有劳动条件
theorem schoolCalendar (k other : Nat) :
    annualSchool true true false false ∧ ¬annualSchool true true true false ∧
    ¬annualSchool true true false true ∧
    eligibilityAverage (36*k) other=3*k+other ∧ (36*k)/9+other=eligibilityAverage (36*k) other+k := by
  simp [annualSchool,eligibilityAverage]
  omega

abbrev rentalEarned (hours : Nat) := 20≤hours
abbrev selfExempt (hours earnings wage : Nat) := 30≤hours ∨ earnings=30*wage
abbrev wageDeduction (hours gross cost : Nat) := if 20≤hours then (gross-cost)/5 else 0

--@ 4814 4900 4901 4902 4829 | 租赁收入属自营，管理周均满二十进劳动收入扣减，三十工作豁免仍可能不过；低于二十仍可扣营业成本 | 工资等值支固定低于门，唯一经营者、管理即投入时数，净额整五美元，不含补贴或漏报追收，不将劳动豁免替代收入分类
theorem managingRent (hours wage units cost : Nat) (h : 0<wage) :
    (rentalEarned hours ∧ ¬selfExempt hours 0 wage ↔ 20≤hours ∧ hours<30) ∧
    wageDeduction 20 (cost+5*units) cost=units ∧ wageDeduction 19 (cost+5*units) cost=0 := by
  simp [rentalEarned,selfExempt,wageDeduction]
  omega

abbrev businessBasis (changed : Bool) (annual forecast : Nat) :=
  if changed then forecast else annual/12

--@ 4905 4906 4835 | 自营全年支持即使收款集中仍均摊，业务剧变失真改预期，农户总进款满千才可同基期亏损抵另收入 | 年净额已含资本利得减成本，changed指年均不再准确，亏损另案已经同比例分月，未计可抵后其他扣减
theorem farmingLoss (monthly forecast loss other : Nat) :
    (businessBasis true (12*monthly) forecast=businessBasis false (12*monthly) forecast ↔
      forecast=monthly) ∧
    (farmOffset 1000 loss other=farmOffset 999 loss other ↔ loss=0 ∨ other=0) := by
  simp [businessBasis,farmOffset]
  omega


abbrev reviewCategory (tafdc eaedc med snap : Bool) := tafdc || eaedc || med || snap
abbrev administeredList (tafdc eaedc ssp snap : Bool) := tafdc || eaedc || ssp || snap

--@ 4983 5211 | 质量复核明列项目与管理清单明列项目不同；仅在无两现金、无SNAP且州补与医疗恰一项时，按户至少一项明列的判断才变 | med为MassHealth，仅问两个非封闭列举是否命中，不据清单空缺推无权管理或无须复核
theorem reviewLists (tafdc eaedc med ssp snap : Bool) :
    (reviewCategory tafdc eaedc med snap≠administeredList tafdc eaedc ssp snap ↔
      tafdc=false ∧ eaedc=false ∧ snap=false ∧ med≠ssp) := by
  cases tafdc <;> cases eaedc <;> cases med <;> cases ssp <;> cases snap <;> decide

abbrev yppOrdinary (age hours : Nat) (diploma limitedEnglish : Bool) :=
  14≤age ∧ age<24 ∧ 12≤hours ∧ (diploma=false ∨ limitedEnglish=true)

--@ 5219 | 青年家长项目满二十四不可继续，普通排时十二且有等效学历者仅英语能力受限可过该学历门 | 非未满二十的特别分支，已是活跃客户、资源及计划、进步、考勤、证明另足，学历含文凭和HiSET
theorem educationalAge (age hours : Nat) (limited : Bool) (h : 20≤age) :
    (yppOrdinary age hours true limited ↔ age≤23 ∧ 12≤hours ∧ limited=true) ∧
    (yppOrdinary age hours false limited ↔ age≤23 ∧ 12≤hours) := by
  simp [yppOrdinary]
  grind

--@ 5215 | 经济独立储蓄账户仅走偿债一支，部门批准和专员认定两者不可互代；首尾月租支不受这一额外门槛 | 假设已依规制定程序后，只问列举用途，不推已实施、支付资格或批准结果
theorem accountPurpose (approved useful : Bool) :
    independenceExpense true false (approved && useful) ∧
    (independenceExpense false false (approved && useful) ↔ approved=true ∧ useful=true) ∧
    ¬independenceExpense false false (true && false) := by simp [independenceExpense]


abbrev fastBasis (verifiedID waived informed consequences : Bool) :=
  verifiedID=true ∧ (waived=true → informed=true ∧ consequences=true)
abbrev certPack (months : Nat) (joint remind : Bool) :=
  if months≤2 then joint=true else remind=true
abbrev changeForm (first returned renew need : Bool) :=
  first=true ∨ returned=true ∨ (renew=true ∧ need=true)

--@ 4860 4841 4844 4845 | 加急不免身份，缓验其他项须告知及说明后果；短认证合并续期文件且期初通知，长认证另提醒。变更表退回即另给，续期按需 | 分类为适用变更表家庭，认证月正，短期指无法按普通期限通知，非PA，通知仅列差异字段
theorem expeditedStillVerify (months : Nat) (h : months>0) :
    ¬fastBasis false true true true ∧ ¬fastBasis true true true false ∧
    fastBasis true false false false ∧
    ((certPack months true false ∧ expirationTiming months 0) ↔ months≤2) ∧
    (certPack months false true ↔ 3≤months) ∧ changeForm false true false false ∧
    ¬changeForm false false true false := by
  simp [fastBasis,certPack,expirationTiming,changeForm]
  grind

abbrev householdSteps (action warning : Bool) (fromFiling : Nat) :=
  action=true ∧ warning=true ∧ fromFiling=60
abbrev contactName (increase possible given : Bool) :=
  increase=true ∨ possible=true → given=true
abbrev decreaseNotice (excepted advance continuation liability : Bool) :=
  excepted=false → advance=true ∧ continuation=true ∧ liability=true

--@ 4842 4843 4846 | 待补只欠户方动作须载申请起六十日无另告后果；增额联系人姓名不带可行限定，待决和减额有该限定；普通减额须预告续领截止及败诉偿还 | 增额已报告且实际增加；仅就姓名明文、申请尚缺及减额告知内容测试，例外指366.210确已适用，不推免一切通知
theorem contactException (namePossible : Bool) (day : Nat) :
    (householdSteps true true day ↔ day=60) ∧
    (contactName false namePossible false ∧ ¬contactName true namePossible false ↔
      namePossible=false) ∧
    ¬decreaseNotice false true true false ∧ ¬decreaseNotice false true false true ∧
    decreaseNotice true false false false := by simp [householdSteps,contactName,decreaseNotice]

abbrev ordinaryLetter (amount floor : Nat) := max 125 floor≤amount
abbrev intentionalLetter (finding waiver consent : Bool) :=
  finding=true ∨ waiver=true ∨ consent=true
abbrev hearingClause (restoration consolidated : Bool) :=
  restoration=true ∨ consolidated=false

--@ 4847 4848 4849 | 可定位已退领户无意多发以两者较高为门，故意经签署且接受的放弃即可触发另函；合并定额听证例外只及故意追款金额争议，恢复通知仍告任一方面可异议 | 不处理在领或失联的嵌套例外，非已清偿，原追款函已收；比较不同文书，非同时重复追款
theorem claimAfterLetter (amount floor : Nat) :
    (¬ordinaryLetter amount floor ∧ intentionalLetter false true false ↔
      amount<125 ∨ amount<floor) ∧ ¬intentionalLetter false false false ∧
    hearingClause true true ∧ ¬hearingClause false true ∧ hearingClause false false := by
  simp [ordinaryLetter,intentionalLetter,hearingClause]
  omega

abbrev lossEligible (days fromReport extended : Nat) (verified disasterTaken : Bool) :=
  days≤10 ∧ fromReport≤10+extended ∧ verified=true ∧ disasterTaken=false
abbrev replaceBy (twoWorkdays : Nat) := max 10 twoWorkdays
abbrev destroyed (standard loss restored : Nat) := min standard loss + restored

--@ 4850 | 毁损十日内报，声明到期遇周六顺至周一，给付截止取报告十日及收声明后两工作日之晚者；恢复部分按全值另计 | 第十日周六后无假日，周一收、周三为第十四日。签明要件及核实齐，无诈，灾区已领灾补不得兼领。损失分普通与恢复两部分
theorem replacementDelay (standard loss restored : Nat) :
    lossEligible 10 12 2 true false ∧ ¬lossEligible 11 12 2 true false ∧
    ¬lossEligible 10 12 2 true true ∧ ¬lossEligible 10 12 0 true false ∧
    replaceBy 14=14 ∧ replaceBy 8=10 ∧
    (destroyed standard loss restored=min standard (loss+restored) ↔
      restored=0 ∨ loss+restored≤standard) := by
  simp [lossEligible,replaceBy,destroyed]
  omega

abbrev purge (idle old : Nat) := idle≥274 ∧ old≥274
abbrev feeMethod (disaster cash : Bool) :=
  if disaster then 0 else if cash then 1 else 2

--@ 4850 4851 | 换卡费不适用灾卡，有现金须扣现金，无现金才可扣SNAP；账户整体完全无访问及单笔均满二百七十四日才进永久清除门 | 0排本条1现金2可选扣营养款，已决定收费；假设实际访问账户会重置空置天数，存量未花完且已提前三十日通知，不把换卡本身等同访问
theorem accessBeforePurge (age : Nat) (cash : Bool) :
    feeMethod true cash=0 ∧ (feeMethod false cash=2 ↔ cash=false) ∧
    (purge 274 age ∧ ¬purge 273 age ↔ 274≤age) ∧ ¬purge 300 273 := by
  cases cash <;> simp [feeMethod,purge]


abbrev stepSeven (need payment r : Nat) :=
  (10≤r ∧ r<payment) ∨ (r≤need ∧ payment<r) ∨ r<10
abbrev completeStep (tiesBelow : Bool) (payment r : Nat) :=
  if r<10 then 0 else if (if tiesBelow then r≤payment else r<payment) then r else payment

--@ 5138 | TAFDC第七步对非负整元差额、支付标准至少十元，未明列点恰在差额等于支付标准；两种单边补等输出处处相同 | r已向下取整且不超过需要标准，限704.500(A)三项非负文字，非整部法规空白，也不推实际经办漏付
theorem grantBoundary (need payment r : Nat) (h : r≤need) (hmin : 10≤payment) :
    (¬stepSeven need payment r ↔ r=payment) ∧
    completeStep true payment r=completeStep false payment r ∧
    completeStep false payment r=(if r<10 then 0 else min payment r) := by
  simp [stepSeven,completeStep]
  grind

abbrev twoPerson (september rent : Bool) (under19 : Nat) :=
  (if rent then 753 else 713) + (if september then 500*under19 else 0)
abbrev firstSix (wage other : Nat) (full : Bool) := (if full then 0 else (wage-200)/2)+other

--@ 5133 5134 5137 5138 5117 5120 | 以州表二人无租补一子为例，全额豁免与过六个月后半额豁免的差别能让第七步等号点出现或消失，九月同时抬升两表不消除等号 | 两表依.410和.420州公布表2026九月注释输入，非原文内置金额，单一工作者其余收入零，无C项阻却，户收入不超两倍贫困线且合资格
theorem equalAtFullDisregard (sep : Bool) :
    let n := twoPerson sep false 1
    ¬stepSeven n n (n-firstSix 500 0 true) ∧
    stepSeven n n (n-firstSix 500 0 false) ∧
    completeStep false n (n-firstSix 500 0 false)+150=n ∧
    completeStep true n (n-firstSix 500 0 true)=n := by
  cases sep <;> decide

abbrev freshSix (days : Nat) (different blocked : Bool) (income fpl : Nat) :=
  days≥30 ∧ different=true ∧ blocked=false ∧ income≤2*fpl
abbrev workReport (timely provenSerious : Bool) := timely=true ∨ provenSerious=true
abbrev applicationPart (recent good : Bool) (wages : Nat) :=
  if good then (if recent then (wages-200)/2 else wages-200) else wages

--@ 5117 5118 5119 5120 | 曾用尽后结案满三十天重开换雇主可再六个月；申请近四月领过者的半额和二百费用均受无正当事由漏报阻却 | 5118尾部.280首句，漏报限本人或受抚养子女严重疾病已证才有理由，排其他阻却与照护扣除，申请工资超二百且余数偶数，重开尚须户收入门
theorem workCycles (days income fpl k : Nat) (other : Bool) :
    (freshSix days other false income fpl ↔
      days≥30 ∧ other=true ∧ income≤2*fpl) ∧
    ¬freshSix 30 true true 0 fpl ∧
    (workReport false other ↔ other=true) ∧
    applicationPart true true (200+2*k)=k ∧
    applicationPart true false (200+2*k)=applicationPart true true (200+2*k)+200+k ∧
    applicationPart false true (200+2*k)=2*k := by
  simp [freshSix,workReport,applicationPart]
  omega

abbrev historicalEA (months gross : Nat) :=
  let earn := gross-200
  if months<4 then (earn-30)*2/3 else if months<12 then earn-30 else earn
abbrev clientTest (income standard : Nat) := income≤standard

--@ 5117 5121 5122 5138 | EAEDC初四月费用后扣三十及余款三分之一、接八月仅扣三十。跨第四至第五月的财务门差额区间宽度恰等第三份 | 月序从零，连续初领且不用年度重置，未遇C项，只有劳动工资，按704.500(B)核净额，无照护，准备整除三的工资，不把过财务门当成已领
theorem initialFour (k standard : Nat) :
    (clientTest (historicalEA 3 (230+3*k)) standard ∧
      ¬clientTest (historicalEA 4 (230+3*k)) standard ↔ 2*k≤standard ∧ standard<3*k) ∧
    historicalEA 12 (230+3*k)=historicalEA 11 (230+3*k)+30 := by
  simp [clientTest,historicalEA]
  omega

abbrev netRoomer (actual : Bool) (rent utility rentPaid : Nat) :=
  if actual then rentPaid-rent/2-utility/2 else rentPaid-rentPaid/4
abbrev careCap (young roomer : Bool) (cost : Nat) :=
  if roomer then 0 else min cost (if young then 200 else 175)

--@ 5107 5108 5118 | 一名只租房间者标准费用四分之一，租住者实际房租能源各半；实际费用须超过标准，房间收入不能再扣照护 | .210(F)跨九、十页，房租能源均另负担且可核，实际不超收入，无其他费用，另案普通满时工资有权扣且一幼儿满两岁月上限差二十五
theorem singleRoomer (rent utilities cost : Nat) (h : rent+utilities≤400) :
    (netRoomer true (2*rent) (2*utilities) 400 < netRoomer false 0 0 400 ↔
      100<rent+utilities) ∧
    careCap true true cost=0 ∧
    (careCap true false cost=careCap false false cost+25 ↔ 200≤cost) := by
  simp [netRoomer,careCap]
  omega

abbrev childSupportTest (paid other need : Nat) := paid-50+other≤need
abbrev childRoute (receiving : Bool) := if receiving then 1 else 0
abbrev childGrant (base support : Nat) (included : Bool) :=
  if included then base+support else base

--@ 5109 5110 5116 | TAFDC开始领后非同住家长直接付款转税务机关，超过首五十的部分影响资格但不计给付计算；他项恰等需要标准时首五十耗尽才越界 | 同一受领单元儿童当月给付，比较直接付部门路径，路由0申领者1税务机关，排FEP与其他豁免，给付位是计入收入
theorem absentParentExcess (paid need : Nat) :
    childRoute false=0 ∧ childRoute true=1 ∧
    (childSupportTest paid need need ↔ paid≤50) ∧
    childGrant need paid false=need ∧
    (childSupportTest paid 0 need ↔ paid≤need+50) := by
  simp [childRoute,childSupportTest,childGrant]
  omega

abbrev excludeIrregular (quarter : Nat) (predictable : Bool) :=
  quarter<30 ∧ predictable=false
abbrev excludedSource (reverseMortgage : Bool) (age : Nat) (access : Bool) :=
  if reverseMortgage then 60≤age else access=false
abbrev lumpTest (total other need : Nat) := total-600+other≤need

--@ 5113 5114 5115 5116 | TAFDC首六百一次收入排除与季度不规则款三十门不同；满六十住房反向抵押与HUD家庭自足托管金无法使用是另两项独立排除 | 各项独立测试，5114主体为.250，单次非劳动款已核满足.240定义且无其他例外，赠与仅此笔不可预测，未用托管金支反推可取款必计
theorem exclusionEdges (received other need : Nat) (h : other≤need) (canUse : Bool) :
    (lumpTest received other need ↔ received+other≤need+600) ∧
    excludeIrregular 29 false ∧ ¬excludeIrregular 30 false ∧
    excludedSource true 60 canUse ∧ ¬excludedSource true 59 canUse ∧
    (excludedSource false 59 canUse ↔ canUse=false) := by
  simp [lumpTest,excludeIrregular,excludedSource]
  omega

abbrev spouseNet (earned unearned standard : Nat) :=
  earned-200+unearned-standard
abbrev inheritedEA (spouseHere older : Bool) :=
  spouseHere=true ∧ older=true

--@ 5126 5131 5117 | EAEDC老年支同住配偶须入财务单元，非两项目申请或领款配偶同总收入全非劳动与混合收入归算差最多二百，达到上限的条件可刻画 | 工资至少二百，已排非计入项及部门现金为唯一收入，按正部归算，standard为适用外部个人标准，不推配偶入受领单元
theorem spouseComparison (w u s : Nat) (h : 200≤w) :
    inheritedEA true true ∧ ¬inheritedEA false true ∧
    spouseNet 0 (w+u) s≤spouseNet w u s+200 ∧
    (spouseNet 0 (w+u) s=spouseNet w u s+200 ↔ s+200≤w+u) := by
  simp [spouseNet,inheritedEA]
  omega

abbrev grantMember (spouse parent : Bool) := spouse=false ∨ parent=true
abbrev financialMember (required eligible : Bool) := required || eligible
abbrev considerStepparent (gross work needs other alimony : Nat) :=
  gross-(work+needs+other+alimony)
abbrev verifySupport (taxRecord withholding self : Bool) :=
  taxRecord=true ∨ (withholding=true ∧ self=false)

--@ 5110 5111 5129 5130 | 受领人配偶为继亲时非亲生养亲不能进受领单元，仍按超过四扣项部分归算；自营者不能仅凭预扣表证已报税受抚养人数 | 5110尾为.235(A)，同住继亲本人未申请领取、不须入登记单元；月付款、赡养等不重复；不涉及孕妇、可申报未申报者
theorem stepParent (income work needs outside support : Nat) :
    ¬grantMember true false ∧
    (0<considerStepparent income work needs outside support ↔
      work+needs+outside+support<income) ∧
    verifySupport false true false ∧ ¬verifySupport false true true ∧
    verifySupport true false true := by
  simp [grantMember,considerStepparent,verifySupport]
  omega

abbrev determinate (failure undecidable : Bool) := !(failure && undecidable)
abbrev financialLimit (own extra cap : Nat) := own+extra≤cap

--@ 5102 5124 5125 5127 | 受领单元成员必入登记单元，因一般非财务缺件而排受领仍须登记者收入可使余户越限；拒证致财务不可定则整户不过 | TAFDC已锁定必入且不属.305(A)(5)排除的单人，假设财务可定时按已核净额，非推一切户员均入登记
theorem membershipAsymmetry (own extra cap : Nat) (h : own≤cap) :
    financialMember false true=true ∧ financialMember true false=true ∧
    financialMember false false=false ∧ determinate true true=false ∧
    determinate true false=true ∧
    (¬financialLimit own extra cap ↔ cap-own<extra) := by
  simp [financialMember,determinate,financialLimit]
  omega

abbrev minorSeparate (siblingInParentUnit : Bool) := !siblingInParentUnit
abbrev parentShare (gross fpl : Nat) (step : Bool) :=
  if step then 0 else gross-2*fpl

--@ 5112 5128 | 同住未成年家长在父母受领单元已有受抚同胞时不能另立，普通可另立也不能免除超两倍贫困线的父母收入归算，继父母除外 | 未满十八与自己受抚孩子、父母同住，亲生家长可核，计算贫困线人数排少年和其孩子，排其他不合格原因
theorem teenagerSeparate (gross fpl : Nat) :
    minorSeparate true=false ∧ minorSeparate false=true ∧
    (parentShare gross fpl true=parentShare gross fpl false ↔ gross≤2*fpl) := by
  simp [minorSeparate,parentShare]
  omega

abbrev nonmonthlyMatch (current frequency : Bool) := current=true ∧ frequency=true
abbrev paymentConverted (semi : Bool) (n : Nat) := if semi then 2000*n else 2167*n

--@ 5107 5122 5123 | 非劳动款非月付经转引月化，电脑核对须当前数额和频次，等额半月与双周两次并不等价 | .290(A)在5122尾，取最近两笔同额，千倍表示，不外推净发额，排专门折算
theorem paymentTiming (n : Nat) (known : Bool) :
    (nonmonthlyMatch true known ↔ known=true) ∧ ¬nonmonthlyMatch false true ∧
    paymentConverted false n=paymentConverted true n+167*n ∧
    (paymentConverted false n=paymentConverted true n ↔ n=0) := by
  simp [nonmonthlyMatch,paymentConverted]
  omega

abbrev restHome (licensed institutionLetter personal : Bool) (assets : Nat) :=
  licensed=true ∧ institutionLetter=true ∧ personal=true ∧ assets≤2000
abbrev equityShare (jointProof : Bool) (accessible : Bool) (quarter : Nat) :=
  if accessible then (if jointProof then quarter else 2*quarter) else 0

--@ 5103 5104 5105 5135 5136 | EAEDC持牌休养院属E，须本人及院方书证；可用非自住房屋两人共有，四分之一份额获证或按对半推定改变两千资产门恰在特定区间 | 只一人入登记单元，净权益已减留置且整四倍，其他资产零，签日齐。不可用因诉讼时两种份额同排
theorem restHomeAsset (q : Nat) :
    (restHome true true true (equityShare true true q) ∧
      ¬restHome true true true (equityShare false true q) ↔ 1000<q ∧ q≤2000) ∧
    equityShare true false q=equityShare false false q ∧
    ¬restHome true false true 0 ∧ ¬restHome true true false 0 := by
  simp [restHome,equityShare]
  omega

abbrev rebutTransfer (saved monthly : Nat) := saved≥12*monthly
abbrev concurrently (taf ea : Bool) := (taf || ea,ea || taf)

--@ 5105 5106 | 申请前十二月内低价转收入，可用另有十二月生活医疗资源反驳，余款比六个月历史总额的两倍少一即过不了本反驳门；两项目任一已因此定失格另一同时失格 | 仅该反驳途径，六个月等额，含应扶养者，未违法，不据反驳失败自行判定失格或计算持续期
theorem mirroredTransfer (saved cost : Nat) :
    (rebutTransfer saved cost ↔ 2*(6*cost)≤saved) ∧
    concurrently true false=(true,true) ∧ concurrently false true=(true,true) ∧
    concurrently false false=(false,false) := by
  simp [rebutTransfer,concurrently]
  omega


abbrev assetGL (licensedRest : Bool) (d : Nat) := licensedRest=true ∧ 2000<d
abbrev assetCMR (licensedRest assisted : Bool) (d : Nat) :=
  (licensedRest=true ∨ assisted=true) ∧ 2000<d

--@ 32904 5103 5135 | 法定一般不得据资产拒绝、特列第111章持牌休养院超两千，与规章E双类别金额门的差异精确在只有辅助居住而非持牌休养院且超额 | 比拒绝触发文字，同一人单户、无资产收益、均可计，无其他事由；辅助居住社区与许可证独立事实，不裁二类实际外延或规章有效性
theorem assetScope (rest assisted : Bool) (d : Nat) :
    (¬assetGL rest d ∧ assetCMR rest assisted d ↔
      rest=false ∧ assisted=true ∧ 2000<d) ∧
    (assetGL true d ↔ assetCMR true assisted d) ∧ ¬assetCMR true true 2000 := by
  cases rest <;> cases assisted <;> simp [assetGL,assetCMR]

abbrev incomeRetained (d : Nat) := min d 60 + (60-d)
abbrev placementBar (stateRun licensed : Bool) := stateRun=false ∧ licensed=false

--@ 32901 32906 | 非州办须持牌机构安置禁令与机构内六十元个人保留门分别判断；月收入不足补差，超过只问首六十，均合六十 | 合格EAEDC、未维持自己住所、已获持牌护理院照料；另案不许可指第111章依法须证未证，不据无禁令推出有资格
theorem institutionalFloor (d : Nat) :
    incomeRetained d=60 ∧ (0<60-d ↔ d<60) ∧
    placementBar false false ∧ ¬placementBar true false ∧ ¬placementBar false true := by
  simp [incomeRetained,placementBar]
  omega

abbrev employmentDenial (wilful cause illness childExcept : Bool) :=
  wilful=true ∧ cause=false ∧ illness=false ∧ childExcept=false
abbrev childAgeExemption (age : Nat) (otherParentExempt : Bool) :=
  age<3 ∧ otherParentExempt=false

--@ 32903 | 两亲一名未满三岁受扶养子女只免一亲，另一亲无正当理由故意拒适当工作原则仍受限，疾病所致和未成年人的资格另受保障 | 已领、可就业、非118A，仅本条效果，家庭已确定豁免分配；未把报告记录义务漏报等同拒绝职位
theorem employmentCarveout (age : Nat) (illness : Bool) :
    (childAgeExemption age false ↔ age≤2) ∧ ¬childAgeExemption age true ∧
    (employmentDenial true false illness false ↔ illness=false) ∧
    ¬employmentDenial true false false true ∧ ¬employmentDenial true true false false := by
  simp [childAgeExemption,employmentDenial]
  omega

abbrev immigrationBar (citizen lpr permanentColor : Bool) :=
  citizen=false ∧ lpr=false ∧ permanentColor=false
abbrev otherProgramBar (vet family unemployment : Bool) :=
  vet=true ∨ family=true ∨ unemployment=true

--@ 32904 32905 | 合法永久居民或以法的外观永久居住可不触身份排除，仍须逐项排除退伍、儿童援助和失业补偿资格 | 只问两项成文门，vet等为具备法定资格非实际领取，非公民、无退伍资格，联邦移民分类与其他法源另核
theorem independentBars (lpr color family unemployment : Bool) :
    (¬immigrationBar false lpr color ∧ ¬otherProgramBar false family unemployment ↔
       (lpr=true ∨ color=true) ∧ family=false ∧ unemployment=false) := by
  cases lpr <;> cases color <;> cases family <;> cases unemployment <;> decide

abbrev forfeiture18 (bank request refusal falseReply : Bool) :=
  if bank=true ∧ request=true ∧ (refusal=true ∨ falseReply=true) then 500 else 0
abbrev forfeiture117A (bank creditUnion request refusal falseReply : Bool) :=
  if (bank=true ∨ creditUnion=true) ∧ request=true ∧
      (refusal=true ∨ falseReply=true) then 50 else 0

--@ 19438 32909 | 同为118章申请人向储蓄银行司库调查，两个没收额同时触发的精确门及十倍差；只属信用合作社时第二清单额外明列 | 假定同一有效部门官员签署书请并点名，request作该前提开关；拒绝为无理拒告存额，虚假须故意，未判兼并、排他或双罚
theorem bankRequest (request refusal falseReply : Bool) :
    (forfeiture18 true request refusal falseReply=500 ∧
      forfeiture117A true false request refusal falseReply=50 ↔
      request=true ∧ (refusal=true ∨ falseReply=true)) ∧
    forfeiture18 true request refusal falseReply=
      10*forfeiture117A true false request refusal falseReply ∧
    forfeiture18 false true true false=0 ∧ forfeiture117A false true true true false=50 := by
  cases request <;> cases refusal <;> cases falseReply <;> decide

abbrev fraudAccess (admin bsi : Bool) := admin=true ∨ bsi=true
abbrev referralBoth (suspect integrity bsi : Bool) := suspect=true → integrity=true ∧ bsi=true
abbrev warrantCall (felony requested : Bool) := felony=true ∧ requested=true

--@ 19435 19464 19467 | 识别可疑须转两处，反欺诈查阅保留不等于对外公布名单；重罪令协议项具体信息另以请求为条件 | 限直接相关使用与BSI反欺诈访问，非公开名单，重罪对象为公共资助给付受领人，有权机关要求及时解决令状，仅必要信息，不排其他保密法
theorem narrowDisclosure (asked : Bool) :
    fraudAccess false true ∧ ¬fraudAccess false false ∧
    ¬referralBoth true true false ∧ ¬referralBoth true false true ∧
    (warrantCall true asked ↔ asked=true) ∧ ¬warrantCall false true := by
  simp [fraudAccess,referralBoth,warrantCall]

abbrev reviewPrerequisites (socialTitle admin aging : Bool) :=
  admin=true ∧ (socialTitle=true → aging=true)
abbrev changeReport (alter benefit : Bool) (days : Nat) :=
  alter=true ∧ benefit=false → days≥60
abbrev departmentReports (annual federalNeeded federalSent : Bool) (monthly : Nat) :=
  annual=true ∧ monthly=12 ∧ (federalNeeded=true → federalSent=true)

--@ 19434 19441 32932 | 有利受领人的资格变更解除两院提前六十日报告门不解除指定联邦项目事前送审；年度报告、按月支出附凭证认证和必要联邦报告互不替代 | 整年十二个不同月份均须报，年度限按时，必要联邦报告按118章旧称文字，送审须在30A通知前，六十日作最少提前期读法
theorem separateReports (days : Nat) (aging : Bool) :
    (changeReport true false days ↔ 60≤days) ∧ changeReport true true 10 ∧
    (reviewPrerequisites true true aging ↔ aging=true) ∧
    ¬departmentReports true true false 12 ∧ ¬departmentReports true true true 11 ∧
    departmentReports true false false 12 := by
  simp [changeReport,reviewPrerequisites,departmentReports]

abbrev furniture (evicted furnished short checked needs : Bool) :=
  evicted=true ∧ furnished=true ∧ short=true ∧ checked=true ∧ needs=true
abbrev furnitureRecovery (unemployed missing later : Bool) :=
  (unemployed=true ∨ missing=true) ∧ later=true
abbrev arrearsCap (deduction budget : Nat) := 20*deduction≤budget
abbrev purchase (approval noRental produces : Bool) :=
  approval=true ∧ noRental=true ∧ produces=false

--@ 19442 19444 | 非紧急逐出配家具住房且缺必需品，社工核查主管确认后可授权。父失业或下落不明后获知有酬另生偿还；超预算欠款扣回另限百分之五 | 家具款依118章且已发，两种追缴分立，另一例为已定超预算垫付、联邦允许、预算整二十倍，无自动批准
theorem furnitureProgram (later : Bool) (k paid : Nat) :
    furniture true true true true true ∧ ¬furniture true true true true false ∧
    (furnitureRecovery false true later ↔ later=true) ∧
    (arrearsCap paid (20*k) ↔ paid≤k) := by
  simp [furniture,furnitureRecovery,arrearsCap]
  omega

abbrev repaymentLien (agreed ordered : Bool) (elapsed : Nat) :=
  (agreed=true ∨ ordered=true) ∧ elapsed<6
abbrev saleEffective (attached registered : Bool) := attached=true ∧ registered=true
abbrev supportAction (lastEA lastSS now : Nat) := now<max lastEA lastSS+6

--@ 19454 32907 | BSI调查返还普通不动产留置成立与对抗买方须分开，未续期六年外留置不存；117A费用诉讼另看最后领该章或118A时间，后续领款能使两窗异步 | 独立测试，不以一程序替代另一程序；年数为周年内非端点、留置未清且无其他提前消灭，非受保护证券，合同请求属无权获支持
theorem collectionWindows (year : Nat) :
    repaymentLien false true 2 ∧ ¬saleEffective true false ∧ saleEffective true true ∧
    (¬repaymentLien true false year ∧ supportAction 0 3 year ↔ 6≤year ∧ year<9) := by
  simp [repaymentLien,saleEffective,supportAction]

abbrev homeLien (aid price : Nat) := min aid price

--@ 19446 | 有合适可租房或拟购收益房均挡购房授权；批准并实际购得后留置限购房援助，非整价 | 仅授权门，援助正且不超价，未核其他取得成本，不把行政裁量作必购
theorem homeLimit (aid price : Nat) (h : aid≤price) (rentalFailure : Bool) :
    (purchase true rentalFailure false ↔ rentalFailure=true) ∧
    ¬purchase true true true ∧ homeLien aid price=aid ∧
    (homeLien aid price=price ↔ price=aid) := by
  simp [purchase,homeLien]
  omega

abbrev notifyIVD (support benefits : Nat) (stopped : Bool) :=
  if benefits<support then true else stopped
abbrev payrollInquiry (monthGap : Nat) (reason : Bool) := reason=true ∧ 4≤monthGap

--@ 19447 32926 | 追缴扶养超月补时拟终止即通知IV-D，其他原因实际终止时通知。对可能雇主同一人查询另须四个月间隔且有理由 | 固定拟终止并已告当事人持续服务权；等额按其他原因真有拟终止，月数为足月，无其他查询，已具法定扶养关系
theorem supportEnforcementInfo (collected benefit gap : Nat) :
    (notifyIVD collected benefit false≠notifyIVD collected benefit true ↔ collected≤benefit) ∧
    (payrollInquiry gap true ↔ 4≤gap) ∧ ¬payrollInquiry gap false := by
  simp [notifyIVD,payrollInquiry]

abbrev reviewProtection (frequent belief : Bool) := frequent=false ∧ belief=false
abbrev swornEvidence (sworn sole otherPossible : Bool) :=
  sworn=true ∧ (otherPossible=true → sole=false)
abbrev applicationBar (knowingFalse fraud : Bool) := knowingFalse=true ∨ fraud=true

--@ 19448 32912 | 可另取证时即便宣誓也不得单独凭自述；明知虚陈或欺诈企图另挡该次申请，复核仅未复证时不常变且无合理变化信念不得停 | TAFDC固定，非频繁变化依部门指定，仅认证据和本次申请，未认续助必然或永久排除
theorem swornNotSufficient (frequent belief : Bool) :
    ¬swornEvidence true true true ∧ swornEvidence true true false ∧
    ¬swornEvidence false false false ∧ applicationBar false true ∧ applicationBar true false ∧
    (reviewProtection frequent belief ↔ ¬(frequent=true ∨ belief=true)) := by
  cases frequent <;> cases belief <;> decide

abbrev afterWRE (wage : Nat) := wage-200
abbrev sidePay (before increase : Nat) (prior : Bool) := if prior then increase else before+increase
abbrev lossTerminationGround (days : Nat) (cause sent : Bool) :=
  cause=false ∧ (sent=false ∨ 10<days)

--@ 19476 | 已有资格者第三方损失偿付只返因果增量，无资格者按事后总额，差额等于其他部分；启动诉讼十历日不书告无正当事由可构成停助理由 | 事后总额含给本人及法定扶养对象，第三方给付充足，无其他补偿调整，before为事后非增量，不处理优先受偿
theorem increaseOnly (base increase days : Nat) :
    sidePay base increase false=base+sidePay base increase true ∧
    (sidePay base increase false=sidePay base increase true ↔ base=0) ∧
    (lossTerminationGround days false true ↔ days>10) ∧
    ¬lossTerminationGround days true false := by simp [sidePay,lossTerminationGround]

--@ 19465 5117 5120 5137 | 法定二百费用和规章全额劳动排除，在只看单人劳动净额时先扣再排与直接全排恒等；两者分别单用只在工资至多二百相同 | 固定规章全额分支及资格，工资不少于零，余数按零截，未用负余额抵其他人或其他收入，不评判规章对其他人员限制
theorem fullExpenseNeutral (wage : Nat) :
    afterWRE wage-afterWRE wage=wage-wage ∧
    (afterWRE wage=wage-wage ↔ wage≤200) := by
  simp [afterWRE]
  omega

abbrev oldOffense (knowledge misuse diversion : Bool) :=
  knowledge=true ∧ (misuse=true ∨ diversion=true)
abbrev revisedOffense (knowledge misuse diversion theft : Bool) :=
  knowledge=true ∧ (misuse=true ∨ diversion=true ∨ theft=true)

--@ 19481 | 2025年八月五日新增偷取分支，命中集合扩大恰在明知且新分支成立而旧二支都不命中；若事实域中新支蕴含旧支则全域不变 | misuse为未经授权持有等完整二支，diversion为完整一支，theft为三支全部要件。不独立断言这种旧支均不成立事实实际存在
theorem addedClause (knowledge misuse diversion theft : Bool) :
    (revisedOffense knowledge misuse diversion theft ∧ ¬oldOffense knowledge misuse diversion ↔
      knowledge=true ∧ theft=true ∧ misuse=false ∧ diversion=false) ∧
    ((theft=true → misuse=true ∨ diversion=true) →
      (revisedOffense knowledge misuse diversion theft ↔ oldOffense knowledge misuse diversion)) := by
  cases knowledge <;> cases misuse <;> cases diversion <;> cases theft <;> decide

abbrev penaltyPair (food item : Nat) :=
  (decide (food<250 ∨ item<250),decide (250≤food ∨ 250≤item))
abbrev combinable (n months gov : Nat) := 2≤n ∧ months<6 ∧ gov=0

--@ 19481 19482 | 个人两档按补助与物品价值各用或，跨两侧则两文字门都命中；两次六月内可并不必并，政府执行机构排组织支，个人并后补助总额二百五十触高档 | 美元，明确两值均有且可比时作文义测试。无前科，月序严格内部，gov非零指法定政府排除，非断言实际交易两值独立、双重处罚或组织用个人档
theorem crossedValue (food item : Nat) :
    (penaltyPair food item=(true,true) ↔
      (food<250 ∧ 250≤item) ∨ (item<250 ∧ 250≤food)) ∧
    combinable 2 5 0 ∧ ¬combinable 2 5 1 ∧ 120+130≥250 := by
  simp [penaltyPair,combinable]
  omega


abbrev travelRestriction (interstate recreational excepted aware : Bool) :=
  interstate=true ∧ recreational=true ∧ excepted=false ∧ aware=true
abbrev ownerFine (prior dollars : Nat) :=
  if prior=0 then dollars≤500 else if prior=1 then 500≤dollars ∧ dollars≤2500 else 2500≤dollars
abbrev registerNotice (hotline : Bool) (registers lists : Nat) :=
  hotline=true ∧ registers=lists

--@ 19478 19479 19483 | 明知直接现金卡购纯跨州休闲服务受禁，获准探视等排除；知情店主罚额首二次交于五百，二三次交于两千五百。商户张贴热线仍须逐台禁购清单 | 只看5I(b)与5J(a)明确交叉，不将禁交易地点替成禁产品，也不推实际处罚。清单数按不同收银机计，现行期排旧版
theorem storeObligations (d : Nat) :
    travelRestriction true true false true ∧ ¬travelRestriction true true true true ∧
    (ownerFine 0 d ∧ ownerFine 1 d ↔ d=500) ∧
    (ownerFine 1 d ∧ ownerFine 2 d ↔ d=2500) ∧ ¬registerNotice true 3 2 := by
  simp [travelRestriction,ownerFine,registerNotice]
  omega

abbrev matchingAdmin (total dta partner : Nat) :=
  20*dta≤total-3000000 ∧ 20*partner≤total-3000000-dta

--@ 19455 | 就业培训配比先留三百万，部门上限取满再给唯一合资格机构，其管理费按余款百分之五，两级合计不超过扣预留后百分之九点七五 | 经费充足，年度余款为四百倍，两方管理费均合规，已申请且不替换旧服务，不推实拨
theorem matchingCaps (n dta partner : Nat) :
    matchingAdmin (3000000+400*n) (20*n) (19*n) ∧
    (matchingAdmin (3000000+400*n) dta partner → dta+partner≤39*n) := by
  simp [matchingAdmin]
  omega

abbrev educationDuty (funded receiving : Bool) (age : Nat) :=
  funded=true ∧ receiving=true ∧ 14≤age
abbrev areaAlternative (access branch office outreach published : Bool) :=
  (access=false → branch=true ∨ office=true ∨ outreach=true) ∧
  (office=true ∨ outreach=true → published=true)

--@ 19456 19469 | 交通不便可用分支、办公时间或外展，外展须公布；有经费时TAFDC家长子女满十四另受无债升学辅导，不以外展替代 | 交通不便指不能合理抵达管辖办公室，发布包括另行公开，辅导仅问特定年龄支
theorem outreachAndAdvice (age : Nat) :
    areaAlternative false true false false false ∧ ¬areaAlternative false false false true false ∧
    areaAlternative false false false true true ∧
    (educationDuty true true age ↔ 14≤age) ∧ ¬educationDuty false true age := by
  simp [areaAlternative,educationDuty]

abbrev headQualified (experience human : Nat) (graduate : Bool) :=
  10≤experience ∨ (8≤experience ∧ 3≤human) ∨ (graduate=true ∧ 5≤experience ∧ 2≤human)
abbrev assistantSeats (n : Nat) (similar alternative : Bool) :=
  n≤4 ∧ (similar=true ∨ alternative=true)

--@ 19457 19468 | 具指定研究生学位只在五至九年总资历、至少两年人服且未满足八加三时改变专员资历门；助理最多四人可另以适当培训资历 | 均已有认可四年制毕业，人服属管理资历内，助理可替代资历已认定，任命主体、批准另审
theorem officeQualifications (total human : Nat) :
    (headQualified total human true ∧ ¬headQualified total human false ↔
      5≤total ∧ total≤9 ∧ 2≤human ∧ (total≤7 ∨ human=2)) ∧
    assistantSeats 4 false true ∧ ¬assistantSeats 5 true true := by
  simp [headQualified,assistantSeats]
  omega

abbrev staffRules (office institution federal : Bool) :=
  office=false ∧ (institution=false ∨ federal=true)
abbrev restorePrevious (publicEmployee office : Bool) := publicEmployee && office

--@ 19486 19487 | 高级职位本身排普通公务员规则仍可保公职原岗恢复；机构列举例外遇联邦拨款强制适用则回归 | office只指专员、副及助理，无联邦条件。另案机构护理岗联邦条件指确要求适用，排30章7节；恢复限原公职及任期终止
theorem restoreAfterOffice (federal : Bool) :
    ¬staffRules true false false ∧ restorePrevious true true=true ∧
    restorePrevious false true=false ∧
    (staffRules false true federal ↔ federal=true) ∧ staffRules false false false := by
  simp [staffRules,restorePrevious]

abbrev areaBoard (count third : Nat) :=
  15≤count ∧ count≤30 ∧ count=3*third
abbrev revokeAfter (hearing : Bool) (days : Nat) := hearing=true ∧ 30≤days

--@ 19485 | 社区委员会初次三档等分任期，只能十五至三十中的三倍数；后续提名各类至少两倍，四类最低提名席合计十四 | 等分精确不舍入，后续四类名额分别二二二一，按类别格计不推候选人互斥
theorem thirds (n : Nat) :
    ((∃ k, areaBoard n k) ↔ 15≤n ∧ n≤30 ∧ n%3=0) ∧
    2*2+2*2+2*2+2*1=14 := by
  simp [areaBoard]
  intro low high
  constructor
  · rintro ⟨k, h⟩
    omega
  · intro h
    exact ⟨n/3, by omega⟩

--@ 19453 | 家政认证七任命席中五席来自二十六人名单，余二消费者须用长者名单；撤销先听证且书告后至少三十日 | 不将理事会全体和任命席等同，不裁临时认证，候选类别数只算名额
theorem accreditation (seniors days : Nat) :
    3+3+20=26 ∧ (1+1+3+seniors=7 ↔ seniors=2) ∧
    (revokeAfter true days ↔ 30≤days) ∧ ¬revokeAfter false days := by
  simp [revokeAfter]
  omega

end MA.Rights57
#print axioms MA.Rights57.categoriesNotAdded
#print axioms MA.Rights57.transferBeforeFiling
#print axioms MA.Rights57.monthlyCentGate
#print axioms MA.Rights57.timingAndResidence
#print axioms MA.Rights57.reviewAndReporting
#print axioms MA.Rights57.designatedPayee
#print axioms MA.Rights57.decisionsSeparate
#print axioms MA.Rights57.twoAdministrationModes
#print axioms MA.Rights57.indexedBlindRate
#print axioms MA.Rights57.ruleVsDisclosure
#print axioms MA.Rights57.specialGrantCaps
#print axioms MA.Rights57.restHomeGap
#print axioms MA.Rights57.blindMedicalVoucher
#print axioms MA.Rights57.separateVendorWindows
#print axioms MA.Rights57.demandSurvives
#print axioms MA.Rights57.recoveryNotClosure
#print axioms MA.Rights57.complaintChannels
#print axioms MA.Rights57.untouchedTransfer
#print axioms MA.Rights57.referralNotRecovery
#print axioms MA.Rights57.closedDebtGate
#print axioms MA.Rights57.thirtyOrSixty
#print axioms MA.Rights57.methodNotAmount
#print axioms MA.Rights57.suspicionNotVerdict
#print axioms MA.Rights57.noticeGap
#print axioms MA.Rights57.specialClock
#print axioms MA.Rights57.priorWaiver
#print axioms MA.Rights57.staggeredBars
#print axioms MA.Rights57.reverseDisqualification
#print axioms MA.Rights57.paymentWithoutExit
#print axioms MA.Rights57.depositSanction
#print axioms MA.Rights57.inactiveCash
#print axioms MA.Rights57.checkForms
#print axioms MA.Rights57.returnedCheck
#print axioms MA.Rights57.threeRentRoutes
#print axioms MA.Rights57.oneMonthNotTwo
#print axioms MA.Rights57.utilitiesWithinGrant
#print axioms MA.Rights57.sameDayNotice
#print axioms MA.Rights57.qcNotDocumentsAlone
#print axioms MA.Rights57.appropriationAndMerits
#print axioms MA.Rights57.fileNotApprove
#print axioms MA.Rights57.secondAppointment
#print axioms MA.Rights57.pendingOfficeMove
#print axioms MA.Rights57.immediateFood
#print axioms MA.Rights57.differentDelays
#print axioms MA.Rights57.stepInDeadline
#print axioms MA.Rights57.cureTwoPeriods
#print axioms MA.Rights57.reviewModal
#print axioms MA.Rights57.reviewCure
#print axioms MA.Rights57.contactConsent
#print axioms MA.Rights57.doctorSequence
#print axioms MA.Rights57.jobPaths
#print axioms MA.Rights57.provisionalNumber
#print axioms MA.Rights57.electOneProgram
#print axioms MA.Rights57.veteransChoice
#print axioms MA.Rights57.insuranceTiming
#print axioms MA.Rights57.supportInformation
#print axioms MA.Rights57.abandonmentScope
#print axioms MA.Rights57.retainedFunds
#print axioms MA.Rights57.sixtyDayWork
#print axioms MA.Rights57.twoPauses
#print axioms MA.Rights57.sanctionUnits
#print axioms MA.Rights57.independentLiving
#print axioms MA.Rights57.rehabilitationPath
#print axioms MA.Rights57.evidenceDuration
#print axioms MA.Rights57.snaProjectionExact
#print axioms MA.Rights57.snaJointExact
#print axioms MA.Rights57.snaOtherGate
#print axioms MA.Rights57.documentsByProgram
#print axioms MA.Rights57.verificationNotReporting
#print axioms MA.Rights57.constantCare
#print axioms MA.Rights57.caretakerTEMP
#print axioms MA.Rights57.shelterStatement
#print axioms MA.Rights57.healthBridge
#print axioms MA.Rights57.expenseTwoClocks
#print axioms MA.Rights57.askAndCount
#print axioms MA.Rights57.moveNotRent
#print axioms MA.Rights57.childVisitCutoff
#print axioms MA.Rights57.requestedInfant
#print axioms MA.Rights57.ownTraining
#print axioms MA.Rights57.attendanceException
#print axioms MA.Rights57.educationalSupport
#print axioms MA.Rights57.communityHours
#print axioms MA.Rights57.resumeWork
#print axioms MA.Rights57.trackingNotEligibility
#print axioms MA.Rights57.oneSeatException
#print axioms MA.Rights57.fixedPersonalCredit
#print axioms MA.Rights57.residenceBeforeAssets
#print axioms MA.Rights57.applyWithoutAnother
#print axioms MA.Rights57.separateTreatyCondition
#print axioms MA.Rights57.historicalSpouse
#print axioms MA.Rights57.replacementAges
#print axioms MA.Rights57.highPaidPartTime
#print axioms MA.Rights57.studentParentGap
#print axioms MA.Rights57.infantSNAP
#print axioms MA.Rights57.accessibleEquity
#print axioms MA.Rights57.transferSchedule
#print axioms MA.Rights57.certaintyBeforeCounting
#print axioms MA.Rights57.specialGrossLimit
#print axioms MA.Rights57.installments
#print axioms MA.Rights57.deniedFirstMonth
#print axioms MA.Rights57.prorationException
#print axioms MA.Rights57.frequencyConversion
#print axioms MA.Rights57.supportPaidReceived
#print axioms MA.Rights57.currentBill
#print axioms MA.Rights57.medicalGuard
#print axioms MA.Rights57.shelterAndMedical
#print axioms MA.Rights57.centBeforeCeiling
#print axioms MA.Rights57.migrantFarm
#print axioms MA.Rights57.schoolCalendar
#print axioms MA.Rights57.managingRent
#print axioms MA.Rights57.farmingLoss
#print axioms MA.Rights57.reviewLists
#print axioms MA.Rights57.educationalAge
#print axioms MA.Rights57.accountPurpose
#print axioms MA.Rights57.expeditedStillVerify
#print axioms MA.Rights57.contactException
#print axioms MA.Rights57.claimAfterLetter
#print axioms MA.Rights57.replacementDelay
#print axioms MA.Rights57.accessBeforePurge
#print axioms MA.Rights57.grantBoundary
#print axioms MA.Rights57.equalAtFullDisregard
#print axioms MA.Rights57.workCycles
#print axioms MA.Rights57.initialFour
#print axioms MA.Rights57.singleRoomer
#print axioms MA.Rights57.absentParentExcess
#print axioms MA.Rights57.exclusionEdges
#print axioms MA.Rights57.spouseComparison
#print axioms MA.Rights57.stepParent
#print axioms MA.Rights57.membershipAsymmetry
#print axioms MA.Rights57.teenagerSeparate
#print axioms MA.Rights57.paymentTiming
#print axioms MA.Rights57.restHomeAsset
#print axioms MA.Rights57.mirroredTransfer
#print axioms MA.Rights57.assetScope
#print axioms MA.Rights57.institutionalFloor
#print axioms MA.Rights57.employmentCarveout
#print axioms MA.Rights57.independentBars
#print axioms MA.Rights57.bankRequest
#print axioms MA.Rights57.narrowDisclosure
#print axioms MA.Rights57.separateReports
#print axioms MA.Rights57.furnitureProgram
#print axioms MA.Rights57.collectionWindows
#print axioms MA.Rights57.homeLimit
#print axioms MA.Rights57.supportEnforcementInfo
#print axioms MA.Rights57.swornNotSufficient
#print axioms MA.Rights57.increaseOnly
#print axioms MA.Rights57.fullExpenseNeutral
#print axioms MA.Rights57.addedClause
#print axioms MA.Rights57.crossedValue
#print axioms MA.Rights57.storeObligations
#print axioms MA.Rights57.matchingCaps
#print axioms MA.Rights57.outreachAndAdvice
#print axioms MA.Rights57.officeQualifications
#print axioms MA.Rights57.restoreAfterOffice
#print axioms MA.Rights57.thirds
#print axioms MA.Rights57.accreditation
