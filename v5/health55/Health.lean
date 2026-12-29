import Std
namespace MA.Health55.Health
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section111C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111C/Section9B
-- https://www.mass.gov/regulations/105-CMR-12700-licensing-of-mammography-facilities
-- https://www.mass.gov/regulations/105-CMR-14000-licensure-of-clinics
-- https://www.mass.gov/regulations/105-CMR-14100-licensure-of-hospice-programs
-- https://www.mass.gov/regulations/105-CMR-14300-standards-governing-cardiac-rehabilitation-treatment
-- https://www.mass.gov/regulations/105-CMR-14500-licensing-of-out-of-hospital-dialysis-units-in-massachusetts
-- https://www.mass.gov/regulations/105-CMR-15800-licensure-of-adult-day-health-programs
-- https://www.mass.gov/regulations/105-CMR-17000-emergency-medical-services-system
-- https://www.mass.gov/regulations/105-CMR-17100-massachusetts-first-responder-training
-- https://www.mass.gov/regulations/105-CMR-17200-reporting-of-unprotected-exposures-to-infectious-diseases-dangerous-to-the-public-health
-- https://www.mass.gov/regulations/105-CMR-17300-mobile-integrated-health-care-and-community-ems-programs

-- 只考虑 §201 中无其他身份的市警。最后两参数分别表示取得 EFR 资格与以该身份工作。
def in171 (internalOnly primary noContact certified serving : Bool) : Bool :=
  !(internalOnly && primary && noContact) && !(certified && serving)
--@ 31502 3307 3308 | 市警虽已获 EFR 证，若实际未以该身份工作且常规职责须对公众接听电话，不能仅据证书或办公室工作排除171适用 | 固定电话联系构成对公众接触，全部内勤及无救护期待才纳入文职类别
theorem publicCalls (desk primary : Bool) :
    in171 desk primary false true false = true ∧
    in171 desk primary false true true = false ∧ in171 true true true false false = false := by
  decide +revert

-- 第0年受训，逐整周年在当年固定年末检查，done y 表示该年完成认可复训。
def meets (done : Nat → Prop) (through cycle : Nat) : Prop :=
  ∀ k, 1 ≤ k → k ≤ through → k % cycle = 0 → done k
--@ 31502 3310 | 固定周年模型中年度复训蕴含双年复训，双年检查误放年度漏训当且仅当所有偶数年完成且至少一个奇数年漏训 | 初训相同且每年末一次检查，不等同于滚动24月窗口或两年内禁止复训
theorem frequencyGap (done : Nat → Prop) (n : Nat) :
    (meets done n 1 → meets done n 2) ∧
    ((meets done n 2 ∧ ¬meets done n 1) ↔
      (meets done n 2 ∧ ∃ j, 1 ≤ j ∧ j ≤ n ∧ j % 2 = 1 ∧ ¬ done j)) := by
  constructor
  · exact fun h k p q _ => h k p q (by omega)
  constructor
  · rintro ⟨even,miss⟩
    refine ⟨even, ?_⟩
    apply Classical.byContradiction
    intro noMiss
    apply miss
    intro j p q _
    by_cases e : j % 2 = 0
    · exact even j p q e
    · exact Classical.byContradiction (fun absent => noMiss ⟨j,p,q,by omega,absent⟩)
  · rintro ⟨even,j,p,q,_,absent⟩
    exact ⟨even,fun h => absent (h j p q (by omega))⟩

def cpr (current formatOK written : Bool) : Bool := current && formatOK && written
--@ 31502 3310 3312 | 有效双年证书不能代替认知考试或首个周年复训，第二年取得合规复训证据仍可漏第一年 | 固定国家认可课程、科学标准与有效授课形式，考试不限纸笔，证书更新与复训义务分列
theorem certificateGap :
    cpr true true false = false ∧ cpr true true true = true ∧
    meets (fun k => k = 2) 2 2 ∧ ¬ meets (fun k => k = 2) 2 1 := by
  refine ⟨rfl,rfl,?_,?_⟩
  · intro k p q h
    omega
  · intro h
    have bad := h 1 (by decide) (by decide) (by decide)
    omega

def aidFiles (base priorEquivalent detail successDoc currentCPR : Bool) : Bool :=
  ((base && detail) || ((base || priorEquivalent) && successDoc)) && currentCPR
def cardAlt (standard guard guardCard emt : Bool) : Bool := standard || (guard && guardCard) || emt
--@ 3311 3314 3315 3316 | 获预核等效课但非A课程者即使持现行EMT证作卡片替代，主所第六年只存提纲等详档和CPR证仍欠结课凭证 | B途径固定非救生员，七年保留期从完课算，本项仅用171.220卡片不引用夹入的171.223
theorem filesVersusCard (elapsed : Nat) (six : elapsed = 6) :
    elapsed < 7 ∧ cardAlt false false true true = true ∧
    aidFiles false true true false true = false ∧ aidFiles false true false true true = true := by
  subst elapsed
  decide

def medicalControl (meds hospital consortium director bothContents programDirector minimum : Bool) :=
  (hospital || consortium) && (!meds || ((hospital || director) && bothContents && programDirector && minimum))
--@ 3313 3318 3319 | 对选用核准药品的机构，单有医院联盟普通医疗监督协议和项目主任批准仍会欠专门协议，另签主管医师协议可补 | 固定一般协议已全面合规、协议均指明医师，专门协议完整与培训获批基础逐一给定，联盟不另以医院身份签
theorem separateAgreement (director training : Bool) :
    medicalControl true false true director true training true = (director && training) ∧
    medicalControl false false true director true training true = true := by
  decide +revert

def councilSize (size : Nat) := 10 ≤ size ∧ size ≤ 35
def regionalSeats (regions : Nat) := 4 + 2 * regions + 27
--@ 3177 3179 31902 31917 | 一地一会的五区常态模型，五会成员席位和界于50与175，另有全州顾问会法定41席 | 十类地区代表条件另验，按每区两职加四常设与明列27委任席，不据此推断自然人数、出席或替任
theorem regionalCount (a b c d e : Nat) (ha : councilSize a) (hb : councilSize b)
    (hc : councilSize c) (hd : councilSize d) (he : councilSize e) :
    50 ≤ a+b+c+d+e ∧ a+b+c+d+e ≤ 175 ∧ regionalSeats 5 = 41 := by
  unfold councilSize at *
  exact ⟨by omega,by omega,rfl⟩

def reapply (nowConforms competitor : Bool) := nowConforms && !competitor
--@ 3177 3178 3183 3184 | 同区两合格者优劣明确时较优者先获唯一指定；其后未履纠正计划虽可触发撤销，撤销前仍阻另一已合格者重申 | 固定咨询评估完毕，三年期内初次拒绝者按现存指定检验，不推定撤销必然或重申必获准
theorem incumbent (winnerStillHolds correctionFailed : Bool) (breach : correctionFailed = true) :
    (correctionFailed && winnerStillHolds) = winnerStillHolds ∧
    reapply true winnerStillHolds = !winnerStillHolds := by
  subst correctionFailed
  cases winnerStillHolds <;> decide

def regionalDirector (emergencyPhysician boardCertified preferred : Bool) : Bool × Bool :=
  (emergencyPhysician && boardCertified, emergencyPhysician && boardCertified && preferred)
def planning (entryState entryRegion criticalAccess : Bool) := entryState && entryRegion && criticalAccess
--@ 31901 3180 | 地区医疗主任仅具急诊医师资格不足，满足急诊专科认证但无EMS亚专科仍过该强制门槛 | 只取地区职位，EMS亚专科为优先项，不处理其他资格或选任裁量
theorem preferenceOnly :
    regionalDirector true false true = (false,false) ∧ regionalDirector true true false = (true,false) := by decide
--@ 3175 3180 31909 31917 | 州计划纳全数获批入口计划仍不能替代地区危重及空中救护方案；州计划两年更新时按三年固定周期会迟一年 | 同步起点，入口和分诊等已另核，地区创伤中心不足时另须邻区通道
theorem regionalCycle (localEnough neighbor : Bool) :
    planning true true false = false ∧ min 3 2 + 1 = 3 ∧
    (localEnough || neighbor) = false ↔ localEnough = false ∧ neighbor = false := by
  decide +revert

def contractOK (otherCouncil sameTerm sameArea substantial submitted : Bool) :=
  submitted && !(otherCouncil && sameTerm && (sameArea || substantial))
--@ 31918 3181 3182 31914 | 一区通讯中心运行用款可由同额基础和选择增拨组成，增拨差精确决定金额差；同期实质包含该区阻却另会合同 | 固定必要合理适当、符合规章合同及申报、均按年，增拨非权利，通讯中心属于CMED
theorem extraFunding (baseline first second : Nat) :
    (baseline + first > baseline + second ↔ first > second) ∧
    contractOK true true false true true = false ∧ contractOK true false false true true = true := by
  exact ⟨by omega,rfl,rfl⟩

def dataOrder (otherwiseReported : Bool) := !otherwiseReported
def registryAccess (acute licensed requested toState toCenter : Bool) :=
  acute && licensed && requested && (toState || toCenter)
--@ 31900 | 医院已向州信息中心报送同一创伤资料，免重复强制填报且仍可依申请取得去识别库 | 限本州持牌急症医院，提交创伤数据已满足，不涉及可识别病历或其他法源
theorem noDuplicate (dph : Bool) :
    dataOrder true = false ∧ registryAccess true true true dph true = true := by decide +revert

def guardianMustRide (requested lifeThreat risk : Bool) := requested && !(lifeThreat || risk)
def reportTimely (determination noted : Bool) (days : Nat) := determination = true → noted = true ∧ days ≤ 30
--@ 31906 | 转送病童时若把两个独立免除准许陪同义务的例外误接成合取，错误要求准许陪同恰在仅一项决定；报告第31日迟交 | 固定监护人请求，负责人判断而非客观推测，报告期限以决定为起点，不把例外当成禁止随行
theorem guardianXor (danger risk : Bool) :
    ((guardianMustRide true danger risk ≠ !(danger && risk)) ↔ danger ≠ risk) ∧
    reportTimely true true 30 ∧ ¬reportTimely true true 31 := by
  unfold reportTimely
  decide +revert

def transportDog (owned official duty inhibitsCare inhibitsTransport : Bool) :=
  owned && official && duty && !(inhibitsCare || inhibitsTransport)
def transportShield (covered onDuty goodFaith : Bool) := covered && onDuty && goodFaith
--@ 31897 31923 31911 | 官方警犬执勤受伤，即使不影响救人运输，只影响救人医疗也禁止运犬；无两障碍时应运且善意履职人员有该项免责 | 无豁免、目的地适格，免责例限无障碍及§21认可EMT；只分析运输，非高级生命支持授权
theorem humanPriority (care travel : Bool) :
    (transportDog true true true care travel = true ↔ care = false ∧ travel = false) ∧
    transportDog true true true true false = false ∧
    (transportDog true true true care travel = true →
      transportShield true true true = true ∧ transportShield true true false = false) := by
  decide +revert

def remoteProtection (remote goodAdvice qualified before : Bool) := remote && goodAdvice && qualified && before
--@ 31910 31911 | 合格人员院前接受院方善意远程医嘱，若执行者欠善意，提供者保护与执行者两项保护可分离 | 医师注册、受许可机构、紧急履职和指示依赖固定，否定仅限各项善意分支
theorem asymmetricShield (qualified : Bool) :
    (remoteProtection true true qualified true && !transportShield qualified true false) = qualified ∧
    remoteProtection true true qualified false = false := by decide +revert

def waiverGate (quality access interest danger : Bool) := (quality || access) && interest && !danger
--@ 31912 | 只改善可及性仍可满足豁免必要门槛，风险为真时即使双改善也不通过 | 只限本章规章与指南，改进、公共利益及安全均为主管认定，不及法条本身
theorem qualityOrAccess (interest danger : Bool) :
    waiverGate false true interest danger = (interest && !danger) ∧
    waiverGate true true interest true = false := by decide +revert

def regularCrew (allConditions : Bool) (emt paramedic : Nat) : Prop :=
  2 ≤ emt ∧ paramedic ≤ emt ∧ (if allConditions then 1 else 2) ≤ paramedic
--@ 31915 3207 | 在参数仅含认证EMT的医护车组中，把法条“仅一”误读成上限恰会拒掉所有合规且至少两名高级救护员的配置 | 限I、II、V类运送Paramedic级ALS患者，规章六项、个案无另需双人均归入放宽输入；只比较人数
theorem ceilingError (ok : Bool) (e p : Nat) :
    (regularCrew ok e p ∧ ¬ p = 1) ↔ 2 ≤ p ∧ p ≤ e := by
  unfold regularCrew
  cases ok <;> simp <;> omega

def six (screen criteria dispatch training experience review : Bool) :=
  screen && criteria && dispatch && training && experience && review
--@ 3207 31915 | 一名高级加一名基础人员满足五项却欠随时加派第二高级人员程序即失败，补齐可过；双高级则两情形均满足数字 | 固定其余五项含合规筛查与审核，未另触发按个案必须双高级，不表示低配人员能替代所需技能
theorem dispatchMissing (dispatch : Bool) :
    (regularCrew (six true true dispatch true true true) 2 1 ↔ dispatch = true) ∧
    regularCrew (six true true dispatch true true true) 2 2 := by
  unfold regularCrew
  decide +revert

def military (proved equivalent : Bool) := proved && equivalent
def serviceDecision (waiver equivalent : Bool) := (waiver, equivalent, !equivalent)
--@ 31916 31924 | 申请人举证且主管按标准认定军训实质等效即应出核验书并免重复同训，无须先获另项裁量豁免 | 固定美军医疗人员申请EMT；是否通过其他课程、考核、认证均另计；不指定国家注册标准为唯一标准
theorem noRepeat (waived equivalent : Bool) :
    (military true equivalent = true → serviceDecision waived equivalent = (waived,true,false)) ∧
    serviceDecision false true = (false,true,false) ∧ military true false = false := by decide +revert

-- 收到与提交为不同起点，日数均已按相应起点折算。day 0 表示当日。
def counselPlan (written requested immediate : Bool) (day : Nat) :=
  written = true ∧ requested = true ∧ day ≤ (if immediate then 0 else 10)
def reconsideredDenied (notSuspended sufficient silent : Bool) (filed elapsed : Nat) :=
  notSuspended = true ∧ sufficient = true ∧ filed ≤ 7 ∧ silent = true ∧ 7 ≤ elapsed
--@ 31904 3261 3262 | 同在第8日交件，普通书面整改计划仍在期，整改命令复核已迟；第7日提复核再满7日不行动视为驳回 | 正常十日计划不适用于现场命立即提交，复核排除即刻暂停，计划无答复并非同意
theorem correctionClocks :
    counselPlan true true false 8 ∧ ¬counselPlan true true true 8 ∧
    ¬reconsideredDenied true true true 8 8 ∧ reconsideredDenied true true true 7 7 ∧
    ¬reconsideredDenied false true true 7 7 := by
  unfold counselPlan reconsideredDenied
  decide

def complaintPath (publicInterest possible found : Bool) : Bool × Bool × Bool :=
  (publicInterest && possible, publicInterest && possible && found, !possible)
--@ 31903 3260 3270 | 已知投诉人，行为可能违法即调查；查证属实进入适当执法选择而非必下整改命令，不构成违法而免查须说明理由 | 固定公共利益要求、被许可者且仅检验170违规，第三位为免查附理由，此处未列调查后告知行动
theorem complaintStages (proof : Bool) :
    complaintPath true true proof = (true,proof,false) ∧
    complaintPath true false false = (false,false,true) := by decide +revert

def lateAssessment (priorOrder cause : Bool) (deadline lastDay : Nat) :=
  if priorOrder && cause then 500 * (lastDay - deadline) else 0
--@ 31904 3263 3268 | 延长整改截止日在单一缺陷模型中只减不增每日500美元行政评估上限；先行命令缺失则无此项 | 最终决定已给通知与听证或放弃，至lastDay仍连续存在，取上限而非自动征收，其他程序可并行
theorem extensionBound (original extended lastDay : Nat) (h : original ≤ extended) :
    lateAssessment true true extended lastDay ≤ lateAssessment true true original lastDay ∧
    lateAssessment false true original lastDay = 0 := by
  simp [lateAssessment]
  omega

def offenseDays (written : Bool) (served lastDay : Nat) := if written then lastDay-served else 0
--@ 31908 3269 3263 | 单项持续违法通知后第11至13日各独立成罪对应追加罚金合计区间300至3000，同一缺陷整改期限延至第12日则评估上限500 | 书面通知第10日，三日均按独立违法定罪，各日100至1000，不计最初项，不假设刑罚与行政款必然叠加
theorem finesSeparate (a b c : Nat) (ha : 100 ≤ a ∧ a ≤ 1000)
    (hb : 100 ≤ b ∧ b ≤ 1000) (hc : 100 ≤ c ∧ c ≤ 1000) :
    offenseDays true 10 13 = 3 ∧ offenseDays false 10 13 = 0 ∧
    300 ≤ a+b+c ∧ a+b+c ≤ 3000 ∧ lateAssessment true true 12 13 = 500 := by
  exact ⟨rfl,rfl,by omega,by omega,rfl⟩

def statutoryRequest (denied written : Bool) := denied && written
def regulatoryDenial (denied written dispute evidence : Bool) (day : Nat) :=
  denied && written && dispute && evidence && decide (day ≤ 14)
--@ 31913 3264 | 固定及时书面申请，逐字听证触发差恰为无实质争议或缺书面支持；无争议例进入另列司法审查路径 | 仅比较初次拒绝时的文字，不预判听证形式、穷尽、位阶或可诉性；不把无权与证据条件欠缺混同
theorem denialTension (dispute evidence : Bool) (day : Nat) (timely : day ≤ 14) :
    (statutoryRequest true true ≠ regulatoryDenial true true dispute evidence day) ↔
    dispute = false ∨ evidence = false := by
  cases dispute <;> cases evidence <;> simp [statutoryRequest,regulatoryDenial,timely]

def noPriorHearing (danger : Bool) := danger
def followHearing (written : Bool) (days : Nat) := written && decide (days ≤ 14)
def vehicleSurvives (wasValid suspension revocation nonrenewal : Bool) :=
  wasValid && !(suspension || revocation || nonrenewal)
--@ 31905 3200 3265 3266 | 危险即停无需先听，但停牌及拟撤销均有14日书面请求门槛；实际停牌同时阻断车检证效力 | 固定主管已认危险并已暂停，通知齐全；拟撤销未决本身不当作已撤销，返回证件期限另算
theorem suspendNow (day : Nat) :
    noPriorHearing true = true ∧ (followHearing true day = true ↔ day ≤ 14) ∧
    vehicleSurvives true true false false = false ∧ vehicleSurvives true false false false = true := by
  simp [noPriorHearing,followHearing,vehicleSurvives]

def ineligibility (adverse unable persuasive : Bool) := adverse && unable && !persuasive
def refusalFactor (deliberate protectedMotive emergency : Bool) := deliberate && (protectedMotive || emergency)
--@ 3187 3198 3267 | 因残疾故意拒非急诊或故意拒普通急诊任一进入适格评估；仅在因此无法认定且申请人未能说服时据此形成拒绝依据，一项成立足以支持初步决定 | 固定上述为唯一不利因素、主管确据此拒绝且听证主持确认；不机械推出歧视责任或终局驳回
theorem refusalAndBurden (disability emergency unable convinced : Bool) :
    (ineligibility (refusalFactor true disability emergency) unable convinced || false) =
    ((disability || emergency) && unable && !convinced) ∧
    ineligibility (refusalFactor true true false) false false = false := by decide +revert

def discretionaryPlanPath (onTime written acceptable : Bool) := onTime && written && acceptable
def inspectionAuthority (filed issued : Bool) := filed || issued
--@ 31916 3188 3199 3261 | 已申请尚未取证即可受检；既有机构查有缺陷按时但未交可接受书面计划，不得仅循该补正路径领证且可能触发续牌制裁 | 主管已书面要求补正，正常非即期路径；只讨论计划与检查事由，非推定必撤
theorem inspectionAndPlan (d : Nat) (h : d ≤ 10) :
    inspectionAuthority true false = true ∧
    discretionaryPlanPath (decide (d ≤ 10)) true false = false ∧
    discretionaryPlanPath (decide (d ≤ 10)) true true = true := by
  simp [inspectionAuthority,discretionaryPlanPath,h]

