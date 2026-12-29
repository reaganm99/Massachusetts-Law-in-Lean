import Std
namespace MA.Clinic55.Clinic
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section110C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section185A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section219
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section222
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section223
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section229
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section246
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section247
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section248
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section62R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section67G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111G/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111J/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201D/Section9
-- https://www.mass.gov/regulations/105-CMR-16400-licensure-of-substance-use-disorder-treatment-programs
-- https://www.mass.gov/regulations/105-CMR-16800-licensure-of-alcohol-and-drug-counselors
-- https://www.mass.gov/regulations/105-CMR-20000-physical-examination-of-school-children
-- https://www.mass.gov/regulations/105-CMR-20100-head-injuries-and-concussions-in-extracurricular-activities
-- https://www.mass.gov/regulations/105-CMR-20500-minimum-standards-governing-medical-records-and-the-conduct-of-physical-examinations-in-correctional-facilities
-- https://www.mass.gov/regulations/105-CMR-21000-the-administration-of-medications-in-public-and-non-public-schools
-- https://www.mass.gov/regulations/105-CMR-21500-standards-for-school-wellness-committees
-- https://www.mass.gov/regulations/105-CMR-22000-immunization-of-students-before-admission-to-school
-- https://www.mass.gov/regulations/105-CMR-22100-promoting-awareness-of-meningococcal-disease-and-vaccine
-- https://www.mass.gov/regulations/105-CMR-22200-massachusetts-immunization-information-system
-- https://www.mass.gov/regulations/105-CMR-22300-pediatric-immunization-program-assessment
-- https://www.mass.gov/regulations/105-CMR-22500-nutrition-standards-for-competitive-foods-and-beverages-in-public-schools
-- https://www.mass.gov/regulations/105-CMR-24000-criteria-for-insurance-coverage-of-bone-marrow-transplants-for-breast-cancer-patients
-- https://www.mass.gov/regulations/105-CMR-27000-blood-screening-of-newborns-for-treatable-diseases-and-disorders
-- https://www.mass.gov/regulations/105-CMR-27100-postpartum-depression-screening-and-reporting
-- https://www.mass.gov/regulations/105-CMR-43200-minimum-requirements-for-personal-flotation-devices-for-minor-children-at-municipal-and-recreational-programs-and-camps
-- https://www.mass.gov/regulations/105-CMR-44000-state-sanitary-code-chapter-vi-minimum-standards-for-developed-family-type-camp-grounds
-- https://www.mass.gov/regulations/105-CMR-44500-state-sanitary-code-chapter-vii-minimum-standards-for-bathing-beaches
-- https://www.mass.gov/regulations/105-CMR-45000-minimum-health-and-sanitation-standards-for-dys-secure-residential-facilities
-- https://www.mass.gov/regulations/105-CMR-45100-minimum-health-and-sanitation-standards-and-inspection-procedures-for-correctional-facilities

-- 105 CMR 164 第一、三、四编，分别对同类手续建模。州监所按第四编专项要求，不推断其他义务均被取代。
def applicantRoute (state specialty : Bool) :=
  (!state, state, !(specialty || state), specialty || state)
def ownership (percent : Nat) (officer : Bool) := decide (5 ≤ percent) || officer
def sworn (specialty renewal stateCommit : Bool) :=
  if specialty then renewal && !stateCommit else !renewal
--@ 2941 2943 3094 2944 3095 | 私立持指定医疗牌照者仍需项目许可，依第三编续期而非第一编初次申请条文考察披露；州机关收治§35者有特定豁免 | 固定可区分成瘾项目，非联邦或监所；仅问这两款明载宣誓要求，少数股权按5%门槛或公司职务判定，无担保权益等其他身份
theorem ownerException (share : Nat) :
    applicantRoute false true = (true,false,false,true) ∧ applicantRoute true false = (false,true,false,true) ∧
    (ownership share false && sworn true true false) = decide (5 ≤ share) ∧
    (ownership 0 true && sworn false false false) = true ∧ sworn true true true = false := by
  simp [applicantRoute,ownership,sworn]

def ordinaryRenew (days : Nat) (state fee : Bool) := decide (60 ≤ days) && (state || fee)
def prisonHold (days : Nat) (permission : Bool) := decide (0 < days) || permission
--@ 2945 3096 3133 3134 3135 | 监所批准与普通、指定持牌机构续期差恰为提前1至59日；未提前但有书面特许可另走营业分支 | 仅比较各编明文，材料完整且相关义务满足，未决、无另设标准，日按整日；书面特许不视为批准自动续期
theorem holdDifference (days : Nat) :
    ((prisonHold days false = true ∧ ordinaryRenew days false true = false) ↔
      0 < days ∧ days < 60) ∧ prisonHold 0 true = true ∧
    ordinaryRenew 60 true false = true ∧ ordinaryRenew 60 false false = false := by
  simp [prisonHold,ordinaryRenew]

def projected (plan target term times : Nat) (penal : Bool) :=
  (penal = true ∨ plan ≤ 90) ∧ target ≤ 6 ∧ term ≤ 6 ∧ times ≤ 1
--@ 2948 3099 3134 | 在整改预测与方案均合格时，三路临时批准累计两期最多十二个月；预测七月能达标则首期只发一月仍通不过 | 固定实质合规而有缺陷、善意及安全认定和有日期书面方案，普通与指定方案限90日，监所不从本款推90日，不排其他期限；非必发
theorem provisional (first second : Nat) (penal : Bool)
    (h : projected 90 6 first 0 penal) (k : projected 90 6 second 1 penal) :
    first + second ≤ 12 ∧ ¬projected 90 7 1 0 penal ∧ ¬projected 90 1 1 2 penal := by
  unfold projected at *
  simp
  omega

def quarterlyGround (special civil quarterOK : Bool) := !(special && civil) && !quarterOK
def needPass (contract proven suitable : Bool) := (contract || proven) && suitable
--@ 2946 3097 2948 3099 | 季度支付方结构报告能力负面足作不适格依据，但第三编收治§35者该评估项除外；普通签约视作需要满足仍须独立适格 | 限各款评估因素，固定普通第一编及第三编非州代理；不外推§35豁免至.511(A)或其他法律，负面不等于必拒
theorem needAndAbility (special civil suitable : Bool) :
    quarterlyGround special civil false = !(special && civil) ∧
    needPass true false suitable = suitable ∧ needPass false false suitable = false := by
  decide +revert

def accessOK (plant allRecords : Bool) (days : Nat) :=
  plant && allRecords && decide (days ≤ 5)
--@ 2947 3098 3138 | 三路检查均要求能看员工区及全部资料；即使及时提供资料也不能拒绝员工区，能进厂也不能豁免五工作日更新 | 限已准治疗区域内员工区以免外推监所可查范围，英文清晰，按最近一次服务计，拒绝进入的令状另计
theorem inspection (days : Nat) :
    accessOK false true days = false ∧ (accessOK true true days = true ↔ days ≤ 5) ∧
    accessOK true false 1 = false := by simp [accessOK]

def movedName (leadMove leadName : Nat) (sites nameApproval newDisplay : Bool) :=
  90 ≤ leadMove ∧ 90 ≤ leadName ∧ sites = true ∧ nameApproval = true ∧ newDisplay = true
--@ 2951 2952 2949 3102 3103 3100 | 普通及第三编同时迁点改名，两项均提前90日仍须逐址及改名明示事前批准并在新服务点公示现证 | 普通按.014(A)限.000持证服务，第三编按.514(A)限.511，固定初领、.015(B)其余要求、各自材料及旧址均合规，.515(B)未增写.015(B)后半，仅比较共同门槛及一新址
theorem moveBoth (days : Nat) (sites nameApproval : Bool) :
    (movedName 90 days sites nameApproval true ↔
      90 ≤ days ∧ sites = true ∧ nameApproval = true) ∧
     ¬movedName 90 90 true true false := by simp [movedName]

def ownershipChange (advance review filing : Nat) (extended circumvent : Bool) :=
  90 ≤ advance ∧ review ≤ (if extended then 120 else 90) ∧ filing ≤ 2 ∧ circumvent = false
--@ 2950 3101 | 两编转让意向提前90日，适格审查经同意获足额延期恰多30日；不延后转让发生后的两工作日申请门槛 | 分别从表格完备日和实际交割计时，假设交易在适格认定后、申请未单独获延期；规避转让不获承认
theorem transferClocks (review : Nat) :
    ((ownershipChange 90 review 2 true false ∧ ¬ownershipChange 90 review 2 false false)
      ↔ 90 < review ∧ review ≤ 120) ∧
    ¬ownershipChange 90 90 3 true false ∧ ¬ownershipChange 90 90 2 true true := by
  simp [ownershipChange]
  omega

def routineOrder (cap file day : Nat) := cap ≤ 60 ∧ file ≤ 14 ∧ day ≤ cap
def difficultPlan (finding file : Nat) := finding ≤ file ∧ file ≤ finding+14
--@ 2953 3104 3139 2954 3105 3140 | 三路通常整改令60日为上界，限30日不能第31日修；主管第10日认定不能60日修毕时特殊书面方案最迟总第24日 | 默认送达即第零日，未另指定普通申报期限，特殊款仅问该新时钟，不反推免于更早报送，监所.618(C)交叉引用照录不改
theorem twoPlanDates (day : Nat) :
    ¬routineOrder 30 14 31 ∧ ¬routineOrder 61 14 60 ∧ routineOrder 60 14 60 ∧
    (difficultPlan 10 day ↔ 10 ≤ day ∧ day ≤ 24) := by simp [routineOrder,difficultPlan]

def maxFine (agency : Bool) (due actual : Nat) :=
  if agency then 0 else 1000*(actual-due)
def contestFine (paid : Bool) (days : Nat) := !paid && decide (days ≤ 7)
--@ 2954 3105 | 两项各逾一整日上限合计两千美元；第三编州机关本项为零；按时缴款也会放弃罚款争议 | 只计单日单缺陷的可处民事上限，既不预设实际罚额也不排除其它处分，按超期仍存在的完整日，申请材料充分
theorem fineCaps (due : Nat) :
    maxFine false due (due+1) + maxFine false due (due+1) = 2000 ∧
    maxFine true due (due+1) = 0 ∧ contestFine false 7 = true ∧ contestFine true 1 = false := by
  simp [maxFine,contestFine]

def summaryBasis (danger serious : Bool) (inYear : Nat) :=
  danger || serious || decide (2 ≤ inYear)
def prisonSummary (immediate : Bool) := immediate
--@ 2955 3106 3136 | 无危险亦无严重能力减损时，十二个月内同类第二违例足作两编先停依据，但不能单凭次数触发监所即时威胁条款 | 本次数入内，不假设已决定暂停，监所另列普通事由未排除
theorem repeated (count : Nat) :
    (summaryBasis false false count ≠ prisonSummary false ↔ 2 ≤ count) ∧
    summaryBasis false true 1 = true := by simp [summaryBasis,prisonSummary]

def conviction (owner fraud violent hazard : Bool) := owner && (fraud || (violent && hazard))
--@ 2956 3107 2944 3095 | 两编持股5%者医疗补助欺诈定罪无需另证危险，针对人的暴力罪则需经营危险指征；4%普通股东不因该身份触发 | 仅I、J项，后者非经营相关罪，排除其他所有权控制、申请人等身份，结论是充分事由而非必罚
theorem convictions (hazard : Bool) :
    conviction (ownership 5 false) true false hazard = true ∧
    conviction (ownership 5 false) false true hazard = hazard ∧
    conviction (ownership 4 false) true true hazard = false := by decide +revert

def challenge (written : Bool) (days : Nat) := written && decide (days ≤ 14)
def rightsWaived (used : Bool) := (!used,!used)
--@ 2957 2958 3108 3109 3136 | 收拒续通知第14日书面请求三路仍及时，监所另移送DALA；第一编放弃听证同时丧失两重审查，第三编同结论须满足原文.020前提 | 固定第三编处分依据.019且.020适用，不把.521(B)误读为.520，不以监所即时生效推论失去请求权
theorem reviewFork (days : Nat) :
    (rightsWaived (challenge true days) = (true,true) ↔ 14 < days) ∧
    challenge true 14 = true ∧ challenge false 1 = false := by
  simp [rightsWaived,challenge]

def waiver (inScope hardship measures safe capacity writing : Bool) :=
  inScope && hardship && measures && safe && capacity && writing
--@ 2960 3111 3142 | 已有困难及合格补偿措施且安全，仍需服务能力不受限及书证；第三编.100至.500范围与监所.600不能互套 | 固定第一编.000内，另两路逐编核适用范围，已实质符合意旨，仅许可机关作书面认定的必要项，非自动豁免
theorem waiverScope (capacity writing : Bool) :
    waiver true true true true capacity writing = (capacity && writing) ∧
    waiver false true true true capacity writing = false := by decide +revert

def actionTimely (special : Bool) (cal work : Nat) := if special then cal ≤ 1 else work ≤ 1
--@ 2966 3113 3141 | 周五诉讼下周一报，第一编可能及时、第三编及监所逾期；差集恰为已过一个日历日但未过一个工作日 | 固定影响持续运营或关联服务的民诉，普通周末，启动日不计、无顺延，未断言实际个案有此事实
theorem calendarDifference (cal work : Nat) :
    ((actionTimely false cal work ∧ ¬actionTimely true cal work) ↔
      1 < cal ∧ work ≤ 1) ∧ actionTimely false 3 1 ∧ ¬actionTimely true 3 1 := by
  simp [actionTimely,and_comm]

def interruption (notify continuity secure written : Bool) (days : Nat) :=
  notify && continuity && secure && written && decide (days ≤ 5)
--@ 2966 3113 3141 3004 3130 | 项目发现危险即时上报不能替代主管认定中断后的书面恢复或转移计划；监所.620(D)直接转.086 | 固定各路均已即时报告且卫生部门已认中断，安全保管或经授权安全转移并入secure，时钟自中断起
theorem afterDanger (day : Nat) :
    (interruption true true true true day = true ↔ day ≤ 5) ∧
    interruption true true true false 0 = false ∧ interruption true false true true 1 = false := by
  simp [interruption]

def endProgram (waived oral written referral : Bool) (lead : Nat) :=
  (waived || decide (90 ≤ lead)) && oral && written && referral
def temporary (plan prior : Bool) := plan && prior
--@ 3005 3131 3141 | 有权者豁免90日初始通知时间不当然免双渠道通知与转介计划，三编临时关停另须全员延续方案与事先批准 | 永久限第一编及第三编直接服务、自愿整项目关闭、全部受众与病历记载已控，.587(A)转.087(D)按原文保留；监所仅比临时项
theorem closing (written referral : Bool) :
    endProgram true true written referral 89 = (written && referral) ∧
    endProgram false true true true 89 = false ∧ temporary true false = false ∧
    temporary false true = false := by decide +revert

def board (away localResident approvedBudget reviewed : Bool) :=
  (!away || localResident) && approvedBudget && reviewed
--@ 2961 2963 2968 | 州外治理机构有本地代表咨询板仍须预算获批留证且年度评估计划经治理机构共审；州内无额外本地板触发 | 固定其他组织和年度计划内容，咨询板含本州居民且在本州，评估计划共审与预算批准不同
theorem advisory (approved reviewed : Bool) :
    board true true approved reviewed = (approved && reviewed) ∧
    board true false true true = false ∧ board false false true true = true := by decide +revert

def documented (subject maintained evidence service administration : Bool) :=
  (!subject || (maintained && evidence)) && service && administration
--@ 2962 2964 | 未受认证要求者仍须持有覆盖全部行政点与服务点的适用保险证据，受认证者仅获认证不交证明不足 | 固定工伤险法适用，责任险及其他适用险种按每点合并
theorem evidenceGap (admin : Bool) :
    documented false false false true admin = admin ∧
    documented true true false true admin = false := by decide +revert

def agreement (signed bound referral direct : Bool) (interval : Nat) :=
  signed && bound && (!direct || referral) && decide (interval ≤ 5)
def outsourced (inHouse byAgreement : Bool) := inHouse || byAgreement
--@ 2965 3112 3137 | 第一、三编协议五年续签且受保密条件约束，直接对患者服务另须写转介与治疗方案复核方法；监所个案管理可自行或经协议 | 固定服务列明，签名指双方；监所仅用.612允许的外包选项，不强套前两编协议条款
theorem serviceContract (direct : Bool) :
    agreement true true false direct 5 = !direct ∧ agreement true true true direct 6 = false ∧
    outsourced false true = true ∧ outsourced false false = false := by decide +revert

def adBar (mislead pressure cure superior backed : Bool) :=
  mislead || pressure || cure || (superior && !backed)
--@ 2967 3114 | 普通及第三编广告就算能证优越仍禁保证治愈；无其他因素时优越宣称只在不能证实时被该支命中 | 不从否定四项推出合法
theorem guarantee (backed : Bool) :
    adBar false false true true backed = true ∧
    adBar false false false true backed = !backed := by decide +revert

def equalAccess (status medicaid satellite policy : Bool) :=
  !status && !medicaid && satellite && policy
--@ 2969 3115 2970 | 两编卫星服务点无障碍与反歧视义务并存，第一编即使落实书面平等政策也不能掩盖针对残障或Medicaid的歧视 | 两编共同实质项另加普通项目政策，固定其他类别均无歧视，status为已认定残障歧视，未将身份本身作违规
theorem parallelBar (status medicaid : Bool) :
    (equalAccess status medicaid true true = false ↔ status = true ∨ medicaid = true) ∧
    equalAccess false false false true = false ∧ equalAccess false false true false = false := by
  decide +revert

def disclosure (state federal hipaaApplies hipaaOK : Bool) :=
  state && federal && (!hipaaApplies || hipaaOK)
def reporting (requested updated timely : Bool) := requested && updated && timely
--@ 2959 3110 3002 3129 3144 | 第一、三编管理信息及时上报及申请授权不推出可提供个人资料；三路保密均保留HIPAA适用前提 | 仅审查法定合规门槛，州法、其他联邦法含适用Part 2另给，不认定个别数据受哪一法及是否已获授权，监所只比保密
theorem reportingNotRelease (applies : Bool) :
    reporting true true true = true ∧ disclosure true true applies false = !applies ∧
    disclosure false true applies true = false := by decide +revert

def currentRecord (special coordination : Bool) (work : Nat) :=
  decide (work ≤ 5) && (!special || coordination)
--@ 3128 3143 3137 | 末次接触后五工作日是指定项目及监所分别建档更新上限，指定项目须载协调情况，监所拒绝向接收方披露亦须另记 | 监所.624不含协调字样不等于无记录要求，.612(E)拒绝情形另验
theorem records (day : Nat) (refusalLogged : Bool) :
    currentRecord true false day = false ∧
    ((currentRecord false false day && refusalLogged) = true ↔ day ≤ 5 ∧ refusalLogged = true) := by
  simp [currentRecord]

def hiring (nonEnglish total youngest : Nat) :=
  (decide (total < nonEnglish*2), decide (youngest < 18))
def adolescentTeam (credits years : Nat) (custody : Bool) :=
  5 ≤ credits ∧ 2 ≤ years ∧ custody = true
--@ 2971 3000 3127 | 社区非英语母语恰半不触发招聘努力，但仅服务一名17岁也触发普通志愿者DCF同意要求；两编青少年服务另验五学分与两年经验 | 仅普通项目及第三编直接服务，固定17岁非特殊豁免，经验指硕士后相应人群高级临床督导，监护状态已判定，努力非招聘结果
theorem minorTeam (years : Nat) :
    hiring 50 100 17 = (false,true) ∧ hiring 51 100 18 = (true,false) ∧
    (adolescentTeam 5 years true ↔ 2 ≤ years) ∧ ¬adolescentTeam 4 years true := by
  simp [hiring,adolescentTeam]

def coordinatorFile (salary performance specialized trainingEvidence : Bool) :=
  salary && performance && specialized && trainingEvidence
--@ 2972 2973 2974 | 平等服务协调职责虽可并入他岗，仍需薪酬区间、年度考绩及指定培训，个人档案还须有在职培训证据 | 固定该职工身份，普通在职培训与协调员专项培训分开
theorem mixedRole (specific proof : Bool) :
    coordinatorFile true true specific proof = (specific && proof) ∧
    coordinatorFile false true true true = false ∧ coordinatorFile true false true true = false := by
  decide +revert

def trainingYear (jan feb : Nat) (available evidence : Bool) :=
  0 < jan ∧ 0 < feb ∧ available = true ∧ evidence = true
--@ 3116 3117 2973 | 第三编直接提供者备妥可查临时人员督导政策与培训记录，仍不能以一月排两次替代二月排课；普通项目月安排同理 | 固定余十个月各一次，记录含主题、日期、时长及出席，限计划排课而非个人每场出席率
theorem monthlyNotTotal (jan feb : Nat) (total : jan+feb = 2) :
    (trainingYear jan feb true true ↔ jan = 1 ∧ feb = 1) ∧ ¬trainingYear 1 1 false true := by
  simp [trainingYear]
  omega

def staffed (paid required : Nat) (director designee contact : Bool) :=
  required ≤ paid ∧ (director = true ∨ (designee = true ∧ contact = true))
--@ 2975 2976 3118 | 普通项目志愿者不能填付薪缺口，第三编同有足额付薪门槛；营业时主任缺席且已指派合格代理仍需紧急联络资料 | 所需付薪数由病情及服务外给，未自造法定定员；假设另有一志愿者
theorem paidFloor (n : Nat) (contact : Bool) :
    ¬staffed n (n+1) true true true ∧ (staffed n n false true contact ↔ contact = true) := by
  simp [staffed]

def building (key tool external docs valid : Bool) :=
  (key || tool) && external && docs && valid
