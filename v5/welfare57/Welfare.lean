import Std
namespace MA.Welfare57

abbrev adultFile (m : Nat) := 210≤m
abbrev childOrdinary (m : Nat) (dom diagnosis : Bool) :=
  dom=true ∧ m<264 ∧ 60≤m ∧ m≤264 ∧ diagnosis=true
abbrev adultTypes (m : Nat) (dom id dd : Bool) :=
  (decide (264≤m) && dom && id, decide (264≤m) && dom && dd && !id)

--@ 6138 6140 | 成人申请满十七岁半即可，成人资格要满二十二，儿童支外层未满二十二过滤内文写至二十二，成人智力与其他三类支持排互领 | 年龄为已满月，五岁以上且同住及诊断门成立，特殊资格另核。双位仅指6.04两项，不断言现实无其他服务
theorem transition (m : Nat) (id dd : Bool) :
    (adultFile m ∧ childOrdinary m true true ↔ 210≤m ∧ m<264) ∧
    ¬childOrdinary 264 true true ∧ adultTypes 264 true true true=(true,false) ∧
    adultTypes m true id dd≠(true,true) ∧ adultTypes 264 false id dd=(false,false) := by
  simp [adultFile,childOrdinary,adultTypes]
  grind

abbrev ordinaryReview (year change : Bool) := year=true ∧ change=true
abbrev mustReconsider (wonDomicile year change : Bool) :=
  (wonDomicile,decide (ordinaryReview year change))
abbrev stayed (termination appealed : Bool) := termination && appealed

--@ 6138 6142 | 住所否定上诉成功须再审不待满一年且情势变化，该例外真正越过一般再定前提的条件；重新定资格导致停助时申诉暂停执行 | 首位为住所胜诉特令，次位仅有一般重新认定权。儿童转成人首次判断为新申请，不进一般再定
theorem domicileRemand (year change appeal : Bool) :
    (mustReconsider true year change=(true,false) ↔ year=false ∨ change=false) ∧
    (stayed true appeal=true ↔ appeal=true) ∧ stayed false appeal=false := by
  cases year <;> cases change <;> cases appeal <;> decide

abbrev continuedEmergency (determination endThreat elapsed : Nat) :=
  elapsed<min determination endThreat
abbrev emergencyNotice (hours : Nat) (guardian contacts objected : Bool) :=
  hours≤24 ∧ guardian=true ∧ (objected=true ∨ contacts=true)
abbrev eligibilityFirst (emergency info : Bool) := !emergency && !info

--@ 6135 6143 | 急援及信息转介例外可先于资格认定，急援只至认定与危险结束之早者；知情反对不免二十四小时内通知可查监护人 | 固定合理推断障碍、严重或迫切危险、同意、地区批准及拨款，通知须尽速，按时间点半开区间，并未裁持续服务
theorem emergencyEnd (r e now : Nat) (objects : Bool) :
    eligibilityFirst true false=false ∧ eligibilityFirst false true=false ∧
    eligibilityFirst false false=true ∧
    (continuedEmergency r e now ↔ now<r ∧ now<e) ∧
    (emergencyNotice 24 true false objects ↔ objects=true) ∧
    ¬emergencyNotice 23 false true true := by
  simp [eligibilityFirst,continuedEmergency,emergencyNotice]
  omega

abbrev specialClass (listed : Bool) (continuous annual : Nat) :=
  listed=true ∨ 30<continuous ∨ 60<annual
abbrev declineISP (noNeed refuses : Bool) := noNeed || refuses
abbrev otherAgency (eligible declined : Bool) := (eligible,eligible && !declined)

--@ 6139 6144 | 名单或五中心连续超三十日或十二月内累计超六十满足特殊资格，列名不另设现住址门；无需或拒绝可拒计划，仍按年提出 | 名单定于1993年4月30日，居住从当日起，annual是所有十二月窗最大值，测试仅资格与可谢绝，非授权强制服务
theorem classAndChoice (annual : Nat) (needNone refuses : Bool) :
    specialClass true 0 0 ∧ specialClass false 31 31 ∧
    (specialClass false 30 annual ↔ 60<annual) ∧
    (declineISP needNone refuses=true ↔ needNone=true ∨ refuses=true) := by
  simp [specialClass,declineISP]

abbrev serviceRank (protect need : Bool) := if protect then 1 else if need then 2 else 0
abbrev appealRank (days : Nat) (providerDispute transfer : Bool) :=
  days≤30 ∧ providerDispute=false ∧ transfer=false

--@ 6141 6150 6151 | 普通成人智力支持健康安全必要优先于一般需要，优先次序可于通知后三十日内申诉；提供商争端与转移不走此组程序 | 0为本两支未认定；另例儿童他机关住宿已合格拒领不解除可得性，双位为他机关资格与未拒，未裁可获得多少实际资源
theorem priorityChallenge (days : Nat) (declined : Bool) :
    serviceRank true true=1 ∧ serviceRank false true=2 ∧
    (appealRank days false false ↔ days≤30) ∧ ¬appealRank 1 true false ∧
    ¬appealRank 1 false true ∧ otherAgency true declined=(true,!declined) := by
  cases declined <;> simp [serviceRank,appealRank,otherAgency]

abbrev deferBasis (days : Nat) (written identifies deadline : Bool) :=
  days≤60 ∧ written=true ∧ identifies=true ∧ deadline=true
abbrev letterWindow (elapsed : Nat) := (decide (elapsed≤15),decide (elapsed≤30))
abbrev completeLetter (days : Nat) (approval area reasons : Bool) :=
  days≤60 ∧ (if approval then area=true else reasons=true)

--@ 6136 6137 | 缺资料书告补件与期限后可暂缓最多六十日，与完整申请六十日通知分计；合格写区域，不合格写理由，解释会议请求比申诉早十五日届满 | 暂缓起点为暂缓通知，非自动增加完整申请期限；两请求均从实际收文计，未赋予会议当然延长
theorem noticeWindows (elapsed : Nat) :
    deferBasis 60 true true true ∧ ¬deferBasis 60 true true false ∧
    completeLetter 60 true true false ∧ ¬completeLetter 60 false true false ∧
    (letterWindow elapsed=(false,true) ↔ 15<elapsed ∧ elapsed≤30) := by
  simp [deferBasis,completeLetter,letterWindow]

abbrev specialTransition (elapsed : Nat) (transition daySupport : Bool) :=
  daySupport=true ∨ elapsed≥12 ∨ transition=false
abbrev planNotice (notice forwarded access meet : Nat) :=
  notice+30≤meet ∧ forwarded+15≤meet ∧ access+7≤meet ∧ meet≤60
abbrev typicalReview (months : Nat) (similarEnvironment : Bool) :=
  months≤12 ∧ similarEnvironment=true

--@ 6144 6145 6146 6147 6148 | 仅住宅且另有法定过渡计划可免二十二岁后首十二月ISP，有日间支持仍要。初次六十日开会、三十日前通知、十五日前送评估、七日前可查。年度更新不等两年再制定 | 非特殊者，另一住所过渡；评估为特定技能在典型或类似环境，适当授权已请求，年度按整月比；会议义务按.20(3)而.23误引(4)保留
theorem ispDeadlines (elapsed m : Nat) :
    (specialTransition elapsed true false ↔ 12≤elapsed) ∧
    specialTransition 1 true true ∧
    (planNotice 30 45 53 m ↔ m=60) ∧
    typicalReview 12 true ∧ ¬typicalReview 12 false ∧ ¬typicalReview 24 true := by
  simp [specialTransition,planNotice,typicalReview]
  omega

abbrev modifyMeeting (notice meet decision : Nat) :=
  notice+10≤meet ∧ meet≤30 ∧ meet≤decision ∧ decision≤meet+10
abbrev waiveMeeting (wardObjects guardianApproves : Bool) :=
  wardObjects=false ∧ guardianApproves=true

--@ 6149 | 普通修改会若通知到请求后二十日才发，能同时达提前十日及三十日内开会仅第三十日；监护人书面批准遇本人反对仍不能豁免 | 无紧急、非竞争采购等排除，主管十日内审议，监护情形另以协调员行使裁量为前提
theorem modificationWindow (meet : Nat) :
    (modifyMeeting 20 meet 40 ↔ meet=30) ∧ ¬waiveMeeting true true ∧
    waiveMeeting false true := by simp [modifyMeeting,waiveMeeting]; omega

abbrev fileClock (receipt day : Nat) (nonimplementation : Bool) :=
  nonimplementation=true ∨ day≤receipt+30
abbrev avoidDeeming (origin day : Nat) := day≤origin+35
abbrev familyStanding (guardian : Bool) := !guardian

--@ 6147 6151 6152 | 计划邮后第五日推定收件使三十日申诉与三十五日拟制同意的截止一致。证实推迟收件后的差异区间可精算，未实施申诉另不限期 | 限本人书面递交、无解释会，不把免拟制同意直接当申诉有效；纯家属有监护人时排除，非争议转移
theorem presumedReceipt (d receipt : Nat) :
    (fileClock 5 d false ↔ avoidDeeming 0 d) ∧
    (fileClock receipt d false ∧ ¬avoidDeeming 0 d ↔ 35<d ∧ d≤receipt+30) ∧
    fileClock 5 100 true ∧ familyStanding true=false ∧ familyStanding false=true := by
  simp [fileClock,avoidDeeming,familyStanding]
  omega

abbrev outOfOrder (reaching : Nat) (agreed emergency : Bool) :=
  reaching=0 ∨ agreed=true ∨ emergency=true
abbrev appellantProof (restriction advocates : Bool) := !restriction || advocates
abbrev conciliation (conference petition hearing : Nat) :=
  conference≤30 ∧ conference≤petition ∧ petition≤conference+30 ∧
  petition≤hearing ∧ hearing≤60

--@ 6151 6153 6154 | 调解和再申请各到第三十日时，按初始申诉起六十日开听证只剩同日；支持限制程度争点举证转较严方案方，紧急可在调解前实施争议部分 | 会议当天结束且未解决，听证六十日起点按.32初诉解释，无合理延长；reaching为距开完调解剩余日，零取已结束，举证两方恰一主张较严
theorem hearingSchedule (hearing : Nat) (advocates : Bool) :
    (conciliation 30 60 hearing ↔ hearing=60) ∧
    (appellantProof true advocates=true ↔ advocates=true) ∧
    appellantProof false false=true ∧ outOfOrder 1 false true ∧ ¬outOfOrder 1 false false := by
  simp [conciliation,appellantProof,outOfOrder]
  omega


abbrev offerSelf (eligible federal : Bool) := eligible && federal
abbrev optionChanged (eligible adult fed risk : Bool) :=
  offerSelf eligible fed && adult && !risk
abbrev wronglyMedicaid (proper medicaid : Bool) := proper && medicaid

--@ 19626 6090 6091 6093 | 法定提供自决选项与规章仅成人且安全服务的门槛分开。联邦参与是项目条件，不得再强加个人MassHealth资格 | 19626的2014年第255章文本(b)(j)，联邦参与条件在本例适用；比较发出选项与进入规章范围前提，非判定儿童不得使用其他自决服务
theorem federalNotIndividual (adult fed risk medicaid : Bool) :
    (offerSelf true fed≠optionChanged true adult fed risk ↔
      fed=true ∧ (adult=false ∨ risk=true)) ∧
    (optionChanged true adult fed risk≠wronglyMedicaid (optionChanged true adult fed risk) medicaid ↔
      fed=true ∧ adult=true ∧ risk=false ∧ medicaid=false) := by
  cases adult <;> cases fed <;> cases risk <;> cases medicaid <;> decide

abbrev withdrawal (voluntary risk violation elected : Bool) :=
  (risk || violation,voluntary || ((risk || violation) && elected))
abbrev uninterrupted (endOld startNew : Nat) := startNew≤endOld

--@ 6094 6099 19626 | 部门具终止裁量不等于实际终止，参与者自退或部门执行均需开过渡会；自退另须新ISP与过渡无间断 | 第一位终止事由、第二位会议，自愿选择后实际自退；日期用交接边界而非含末日，不从违约终止反推法定无间断条款自动适用
theorem selfExit (endOld startNew : Nat) (action : Bool) :
    withdrawal false false true action=(true,action) ∧
    withdrawal true false false false=(false,true) ∧
    withdrawal false true false true=(true,true) ∧
    (¬uninterrupted endOld startNew ↔ endOld<startNew) := by
  cases action <;> simp [withdrawal,uninterrupted]

abbrev budgetLimit (substitute : Bool) (cost limit budget : Nat) :=
  substitute=false ∧ cost≤limit ∧ cost≤budget
abbrev annualReturned (basis spent : Nat) := basis-spent
abbrev combinedCost (first second cap basis : Nat) :=
  first≤cap ∧ second≤cap ∧ first+second≤basis

--@ 6095 6098 | 自决两项各达等额服务上限，不代表可以同购。所有单项可行组合均不越预算当且仅当预算至少双倍上限或预算为零 | 传统等价预算既定无调整，两服务可并用、同一上限，固定直接受益、记录及需要。不得取代其他合格服务，剩余回收不自动结转
theorem pairedPurchases (budget cap : Nat) :
    ((∀ x y, budgetLimit false x cap budget → budgetLimit false y cap budget →
      combinedCost x y cap budget) ↔ 2*cap≤budget ∨ budget=0) ∧
    ¬budgetLimit true 0 cap budget ∧
    (∀ x y, combinedCost x y cap budget → annualReturned budget (x+y)+x+y=budget) := by
  unfold combinedCost budgetLimit annualReturned
  constructor
  · constructor
    · intro h
      specialize h (min cap budget) (min cap budget) (by exact ⟨rfl,by omega,by omega⟩) (by exact ⟨rfl,by omega,by omega⟩)
      omega
    · intros
      omega
  · refine ⟨?_, ?_⟩
    · simp
    · intros
      omega

abbrev facilitator (age experience : Nat) (ok staff seller : Bool) :=
  18≤age ∧ 2≤experience ∧ ok=true ∧ staff=false ∧ seller=false
abbrev fmsStarts (valid signed start : Nat) := valid=1 ∧ signed≤start

--@ 6092 6096 6097 | 独立协助者成年并满两年经验及通过列举核查仍不能是本人ISP服务提供者或其雇员；财务实体签有效合同前不能启动 | 年龄与经验均为足年，ok为指纹等三类实体要求均满足；财务主体其他资历和受托义务另核，1指有效
theorem independentRoles (age years : Nat) (staff seller : Bool) :
    (facilitator age years true staff seller ↔
      18≤age ∧ 2≤years ∧ staff=false ∧ seller=false) ∧
    ¬facilitator 20 2 false false false ∧ ¬fmsStarts 1 2 1 ∧
    fmsStarts 1 2 2 ∧ ¬fmsStarts 0 2 2 := by
  simp [facilitator,fmsStarts]

abbrev contactRisk (alone incidental common isolated : Bool) :=
  alone=true ∧ ¬(incidental=true ∧ common=true ∧ isolated=false)
abbrev checkCandidate (employee risk transport : Bool) :=
  employee=true ∧ risk=true ∨ transport=true
abbrev regularVisitor (age : Nat) (regular : Bool) := 15≤age ∧ regular=true

--@ 19626 6070 6071 6072 6073 | 指纹核查一般雇员潜在无监督接触不包含普通公共区纯偶遇，隔绝处不在该排除。独立运输支不能另加此门；住宅申请场所常客满十五另核 | 19626取第234章文本，核查客体限定DDS持牌资助，.02一般政策及.03特定运输支并读，排过渡与EEC同雇主例外，非扩展家庭成员
theorem incidentalContact (age : Nat) (risk : Bool) :
    ¬contactRisk true true true false ∧ contactRisk true true true true ∧
    (checkCandidate true risk true ∧ ¬checkCandidate true risk false ↔ risk=false) ∧
    (regularVisitor age true ↔ 15≤age) ∧ ¬regularVisitor 15 false := by
  simp [contactRisk,checkCandidate,regularVisitor]

abbrev exemptEEC (same : Bool) (elapsed : Nat) := same=true ∧ elapsed<36
abbrev mustRepeat (breakMonths : Nat) (newCharge : Bool) :=
  12≤breakMonths ∨ newCharge=true
abbrev beforeHire (clear referred letter confirm : Nat) :=
  clear≤referred ∧ referred≤letter ∧ letter≤confirm ∧ confirm<letter+60

--@ 6073 6074 6075 | EEC同雇主三年内不重复与间隔满年等须重查均称不受其他规定限制，若两时间线独立则可同命中；另案CORI先行且确认函有效期六十日 | 例为同一机构原DDS及EEC双覆盖，非终止，按整月且不裁三年末日，重查无其他触发。入职另案函首日为0取半开，非临时任用
theorem repeatOverlap (breakMonths : Nat) :
    (exemptEEC true (breakMonths+6) ∧ mustRepeat breakMonths false ↔
      12≤breakMonths ∧ breakMonths<30) ∧
    ¬exemptEEC false 12 ∧ mustRepeat 2 true ∧
    beforeHire 0 1 3 61 ∧ ¬beforeHire 2 1 3 8 ∧ ¬beforeHire 0 1 3 65 := by
  simp [exemptEEC,mustRepeat,beforeHire]
  omega

abbrev disregardB (felony : Bool) (years : Nat) (later pending : Bool) :=
  (if felony then 10 else 5)<years ∧ later=false ∧ pending=false
abbrev factors (a similar pending : Bool) (years : Nat) :=
  (a=true ∨ similar=true) ∧ (a=true ∨ pending=true ∨ years≤10)

--@ 6076 6077 6083 | 以监督等最后结束为零点，B表在无后续及待决时轻重罪旧案不再考量的差别是逾五至十年。外地已认同类的B重罪与A表旧案因素审查不同 | 取精确周年点，A或similar分别已确认表别，pending指B待决，非终局任用，排表变动内涵和个案裁量
theorem convictionAge (years : Nat) :
    (disregardB false years false false ∧ ¬disregardB true years false false ↔
      5<years ∧ years≤10) ∧
    ¬disregardB true 20 true false ∧ ¬disregardB false 20 false true ∧
    (factors true false false years ∧ ¬factors false true false years ↔ 10<years) ∧
    factors false true true 20 := by
  simp [disregardB,factors]

abbrev employerNotice (determination report : Bool) := determination=true ∧ report=false
abbrev reportClass (certified candidate lawful : Bool) :=
  certified=true ∨ candidate=true ∨ lawful=true
abbrev counselNotice (harm positive : Bool) := harm && positive
abbrev oversight (reviewConcern otherConcern noncompliance : Bool) :=
  (reviewConcern || otherConcern,noncompliance)

--@ 6075 6080 6081 | 聘方收适任结论非底层报告，未获另授权的普通聘方不在报告对象中；正记录且获知伤害触发另报法律总顾问 | 聘方不兼获证人员，不以可向本人提供推出可转发；法律顾问通知附适任决定文件，不推刑责
theorem reportScope (det positive : Bool) :
    (employerNotice det false ↔ det=true) ∧ ¬employerNotice true true ∧
    ¬reportClass false false false ∧ reportClass false true false ∧
    (counselNotice true positive=true ↔ positive=true) ∧
    counselNotice false true=false := by simp [employerNotice,reportClass,counselNotice]

abbrev severControls (invalid same : Bool) := !(invalid && same)

--@ 6079 6082 | 合规担忧可索文书、确有违规可终止合同，是不同触发；某项适用失效不抹去对其他人的合规审查 | 仅问裁量依据与可分性保留，same指裁判明确覆盖的同项同对象事实，false仅为保留条款未肯定该项继续有效
theorem auditAndSeverability (hit : Bool) :
    oversight false true false=(true,false) ∧ oversight true false true=(true,true) ∧
    (severControls true hit=true ↔ hit=false) ∧ severControls false true=true := by
  simp [oversight,severControls]


/-- A dated, externally supplied pair of monthly limits for a household size. -/
structure GrossSchedule where
  ordinary : Nat → Nat → Nat
  categoricalFromFPL : Nat → Nat → Nat
abbrev incomeSwitch (g c income : Nat) :=
  (income≤g ∧ c<income) ∨ (g<income ∧ income≤c)
abbrev eligibleFamily (childAge : Nat) (parent barred : Bool) :=
  childAge<19 ∧ parent=true ∧ barred=false