def coverageGate (publicService registered : Bool) (one many property : Nat) :=
  publicService = true ∨ (registered = true ∧ 100000 ≤ one ∧ 500000 ≤ many ∧ 25000 ≤ property)
--@ 31919 3210 | 私营本州I类车多人事故与财损达线仍须单人10万美元，公营例外只在核发先决项 | 每车、本州营业直接关联；不把公营核发例外扩展为否定B、C款持保和报备
theorem injuryFloor (one : Nat) :
    (coverageGate false true one 500000 25000 ↔ 100000 ≤ one) ∧
    coverageGate true false one 0 0 := by simp [coverageGate]

def interim (renewal good adequate : Bool) (prior foreseeable term : Nat) :=
  renewal = true ∧ good = true ∧ adequate = true ∧ prior < 2 ∧ foreseeable ≤ 6 ∧ term = 6
--@ 31919 3190 | 已有两次连续临时许可，再缩为一月也不过，同服务只有一次且六个月可转正可过期限门槛 | 限同服务有缺陷的续照，检查所见等其余前提固定，按规章D款六个月届满，计划获批，不推定必发
theorem provisionalCap (months : Nat) :
    ¬interim true true true 2 1 months ∧ interim true true true 1 6 6 ∧ ¬interim true true true 1 7 6 := by
  simp [interim]

def heldOver (complete : Bool) (lead : Nat) := complete && decide (90 ≤ lead)
def vehicleRenewal (service vehicle inspectionUnavailable pending debt : Bool) :=
  (service && vehicle && inspectionUnavailable && pending, !debt)
--@ 3189 31919 31920 3239 | 同时提前90天完整续牌、续车检且主管未能验车，欠评估款阻新发但不把待决期旧许可和旧证自动作废 | 无转让暂停等；只取两申请均妥提且未裁，未把通常30日写为绝对失效日
theorem pendingDebt (lead : Nat) :
    (vehicleRenewal (heldOver true lead) (heldOver true lead) true true true =
      (true,false) ↔ 90 ≤ lead) ∧ heldOver true 89 = false := by
  simp [heldOver,vehicleRenewal]

def modify (requested priorApproval interest substantial need : Bool) :=
  requested && priorApproval && interest && (!substantial || need)
def transfer (writtenPrior recordsDelivered : Bool) := writtenPrior && recordsDelivered
--@ 31921 3191 3192 | 事先书面批准且档案已交的转让本身不改变级别；重大变更仍需独立事前批准与紧急医疗需要 | 固定受让人适格及其他资格，档案交割是程序检查，欠批准导致转让无效，非把迟交档案直接作无效
theorem noAutomaticUpgrade (approval need : Bool) :
    transfer true true = true ∧ transfer false true = false ∧
    modify true approval true true need = (approval && need) ∧
    modify true approval true false need = approval := by decide +revert

def writtenChange (scheduled prompt plan recipients : Bool) (advance : Nat) :=
  ((scheduled && decide (90 ≤ advance)) || prompt) && plan && recipients
--@ 3193 3191 | 区域级别变更早知却仅提前89日通知且非及时即告则不足，获许可修改也不补通知，临时中断只看知悉即告 | 固定书面三方及防中断计划，按B2文本两个时点择一；不涵盖另需许可情形
theorem noticeDistinct (prompt : Bool) :
    modify true true true true true = true ∧
    writtenChange true prompt true true 89 = prompt ∧
    writtenChange false prompt true true 90 = prompt ∧ writtenChange true false true true 90 = true := by
  decide +revert

def zoneAuthority (primary agreement conform : Bool) := primary || (agreement && conform)
def eventPlan (priorAll standards : Bool) := priorAll && standards
--@ 31898 3194 3195 3223 | 既有获批区方案下一次跨区活动预先书面通知所有涉及辖区且有通用标准，仍不能替代非主救护方的区协议 | 无日常场地合同，方案编制时未知，地方负确保签署义务；通称引用不代替协议及法定指定
theorem eventNotAgreement (signed : Bool) :
    eventPlan true true = true ∧ eventPlan false true = false ∧
    zoneAuthority false signed true = signed ∧ zoneAuthority false true false = false := by decide +revert

def baseAndSites (headquarters copies meetsLevel : Bool) := headquarters && copies && meetsLevel
def inventory (storage hub replacement writtenAll : Bool) := storage || hub || replacement || writtenAll
--@ 3196 3203 3233 3234 | 供给中枢可免车库就地备货但不免分址公示许可副本及逐址洁净储位 | 固定双址，第二址须适合相应级别，中枢备齐法定用品；不判断每件物品的数量
theorem twoLocations (copy clean : Bool) :
    inventory false true false false = true ∧
    baseAndSites true copy clean = (copy && clean) ∧
    inventory false false false false = false := by decide +revert

def regularOut (ad contract pickups backup : Bool) := (ad || contract || pickups) && !backup
--@ 3197 3185 | 在州内有签约但无招揽或经常接客亦触发外州常规执照门槛，仅备用服务走单独例外 | 外州本地合规；B款常规经营，不把单次外州接入州内直接当常规经营，D款监督另核
theorem regularException (backup : Bool) :
    regularOut false true false backup = !backup ∧ regularOut false false false false = false := by
  decide +revert

def critical (als affiliation recognized : Bool) := als && affiliation && recognized
def hospitalLink (current director entry : Bool) := current && director && entry
--@ 3185 3189 3205 | ALS许可与医院协议不能替代重症级别认可；唯一认可失效立即丧失该级别，即使一般牌照拟期未满 | 只查critical care准入和延续，无等效替代，协议含主管医师及入口计划等，未判断可否降级
theorem accreditationLoss (status : Bool) :
    critical true (hospitalLink true true true) status = status ∧
    critical true (hospitalLink true false true) true = false := by decide +revert

def otherAmbulance (sameOrHigher primary coordinated affiliated : Bool) :=
  sameOrHigher && (primary || coordinated) && affiliated
--@ 3204 3205 3208 | ALS先遣可在执照层级内做基础服务，但仅基础运输方不能因本次基础任务满足ALS协议；同级非主方须经主方协调并有医院关联 | 固定运输方和完整书面协议、现行医疗指挥，未主张ALS可超自身层级
theorem ambulanceLink (coordinated : Bool) :
    otherAmbulance false true true true = false ∧
    otherAmbulance true false coordinated true = coordinated ∧
    otherAmbulance true true false false = false := by decide +revert

def registrationRoute (filed registered : Bool) := (filed || registered, registered)
--@ 3206 3198 | 已完整申请管制物登记足作申牌材料，但未登记即持有仍有独立拒牌事由 | 仅规范登记条件，两类物品均持有且适用，无推定自动拒牌
theorem filedVersusPossession :
    registrationRoute true false = (true,false) ∧ registrationRoute false true = (true,true) := by decide

def certRequest (filed forms : Bool) (paid : Nat) (units : Nat) :=
  filed = true ∧ forms = true ∧ paid = 200*units
--@ 3186 3238 | 同数量救护车各办一证时，BLS两年基础费加车费与ALS一年之差恒200美元，补车须另随表缴费 | 对比一次提交，不折算年成本；非EFR装备费，不涉及退款
theorem fixedCharge (number : Nat) :
    400 + 200*number + 200 = 600 + 200*number ∧
    certRequest true true (200*number) number ∧ ¬certRequest true true (200*number) (number+1) := by
  unfold certRequest
  simp
  omega

def displayedAd (licensed crew vehicle accurate inService : Bool) :=
  licensed && crew && vehicle && accurate && inService
--@ 31922 3213 | 服务、人员与车辆证件齐全仍不能广告误导内容或尚未投入服务的项目 | 固定所宣传级别与许可一致，未作商业言论合宪判断
theorem advertising (accurate running : Bool) :
    displayedAd true true true accurate running = (accurate && running) ∧
    displayedAd true true false true true = false := by decide +revert

def extraDriver (beyond cpr policy improves : Bool) := beyond && cpr && policy && improves
def interfacility (outside extraCapable : Bool) := !outside || extraCapable
--@ 31922 3209 3225 | 随车增员有CPR、书面政策及主管认定可驾驶，不自动满足跨院超出EMT能力的额外专业陪护 | 固定I类已足最低车组，驾驶仅查特定门槛，专业陪护限转出机构指定并具相应能力
theorem driverNotClinician (exceeds : Bool) :
    extraDriver true true true true = true ∧ extraDriver false true true true = false ∧
    interfacility exceeds false = !exceeds ∧ interfacility exceeds true = true := by decide +revert

def credential (personal onboard verified : Bool) := (personal || onboard) && verified
def temporaryFile (course card licence : Bool) := course && card && licence
--@ 3201 3202 | 在车内备齐证件仍需机构查验；临时EMT豁免即使已完课并附CPR卡仍需驾照副本 | 携带义务指普通服务在岗人员，申请义务指被许可机构的临时豁免卷，两阶段不等同
theorem credentialsApart (verified : Bool) :
    credential false true verified = verified ∧ temporaryFile true true false = false ∧
    temporaryFile true true true = true := by decide +revert

def experimental (written express : Bool) := written && express
def hardship (effort undue equivalent installed : Bool) := effort && undue && equivalent && installed
--@ 3201 3235 31912 | 有困难和等效设计仍未实施，普通临时门槛失败；创新项目仅书面无明确批准亦不足，两路径均不得跳过公共安全 | 不将特殊项目限成普通困难路径；法规豁免另受§22认定，本项不判断机关裁量结果
theorem distinctWaivers (dangerNow : Bool) :
    hardship true true true false = false ∧ experimental true false = false ∧
    (experimental true true && waiverGate true false true dangerNow) = !dangerNow := by decide +revert

def communication (uni known regularHours publicListing fullDay : Bool) (capacity : Nat) :=
  if uni then known && regularHours else publicListing && fullDay && decide (2 ≤ capacity)
def statusReachable (cmed connectedHospital : Bool) := cmed || connectedHospital
--@ 3211 3212 | 仅服务书面特定人群的I类机构一线电话可过特别通话条件，但仍须能经CMED或联网医院接入状态系统 | 固定专门人群可需服务全时段均有人接听，普通公开号码和全天双线仅比较非例外I类
theorem dedicatedLine (c h : Bool) :
    communication true true true false false 1 = true ∧
    communication false true true true true 1 = false ∧
    (statusReachable c h = false ↔ c = false ∧ h = false) := by decide +revert

def communicationsBLS (dispatch relay hospitalHas direct : Bool) :=
  dispatch && relay && (!hospitalHas || direct)
--@ 3229 3230 | 基础I类已能与调度双向通话且中继仍不足替代同设备常去医院的直接无线联系 | 固定适当目的地及其他通信标准，不及ALS便携要求
theorem relayOnly (hospitalHas : Bool) :
    communicationsBLS true true hospitalHas false = !hospitalHas ∧
    communicationsBLS false true true true = false := by decide +revert

def policyConsistency (written conveyed followed : Bool) := written && conveyed && followed
def civilGates (emergency available refusal forbidden : Bool) :=
  (!(emergency && available && refusal), !forbidden)
--@ 3214 3215 3216 3223 3187 | 拒派规则与反歧视规则可各自单独被触犯，即使机构写明反歧视并发给员工也不等于执行 | 营运区内车辆可用；禁止性区别由适用联邦州法预判。前例无正当理由普通急诊拒派，后例为非急诊因残疾故意拒约
theorem twoGrounds :
    civilGates true true true false = (false,true) ∧ civilGates false true true true = (true,false) ∧
    policyConsistency true true false = false ∧
    refusalFactor true true false = true ∧ refusalFactor true false true = true := by decide

def chairRule (ambulanceNeeded cot stated : Bool) := ambulanceNeeded && cot && stated
def restrained (immediate serious compliant : Bool) := (immediate || serious) && compliant
def documented (used allFields : Bool) := !used || allFields
--@ 3227 3228 | 轮椅病人有医疗必要并转担架仍须写明病伤原因，严重但非即时伤害威胁可进约束门槛且每次须另详记 | 固定急救规程满足，威胁针对自己或他人；不以残障本身推定约束条件
theorem documentationIndependent (reason restraintFile : Bool) :
    chairRule true true reason = reason ∧ restrained false true true = true ∧
    restrained false false true = false ∧ documented true restraintFile = restraintFile := by decide +revert

def deceasedTransit (special health safety : Bool) := special && (health || safety)
--@ 3226 | 遗体运输例外同时需要特殊情形和公共健康或安全利益，单有普通便利不够 | 不评其他法律或死亡认定
theorem deceasedCondition (special : Bool) :
    deceasedTransit special true false = special ∧ deceasedTransit special false false = false ∧
    deceasedTransit false true true = false := by decide +revert

def entryRoute (regionApproved independent performed : Bool) := regionApproved && !independent && performed
--@ 3180 3224 | 遵循地区入口方案完成本次送达并不能补救机构另立独立入口方案 | 固定地区编制、主管批准和实施，限该独立制定禁令
theorem regionalRoute (independent : Bool) :
    entryRoute true independent true = !independent ∧ entryRoute false false true = false := by decide +revert

def obligation (declined proof available : Bool) :=
  (!declined && !proof && available, declined)
--@ 3218 3219 | 两项均无现行证明时，仅拒其中一项的免费安排义务与豁免签字义务恰呈反向，暂时不可得也不自动触发签字 | 只对规章覆盖同一人员、两个指导时间已到、无其他限制；第一项流感、第二项新冠；风险告知均另保留
theorem separateDeclinations (flu covid : Bool) :
    (obligation flu false true ≠ obligation covid false true ↔ flu ≠ covid) ∧
    obligation false false false = (false,false) ∧ obligation true false true = (false,true) := by
  decide +revert

def retained (own bought : Nat) := min own bought ≥ 7
--@ 3220 3192 | 许可转让前交付受检档案，收购方自有档已留满七年不能弥补被收购档只留六年 | 两类年数各按适用保管起点计，不主张转让重置时钟或七年后当然可销毁
theorem acquiredFiles (own bought : Nat) (h : 7 ≤ own) :
    (retained own bought ↔ 7 ≤ bought) ∧ ¬retained own 6 := by
  unfold retained
  omega

def emergencyReport (injury death prompt : Bool) (writtenDay : Nat) :=
  writtenDay ≤ 7 ∧ ((injury || death) = true → prompt = true)
def circulate (lead : Nat) := 60 ≤ lead
--@ 3222 3221 | 持牌机构车辆火灾无伤亡第七日书报过A款，若致伤则仍欠即时电邮或电话；数据报送规范修正另需至少60日传阅 | 固定A款列明事故，只验A不排除B等重叠特别报告；60日针对主管机关采纳前
theorem unrelatedClocks (lead : Nat) :
    emergencyReport false false false 7 ∧ ¬emergencyReport true false false 7 ∧
    (circulate lead ↔ 59 < lead) := by
  unfold circulate emergencyReport
  simp
  omega

def catastrophic (major scarce plan : Bool) := major && scarce && plan
def assetInOrder (service cert sticker reg : Bool) := service && cert && sticker && reg
--@ 3236 3237 3242 3243 31908 | 普通临时替车即使登记与安全贴均有仍欠车检证；大灾缺车并循全州计划才有规章例外，州法一般禁令文字另列 | 普通持牌机构、车况合格；不推论规章例外当然消除§19刑事风险
theorem catastropheText (short : Bool) :
    assetInOrder true false true true = false ∧ assetInOrder true true false true = false ∧
    catastrophic true short true = short ∧ catastrophic false true true = false := by decide +revert

def withdrawBasis (blocked poorStaff poorEquipment : Bool) := blocked || poorStaff || poorEquipment
--@ 3236 3241 3250 | 即使出车器械齐备并符合级别，拒绝无预告检查或合格人手不足分别构成车检证不利处置事由 | 限救护车设备与人力，主管可裁量，未处理听证
theorem sufficientEquipment (blocked staffing : Bool) :
    (withdrawBasis blocked (!staffing) false = false ↔ blocked = false ∧ staffing = true) := by
  decide +revert

def classVBackup (classOne first agreement restALS : Bool) :=
  !classOne && !first && agreement && restALS
def twoBackups (first second : Nat) := first ≠ second
--@ 3231 3248 3249 | 第五类作为ALS后备运人须I类及首备均确实不能出动且有预定协议；首备与次备不得同车 | 固定V类本身及合作许可齐全、两备车身份用编号区分，不限制仅赴现场带人送物
theorem backupQueue (first second : Nat) (available : Bool) :
    (twoBackups first second ↔ ¬ first = second) ∧
    classVBackup false available true true = !available ∧ classVBackup false false false true = false := by
  cases available <;> exact ⟨Iff.rfl,rfl,rfl⟩

def classIIEmergency (unavailable backup : Bool) := unavailable && backup
def bidSpec (municipal : Bool) (bid produced : Nat) := if municipal then bid else produced
--@ 3244 3245 3246 | 两种地面车都能做已约非急运输，II类应急另须I类不可用并作备车；市营I类适用接标时规格 | 数字为时间标签；限非ALS、无豁免、车辆均已依类别认证，未把II类非市营也写成按生产日
theorem designAndDeployment (bid produced : Nat) (earlier : bid < produced) :
    bidSpec true bid produced < bidSpec false bid produced ∧
    classIIEmergency false true = false ∧ classIIEmergency true true = true := by
  exact ⟨earlier,rfl,rfl⟩

def cabin (inches : Nat) (secured free : Bool) := 30 ≤ inches ∧ secured = true ∧ free = true
--@ 3244 3247 3249 | IV类航空救护属ALS可用类别，机舱躯干部中线净空29英寸或无法自由接触即欠相应规格 | 固定其余航空标准、担架平放及快拆要求；只查认证前必要条件，非直接派车许可
theorem airClearance (h : Nat) :
    (cabin h true true ↔ 30 ≤ h) ∧ ¬cabin 29 true true ∧ ¬cabin 30 true false := by
  simp [cabin]

def markings (inside rear sides : Bool) := inside && rear && sides
def signals (needed emergencyTrip scene enRoute : Bool) := needed && (emergencyTrip || scene || enRoute)
--@ 3251 3252 | I类车外两侧车尾标名不补舱内看不到检验证，配齐警示设备也不能在非必要紧急途中使用 | 固定许可名称醒目，紧急途中指前往现场，警灯及声响仅查本款
theorem visibleToWhom (needed : Bool) :
    markings false true true = false ∧ signals needed false false true = needed ∧
    signals true false false false = false := by decide +revert

def garage (gapRisk uniqueNeed : Bool) := gapRisk || uniqueNeed
--@ 3232 3234 | 供应集中仅排除就地备货，不排除车辆待命间隔影响性能或人员独需车库设施时的入库要求 | 当前运营且区方案所需车辆；库应安全、温控、全封闭并属服务方自有或运营
theorem hubsDoNotReplaceGarage (need : Bool) :
    inventory false true false false = true ∧ garage false need = need ∧ garage true false = true := by
  decide +revert

def completeZone (bothApproved bothReviewed nursingIncluded : Bool) :=
  bothApproved && bothReviewed && nursingIncluded
--@ 3253 3254 3255 | 跨两个地区两个辖区时漏一方审查或漏列区内护理院均不能靠地区汇编覆盖补正 | 固定辖区均同意、各自参与和其他清单齐全，地区汇编应涵盖所有辖区
theorem crossRegion (secondReview nursing : Bool) :
    completeZone true secondReview nursing = (secondReview && nursing) ∧
    completeZone false true true = false := by decide +revert