--@ 2977 2982 2978 | 厕门紧急专用工具可替主钥匙，仍须能外开，并保持现场检查资料及有效证书 | 单间有锁厕所，工具可应急开锁，证书与资料分别检查
theorem lockedDoor (tool docs : Bool) :
    building false tool true docs true = (tool && docs) ∧
    building true false false true true = false ∧ building true false true true false = false := by
  decide +revert

def housekeeping (substitute locked metal : Bool) := !substitute && locked && metal
--@ 2979 2980 | 住宅康复可要求轻家务但不得替代专人，获准储放又属有毒的易燃品同时要求金属柜及上锁储区 | 固定非违禁清洁品、其余消防条件另给，不把可储放视为普遍许可
theorem twoStorageRules (locked metal : Bool) :
    housekeeping false locked metal = (locked && metal) ∧ housekeeping true true true = false := by
  decide +revert

def tobaccoRule (program transport areas times : Bool) := (program || transport,areas || times)
--@ 2981 | 接送患者时私车也在禁用范围；室外专区区分人员可用时段替代空间 | 固定非急性住宅中心、室外区已设且远离主入口，私车空驶不推出允许吸烟
theorem sharedVehicle (program times : Bool) :
    tobaccoRule program true false times = (true,times) ∧
    tobaccoRule false false true false = (false,true) := by decide +revert

def hearingAccess (flash approved relayTraining : Bool) := flash && approved && relayTraining
--@ 2982 2983 | 采用其他获准电话技术也不能省接听人员中继培训或厕所的闪光警报 | 固定替代通信技术获准及适用培训另足，其他无障碍条件另核
theorem visualAlarm (flash trained : Bool) :
    hearingAccess flash true trained = (flash && trained) ∧ hearingAccess true false true = false := by
  decide +revert

def kits (a b : Nat) := 1 ≤ a ∧ 1 ≤ b
--@ 2984 | 现场仅两套达标急救箱时必须A、B各一，两个同类均不足 | 固定ANSI Z308.1-2015合格且可用，不涉具体处理程序
theorem kitTypes (a b : Nat) (two : a+b = 2) :
    kits a b ↔ a = 1 ∧ b = 1 := by unfold kits; omega

def childVisit (age : Nat) (restricted outside : Bool) :=
  (decide (age < 6) && !(restricted && outside), decide (age < 2))
--@ 2985 | 允许过夜的一岁儿童在限制进入的专用区外可缩小A款设施适用面，但不能藉此取消C款不得与父母同睡；两岁仍触发低龄设施条件 | 只比A款8项额外设施覆盖地点及C款禁同睡；儿童实际留在专用区，outside为被查场地
theorem siteException :
    childVisit 1 true true = (false,true) ∧ childVisit 2 true false = (true,false) ∧
    childVisit 6 false false = (false,false) := by decide

def investigation (root : Bool) (days : Nat) := root && decide (days ≤ 10)
--@ 2986 2966 | 设施内其余严重事件第六工作日完成根因调查仍不能挽救迟报，两个窗口差恰为第六至十工作日 | 固定非即时报告类且触发内部调查、发生当日已知、无特准、同日送报告与完成调查
theorem incidentGap (days : Nat) :
    ((investigation true days = true ∧ ¬days ≤ 5) ↔ 6 ≤ days ∧ days ≤ 10) ∧
    investigation false 1 = false := by
  simp [investigation]
  omega

def command (written allHazards backup eachShift : Bool) :=
  written && allHazards && backup && eachShift
--@ 2987 2976 | 全灾种书面计划与每班指定应急响应人员不能互替，还须列高层不在的接替次序 | 仅第一编，急救职责另核
theorem commandChain (backup shift : Bool) :
    command true true backup shift = (backup && shift) ∧ command true false true true = false := by
  decide +revert

def priorBar (withdraw relapse grievance : Bool) :=
  withdraw || relapse || grievance
def refusalGround (required refused logged : Bool) := required && refused && logged
--@ 2988 3119 | 两编只因逆医嘱退出、复发或申诉之一拒绝重入均被禁止；误将三项并取漏掉三个单因案，拒提供评估必要信息另须日志 | 第三编排除州机关§35例外，理由为唯一动因，假定床位充足，不从无单因禁令反推必须接收
theorem readmissionReasons (a b c : Bool)
    (single : (a && b) = false ∧ (b && c) = false ∧ (a && c) = false) :
    ((priorBar a b c ≠ (a && b && c)) ↔ a = true ∨ b = true ∨ c = true) ∧
    refusalGround true true false = false ∧ refusalGround true true true = true := by
  cases a <;> cases b <;> cases c <;> simp_all [priorBar,refusalGround]

def manualChange (inserted distributed : Bool) := inserted && distributed
def intake (oriented recorded included : Bool) := oriented && recorded && included
--@ 2989 2999 | 返院仍须介绍并在临床档留书证，手册含介绍材料不够；改动已分发未编入手册仍未达到生效门槛 | 限第一编，已分发按B款，签收留存另计，未从满足两项推断其他效力要件
theorem noticeAndRecord (orient record : Bool) :
    intake orient record true = (orient && record) ∧ manualChange false true = false ∧
    manualChange true false = false := by decide +revert

def comprehensive (assessment plan : Nat) (signed : Bool) := assessment < plan ∧ signed = true
--@ 2990 2991 3120 3121 | 两编评估须先于全面方案，载明患者签字同意不能补正先出方案 | 固定第三编直接服务，全面服务及个别治疗计划为同一文件，Nat为严格事件序号
theorem assessmentFirst (assess plan : Nat) :
    (¬comprehensive assess plan true ↔ plan ≤ assess) ∧
    ¬comprehensive 1 2 false := by simp [comprehensive]

def caseManagement (direct validContract authorized priorSigned : Bool) :=
  (direct || validContract) && authorized && priorSigned
--@ 2992 3003 | 以发送记录更新基层医生且同时转院，合格外包不能替代特定授权及转出前签署同意 | 固定第一编，记录随人转、两种授权范围独立核验，可在同一文件中；不把传记录当唯一更新方式
theorem recordTransfer (provider consent : Bool) :
    caseManagement false true provider consent = (provider && consent) ∧
    caseManagement true false true false = false := by decide +revert

def retentionFloor (hospital : Bool) := if hospital then 20 else 7
--@ 3003 | 关停时未转出记录，仅按七年一般期会在第七至未满二十周年区间过早放行医院病历 | 比较.085(A)与(B)文本，固定确属§51医院病历、相同终诊与终止日、无更长期；另有§70通知与关停保存义务，不判定可销毁
theorem premature (years : Nat) :
    ((retentionFloor false ≤ years ∧ ¬retentionFloor true ≤ years) ↔
      7 ≤ years ∧ years < 20) := by simp [retentionFloor]

def prematureNotice (reasons grievance before : Bool) := reasons && grievance && before
def hearingOfficer (inFacts initiator supervised expert : Bool) :=
  !(inFacts || initiator || supervised) && expert
--@ 2993 3123 2998 3126 | 非紧急强制终止应预先通知理由与申诉权，听证人未参与事实也未作决定但受涉案人管辖仍不合格 | 第三编.575(A)转.080按字面，另按.580核相同要求；固定直接服务及争议已提，不推必须中止
theorem indirectBias (supervised : Bool) :
    prematureNotice true true false = false ∧
    hearingOfficer false false supervised true = !supervised ∧
    hearingOfficer false true false true = false := by decide +revert

def terminationRights (committed readsEnglish : Bool) :=
  (!committed,!committed,true,!readsEnglish)
--@ 2996 2997 3125 | §35受治者虽不享本款随时退出且第一编约束禁令设例外，两编仍保障申诉并为不能读英文者提供翻译 | 四分量依次为退出保障、.078(D)政策禁令、申诉权、翻译触发；不从例外推出约束授权，第三编仅比权益
theorem rightsSurvive (reads : Bool) :
    terminationRights true reads = (false,false,true,!reads) ∧
    terminationRights false false = (true,true,true,true) := by decide +revert

def refusal (declines noted : Bool) := !declines || noted
def contact (allowed noted : Bool) := allowed && noted
--@ 2994 3124 2995 | 两编拒绝后续服务须入档，第一编即使已记录拒绝也不能替代离院联系的同意记录 | 仅举第一编计划主动随访，其他联系依据排除，不推拒绝服务等于拒绝联系
theorem followup (allowed noted : Bool) :
    (refusal true true && contact allowed noted) = (allowed && noted) ∧
    refusal true false = false := by decide +revert

def innovation (written need evidence : Bool) (components : Nat) :=
  written && need && evidence && decide (1 ≤ components)
--@ 3006 | 特别创新服务即使覆盖弱势需要且有实证也须至少一个第二编组件并先获书面批准 | 固定其他申请条件，模型为实施必要门槛，未推必批
theorem projectGate (components : Nat) :
    (innovation true true true components = true ↔ 0 < components) ∧
    innovation false true true 1 = false := by simp [innovation]; omega

-- 第二编，各级服务在设施、时间与程序上分别设限。
def extraLevel (staff services federallyCertified extraOTP : Bool) :=
  staff && services && (!federallyCertified || extraOTP)
--@ 3008 3017 3021 | 降低服务强度不当然合格；戒断服务附加人员和项目须齐，戒断及临床稳定服务的联邦认证者另加OTP编要求 | 固定已能供较高强度、降至适用项目的情形，.151仅支持临床稳定服务适用分支，不推自动扩大执照
theorem acuityChange (staff services : Bool) :
    extraLevel staff services false false = (staff && services) ∧
    extraLevel true true true false = false := by decide +revert

def quarter (beds people : Nat) (dining : Bool) :=
  people ≤ 6 ∧ people ≤ beds ∧ dining = false
def diet (meals archiveMonths : Nat) := meals = 3 ∧ 3 ≤ archiveMonths
--@ 3009 3010 | 24小时服务的错峰就餐许可不能让餐厅兼寝室；六人六床可过人数门槛但七床七人不行，每日三餐仍须保留三个月菜单 | 仅普通寝区人数、独床与用途，餐点适时及所列其他要求满足，三餐不含点心
theorem mealSpace :
    quarter 6 6 false ∧ ¬quarter 7 7 false ∧ ¬quarter 2 2 true ∧
    diet 3 3 ∧ ¬diet 3 2 := by unfold quarter diet; decide

def custody (locked designated posted valuablesSafe : Bool) :=
  locked && designated && posted && valuablesSafe
--@ 3011 3012 | 允许带入贵重物品并锁存，不能替代药柜限定指定人员及张贴岗位名称 | 固定医学管理或监测型、两类存放均发生；不假设两柜可共用
theorem valuables (designated posted : Bool) :
    custody true designated posted true = (designated && posted) ∧
    custody true true true false = false := by decide +revert

def qsoa (asNeeded agreement : Bool) := !asNeeded || agreement
def deathRecord (emergency agency efforts logged : Bool) := emergency && agency && efforts && logged
--@ 3013 3014 2966 | 已有应急服务协议不能代替项目内死亡时即时通知911和主管部门及合理联系和书面记录 | 固定医学管理或监测型，现场知悉当前患者死亡、其他报告合规，紧急联系人只要求合理努力
theorem notificationChain (agency logged : Bool) :
    (qsoa true true && deathRecord true agency true logged) = (agency && logged) ∧
    qsoa true false = false ∧ deathRecord false true true true = false := by decide +revert

def serviceDay (programHours reviews : Nat) := 4 ≤ programHours ∧ 1 ≤ reviews
def sevenDayOpen (hours : Nat) := hours = 24
--@ 3015 3018 3022 | 两种24小时服务中已获参与许可的患者每日四小时项目与每次住留一次团队复核，不能把四小时当接收服务开门长度 | 固定获准后完整日、其余日在内均开24小时，仅比该日和该次住留总复核次数
theorem openVersusPatient (reviews : Nat) :
    (serviceDay 4 reviews ↔ 0 < reviews) ∧ ¬sevenDayOpen 4 ∧ sevenDayOpen 24 ∧
    ¬serviceDay 3 2 := by simp [serviceDay,sevenDayOpen]; omega

def withdrawalFloor (s1 s2 s3 : Nat) := 8 ≤ s1 ∧ 8 ≤ s2 ∧ 8 ≤ s3
def stabilizationFloor (hours : Nat) := 4 ≤ hours
--@ 3019 3023 | 同一组三个互不重叠的八小时班，戒断项目每班八小时现场持证护理推出临床稳定项目每日四小时这一单项，反向不成立 | 成人、七日均满足、无追加病情门槛，班内为覆盖小时而非累计人时，不推两类人员资格可互换
theorem shiftNotDay (s1 s2 s3 : Nat) (h : withdrawalFloor s1 s2 s3) :
    stabilizationFloor (s1+s2+s3) ∧ stabilizationFloor 4 ∧ ¬withdrawalFloor 4 0 0 := by
  unfold withdrawalFloor stabilizationFloor at *
  omega

def outpatient (remote appropriate federal staff services : Bool) :=
  (!remote || (appropriate && federal)) && staff && services
def mentalHealth (clinicProgram clinicStaff : Bool) := clinicProgram && clinicStaff
--@ 3024 3025 3048 | 新增门诊精神健康服务即使适宜远程且符合联邦指引也要满足新增类别一般要求与140项目及人员标准 | 固定.005定义及其他适用项，不将远程选项读作替代人员许可
theorem remoteCare (program staff : Bool) :
    (outpatient true true true true true && mentalHealth program staff) = (program && staff) ∧
    outpatient true true false true true = false ∧ outpatient true true true false true = false := by
  decide +revert

def therapyMix (individual group couples family : Bool) :=
  individual && group && couples && family
--@ 3026 | 门诊咨询全交合格服务组织不足，个人与团体须直接，伴侣与家庭可经协议 | 限C款，前两量表直接提供，后两量含协议
theorem delegatedCounseling (indiv group : Bool) :
    therapyMix indiv group true true = (indiv && group) ∧ therapyMix false false true true = false := by
  decide +revert

def ambulatory (openHours patientHours : Nat) (onSite : Bool) :=
  4 ≤ openHours ∧ 9 ≤ patientHours ∧ onSite = true
--@ 3028 3029 3030 3031 | 门诊戒断每周七天可收治且最短开四小时不代患者周九小时项目要求或营业时现场合格人员 | 固定获准参与的整周，开门取每日最小值，现场指B(3)所列备选岗位之一全程，其他人员另核
theorem sevenDays (week : Nat) :
    (ambulatory 4 week true ↔ 9 ≤ week) ∧ ¬ambulatory 3 10 true ∧ ¬ambulatory 4 9 false := by
  simp [ambulatory]

def firstReferral (age : Nat) (court registry : Bool) := court || (registry && decide (age < 21))
def groupAccess (evening weekend : Bool) := evening || weekend
--@ 3032 3033 3034 | 驾驶初犯教育无诊断也可由法院转介，登记官一路限未满21；已有日夜可及安排时周末小组可满足附加选项 | 固定§24P有效转介、其他条件满足；年龄另触发发育评估，未以周末替代一般日夜课程可及性
theorem drivingRoute (age : Nat) :
    firstReferral age true false = true ∧
    (firstReferral age false true = true ↔ age < 21) ∧
    groupAccess false true = true ∧ groupAccess false false = false := by
  simp [firstReferral,groupAccess]

def secondEntry (completed waiting : Bool) := completed || waiting
def complianceReport (lead : Nat) (confidential : Bool) := lead = 30 ∧ confidential = true
--@ 3035 3036 3002 | 再犯后续项目等候14日住宅项目安置也可进入，裁判后一年门诊期末前30日完整评估仍须合保密法 | 评估按指定日而非宽限推断，未断言更早提交效果；固定定期报告另足
theorem waitingSlot (confidential : Bool) :
    secondEntry false true = true ∧ secondEntry false false = false ∧
    (complianceReport 30 confidential ↔ confidential = true) ∧
    ¬complianceReport 29 true := by simp [secondEntry,complianceReport]

def dayCare (days minutes : Nat) := 3 ≤ days ∧ days ≤ 7 ∧ 210 ≤ minutes
--@ 3037 3038 3039 | 日间项目三日各三小时半达到两个时间文本的共同下界；两日各六小时周总更大仍不足 | 固定首诊认定适宜及需求相符，分钟为每日最短时长，.232列3.5与.234明示至少3.5只取必要下界
theorem concentration :
    dayCare 3 210 ∧ 3 * 210 < 2 * 360 ∧ ¬dayCare 2 360 ∧ ¬dayCare 7 209 := by
  unfold dayCare
  decide

def accessWeek (days weeks extra : Nat) (staff screened : Bool) :=
  6 ≤ days ∧ weeks = 52 ∧ 7 ≤ extra ∧ staff = true ∧ screened = true
--@ 3040 3041 3042 3043 | 针灸项目全年52周每周六天仍须常规时段外至少七小时、全营业时间有人员在场及入项前筛查 | 限入项者、固定早晨及无需预约可及性，常规为周一至五9至17点，不涉筛查细则
theorem nonstandardHours (extra : Nat) :
    (accessWeek 6 52 extra true true ↔ 7 ≤ extra) ∧
    ¬accessWeek 6 52 7 false true ∧ ¬accessWeek 6 52 7 true false := by simp [accessWeek]

def officeConsent (signed copied spoken : Bool) := signed && copied && spoken
def safeguards (initial periodic sole expel : Bool) := initial && periodic && !(sole || expel)
--@ 3044 3045 3046 3047 | 办公室项目签字并交副本仍需口头告知，初次及定期处方审查俱全也不可单凭筛查结果决定诊疗或借此强迫退出 | 固定成年人自愿、MassPAT审查、其余计划要求合规，仅列记录与权利规则
theorem oralNotice (spoken sole expel : Bool) :
    officeConsent true true spoken = spoken ∧ safeguards true true sole expel = !(sole || expel) ∧
    safeguards true false false false = false := by decide +revert

-- 2024 联邦修订与麻州特定整类豁免，不作个案诊疗判断。
def otpCovered (office : Bool) := !office
def otpQualified (cert accreditation registration : Bool) := cert && accreditation && registration
--@ 3049 3050 3051 3044 | 单纯受.250许可的办公室项目排除于.301通用引入；普通OTP只有SAMHSA认证不足替代认可组织认证及登记 | 固定完全营业期、无临时许可、非混合项目；只比.301的直接适用，不排.255等专门引文
theorem officeExclusion (accredited registered : Bool) :
    otpCovered true = false ∧ otpCovered false = true ∧
    otpQualified true accredited registered = (accredited && registered) := by decide +revert

def priorGate (age count : Nat) (pregnant : Bool) :=
  decide (18 ≤ age) || decide (2 ≤ count) || pregnant
def combined (age count : Nat) (pregnant other federalReform stateWaived : Bool) :=
  other && (federalReform || decide (18 ≤ age) || decide (2 ≤ count)) &&
    (stateWaived || priorGate age count pregnant)
--@ 3056 3050 3049 | 非妊娠且两法对合格经历认定相同，单独撤联邦两次门槛仍保留州门槛，对任意年龄、次数和其他条件都不改此准入结果 | .307(A)及2023版42 CFR 8.12(e)(2)共同门槛实验，单改联邦是假设，其他条件固定相同，非改革全效
theorem federalAlone (age count : Nat) (other : Bool) :
    combined age count false other false false = combined age count false other true false := by
  simp [combined,priorGate]

--@ 3056 3050 | 联邦新规则已适用时再落实州.307(A)豁免，变化域恰为其余条件足、未满18岁、12个月内合格经历不足两次且未妊娠 | 固定双重资质、BSAS 2024-04-04备忘录第1及8页豁免适用，次数仅指有记录且符合本条的失败经历，未声称豁免替代同意等资格
theorem waiverDelta (age count : Nat) (pregnant other : Bool) :
    (combined age count pregnant other true false ≠ combined age count pregnant other true true) ↔
      other = true ∧ age < 18 ∧ count < 2 ∧ pregnant = false := by
  cases other <;> cases pregnant <;> simp [combined,priorGate] <;> omega

--@ 3056 | 同一17岁、一次且其余条件足，非妊娠者走双层撤除才有变化，妊娠支项会破坏单撤不变性 | 纯粹比较两项经历门槛，非真实申请，无联邦另行个案豁免，仅列必要项
theorem boundarySeventeen :
    combined 17 1 false true false false = false ∧
    combined 17 1 false true true false = false ∧
    combined 17 1 false true true true = true ∧
    combined 17 1 true true false false = false ∧
    combined 17 1 true true true false = true := by decide

def withdrawalHistory (count : Nat) (waived : Bool) :=
  waived || decide (count < 2)
--@ 3055 3056 | 非妊娠未成年人在两种历史项目的次数支项上恰相反；BSAS分别豁免后这两项不再按次数区分 | 仅同一12个月内既属有记录短期退出失败又属监督退出失败、无其他可计经历；两种服务与结果各异，不构成矛盾，周间隔等独立处理
theorem separatePrograms (age count : Nat) (minor : age < 18) :
    (priorGate age count false = !(withdrawalHistory count false)) ∧
    withdrawalHistory count true = true ∧ combined age count false true true true = true := by
  simp [priorGate,withdrawalHistory,combined, Nat.not_le.mpr minor]
  by_cases h : count < 2
  · simp [h,Nat.not_le.mpr h]
  · simp [h,Nat.le_of_not_gt h]