--@ 4854 4857 4868 | 两个年度和户规模可独立变化。普通收入线不改门而TANF服务分类线改门恰在两分类限额之间且不在普通两限之间。未满十九同住子女支还受全户失格限制 | 普通总额按USDA表，分类总额按年度FPL表，以年及人数查两表；同一收入、普通非老残且净额另过，分类户已获资源手册且身份合格，无单调假设
theorem annualCategory (r : GrossSchedule) (y y' n n' income : Nat) (barred : Bool) :
    let g := r.ordinary y n
    let h := r.ordinary y' n'
    let c := r.categoricalFromFPL y n
    let k := r.categoricalFromFPL y' n'
    (((income≤g ↔ income≤h) ∧ ¬(income≤c ↔ income≤k)) ↔
      min c k<income ∧ income≤max c k ∧ (income≤min g h ∨ max g h<income)) ∧
    (eligibleFamily 18 true barred ↔ barred=false) ∧ ¬eligibleFamily 19 true false := by
  simp [eligibleFamily]
  omega

--@ 4854 4857 4868 | 任意收入上误用普通表而非分类表都无差异恰在两个表值相同；低值加一是最小反例，若两次表值逆序，边界两端仍一开一闭 | 固定户年查值g c，SNAP专属TANF家庭户，不替代真实普通户净额或分类户其他资格，整数计价单位
theorem noTableEffect (g c : Nat) :
    ((∀ income, ¬incomeSwitch g c income) ↔ g=c) ∧
    (g≠c → incomeSwitch g c (min g c+1)) ∧
    (∀ income, incomeSwitch g c income → min g c+1≤income) := by
  unfold incomeSwitch
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · intro h
    specialize h (min g c+1)
    omega
  · intros
    omega
  · omega
  · intros
    omega

abbrev separateHousehold (others netLimit : Nat) := 100*others≤165*netLimit
abbrev ordinaryDisaster (income liquid loss limit : Nat) :=
  income+liquid≤limit+loss

--@ 4751 4855 4856 | 满六十且残障、不能独自买备食物者拟分户，误把本人应排配偶收入算入其他人，在年度户规模净额标准百分之一百六十五处引出严格区间 | 法定被排亲属仅配偶，其他人数固定且已核，净额标准依USDA年度户规模取值，不套普通非分类净额门。按比率精算不模拟表取整
theorem spouseExclusion (netTables : Nat → Nat → Nat) (year othersCount other spouse : Nat) :
    let n := netTables year othersCount
    (separateHousehold other n ∧ ¬separateHousehold (other+spouse) n ↔
      100*other≤165*n ∧ 165*n<100*(other+spouse)) ∧
    (separateHousehold other n ↔ 20*other≤33*n) := by
  unfold separateHousehold
  omega

--@ 4853 4935 | 灾害营养援助年度户规模限额对可用流动资产边界，只有漏算资产跨过净灾支后的门才改变结果 | FNS已授权有效期间，年度规模表外给，不用错行公式重算，灾害支出均获准且未获偿，非一般SNAP，未跨用两个期间申请
theorem liquidResources (disasterTable : Nat → Nat → Nat) (y size income liquid loss : Nat) :
    let limit := disasterTable y size
    (ordinaryDisaster income 0 loss limit ∧ ¬ordinaryDisaster income liquid loss limit ↔
      income≤limit+loss ∧ limit+loss-income<liquid) ∧
    (ordinaryDisaster income liquid loss limit ↔ income+liquid-loss≤limit) := by
  unfold ordinaryDisaster
  omega


abbrev surveyReview (identifiable : Bool) (site participant involved privateInfo : Bool) :=
  identifiable=true ∧ (site=true ∨ (participant=true ∧ involved=true) ∨ privateInfo=true)
abbrev evidenceReview (affiliated approval : Bool) (independent : Nat) :=
  if affiliated then approval=true else 3≤independent
abbrev votingThreshold (appointed present yes : Nat) :=
  5≤appointed ∧ present≤appointed ∧ appointed<2*present ∧ yes≤present ∧ present<2*yes

--@ 6058 6059 6061 | 调查即使拟主张匿名豁免仍交委员会判断，能识别时仅有受领人参加仍须有机构或提供者介入，院校附属与非附属的同行支持不能互代 | 限符合一般研究定义、无其他排除，测试实质审查非送审义务；approval仅本机构IRB书面批准，独立信件均合专业要求
theorem surveyReviewAndLetters (id involved : Bool) :
    (surveyReview id false true involved false ↔ id=true ∧ involved=true) ∧
    surveyReview true false false false true ∧
    ¬evidenceReview true false 3 ∧ evidenceReview false false 3 ∧
    ¬evidenceReview false true 2 := by simp [surveyReview,evidenceReview]

abbrev advocateSafe (member investigator : Bool) := member=false ∧ investigator=false

--@ 6060 6062 | 受任多数出席及在场多数赞成是两层门，五人三到二赞成即可过数字门；另聘参与者权益代表排委员及调查研究者 | 不计受邀专家票，实质审批另审。五种角色与委员构成已合规，人数为有效成员
theorem quorumThenVote (n present yes : Nat) (member : Bool) :
    (votingThreshold n present yes → n<4*yes) ∧ votingThreshold 5 3 2 ∧
    ¬votingThreshold 6 3 3 ∧ ¬votingThreshold 5 4 2 ∧
    (advocateSafe member false ↔ member=false) ∧ ¬advocateSafe false true := by
  simp [votingThreshold,advocateSafe]
  omega

abbrev permissionToContinue (approved consent guardian objected stopped : Bool) :=
  approved=true ∧ consent=true ∧ guardian=true ∧ objected=false ∧ stopped=false
abbrev paidApproval (federalOnly commonwealth auditable : Bool) :=
  federalOnly=true ∨ commonwealth=true ∨ auditable=true

--@ 6058 6059 6063 6064 6067 | 成年有限监护且本事项在权内，监护同意仍不能越过非语言反对或适格负责人终止；全联邦拨款报酬例外不延至混合资金 | 固定通常完整同意路径，无同意豁免，consent为其他必要同意均齐；报酬为另一审批门，审计组织须同意随时核本项目财政记录
theorem objectionDespiteGuardian (objection stopped : Bool) :
    (permissionToContinue true true true objection stopped ↔ objection=false ∧ stopped=false) ∧
    ¬permissionToContinue true true false false false ∧
    paidApproval true false false ∧ ¬paidApproval false false false ∧
    paidApproval false true false ∧ paidApproval false false true := by
  simp [permissionToContinue,paidApproval]

abbrev complaintSanction (rights law rule : Bool) := rights || law || rule
abbrev researchResponse (opportunity : Bool) (day : Nat) := opportunity=true ∧ day≤30

--@ 6066 6068 | 已获批项目投诉转委员会审查，三十日内行动仍须给研究方陈述机会；权利侵害或违规任一可引专员制裁 | 限正式转交，计时自委员会收到，未等同投诉与确定违规、未限专员即时措施
theorem researchComplaint (days : Nat) (rights law : Bool) :
    (researchResponse true days ↔ days≤30) ∧ ¬researchResponse false 0 ∧
    (complaintSanction rights law false=false ↔ rights=false ∧ law=false) ∧
    complaintSanction false false true=true := by simp [researchResponse,complaintSanction]

abbrev scope13 (operates licensed contracted funded : Bool) :=
  operates || licensed || contracted || funded
abbrev scope9 (operates licensed funded : Bool) := operates || licensed || funded
abbrev listedEvent (theft fire : Bool) := theft || fire
abbrev programIncident (providerResponsible licenseOrCert funded eligible : Bool) :=
  providerResponsible=true ∨ (licenseOrCert=true ∧ (funded=false ∨ eligible=false))

--@ 6084 6183 6085 6086 | 第十三章项目清单额外写约定服务，只有纯合同位造成文字差。失窃属列举事件，持牌场所中即非本家照护仍可因未获资助或不合格触发 | 只比项目清单，不反推合同项目现实必然独立于资助。具体事件为提供者项目内合格报告类别，限.03(1)(a)(b)，不裁其他报告线
theorem reportingProgram (o l c f eligible : Bool) :
    (scope13 o l c f≠scope9 o l f ↔ o=false ∧ l=false ∧ c=true ∧ f=false) ∧
    (programIncident false true f eligible ↔ f=false ∨ eligible=false) ∧
    (listedEvent true false && programIncident true false true true) ∧
    (listedEvent false true && programIncident true false true true) := by
  simp [scope13,scope9,programIncident]
  cases o <;> cases l <;> cases c <;> cases f <;> decide

abbrev suspectedEvents (age : Nat) (dignity seriousChild : Bool) :=
  (decide (18≤age) && dignity,decide (age<18) && seriousChild)
abbrev reportComplete (init included party target : Bool) :=
  init=true ∧ included=true ∧ party=true ∧ target=true
abbrev dppcTrigger (employee reasonable : Bool) := employee && reasonable

--@ 6086 6088 6089 6188 | 服务中严重身体伤害且有合理怀疑时，员工事件报告之外即报DPPC；触及尊严的成人转权利委员会，未满十八重伤另告儿童倡导办公室。末报须附首报与负责人时标 | 固定法定报告人、属9.05范围，通知双位不列共同DPPC，另有犯罪疑点及负责人警报另审，末报其他字段齐
theorem parallelReports (age : Nat) :
    dppcTrigger true true=true ∧
    (suspectedEvents age true true=(false,true) ↔ age≤17) ∧
    (suspectedEvents age true true=(true,false) ↔ 18≤age) ∧
    ¬reportComplete true false true true ∧ ¬reportComplete true true true false ∧
    ¬reportComplete true true false true := by
  simp [dppcTrigger,suspectedEvents,reportComplete]
  omega

abbrev protectedAids (withheld related : Bool) (touches : Nat) :=
  withheld=true ∧ related=false ∨ 2≤touches
abbrev routeConcern (direct risk warranted : Bool) :=
  if direct then 1 else if risk then 2 else if warranted then 3 else 0

--@ 6183 6184 6187 6188 | 并非以严重实损为唯一条件。与照护治疗安全无关的扣辅助设备或两次独立不当接触可入当然侵害。直接调查、重大风险行政审查、一般关切团队转介分级 | 限针对提供者的指控，非针对受服务人。DPPC管辖外且无他机关专属、无特别指令，员工合理理由对三类均即报，0仅未选这三路
theorem risksWithoutInjury (n : Nat) (related : Bool) :
    (protectedAids true related n ↔ related=false ∨ 2≤n) ∧
    ¬protectedAids true true 1 ∧
    routeConcern true true true=1 ∧ routeConcern false true true=2 ∧
    routeConcern false false true=3 ∧
    dppcTrigger true (decide (0<routeConcern false false true))=true := by
  simp [protectedAids,routeConcern,dppcTrigger]

abbrev notifyResident (posted informed annual alternative relevant : Bool) :=
  posted=true ∧ informed=true ∧ annual=true ∧ (relevant=true → alternative=true)
abbrev canInvestigate (hired appointed trained : Bool) :=
  trained=true ∧ (hired=true ∨ appointed=true)
abbrev interviewPair (furtherHarm same : Bool) :=
  (!furtherHarm,!(same && furtherHarm))

--@ 6185 6186 6192 | 新住户现场张贴不能替入院告知与年度培训，有听说障碍要替代手段；特别指定调查员仍须受训，投诉人与受害者同一时避免再伤害可同时免两面谈 | 只测共同字段，furtherHarm为依法认定访谈致害；另一人是单独投诉人且无其他身份，不减被诉者访谈
theorem communicationSupport (selected : Bool) :
    ¬notifyResident true false true true true ∧ ¬notifyResident true true true false true ∧
    notifyResident true true true true true ∧ ¬canInvestigate false true false ∧
    (canInvestigate false selected true ↔ selected=true) ∧
    interviewPair true true=(false,false) ∧ interviewPair true false=(false,true) := by
  simp [notifyResident,canInvestigate,interviewPair]

abbrev protectionComm (oral written : Bool) := oral=true ∧ written=true
abbrev criminalFollowup (police district consultation dppc : Bool) :=
  police=true ∧ district=true ∧ consultation=true ∧ dppc=true
abbrev suspendedContact (intentional named : Bool) := intentional && named

--@ 6089 6189 6190 | 须即时保护时资深调查员口头与书面并要；涉故意人身伤害获通知须撤直接接触，犯罪两主体报告不能互代 | 负责人合理相信有犯罪且调查员另认定，district指经DPPC报地区检察官，consultation指调查员会商资深调查员。撤接触仅涉案员义工
theorem safetyAndReferral (oral : Bool) :
    (protectionComm oral true ↔ oral=true) ∧ ¬protectionComm true false ∧
    suspendedContact true true=true ∧
    ¬criminalFollowup false true true true ∧ ¬criminalFollowup true true false true ∧
    ¬criminalFollowup true true true false := by simp [protectionComm,suspendedContact,criminalFollowup]

abbrev civilRestart (compromise duplicate authorized notified : Bool) :=
  compromise=false ∧ duplicate=false ∧ authorized=true ∧ notified=true
abbrev lettersWithin (assignment restart issueDay : Nat) (deferred : Bool) :=
  issueDay≤(if deferred then restart else assignment)+45

--@ 6191 6195 | 执法调查暂缓后提前重启需不危及不重复并通知和获授权，报告函四十五日起点改为民事实际开始，不再一概按指派 | 非DPPC自查、专门中间护理场所、无争议与简单快速案，重启不早于初拟指派，无展期，比较两种程序时点
theorem deferredClock (assign restart sent : Nat) :
    civilRestart false false true true ∧ ¬civilRestart false true true true ∧
    ¬civilRestart false false true false ∧
    (lettersWithin assign restart sent true ∧ ¬lettersWithin assign restart sent false ↔
      assign+45<sent ∧ sent≤restart+45) := by
  simp [civilRestart,lettersWithin]
  omega

abbrev adminExtension (need threat : Bool) := need=true ∧ threat=false
abbrev crtScope (dismissed : Bool) (citizens : Nat) := dismissed=false ∧ 1≤citizens
abbrev crtChain (assign draft sent : Nat) :=
  assign≤3 ∧ assign≤draft ∧ draft≤assign+30 ∧ draft≤sent ∧ sent≤draft+3

--@ 6193 6194 6196 | 行政审查移CRT，延期请求须必要且安全；未驳回团队至少一公民，收件至寄出三段最多三十六日，达到时两中间点唯一 | 排展期，按时收到的是行政审查报告，收件为零，形式时限不抵及时义务，不计邮递与复议另窗
theorem crtEndpoints (assign draft sent : Nat) :
    ¬adminExtension true true ∧ adminExtension true false ∧
    ¬crtScope true 2 ∧ ¬crtScope false 0 ∧ crtScope false 1 ∧
    (crtChain assign draft sent → sent≤36) ∧
    (crtChain assign draft 36 ↔ assign=3 ∧ draft=33) := by
  simp [adminExtension,crtScope,crtChain]
  omega

abbrev safeguardRecord (action document forwarded : Bool) :=
  action=true → document=true ∧ forwarded=true
abbrev discipline (obstruction reprisal : Bool) := obstruction || reprisal
abbrev committeeCopy (party confidential redacted : Bool) :=
  party=true ∧ confidential=true ∧ redacted=true
abbrev publicEntry (identified status route : Bool) :=
  identified=false ∧ status=true ∧ route=true

--@ 6197 6198 | 投诉在审采取防护后须记载并送存；阻挠与报复任一即可进处分范围，不因措施已记录而免责 | 前者.05(2)(3)在审，后者为部门或提供者员工，按履行义务或配合等受保护行为报复，不断言必解雇
theorem protectiveRecord (obstruct : Bool) :
    ¬safeguardRecord true true false ∧ ¬safeguardRecord true false true ∧
    safeguardRecord false false false ∧ discipline obstruct true=true ∧
    (discipline obstruct false=true ↔ obstruct=true) := by simp [safeguardRecord,discipline]

--@ 6191 6200 6201 | 权利委员会当事人地位仍须保密，主席得去两方姓名的投诉副本；公共日志须记分流与是否属实且不得含识别信息 | 副本为处置函阶段，公共日志已至有结果且无复议上诉，非本人个案查阅权
theorem confidentiality (identifier : Bool) :
    committeeCopy true true true ∧ ¬committeeCopy true false true ∧
    ¬committeeCopy true true false ∧
    (publicEntry identifier true true ↔ identifier=false) ∧ ¬publicEntry false true false := by
  simp [committeeCopy,publicEntry]


abbrev appointment (secretary governor : Bool) := secretary=true ∧ governor=true
abbrev primaryDeputy (commissioner secretary : Bool) :=
  commissioner=true ∧ secretary=true
abbrev officeAdd (funded deemed : Bool) := funded && deemed
abbrev directedAction (byCommissioner delegated directed : Bool) :=
  byCommissioner=true ∨ (delegated=true ∧ directed=true)

--@ 6054 19614 19627 19629 19630 | 专员由厅长并州长批准，法定副职由专员并厅长批准；额外副职等另受经费与必要性限制。获指定下属行动仍须专员指挥 | 资历已核，只问任命组合和部门相对下属的指挥权，法定副职已代理专员情形另审，不推任何职位无须经费
theorem officesAndDirection (sec gov : Bool) :
    (primaryDeputy true sec ∧ ¬appointment sec gov ↔ sec=true ∧ gov=false) ∧
    officeAdd false true=false ∧ ¬directedAction false true false ∧
    directedAction false true true := by
  cases sec <;> cases gov <;> decide

abbrev counselQualified (years : Nat) (active fullTime : Bool) :=
  years≥6 ∧ active=true ∧ fullTime=true
abbrev chapter31Override (necessary uniform : Bool) :=
  necessary=true ∧ uniform=true

--@ 19623 19627 19631 | 全时法律顾问除州律师资格六年尚须实务；其一般豁免与设施教师特别豁免同受联邦资助必要且各州统一条件改变 | 顾问和教师分职，两规则门槛同构不合并职位；只问强制恢复31章程序，排其他职位与特别法
theorem publicMerit (years : Nat) (required uniform : Bool) :
    (counselQualified years true true ↔ 6≤years) ∧ ¬counselQualified 6 false true ∧
    (¬chapter31Override required uniform ↔ required=false ∨ uniform=false) := by
  cases required <;> cases uniform <;> simp [chapter31Override,counselQualified]

abbrev jointAuthority (approval common efficiency conflict access : Bool) :=
  approval=true ∧ (common=true ∨ efficiency=true) ∧ conflict=false ∧ access=true
abbrev equalOffer (eligible specialized inGroup : Bool) :=
  eligible=true ∧ (specialized=false ∨ inGroup=true)
abbrev generalOversight (citizen consumer family localArea : Bool) :=
  citizen=true ∧ consumer=true ∧ family=true ∧ localArea=true

--@ 19625 6055 | 与精神卫生部门联合管理有标准协调或效率任一依据仍须厅长批准，且不得减损首要责任或精神卫生平等准入 | 限双重需要者、两机关共同服务，法定联合认定为正，不推协议必签及Medicaid另支
theorem concurrentAccess (common efficient : Bool) :
    (jointAuthority true common efficient false true ↔ common=true ∨ efficient=true) ∧
    ¬jointAuthority true true true true true ∧ ¬jointAuthority true true true false false ∧
    ¬jointAuthority false true true false true := by simp [jointAuthority]

--@ 19617 19618 19619 | 两类社区服务监督均下沉地方并有公民、使用者和家庭参与；特设分群可使一般服务平等门变窄，群内仍须平等 | 限拨款已到、可供给、基础资格齐，特设为儿童等实质相关分群，不认定一项资格即实际分配所有服务
theorem withinGroup (included : Bool) :
    ¬generalOversight true true true false ∧ ¬generalOversight true true false true ∧
    (equalOffer true false included ∧ ¬equalOffer true true included ↔ included=false) ∧
    equalOffer true true true := by simp [generalOversight,equalOffer]

abbrev transportDue (education habilitation day monitorNeeded : Bool) :=
  let due := education || habilitation || day
  (due,due && monitorNeeded)
abbrev reimbursementEligible (graduated agedOut anyTransport : Bool) :=
  (graduated=true ∨ agedOut=true) ∧ anyTransport=false

--@ 19619 19624 | 教育、发展训练、日间照护任一规定服务触交通保障，不能安全出行还要陪同；竞争就业交通报销另须已因年龄或毕业退出71B且无可用其他交通 | 限指定服务，报销为裁量而非自动实付，不能使用因地点或障碍，排自愿拒用。双位为交通及陪同
theorem transportBranches (e h day any : Bool) :
    (transportDue e h day true=(true,true) ↔ e=true ∨ h=true ∨ day=true) ∧
    transportDue true false false false=(true,false) ∧
    (reimbursementEligible true false any ↔ any=false) ∧
    ¬reimbursementEligible false false false := by
  simp [transportDue,reimbursementEligible]
  grind

abbrev listedFacility (berry : Bool) (year : Nat) :=
  !berry || decide (year<1995)
abbrev stateFacility (school designated : Bool) := school || designated
abbrev superintendentActs (approved bond : Bool) := approved && bond
abbrev entrance (consent director commissioner : Bool) :=
  consent=true ∧ director=true ∧ commissioner=true