def recommendDenial (revised remains : Bool) := revised && remains
def denyPlanBasis (missing inaccurate : Bool) := missing || inaccurate
--@ 3256 3257 | 退修后仍欠最低要素则地区应建议拒绝、主管可拒；各自六个月从各自提交起算 | 例中主管另有不准确信息事由，设转交在第六月且无重新计时，不能将两段误作单一六月
theorem reviewPeriods (regional department : Nat) (hr : regional ≤ 6) (hd : department ≤ 6) :
    recommendDenial false true = false ∧ recommendDenial true true = true ∧
    denyPlanBasis false true = true ∧ regional + department ≤ 12 ∧
    (regional + department = 12 ↔ regional = 6 ∧ department = 6) := by
  exact ⟨rfl,rfl,rfl,by omega,by omega⟩

def selection (change upgrade incapable downgrade nonconform : Bool) :=
  change || (upgrade && incapable) || downgrade || nonconform
def planAtRisk (trigger selected : Bool) := trigger && !selected
--@ 31898 3258 3259 | 单提升级且现方能供时漏选并非该事由；提出降级即触发，漏选可撤，撤后临时方案待新方案获批 | 固定无另行事由、现有批准方案，未假定主管必撤或必设临时提供者
theorem missedSelection (capable : Bool) :
    planAtRisk (selection false true (!capable) false false) false = !capable ∧
    planAtRisk (selection false false false true false) false = true ∧
    planAtRisk (selection false false false false true) true = false := by decide +revert

def permittedLevel (personal service required : Nat) := required ≤ personal ∧ required ≤ service
--@ 3271 3273 3274 3275 | 排除两种特殊例外时，基础、进阶及Paramedic的嵌套职能实际可行上限等于个人资格与服务牌照较低者 | 固定已受训且遵守协议，编号1基础、2进阶、3最高，仅取法定职能链，不推断具体医疗决定
theorem skillIntersection (personal service required : Nat) :
    (permittedLevel personal service required ↔ required ≤ min personal service) ∧
    permittedLevel 3 1 1 ∧ ¬permittedLevel 3 1 2 := by
  unfold permittedLevel
  omega

def trainee (direct evaluated completed policies : Bool) := direct && evaluated && completed && policies
def title (certified : Bool) := certified
--@ 3276 3278 3209 | 受训者现场监督评价、先修及政策齐备的接触许可与使用EMT称谓分开；增员资格也不产生称谓资格 | 获批在读、监督者获授权，未把受训者等同持证独立执业者
theorem contactNotTitle (pre : Bool) :
    trainee true true pre true = pre ∧ trainee false true true true = false ∧
    extraDriver true true true true = true ∧ title false = false := by decide +revert

def efrProofNeeded (currentEMT : Bool) := !currentEMT
def efrPractice (currentEMT separateCertificate : Bool) := !efrProofNeeded currentEMT || separateCertificate
def efrRenewal (current withinTerm documents barred : Bool) := current && withinTerm && documents && !barred
--@ 3272 3279 3281 | 先遣人员三年期继续教育和机构资料即使齐全，有阻却处分仍不落入应续分支；先遣机构已有EMT另证豁免 | 只取按时续证，不涉及临时豁免、EMT兼任者不另证不等于免培训
theorem differentTerms (barred qualifiedEMT : Bool) :
    efrRenewal true true true barred = !barred ∧ efrRenewal true false true false = false ∧
    efrPractice qualifiedEMT false = qualifiedEMT ∧ efrPractice false true = true := by decide +revert

def interstate (otherAuth nremt goodHistory docs : Bool) := nremt && docs && (!otherAuth || goodHistory)
def ageTest (age : Nat) (functionalRisk patientRisk : Bool) :=
  decide (18 ≤ age) && !(functionalRisk || patientRisk)
--@ 3277 3279 3280 | 同级外州已授权者另交良好状态与纪律史材料，仅受训未授权者无该额外项，两者均须年龄及功能安全筛查 | 本州初次EMT申请的部分门槛；仅判断合理预期能力受损或危及患者，非以残障标签直接拒绝，拒绝事由非当然拒绝
theorem credentialTransfer (age : Nat) :
    interstate true true false true = false ∧ interstate false true false true = true ∧
    (ageTest age false false = true ↔ 18 ≤ age) ∧ ageTest age false true = false := by
  simp [interstate,ageTest]

def cognitiveAndPractical (writtenForLevel skills nremt : Bool) := writtenForLevel && skills && nremt
--@ 3279 3286 3287 | 仅过本级知识考核不替代实操与国家认证，实操主持和执行限各自获准考官 | 实操取170.910(A)(4)实文，170.942所称(A)(5)与本文编号不合，不假设另有第五项
theorem twoExams (authorizedChief authorizedExaminer : Bool) :
    cognitiveAndPractical true (authorizedChief && authorizedExaminer) true =
      (authorizedChief && authorizedExaminer) ∧ cognitiveAndPractical true false true = false := by
  decide +revert

def lateEMT (withinTwo beforeExpiryCE : Bool) := withinTwo && beforeExpiryCE
def hardshipWindow (elapsed : Nat) (ce hardshipDocs : Bool) := decide (elapsed ≤ 30) && !ce && hardshipDocs
def restore (withinTwo ineligible : Bool) := !withinTwo && ineligible
--@ 3281 3283 | 过期刚满两年且此前完成继续教育仍在迟续路径，过两年且不合续证才进复证例，缺继续教育的困难申请第30与31日分流 | 排除被拒复证、日期对齐与其他特殊路径；所有申请中均不得凭过期证执业
theorem lapseBoundary (withinTwo : Bool) :
    (lateEMT withinTwo true && restore withinTwo true) = false ∧
    lateEMT true true = true ∧ restore false true = true ∧
    hardshipWindow 30 false true = true ∧ hardshipWindow 31 false true = false := by decide +revert

def militaryExtension (active spouse accompanied annualOnly : Bool) :=
  (active || (spouse && accompanied)) && !annualOnly
def alternateRecords (granted hardshipGranted : Bool) := granted || hardshipGranted
--@ 3282 3281 | 随军配偶仅遇例行年度预备役训练不具延长资格，有申请资格仍不等于已获延长可改用替代提交 | 固定美军现役或近期离役路径，按已批准延长或困难豁免，非NREMT考期决定
theorem annualTraining (accompanied : Bool) :
    militaryExtension false true accompanied false = accompanied ∧
    militaryExtension false true accompanied true = false ∧ alternateRecords false false = false := by
  decide +revert

def trafficDuty (minor excluded : Bool) (dollars : Nat) := !(minor && !excluded && decide (dollars < 1000))
def onFile (due service department : Bool) (day : Nat) := !due || (service && department && decide (day ≤ 5))
--@ 3284 3285 | 本属轻微交通事项在999与1000美元跨过例外，鲁莽驾驶即使低额也需五日双报；漏报可作EMT处分依据 | 固定已构成条款所列定罪，非据罚额推定性质，单项测试排除其他事由
theorem trafficCliff (amount day : Nat) :
    (onFile (trafficDuty true false amount) true false day = true ↔ amount < 1000) ∧
    (onFile (trafficDuty true true 999) true true day = true ↔ day ≤ 5) ∧
    trafficDuty true false 1000 = true := by
  simp [onFile,trafficDuty]

def chiefYears (priorApproval experienceTen : Nat) :=
  (priorApproval < 20230106 ∧ 2 ≤ experienceTen) ∨ 5 ≤ experienceTen
def teachYears (priorApproval experienceTen : Nat) (transition : Bool) :=
  (priorApproval < 20230106 ∧ transition = true) ∨ 3 ≤ experienceTen
--@ 3287 3288 3289 3301 3302 3303 | 首席考官旧批两年经验与教员五年过渡不能互换；同为两年经验，过渡届满后前者可满足经验，后者不足可构成不予续批依据 | 固定2023年1月5日批、近十年同级两年且无更早经验，过渡期是否经过外给，其他申请材料与考评均足
theorem transitionDifference :
    chiefYears 20230105 2 ∧ ¬chiefYears 20230106 2 ∧ teachYears 20230105 2 true ∧
    ¬teachYears 20230105 2 false ∧ teachYears 20230106 3 false := by
  unfold chiefYears teachYears
  decide

def programRoute (initial accredited authorized : Bool) := accredited || (!initial && authorized)
def repeatOffering (approvedNow blanket sameYear : Bool) := approvedNow || (blanket && sameYear)
--@ 3290 3297 | 非认证提供方即使有同课年度统批也只覆盖本复证年度内的继续教育，不能借此办初训 | 固定无本次单批，往次单批不延续，初训另有课程要求未计
theorem blanketLimited (sameYear : Bool) :
    programRoute true false (repeatOffering false true sameYear) = false ∧
    programRoute false false (repeatOffering false true sameYear) = sameYear ∧
    repeatOffering false false true = false := by decide +revert

def letterRoute (national activeLetter : Bool) := national || activeLetter
def continuedAccreditation (validEquivalent fullReview : Bool) := validEquivalent || fullReview
--@ 3290 3291 3296 | 初始Paramedic项目有有效审查函尚可走启动路径；机构依等效认可延续则其基础丧失后须改通过完整审查，已获国家认可的维持另计 | 不把审查函当成永久认证，不将已取得CAAHEP后未维持与未曾取得混淆；处置为可能
theorem nationalVsState (full : Bool) :
    letterRoute false true = true ∧ letterRoute false false = false ∧
    continuedAccreditation false full = full := by decide +revert

def trainingProvisional (approvedPlan sufficient : Bool) (prior months : Nat) :=
  approvedPlan = true ∧ sufficient = true ∧ prior < 2 ∧ months ≤ 12
--@ 3292 3190 | 培训机构初次申请仍可进入临时认可，十个月可达标与同样十个月的服务临时续照分流；两者均无第三次连续临时 | 固定善意、足额培训或服务、书面计划和其余必要行政认定；期限统一按整月，无权利推定
theorem twoProvisionalSystems (eta : Nat) :
    ((trainingProvisional true true 0 eta ∧ ¬interim true true true 0 eta 6) ↔ 6 < eta ∧ eta ≤ 12) ∧
    ¬trainingProvisional true true 2 10 ∧ ¬interim false true true 0 4 6 := by
  unfold trainingProvisional interim
  simp [and_comm]

def fullReviewGround (infrastructure fee suitable canKeepRecords : Bool) :=
  !(infrastructure && fee && suitable && canKeepRecords)
--@ 3291 3293 3294 3295 | 正规完整评审中已缴1500美元仍可能因歧视性拒训造成适格性疑问且未说服，或因不能保持满七年档案而不通过 | 限完整评审、非等效路径；故意拒训后主管确无法认定才转移说服负担；不含其他拒绝依据
theorem suitabilityAndRecords (proved : Bool) (years : Nat) :
    (fullReviewGround true true proved (decide (7 ≤ years)) = true ↔ proved = false ∨ years < 7) := by
  cases proved <;> simp [fullReviewGround]

def subsequentGround (competent qa standards : Bool) := !(competent && qa && standards)
def includeHistory (priorApproval : Bool) := priorApproval
--@ 3298 3299 3300 | 后续申请须审过去合作与办班行为，但良好往绩不能消除本次教师不适任或无质量监督造成的拒绝依据 | 非认证方，过去获批且本次合科目规范；主管处置裁量，不因往次获批豁免重新审查
theorem pastNotEnough (qa : Bool) :
    includeHistory true = true ∧ subsequentGround false qa true = true ∧
    subsequentGround true qa true = !qa := by decide +revert

-- 下列只检验通知、保密和行政流程。诊断与传染风险均由法定主体预先给定。
def noticeHours (oral written : Nat) := oral ≤ 48 ∧ written ≤ 72
def routing (officerOnly forwarded named : Bool) := officerOnly && forwarded && !named
--@ 31345 3217 3321 3323 | 合资格在岗EMT已列运输表的通知模型：限时分别约束口头与书面，经指定专员转告也不得暴露病人身份 | 仅172.003(A)已满足触发的分支，双方收到均在各自上限；不把专员收悉等同实际转告
theorem officerNotEnough (oral written : Nat) (sent named : Bool) :
    (noticeHours oral written ∧ routing true sent named = true ↔
     oral ≤ 48 ∧ written ≤ 72 ∧ sent = true ∧ named = false) ∧ ¬noticeHours 49 49 := by
  simp [noticeHours,routing,and_assoc]

def procedure (efforts delayed officerLog patientLog : Bool) :=
  efforts && !delayed && officerLog && patientLog
--@ 3324 3325 3326 | 向患者先告知诊断的合理努力与不得为先告通知事项而拖延给专员均可满足；只记录专员通知仍不足 | 固定身份已知、诊断告知与已向专员通知的告知是两件事，不设患者优先同意权
theorem noticeSequence (attempt wait : Bool) :
    procedure true false true true = true ∧ procedure attempt wait true false = false ∧
    procedure true wait true true = !wait := by decide +revert

def durationAuthority (months : Nat) (revised : Bool) := months ≤ 12 ∨ revised = true
--@ 3327 | 新列项目临时宣布只能覆盖至十二个月，再延一个月须修订规则 | 固定已作有效宣布及必要性，修订输入表示修订已生效并覆盖该项
theorem declarationCeiling (months : Nat) :
    (durationAuthority (months+1) false ↔ months < 12) ∧ durationAuthority 13 true := by
  simp [durationAuthority]
  omega

def communityNotice (days : Nat) (denied : Bool) := decide (30 ≤ days) && !denied
def activities (localApproval directorApproval : Bool) := localApproval && directorApproval
--@ 3328 3333 3334 | 合规通知提前30日且无明示书面拒绝可构成社区EMS证书，活动仍欠地方公卫机关或医院医师一方批准即不足 | 固定指南内低风险高价值及社区需要、无特别许可，只限Community EMS
theorem notificationCertificate (days : Nat) (rejected : Bool) :
    (communityNotice days rejected = true ↔ 30 ≤ days ∧ rejected = false) ∧
    (communityNotice 30 false && activities true false) = false := by
  simp [communityNotice,activities]

def heldMIH (complete paid : Bool) (advance : Nat) := complete && paid && decide (120 ≤ advance)
--@ 3330 3334 3328 | 默认二年期社区项目的初始通知窗口不能代替续期120日；提前119日不获待决自动延续 | 固定主管依提交时日认定、完整含费用；逾期实际失效仍按主管指示，特准继续另论
theorem renewalNotStartup (days : Nat) :
    ((communityNotice days false = true ∧ heldMIH true true days = false) ↔
      30 ≤ days ∧ days < 120) := by simp [heldMIH,communityNotice]

def behavioralApplication (focus esp allPrimary protocols : Bool) :=
  (!focus || esp) && allPrimary && protocols
def diversion (approved paramedic consultation suitable : Bool) :=
  approved && paramedic && consultation && suitable
--@ 3331 3332 3337 31909 | 以MassHealth行为健康受益人为主的急诊分流方案须说明ESP合作并纳入全部适用主救护机构；已获批也须个案在线磋商 | 固定其余普通申请条件、临床规则和进阶训练，911分流非当然；现场发现紧急情况仍启动急救
theorem twoStageDiversion (coordinated consulted : Bool) :
    behavioralApplication true coordinated true true = coordinated ∧
    behavioralApplication false false false true = false ∧
    diversion true true consulted true = consulted := by decide +revert

def planAcceptedGate (daysBusiness : Nat) (steps dates : Bool) :=
  decide (daysBusiness ≤ 10) && steps && dates
def groundAfterOrder (complies submitted : Bool) := !complies || !submitted
--@ 3338 3339 3335 | 投诉经查成立并实际下令后，十工作日内仅交措施无日期仍欠计划；交合格计划也不消灭违反命令的独立事由 | 主管已发有合理期限之命令，期限后仍违反与未交可接受计划是独立路径；不直接推定撤证
theorem orderAndPlan (days : Nat) :
    planAcceptedGate days true false = false ∧
    groundAfterOrder false (planAcceptedGate 10 true true) = true ∧
    (planAcceptedGate days true true = true ↔ days ≤ 10) := by simp [groundAfterOrder,planAcceptedGate]

def merits (resubmit request : Nat) := resubmit ≤ 30 ∧ request ≤ 14
def suspension (imminent lifted final : Bool) := imminent && !lifted && !final
--@ 3336 3340 | 一般申请重交30日、再拒后听证申请14日分别起算，紧急停证虽及时申请听证仍不能据此营业 | 主管已作危急认定及停证、无撤销停证或终局决定；停证听证按B款直接14日，C款转引另保留
theorem noAutomaticStay :
    merits 30 14 ∧ ¬merits 29 15 ∧ followHearing true 14 = true ∧
    suspension true false false = true ∧ suspension true true false = false := by
  unfold merits
  decide

def relief (written difficulty qualityHarm safetyHarm installed : Bool) :=
  written && difficulty && !(qualityHarm || safetyHarm) && installed
--@ 3341 | 即使证明负担过重且实施可接受补偿，质量和安全任一受损即不满足项目豁免条件 | 仅本项目规章，补偿措施须实际实施并获认可，满足条件仍属裁量
theorem noHarm (q s : Bool) :
    (relief true true q s true = true ↔ q = false ∧ s = false) ∧
    relief true true false false false = false := by decide +revert

-- 门诊许可与患者权利
def satellite (offsite mobile outreach : Bool) := offsite && !(mobile || outreach)
def satelliteCompliance (covered independent separateBylaws : Bool) :=
  covered && independent && !separateBylaws
--@ 2450 2451 2457 2517 | 异址普通分诊所即使没有独立执照也需覆盖并独立达标，但不得自有章程；流动单元或精神外展不因异址就成分诊所 | 母体属于§52诊所，独立达标排除本身不得另设的治理结构
theorem locations (mobile outreach : Bool) :
    (satellite true mobile outreach = true ↔ mobile = false ∧ outreach = false) ∧
    satelliteCompliance true true false = true ∧ satelliteCompliance true true true = false ∧
    satelliteCompliance true false false = false := by decide +revert

def project (writtenApproval conditions : Bool) := writtenApproval && conditions
def clinicRelief (proof undue spirit dangerCare capacityLoss : Bool) :=
  proof && undue && spirit && !(dangerCare || capacityLoss)
--@ 2452 2453 | 创新项目需预先书准，即使困难豁免材料与实质遵循齐备亦不能替代；影响足量照护能力还会排除豁免 | 仅规章、固定无其他豁免途径，满足必要门槛不推定必准
theorem approvalSeparate (capacity : Bool) :
    clinicRelief true true true false capacity = !capacity ∧ project false true = false ∧
    clinicRelief true true false false false = false := by decide +revert

def ownerReport (general : Bool) (basisPoints : Nat) := general || decide (500 ≤ basisPoints)
def updateClock (changes : Bool) (days : Nat) := !changes || decide (days ≤ 30)
--@ 2458 2463 | 有限合伙新增权益从4.99%至5%跨过列名门槛，一般合伙人不受此限，已要求报备的资料变更30个日历日内更新 | 以基点计、无其他控制身份，变更起点固定，不混同所有权移转的营业日
theorem ownerCliff (bp : Nat) :
    (ownerReport true bp ≠ ownerReport false bp ↔ bp < 500) ∧
    updateClock (ownerReport false 499) 31 = true ∧ updateClock (ownerReport false 500) 31 = false := by
  simp [ownerReport,updateClock]

def nameChange (writtenLead : Nat) (approved : Bool) := decide (30 ≤ writtenLead) && approved
def premisesRight (owner : Bool) (leaseMonths : Nat) := owner || decide (12 ≤ leaseMonths)
--@ 2459 2461 | 担任承租人的诊所一年租期刚过场地门槛，提前三十天书面更名通知仍不能代替批准 | 租期按整月，名称本身合格，不把场址迁移作更名
theorem leaseAndName (approved : Bool) :
    premisesRight false 11 = false ∧ premisesRight false 12 = true ∧ nameChange 30 approved = approved := by
  decide +revert

def ownershipFiling (suitable complete paid : Bool) (businessDays : Nat) :=
  suitable && complete && paid && decide (businessDays ≤ 2)