def weeks (count : Nat) (waited : Bool) := count < 2 ∧ waited = true
--@ 3055 | 旧.306(A)(4)及(5)中一次失败但未满一周与满一周已有两次均不过；两项共同豁免的变化域为次数或间隔任一不合 | 固定双资质及州备忘录第7页豁免在适用中，仅旧项，不涉及新的临床适宜性判断；无既往者将waited置真
theorem waiverUnion (count : Nat) (waited : Bool) :
    (¬weeks count waited ↔ 2 ≤ count ∨ waited = false) ∧
    ¬weeks 1 false ∧ ¬weeks 2 true := by
  cases waited <;> simp [weeks] <;> omega

def cessationOTP (lead : Nat) (general special plan : Bool) :=
  90 ≤ lead ∧ general = true ∧ special = true ∧ plan = true
--@ 3053 3005 | 停止有发药的OTP即使提前90日向一般对象通知，若未另向州主管书面通知并附库存方案仍不足 | 固定永久关闭、无时间豁免，同份文书可兼具不同要件，库存方案审批另核
theorem extraNotice (authority plan : Bool) :
    (cessationOTP 90 true authority plan ↔ authority = true ∧ plan = true) ∧
    ¬cessationOTP 89 true true true := by simp [cessationOTP]

def registry (director : Bool) (others consent query : Nat) :=
  director = true ∧ 2 ≤ others ∧ consent < query
def inspectionAccess (authority dea records : Bool) := authority && dea && records
--@ 3052 3054 | 无预告监管检查权限不能代替发起中央登记查询前患者书面同意；主任外再需至少两名员工获权受训 | 第三编医院OTP库存及记录检查，序号为事件先后，非登记系统查询的监管例外另论
theorem beforeInquiry (n : Nat) :
    inspectionAccess true true true = true ∧
    (registry true n 1 2 ↔ 2 ≤ n) ∧ ¬registry true n 2 1 ∧ inspectionAccess true true false = false := by
  simp [registry,inspectionAccess]

def unitReferral (ready continued : Bool) := ready && continued
def controls (written director manager : Bool) := written && director && manager
--@ 3057 3058 3059 | 转介单元有评估人员设备不能替代原OTP服务延续，防篡改书面流程不能替代转用管制计划指定两职责任 | 固定职责虽可由一人兼任但医疗主任与行政负责人两职均须明确，其他措施另核
theorem separateControls (continued assigned : Bool) :
    unitReferral true continued = continued ∧ controls true true assigned = assigned ∧
    controls false true true = false := by decide +revert

def urgentGround (danger medical processOK : Bool) := (danger || medical) && processOK
def bureauClock (emergency : Bool) (work : Nat) := work ≤ if emergency then 1 else 10
--@ 3060 3061 | 同为齐件后第二工作日决定，紧急逾期、非紧急未逾；紧急事由中的身体危险与严重医疗风险二择一仍须程序 | 仅.311(A)两位相应负责人作合理认定、后续条件独立，.312(A)自双方材料及完整记录收到起，不擅改.311(A)(6)内部指向
theorem appealCalendar (work : Nat) (danger medical : Bool) :
    ((bureauClock false work ∧ ¬bureauClock true work) ↔ 1 < work ∧ work ≤ 10) ∧
    urgentGround danger medical true = (danger || medical) ∧
    urgentGround true false false = false := by
  simp [bureauClock,urgentGround,and_comm]

def stay (days : Nat) (emergency written provider patient : Bool) :=
  decide (days ≤ 3) && !emergency && written && !(provider && patient)
--@ 3061 | 非紧急书面申诉及时且决定未双送达时仍禁终止，第三工作日仅机构收到不能放行 | 固定收到不利决定起、理由已列且材料按规定提供，仅C款，迟提不推出必可终止
theorem doubleReceipt (days : Nat) (patient : Bool) :
    (stay days false true true patient = true ↔ days ≤ 3 ∧ patient = false) ∧
    stay 3 false true true false = true ∧ stay 4 false true false false = false := by simp [stay]

def directorTraining (experience : Bool) (hours : Nat) := experience || decide (40 ≤ hours)
def severeWeather (policy compliance recorded : Bool) := policy && compliance && recorded
--@ 3062 3064 2970 | 医疗主任无所列临床经验时40小时合格继续教育达本项，严重天气政策及履行仍需逐患者留档 | 固定医师与其他资格已足，第一编适用，联邦连续服务标准由外部判定
theorem continuity (h : Nat) :
    (directorTraining false h = true ↔ 40 ≤ h) ∧ directorTraining true 0 = true ∧
    severeWeather true true false = false := by simp [directorTraining,severeWeather]

def weekOTP (days : Nat) (outside : Bool) := 6 ≤ days ∧ outside = true
--@ 3063 3013 3065 | OTP六天也须含常规工作时段以外；兼医学监测戒断且需要紧急服务时另须服务组织协议 | 限两编均列medically monitored类别，拒把.317尾部混入.400的串文算入，不处理带回家药物
theorem hoursAndAgreement (outside agreement : Bool) :
    (weekOTP 6 outside ∧ qsoa true agreement = true ↔ outside = true ∧ agreement = true) ∧
    ¬weekOTP 5 true := by simp [weekOTP,qsoa]

def fullResidence (days hours : Nat) (emergencyAgreement : Bool) :=
  days = 365 ∧ hours = 24 ∧ emergencyAgreement = true
--@ 3067 3068 3073 3074 | 普通年住宅项目每日全天开放并备所需紧急服务协议，也不替代死亡时即时911及联系努力记录 | 非§35项目、完整普通年度、确需应急协议、其他公法报告满足，沿用死亡记录模型
theorem yearRound (logged : Bool) :
    fullResidence 365 24 true ∧ ¬fullResidence 364 24 true ∧ ¬fullResidence 365 24 false ∧
    deathRecord true true true logged = logged := by simp [fullResidence,deathRecord]

def crib (age : Nat) := (decide (age ≤ 2),decide (age < 2))
--@ 3069 2985 | 恰两岁仍须婴儿床，但未满两岁不得与父母同睡条款的年龄门槛已不触发 | 固定住宅项目儿童，两项分立，不从第二项未触发推出允许同睡
theorem yearTwo (age : Nat) :
    ((crib age).1 ≠ (crib age).2 ↔ age = 2) := by
  unfold crib
  by_cases h : age = 2
  · subst age; decide
  · rcases Nat.lt_or_gt_of_ne h with ha|ha
    · simp [ha, Nat.le_of_lt ha,h]
    · simp [Nat.not_le.mpr ha,Nat.not_lt.mpr (Nat.le_of_lt ha),h]

def residentialRecords (stored disposed confiscated logged : Bool) :=
  stored && disposed && (!confiscated || logged)
--@ 3071 3072 | 住宅项目物品没收须另留痕，常规药品存放和处置记录齐全也不能补救漏记 | 固定已发生存放与处置且另有没收物，不涉操作方式
theorem confiscation (taken : Bool) :
    residentialRecords true true taken false = !taken ∧ residentialRecords true false false true = false := by
  decide +revert

def transitionServices (nursing qualified transit : Nat) :=
  4 ≤ nursing ∧ 4 ≤ qualified ∧ 12 ≤ transit
def kitchenAssignment (transitional trainedSupervision : Bool) := !transitional && trainedSupervision
--@ 3076 3078 3079 3070 | 过渡支持模式护理与列名人员每日各四小时仍须每日交通专员可用十二小时；该模式即使有合格监督也禁止住户备餐 | 固定普通成人住宅、七日每日最小值；其他模式仅审查本款家务型备餐分配
theorem transitFloor (t : Nat) :
    (transitionServices 4 4 t ↔ 12 ≤ t) ∧
    kitchenAssignment true true = false ∧ kitchenAssignment false true = true := by
  simp [transitionServices,kitchenAssignment]

def residentFloor (n : Nat) := if 100 < n then 4 else 2
def familyShift (n fte : Nat) (trained : Bool) :=
  1 ≤ fte ∧ residentFloor n ≤ fte ∧ trained = true
--@ 3079 3081 3083 | 家庭项目.433另列至少一人在场，加上.424不会将直接照护基线降至一人；住户100到101人数下限二变四 | 每人一FTE且在场、分工另合格、无病情加码，家庭员工虐待识别报告培训另须齐备，.048(A)(2)排除
theorem additiveMinimum (n fte : Nat) (training : Bool) :
    (familyShift n fte training ↔ residentFloor n ≤ fte ∧ training = true) ∧
    familyShift 100 2 true ∧ ¬familyShift 101 2 true ∧ familyShift 101 4 true := by
  unfold familyShift residentFloor
  split <;> simp_all <;> omega

def adultEntry (age : Nat) := 18 ≤ age
def familyEntry (age reunion : Nat) (custody plan pregnancy : Bool) :=
  adultEntry age ∧ (custody = true ∨ (plan = true ∧ reunion ≤ 30) ∨ pregnancy = true)
--@ 3077 3082 | 成人和家庭路径都在十八岁起，家庭附加项持监护权、30日内团聚计划、妊娠任一足，31日计划不能单独满足 | 仅比较年龄及家庭.432(A)(1)(f)，家庭父母或监护人身份已具，其他适格条件固定
theorem reunionDays (day : Nat) :
    (familyEntry 18 day false true false ↔ day ≤ 30) ∧
    familyEntry 18 31 false false true ∧ familyEntry 18 31 true false false ∧
    ¬familyEntry 17 30 true true true ∧ adultEntry 18 ∧ ¬adultEntry 17 := by simp [familyEntry,adultEntry]

def youngConsent (age findings : Nat) (parent self : Bool) :=
  age < 26 ∧ ((18 ≤ age ∧ self = true) ∨
    (12 ≤ age ∧ age < 18 ∧ (parent = true ∨ (self = true ∧ 2 ≤ findings))))
def youthStaff (counselor manager : Bool) (shift : Nat) :=
  (counselor || manager) && decide (2 ≤ shift)
--@ 3085 3086 3087 | 青年住宅17岁无家长同意走自愿及两名医师认定路径，已满18自愿支项止于26岁前；全职咨询师可替全职个案经理但班次仍有两人下限 | 限12岁以上且适格，医师作本条指定认定，直护或康复专员每班，.424另行较高下限适用，不裁断其他同意法
theorem transitionalAge (n : Nat) :
    (youngConsent 17 n false true ↔ 2 ≤ n) ∧
    youngConsent 25 0 false true ∧ ¬youngConsent 26 2 true true ∧
    youthStaff true false 2 = true ∧ youthStaff true true 1 = false := by simp [youngConsent,youthStaff]

def courtNotice (intoxicated : Bool) (delay : Nat) (copied capacityProtocol : Bool) :=
  (intoxicated = true → delay ≤ 1 ∧ copied = true) ∧ capacityProtocol = true
def assessmentStaff (employee contract sleeping : Bool) := (employee || contract) && !sleeping
--@ 3089 3090 3091 3092 | 再犯住宅因醉态拒收须一工作日内通知法院并给当事人副本，不能靠满额及恢复接收的通报制度取代；评估合格人员可经协议但不能值班睡觉 | 固定法院§24转介、满额前后手续完善、.424另足；拒收为个案例外
theorem courtIntake (delay : Nat) :
    (courtNotice true delay true true ↔ delay ≤ 1) ∧ ¬courtNotice true 1 false true ∧
    ¬courtNotice false 0 true false ∧ assessmentStaff false true false = true ∧
    assessmentStaff true false true = false := by simp [courtNotice,assessmentStaff]

-- G.L. cc.111B、111E。事实条件、合理根据、权限、推定、留置期间分立。
def incap (alcohol unconscious medical likelyHarm disorderly : Bool) :=
  alcohol && (unconscious || medical || likelyHarm || disorderly)
def custodyThreshold (probableCause : Bool) := probableCause
--@ 31888 31895 | 仅醉酒而无四类失能表现不满足§3，单一财损危险可满足失能定义，但保护性羁押仍需合理根据 | 固定因饮酒醉酒和可能财损的关联，O’Brien判例所需probable cause独立输入，仅查门槛不推个案羁押合法
theorem intoxicationNotAlone (cause : Bool) :
    incap true false false false false = false ∧
    (incap true false false true false && custodyThreshold cause) = cause ∧
    incap false false false true false = false := by decide +revert

def presumption (milli : Nat) := (decide (milli ≤ 50), decide (100 ≤ milli))
--@ 31895 31887 | 以百分数的千分之一为单位，读数0.050%与0.100%分别在负、正推定，严格中间区不得仅据数值推定 | 限警方依法协助至所或Dukes县警长办的本章检测，中间另须协调或语言测试，§2保留驾车规范，不能套用作驾驶门槛
theorem breathGap (milli : Nat) :
    (presumption milli = (false,false) ↔ 50 < milli ∧ milli < 100) ∧
    presumption 50 = (true,false) ∧ presumption 100 = (false,true) := by simp [presumption]

def station (hours : Nat) (treatment : Bool) := !treatment && decide (hours < 12)
def facilityHold (hours : Nat) := decide (hours < 48)
--@ 31894 31895 31888 | 失能持续时站内无适当治疗与已经入机构两种独立时钟分别为十二与四十八小时；治疗可及时前者不能启用 | 比较两种场所各自起算后的小时数，不累计；固定进入各分支时已醉酒失能、无相反检测及其他依据、排除两所矫正机构特殊委送
theorem custodyCaps (hours : Nat) :
    ((facilityHold hours = true ∧ station hours false = false) ↔ 12 ≤ hours ∧ hours < 48) ∧
    station hours true = false := by
  simp [facilityHold,station,and_comm]

def serviceForce (funded trained : Bool) := funded && trained
def immunity (reasonable pursuant : Bool) := reasonable && pursuant
--@ 31885 31886 31895 | 即使地方专项队伍具拨款且受训，行使§8职能未合理行事或不依章仍不落§13民刑免责 | 固定独立单位且实际执行者属other persons，仅比本章免责，不推其他抗辩或责任
theorem noBlanketImmunity (reasonable pursuant : Bool) :
    (serviceForce true true && immunity reasonable pursuant) = (reasonable && pursuant) ∧
    serviceForce false true = false ∧ immunity true false = false := by decide +revert

def correctionsApproval (listed standards : Bool) := listed && standards
def directFacilities (adequate : Bool) := !adequate
--@ 31889 31890 | 既有资源不足可自行建营不消灭矫正地点禁批，两指定机构还要满足原文转引§7条件 | 只比较§5(2)授权与§4末句，地点限定Bridgewater、Framingham，§7标准作为外部认定，不改作§6
theorem correctionException (standard : Bool) :
    (directFacilities false && correctionsApproval true standard) = standard ∧
    correctionsApproval false true = false ∧ directFacilities true = false := by decide +revert

def classUnit (recovery detox halfway : Bool) := recovery && !(detox || halfway)
def unlicensedCeiling (facility repeatOffense : Bool) :=
  if facility && repeatOffense then 1000 else 500
--@ 31888 31891 31892 31893 | 戒酒中途之家与脱毒设施排除于治疗项目单元，明知无证设营时设施再犯罚金上限一千，其余两类相应条款仍五百 | 各自假设许可义务已独立成立、§2排除不适用；仅该无证罪罚金上限，不混用申报违规、监禁等，未认定私营主体必适用
theorem licenseKinds (repeatOffense : Bool) :
    classUnit true true false = false ∧ classUnit true false true = false ∧
    classUnit true false false = true ∧ unlicensedCeiling true true = 1000 ∧
    unlicensedCeiling true false = 500 ∧ unlicensedCeiling false repeatOffense = 500 := by
  decide +revert

def supervisor (alcohol otherState : Bool) :=
  if alcohol then (if otherState then 1 else 2) else 3
--@ 31896 31948 31957 | 同为设施负责人监督，非卫生州机关办的酒精项目遵运营机关规则，其他适用酒精项目看卫生部门，药物项目§8患者看分局 | 数码1运营机关、2卫生部门、3药物康复分局，仅标所列规则来源，不声称排除其他法律
theorem administrator (state : Bool) :
    supervisor true true = 1 ∧ supervisor true false = 2 ∧ supervisor false state = 3 := by
  decide +revert

def publicPlan (regions : Nat) (cost consultation approved : Bool) :=
  4 ≤ regions ∧ regions ≤ 10 ∧ cost = true ∧ consultation = true ∧ approved = true
--@ 31953 31954 | 全州计划已咨询、有详细成本及主管批准仍须分4到10区；区数合格不免成本估计 | 固定两项审批均足、资金资源估计等其他条项已具，非一项审批替代另一项
theorem regions (n : Nat) :
    (publicPlan n true true true ↔ 4 ≤ n ∧ n ≤ 10) ∧
    ¬publicPlan 4 false true true ∧ ¬publicPlan 10 true false true := by simp [publicPlan]

def eminent (approved anyResidence : Bool) := approved && !anyResidence
--@ 31951 31955 | 获委员批准也不能为建所征收部分作住宅的地块，纯非居住亦仍须审批 | 限§6(3)征收而非购买，不裁定其他征收程序
theorem mixedUse (approved housing : Bool) :
    eminent approved true = false ∧ eminent false housing = false ∧
    eminent true false = true := by decide +revert

def suitableOrder (publicOrContract half available : Bool) :=
  publicOrContract && !half && available
def payPrivate (contracted familyAble alternative : Bool) :=
  contracted && !familyAble && !alternative
--@ 31947 31949 | 私立按服务付费签约且可提供适当治疗时中途之家仍排除于直接命令项，普通签约设施可被要求收治不代表分局付款 | 固定满足两种协议、成年人，familyAble并入本人、遗产、配偶、成年子女之任一有力者，非签约权限另依规章
theorem costSource (able other : Bool) :
    suitableOrder true true true = false ∧
    (suitableOrder true false true && payPrivate true able other) = (!able && !other) := by
  decide +revert

def originalOutpatient (written currentConsent : Bool) := written && currentConsent
def individualRelease (benefit signed recipient specifics purpose : Bool) :=
  benefit && signed && recipient && specifics && purpose
--@ 31957 31950 | 自愿原门诊转住院须书面同意，非监所不得无同意扣留；仅签字也不足授权披露治疗记录 | 限§8原门诊、§18知情同意支项，签字书面、受益、对象、信息类别和目的分别核，排除司法令及历史联邦转引
theorem threeConsents (consent purpose : Bool) :
    originalOutpatient true consent = consent ∧ originalOutpatient false true = false ∧
    individualRelease true true true true purpose = purpose ∧
    individualRelease true true false true true = false := by decide +revert

def assignmentLimit (term maximum : Nat) := term ≤ 18 ∧ term ≤ maximum
def penalOrder (consent : Bool) (term sentence : Nat) := consent = true ∧ term ≤ sentence
def probationLimit (consulted available : Bool) (term probation benefit : Nat) :=
  consulted = true ∧ available = true ∧ term ≤ probation ∧ term ≤ benefit
--@ 31940 31941 31942 31943 | 依请求指派受十八月与可能最高刑双限，非毒品罪有利报告后监所治疗另需书面同意且不能超过刑期，缓刑治疗双受益期与缓刑期限制 | 仅分别查三程序上界，§10排除94C §§32至32G，§11仅非毒品罪且已咨询监所，整月、无提前终止事由
theorem threeTracks (term cap : Nat) :
    (assignmentLimit term cap ↔ term ≤ min 18 cap) ∧
    ¬penalOrder false 1 12 ∧ penalOrder true 20 24 ∧
    (probationLimit true true term cap 24 ↔ term ≤ min cap 24) ∧
    ¬probationLimit false true 1 2 2 := by simp [assignmentLimit,penalOrder,probationLimit,Nat.le_min]

def newExam (prior youthJustice : Bool) := (!prior && youthJustice,!prior)
def reportToOther (child parent guardian : Bool) := child || parent || guardian
--@ 31944 31945 31941 | 没有§10既往检查，青少年司法转介§13须指定检查，服务需要儿童§13A仅可指定；后一路对外报告另要书面同意 | 第一分量必须指定，第二本款指定路径开放，固定合法转介及§13A外部接收者不是部门或法院，其他保密法另核
theorem youthReferral (parent : Bool) :
    newExam false true = (true,true) ∧ newExam false false = (false,true) ∧
    newExam true true = (false,false) ∧ reportToOther false parent false = parent := by decide +revert

def emergencySuspension (urgent requested : Bool) := (urgent,urgent && requested)
--@ 31956 2955 2957 | 紧急情形可先停，利害人依规提出书面请求仍须尽速听证；并无把14日请求期当作主管听证完成期限 | 假设§7与第一编共同适用、确有迫切危险并实际停牌，仅核及时申请，不裁迟提效果
theorem prompt (d : Nat) :
    emergencySuspension true (challenge true d) = (true,decide (d ≤ 14)) ∧
    emergencySuspension true false = (true,false) := by simp [emergencySuspension,challenge]

-- 111J 以州议会文本为准。168以下属固定规章文本，区分2026修订提案。
def supervisorApproved (coach trained : Bool) := coach && trained
def traineeRoute (supervisor experience rest : Bool) := supervisor && experience && rest
--@ 32043 32046 | 为累积规定时数可不持证实习，但督导须持证且完成核准训练，受督导经历获准不免其他条件 | 限通常§4(b)非过渡候选，非自助活动，不把实习例外扩为可自称持证
theorem coachTrainee (coach trained : Bool) :
    traineeRoute (supervisorApproved coach trained) true true = (coach && trained) ∧
    traineeRoute true true false = false ∧ traineeRoute true false true = false := by decide +revert

def support (roster approvalList peers billing materials network assistance : Bool) :=
  roster && approvalList && peers && billing && materials && network && assistance
--@ 32044 32051 | 卫生部门有持证教练名册及批准课程清单也不能抵分局同伴支持计划的同伴咨询、用人组织账单协助两项 | 固定§9网络、材料和资质技术协助，其余§2职责另计，不把拟议执照实施日期当作输入
theorem peerProgram (consulted billing : Bool) :
    support true true consulted billing true true true = (consulted && billing) ∧
    support false true true true true true true = false := by decide +revert