--@ 19633 19634 6104 6105 | Berry在列名时限自一九九五年不再落该清单，不代表其他指定权消失；已列州校入院须同意和两批准，司库任用另有批准担保 | berry=false仅指常列州校对照，不代表今日仍运营；财务职位31章程序另足。清单测试对固定文本，不倒推历史版本适用
theorem facilities (y : Nat) :
    (listedFacility true y≠listedFacility false y ↔ 1995≤y) ∧
    stateFacility false true=true ∧ stateFacility true false=true ∧
    ¬entrance false true true ∧ ¬entrance true false true ∧ ¬entrance true true false ∧
    superintendentActs true false=false ∧ superintendentActs true true=true := by
  simp [listedFacility,stateFacility,entrance,superintendentActs]

abbrev earnedOnly (salary : Nat) := (salary-65)/2
abbrev baseFacility (recurring assets : Nat) := recurring+assets/12
abbrev assetFloor (before bill : Nat) := min bill (before-1000)
abbrev timelyCharge (sent due : Nat) := sent+30≤due

--@ 6106 6107 | 非设施仅工资六十五以上折半与设施经常款加计流动资产十二分之一分轨；设施标准初算另有保留一千门。两者提前三十日通知 | 前两值均为减项前，工资超额取偶数，资产整除十二且属可计，保留门单独作用于其他调整后数并假定实际从流动资产支付。未将.05对3.00宽称解释为废止.06
theorem separateCharge (k m balance bill due : Nat) (h : balance≥1000) :
    earnedOnly (65+2*k)=k ∧ baseFacility (65+2*k) (12*m)=65+2*k+m ∧
    (assetFloor balance bill<bill ↔ balance<1000+bill) ∧
    (timelyCharge 1 due ↔ 31≤due) := by
  simp [earnedOnly,baseFacility,assetFloor,timelyCharge]
  omega

abbrev cafeCommittee (outsiders : Nat) := 3≤outsiders ∧ outsiders≤8
abbrev rightsCommittee (total represented interestedDDS interestedVendor regions : Nat) :=
  5≤total ∧ 3≤represented ∧ interestedVendor=0 ∧ interestedDDS≤1 ∧ regions=1

--@ 6108 6110 | 茶餐区八席至少三名非部门雇员，非部门机构人权委员会至少五席、三名受领或代理、至多一名部门利益关联且不能跨区 | 茶餐区按八席恰满，人权委员本身不得与服务机构有利益，具备专业角色、地区服务多样性不妨工作，非认定两会组成可互换
theorem committeeSeats (staff interested : Nat) (h : staff≤8) :
    (cafeCommittee (8-staff) ↔ staff≤5) ∧
    (rightsCommittee 5 3 interested 0 1 ↔ interested≤1) ∧
    ¬rightsCommittee 8 5 0 0 2 ∧ ¬rightsCommittee 7 2 0 0 1 ∧
    ¬rightsCommittee 8 5 0 1 1 := by
  simp [cafeCommittee,rightsCommittee]
  omega

abbrev groupFunds (total kept : Nat) :=
  kept≤total ∧ (250<total → kept≤200)
abbrev obligatoryItem (benefits required : Bool) := benefits=true ∧ required=false
abbrev applyFacility (conflict localRule generalRule : Bool) :=
  if conflict then localRule else localRule && generalRule

--@ 6109 6127 | 代管款二百五十可全留共户，多一元则至少五十一入个人储蓄。直接受益也不能替付机构法定义务。冲突时设施按3.08优先 | 已属dependent funds，计整美元，独立款另管，冲突开关为假定法律判断，不声称两条已有冲突
theorem pooledFunds (kept : Nat) (general : Bool) :
    groupFunds 250 250 ∧ (groupFunds 251 kept ↔ kept≤200) ∧
    (groupFunds 251 kept → 51≤251-kept) ∧ ¬obligatoryItem true true ∧
    applyFacility true true general=true ∧ applyFacility true false general=false := by
  simp [groupFunds,obligatoryItem,applyFacility]
  omega

abbrev sharedRecord (contract licensed certified operated : Bool) :=
  contract || licensed || certified || operated
abbrev recordEnough (signed dated : Bool) (quarters : Nat) :=
  signed=true ∧ dated=true ∧ quarters=4
abbrev recordMove (months : Nat) (facility : Bool) := (min months 36,facility)
abbrev publicBlocked (covered special : Bool) := covered && !special
abbrev recordReview (sentToCustodian refused reviewed : Bool) :=
  (sentToCustodian && refused, sentToCustodian && refused && reviewed)

--@ 6112 6113 6114 6115 6117 | 纯合同服务商亦须签日、每季进度记录；后继服务可得最近三年，原设施直接交，非设施经部交，交接不自动公开；拒绝后先指定官员再专员复查 | 档案按月，季度为完整一年不同季度各有合格记载，第二位为直接交付，排无后继和例外公开，未认定旧档可销毁
theorem handover (months : Nat) :
    sharedRecord true false false false=true ∧ ¬recordEnough true false 4 ∧
    ¬recordEnough true true 3 ∧ ¬recordEnough false true 4 ∧
    (recordMove months true=(months,true) ↔ months≤36) ∧
    recordMove 41 false=(36,false) ∧ publicBlocked (sharedRecord true false false false) false ∧
    recordReview true true false=(true,false) ∧ recordReview true true true=(true,true) ∧
    recordReview false true true=(false,false) := by
  simp [recordEnough,recordMove]
  omega

abbrev providerRights (provider operated certified licensed contract funded : Bool) :=
  provider || operated || certified || licensed || contract || funded
abbrev statutoryImage (covered photo interview exposed : Bool) :=
  covered=true ∧ (photo=true ∨ interview=true ∨ exposed=true)
abbrev publicity (covered exposed named : Bool) :=
  covered=true ∧ (exposed=true ∨ named=true)

--@ 19621 19622 6118 6121 | 两法均明列拍照、采访等或公开暴露须明示书面同意，规章公开照片及姓名住址另问事先书面同意；只看公开门会漏私下拍摄字面情形 | 固定同时落法和规章范围的服务对象，非15D排除；限所列拍摄采访公开三个输入，非公开拍摄是否另有授权不裁。不得由公开支不触发反推许可
theorem imageAndPublicity (photo interview publicView : Bool) :
    (statutoryImage true photo interview publicView ∧ ¬publicity true publicView false ↔
      (photo=true ∨ interview=true) ∧ publicView=false) ∧
    publicity (providerRights false false false false false true) false true ∧ ¬statutoryImage false true true true := by
  cases photo <;> cases interview <;> cases publicView <;> decide

abbrev presumedCompetent (age : Nat) (courtOtherwise : Bool) := 18≤age ∧ courtOtherwise=false
abbrev authorizationCurrent (elapsed deadline : Nat) (complete withdrawn : Bool) :=
  elapsed<12 ∧ elapsed<deadline ∧ complete=false ∧ withdrawn=false

--@ 6124 6125 6105 | 满十八未被法院反认时推定胜任；入院同意既须有效又须两批准，写更长期限仍满一年失效，提前完成和撤回均阻却 | 推定不直接证明知情能力，另固定书面、理解、自愿、解释、归档均足，月序按周年，deadline是更早或更晚明示到期
theorem consentAge (m age : Nat) :
    (presumedCompetent age false ↔ 18≤age) ∧ ¬presumedCompetent 25 true ∧
    (entrance (decide (authorizationCurrent m 20 false false)) true true ↔ m<12) ∧
    ¬authorizationCurrent 1 3 true false ∧ ¬authorizationCurrent 1 3 false true := by
  simp [presumedCompetent,entrance,authorizationCurrent]
  omega

abbrev meetingTrigger (quarter chair : Bool) (members : Nat) :=
  quarter ∨ chair ∨ 2 ≤ members
abbrev contactRestriction (risk entry sent training : Bool) :=
  risk=true ∧ entry=true ∧ sent=true ∧ training=true
abbrev visitorProcess (waived nextAfterMeeting nextAfterImplementation : Bool) :=
  if waived then nextAfterImplementation else nextAfterMeeting

--@ 6121 6149 6110 | 电话网络限制证风险、记档报委员会仍要ISP训练。访客普通时地以外限制须修改计划；豁免修改会议后委员会时点随实施走，主席或两委员可提前召集不等下季度 | 只问通知节点与会议触发，豁免已具记录和裁量，非简单合理时地，未推准许限制
theorem channelsAndVisits (waived : Bool) (members : Nat) :
    ¬contactRestriction true true true false ∧ ¬contactRestriction false true true true ∧
    visitorProcess waived false true=waived ∧
    (meetingTrigger false false members ↔ 1<members) ∧ meetingTrigger true false 0 ∧
    meetingTrigger false true 1 ∧ ¬waiveMeeting true true := by
  cases waived <;> simp [contactRestriction,visitorProcess,waiveMeeting,meetingTrigger] <;> omega

abbrev delegatedLabor (training supervised isp : Bool) :=
  training=true ∧ supervised=true ∧ isp=true
abbrev integration (employment community personalResources parity : Bool) :=
  employment && community && personalResources && parity
abbrev voluntary (willing law : Bool) := willing && law

--@ 6120 6126 | 社区融合工作机会不等于可强令维护或照料他人，监督培训还须列ISP并依法计酬，志愿也要守法 | 排家中普通轻家务，法定经济价值工资已外核，不由训练名义推一切要求合法
theorem laborChoice (plan : Bool) :
    (delegatedLabor true true plan ↔ plan=true) ∧ ¬delegatedLabor true false true ∧
    ¬integration true true true false ∧ ¬integration false true true true ∧
    voluntary true false=false ∧ voluntary false true=false := by
  simp [delegatedLabor,integration]

abbrev mistreatmentGrounds (retaliate convenience failReport : Bool) :=
  (retaliate || convenience,failReport)
abbrev stopOverCapacity (physical professional emergency order : Bool) :=
  (physical=true ∨ professional=true) ∧ ¬(emergency=true ∧ order=true)

--@ 6122 6123 6134 | 超出身心承载能力拒收规则遇紧急且受命才例外，不能转作惩罚性威胁；报复或图方便约束构成虐待，负责人漏报可独立引制裁 | physical指物理承载、professional指专业能力，非歧视许可。双位为员工不当、负责人漏报根据，限已有指控，处分仍须部门认定必要
theorem misconductAndReport (urgent order : Bool) :
    (stopOverCapacity true false urgent order ↔ urgent=false ∨ order=false) ∧
    mistreatmentGrounds true false false=(true,false) ∧
    mistreatmentGrounds false false true=(false,true) ∧
    mistreatmentGrounds false true true=(true,true) := by
  cases urgent <;> cases order <;> decide

abbrev emergencyReview (emergency failed timeShort : Bool) (duration necessary : Nat) :=
  emergency=true ∧ (failed=true ∨ timeShort=true) ∧ duration≤necessary ∧ duration≤60
abbrev timeAway (minutes : Nat) := minutes≤15
abbrev reviewStaff (debrief contraindicated recorded : Bool) :=
  debrief=true ∨ (contraindicated=true ∧ recorded=true)

--@ 6119 6128 | 强制移往暂停强化且遇主动抵抗属约束，即使仅十五分钟也须应急及低限制替代门，必要时长不解除六十分钟上限；事后谈话临床禁忌须留痕 | 限法定紧急要件与必要性均独立已核，分开测暂停本身和移送；debrief为当事人独立事后谈话及时完成，不给操作方案
theorem timeoutNotPermission (needed : Nat) :
    timeAway 15 ∧ ¬timeAway 16 ∧ ¬emergencyReview false true true 1 needed ∧
    ¬emergencyReview true false false 1 needed ∧
    (emergencyReview true true false 60 needed ↔ 60≤needed) ∧
    ¬emergencyReview true true true 61 needed ∧ ¬reviewStaff false true false := by
  simp [timeAway,emergencyReview,reviewStaff]

abbrev protectPlan (pbs qualified committee : Bool) := pbs=true ∧ qualified=true ∧ committee=true
abbrev clinician (training work : Nat) := 3≤training ∧ 3≤work
abbrev transported (moving temporary near : Bool) :=
  moving=true ∨ (temporary=true ∧ near=true)

--@ 6129 6131 6130 | 运输必要安全装置限途中及临停仍在车内附近，不能据此免除非运输时挑战行为防护的强化计划、合格人员及委员会审查。基础资历两项各三年 | 固定两个不同用途的法定分类，非标准运输另须ISP等。临床者已合许可及专业，只看.14(10)(a)常规途径，不判断治疗选择
theorem equipmentPurpose (training work : Nat) (near : Bool) :
    (transported false true near ↔ near=true) ∧ ¬transported false false true ∧
    ¬protectPlan true true false ∧
    (protectPlan true (decide (clinician training work)) true ↔ 3≤min training work) := by
  simp [transported,protectPlan,clinician]
  omega


abbrev statutoryEmergency (emergency publicFinding : Bool) :=
  emergency=true ∧ publicFinding=true
abbrev adminEmergency (hazardFromFailure publicFinding : Bool) :=
  hazardFromFailure=true ∨ publicFinding=true
abbrev opportunity (exempt suspended prompt : Bool) :=
  exempt=false ∧ suspended=true → prompt=true
abbrev followUp (suspended written hearing notice response : Bool) :=
  suspended=true → (written=true → hearing=true) ∧ notice=true ∧ response=true

--@ 19621 6180 | 同一智力障碍设施先停牌后听证，法定紧急且公共利益蕴含规章两支字面析取；反向缺口要么危险违规支无公共利益认定，要么已有该认定而无法定紧急 | 仅对照19B §15(d)及8.14(1)；危险支是违规似致可危及人的紧急情形，未设其与法定紧急等价，公共利益两文按同一认定读，非许可有效性裁判
theorem licenseAuthority (emergency hazard publicFinding : Bool) :
    (statutoryEmergency emergency publicFinding → adminEmergency hazard publicFinding) ∧
    (adminEmergency hazard publicFinding ∧ ¬statutoryEmergency emergency publicFinding ↔
      (hazard=true ∧ publicFinding=false) ∨ (publicFinding=true ∧ emergency=false)) ∧
    (statutoryEmergency emergency publicFinding ∧ adminEmergency hazard publicFinding ↔
      statutoryEmergency emergency publicFinding) := by
  cases emergency <;> cases hazard <;> cases publicFinding <;> decide

--@ 19622 6180 | 第15A(c)同用两门，另假设规章也适用、危险支与法定紧急外延相同，差异恰为异或；若把另认利益一支也限于紧急，此时只余前支缺利益 | 对发育障碍项目须另有规章管辖，.01(2)文字限定智力障碍服务，不从15A反推8.00一律管辖。仅演示两种附加假设
theorem narrowerReading (emergency interest : Bool) :
    (adminEmergency emergency interest ∧ ¬statutoryEmergency emergency interest ↔
      emergency≠interest) ∧
    ((emergency=true ∨ (emergency=true ∧ interest=true)) ∧
      ¬statutoryEmergency emergency interest ↔ emergency=true ∧ interest=false) := by
  cases emergency <;> cases interest <;> decide

--@ 19621 6180 22321 | 即时停牌后，未书请不消除一般法及时给听证机会。已书请者应迅速听证，另须即时通知并保护，三者各自起效 | 固定有权停牌、受损持牌方且无30A明示例外；未书请例亦无其他请求，不从.14(3)反推口头无效。机会、举行和启动授权分离
theorem opportunityNotRequest (prompt : Bool) :
    (followUp true false false true true ∧ opportunity false true prompt ↔ prompt=true) ∧
    ¬followUp true true false true true ∧ ¬followUp true true true false true ∧
    ¬followUp true true true true false ∧ opportunity true true false := by
  simp [followUp,opportunity]

abbrev chapter7 (childCare dph medicaid exclusive : Bool) :=
  !(childCare || dph || medicaid || exclusive)
abbrev certificate (scope respite alternative : Bool) :=
  (scope,scope && !respite && !alternative)
abbrev govLicensing (childCare publicHealth treatment : Bool) :=
  !childCare && !publicHealth && treatment

--@ 6156 6167 19621 19622 | 15D列举托育排两法两许可支，111章内治疗免另许可，7.01另排Medicaid指定及他机关专属；现场喘息虽须许可却免认证 | 双位限.01明列智力障碍支持项目和DDS另行认证，alternative已接受外部等同；两法限机构或项目各自对象，未裁纯照护裁量许可
theorem differentExemptions (care dph : Bool) :
    chapter7 care dph false false=govLicensing care dph true ∧
    chapter7 false false true false=false ∧ chapter7 false false false true=false ∧
    certificate true true false=(true,false) ∧ certificate true false false=(true,true) ∧
    certificate true false true=(true,false) := by
  cases care <;> cases dph <;> decide

abbrev ageForHome (age supervisor : Nat) (direct competent : Bool) :=
  age≥21 ∨ (18≤age ∧ direct=true ∧ 21≤supervisor ∧ competent=true)
abbrev homePlaceCap (approved4 active : Bool) := if approved4 && active then 4 else 3
abbrev ordinaryCap (prior active : Bool) (old : Nat) :=
  if prior && active then max old 5 else 5

--@ 6163 6166 | 自宅提供者通常二十一，十八至二十依直接监督及事前能力例外。旧批准四人须早于2014年六月，不能套一般旧楼五人以上例外 | home为placement，人数含非部门资助。ordinary按1995年12月1日已许可原楼，active是至今仍可容纳，无其他更严容量，本题只问上限
theorem householdPlacement (age s old : Nat) :
    (ageForHome age s true true ∧ ¬ageForHome age s false true ↔
      18≤age ∧ age<21 ∧ 21≤s) ∧
    homePlaceCap true true=4 ∧ homePlaceCap true false=3 ∧
    (ordinaryCap true true old>ordinaryCap true false old ↔ 5<old) := by
  simp [ageForHome,ordinaryCap]
  omega

abbrev dayProgram (workPrep : Bool) (supports assessment jobPlan : Bool) :=
  supports=true ∧ (workPrep=true → assessment=true ∧ jobPlan=true)
abbrev stableRespite (relief stabilization : Bool) := relief || stabilization
abbrev transitionHelp (possible requested helped : Bool) :=
  possible=true ∧ requested=true → helped=true

--@ 6157 6164 6165 | 日间含就业准备另须评估和据此就业计划；短时喘息为照护者缓解或法定稳定服务，过渡帮助可行并受请才进入该条件 | 测24小时定义，日间题只列活动和准备支的两项必要条件，喘息须另保日常习惯和ISP等
theorem dayVersusRespite (prep feasible requested : Bool) :
    (dayProgram prep true false true ↔ prep=false) ∧
    ¬dayProgram true true true false ∧
    stableRespite false true=true ∧ stableRespite true false=true ∧
    (¬transitionHelp feasible requested false ↔ feasible=true ∧ requested=true) := by
  cases prep <;> cases feasible <;> cases requested <;> decide

abbrev ordinaryMeals (morning afternoon evening : Nat) :=
  0<morning ∧ 0<afternoon ∧ 0<evening
abbrev qualityAssurance (data reviews consumer changes : Bool) :=
  data=true ∧ reviews=true ∧ consumer=true ∧ changes=true

--@ 6158 6159 | 常规三餐不只总数，恰三次时三时段要求强制每段各一；质量管理仅收评数据无家庭参与或不实施改进仍缺项 | 日餐无医学另证且选择权与营养已足，质量题限已发现应改事项的独立内控系统，非按三餐推机构合规
theorem mealsAndQuality (m a e : Nat) (h : m+a+e=3) :
    (ordinaryMeals m a e ↔ m=1 ∧ a=1 ∧ e=1) ∧
    ¬qualityAssurance true true false true ∧ ¬qualityAssurance true true true false := by
  simp [ordinaryMeals,qualityAssurance]
  omega

abbrev homeAlone (age seconds : Nat) (isp : Bool) :=
  age≥18 ∧ seconds≤150 ∧ isp=true
abbrev sleepSite (needsHelp grade horizontal : Bool) :=
  needsHelp=true → grade=true ∨ horizontal=true
abbrev environmentalDeviation (respite safe approved : Bool) :=
  respite=false ∧ safe=true ∧ approved=true

--@ 6160 6162 | 居家独处特例须成年、有明示计划且能在一百五十秒独自撤离。需协助者卧室受楼层和水平出口规则约束，二十四小时现场喘息不得用环境偏离例外 | 非排班总撤离时间豁免；仅问7.05(7)(a)和7.07(7)至(8)，不是现场安全判断
theorem separateSafetyTests (seconds : Nat) :
    (homeAlone 18 seconds true ↔ seconds≤150) ∧ ¬homeAlone 17 100 true ∧
    ¬homeAlone 18 100 false ∧ ¬sleepSite true false false ∧ sleepSite true false true ∧
    environmentalDeviation false true true ∧ ¬environmentalDeviation true true true := by
  simp [homeAlone,sleepSite,environmentalDeviation]