def interimClinic (filing pending withinThree : Bool) := filing && pending && withinThree
--@ 2460 2461 2462 | 先行收购意向及时且新业主适格时，移转后两营业日内齐件付费才获三月内待决许可效果，第3日或漏费均失败 | 意向至少提前30日，排除酌延认定，未把新申请视作旧许可移转
theorem ownershipBoundary (days : Nat) :
    (interimClinic (ownershipFiling true true true days) true true = true ↔ days ≤ 2) ∧
    interimClinic (ownershipFiling true true false 2) true true = false ∧
    interimClinic (ownershipFiling true true true 2) false true = false := by
  simp [interimClinic,ownershipFiling]

def clinicInvestigation (inspected investigated suitable fresh subjectToNeed need : Bool) :=
  (inspected || investigated) && suitable && (!(fresh && subjectToNeed) || need)
--@ 2464 2465 2468 | 其他调查可替代实地检查，不能替代申请人适格认定和应受需要审查的新增分址的需要认定 | 适格已综合资金、守法等资料，非单因曾破产而不适格；fresh含初领和增设分址
theorem investigationAlternatives (fresh subjectToNeed : Bool) :
    clinicInvestigation false true true fresh subjectToNeed false = !(fresh && subjectToNeed) ∧
    clinicInvestigation true false false false false true = false := by decide +revert

def renewalScope (days : Nat) (location service pending : Bool) :=
  decide (60 ≤ days) && location && service && pending
def licensePublic (statesHost postedHost : Bool) := statesHost && postedHost
--@ 2460 2471 2474 2475 2476 | 提前60日完整续证仅维持旧许可所列流动地点和项目，列入主证但场地未张贴仍违反公示 | 仅两年证期届满后续证待决、无处分、其他公示地点均合规，载明主办地点不能替代张贴
theorem renewalLocation (lead : Nat) :
    (renewalScope lead true true true = true ↔ 60 ≤ lead) ∧
    renewalScope lead false true true = false ∧ renewalScope lead true false true = false ∧
    licensePublic true false = false := by simp [renewalScope,licensePublic]

def inspectionResult (observed cited : Nat) (blocked : Bool) := !blocked && decide (observed = cited)
def clinicPlan (initial resubmission : Nat) := initial ≤ 10 ∧ resubmission ≤ 5
--@ 2466 2469 2470 2479 | 无预告查分址亦可，发现两项只列一项不足；收到缺陷书十日交初案，被拒后改送限五日，拒绝检查另构成事由 | 假定所列项目唯一且为所见项目，第二期自拒绝通知日期，均日历日
theorem citeAll :
    inspectionResult 2 1 false = false ∧ inspectionResult 2 2 true = false ∧
    clinicPlan 10 5 ∧ ¬clinicPlan 9 6 := by unfold clinicPlan; decide

def suspensionReview (danger notice : Bool) (days : Nat) := danger && notice && decide (days ≤ 21)
def agencyReview (exercised : Bool) := (exercised,exercised)
def uphold (unsuitable feeMissing inspectionBlocked : Bool) := unsuitable || feeMissing || inspectionBlocked
--@ 2477 2480 2479 2481 2482 | 紧急部分停证发通知即生效、21日内启动听证；另案普通拒牌听证确认单项缺费即可维持，放弃程序按文本影响两级复核 | 不将紧急听证作为当事人须申请的普通程序；排除检验证特别路径，不推断司法例外
theorem ordinaryVsEmergency :
    suspensionReview true true 21 = true ∧ suspensionReview true true 22 = false ∧
    uphold false true false = true ∧ agencyReview false = (false,false) := by decide

def plannedClosure (days advance : Nat) (impossible : Bool) (business : Nat) :=
  7 < days → if impossible then business ≤ 3 else 30 ≤ advance
def interrupted (temporary known : Bool) := temporary && known
--@ 2483 2484 | 全停七日与八日跨过书准门槛，事前确实不能取准改用三营业日；单项必需服务暂中断不等七天才报 | 固定知悉即报告、连续日，两个案例分别为全停和局部中断
theorem closureThreshold (days : Nat) :
    (plannedClosure days 29 false 1 ↔ days ≤ 7) ∧ plannedClosure 8 0 true 3 ∧
    ¬plannedClosure 8 0 true 4 ∧ interrupted true true = true := by
  simp [plannedClosure,interrupted]

def comfortPatient (terminal permitted consistent : Bool) := (terminal && permitted) || consistent
def delivered (capable patient proxy material : Bool) := material && (if capable then patient else proxy)
--@ 2472 2473 | 不满足六个月终末病情分支仍可因符合实际情况及已知意愿而触发舒缓照护材料，欠能力时仅给本人不够 | 临床判断由负责人员给定，代理人须具医疗决定权，材料满足语言文化及内容规格，非强制接受服务
theorem secondPath (consistent : Bool) :
    comfortPatient false false consistent = consistent ∧
    comfortPatient true false false = false ∧ delivered false true false true = false ∧
    delivered false false true true = true := by decide +revert

def clinicWorker (visits affiliated : Bool) := visits && affiliated
--@ 2485 | 到场且隶属门诊的无偿非直接照护志愿者也进入年度流感规则，拒绝触发豁免声明而非由无偿身份免除 | 仅A款，固定接种可得、无现行证明与其他例外，不比较额外人事要求
theorem volunteerScope (declines : Bool) :
    clinicWorker true true = true ∧ obligation declines false true = (!declines,declines) := by
  decide +revert

def privateRoom (visual acoustic separate partition : Bool) :=
  visual && acoustic && (separate || partition)
def roomSpace (gross fixed : Nat) := 56 + fixed ≤ gross
--@ 2454 2456 2487 2488 | 寄设有限服务门诊可共用候诊区，诊室固定柜体不计入56平方英尺，未设另室仍须隔断与视听隐私 | 适用服务需诊室，固定共用空间足够、固定柜体面积整平方英尺；不引用夹入140.1100
theorem limitedSpace (gross fixed : Nat) :
    (roomSpace gross fixed ↔ 56 ≤ gross - fixed) ∧ ¬roomSpace 60 5 ∧
    privateRoom true true false false = false ∧ privateRoom true false false true = false := by
  unfold roomSpace
  exact ⟨by omega,by decide,rfl,rfl⟩

def separateRoom (mentalOnly small : Bool) (rooms : Nat) := !(mentalOnly || (small && decide (rooms ≤ 2)))
def coveredFacilities (toiletShared examSink lock ventilated : Bool) :=
  toiletShared && examSink && lock && ventilated
--@ 2489 2490 2491 2492 | 寄设小型有限服务诊所两诊室免清污专室，三室不再据此免；共享厕所不免诊室洗手、杂物间锁和无对外通道房通风 | 非纯精神服务，选用共享厕所、具杂物间及无直接对外房间，固定其余需要及标准
theorem sharingLimits (rooms : Nat) :
    (separateRoom false true rooms = true ↔ 2 < rooms) ∧ separateRoom true false 5 = false ∧
    coveredFacilities true false true true = false ∧ coveredFacilities true true true true = true := by
  simp [separateRoom,coveredFacilities]

def accessible (direct shared route continuous : Bool) := (direct || shared) && route && continuous
--@ 2493 | 流动医疗借宿主书面共享可满足服务空间无障碍，但设于他人场所仍须正式通道保畅协议 | 固定外部各级无障碍标准，通道清楚标示；书面协议须含相应内容
theorem accessAgreement (route maintenance : Bool) :
    accessible false true route maintenance = (route && maintenance) ∧
    accessible true false true false = false := by decide +revert

def stocked (sanitary quantity storage inDate linenUsed separate : Bool) :=
  sanitary && quantity && storage && inDate && (!linenUsed || separate)
--@ 2486 2494 2495 2496 | 场所卫生、供应数量与库位充足仍不得保留过期诊疗耗材，使用布品另需洁污分储 | 固定藉此检查诊所管理义务，未设置任何生物实验或医疗技术步骤
theorem storageNotEnough (linen separate : Bool) :
    stocked true true true false linen separate = false ∧
    stocked true true true true linen separate = (!linen || separate) := by decide +revert

def fireDrills (day night : Nat) (accessiblePlan : Bool) :=
  accessiblePlan = true ∧ 2 ≤ day ∧ 2 ≤ night
--@ 2497 2498 | 同一场所两班一年合计四次仅在各两次时过次数，仍需书面计划含残障疏散 | 固定全员、留证和逐址张贴等已核，不把各址次数合并
theorem aggregateMiss (day night : Nat) (total : day+night = 4) :
    (fireDrills day night true ↔ day = 2) ∧ ¬fireDrills day night false := by
  unfold fireDrills
  simp
  omega

def patientRights (headingHundredths : Nat) (posted complete translated firstVisit handed : Bool) :=
  decide (100 ≤ headingHundredths) && posted && complete && (!firstVisit || (translated && handed))
--@ 2501 | 一英寸大写标题和中心张贴不代替初诊交付可理解、按主要语言翻译的权利文件 | 以百分之一英寸计，完整性含§70E所列内容，不枚举语种
theorem rightsNotice (height : Nat) :
    (patientRights height true true true true true = true ↔ 100 ≤ height) ∧
    patientRights 100 true true false true true = false ∧ patientRights 100 true true true true false = false := by
  simp [patientRights]

def referRecords (objects involuntary : Bool) := !objects || involuntary
def sendPrenatal (objects : Bool) := !objects
--@ 2503 | 转介记录的反对例外若忽略非自愿精神科住院反例外，漏发恰为患者反对且非自愿住院；产科第三孕期副本仍受反对限制 | 只判断诊所本条要求，固定有合格转介、仅有关病历部分，不处理更高位保密法或同意制度
theorem nestedReferral (objects involuntary : Bool) :
    ((referRecords objects involuntary && !sendPrenatal objects) = true ↔
      objects = true ∧ involuntary = true) ∧ sendPrenatal true = false := by decide +revert

def splitChart (listed approved indexed : Bool) := (listed || approved) && indexed
def destroyChart (years lead : Nat) (confidential : Bool) :=
  (20 ≤ years ∧ 30 ≤ lead ∧ confidential = true)
--@ 2500 | 精神科病历分存仍须有效互索，满20年保留期仍需提前30日书面通知主管与保密销毁 | 已按适用出院或末治时间届满计，未把可选患者通知列为法定必需，不处理其他保留令
theorem recordGates (years lead : Nat) :
    splitChart true false false = false ∧ splitChart false true true = true ∧
    (¬destroyChart years lead true ↔ years < 20 ∨ lead < 30) := by
  unfold destroyChart
  refine ⟨rfl,rfl,?_⟩
  simp
  omega

def internalReport (days : Nat) := days ≤ 1
def externalReport (occurrence discovery filed : Nat) :=
  occurrence ≤ filed ∧ filed ≤ occurrence + 7 ∧ discovery ≤ filed ∧ filed ≤ discovery + 7
--@ 2504 2505 2506 | 一项兼属院内严重投诉、C类严重事故及ASC重大报告事件，发现比发生晚两天，第九日才同时报会漏发生日起算期限 | 排除即时报告的A、B项；三义务并存，投诉另于收悉一日内报指定负责人，不把发现日当发生日
theorem reportOrigins :
    internalReport 1 ∧ ¬internalReport 2 ∧ externalReport 0 2 7 ∧
    ¬externalReport 0 2 9 ∧ 9 ≤ 2+7 := by
  unfold internalReport externalReport
  decide

def billingBar (onsite preventable systemic commonOwner commonParent : Bool) :=
  if onsite then preventable && systemic else commonOwner || commonParent
--@ 2506 | 非MassHealth术后重大事件最终收费限制：自址须可防且明确系系统失败，他址持牌机构转诊若仅共同母公司也禁止 | 已完成认定和通知，期间先暂停或撤销请求；他址限定130医院或另牌ASC，不把本禁令未触发当作付款必获准
theorem differentBillingRules (avoidable failure owner parent : Bool) :
    (billingBar true avoidable failure owner parent ≠ billingBar false avoidable failure owner parent ↔
      (avoidable && failure) ≠ (owner || parent)) ∧ billingBar false false false false true = true := by
  decide +revert

def recordsRelease (submitted access localReports : Bool) := submitted && access && localReports
--@ 2507 | ASC已向NHSN提交可报数据但未授权主管访问，或漏交主管另需过程数据，各自不足 | 仅行政数据责任，固定已注册，内容依指南判断
theorem twoRecipients (access : Bool) :
    recordsRelease true access true = access ∧ recordsRelease true true false = false := by decide +revert

def singleDirector (admin clinical canBoth surgeryOnly surgeon : Bool) :=
  admin && clinical && canBoth && (!surgeryOnly || surgeon)
--@ 2508 2509 2510 | 管理与专业主任可兼任但纯外科须具外科医师身份，能履行两职也是独立条件 | 固定一般专业资格及到场、缺席代理安排，无自动兼任
theorem combinedPosts (surgeon : Bool) :
    singleDirector true true true true surgeon = surgeon ∧
    singleDirector true true false false true = false := by decide +revert

def expandedRole (physician expanded written professional supervised rnLead : Bool) :=
  (physician || (expanded && written)) && professional && supervised && rnLead
--@ 2511 2512 2513 | 扩展角色护士按书面方案可走医师不在场例外，仍须医疗监督、专业人员在场和护理由注册护士领导 | 固定同时有医疗护理、人员数量资格及登记委员会条件均足
theorem onSiteException (supervision rn : Bool) :
    expandedRole false true true true supervision rn = (supervision && rn) ∧
    expandedRole false true false true true true = false ∧ expandedRole true true true false true true = false := by
  decide +revert

def supportStaff (nutrition social dietitian worker training : Bool) :=
  (!nutrition || dietitian) && (!social || worker) && training
--@ 2514 2515 2516 | 同办营养教育咨询及社会服务须分别至少兼职专业人员，外部继续教育满足在职项目亦不能抵缺员 | 固定服务性质、供职人员均属提供卫生服务人员，课程已核持续循证且对应许可
theorem bothSupport (nutrition social : Bool) :
    supportStaff nutrition social true false true = !social ∧
    supportStaff nutrition social false true true = !nutrition ∧
    supportStaff true true true true false = false := by decide +revert

def dispensing (patient employee employeePolicy prescription : Bool) :=
  (patient || (employee && employeePolicy)) && prescription
def staffedPharmacy (director openNow onDuty : Bool) := director && (!openNow || onDuty)
--@ 2518 2520 | 门诊药房雇员非在治患者仅凭合规处方仍需雇健政策覆盖，且有药师主任不替代开门值班 | 处方须来自有法定权限的本诊所开方者，检查资格与岗位，不提供发药操作
theorem twoPharmacyGates (policy : Bool) :
    dispensing false true policy true = policy ∧ dispensing true false false false = false ∧
    staffedPharmacy true true false = false := by decide +revert

def registerYearly (stock pharmacy direct : Bool) := stock || (!pharmacy && direct)
--@ 2519 2525 | 诊所不设药房但场内存放处方药并直接给患者用药仍须年度登记，另由专业主任或指定人负责记录体系 | direct已含院内存放和直接用药，未断言无本项即免其他法源
theorem registrationWithoutPharmacy :
    registerYearly true false true = true ∧ registerYearly false false true = true ∧
    registerYearly true true false = true := by decide

def governance (annual quarterly policies dispensingManual : Bool) :=
  annual && quarterly && policies && dispensingManual
--@ 2521 2522 2523 | 药事委员会季度开会和年度复审为并行条件，手册尚须覆盖委员会政策及722要求 | 固定组成、纪要与其余要素，非用季度次数代替逐季
theorem pharmacyCalendar (quarterly manual : Bool) :
    governance true quarterly true manual = (quarterly && manual) ∧
    governance false true true true = false := by decide +revert

def safetyFile (current antidote phone : Bool) := current && antidote && phone
--@ 2524 | 当前药学资料不能替代紧急参考信息与地区毒控中心电话，两项缺一不全 | 限门诊药房资料要求，不作治疗指示
theorem emergencyReference (phone : Bool) :
    safetyFile true true phone = phone ∧ safetyFile true false true = false := by decide +revert

def mixedLab (internal outside approval director agreement eligible policies : Bool) :=
  (!internal || (approval && director)) && (!outside || (agreement && eligible && policies))
--@ 2526 2527 | 部分外包不免院内实验室核准和主任资格，外包部分另须合资格独立机构书约及成文政策 | 仅行政资质，主任含CLIA最低要求及主管指南，不涉及操作方法
theorem partialContract (approval externalPolicies : Bool) :
    mixedLab true true approval true true true externalPolicies = (approval && externalPolicies) ∧
    mixedLab false true false false true true true = true := by decide +revert

def diagnostic (dental registered consultant attended technologist room : Bool) :=
  registered && room && (dental || (consultant && (attended || technologist)))
--@ 2528 2529 2530 2531 | 纯牙科诊断放射仅免361和362人员要求，登记及至少一间适用放射室仍需；普通诊所只有顾问且未全程监督须持证技师 | attended指有资格者亲办或全程直接监督，其余设备和法律另验
theorem dentalScope (room tech : Bool) :
    diagnostic true true false false false room = room ∧
    diagnostic false true true false tech true = tech ∧ diagnostic true false true true true true = false := by
  decide +revert

def specialtyLicenses (radiologyRegistered mammography licensed : Bool) :=
  radiologyRegistered && (!mammography || licensed)
--@ 2532 2528 | 提供乳房摄影的诊所不能仅凭放射登记替代127专项许可的取得及维持 | 固定构成127所定义设施
theorem mammographyExtra (held : Bool) :
    specialtyLicenses true true held = held ∧ specialtyLicenses true false false = true := by decide +revert

def specialtyAgreements (transfusion transplant bank formal written : Bool) :=
  (!transfusion || bank) && (!transplant || (formal && written))
--@ 2534 2535 | 两类服务并设时与持牌血库的有效协议不替代医院项目正式归属及现行书面合作；反向亦然 | 只查独立牌照诊所的机构关系，未核操作或其他准入条件
theorem distinctAgreements (formal agreement : Bool) :
    specialtyAgreements true true true formal agreement = (formal && agreement) ∧
    specialtyAgreements true true false true true = false := by decide +revert

def dentalMinimum (diagnose prevent restore relieve dentist refers recalls : Bool) :=
  diagnose && prevent && restore && relieve && dentist && refers && recalls
--@ 2536 2537 2538 2539 | 牙科诊所有牙医和转介制度仍不能以转介替代最低基本修复项目，定期召回另为必要政策 | 固定持牌及合格人员，转介仅对范围外服务，召回频率依患者需要
theorem dentalFloor (restore recall : Bool) :
    dentalMinimum true true restore true true true recall = (restore && recall) ∧
    dentalMinimum true true true true false true true = false := by decide +revert

def hostSite (rentedCommercial controlled satelliteApproval : Bool) :=
  !rentedCommercial && (!controlled || satelliteApproval)
def mobileStandard (hostStorage overnight mobileLabel affiliation writtenInfo : Bool) :=
  !hostStorage && !overnight && mobileLabel && affiliation && writtenInfo
--@ 2542 2543 2544 2545 2499 | 租用商业办公室不能列成移动服务宿主，机构控制地点另走分址审批；宿主存药与移动单元过夜存药均禁，标牌不能替代告知负责主体的书面程序 | 固定存在宿主关联和赞助，书面项为机构履责安排，分址批准不当然变成可列宿主
theorem hostRestrictions (host overnight : Bool) :
    hostSite true true true = false ∧ hostSite false true false = false ∧
    (mobileStandard host overnight true true true = true ↔ host = false ∧ overnight = false) ∧
    mobileStandard false false true true false = false := by decide +revert

def afterHours (mental arranged written live answering recordedReferral : Bool) :=
  if mental then (!arranged || written) && live && answering else answering || recordedReferral
--@ 2502 2546 2547 2548 | 一般非精神诊所可用合格转介录音，精神服务须有实时合格人员电话覆盖，委外安排另须书约 | 固定已有患者危机、非有限服务诊所，24小时七天及其他应急能力已核，普通录音含同服务最近营业方
theorem noRecordedCrisis (written live : Bool) :
    afterHours true true written live true true = (written && live) ∧
    afterHours true false false false false true = false ∧
    afterHours false false false false false true = true := by decide +revert

