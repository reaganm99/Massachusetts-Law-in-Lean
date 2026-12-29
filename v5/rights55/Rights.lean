import Std
namespace MA.Rights55

/- I. Civil rights, delegation and jurisdiction. Restrict the shield-law
   comparator to the (a)-(f) snapshot. Its alias is not a second statute. -/
abbrev licensedCare (licensed here permitted belowStandard discriminatory : Bool) :=
  licensed=true ∧ here=true ∧ permitted=true ∧ belowStandard=false ∧ discriminatory=false
abbrev outsideSuit (outside filed enforced anyMApart deters : Bool) :=
  outside=true ∧ (filed=true ∨ enforced=true) ∧ anyMApart=true ∧ deters=true
abbrev shieldSuit (care action : Prop) (aggrieved interference equivalentMA : Bool)
    (years : Nat) :=
  care ∧ action ∧ aggrieved=true ∧ interference=true ∧ equivalentMA=false ∧ years≤3

--@ 18908 | 对境外州诉讼已有州内行为片段且影响受保护服务，§11I½(d)仍受(f)本州同类诉因排除和三年限制，原告不必是公权主体 | 固定(a)至(f)文本，州内持照提供者且行为合法，已实施诉讼，无时效中止，按完整周年，不裁断联邦先占或跨州执行
theorem equivalentClaim (ma : Bool) (years : Nat) :
    (shieldSuit (licensedCare true true true false false)
      (outsideSuit true true false true true) true true ma years ↔
        ma=false ∧ years≤3) ∧
    ¬licensedCare true true true true false ∧ ¬licensedCare true true true false true ∧
    outsideSuit true false true true true ∧ ¬outsideSuit true true false false true := by
  simp [shieldSuit, licensedCare, outsideSuit]

abbrev forumGate (longArm filed pending served constitutional : Bool) :=
  longArm=true ∨ (filed=true ∧ pending=true ∧ served=true) ∨ constitutional=true
abbrev quashGround (unreasonable oppressive publicPolicy : Bool) :=
  unreasonable=true ∨ oppressive=true ∨ publicPolicy=true

--@ 18908 | 只有本州旧案这一管辖联结时须在案件或上诉未终结期间送达；申请撤销相关传票的三种理由为选择关系 | (d)(e)仅核条文门槛，排除(f)，constitutional表示另有宪法允许路径，不推送达可克服宪法限制或当然获准
theorem processWhilePending (a s : Bool) :
    (forumGate false true a s false ↔ a=true ∧ s=true) ∧
    forumGate true false false false false ∧ forumGate false false false false true ∧
    quashGround false true false ∧ quashGround false false true ∧
    ¬quashGround false false false := by simp [forumGate, quashGround]

abbrev civilDefense (eligible filed civilRights otherWrong duties : Bool) :=
  eligible=true ∧ filed=true ∧ (civilRights=true ∨ otherWrong=true) ∧ duties=true
abbrev civilSettlement (defense : Prop) (damagesFinding : Bool) :=
  defense ∧ damagesFinding=true

--@ 18951 | 卫生人服体系适格职员被单诉民权侵害，书面请求且调查认定履职即触发接管抗辩；和解另须损害请求成立的认定 | 限因所列机构运作引起的诉讼，适用时和解仍是裁量，未推违法或赔款由州承担
theorem defenseNotSettlement (filed duties : Bool) :
    (civilDefense true filed true false duties ↔ filed=true ∧ duties=true) ∧
    ¬civilDefense false true true false true ∧
    ¬civilSettlement (civilDefense true true true false true) false ∧
    civilSettlement (civilDefense true true false true true) true := by
  simp [civilDefense, civilSettlement]

abbrev agOffice (bar otherEarned : Bool) := bar=true ∧ otherEarned=false
abbrev assistantBudget (pay appropriation : Nat) := pay ≤ appropriation
abbrev acting (vacant disabled firstAvailable : Bool) :=
  (vacant=true ∨ disabled=true) ∧ firstAvailable=true
abbrev actingPower (urgent appoints : Bool) := urgent=true ∧ appoints=false
abbrev directorAppointment (assistant designated : Bool) := assistant=true ∧ designated=true
abbrev divisionStaff (needed approved : Bool) := needed=true ∧ approved=true

--@ 18895 18924 | 正任总检察长须为本州律师且不得有其他劳动所得，纯被动收入不触发；部门聘任工资总额与个人法定基薪分开 | 仅核财务和资格的列明条件，工资总额以拨款口径计，不将法定双年调整计作外部劳动收入
theorem compensation (a n : Nat) :
    agOffice true false ∧ ¬agOffice true true ∧ ¬agOffice false false ∧
    (assistantBudget (a+n) a ↔ n=0) := by simp [agOffice, assistantBudget]; omega

--@ 18924 18940 18898 | 缺位时助理续任不等于首席代行者可紧急任命新人；民权处负责人另须获指定且有助理检察长身份，处内用人另需批准 | 取代行末句限制并将指定现有负责人和新任命分开，不裁定指定是否构成任命
theorem noEmergencyHire :
    acting true false true ∧ acting false true true ∧ ¬acting true false false ∧
    ¬actingPower true true ∧ ¬actingPower false false ∧ actingPower true false ∧
    directorAppointment true true ∧ ¬directorAppointment false true ∧
    ¬divisionStaff true false ∧ divisionStaff true true := by decide

abbrev placementOnly (uniformLaw obsceneCommission separateLoss : Bool) :=
  (uniformLaw=true ∨ obsceneCommission=true) ∧ separateLoss=false
abbrev trainingSlice (us state search treatment : Bool) :=
  us=true ∧ state=true ∧ search=true ∧ treatment=true

--@ 18899 | 统一州法委员会和不雅文献委员会编入总检察长部门，本身不削减原法权限；不能据此阻止别法另改权限 | 仅测§11B的机构归属与保留，不推委员会现有职能或合宪性
theorem preservedOffices (a b : Bool) :
    (placementOnly a b false ↔ a=true ∨ b=true) ∧ ¬placementOnly a b true := by
  simp [placementOnly]

--@ 18900 | 药物法律培训只覆盖联邦搜查要求不够，还须符合州宪法与州法且包含治疗康复信息 | 只列§11C(4)(7)的课程要素，不给执法操作或判断具体搜查合法性
theorem dualConstitution :
    trainingSlice true true true true ∧ ¬trainingSlice true false true true ∧
    ¬trainingSlice true true true false ∧ ¬trainingSlice false true true true := by decide

abbrev staffFiling (firstWednesday filed : Nat) (change amended : Bool) :=
  filed ≤ firstWednesday ∧ (change=false ∨ amended=true)
abbrev legislative (chamber committeeVote delegated : Bool) :=
  (chamber=true ∧ delegated=false) ∨ committeeVote=true
abbrev annualReview (caseCount sectionNine recommendations : Bool) :=
  caseCount=true ∧ sectionNine=true ∧ recommendations=true

--@ 18941 18924 | §2制定的人事规则纳入两院拨款委员会年度申报，二月第一个星期三准时申报也不消除变更生效时修报 | 同年二月日数，另含职位职责及工资，amended表示生效即修报
theorem staffChange (w d : Nat) :
    (staffFiling w d false false ∧ ¬staffFiling w d true false ↔ d≤w) ∧
    staffFiling w w true true := by simp [staffFiling]

--@ 18988 18897 | 委员会经表决请就待议案说明可派代表，议院会期直接要求出席另论；年度报告须兼列§9行为，不止上一财政年案件数 | 区分两种请求的明文替代权限，不判断其他委托依据；报告建议项均假设齐备
theorem legislativeDuties :
    legislative false true true ∧ ¬legislative true false true ∧
    legislative true false false ∧ annualReview true true true ∧
    ¬annualReview true false true ∧ ¬annualReview true true false := by decide

abbrev stateSuit (interested official stateCourt bail outsideRequest : Bool) :=
  (interested=true ∨ official=true) ∧
  ((stateCourt=true ∧ bail=false) ∨ (stateCourt=false ∧ outsideRequest=true))
abbrev listedCollection (listed due interestAfterReview : Bool) :=
  listed=true ∧ due=true ∧ interestAfterReview=true
abbrev moneySuit (ag da stateRecovery : Bool) :=
  stateRecovery=true ∧ (ag=true ∨ da=true)

--@ 18942 | 涉官方行为的州内民事程序不以州为当事人为限；其他审裁机构路径还要州长或议会等请求，州内刑事具结除外 | 仅§3首句列明诉讼，不扩展个别雇员获辩护权或其他特别程序
theorem tribunalRequest :
    stateSuit false true true false false ∧ ¬stateSuit true false true true false ∧
    ¬stateSuit true false false false false ∧ stateSuit true false false false true := by decide

--@ 18952 18954 | 列账证券到期且经债务人状况评估符合州利益才过§4追收门槛；为州追款的民诉可由地区检察官以州名提出 | 取经c.10 §9转交账目，不推§5撤销§4职责或允许私人代州追偿
theorem securityCollection :
    listedCollection true true true ∧ ¬listedCollection true true false ∧
    ¬listedCollection false true true ∧ moneySuit false true true ∧
    moneySuit true false true ∧ ¬moneySuit false false true := by decide

abbrev departmentalAid (grant gift forDuties : Bool) :=
  (grant=true ∨ gift=true) ∧ forDuties=true
abbrev publicProperty (intrusion nuisance publicInterest : Bool) :=
  (intrusion=true ∨ nuisance=true) ∧ publicInterest=true

--@ 18953 18972 | 私人捐产若帮助部门履职可入接收权限；若州已取得产权再遇侵占或妨害，追诉另要公共利益判断 | 假设已依法接受且州产权独立成立，§4A不使私人赠与提议本身成为州产
theorem donatedLand :
    departmentalAid false true true ∧ ¬departmentalAid true false false ∧
    publicProperty false true true ∧ publicProperty true false true ∧
    ¬publicProperty true true false := by decide

abbrev investigate (generalWelfare reason : Bool) :=
  generalWelfare=true ∧ reason=true
abbrev antitrustRepresentation (publicParty injury federalClaim : Bool) :=
  publicParty=true ∧ injury=true ∧ federalClaim=true
abbrev chapter258Advice (districtDuty is258 : Bool) :=
  districtDuty=true ∨ is258=true
abbrev sessionList (sheriff chief duty : Bool) :=
  (sheriff=true ∨ chief=true) ∧ duty=true

--@ 18896 | 对影响公共福祉的违法有理由相信即可进入调查，代表市镇提联邦反垄断损害诉还须政府受害并有联邦请求权 | 以检察长认定为输入，起诉或介入属权限，不把私人受损当作市镇当然受损
theorem generalInquiry :
    investigate true true ∧ ¬investigate true false ∧
    ¬antitrustRepresentation true false true ∧ ¬antitrustRepresentation true true false ∧
    antitrustRepresentation true true true := by decide

--@ 18970 18971 | c.258民事案的地区检察官受咨询协助，其中出庭协防为裁量；会期后法律清单只针对相应郡长和警长负责执行的法规 | §6咨询门槛和§6A列名通知分离，未将可召集会议人员全列为通知对象，不涉及死刑条款
theorem sessionRecipients (d : Bool) :
    chapter258Advice d true ∧ ¬sessionList false false true ∧
    sessionList true false true ∧ sessionList false true true ∧
    ¬sessionList true true false := by simp [chapter258Advice, sessionList]


/- II. Victim status, process safeguards and allocation of resources. -/
abbrev injuredParty (harm issued : Bool) := harm=true ∧ issued=true
abbrev kin (listed charged : Bool) := listed=true ∧ charged=false
abbrev kinAsVictim (harmed family : Prop) (minor incompetent deceased : Bool) :=
  harmed ∧ family ∧ (minor=true ∨ incompetent=true ∨ deceased=true)
abbrev prosecutionWitness (summoned expected : Bool) := summoned=true ∨ expected=true
abbrev beforeCharges (harm issued funded : Bool) := harm=true ∧ issued=false ∧ funded=true

--@ 43781 43786 | 未出具刑事诉状或公诉书时，普通路径受害人资格未成，仍可在拨款范围内提供服务，预期被控方传唤者也可属证人 | 限州内犯罪或未遂造成威胁损害的自然人，排除另列专门报告路径，不主张当然取得给付
theorem earlyServices (issued funding : Bool) :
    (beforeCharges true issued funding ∧ ¬injuredParty true issued ↔
      issued=false ∧ funding=true) ∧
    prosecutionWitness false true ∧ ¬prosecutionWitness false false := by
  cases issued <;> simp [beforeCharges, injuredParty, prosecutionWitness]

--@ 43781 | 未成年直接受害人的法定亲属可取得受害人地位，因本案被控的亲属除外，成年有能力且在世者的家属无此衍生资格 | 仅§1家属扩展，家属自己遭受损害另评，不将证人地位与受害人地位互斥
theorem derivativeStatus (c : Bool) :
    (kinAsVictim (injuredParty true true) (kin true c) true false false ↔ c=false) ∧
    ¬kinAsVictim (injuredParty true true) (kin true false) false false false ∧
    kinAsVictim (injuredParty true true) (kin true false) false false true := by
  simp [kinAsVictim, injuredParty, kin]

abbrev live (appeal restitution remand : Bool) :=
  appeal=true ∨ restitution=true ∨ remand=true
abbrev seekAid (current : Prop) (victim family : Bool) :=
  current ∧ (victim=true ∨ family=true)
abbrev claimGround (chapterOnly agencyTarget : Bool) :=
  ¬ (chapterOnly=true ∧ agencyTarget=true)
abbrev objectionGround (defendant onlyFailure : Bool) :=
  ¬ (defendant=true ∧ onlyFailure=true)

--@ 43782 43783 43784 43785 | 发回重审和仍在进行的刑事返还程序均可继续向有关机关寻求权利协助，但本章本身不创设对公署诉权，被告不得仅以未通知受害人为由要求撤刑 | 仅§10至13所列路径，排除独立宪法或其他诉因，不推无权寻求履行
theorem enforcement (appeal rest remand : Bool) :
    (seekAid (live appeal rest remand) false true ↔
        appeal=true ∨ rest=true ∨ remand=true) ∧
    ¬seekAid (live true false false) false false ∧
    ¬claimGround true true ∧ ¬objectionGround true true := by
  simp [live, seekAid, claimGround, objectionGround]

abbrev notifyChange (oral written timely change updated : Bool) :=
  (oral=true ∨ written=true) ∧ timely=true ∧ (change=true → updated=true)
abbrev cancelled (summoned known : Bool) := summoned=true ∧ known=true
abbrev services (cancel expedited waiting : Bool) :=
  cancel=true ∧ expedited=true ∧ waiting=true

--@ 43784 43787 43789 | 已传唤且预知取消的被害人应及时获告知，通常口头即可但重大变动需更新，计划只含财物返还和等候设施不够 | 取§3(c)联系人资料现行有效，§5(a)(f)(i)资源可及，无特别书面方式规定，§12方式限对受害人
theorem oralNotice (k changed : Bool) :
    (cancelled true k ∧ notifyChange true false true changed false ↔
      k=true ∧ changed=false) ∧ notifyChange false true true true true ∧
    ¬notifyChange true true false false true ∧ ¬services false true true := by
  cases changed <;> simp [cancelled, notifyChange, services]

abbrev attend (testify impact exclusion : Bool) :=
  ¬(testify=true ∧ impact=true ∧ exclusion=true)
abbrev portrait (members short long : Nat) (inflammatory shownJury : Bool) :=
  members=1 ∧ short≤8 ∧ long≤10 ∧ inflammatory=false ∧ shownJury=false

--@ 43787 | 要作证不足以排除家属旁听，另需实质影响认定和命令；一名家属可携带合尺寸非煽动死者照片，但不得向候选陪审员展示 | §3(b)(v)凶杀关联案，他人证言期间，照片以英寸短长边计，证物另论，假定资源充足
theorem gallery (impact order : Bool) (edge : Nat) :
    (¬attend true impact order ↔ impact=true ∧ order=true) ∧
    (portrait 1 8 edge false false ↔ edge≤10) ∧
    ¬portrait 1 8 10 false true ∧ ¬portrait 2 8 10 false false := by
  simp [attend, portrait]

abbrev ordinaryBlock (approved internal counterOrder : Bool) :=
  approved=true ∧ internal=false ∧ counterOrder=false
abbrev youthBlock (employee counterOrder : Bool) :=
  employee=true ∧ counterOrder=false

--@ 43787 | 列名人员披露住所，普通保密路径与青少年服务雇员特别路径的差集恰为无相反命令且未获一般保密批准，或无相反命令且属列名人员之间 | (h)(w)仅比两款明示禁止的触发，外部分支为公开庭审披露，内部交流单列，不从一般路径未触发推出准许，固定受害人或证人为该部门职员
theorem strongerPrivacy (approved internal overrideOrder : Bool) :
    (youthBlock true overrideOrder ∧ ¬ordinaryBlock approved internal overrideOrder ↔
       overrideOrder=false ∧ (approved=false ∨ internal=true)) ∧
    (ordinaryBlock approved internal overrideOrder → youthBlock true overrideOrder) := by
  cases approved <;> cases internal <;> cases overrideOrder <;> decide

abbrev waiting (covered money resources separateDefense separateDA : Bool) :=
  covered=true ∧ money=true ∧ resources=true ∧ separateDefense=true ∧ separateDA=true
abbrev futureSite (newBuild renovation money resources : Bool) :=
  (newBuild=true ∨ renovation=true) ∧ money=true ∧ resources=true
abbrev jointWork (da police social court : Bool) :=
  da=true ∧ police=true ∧ social=true ∧ court=true

--@ 41607 43787 43791 | 地区法院安全等候区仅与被告方分开仍不够，改建也触发规划要求，跨部门合作不能漏掉地方社会服务机关 | §17已有拨款及资源且在列法院，§3(i)庭审，§7合作另计，不把§17资源前提扩展到所有合作
theorem separateRooms (money resources : Bool) :
    (futureSite false true money resources ↔ money=true ∧ resources=true) ∧
    waiting true true true true true ∧ ¬waiting true true true true false ∧
    ¬waiting true true true false true ∧ ¬jointWork true true false true ∧
    jointWork true true true true := by simp [waiting, futureSite, jointWork]

abbrev tenDay (contraband analysis dispute needed : Bool) :=
  contraband=false ∧ analysis=false ∧ dispute=false ∧ needed=false

--@ 43787 | 扣取时无留用需要且不属三项例外的财物走十日返还，仍需执法使用者不走这条固定钟 | (r)仅测返还义务的十日支路，留用结束后另适用尽速返还，排除起算及节假日争议
theorem evidenceReturn (d : Nat) (need : Bool) :
    (tenDay false false false need ∧ d≤10 ↔ need=false ∧ d≤10) ∧
    ¬tenDay false false true false ∧ ¬tenDay false true false false ∧
    ¬tenDay true false false false := by simp [tenDay]