def employeeExempt (inScope onlyHere : Bool) := inScope && onlyHere
def peerActivity (peer claimsCredential : Bool) := peer && !claimsCredential
--@ 32047 3150 32046 | 受雇合格机构不延伸到管辖外私人业务，互助群体活动不能冒用咨询师或教练持证名义 | 固定雇员无其他豁免，互助者未持相关证，仅比§5(b)(iii)(d)、§4(c)与.005(A)(3)(C)，不据§5(a)歧义扩大处罚
theorem titleSeparate (inside : Bool) :
    employeeExempt true inside = inside ∧ peerActivity true false = true ∧
    peerActivity true true = false := by decide +revert

def supervisedWork (weekly site logged : Bool) (years hours : Nat) (credit : Bool) :=
  weekly = true ∧ site = true ∧ logged = true ∧
    (3 ≤ years ∨ 6000 ≤ hours + (if credit then 2000 else 0))
--@ 3149 3151 32043 | II级近十年合格工作小时支项，获准学士抵扣恰在4000至不足6000小时改变不足三年者的规章单项判断 | 已有正式材料且直接服务，无其他折抵，另列§1及.004的三年定义，未由小时替代推最终持证资格
theorem hoursCredit (h : Nat) :
    ((supervisedWork true true true 2 h true ∧ ¬supervisedWork true true true 2 h false) ↔
      4000 ≤ h ∧ h < 6000) ∧ ¬supervisedWork true false true 3 h true ∧
    (¬3 ≤ (2:Nat)) := by
  simp [supervisedWork]

def evaluationFile (months : Nat) (recentSupervisor ethics fee : Bool) :=
  6 ≤ months ∧ recentSupervisor = true ∧ ethics = true ∧ fee = true
def schedule (complete eligible : Bool) (dates personal : Nat) :=
  complete = true ∧ eligible = true ∧ 120 ≤ dates ∧ 14 ≤ personal
--@ 3152 3153 3154 3168 | 三份评价中最短直接了解不足六月或无伦理宣誓会缺件；齐件适格申请者的考期提前120日确定不代个人提前两周通知 | 固定三人含最近主管、费用已交、伦理文件同时符合两款、申请已请求排考，两周折14日，不据旧费额推现收费
theorem examNotice (m : Nat) :
    (evaluationFile m true true true ↔ 6 ≤ m) ∧ ¬evaluationFile 6 true false true ∧
    schedule true true 120 14 ∧ ¬schedule true true 120 13 ∧ ¬schedule false true 130 15 := by
  simp [evaluationFile,schedule]

def retake (already months : Nat) := already = 0 ∧ months < 12
def examReview (denied : Bool) (days : Nat) := denied = true ∧ days ≤ 30
--@ 3155 | 首考未过，首年内补考一次不产生第二次机会；拒发通知后的复核另算30日 | 月数为自初考经过完整月，固定周年前，不裁周年当日；复核针对未通过笔试且已获拒发通知
theorem secondTry :
    retake 0 11 ∧ ¬retake 1 1 ∧ examReview true 30 ∧ ¬examReview true 31 := by
  unfold retake examReview
  decide

def withinCycle (current required : Nat) (proof : Bool) := required ≤ current ∧ proof = true
--@ 32045 3156 3160 | 两年续证周期中上期富余学时不能带入，即使无需随机抽样核验仍要本期足时并提交续期证明 | 适用类别所需学时外给，主管抽查佐证与一般证明分开，不裁.011日期选项冲突
theorem cycleDeficit (n surplus : Nat) (extra : 0 < surplus) :
    n + 1 ≤ n + surplus ∧ ¬withinCycle n (n+1) true ∧ ¬withinCycle (n+1) n false := by
  simp [withinCycle]
  omega

def grandfather (practicing window : Bool) (hours education : Nat) :=
  practicing = true ∧ window = true ∧ 6000 ≤ hours ∧ 180 ≤ education
--@ 3157 | 旧II级过渡申请在期内6000小时与180学时同时达标，今日即使加倍也不能复活 | 固定1999年7月1日州内执业、2002年9月13日起一年内提交为外给，主管签证已足，纯历史
theorem oldWindow :
    grandfather true true 6000 180 ∧ ¬grandfather true true 6000 179 ∧
    ¬grandfather true false 12000 360 := by unfold grandfather; decide

def examException (cert category state equivalent verified : Bool) :=
  (cert && category) || (state && equivalent && verified)
--@ 3158 3159 32050 | 跨州资质被认同等不代原州书面良好状态核实；持认可认证且具一类资格可走另一路免考 | 限咨询师，§8还须满足部门一般要求且仅授权；不从.013及.014反推其他类别一律无免考
theorem verification (verified cert : Bool) :
    examException cert true true true verified = (cert || verified) ∧
    examException true false true true false = false := by decide +revert

def refusalGrounds (race disability cheating : Bool) := race || disability || cheating
def complaint (possible proven : Bool) := (possible,!possible,possible && proven)
--@ 3161 3164 32048 | 因残障拒绝服务单独足作撤照或拒续事由，申诉可疑即调查与查实后采取适当行动分开 | 第二量为认定不涉违规而通知理由，执照处分均非自动；限投诉所示事件
theorem discriminationClaim (proven : Bool) :
    refusalGrounds false true false = true ∧ complaint true proven = (true,false,proven) ∧
    complaint false false = (false,true,false) := by decide +revert

def advanceSuspension (danger serious : Bool) := danger && serious
def offerClock (work : Nat) := work ≤ 7
def startClock (calendar : Nat) := calendar ≤ 21
--@ 32048 3163 3165 | 紧迫严重危险先停后听，送达及停牌同日且听证同日提供并启动时，第八工作日总第十日符合规章21日而越过法条7工作日，较早可同时满足 | 仅已书面要求、同时起算且同一事件，.020(C)(3)原文that按最迟理解；明确区分提供听证与启动，不称必冲突
theorem suspensionPair (work cal : Nat) :
    advanceSuspension true true = true ∧
    ((startClock cal ∧ ¬offerClock work) ↔ 7 < work ∧ cal ≤ 21) ∧
    startClock 10 ∧ ¬offerClock 8 ∧ startClock 7 ∧ offerClock 5 := by
  simp [advanceSuspension,startClock,offerClock,and_comm]

def hearingExemption (onlyAdmin late fees insurance : Bool) :=
  onlyAdmin && (late || fees || insurance)
--@ 32048 3165 3166 | 单因未付费可免事前听证，另有欺诈原因不落该例外；未行使规章裁决权同时放弃两重审查 | 固定一般拒续、无紧急、已书面告知且有行使机会，未从免事前推免后续
theorem nonpayment (fees : Bool) :
    hearingExemption true false fees false = fees ∧
    hearingExemption false true true true = false ∧ rightsWaived false = (true,true) := by decide +revert

def enforcement (known unauthorized : Bool) := known && unauthorized
def minimumFine (fine : Nat) := 500 ≤ fine
--@ 3167 32047 32046 | 旧规章援§4但明载的是无权咨询执业转介，不能把现§4单纯教练事项误送此路径 | 现§5咨询、§4教练分别判定，旧条次不自动更新，限本条转介触发，不否定其他执法依据；两法条五百为下限
theorem staleCrossRef (coachOnly : Bool) :
    enforcement true (!coachOnly) = !coachOnly ∧ enforcement false true = false ∧
    (¬minimumFine 499) ∧ minimumFine 501 := by unfold minimumFine; decide +revert

-- 201D 医疗代理。排除其他独立法律依据。
def determination (unableDecide unableCommunicate written attending alsoAgent : Bool) :=
  (unableDecide || unableCommunicate) && written && attending && !alsoAgent
def proxyText (named intended described delayed : Bool) := named && intended && described && delayed
--@ 40858 40869 40871 | 文件载明附条件生效仍须主诊书面认定，不能表达即可命中，但兼任代理的主诊不能自作认定 | 固定文书形式齐备、必要专业咨询及记载完成、主诊依法指定，delayed指载明§6启动条件，不涉及执行见证
theorem noSelfActivation (comm agent : Bool) :
    (proxyText true true true true && determination false comm true true agent) = (comm && !agent) ∧
    determination true true false true false = false ∧ proxyText true true true false = false := by
  decide +revert

def wishesRule (known follows best : Bool) := if known then follows else best
def agentCan (active limited order objects judicialIncapacity : Bool) :=
  active && !(limited || order) && (!objects || judicialIncapacity)
--@ 40870 40871 40866 | §5代理通常优先，§6本人反对且无无能力裁令则阻断；本人意愿已知时单靠最佳利益不足，可成§17推翻事由 | 假设代理已启动、咨询已尽，order为另行否决代理的具体裁令，法院无能力认定只移除异议阻却，不视作当然授权
theorem objection (objects court : Bool) :
    (agentCan true false false objects court = false ↔ objects = true ∧ court = false) ∧
    agentCan true false true false true = false ∧
    wishesRule true false true = false ∧ wishesRule false false true = true := by decide +revert

def revocation (orally written intent later spouse split : Bool) :=
  orally || written || intent || later || (spouse && split)
--@ 40872 40871 | 医师启动认定不消灭本人撤销能力推定，口头通知即可；离婚或法定分居只在配偶任代理时触发该项 | 固定未有相反法院裁令、通知合法对象及具体意图，未把单次反对自动当撤销
theorem revokeOrObject (spouse : Bool) :
    (determination true false true true false &&
      revocation true false false false false false) = true ∧
    revocation false false false false spouse true = spouse ∧
    revocation false false false false true false = false := by decide +revert

def protection (pursuant agentGood providerGood : Bool) (principalCost : Nat) :=
  (pursuant && agentGood,pursuant && providerGood,principalCost)
--@ 40873 40874 | 合章决定的代理与执行者善意分别判断，善意责任保护不改变按本人决定计算的费用负担 | 民刑保护分别建位，不判失去本条保护即有责，费用为原分担规则给定的一方份额
theorem goodFaithCost (amount : Nat) (provider : Bool) :
    protection true true provider amount = (true,provider,amount) ∧
    protection true false true amount = (false,true,amount) := by simp [protection]

def conditionOnProxy (requireIt prohibit : Bool) := requireIt || prohibit
def responsibleConsent (none incapable informed permitted : Bool) :=
  none && incapable && informed && permitted
--@ 40859 40865 | 将签或不签代理设为保险或服务条件均禁止，无代理时另有法律允许才能依赖负责人的知情同意 | 固定成年、无代理不产生意愿推定，无其他授权在案，不创建代签权限
theorem absence (law : Bool) :
    conditionOnProxy true false = true ∧ conditionOnProxy false true = true ∧
    responsibleConsent true true true law = law ∧ responsibleConsent true false true true = false := by
  decide +revert

def clinicianTransfer (same equivalent accessible willing : Bool) :=
  willing && (same || (equivalent && accessible))
def privateTransfer (policy lawful possible informed equivalent accessible willing : Bool) :=
  policy && lawful && (!possible || informed) && equivalent && accessible && willing
def noTransfer (judicial honor : Bool) := judicial || honor
--@ 40860 40863 40864 | 对合法州外代理，本院另一愿执行医师可满足医生转交项，私立机构不能以院内换人替代转至另一等效机构，失败时仍须求司法救济或履行 | 固定医生同样会拒本人且有道德宗教理由，私院有正式宗教政策且可依法拒绝本人，equivalent为另一等效机构，§11保留责任
theorem foreignProxy (notice court : Bool) :
    clinicianTransfer true false false true = true ∧
    privateTransfer true true true true false true true = false ∧
    privateTransfer true true true notice true true true = notice ∧
    privateTransfer true true false false true true true = true ∧
    noTransfer court false = court := by decide +revert

def comfortBoundary (needed intentional natural : Bool) :=
  (needed,intentional && !natural)
--@ 40861 40862 | 主诊认定必要的舒适照护不被本章阻止，单纯允许自然过程与主动致死不混同 | 第一量只表本章不排除，第二量表§12主动行为不获授权，不赋予处置许可
theorem comfort :
    comfortBoundary true false true = (true,false) ∧
    comfortBoundary false true false = (false,true) := by decide

-- 123B 居住服务、知情及财产
def residentApplicant (age : Nat) (self parent guardian : Bool) :=
  (16 ≤ age ∧ self = true) ∨ (age < 18 ∧ parent = true) ∨ guardian = true
def voluntary (needed appropriate consult : Bool) := needed && appropriate && consult
def standards (funded residential community : Bool) := !funded || (residential && community)
--@ 33550 33553 33554 | 自愿收住16至17岁本人及父母申请路径重叠，满18岁单凭父母身份不足，仍须法律咨询机会及适格设施，已拨款只订设施标准遗漏社区 | 固定依拨款制定的程序标准已满足、无其他保留依据，监护人另需有权，申请资格不等于必收
theorem overlappingApplications (age : Nat) :
    ((residentApplicant age true false false ∧ residentApplicant age false true false) ↔
      16 ≤ age ∧ age < 18) ∧
    ¬residentApplicant 18 false true false ∧ voluntary true true false = false ∧
    voluntary true false true = false ∧ standards true true false = false := by simp [residentApplicant,voluntary,standards]

def initiatedExit (superintendent : Bool) (days : Nat) := if superintendent then 14 ≤ days else 3 ≤ days
--@ 33554 33555 | 父母办理的自愿入所，主管主动出所与父母书面撤回时限不能互套，适用三日酌定要求时差集为3至不足14日 | 本人最佳利益由主管判断，限定正常工作日及工作时段，书面通知已妥，不将三日当普遍必需
theorem releaseInitiator (days : Nat) :
    ((initiatedExit false days ∧ ¬initiatedExit true days) ↔
      3 ≤ days ∧ days < 14) := by simp [initiatedExit]

def minorCheck (doctor other : Nat) (unavailable : Bool) :=
  (doctor ≤ 15 ∨ (unavailable = true ∧ other ≤ 15)) ∧ doctor ≤ 60
--@ 33556 | 未成年保护程序，医生起初不在、合格替代者第十五分钟审查时仍需医生一小时内检查 | 已有合法命令，只查两次检查期限，不涉及约束方式或授权，起点为命令
theorem twoReviews (minutes : Nat) :
    (minorCheck minutes 15 true ↔ minutes ≤ 60) ∧ ¬minorCheck 60 16 true ∧
    ¬minorCheck 60 15 false := by simp [minorCheck]

def visitorRefusal (ill incapable unreasonable record : Bool) :=
  (ill || incapable) && unreasonable && record
--@ 33557 | 正常探视时段即使生病也须主管认定不合理并留拒绝理由，不能只凭疾病 | 按探视专款读，不扩张后列权利good cause条款
theorem visits (decision logged : Bool) :
    visitorRefusal true false decision logged = (decision && logged) ∧
    visitorRefusal false false true true = false := by decide +revert

def financialAlert (months : Nat) (underOrder believed : Bool) :=
  6 < months ∧ underOrder = false ∧ believed = true
def statusRestriction (otherBasis : Bool) := !otherBasis
def reviewNotice (guardian objects : Bool) := !guardian && !objects
--@ 33542 33543 33552 | 主管有理由疑不能管财产且无监护或财产管理人，居住七整月触发额外近亲通知；普通复查通知的明知反对例外不能机械套来 | 居住时长取整月事实点，不由入所本身推无行为能力，§11门槛未列本人反对，其他隐私法不裁
theorem propertyReview (belief : Bool) :
    (financialAlert 7 false belief ↔ belief = true) ∧ ¬financialAlert 6 false true ∧
    reviewNotice false true = false ∧ reviewNotice false false = true ∧ statusRestriction false = true := by
  simp [financialAlert,reviewNotice,statusRestriction]

def saleTrust (sale reimbursement : Nat) := sale - reimbursement
def independentDeposit (independent consent : Bool) := !independent || consent
--@ 33547 33544 | 获准售出作品后扣还州成本的余额归信托，主管存入独立款另须本人同意，利息仍归个人 | 已准销售、扣还额依法定且不超售价，未预设销售余额均属独立款
theorem trustBalance (price cost : Nat) (bound : cost ≤ price) (consent : Bool) :
    saleTrust price cost + cost = price ∧ independentDeposit true consent = consent ∧
    independentDeposit false false = true := by simp [saleTrust,independentDeposit,bound]

def residentCollection (reviewed dependent deceased : Bool) (wealth uncovered : Nat) :=
  if reviewed && (!dependent || deceased) then min uncovered (wealth - 1000) else 0
--@ 33548 33552 | 住民款项未经§4审查不能追偿，生前受管账户递延，账户外可追额仍须保留千元 | 固定仅从该单一资金来源追收、个人调整及第三方支付后余额，公式只取生前上界，不对遗产阶段财产豁免作结论
theorem protectedCash (u : Nat) :
    residentCollection false false false 5000 u = 0 ∧
    residentCollection true true false 5000 u = 0 ∧
    residentCollection true false false 1200 u = min u 200 := by
  simp [residentCollection]

def smallEstate (value days : Nat) (petition : Bool) :=
  value ≤ 15000 ∧ 30 < days ∧ petition = false
def deathAlerts (small unusual : Bool) := (small,unusual)
--@ 33545 33546 | 一万五千美元遗产恰入近亲通知范围，通知期满未申请才有代办文字依据；疑似非自然死亡须另立即通知检察官 | 同时为受管机构住民，比较第31日与未满期，§13所引195章§16现行办理机制未验，只证本条文字条件
theorem estateNotice (filed : Bool) :
    (smallEstate 15000 31 filed ↔ filed = false) ∧ ¬smallEstate 15000 29 false ∧
    ¬smallEstate 15001 31 false ∧ deathAlerts true true = (true,true) := by simp [smallEstate,deathAlerts]

def stateChannel (department reimbursement : Bool) := department || reimbursement
def matchFunds (privateDollars localDollars otherState : Nat) :=
  2 * (privateDollars + localDollars + 0 * otherState)
def monitor (needed atRiskAlone : Bool) := needed && atRiskAlone
--@ 31982 31984 | 早期干预唯一州资金来源条款保留医疗补助报销，捐资配比按私人及地方承诺额一比二，其他州机关款不增加匹配 | 限合格已承诺赠款，§118E报销不作捐款，整美元
theorem donation (d town other : Nat) :
    stateChannel false true = true ∧ stateChannel false false = false ∧
    matchFunds d town other = matchFunds d town 0 ∧
    matchFunds d (town+1) other = matchFunds d town other + 2 := by
  simp [matchFunds,stateChannel]
  omega

--@ 31986 | 需要交通时主管认定无人监护不能安全运输则须提供监护人，家长可无偿担任而非被强制 | 限本条额外监护要求，无偿家长自愿且适格
theorem monitors (atRiskAlone parent other : Bool) :
    (monitor true atRiskAlone && !(parent || other)) =
      (atRiskAlone && !parent && !other) ∧ monitor false true = false := by decide +revert

-- 205 羁押场所医疗记录。450 少年与451其他矫正机构分别给定，保留推荐强度。
def screen (stateScope trained immediate : Bool) (intake mixed : Nat) :=
  stateScope = true ∧ trained = true ∧ immediate = true ∧ intake < mixed
--@ 3435 3436 3437 | 州或地方运营适格机构内非已定罪安置者亦入inmate范围，不能把入所即筛改为并入普通人群前任意筛 | 固定c.125 §1及安置资格，受训筛查者、立即性与事件时间顺序分别判断
theorem initialScreen (t : Nat) :
    ¬screen true true false t (t+1) ∧ ¬screen true false true t (t+1) ∧
    screen true true true t (t+1) := by simp [screen]

def examiner (doctor licensed supervised : Bool) := doctor || (licensed && supervised)
def room (existing blocked near inside security officer equipment : Bool) :=
  (inside || (existing && blocked && near)) && (!officer || security) && equipment
--@ 3439 3440 3442 | 受监督合格人员可执行体检，旧房结构障碍可用近处设施；翻新房无此例外，安全需要才可有警卫在场 | 合格医师或有相应证照NP、PA，限专用房、其他设备合规，未免隐私尊严
theorem oldBuilding (supervised guard : Bool) :
    examiner false true supervised = supervised ∧
    room true true true false false guard true = !guard ∧
    room false true true false true guard true = false ∧
    room true true true false true false false = false := by decide +revert

def resultsDiscussion (history allOrdered qualified discussed : Bool) :=
  history && allOrdered && qualified && discussed
--@ 3441 3443 | 已询过敏家族史且全部所需及医嘱项目完成仍须合格人员与本人讨论结果及后续建议 | 只测病史两切片及告知，不把自愿检测当强制，适当性外给
theorem discussResults (q h : Bool) :
    resultsDiscussion h true q true = (h && q) ∧ resultsDiscussion true true true false = false := by
  decide +revert

def medicalLog (separate accurate legible signed clinic : Bool) (contacts logged : Nat) :=
  separate && accurate && legible && signed && clinic && decide (contacts = logged)
--@ 3444 3445 3446 3450 3451 | 从入所到离所，即使报告清楚且签名并满足门诊记录规范，医档混行政档或漏登一次诊疗联系仍不足 | 固定全部记录唯一且无多记，接触均属为接受照护，门诊标准合并为外部条件
theorem encounters (evidence : Bool) :
    medicalLog true true true evidence true 3 3 = evidence ∧
    medicalLog false true true true true 3 3 = false ∧ medicalLog true true true true true 3 2 = false := by
  decide +revert

def recordFlow (copy summary sealed missing : Bool) (delivery : Nat) :=
  (copy || summary) && sealed && (!missing || decide (delivery ≤ 72))
def requestCopy (specific written witnessed : Bool) (hours fee cap : Nat) :=
  specific && written && witnessed && decide (hours ≤ 72) && decide (fee ≤ cap)