def mentalTeam (psychiatrist : Bool) (types : Nat) := psychiatrist = true ∧ 2 ≤ types
def properReviewer (inTeam implements oversight : Bool) := inTeam && !implements && oversight
--@ 2549 2550 2551 | 精神科医师外须至少两类其他人员，同类两人不够；未持证实施者虽有监督仍不能自己完成病例复核 | 人员资格依B款外给，固定复核时点，监督针对未持证临床人员治疗与记载
theorem independentReview (implements : Bool) :
    ¬mentalTeam true 1 ∧ mentalTeam true 2 ∧
    properReviewer true implements true = !implements ∧ properReviewer true false false = false := by
  unfold mentalTeam
  decide +revert

def outreachRecord (controlled satellitePermit clinicFile place : Bool) :=
  (!controlled || satellitePermit) && clinicFile && place
--@ 2451 2552 2500 | 外展本身不算分诊所，但机构控制外展点仍需分址审批，记录须属诊所并写明地点 | 精神诊所持牌且符合一般要求，区分定义与场地特别条件
theorem outreachSite (control : Bool) :
    satellite true false true = false ∧ outreachRecord control false true true = !control ∧
    outreachRecord false false false true = false ∧ outreachRecord true true true false = false := by
  decide +revert

def surgeryPermission (simple listedDental majorAnesthetic catheter license : Bool) :=
  !catheter && (license || (simple && !listedDental && !majorAnesthetic))
--@ 2540 2541 2553 | 简单手术例外不消除区域或全麻专项执照门槛，列明大型牙颌手术即使无全麻亦须另证；心导管仍禁 | 仅许可判断，固定其他资质；不把通常镇静自动等同全麻
theorem dentalLicense (simple : Bool) :
    surgeryPermission simple false true false false = false ∧
    surgeryPermission simple true false false false = false ∧
    surgeryPermission true false false false false = true ∧
    surgeryPermission false false true true true = false := by decide +revert

def privileges (clinicList practitionerList recommended granted trained : Bool) :=
  clinicList && practitionerList && recommended && granted && trained
def dentalDirector (certified dentistry : Bool) := certified && dentistry
--@ 2555 2556 2557 | 纯牙外科主任须特定专科认证牙医，机构经主任建议列入项目不能代替个人资质及治理机构授权 | 两张清单均应维护，主任认证指美口腔颌面外科专委会，其余资格已核
theorem individualList (grant : Bool) :
    dentalDirector false true = false ∧ privileges true true true grant true = grant ∧
    privileges true false true true true = false := by decide +revert

def dentistEvaluation (noProblem course board anesthesiaPrivileges : Bool) :=
  (noProblem && course && board, noProblem && anesthesiaPrivileges)
--@ 2558 2563 | 无已知医疗问题的牙科病人，牙医可替代术前查体与可作麻醉前后评估的资质并非互推 | 固定区域或全麻及合格场所，口腔专科认证或符合报考资格、认可课程和麻醉权限分开
theorem evaluationDistinct :
    dentistEvaluation true true true false = (true,false) ∧
    dentistEvaluation true false false true = (false,true) ∧
    dentistEvaluation false true true true = (false,false) := by decide

def anesthesiaTeam (medicalDirector separateClinician circulator : Bool) :=
  medicalDirector && separateClinician && circulator
def assists (qualified present assigned skilled : Bool) := qualified && present && assigned && skilled
--@ 2559 2560 2567 2568 | 全麻人员不得兼主刀；技术员虽获分工且具技能，巡回注册护士不全程在场则不能依协助分支 | 固定麻醉主任合格，巡回护士受训且可立即介入，协助须由巡回护士分派和直接临床监督
theorem separatePersonnel (present : Bool) :
    anesthesiaTeam true false true = false ∧ assists true present true true = present ∧
    assists true true false true = false := by decide +revert

def technicianWindow (graduationToHire hireToCertificate : Nat) :=
  graduationToHire + hireToCertificate ≤ 12
--@ 2568 | 技术员入职时尚无证，若错误自雇用起算12个月，误纳恰为入职后不超过12个月但距毕业超期 | 固定认可学校毕业、未适用既往任职、军方联邦、依法执业及豁免等其他途径，按整月
theorem graduationAnchor (gap elapsed : Nat) :
    ((elapsed ≤ 12 ∧ ¬technicianWindow gap elapsed) ↔ elapsed ≤ 12 ∧ 12 < gap + elapsed) := by
  unfold technicianWindow
  omega

def surgicalFacility (rooms : Nat) (prep surgeryPower recoveryPower general fire : Bool) :=
  1 ≤ rooms ∧ prep = true ∧ surgeryPower = true ∧ recoveryPower = true ∧ (general = true → fire = true)
--@ 2554 2561 2564 | 至少一间手术室和术前接收区不足替代恢复区应急电，采用全麻另加联邦消防标准 | 仅据规章引入的416.44(b)，未评价联邦规范其他直接适用
theorem backupPower (rooms : Nat) :
    ¬surgicalFacility rooms true true false true true ∧
    ¬surgicalFacility 1 true true true true false ∧ surgicalFacility 1 true true true true true := by
  simp [surgicalFacility]

def dentalException (noSuspicion countRecorded : Bool) := noSuspicion && countRecorded
def qualityReview (annual necessity perioperative complications : Bool) :=
  annual && necessity && perioperative && complications
--@ 2562 2533 2565 | 拔牙未疑软组织病变可走例外仍记录含碎片数量，一般年度质量复评不代替外科必要性、围术和全部并发症评审 | 固定依法适用牙科例外，未把质量审查理解为必须另有病理结果
theorem reviewStillDue (recorded complete : Bool) :
    dentalException true recorded = recorded ∧ qualityReview true true true complete = complete ∧
    qualityReview false true true true = false := by decide +revert

def plannedOperation (extensive anticipated : Bool) := !(extensive || anticipated)
--@ 2566 2534 | 另有罕见情形的输血协议并不授权一般大量失血或已预期需补血的计划手术 | 已有血库协议仅检验§380(A)条件，不认定罕见例外全部成立
theorem agreementNotAuthorization (expected : Bool) :
    specialtyAgreements true false true false false = true ∧
    plannedOperation false expected = !expected ∧ plannedOperation true false = false := by decide +revert

def rehab (physicianOrder approvedPlan specialist : Bool) (days : Nat) :=
  physicianOrder && approvedPlan && specialist && decide (days ≤ 60)
--@ 2569 2570 2571 | 单办言语治疗也属康复，兼职合格人员不代替医嘱及医师核准计划和最多60日一次的复评 | 固定适用执照和无更频要求，治疗师可直接提供或监督
theorem speechReview (days : Nat) :
    (rehab true true true days = true ↔ days ≤ 60) ∧ rehab false true true 60 = false ∧
    rehab true true false 60 = false := by simp [rehab]

def treatmentBeyondScreening (treat program staffing : Bool) := !treat || (program && staffing)
--@ 2547 2572 | 精神服务的筛查转介与实际提供定义内物质使用障碍治疗分开，后者另须满足164项目与人员双门槛 | 以是否达到定义为外部判定；未推论只筛查者豁免其他法源
theorem screeningBoundary (staff : Bool) :
    treatmentBeyondScreening true true staff = staff ∧ treatmentBeyondScreening false false false = true ∧
    treatmentBeyondScreening true false true = false := by decide +revert

def birthCenterLeadership (health business clinical both : Bool) := health && business && clinical && both
def birthSetup (prior annual volunteers accessible : Bool) := prior && annual && volunteers && accessible
--@ 2573 2574 2575 | 分娩中心兼任行政和医疗事务主管须另有经营经验与履双职能力，年度跨专业复审不免志愿者胜任评定及残障患者设备需求 | 准入前书面制度、所需资质与经验均作独立条件，其他设备最低清单另验
theorem birthCenterInputs (business access : Bool) :
    birthCenterLeadership true business true true = business ∧
    birthSetup true true true access = access ∧ birthSetup true true false true = false := by decide +revert

def birthRecord (weightRecorded department civil highRisk special : Bool) :=
  weightRecorded && department && civil && (!highRisk || special)
--@ 2576 2581 | 出生体重记档不代替常规出生报告；低体重已触发专报时仍须常规双向报告 | 固定主管指南要求专报，民事登记依c.46适用主体，未解算低体重数值
theorem reportAlongsideChart (extra : Bool) :
    birthRecord true true true true extra = extra ∧ birthRecord true false true true true = false ∧
    birthRecord false true true true true = false := by decide +revert

def birthExam (maternal baby : Nat) := maternal ≤ 72 ∧ baby ≤ 72
def followHearingScreen (appointment written completed contactParent : Bool) (day : Nat) :=
  appointment && written && decide (day ≤ 14) && (completed || contactParent)
--@ 2577 | 出生后24小时内出院不改变母婴检查72小时的出生起算点；无能力做听筛时两周核查未完成须联系家长 | 固定已转介、出院前预约并按可懂语言告知，按出生日起算；年度报告另核
theorem birthClock (exitHour lag : Nat) (early : exitHour ≤ 24) :
    (birthExam (exitHour+lag) 72 ↔ lag ≤ 72-exitHour) ∧
    followHearingScreen true true false false 14 = false ∧ followHearingScreen true true false true 14 = true := by
  unfold birthExam
  exact ⟨by omega,rfl,rfl⟩

def roundClock (staffOnCall writtenService transferPlan : Bool) := staffOnCall && writtenService && transferPlan
--@ 2579 2580 2578 | 由在编合格助产人员值班实现全天候覆盖仍须书面转院制度，全天覆盖不解除中心区域或全麻禁令 | 只检验指定值班途径；非治疗指示，无麻醉临床判断
theorem birthLimits (transferPolicy regional general : Bool) :
    (roundClock true true transferPolicy && !(regional || general)) = true ↔
      transferPolicy = true ∧ regional = false ∧ general = false := by decide +revert

def lithotripsy (hospital icu majorAnesthetic surgeryReady : Bool) :=
  (!hospital || icu) && (!majorAnesthetic || surgeryReady)
--@ 2582 2553 | 碎石诊所设在持牌医院时院内ICU可及要求独立于麻醉触发的外科规范 | 固定其他设施合格，区域或全麻合并为一项，未处理其他触发
theorem hostAndAnesthesia (hospital major : Bool) :
    lithotripsy hospital false major true = !hospital ∧
    lithotripsy hospital true major false = !major := by decide +revert

-- 旧批首席考官的两年经验无明示十年窗。用 career 独立表示，不强作近十年。
def chiefEligible (date lead career recent : Nat) (favor : Bool) :=
  60 ≤ lead ∧ ((date < 20230106 ∧ 2 ≤ career) ∨ 5 ≤ recent) ∧ favor = true
def instructorEligible (date lead recent : Nat) (transition active manages updates : Bool) :=
  60 ≤ lead ∧ teachYears date recent transition ∧
  active = true ∧ manages = true ∧ updates = true
def disciplinaryGround (satisfied : Prop) := ¬ satisfied
def expiredBar (expired renewed : Bool) := expired && !renewed
def confirmationDue (complete : Prop) (documented barred : Bool) :=
  complete ∧ documented = true ∧ barred = false
--@ 3287 3288 3289 | 首席考官续批在本切片中出现.944(A)不合规事由恰为提前不足60日、上期评价非肯定或不符合新旧经验支项；原批已过期且未续不得主持实操 | 固定其余要求和同级资历，旧批门槛按职业经验而非近十年；事由仅为可不准、暂停或撤销，不等于自动处分
theorem chiefDefect (date lead career recent : Nat) (favor : Bool) :
    (disciplinaryGround (chiefEligible date lead career recent favor) ↔
      lead < 60 ∨ favor = false ∨ (recent < 5 ∧ (20230106 ≤ date ∨ career < 2))) ∧
    expiredBar true false = true := by
  unfold disciplinaryGround chiefEligible
  refine ⟨?_,rfl⟩
  cases favor <;> simp <;> omega

--@ 3301 3302 3303 | 教员续批.979(A)事由分解为不足60日、教学或质量管理证明或规定更新欠缺、或未处旧批五年过渡且近十年资历不足三年；原批过期不得据以开初训 | 过渡是否仍在由外部判定，不增设日期，缺陷为可处置依据，非必然处分
theorem instructorDefect (date lead recent : Nat) (transition active manages updates : Bool) :
    (disciplinaryGround (instructorEligible date lead recent transition active manages updates) ↔
      lead < 60 ∨ active = false ∨ manages = false ∨ updates = false ∨
      (recent < 3 ∧ (20230106 ≤ date ∨ transition = false))) ∧ expiredBar true false = true := by
  unfold disciplinaryGround instructorEligible teachYears
  refine ⟨?_,rfl⟩
  cases transition <;> cases active <;> cases manages <;> cases updates <;> simp <;> omega

--@ 3288 3302 | 过渡教员与既有首席考官均可能在提前60日齐件达到书面续批确认条件；一旦有明确阻却处分或材料不全均不落入B款 | 任取其他资格条件，不由存在处分事由反推已有阻却处分，不由申请待决反推可继续履职
theorem confirmationLimits (documented barred : Bool) :
    (confirmationDue (chiefEligible 20230105 60 2 0 true) documented barred ∧
      confirmationDue (instructorEligible 20230105 60 0 true true true true) documented barred ↔
      documented = true ∧ barred = false) ∧
    ¬confirmationDue (instructorEligible 20230105 59 3 true true true true) true false := by
  simp [confirmationDue,chiefEligible,instructorEligible,teachYears]

-- 安宁疗护
def hospitalProgram (chapter51 programStandards department : Bool) :=
  chapter51 && programStandards && department
def pilot (prior experimental renewal : Bool) := prior && experimental && renewal
--@ 2585 2587 2588 2589 | 持牌医院仍须满足指定安宁服务规范并另获核准，普通核准不直接授权已届续期的实验特别项目 | §57D适用、医院走141.100及200至212路径；固定主管已规定续期，无豁免
theorem hospitalNotPilot (renew : Bool) :
    hospitalProgram true true false = false ∧
    (hospitalProgram true true true && pilot true true renew) = renew ∧
    pilot false true true = false := by decide +revert

def inpatientApply (months adminLease facilityLease : Nat) :=
  24 < months ∧ 12 ≤ adminLease ∧ 12 ≤ facilityLease
def construction (policies preliminary finalPlans approval : Bool) :=
  policies && preliminary && finalPlans && approval
--@ 2590 2591 2623 2624 | 满两年不足申请自营住院设施，超过两年且两处租期达一年才过所选门槛，递交项目前政策与开工前两阶段材料分别必要 | 限新建且两处均承租，申请人以整月计执照持有期，固定其他审批和设施数量另验
theorem inpatientStart (months : Nat) :
    (inpatientApply months 12 12 ↔ 25 ≤ months) ∧ ¬inpatientApply 25 12 11 ∧
    construction true true false true = false ∧ construction false true true true = false := by
  unfold inpatientApply
  exact ⟨by omega,by omega,rfl,rfl⟩

def deemed (silence daysExtension : Nat) := 30 + daysExtension ≤ silence
def takeover (suitable complete : Bool) (hours : Nat) := suitable = true ∧ complete = true ∧ hours ≤ 48
--@ 2592 2593 2594 | 完件后法定静默期取决于获同意实际延长期，最长60日；视为适格仍不能弥补移转后49小时或漏费 | 非规避移转，意向书及时，延长已同意、完整日届满仍无书面决定，不将静默视为最终许可
theorem silenceAndFiling (days extension : Nat) (valid : extension ≤ 30) :
    (60 ≤ days → deemed days extension) ∧ ¬deemed 30 1 ∧
    takeover true true 48 ∧ ¬takeover true true 49 ∧ ¬takeover true false 48 := by
  unfold deemed takeover
  exact ⟨by omega,by decide,by decide,by decide,by decide⟩

def newOffice (updatedDays : Nat) (named postedOffice postedInpatient : Bool) :=
  updatedDays ≤ 30 ∧ named = true ∧ postedOffice = true ∧ postedInpatient = true
--@ 2595 2602 2604 | 已直接拥有并经营的住院设施列名于证且办公室张贴仍需住院场所副本，另有控制资料变化30日更新 | 固定非整体所有权移转的控制文件变更，证上名称地址均具
theorem dualPosting (days : Nat) :
    (newOffice days true true true ↔ days ≤ 30) ∧ ¬newOffice 30 true true false := by simp [newOffice]

def hospiceReview (inspected investigated compliant suitable : Bool) :=
  ((inspected || investigated) && compliant && suitable, inspected)
def obstruction (entry recordCopies : Bool) := !entry || !recordCopies
--@ 2596 2597 2598 2599 2607 | 审批款的其他调查替代不抹去发证前检查文本；允许进入但拒复印必要记录仍有独立处置事由 | 主管已核资金和纠正能力等适格因素，仅初次非医院项目，无须预先通知，非推断自动拒证
theorem inspectionVsInquiry (inspected : Bool) :
    hospiceReview inspected true true true = (true,inspected) ∧
    hospiceReview true true true false = (false,true) ∧ obstruction true false = true := by decide +revert

def hospicePlan (sent filed : Nat) := sent ≤ filed ∧ filed ≤ sent + 10
--@ 2600 2601 2470 | 以诊所收件起算十日误套安宁项目寄出起算，误放恰为寄出已超十日而收件尚未超十日 | 固定缺陷书一次寄送并列全项，两制日数按相同无顺延情形，不含重交
theorem postageLag (sent received filed : Nat) (order : sent ≤ received) (after : received ≤ filed) :
    (hospicePlan received filed ∧ ¬ hospicePlan sent filed ↔
      sent+10 < filed ∧ filed ≤ received+10) ∧
    (hospicePlan sent filed → hospicePlan received filed) := by
  unfold hospicePlan
  omega

def seekRenewal (noticeLead threeMonthSpan lag : Nat) :=
  90 ≤ noticeLead ∧ lag ≤ 30 ∧ threeMonthSpan + lag ≤ noticeLead
--@ 2592 2603 2605 | 主管提前90日送表与持证人收件后30日内返表不足保证提前三个月申请；可覆盖全部按时返表日期恰需提前至少三个月再加30天且满足90日 | 以三个月实际日差作输入，假定发收同日、无顺延、只看返表后的申请；不否认自取表早报
theorem calendarEnvelope (noticeLead span : Nat) :
    ((∀ lag, lag ≤ 30 → seekRenewal noticeLead span lag) ↔
      90 ≤ noticeLead ∧ span + 30 ≤ noticeLead) ∧
    ¬seekRenewal 90 92 0 ∧ seekRenewal 122 92 30 := by
  unfold seekRenewal
  refine ⟨?_,by decide,by decide⟩
  constructor
  · intro h
    exact ⟨(h 30 (by decide)).1,(h 30 (by decide)).2.2⟩
  · intro h lag le
    omega

def hospiceProvisional (substantial feasible previous : Bool) (months : Nat) :=
  substantial && feasible && !previous && decide (months ≤ 12)
--@ 2603 3292 | 安宁项目一张临时证后不得连发，培训机构同样一年临时认可经核可再一次 | 正期限月份，固定各自实质履行、补齐可能和计划条件，比较可行门槛
theorem provisionalContrast (months : Nat) (positive : 0 < months) (bound : months ≤ 12) :
    hospiceProvisional true true true months = false ∧ trainingProvisional true true 1 months ∧
    months ≠ 0 := by
  simp [hospiceProvisional,trainingProvisional,bound]
  omega

def hospiceAppeal (suspensionCase : Bool) (days : Nat) := days ≤ if suspensionCase then 14 else 21
--@ 2606 2607 | 同一收悉日下普通拒绝、撤销或不续申请听证仍及时而紧急停牌已迟恰为第15至21日 | 各按送达后计算，紧急暂停发通知即生效，听证申请不等同复牌
theorem twoAppeals (days : Nat) :
    (hospiceAppeal false days ∧ ¬hospiceAppeal true days ↔ 15 ≤ days ∧ days ≤ 21) := by
  simp [hospiceAppeal]
  omega