abbrev publicSeats (da victims other nominees : Nat) (elected : Bool) :=
  1+da+victims+other=7 ∧ da=2 ∧ victims=3 ∧ other=1 ∧ nominees≥5 ∧ elected=false
abbrev appointED (votes : Nat) := 2*votes>7
abbrev removeED (votes : Nat) (cause : Bool) := votes≥6 ∧ cause=true

--@ 43788 | 七人满编的受害人及证人援助委员会，三名受害人席的提名池不足五人即不合格；四五票能过执行主任任命票门槛而不足以因故解除 | 总检察长或指定者任主席，余一公众席合代表条件，排除公众席现任民选官员，六票作最低门槛，未穷尽多元要求
theorem appointmentGap (n v : Nat) :
    (publicSeats 2 3 1 n false ↔ 5≤n) ∧ ¬publicSeats 2 3 1 n true ∧
    (appointED v ∧ ¬removeED v true ↔ v=4 ∨ v=5) ∧ ¬removeED 7 false := by
  simp [publicSeats, appointED, removeED]; omega

abbrev programPlan (january : Nat) (prev curr proposed : Bool) :=
  january=15 ∧ prev=true ∧ curr=true ∧ proposed=true
abbrev spending (base available cost : Nat) :=
  cost*20 ≤ base ∧ cost≤available

--@ 43790 | 交委员会复核的年度项目计划一月十五日提交也不能漏列下年度拟议资金，前年度和本年度实绩不能替代 | §6按日原文，另假定提交财政和两院拨款委员会，§4计划和年度报告复核职能，不推迟延的救济
theorem plans (proposed : Bool) :
    (programPlan 15 true true proposed ↔ proposed=true) ∧
    ¬programPlan 16 true true true ∧ ¬programPlan 15 false true true ∧
    ¬programPlan 15 true false true := by simp [programPlan]

--@ 18860 18861 | 两个受害人基金的百分之五上限分母分别是入账总额、资产总额，若同笔直接管理支出只过后者，恰因二十倍支出跨越两基数且可用额足够 | 压力测试，比较同一可用余额下两种基金的口径，不假定实际基数排序，均另受年内不得出现赤字限制，未将§66A运营费扩大到§66
theorem twoFunds (deposits assets cost balance : Nat) :
    (spending assets balance cost ∧ ¬spending deposits balance cost ↔
        deposits<20*cost ∧ 20*cost≤assets ∧ cost≤balance) ∧
    ¬spending assets balance (balance+1) := by unfold spending; omega


/- III. Victim compensation, with version and clock parameters explicit. -/
abbrev formerStaff (agAppointed needed approved : Bool) :=
  agAppointed=true ∧ needed=true ∧ approved=true
abbrev currentStaff (executiveDirector needed : Bool) :=
  executiveDirector=true ∧ needed=true
abbrev ruleMaker (newEra director agency onBehalf : Bool) :=
  newEra=true ∧ director=true ∧ agency=true ∧ onBehalf=true
abbrev regulationScope (financial chapter258C : Bool) (date cutoff : Nat) :=
  financial=true ∧ chapter258C=true ∧ date≥cutoff

--@ 18911 43794 43803 | 聘用必要辅助人员的总检察长批准条件随原部门撤销退出§4明文，新制所称主任指MOVA执行主任 | 以2025年7月1日分制度，分别固定合法负责人和拨款，未穷尽其他人事授权
theorem administrationChange (need ok : Bool) :
    (currentStaff true need ∧ ¬formerStaff true need ok ↔ need=true ∧ ok=false) ∧
    ¬currentStaff false true ∧ ¬formerStaff false true true := by
  cases need <;> cases ok <;> decide

--@ 43788 43803 6529 6530 6532 | MOVA代表委员会制规，赔偿请求范围以给付签发而非申请日为时间参数，两时钟差集恰为申请在界前而给付在界后含当日 | 对照2.01、2.02及2.04(3)明文时间界2025年7月1日，日期为同一历元日数，不判定8月4日生效前案件溯及力
theorem awardVsApplication (filed issued cut : Nat) (financial : Bool) :
    ruleMaker true true true true ∧ ¬ruleMaker true true false true ∧
    ¬ruleMaker true true true false ∧ ¬regulationScope true false issued cut ∧
    (regulationScope financial true issued cut ∧ ¬regulationScope financial true filed cut ↔
        financial=true ∧ filed<cut ∧ cut≤issued) := by
  cases financial <;> simp [ruleMaker, regulationScope] <;> omega

abbrev minorObserver (age : Nat) (injury observed family dependent : Bool) :=
  age<18 ∧ injury=true ∧ observed=true ∧ (family=true ∨ dependent=true)
abbrev joined (qualifies : Prop) (master alone : Bool) :=
  qualifies ∧ master=true ∧ alone=false
abbrev expensesRoute (estate homicide kin paidBurial : Bool) :=
  estate=false ∧ ((homicide=true ∧ kin=true) ∨ paidBurial=true)

--@ 6531 6532 | 目睹被扶养依赖对象遇害并受伤的未成年人可由合并途径申请，不能另案，同案非家属实际负担合格丧葬费有独立资格，遗产本身除外 | 2.03 Victim(b)仅观察者路径，固定已有主申请，2.04(1)(b)(d)仅看申请主体，非单独成案权利，费用依2.06
theorem oneMaster (age : Nat) :
    (joined (minorObserver age true true false true) true false ↔ age<18) ∧
    ¬joined (minorObserver 17 true true true false) true true ∧
    ¬minorObserver 17 true true false false ∧ expensesRoute false true false true ∧
    expensesRoute false true true false ∧ ¬expensesRoute true true true true := by
  simp [joined, minorObserver, expensesRoute]

abbrev properReport (police complaint protection affidavit : Bool) :=
  police=true ∨ complaint=true ∨ (protection=true ∧ affidavit=true)
abbrev reported (report : Prop) (delay : Nat) (good : Bool) :=
  report ∧ (delay≤5 ∨ good=true)
abbrev cooperateExcuse (cooperated found : Bool) := cooperated=true ∨ found=true

--@ 6533 | 保护令渠道须附宣誓书，迟报有正当原因可过五日关，但不能替代报告本身，合作障碍还须机关认可 | 限定成年时受害，固定已认可的保护令申请路径，警察及刑事投诉，私人保安不计；仅测2.05自发现或应发现五日，不扩及§2(b)未成年受害人，未解双章号关系
theorem protectiveReport (d : Nat) (aff excuse : Bool) :
    (reported (properReport false false true aff) d excuse ↔
      aff=true ∧ (d≤5 ∨ excuse=true)) ∧
    ¬reported (properReport false false false false) 1 true ∧
    reported (properReport true false false false) 6 true ∧
    ¬reported (properReport false true false false) 6 false ∧
    cooperateExcuse false true ∧ ¬cooperateExcuse false false := by
  simp [reported, properReport, cooperateExcuse]

def minorStart (survived : Bool) (adultAt chargeAfter : Nat) :=
  if survived then max adultAt chargeAfter else 0
def discoverStart (found : Nat) (cause : Bool) :=
  if found>3 ∧ cause=true then found else 0
def lastClaim (ordinary delayed : Nat) := max (ordinary+3) (delayed+3)

--@ 43804 6533 | 案发后第八年成年、第十年获公诉，幸存未成年人最迟第十三年；死亡排除该延期，逾三年发现且有相当理由裁定时再择较长者 | §5(a)(1)与2.05末段分层，精确周年，发现日等于应发现日，计较晚公诉且不推规章可改写法条，未穷尽监护人代申
theorem laterClock (found : Nat) :
    lastClaim (minorStart true 8 10) 0=13 ∧
    lastClaim (minorStart false 8 10) 0=3 ∧
    (lastClaim (minorStart true 8 10) (discoverStart found true)>13 ↔ found>10) ∧
    lastClaim 0 (discoverStart found false)=3 := by
  simp [lastClaim, minorStart, discoverStart]
  split <;> omega

abbrev documents (bills signed release death dependency : Bool) :=
  bills=true ∧ signed=true ∧ release=true ∧ (death=true → dependency=true)
abbrev addressNotice (era move division agency : Bool) :=
  move=true → (if era then agency else division)=true

--@ 43804 43805 6536 | 附授权和宣誓签名账单仍不能替代死亡费用请求的依赖证明；地址变更只告旧机关恰在新制且确有迁址时漏报 | 依§5(a)(3)申请文义和2.08，固定合规表格与其他证明，未调和实际丧葬付款人的实体资格，后果可驳回非自动驳回
theorem changedRecipient (newLaw moved : Bool) :
    (¬addressNotice newLaw moved true false ↔ newLaw=true ∧ moved=true) ∧
    addressNotice true true false true ∧ documents true true true false false ∧
    ¬documents true true true true false ∧ ¬documents true false true true true ∧
    ¬documents true true false false true := by
  cases newLaw <;> cases moved <;> decide

abbrev demand (ag certified first : Bool) (days : Nat) :=
  ag=true ∧ certified=true ∧ first=true ∧ days≤20
abbrev petition (failed resident found business : Bool) :=
  failed=true ∧ (resident=true ∨ found=true ∨ business=true)

--@ 43804 | 民事调查要求选用所列邮寄方式须经总检察长、回执挂号兼一类邮件，送达后二十日；不履行者仅在当地经营也能构成申请法院介入的联系 | §5(b)新制，certified含回执要求，假设有效送达，不以未回函本身认定藐视法庭
theorem documentDemand (days : Nat) :
    (demand true true true days ↔ days≤20) ∧ ¬demand true false true 10 ∧
    ¬demand true true false 10 ∧ petition true false false true ∧
    ¬petition false true true true ∧ ¬petition true false false false := by
  simp [demand, petition]

abbrev reconsider (written certified first : Bool) (request remail : Nat) :=
  written=true ∧ request≤20 ∧ certified=true ∧ first=true ∧ remail≤30
abbrev reviewTimes (first request answer court : Nat) :=
  first≤15 ∧ reconsider true true true request answer ∧ court≤30
abbrev reviewPlace (resident district boston : Bool) :=
  (resident=true ∧ district=true) ∨ (resident=false ∧ boston=true)

--@ 43806 43807 43808 | 核赔审查结束后按时通知、请求复议、复议通知和申请司法审查四段串联最多九十五日，分别在末日可达；非居民走波士顿市法院 | 新制§§7至9，假定通知当日寄发，四变量为各段经过日，不含送达争议假期或依职权复议，九十五日不能替代各段期限
theorem chainedReview (n q r j : Nat) :
    (reviewTimes n q r j → n+q+r+j≤95) ∧ reviewTimes 15 20 30 30 ∧
    ¬reviewTimes 1 21 1 1 ∧ ¬reconsider true true false 5 4 ∧
    reviewPlace false false true ∧ ¬reviewPlace false true false := by
  simp [reviewTimes, reconsider, reviewPlace]
  omega

abbrev barred (processing courtAction exchanged signed order : Bool) :=
  ¬(processing=true ∨ courtAction=true ∨ (exchanged=true ∧ signed=true) ∨ order=true)

--@ 43800 6537 | 赔偿记录原则保密，无处理、应诉或法院令时仅有书面同意仍不解除§15对非交换信息的禁止 | 取2.09与2025年新增§15协调阅读，仅测有权签署人及本条解除，不能推出必须披露
theorem disclosureException (exch consent : Bool) :
    (¬barred false false exch consent false ↔ exch=true ∧ consent=true) ∧
    ¬barred false true false false false ∧ ¬barred true false false false false ∧
    ¬barred false false false false true := by simp [barred]

abbrev debtActivity (repeatCalls threat routine : Bool) :=
  (repeatCalls=true ∨ threat=true) ∧ routine=false
abbrev stopCollection (notice : Bool) (activity : Prop) (now ends : Nat) :=
  notice=true ∧ activity ∧ now<ends

--@ 43799 6538 | 若把法条拒绝读作初拒，规章读作终局，合格催收行为新增禁限区间精确为初拒至救济耗尽，且仅在两端重合时区间恒空 | §14与2.10(d)解释敏感性，固定同属两种定义的已获通知机构、到期逾三十日个人牙科债、无给付且上诉维持，半开区间，无权推定初拒即准许
theorem denialWindow (d e n : Nat) (h : d≤e) :
    (stopCollection true (debtActivity true false false) n e ∧
       ¬stopCollection true (debtActivity true false false) n d ↔ d≤n ∧ n<e) ∧
    ((∀ i : Nat, ¬(d≤i ∧ i<e)) ↔ d=e) ∧
    ¬debtActivity true false true ∧ debtActivity false true false ∧
    ¬stopCollection false (debtActivity false true false) n e := by
  simp [stopCollection, debtActivity]
  refine ⟨and_comm, ?_⟩
  constructor
  · intro all
    have w := all d
    omega
  · intro eq i
    omega

def runningDays (elapsed excluded : Nat) := elapsed-excluded

--@ 43799 6538 | 将两种解释各自的禁止期作时效扣除，终局后计入的天数差恰等于救济期间，终局拒绝读法消除差异 | 从收到申报通知计，无其他停止或中断，自变量仅作敏感性分析，不主张裁判存在冲突
theorem limitationDelta (d e elapsed : Nat) (h : d≤e) (j : e≤elapsed) :
    runningDays elapsed d=runningDays elapsed e+(e-d) ∧
    (runningDays elapsed d=runningDays elapsed e ↔ d=e) := by
  unfold runningDays; omega


abbrev coveredAccount (overdue : Nat) (household : Bool) (alternate : Option Nat) :=
  household=true ∧ overdue > alternate.getD 30

--@ 6531 6538 | 个人就医单一账户按默认逾期三十日尚未越过规章债务定义，另定期间可改变结果，但通知仍是催收暂停条件 | 2.03的债务与2.10按债务定义适用的模型，假设其他主体和行为条件齐备，不从该定义缩减§14
theorem debtClock (d agreed : Nat) :
    (coveredAccount d true none ∧ ¬coveredAccount d true (some agreed) ↔
      30<d ∧ d≤agreed) ∧ ¬coveredAccount 30 true none ∧
    ¬stopCollection false (coveredAccount 31 true none) 1 5 := by
  simp [coveredAccount, stopCollection]

abbrev excessGate (expenses insurance restitution gifts : Nat) :=
  insurance+restitution+gifts<expenses
abbrev reimbursement (paid recovery loss : Nat) := min paid (recovery-loss)
inductive Funding where
  | institutional
  | individualCrowdfunding
  | restitution
abbrev otherSourceNotice (source : Funding) :=
  match source with
  | .institutional | .restitution => True
  | .individualCrowdfunding => False

--@ 43795 43796 6536 | 已收、在申及待申合计与费用相等不够；事后超额受偿的返还额不超过实付补偿，众筹不单独触发2.08的穷尽和通知义务 | 只取无重复的保险、刑事返还、机构赠与，§11按超额与已付孰低，不排除其他抵扣，不推众筹在所有计算中排除
theorem strictExcess (paid recovered loss insurance restitution gifts : Nat) :
    ¬excessGate (insurance+restitution+gifts) insurance restitution gifts ∧
    excessGate (insurance+restitution+gifts+1) insurance restitution gifts ∧
    reimbursement paid recovered loss ≤ paid ∧
    (0 < reimbursement paid recovered loss ↔ paid>0 ∧ recovered>loss) ∧
    ¬otherSourceNotice .individualCrowdfunding ∧ otherSourceNotice .institutional ∧
    otherSourceNotice .restitution := by
  simp [excessGate, reimbursement, otherSourceNotice]
  omega

abbrev punitiveCap (damages punitive : Nat) := punitive≤3*damages
abbrev criminalLimits (fine months : Nat) :=
  fine≤1000 ∧ months≤6 ∧ (fine>0 ∨ months>0)
abbrev aidShield (good attempted willful wanton reckless : Bool) :=
  good=true ∧ attempted=true ∧ ¬(willful=true ∨ wanton=true ∨ reckless=true)

--@ 43797 | 故意虚报在审赔偿案重要事实时，罚金与监禁可并至各自上限，民事惩罚性金额另有三倍上限 | 只测§12(b)构成已满足，罚金美元和月数取整数，民事基数给定，不推具体量刑或利息
theorem twoSanctions (n : Nat) :
    criminalLimits 1000 6 ∧ criminalLimits 0 6 ∧ ¬criminalLimits 1001 0 ∧
    ¬criminalLimits 0 7 ∧ punitiveCap n (3*n) ∧ ¬punitiveCap n (3*n+1) := by
  simp [criminalLimits, punitiveCap]

--@ 43798 | 善意尝试施援即使未成功也可触发民事保护，故意、恣意或鲁莽任一种使这条保护不成立 | 仅限因取得或提供援助的作为不作为而生的损害诉，未推例外成立即应赔
theorem failedRescue (w a r : Bool) :
    (¬aidShield true true w a r ↔ w=true ∨ a=true ∨ r=true) ∧
    ¬aidShield false true false false false ∧ aidShield true true false false false := by
  cases w <;> cases a <;> cases r <;> decide

abbrev funeralBox (f i : Nat) := f≤13000 ∧ i≤4000
abbrev aggregateAward (other f i : Nat) := funeralBox f i ∧ other+f+i≤25000

--@ 43802 6531 | 同一人同一犯罪的主申请中，其他款不超八千美元是丧葬与其他安葬两项子上限已蕴含合计上限的充要条件 | 非灾难性损害，核赔总额，固定合并主申请和法定各项资格，不主张每人独立享有总额或必须分配至上限
theorem isolatedAndJoint (other : Nat) :
    (∀ f i : Nat, aggregateAward other f i ↔ funeralBox f i) ↔ other≤8000 := by
  constructor
  · intro all
    have h := (all 13000 4000).mpr (by decide)
    unfold aggregateAward at h
    omega
  · intro h f i
    unfold aggregateAward funeralBox; omega

--@ 43802 | 另有一万二千美元时，逐项可行集合投影完全保留，但联合选择两项上限失败 | §3(a)(b)(1)以合格非负整数美元作两项金额，不涉实际获批顺序，不推真实审计遗漏
theorem projectionGap (f i : Nat) :
    (aggregateAward 12000 f 0 ↔ f≤13000) ∧
    (aggregateAward 12000 0 i ↔ i≤4000) ∧
    ¬aggregateAward 12000 13000 4000 := by
  unfold aggregateAward funeralBox; omega

abbrev burn (permanent : Bool) (body faceHands : Nat) :=
  permanent=true ∧ (body≥25 ∨ faceHands≥5)
def ceiling (cat : Bool) := if cat then 50000 else 25000