--@ 3447 3448 3449 | 转送时封缄摘要可替全本，未能合理完成部分72小时内后送；第三人查阅副本另从请求起算并须书面见证授权及费用上限 | 固定押送与收存责任链齐全，第三人无法定或医疗必要，仅本人特别授权路线
theorem independentCopies (delay cap : Nat) :
    (recordFlow false true true true delay = true ↔ delay ≤ 72) ∧
    requestCopy true true true 72 cap cap = true ∧ requestCopy true true false 1 0 cap = false ∧
    requestCopy true true true 72 (cap+1) cap = false := by simp [recordFlow,requestCopy]

def archive (special crossIndex secure preserved : Bool) :=
  special && crossIndex && secure && preserved
--@ 3452 3453 | 将心理档在场内单独分存，须有效互索且安全保存，扩充储存空间不抵保存期不足 | 固定分存而非整合，special为准许分存类别，secure含水火和越权防护，期限按§70另定
theorem separateFiles (cross kept : Bool) :
    archive true cross true kept = (cross && kept) ∧ archive false true true true = false ∧
    archive true true false true = false := by decide +revert

def versions (published dys corrections county : Bool) :=
  (published && dys,published && (corrections || county) && !dys)
--@ 4044 4109 4113 4195 | 明确属于DYS管辖的安全住宅与一般州郡矫正项目按各自编处理，不能把.451回引的1978旧450套入全部监所 | 仅比较.451公布后且现450适用期，固定属于DYS安全住宅或普通矫正机构的测试域；不填公布日期
theorem notBoth (dys corrections county : Bool) :
    ((versions true dys corrections county).1 && (versions true dys corrections county).2) = false ∧
    versions true false false true = (false,true) := by decide +revert

def mandatory (codeNo : Nat) := 101 ≤ codeNo ∧ codeNo ≤ 214
def recommended (codeNo : Nat) := 320 ≤ codeNo ∧ codeNo ≤ 390
def reopen (compliant written : Bool) := compliant && written
--@ 4106 4110 4111 4114 31512 31651 | §5一般建议与§21强制卫生规则须分列；列入.101至.214的规则缺陷在公开听证后关停，符合但未收书面通知仍未满足重开条件 | 仅问编号在总则明列区间，不推区间外均非强制，.300中独立shall或建筑法依据另查，前提已确认为§21不合格
theorem obligationRanges (n : Nat) :
    ¬(mandatory n ∧ recommended n) ∧ mandatory 214 ∧ ¬mandatory 218 ∧
    recommended 320 ∧ reopen true false = false := by
  simp [mandatory,recommended,reopen]
  omega

def windowTrigger (minutes : Nat) := (decide (minutes < 600),decide (600 < minutes))
def outsideView (minutes opening : Nat) (outside : Bool) :=
  600 < minutes → 3 ≤ opening ∧ outside = true
--@ 4151 4158 4110 4111 | 新建普通监区每日恰十小时不入.218任何分支，十小时零一分钟即触发三平方英尺及外景；.341自然光建议仍在 | 分钟精度、已过适用日期、.218正文用shall但不在.011明列范围，不从文字空档推出无光照义务，不裁其他法规
theorem tenHourGap (minutes : Nat) :
    (windowTrigger minutes = (false,false) ↔ minutes = 600) ∧
    ¬outsideView 601 3 false ∧ ¬outsideView 601 2 true ∧ outsideView 601 3 true := by
  simp [windowTrigger,outsideView]
  omega

def twice (first second : Nat) := 1 ≤ first ∧ 1 ≤ second
def countMinimum (first second : Nat) := 2 ≤ first+second
def inspections (count : Nat) (warranted staff noticeArrival : Bool) :=
  2 ≤ count ∧ (warranted = true ∧ staff = true → 2 < count) ∧ noticeArrival = true
--@ 31500 4181 4188 | 按每半年至少一次读§20，比一年总两次更强；若另认必要且人手足还须加查；不预告不免到场通知 | 固定矫正机构非每年一次的lockup，半年分段为检验解释假设，不规定相邻检查必须恰隔六月
theorem semiannual (a b : Nat) (h : twice a b) :
    countMinimum a b ∧ countMinimum 2 0 ∧ ¬twice 2 0 ∧
    ¬inspections 2 true true true ∧ inspections 2 true false true ∧ ¬inspections 3 true true false := by
  unfold twice at h
  simp [countMinimum,twice,inspections]
  omega

def deficiency (days : Nat) (cited year lastTwo : Bool) :=
  (decide (days ≤ 10) && cited,year || lastTwo)
def copies (december written foia : Bool) := (december && written,foia)
--@ 4182 4183 4191 | 既往两检出现过即便超一年仍记重复，十日内书面评估须引全部缺陷，前一十二月未书请不能否定独立公开查阅渠道 | 固定非当然收件人，查阅以公开法另行允许为前提；逾期不影响记录重复的内容要求
theorem repeatAndAccess (december : Bool) :
    deficiency 10 true false true = (true,true) ∧ deficiency 11 true true false = (false,true) ∧
    deficiency 10 false false false = (false,false) ∧ copies december true true = (december,true) := by
  decide +revert

def response (prepare answer : Nat) (joint partOnly revisions : Bool) :=
  (decide (prepare ≤ 10) && joint, decide (answer ≤ 10) && (!partOnly || revisions))
--@ 4112 4180 4184 4185 | 建议指定环境卫生员并于十工作日内联署送方案，主管收到后另有十工作日答复且部分接受须指修订 | 固定卫生员已获建议授权，左为设施回应建议，右为主管程序义务；两段起算不同
theorem sequenceClocks :
    response 11 10 true true true = (false,true) ∧
    response 10 10 true true false = (true,false) ∧
    response 10 11 true false true = (true,false) := by decide

def consultation (lead others visited : Bool) :=
  (lead,lead || others,visited)
--@ 4186 4187 4183 | 指定人员请求咨询触发提供义务，任何人请求附加访问仍属裁量，实际增访须出报告并分送 | 第二位仅记有无请求，未排自发访问；电话或信件可作咨询
theorem additionalVisit (visit : Bool) :
    consultation false true visit = (false,true,visit) ∧
    consultation true false false = (true,true,false) := by decide +revert

def escalation (repeated serious agrees failed emergency : Bool) :=
  (repeated || serious,(repeated || serious) && agrees, serious && agrees && failed && emergency)
--@ 4189 4190 | 反复不改或严重威胁任一即报告公共卫生委员，但单有反复未改不足请求州长宣告；须严重且通知未奏效并有紧急判断 | 假定委员同意后相关通知均已完成；只判断请求，不推已宣告或已获行动审批
theorem escalationTrigger (failed urgent : Bool) :
    escalation true false true failed urgent = (true,true,false) ∧
    escalation false true true failed urgent = (true,true,failed && urgent) ∧
    escalation false false true failed urgent = (false,false,false) := by decide +revert

def discretion (statute spirit : Bool) := !statute && spirit
def variation (injustice spirit compatible : Bool) := injustice && spirit && compatible
def priority (sanitaryConflict current sanitary : Bool) := if sanitaryConflict then sanitary else current
--@ 4192 4193 4105 | 与§127A卫生规范冲突按后者，法定要求不在451豁免范围，DYS个案例外有明显不公仍须兼容其他法 | 冲突已外部确认，仅本款优先；豁免及变通均为可裁量
theorem statutoryLimit (rule : Bool) :
    priority true rule false = false ∧ discretion true true = false ∧
    variation true true false = false ∧ variation false true true = false := by decide +revert

def roomTest (minutes : Nat) (adjacent exterior : Bool) :=
  (!decide (minutes < 600) || adjacent) && (!decide (600 < minutes) || exterior)
def leftEdit (minutes : Nat) (adjacent exterior : Bool) :=
  if minutes ≤ 600 then adjacent else exterior
def rightEdit (minutes : Nat) (adjacent exterior : Bool) :=
  if minutes < 600 then adjacent else exterior
def naturalRecommendation (visible : Bool) := visible
--@ 4151 4158 4111 | 给较短支或较长支添等号的两种假设修订，结果不同恰在600分钟且两种采光条件异值；可见自然光、邻室开口够大但没有外景即反例 | adjacent为经邻室至少三平方英尺取得自然光，exterior为相应大小且有室外景，固定其他资格；原式true只表示未违反两条条件句，非全部合规
theorem editsDiffer (m : Nat) (adjacent exterior : Bool) :
    (leftEdit m adjacent exterior ≠ rightEdit m adjacent exterior ↔
      m = 600 ∧ adjacent ≠ exterior) ∧
    roomTest 600 true false = true ∧ naturalRecommendation true = true ∧
    leftEdit 600 true false = true ∧ rightEdit 600 true false = false := by
  rcases Nat.lt_trichotomy m 600 with h|h|h
  · simp [leftEdit,rightEdit,roomTest,naturalRecommendation,h,Nat.le_of_lt h,Nat.ne_of_lt h]
  · subst m; simp [leftEdit,rightEdit,roomTest,naturalRecommendation]
  · simp [leftEdit,rightEdit,roomTest,naturalRecommendation,Nat.not_lt.mpr (Nat.le_of_lt h),Nat.not_le.mpr h,Nat.ne_of_gt h]

def linens (sheets towels : Nat) (weekly shared washcloth : Bool) :=
  (2 ≤ sheets ∧ 2 ≤ towels ∧ weekly = true,shared = false ∧ washcloth = true)
def youthBed (inches : Nat) (pillow mattress cover : Bool) :=
  8 ≤ inches ∧ pillow = true ∧ mattress = true ∧ cover = true
--@ 4047 4048 4049 4050 4116 4118 | 两编双床单双毛巾周洗共同项之外，普通监所禁公用毛巾且需洗布；DYS床脚七寸虽离地仍不足八寸，阻燃枕、垫、罩另核 | 固定所需用品清洁完好，普通仅比高于地板及床架，DYS另须按需清洗更换
theorem furnishedBed :
    (linens 2 2 true true true).1 ∧ ¬(linens 2 2 true true true).2 ∧
    0 < (7:Nat) ∧ ¬youthBed 7 true true true ∧ youthBed 8 true true true ∧
    ¬youthBed 8 false true true ∧ ¬youthBed 8 true true false := by
  unfold linens youthBed
  decide

def facilityAccess (near available toiletPaper soap towel dryer youth : Bool) :=
  near && available && toiletPaper && soap && (towel || (youth && dryer))
--@ 4051 4052 4053 4119 4120 4121 4122 | 住民员工可随时用且靠近厕所的洗手处，仅电干手设备可满足DYS干手选项，但普通监所寝区外要求一次性毛巾 | 固定住民个人纸皂另足，非食品区，未把手部用品例外扩至纸皂，时段及距离均合规
theorem exteriorSink (towel dryer : Bool) :
    (facilityAccess true true true true towel dryer true ≠
      facilityAccess true true true true towel dryer false ↔ towel = false ∧ dryer = true) ∧
    facilityAccess true false true true true true true = false ∧
    facilityAccess false true true true true true false = false ∧
    facilityAccess true true false true true true false = false := by decide +revert

def fixtureRatio (youth : Bool) (female toilets sinks feet : Nat) :=
  female ≤ (if youth then 6 else 8)*toilets ∧
  female ≤ (if youth then 6 else 12)*sinks ∧ feet ≤ 75
def lockedCell (locked inside flushing : Bool) := !locked || (inside && flushing)
--@ 4054 4055 4123 4124 4125 | 24名女性连续可达普通监所共用设施的三厕两盆方案，DYS须四厕四盆；75尺均为上限，锁闭监室不能用共享方案替代 | 仅全组人数整除例，无小便器；普通共享限无需单独装设且可独立连续使用，锁闭内置含运行和水温条件
theorem fixtureFloor (feet : Nat) :
    (fixtureRatio false 24 3 2 feet ↔ feet ≤ 75) ∧
    ¬fixtureRatio true 24 3 2 feet ∧ fixtureRatio true 24 4 4 75 ∧
    lockedCell true false true = false ∧ lockedCell true true false = false := by
  simp [fixtureRatio,lockedCell]

def usableFixture (cleanable odorless pot : Bool) := cleanable && odorless && !pot
def foodSink (liquid towel dispensers : Bool) := liquid && towel && dispensers
--@ 4056 4057 4127 4128 4126 | 两编容易清洁且无异味不改变禁用便壶，普通监所食品部门还须液皂、纸巾及分配器 | 限night soil pots，普通非食品区要求不反向排除额外条件
theorem hygiene (pot dispenser : Bool) :
    usableFixture true true pot = !pot ∧ usableFixture false true false = false ∧
    foodSink true true dispenser = dispenser ∧ foodSink false true true = false := by decide +revert

def newWing (opened remodel : Nat) := 20030102 < opened ∨ 20030102 < remodel
def youthShowers (residents fixtures : Nat) := residents ≤ 6 * fixtures
def releaseShowers (residents fixtures : Nat) := residents ≤ 8 * fixtures
def ordinaryShowers (residents fixtures : Nat) :=
  1 ≤ fixtures ∧ residents ≤ 12 + 15*(fixtures-1)
--@ 4045 4058 4129 4130 | 2003年1月2日已在用的DYS部分次日大修触发新卫浴项；24人DYS需四组、普通两组可足、释放前设施三组 | 以有效日期及符合定义的翻修外给，零代表未翻修；普通无特别豁免，按首12及以后每15容量建模，释放前按任一零头
theorem showerComparison :
    ¬newWing 20030102 0 ∧ newWing 20030102 20030103 ∧
    ¬youthShowers 24 3 ∧ youthShowers 24 4 ∧ ordinaryShowers 24 2 ∧
    ¬releaseShowers 24 2 ∧ releaseShowers 24 3 ∧ ¬releaseShowers 17 2 := by
  unfold newWing youthShowers ordinaryShowers releaseShowers
  decide

def privacyBath (separate partition waived : Bool) := separate && (partition || waived)
def showerFloor (nonslip drained duckboard daily : Bool) := nonslip && drained && !duckboard && daily
--@ 4059 4060 4061 4131 4132 4133 | 普通监所获隔板个案豁免不免男女分室，两编淋浴防滑、排水、禁格板及日清仍相互独立 | 固定主管已基于安保需要豁免普通隔板，DYS只比共同义务，按需加清另核
theorem bathPrivacy (separate : Bool) :
    privacyBath separate false true = separate ∧ showerFloor true true true true = false ∧
    showerFloor true true false false = false ∧ showerFloor true true false true = true := by
  decide +revert

def drink (approved constant quantity : Bool) := approved && constant && quantity
def connection (youth both cross : Bool) :=
  if youth then both && cross else both || cross
--@ 4062 4063 4068 4134 4135 4141 | 固定主水源批准、饮水量可及性足，互连附加项按450.132的and与451.131的or读，结果差异恰为双源批准与连接批准异值 | 限饮用或烹调实有物理互连，both为两水源均获批，cross为连接批准；仅对照原文，不推其他法允许未批准供水
theorem conjunctionAtSource (both cross : Bool) :
    (connection true both cross ≠ connection false both cross ↔ both ≠ cross) ∧
    drink true true true = true ∧ drink false true true = false ∧ drink true false true = false := by
  decide +revert

def temperature (youth shower : Bool) (f : Nat) :=
  if youth && shower then f = 112 else 110 ≤ f ∧ f ≤ 130
--@ 4064 4065 4136 | DYS淋浴控制器按112华氏度标定，120度在手盆与普通监所卫生用水区间内仍不足以证明标定 | 量取标定与供应分别测试，共同使用区间内部值，不推实际安全温度
theorem notOneSetpoint :
    temperature true false 120 ∧ temperature false true 120 ∧
    ¬temperature true true 120 ∧ temperature true true 112 := by unfold temperature; decide

def sewer (youth publicAvailable connected approvedPrivate sound : Bool) :=
  sound && (connected || (approvedPrivate && (youth || !publicAvailable)))
--@ 4066 4067 4139 4140 | 合规私排在公共系统可用时不满足451公共优先文字，450相应二择一未写此限；泄漏两路均不过 | 仅比两编明示路由，已批准私排的合法性另受管道法约束，不推私排实可使用
theorem disposalPriority (available : Bool) :
    sewer true available false true true = true ∧
    sewer false available false true true = !available ∧
    sewer true true true false false = false ∧ sewer false false false true false = false := by
  decide +revert

def foodServices (code water iceSource handling commonCup : Bool) :=
  code && water && iceSource && handling && !commonCup
--@ 4071 4072 4145 4137 4138 | 两编均转食品卫生规范，普通监所食品区冷热水不免冰源批准及卫生处理；DYS另禁共用饮杯 | 把两地共同审查表作合取，末项仅DYS、用水及冰仅普通，未把单编条文当另一编义务
theorem kitchenAudit (source common : Bool) :
    foodServices true true source true common = (source && !common) ∧
    foodServices true false true true false = false ∧ foodServices false true true true false = false := by
  decide +revert

def ventilation (code continuous : Bool) := code && continuous
def screenDoor (mesh : Nat) (slides closes : Bool) := 16 ≤ mesh ∧ (slides = true ∨ closes = true)
--@ 4069 4142 4143 | 两编通风建筑标准与全天充分条件并存，普通监所外通风侧滑纱门可免自闭不能免16目 | 450.140只取首段，尾部误印440.141不作450.141依据；仅外通风门，已密合
theorem sliding (mesh : Nat) :
    (screenDoor mesh true false ↔ 16 ≤ mesh) ∧ ¬screenDoor 16 false false ∧
    ventilation true false = false ∧ ventilation false true = false := by simp [screenDoor,ventilation]

def smoking (young staffOrResident health food smokingOrLit tobacco : Bool) :=
  if young then staffOrResident && tobacco else (health || food) && smokingOrLit
--@ 4073 4150 | DYS员工用无烟烟草在设施内仍触发；普通监所保健区访客仅持点燃烟品也触发地点禁令 | 仅两明文项，不从本条未命中推出许可，不扩张至电子产品
theorem possession :
    smoking true true false false false true = true ∧ smoking false false true false true false = true ∧
    smoking false true false true true true = true ∧ smoking false true false false true true = false := by decide

def hazard (prominent safe dedicated separated : Bool) :=
  prominent && safe && dedicated && separated
--@ 4074 4075 | 标识醒目且使用无害不代闲置时锁具专柜，清洁剂与有毒物同区亦不合分储 | 仅审查管理责任，不推其他分类
theorem storageAreas (dedicated separated : Bool) :
    hazard true true dedicated separated = (dedicated && separated) ∧
    hazard false true true true = false := by decide +revert

def clothing (youth allowed adequate : Bool) := youth || !(allowed && adequate)
def weeklyLaundry (access unavailable service : Bool) := access || (unavailable && service)
--@ 4076 4077 4146 4147 | 自带衣物获准且足够时普通监所供衣触发消失，DYS无此条件；无法开放洗衣时确保代洗不由供衣替代 | 普通限安保原因，DYS按每周供给，普通代洗频次不据本项推定
theorem ownClothes (service : Bool) :
    clothing false true true = false ∧ clothing true true true = true ∧ clothing false false true = true ∧
    weeklyLaundry false true service = service ∧ weeklyLaundry false false true = false := by decide +revert

def outdoorYouth (weather offered bothSpaces : Bool) := (!weather || offered) && bothSpaces
def recreation (general : Bool) (days minutes : Nat) := (if general then 7 else 5) ≤ days ∧ 60 ≤ minutes
--@ 4078 4079 4148 | DYS天气不许可不抵室内外场地义务；普通机构五日各一小时可过特别管理单位门槛但非普通住民每日下限 | 无安保或安全偏离、完整周，时长取各提供日最小值，依A/B款shall读
theorem daysOutside :
    outdoorYouth false false false = false ∧ outdoorYouth true false true = false ∧
    recreation false 5 60 ∧ ¬recreation true 5 60 ∧ ¬recreation false 6 59 := by unfold recreation; decide

def exerciseArea (users peak : Nat) (covered : Bool) :=
  max (15 * peak) (if 100 ≤ users then (if covered then 1000 else 1500)
                   else if covered then 500 else 750)
--@ 4149 | 1999年7月1日后新建场地，总使用者99变100而同时峰值仍40，室外净面积下限750跳1500，室内600跳1000 | 单场地、少于100者可无限进入，室内净高至少18尺另足，单位平方英尺；区分总人数与同时在场
theorem areaThreshold :
    exerciseArea 99 40 false = 750 ∧ exerciseArea 100 40 false = 1500 ∧
    exerciseArea 99 40 true = 600 ∧ exerciseArea 100 40 true = 1000 := by decide

def spaced (bunk triple : Bool) (halfFeet headFeet : Nat) :=
  triple = false ∧ (if bunk then 9 else 6) ≤ halfFeet ∧ 6 ≤ headFeet
--@ 4081 | 少年设施双层床4尺半间隔不能抵头距6尺，三层床再宽也不足 | 以半英尺计床间、人头间距另以英尺计，限定分配多人卧室
theorem twoDistances :
    spaced false false 6 6 ∧ ¬spaced true false 8 6 ∧ spaced true false 9 6 ∧
    ¬spaced true false 9 5 ∧ ¬spaced true true 12 10 := by unfold spaced; decide

def usableArea (total low : Nat) := total - low
def ordinarySpace (old dorm : Bool) := if old || dorm then 60 else 70
--@ 4152 4153 4154 4111 | 旧设施与新宿舍每人推荐60平方英尺，新单人短时监室70；75中有10不足八尺，扣除后仅过前两基准 | 仅.300推荐文字，非隔离、普通每日少于十小时，不把建议当作独立强制标准
theorem lowCeiling :
    ordinarySpace true false ≤ usableArea 75 10 ∧ ordinarySpace false true ≤ usableArea 75 10 ∧
    ¬ordinarySpace false false ≤ usableArea 75 10 := by unfold ordinarySpace usableArea; decide