abbrev occupancy (approved occupied full : Nat) (visit review : Bool) :=
  approved<occupied ∧ occupied<full ∧ visit=true ∧ review=true
abbrev newSite (licensed : Bool) (reviewDays surveyMonths : Nat) (atRenewal : Bool) :=
  if licensed then atRenewal=true else reviewDays≤60 ∧ surveyMonths≤6
abbrev certifyFull (newService lastLimited : Bool) := newService || lastLimited

--@ 6168 6171 6176 | 新址审查与预访获入住许可先于入住，新业务全面调查在后；原无许可首审六十日和再六个月，已有许可增项待续期但不免新服务全认证 | 机构租用须证且须认证，排纯喘息，原持证在两轮间开展，按.05定范围、.02定时间。天从收申请，月从首审计
theorem orderOfSurvey (review months : Nat) :
    (newSite false review months false ↔ review≤60 ∧ months≤6) ∧
    newSite true review months true ∧ certifyFull true false=true ∧
    occupancy 2 3 4 true true ∧ ¬occupancy 2 3 3 true true ∧
    ¬occupancy 2 3 4 false true := by simp [newSite,occupancy,certifyFull]

abbrev targeted (critical priorFailure : Bool) := critical || priorFailure
abbrev surveyRenewal (twoYear department selfChecked changed : Bool) :=
  (twoYear && department && selfChecked,changed)

--@ 6171 6172 | 两年证目标复评须部门复核和自行评估，关键及上次未过许可指标均入，重大变化可改全面；该途径获两年证下一轮须全查 | 同一服务，双位首为目标程序必要门次为变化引全面裁量，外部认证排除，新业务另全查
theorem renewalCycle (failed : Bool) :
    targeted true false=true ∧ targeted false failed=failed ∧
    surveyRenewal true true false false=(false,false) ∧
    surveyRenewal true true true true=(true,true) ∧ certifyFull false true=true := by
  cases failed <;> decide

abbrev noticeSample (lead detailDay : Nat) (exceptional : Bool) :=
  exceptional=true ∨ (30≤lead ∧ detailDay=1)
abbrev refusalGround (authorized refused : Bool) := authorized && refused

--@ 6169 6178 6179 | 通常调查预告至少三十日但具体样本首日才报。获授权无预告检查仍可能合法，拒绝可成许可不利理由 | 一般调查和保留的随时检查分案，不推无预告自动合规，不把拒绝未获授权者认成本项触发
theorem unannouncedInspection (lead : Nat) (authorized : Bool) :
    (noticeSample lead 1 false ↔ lead≥30) ∧ ¬noticeSample 40 2 false ∧
    noticeSample 0 0 true ∧ (refusalGround authorized true=true ↔ authorized=true) := by
  simp [noticeSample,refusalGround]

abbrev firstReconsider (nonlicense facts toolOnly : Bool) (working : Nat) :=
  nonlicense=false ∧ facts=true ∧ toolOnly=false ∧ working≤10
abbrev secondReconsider (standard procedure : Bool) (working : Nat) :=
  (standard=true ∨ procedure=true) ∧ working≤10
abbrev licenseHearing (elapsed forwarded : Nat) := elapsed≤10 ∧ forwarded≤30
abbrev stayPossible (written jeopardy : Bool) := written && !jeopardy

--@ 6173 6174 | 调查报告复核限十工作日，二级只查适用标准或程序；拒照另走听证十日门及转交三十日。申诉不自动停止，书请且不危及方可裁量停止 | 模拟跨周末十二历日八工作日，分案从各自收文起，按条文days和working days分开，尚未加入一般期间延长
theorem differentRemedies (w : Nat) :
    firstReconsider false true false 8 ∧ ¬firstReconsider true true false 8 ∧
    ¬firstReconsider false false true 1 ∧
    (secondReconsider false true w ↔ w≤10) ∧ ¬secondReconsider false false 1 ∧
    ¬licenseHearing 12 20 ∧ licenseHearing 10 30 ∧
    stayPossible true false=true ∧ stayPossible true true=false := by
  simp [firstReconsider,secondReconsider,licenseHearing,stayPossible]

abbrev waiver8 (petition safe equal bound : Bool) (months term : Nat) :=
  petition=true ∧ safe=true ∧ equal=true ∧ bound=true ∧ months≤term
abbrev continuingLicense (application timely sufficient : Bool) :=
  application && timely && sufficient
abbrev actionWindow (invalid missing : Bool) (days : Nat) :=
  (invalid=true ∨ missing=true) ∧ days≤30

--@ 6175 6168 6177 22321 | 合格及时续期待决保原证，不能据证面到期套无证处理；普通豁免须申请安全替代等效并接受约束，期限不得超本证 | 假设在规定时限登记且尚无终局，行政机关按实，无两疑点；执法窗从通知起，非豁免替代许可，term为可覆盖月数
theorem currentApplication (m term : Nat) :
    continuingLicense true true true=true ∧ ¬actionWindow false false 4 ∧
    actionWindow true true 30 ∧ ¬actionWindow true true 31 ∧
    (waiver8 true true true true m term ↔ m≤term) ∧
    ¬waiver8 true true false true 1 2 := by
  simp [continuingLicense,actionWindow,waiver8]

abbrev legalReport (employee related : Bool) (delay : Nat) :=
  employee=true ∧ related=true → delay≤10
abbrev changeTiming (nameOrOwner : Bool) (notice event : Nat) :=
  if nameOrOwner then notice<event else notice≤event+10

--@ 6181 6182 | 诉讼涉雇员与服务关系时启动后十日书报，更名或易主须事前书报，变址十日文字不同 | 诉讼支限雇员被诉，非提供者自身；变址仅计最迟日，不推免入住先批，排执行董事变更
theorem eventNotices (sent : Nat) :
    (legalReport true true sent ↔ sent≤10) ∧ legalReport true false 40 ∧
    (changeTiming false sent 2 ∧ ¬changeTiming true sent 2 ↔ 2≤sent ∧ sent≤12) := by
  simp [legalReport,changeTiming]
  omega


/- DCF. Scope is the child's placement status at the relevant time.
   The same yes/no for an emergency need not be the same as a routine classification. -/
abbrev urgent11 (immediate fracture delayDanger : Bool) :=
  immediate || fracture || delayDanger
abbrev routine11 (fracture notExtraordinary : Bool) := fracture || notExtraordinary
abbrev consentNeeded (urgent : Bool) := !urgent

--@ 5579 5581 5582 | 骨折同时列紧急与常规，先查紧急不需同意；若错误以常规先行要求同意，恰在两类交集增加门槛 | 只问必要护理同意，紧急为列举子域，延误危险限勤勉寻同意期间，排纯远期恶化，不指真实执行
theorem emergencyOrder (now broken risk routine : Bool) :
    let u := urgent11 now broken risk
    let r := routine11 broken routine
    ((r || consentNeeded u) ≠ consentNeeded u ↔ u=true ∧ r=true) ∧
    urgent11 false true false=true ∧ routine11 true false=true ∧
    consentNeeded (urgent11 false true false)=false := by
  simp only
  cases now <;> cases broken <;> cases risk <;> cases routine <;> decide

abbrev planning (ask need forced sterilization : Bool) :=
  (ask || need, ask && !forced && !sterilization)
abbrev courtRequest (mustCourt guardian substitute delegate : Bool) :=
  mustCourt → guardian ∧ substitute ∧ delegate=false

--@ 5583 | 计划服务告知已触发但儿童请求同意支未开，恰因未请求且员工判断有需要 | 普通有能力者无强迫，非绝育，只看请求与信息门
theorem noDelegation (demand need : Bool) :
    planning demand need false false=(true,false) ↔ demand=false ∧ need=true := by
  cases demand <;> cases need <;> decide

abbrev sterilizationRoute (doSterilize forced guardian substitute delegate : Bool) :=
  let childRoute := (planning true true forced doSterilize).2
  (childRoute, decide (courtRequest doSterilize guardian substitute delegate))

--@ 5583 5589 5596 | 绝育排出计划服务且必经法院，替代判断、监护人程序和不得委托部门三项必须同时满足 | 限部门进法院的程序门，未建模法院能否准予或其他知情同意
theorem sterilizationProcess (g s a : Bool) :
    (sterilizationRoute true false g s a=(false,true) ↔ g=true ∧ s=true ∧ a=false) ∧
    (sterilizationRoute false true true true false).1=false := by
  cases g <;> cases s <;> cases a <;> decide

abbrev pregnantGeneral (pregnant believes abortion sterile : Bool) :=
  (pregnant || believes) && !abortion && !sterile
abbrev dcfBypass (age : Nat) (wasMarried avoid refused : Bool) :=
  age<16 ∧ wasMarried=false ∧ (avoid ∨ refused)
abbrev statutoryBypass (age : Nat) (wasMarried avoid refused unableOther incest : Bool) :=
  age<16 ∧ wasMarried=false ∧ (avoid ∨ refused ∨ unableOther ∨ incest)

--@ 5584 5585 32156 | 怀孕一般同意不取代专条。州法替代程序事由比规章明列的选择不问或被拒还及其他不能取得或乱伦；给出差集 | 仅怀孕、部门照护或羁管、未成年、非急诊。规章列举未作排除，§12R另须本人书面知情同意，法院程序和实体认定未由事由代替
theorem bypassReasons (age : Nat) (married avoid refused other incest : Bool) :
    (statutoryBypass age married avoid refused other incest ∧
     ¬dcfBypass age married avoid refused ↔
       age<16 ∧ married=false ∧ avoid=false ∧ refused=false ∧ (other ∨ incest)) ∧
    pregnantGeneral false true false false=true ∧ pregnantGeneral true false true false=false := by
  unfold statutoryBypass dcfBypass pregnantGeneral
  simp
  grind

abbrev dependency11 (age doctors : Nat) := age≥12 ∧ doctors≥2
abbrev dependencyLaw (age doctors : Nat) (maintenance : Bool) :=
  dependency11 age doctors ∧ maintenance=false
abbrev fallback11 (insist refusal unable extraordinary : Bool) :=
  (insist || refusal || unable) && !extraordinary

--@ 5586 32136 | 规章成瘾自行同意数字门满足而§12E不适用的参数恰为美沙酮维持且满十二并两医师。另证特殊治疗排部门替代 | 仅比较规章文字和转引法条，法条不适用不推出绝对禁止，不对个案或其他授权断言
theorem specialMaintenance (age doctors : Nat) (maintenance : Bool) :
    (dependency11 age doctors ∧ ¬dependencyLaw age doctors maintenance ↔
      age≥12 ∧ doctors≥2 ∧ maintenance=true) ∧
    fallback11 false true false true=false ∧ fallback11 false false true false=true := by
  unfold dependencyLaw dependency11
  cases maintenance <;> simp [fallback11]

abbrev listedIllness (measles syphilis illness contact : Bool) :=
  (measles || syphilis) && (illness || contact)
abbrev statutoryIllness (publicDanger illness contact sexRisk : Bool) :=
  publicDanger && (illness || contact || sexRisk)

--@ 5587 5588 32139 | 麻疹或梅毒分落两表。若同时属法定公共卫生危险病，同意门文字差只在合理相信性活动有暴露风险而无患病或已接触之信 | 仅疾病相关诊疗，排HIV预防，合理相信为输入且另核危害疾病分类。形式差不证明风险医学上可行或部门否认权利
theorem riskNotPastContact (m s sick past risk : Bool) :
    (statutoryIllness (m || s) sick past risk ∧ ¬listedIllness m s sick past ↔
     (m ∨ s) ∧ sick=false ∧ past=false ∧ risk=true) ∧
    listedIllness true false false true=true ∧ listedIllness false true true false=true := by
  simp [statutoryIllness,listedIllness]
  grind

abbrev prolonging (invasive recovery : Bool) := invasive && !recovery
abbrev extraCourt (custody extra : Bool) := custody && extra
abbrev bestOnly (power best extraneous : Bool) := power && best && !extraneous

--@ 5591 5595 5602 | 侵入且无康复前景的延生处理，羁管时即使父母同意也须事前法院；非常规处理经权衡认定后部门无同意权，最佳利益不补权限 | 限索取给予或停止延生同意，无紧急。康复按无不可忍受痛苦，权衡因素不等权量化，另证有权限时也不得考虑外因
theorem decisionScope (custody invasive recovery exceptional : Bool) :
    (extraCourt custody (prolonging invasive recovery)=true ↔
      custody=true ∧ invasive=true ∧ recovery=false) ∧
    (bestOnly (!exceptional) true false=true ↔ exceptional=false) ∧
    bestOnly (!exceptional) true true=false := by
  simp [extraCourt,prolonging,bestOnly]

abbrev emergencyRestraint (threat present predictable alternative discipline : Bool) :=
  threat && present && !predictable && !alternative && !discipline
abbrev continuedMedication (emergency continuing custody : Bool) :=
  ((!emergency || continuing) && !custody, (!emergency || continuing) && custody)

--@ 5592 | 威胁型约束须现有实施能力且不可预测、无侵入更小替代、排纪律便利；急诊治疗结束仍拟继续即回通常同意路径 | 约束只取严重迫近人身袭击风险，另核104章。治疗有急情另行已核，输出父母与司法两支，不直接许可给药
theorem continuation (present predictable alt custody : Bool) :
    (emergencyRestraint true present predictable alt false=true ↔
      present=true ∧ predictable=false ∧ alt=false) ∧
    emergencyRestraint true true false false true=false ∧
    continuedMedication true true custody=continuedMedication false false custody ∧
    continuedMedication true false custody=(false,false) := by
  simp [emergencyRestraint,continuedMedication,and_assoc]

abbrev exclusiveECT (age : Nat) (patient voluntaryStatus : Bool) :=
  age≥16 ∧ (patient=false ∨ voluntaryStatus)
abbrev wardStart (specific : Bool) (days : Nat) := specific ∧ days≤90

--@ 5593 5594 | 满十六可自行申请入院与仅本人可同意电疗在非自愿住院者分离；部门以监护人初始同意须特别授权，延期过九十日先审查 | 电疗仅取.15(1)明列条件，不推未入此支者由谁同意。部门由区域负责人行使，无其他独立授权
theorem differentConsent (age days : Nat) (patient vol : Bool) :
    (age≥16 ∧ ¬exclusiveECT age patient vol ↔ age≥16 ∧ patient=true ∧ vol=false) ∧
    (wardStart true days ∧ days+1>90 ↔ days=90) ∧ ¬wardStart false days := by
  simp [exclusiveECT,wardStart]
  omega

abbrev deathDecisions (custody unreachable diligent refuses : Bool) :=
  (custody || (unreachable && diligent), unreachable || refuses, custody)

--@ 5597 5598 5599 | 单纯照护中父母拒安排葬礼与尽力失联均令部门办理付费，只有后者开启尸检同意，两者均无器官捐赠同意权；羁管改个案 | 三位为部门可同意尸检、安排并付费、逐案决定捐赠。先咨询，排强制尸检，死亡时身份，未决定捐赠结果
theorem careAfterDeath (missing attempts : Bool) :
    deathDecisions false false true true=(false,true,false) ∧
    deathDecisions false true true false=(true,true,false) ∧
    deathDecisions true missing attempts false=(true,missing,true) ∧
    ((deathDecisions false missing attempts false).1=true ↔ missing=true ∧ attempts=true) := by
  simp [deathDecisions]


/- Child fatalities, foster care, and participation in research -/
abbrev ciuScope (opened pendingBefore recentOpen recentSupport directed : Bool) :=
  opened || pendingBefore || recentOpen || recentSupport || directed
abbrev reportDue (natural : Bool) := if natural then 60 else 30
abbrev replyDue (receipt exit : Nat) := max receipt exit+30

--@ 5620 5621 5622 | 无在办个案仍可因死亡前51A调查或专员指令进审。自然死亡多给三十日，职员答复时钟另从报告与退出面谈之较晚起 | 末两类六个月条件作输入，未解.01(d) proceeding措辞。终稿自通知起日历日，答复工作日，面谈已经举行，不将两类天数相加
theorem investigationClock (day receipt interview response : Nat) :
    ciuScope false true false false false=true ∧ ciuScope false false false false true=true ∧
    ciuScope false false false false false=false ∧
    (reportDue false<day ∧ day≤reportDue true ↔ 30<day ∧ day≤60) ∧
    (receipt+30<response ∧ response≤replyDue receipt interview ↔
      receipt<interview ∧ receipt+30<response ∧ response≤interview+30) := by
  simp [ciuScope,reportDue,replyDue]
  omega

abbrev volunteerSite (area regional central selected : Bool) :=
  (area || regional || central) && selected
abbrev volunteerRules (training firstWork : Nat) (signed supervised breach : Bool) :=
  (decide (training<firstWork) && signed && supervised, breach)

--@ 5624 5626 | 中央办公室也能依任务选用义工。培训须先于上工，签保密和监督之外，违反适用指引仍触书面移除 | 首位只检查三项，次位为违规后的要求，不扩为任命充分条件；另核背景
theorem volunteers (study start : Nat) :
    volunteerSite false false true true=true ∧ volunteerSite true true true false=false ∧
    (volunteerRules study start true true true=(true,true) ↔ study<start) ∧
    volunteerRules 0 1 false true false=(false,false) ∧
    volunteerRules 0 1 true false false=(false,false) := by
  simp [volunteerSite,volunteerRules]

abbrev needAssessment (offered quantity quality : Bool) := !offered || !quantity || !quality
abbrev annualBoard (committee written regionalCalled designated : Bool) :=
  committee && written && regionalCalled && designated
abbrev outsider (executive willing expertise : Bool) := !executive && willing && expertise

--@ 5632 5636 5638 | 仅数量充足仍可能因质量不足进入年度需求。设组和书面评估不替地区年会及指定新项目责任；外聘专家不能进执行委员会 | 固定居民确有需求，非委员另经主席任命，会议及评估只查所述必要项，避开人数争议
theorem unmetNeeds (offered quantity quality : Bool) :
    (needAssessment offered quantity quality=false ↔ offered ∧ quantity ∧ quality) ∧
    ¬annualBoard true true false true ∧ ¬annualBoard true true true false ∧
    outsider false true true=true ∧ outsider true true true=false := by
  simp [needAssessment,annualBoard,outsider,and_assoc]

abbrev funds (relatedCorporation solicitation priorWriting : Bool) :=
  !relatedCorporation && (!solicitation || priorWriting)
abbrev proposal (recommended written reasons : Bool) := written && (recommended || reasons)
abbrev contractLists (previous : Nat) := previous+1≤2

--@ 5639 5640 5641 | 提案反对书面须详细理由，赞成不必；每年合同清单两次上限不免提案审查，募款书准也不容服务相关设法人 | 同一委员会业务分项，限相关筹资、区域社会服务提案和合同清单，不推清单次数限制实际合同副本
theorem proposalNotList (prior : Nat) (yes : Bool) :
    (proposal yes true false=yes) ∧ ¬proposal true false true ∧
    proposal false true true=true ∧ (¬contractLists prior ↔ 2≤prior) ∧
    ¬funds true true true ∧ ¬funds false true false ∧ funds false true true=true := by
  simp [proposal,contractLists,funds]
  omega

abbrev dataScope (external commissioned aggregate : Bool) := external || commissioned || aggregate
abbrev projectReview (n : Nat) (chairContact impact permission relevant ethics : Bool) :=
  3≤n ∧ n≤5 ∧ chairContact ∧ (impact → permission) ∧ (relevant → ethics)

--@ 5644 5646 5647 | 例行外部汇总数据请求也在范围。项目初筛涉及办事处或伦理审批时相应文件不可省，三至五委员并联系主席 | 范围与项目两种测试，不将项目全程序套于例行请求。委员均由专员任命，其余材料齐备，不承诺获批
theorem reviewPanel (n : Nat) (impact relevant : Bool) :
    dataScope false false true=true ∧ dataScope false true false=true ∧
    (projectReview n true impact false relevant false ↔
     3≤n ∧ n≤5 ∧ impact=false ∧ relevant=false) ∧ ¬projectReview 4 false false true false true := by
  simp [dataScope,projectReview]

abbrev registryResearch (requested aggregate redacted : Bool) := requested && aggregate && redacted
abbrev privateData (written anonymized staff staffedBenefit : Bool) :=
  (written || anonymized) && staff && staffedBenefit
abbrev researchConsent (custody special parentYes : Bool) :=
  (custody && special, !(custody && special) && parentYes)