--@ 43794 6531 43802 | 永久损害下全身二三度面积或面手三度面积任一过线即可命中列名烧伤分支，金额不超过二万五或超过五万时两档上限选择不改变该金额的上限检验 | 以法条与规章共同列举的百分比为输入，未满足列举不排除兜底类别，只比上限非救济结果
theorem severityIrrelevant (amount : Nat) :
    burn true 25 0 ∧ burn true 5 5 ∧ ¬burn true 24 4 ∧
    ¬burn false 25 0 ∧
    ((amount≤ceiling true ↔ amount≤ceiling false) ↔ amount≤25000 ∨ amount>50000) := by
  simp [burn, ceiling]; omega


/- IV. Criminal record use, specialized audiences and secondary disclosure. -/
abbrev evaluativeException (safety institution certified : Bool) :=
  (safety=true ∨ institution=true) ∧ certified=true
abbrev readCopy (subject practicable : Bool) := subject=true ∧ practicable=true
abbrev correctionAid (requested funded : Bool) := requested=true ∧ funded=true

--@ 21133 21154 | 评估材料安全例外须有可说明的直接威胁且随卷证明，普通案底查阅与复制可行性、纠错协助拨款另分 | §171评估材料由制作机关依规处理，§175仅本人记录，未将复制受限扩为禁止查阅
theorem documentedThreat (s c : Bool) :
    (evaluativeException s false c ↔ s=true ∧ c=true) ∧
    evaluativeException false true true ∧ ¬evaluativeException true true false ∧
    ¬readCopy true false ∧ readCopy true true ∧
    ¬correctionAid true false ∧ correctionAid true true := by
  simp [evaluativeException, readCopy, correctionAid]

abbrev authorizedResearch (criminalAgency viaCJIS applied approved : Bool) :=
  (criminalAgency=true ∧ viaCJIS=true) ∨ (applied=true ∧ approved=true)
abbrev publicResearch (member purpose signed identifies tends : Bool) :=
  member=true ∧ purpose=true ∧ signed=true ∧ identifies=false ∧ tends=false
abbrev researchStop (privacy security misuse : Bool) :=
  privacy=true ∨ security=true ∨ misuse=true

--@ 21152 16206 16208 16210 | 刑事机关经CJIS研究的免再批准不消除项目成员签保密协议与防间接识别要求；危及隐私与查明滥用分别进入停用裁量 | §173与8.01、8.03、8.05，固定正当学术用途和项目成员，名单及匿名操作另核，未将可撤销写成自动终止
theorem noReuseLicense (cj via : Bool) :
    (authorizedResearch cj via false false ↔ cj=true ∧ via=true) ∧
    authorizedResearch false false true true ∧ ¬publicResearch true true true false true ∧
    ¬publicResearch true true false false false ∧ researchStop true false false ∧
    researchStop false false true ∧ ¬researchStop false false false := by
  simp [authorizedResearch, publicResearch, researchStop]

abbrev agencyDirect (justice named : Bool) := justice=true ∧ named=true
abbrev terminal (eligible : Prop) (secured supervision : Bool) :=
  eligible ∧ secured=true ∧ supervision=true

--@ 21153 | 参与跨州交换与直接访问分开，明示指定的刑事机关仍须满足终端安全和监管条件 | §174仅取必要条件，未判断具体机关或技术准入
theorem terminals (j n : Bool) :
    (terminal (agencyDirect j n) true true ↔ j=true ∧ n=true) ∧
    ¬terminal (agencyDirect true true) false true ∧
    ¬terminal (agencyDirect true true) true false := by simp [terminal, agencyDirect]

abbrev boardReview (aggrieved residence decisionCounty : Bool) :=
  aggrieved=true ∧ (residence=true ∨ decisionCounty=true)
abbrev civilCORI (aggrieved : Bool) (sectionNo : Nat) :=
  aggrieved=true ∧ 168≤sectionNo ∧ sectionNo≤175
abbrev exemplary (willful : Bool) (n amount : Nat) :=
  willful=true ∧ 100*n≤amount ∧ amount≤1000*n

--@ 21155 21156 | 委员会决定重审可按居住地或作成地，独立民诉条文范围止于175；故意两次侵害的示范性赔偿合计区间为二百至二千美元 | §176与177两路径分开，限整数条号，被侵害且有应诉事项，排除其他特别限制例如§171A，不含实际损害和律师费
theorem separateRoutes (a : Nat) :
    boardReview true false true ∧ boardReview true true false ∧
    ¬boardReview true false false ∧ civilCORI true 175 ∧ ¬civilCORI true 176 ∧
    (exemplary true 2 a ↔ 200≤a ∧ a≤2000) ∧ ¬exemplary false 2 500 := by
  simp [boardReview, civilCORI, exemplary]

def misuseMaximum (entity juvenile : Bool) :=
  if juvenile then (if entity then 75000 else 7500) else (if entity then 50000 else 5000)
abbrev officerExclusion (enforcement good official : Bool) :=
  enforcement=true ∧ good=true ∧ official=true

--@ 21157 | 对虚假理由故意索取记录，未成年人资料的每罪罚金额上限是普通记录的一点五倍，非自然人上限均为个人十倍；履职执法者例外还须善意 | §178仅看列举取得或传达行为与最高金额，排除监禁、伪造及其他条文，不从不适用例外推出犯罪
theorem misuseCaps (entity juv : Bool) :
    2*misuseMaximum entity true=3*misuseMaximum entity false ∧
    misuseMaximum true juv=10*misuseMaximum false juv ∧
    officerExclusion true true true ∧ ¬officerExclusion true false true ∧
    ¬officerExclusion true true false := by cases entity <;> cases juv <;> decide

abbrev eligibleVNR (victim witness homicideFamily : Bool) :=
  victim=true ∨ witness=true ∨ homicideFamily=true
abbrev freeRequest (classOK : Prop) (government : Bool) :=
  classOK ∨ government=true
abbrev victimAccess (classOK : Prop) (registered related : Bool) :=
  classOK ∧ registered=true ∧ related=true
abbrev otherDetails (approved necessary : Bool) := approved=true ∧ necessary=true
abbrev extraDisclosure (victimSafe byLaw : Bool) := victimSafe=true ∨ byLaw=true

--@ 21135 21136 21159 16213 16217 | §172(a)(19)及§178A列名证人享免费请求，VNR登记后可获关联被告可用记录；额外评估资料还需安全必要性裁量，再分享另受限 | 固定已提审的在世对象，取§172A免请求费、9.02及9.06，不把非关联记录、登记与自动公开混同
theorem accessAndUse (reg related : Bool) :
    freeRequest (eligibleVNR false true false) false ∧
    freeRequest (eligibleVNR false false false) true ∧
    (victimAccess (eligibleVNR false true false) reg related ↔ reg=true ∧ related=true) ∧
    ¬victimAccess (eligibleVNR false false false) true true ∧
    ¬otherDetails true false ∧ ¬extraDisclosure false false ∧
    extraDisclosure false true := by
  simp [eligibleVNR, freeRequest, victimAccess, otherDetails, extraDisclosure]

abbrev harmUse (uses crime malicious pattern alarm distress : Bool) :=
  uses=true ∧ (crime=true ∨
   (malicious=true ∧ pattern=true ∧ alarm=true ∧ distress=true))

--@ 21158 16217 | 获准获取记录仍不得据此犯罪或骚扰；无另一犯罪时恶意持续行为要兼有严重实际惊扰和合理人精神困扰 | §178½与9.06针对案底本人，pattern含明知持续针对，malicious含故意，未把一般分享一律定罪
theorem victimMisuse (a r : Bool) :
    (harmUse true false true true a r ↔ a=true ∧ r=true) ∧
    harmUse true true false false false false ∧
    ¬harmUse true false true false true true ∧
    ¬harmUse false true true true true true := by simp [harmUse]

abbrev fearNotice (named sworn safety consent : Bool) :=
  named=true ∧ sworn=true ∧ safety=true ∧ consent=true
abbrev registryApplies (authorizedAgency receivesNotice receivesAccess : Bool) :=
  authorizedAgency=true ∨ receivesNotice=true ∨ receivesAccess=true
abbrev webSubmission (intended : Bool) (businessDays : Nat) :=
  intended=true ∧ businessDays≤15

--@ 21135 16212 16215 16221 | 公众恐惧途径须指名、为人身安全作具结书面核实且同意；仅收通知者仍受VNR规则，网上申请补件第十五个工作日可达 | §172(k)和9.01、9.04、9.10，排除被害人独立资格，未把申请条件解释为全部案底访问权
theorem namedFear (sworn consent : Bool) (d : Nat) :
    (fearNotice true sworn true consent ↔ sworn=true ∧ consent=true) ∧
    ¬fearNotice true true false true ∧ registryApplies false true false ∧
    (webSubmission true d ↔ d≤15) ∧ ¬webSubmission false 1 := by
  simp [fearNotice, registryApplies, webSubmission]

abbrev registryDefault (declared misuseFinding : Bool) :=
  declared=false ∧ misuseFinding=false
abbrev cancellation (dead misuse invalid : Bool) :=
  dead=true ∨ misuse=true ∨ invalid=true
abbrev chapterRestriction (dead otherwiseRestricted : Bool) :=
  dead=false ∧ otherwiseRestricted=true
abbrev updated (moved dcjis authenticated : Bool) :=
  moved=true → dcjis=true ∨ authenticated=true

--@ 16213 16214 16216 16218 21160 | 更换地址后通知任一认可机关即可，联系信息失效可触发撤销；非目的使用获认定可能影响VNR保密，案底对象死亡解除本章传播限制不等于登记册公开 | 9.02、9.03、9.05和9.07，区分VNR、CORI与其他保密法，撤销或不再保密均非必然
theorem distinctConfidentiality (dead : Bool) :
    updated true false true ∧ updated true true false ∧ ¬updated true false false ∧
    cancellation false false true ∧ cancellation true false false ∧
    ¬registryDefault false true ∧ registryDefault false false ∧
    (chapterRestriction dead true ↔ dead=false) := by
  simp [updated, cancellation, registryDefault, chapterRestriction]

abbrev plannedRelease (days : Nat) := days≥14
abbrev urgentNotice (phone mail : Bool) := phone=true ∧ mail=true
abbrev custodyStatus (release lowerSecurity escape : Bool) :=
  release=true ∨ lowerSecurity=true ∨ escape=true

--@ 43787 16215 16220 | 受害人已登记时，转低戒备设施等可预知事件适用十四日预告门槛，脱逃走电话及邮件紧急通知双轨 | §3(t)和9.04、9.09协调读，紧急分支不假定逃脱可预见，排除异地转所及紧急法院放行等其他时钟
theorem noticeMode (phone mail : Bool) (d : Nat) :
    custodyStatus false true false ∧ custodyStatus false false true ∧
    (plannedRelease d ↔ 14≤d) ∧ ¬plannedRelease 13 ∧
    (urgentNotice phone mail ↔ phone=true ∧ mail=true) ∧ ¬urgentNotice true false := by
  simp [custodyStatus, plannedRelease, urgentNotice]


abbrev childDepartment (agency request foster adoption : Bool) :=
  agency=true ∧ request=true ∧ (foster=true ∨ adoption=true)
abbrev placement (licensed request parent household : Bool) (age : Nat) :=
  licensed=true ∧ request=true ∧ (parent=true ∨ (household=true ∧ age≥15))
abbrev childProvider (licensed exempt publicFunding : Bool) :=
  licensed=true ∨ (exempt=true ∧ publicFunding=true)
abbrev supportSearch (titleIV request paternity change protection : Bool) :=
  titleIV=true ∧ request=true ∧ (paternity=true ∨ change=true) ∧ protection=true

--@ 21137 21142 21140 | 寄养收养家庭核验中部门和持照安置机构各走其路，普通同住者在后一路满十五岁才列入；IV-D调取家庭暴力系统资料另有亲子或扶养目的和保护限制 | §§172B、F及D，限2018过渡期后新申请，parent取成年申请人，未以某路径落空否认另一法源，D仅举确定亲子和变更扶养
theorem childScopes (age : Nat) :
    childDepartment true true true false ∧ ¬childDepartment true false true true ∧
    (placement true true false true age ↔ age≥15) ∧
    childProvider false true true ∧ ¬childProvider false true false ∧
    supportSearch true true true false true ∧ ¬supportSearch true true false true false ∧
    ¬supportSearch true true false false true := by
  simp [childDepartment, placement, childProvider, supportSearch]

abbrev fingerprints (covered designated agreement prints signed : Bool) :=
  covered=true ∧ designated=true ∧ agreement=true ∧ prints=true ∧ signed=true
abbrev extraRequest (noDisposition incomplete : Bool) :=
  noDisposition=true ∨ incomplete=true
abbrev prohibitedCopy (request demand authorized : Bool) :=
  (request=true ∨ demand=true) ∧ authorized=false
abbrev bothSearches (background registry : Bool) := background=true → registry=true

--@ 21151 16150 | 拟收养人背景核查需预交指纹、同意书及机构手续并伴登记册核查；未载处置或其他缺项可请求补充材料，不等于可索要本人案底副本 | §172O(d)(f)(g)(j)(k)，指定申请及用户协议均满足，§151B例外限补问，2.10另查§172授权，不排除其他法律依据
theorem supplementary (missing incomplete : Bool) :
    fingerprints true true true true true ∧ ¬fingerprints true true true false true ∧
    ¬fingerprints true true true true false ∧ ¬bothSearches true false ∧
    (extraRequest missing incomplete ↔ missing=true ∨ incomplete=true) ∧
    extraRequest true false ∧ prohibitedCopy true false false ∧
    ¬prohibitedCopy false true true := by
  simp [fingerprints, bothSearches, extraRequest, prohibitedCopy]

abbrev townFingerprint (ordinance specified : Bool) := ordinance=true ∧ specified=true
abbrev licenseList (conviction related mayBar : Bool) :=
  conviction=true ∧ related=true ∧ mayBar=true
def municipalRemainder (fee : Nat) := fee-30

--@ 21138 21150 | 市镇以条例对指定职业设置指纹核查，三十美元入专项基金，余额仅可留作管理；另列可能取消资格的定罪须与职业直接相关 | §172B½收取足三十美元，§172N限有职业许可职权者，未把核验权限等同自动拒证
theorem occupationFees (fee : Nat) (h : fee≥30) :
    municipalRemainder fee + 30=fee ∧ townFingerprint true true ∧
    ¬townFingerprint false true ∧ licenseList true true true ∧
    ¬licenseList true false true ∧ ¬licenseList false true true := by
  simp [municipalRemainder, townFingerprint, licenseList]; omega

abbrev community (listed : Bool) (age : Nat) (disability service contact file : Bool) :=
  listed=true ∧ (age≥60 ∨ disability=true) ∧
    (service=true ∨ contact=true ∨ file=true)
abbrev facility (final current indirect information : Bool) :=
  (final=true ∨ current=true) ∧ (indirect=true ∨ information=true)

--@ 21139 21141 | 居家社区服务列名机构仅能接触档案也可能须查，非残障服务对象六十岁即达门槛；长期照护机构另覆盖现职和最终候选 | §172C的接收志愿者前路径及§172E个人信息或间接接触路径，后者固定老年对象，不推两者再传播例外相同
theorem indirectContact (age : Nat) :
    (community true age false false false true ↔ age≥60) ∧
    community true 45 true false true false ∧
    facility false true true false ∧ facility true false false true ∧
    ¬facility false false true true := by simp [community, facility]

abbrev camp (employee volunteer : Bool) := employee=true ∨ volunteer=true
abbrev youthProgram (age : Nat) (primary vendor contractor : Bool) :=
  age≤18 ∧ primary=true ∧ (vendor=true ∨ contractor=true)
abbrev schoolTaxi (contract direct unmonitored : Bool) :=
  contract=true ∧ direct=true ∧ unmonitored=true
abbrev reuseClimbing (prior : Prop) (months : Nat) :=
  prior ∧ months≤12
abbrev pairedChecks (first second actual fees : Nat) :=
  actual=max first second ∧ fees=1

--@ 21143 21144 21145 21147 | 儿童营志愿者、主业面向十八岁以下含十八的项目供应商、符合直接无监督条件的校车出租车雇员触发不同前查；攀岩兼岗十二月内复用或同时申报取最全面且一费 | §172G含未成年数据，H仅供应商承包商支路，I由公司交名单学校查，K先前已合法核验，整月且时点相同，深度假定可全序
theorem climbingWall (months first second : Nat) :
    (reuseClimbing (camp false true) months ↔ months≤12) ∧
    youthProgram 18 true true false ∧ ¬youthProgram 19 true false true ∧
    schoolTaxi true true true ∧ ¬schoolTaxi true true false ∧
    pairedChecks first second (max first second) 1 ∧
    ¬pairedChecks first second (max first second) 2 := by
  simp [reuseClimbing, camp, youthProgram, schoolTaxi, pairedChecks]

abbrev bankRelease (applicant homeOwnerProtection : Bool) :=
  applicant=true ∧ homeOwnerProtection=true
abbrev navigator (certified newHire : Bool) (gap : Nat) :=
  certified=true ∧ (newHire=true ∨ gap≥3)
abbrev waived (government certifiedNavigator : Bool) :=
  government=true ∨ certifiedNavigator=true

--@ 21146 21148 21136 | 银行主管对255F申请者的资料限房主抵押保护用途；认证医保导航组织不因免请求费而免新聘前及至少三年一次核查 | §172J与L限各自信息用途及复查最迟边界，§172A认证免收费，gap按距上次核查的精确周年，不排除更早复查
theorem dutyDespiteWaiver (gap : Nat) :
    bankRelease true true ∧ ¬bankRelease true false ∧ waived false true ∧
    navigator true true 0 ∧ (navigator true false gap ↔ gap≥3) ∧
    ¬navigator false true 0 := by simp [bankRelease, waived, navigator]

abbrev licenseeCheck (licensed possibleDirect : Bool) :=
  licensed=true ∧ possibleDirect=true
abbrev narrowerReading (licensed willDirect unmonitored : Bool) :=
  licensed=true ∧ willDirect=true ∧ unmonitored=true
abbrev noStaffReport (licensed noStaff filed : Bool) :=
  (licensed=true ∧ noStaff=true) → filed=true

--@ 21149 16116 16118 | 第122条持证者新聘背景核查，确定直接接触且有监督时§172M文字已命中而规章10.05(1)窄读未命中，合并保留法条则结果不变 | 只比两文本共同涵盖的物项及已确定直接接触者，10.05(4)另测无雇员报告，不把规章当作法定豁免
theorem statutoryFloor (monitorFree : Bool) :
    (licenseeCheck true true ∧ ¬narrowerReading true true monitorFree ↔
      monitorFree=false) ∧
    ((licenseeCheck true true ∨ narrowerReading true true monitorFree) ↔
      licenseeCheck true true) ∧
    ¬noStaffReport true true false ∧ noStaffReport true false false := by
  simp [licenseeCheck, narrowerReading, noStaffReport]