def warmth (day : Bool) (belowMinus15 temp : Nat) :=
  (if day then 68 else 64) ≤ temp + belowMinus15 ∧ temp ≤ 78
def advisedHeat (thermal guarded : Bool) := thermal && guarded
--@ 4083 4155 4156 | 供暖季外温负17度按可选足额减免白天下限66，两编温度数字相同但普通监所写should，另建议防护可触及热源 | 固定正午、严寒折减按每低一度减一度、合格测点，夜间另取凌晨；不裁其他强制规范
theorem coldSeason (t : Nat) :
    (warmth true 2 t ↔ 66 ≤ t ∧ t ≤ 78) ∧ warmth false 2 62 ∧
    ¬warmth false 2 79 ∧ advisedHeat true false = false := by
  simp [warmth,advisedHeat]

def reading (youth natural : Bool) (watts intensity : Nat) :=
  natural = true ∧ 60 ≤ watts ∧ (if youth then 100 else 20) ≤ intensity
--@ 4084 4085 4086 4157 4158 4159 | 卧室可见自然光且60瓦时，桌面20至不足100英尺烛光仅达到普通监室的相应建议，无自然光不由增瓦补足 | 插座等已足，DYS须满足两类光照，普通.300仅建议
theorem lightGap (i : Nat) :
    ((reading false true 60 i ∧ ¬reading true true 60 i) ↔ 20 ≤ i ∧ i < 100) ∧
    ¬reading true false 120 200 ∧ ¬reading false true 59 100 := by simp [reading]

def cord (underRug opening sameRoom portable : Bool) :=
  !underRug && !opening && sameRoom && portable
def lighting (laundry stairs court : Bool) := laundry && stairs && court
--@ 4087 4088 4160 4161 4162 | 同室便携电器延长线排除于临时线不解除穿门及地毯禁限，洗衣照明不代楼梯及普通监所另列庭院照明 | 固定同室、接便利用插座及开关，DYS.344列楼梯，庭院仅普通建议；不把同室写成普通.346明示前提
theorem cordNotException (rug doorway : Bool) :
    cord rug doorway true true = (!rug && !doorway) ∧
    lighting true false true = false ∧ lighting true true false = false := by decide +revert

def stairs (steps : Nat) (left right : Bool) := 3 ≤ steps → left = true ∧ right = true
def finish (height : Nat) (floorOK wallOK : Bool) :=
  48 ≤ height ∧ floorOK = true ∧ wallOK = true
--@ 4045 4113 4090 4164 4091 4165 | 三级台阶达到两编楼梯定义，两侧防护不可缺一；浴区墙面47寸也未及双方48寸标准 | 少年设施按建筑规范条件已满足，成年.300为建议，单算所列扶护及不吸水可清洁材料
theorem matchingThresholds :
    stairs 2 false false ∧ ¬stairs 3 true false ∧ stairs 3 true true ∧
    ¬finish 47 true true ∧ finish 48 true true ∧ ¬finish 48 false true := by
  unfold stairs finish
  decide

def upkeep (youth inside outside dry hazardFree : Bool) :=
  inside && (!youth || outside) && dry && hazardFree
def asbestosResponse (environment labor : Bool) := environment && labor
--@ 4089 4092 4082 4163 4166 | 内部整洁并消除慢性潮湿不代表DYS外部整洁，石棉缺陷整改转两套规则不得二选一 | 固定外部欠整洁但结构防水已足，普通.353仅比较内务建议，不推其他外部要求不存在
theorem exteriorConditions (outside : Bool) :
    upkeep true true outside true true = outside ∧ upkeep false true outside true true = true ∧
    upkeep true true true false true = false ∧ asbestosResponse true false = false ∧
    asbestosResponse false true = false := by decide +revert

def pestRule (youth prevention safe licensed certified : Bool) :=
  prevention && safe && (licensed || (!youth && certified))
--@ 4093 4094 4167 4168 | 防范措施与已有虫害时人员资格分开，普通.361明载认证或许可，DYS只写许可 | 限逐字列项，证件是否实际互认外给，不认定只有认证者可依法操作，.300整体建议与独立shall并列记载
theorem credentialWording (licensed certified : Bool) :
    (pestRule true true true licensed certified ≠ pestRule false true true licensed certified ↔
      licensed = false ∧ certified = true) ∧
    pestRule true false true true true = false ∧ pestRule false true false true true = false := by
  decide +revert

def waste (mixed tight adequate cleaned daily : Bool) :=
  (if mixed then tight else adequate) && cleaned && daily
--@ 4095 4096 4097 4098 4169 4170 4171 4173 | 睡眠区与厨房混合垃圾需紧盖，其他废弃物容量须足两次清运间积存；每日清除不抵每次清空后清洁 | DYS与普通分别按原文shall或should、necessary读，固定两编相应地点及无争议分类，其他储存与终处符合
theorem wasteCycles (tight enough : Bool) :
    waste true tight enough true true = tight ∧ waste false tight enough true true = enough ∧
    waste true true true false true = false ∧ waste false true true true false = false := by decide +revert

def appliance (used suitable installed operated : Bool) :=
  !used || (suitable && installed && operated)
--@ 4172 4140 | 不用食品废物研磨器无其专项要求，使用时符合管道安装法仍需设备与运行条件；不用也不免一般管道要求 | 一般管道完好无漏及法典合规归入pipes，.373在推荐章内用shall，未判执法强度
theorem grinderScope (pipes : Bool) :
    (appliance false false false false && pipes) = pipes ∧
    appliance true false true true = false ∧ appliance true true true false = false := by decide +revert

def egress (count : Nat) (unlocked unblocked : Bool) :=
  2 ≤ count ∧ unlocked = true ∧ unblocked = true
def evacuation (youth rehearsed submitted approved : Bool) :=
  rehearsed && (if youth then submitted else approved)
--@ 4099 4100 4101 4174 4175 4176 | 双出口不能替代及时解锁，已演练书面计划送审未批符合DYS提交项但未达普通监所审批建议 | 固定DYS立即可达、普通走廊远隔，未阻塞排除安保例外，送审含请求核准，不据此断言可运营
theorem reviewNotApproval :
    ¬egress 2 false true ∧ ¬egress 1 true true ∧ egress 2 true true ∧
    evacuation true true true false = true ∧ evacuation false true true false = false := by
  unfold egress
  decide

def fireReview (inspection occupancy consulted building : Bool) :=
  (inspection,occupancy && consulted && building)
--@ 4102 4177 4178 | DYS当前检查证与普通监所I-1使用入住证明不可互代，后者也不能替代消防咨询计划及适用建筑规范 | 仅比各编原文，.383(A)为建议，.383(B)及.384用shall，外部建筑规范版本未裁
theorem firePaper (code : Bool) :
    fireReview true false true true = (true,false) ∧
    fireReview false true true code = (false,code) ∧ fireReview true true false true = (true,false) := by
  decide +revert

def quiet (day : Bool) (db : Nat) := db ≤ if day then 70 else 45
def youthQuiet (mental physical : Bool) := !mental && !physical
--@ 4103 4179 | 普通监所日夜建议阈值差为超过45至70分贝，少年设施按心理或身体伤害判不能只看该数 | 固定正午与午夜，不以音量数字推医学伤害
theorem noise (db : Nat) :
    ((quiet true db ∧ ¬quiet false db) ↔ 45 < db ∧ db ≤ 70) ∧
    youthQuiet false true = false ∧ youthQuiet true false = false := by simp [quiet,youthQuiet,and_comm]

-- 分别输出未满足的强制项与建议项，另列 .374 的 necessary 文字。
-- pure 表示只有普通无机废弃物，!pure 为混合垃圾，后者不在本测试中拆算独立杂物容量。
def wasteDefect (pure tight capacity : Bool) (empty clean : Nat) :=
  !(if pure then capacity else tight) || decide (clean < empty)
def disposalEffect (youth pure tight capacity : Bool) (empty clean : Nat) :=
  let deficit := wasteDefect pure tight capacity empty clean
  (youth && deficit, !youth && deficit)
--@ 4095 4096 4097 4169 4170 4171 4111 | 共同实质缺陷在450命中强制项、451命中建议项；仅普通杂物时用两次运走间容量，混合时单测密盖，每次清空均须分别核清理 | 只比较两套.370至.372选定条件，清理数为一一匹配合规的清空事件数；不因450.371的all而排除混合中杂物另受其约束
theorem forceByFacility (youth pure tight capacity : Bool) (empty clean : Nat) :
    ((disposalEffect youth pure tight capacity empty clean).1 = true ↔
      youth = true ∧ ((if pure then capacity else tight) = false ∨ clean < empty)) ∧
    ((disposalEffect youth pure tight capacity empty clean).2 = true ↔
      youth = false ∧ ((if pure then capacity else tight) = false ∨ clean < empty)) := by
  simp [disposalEffect,wasteDefect]

def frequent (youth sleeping cellBlock kitchen otherHab daily : Bool) :=
  let area := kitchen || otherHab || (if youth then sleeping else cellBlock)
  (youth && area && !daily, !youth && area && !daily)
--@ 4097 4098 4171 4173 | 少年睡房明文每日移除与普通监区每日处置必要性分列，厨房两边均列；一天两次清空只清理一次会漏掉一项，反向无清空不免日要求 | 第一位为450的must缺陷，第二位为451的necessary缺陷；两类地点独立测试，未决定后者执行强度，地点与频度之外条件另给
theorem twoFrequencies (youth : Bool) :
    frequent true true false false false false = (true,false) ∧
    frequent false false true false false false = (false,true) ∧
    frequent youth false false true false false = (youth,!youth) ∧
    frequent youth false false true false true = (false,false) ∧
    disposalEffect youth true true true 2 1 = (youth,!youth) ∧
    disposalEffect youth true true true 0 0 = (false,false) := by decide +revert

def hardshipCheck (hard religious communicable : Bool) :=
  hard && !(religious && !communicable)
def examRecord (third privacyOk detailed approved : Bool) := third && privacyOk && detailed && approved
--@ 3409 3410 3414 3416 | 困难且书面宗教请求时传染病事项仍留在检查范围；第三人在场不能替代隐私，详录也须核表式 | 只测.200(A)无个人服务情形的宗教抗辩，与依法实际完成的必检项目记录，未推定具体疾病
theorem religiousException (c : Bool) :
    hardshipCheck true true c = c ∧ hardshipCheck true false c = true ∧
    examRecord true false true true = false ∧ examRecord true true true false = false := by decide +revert

def annualScreen (grade : Nat) (extra : Bool) :=
  (decide (grade ≤ 5) || extra,decide (grade ≤ 3) || extra,decide (grade ∈ [1,4,7,10]))
--@ 3411 3412 3413 | 已入学公校生四五年级仍按年筛视力，听力年度线已过，四年级另有身高体重；地方可增加听视筛频次 | 取一至五年级，非入学年；无宗教请求或豁免，第三位为体测最低年级表，不含其他学段各一次要求
theorem gradeFour :
    annualScreen 3 false = (true,true,false) ∧ annualScreen 4 false = (true,false,true) ∧
    annualScreen 5 false = (true,false,false) ∧ annualScreen 4 true = (true,true,true) := by decide

def schoolWaiver (privacy written alternative budget : Bool) (months : Nat) :=
  !privacy && written && alternative && !budget && decide (months ≤ 12)
def bmiDisclosure (guardian written : Bool) := !guardian && !written
--@ 3412 3415 | 年内合格替代计划不能豁免BMI保密；向非监护第三人披露个别资料无书面许可触禁；减支或十三个月请求不能走普通豁免 | 排除父母等法定接收人，guardian含父母，分开家长许可与书面行政申请，限初次裁量门槛
theorem noPrivacyWaiver (w : Bool) :
    schoolWaiver true true true false 12 = false ∧ bmiDisclosure false w = !w ∧
    schoolWaiver false true true false 12 = true ∧ schoolWaiver false true true true 12 = false ∧
    schoolWaiver false true true false 13 = false := by decide +revert

def bandTraining (publicSecondary miaa band sport : Bool) :=
  (publicSecondary || miaa) && (band || sport)
def seasonEntry (parent child proof signedBoth coaches : Bool) :=
  parent && child && proof && signedBoth && coaches
--@ 3420 3421 3423 3424 31527 | 六年级起适用公校或协会学校的课外行进乐队也触发培训；同年再赛季即使培训已证也仍须双签新表并赛前转全体教练 | 学生参加符合定义的学校活动，首项只判断规章范围，不缩小成文法所有公校范围；proof含学校签到等替代
theorem bandAndSeason (p m : Bool) :
    bandTraining p m true false = (p || m) ∧
    seasonEntry true true true false true = false ∧ seasonEntry true true true true false = false ∧
    seasonEntry true true true true true = true ∧ seasonEntry false true true true true = false := by decide +revert

def injuryReports (inSeason atPractice injured : Bool) :=
  (inSeason && !atPractice && injured,atPractice && injured)
def headReview (coach nurse physician trainerOn trainer : Bool) :=
  (coach && nurse && (!trainerOn || trainer),nurse || physician)
--@ 3424 3429 3425 3430 3431 | 赛季内非活动头伤由家长报，训练头伤由教练报；在岗训练师缺审与校医代审分别检验 | 只比训练与活动外两情形，既往伤阳性赛前表，选取.009学校及时审查的一部分与.015(C)护士本人安排，校医代审不当然满足前者
theorem distinctReviewer (onStaff : Bool) :
    injuryReports true false true = (true,false) ∧ injuryReports true true true = (false,true) ∧
    headReview true false true onStaff true = (false,true) ∧
    headReview true true false onStaff false = (!onStaff,true) := by decide +revert

def returnGate (sameDay trained verification filed consultation : Bool) :=
  !sameDay && trained && verification && filed && consultation
--@ 31527 3427 3429 | 疑似脑震荡须移出，即使取得文件也不能回原场；持证训练师单签缺医师会商不足 | 由.013移出并由已登记.010(A)提供同日扩大限制，回原场禁令直接来自§222(c)，提交体育主任，不测其他签字人与临床适宜性
theorem clearanceLimited (consult : Bool) :
    returnGate true true true true consult = false ∧
    returnGate false true true true consult = consult ∧ returnGate false true true false consult = false := by decide +revert

def headStats (forms students recordedForms recordedStudents : Nat) :=
  forms = recordedForms ∧ students = recordedStudents
def annualCountDuty (delegated request inspection review : Bool) :=
  (!delegated,request || inspection || review)
--@ 3428 3432 3433 | 一名队员赛内两报加一份活动外报告使表数三而活动内受伤人数一；另委统计不取消学校受检出示义务 | 固定两次活动内头伤兼疑似脑震荡，同一学生，毕业前一年内，表外等价件亦计；交替保存年限不裁
theorem distinctHeadCounts :
    headStats 3 1 3 1 ∧ ¬headStats 3 1 3 3 ∧ annualCountDuty true false true false = (false,true) ∧
    annualCountDuty false false false false = (true,false) := by unfold headStats; decide


def delegation (registered trained supervised onDuty accessible fluent interpreter : Bool) :=
  registered && trained && supervised && onDuty && accessible && (fluent || interpreter)
--@ 3455 3456 3458 3461 | 常规校内委托可用即时口译满足学生沟通，缺注册、培训、监督或当值护士仍不通过 | 限校规准许的普通非注射个案，医嘱读写及与护士沟通另足；可远程咨询不等于无需在岗
theorem ordinaryDelegation (i : Bool) :
    delegation true true true true true false i = i ∧
    delegation false true true true true true i = false ∧ delegation true true false true true true i = false ∧
    delegation true true true false true true i = false ∧ delegation true false true true true true i = false := by
  decide +revert

def selfWriting (own caregiver request order : Bool) :=
  (own || caregiver) && (!request || order)
def exceptionalDelivery (special notice quantity recorded : Bool) := special && notice && quantity && recorded
--@ 3460 3462 | 已依法自决的学生可免照护人书面授权，不能免护士另索的书面医嘱，协议要求交付时例外交付仍查预告和数量 | 仅.006(5)(6)和.008(A)数量及特殊交付，固定协议及其他条件齐，不就§12F范围作推断
theorem ownPermission (req order : Bool) :
    selfWriting true false req order = (!req || order) ∧ selfWriting false false req order = false ∧
    exceptionalDelivery true false true true = false ∧ exceptionalDelivery true true false true = false ∧
    exceptionalDelivery true true true false = false := by decide +revert

def limitedRegistration (renewed trained danger available : Bool) :=
  renewed && trained && danger && !available
--@ 3464 3465 3461 | 两种有限特别登记都要求年度政策重批及相应培训，校外行程并不免除危及生命和护士不能即时到场的条件 | 固定常规学校活动和规定产品，trained各按.010或.011分给，不推定普通培训等同于任何专项资格
theorem fieldTrip (available : Bool) :
    limitedRegistration true true true available = !available ∧
    limitedRegistration true true false available = false ∧ limitedRegistration false true true available = false ∧
    limitedRegistration true false true available = false := by decide +revert

def correction (omittedLogged waiver : Bool) (sinceSent : Nat) :=
  !omittedLogged && !waiver && decide (30 < sinceSent)
def drugWaiver (burden hazard spirit compensation written : Bool) :=
  burden && !hazard && spirit && compensation && written
--@ 3463 3466 3467 | 漏服日志缺处置记录且未豁免，发缺陷书后第三十一工作日首报逾期；有困难但危及安全或无补偿措施不能获准豁免 | 仅该一项违规，经检查已送达，发出与收到允许异日，首报内容另足；waiver为实际有效许可
theorem missedLog :
    drugWaiver true true true true true = false ∧ drugWaiver true false true false true = false ∧
    correction false false 30 = false ∧ correction false false 31 = true ∧ correction false true 31 = false := by decide

def schoolProof (letter miis details exempt evidence immune : Bool) :=
  ((letter || miis) && details) || exempt || evidence || immune
--@ 3473 3474 3475 | 外州来读私立小学者也可用有日期的MIIS详报，缺明细时符合指南的书面免疫证明仍可独立满足例外 | letter含签名日期，details含年月及种类和现行要求；其他文件例外依各自法定条件，专就.500
theorem alternateProof (i : Bool) :
    schoolProof false true true false false i = true ∧ schoolProof false true false false false i = i ∧
    schoolProof false false false false true i = true ∧ schoolProof false false false true false i = true := by
  decide +revert

def dormitory (danger religion emergency waiver track : Bool) (days : Nat) :=
  let exc := danger || (religion && !emergency) || waiver
  (exc || (track && decide (days ≤ 30)),exc)
--@ 3477 | 新生宿舍脑膜炎证书后补路径允许注册却不当然可开课；紧急情形仅排除本条宗教分支，不自动排除已签批准拒绝书 | 适用全日制，注册时尚无证，第一位按实际补交回算，第二位为补交前上课；track含查漏追踪，排除其他公卫命令
theorem registerNotAttend (d : Nat) :
    dormitory false true true false true d = (decide (d ≤ 30),false) ∧
    dormitory false true true true false d = (true,true) ∧ dormitory false true false false false d = (true,true) := by
  simp [dormitory]

def campTarget (children outsideSummerDays : Nat) (dropIn : Bool) :=
  decide (5 ≤ children ∧ outsideSummerDays ≤ 14) && !dropIn
def fluDistribution (month : Nat) := decide (month = 8 ∨ month = 9)
--@ 31522 3479 31534 | 非夏季非广告娱乐营五人十四天进入脑膜炎信息规制范围，纯随到随用排除；中学流感资料另有八九月窗口 | 假设连续开营、合格营利且无其他排除，合格儿童均为未成年非亲友；另取十五岁中学生，不把流感时间移植到营地
theorem campAndSchool :
    campTarget 5 14 false = true ∧ campTarget 4 14 false = false ∧ campTarget 5 15 false = false ∧
    campTarget 5 14 true = false ∧ fluDistribution 8 = true ∧ fluDistribution 9 = true ∧ fluDistribution 10 = false := by
  decide

def charterScope (district charter meal unsweetened : Bool) :=
  (district || charter,(district || charter) && !meal && !unsweetened)
def foodCaps (main : Bool) (base add sodium : Nat) :=
  base + add ≤ (if main then 350 else 200) ∧ sodium ≤ (if main then 480 else 200)
--@ 3470 3471 31528 3500 3501 3503 | 特许学校属于健康咨询委员会范围，非联邦餐计划的竞争食品计入配食后按单点主菜与点心分能量钠双线 | 限第71章相应公校、实施后上课时普通售卖，排除筹款及活动；meal涵盖三项排除计划，unsweetened为无甜味碳酸水；未检查其余营养标准
theorem charterFood :
    charterScope false true true false = (true,false) ∧ charterScope false true false true = (true,false) ∧
    charterScope false true false false = (true,true) ∧ foodCaps true 300 50 480 ∧
    ¬foodCaps true 300 51 480 ∧ ¬foodCaps false 190 10 201 ∧ foodCaps false 190 10 200 := by unfold foodCaps; decide

def fatExceptions (seafood nutsOk : Bool) (fat saturated : Nat) :=
  (fat ≤ 35 ∨ nutsOk = true ∨ seafood = true) ∧ (saturated ≤ 10 ∨ nutsOk = true)
--@ 3503 | 无添加脂肪海鲜只豁免总脂肪，将此例外扩到饱和脂肪多放的恰是后者超过百分之十的项目 | 固定纯海鲜且不适用一盎司等其他例外，百分比按热量计，限脂肪两项
theorem seafoodAsymmetry (fat sat : Nat) :
    (fatExceptions true true fat sat ∧ ¬fatExceptions true false fat sat) ↔ 10 < sat := by
  simp [fatExceptions]