--@ 5645 5601 5707 | 有书面同意不取代机密研究须雇员参与及收益抵投入，名录研究仍须汇总去识别；儿童参与另问父母或法院 | 只对有审批必要性的独立研究，非部员不能看家庭原档。特殊支为羁管下交养、终权或联系不到父母。未把同意等同资料访问
theorem researchData (written redacted : Bool) :
    privateData written redacted false true=false ∧ privateData written redacted true false=false ∧
    (privateData written redacted true true=true ∧ ¬registryResearch true true redacted ↔
      written=true ∧ redacted=false) ∧
    ¬registryResearch true false true ∧ ¬registryResearch false true true ∧
    researchConsent true true true=(true,false) ∧ researchConsent false false false=(false,false) ∧
    researchConsent false false true=(false,true) := by
  cases written <;> cases redacted <;> decide

abbrev surrender (accept plan declined absent trace protectedChild judicial : Bool) :=
  (if accept then plan else declined) && (!absent || trace) && (!protectedChild || judicial)

--@ 5686 | 生亲拒服务须记载，不能以已备行动案替代。缺一方另查其线索，ICWA保护另须法官面前签署 | 生亲自愿交养，已探替代安置，plan含制定执行，declined含电子记载，另核法定形式及其他ICWA要求
theorem voluntarySurrender (absent trace judge : Bool) :
    ¬surrender false true false false true false true ∧
    ¬surrender true false true false true false false ∧
    (surrender false false true absent trace true judge=true ↔
      (absent=false ∨ trace) ∧ judge) := by
  simp [surrender]


/- Five years in the print regulation, three in the amended statute.
   Distances are completed years since the relevant event. -/
abbrev protectedAt (cut target newest : Nat) := cut≤target ∧ cut≤newest
abbrev initialQuestion (disqualifyingPost obligatedEmployer : Bool) (target newest : Nat) :=
  (disqualifyingPost ∨ obligatedEmployer) ∧ ¬protectedAt 3 target newest

--@ 5653 35600 | 18.05(c)纸面两处五年均按现§4(9)改三年，新增禁问恰在两时距较小值满三未满五。新旧同结果充要条件及交叉阅读不变 | 申请同一职位，未封存或清除，非列举首次轻罪。时距为目标定罪及拘禁结束较晚者、最近任何定罪各至申请的完整年。优先用明示一致条款，不认定机构实际错问
theorem bothClocks (target newest : Nat) :
    (protectedAt 3 target newest ∧ ¬protectedAt 5 target newest ↔
      3≤min target newest ∧ min target newest<5) ∧
    ((protectedAt 3 target newest ↔ protectedAt 5 target newest) ↔
      min target newest<3 ∨ 5≤min target newest) ∧
    (protectedAt 3 target newest ∨ protectedAt 5 target newest ↔ protectedAt 3 target newest) := by
  unfold protectedAt
  omega

--@ 5653 5658 5663 35600 | 表A等职位即有初表例外亦保留禁问。目标六年前、另罪四年前只改第一个年限仍漏禁。部门规章内部优先不改变法定屏障 | 在2001年10月12日以后且2018修法生效后申请。年龄为距今整年，目标非列举首次轻罪。§4(9½)只看刑事定罪询问的两项例外，非录用结论
theorem postDisqualification (post obligation : Bool) :
    ¬initialQuestion post obligation 6 4 ∧
    ¬(3≤(6:Nat) ∧ 5≤(4:Nat)) ∧ protectedAt 3 6 4 ∧
    (initialQuestion post obligation 6 2 ↔ post ∨ obligation) ∧
    (∀ internal : Bool, (internal ∧ initialQuestion true obligation 6 4) ↔ False) := by
  simp [initialQuestion,protectedAt]

abbrev volunteer18 (regular unpaid clientHere : Bool) := regular && unpaid && !clientHere
abbrev volunteerReview (directDepartment unsupervised extension volunteer : Bool) :=
  volunteer && (directDepartment || unsupervised || extension)
abbrev impactDate (day : Nat) := 20011012≤day

--@ 5650 5651 5652 5663 | 按明列范围，常规义工即无无监督潜在接触，部门职位仍列入，供应方需扩围才列入。本项目服务对象排义工定义 | 日期用有效年月日；比较适用范围文字，18.04申请人与候选人定义另写无监督条件，未就无接触者断定必查
theorem coverageOfVolunteers (extension contact : Bool) :
    volunteer18 true true true=false ∧ volunteer18 true true false=true ∧
    volunteerReview true false false true=true ∧
    (volunteerReview false contact extension true≠volunteerReview true contact false true ↔
       contact=false ∧ extension=false) ∧
    ¬impactDate 20011011 ∧ impactDate 20011012 := by
  cases extension <;> cases contact <;> decide

abbrev houseAuthorized (fosterMember adoptionMember : Bool) := fosterMember || adoptionMember
abbrev houseInquiry (member risk : Bool) (age : Nat) :=
  (member && decide (14≤age), member && decide (age<14) && risk)

--@ 5649 5655 5656 | 部门寄养户成员在报告授权内。初审和年复评满十四须查，较幼有风险忧虑可酌查，两支不重合 | 同住成员，非家长本人，只有部门项目。第二位酌查条件，未推实际获得或外发记录
theorem fosterHouse (age : Nat) (concern : Bool) :
    houseAuthorized false true=true ∧ houseAuthorized true false=true ∧
    (houseInquiry true concern age=(false,true) ↔ age<14 ∧ concern) ∧
    (houseInquiry true concern age=(true,false) ↔ 14≤age) ∧
    houseInquiry false true age=(false,false) := by
  simp only [houseAuthorized, Bool.false_or, Bool.or_false, true_and]
  unfold houseInquiry
  by_cases h : 14≤age
  · simp [h,show ¬age<14 by omega]
  · simp [h,show age<14 by omega]

abbrev disclosureWork (signed lowRisk supervised : Bool) := signed && (lowRisk || supervised)
abbrev canStart (cleared checked : Bool) := cleared && checked

--@ 5654 5655 | 工释项目官员签表之外低风险书面结论与全程监督是替代条件，两项俱备仍不能代替核查放行 | 限原职务有潜在无人监督接触，签表满足.05，另有清查，参加条件非全部
theorem supervisionAlternative (riskOK supervised : Bool) :
    (disclosureWork true riskOK supervised ∧ ¬disclosureWork true riskOK false ↔
      riskOK=false ∧ supervised=true) ∧
    ¬disclosureWork false true true ∧ ¬canStart false (disclosureWork true true true) := by
  cases riskOK <;> cases supervised <;> decide

abbrev clearanceFile (conditionalOffer forwarded returned start day : Nat) (documented : Bool) :=
  conditionalOffer<forwarded ∧ forwarded≤returned ∧ returned<start ∧ day≤60 ∧ documented

--@ 5655 5656 5657 | 部门无记录结论流程，有条件要约后转表、回执后才开始、归档及六十营业日证据期分立 | day为自结论起有效期计数序号，限同职无记录路径，不推过期必不合格，先后用事件顺序非整日
theorem cleanRecord (position : Nat) :
    (clearanceFile 1 2 3 4 position true ↔ position≤60) ∧
    ¬clearanceFile 1 2 3 4 1 false ∧ ¬clearanceFile 2 1 3 4 1 true ∧
    ¬clearanceFile 1 2 3 3 1 true := by
  simp [clearanceFile]

abbrev listedA (directA similarFinal : Bool) := directA || similarFinal
abbrev alternateOfficial (official unavailable request favorable : Bool) :=
  official || (unavailable && request && favorable)
abbrev presumptive (tableA reviewDone assessment warrant : Bool) :=
  warrant || (tableA && !(assessment && reviewDone))

--@ 5657 5658 5664 | 不在表内经正式确定类似A亦同表，官员不可得时本人请求并专业书面低风险及完成审查可除该项障碍，未撤令独立挡住 | 普通雇员待决或定罪，排亲属安置等特别例外；专业者适格外核，.11程序作输入，相似仅疑似不算已定
theorem warrantOverride (review risk : Bool) :
    (presumptive (listedA false true) review
      (alternateOfficial false true true risk) false=false ↔ risk ∧ review) ∧
    presumptive (listedA true false) true true true=true ∧
    presumptive true true (alternateOfficial false false true true) false=true := by
  simp [presumptive,listedA,alternateOfficial]

abbrev incidentCORI (positive harmClaim asked certified sharing : Bool) :=
  (positive && harmClaim, positive && harmClaim && asked, !sharing || certified)

--@ 5660 5661 | 有记录雇员伤人指控即时报告，索要聘用根据另行提供，收件人未经认证不能据此转交CORI本身 | 三位为报告、备付文件、记录发送过认证门或未发送。文件不含底层记录，不判断有罪，不算旧罚款
theorem reportNotDisclosure (asked certified : Bool) :
    incidentCORI true true asked certified true=(true,asked,certified) ∧
    incidentCORI false true true false true=(false,false,false) ∧
    incidentCORI true true true false true=(true,true,false) ∧
    incidentCORI true true true false false=(true,true,true) := by
  simp [incidentCORI]


/- Massachusetts Commission for the Blind. All money amounts here are whole
   dollars unless otherwise noted. -/
abbrev advisorySeat (qualified employed : Bool) (absences : Nat) :=
  qualified ∧ employed=false ∧ absences<3
abbrev funeralCeiling (other : Bool) (bill estate : Nat) :=
  if !other && decide (bill≤1500) then min bill 1100 - estate else 0

--@ 20844 20898 | 顾问资格不能兼专员任雇，当历年缺席第三次定期月会即空缺；跨年各二次不等于同年四次 | 固定任期内任命完整，未计其他离职，资格为训练经验兴趣任一
theorem currentYear (before nextYear : Nat) :
    ¬advisorySeat true true 0 ∧
    (advisorySeat true false before ∧ ¬advisorySeat true false (before+1) ↔ before=2) ∧
    (advisorySeat true false 2 ∧ advisorySeat true false nextYear ↔ nextYear≤2) := by
  simp [advisorySeat]
  omega

--@ 20898 | 无其他来源时，一千五百元丧葬单多一元即失此资助路径，遗产达一千一百时上限差反消失 | 本节受助人，比较最大可付额，遗产按对原可付额扣减，不推给付承诺
theorem funeralDiscontinuity (estate : Nat) :
    (funeralCeiling false 1500 estate≠funeralCeiling false 1501 estate ↔ estate<1100) ∧
    funeralCeiling true 1000 0=0 := by
  simp [funeralCeiling]
  omega

abbrev medicalBasis (ssi state wouldBut finance : Bool) :=
  ssi || state || (wouldBut && finance)
abbrev checkFederalBlind (medicalClaim stateCashQualified : Bool) :=
  medicalClaim && !stateCashQualified

--@ 20904 20922 | 医疗申请中未符州现金条件要判联邦盲人定义，未获现金不当然失医疗；无两项直接资格时仍可能因仅财力障碍及118E通过 | 固定州居与医疗申请，非自愿拒领，财力障碍含资源，州计划与联邦合规外核
theorem medicalWithoutCash (wouldQualify finance state : Bool) :
    (checkFederalBlind true state && medicalBasis false state wouldQualify finance)=true ↔
      state=false ∧ wouldQualify=true ∧ finance=true := by
  cases wouldQualify <;> cases finance <;> cases state <;> decide

abbrev operationsPlan (needDivisions organized education health methods : Bool) :=
  (!needDivisions || organized) && education && health && methods

--@ 20932 20933 | 专员判断无需分局不免联邦教育及卫生协作和州计划义务 | 只核行政编制及合作的必要项。methods指各方认定的必要方法均已纳入
theorem administrativeDuties (organized e h plan : Bool) :
    (operationsPlan false organized e h plan=true ↔ e ∧ h ∧ plan) ∧
    operationsPlan true false true true true=false := by
  simp [operationsPlan,and_assoc]

abbrev workingCapital (appropriated governor bank bond : Bool) :=
  appropriated && governor && bank && bond
abbrev conditionedGift (proper consistent complies commission : Bool) :=
  proper && consistent && complies && commission

--@ 20910 20934 | 产业周转金预拨受拨款、州长、存行和保证条件，适当相符附条件赠与按条件获委会同意可无专款支出 | 比两个独立资金渠道的必要项，拨款承接产业维护，赠与已受领及按条件投资，不相互挪用
theorem capitalSources (approved : Bool) :
    workingCapital false true true true=false ∧ workingCapital true true true false=false ∧
    workingCapital true false true true=false ∧
    conditionedGift true true true approved=approved ∧ conditionedGift true true false true=false := by
  simp [workingCapital,conditionedGift]

abbrev paidStandard (floorValue pay : Nat) (advice subsidies : Bool) :=
  floorValue≤pay ∧ (subsidies → advice)
abbrev externalShop (isPublic nonprofit grant : Bool) :=
  if grant then isPublic else (!isPublic && nonprofit)

--@ 20929 20930 20931 | 本委会工场补贴建议不替工资底线，外部康复工场公共资助与私营非营利契约分支 | 工资标准取联邦206已核输入，非实际薪资金额，董事建议限补贴，外部只看列举的两种直接授权
theorem workshopStandards (floorValue pay : Nat) :
    (paidStandard floorValue pay true true ↔ floorValue≤pay) ∧
    ¬paidStandard 0 pay false true ∧ externalShop false true true=false ∧
    externalShop false true false=true ∧ externalShop false false false=false ∧
    externalShop true false true=true := by
  simp [paidStandard,externalShop]

abbrev licenseScope (perkins stateCharter priorWork : Bool) (year : Nat) :=
  ¬perkins ∧ ¬(stateCharter ∧ year<1938 ∧ priorWork)
abbrev fundraiser (months : Nat) (noticeAtDoor noticeOnEach : Bool) :=
  0<months ∧ months≤12 ∧ noticeAtDoor ∧ noticeOnEach
abbrev rulePenalty (adopted : Bool) (amount : Nat) := adopted ∧ amount≤500
abbrev statuteFine (amount : Nat) := 100≤amount ∧ amount≤500

--@ 20923 20924 20928 | 一九三八年前州内成立还须此前已有助盲工作才免许可；受管售票娱乐同时查入口、逐件明示及一年上限 | 非Perkins情形，排正常职业与慈善表演等别项，实际取得许可另核，按整月
theorem benefitTickets (year months : Nat) (priorWork : Bool) :
    (¬licenseScope false true priorWork year ↔ year<1938 ∧ priorWork) ∧
    ¬licenseScope true false false year ∧
    (fundraiser months true true ↔ 1≤months ∧ months<13) ∧
    ¬fundraiser 12 false true ∧ ¬fundraiser 12 true false := by
  simp [licenseScope,fundraiser]
  omega

--@ 20926 20927 | 每项规章罚则授权上限与法定违法罚金上限相同，九十九元只过前一数字门。 | 单看罚金支，未合并监禁，规章须另有设罚，不将两项刑罚叠加
theorem finesDiffer (n : Nat) :
    (rulePenalty true n ∧ ¬statuteFine n ↔ n<100) ∧
    rulePenalty true 99 ∧ ¬statuteFine 99 ∧ ¬rulePenalty false 99 := by
  simp [rulePenalty,statuteFine]
  omega

abbrev fieldTest (acuity : Bool) (radius : Nat) := acuity ∨ radius≤10
abbrev vendingTest (acuity : Bool) (diameter : Nat) := acuity ∨ diameter≤20

--@ 20911 5901 20921 5896 5929 | 在最宽直径等于二倍半径时，售点与登记、公路、税表视力门等价。矫正视力未达阈而半径十仍触三十日内报告 | 同一合格检查，较佳眼视力位表示矫正后不高于20/200。等失能条件满足，不对不规则视野或税免资格作判断
theorem radiusNotDiameter (acuity : Bool) (radius day : Nat) :
    (fieldTest acuity radius ↔ vendingTest acuity (2*radius)) ∧
    (fieldTest false 10 ∧ day≤30 ↔ day≤30) ∧
    fieldTest true 40 ∧ ¬vendingTest false 21 := by
  unfold fieldTest vendingTest
  cases acuity <;> simp <;> omega

abbrev assessor (registered : Bool) (age : Nat) (residence tax : Bool) :=
  registered && decide (18≤age) && residence && tax
abbrev transmission (sent complete requested office date addressName : Bool) :=
  sent → complete ∧ (requested → office ∧ date ∧ addressName)
abbrev listUse (publish directAid : Bool) := !publish && directAid

--@ 20920 5895 5896 5898 20935 | 登记名册税核名单满十八、居地且限税免核验；留痕不替本人索取机关日期姓名住址。另受领救助名册的机关不得公开 | 税务传送其余11.03条件外核，未将全部登记者推为受助人，§149另测受助名单再用
theorem registeredNotPublic (age : Nat) (date : Bool) :
    (assessor true age true true=true ↔ 18≤age) ∧
    assessor true 19 false true=false ∧ assessor true 19 true false=false ∧
    (transmission true true true true date true ↔ date) ∧
    ¬transmission true false false false false false ∧
    listUse true true=false ∧ listUse false false=false := by
  simp [assessor,transmission,listUse]

abbrev safetyTransfer (periodic risk minimal driver : Bool) :=
  (periodic || risk) && minimal && driver
abbrev dualListing (appearsBoth reportSatisfactory dispute : Bool) :=
  (appearsBoth, appearsBoth && reportSatisfactory, dispute)

--@ 5928 5929 5930 | 例行或合理安全风险任一触RMV传送，限驾照相关必要最小资料；双列须通知和给听取机会，合格新报告纠正，争议随再披露 | 安全及保密目标以.02最小资料定义操作化。第三位为另有异议未解决时的标注，不直接推吊照
theorem dataMatch (periodic risk : Bool) :
    (safetyTransfer periodic risk true true=true ↔ periodic ∨ risk) ∧
    safetyTransfer true true false true=false ∧ safetyTransfer true false true false=false ∧
    dualListing true false true=(true,false,true) ∧ dualListing true true false=(true,true,false) := by
  simp [safetyTransfer,dualListing]

abbrev braille (sufficient written efficiency stamina prognosis : Bool) :=
  sufficient && written && efficiency && stamina && prognosis
abbrev accessReports (relevant confidential feasible assisted : Bool) :=
  (relevant && !confidential, relevant && !confidential && feasible,
   relevant && !confidential && assisted)

--@ 20918 5912 | 康复标准评估的书面三要素缺一不全；持证人财报盲文或录音尽可行，不能由格式不可行剥夺财报或请求协助 | 两种无障碍待遇，第一项限登记者且课程足以有机会学二级盲文；第二项限直接相关且保密允许，协助按申请
theorem accessibleFormats (efficient stamina loss : Bool) :
    (braille true true efficient stamina loss=true ↔ efficient ∧ stamina ∧ loss) ∧
    ¬braille true false true true true ∧
    accessReports true false false true=(true,false,true) ∧
    accessReports true true true true=(false,false,false) := by
  simp [braille,accessReports,and_assoc]


/- Vending facilities. Priority to operate is not removal of an incumbent. -/
abbrev publicSite (owned college : Bool) := owned && !college
abbrev cooperate (site need practicable : Bool) := site && need && practicable
abbrev foodSpace (site project food : Bool) := site && project && food
abbrev priorSteps (lead approval installed : Nat) := lead≥30 ∧ approval<installed

--@ 20911 20912 20913 20914 | 州郡物业高校管辖例外同时影响预留和安装协作，含食品的改建可先触空间要求而无需已定安装。重启通知提前三十日不同于装前方案报批 | 固定获准改建、原经营权另保留；通知针对发照或重启，批准前置用事件顺序，非1983既址通知
theorem vendingSite (university : Bool) (notice : Nat) :
    let site := publicSite true university
    foodSpace site true true=(!university) ∧ cooperate site false true=false ∧
    cooperate site true false=false ∧ cooperate site true true=(!university) ∧
    (priorSteps notice 2 3 ↔ 30≤notice) ∧ ¬priorSteps 35 3 3 := by
  simp [foodSpace,publicSite,cooperate,priorSteps]

abbrev preferencePlan (favored existsNow removed blockedRenewal : Bool) (fee : Nat) :=
  favored ∧ fee=0 ∧ (existsNow → removed=false ∧ blockedRenewal=false)

--@ 20912 20915 20916 | 给予持照盲人优先不准为授权收费，不准逐出现任或阻其行使既有续约权 | 既有设施和当时经营者按§133E外核，不推新续约权或绝对中选；限授权收费
theorem priorityLimits (removed blocked : Bool) (fee : Nat) :
    (preferencePlan true true removed blocked fee ↔ fee=0 ∧ removed=false ∧ blocked=false) ∧
    ¬preferencePlan true false false false 1 := by
  simp [preferencePlan]

abbrev trainingPath (needsWork qualified finished : Bool) :=
  (needsWork, qualified && finished)
abbrev forbiddenGround (commission vendor guideDog politics : Bool) :=
  (commission || vendor) && (guideDog || politics)