/- V. A single knowing CORI violation. Compare textual ceilings, never actual
   sanctions. Neither ceiling creates a duty to impose any specific sum. -/
abbrev voting (votes yes : Nat) := votes>0 ∧ yes≤votes ∧ votes*2≤yes*3
abbrev majorityCall (signers : Nat) := signers*2>18
abbrev chairCall (written : Bool) (signers : Nat) := written=true ∧ signers≥9

--@ 21124 16168 | 十八人满编时九人书面申请足令主席召集但未达多数自行召集，裁断须按在场且投票者三分之二，十二票投出时八票可达 | §168(a)(b)和2.28(1)，假定会议成立及程序已满足，未把全体十八人当作表决分母
theorem hearingVotes (n : Nat) :
    (chairCall true n ∧ ¬majorityCall n ↔ n=9) ∧
    ¬chairCall false 9 ∧ voting 12 8 ∧ ¬voting 12 7 ∧ ¬voting 18 8 := by
  simp [chairCall, majorityCall, voting]; omega

abbrev statutorySanction (knowing protectedOfficer : Bool) (fine : Nat) :=
  knowing=true ∧ protectedOfficer=false ∧ 0<fine ∧ fine≤5000
abbrev regulatorySanction (knowing : Bool) (fine : Nat) :=
  knowing=true ∧ 0<fine ∧ fine≤50000
abbrev layered (knowing protectedOfficer : Bool) (fine : Nat) :=
  statutorySanction knowing protectedOfficer fine ∧ regulatorySanction knowing fine

--@ 21124 16168 | 对同一项已认定明知违规的非豁免人，单读规章金额门槛而不能通过法条的整美元罚款恰为5001至50000 | §168(b)及2.28(3)(l)取同一委员会民事罚款，非§178刑事罚金，金额过筛不代表裁量应当行使或法院认可
theorem civilFineGap (fine : Nat) :
    (regulatorySanction true fine ∧ ¬statutorySanction true false fine ↔
      5001≤fine ∧ fine≤50000) ∧
    statutorySanction true false 5000 ∧ ¬statutorySanction true false 5001 ∧
    regulatorySanction true 5001 ∧ ¬regulatorySanction true 50001 := by
  simp [regulatorySanction, statutorySanction]; omega

--@ 21124 16168 | 在保留法定明知、善意履职执法者排除和五千上限的模型中，加入规章五万上限对所有金额完全无影响 | 两上限并用为明确模型假设，protectedOfficer仅指条文保护的具体行为，不作无效裁判
theorem civilFineNoChange (knowing officer : Bool) (fine : Nat) :
    (layered knowing officer fine ↔ statutorySanction knowing officer fine) ∧
    ¬layered true true 1 ∧ ¬layered false false 1 := by
  cases knowing <;> cases officer <;> simp [layered, statutorySanction, regulatorySanction] <;> omega

abbrev individualLimits (a b : Nat) := a≤5000 ∧ b≤5000
abbrev totalOnly (a b : Nat) := a+b≤10000

--@ 21124 | 两项分别认定后逐项上限蕴含合计不过一万，反之不然；给定正整数两项均不为零，总额至五千零一时合计检验足够，五千零二起存在误放 | 法条按每项计；合计审核器专为反例而设，第三合取只在一万以内且两项均正时量化，不声称实际使用或认定违法次数
theorem aggregationError (a b total : Nat) (limit : total≤10000) :
    (individualLimits a b → totalOnly a b) ∧
    totalOnly 6000 4000 ∧ ¬individualLimits 6000 4000 ∧
    ((∃ i j : Nat, 0<i ∧ 0<j ∧ i+j=total ∧ totalOnly i j ∧ ¬individualLimits i j) ↔
        total≥5002) := by
  unfold individualLimits totalOnly
  refine ⟨by omega, by omega, by omega, ?_⟩
  constructor
  · rintro ⟨i,j,h⟩
    omega
  · intro h
    exact ⟨5001,total-5001,by omega⟩

--@ 21124 16168 | 存在一个逐项适用五千上限不通过、但合计预算及规章单项上限都通过的双项均正方案，且总额恰达一万元 | 固定两项非豁免人已认定明知违规，金额仅作许可范围见证，合计检验为假设
theorem pairWitness :
    ∃ a b : Nat, a>0 ∧ b>0 ∧ a+b=10000 ∧ totalOnly a b ∧
      regulatorySanction true a ∧ regulatorySanction true b ∧ ¬individualLimits a b := by
  exact ⟨5001,4999,by decide⟩

abbrev translation (eligible filing response : Bool) (lead : Nat) :=
  eligible=true ∧ (filing=true ∨ response=true ∨ 15≤lead)
abbrev translatorCost (asked absent : Bool) := asked=true ∧ absent=true
abbrev hearingSchedule (notice witness : Nat) := notice≥30 ∧ witness≥21

--@ 16167 16168 | CORI听证提前三十日告知、州内证人传唤请求提前二十一日；翻译可随投诉或答复申请，其他通常提前十五日，申请后缺席可负费用 | 2.27(3)(c)(f)(5)及2.28(3)(f)，固定实际需要及机关提供翻译，排除自备翻译，不推自动课费
theorem languageAccess (lead : Nat) :
    (translation true false false lead ↔ 15≤lead) ∧
    translation true true false 9 ∧ translation true false true 8 ∧
    translatorCost true true ∧ ¬translatorCost false true ∧ ¬translatorCost true false ∧
    hearingSchedule 30 21 ∧ ¬hearingSchedule 30 20 ∧ ¬hearingSchedule 29 21 := by
  simp [translation, translatorCost, hearingSchedule]


/- VI. The subject's procedural protections are independent of access level. -/
abbrev deidentified (age gender race name birth : Bool) :=
  age=true ∧ gender=true ∧ race=true ∧ name=false ∧ birth=false
abbrev designatedSearch (approved : Bool) (searches dollars : Nat) :=
  approved=true ∧ dollars=3*searches

--@ 21123 21125 | 季度逮捕数据须保留年龄、性别、种族但排除姓名出生日期；另存的缓刑假释档案对获指定教育机构按检索次数收费 | §167A(i)假设其余必填信息完整且已去标识，§168A限指定非公共查阅，未将三美元套到公开数据
theorem twoFiles (n : Nat) :
    deidentified true true true false false ∧ ¬deidentified false true true false false ∧
    ¬deidentified true true true false true ∧ designatedSearch true n (3*n) ∧
    ¬designatedSearch false n (3*n) ∧ ¬designatedSearch true n (3*n+1) := by
  simp [deidentified, designatedSearch]

abbrev selfAudit (subject representative attorney justiceQuery : Bool) :=
  (subject=true ∨ representative=true ∨ attorney=true) ∧ justiceQuery=false
abbrev mailAudit (eligible : Prop) (notarized : Bool) (gapDays : Nat) :=
  eligible ∧ notarized=true ∧ gapDays≥90

--@ 21122 21135 16165 | 自审报告不含刑事机关查询；本人及授权代表或受托律师可申请，一般申请人邮寄须公证，前次后九十日恢复一次免费 | §167、§172(g)与2.25，按两次无其他申请的整日间隔，另有费用豁免者除外，未把需付费解作不准查
theorem subjectAudit (d : Nat) :
    (mailAudit (selfAudit false true false false) true d ↔ 90≤d) ∧
    ¬mailAudit (selfAudit true false false false) false 90 ∧
    ¬selfAudit true false false true ∧ selfAudit false false true false ∧
    ¬selfAudit false false false false := by simp [selfAudit, mailAudit]

abbrev correctRoute (trial error : Bool) :=
  error=true ∧ trial=false
abbrev databaseUpdate (court probation : Bool) := court=true ∨ probation=true

--@ 21154 16166 | 纠错申诉不使DCJIS有权直接改初审法院记录；一旦法院或缓刑专员改正，资料库须反映更正 | 2.26仅测初审档案权限障碍，非初审记录排除该障碍仍须另有权限，§175假定已作有效更正
theorem relayCorrection (err : Bool) :
    ¬correctRoute true err ∧ databaseUpdate false true ∧ databaseUpdate true false ∧
    ¬databaseUpdate false false := by simp [correctRoute, databaseUpdate]

abbrev renewal (person signed trained terms : Bool) :=
  signed=true ∧ (person=true ∨ (trained=true ∧ terms=true))
abbrev violationClock (hours : Nat) := hours≤72
abbrev auditIntermediary (noncooperation revoked : Bool) :=
  ¬(noncooperation=true ∧ revoked=true)

--@ 16144 16163 | 双年续期均重签协议，非个人公众另重训并同意条款；知悉违规后七十二小时报告，不配合审计被撤权后不能改由消费者报告机构取得 | 2.04(8)(9)与2.23(2)，期限指知悉至报告，未将可能撤权视为自动撤权
theorem renewalAndAudit (personal : Bool) (hours : Nat) :
    (renewal personal true false false ↔ personal=true) ∧
    ¬renewal true false true true ∧ renewal false true true true ∧
    (violationClock hours ↔ hours≤72) ∧ ¬auditIntermediary true true := by
  simp [renewal, violationClock, auditIntermediary]

abbrev standard (felony order : Bool) (age : Nat) :=
  ((felony=true ∨ order=true) ∧ age≤10) ∨ age≤5
abbrev openCheck (felony : Bool) (punishable age : Nat) :=
  (felony=true ∧ ((punishable≥5 ∧ age≤10) ∨ age≤2)) ∨ age≤1
abbrev personalTier (juvenile sealed expunged : Bool) :=
  juvenile=false ∧ sealed=false ∧ expunged=false

--@ 21135 16145 16146 | 无特殊例外与后项定罪时，保护令违令按重罪走十年而普通轻罪五年，差集为后五年；公众查询五年刑门槛与本人所取Required 2排除另计 | §172(a)(3)仅列c.209A §7和258E §9，2.05及2.06取处置或释放较晚者精确周年，按含末界建模，无未结案、终身项及其他法律改变
theorem reclassification (age : Nat) :
    (standard false true age ∧ ¬standard false false age ↔ 5<age ∧ age≤10) ∧
    openCheck true 5 10 ∧ ¬openCheck true 4 3 ∧ openCheck true 4 2 ∧
    ¬personalTier true false false ∧ ¬personalTier false true false ∧
    ¬personalTier false false true ∧ personalTier false false false := by
  simp [standard, openCheck, personalTier]; omega

abbrev priorVisible (own newConviction pendingOnly : Bool) :=
  own=true ∨ (newConviction=true ∧ pendingOnly=false)

--@ 16145 21135 | 一条已过自身期限的旧成年定罪，新出现的有效定罪可带出旧项，仅有未决指控不触发该扩展 | §172(a)(3)和2.05(4)(b)，固定较新项命中回溯窗，非封存非抹除，无特殊常设项
theorem convictionLink (newer : Bool) :
    (priorVisible false newer false ↔ newer=true) ∧
    ¬priorVisible false false true ∧ priorVisible true false true := by simp [priorVisible]

abbrev generalConsent (openAccess agency authorized consent : Bool) :=
  openAccess=true ∨ (agency=true ∧ authorized=true) ∨ consent=true
abbrev afterDeath (deceased certificate acceptedProof : Bool) :=
  deceased=true ∧ (certificate=true ∨ acceptedProof=true)

--@ 16164 21160 | 本人授权前通常不得请求，开放查询或刑事机关合法刑事目的例外；死亡后不以死亡证明原件为唯一证明手段 | 2.24仅授权门槛，死亡资料需有效证明或机关认可其他合理证明，§178B仅解除本章传播限制
theorem deathEvidence (c proof : Bool) :
    (afterDeath true c proof ↔ c=true ∨ proof=true) ∧
    ¬afterDeath false true true ∧ generalConsent true false false false ∧
    generalConsent false true true false ∧ ¬generalConsent false true false false := by
  simp [generalConsent, afterDeath]

abbrev lawFirm (same current uninterrupted directly : Bool) (months : Nat) :=
  same=true ∧ current=true ∧ uninterrupted=true ∧ directly=true ∧ months<12
abbrev beyondPublic (litigation signedOrder : Bool) :=
  litigation=true ∧ signedOrder=true
abbrev representativeAccess (paper registered signed verified : Bool) :=
  paper=true ∨ (registered=true ∧ signed=true ∧ verified=true)

--@ 16146 16147 16148 | 同所后任律师一年内沿用原宣誓须代理持续且直接代理，前委托人超公开范围的诉讼路径另要签署法院令；授权代表可用完整纸表替代网办 | 2.06至2.08，按整月且避开一年届满日，paper指向机关交原件且手续完备，排除重复索取前委托人信息
theorem continuity (same uninterrupted : Bool) :
    (lawFirm same true uninterrupted true 11 ↔ same=true ∧ uninterrupted=true) ∧
    ¬lawFirm true false true true 2 ∧ ¬lawFirm true true true true 13 ∧
    ¬beyondPublic true false ∧ beyondPublic true true ∧
    representativeAccess true false false false ∧ ¬representativeAccess false true false true := by
  simp [lawFirm, beyondPublic, representativeAccess]

abbrev privateAide (age : Nat) (disabled inHome specialForm : Bool) :=
  (age≥60 ∨ disabled=true) ∧ inHome=true ∧ specialForm=true
abbrev normalAdverse (covered specialForm basis : Bool) :=
  covered=true ∧ specialForm=false ∧ basis=true

--@ 16142 16149 16160 | 六十岁以上含六十或残障者按居家协助专表筛查进入Required 2并退出2.20通常程序 | 2.02和2.09(1)，仅排除所指规章条，不能据以免除§171A、其他法或歧视限制
theorem aideException (age : Nat) :
    (privateAide age false true true ↔ age≥60) ∧
    privateAide 40 true true true ∧ ¬privateAide 75 false false true ∧
    ¬normalAdverse true true true ∧ normalAdverse true false true := by
  simp [privateAide, normalAdverse]

abbrev electronicForm (signed certified priorNotary upload : Bool) :=
  signed=true ∧ certified=true ∧ priorNotary=true ∧ upload=true
abbrev videoFollow (reported proper : Bool) (days : Nat) :=
  reported=true → (proper=true ∧ days≤7)
abbrev replaceForm (fresh exact verified : Bool) :=
  fresh=true ∧ (exact=true ∨ verified=true)

--@ 16151 16152 16153 | 网上公证表须事前提交且仍需签名核证，视频后实际到场七日内复核，逾一年逐字一致只免重验不能免新表 | 取2.11(5)(d)(e)、2.12和2.13，公证交付含上传或传送，避开2020至2021过渡，非完全一致仅测姓名或出生日期变化
theorem electronicChecks (d : Nat) :
    electronicForm true true true true ∧ ¬electronicForm true true false true ∧
    ¬electronicForm true false true true ∧
    (videoFollow true true d ↔ d≤7) ∧ videoFollow false false d ∧
    replaceForm true true false ∧ ¬replaceForm false true true ∧
    ¬replaceForm true false false := by simp [electronicForm, videoFollow, replaceForm]

abbrev ackMaintenance (signature request untilDate : Nat) :=
  signature+12≤untilDate ∧ request+12≤untilDate
abbrev mayRecheck (notice stillValid : Bool) (months : Nat) :=
  notice=true ∧ stillValid=true ∧ months<12

--@ 21135 16151 16153 | 签名早于请求时，保存至少一年的两种起算点并用由请求日支配；仍在保存期不保证可再次核查 | §172(c)与2.11(7)(8)(10)(11)及2.13，精确月日，排除周年当日新请求，stillValid含在职及许可证仍有效
theorem signatureClock (s r u : Nat) (h : s≤r) :
    (ackMaintenance s r u ↔ r+12≤u) ∧ ¬mayRecheck false true 1 ∧
    ¬mayRecheck true false 3 ∧ mayRecheck true true 11 := by
  simp [ackMaintenance, mayRecheck]; omega

abbrev copyTime (lastWork decision destruction : Nat) :=
  destruction≤max lastWork decision+7
abbrev logTime (shared destruction : Nat) := shared+7≤destruction
abbrev externalTracking (lawful approvedMOA log : Bool) :=
  lawful=true ∧ (approvedMOA=true ∨ log=true)

--@ 21135 16154 16159 | 同一销毁日同时满足副本七年上限与二次传播日志七年下限的充要条件是传播不晚于末次任职与终局决定较晚日，逐项销毁则无此限制 | §172(f)一年日志作下限，2.19无备忘录且逐次记录，2.14副本，无其他法律或法院命令，时间按整年，不推日志可替代案底
theorem preservationConflict (work decision shared : Nat) :
    (∃ stop : Nat, copyTime work decision stop ∧ logTime shared stop) ↔
      shared≤max work decision := by
  unfold copyTime logTime
  constructor
  · rintro ⟨stop,ha,hb⟩
    omega
  · intro h
    exact ⟨shared+7,by omega⟩

abbrev cloud (access password encrypted agreement : Bool) :=
  access=true ∧ password=true ∧ encrypted=true ∧ agreement=true
abbrev destroyCopies (device backup degaussed overwritten : Bool) :=
  device=true ∧ backup=true ∧ (degaussed=true ∨ overwritten=true)

--@ 16154 16155 16159 | 外部合法提供记载于电子日志时，云存储须满足权限、密码、加密及合规协议，电子销毁另须删备份和消磁或多次覆写 | 2.19(2)(4)与2.14、2.15，限日志路径，协议替代仅测2.19，排除保存期未届
theorem logSecurity (backup : Bool) :
    externalTracking true false true ∧ ¬externalTracking false true true ∧
    cloud true true true true ∧ ¬cloud true true true false ∧ ¬cloud true true false true ∧
    (destroyCopies true backup false true ↔ backup=true) ∧
    destroyCopies true true true false ∧ ¬destroyCopies true true false false := by
  simp [externalTracking, cloud, destroyCopies]


/- VII. Adverse actions, delegated decisions and housing. -/
abbrev criminalHistory (inMA identifies alleged : Bool) :=
  inMA=true ∧ identifies=true ∧ alleged=true
abbrev atInterview (questions copy source : Bool) :=
  questions=true → copy=true ∧ source=true
abbrev laterCopy (adverse earlierCopy : Bool) :=
  adverse=true ∧ earlierCopy=false
abbrev preDecision (adverse someCopy source : Bool) :=
  adverse=true → someCopy=true ∧ source=true