def plannedHospiceEnd (programLead familyLead : Nat) (relocation approved : Bool) :=
  60 ≤ programLead ∧ 21 ≤ familyLead ∧ relocation = true ∧ approved = true
def chartTransfer (authorised : Bool) := authorised
--@ 2608 2609 | 计划闭业超七日即使提前60日告主管、21日告家属且获批，未先签授权仍不得按该款移档，临时服务中断不能等闭业期限 | 日常预定闭业，不含意外72小时补批与紧急停牌，转介计划已列
theorem endingCare (lead : Nat) :
    (plannedHospiceEnd 60 lead true true ↔ 21 ≤ lead) ∧
    chartTransfer false = false ∧ interrupted true true = true := by simp [plannedHospiceEnd,chartTransfer,interrupted]

def manager (experience supervisory : Nat) (alternate : Bool) :=
  2 ≤ experience ∧ 1 ≤ supervisory ∧ alternate = true
def governanceHospice (appointed allHours annual : Bool) := appointed && allHours && annual
--@ 2610 2611 2616 | 安宁主管两年相关经验已含一年管理即可过年限，仍须书面替代安排，治理机构另须保障全周及年度政策审核 | 样例按完整年，固定管理经验属于相关经验且主管受任
theorem yearsIncluded (allHours : Bool) :
    manager 2 1 true ∧ ¬manager 2 0 true ∧ ¬manager 2 1 false ∧
    governanceHospice true allHours true = allHours := by
  unfold manager
  decide +revert

def initialPlan (members days : Nat) (rn director beforeServices : Bool) :=
  3 ≤ members ∧ days ≤ 3 ∧ rn = true ∧ director = true ∧ beforeServices = true
--@ 2612 2613 | 团队可兼任但初案仍须至少三名成员含护士与医疗主任、入住三日内且服务前；团队本身另有六项角色 | 按成员人数非头衔，固定下次全体批准、角色已配齐及必要家庭参与
theorem hatsNotPersons (members : Nat) :
    (initialPlan members 3 true true true ↔ 3 ≤ members) ∧
    ¬initialPlan 2 1 true true true ∧ ¬initialPlan 3 1 true true false := by simp [initialPlan]

def hospiceEntry (terminal curative agreement elected : Bool) :=
  terminal && !curative && agreement && elected
def consentRights (able patient familySign : Bool) := if able then patient else familySign
--@ 2615 2618 | 符合书定限期且无治愈性治疗、各方同意仍须自主选择，不能签字者可由家庭代表签知情同意，但不消灭随时退出权 | 固定家庭存在、无并存治疗特别法介入，仅依规章一般文字；权利与财责文件另签
theorem electionDistinct (chooses : Bool) :
    hospiceEntry true false true chooses = chooses ∧ hospiceEntry true true true true = false ∧
    consentRights false false true = true ∧ consentRights true false true = false := by decide +revert

def countersign (licensed immediatelyRecorded signed : Bool) (days : Nat) :=
  licensed && immediatelyRecorded && signed && decide (days ≤ 21)
--@ 2617 | 口头医嘱由持牌护士立即书面签录后，21日内补签仍是独立要求 | 已由有权者补签且日数自口嘱计，非指示具体用药
theorem signatureDeadline (days : Nat) :
    (countersign true true true days = true ↔ days ≤ 21) ∧ countersign true false true 1 = false := by
  simp [countersign]

def directUnit (operating directNursing rn24 : Bool) := !operating || (directNursing && rn24)
def contractor (signed annual quality retained : Bool) := signed && annual && quality && retained
--@ 2614 2622 2620 | 一般可以合同提供服务仍须签约和质量纳管，自营住院单元另要求直接护理及护士全天监督 | 以自营住院特别款合并检验，不推断承包人员劳动关系或否定其他合约
theorem directNursing (onSite : Bool) :
    (contractor true true true true && directUnit onSite false true) = !onSite ∧
    contractor true true true false = false ∧ directUnit true true false = false := by decide +revert

def quarterlyReview (active inactive : Nat) := active = 10 ∧ inactive = 10
def operationsData (demographic utilization available : Bool) := demographic && utilization && available
--@ 2620 2621 | 各100份在案与非在案记录取10%按分层读法，总抽20份不足保证各抽10份；统计资料须含人口和利用并可应索提供 | 固定季度与分层解释，不排除合并抽样读法；未将抽样记录本身等同统计报表
theorem stratification (active inactive : Nat) (total : active + inactive = 20) :
    (quarterlyReview active inactive ↔ active = 10) ∧ operationsData true false true = false := by
  unfold quarterlyReview
  exact ⟨by omega,rfl⟩

-- 心脏康复项目，保险标准与个人待遇结论分开。
def baseline (physician referral postSurgery documented verified infarction : Bool) :=
  physician && referral && (postSurgery || (documented && verified) || infarction)
--@ 2626 2629 2631 | 有照护职责的麻州注册医师转介与三条人群路径相交，单有冠心病记录未经列举方式确认不够，另有心梗记录可独立进入 | 仅强制保险标准的入口条件，未涵盖禁忌政策、个体必要性、另行支付要求
theorem baselineNotBenefit (verified history : Bool) :
    baseline true true false true verified history = (verified || history) ∧
    baseline true false true true true true = false ∧ baseline false true false true true true = false := by
  decide +revert

def referralFile (policies transferPlan referred signed : Bool) :=
  (policies && transferPlan,referred && signed)
--@ 2632 2633 | 心脏康复即使年度复审了信息释放及同意政策，转介须有书面同意才触发本条送相关病历；应急转运计划独立 | 仅检验该规章要求，不能据此排除其他必须移交的法源
theorem writtenNotSilence (signed : Bool) :
    referralFile true true true signed = (true,signed) ∧ referralFile true false true true = (false,true) := by
  decide +revert

def multidisciplinary (director rn phaseThree reevaluated : Bool) :=
  director && rn && (!phaseThree || reevaluated)
def curriculum (objectives outline evaluation : Bool) := objectives && outline && evaluation
--@ 2634 2635 2636 | 主任与注册护士共同参与书面计划不免进第三阶段前再评估；个案评估也不替代教育课程评价方案 | 固定专业资质、其他团队成员及个案服务条件，时点指进阶前
theorem progression (review : Bool) :
    multidisciplinary true true true review = review ∧
    multidisciplinary false true false true = false ∧ curriculum true true false = false := by decide +revert

def cardiacStaff (patients professional total : Nat) (rn physician hospital : Bool) :=
  patients ≤ 5 * professional ∧ professional ≤ total ∧ 2 ≤ total ∧ rn = true ∧
  (physician || hospital) = true
--@ 2638 | 第三阶段场内两名均为专业人员最多支持十人。持牌医院急救队覆盖替代医师在场但不免合格注册护士与两人总数 | 正在运动、人员均满足各自认证，最低比例按每五人一名专业人员，护士可同时属于专业人员
theorem exerciseStaff (patients : Nat) :
    (cardiacStaff patients 2 2 true false true ↔ patients ≤ 10) ∧
    ¬cardiacStaff 1 1 1 true true true ∧ ¬cardiacStaff 5 2 2 false false true := by simp [cardiacStaff]

def testingFile (beforePhase directly tested standards : Bool) :=
  (beforePhase && tested) && (!directly || standards)
--@ 2637 2641 | 转入第三阶段仍须有相应既往测试记录，直接检测另触发美国心脏协会最低标准 | 只检验入档与本规则直接检测触发，不推断受托方免法定义务
theorem directTesting (recorded : Bool) :
    testingFile true false recorded false = recorded ∧ testingFile true true true false = false := by
  decide +revert

def programReview (day : Nat) (written outcome annual director team : Bool) :=
  decide (day ≤ 1) && written && outcome && annual && director && team
--@ 2639 2640 | 严重投诉一日内书面呈报不能代替结果通知和年度质量复评，医疗主任及团队均须参与评审 | 一日限期只指内部收报，未据此要求当日结案
theorem feedback (days : Nat) :
    (programReview days true true true true true = true ↔ days ≤ 1) ∧
    programReview 1 true false true true true = false ∧ programReview 1 true true true true false = false := by
  simp [programReview]

-- 院外透析的机构治理、人员口径及病历
def dialysisHome (self license affiliate : Bool) := (!self || license) && (self || affiliate)
--@ 2643 2679 2710 | 院外单元须自办或通过医院、其他院外单元协议提供家庭项目；自办仍需执照允许，转介不能补自办越证 | 只检验家庭项目可及和许可，另禁止急性透析，非患者临床选择
theorem homeChoice (licensed linked : Bool) :
    dialysisHome true licensed linked = licensed ∧ dialysisHome false licensed linked = linked := by
  decide +revert

def waiverEligible (difficulty spirit safe capacity written : Bool) :=
  difficulty && spirit && safe && capacity && written
--@ 2645 2646 2720 2460 | 院外许可续期转用门诊60日规则，创新项目书面批准与困难豁免资格不自动改变申请期限 | 固定仅就项目本身有批准、无针对续期的另行豁免；不声称批准机关必给豁免
theorem projectNotRenewal (lead : Nat) :
    (project true true && waiverEligible true true true true true && renewalScope lead true true true) =
     decide (60 ≤ lead) ∧ waiverEligible true true false true true = false := by
  simp [project,waiverEligible,renewalScope]

def sharedDirector (appointed canBoth adminHere medicalHere timeEnough : Bool) :=
  appointed && canBoth && adminHere && medicalHere && timeEnough
--@ 2647 2648 2649 2651 2652 | 兼行政与医疗主任即使无全职要求，足时且能兼任也不能替代两职各自必要到场条件 | 固定治理机关任命合格人员及需要到场时点，不把非全职扩张为全程可缺席
theorem directorAvailability (admin med : Bool) :
    sharedDirector true true admin med true = (admin && med) ∧
    sharedDirector true true true true false = false := by decide +revert

def reappointment (rules appraisal recommendation : Bool) := rules && appraisal && recommendation
def onCall (staff qualified presentDirector another : Bool) := (staff && qualified && presentDirector) || another
--@ 2653 2654 2655 | 经章程续任仍须周期评估及建议，主任仅在现场才可依主任专款充任治疗中待命人员 | 另有合资格在册人员独立顶岗作为输入，未限制一般待命人员自何处回应
theorem callSeparate (alternative : Bool) :
    reappointment true false true = false ∧ onCall true true false alternative = alternative ∧
    onCall true false true false = false := by decide +revert

def nurseHead (rnMonths renalMonths : Nat) (fullTime : Bool) :=
  12 ≤ rnMonths ∧ 6 ≤ renalMonths ∧ fullTime = true
--@ 2656 2657 2658 2660 | 满十二月注册护理和六月相关经验的全职护理主管仍不能独自满足治疗期间另有注册护士值班的要求 | 两段经验允许重叠，固定主管负责护理；只检验额外一人及任职门槛
theorem otherNurse (other : Nat) :
    (nurseHead 12 6 true ∧ 1 ≤ other ↔ 0 < other) ∧
    ¬nurseHead 12 6 false ∧ ¬nurseHead 12 5 true := by simp [nurseHead]; omega

def ratio (patients direct : Nat) := patients ≤ 3 * direct
--@ 2644 2659 2660 2661 2662 | 把护理主管误加为一名直接照护员，人数规则误放恰为超过正确容量一至三人 | 合格直接人员为实际护理的注册护士、执业护士和受训技术员，排除专门培训和设备岗位；固定另有注册护士和持续护理满足
theorem supervisorMiscount (patients direct : Nat) :
    (ratio patients (direct+1) ∧ ¬ratio patients direct ↔
     3*direct < patients ∧ patients ≤ 3*direct + 3) := by
  unfold ratio
  omega

def sharedRooms (patients left right : Nat) := ratio patients (left+right) ∧ 1 ≤ left ∧ 1 ≤ right
--@ 2659 2660 | 两个均在服务的房间、六位患者、两名合格注册护士时，总数过线仍须一室一人 | 固定时间片、护士均非主管且能服务全部患者，其他适足性独立检验
theorem roomDistribution (left right : Nat) (total : left + right = 2) :
    ratio 6 (left+right) ∧ (sharedRooms 6 left right ↔ left = 1) := by
  unfold sharedRooms ratio
  omega

def allied (needed direct affiliate contract : Bool) := !needed || direct || affiliate || contract
--@ 2663 2677 2680 | 有需求的职业咨询既可自供也可依合规关联或另行书约，单有应急医院关联不自动覆盖该服务 | 关联项目须实际覆盖并有书面转介衔接，急症保障独立
theorem vocationalAccess (covers contract : Bool) :
    allied true false covers contract = (covers || contract) ∧ allied true false false false = false := by
  decide +revert

def area (separate passage : Bool) (persons : Nat) := separate = true ∧ passage = false ∧ 2 ≤ persons
def space (dedicated privateArea : Nat) (home : Bool) := 110 ≤ dedicated ∧ (home = true → 120 ≤ privateArea)
--@ 2664 2665 2666 2667 | 分区不得作通道且床间须至少两人可达，两个用途独立房间面积合计230平方英尺不保证分别达110与120 | 只查建筑面积和通行；两种用房分设、均提供，其他设备及政策已核
theorem areaNotFungible (first second : Nat) (total : first + second = 230) :
    (space first second true ↔ first = 110) ∧ ¬area true true 2 ∧ ¬area true false 1 := by
  unfold space area
  simp
  omega

def facilities (support treatmentSinks outside ventilation toiletExhaust : Bool) :=
  support && treatmentSinks && (outside || ventilation) && toiletExhaust
--@ 2668 2669 2670 | 便于使用的支持空间和治疗区洗手设施均需，厕所有对外通道仍有机械排风专项 | 仅验空间规则的一般通风触发与厕所特别项，排风独立外给
theorem roomVent (sinks : Bool) :
    facilities true sinks true false true = sinks ∧ facilities true true true true false = false ∧
    facilities true true false false true = false := by decide +revert

def building (goodRepair code singleUse laundry separate : Bool) :=
  goodRepair && code && (singleUse || laundry) && separate
def localApproval (municipal written : Bool) := municipal || written
--@ 2671 2672 2673 | 专用一次性布品仅免清洗安排不免分储，非市政供水另须地方卫生委员会书准且持续符合场所规范 | 只查许可、场所和书面条件，水质等另核
theorem distinctExceptions (single municipal : Bool) :
    building true true single false true = single ∧ building true true true false false = false ∧
    localApproval municipal false = municipal ∧ building true false true true true = false := by decide +revert

def governanceUnit (written director nurse monthly : Bool) := written && director && nurse && monthly
--@ 2675 2689 | 感控政策须医疗与护理负责人共同批准，治理机构另批准质量项目且至少逐月重评，前者签齐不替代后者 | 固定质量项目获准、政策遵守等其余条件，不涉及技术流程
theorem monthlyQuality (monthly : Bool) :
    governanceUnit true true true monthly = monthly ∧ governanceUnit true true false true = false := by
  decide +revert

def powerRule (seconds : Nat) (dedicated quarterly logs : Bool) :=
  seconds ≤ 10 ∧ dedicated = true ∧ quarterly = true ∧ logs = true
--@ 2676 | 院内应急电十秒自动切换是上限，季度负载检查与可查记录各自独立 | 单元自备专用电源，容量及回路另核
theorem electricalProof (secs : Nat) :
    (powerRule secs true true true ↔ secs ≤ 10) ∧ ¬powerRule 10 true true false ∧
    ¬powerRule 10 false true true := by simp [powerRule]

def affiliation (near accessible state federal written complete : Bool) :=
  (near || accessible) && (state || federal) && written && complete
--@ 2678 2680 2681 | 州外可达但非邻近医院有联邦批准可以计入移植服务关联，仍须书面转诊安排和符合专项要求的医院 | 固定相应批准范围，至少一所，未把跨州认可扩大到家庭培训协议
theorem outOfState (federal written : Bool) :
    affiliation false true false federal written true = (federal && written) ∧
    affiliation true false false false true true = false := by decide +revert

def initialAndOngoing (writtenStaffDoctor onStaff chosen acceptable : Bool) :=
  writtenStaffDoctor && onStaff && (chosen || acceptable)
--@ 2682 2683 | 转入者持续监督者为可接受的在册执业护士，不代替接收前在册医师书评 | 护士限合资质nurse practitioner且符合章程，固定无其他入院障碍
theorem twoPractitioners (assessment : Bool) :
    initialAndOngoing assessment true false true = assessment ∧
    initialAndOngoing true false true true = false := by decide +revert

def annualOptions (home self transplant documented accessEvidence : Bool) :=
  home && self && transplant && documented && accessEvidence
--@ 2684 2685 2699 | 每年三类替代方式均被评估仍须入档选项和理由并独立有可及性证据 | 评估不等于必选，限适用项目，证据含协议及家庭项目选择标准
theorem evaluateNotProvide (record evidence : Bool) :
    annualOptions true true true record evidence = (record && evidence) ∧
    annualOptions true false true true true = false := by decide +revert

def nhsn (registered submitted granted other : Bool) := registered && recordsRelease submitted granted other
--@ 2686 2689 | 独立单元即使完成数据报送及主管访问仍须执行月度质量复评；仅月评也不替代另报过程资料 | 固定NHSN及主管行政规则适用，不将报告与实际照护质量等同
theorem independentReports (monthly : Bool) :
    (nhsn true true true true && governanceUnit true true true monthly) = monthly ∧
    nhsn true true true false = false := by decide +revert

def dualIncident (day : Nat) (immediate patientNotified : Bool) :=
  day ≤ 1 ∧ immediate = true ∧ patientNotified = true
--@ 2687 2688 | 部分撤离同时引起患者严重投诉，职员一日内内部报送和结果反馈不替代立即向主管报告 | 固定患者本人为投诉人，结果反馈无此一日截止，撤离发生于许可场所
theorem evacuationComplaint (day : Nat) :
    (dualIncident day true true ↔ day ≤ 1) ∧ ¬dualIncident 0 false true := by simp [dualIncident]

def registrationRequired (stored direct : Bool) := stored && direct
--@ 2690 | 院外单元现场存放并直接给患者使用才满足本款登记触发的两个明列事实 | 只否定本款触发，不推断其他州法联邦法豁免或许可
theorem controlledGate (stored direct : Bool) :
    (registrationRequired stored direct ≠ (stored || direct) ↔ stored ≠ direct) := by decide +revert

def recordSystem (allPatients identification responsible workflow safe retrieval : Bool) :=
  allPatients && identification && responsible && workflow && safe && retrieval
--@ 2691 2692 2693 2697 2698 2700 | 指定病历负责人并建索引仍需初始唯一编号、及时调取和防丢失未授权使用措施；受监督家庭患者亦须现行记录 | 不将系统检索替代记录逐份编号及安全政策，其他记录字段另验
theorem identifierAndSecurity (unique secure : Bool) :
    recordSystem true unique true true secure true = (unique && secure) ∧
    recordSystem true true true true true false = false ∧ recordSystem false true true true true true = false := by
  decide +revert

def phoneRecord (qualified sameSigner legible dated : Bool) (hours : Nat) :=
  qualified && sameSigner && legible && dated && decide (hours ≤ 72)
--@ 2694 2695 2696 | 合格医师、助理或执业护士完成记录不等于电话医嘱由开具人72小时内签名注明日期 | 固定医嘱清晰入档及合法签署，区分病历完成人和医嘱人
theorem authorDeadline (hours : Nat) :
    (phoneRecord true true true true hours = true ↔ hours ≤ 72) ∧
    phoneRecord true false true true 10 = false := by simp [phoneRecord]

def releaseInfo (law written filed : Bool) := law || (written && filed)
def removeChart (requiredLegal copyKept : Bool) := requiredLegal && copyKept
--@ 2701 2702 2703 | 书面同意归档可过信息释放门槛，却不能单凭此移走原件；法院要求移出仍须留副本 | 非法定接收人取患者或合法代理人同意；书面制度及法律顾问支持的免同意名单已核，其他保密规则另验
theorem copyNotOriginal (consent filed : Bool) :
    (releaseInfo false consent filed && !removeChart false true) = (consent && filed) ∧
    removeChart true false = false ∧ releaseInfo true false false = true := by decide +revert