--@ 5902 5903 5915 | 就业需要带来培训优先并不替代培训毕业和申请资格，委员会或经营者因导盲犬或政治联系歧视均入禁止 | 仅列举禁止理由和初始执照，未询问谁获得培训名额，排规则初施特别发照
theorem preferenceNotLicense (trained : Bool) :
    trainingPath true true trained=(true,trained) ∧ trainingPath true false true=(true,false) ∧
    trainingPath false true true=(false,true) ∧ forbiddenGround true false false true=true ∧
    forbiddenGround false true true false=true := by
  simp [trainingPath,forbiddenGround]

abbrev warningDue (score : Nat) (violation : Bool) := score<75 ∨ violation
abbrev sanctionGround (heard missedDeadline : Bool) (letters : Nat) :=
  heard ∧ (missedDeadline ∨ 3≤letters)
abbrev suspensionPeriod (years : Nat) := 0<years ∧ years≤3

--@ 5902 5909 5910 | 七十四触警，七十五且无违规不触。及时补正仍可能因十二月内第三封满足处分事由，须给听证机会，停牌最长三年 | 整数评估，含新信计数；只测警告两支，排重大即时风险等独立理由，非自动停牌
theorem warningThreshold (score earlier : Nat) :
    (warningDue score false ∧ ¬warningDue (score+1) false ↔ score=74) ∧
    (¬sanctionGround true false earlier ∧ sanctionGround true false (earlier+1) ↔ earlier=2) ∧
    ¬sanctionGround false true 4 ∧ ¬suspensionPeriod 4 ∧ suspensionPeriod 3 := by
  simp [warningDue,sanctionGround,suspensionPeriod]
  omega

abbrev boardDecision (staff elected : Nat) :=
  staff≤2 ∧ elected≤3 ∧ 4≤staff+elected
abbrev twoEvaluations (first second : Nat) := 150≤first+second

--@ 5904 5909 5910 | 五人遴选组四人参与必含两类成员。均分及格仍可因较低一次须发警示，新收三十日内警示独立妨碍资格 | 最近两次评估且无其他违规，通知和选定两日均要核警示，分别按十五日及四十日输入，其他选择条件固定通过
theorem scoreNotQualification (staff elected : Nat) :
    (boardDecision staff elected → 1≤staff ∧ 2≤elected) ∧
    twoEvaluations 74 76 ∧ warningDue 74 false ∧
    ¬(twoEvaluations 74 76 ∧ 30<(15:Nat) ∧ 30<(40:Nat)) := by
  simp [boardDecision,twoEvaluations,warningDue]
  omega

abbrev agreementDates (permit selection start record : Nat) (otherFacility writtenWithdrawal : Bool) :=
  (permit<selection ∧ selection<start ∧ record=start ∧ otherFacility=false, writtenWithdrawal)
abbrev resignationLocked (delivered directorWriting : Bool) := delivered && !directorWriting

--@ 5906 5916 5917 | 有许可文本时先交副本后签选定书，开业首日另签登记书不得兼任；前址送达辞任无主任书准不可撤回 | 事件序号，.18原文单元尾附附录一，.19单元为附录二，按表名定位。另核旧址结账，不将书准视为自动撤回
theorem distinctForms (first record : Nat) :
    ((agreementDates 1 2 first record false false).1 ↔ 2<first ∧ record=first) ∧
    ¬(agreementDates 1 2 4 4 true false).1 ∧ ¬(agreementDates 2 2 3 3 false false).1 ∧
    resignationLocked true false=true ∧ resignationLocked true true=false := by
  simp [resignationLocked]

abbrev replacement (weekly stock : Nat) := 2*weekly-stock
abbrev repair (atFault repaired : Bool) := atFault && !repaired

--@ 5901 5905 5911 | 交接以末三月周均的两周存货为线，不足补差；过错损坏未自行修换由委会代办须偿付，独立于交接差额 | 非新店首批货，按周均可整计且有共同清点，排个别协议分歧。设备确需代办且已代办
theorem inventory (weekly stock : Nat) :
    (replacement weekly stock=0 ↔ 2*weekly≤stock) ∧
    stock+replacement weekly stock=max stock (2*weekly) ∧
    repair true false=true ∧ repair true true=false ∧ repair false false=false := by
  simp [replacement,repair]
  omega

abbrev cafeteriaPriority (federal cafeteria consulted reasonable comparable : Bool) :=
  federal && cafeteria && consulted && reasonable && comparable
abbrev machineShare (actual stateMean nationalMean : Nat) :=
  min actual (min stateMean nationalMean)

--@ 5907 5908 | 联邦自助餐厅须个案咨询并判成本品质，联邦售机拨入的双均值上限只有国家值低于收入与州值两者才收紧 | 两类联邦营业点分开。拨入限一个普通同址经营者，排1974前保底、机器独立成店和其他豁免，计算可分配上界
theorem federalFacilities (actual stateMean nationalMean : Nat) :
    cafeteriaPriority true true true true false=false ∧ cafeteriaPriority true true false true true=false ∧
    cafeteriaPriority true true true true true=true ∧
    (machineShare actual stateMean nationalMean<min actual stateMean ↔
      nationalMean<actual ∧ nationalMean<stateMean) := by
  simp [cafeteriaPriority,machineShare]
  omega

abbrev caseGeneral (missed requested justified : Bool) (elapsed : Nat) :=
  missed ∧ ¬(requested ∧ justified ∧ elapsed≤10)
abbrev caseConference (missed : Bool) (days : Nat) :=
  (decide (days≤15),missed)

--@ 5879 5883 5886 | 个案会议在一般程序清单内，缺席同时触行政复查终止。十日内有理由请求改期恰落一般视放弃条件外，不能反推有权改期 | 取首次缺席，先书面告知。首位为收到合式申请后十五日内召集，次位为特定终止触发。不同客体，不推冲突
theorem absenceAndCure (request good : Bool) (elapsed : Nat) :
    ((caseConference true 15).2 ∧ ¬caseGeneral true request good elapsed ↔
      request ∧ good ∧ elapsed≤10) ∧
    caseConference false 16=(false,false) ∧ caseConference true 15=(true,true) := by
  simp [caseConference,caseGeneral]

abbrev planServices (pending requested wrongdoing : Bool) :=
  pending && !requested && !wrongdoing
abbrev processRight (priorNotice elapsed : Nat) (authorization represented : Bool) :=
  0<priorNotice ∧ elapsed≤30 ∧ (represented → authorization)

--@ 5881 5882 5884 | IPE已供项目预告和三十日复查不等同可即停服；待决时正当请求或骗取等任一去除此冻结门 | 预告相对决定为先，收到具体决定通知后计复查，代理另须书权，冻结例外不授权停服
theorem existingService (elapsed : Nat) (requested fault : Bool) :
    (processRight 1 elapsed true true ∧ planServices true requested fault ↔
      elapsed≤30 ∧ requested=false ∧ fault=false) ∧
    ¬processRight 0 10 true false ∧ ¬processRight 1 10 false true := by
  simp [processRight,planServices]

abbrev reviewGroup (consumer authorized employee supervisor : Bool) (n : Nat) (involved : Bool) :=
  (consumer ∨ authorized) ∧ employee ∧ supervisor ∧ n=3 ∧ involved=false
abbrev fairSchedule (appeal notice hearing : Nat) :=
  appeal≤30 ∧ notice≤10 ∧ notice+30≤hearing

--@ 5885 5887 5889 | 代表参与不替员工及主管，三人组不得直接涉原行动。行政决定寄出三十日内申听证，通知拖至收请第十日则听证最早第四十日 | 普通行政复查和听证，排撤回。申诉自寄出，通知与开庭自收请分别算
theorem fairTimetable (appeal hearing : Nat) :
    reviewGroup false true true true 3 false ∧ ¬reviewGroup true true true false 3 false ∧
    ¬reviewGroup true false true true 3 true ∧
    (fairSchedule appeal 10 hearing ↔ appeal≤30 ∧ 40≤hearing) := by
  simp [reviewGroup,fairSchedule]

abbrev mediationOption (vocational agreement signed : Bool) :=
  vocational && agreement && signed
abbrev arbitrationOption (vending dissatisfied federal : Bool) := vending && dissatisfied && federal
abbrev superiorCourt (days : Nat) (home principal suffolk : Bool) := days≤30 ∧ (home ∨ principal ∨ suffolk)

--@ 5878 5888 5890 5891 5913 | 职业康复调解自愿且事前保密承诺，听证后售点特设仲裁还须受联邦法管辖；即使无此途径仍可在收决定三十日内向Suffolk求审 | 分别测两类当事人，法院亦可住所或主营地。排期限延展，未解联邦穷尽规则，不推两条可同时启动
theorem distinctChallenges (rsa : Bool) (days : Nat) :
    mediationOption true true false=false ∧ mediationOption true false true=false ∧
    mediationOption false true true=false ∧ arbitrationOption true true rsa=rsa ∧
    (superiorCourt days false false true ∧ ¬arbitrationOption true true rsa ↔
      days≤30 ∧ rsa=false) ∧ ¬superiorCourt 1 false false false := by
  simp [mediationOption,arbitrationOption,superiorCourt]


/- Fixed 1995 college training text. Do not substitute these input fields for
   modern FAFSA categories. -/
abbrev trainingRules (date : Nat) := date≥19950811
abbrev objectiveOnTime (demanded includesOther alternativeListed : Bool) (returned due plan : Nat) :=
  demanded → ((includesOther → alternativeListed) ∧ returned≤due ∧ returned<plan)
abbrev waiverWindow (cause accepted : Bool) (advance : Nat) := cause ∧ accepted ∧ 15≤advance

--@ 5921 5926 5927 | 八月十一日起用修订文本。要求提交目标表时，有其他职业须列，按表期限交仍不得晚于计划形成前。四月十五日豁免还须开课前至少十五日收到FAFSA | 日期按1995年8月11日，表期限另填。区域主任酌准和不可控情事分别输入，非保证授权
theorem collegeDeadlines (lead : Nat) :
    ¬trainingRules 19950810 ∧ trainingRules 19950811 ∧
    ¬objectiveOnTime true true false 2 4 5 ∧ ¬objectiveOnTime true true true 4 4 4 ∧
    objectiveOnTime true false false 2 2 3 ∧ (waiverWindow true true lead ↔ 15≤lead) ∧
    ¬waiverWindow true false 16 := by
  simp [trainingRules,objectiveOnTime,waiverWindow]

abbrev remainderNeed (cost other grants : Nat) := cost - (other+grants)
abbrev fundYear (month : Nat) := decide (9≤month)

--@ 5918 5919 5922 | 九月至八月学年，授予额取代估计额后，正资金缺口数值无变化恰两额相同或均已覆盖总成本 | 学年成本与其他可比资源同一学年。父母和学生贡献、非重叠奖助及工读助教合并为other，差额向零截断，授予有差仍须重算
theorem grantNeutral (cost other estimated actual : Nat) :
    (remainderNeed cost other estimated=remainderNeed cost other actual ↔
      estimated=actual ∨ cost≤other+min estimated actual) ∧
    fundYear 8=false ∧ fundYear 9=true := by
  simp [remainderNeed,fundYear]
  omega

abbrev booksLimit (cost annual replacementCost : Nat) (proved approved : Bool) :=
  min cost (if proved && approved then annual+replacementCost else annual)
abbrev readerCap (hours : Nat) (device waiver : Bool) :=
  min hours (if device then 15 else if waiver then hours else 60)

--@ 5923 5924 | 经证实批准的特别补书仍限实费。无设备时放宽六十时只在需求超六十改变上界，有合适设备十五时支下单放宽六十不改变上界 | 固定获批计划、必要性、按时凭证和合格学生。补书为全年上限已用后新增必要损失，读者费仅时数上界且豁免只及(2)，非合同限额
theorem deviceException (cost cap replacement hours : Nat) :
    booksLimit cost cap replacement true true≤cost ∧
    booksLimit cost cap replacement false true=min cost cap ∧
    readerCap hours true true=readerCap hours true false ∧
    (readerCap hours false true≠readerCap hours false false ↔ 60<hours) ∧
    (readerCap hours true false≠readerCap hours false false ↔ 15<hours) := by
  simp [booksLimit,readerCap]
  omega

abbrev officerPath (college reviewAdverse rehab independent : Bool) :=
  (college && reviewAdverse, reviewAdverse && (rehab || independent))
abbrev overturn (consumerPrevails clearEvidence contraryLaw : Bool) :=
  !consumerPrevails || (clearEvidence && contraryLaw)

--@ 5925 5889 5883 | 大学培训行政复查不服可请独立听证，归入职业康复时与一般听证人员分流相合，消费者胜出部分受高举证门保护 | 程序申请合时，排仅地址差及其他抗辩。推翻仅必要门，违法为明显错误，不推专员可自由改判
theorem protectedDecision (vr independent evidence illegal : Bool) :
    (officerPath true true vr independent=(true,true) ↔ vr ∨ independent) ∧
    (overturn true evidence illegal=true ↔ evidence ∧ illegal) := by
  simp [officerPath,overturn]


/- Elder Affairs. Separate an appeal against an internal review from an initial
   application for review, and hearing scheduling from decision deadlines. -/
abbrev supplemental (published denialOrChange otherAssigned collision : Bool) :=
  let active := published && (denialOrChange || otherAssigned)
  (active, active && collision)
abbrev reduction1 (lessHours unlike temporaryShort fundingChange : Bool) :=
  fundingChange || unlike || (lessHours && !temporaryShort)

--@ 15023 15024 15025 15026 15035 | 公布生效、属居家照护拒减停或指定事项时，补充规则遇801冲突优先；仅暂缺人手导致授权时数未填不同于资金改案 | 第二位为651排相冲801，不把补充理解为全排。暂缺人手限无授权变更，资金支按.04文字，不假定旧3.05(1)仍同文
theorem agencyScope (collision : Bool) :
    reduction1 true false true false=false ∧ reduction1 false false false true=true ∧
    reduction1 false true false false=true ∧
    supplemental true (reduction1 true false true false) false true=(false,false) ∧
    supplemental true true false collision=(true,collision) ∧
    supplemental false true true true=(false,false) ∧ supplemental true false true true=(true,true) := by
  simp [reduction1,supplemental]

abbrev receipt1 (mailed : Bool) (sent : Nat) := sent + if mailed then 3 else 0
abbrev appeal1 (sent filed : Nat) (mail : Bool) :=
  receipt1 mail sent≤filed ∧ filed≤receipt1 mail sent+14
abbrev dala (days : Nat) (law evidence copyToAgency : Bool) :=
  days≤15 ∧ (law ∨ evidence) ∧ copyToAgency

--@ 15027 15029 15033 | 内审后十四日申诉期，邮送比手递多覆盖寄后十五至十七日；不利听证决定后另十五日邮寄DALA，须送副本并限法律或实证争议 | 无联邦特别收件规则、延期或节假日，比较自寄后第三日起，DALA期自收到其通知，不是重审
theorem twoReviewStages (sent filed day : Nat) (receipt : sent+3≤filed) :
    (appeal1 sent filed true ∧ ¬appeal1 sent filed false ↔ sent+14<filed ∧ filed≤sent+17) ∧
    (dala day false true true ↔ day≤15) ∧ ¬dala 10 true true false ∧ ¬dala 10 false false true := by
  simp [appeal1,receipt1,dala]
  omega

abbrev requestExtension (schedule written : Bool) (file expires : Nat) :=
  file<expires ∧ (schedule ∨ written)
abbrev decision1 (extraordinary : Bool) (days : Nat) :=
  days≤if extraordinary then 90 else 60

--@ 15029 15034 | 预约或举行听证可口头请延，普通事项须书面，两者都须到期前。听后决定特别情形延至九十日只在六十一至九十有差 | 程序合格申请不等于酌准，原期或已延期间，决定延迟须另有异常事件，未推口头申请自动展期
theorem oralTiming (start endDay day : Nat) :
    (requestExtension true false start endDay ∧ ¬requestExtension false false start endDay ↔
      start<endDay) ∧ ¬requestExtension true true endDay endDay ∧
    (decision1 true day ∧ ¬decision1 false day ↔ 60<day ∧ day≤90) := by
  simp [requestExtension,decision1]
  omega

abbrev keepPrior (terminated funding unsafeSetting : Bool) (day : Nat) :=
  day≤14 ∨ (terminated ∧ funding=false ∧ unsafeSetting=false)
abbrev dismissal (cancel absent : Nat) := 2≤cancel ∨ 2≤absent ∨ (1≤cancel ∧ 1≤absent)
abbrev reinstate (vacated entitled : Bool) := vacated && entitled

--@ 15030 15031 | 取消加缺席达两次即过可驳回门；撤驳回仅在此前有待决权时恢复。过十四日普通终止与资金或安全例外、减量相分 | 及时请求且尚无其他终止事由。先按.08单独测旧水平，排豁免计划、尚暂停及重叠事件，不推已驳回
theorem pendingLevel (cancellations absences day : Nat) (afterPeriod : 14<day) :
    (dismissal cancellations absences ↔ 2≤cancellations+absences) ∧
    keepPrior true false false day ∧ ¬keepPrior true true false day ∧
    ¬keepPrior true false true day ∧ ¬keepPrior false false false day ∧
    reinstate true false=false ∧ reinstate true true=true := by
  simp [dismissal,keepPrior,reinstate]
  omega

abbrev agreedFacts (original corrected forwarded concur : Bool) :=
  original || (corrected && forwarded && concur)
abbrev summaryGate (inTime noDispute lawful agrees : Bool) :=
  inTime && noDispute && lawful && agrees

--@ 15026 15032 | 简易决定即无实质争议仍不得以七日沉默替合意，改稿需要转送且ASAP同意 | 申请在上诉提交后开庭前，原稿合意和提出修正分支互斥，只给必要门
theorem silenceNotConsent (forwarded agrees : Bool) :
    (summaryGate true true true (agreedFacts false true forwarded agrees)=true ↔
      forwarded ∧ agrees) ∧ ¬summaryGate true true true (agreedFacts false false true true) ∧
    ¬summaryGate true false true (agreedFacts true false false false) := by
  simp [summaryGate,agreedFacts]

abbrev firstPriority (fil : Nat) (critical : Bool) := 1≤fil ∧ fil≤3 ∧ critical
abbrev ongoingPriority (fil : Nat) := 1≤fil ∧ fil≤4
abbrev waiverClient (nursing community chooses : Bool) := nursing && community && chooses
abbrev requestReview (frail : Bool) (days : Nat) := days≤if frail then 30 else 14

--@ 15094 15096 15099 | 初入和维持服务优先级门之差恰第四级或非危急未满足需求；虚弱长者豁免者的终止复查期比通常多十六日 | 级别1至4，非喘息服务且排.04(5)(g)例外。后半限暂停终止通知、MassHealth成员另已取得豁免资格、只走收到复查请求支
theorem frailReview (level days : Nat) (critical : Bool) :
    (ongoingPriority level ∧ ¬firstPriority level critical ↔
      1≤level ∧ level≤4 ∧ (level=4 ∨ critical=false)) ∧
    waiverClient true true false=false ∧
    (requestReview (waiverClient true true true) days ∧ ¬requestReview false days ↔
      14<days ∧ days≤30) := by
  cases critical <;> simp [firstPriority,ongoingPriority,requestReview,waiverClient] <;> omega

abbrev homeStart (assessment start : Nat) :=
  assessment≤5 ∧ assessment≤start ∧ start≤assessment+8
abbrev serviceChange (authority dated : Bool) (planned legal appropriated : Nat) :=
  authority ∧ dated ∧ planned≤legal ∧ planned≤appropriated

--@ 15096 15097 15100 | 普通首次五营业日评估加八日启动，两段均用尽才达第十三日。综合计划有日期和授权仍不扩张法律或拨款上限 | 无延误、紧急及其他例外，申请可评且已获资格。后半只问能否据计划主张超过上界的需求，未将上界内推为当然可得
theorem serviceTimeline (assessment start planned legal appropriation : Nat) :
    (homeStart assessment start → start≤13) ∧
    (homeStart assessment 13 ↔ assessment=5) ∧
    (serviceChange true true planned legal appropriation ↔ planned≤min legal appropriation) ∧
    ¬serviceChange false true 0 legal appropriation := by
  simp [homeStart,serviceChange]
  omega

/- Distinct procedures for agencies, area plans and Title III providers. -/
abbrev boundaryHearing (affected : Bool) (notification hearing : Nat) :=
  affected ∧ 60≤notification ∧ 30≤hearing
abbrev disapprovalHearing (lead response : Nat) (requested : Bool) :=
  21≤lead ∧ requested ∧ response≤10
abbrev publicRecord (presided audio written : Bool) := presided && (audio || written)