--@ 21134 16142 16156 16179 | 面询前已交同一记录可消除§171A再次给副本之要求，但规章要求的来源说明不由此消失，公开警方日志也可能属犯罪史资料 | 只比就业和住房两个情形，2.16与5.10按先前已提供同一资料理解，排除更换资料以及另行不利行动通知义务
theorem priorDisclosure (source : Bool) :
    criminalHistory true true true ∧ ¬criminalHistory true false true ∧
    ¬laterCopy true true ∧ laterCopy true false ∧
    (atInterview true true source ∧ preDecision true true source ↔ source=true) ∧
    ¬atInterview true false true := by
  simp [criminalHistory, laterCopy, atInterview, preDecision]

abbrev policyThreshold (dcjis other : Nat) := dcjis+other≥5
abbrev necessaryList (months : Nat) := months≤6
abbrev specialized (industry : Bool) (dcjis other : Nat) :=
  industry=true ∨ policyThreshold dcjis other

--@ 21134 16158 16176 16132 | 年度五查门槛计其他来源；若将住房者和CRA的shall独立阅读，与仅援引通用门槛的读法仅在未满五次时不同，半年知悉名单更新另算 | 2.18、5.07、11.07交叉援引，列两种可检验读法，未断言专项主体五次以下一律豁免或必负政策义务
theorem industryReading (d n : Nat) :
    (specialized true d n ∧ ¬policyThreshold d n ↔ d+n<5) ∧
    policyThreshold 3 2 ∧ necessaryList 6 ∧ ¬necessaryList 7 := by
  simp [specialized, policyThreshold, necessaryList]

abbrev ordinaryProcess (notice basis dispute corrected recorded : Bool) :=
  notice=true ∧ basis=true ∧ dispute=true ∧ corrected=true ∧ recorded=true
abbrev permitProcess (appeal contest finalNotice recorded : Bool) :=
  appeal=true ∧ contest=true ∧ finalNotice=true ∧ recorded=true
abbrev challengeRoute (publicProgram appeal dispute : Bool) :=
  if publicProgram then appeal=true else dispute=true

--@ 16160 16161 16183 | 普通求职拒绝前须给异议机会与更正指引，许可上诉程序须容准确性异议；住房条款分别列申请人异议机会与公共住房上诉信息 | 限DCJIS案底构成依据，普通住房取私人房东，补助取公房机关，仅比列项，未从一项明文缺失推定其他法不适用
theorem disputeChannels (appeal dispute : Bool) :
    ordinaryProcess true true true true true ∧ ¬ordinaryProcess true true false true true ∧
    ¬ordinaryProcess true true true false true ∧ ¬permitProcess true false true true ∧
    permitProcess true true true true ∧
    (challengeRoute true appeal dispute ∧ ¬challengeRoute false appeal dispute ↔
       appeal=true ∧ dispute=false) := by
  simp [ordinaryProcess, permitProcess, challengeRoute]

abbrev proceeding (party defense discovery : Bool) :=
  (party=true ∧ defense=true) ∨ discovery=true
abbrev publicFiling (eligible : Prop) (order : Bool) :=
  eligible ∧ order=true
abbrev regulator (overseen requested ownEmployees : Bool) :=
  overseen=true ∧ requested=true ∧ ownEmployees=true

--@ 16156 16157 | 诉讼中为抗辩或证据开示转交不等于可公开提交，法院令另计；应监管者要求传送仅限相应雇员或持证人 | §2.16(2)与2.17排除其他法律特别许可，未以法院令替代送交条件
theorem noPublicFiling (order : Bool) :
    proceeding false false true ∧
    (publicFiling (proceeding true true false) order ↔ order=true) ∧
    ¬publicFiling (proceeding false false true) false ∧
    regulator true true true ∧ ¬regulator true true false := by
  simp [publicFiling, proceeding, regulator]

abbrev rentalScope (listed rents program : Bool) (days : Nat) :=
  listed=true ∧ rents=true ∧ program=false ∧ days≥30
abbrev marketStandard (registered final applicant market : Bool) :=
  registered=true ∧ final=true ∧ applicant=true ∧ market=true
abbrev assistedRequired (registered final applicant assisted : Bool) :=
  registered=true ∧ final=true ∧ applicant=true ∧ assisted=true
abbrev isMarket (privateBase voucher : Bool) :=
  privateBase=true ∨ voucher=true
abbrev isSubsidized (program voucher : Bool) :=
  program=true ∧ voucher=false
abbrev housingAgent (manager broker publicBody : Bool) :=
  manager=true ∨ broker=true ∨ publicBody=true

--@ 16142 16170 16171 | 租房申请定义在5.02未复述2.02三十日和项目限定，列名管理公司为三十日以上普通住房租赁筛查时满足共同条件 | 仅核两处定义共同明确覆盖的普通市场及补助租赁，5.02有交叉并入，未判定短租法律效果
theorem sharedScope (n : Nat) :
    (housingAgent true false false ∧ rentalScope true true false n ↔ n≥30) ∧
    housingAgent false true false ∧ housingAgent false false true ∧
    ¬rentalScope true true true 90 ∧ ¬rentalScope true false false 90 := by
  simp [housingAgent, rentalScope]

--@ 16171 16172 16173 16174 | 兼管补助及市场房的管理公司，对私人市场房收券的申请仍走市场房标准级而非补助房特别级，仅在申请末步看申请人；同住非申请人不可沿用标准级 | 固定为市场单元收券而非项目单元，voucher仅指该情形，已满足其他手续，未否定其他人开放查询
theorem voucherClassification (reg final voucher : Bool) :
    (isMarket false voucher ∧ ¬isSubsidized true voucher ↔ voucher=true) ∧
    (marketStandard reg final true (decide (isMarket true true)) ↔ reg=true ∧ final=true) ∧
    ¬assistedRequired true true true (decide (isSubsidized true true)) ∧
    assistedRequired true true true true ∧
    ¬marketStandard true true false true ∧ ¬assistedRequired true false true true := by
  cases voucher <;> simp [isMarket, isSubsidized, marketStandard, assistedRequired]

abbrev housingCopy (paper electronic : Bool) := paper=true ∨ electronic=true
abbrev disclosureReady (copy : Prop) (source cra report rights : Bool) :=
  copy ∧ source=true ∧ (cra=true → report=true ∧ rights=true)

--@ 16171 16179 16183 | 在住房拟拒决定中只让查看或给摘要均非交副本；若资料经CRA取得，还须消费者报告与权利摘要 | 5.02、5.10及5.14(1)，电子版可用，先前无同一副本，其他告知要件固定，CRA材料与案底副本区分
theorem copyNotSummary (report rights : Bool) :
    (disclosureReady (housingCopy false true) true true report rights ↔
      report=true ∧ rights=true) ∧
    ¬disclosureReady (housingCopy false false) true true true true ∧
    disclosureReady (housingCopy true false) true false false false := by
  simp [housingCopy, disclosureReady]

abbrev toOwner (management housingAuthority responsibleInstead : Bool) :=
  management=true ∨ (housingAuthority=true ∧ responsibleInstead=false)
abbrev housingExternal (grant : Prop) (logged : Bool) :=
  grant ∧ logged=true
abbrev useRental (market rental subsidy : Bool) :=
  (market=true ∧ rental=true) ∨ (market=false ∧ subsidy=true)

--@ 16180 16181 16182 | 公房机关代业主负责适格核验时不能套用向业主发送的例外，通常外送另须入日志；补助核查资料不能转作市场租房评价 | 5.11至5.13限本申请单元，按5.12逐次登记要求，假设无其他法律授权或备忘录路径
theorem ownerException (responsible logged : Bool) :
    (housingExternal (toOwner false true responsible) logged ↔
      responsible=false ∧ logged=true) ∧
    toOwner true false true ∧ ¬useRental false true false ∧
    useRental false false true ∧ useRental true true false := by
  simp [housingExternal, toOwner, useRental]

abbrev priorAuthorizations (designation notice separate ack identified : Bool) :=
  designation=true ∧ notice=true ∧ separate=true ∧ ack=true ∧ identified=true
abbrev incorporated (text fieldsHere fieldsElse : Bool) :=
  text=true ∧ (fieldsHere=true ∨ fieldsElse=true)

--@ 16162 16184 16130 | 雇主或房东委托消费者报告机构时，案底确认表不能代替单独书面授权；CRA纳入自用确认文字还要有完整字段 | 2.22、5.15及11.05(3)，固定另有单页通知、登记、合规声明及授权范围，合并确认表不等于合并独立授权
theorem twoSignatures (separate ack : Bool) :
    (priorAuthorizations true true separate ack true ↔ separate=true ∧ ack=true) ∧
    ¬priorAuthorizations true false true true true ∧
    incorporated true false true ∧ ¬incorporated true false false ∧
    ¬incorporated false true true := by simp [priorAuthorizations, incorporated]

abbrev craActor (regular thirdParty interstate paid cooperative : Bool) :=
  regular=true ∧ thirdParty=true ∧ interstate=true ∧ (paid=true ∨ cooperative=true)
abbrev delegation (cra client appointed : Bool) (asked entitled : Nat) :=
  cra=true ∧ client=true ∧ appointed=true ∧ asked≤entitled
abbrev selfPurpose (own publicLawful : Bool) :=
  own=true ∨ publicLawful=true

--@ 16126 16127 16128 16129 16139 | 非营利合作机构也能构成CRA，代客户查询要双方登记及授权且不得越过客户级别；自身招聘和合法开放查询另有路径 | 11.01至04及11.14，固定经常汇编消费者信息供第三人且使用州际商业工具，取同一有序级别族，客户授权未撤回，不研究失效账号的开放例外
theorem agentCeiling (asked permitted : Nat) :
    craActor true true true false true ∧ ¬craActor true true false true true ∧
    (delegation true true true asked permitted ↔ asked≤permitted) ∧
    ¬delegation true false true 1 2 ∧ ¬delegation false true true 1 2 ∧
    selfPurpose true false ∧ selfPurpose false true := by
  simp [craActor, delegation, selfPurpose]

abbrev decisionMaker (receives decides : Bool) :=
  receives=true ∧ decides=true
abbrev storage (authorized : Prop) (obtained stop : Nat) :=
  authorized ∧ stop≤obtained+7
abbrev homeStorage (residence decision stop : Nat) :=
  stop≤max residence decision +7
abbrev paperEnd (shred burned : Bool) := shred=true ∨ burned=true

--@ 16133 16136 16177 | 受托作决定的CRA从取得日起最多七年，房东从迁出与决定较晚日起最多七年；只接收不决策的CRA连短期存储也不在例外内 | 11.08(1)(4)和5.08(2)按年比较，不据11.08(2)错位引号推延长，不含法院命令与其他保存义务
theorem twoStorageDates (got residence decision stop : Nat) :
    (homeStorage residence decision stop ∧ ¬storage (decisionMaker true true) got stop ↔
      got+7<stop ∧ stop≤max residence decision+7) ∧
    ¬storage (decisionMaker true false) got got := by
  simp [homeStorage, storage, decisionMaker]; omega

--@ 16134 16178 16155 | 房屋核查者与消费者报告机构都转引2.15，纸本可碎毁或焚毁，电子副本的设备和备份删除为并列必要条件 | 只测达到合法销毁时点后的手段，电子另须消磁或符合规定的覆写，不把单纯删除当完成
theorem mediaDifference (device backup : Bool) :
    paperEnd true false ∧ paperEnd false true ∧ ¬paperEnd false false ∧
    (destroyCopies device backup true false ↔ device=true ∧ backup=true) ∧
    ¬destroyCopies true true false false := by simp [paperEnd, destroyCopies]

abbrev disputeInquiry (claim frivolous : Bool) := claim=true ∧ frivolous=false
abbrev notifyDepartment (claim official : Bool) := claim=true ∧ official=true
abbrev sendBeforeClient (report summary dispute secured : Bool) :=
  report=true ∧ summary=true ∧ dispute=true ∧ secured=true

--@ 16136 16137 | CRA获授权拟拒时须在报告客户前给相应披露及异议机会，不得以不安全邮件发案底；无理异议例外只见于调查句 | §11.12(2)两句分别读取，固定有合理根据认定无理，官方来源的书面通知附原异议，未排除其他法限制
theorem twoComplaintDuties (frivolous : Bool) :
    (notifyDepartment true true ∧ ¬disputeInquiry true frivolous ↔ frivolous=true) ∧
    ¬notifyDepartment true false ∧
    ¬sendBeforeClient true true true false ∧
    ¬sendBeforeClient true true false true ∧ sendBeforeClient true true true true := by
  simp [disputeInquiry, notifyDepartment, sendBeforeClient]

abbrev housingAudit (landlord agent cra fromDepartment : Bool) :=
  (landlord=true ∨ agent=true ∨ cra=true) ∧ fromDepartment=true
abbrev otherPurpose (employer publicRole : Bool) := employer=true ∨ publicRole=true
abbrev veteranNoFee (org staff volunteer veteranHoused : Bool) :=
  org=true ∧ (staff=true ∨ volunteer=true ∨ veteranHoused=true)

--@ 16185 16138 16163 | 房东、中介与CRA从DCJIS取得案底均进入2.23审计，因不合作被撤权者即使通过中介也受限制 | 5.16和11.13均指2.23，不以第三方角色排除审计，仅校验这两个转引的主体与来源条件
theorem sharedAudit (source : Bool) :
    (housingAudit true false false source ↔ source=true) ∧
    housingAudit false false true true ∧ housingAudit false true false true ∧
    ¬auditIntermediary true true ∧ ¬housingAudit false false true false := by
  simp [housingAudit, auditIntermediary]

--@ 16186 16187 21136 | 退伍军人组织作为房东仍可依雇主路径核查，其雇员、志愿者及获供住房退伍军人为明列免收费情形 | 5.17和5.18及§172A仅测所列豁免和角色保留，其他访问条件及豁免另核，免收费不扩大查询权限
theorem veteransHousing (employee volunteer housed : Bool) :
    (veteranNoFee true employee volunteer housed ↔
       employee=true ∨ volunteer=true ∨ housed=true) ∧
    ¬veteranNoFee false true false true ∧
    otherPurpose true false ∧ otherPurpose false true := by
  simp [veteranNoFee, otherPurpose]


abbrev sectionTwo (icori : Bool) := icori=true
abbrev breachReview (usesSystem accessWrong disclosureWrong : Bool) :=
  sectionTwo usesSystem ∧ (accessWrong=true ∨ disclosureWrong=true)
abbrev otherPowers (validBefore specificHeldInvalid : Bool) :=
  validBefore=true ∧ specificHeldInvalid=false

--@ 16141 16167 16168 16169 | 个人iCORI使用者的违规披露仍可投诉；假设仅罚款分项被认定无效，其余未被认定无效的传唤与再查权限不会因此消灭 | 2.01(2)适用范围、2.27(1)、2.28(3)(c)(g)及2.29，假设判决范围，不主张已有判例或2.01(3)提供上限优先依据
theorem narrowSeverance (wrong summonsInvalid : Bool) :
    (breachReview true false wrong ↔ wrong=true) ∧
    breachReview true true false ∧
    (otherPowers true summonsInvalid ↔ summonsInvalid=false) ∧
    ¬otherPowers true true ∧ otherPowers true false := by
  simp [breachReview, sectionTwo, otherPowers]


/- VIII. Remedies for wrongful convictions.
   A state-court acquittal after retrial is not itself the innocence test. -/
abbrev pardonRoute (full written : Bool) := full=true ∧ written=true
abbrev reliefOutcome (vacatedDismissed noRetrialTerminated acquitted : Bool) :=
  vacatedDismissed=true ∨ noRetrialTerminated=true ∨ acquitted=true
abbrev eligibleJudicial (outcome : Prop) (supportsInnocence pending possible : Bool) :=
  outcome ∧ supportsInnocence=true ∧ pending=false ∧ possible=false
abbrev judicialTimeliness (years tolled : Nat) := years≤tolled+3
abbrev pleaOK (plea undone warningOnly : Bool) :=
  plea=false ∨ (undone=true ∧ warningOnly=false)
abbrev termOK (sentence served : Nat) (lesser : Bool) (lesserMax : Nat) :=
  sentence≥12 ∧ served>0 ∧ (lesser=true → served≥lesserMax+12)

--@ 43809 43817 | 获准重审后无罪已进入§9交付章文的结果分支，但§1(B)司法途径还须理由倾向证明无辜且无关联可诉或在诉程序；特赦途径另须州长书面明示 | §9(A)只取所引(a)结果，固定有管辖权的州法院；§1(B)门槛与(C)清楚且有说服力证明分列，书面收讫不作诉权条件
theorem reliefNotMerits (grounds pending possible : Bool) :
    reliefOutcome false false true ∧
    (eligibleJudicial (reliefOutcome false false true) grounds pending possible ↔
      grounds=true ∧ pending=false ∧ possible=false) ∧
    ¬eligibleJudicial (reliefOutcome false false true) false false false ∧
    pardonRoute true true ∧ ¬pardonRoute true false := by
  simp [eligibleJudicial, reliefOutcome, pardonRoute]

--@ 43809 43816 | 满足司法救济及其他(B)条件后起三年钟，州方挑战救济的停止期只改变本来超过三年且超期不长于停止期的请求 | 不含特赦路径、日历边界和重复期间，精确周年，州方挑战在时效届满前、停止期间已去重
theorem judicialToll (t e : Nat) (valid : t≤e) :
    ((judicialTimeliness e t ↔ e-t≤3) ∧
      (judicialTimeliness e t ∧ ¬judicialTimeliness e 0 ↔ 3<e ∧ e≤3+t)) := by
  unfold judicialTimeliness; omega

--@ 43809 | 判处一年以上含一年和实际服刑一部分须区分，有较轻内含轻罪时还须多服满一年，仅据移民告知瑕疵撤认罪不能过此关 | §1(C)(iii)(iv)(vii)限月份整数，已满足唯一羁押基础及其余无罪证明，不推单凭服刑可胜诉
theorem servedNotSentenced (maximum served : Nat) :
    termOK 12 1 false 0 ∧ ¬termOK 11 11 false 0 ∧
    (termOK (served+12) served true maximum ↔ maximum+12≤served) ∧
    ¬pleaOK true true true ∧ pleaOK true true false ∧ pleaOK false false true := by
  simp [termOK, pleaOK]; omega

abbrev recordedEvidence (unavailable declines relevantSworn reviewed helpful : Bool) :=
  (unavailable=true ∨ declines=true) ∧ relevantSworn=true ∧ reviewed=true ∧ helpful=true
abbrev settlementApproval (value : Nat) (finance : Bool) :=
  value≤80000 ∨ finance=true
abbrev releaseBar (written fraud : Bool) := written=true ∧ fraud=false