def emergencyPlan (written patientCopy trained accessible duties : Bool) :=
  written && patientCopy && trained && accessible && duties
def unitDrills (varied recorded : Bool) (shiftA shiftB : Nat) :=
  varied = true ∧ recorded = true ∧ 2 ≤ shiftA ∧ 2 ≤ shiftB
--@ 2705 2706 2707 2708 | 书面应急计划须患者有副本和培训、含残障撤离及人员分工；每班两次仍须不同时段及日期出勤记录 | 两班场景，未将演练记录替代患者培训
theorem drillRecords (varied recorded : Bool) :
    (unitDrills varied recorded 2 2 ↔ varied = true ∧ recorded = true) ∧
    emergencyPlan true false true true true = false ∧ emergencyPlan true true true false true = false := by
  simp [unitDrills,emergencyPlan]

def devices (automated other trained available : Bool) := (automated || (other && trained)) && available
--@ 2709 | 用其他除颤器替代自动体外设备须有合训人员，任一路都须场内随时可取 | 仅设备配置法定条件，其他应急物品齐备
theorem devicesOnSite (trained : Bool) :
    devices false true trained true = trained ∧ devices true false false true = true ∧
    devices true true true false = false := by decide +revert

def homeTraining (plan people equipment bothApprovalsInstall bothApprovalsInitial : Bool) :=
  plan && people && equipment && bothApprovalsInstall && bothApprovalsInitial
--@ 2711 2712 2713 2714 | 家庭项目培训书面计划及人设备齐备仍须安装检查监督与初始居家监督两套程序各获双批准 | 两名批准人为医疗主任和护理主任，培训覆盖患者与伙伴，仅核制度条件
theorem approvalPairs (one two : Bool) :
    homeTraining true true true one two = (one && two) ∧
    homeTraining true false true true true = false := by decide +revert

def wasteResponsibility (premises supplied served : Bool) := premises || (supplied && served)
--@ 2674 2715 2716 | 院外项目有持续物资计划且单元实际供给并服务时，指定家庭项目废弃物仍落入责任范围 | 限所列废弃物、项目同时满足825及830，其他责任不作否定
theorem homeAccountability (services : Bool) :
    wasteResponsibility false true services = services ∧ wasteResponsibility true false false = true := by
  decide +revert

def homeParity (clinical records hospital : Bool) (years : Nat) :=
  clinical && records && hospital && decide (6 ≤ years)
--@ 2716 2717 2718 2699 2677 | 家庭患者与中心患者的必要服务、病历规则及协议医院可及均须一致，末次治疗后六年保留期不因居家缩短 | 固定同一需求与条件、医院全天保障，仅145.540字面最低期；不表示其他法源允许六年销毁
theorem parityAndRetention (years : Nat) :
    (homeParity true true true years = true ↔ 6 ≤ years) ∧
    homeParity true true false 6 = false := by simp [homeParity]

def scopeDisclosure (request description roles : Bool) := !request || (description && roles)
--@ 2719 2702 | 外人索取家庭项目范围与机构责任说明应提供，不等于可取得个人病历资料 | 无法定病历接收资格及书面同意，项目文件不含可识别个人资料
theorem publicDescription (roles : Bool) :
    scopeDisclosure true true roles = roles ∧ scopeDisclosure true true false = false ∧
    releaseInfo false false false = false := by decide +revert

-- 成人日间健康服务
def transitional (start applied attested : Nat) :=
  start < 20150102 ∧ applied ≤ 20150501 ∧ attested ≤ 20150501
def experimentalAlternative (implemented compensation approved law permits : Bool) :=
  (compensation || (implemented && approved)) && law && permits
--@ 2899 2923 | 2015年过渡仅及1月2日前营业、5月1日或以前申报并交声明项目，试验项目须事前书准且不是困难豁免唯一替代路径 | 日期YYYYMMDD，不推断今天新项目仍享过渡；固定补偿获认可、困难和安全书证均足
theorem historyOnly (start : Nat) :
    (transitional start 20150501 20150501 ↔ start < 20150102) ∧
    ¬transitional 20150102 20150501 20150501 ∧
    experimentalAlternative false true false true true = true ∧
    experimentalAlternative true false false true true = false := by simp [transitional,experimentalAlternative]

def dayFile (each oneCertifies fees attachments : Bool) :=
  (each || oneCertifies) && fees && attachments
def daySite (owned lesseeRights fire occupancy health : Bool) :=
  (owned || lesseeRights) && fire && occupancy && health
--@ 2900 2901 2902 2903 | 原始许可可由一名申请人具结其他人均收到副本，附件费用齐全不替代承租权能审查和占用消防等证件 | 固定申请主体、多申请人、地方健康证适用，承租权能由主管判断
theorem signatureAndSite (rights : Bool) :
    dayFile false true true true = true ∧ dayFile true false false true = false ∧
    daySite false rights true true true = rights ∧ daySite true false false true true = false := by decide +revert

def daySuitable (basis impede capacity : Bool) := basis && !impede && capacity
def approveDay (inspection alternative complies suitable : Bool) :=
  (inspection || alternative) && complies && suitable
--@ 2904 2905 2909 | 申请即同意无预告检查，纵有替代调查且已合规，主管认定阻挠未遂仍可独立阻却适格和核发 | 排除2015过渡，阻挠系主管已认定的特定事由，非任意异议
theorem obstructionAttempt (attempt : Bool) :
    approveDay false true true (daySuitable true attempt true) = !attempt ∧
    approveDay false false true (daySuitable true false true) = false := by decide +revert

def dayCorrection (allCovered : Bool) (business retry : Nat) :=
  allCovered = true ∧ business ≤ 10 ∧ retry ≤ 5
def failureCause (late neglect good : Bool) := late && !(!neglect && good)
--@ 2906 2907 2911 | 缺陷书全列，计划及重交限10和5营业日；逾期未实际纠正的单项处置事由，须无失职且善意努力均获认可才排除 | 提交计划与实际整改分开，初期从收件、重交从拒绝通知日算；不排除其他事由
theorem goodFaithAlone (neglect good : Bool) :
    dayCorrection true 10 5 ∧ ¬dayCorrection true 10 6 ∧
    (failureCause true neglect good = false ↔ neglect = false ∧ good = true) := by
  unfold dayCorrection
  decide +revert

def changeDocs (days : Nat) (priorName returned : Bool) :=
  days ≤ 30 ∧ priorName = true ∧ returned = true
--@ 2908 2916 2919 | 名称变更后30日内更新资料不替代事前批准和立即挂号退证 | 变动属于必报文件内容；业务地址变更另有90日要求
theorem nameReturn (days : Nat) :
    (changeDocs days true true ↔ days ≤ 30) ∧ ¬changeDocs 0 false true ∧ ¬changeDocs 1 true false := by
  simp [changeDocs]

def freezeEnrollment (noncompliant notice opportunity : Bool) := noncompliant && notice && opportunity
def dangerProcess (jeopardy initiated verbal written forward : Bool) :=
  jeopardy && initiated && verbal && written && forward
--@ 2910 2912 2913 2914 | 普通限制新收须通知及合理改正机会，紧急暂停程序一经启动对不能理解者还要转送通知，持证人请求听证有生效起21日 | 固定主管认定危险并实发暂停，立即口头与书面均有才过，普通限制应于认定恢复实质合规时撤回
theorem jeopardyAndNotice (opportunity forwarding : Bool) (elapsed : Nat) :
    freezeEnrollment true true opportunity = opportunity ∧
    dangerProcess true true true true forwarding = forwarding ∧
    (elapsed ≤ 21 ↔ elapsed < 22) := by
  refine ⟨?_,?_,by omega⟩
  · cases opportunity <;> rfl
  · cases forwarding <;> rfl

def returnToOperate (periodOver change suitable : Bool) := periodOver && change && suitable
--@ 2915 2911 | 因不适格经听证并被撤照，禁期届满仍须实质变化并证明恢复适格才过再设门槛 | 期限由主管指定，未建模许可重办的其余条件
theorem endOfPeriod (changed : Bool) :
    returnToOperate true changed true = changed ∧ returnToOperate false true true = false := by decide +revert

def acquireDay (leadIntent leadFile proofHours : Nat) (complete : Bool) :=
  90 ≤ leadIntent ∧ 45 ≤ leadFile ∧ proofHours ≤ 48 ∧ complete = true
def postLicense (byApplication latest copy actual : Bool) :=
  if byApplication then latest && copy else actual
--@ 2916 2917 2921 | 收购时提前90日报意、45日申请及转后48小时举证分段，凭申请运营须张贴最近许可和申请副本 | 固定及时完整、未作决定及存在前证；不视旧证可出售，举证义务不作为许可效果前提
theorem transferAndPosting (copy : Bool) :
    acquireDay 90 45 48 true ∧ ¬acquireDay 90 44 48 true ∧ ¬acquireDay 90 45 49 true ∧
    postLicense true true copy false = copy := by unfold acquireDay; decide +revert

def discharge (unpaid notice failedInsurer other : Bool) :=
  other || (notice && (unpaid || failedInsurer))
def barredSource (payer referral : Bool) := payer || referral
--@ 2928 2935 | 仅因付款或转介来源区别对待受禁，与已合理适当催告后欠费出项的独立事由不能相互替换 | 固定可比事实及无其他事由，欠费须已满足F3(e)实际付款失败，未假定所有拒付均可解除
theorem sourceNotDebt (payer referral : Bool) :
    (barredSource payer referral = false ↔ payer = false ∧ referral = false) ∧
    discharge true false false false = false ∧ discharge true true false false = true ∧
    discharge false true false false = false := by decide +revert

def scheduledExit (closure : Bool) (toProgram toPatient toPCP : Nat) :=
  (closure = true → 70 ≤ toProgram) ∧
  (if closure then 60 else 30) ≤ toPatient ∧ 30 ≤ toPCP
--@ 2918 2928 | 项目自愿关闭时在主管告知及医生通常告知已足的切片，仅套一般离项30日规则误放恰为参加者提前30至59日 | 关闭日与离项日同日，主管已提前70日获计划；给医生也提前60日避歧义，不含紧急离项或其他MassHealth要求
theorem shortClosureNotice (lead : Nat) :
    ((scheduledExit false 70 lead 60 ∧ ¬scheduledExit true 70 lead 60) ↔
      30 ≤ lead ∧ lead < 60) := by
  simp [scheduledExit]

def doubledArea (outside kitchen : Nat) (shared : Bool) :=
  2 * outside + if shared then kitchen else 0
def meetsArea (outside kitchen users : Nat) (shared : Bool) :=
  100 * users ≤ doubledArea outside kitchen shared
def dayUse (during services business : Bool) := (!during || services) && !business
--@ 2920 2922 2939 | 兼作活动厨房仅半面积，若错全计，误放恰在折半后不足每人50平方英尺而全计足；非服务生意即使下班仍不许 | 仅理论面积，不自动算作主管已核容量；缩减面积应书报，兼用限合规活动
theorem kitchenError (other kitchen participants : Nat) :
    ((50*participants ≤ other+kitchen ∧ ¬meetsArea other kitchen participants true) ↔
      2*other+kitchen < 100*participants ∧ 100*participants ≤ 2*other+2*kitchen) ∧
    dayUse false false true = false := by
  unfold meetsArea doubledArea
  refine ⟨?_,rfl⟩
  simp
  omega

def onsiteNurses (census hours rn : Nat) :=
  rn ≤ hours ∧ 8 ≤ hours ∧ 4 ≤ rn ∧ (35 ≤ census → 12 ≤ hours) ∧
    (50 ≤ census → 16 ≤ hours ∧ 8 ≤ rn)
def aides (attending count : Nat) := attending ≤ 12*count
--@ 2926 2927 | 不超75名时，12小时持牌覆盖含4小时注册护士恰能过低于50名的数量门槛，助理人数另按当天到场每12人一名 | 固定护士和助理资质、直接接触培训及近两年经验、非临时替班；超过75的比例增配未外推
theorem censusNotAttendance (census : Nat) (bound : census ≤ 75) :
    (onsiteNurses census 12 4 ↔ census < 50) ∧
    (onsiteNurses census 16 8 ∧ census ≤ 75) ∧ aides 24 2 ∧ ¬aides 25 2 := by
  unfold onsiteNurses aides
  omega

def authorityRecords (onSite : Bool) (days : Nat) := onSite = true ∧ days ≤ 7
def participantRecords (hours business price customary : Nat) :=
  hours ≤ 24 ∧ business ≤ 2 ∧ price ≤ customary
--@ 2924 2925 2934 2935 | 主管索取文档的七日上限不替代参加者请求24小时查阅和两营业日内按不高于社区价购副本 | 行政记录、个人护理站档案按各自范围分别请求，固定授权、无其他限制
theorem separateRequesters (price market : Nat) :
    authorityRecords true 7 ∧ (participantRecords 24 2 price market ↔ price ≤ market) ∧
    ¬participantRecords 25 1 0 market := by simp [authorityRecords,participantRecords]

def enrollmentFile (months : Nat) (order recorded : Bool) := months ≤ 12 ∧ order = true ∧ recorded = true
def diagnosticDay (ordered inList documented : Bool) := ordered && inList && documented
--@ 2928 2929 2930 | 一年内体检不替代入项前书面服务指令和入档，获医嘱也不扩张获准的实验室服务清单 | 固定其他入项条件，诊断分支限实验室项目的行政许可，不含其他特别测试条款
theorem ordersNotLicense (listed : Bool) :
    enrollmentFile 12 true true ∧ ¬enrollmentFile 12 true false ∧
    diagnosticDay true listed true = listed ∧ diagnosticDay false true true = false := by
  unfold enrollmentFile
  decide +revert

def careChanged (initial revised last : Nat) (followed : Bool) :=
  initial ≤ 14 ∧ revised ≤ 14 ∧ last ≤ 365 ∧ followed = true
def medPolicy (own model consultation nurseLead : Bool) := (own || model) && consultation && nurseLead
--@ 2931 2932 2933 | 初次或重大变化后评估分别14日，年度未满不弥补重大变化逾时；药物管理采用范本仍须三方咨询及注册护士主管 | 固定另有每六月复核、按计划提供服务；范本咨询指制定阶段
theorem updateAfterChange (consultation : Bool) :
    ¬careChanged 14 15 100 true ∧ careChanged 14 14 365 true ∧
    medPolicy false true consultation true = consultation ∧ medPolicy true false true false = false := by
  unfold careChanged
  decide +revert

def accommodation (reasonable riskSelf riskOthers : Bool) := reasonable && !(riskSelf || riskOthers)
def daySafety (waterAccessible condition transmission : Bool) :=
  (waterAccessible,condition && transmission)
--@ 2936 2937 2938 | 合理偏好遇本人或他人危险不落入一般便利义务，独立的饮水可及与员工接触禁令仍分开检查 | 固定提出请求，危险和传播判断由外部给定，第二项仅涉条文明列患病员工的直接接触，不含医学推定
theorem safetyNotBlanket (risk : Bool) :
    accommodation true false risk = !risk ∧ daySafety false true true = (false,true) ∧
    daySafety true true false = (true,false) := by decide +revert

def qualityCommittee (director employedRN : Bool) (appointed meetings : Nat) (minutes : Bool) :=
  director = true ∧ employedRN = true ∧ 1 ≤ appointed ∧ 2 ≤ meetings ∧ minutes = true
--@ 2940 | 项目主任和在册护士参会仍需至少一名主任指定成员，每年两次且均留纪要 | 仅成员类别与会议最低条件，未推定兼任合法性，未代替数据驱动质量方案
theorem committeeMinutes (count : Nat) :
    (qualityCommittee true true 1 count true ↔ 2 ≤ count) ∧
    ¬qualityCommittee true true 0 2 true ∧ ¬qualityCommittee true true 2 2 false := by simp [qualityCommittee]

-- 乳房摄影。区分既无转介又无事后指定医师的场景与仅预约时自行前来。
def selfReferralBar (denied self sole : Bool) := denied && self && sole
def directReport (referrer direct forwarded : Bool) :=
  if referrer then forwarded else direct
def statementTrue (referrer sent : Bool) := referrer && sent
def literalNotice (dense referrer sent : Bool) := !dense || statementTrue referrer sent
def qualifiedNotice (dense referrer sent : Bool) := !(dense && referrer) || statementTrue referrer sent
--@ 2210 2211 | 自行前来不得仅因无转介被拒；已直接送达结果，若致密通知一律要求真实陈述已给转介医师送报告，与仅有转介者才须陈述的读法分歧恰为致密且无转介 | 固定自行预约、无事后指定、有转介者在对照中可接收，其他信息如实齐全；限定读法是假设，不称主管已认可或法院认定
theorem noRecipient (dense referred sent : Bool) :
    selfReferralBar true true true = true ∧ directReport false true false = true ∧
    ((qualifiedNotice dense referred sent = true ∧ literalNotice dense referred sent = false) ↔
      dense = true ∧ referred = false) := by decide +revert

--@ 2210 2211 | 仅靠改寄给患者无法使不存在的转介收件人收到报告，但同时满足直接告知与不因自荐拒绝本身可行 | 限自荐、全程无医师、致密且第6项g文字按事实陈述，不能据此主张一般无法履行法定义务
theorem truthfulTemplate (attempt : Bool) :
    (selfReferralBar false true true = false ∧ directReport false true false = true) ∧
    literalNotice true false attempt = false ∧ qualifiedNotice true false attempt = true := by decide +revert

def accessibleRights (lowEnglish impaired requested reasonable written : Bool) :=
  (!(lowEnglish || impaired) || reasonable) && (!requested || written)
--@ 2210 2211 | 书面权利说明依请求提供，英文阅读障碍或视障任一即另需合理沟通；给纸本不能自动满足可及性 | 固定中央张贴、普通语言和结果告知等条件，合理方式由外部认定，不假设特定翻译或盲文为唯一途径
theorem printedYetInaccessible (english visual : Bool) :
    (accessibleRights english visual true false true = false ↔ english = true ∨ visual = true) ∧
    accessibleRights true true true true false = false := by decide +revert

def facilityOwner (owner suitable regulations : Bool) := owner && suitable && regulations
def mobileApplication (mobile geography certification : Bool) := (!mobile || geography) && certification
--@ 2195 2200 2213 2226 | 私人诊所移动设施同样须列服务地域，申请人是业主且适格仍不能免必交资料，漏项可单独成处置事由 | 州内按本规章适用，.010条件只验三项，处分非自动
theorem coverageWhileMobile (mobile : Bool) :
    (facilityOwner true true true && mobileApplication mobile false true) = !mobile ∧
    facilityOwner false true true = false := by decide +revert

def supplierRules (federal state locality : Bool) := federal && state && locality
--@ 2197 2198 2199 | 设施满足127困难豁免必要条件也不能把独立联邦供应商登记要求抹去 | 固定联邦登记另行适用，未把符合州门槛当实际获豁免
theorem separateSovereign (federal : Bool) :
    (waiverEligible true true true true true && supplierRules federal true true) = federal ∧
    waiverEligible true true true false true = false := by decide +revert

def personnel (maPhys responsibleRules interpretingRules radiography mammography : Bool) :=
  (maPhys && responsibleRules, maPhys && interpretingRules, radiography && mammography)
--@ 2201 2202 2204 | 负责与判读医师的注册委员会条件不能互代，放射技师单有一般放射资质仍不足 | 分别输入本州许可、2.07(24)(g)及(a)至(c)已核，条件独立输入不推断现实资格必能分离
theorem differentCredentials (responsible interpreting : Bool) :
    personnel true responsible interpreting true false = (responsible,interpreting,false) ∧
    personnel false true true true true = (false,false,true) := by decide +revert

def physicistCounts (semester contact facilities machines : Nat) :=
  20 ≤ semester ∧ 20 ≤ contact ∧ 1 ≤ facilities ∧ 10 ≤ machines