--@ 15036 15037 15038 15039 15040 | 改服务区域须提前六十日函、三十日开会；计划否决另为二十一日函、收后十日内书请可停实施，均须主持及留录音或文字 | 已指定AAA与受影响机关，日历日，主持人为厅长或代理。函件送法与公告另核，计划否决支只测通知与及时请求同时成立
theorem areaNotPlan (lead reply : Nat) :
    (disapprovalHearing lead reply true ∧ ¬boundaryHearing true lead 30 ↔
       21≤lead ∧ lead<60 ∧ reply≤10) ∧
    ¬boundaryHearing true 65 29 ∧ ¬disapprovalHearing 31 2 false ∧
    publicRecord true false true=true ∧ publicRecord true false false=false ∧
    publicRecord false true true=false := by
  simp [boundaryHearing,disapprovalHearing,publicRecord]
  omega

abbrev federalAppeal (first reasons : Bool) (elapsed : Nat) :=
  first ∧ reasons ∧ elapsed≤10
abbrev decisionForwarded (appellant secretary : Bool) := appellant && secretary
abbrev stayUntil (left right today : Nat) := today<left ∨ today<right

--@ 15042 15043 | 区划支收厅长决定十日内附理由可申联邦，非法定区域计划否决支；双方均须转送，若按同章回指则较晚收件前仍停 | .07(3)写615，后半明示假定为651，未改原文。两日期为实际收到最终联邦决定，不作联邦法有效性结论
theorem bothReceipts (left right today : Nat) :
    federalAppeal true true 10 ∧ ¬federalAppeal false true 1 ∧ ¬federalAppeal true false 1 ∧
    decisionForwarded false true=false ∧ decisionForwarded true false=false ∧
    (stayUntil left right today ↔ today<max left right) := by
  simp [federalAppeal,decisionForwarded,stayUntil]
  omega

abbrev olderService (resident : Bool) (age : Nat) := resident ∧ 60≤age
abbrev providerMatter (title3 substantialDenial ended nonrenew part74 federalException : Bool) :=
  title3 && (substantialDenial || ended || nonrenew) && !part74 && !federalException
abbrev providerGround (arbitrary capricious biased unsupported : Bool) :=
  arbitrary || capricious || biased || unsupported

--@ 15136 15137 15141 15153 | Title III区域计划服务老人须州居且满六十；合同不续加偏见主张可独立入申诉筛查，联邦适用例外另排 | 以规章固定版的联邦例外位为输入，未断言旧45 CFR转引仍有效；实质拒绝或终止亦列，理由按可主张非查明
theorem providerJurisdiction (age : Nat) (excluded : Bool) :
    (olderService true age ↔ age≥60) ∧ ¬olderService false 65 ∧
    (providerMatter true false false true false excluded && providerGround false false true false)=
      (!excluded) ∧
    providerMatter true true false false true false=false ∧
    providerMatter false false true false false false=false := by
  simp [olderService,providerMatter,providerGround]

abbrev stateRequest (notice filed : Nat) (copySameTime : Bool) :=
  notice≤filed ∧ filed≤notice+10 ∧ copySameTime
abbrev localSteps (opened closed : Nat) (settled notifiedBoth : Bool) :=
  opened≤closed ∧ closed≤opened+20 ∧ (settled → notifiedBoth)

--@ 15138 15139 15140 15154 | 图列首日不利通知、十日本地请求、三十五日州听证请求。若首次向听证官送件仅在三十五日即超时；十日双送可过时间与同步副本门 | 按通知收日同日、机关亦十日收，三十日完成本地在二十日目标内。图的州机关副本未当然等于向听证官申诉，不判断真实程序
theorem graphicTimeline :
    ¬stateRequest 1 35 true ∧ stateRequest 1 10 true ∧ ¬stateRequest 1 10 false ∧
    localSteps 10 30 false false ∧ ¬localSteps 10 30 true false ∧
    (∀ n, stateRequest 1 n true → n≤11) := by
  simp [stateRequest,localSteps]

abbrev ordinarySetting (days extension : Nat) := days≤25+extension
abbrev extendByRequest (cause writing : Bool) := cause && writing
abbrev accelerate (cause : Bool) (newDay oldDay : Nat) := cause ∧ newDay<oldDay

--@ 15142 15143 15144 15154 | 图三十五日至六十日恰二十五日，若从十日请求算，须扣至少二十五日延展才入普通窗口。依申请延期须书面事由，另可因故加速 | 将scheduled解作排定听证日，非绝对最迟日。图相减，不推已延期，四十日自排定日向后另计
theorem scheduledWindow (extension : Nat) :
    ordinarySetting (60-35) 0 ∧ (ordinarySetting (60-10) extension ↔ extension≥25) ∧
    ¬extendByRequest true false ∧ accelerate true 45 60 ∧ ¬accelerate false 45 60 ∧
    100-60=(40:Nat) := by
  simp [ordinarySetting,extendByRequest,accelerate]
  omega

abbrev officerBar (prejudice conflict : Bool) := prejudice || conflict
abbrev challengeOfficer (written : Bool) (file hearing : Nat) := written ∧ file<hearing
abbrev hearingRights (witness cross material repeatExcluded : Bool) :=
  (witness && cross,material && !repeatExcluded)

--@ 15145 15146 15147 | 仅认识不构成回避，冲突或偏见独立触发，书面建议须在听证日前。对质权不阻排重复证据 | 回避建议交厅长决定；重复证据已酌排，不以一般法庭证据规则作必要条件
theorem proceduralAccess (file hearing : Nat) :
    officerBar false false=false ∧ officerBar false true=true ∧ officerBar true false=true ∧
    (challengeOfficer true file hearing ↔ file<hearing) ∧ ¬challengeOfficer false 0 1 ∧
    hearingRights true true true true=(true,false) ∧ hearingRights true false true false=(false,true) := by
  simp [officerBar,challengeOfficer,hearingRights]

abbrev record9 (tape transcribed written fee : Bool) :=
  (tape || transcribed,written && fee)
abbrev hearingRoles (appellantInitially officerMotions secretaryFinal : Bool) :=
  appellantInitially && officerMotions && secretaryFinal

--@ 15148 15151 | 录音可满足记录门，不自动交誊本；书请及费用另查。上诉人起始举证、听证官先决动议与厅长终局分立 | 无费用豁免，费用按制作必要额。只查角色分配
theorem hearingFile (paid : Bool) :
    record9 true false true paid=(true,paid) ∧ record9 false true false true=(true,false) ∧
    ¬hearingRoles true true false ∧ ¬hearingRoles false true true ∧ hearingRoles true true true=true := by
  simp [record9,hearingRoles]

abbrev default9 (days : Nat) (goodCause : Bool) := 5<days ∨ goodCause=false
abbrev resubmitBar (withdrawn same : Bool) := withdrawn && same

--@ 15149 15150 | 缺席后五日内有正当理由请求可免所列缺席裁定门；书撤后同事实重提禁令不因这五日消失 | 限已书告、实际请求新期，未答另处理。撤回禁令和缺席不推彼此，未指定撤案或证据裁决
theorem withdrawalAndDefault (day : Nat) (cause : Bool) :
    (¬default9 day cause ↔ day≤5 ∧ cause) ∧ resubmitBar true true=true ∧
    resubmitBar false true=false ∧ resubmitBar true false=false := by
  simp [default9,resubmitBar]


/- Protective services. Distinguish screening, investigation, service,
   disclosure and deletion. A result about one stage is not permission at another. -/
abbrev financialAbuse (age : Nat) (loss diverted informed tainted gift trade : Bool) :=
  60≤age ∧ (loss ∨ diverted) ∧ (informed=false ∨ tainted) ∧ gift=false ∧ trade=false

--@ 19573 | 财产实损或他人截得本归老人之实益任一，知情同意通常排除但不当影响等恢复；真正赠与和93A第2条违法交易另排 | 金额实质性、他人所为、因果和同意瑕疵均输入。仅限财务剥削定义，排除不代表合法
theorem taintedConsent (age : Nat) (influence gift unfair : Bool) :
    (financialAbuse age false true true influence gift unfair ↔
      60≤age ∧ influence ∧ gift=false ∧ unfair=false) ∧
    financialAbuse 60 true false false false false false ∧
    ¬financialAbuse 59 true true false false false false := by
  simp [financialAbuse]

abbrev mandateReport (listed cause dph immediate : Bool) (writtenHours : Nat) :=
  listed ∧ cause ∧ dph=false ∧ immediate ∧ writtenHours≤48
abbrev reporterProtection (mandatory goodFaith culprit : Bool) :=
  (mandatory || goodFaith) && !culprit
abbrev feedback16 (paragraphA paragraphC requested : Bool) :=
  paragraphA || (paragraphC && requested)

--@ 19574 15116 19575 | 列名医师有合理依据须即口报并四十八小时书报，特定机构改卫生线。强制与一般自愿人免责善意文字不同，书面反馈对自愿人另问请求 | 排可能施虐认定，mandatory仅§15(a)，自愿仅(c)，不裁其他豁免。书报至适格指定机构，反馈期限另算
theorem reporterRoles (hours : Nat) (goodFaith request : Bool) :
    (mandateReport true true false true hours ↔ hours≤48) ∧
    ¬mandateReport true true true true 1 ∧ ¬mandateReport true true false false 1 ∧
    reporterProtection true goodFaith false=true ∧ reporterProtection false goodFaith false=goodFaith ∧
    reporterProtection true true true=false ∧ feedback16 false true request=request ∧
    feedback16 true false false=true := by
  simp [mandateReport,reporterProtection,feedback16]

abbrev intake5 (reported entries : Nat) (nameAddress nature effort : Bool) :=
  reported≤entries ∧ nameAddress ∧ nature ∧ effort
abbrev capability (hours days : Nat) (backup : Bool) :=
  hours=24 ∧ days=7 ∧ backup

--@ 15112 15113 15117 | 每日全天接收不替代理机关非工时后备。资料不足时逐位老人开报告，老人姓名住址、性质和索取报告者联络方式的合理努力分别检查 | 已有拨款，后备为机构另加义务；每份只覆盖一位，报告人资料未取得不等于未尽努力
theorem separateIntakes (elders records : Nat) :
    ¬capability 24 7 false ∧ ¬capability 24 6 true ∧ capability 24 7 true ∧
    (intake5 elders records true true true ↔ elders≤records) ∧
    ¬intake5 2 1 true true true ∧ ¬intake5 1 1 true true false := by
  simp [capability,intake5]

abbrev designation (publicOrNpo direct departmentWritten delegated : Bool) (years : Nat) :=
  publicOrNpo ∧ direct ∧ years≤3 ∧ (delegated → departmentWritten)
abbrev endForCause (cure lead : Nat) := 30≤cure ∧ 30≤lead
abbrev dangerNotice (oral : Bool) (written bridge : Nat) := oral ∧ written≤7 ∧ bridge≤180

--@ 19575 15114 15115 | 有能力的公共或非营利者指定最多三年，转管资金须部书准。一般违约补正和终止通知各三十日；危险支口告、七日内书件、衔接最多一百八十日 | 固定直接服务能力及其他资格，普通违约不解释.06(2)(c)笼统口告效力。衔接确有必要且已选择，另核及时重指定
theorem designationEnd (cure notice : Nat) :
    designation true true false false 3 ∧ ¬designation true true false true 3 ∧
    ¬designation true false true true 1 ∧ ¬designation true true true true 4 ∧
    (endForCause cure notice → 60≤cure+notice) ∧ dangerNotice true 7 180 ∧
    ¬dangerNotice true 8 180 ∧ ¬dangerNotice true 7 181 := by
  simp [designation,endForCause,dangerNotice]
  omega

abbrev screening5 (emergency rapid : Bool) (waitHours : Nat) :=
  if emergency || rapid then waitHours=0 else waitHours≤48
abbrev response5 (emergency : Bool) (response assessment : Nat) :=
  response≤(if emergency then 5 else 24) ∧ assessment≤(if emergency then 24 else 72)

--@ 15111 15118 15119 19577 | 紧急和快速均即时分派，普通筛查四十八小时。快速二十四及七十二时门下，误用紧急五及二十四时门恰排除任一逾较紧线的组合 | 均已确定可报，0表示即时，首收起。分别为决定并启动回应与紧迫需要评估，不把三十日全面调查期当法定紧急评估期
theorem responsePairs (response assessed : Nat) :
    screening5 false false 48 ∧ ¬screening5 false true 1 ∧ ¬screening5 true false 1 ∧
    (response5 false response assessed ∧ ¬response5 true response assessed ↔
      response≤24 ∧ assessed≤72 ∧ (5<response ∨ 24<assessed)) := by
  simp [screening5,response5]
  omega

abbrev authorizeProtective (agrees withdrawn court : Bool) :=
  (agrees && !withdrawn) || court
abbrev investigateRefusal (capacity refuses found : Bool) :=
  (capacity && refuses, refuses && found)
abbrev closeProtective (capacity refuses withdraw courtDenied : Bool) :=
  (capacity && (refuses || withdraw)) || courtDenied

--@ 19576 19578 15120 15125 | 拒绝参与调查不消灭调查努力与查实后拟案要约。后有能力者撤服务同意，无法院例外则不续办，须告知与结案 | investigaterefusal首位为有权拒绝且已拒，次位为未参与仍有合理依据。court为§20适用且已授权，非仅申请。结案另含拒令
theorem refusalStages (withdraw : Bool) :
    investigateRefusal true true true=(true,true) ∧
    (authorizeProtective true withdraw false=false ↔ withdraw) ∧
    authorizeProtective true true true=true ∧ closeProtective true false withdraw false=withdraw ∧
    closeProtective false false false true=true ∧ closeProtective false true false false=false := by
  simp [investigateRefusal,authorizeProtective,closeProtective]

abbrev familyRoute (lacks objects nonintrusive documented : Bool) :=
  lacks && !objects && nonintrusive && documented
abbrev urgentConsent (urgent elderVoice guardianVoice affirmative : Bool) :=
  urgent && (elderVoice || guardianVoice || affirmative)
abbrev caseNotes (written noted includedWhenFeasible : Bool) :=
  (written || noted) && includedWhenFeasible

--@ 15110 15124 15127 | 疑欠能力的家属同意支仍须本人不反对且须不侵扰并记载；紧急或快速监护人口头同意另开，须追求书面并记非书面经过，最大可行参与不能省 | 紧急口头支不代替法定授权，排拒绝与法院限制。记录位只测进展笔记及尽可行参与，无权利推定
theorem assentNotes (objects noted : Bool) :
    (familyRoute true objects true noted=true ↔ objects=false ∧ noted) ∧
    familyRoute true false false true=false ∧ urgentConsent true false true false=true ∧
    urgentConsent false false true false=false ∧ caseNotes false noted true=noted ∧
    caseNotes true true false=false := by
  simp [familyRoute,urgentConsent,caseNotes]

abbrev planReviews (business initialMonth nextGap : Nat) (consulted least : Bool) :=
  business≤5 ∧ 1≤initialMonth ∧ nextGap≤3 ∧ consulted ∧ least
abbrev geriatric (filed fiduciary emergencyOrder recommendation : Bool) :=
  filed ∧ (fiduciary ∨ emergencyOrder) ∧ recommendation

--@ 19577 15122 19576 19581 | 服务案五工作日内拟、首月复核且后续间隔最多三月，最少限制不可因按时省略。申请监护或紧急令后老年评估亦须最少限制建议 | 持续需服务、无中途变化，首月参数为次数，已咨询督导，申请须已提交且有拨款，评估建议非裁判
theorem leastRestrictive (days gap : Nat) :
    (planReviews days 1 gap true true ↔ days≤5 ∧ gap≤3) ∧
    ¬planReviews 1 0 2 true true ∧ ¬planReviews 1 1 2 true false ∧
    geriatric true true false true ∧ geriatric true false true true ∧
    ¬geriatric true true true false ∧ ¬geriatric false true true true := by
  simp [planReviews,geriatric]

abbrev reimbursement (sufficient : Bool) (notice start charged : Nat) :=
  sufficient ∧ notice<start ∧ start≤charged
abbrev billHold (adverse supervisor : Bool) := adverse && supervisor

--@ 19582 15123 | 有资力仍须事前预告且不得先催偿，若讨论有害且督准记录须停账，其他资力不足不得索偿 | 限对部门补偿的必要门，停账另须按月合理努力，未计算个案服务自付费
theorem billingClock (notice start charged : Nat) (adverse : Bool) :
    (reimbursement true notice start charged → notice<charged) ∧
    ¬reimbursement true 2 2 4 ∧ ¬reimbursement true 1 2 1 ∧
    ¬reimbursement false 0 1 2 ∧ billHold adverse true=adverse ∧ billHold true false=false := by
  simp [reimbursement,billHold]
  omega

abbrev districtReport (death serious : Bool) (elapsed : Nat) :=
  if death then elapsed=0 else serious ∧ elapsed≤48
abbrev reporterDisclosure (district testimony identified : Bool) :=
  (!district || identified) && (!testimony || !identified)

--@ 19575 19577 15128 19583 | 死因有合理依据即报检察官，非死且查实严重虐待另四十八时。向检方须含报告人，法定作证另禁含其身份 | 两个渠道独立，检方须含身份而指定作证须隐去。刑事立案另决，死亡书件须尽快，非死项亦满足规章可报条件
theorem witnessPrivacy (elapsed : Nat) :
    (districtReport false true elapsed ∧ ¬districtReport true true elapsed ↔
      0<elapsed ∧ elapsed≤48) ∧
    reporterDisclosure true false true=true ∧ reporterDisclosure true false false=false ∧
    reporterDisclosure false true true=false ∧ reporterDisclosure false true false=true := by
  simp [districtReport,reporterDisclosure]
  omega

abbrev purge (limit month : Nat) (destroy deidentify : Bool) :=
  month≤limit ∧ (destroy ∨ deidentify)
abbrev stacked (statute rule month : Nat) (destroy deidentify : Bool) :=
  purge statute month destroy deidentify ∧ purge rule month destroy deidentify

--@ 19583 15121 15129 | 未证实记录销毁或全去标识。三个月变三十六个月，在双重遵守假设下仅放宽法条而旧规仍严，所有组合不变；两层更新后的新增合规区间 | 历史见2006 c.317及州审计脚注16。按确定日逐整月周年，非同日历天数，排统计数据。不推跨期追溯或实务违规
theorem stagedAmendment (month : Nat) (destroy redact : Bool) :
    (stacked 3 3 month destroy redact ↔ stacked 36 3 month destroy redact) ∧
    (stacked 36 36 month destroy redact ∧ ¬stacked 36 3 month destroy redact ↔
      3<month ∧ month≤36 ∧ (destroy ∨ redact)) ∧
    stacked 36 36 13 false true ∧ ¬stacked 36 3 13 false true := by
  simp [stacked,purge]
  cases destroy <;> cases redact <;> simp <;> omega

--@ 19583 15121 15129 | 同时保留已结案档七年和三年内消除个人信息若均适用，相同起点下靠全去标识可兼容；只有销毁整档一种操作则赶不上 | 假设同一档、结案与未证实确定同日且未重开，月周年。只证明可行性，不宣称所有未证实报告都算结案档
theorem keepAnonymous (purgeMonth archiveEnd : Nat) :
    (purge 36 purgeMonth true false → 84≤archiveEnd → purgeMonth<archiveEnd) ∧
    purge 36 36 false true ∧ 36<(84:Nat) ∧
    (¬∃ n, purge 36 n true false ∧ 84≤n) := by
  unfold purge
  refine ⟨?_, ⟨by decide, Or.inr rfl⟩, by decide, ?_⟩
  · omega
  · rintro ⟨n,hn,h⟩
    omega

abbrev serviceGrounds (common assistance housing : Bool) := common || assistance || housing
abbrev employeeGrounds (disability race : Bool) := disability || race
abbrev positivePlan (kept followed : Bool) := kept && followed

--@ 15130 15131 15133 | 同限残障、种族和补助输入，服务列举比就业列举多出恰有补助理由且无共同理由。机构平权计划存有仍须遵循 | 对比同一机构两类行为的明列理由，服务和就业各已合资格，未据遗漏推许可，排其他反歧视法和另列共同理由
theorem twoLists (disability race assistance housing : Bool) :
    (serviceGrounds (disability || race) assistance housing ∧ ¬employeeGrounds disability race ↔
      (assistance ∨ housing) ∧ disability=false ∧ race=false) ∧
    positivePlan true false=false ∧ positivePlan false true=false := by
  cases disability <;> cases race <;> cases assistance <;> cases housing <;> decide

abbrev waiver5 (written president ceo cause legal details : Bool) :=
  written && (president || ceo) && cause && legal && details
abbrev waiver3 (written legal : Bool) := written && legal