--@ 43812 | 原案受害人拒绝作证不等于宣誓旧证词自动采纳，仍要司法审查及有助认定；总检察长和解逾八万须先批且书面接受受欺诈例外 | §4固定此前证词经记录且在相关程序中，和解批准仅指行政财政主管，书面终局限同一事项
theorem evidenceAndDisposition (n : Nat) :
    recordedEvidence false true true true true ∧
    ¬recordedEvidence false true true false true ∧
    ¬recordedEvidence true false true true false ∧
    (¬settlementApproval n false ↔ n>80000) ∧
    ¬releaseBar true true ∧ releaseBar true false := by
  simp [recordedEvidence, settlementApproval, releaseBar]

abbrev preliminary (motion successLikely favorableRuling : Bool) :=
  motion=true ∧ successLikely=true ∧ favorableRuling=true
abbrev finalRemedies (meets notBarred : Bool) :=
  meets=true ∧ notBarred=true
abbrev judgmentLimit (damages punitive interest : Nat) :=
  damages≤1000000 ∧ punitive=0 ∧ interest=0
abbrev costsDue (prevails : Bool) := prevails=true

--@ 43809 43813 43814 | 初步胜诉概率证明且获准后服务及减免命令不以最终胜诉为前提；判赔不含惩罚性金额、判前后利息且总限百万，胜诉诉费另列 | §1(G)、§5(A)(E)、§6，假定合格教育机构与必要服务，无§2阻却，未判费用是否计入总限
theorem interimOrder (amount : Nat) :
    preliminary true true true ∧ ¬finalRemedies false true ∧ ¬costsDue false ∧
    costsDue true ∧ ¬preliminary true false true ∧
    (judgmentLimit amount 0 0 ↔ amount≤1000000) ∧
    ¬judgmentLimit amount 1 0 ∧ ¬judgmentLimit amount 0 1 := by
  simp [preliminary, finalRemedies, costsDue, judgmentLimit]

abbrev recordsOrder (judgment hearing agreement filed directly : Bool) :=
  directly=true ∧ ((judgment=true ∧ hearing=true) ∨ (agreement=true ∧ filed=true))
abbrev noRecord (sealed expunged : Bool) := sealed=true ∨ expunged=true

--@ 43815 | 直接相关的三类核心记录经胜诉另行听证或和解约定提交可触发命令；封存和抹除均支持就业申请答无记录 | §7(A)(C)(E)固定通知和陈述机会，其他机构的(B)裁量及无约定时仍可提申请不并入强制分支
theorem recordsAfterJudgment (hearing filed : Bool) :
    (recordsOrder true hearing false false true ↔ hearing=true) ∧
    (recordsOrder false false true filed true ↔ filed=true) ∧
    ¬recordsOrder true true true true false ∧
    noRecord false true ∧ noRecord true false ∧ ¬noRecord false false := by
  simp [recordsOrder, noRecord]


/- IX. Public tort liability and indemnification are different questions. -/
abbrev fosterCovered (licensed injuredChild intentional wantonAndWillful gross : Bool) :=
  licensed=true ∧ injuredChild=true ∧ intentional=false ∧
    wantonAndWillful=false ∧ gross=false
abbrev serious (disfigurement impairment death : Bool) :=
  disfigurement=true ∨ impairment=true ∨ death=true
abbrev recoveryLimit (mbta : Bool) (severity : Prop) (value : Nat) :=
  value≤100000 ∨ (mbta=true ∧ severity)

--@ 43766 43772 | MBTA严重身体伤害的十万美元上限例外，死亡单独即足；获许寄养人面对受照护儿童索赔时重大过失另使雇员拟制失效 | §§1及2为两个独立定义检验，严重伤害只解除特定限额，寄养限临时羁护且损害有因果，未推责任成立
theorem transitException (value : Nat) :
    (recoveryLimit true (serious false false true) value ∧
      ¬recoveryLimit false (serious false false true) value ↔ value>100000) ∧
    ¬recoveryLimit true (serious false false false) 100001 ∧
    fosterCovered true true false false false ∧ ¬fosterCovered true true false false true := by
  simp [recoveryLimit, serious, fosterCovered]

abbrev specificAssurance (explicit victimOrFamily reliance onlyReport : Bool) :=
  explicit=true ∧ victimOrFamily=true ∧ reliance=true ∧ onlyReport=false
abbrev policingExclusion (inadequate driving custody : Bool) (assurance : Prop) :=
  inadequate=true ∧ driving=false ∧ custody=false ∧ ¬assurance
abbrev harmExclusion (prevent original : Bool) (assurance : Prop)
    (worse maintenance patient : Bool) :=
  prevent=true ∧ original=false ∧ ¬assurance ∧ worse=false ∧ maintenance=false ∧ patient=false

--@ 43767 | 独立第三人危险与警力不足的两个排除可同遇具体承诺例外，仅有检查报告不够；介入恶化和疏忽在押照护各另有例外 | §10(h)(j)仅测所列阻却，不推已尽诉前手续、存在原始因果或必胜，承诺超一般表示且部分依赖致伤
theorem assurances (relied report : Bool) :
    let ass := specificAssurance true true relied report
    (¬policingExclusion true false false ass ∧
      ¬harmExclusion true false ass false false false ↔ relied=true ∧ report=false) ∧
    ¬harmExclusion true false False true false false ∧
    ¬policingExclusion true false true False := by
  simp [specificAssurance, policingExclusion, harmExclusion]

abbrev officialDefense (scope cooperates conflict : Bool) :=
  scope=true ∧ cooperates=true ∧ conflict=false
abbrev shiftFees (scope cooperates conflict : Bool) :=
  scope=true ∧ cooperates=true ∧ conflict=true
abbrev sharedLoss (cooperates prejudiced : Bool) :=
  cooperates=false ∧ prejudiced=true
abbrev publicService (counselAvailable onCounsel onExecutive : Bool) :=
  if counselAvailable then onCounsel=true else onExecutive=true

--@ 43772 43776 43766 | 误诉州雇员且履职配合时，利益冲突改走合理律师费补偿，未配合又损及抗辩才进入按损连带；通常送达给公律师，无已聘人时给行政负责人 | §2特别规则与§6分读，固定有请求及律师认定，§1州方总检察长及其他公共雇主定义，不把冲突等同未聘律师
theorem defenseConflict (scope cooperation conflict : Bool) :
    (officialDefense scope cooperation conflict ∨ shiftFees scope cooperation conflict ↔
       scope=true ∧ cooperation=true) ∧ ¬sharedLoss false false ∧ sharedLoss false true ∧
    publicService true true false ∧ publicService false false true ∧
    ¬publicService true false true := by
  cases conflict <;> simp [officialDefense, shiftFees, sharedLoss, publicService]

abbrev county (state resident situated suffolk : Bool) :=
  resident=true ∨ (if state then suffolk else situated)=true
abbrev generalForum (state exception : Bool) := state=true ∧ exception=false

--@ 43773 43769 | 州为被告时被告所在地不代替原告居住郡或萨福克郡，普通州诉高级法院路径让位于明示特别规定 | §§3及12，限可受理的普通金钱请求，不否定住房机关另有地区及住房法院管辖
theorem suitCounty (resident located : Bool) :
    (county true resident located false ↔ resident=true) ∧
    county false false true false ∧ county true false false true ∧
    generalForum true false ∧ ¬generalForum true true := by simp [county, generalForum]

abbrev employerCosts (victory frivolous bad : Bool) :=
  victory=true ∧ (frivolous=true ∨ bad=true)
abbrev judgmentBar (final same : Bool) := final=true ∧ same=true

--@ 43768 43772 | 公共雇主获终局胜诉时，同一事项后诉阻却不要求原诉轻率或恶意；获准费用执行另查二者之一 | §11费用裁量和§2终局阻却，固定相同当事人和同一请求，不扩及独立民权诉因
theorem noCostsStillFinal (f b : Bool) :
    (judgmentBar true true ∧ ¬employerCosts true f b ↔ f=false ∧ b=false) ∧
    ¬employerCosts false true true ∧ ¬judgmentBar true false := by
  simp [judgmentBar, employerCosts]

abbrev executiveSettlement (written : Bool) (months amount : Nat)
    (attorney finance : Bool) :=
  written=true ∧ months≤6 ∧ (amount>2500 → attorney=true) ∧
    (amount>20000 → finance=true)
abbrev judicialFinal (amount : Nat) (judge : Bool) :=
  amount>20000 → judge=true

--@ 43775 43777 43812 | 州普通侵权行政和解逾二千五先经公律师、逾两万再经财政主管，诉中逾两万还需法院；错判赔偿财政门槛更高，差集止于八万 | §5书面提出后六个月内的行政阶段与§7诉中终局阶段各自判断，另比258D §4，不假定同一请求能兼走两章
theorem settlementThresholds (n : Nat) :
    executiveSettlement true 6 2500 false false ∧
    ¬executiveSettlement true 6 2501 false true ∧ ¬executiveSettlement true 7 1 true true ∧
    (settlementApproval n false ∧ ¬executiveSettlement true 4 n true false ↔
       20000<n ∧ n≤80000) ∧ (judicialFinal n false ↔ n≤20000) := by
  simp [executiveSettlement, settlementApproval, judicialFinal]; omega

abbrev mayInsure (employer chapter : Bool) := employer=true ∧ chapter=true
abbrev lienCompliance (employer pastSupport benefits taxes : Bool) :=
  employer=true ∧ (pastSupport=true ∨ benefits=true ∨ taxes=true)

--@ 43778 43771 | 公共雇主可为本章赔偿投保，欠付抚养、救助返还或欠税的保险式义务并不取决于实际投保 | §§8及14仅核权限和法定视同主体，固定c.175 §§24D至24F适用事实，其具体扣缴额另核
theorem insuranceAnalogy (s b t : Bool) :
    mayInsure true true ∧ ¬mayInsure true false ∧
    (lienCompliance true s b t ↔ s=true ∨ b=true ∨ t=true) ∧
    ¬lienCompliance false true true true := by simp [mayInsure, lienCompliance]

abbrev publicIndemnity (scope constitutional gross willful malicious : Bool) :=
  scope=true ∧ (constitutional=true ∨
    (gross=false ∧ willful=false ∧ malicious=false))
abbrev policeIndemnity (scope willful wanton malicious : Bool) :=
  scope=true ∧ willful=false ∧ wanton=false ∧ malicious=false
abbrev policeDefense (sued requested : Bool) := sued=true ∧ requested=true

--@ 43779 43780 | 履职民权侵害，§9对一般雇员列重大过失而§9A州警列恣意，均排恶意；§9宪定职位另有保留，州警应请求提供抗辩不同于赔偿 | 只比文字条件，gross与wanton分别独立给定，不主张法律或事实可任意拆分，不以§9禁止该条赔偿推出§9A禁止，固定百万限额内
theorem indemnityDifference (gross wanton : Bool) :
    (publicIndemnity true false gross false false ↔ gross=false) ∧
    (policeIndemnity true false wanton false ↔ wanton=false) ∧
    publicIndemnity true true true true true ∧ ¬policeIndemnity true false false true ∧
    policeDefense true true ∧ ¬policeDefense true false := by
  simp [publicIndemnity, policeIndemnity, policeDefense]

abbrev townAcceptance (yes no : Nat) := yes*2>yes+no
abbrev municipal (adopted : Prop) (officer scope intentionalRights : Bool) (amount : Nat) :=
  adopted ∧ officer=true ∧ scope=true ∧ intentionalRights=false ∧ amount≤1000000

--@ 43770 43779 | 新接受§13的镇以回答票过半为准，对履职非故意民权侵害的镇官员列强制补偿限额，§9普通雇员权限不能代替接受程序 | 假设未于1978年7月20日前接受旧法，年会法定问题及投票有效，示例排除重大过失、故意和恶意，金额为拟补偿总额
theorem townAdoption (yes no : Nat) :
    (municipal (townAcceptance yes no) true true false 1000000 ↔ yes>no) ∧
    ¬municipal (townAcceptance 5 5) true true false 5 ∧
    ¬municipal (townAcceptance 6 5) true true true 1 ∧
    ¬municipal (townAcceptance 6 5) true true false 1000001 ∧
    publicIndemnity true false false false false := by
  simp [municipal, townAcceptance, publicIndemnity]; omega


/- X. Hate-crime data and civil-rights training. -/
abbrev hateListed (criminal overt biasAtLeastPart perSe : Bool) :=
  (criminal=true ∧ overt=true ∧ biasAtLeastPart=true) ∨ perSe=true
abbrev incidentSubmission (reliable trained listedBias factsSufficient : Bool)
    (indicators : Nat) :=
  reliable=true ∧ trained=true ∧ listedBias=true ∧ factsSufficient=true ∧ indicators≥1
abbrev criminalReporting (appears criminal : Bool) (indicators : Nat) :=
  appears=true ∧ criminal=true ∧ indicators≥1

--@ 20181 14208 14209 14212 | 非犯罪的偏见事件可由受训倡导机构提交，不自动成为仇恨犯罪；明显示偏见犯罪即便未公诉仍属执法建议报告范围 | c.22C §32与4.02、4.03、4.06，固定种族偏见分支及合格机构，不将指标等同定罪，列名当然犯罪另设perSe
theorem separateIncident (indicators : Nat) :
    (incidentSubmission true true true true indicators ∧
      ¬criminalReporting true false indicators ↔ indicators≥1) ∧
    ¬hateListed false true true false ∧ hateListed true true true false ∧
    hateListed true true false true ∧ criminalReporting true true 1 ∧
    ¬incidentSubmission true false true true 2 ∧ ¬incidentSubmission true true true false 2 := by
  simp [incidentSubmission, criminalReporting, hateListed]

abbrev repository (central confidentiality credibility : Bool) :=
  central=true ∧ confidentiality=true ∧ credibility=true
abbrev requestYear (count lastSolicitation closing : Nat) :=
  count≥1 ∧ lastSolicitation<closing
abbrev periodic (months : Nat) := months≤12

--@ 20182 14211 14209 | 建库规程须含保密及可信性核验，秘书年度征集须在报告截止前；执法机关按期报送建议间隔不逾一年 | 仅模拟每年一次候选征集时间，规定与should分级，未将年度上限当允许延迟已有材料
theorem annualCall (sent closing : Nat) :
    (requestYear 1 sent closing ↔ sent<closing) ∧ ¬requestYear 0 sent closing ∧
    repository true true true ∧ ¬repository true true false ∧
    periodic 12 ∧ ¬periodic 13 := by simp [requestYear, repository, periodic]

abbrev publishAnnual (aggregate analysis delivered : Bool) :=
  aggregate=true ∧ analysis=true ∧ delivered=true
abbrev releaseData (sectionsOK confidentiality : Bool) :=
  sectionsOK=true ∧ confidentiality=true
abbrev incidentTable (separateData policeExtent trends : Bool) :=
  separateData=true ∧ policeExtent=true ∧ trends=true
abbrev reportingForm (caseNo timeDate names : Bool) :=
  caseNo=true ∧ timeDate=true ∧ names=false

--@ 20183 20184 14213 14214 | 年报公开不等于个案可原样公开，仇恨事件须另表体现向警方报告程度，犯罪表用案号与日期时间而不建议填当事人姓名 | §34与35读入其他保密要求，4.07(3)(4)与4.08仅核关键字段，未把should改成绝对禁止
theorem aggregateNotIndividual (confidentiality : Bool) :
    (publishAnnual true true true ∧ ¬releaseData true confidentiality ↔
       confidentiality=false) ∧ ¬releaseData false true ∧
    incidentTable true true true ∧ ¬incidentTable true false true ∧
    reportingForm true true false ∧ ¬reportingForm true true true := by
  simp [publishAnnual, releaseData, incidentTable, reportingForm]

abbrev taskSeats (unassigned : Nat) :=
  2+4+2+2+1+1+2+unassigned=19
abbrev quarterly (a b c d : Nat) := 0<a ∧ 0<b ∧ 0<c ∧ 0<d
abbrev filing (bothClerks accessible searchable archive written requested hard : Bool) :=
  bothClerks=true ∧ accessible=true ∧ searchable=true ∧ archive=true ∧
    written=true ∧ (requested=true → hard=true)

--@ 21231 21232 | 仇恨犯罪工作组的十九个州长任命席，假设列名角色不重叠则尚余五席；年内四次会议未必每季达标，电子报送后受领机构索纸本仍应给 | §221名单非排他，季度仅按四个自然季测试，§222以工作组符合state agency且法定报送为前提，电子存档义务由两院书记员承担
theorem quartersMatter (n : Nat) :
    (taskSeats n ↔ n=5) ∧ ¬quarterly 4 0 0 0 ∧ quarterly 1 1 1 1 ∧
    filing true true true true true false false ∧
    ¬filing true true true true true true false := by
  simp [taskSeats, quarterly, filing]; omega

abbrev commissionSeats (remaining : Nat) :=
  3+3+3+2+2+1+remaining=28
abbrev encouraged (disabled remaining : Nat) := remaining<disabled*2
abbrev opportunity (government privateSector : Bool) :=
  government=true ∧ privateSector=true
abbrev disabilityReport (legislature governor activities recommendations : Bool) :=
  legislature=true ∧ governor=true ∧ activities=true ∧ recommendations=true

--@ 20811 20812 20813 | 残障就业委员会固定列名席互斥时余十四席，八人才达鼓励性多数；拓展就业兼及公私部门，年报同时列行动及建议 | §§105至107限任命席，未把鼓励性要求升级为无效事由，不把执行秘书薪酬视为委员报酬
theorem advisoryNotCompulsory (remaining n : Nat) (h : commissionSeats remaining) :
    remaining=14 ∧ (encouraged n remaining ↔ n≥8) ∧
    ¬opportunity true false ∧ opportunity true true ∧
    ¬disabilityReport true true true false ∧ disabilityReport true true true true := by
  unfold commissionSeats at h
  simp [encouraged, opportunity, disabilityReport]; omega

abbrev advisorySeat (fbiDirectorConsent : Bool) (members : Nat) :=
  members=(if fbiDirectorConsent then 17 else 16)
abbrev meetingTrigger (officialOrder written : Bool) (members : Nat) :=
  officialOrder=true ∨ (written=true ∧ members≥3)
abbrev attendNoVote (notified allowed votes : Bool) :=
  notified=true ∧ allowed=true ∧ votes=false

--@ 20819 20831 | 联邦调查局负责人同意可使咨询席十六增至十七，有权获通知出席不计表决；三名成员书面请求触发月会外另会 | §116及117按列名满席及代理不重计，请求者为普通成员，月会外也可由州长等命令召集
theorem advisoryAccess (m : Nat) :
    advisorySeat true 17 ∧ advisorySeat false 16 ∧
    (meetingTrigger false true m ↔ m≥3) ∧ meetingTrigger true false 0 ∧
    ¬meetingTrigger false false 4 ∧ attendNoVote true true false ∧
    ¬attendNoVote true true true := by simp [advisorySeat, meetingTrigger, attendNoVote]