--@ 2203 | 医学物理师常规初始资质中20学期学时与20培训接触小时分列，受监督经历的设施数和设备数也不互代 | 排除1999年4月28日前临时规定资格路径，固定学历认证与其他要求
theorem noPoolingHours :
    physicistCounts 20 20 1 10 ∧ ¬physicistCounts 19 21 1 10 ∧ ¬physicistCounts 20 20 2 9 := by
  unfold physicistCounts
  decide

def doseAtStandard (tenths : Nat) := tenths ≤ 30
def imagingFile (initial process results checks annual : Bool) :=
  initial && process && results && checks && annual
--@ 2206 2207 2208 2209 | 法定标准体模3.0与3.1毫戈瑞分流；达基准不替代人用前验收、初始优化记录及年度评审文件 | 只验证指定4.5厘米等比例组织FDA认可体模标准，不推及个体医疗剂量
theorem measurementVsFiles (annual : Bool) :
    doseAtStandard 30 ∧ ¬doseAtStandard 31 ∧
    imagingFile true true true true annual = annual ∧ imagingFile false true true true true = false := by
  unfold doseAtStandard
  decide +revert

def imagingPrivacy (sight sound consent legalOrder : Bool) :=
  (sight && sound,consent || legalOrder)
--@ 2205 2210 | 访谈检查区须兼有视听隐私，书面授权或法院命令的资料外放门槛不会补空间欠缺 | 固定外放给第三人，授权限患者或代表，其他强制披露另核
theorem twoPrivacies (consent court : Bool) :
    imagingPrivacy true false consent court = (false,consent || court) ∧
    imagingPrivacy true true false false = (true,false) := by decide +revert

def imageRenewal (complete fees outstanding : Bool) (lead : Nat) :=
  (complete && fees && decide (60 ≤ lead), !outstanding)
--@ 2214 2215 2216 | 完件缴费提前60日待决可续行，欠指定民罚仍不得发续证，漏费则未过受理门槛 | 固定主管到期未及行动、无其他失效；不取026末句within 60推论相反期间，迟交特准另核
theorem pendingPenalty (lead : Nat) :
    (imageRenewal true true true lead = (true,false) ↔ 60 ≤ lead) ∧
    imageRenewal true false false 60 = (false,true) := by simp [imageRenewal]

def relaunch (hours : Nat) (complete pending : Bool) := hours ≤ 48 ∧ complete = true ∧ pending = true
def relocation (advance update : Nat) (immediate : Bool) := immediate = true ∧ 30 ≤ advance ∧ update ≤ 30
--@ 2217 2218 2219 | 牌照不可转让，所有权变更后完整申请48小时内才有临时效果；迁址另需立即书告和事前30日交件，文件更新事后30日 | 固定申请符合.023，修改文件以一般变动为例，非把迁址与收购时点混合
theorem oppositeDirections (days : Nat) :
    relaunch 48 true true ∧ ¬relaunch 49 true true ∧
    (relocation days days true ↔ days = 30) := by
  unfold relaunch relocation
  simp
  omega

def certifiedImaging (license inspected here suspended : Bool) := license && inspected && here && !suspended
def provisionalPeriod (months previous : Nat) := months ≤ 6 ∧ previous ≤ 1
--@ 2212 2220 2222 2225 | 临时证最多六个月可续一次，年度检查不代替同址有效检查证明，暂停令期间即使原有牌证也不得运营 | 设施原符合实质要求与批准计划，检验证限本址，暂停令已生效且尚未解除
theorem facilityAndCertificate :
    provisionalPeriod 6 1 ∧ ¬provisionalPeriod 6 2 ∧
    certifiedImaging true true false false = false ∧ certifiedImaging true true true true = false := by
  unfold provisionalPeriod
  decide

def jurisdictions (outOfState : Bool) := (!outOfState,outOfState)
def noticeDeadline (immediate : Bool) (day : Nat) := immediate = true ∧ day ≤ 30
--@ 2221 2219 | 州外判读医师触发特定违规通知时送许可州相应机关，设施须另就适用纪律程序立即书报，30日仅为外限 | 前者是主管行为，后者是持证人义务；固定外州执业并仅有该州执照、已发生所列程序
theorem separateSenders (days : Nat) :
    jurisdictions true = (false,true) ∧ jurisdictions false = (true,false) ∧
    ¬noticeDeadline false days ∧ ¬noticeDeadline true 31 := by simp [jurisdictions,noticeDeadline]

def complaintAccess (pending asked written released identifies : Bool) :=
  (pending && asked, !pending && written && released && !identifies)
def remedial (sent : Nat) (reasonable signed : Bool) := sent ≤ 10 ∧ reasonable = true ∧ signed = true
--@ 2223 2224 2227 | 可能违法投诉待查时任何人请求过程信息应给；最终报告书面请求酌给须删可识别资料，另有违法通知后十日书面计划 | 初步调查不等于已查实，补正由收件起算、固定通知合理期限及计划内容，未把请求视作必给全文
theorem publicStatus (identified : Bool) :
    complaintAccess true true false false false = (true,false) ∧
    complaintAccess false true true true identified = (false,!identified) ∧
    remedial 10 true true ∧ ¬remedial 11 true true := by unfold remedial; decide +revert

-- 同一时点两间活动房，护士甲与乙各在一间，true 表示在第二间。
def globalOnly (a b : Bool) :=
  let first := (if a then 0 else 1) + (if b then 0 else 1)
  let second := (if a then 1 else 0) + (if b then 1 else 0)
  ratio 6 (first + second)
def eachRoom (a b : Bool) := (a || b) = true ∧ (!a || !b) = true
--@ 2659 2660 | 两名护士各自可能在任一房间，逐人投影均不变；只验总数恰比逐室检查多放两人同室 | 固定两个有患者房间及两名不同合格注册护士，其他直接照护和适足性已独立满足；只比较两种检查器
theorem assignmentProjection (a b : Bool) :
    ((∃ second, globalOnly a second) ↔ (∃ second, eachRoom a second)) ∧
    ((∃ first, globalOnly first b) ↔ (∃ first, eachRoom first b)) ∧
    ((globalOnly a b ∧ ¬eachRoom a b) ↔ a = b) := by
  unfold globalOnly eachRoom ratio
  decide +revert

-- 仅在固定其他事实、不同待遇唯一原因就是来源时用配对结果检验。
def matchedDecisions (left right : Bool) := left = right
def onePerson (outcome : Bool) := ∃ other, matchedDecisions outcome other
--@ 2928 2935 | 成人日间健康服务中仅付款来源不同且结果差异完全由此引起，逐人可行性恰比配对无差别要求多放两个方向的异待遇 | 两条独立假设记录均满足照护必要性、能力及初始资料，实际付费均正常，固定客观分流、容量、顺序等，不由观测差异推定动机
theorem matchedSource (left right : Bool) :
    (onePerson left ∧ onePerson right ∧ ¬matchedDecisions left right) ↔ left ≠ right := by
  constructor
  · exact fun h => h.2.2
  · exact fun h => ⟨⟨left,rfl⟩,⟨right,rfl⟩,h⟩

def truthfulDelivery (available existsDoctor sentToPatient sentDoctor : Bool) :=
  directReport available sentToPatient sentDoctor && (!sentDoctor || existsDoctor)
--@ 2210 2211 | 始终无转介医师时，存在如实且合直接告知的发送组合；再要求致密通知原样含已寄医师这一事实陈述则组合不存在 | 模型明确发送到不存在的收件人不可行，不把真实陈述假设或条件化读法当新增法规
theorem feasibleOnlyWhenQualified (dense : Bool) :
    (∃ patient doctor, truthfulDelivery false false patient doctor = true ∧
      qualifiedNotice dense false doctor = true) ∧
    ((∃ patient doctor, truthfulDelivery false false patient doctor = true ∧
      literalNotice dense false doctor = true) ↔ dense = false) := by
  decide +revert
end MA.Health55.Health
#print axioms MA.Health55.Health.publicCalls
#print axioms MA.Health55.Health.frequencyGap
#print axioms MA.Health55.Health.certificateGap
#print axioms MA.Health55.Health.filesVersusCard
#print axioms MA.Health55.Health.separateAgreement
#print axioms MA.Health55.Health.regionalCount
#print axioms MA.Health55.Health.incumbent
#print axioms MA.Health55.Health.preferenceOnly
#print axioms MA.Health55.Health.regionalCycle
#print axioms MA.Health55.Health.extraFunding
#print axioms MA.Health55.Health.noDuplicate
#print axioms MA.Health55.Health.guardianXor
#print axioms MA.Health55.Health.humanPriority
#print axioms MA.Health55.Health.asymmetricShield
#print axioms MA.Health55.Health.qualityOrAccess
#print axioms MA.Health55.Health.ceilingError
#print axioms MA.Health55.Health.dispatchMissing
#print axioms MA.Health55.Health.noRepeat
#print axioms MA.Health55.Health.correctionClocks
#print axioms MA.Health55.Health.complaintStages
#print axioms MA.Health55.Health.extensionBound
#print axioms MA.Health55.Health.finesSeparate
#print axioms MA.Health55.Health.denialTension
#print axioms MA.Health55.Health.suspendNow
#print axioms MA.Health55.Health.refusalAndBurden
#print axioms MA.Health55.Health.inspectionAndPlan
#print axioms MA.Health55.Health.injuryFloor
#print axioms MA.Health55.Health.provisionalCap
#print axioms MA.Health55.Health.pendingDebt
#print axioms MA.Health55.Health.noAutomaticUpgrade
#print axioms MA.Health55.Health.noticeDistinct
#print axioms MA.Health55.Health.eventNotAgreement
#print axioms MA.Health55.Health.twoLocations
#print axioms MA.Health55.Health.regularException
#print axioms MA.Health55.Health.accreditationLoss
#print axioms MA.Health55.Health.ambulanceLink
#print axioms MA.Health55.Health.filedVersusPossession
#print axioms MA.Health55.Health.fixedCharge
#print axioms MA.Health55.Health.advertising
#print axioms MA.Health55.Health.driverNotClinician
#print axioms MA.Health55.Health.credentialsApart
#print axioms MA.Health55.Health.distinctWaivers
#print axioms MA.Health55.Health.dedicatedLine
#print axioms MA.Health55.Health.relayOnly
#print axioms MA.Health55.Health.twoGrounds
#print axioms MA.Health55.Health.documentationIndependent
#print axioms MA.Health55.Health.deceasedCondition
#print axioms MA.Health55.Health.regionalRoute
#print axioms MA.Health55.Health.separateDeclinations
#print axioms MA.Health55.Health.acquiredFiles
#print axioms MA.Health55.Health.unrelatedClocks
#print axioms MA.Health55.Health.catastropheText
#print axioms MA.Health55.Health.sufficientEquipment
#print axioms MA.Health55.Health.backupQueue
#print axioms MA.Health55.Health.designAndDeployment
#print axioms MA.Health55.Health.airClearance
#print axioms MA.Health55.Health.visibleToWhom
#print axioms MA.Health55.Health.hubsDoNotReplaceGarage
#print axioms MA.Health55.Health.crossRegion
#print axioms MA.Health55.Health.reviewPeriods
#print axioms MA.Health55.Health.missedSelection
#print axioms MA.Health55.Health.skillIntersection
#print axioms MA.Health55.Health.contactNotTitle
#print axioms MA.Health55.Health.differentTerms
#print axioms MA.Health55.Health.credentialTransfer
#print axioms MA.Health55.Health.twoExams
#print axioms MA.Health55.Health.lapseBoundary
#print axioms MA.Health55.Health.annualTraining
#print axioms MA.Health55.Health.trafficCliff
#print axioms MA.Health55.Health.transitionDifference
#print axioms MA.Health55.Health.blanketLimited
#print axioms MA.Health55.Health.nationalVsState
#print axioms MA.Health55.Health.twoProvisionalSystems
#print axioms MA.Health55.Health.suitabilityAndRecords
#print axioms MA.Health55.Health.pastNotEnough
#print axioms MA.Health55.Health.officerNotEnough
#print axioms MA.Health55.Health.noticeSequence
#print axioms MA.Health55.Health.declarationCeiling
#print axioms MA.Health55.Health.notificationCertificate
#print axioms MA.Health55.Health.renewalNotStartup
#print axioms MA.Health55.Health.twoStageDiversion
#print axioms MA.Health55.Health.orderAndPlan
#print axioms MA.Health55.Health.noAutomaticStay
#print axioms MA.Health55.Health.noHarm
#print axioms MA.Health55.Health.locations
#print axioms MA.Health55.Health.approvalSeparate
#print axioms MA.Health55.Health.ownerCliff
#print axioms MA.Health55.Health.leaseAndName
#print axioms MA.Health55.Health.ownershipBoundary
#print axioms MA.Health55.Health.investigationAlternatives
#print axioms MA.Health55.Health.renewalLocation
#print axioms MA.Health55.Health.citeAll
#print axioms MA.Health55.Health.ordinaryVsEmergency
#print axioms MA.Health55.Health.closureThreshold
#print axioms MA.Health55.Health.secondPath
#print axioms MA.Health55.Health.volunteerScope
#print axioms MA.Health55.Health.limitedSpace
#print axioms MA.Health55.Health.sharingLimits
#print axioms MA.Health55.Health.accessAgreement
#print axioms MA.Health55.Health.storageNotEnough
#print axioms MA.Health55.Health.aggregateMiss
#print axioms MA.Health55.Health.rightsNotice
#print axioms MA.Health55.Health.nestedReferral
#print axioms MA.Health55.Health.recordGates
#print axioms MA.Health55.Health.reportOrigins
#print axioms MA.Health55.Health.differentBillingRules
#print axioms MA.Health55.Health.twoRecipients
#print axioms MA.Health55.Health.combinedPosts
#print axioms MA.Health55.Health.onSiteException
#print axioms MA.Health55.Health.bothSupport
#print axioms MA.Health55.Health.twoPharmacyGates
#print axioms MA.Health55.Health.registrationWithoutPharmacy
#print axioms MA.Health55.Health.pharmacyCalendar
#print axioms MA.Health55.Health.emergencyReference
#print axioms MA.Health55.Health.partialContract
#print axioms MA.Health55.Health.dentalScope
#print axioms MA.Health55.Health.mammographyExtra
#print axioms MA.Health55.Health.distinctAgreements
#print axioms MA.Health55.Health.dentalFloor
#print axioms MA.Health55.Health.hostRestrictions
#print axioms MA.Health55.Health.noRecordedCrisis
#print axioms MA.Health55.Health.independentReview
#print axioms MA.Health55.Health.outreachSite
#print axioms MA.Health55.Health.dentalLicense
#print axioms MA.Health55.Health.individualList
#print axioms MA.Health55.Health.evaluationDistinct
#print axioms MA.Health55.Health.separatePersonnel
#print axioms MA.Health55.Health.graduationAnchor
#print axioms MA.Health55.Health.backupPower
#print axioms MA.Health55.Health.reviewStillDue
#print axioms MA.Health55.Health.agreementNotAuthorization
#print axioms MA.Health55.Health.speechReview
#print axioms MA.Health55.Health.screeningBoundary
#print axioms MA.Health55.Health.birthCenterInputs
#print axioms MA.Health55.Health.reportAlongsideChart
#print axioms MA.Health55.Health.birthClock
#print axioms MA.Health55.Health.birthLimits
#print axioms MA.Health55.Health.hostAndAnesthesia
#print axioms MA.Health55.Health.chiefDefect
#print axioms MA.Health55.Health.instructorDefect
#print axioms MA.Health55.Health.confirmationLimits
#print axioms MA.Health55.Health.hospitalNotPilot
#print axioms MA.Health55.Health.inpatientStart
#print axioms MA.Health55.Health.silenceAndFiling
#print axioms MA.Health55.Health.dualPosting
#print axioms MA.Health55.Health.inspectionVsInquiry
#print axioms MA.Health55.Health.postageLag
#print axioms MA.Health55.Health.calendarEnvelope
#print axioms MA.Health55.Health.provisionalContrast
#print axioms MA.Health55.Health.twoAppeals
#print axioms MA.Health55.Health.endingCare
#print axioms MA.Health55.Health.yearsIncluded
#print axioms MA.Health55.Health.hatsNotPersons
#print axioms MA.Health55.Health.electionDistinct
#print axioms MA.Health55.Health.signatureDeadline
#print axioms MA.Health55.Health.directNursing
#print axioms MA.Health55.Health.stratification
#print axioms MA.Health55.Health.baselineNotBenefit
#print axioms MA.Health55.Health.writtenNotSilence
#print axioms MA.Health55.Health.progression
#print axioms MA.Health55.Health.exerciseStaff
#print axioms MA.Health55.Health.directTesting
#print axioms MA.Health55.Health.feedback
#print axioms MA.Health55.Health.homeChoice
#print axioms MA.Health55.Health.projectNotRenewal
#print axioms MA.Health55.Health.directorAvailability
#print axioms MA.Health55.Health.callSeparate
#print axioms MA.Health55.Health.otherNurse
#print axioms MA.Health55.Health.supervisorMiscount
#print axioms MA.Health55.Health.roomDistribution
#print axioms MA.Health55.Health.vocationalAccess
#print axioms MA.Health55.Health.areaNotFungible
#print axioms MA.Health55.Health.roomVent
#print axioms MA.Health55.Health.distinctExceptions
#print axioms MA.Health55.Health.monthlyQuality
#print axioms MA.Health55.Health.electricalProof
#print axioms MA.Health55.Health.outOfState
#print axioms MA.Health55.Health.twoPractitioners
#print axioms MA.Health55.Health.evaluateNotProvide
#print axioms MA.Health55.Health.independentReports
#print axioms MA.Health55.Health.evacuationComplaint
#print axioms MA.Health55.Health.controlledGate
#print axioms MA.Health55.Health.identifierAndSecurity
#print axioms MA.Health55.Health.authorDeadline
#print axioms MA.Health55.Health.copyNotOriginal
#print axioms MA.Health55.Health.drillRecords
#print axioms MA.Health55.Health.devicesOnSite
#print axioms MA.Health55.Health.approvalPairs
#print axioms MA.Health55.Health.homeAccountability
#print axioms MA.Health55.Health.parityAndRetention
#print axioms MA.Health55.Health.publicDescription
#print axioms MA.Health55.Health.historyOnly
#print axioms MA.Health55.Health.signatureAndSite
#print axioms MA.Health55.Health.obstructionAttempt
#print axioms MA.Health55.Health.goodFaithAlone
#print axioms MA.Health55.Health.nameReturn
#print axioms MA.Health55.Health.jeopardyAndNotice
#print axioms MA.Health55.Health.endOfPeriod
#print axioms MA.Health55.Health.transferAndPosting
#print axioms MA.Health55.Health.sourceNotDebt
#print axioms MA.Health55.Health.shortClosureNotice
#print axioms MA.Health55.Health.kitchenError
#print axioms MA.Health55.Health.censusNotAttendance
#print axioms MA.Health55.Health.separateRequesters
#print axioms MA.Health55.Health.ordersNotLicense
#print axioms MA.Health55.Health.updateAfterChange
#print axioms MA.Health55.Health.safetyNotBlanket
#print axioms MA.Health55.Health.committeeMinutes
#print axioms MA.Health55.Health.noRecipient
#print axioms MA.Health55.Health.truthfulTemplate
#print axioms MA.Health55.Health.printedYetInaccessible
#print axioms MA.Health55.Health.coverageWhileMobile
#print axioms MA.Health55.Health.separateSovereign
#print axioms MA.Health55.Health.differentCredentials
#print axioms MA.Health55.Health.noPoolingHours
#print axioms MA.Health55.Health.measurementVsFiles
#print axioms MA.Health55.Health.twoPrivacies
#print axioms MA.Health55.Health.pendingPenalty
#print axioms MA.Health55.Health.oppositeDirections
#print axioms MA.Health55.Health.facilityAndCertificate
#print axioms MA.Health55.Health.separateSenders
#print axioms MA.Health55.Health.publicStatus
#print axioms MA.Health55.Health.assignmentProjection
#print axioms MA.Health55.Health.matchedSource
#print axioms MA.Health55.Health.feasibleOnlyWhenQualified