--@ 15134 15100 | 机构外请保护规则豁免相较居家照护一般书请门，另须董事长或CEO、详项、正当事由。二者均不能违法 | 只比较列明必要门，各章同类事实分别假定，不含厅长自发豁免，不推获批
theorem waiverContrast (chair ceo cause details : Bool) :
    (waiver3 true true ∧ ¬waiver5 true chair ceo cause true details ↔
      (chair=false ∧ ceo=false) ∨ cause=false ∨ details=false) ∧
    ¬waiver5 true true true true false true ∧ ¬waiver3 true false := by
  simp [waiver3,waiver5]
  grind

abbrev report5 (days : Nat) (stats outcomes costs : Bool) :=
  days≤120 ∧ stats ∧ outcomes ∧ costs
abbrev statuteYear (days : Nat) (stats outcomes costs quality recommendations : Bool) :=
  report5 days stats outcomes costs ∧ quality ∧ recommendations

--@ 19584 15135 | 财年后一百二十日内只备统计结果费用三类仍可漏法定质量和建议。法规列举非穷尽 | 报送州长议会公众、活动和其余细项均齐，结果含评估和调查，成本位含种类和总量，不以规章列举满即合规
theorem missingQuality (days : Nat) (quality recommendations : Bool) :
    (report5 days true true true ∧ ¬statuteYear days true true true quality recommendations ↔
      days≤120 ∧ (quality=false ∨ recommendations=false)) := by
  simp [report5,statuteYear]
  grind


/- Registry privacy. Gates apply to the named elements and the particular
   requester only. No personal data are used. -/
abbrev worker16 (agency contracted home listedWork : Bool) :=
  (agency && contracted && home && listedWork, agency && contracted && home)
abbrev exemption16 (victim order exceptional formA formB : Bool) :=
  (victim || order || exceptional) && formA && formB

--@ 19603 15084 15088 | 按字面职类清单，受雇于签约机构且为本项目做非四类服务是两定义潜在差集。双雇主主张豁免须各交表，受害、保护令或特别情况任一可触 | 假设确有其他项目服务，不推现实扩大适用。豁免为全部提交完毕，非资格实体被消灭，不加证明门
theorem workersAndForms (home listed victim order special : Bool) :
    let w := worker16 true true home listed
    (w.1≠w.2 ↔ home ∧ listed=false) ∧
    (exemption16 victim order special true true=true ↔ victim ∨ order ∨ special) ∧
    exemption16 true true true true false=false := by
  simp [exemption16,or_assoc]

abbrev registryAccess (latest exempt publicField entityRequest : Bool) :=
  let live := latest && !exempt
  (live && publicField, live && entityRequest)
abbrev registrySafeguard (detriment charged thirdParty : Bool) :=
  !detriment && !charged && !thirdParty

--@ 19603 15086 15088 15090 | 名址均采但地址非公众列，合格实体依申请可得，旧季或豁免不走本途；禁止因主张豁免不利、转嫁费用及实体转交第三方 | 仅普通地址字段，排地址保密替代及另有法定限制。两位为公众和三类合格实体通过本名录可见
theorem addressChannel (current exempt request : Bool) :
    (registryAccess current exempt false request=(false,true) ↔
      current ∧ exempt=false ∧ request) ∧
    registryAccess false false true true=(false,false) ∧
    registryAccess true false true false=(true,false) ∧
    ¬registrySafeguard true false false ∧ ¬registrySafeguard false true false ∧
    ¬registrySafeguard false false true := by
  simp [registryAccess,registrySafeguard,and_assoc]

abbrev newContract (contact notice stateNotified nextDeadlineMet : Bool) :=
  contact && notice && stateNotified && nextDeadlineMet
abbrev corrective (noncompliance written chance : Bool) := noncompliance && written && chance
abbrev registryUpdate (quarterly : Bool) (elapsed : Nat) :=
  quarterly ∧ elapsed≤30

--@ 15085 15087 15089 15092 | 新约要有联络资料、通知机构、告州及下个完整季截止前合规；季报不替州收后更新开放三十日，纠正另需书告与补救机会 | 维护期，不套2019首次九十日安排。16.05(2)末称650，通知仅据本句名录义务，未校改
theorem workerCycle (elapsed : Nat) (chance : Bool) :
    ¬newContract true false true true ∧ ¬newContract false true true true ∧
    ¬newContract true true false true ∧ ¬newContract true true true false ∧
    (registryUpdate true elapsed ↔ elapsed≤30) ∧ ¬registryUpdate false 1 ∧
    corrective true true chance=chance ∧ corrective true false true=false := by
  simp [newContract,registryUpdate,corrective]

abbrev meal4 (age : Nat) (spouse60 home need : Bool) :=
  (60≤age ∨ spouse60) ∧ (home → need)
abbrev forbiddenMealDenial (eligible nonpayment aid discrimination : Bool) :=
  eligible && (nonpayment || aid || discrimination)

--@ 15102 15106 15107 | 合格老人的配偶未满六十仍过年龄；已定需送餐者不得因不捐或受公助被拒，任一理由独立 | 4.08实文在4.07单元尾。项目参与及送餐需求另核，拒绝原因按输入，不把无贡献等同就餐资格
theorem spouseMeal (age : Nat) (aid : Bool) :
    (meal4 age true true true ∧ ¬meal4 age false true true ↔ age<60) ∧
    ¬meal4 65 false true false ∧ meal4 59 true false false ∧
    forbiddenMealDenial true true false false=true ∧
    forbiddenMealDenial true false aid false=aid := by
  simp [meal4,forbiddenMealDenial]

abbrev plan4 (amount : Nat) (policy plan maintained followed : Bool) :=
  if amount≤10000 then policy else plan && maintained && followed
abbrev nutritionContract (written form : Bool) := written && form

--@ 15103 15107 | 主管部门认可书面协议外，一万美元整仅查平权政策，多一美元转入计划生效、维持与遵循三门 | 已有适用项目合同，固定行政令及内容合格，不将书面协议当作自动符合平权计划
theorem policyBreakpoint (amount : Nat) :
    ¬nutritionContract true false ∧ ¬nutritionContract false true ∧
    (plan4 amount true false false false=true ∧
      plan4 (amount+1) true false false false=false ↔ amount=10000) ∧
    plan4 10001 true true false true=false ∧ plan4 10001 true true true true=true := by
  simp [nutritionContract,plan4]
  omega

abbrev produce4 (whole juice : Nat) := 4≤whole+min juice 1
abbrev menuSafety (milk tea emergency choke : Bool) :=
  (milk, tea && !milk, emergency && choke)

--@ 15105 15109 | 果蔬总量两份半杯，合格汁至多抵其中四分之一，漏上限的误纳区间。茶不替奶，项目安全训练须紧急与防噎并有 | 单位四分之一杯，其他营养项外核，不恢复33a%错字。培训限现场人员与关键志愿者
theorem juiceCap (solid juice : Nat) :
    (4≤solid+juice ∧ ¬produce4 solid juice ↔ solid≤2 ∧ 4≤solid+juice) ∧
    menuSafety false true true true=(false,true,true) ∧
    menuSafety true false true false=(true,false,false) ∧
    menuSafety true true false true=(true,false,false) := by
  simp [produce4,menuSafety]
  omega

abbrev resource36 (age income proceeds : Nat) (countable : Bool) :=
  if 60≤age ∧ countable=false then income else income+proceeds
abbrev july4A (old percent : Nat) := old*(100+percent)

--@ 19589 19600 | 适用居家服务的倒按揭款满六十且未转可计资源才排；在七月按联邦涨率更新的线上，机械全计漏过恰跨线区间 | 假设其余资源一般纳入及本项目属所列公共援助，年龄门只测排除，非负整数百分比且按百分之一货币精算不取整
theorem proceedsAtJuly (age income proceeds old rate : Nat) (countable : Bool) :
    (100 * resource36 age income proceeds countable ≤ july4A old rate ∧
      july4A old rate < 100*(income+proceeds) ↔
      60≤age ∧ countable=false ∧ 100*income≤july4A old rate ∧
      july4A old rate<100*(income+proceeds)) := by
  cases countable <;> by_cases h : 60≤age <;> simp [resource36,h] <;> omega


/- Additional checks for scope and remedial effects. -/
abbrev survivingCheck (validClause thisApplicationInvalid independentWarrant : Bool) :=
  (validClause && !thisApplicationInvalid, independentWarrant)
abbrev relativeDays (calendar business : Nat) (expressBusiness : Bool) :=
  if expressBusiness then business else calendar

--@ 5662 5653 5657 35600 | 若仅个别申请中的披露要求失效，独立未撤令审查门不被删除；也不能反推其他人的披露要求有效 | 纯条件假设，失效认定外给，不暗示法院宣告18.05无效。只核.01至.14范围内分离效力
theorem applicationSeverance (warrant otherValid : Bool) :
    survivingCheck true true warrant=(false,warrant) ∧
    survivingCheck otherValid false warrant=(otherValid,warrant) ∧
    presumptive false true true true=true ∧
    ¬initialQuestion true false 4 4 := by
  simp [survivingCheck,presumptive,initialQuestion,protectedAt]

--@ 15037 15039 15042 | 区划听证后申联邦与计划否决书请都用十日。未指定工作日时若错用营业日，恰在营业日未逾十而日历日已逾时误放 | 两次收件各自计，取相同天数结构做对照，非一案连用。后者明确日历日，无延期
theorem calendarAppeal (calendar working : Nat) :
    (federalAppeal true true (relativeDays calendar working true) ∧
      ¬federalAppeal true true (relativeDays calendar working false) ↔
      working≤10 ∧ 10<calendar) ∧
    (federalAppeal true true (relativeDays calendar working false) ↔
      disapprovalHearing 21 calendar true) := by
  simp [federalAppeal,relativeDays,disapprovalHearing]

abbrev reviewResearch (agency subcontract grantee policySatisfied : Bool) :=
  (agency ∨ subcontract ∨ grantee) → policySatisfied
abbrev equalityPlan (agency maintained followed : Bool) :=
  agency → maintained ∧ followed

--@ 15132 15133 | 参加研究的保护项目客户政策扩及承包和受转拨方，5.24自身直列维持并遵循平权计划义务的主体仅为保护服务机构 | 限主体对照且相关政策适用，非另一义务免除，不推其他法下分包商不需平权计划
theorem researchObligors (agency sub grantee : Bool) :
    (¬reviewResearch agency sub grantee false ∧ equalityPlan agency false false ↔
      agency=false ∧ (sub ∨ grantee)) ∧
    ¬equalityPlan true true false := by
  cases agency <;> cases sub <;> cases grantee <;> decide

abbrev agencyRule (sectionNo : Nat) := 15≤sectionNo ∧ sectionNo≤24
abbrev agencyConflict (independent purportedLimit : Bool) := independent && purportedLimit
abbrev alternateReport (facility reasonable : Bool) :=
  (facility && reasonable, !facility && reasonable)

--@ 19585 19586 15116 | 实施第十五至二十四条的制规职责不削弱其他机关法定职权；特定护理机构报告走公共卫生线，假定制规削去该管辖则撞保留条款 | 规则范围只测第25条命令，不否定其他授权，ruleMade指假定已作削权规则，先确认第111章机构类别及报告条件，无其他并行义务假设
theorem alternativeAgency (sectionNo : Nat) (ruleMade : Bool) :
    (agencyRule sectionNo ↔ 15≤sectionNo ∧ sectionNo<25) ∧
    (agencyConflict (alternateReport true true).1 ruleMade=true ↔ ruleMade) ∧
    agencyConflict (alternateReport false true).1 ruleMade=false ∧
    alternateReport true true=(true,false) ∧ alternateReport false true=(false,true) := by
  simp [agencyRule,alternateReport,agencyConflict]
  omega

abbrev shield38 (trained designated official goodFaith : Bool) :=
  trained && designated && official && goodFaith
abbrev shield15 (mandated goodFaith caused : Bool) :=
  (mandated || goodFaith) && !caused

--@ 19591 19574 | 同一未施虐、兼属§15(a)列名人员的受训指定老年信息顾问，单论善意位，正式履职免责与强制报告免责必要文字差恰在未具善意 | 假定报告属正式职责、其他要件及合理依据均独立满足，排被认可能施虐者。未断言事实可实现、机制冲突或无免责即担责
theorem dualRoleImmunity (goodFaith : Bool) :
    (shield15 true goodFaith false≠shield38 true true true goodFaith ↔ goodFaith=false) ∧
    shield38 false true true true=false ∧ shield38 true false true true=false ∧
    shield15 false true true=false := by
  cases goodFaith <;> decide

end MA.Welfare57
#print axioms MA.Welfare57.transition
#print axioms MA.Welfare57.domicileRemand
#print axioms MA.Welfare57.emergencyEnd
#print axioms MA.Welfare57.classAndChoice
#print axioms MA.Welfare57.priorityChallenge
#print axioms MA.Welfare57.noticeWindows
#print axioms MA.Welfare57.ispDeadlines
#print axioms MA.Welfare57.modificationWindow
#print axioms MA.Welfare57.presumedReceipt
#print axioms MA.Welfare57.hearingSchedule
#print axioms MA.Welfare57.federalNotIndividual
#print axioms MA.Welfare57.selfExit
#print axioms MA.Welfare57.pairedPurchases
#print axioms MA.Welfare57.independentRoles
#print axioms MA.Welfare57.incidentalContact
#print axioms MA.Welfare57.repeatOverlap
#print axioms MA.Welfare57.convictionAge
#print axioms MA.Welfare57.reportScope
#print axioms MA.Welfare57.auditAndSeverability
#print axioms MA.Welfare57.annualCategory
#print axioms MA.Welfare57.noTableEffect
#print axioms MA.Welfare57.spouseExclusion
#print axioms MA.Welfare57.liquidResources
#print axioms MA.Welfare57.surveyReviewAndLetters
#print axioms MA.Welfare57.quorumThenVote
#print axioms MA.Welfare57.objectionDespiteGuardian
#print axioms MA.Welfare57.researchComplaint
#print axioms MA.Welfare57.reportingProgram
#print axioms MA.Welfare57.parallelReports
#print axioms MA.Welfare57.risksWithoutInjury
#print axioms MA.Welfare57.communicationSupport
#print axioms MA.Welfare57.safetyAndReferral
#print axioms MA.Welfare57.deferredClock
#print axioms MA.Welfare57.crtEndpoints
#print axioms MA.Welfare57.protectiveRecord
#print axioms MA.Welfare57.confidentiality
#print axioms MA.Welfare57.officesAndDirection
#print axioms MA.Welfare57.publicMerit
#print axioms MA.Welfare57.concurrentAccess
#print axioms MA.Welfare57.withinGroup
#print axioms MA.Welfare57.transportBranches
#print axioms MA.Welfare57.facilities
#print axioms MA.Welfare57.separateCharge
#print axioms MA.Welfare57.committeeSeats
#print axioms MA.Welfare57.pooledFunds
#print axioms MA.Welfare57.handover
#print axioms MA.Welfare57.imageAndPublicity
#print axioms MA.Welfare57.consentAge
#print axioms MA.Welfare57.channelsAndVisits
#print axioms MA.Welfare57.laborChoice
#print axioms MA.Welfare57.misconductAndReport
#print axioms MA.Welfare57.timeoutNotPermission
#print axioms MA.Welfare57.equipmentPurpose
#print axioms MA.Welfare57.licenseAuthority
#print axioms MA.Welfare57.narrowerReading
#print axioms MA.Welfare57.opportunityNotRequest
#print axioms MA.Welfare57.differentExemptions
#print axioms MA.Welfare57.householdPlacement
#print axioms MA.Welfare57.dayVersusRespite
#print axioms MA.Welfare57.mealsAndQuality
#print axioms MA.Welfare57.separateSafetyTests
#print axioms MA.Welfare57.orderOfSurvey
#print axioms MA.Welfare57.renewalCycle
#print axioms MA.Welfare57.unannouncedInspection
#print axioms MA.Welfare57.differentRemedies
#print axioms MA.Welfare57.currentApplication
#print axioms MA.Welfare57.eventNotices
#print axioms MA.Welfare57.emergencyOrder
#print axioms MA.Welfare57.noDelegation
#print axioms MA.Welfare57.sterilizationProcess
#print axioms MA.Welfare57.bypassReasons
#print axioms MA.Welfare57.specialMaintenance
#print axioms MA.Welfare57.riskNotPastContact
#print axioms MA.Welfare57.decisionScope
#print axioms MA.Welfare57.continuation
#print axioms MA.Welfare57.differentConsent
#print axioms MA.Welfare57.careAfterDeath
#print axioms MA.Welfare57.investigationClock
#print axioms MA.Welfare57.volunteers
#print axioms MA.Welfare57.unmetNeeds
#print axioms MA.Welfare57.proposalNotList
#print axioms MA.Welfare57.reviewPanel
#print axioms MA.Welfare57.researchData
#print axioms MA.Welfare57.voluntarySurrender
#print axioms MA.Welfare57.bothClocks
#print axioms MA.Welfare57.postDisqualification
#print axioms MA.Welfare57.coverageOfVolunteers
#print axioms MA.Welfare57.fosterHouse
#print axioms MA.Welfare57.supervisionAlternative
#print axioms MA.Welfare57.cleanRecord
#print axioms MA.Welfare57.warrantOverride
#print axioms MA.Welfare57.reportNotDisclosure
#print axioms MA.Welfare57.currentYear
#print axioms MA.Welfare57.funeralDiscontinuity
#print axioms MA.Welfare57.medicalWithoutCash
#print axioms MA.Welfare57.administrativeDuties
#print axioms MA.Welfare57.capitalSources
#print axioms MA.Welfare57.workshopStandards
#print axioms MA.Welfare57.benefitTickets
#print axioms MA.Welfare57.finesDiffer
#print axioms MA.Welfare57.radiusNotDiameter
#print axioms MA.Welfare57.registeredNotPublic
#print axioms MA.Welfare57.dataMatch
#print axioms MA.Welfare57.accessibleFormats
#print axioms MA.Welfare57.vendingSite
#print axioms MA.Welfare57.priorityLimits
#print axioms MA.Welfare57.preferenceNotLicense
#print axioms MA.Welfare57.warningThreshold
#print axioms MA.Welfare57.scoreNotQualification
#print axioms MA.Welfare57.distinctForms
#print axioms MA.Welfare57.inventory
#print axioms MA.Welfare57.federalFacilities
#print axioms MA.Welfare57.absenceAndCure
#print axioms MA.Welfare57.existingService
#print axioms MA.Welfare57.fairTimetable
#print axioms MA.Welfare57.distinctChallenges
#print axioms MA.Welfare57.collegeDeadlines
#print axioms MA.Welfare57.grantNeutral
#print axioms MA.Welfare57.deviceException
#print axioms MA.Welfare57.protectedDecision
#print axioms MA.Welfare57.agencyScope
#print axioms MA.Welfare57.twoReviewStages
#print axioms MA.Welfare57.oralTiming
#print axioms MA.Welfare57.pendingLevel
#print axioms MA.Welfare57.silenceNotConsent
#print axioms MA.Welfare57.frailReview
#print axioms MA.Welfare57.serviceTimeline
#print axioms MA.Welfare57.areaNotPlan
#print axioms MA.Welfare57.bothReceipts
#print axioms MA.Welfare57.providerJurisdiction
#print axioms MA.Welfare57.graphicTimeline
#print axioms MA.Welfare57.scheduledWindow
#print axioms MA.Welfare57.proceduralAccess
#print axioms MA.Welfare57.hearingFile
#print axioms MA.Welfare57.withdrawalAndDefault
#print axioms MA.Welfare57.taintedConsent
#print axioms MA.Welfare57.reporterRoles
#print axioms MA.Welfare57.separateIntakes
#print axioms MA.Welfare57.designationEnd
#print axioms MA.Welfare57.responsePairs
#print axioms MA.Welfare57.refusalStages
#print axioms MA.Welfare57.assentNotes
#print axioms MA.Welfare57.leastRestrictive
#print axioms MA.Welfare57.billingClock
#print axioms MA.Welfare57.witnessPrivacy
#print axioms MA.Welfare57.stagedAmendment
#print axioms MA.Welfare57.keepAnonymous
#print axioms MA.Welfare57.twoLists
#print axioms MA.Welfare57.waiverContrast
#print axioms MA.Welfare57.missingQuality
#print axioms MA.Welfare57.workersAndForms
#print axioms MA.Welfare57.addressChannel
#print axioms MA.Welfare57.workerCycle
#print axioms MA.Welfare57.spouseMeal
#print axioms MA.Welfare57.policyBreakpoint
#print axioms MA.Welfare57.juiceCap
#print axioms MA.Welfare57.proceedsAtJuly
#print axioms MA.Welfare57.applicationSeverance
#print axioms MA.Welfare57.calendarAppeal
#print axioms MA.Welfare57.researchObligors
#print axioms MA.Welfare57.alternativeAgency
#print axioms MA.Welfare57.dualRoleImmunity