abbrev curricula (violence tech other : Nat) :=
  violence≥8 ∧ tech≥20 ∧ violence+tech+other≤480
abbrev requiredTopics (coercion civilRemedies securityPolicy : Bool) :=
  coercion=true ∧ civilRemedies=true ∧ securityPolicy=true

--@ 20820 20822 | 家庭及性暴力课程至少八小时、技术至少二十，二者都写不得增加四百八十小时课程；在不重叠排课模型中其余课至多四百五十二小时才可行 | §116A及C按文本基准额的敏感性假设，不推现行警校实际总学时，其他课程不重叠且以整小时计，仍有具体内容要求
theorem trainingLimit (other : Nat) :
    ((∃ v t : Nat, curricula v t other) ↔ other≤452) ∧
    ¬requiredTopics false true true ∧ ¬requiredTopics true true false := by
  refine ⟨?_,by decide⟩
  unfold curricula
  constructor
  · rintro ⟨v,t,h⟩
    omega
  · intro h
    exact ⟨8,20,by omega⟩

abbrev hateProgram (recruits veteran identify respond report : Bool) :=
  recruits=true ∧ veteran=true ∧ identify=true ∧ respond=true ∧ report=true
abbrev childProgram (recruits veteran supervisor dispatch : Bool) :=
  recruits=true ∧ veteran=true ∧ supervisor=true ∧ dispatch=true
abbrev bicycle (rightsAndDuties reports intentional : Bool) :=
  rightsAndDuties=true ∧ reports=true ∧ intentional=true

--@ 20821 20823 20824 | 仇恨犯罪培训只教招募班不够，监护人被拘后的未成年人保护还及主管与调度，招募骑行安全课程不能漏交通权利义务及故意危害 | §116B、D、E分列课程抽核，固定获认证学校和全部基本对象，未将每门均扩为在职必修
theorem unevenTraining (dispatch : Bool) :
    hateProgram true true true true true ∧ ¬hateProgram true false true true true ∧
    ¬hateProgram true true true true false ∧
    (childProgram true true true dispatch ↔ dispatch=true) ∧
    ¬bicycle false true true ∧ ¬bicycle true true false ∧ bicycle true true true := by
  simp [hateProgram, childProgram, bicycle]

abbrev disabilityBasic (victim witness suspect convicted : Bool) :=
  victim=true ∧ witness=true ∧ suspect=true ∧ convicted=true
abbrev disabilityService (bias qualified cultural protest : Bool) :=
  bias=true ∧ qualified=true ∧ cultural=true ∧ protest=true

--@ 20826 20828 | 自闭谱系及其他智力发育障碍的招募培训应含受害人证人及嫌疑与已定罪人员；在职课程另有合资格心理专业讲师、偏见与文化要求 | §116I和G，qualified仅指(iii)有直接服务经验的认证讲师，未以基本课程替代在职培训
theorem trainingAudience (suspect convicted : Bool) :
    (disabilityBasic true true suspect convicted ↔ suspect=true ∧ convicted=true) ∧
    ¬disabilityBasic false true true true ∧ ¬disabilityService true false true true ∧
    ¬disabilityService false true true true ∧ disabilityService true true true true := by
  simp [disabilityBasic, disabilityService]

abbrev harbor (north south cape city : Nat) :=
  north=2 ∧ south=2 ∧ cape=2 ∧ city=1 ∧ north+south+cape+city+4=11
abbrev fundingSource (trust other : Bool) := trust=true ∧ other=false

--@ 20825 | 港务训练议会十一名满编仍须核七名州长任命者的地域配额，支出只能走指定信托 | 固定四个其他席位已满且主体适格，不以MPTC一般拨款替代
theorem regionalSeats (n : Nat) :
    (harbor 2 2 2 n ↔ n=1) ∧ ¬harbor 2 2 1 2 ∧
    fundingSource true false ∧ ¬fundingSource true true := by simp [harbor, fundingSource]; omega


/- XI. Academy admission, police accountability and reports. -/
abbrev academyScope (operated approved : Bool) := operated=true ∨ approved=true
abbrev academyRule (gap conflicts signedPrior : Bool) :=
  gap=true ∧ conflicts=false ∧ signedPrior=true
abbrev statement (student sponsor : Bool) := student=true ∧ sponsor=true

--@ 14881 14882 14885 | 委员会批准而非自行出资配员的警校也在规则内，校规限未覆盖事项、不得抵触且须预先书面批准，入校合规声明须双方签署 | 只按3.01的Scope及3.02 Authorized Academy，3.05含获授权签字者，不把Purpose中555误植作另一规则
theorem academyAuthority (conflict signed : Bool) :
    academyScope false true ∧
    (academyRule true conflict signed ↔ conflict=false ∧ signed=true) ∧
    ¬academyRule false false true ∧ statement true true ∧ ¬statement true false := by
  simp [academyScope, academyRule, statement]

abbrev academyCandidate (ageAtGrad medicalMonths : Nat) (sponsored background checked : Bool) :=
  ageAtGrad≥21 ∧ medicalMonths≤9 ∧ sponsored=true ∧ background=true ∧ checked=true
abbrev indexSource (national massachusetts : Bool) := national=true ∨ massachusetts=true

--@ 20819 14886 | 录取年龄看毕业时，体检看开班前九个月，须通过背景核查；§116最低核对来源为全国或本州撤证数据库 | 其余学历体能等已足，年龄及月份对齐相同月日，checked指核对且符合未列入要求，未把检查一个来源作为可忽略已知不利记录
theorem admissionDates (age gap : Nat) :
    (academyCandidate age gap true true true ↔ age≥21 ∧ gap≤9) ∧
    ¬academyCandidate 21 8 true false true ∧ ¬academyCandidate 21 8 true true false ∧
    indexSource false true ∧ indexSource true false ∧ ¬indexSource false false := by
  simp [academyCandidate, indexSource]

abbrev temporaryWaiver (eligible granted : Bool) (decision cutoff days : Nat) :=
  eligible=true ∧ granted=true ∧ decision≤cutoff ∧ days≤270
abbrev bridgeConditions (reserve courses : Bool) (hours finished cutoff : Nat) :=
  reserve=true ∧ courses=true ∧ hours≥2400 ∧ finished≤cutoff
abbrev mayBegin (completed exempt waiver : Bool) :=
  completed=true ∨ exempt=true ∨ waiver=true

--@ 25309 14883 | 市镇全职任职通常须先训，临时豁免须已获批且自2027年1月1日之后不再批，二百七十日为期间上限；桥梁培训另有二千四百小时和完成期限 | 取3.03(2)(3)所列必要条件，cutoff为该日，紧急情况及证明齐备，不主张获批者可免期间内入校，不假定存续许可跨日失效
theorem cutoffDistinct (d cut days : Nat) :
    (temporaryWaiver true true d cut days ↔ d≤cut ∧ days≤270) ∧
    ¬temporaryWaiver true false d cut days ∧
    ¬temporaryWaiver true true (cut+1) cut 1 ∧
    bridgeConditions true true 2400 cut cut ∧ ¬bridgeConditions true true 2399 cut cut ∧
    mayBegin false true false ∧ ¬mayBegin false false false := by
  simp [temporaryWaiver, bridgeConditions, mayBegin]

abbrev annualTraining (post veteran gradYear : Bool) :=
  post=true ∧ veteran=true ∧ gradYear=false
abbrev trainingHours (mental firstAid proficiency other : Nat) :=
  mental=2 ∧ firstAid=6 ∧ proficiency=8 ∧ mental+firstAid+proficiency+other≥40

--@ 20830 14887 | 已认证资深警员的在职年度中，心理健康等列明二、六、八小时刚好凑满十六，仍需至少二十四小时；毕业学年另有免在职培训规定 | §116K和3.07，指定课按原文恰满并假设学时不重复，学年七月至翌年六月，未推免所有法定课或教员可免训
theorem annualRemainder (other : Nat) :
    (trainingHours 2 6 8 other ↔ other≥24) ∧
    ¬annualTraining true true true ∧ annualTraining true true false ∧
    ¬trainingHours 1 6 8 40 := by simp [trainingHours, annualTraining]; omega

abbrev unitCourse (approved funded counselling prosecution : Bool) :=
  approved=true ∧ funded=true ∧ counselling=true ∧ prosecution=true
abbrev schoolApproval (unitTraining : Bool) := unitTraining=true
abbrev trainingComplete (basic ongoing specialty : Bool) :=
  basic=true ∧ ongoing=true ∧ specialty=true
abbrev promotion (first assignedLeader refresher leadership : Bool) :=
  (first=true → refresher=true) ∧ (assignedLeader=true → leadership=true)

--@ 20832 25312 14888 14889 | 警校须提供性侵报案和起诉单位培训，初调该岗的资深人员不能用完成基础及在职训练替代专训；课程须含辅导和起诉两项 | §§118和97B按转引同一单位理解，3.08(1)(b)、3.09仅核列举条件，不把学校供课视为个人已完成
theorem requiredSpecialty (c p : Bool) :
    (unitCourse true true c p ↔ c=true ∧ p=true) ∧
    ¬unitCourse true false true true ∧ ¬schoolApproval false ∧
    ¬trainingComplete true true false ∧ trainingComplete true true true := by
  simp [unitCourse, schoolApproval, trainingComplete]

--@ 24606 14888 25309 | 初次晋升一线主管，预防自杀复训与主管领导课程兼需，只过一项不能满足两门条件 | 3.08(1)(a)(c)、c.40 §36C与c.41 §96B交集，固定全职市镇警员及首次升任警长级，排除特别豁免和更高职级另设要求
theorem firstPromotion (r s : Bool) :
    (promotion true true r s ↔ r=true ∧ s=true) ∧
    ¬promotion true true true false ∧ ¬promotion true true false true := by
  simp [promotion]

abbrev policyJoint (post committee : Bool) := post=true ∧ committee=true
abbrev agencyPolicy (written model mission laws : Bool) :=
  written=true ∧ model=true ∧ mission=true ∧ laws=true
abbrev forceTraining (basic ongoing commissionCourse : Bool) :=
  basic=true ∧ ongoing=true ∧ commissionCourse=true

--@ 20829 21513 14891 14899 | 力量使用规则由POST与培训委员会联合制定，各机关须书面符合范本、使命及法律；培训须覆盖基本与在职 | 6E §15(d)、6 §116J及6.02、6.10；commissionCourse指培训委员会依规课程，区分范本与实际机关政策
theorem jointRules (model fits : Bool) :
    policyJoint true true ∧ ¬policyJoint true false ∧
    (agencyPolicy true model true fits ↔ model=true ∧ fits=true) ∧
    ¬agencyPolicy false true true true ∧
    ¬forceTraining true false true ∧ forceTraining true true true := by
  simp [policyJoint, agencyPolicy, forceTraining]

abbrev intervene (observed excessive danger : Bool) :=
  observed=true ∧ excessive=true ∧ danger=false
abbrev supervisorReport (observed excessive : Bool) := observed=true ∧ excessive=true
abbrev reportDone (soon byEnd detailed incorporated : Bool) :=
  soon=true ∧ byEnd=true ∧ detailed=true ∧ incorporated=true

--@ 21513 14896 | 同场目击过度用力的警员，干预将造成紧迫人身危险可排除介入义务，仍须尽快且不晚于当班结束报告，书面说明入主管报告 | 6E §15(a)(b)与6.07(4)，危险限警员或其他可确定个人，已认定超必要或合理范围，时间与书面内容分开
theorem reportSurvives (saw beyond danger : Bool) :
    (supervisorReport saw beyond ∧ ¬intervene saw beyond danger ↔
      saw=true ∧ beyond=true ∧ danger=true) ∧
    ¬reportDone false true true true ∧ ¬reportDone true false true true ∧
    ¬reportDone true true true false ∧ reportDone true true true true := by
  cases saw <;> cases beyond <;> cases danger <;> decide

abbrev retaliation (information testimony action threat : Bool) :=
  (information=true ∨ testimony=true) ∧ (action=true ∨ threat=true)
abbrev immediateReferral (intervened reported intends required harassed : Bool) :=
  (intervened=true ∨ reported=true ∨ intends=true ∨ required=true) ∧ harassed=true

--@ 21510 14896 | 向委员会提供信息后遭人事威胁已触发报复禁止，目击过度用力且仅拟报告者被骚扰也进立即上报规则 | §12限州及地方列明公职人员对雇员的因果性行为，6.07(7)是另一报告义务，非任意职场异议
theorem protectBeforeTestimony (threat : Bool) :
    (retaliation true false false threat ↔ threat=true) ∧
    retaliation false true true false ∧ ¬retaliation false false true true ∧
    immediateReferral false false true false true ∧
    ¬immediateReferral false false false false true := by simp [retaliation, immediateReferral]

abbrev crowdPlans (advance : Bool) (attempt designated : Bool) :=
  designated=true ∧ (advance=true → attempt=true)
abbrev confinement (officer demonstrators confined exitAvailable control : Bool) :=
  officer=true ∧ demonstrators=true ∧ confined=true ∧ exitAvailable=false ∧ control=true

--@ 21512 14890 14892 14897 | 事先知晓计划示威须善意尝试沟通并指定负责人；警员为管理人群把示威群体围于无出口小区域进入规章明禁 | §14(e)与6.01、6.03和6.08，封闭定义之必要元素不等于缺一即合法，非示威情形另核
theorem assemblyRights (exitAvailable : Bool) :
    crowdPlans true true true ∧ ¬crowdPlans true false true ∧
    ¬crowdPlans true true false ∧
    (confinement true true true exitAvailable true ↔ exitAvailable=false) ∧
    ¬confinement false true true false true := by simp [crowdPlans, confinement]

abbrev medicalDuty (symptom complaint safe feasible : Bool) :=
  (symptom=true ∨ complaint=true) ∧ safe=true ∧ feasible=true
abbrev fatalForceBlocked (selfRiskOnly : Bool) := selfRiskOnly=true
abbrev immediateInvestigation (death seriousInjury : Bool) :=
  death=true ∨ seriousInjury=true

--@ 14893 14894 14898 | 非致命用力后当事人单独主诉受伤在安全可行情形也须适当医疗响应；仅自危时禁止致命用力，死亡或重伤另须立即通知及调查 | 6.04(4)、6.05(3)、6.09分列三种事实，立即仅修饰向负责人通知，未推危险缺失可用力
theorem safeguards (safe feasible : Bool) :
    (medicalDuty false true safe feasible ↔ safe=true ∧ feasible=true) ∧
    medicalDuty true false true true ∧ fatalForceBlocked true ∧
    immediateInvestigation false true ∧ immediateInvestigation true false ∧
    ¬immediateInvestigation false false := by
  simp [medicalDuty, fatalForceBlocked, immediateInvestigation]

abbrev mandatoryRevocation (hearing clear hate terminationBased appealsComplete : Bool) :=
  hearing=true ∧ clear=true ∧
    (hate=true ∨ (terminationBased=true ∧ appealsComplete=true ∧ hate=true))
abbrev blockedRole (agency revoked consulting employed : Bool) :=
  agency=true ∧ revoked=true ∧ (consulting=true ∨ employed=true)

--@ 21508 20181 21509 | 听证及清楚有说服力标准下，§10(a)(xiii)仇恨犯罪行为分支不以先行解雇及上诉终结为必要，撤证后机关不能改以顾问聘用 | 限明文种族动机外显行为且构成§32对应犯罪，比较(vi)仇恨分支与(xiii)，已满足(h)开听条件，非仅受指控
theorem hateGroundIndependent (fired appeal : Bool) :
    hateListed true true true false ∧ mandatoryRevocation true true true fired appeal ∧
    ¬mandatoryRevocation false true true true true ∧
    ¬mandatoryRevocation true false true true true ∧
    blockedRole true true true false ∧ blockedRole true true false true := by
  simp [hateListed, mandatoryRevocation, blockedRole]

abbrev timingGate (agencyDisposition yearSinceCommission : Bool) :=
  agencyDisposition=true ∨ yearSinceCommission=true
abbrev policeData (name date reason lastAgency : Bool) :=
  name=true ∧ date=true ∧ reason=true ∧ lastAgency=true
abbrev annualPOST (total reasons freq : Bool) :=
  total=true ∧ reasons=true ∧ freq=true

--@ 21508 21511 21514 | 开撤证听证的提前限制取机关终结或报告满年之较早者，网站个案资料须列最后任用机关，年度报告另需原因频次 | §10(h)不含本人申请中止和刑事待决，§13(a)(i)与§16(2)仅测撤证，年度按上一财政年
theorem separateAccountability (resolved year : Bool) :
    (¬timingGate resolved year ↔ resolved=false ∧ year=false) ∧
    ¬policeData true true true false ∧ policeData true true true true ∧
    annualPOST true true true ∧ ¬annualPOST true true false := by
  simp [timingGate, policeData, annualPOST]


/- XII. Complaints, certification and privacy safeguards. -/
abbrev streamlined (minor bias force injury : Bool) :=
  minor=true ∧ bias=false ∧ force=false ∧ injury=false
abbrev mandatoryInquiry (head sufficient felony s14 : Bool) :=
  head=true ∨ (sufficient=true ∧ (felony=true ∨ s14=true))
abbrev newsToAgency (shift : Nat) := shift≤30

--@ 21520 14900 14901 | 轻微纪律项若兼偏见指控不能按纯轻微处理；即便初筛属轻微，负责人肯定建议处分仍触发初查，未逮捕不阻断充分犯罪证据路径 | §8(b)(c)、1.01及1.02，force固定为过度用力指控，不就两日与两个工作日取舍；三十日系启动后通知期限
theorem minorComplaint (bias : Bool) :
    (streamlined true bias false false ↔ bias=false) ∧
    ¬streamlined true false true false ∧ ¬streamlined true false false true ∧
    mandatoryInquiry true false false false ∧
    mandatoryInquiry false true true false ∧ ¬mandatoryInquiry false false true false ∧
    newsToAgency 30 ∧ ¬newsToAgency 31 := by
  simp [streamlined, mandatoryInquiry, newsToAgency]

abbrev confidentialEvidence (criminalUse specifiedProsecutor : Bool) :=
  criminalUse=true ∧ specifiedProsecutor=true
abbrev limitedMessage (otherProsecutor reasonable : Bool) :=
  otherProsecutor=true ∧ reasonable=true
abbrev internalRecords (written : Bool) (days extension : Nat) :=
  written=true ∧ days≤15+extension
abbrev inquirySchedule (investigation more after : Nat) :=
  investigation≤60+more ∧ after≤10

--@ 21520 14902 14906 | 初审和初查资料保密，供刑事程序使用的证据及报告可向指定检方提供；其他检方依合理请求可知启动及事由而非据此取得全部材料 | §8(c)(2)、1.03及1.07(2)，仅测共同的刑事程序目的，不展开刑事调查范围或其他披露授权
theorem prosecutionException (reasonable : Bool) :
    (limitedMessage true reasonable ∧ ¬confidentialEvidence true false ↔ reasonable=true) ∧
    confidentialEvidence true true ∧ ¬confidentialEvidence false true := by
  simp [limitedMessage, confidentialEvidence]