def miisGate (proper registered revoked objection : Bool) :=
  proper && registered && !revoked && !objection
def objectionFiled (hours : Nat) (changed : Bool) := hours ≤ 24 ∧ changed = true
--@ 31569 3482 3483 3485 3486 3487 | 合目的校护查询中，异议恰在已有批准注册且未撤权时改变跨站只读结论；提供者收表24小时内转送之外仍须改系统状态 | 固定非录入站的普通校护，不涉指定特权、部门本身或另具同意；注册含站点先行和本人批准；24小时只测转送
theorem crossSite (purpose approved revoked : Bool) :
    ((miisGate purpose approved revoked false ≠ miisGate purpose approved revoked true) ↔
      purpose = true ∧ approved = true ∧ revoked = false) ∧
    objectionFiled 24 true ∧ ¬objectionFiled 24 false ∧ ¬objectionFiled 25 true := by
  unfold objectionFiled
  decide +revert

def sharing (reported objected : Bool) := (!reported, !objected)
def sourceRequests (identity directWritten logWritten : Bool) :=
  (identity || directWritten,logWritten)
--@ 31569 3485 3489 3490 | 拒绝共享不免持照接种者申报；本人向提供者取副本通过身份核验不等于书面请求全部访问记录 | 向部门申请均满足其规定格式；第一组首位表示违反申报义务，次位仅为普通第三方的异议门槛，非直接许可
theorem recordsNotAudit (obj : Bool) :
    sharing false obj = (true,!obj) ∧ sharing true true = (false,false) ∧
    sourceRequests true false false = (true,false) ∧ sourceRequests false true true = (true,true) := by decide +revert

def restrictedInformation (court interstate maximum : Bool) :=
  (false && court,interstate && maximum)
def screeningOrder (court : Bool) := court
--@ 31569 3488 3491 3526 | 仅有法院命令，MIIS明文阻断，个体新生筛检资料有授权接收人例外；另行跨州登记交换协议须最大保密保障 | 仅两套保密规定各自的直接文字，授权确及本人资料，不主张推翻上位法令或当然交付
theorem orderByDataset (order : Bool) :
    ((restrictedInformation order false false).1 ≠ screeningOrder order ↔ order = true) ∧
    restrictedInformation true true false = (false,false) ∧ restrictedInformation true true true = (false,true) := by
  decide +revert

def assessorBase (facility mco : Bool) (age : Nat) :=
  facility && mco && decide (age < 65)
def assessmentSteps (required provided : Bool) (objected paid : Nat) :=
  (!required || provided) && decide (objected ≤ 15 ∧ paid ≤ 30)
--@ 3494 3496 3497 | 合格门诊手术中心的Medicaid管理式支付在六十五岁出现例外边界，医师费不进入；异议十五工作日与付款三十日不能替代必要资料 | 固定合格付款人无其他纳入排除；调整事项从各自寄信日计，书面要件齐且未延长，不计算税额
theorem facilitySurcharge (age : Nat) :
    assessorBase true true age = decide (age < 65) ∧ assessorBase false true age = false ∧
    assessmentSteps true true 15 30 = true ∧ assessmentSteps true false 15 30 = false ∧
    assessmentSteps true true 16 29 = false ∧ assessmentSteps true true 14 31 = false := by
  simp [assessorBase,assessmentSteps]

def transplantEligibility (groupMA stageLate : Bool) (nodes : Nat) (eligible approvals main affiliate : Bool) :=
  groupMA && (stageLate || decide (10 ≤ nodes)) && eligible && approvals && (main || affiliate)
def mandateAndOption (threshold additional : Bool) := (threshold,threshold || additional)
--@ 3504 3506 3507 3508 3509 | 176A团体州内主要工作地会员二期十枚淋巴结边界，两类适格场所择一，合试验资格未正式入组亦不排除保障；未达时可另增保 | 条款内定义限定为二期或三四期，许可机构、IRB、NCI等依原文各支给足，福利范围另核，绝不推医学适应性
theorem coverageThreshold (nodes : Nat) :
    ((transplantEligibility true false nodes true true true false ≠
      transplantEligibility true true nodes true true false true) ↔ nodes < 10) ∧
    transplantEligibility false true 12 true true true false = false ∧
    transplantEligibility true false 10 true false true true = false ∧
    mandateAndOption false true = (false,true) := by
  simp [transplantEligibility,mandateAndOption]

def programReview (cancer physicians patients report guidance : Bool) (meetings : Nat) :=
  if cancer then 3 ≤ meetings ∧ physicians = true ∧ patients = true
  else 2 ≤ meetings ∧ report = true ∧ guidance = true
--@ 3511 3512 3520 31337 | 年两会满足新生筛检最低次数但不足乳癌移植咨询委；后者提供试验选项信息应同时及医师和患者，前者还要年度质量报告和指导 | 对照两类公共卫生治理的最低频次及独立程序，必要额外会议、成员和其他职责另核
theorem differentBoards :
    programReview false false false true true 2 ∧ ¬programReview true true true false false 2 ∧
    ¬programReview true true false false false 3 ∧ ¬programReview false false false true false 3 := by
  unfold programReview
  decide

def refusalDue (first second : Bool) := (first || second,first && second)
def optionList (brochure website before : Bool) := brochure && website && before
--@ 31337 3521 3522 | 两名有监护权家长仅一人反对已触发说明，全体说明后宗教拒绝才到规章不实施及记录条件；试点清单网上公布不能替代事前资料 | 两人均为法定家长且初始意见在说明后不变，章条与规章分层；不裁定家长分歧的上位法后果
theorem unanimousReligious (x y : Bool) :
    ((refusalDue x y).1 ≠ (refusalDue x y).2 ↔ x ≠ y) ∧
    optionList false true true = false ∧ optionList true true false = false := by decide +revert

def birthInvoice (hospital : Bool) := (hospital,!hospital)
def parentContact (hospital provider parent : Bool) := hospital && provider && parent
def qualityResponse (days : Nat) (allData : Bool) := decide (days ≤ 30) && allData
--@ 3523 3524 3525 | 院外分娩账单由医院切至家长，院内通知医院与提供者仍不能替代提供者告知家长；质控索取三十日为上限 | 固定有筛检服务，院内两层通知，另有符合条件的完整资料索取，不把上限当作可无故等待期限
theorem newbornFollowUp :
    birthInvoice true = (true,false) ∧ birthInvoice false = (false,true) ∧
    parentContact true true false = false ∧ qualityResponse 30 true = true ∧ qualityResponse 31 true = false ∧
    qualityResponse 30 false = false := by decide

def studyData (department irb signed waived : Bool) :=
  department && irb && (signed || waived)
--@ 3526 | 可识别新生儿筛检研究资料，伦理豁免只在部门和伦理审查均已批准且缺家长书面同意时改变保密例外 | 单测.011(B)(9)研究路径，免同意与审查批准为不同判断
theorem consentWaiver (department irb signed : Bool) :
    (studyData department irb signed false ≠ studyData department irb signed true) ↔
      department = true ∧ irb = true ∧ signed = false := by decide +revert

def infantNotice (grams : Nat) (risk : Bool) (birthDay dischargeDay sent : Nat) :=
  ((decide (grams ≤ 2500) || risk) && decide (birthDay + 10 < sent),decide (dischargeDay + 10 < sent))
--@ 31754 31759 | 出生第三日出院第十一日通知，低重或高危出生通知逾期而未通过听筛的十日外限仍在 | 出生第零日，固定不能出院前告知且未通过，分别向州和家长与初保人送达，不忽略可行时提前义务
theorem clocksAtBirth (g : Nat) (risk : Bool) :
    infantNotice g risk 0 3 11 = (decide (g ≤ 2500) || risk,false) ∧
    infantNotice 2500 false 0 3 10 = (false,false) ∧ infantNotice 2501 false 0 3 14 = (false,true) := by
  simp [infantNotice]

def religiousBar (sincere hearingObjection heartObjection : Bool) :=
  (sincere && hearingObjection,sincere && heartObjection)
def alternativeTest (accurate available economical : Bool) := accurate && available && economical
--@ 31339 31759 | 仅就一种筛查持真诚宗教异议不外溢至另一种；替代心脏筛查有准确性仍须同时查可及和成本效益 | 新生儿出院前，首位听筛禁令次位先心筛禁令，各异议均由有权者提出；替代由部门裁量
theorem separateObjection :
    religiousBar true true false = (true,false) ∧ religiousBar true false true = (false,true) ∧
    religiousBar false true true = (false,false) ∧
    alternativeTest true false true = false ∧ alternativeTest true true false = false := by decide

def hearingProgram (failed recommended suppliedCommittee suppliedBoard : Bool) :=
  (failed,failed && recommended,!suppliedCommittee,suppliedBoard)
def missedPlan (hearing vision written : Bool) := (hearing || vision) && !written
--@ 31760 31759 31469 3411 | 四岁纯音未过先建议咨询，进一步建议后转认可中心；学校日常另有听筛失败书面方案，卫生部门向学校委员会供材与向卫生局供材有别 | 第三位为学校委员会供材义务违反，第四位为另行可选供材事实，不把新生儿自费顺位移植到四岁；另测校筛未过
theorem ageFourAndSchool (f : Bool) :
    hearingProgram true false true false = (true,false,false,false) ∧
    hearingProgram true true false true = (true,true,true,true) ∧
    missedPlan f false false = f ∧ missedPlan false true false = true ∧ missedPlan f true true = false := by decide +revert


def familyStatus (pregnant recentBirth custody loss : Bool) :=
  let post := recentBirth || custody || loss
  (pregnant || post,post)
def screenCare (primary pediatric objected : Bool) :=
  ((primary || pediatric),(primary || pediatric) && !objected)
--@ 31553 31554 | 单纯怀孕与刚接手监护的收养家长可同属围产定义，后者才独立满足产后定义；适格对象拒绝只排除确保筛查，未抹去提供选择 | 固定条定十二个月内各支；后项限本人初保或婴儿儿科，不类推§247(b)前后主体枚举差异
theorem perinatalDifference (p b c l : Bool) :
    ((familyStatus p b c l).1 ≠ (familyStatus p b c l).2 ↔
      p = true ∧ b = false ∧ c = false ∧ l = false) ∧
    screenCare false true true = (true,false) ∧ screenCare true false false = (true,true) := by decide +revert

def homeSupport (week : Nat) (home agreed otherRequestedFirst : Bool) :=
  decide (week ≤ 8) && (home || agreed) && otherRequestedFirst
def screeningReports (listed claims exemptCarrier chia : Bool) :=
  (!(listed && claims),!exemptCarrier && !chia)
--@ 31555 31554 3531 3532 3533 | 自愿家访八周和第三方先请求付款不替代筛查提供；六个月内完成筛查时机构直报例外取决于工具与申报，保险人另查CHIA | 限分娩后六周内初保、唯一上门访问为另一个案、已请求州付款，otherRequestedFirst仅表已向他方请求；第二组为直接年报必要性，排除仅牙视等主体
theorem reportingRoutes :
    homeSupport 8 false true true = true ∧ homeSupport 9 true true true = false ∧
    homeSupport 8 true false false = false ∧ screenCare true false false = (true,true) ∧
    screeningReports true true false false = (false,true) ∧ screeningReports false true false true = (true,false) ∧
    screeningReports true false true false = (true,false) := by decide

def unlistedTool (listed validClaims : Bool) := !(listed && validClaims)
--@ 3532 3533 | 保险人已向CHIA合规申报时，若错把提供者理赔申报普遍视作免直报，错放恰为理赔合规而有未列工具 | 直报期限为次年三月一日，固定适格人员，未列工具即使有合规理赔仍触(E)
theorem toolCounterexample (listed claims : Bool) :
    (unlistedTool listed claims ≠ (!claims)) ↔ listed = false ∧ claims = true := by decide +revert

def outOfState (waiting : Nat) (funded applicant : Bool) :=
  decide (waiting = 0) && funded && applicant
def forbiddenGrounds (commute ablePay : Bool) := commute || ablePay
--@ 31720 31723 | 州外符合条件儿童有适格申请且费用全付时仍受州内候补限制；不能仅因走读或能负担而设禁 | 限医院学校法规和其余规则均足，非当然录取，也不推断实际机构运行
theorem statePriority (w : Nat) :
    (outOfState w true true = false ↔ 0 < w) ∧ outOfState 0 false true = false ∧
    forbiddenGrounds true false = true ∧ forbiddenGrounds false true = true := by
  simp [outOfState,forbiddenGrounds]
  omega

def schoolPowers (necessary approvedAgent notifyGovernor notifyCouncil : Bool) :=
  (necessary,approvedAgent && (notifyGovernor || notifyCouncil))
def visitsSchool (monthly quarterly half trustees : Nat) (report : Bool) :=
  2 ≤ monthly ∧ trustees < 2 * quarterly ∧ half = trustees ∧ report = true
--@ 31721 31722 31724 | 必要任命权不替代基金转委通知，季度半数非多数，半年全员检查仍须书面记录 | 各检查取独立抽查期且人数为实际出席受托人，基金转委对合格公司且通知州长或议事会，排除其他限制
theorem trusteesReview :
    schoolPowers true true false false = (true,false) ∧ schoolPowers true true false true = (true,true) ∧
    ¬visitsSchool 2 3 6 6 true ∧ visitsSchool 2 4 6 6 true ∧ ¬visitsSchool 2 4 6 6 false := by
  unfold visitsSchool
  decide

def wardBuildings (oversight assigned appropriation restrictShare : Bool) :=
  (oversight && assigned && appropriation,!restrictShare)
def wardOrder (trustees written notice : Bool) := (trustees && written,notice)
--@ 31719 31726 31727 31728 | 州监护医院建设须监督、相应分派与拨款，明确限制共享的建筑另核；接收需董事认可和授权书令，出院通知独立 | 建设与既有财产的共享权分列，固定其他条件，未推定部门监督取代董事认可
theorem wardPowers :
    wardBuildings true true false false = (false,true) ∧ wardBuildings true true true true = (true,false) ∧
    wardBuildings false true true true = (false,false) ∧ wardOrder true false true = (false,true) ∧
    wardOrder false true true = (false,true) ∧ wardOrder true true false = (true,false) := by decide

def registryBudget (appropriated credit registryActive : Bool) :=
  (appropriated && !credit,!registryActive)
--@ 31565 31569 | 普及免疫计划管理受拨款限制，有收入时须入普通基金；不能将此拨款条件照移至登记系统设立条款 | 固定计划已获拨款有收入、或无款无收入，第二位仅为§24M文本不含同项条件，不判断拨款法或财政事实
theorem registryIndependent (funded : Bool) :
    registryBudget true false true = (true,false) ∧ registryBudget funded true false = (false,true) := by decide +revert


def naturalSwim (seasonalProgram beach artificial : Bool) :=
  seasonalProgram && beach && !artificial
def marineConflict (conflict parentalRisk dry direct : Bool) :=
  !conflict || !parentalRisk || (dry && direct)
--@ 3946 3948 | 暑期学校项目使用天然泳滩适用，人工池排除；防暗流地方禁令冲突时，需穿具的特定儿童须同时不入水并持续直接监管 | 固定符合.010定义，非泳者或风险泳者且家长指定，单测.020(C)禁止营业例外，不排除他法
theorem marineLimit (d s : Bool) :
    naturalSwim true true false = true ∧ naturalSwim true true true = false ∧
    marineConflict true true d s = (d && s) ∧ marineConflict false true d s = true := by decide +revert

def poolException (swimmers guards retained : Nat) (first current : Bool) :=
  swimmers ≤ 25 * guards ∧ 3 ≤ retained ∧ first = true ∧ current = true
def abilityZone (level area : Nat) (marked available fit : Bool) :=
  area ≤ level ∧ marked = true ∧ available = true ∧ fit = true
--@ 3949 3950 3951 3952 3954 | 使用许可泳池替代测试时一名专职救生员在泳滩二十六人不足；旧记录不能抵当夏测试，低难度区仍查识别、配具与每次适配 | 固定现场测试不可行且有救生员，保留完整三年记录，first表首泳前或当次，区域按所需能力排序，风险未成年人
theorem campRisk :
    poolException 25 1 3 true true ∧ ¬poolException 26 1 3 true true ∧
    ¬poolException 25 1 2 true true ∧ ¬poolException 25 1 3 true false ∧
    ¬abilityZone 2 1 true true false ∧ ¬abilityZone 2 1 false true true ∧
    ¬abilityZone 2 3 true true true ∧ abilityZone 2 1 true true true := by unfold poolException abilityZone; decide

def namedDevice (test wears : Bool) := if test then !wears else wears
def replacementRecord (notified permission : Bool) (hours : Nat) :=
  notified && permission && decide (hours ≤ 24)
--@ 3950 3953 | 家长专属浮具普通入水与严密监管泳测的佩戴结论相反；损坏后口头许可仍须24小时内书面留存 | 不含课程与岸边例外，wears为唯一可用指定具，后一判断仅通知和补记，未许可不可先下水
theorem testWithoutDevice (wears : Bool) :
    namedDevice true wears ≠ namedDevice false wears ∧ replacementRecord true true 24 = true ∧
    replacementRecord true true 25 = false ∧ replacementRecord true false 0 = false := by decide +revert

def campScope (families : Nat) (picnic childCamp : Bool) :=
  decide (3 ≤ families) && !picnic && !childCamp
def campLocation (drain traffic water sewerage newBuild accessible : Bool) :=
  drain && traffic && water && sewerage && (!newBuild || accessible)
def cooking (food floorSafe sanitary : Bool) := !food || (floorSafe && sanitary)
--@ 3999 4000 4001 4002 | 经营性三家庭露营地纳入而儿童营排除，符合给排水不消除交通危险；新建筑无障碍与餐饮地面、卫生均独立 | 固定无帐篷豁免，餐饮时有相应制备楼面，卫生含两项法定转引；不否定既有建筑其他义务
theorem siteGate :
    campScope 3 false false = true ∧ campScope 2 false false = false ∧ campScope 3 false true = false ∧
    campLocation true false true true true true = false ∧ campLocation true true true true true false = false ∧
    cooking true false true = false ∧ cooking true true false = false ∧ cooking false false false = true := by decide

def campingFacilities (sites : Nat) :=
  (2 + (sites - 30 + 29) / 30,(sites + 29) / 30)
def safari (units nonSelf feet chemical : Nat) (written freeExit : Bool) :=
  units ≤ 60 ∧ freeExit = true ∧ (feet ≤ 500 ∨ (nonSelf ≤ chemical * 15 ∧ written = true))
--@ 4004 4006 4007 | 三十至三十一营位每性别厕位和淋浴洗手设施均跳一档；一英亩附属场六十单位合密度却可能缺授权化厕 | 无裁量减免或替代，非自足单位都在远区且有此类单位，化厕书面批准含转引要求，出入口另足
theorem oneOverRound :
    campingFacilities 30 = (2,1) ∧ campingFacilities 31 = (3,2) ∧ campingFacilities 61 = (4,3) ∧
    safari 60 15 501 1 true true ∧ ¬safari 60 16 501 1 true true ∧ ¬safari 60 16 501 2 false true ∧
    ¬safari 61 15 500 0 false true := by unfold safari; decide

def tentExceptions (strictTent approved : Bool) (feet : Nat) :=
  (strictTent && approved && decide (feet ≤ 1000),strictTent)
--@ 4005 4008 | 专供帐篷背包客的场地，供水例外与排污段例外在水源未批准或超过千英尺时文字结果不同 | 两处均写豁免440.00，固定限制同义，逐段取字面触发，不认定豁免整章或其余适用
theorem literalTent (tent approved : Bool) (feet : Nat) :
    ((tentExceptions tent approved feet).1 ≠ (tentExceptions tent approved feet).2) ↔
      tent = true ∧ (approved = false ∨ 1000 < feet) := by
  cases tent <;> cases approved <;> simp [tentExceptions]

def waterInterruption (necessary repairs emergency board : Bool) :=
  necessary && (repairs || (emergency && board))
def serviceCheck (weekly daily : Bool) (feet : Nat) (exitClear : Bool) :=
  weekly && daily && decide (6 ≤ feet) && exitClear
--@ 4009 4011 4012 | 每周清运不能免每日巡查，炉周六英尺与消防出口另核；已入住必供设施停用的一般紧急情形需卫生局同意 | 无加密清运，固定有炉，feet取各方向最小净距；necessary含临时必要期间，实际维修与临时紧急分读
theorem campingSafety :
    serviceCheck true false 6 true = false ∧ serviceCheck true true 5 true = false ∧
    serviceCheck true true 6 false = false ∧ serviceCheck true true 6 true = true ∧
    waterInterruption true false true false = false ∧ waterInterruption true true false false = true := by decide

def operatingCamp (agency approval license : Bool) (used cap : Nat) :=
  if agency then approval else license && decide (used ≤ cap)
def postingOrder (unknown outside posted written : Bool) := (unknown || outside) && posted && written
--@ 3999 4013 4014 4015 | 州机构审批与普通营地许可容量按特别规定分支；书面张贴送达须通常住址不明或在境外 | .20下以补充规定为准，许可含年度有效，州机构仅测审批不判断容量；仅论非紧急张贴方式，其余要素齐
theorem campProcess :
    operatingCamp true true false 30 30 = true ∧ operatingCamp false true false 30 30 = false ∧
    operatingCamp false false true 31 30 = false ∧ postingOrder false false true true = false ∧
    postingOrder true false true true = true ∧ postingOrder false true true true = true := by decide

def timelyServed (issued serviceLag elapsed : Nat) :=
  issued + serviceLag + elapsed ≤ issued + serviceLag + 7
def lateIssued (issued serviceLag elapsed : Nat) :=
  issued + 7 < issued + serviceLag + elapsed
--@ 4015 4016 4017 | 送达起算仍可听证而按签发日起算已有逾期文字触发的精确区间；送达无迟延时区间为空 | .23(1)与(6)两种时钟，申请不早于有效送达，非紧急且命令尚未听证维持；未裁定issued是否随转引解释为served，未据此确定犯罪
theorem serviceDiscrepancy (i lag days : Nat) :
    ((timelyServed i lag days ∧ lateIssued i lag days) ↔ days ≤ 7 ∧ 7 < lag + days) ∧
    ¬(timelyServed i 0 days ∧ lateIssued i 0 days) := by unfold timelyServed lateIssued; omega

def orderFines (daily : Nat) := (10 * daily,500 * daily)
def hearingStart (days : Nat) (extended : Bool) := decide (days ≤ 10) || extended
--@ 4016 4017 | 签发第二天有效送达再六天申请落入双时钟差，听证另计十日；独立固定命令已获维持且三日违令各定罪时合计30至1500美元 | 十日按申请日起算，extended须有申请和正当理由准予合理延后；罚额不含先行违规，未从时钟差推出定罪
theorem dayEight :
    timelyServed 0 2 6 ∧ lateIssued 0 2 6 ∧ hearingStart 11 false = false ∧
    hearingStart 11 true = true ∧ orderFines 3 = (30,1500) := by unfold timelyServed lateIssued; decide

def varianceWork (camp approval silent emergency : Bool) (days : Nat) :=
  approval || emergency || (silent && decide ((if camp then 30 else 45) ≤ days))
def laterChange (reserved notice opportunity : Bool) := reserved || (notice && opportunity)
--@ 4018 4019 4036 4037 | 卫生局书面变通在无答复时，营地与泳滩等待期差恰为满30日未满45日，未保留撤改条件须通知并给陈述机会 | 均从部门各自收到通知起算，silent指整个等待期无意见；假设授予及公示另足，无批准或紧急，各自适用不同项目
theorem twoWaits (d : Nat) :
    ((varianceWork true false true false d ≠ varianceWork false false true false d) ↔
      30 ≤ d ∧ d < 45) ∧ laterChange false true false = false ∧ laterChange false true true = true := by
  simp [varianceWork,laterChange]
  omega

def beachOperation (valid pending sign safe : Bool) (filedBefore : Nat) :=
  (valid || (pending && decide (30 ≤ filedBefore))) && sign && safe
def warningDue (bad rain history : Bool) := bad || (rain && history)
--@ 4010 4025 4027 4035 4038 | 家庭营附设半公共泳滩及时续证待决可沿用届满证，但不能替代常设标牌或危险禁泳；显著暴雨叠加既往违规独立触发警示 | 仅泳滩，2009过渡后，待决且合格，safe含两机关认为可能危险的反面；警示与一般入口牌分开
theorem pendingBeach (days : Nat) :
    beachOperation false true true true days = decide (30 ≤ days) ∧
    beachOperation false true false true days = false ∧ beachOperation true false true false days = false ∧
    warningDue false true false = false ∧ warningDue false true true = true := by simp [beachOperation,warningDue]

def agencyNotice (dept board : Bool) (hours : Nat) := dept && board && decide (hours ≤ 24)
def paidReview (semi paid reasonable assessed : Bool) :=
  (!semi || paid) && (!reasonable || assessed)
--@ 4032 4033 4034 4035 | 州管理泳滩超标向州报告和张贴不能免当地报告，半公共委托不能移除费用负担，有合理依据的请求另须审查 | 首测24小时外限仍须立即，警示州通知另依.040；次测非州经营者付款与机关及时判定必要性，非当然检验
theorem beachAccountability :
    agencyNotice true false 10 = false ∧ agencyNotice true true 25 = false ∧
    paidReview true false true true = false ∧ paidReview true true true false = false ∧
    paidReview true true false false = true := by decide


def dailyTrigger (issueReading lateAtIssue lateAtService sustained violation : Bool) :=
  violation && (sustained || (if issueReading then lateAtIssue else lateAtService))
--@ 4013 4015 4016 4017 | 将签发解释为送达的假设，仅在确有逾令未履行、尚未部分维持且申请逾签发七天而不过送达七天时改变逐日文字触发 | 依.20对照400.500(E)已关联普通法典；仅.23(6)门槛，440.24另列每日违规及定罪后罚额，不决定规则优先、停止执行、最终责任或追诉
theorem dailyDifference (i lag days : Nat) (sustained violation : Bool) :
    let atIssue := decide (i+7 < i+lag+days)
    let atService := decide (i+lag+7 < i+lag+days)
    (dailyTrigger true atIssue atService sustained violation ≠
      dailyTrigger false atIssue atService sustained violation) ↔
      violation = true ∧ sustained = false ∧ 7 < lag + days ∧ days ≤ 7 := by
  cases sustained <;> cases violation <;> simp [dailyTrigger]
  omega

def alternateService (known inUS recipientInUS byMail returnReceipt : Bool) :=
  if byMail then recipientInUS && returnReceipt else !known || !inUS
--@ 4013 4015 | 通常住址和收件人同在美国境内但在州外时，营地条文容许合格挂号回执而住所已知不触张贴 | 仅.22(2)(c)(d)特别文字，邮寄为法定两种之一；张贴选址及书面要素齐，未判断一般程序叠加
theorem mailDifference (receipt : Bool) :
    alternateService true true true true receipt = receipt ∧
    alternateService true true true false receipt = false ∧
    alternateService true false false false receipt = true := by decide +revert

def providerReview (physician requiredReview : Bool) :=
  physician || !requiredReview
def institutionReview (nurse physician needed trainerOn trainer : Bool) :=
  nurse && providerReview physician needed && (!trainerOn || trainer)
def personalNurseReview (nurse arranged : Bool) := nurse || arranged
--@ 3425 3430 3431 | 既往头伤阳性表上，安排校医审查可达护士个人审查项；在校医与在岗训练师均已依规审查时，校方明文护士审查仍恰在缺护士本人审查时未过 | 仅作两处字面读法的差异测试，.015(C)是否影响.009(A)(2)的履行方式留待解释，其他主体已合规
theorem reviewArranged (nurse onStaff needed : Bool) :
    (personalNurseReview nurse true ≠ institutionReview nurse true needed onStaff true) ↔
      nurse = false := by decide +revert

def responseDue (offered screened likely discussed referred : Bool) :=
  offered && screened && (!likely || (discussed && referred))
--@ 31554 | 同意后适格初保筛查已做，如专业人员依法判断很可能患病，则仅转介或仅讨论治疗皆不足 | 讨论含药物疗法，转介至适当心理卫生临床人员，受筛者无异议，未决定临床判断
theorem referralAndDiscussion (likely discussed referred : Bool) :
    (responseDue true true likely discussed referred = false) ↔
      likely = true ∧ (discussed = false ∨ referred = false) := by decide +revert

def monthlyMismatch (birthMonths : Nat) (primary service : Bool) :=
  (decide (birthMonths < 12) && primary,decide (birthMonths < 6) && service)
--@ 31554 3531 3532 | 仅沿分娩分支取各整月后半个月的同一已受筛初保人群，提供筛查与规章申报触发相异恰在第六整月至不足十二个月 | 单取专业身份同时符合的同一接诊，月份m表示m个月后再过半个月，避开端点，不将年度申报视为筛查义务
theorem windowsAfterBirth (m : Nat) :
    ((monthlyMismatch m true true).1 ≠ (monthlyMismatch m true true).2) ↔
      6 ≤ m ∧ m < 12 := by
  simp [monthlyMismatch]
  omega
end MA.Clinic55.Clinic
#print axioms MA.Clinic55.Clinic.ownerException
#print axioms MA.Clinic55.Clinic.holdDifference
#print axioms MA.Clinic55.Clinic.provisional
#print axioms MA.Clinic55.Clinic.needAndAbility
#print axioms MA.Clinic55.Clinic.inspection
#print axioms MA.Clinic55.Clinic.moveBoth
#print axioms MA.Clinic55.Clinic.transferClocks
#print axioms MA.Clinic55.Clinic.twoPlanDates
#print axioms MA.Clinic55.Clinic.fineCaps
#print axioms MA.Clinic55.Clinic.repeated
#print axioms MA.Clinic55.Clinic.convictions
#print axioms MA.Clinic55.Clinic.reviewFork
#print axioms MA.Clinic55.Clinic.waiverScope
#print axioms MA.Clinic55.Clinic.calendarDifference
#print axioms MA.Clinic55.Clinic.afterDanger
#print axioms MA.Clinic55.Clinic.closing
#print axioms MA.Clinic55.Clinic.advisory
#print axioms MA.Clinic55.Clinic.evidenceGap
#print axioms MA.Clinic55.Clinic.serviceContract
#print axioms MA.Clinic55.Clinic.guarantee
#print axioms MA.Clinic55.Clinic.parallelBar
#print axioms MA.Clinic55.Clinic.reportingNotRelease
#print axioms MA.Clinic55.Clinic.records
#print axioms MA.Clinic55.Clinic.minorTeam
#print axioms MA.Clinic55.Clinic.mixedRole
#print axioms MA.Clinic55.Clinic.monthlyNotTotal
#print axioms MA.Clinic55.Clinic.paidFloor
#print axioms MA.Clinic55.Clinic.lockedDoor
#print axioms MA.Clinic55.Clinic.twoStorageRules
#print axioms MA.Clinic55.Clinic.sharedVehicle
#print axioms MA.Clinic55.Clinic.visualAlarm
#print axioms MA.Clinic55.Clinic.kitTypes
#print axioms MA.Clinic55.Clinic.siteException
#print axioms MA.Clinic55.Clinic.incidentGap
#print axioms MA.Clinic55.Clinic.commandChain
#print axioms MA.Clinic55.Clinic.readmissionReasons
#print axioms MA.Clinic55.Clinic.noticeAndRecord
#print axioms MA.Clinic55.Clinic.assessmentFirst
#print axioms MA.Clinic55.Clinic.recordTransfer
#print axioms MA.Clinic55.Clinic.premature
#print axioms MA.Clinic55.Clinic.indirectBias
#print axioms MA.Clinic55.Clinic.rightsSurvive
#print axioms MA.Clinic55.Clinic.followup
#print axioms MA.Clinic55.Clinic.projectGate
#print axioms MA.Clinic55.Clinic.acuityChange
#print axioms MA.Clinic55.Clinic.mealSpace
#print axioms MA.Clinic55.Clinic.valuables
#print axioms MA.Clinic55.Clinic.notificationChain
#print axioms MA.Clinic55.Clinic.openVersusPatient
#print axioms MA.Clinic55.Clinic.shiftNotDay
#print axioms MA.Clinic55.Clinic.remoteCare
#print axioms MA.Clinic55.Clinic.delegatedCounseling
#print axioms MA.Clinic55.Clinic.sevenDays
#print axioms MA.Clinic55.Clinic.drivingRoute
#print axioms MA.Clinic55.Clinic.waitingSlot
#print axioms MA.Clinic55.Clinic.concentration
#print axioms MA.Clinic55.Clinic.nonstandardHours
#print axioms MA.Clinic55.Clinic.oralNotice
#print axioms MA.Clinic55.Clinic.officeExclusion
#print axioms MA.Clinic55.Clinic.federalAlone
#print axioms MA.Clinic55.Clinic.waiverDelta
#print axioms MA.Clinic55.Clinic.boundarySeventeen
#print axioms MA.Clinic55.Clinic.separatePrograms
#print axioms MA.Clinic55.Clinic.waiverUnion
#print axioms MA.Clinic55.Clinic.extraNotice
#print axioms MA.Clinic55.Clinic.beforeInquiry
#print axioms MA.Clinic55.Clinic.separateControls
#print axioms MA.Clinic55.Clinic.appealCalendar
#print axioms MA.Clinic55.Clinic.doubleReceipt
#print axioms MA.Clinic55.Clinic.continuity
#print axioms MA.Clinic55.Clinic.hoursAndAgreement
#print axioms MA.Clinic55.Clinic.yearRound
#print axioms MA.Clinic55.Clinic.yearTwo
#print axioms MA.Clinic55.Clinic.confiscation
#print axioms MA.Clinic55.Clinic.transitFloor
#print axioms MA.Clinic55.Clinic.additiveMinimum
#print axioms MA.Clinic55.Clinic.reunionDays
#print axioms MA.Clinic55.Clinic.transitionalAge
#print axioms MA.Clinic55.Clinic.courtIntake
#print axioms MA.Clinic55.Clinic.intoxicationNotAlone
#print axioms MA.Clinic55.Clinic.breathGap
#print axioms MA.Clinic55.Clinic.custodyCaps
#print axioms MA.Clinic55.Clinic.noBlanketImmunity
#print axioms MA.Clinic55.Clinic.correctionException
#print axioms MA.Clinic55.Clinic.licenseKinds
#print axioms MA.Clinic55.Clinic.administrator
#print axioms MA.Clinic55.Clinic.regions
#print axioms MA.Clinic55.Clinic.mixedUse
#print axioms MA.Clinic55.Clinic.costSource
#print axioms MA.Clinic55.Clinic.threeConsents
#print axioms MA.Clinic55.Clinic.threeTracks
#print axioms MA.Clinic55.Clinic.youthReferral
#print axioms MA.Clinic55.Clinic.prompt
#print axioms MA.Clinic55.Clinic.coachTrainee
#print axioms MA.Clinic55.Clinic.peerProgram
#print axioms MA.Clinic55.Clinic.titleSeparate
#print axioms MA.Clinic55.Clinic.hoursCredit
#print axioms MA.Clinic55.Clinic.examNotice
#print axioms MA.Clinic55.Clinic.secondTry
#print axioms MA.Clinic55.Clinic.cycleDeficit
#print axioms MA.Clinic55.Clinic.oldWindow
#print axioms MA.Clinic55.Clinic.verification
#print axioms MA.Clinic55.Clinic.discriminationClaim
#print axioms MA.Clinic55.Clinic.suspensionPair
#print axioms MA.Clinic55.Clinic.nonpayment
#print axioms MA.Clinic55.Clinic.staleCrossRef
#print axioms MA.Clinic55.Clinic.noSelfActivation
#print axioms MA.Clinic55.Clinic.objection
#print axioms MA.Clinic55.Clinic.revokeOrObject
#print axioms MA.Clinic55.Clinic.goodFaithCost
#print axioms MA.Clinic55.Clinic.absence
#print axioms MA.Clinic55.Clinic.foreignProxy
#print axioms MA.Clinic55.Clinic.comfort
#print axioms MA.Clinic55.Clinic.overlappingApplications
#print axioms MA.Clinic55.Clinic.releaseInitiator
#print axioms MA.Clinic55.Clinic.twoReviews
#print axioms MA.Clinic55.Clinic.visits
#print axioms MA.Clinic55.Clinic.propertyReview
#print axioms MA.Clinic55.Clinic.trustBalance
#print axioms MA.Clinic55.Clinic.protectedCash
#print axioms MA.Clinic55.Clinic.estateNotice
#print axioms MA.Clinic55.Clinic.donation
#print axioms MA.Clinic55.Clinic.monitors
#print axioms MA.Clinic55.Clinic.initialScreen
#print axioms MA.Clinic55.Clinic.oldBuilding
#print axioms MA.Clinic55.Clinic.discussResults
#print axioms MA.Clinic55.Clinic.encounters
#print axioms MA.Clinic55.Clinic.independentCopies
#print axioms MA.Clinic55.Clinic.separateFiles
#print axioms MA.Clinic55.Clinic.notBoth
#print axioms MA.Clinic55.Clinic.obligationRanges
#print axioms MA.Clinic55.Clinic.tenHourGap
#print axioms MA.Clinic55.Clinic.semiannual
#print axioms MA.Clinic55.Clinic.repeatAndAccess
#print axioms MA.Clinic55.Clinic.sequenceClocks
#print axioms MA.Clinic55.Clinic.additionalVisit
#print axioms MA.Clinic55.Clinic.escalationTrigger
#print axioms MA.Clinic55.Clinic.statutoryLimit
#print axioms MA.Clinic55.Clinic.editsDiffer
#print axioms MA.Clinic55.Clinic.furnishedBed
#print axioms MA.Clinic55.Clinic.exteriorSink
#print axioms MA.Clinic55.Clinic.fixtureFloor
#print axioms MA.Clinic55.Clinic.hygiene
#print axioms MA.Clinic55.Clinic.showerComparison
#print axioms MA.Clinic55.Clinic.bathPrivacy
#print axioms MA.Clinic55.Clinic.conjunctionAtSource
#print axioms MA.Clinic55.Clinic.notOneSetpoint
#print axioms MA.Clinic55.Clinic.disposalPriority
#print axioms MA.Clinic55.Clinic.kitchenAudit
#print axioms MA.Clinic55.Clinic.sliding
#print axioms MA.Clinic55.Clinic.possession
#print axioms MA.Clinic55.Clinic.storageAreas
#print axioms MA.Clinic55.Clinic.ownClothes
#print axioms MA.Clinic55.Clinic.daysOutside
#print axioms MA.Clinic55.Clinic.areaThreshold
#print axioms MA.Clinic55.Clinic.twoDistances
#print axioms MA.Clinic55.Clinic.lowCeiling
#print axioms MA.Clinic55.Clinic.coldSeason
#print axioms MA.Clinic55.Clinic.lightGap
#print axioms MA.Clinic55.Clinic.cordNotException
#print axioms MA.Clinic55.Clinic.matchingThresholds
#print axioms MA.Clinic55.Clinic.exteriorConditions
#print axioms MA.Clinic55.Clinic.credentialWording
#print axioms MA.Clinic55.Clinic.wasteCycles
#print axioms MA.Clinic55.Clinic.grinderScope
#print axioms MA.Clinic55.Clinic.reviewNotApproval
#print axioms MA.Clinic55.Clinic.firePaper
#print axioms MA.Clinic55.Clinic.noise
#print axioms MA.Clinic55.Clinic.forceByFacility
#print axioms MA.Clinic55.Clinic.twoFrequencies
#print axioms MA.Clinic55.Clinic.religiousException
#print axioms MA.Clinic55.Clinic.gradeFour
#print axioms MA.Clinic55.Clinic.noPrivacyWaiver
#print axioms MA.Clinic55.Clinic.bandAndSeason
#print axioms MA.Clinic55.Clinic.distinctReviewer
#print axioms MA.Clinic55.Clinic.clearanceLimited
#print axioms MA.Clinic55.Clinic.distinctHeadCounts
#print axioms MA.Clinic55.Clinic.ordinaryDelegation
#print axioms MA.Clinic55.Clinic.ownPermission
#print axioms MA.Clinic55.Clinic.fieldTrip
#print axioms MA.Clinic55.Clinic.missedLog
#print axioms MA.Clinic55.Clinic.alternateProof
#print axioms MA.Clinic55.Clinic.registerNotAttend
#print axioms MA.Clinic55.Clinic.campAndSchool
#print axioms MA.Clinic55.Clinic.charterFood
#print axioms MA.Clinic55.Clinic.seafoodAsymmetry
#print axioms MA.Clinic55.Clinic.crossSite
#print axioms MA.Clinic55.Clinic.recordsNotAudit
#print axioms MA.Clinic55.Clinic.orderByDataset
#print axioms MA.Clinic55.Clinic.facilitySurcharge
#print axioms MA.Clinic55.Clinic.coverageThreshold
#print axioms MA.Clinic55.Clinic.differentBoards
#print axioms MA.Clinic55.Clinic.unanimousReligious
#print axioms MA.Clinic55.Clinic.newbornFollowUp
#print axioms MA.Clinic55.Clinic.consentWaiver
#print axioms MA.Clinic55.Clinic.clocksAtBirth
#print axioms MA.Clinic55.Clinic.separateObjection
#print axioms MA.Clinic55.Clinic.ageFourAndSchool
#print axioms MA.Clinic55.Clinic.perinatalDifference
#print axioms MA.Clinic55.Clinic.reportingRoutes
#print axioms MA.Clinic55.Clinic.toolCounterexample
#print axioms MA.Clinic55.Clinic.statePriority
#print axioms MA.Clinic55.Clinic.trusteesReview
#print axioms MA.Clinic55.Clinic.wardPowers
#print axioms MA.Clinic55.Clinic.registryIndependent
#print axioms MA.Clinic55.Clinic.marineLimit
#print axioms MA.Clinic55.Clinic.campRisk
#print axioms MA.Clinic55.Clinic.testWithoutDevice
#print axioms MA.Clinic55.Clinic.siteGate
#print axioms MA.Clinic55.Clinic.oneOverRound
#print axioms MA.Clinic55.Clinic.literalTent
#print axioms MA.Clinic55.Clinic.campingSafety
#print axioms MA.Clinic55.Clinic.campProcess
#print axioms MA.Clinic55.Clinic.serviceDiscrepancy
#print axioms MA.Clinic55.Clinic.dayEight
#print axioms MA.Clinic55.Clinic.twoWaits
#print axioms MA.Clinic55.Clinic.pendingBeach
#print axioms MA.Clinic55.Clinic.beachAccountability
#print axioms MA.Clinic55.Clinic.dailyDifference
#print axioms MA.Clinic55.Clinic.mailDifference
#print axioms MA.Clinic55.Clinic.reviewArranged
#print axioms MA.Clinic55.Clinic.referralAndDiscussion
#print axioms MA.Clinic55.Clinic.windowsAfterBirth