--@ 14904 14906 | 初查授权表决后通常六十日完成、完成后十日交报告；另书面调内部档案十五日独立起算，初查获准展期不当然延长调取 | 1.05(1)(b)及1.07(1)，展期参数为额外核准天数，两种展期机关不同
theorem independentExtensions (d ex : Nat) :
    (inquirySchedule d ex 10 ↔ d≤60+ex) ∧
    ¬inquirySchedule 1 ex 11 ∧ inquirySchedule 61 1 10 ∧
    internalRecords true 16 1 ∧ ¬internalRecords true 16 0 := by
  simp [inquirySchedule, internalRecords]

abbrev felonySuspension (arrest charged indicted : Bool) :=
  arrest=true ∨ charged=true ∨ indicted=true
abbrev welfareSuspension (pending preponderance welfare : Bool) :=
  pending=true ∧ preponderance=true ∧ welfare=true
abbrev ongoingSuspension (final revoked : Bool) := final=false ∧ revoked=false
def effectiveDay (agency officer : Nat) := min agency officer

--@ 21521 14905 14907 | 重罪被捕、被控、被起诉任一进入即时停证；仅初查待决的公共利益支路仍须优势证明且为裁量，终局或撤销任一结束 | §9(a)及1.06、1.08，仅固定该重罪类别，不合并初查后尚无指控而需表决的另一支路
theorem arrestAndInquiry (p w : Bool) :
    felonySuspension true false false ∧ felonySuspension false true false ∧
    felonySuspension false false true ∧
    (welfareSuspension true p w ↔ p=true ∧ w=true) ∧
    ongoingSuspension false false ∧ ¬ongoingSuspension true false ∧
    ¬ongoingSuspension false true := by simp [felonySuspension, welfareSuspension, ongoingSuspension]

abbrev hearingWindow (agency officer requested held : Nat) :=
  officer≤requested ∧ requested≤officer+5 ∧ requested≤held ∧
  effectiveDay agency officer+5≤held ∧ held≤effectiveDay agency officer+15

--@ 21521 14907 14908 | 停证取机关负责人和本人先收件日生效，本人收件后第五日才申请时，仍能排入法定十五日内听证的充要条件是本人至多晚十日收件 | 1.08(3)及1.09，按同日可申请可排、无弃权展期与其他时钟，证明排程压力，不主张现实必有迟延或放弃权利
theorem lateDelivery (agency officer : Nat) :
    (∃ day, hearingWindow agency officer (officer+5) day) ↔ officer≤agency+10 := by
  unfold hearingWindow effectiveDay
  constructor
  · rintro ⟨day,h⟩
    omega
  · intro h
    exact ⟨officer+5,by omega⟩

abbrev hearingStart (reported disposition day : Nat) :=
  min (reported+12) disposition≤day
abbrev lateTraining (days : Nat) (exemption incomplete : Bool) :=
  days>90 ∧ exemption=false ∧ incomplete=true

--@ 14909 21508 21521 | 撤证实体听证的一年等待可由机关提前终结缩短，委员会限定在职培训逾期九十日仍未完成的行政停证另走，完成后复证 | 1.10(2)、§10(h)取整月不含依申请中止；§9(b)以九十日已满后仍未完成为前提，豁免须实际适用
theorem administrativeDistinct (report finish today : Nat) :
    (hearingStart report finish today ↔ report+12≤today ∨ finish≤today) ∧
    lateTraining 91 false true ∧ ¬lateTraining 91 true true ∧
    ¬lateTraining 91 false false := by
  simp [hearingStart, lateTraining]; omega

abbrev extension (good firstRoster : Bool) (n : Nat) :=
  good=true ∧ firstRoster=true ∧ n≤30
abbrev continues (form roster timely proper complete final : Bool) :=
  (form=true ∨ roster=true) ∧ timely=true ∧ proper=true ∧ complete=true ∧ final=false

--@ 14960 14961 | 首次申请延期需附名单，单次不超三十日不等于合计三十日；名单仅替代基准日前申请一项，不能省实质完整 | 7.02与7.03，假定各延均经正当理由核准、首份名单及时，timely含另行期限，未推当然准延
theorem rosterPartial (complete : Bool) :
    extension true true 30 ∧ extension true true 20 ∧ ¬extension true true 50 ∧
    ¬extension true false 10 ∧
    (continues false true true true complete false ↔ complete=true) ∧
    ¬continues false true false true true false := by simp [extension, continues]

abbrev finalDecision (reviewDone conditionsDone onlyConditional : Bool) :=
  reviewDone=true ∧ conditionsDone=true ∧ onlyConditional=false
def referenceDate (statute prior : Nat) := max statute prior
abbrev recertReview (declined written copy : Bool) (days : Nat) :=
  declined=true ∧ written=true ∧ copy=true ∧ days≤21
abbrev causalConditional (sole beyond attributable : Bool) :=
  sole=true ∧ beyond=true ∧ attributable=true
abbrev ageTransition (underage referenceBefore : Bool) := underage=true ∧ referenceBefore=true

--@ 14959 14961 14969 | 参照日取两种截止较晚者，单独条件性再认证决定不构成终局，符合延续条件者不因此结束 | 7.01、7.03、7.11只看条件性决定当时，未裁断其他法律中断和时效
theorem conditionalNotFinal (a b : Nat) :
    referenceDate a b≥a ∧ referenceDate a b≥b ∧
    ¬finalDecision true true true ∧ finalDecision true true false ∧
    continues true false true true true false ∧ ¬continues true false true true true true := by
  simp [referenceDate, finalDecision, continues]; omega

--@ 14962 14964 | 唯一障碍非本人可控且归于列名机关时进入强制条件性再认证；未满年龄另有仅对2024年7月1日前参照日适用的过渡 | 7.04(1)、7.06(1)分别测门槛，第二支路排除7.04优先情形，条件为该日前含当日达二十一，不把历史宽限当现行
theorem historicalAge (sole beyond : Bool) :
    (causalConditional sole beyond true ↔ sole=true ∧ beyond=true) ∧
    ¬causalConditional true true false ∧ ageTransition true true ∧
    ¬ageTransition true false ∧ ¬ageTransition false true := by
  simp [causalConditional, ageTransition]

abbrev appealNotice (full toldReview toldHearing : Bool) :=
  full=false → toldReview=true ∧ toldHearing=true
abbrev routesToHearing (reviewed renewalDenied : Bool) :=
  reviewed=true ∧ renewalDenied=true
abbrev effectiveBack (laterGrant : Bool) (day baseline decision : Nat) :=
  laterGrant=true ∧ baseline≤day ∧ day<decision
abbrev deemedAfterVacatur (award vacated day : Nat) :=
  award≤day ∧ day<vacated
abbrev laterAction (warranted lawful : Bool) := warranted=true ∧ lawful=true

--@ 14965 14968 14909 | 未获完整再认证不等于撤证，应告知复核与听证机会；向执行主任书面申请并抄送雇用机关的二十一日先于后续听证 | 7.07及7.10(1)(2)和1.10(1)(d)，固定非完整决定已通知，不把直接撤证程序套入
theorem reviewBeforeAppeal (d : Nat) :
    (recertReview true true true d ↔ d≤21) ∧
    ¬recertReview true true false 10 ∧ ¬recertReview true false true 1 ∧
    ¬recertReview false true true 5 ∧ ¬appealNotice false true false ∧
    routesToHearing true true ∧ ¬routesToHearing false true := by
  simp [recertReview, appealNotice, routesToHearing]

--@ 14966 14967 14968 | 再认证晚于基准日仍回溯，后被撤销也保留原决定至撤销之间的认证认定；获得认证不妨碍另有依据的依法处分 | 7.08至7.10(3)，分开考察两个区间，不推撤销后基准日至准予日前的效力，不推承认无条件执勤
theorem laterVacatur (base awarded vacated day : Nat) (h : base<awarded) (k : awarded<vacated) :
    effectiveBack true base base awarded ∧ deemedAfterVacatur awarded vacated awarded ∧
    ¬deemedAfterVacatur awarded vacated vacated ∧
    (deemedAfterVacatur awarded vacated day → base≤day ∧ day<vacated) ∧
    laterAction true true ∧ ¬laterAction false true := by
  simp [effectiveBack, deemedAfterVacatur, laterAction]
  omega

abbrev retainedOfficer (initial renewed : Bool) := initial=true ∨ renewed=true
abbrev suspensionData (certified : Prop) (date reason : Bool) :=
  certified → date=true ∧ reason=true
abbrev fallbackNotice (specific investigation safety precluded : Bool) :=
  specific=false ∧ investigation=false ∧ safety=false ∧ precluded=false

--@ 14972 14974 14973 | 认证资料库涵盖被停证者并列停证日及理由；执法机构报送资料的十日默认通知让位于特规、调查受损、安全与法定禁止 | 8.03至8.05，固定曾获认证且已有停证行为，十日按日历日，仅检验默认支路，例外不推出永不通知
theorem dataWithExceptions (specific safety : Bool) :
    ¬suspensionData (retainedOfficer false true) true false ∧
    suspensionData (retainedOfficer true false) true true ∧
    (fallbackNotice specific false safety false ↔ specific=false ∧ safety=false) ∧
    ¬fallbackNotice false true false false ∧ ¬fallbackNotice false false false true := by
  simp [retainedOfficer, suspensionData, fallbackNotice]

abbrev storageContract (obstruct removes omits : Bool) :=
  obstruct=false ∧ removes=false ∧ omits=false
abbrev requestReview (written : Bool) (d : Nat) := written=true ∧ d≤30
abbrev employeeChance (reasonable lawRequires : Bool) :=
  reasonable=true ∧ lawRequires=false

--@ 14976 14977 | 存储合同不得妨碍公开或解除隐私义务，数据异议首次书面申请可随时，进一步复核通常三十日；知悉雇员可能有更正权时先给机会 | 8.07(3)、8.08(1)(7)(10)，固定初次请求适格、已收到列举通知，雇员程序以善意合理相信及c.149 §52C相关权利为输入
theorem privacyContract (d : Nat) :
    storageContract false false false ∧ ¬storageContract true false false ∧
    ¬storageContract false true false ∧ ¬storageContract false false true ∧
    (requestReview true d ↔ d≤30) ∧ employeeChance true false ∧
    ¬employeeChance true true := by simp [storageContract, requestReview, employeeChance]

abbrev thirdPrivilege (notice efforts : Bool) := notice=true ∧ efforts=true
abbrev legalProcess (courtDelay agreement individualNotice filing courtNotice : Bool) :=
  courtDelay=true ∨ agreement=true ∨ (individualNotice=true ∧ (filing=true → courtNotice=true))

--@ 14971 14978 14979 | 强制法律程序原则在一般规则外但保留8.10；正常应诉既通知资料本人亦在出庭或提交时提醒法院，第三人特权通知与合理机会另核 | 固定无另法要求及已知第三人特权；courtDelay需法定理由并有命令，agreement仅表示转MPTC办理，不证明实体可披露
theorem compulsoryNotice (individual court : Bool) :
    (legalProcess false false individual true court ↔ individual=true ∧ court=true) ∧
    legalProcess true false false true false ∧ legalProcess false true false true false ∧
    ¬thirdPrivilege true false ∧ thirdPrivilege true true := by
  simp [legalProcess, thirdPrivilege]

end MA.Rights55
#print axioms MA.Rights55.equivalentClaim
#print axioms MA.Rights55.processWhilePending
#print axioms MA.Rights55.defenseNotSettlement
#print axioms MA.Rights55.compensation
#print axioms MA.Rights55.noEmergencyHire
#print axioms MA.Rights55.preservedOffices
#print axioms MA.Rights55.dualConstitution
#print axioms MA.Rights55.staffChange
#print axioms MA.Rights55.legislativeDuties
#print axioms MA.Rights55.tribunalRequest
#print axioms MA.Rights55.securityCollection
#print axioms MA.Rights55.donatedLand
#print axioms MA.Rights55.generalInquiry
#print axioms MA.Rights55.sessionRecipients
#print axioms MA.Rights55.earlyServices
#print axioms MA.Rights55.derivativeStatus
#print axioms MA.Rights55.enforcement
#print axioms MA.Rights55.oralNotice
#print axioms MA.Rights55.gallery
#print axioms MA.Rights55.strongerPrivacy
#print axioms MA.Rights55.separateRooms
#print axioms MA.Rights55.evidenceReturn
#print axioms MA.Rights55.appointmentGap
#print axioms MA.Rights55.plans
#print axioms MA.Rights55.twoFunds
#print axioms MA.Rights55.administrationChange
#print axioms MA.Rights55.awardVsApplication
#print axioms MA.Rights55.oneMaster
#print axioms MA.Rights55.protectiveReport
#print axioms MA.Rights55.laterClock
#print axioms MA.Rights55.changedRecipient
#print axioms MA.Rights55.documentDemand
#print axioms MA.Rights55.chainedReview
#print axioms MA.Rights55.disclosureException
#print axioms MA.Rights55.denialWindow
#print axioms MA.Rights55.limitationDelta
#print axioms MA.Rights55.debtClock
#print axioms MA.Rights55.strictExcess
#print axioms MA.Rights55.twoSanctions
#print axioms MA.Rights55.failedRescue
#print axioms MA.Rights55.isolatedAndJoint
#print axioms MA.Rights55.projectionGap
#print axioms MA.Rights55.severityIrrelevant
#print axioms MA.Rights55.documentedThreat
#print axioms MA.Rights55.noReuseLicense
#print axioms MA.Rights55.terminals
#print axioms MA.Rights55.separateRoutes
#print axioms MA.Rights55.misuseCaps
#print axioms MA.Rights55.accessAndUse
#print axioms MA.Rights55.victimMisuse
#print axioms MA.Rights55.namedFear
#print axioms MA.Rights55.distinctConfidentiality
#print axioms MA.Rights55.noticeMode
#print axioms MA.Rights55.childScopes
#print axioms MA.Rights55.supplementary
#print axioms MA.Rights55.occupationFees
#print axioms MA.Rights55.indirectContact
#print axioms MA.Rights55.climbingWall
#print axioms MA.Rights55.dutyDespiteWaiver
#print axioms MA.Rights55.statutoryFloor
#print axioms MA.Rights55.hearingVotes
#print axioms MA.Rights55.civilFineGap
#print axioms MA.Rights55.civilFineNoChange
#print axioms MA.Rights55.aggregationError
#print axioms MA.Rights55.pairWitness
#print axioms MA.Rights55.languageAccess
#print axioms MA.Rights55.twoFiles
#print axioms MA.Rights55.subjectAudit
#print axioms MA.Rights55.relayCorrection
#print axioms MA.Rights55.renewalAndAudit
#print axioms MA.Rights55.reclassification
#print axioms MA.Rights55.convictionLink
#print axioms MA.Rights55.deathEvidence
#print axioms MA.Rights55.continuity
#print axioms MA.Rights55.aideException
#print axioms MA.Rights55.electronicChecks
#print axioms MA.Rights55.signatureClock
#print axioms MA.Rights55.preservationConflict
#print axioms MA.Rights55.logSecurity
#print axioms MA.Rights55.priorDisclosure
#print axioms MA.Rights55.industryReading
#print axioms MA.Rights55.disputeChannels
#print axioms MA.Rights55.noPublicFiling
#print axioms MA.Rights55.sharedScope
#print axioms MA.Rights55.voucherClassification
#print axioms MA.Rights55.copyNotSummary
#print axioms MA.Rights55.ownerException
#print axioms MA.Rights55.twoSignatures
#print axioms MA.Rights55.agentCeiling
#print axioms MA.Rights55.twoStorageDates
#print axioms MA.Rights55.mediaDifference
#print axioms MA.Rights55.twoComplaintDuties
#print axioms MA.Rights55.sharedAudit
#print axioms MA.Rights55.veteransHousing
#print axioms MA.Rights55.narrowSeverance
#print axioms MA.Rights55.reliefNotMerits
#print axioms MA.Rights55.judicialToll
#print axioms MA.Rights55.servedNotSentenced
#print axioms MA.Rights55.evidenceAndDisposition
#print axioms MA.Rights55.interimOrder
#print axioms MA.Rights55.recordsAfterJudgment
#print axioms MA.Rights55.transitException
#print axioms MA.Rights55.assurances
#print axioms MA.Rights55.defenseConflict
#print axioms MA.Rights55.suitCounty
#print axioms MA.Rights55.noCostsStillFinal
#print axioms MA.Rights55.settlementThresholds
#print axioms MA.Rights55.insuranceAnalogy
#print axioms MA.Rights55.indemnityDifference
#print axioms MA.Rights55.townAdoption
#print axioms MA.Rights55.separateIncident
#print axioms MA.Rights55.annualCall
#print axioms MA.Rights55.aggregateNotIndividual
#print axioms MA.Rights55.quartersMatter
#print axioms MA.Rights55.advisoryNotCompulsory
#print axioms MA.Rights55.advisoryAccess
#print axioms MA.Rights55.trainingLimit
#print axioms MA.Rights55.unevenTraining
#print axioms MA.Rights55.trainingAudience
#print axioms MA.Rights55.regionalSeats
#print axioms MA.Rights55.academyAuthority
#print axioms MA.Rights55.admissionDates
#print axioms MA.Rights55.cutoffDistinct
#print axioms MA.Rights55.annualRemainder
#print axioms MA.Rights55.requiredSpecialty
#print axioms MA.Rights55.firstPromotion
#print axioms MA.Rights55.jointRules
#print axioms MA.Rights55.reportSurvives
#print axioms MA.Rights55.protectBeforeTestimony
#print axioms MA.Rights55.assemblyRights
#print axioms MA.Rights55.safeguards
#print axioms MA.Rights55.hateGroundIndependent
#print axioms MA.Rights55.separateAccountability
#print axioms MA.Rights55.minorComplaint
#print axioms MA.Rights55.prosecutionException
#print axioms MA.Rights55.independentExtensions
#print axioms MA.Rights55.arrestAndInquiry
#print axioms MA.Rights55.lateDelivery
#print axioms MA.Rights55.administrativeDistinct
#print axioms MA.Rights55.rosterPartial
#print axioms MA.Rights55.conditionalNotFinal
#print axioms MA.Rights55.historicalAge
#print axioms MA.Rights55.reviewBeforeAppeal
#print axioms MA.Rights55.laterVacatur
#print axioms MA.Rights55.dataWithExceptions
#print axioms MA.Rights55.privacyContract
#print axioms MA.Rights55.compulsoryNotice
