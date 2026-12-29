import Std
namespace MA.Health58.Health
-- https://www.mass.gov/regulations/105-CMR-10000-determination-of-need
-- https://www.mass.gov/regulations/105-CMR-12100-to-control-the-radiation-hazards-of-lasers-laser-systems-and-optical-fiber-communication-systems-utilizing-laser-diode-or-light-emitting-diode-sources
-- https://www.mass.gov/regulations/105-CMR-12200-nonionizing-radiation-limits-for-the-general-public-from-non-occupational-exposure-to-electromagnetic-fields-employees-from-occupational-exposure-to-electromagnetic-fields-and-exposure-from-microwave-ovens
-- https://www.mass.gov/regulations/105-CMR-12300-tanning-facilities
-- https://www.mass.gov/regulations/105-CMR-12500-licensing-of-radiologic-technologists
-- https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
-- https://www.mass.gov/regulations/105-CMR-13500-use-of-blood-blood-components-and-derivatives-for-the-purpose-of-transfusion
-- https://www.mass.gov/regulations/105-CMR-15700-the-registration-and-operation-of-temporary-nursing-service-agencies
-- https://www.mass.gov/regulations/105-CMR-18000-the-operation-approval-and-licensing-of-clinical-laboratories
-- https://www.mass.gov/regulations/105-CMR-30000-reportable-diseases-surveillance-and-isolation-and-quarantine-requirements
-- https://www.mass.gov/regulations/105-CMR-30100-cancer-registry
-- https://www.mass.gov/regulations/105-CMR-30200-congenital-anomalies-registry
-- https://www.mass.gov/regulations/105-CMR-30500-confidential-birth-information
-- https://www.mass.gov/regulations/105-CMR-33000-vaccination-of-dogs-and-cats-against-rabies
-- https://www.mass.gov/regulations/105-CMR-33500-treatment-of-persons-exposed-to-rabies
-- https://www.mass.gov/regulations/105-CMR-41000-minimum-standards-of-fitness-for-human-habitation-state-sanitary-code-chapter-ii
-- https://www.mass.gov/regulations/105-CMR-43500-state-sanitary-code-chapter-v-sanitary-standards-for-swimming-pools
-- https://www.mass.gov/regulations/105-CMR-67500-state-sanitary-code-chapter-xi-requirements-to-maintain-air-quality-in-indoor-skating-rinks
-- https://www.mass.gov/regulations/105-CMR-70000-implementation-of-mgl-c94c
-- https://www.mass.gov/regulations/105-CMR-72000-list-of-interchangeable-drug-products
-- https://www.mass.gov/regulations/105-CMR-72100-standards-for-prescription-format-and-security-in-massachusetts
-- https://www.mass.gov/regulations/105-CMR-72200-dispensing-procedures-for-clinic-and-hospital-pharmacies
-- https://www.mass.gov/regulations/105-CMR-80200-registration-of-sanitarians
-- https://www.mass.gov/regulations/105-CMR-80300-certification-of-health-officers
-- https://www.mass.gov/regulations/105-CMR-92000-establishing-a-uniform-schedule-of-assessments-for-direct-pay-patients-at-the-department-of-public-health-hospitals
-- https://www.mass.gov/regulations/105-CMR-97000-pharmaceutical-and-medical-device-manufacturer-conduct
-- https://www.mass.gov/regulations/241-CMR-400-continuing-education-requirement

/- Continuing education for a Certified Health Officer, not an R.S.
   Compare established annual cycles in 2022 and 2024. The actual intra-2023
   transition and that year's rulemaking dates are not decided here. -/
def topicFloor (start : Nat) :=
  if start < 20180101 then 0 else if start < 20230101 then 3 else 6
def annual (start subject general : Nat) :=
  decide (12 ≤ subject + general ∧ topicFloor start ≤ subject)
def worsens (subject general : Nat) :=
  annual 20220101 subject general = true ∧ annual 20240101 subject general = false
--@ 9697 9699 4575 4576 | 两版卫生官完整常规年度均须十二接触学时，每连续五十分一单位；同样合格学时由旧过变新不过恰为总量够且专题三至五 | 旧241章按2018起条文，新105章按803.310(5)(b)所写2023起点，只比2022和2024；非初证、非学位特款，无补救，专题均兼涉管理行政领导
theorem officerChange (subject general : Nat) :
    (worsens subject general ↔ 12 ≤ subject + general ∧ 3 ≤ subject ∧ subject ≤ 5) ∧
    (annual 20240101 subject general = true → annual 20220101 subject general = true) ∧
    topicFloor 20180101 = 3 ∧ topicFloor 20230101 = 6 := by
  simp [worsens,annual,topicFloor]
  omega

def contactBlock (consecutiveMinutes : Nat) (qualifies employerSOP : Bool) :=
  if qualifies && !employerSOP && consecutiveMinutes == 50 then 1 else 0
--@ 9697 9699 4575 4576 | 任一候选群逐人通过结果全同，当且仅当群内无合计至少十二且专题三至五者；雇主专属操作规程培训不计 | 候选人以两类学时表示，单块只取已认定的50分钟单元或不足者，含合标准研讨会，无碎片拼接
theorem unchangedOfficers (group : Nat → Nat → Prop) :
    ((∀ s g, group s g → annual 20220101 s g = annual 20240101 s g) ↔
    ¬∃ s g, group s g ∧ 12 ≤ s + g ∧ 3 ≤ s ∧ s ≤ 5) ∧
    contactBlock 50 true true = 0 ∧ contactBlock 50 true false = 1 ∧ contactBlock 49 true false = 0 := by
  have change (s g : Nat) :
      annual 20220101 s g ≠ annual 20240101 s g ↔ 12 ≤ s + g ∧ 3 ≤ s ∧ s ≤ 5 := by
    rw [ne_eq,Bool.eq_iff_iff]
    simp [annual,topicFloor]
    omega
  refine ⟨?_,rfl,rfl,rfl⟩
  constructor
  · rintro h ⟨s,g,hg,hh⟩
    exact (change s g).mpr hh (h s g hg)
  · intro h s g hg
    apply Classical.byContradiction
    intro d
    exact h ⟨s,g,hg,(change s g).mp d⟩

def seats (x y : Bool) : Nat := (if x then 1 else 0) + (if y then 1 else 0)
def finishCourse (start : Nat) (management ordinary : Bool) :=
  annual start (3 + if management then 3 else 0) (6 + if ordinary then 3 else 0)
def schedule (start capacity : Nat) (left right : Bool) :=
  ∃ m n g h : Bool, seats m n ≤ capacity ∧ ¬(m = true ∧ g = true) ∧ ¬(n = true ∧ h = true) ∧
    finishCourse start m g = left ∧ finishCourse start n h = right
--@ 9697 9699 4575 4576 | 两人各已有九含专题三末次同一时段可任选专题、普通或不上。旧制任意结果可达；新制可达恰在通过人数不超专题余席 | 容量是假定供给，专题与普通均三接触学时且两版认可。普通够二人，各人只能上一场，无其他机会；输出只指年度学时合规
theorem seatsCut (capacity : Nat) (left right : Bool) :
    schedule 20220101 capacity left right ∧
    (schedule 20240101 capacity left right ↔ seats left right ≤ capacity) := by
  constructor
  · refine ⟨false,false,left,right,?_,?_,?_,?_,?_⟩ <;>
      cases left <;> cases right <;> simp [seats,finishCourse,annual,topicFloor]
  · constructor
    · rintro ⟨m,n,g,h,hcap,_,_,lx,ry⟩
      have newChoice (x y : Bool) : finishCourse 20240101 x y = x := by cases x <;> cases y <;> decide
      rw [newChoice] at lx ry
      exact lx ▸ ry ▸ hcap
    · intro hc
      refine ⟨left,right,false,false,hc,?_,?_,?_,?_⟩ <;>
        cases left <;> cases right <;> decide
--@ 9697 9699 4575 4576 | 专题恰剩一席时两人分别能通过或不通过，两制逐人集合全同，联合结果恰减二人均通过 | 机会集合相同，比较存在性投影而非固定排课下谁失去资格，非真实席次或执业证书决定
theorem oneSeat (x y : Bool) :
    ((∃ z, schedule 20220101 1 x z) ↔ ∃ z, schedule 20240101 1 x z) ∧
    ((∃ z, schedule 20220101 1 z y) ↔ ∃ z, schedule 20240101 1 z y) ∧
    (schedule 20220101 1 x y ∧ ¬schedule 20240101 1 x y ↔ x = true ∧ y = true) := by
  have old (a b : Bool) := (seatsCut 1 a b).1
  have recent (a b : Bool) := (seatsCut 1 a b).2
  cases x <;> cases y <;> simp [Bool.exists_bool,old,recent,seats]

def degreePath (listed otherApproved hours transcriptYears : Nat) :=
  (decide ((listed = 1 ∨ otherApproved = 1) ∧ 12 ≤ hours), decide (4 ≤ transcriptYears))
def transitionCheck (lag : Nat) (name signature : Bool) :=
  (decide (lag ≤ 4) && (name || signature), decide (lag ≤ 3) && name && signature)
def examFraud (falsified otherwiseCovered validReport : Bool) :=
  (falsified, falsified || (otherwiseCovered && !validReport))
--@ 9698 9700 9701 4577 4590 4591 | 旧制指定学位足学时另留四年成绩单，核验追溯四年姓名或签名与新版三年姓名并签名不同，造假分别构成启动撤销程序与可停撤依据 | 学位非首证，1为是，未列学位须实际获批；lag从相应换证时点回溯整年，其他核验资料齐全，另测新法.630应报未报且不属于造假，程序后果均非必然撤证
theorem oldEvidence :
    degreePath 1 0 12 3 = (true,false) ∧ degreePath 0 0 12 4 = (false,true) ∧
    degreePath 0 1 12 4 = (true,true) ∧ transitionCheck 4 true true = (true,false) ∧
    transitionCheck 3 false true = (true,false) ∧ transitionCheck 3 true true = (true,true) ∧
    examFraud true false true = (true,true) ∧ examFraud false true false = (false,true) := by decide

def titleRole (officer registered directs department projects : Bool) :=
  (registered, if officer then directs && department else projects)
def bachelorRS (basic supplemental years : Nat) :=
  decide (30 ≤ basic + min 6 supplemental ∧ 1 ≤ years)
def bachelorCHO (credits fields years : Nat) (law : Bool) :=
  law && decide (30 ≤ credits ∧ 2 ≤ fields ∧ 2 ≤ years)
def firstRoute (officer direct exam law discretionary current equivalent encumbered grant : Bool) :=
  (exam && (direct || (discretionary && (!officer || law)))) ||
    (current && equivalent && !encumbered && grant)
--@ 4543 4544 4545 4547 4548 4569 4570 4571 4573 4574 | RS学士基础学分中社会与高数共限六，一年环境卫生经历；CHO学士跨两科两年行政并修法。考试后酌认CHO仍需法课，互惠须等值且无正式处分 | 仅(1)(c)与(3)，学分获认可、年为全职当量；direct另具标准，grant为已行使裁量，互惠免试。项目或部门职责与实际获证后称号分开
theorem credentials :
    titleRole true false true true false = (false,true) ∧ titleRole false true false false true = (true,true) ∧
    titleRole true true false true true = (true,false) ∧ bachelorRS 24 6 1 = true ∧ bachelorRS 23 9 1 = false ∧
    bachelorCHO 30 2 2 true = true ∧ bachelorCHO 30 1 2 true = false ∧ bachelorCHO 30 2 1 true = false ∧
    firstRoute true false true false true false false false false = false ∧
    firstRoute false false true false true false false false false = true ∧
    firstRoute true false false false false true true false true = true ∧
    firstRoute true false false false false true true true true = false := by decide

def deficiency (sent trans : Nat) (written requested : Bool) :=
  written && requested && decide (90 < sent + trans)
def challenged (disputed written sufficient : Bool) (days : Nat) :=
  (disputed && written && sufficient && decide (days ≤ 14), !disputed)
--@ 4546 4572 4558 4584 | 两职业收件迟于书面通知90天视拒；误看寄出日的漏拒精确区间。拒绝后事实有争须14日内书面举证，无实质争议走司法复核 | 发出补件要求为零日，sent为申请人寄出天，trans邮程，非延误豁免；第二时钟按拒绝通知日，书面证据充分，仅复核路径资格
theorem filingDelay (sent trans : Nat) :
    (deficiency sent trans true true = true ∧ deficiency sent 0 true true = false ↔
      sent ≤ 90 ∧ 90 < sent + trans) ∧
    challenged true true true 14 = (true,false) ∧ challenged true true true 15 = (false,false) ∧
    challenged true true false 1 = (false,false) ∧ challenged false true true 1 = (false,true) := by
  simp [deficiency,challenged]
  omega

def ceilings (teaching article lecture : Nat) := min 9 teaching + min 5 article + min 3 lecture
def renewal (initial : Bool) (hours : Nat) (attests evidence paid : Bool) (jan : Nat) :=
  (initial || (decide (12 ≤ hours) && attests && evidence)) && paid && decide (jan ≤ 15)
def lapsed (months : Nat) (missed current lateFee : Bool) :=
  (decide (months ≤ 36) && missed && current && lateFee, decide (36 < months))
def verifiesRS (years : Nat) (signature title : Bool) := decide (years ≤ 3) && signature && title
--@ 4549 4550 4551 4552 4553 4575 4578 4579 | 跨年常规更新一月十五含当日，初证年度豁免，逾期补齐与超三年重考分开。RS首次授课论文演讲合并上限，核验仅回看三年 | 每类一项且按准许最高额，四年保存与核验有别。两证普通年度，CHO专题已足，按周年取整月界，missed及current均含应缴费与证明，不推一月当然可执业
theorem recoverCredential :
    renewal false (ceilings 12 0 6) true true true 15 = true ∧
    renewal false (ceilings 0 12 6) true true true 15 = false ∧
    renewal true 0 false false true 15 = true ∧ renewal true 0 false false true 16 = false ∧
    renewal false 12 false true true 15 = false ∧ lapsed 36 true true true = (true,false) ∧
    lapsed 36 false true true = (false,false) ∧ lapsed 37 true true true = (false,true) ∧
    verifiesRS 3 true true = true ∧ verifiesRS 4 true true = false := by decide

def complaint (possible proved needsBoth : Bool) :=
  (possible,!possible,possible && proved,possible && proved && needsBoth)
def remedy (bad promptRequested : Bool) (limit sent silence : Nat) :=
  (bad && promptRequested && decide (sent ≤ limit),decide (10 < silence))
def reconsider (immediate written enough : Bool) (filing silence : Nat) :=
  let valid := !immediate && written && enough && decide (filing ≤ 7)
  (valid,valid && decide (7 < silence))
--@ 4554 4555 4556 4557 4561 4580 4581 4582 4583 4587 | 两职业投诉有可能则调查，查实须适当执行且可并行；方案与命令复议同时合法启动后，沉默第八日仅复议视拒，第十一日方案视收并存 | 第二输出为不调查时告知理由；查实另告知，假设需并行；方案方法日期齐备已收且期限10或危害时提前，复议非立即暂停且书面充分，沉默以完整截止日经过后计
theorem oppositeSilence (day : Nat) :
    ((reconsider false true true 7 day).2 = true ∧ (remedy true true 10 10 day).2 = false ↔
      8 ≤ day ∧ day ≤ 10) ∧
    complaint false false false = (false,true,false,false) ∧ complaint true true true = (true,false,true,true) ∧
    remedy true true 10 10 11 = (true,true) ∧ remedy true true 5 6 0 = (false,false) ∧
    reconsider false true true 7 11 = (true,true) ∧ reconsider true true true 1 11 = (false,false) := by
  simp [reconsider,remedy,complaint]
  omega

def actionNotice (summary danger reasons rights request : Bool) (days : Nat) :=
  (!summary || danger) && reasons && rights && request && decide (days ≤ 14)
def singleGround (denial fraud prior renewalFailed lateReport found : Bool) :=
  let possible := if denial then fraud || prior else renewalFailed || lateReport
  (possible, possible && found)
--@ 4559 4560 4562 4563 4564 4585 4586 4588 4589 4590 | 紧急停证需危险，撤销或拒续另行启动，理由权利书面告知后14日请求。申请欺诈或先前违规、继续教育失败或漏报各可为单一依据，听证认定则维持 | days自通知发出算日历日，申请拒绝听证资格另核；普通程序选撤销或拒续，第二位为指定主持人暂定决定，不把执法权限作必然处罚
theorem officerProcess :
    actionNotice true false true true true 14 = false ∧ actionNotice true true true true true 14 = true ∧
    actionNotice false false true true true 14 = true ∧ actionNotice false false true true true 15 = false ∧
    singleGround true false true false false true = (true,true) ∧
    singleGround true true false false false false = (true,false) ∧
    singleGround false false false true false true = (true,true) ∧
    singleGround false false false false true true = (true,true) := by decide

def reportable (minor excludedNamed lostLicense discipline : Bool) (amount : Nat) :=
  !minor || excludedNamed || decide (1000 ≤ amount) || lostLicense || discipline
def duty (outside localAction board agency : Bool) (elapsed : Nat) :=
  (!(outside || localAction) || (board && decide (elapsed ≤ 5))) && (!outside || agency)
--@ 4565 4591 4564 4590 | 轻微交通低于千元例外，四类明列不属轻微，另丢驾照或跨辖处分独立触发；通常双报，本部门处分通知只报服务地，漏报可处分 | 例有轻罪或重罪定罪，outside为第一款事件，localAction第二款，discipline按职业分别适用NEHA或NBPHE；同日起算且书面，双报同日
theorem reportTraffic (fine : Nat) :
    (reportable true false false false fine = false ↔ fine < 1000) ∧
    reportable true true false false 900 = true ∧ reportable true false true false 100 = true ∧
    duty true false true false 5 = false ∧ duty false true true false 5 = true ∧
    duty true false true true 5 = true ∧ duty true false true true 6 = false ∧
    singleGround false false false false (!(duty true false true false 5)) false = (true,false) := by
  simp [reportable,duty,singleGround]

def agencyIn (hired selfOnly ownStaff salaryOnly : Bool) :=
  hired && !selfOnly && !(ownStaff && salaryOnly)
def tnsAction (share sites : Nat) (moving : Bool) :=
  if 50 < share then (true,250 + 100 * (sites - 1))
  else (false,if moving then 100 * sites else 750 + 300 * (sites - 1))
def tnsTimely (lead : Nat) (fee complete valid acted : Bool) :=
  (decide (30 ≤ lead) && fee && !acted,complete && valid)
--@ 2872 2873 2874 2876 2877 2878 2879 2880 2881 | 临时护士机构独立经营逐址登记，个人仅供己务与纯内设薪资排除；多数转让按新申请、迁址依续办，均提前30；续期费与待决效力另核 | 固定符§72Y、各址分证；三个互斥事件，sites为一次收费涉及的正地点数，列各事件明示费不判是否叠加。tnsTimely第一位只指两年期满常规续期待决，第二仅.150必要条件
theorem nursingTransfer :
    agencyIn true true false false = false ∧ agencyIn true false true true = false ∧
    agencyIn true false false true = true ∧ tnsAction 51 3 false = (true,450) ∧
    tnsAction 50 3 false = (false,1350) ∧ tnsAction 0 3 true = (false,300) ∧
    tnsTimely 30 true true false false = (true,false) ∧ tnsTimely 29 true true true false = (false,true) ∧
    tnsTimely 30 false true true false = (false,true) ∧ tnsTimely 30 true true true true = (false,true) := by decide

def nursingAppeal (days : Nat) (ground final urgent written : Bool) :=
  (decide (days ≤ 21), ground && (final || (urgent && written)))
def assignment (manager hours agreement interviews backup written credentials physical : Bool) :=
  manager && hours && agreement && interviews && backup && written && credentials && physical
--@ 2882 2883 2884 2885 2886 2887 2889 | 逐址主管及足工时、书面合同访谈和候补、核证与派前体检程序，违反可作拒续依据；收件21日申诉，通常等最终决定，紧急书面例外 | 同一机构已派员，written含平时预告和备援程序，physical含适用传染病检查。第二位仅指拒续时序允许，首位是法定索赔通知窗口，未判应拒
theorem staffing :
    assignment true true true true true true true true = true ∧ assignment true false true true true true true true = false ∧
    assignment true true true false true true true true = false ∧ assignment true true true true true false true true = false ∧
    assignment true true true true true true true false = false ∧ nursingAppeal 21 true false false true = (true,false) ∧
    nursingAppeal 21 true false true true = (true,true) ∧ nursingAppeal 21 true false true false = (true,false) ∧
    nursingAppeal 22 true true false true = (false,true) := by decide

def tnsReport (aware reason suspectPoor facilitySource confirmed : Bool) (elapsed : Nat) :=
  (aware && reason, suspectPoor && decide (7 < elapsed), !facilitySource || !confirmed)
def annualFile (reviews allShifts requests complaints background reports onsite : Bool) :=
  reviews && allShifts && requests && complaints && background && reports && onsite
--@ 2885 2888 2890 2891 2892 2893 | 机构疑药物转移知悉且有理由信未报即须通知；不良护理另七日，患者受虐来源非派驻设施或无法核实已报则直报。轮班评估与合同应答分核并现场留档 | 并列三类独立事件，第一项另七日书报，第二项为超七日未报，第三项固定收到员工或前员工涉事报告；reports含设施发来的员工副本和.600，年度资料齐全要求
theorem tnsChannels :
    tnsReport true false true true true 7 = (false,false,false) ∧ tnsReport true true true true false 8 = (true,true,true) ∧
    tnsReport false true false false true 8 = (false,false,true) ∧
    annualFile true true true true true true true = true ∧ annualFile true false true true true true true = false ∧
    annualFile true true false true true true true = false ∧ annualFile true true true true true false true = false ∧
    annualFile true true true true true true false = false := by decide

def tanScope (tanning transit medical trainedDoctor : Bool) :=
  (tanning || medical) && !transit && !(medical && trainedDoctor)
def tanGrant (mobile region fee certification safety : Bool) :=
  (!mobile || region) && fee && certification && safety
def tanningLive (issued oldPending lead : Nat) (proper final samePerson sameSite suspended : Bool) :=
  samePerson && sameSite && !suspended &&
  (decide (issued < 12) || (decide (oldPending = 1 ∧ 30 ≤ lead) && proper && !final))
--@ 2154 2157 2158 2159 2161 2162 2167 | 美黑设备或光疗先查运输与合资医师监督豁免，移动营业申报地域；满一年后及时续期可延至决定，但换址换人或暂停挡下 | 只查所列明示豁免，医疗例指另属本章设备的光疗器械；假设原许可整年有效，issued整月，oldPending=1指已有到期许可，排除裁量豁免
theorem tanLicense :
    tanScope true true false false = false ∧ tanScope true false true true = false ∧
    tanScope true false true false = true ∧ tanGrant true false true true true = false ∧
    tanGrant false false true true true = true ∧ tanningLive 13 1 30 true false true true false = true ∧
    tanningLive 13 1 29 true false true true false = false ∧ tanningLive 13 1 30 true false true false false = false ∧
    tanningLive 13 1 30 true false true true true = false := by decide

def inspectTan (day months : Nat) (complaint : Bool) :=
  (decide (day ≤ 30), decide (months ≤ 6), complaint)
def tanChange (equiv advance file : Bool) := ((equiv || advance) && file, !equiv)
def tanGround (customer staff : Nat) (refused spec cure hearing : Bool) :=
  (decide (customer < 18 ∨ staff < 18) || refused || spec) && !cure && hearing
def countFine (violations : Nat) := (violations * 200, violations * 2000)
--@ 2156 2160 2163 2164 2166 | 首检30日、以后半年与书面投诉另检；FDA等效灯免事前变更通知不免资料，非等效偏离、拒检及未满18两路可作执照依据，听证与七日补正另核，罚金逐项 | refusal限合理检查，spec为未经许可的维护偏差。cure为书面通知收到后七日内合规，固定已过期。罚幅仅对另已成立两项违法，非把行政事由自动按两罪计
theorem tanGrounds :
    inspectTan 30 6 true = (true,true,true) ∧ inspectTan 31 7 false = (false,false,false) ∧
    tanChange true false true = (true,false) ∧ tanChange true false false = (false,false) ∧
    tanChange false false true = (false,true) ∧ tanGround 17 18 false false false true = true ∧
    tanGround 18 17 false false false true = true ∧ tanGround 18 18 true false false false = false ∧
    tanGround 18 18 false true true true = false ∧ countFine 2 = (400,4000) := by decide

def tanReview (imminent written proved appealWritten : Bool) (hearing appeal : Nat) :=
  (imminent, written && decide (hearing ≤ 21), proved, appealWritten && decide (appeal ≤ 20))
--@ 2162 2164 2165 | 即时危险可先暂停，书面请求后听证从暂停生效起21日内启动，上诉却从决定起20日；调换两阈值仅在某项刚好21变化 | 两程序均书面且上诉人为受损持证人，proved指危险在原时点达到优势证据，非部门复核后的司法期限
theorem tanDate (h a : Nat) :
    (tanReview true true true true h a ≠ (true,decide (h ≤ 20),true,decide (a ≤ 21)) ↔ h = 21 ∨ a = 21) := by
  simp [tanReview]
  by_cases p : h ≤ 20 <;> by_cases q : h ≤ 21 <;>
    by_cases r : a ≤ 20 <;> by_cases s : a ≤ 21 <;> simp [p,q,r,s] <;> omega

def tempTech (age months : Nat) (regular limited program examEligible : Bool) :=
  decide (18 ≤ age ∧ months ≤ 12) && !regular && !limited && (program || examEligible)
def baseTech (age tracks : Nat) (school training exam limited certified : Bool) :=
  decide (18 ≤ age) && school && training && exam && (if limited then decide (1 ≤ tracks ∧ tracks ≤ 2) else certified)
def techCT (radio nuclear therapy arrt nmtcb authorization interprets : Bool) :=
  (radio || nuclear || therapy) && (arrt || nmtcb) && authorization && !interprets
--@ 2175 2177 2178 2179 2181 | 放射技师普通或限制执照，限制类至多两专业且不能临时，非达标者临时两路。CT须三类完整基础之一及两考试之一与专项授权，也不许判读 | 固定个人州内普通独立执业、非联邦等豁免，另有费用及适用证明。普通限制类均含合格中学要求，CT补充培训证明齐，临时以正整月计
theorem techEntry :
    tempTech 18 12 false false true false = true ∧ tempTech 18 12 false false false true = true ∧
    tempTech 18 12 false true true true = false ∧ tempTech 18 13 false false true true = false ∧
    baseTech 18 2 true true true true false = true ∧ baseTech 18 3 true true true true true = false ∧
    baseTech 18 1 true true true false false = false ∧ techCT true false false false true true false = true ∧
    techCT false true false true false true true = false ∧ techCT false false true true true false false = false := by decide

def techRenew (issuedYear lead discipline safety other : Nat) (fee evidence cert viol : Bool) :=
  (issuedYear + if issuedYear % 2 = 0 then 1 else 2,
   decide (21 ≤ lead ∧ 10 ≤ discipline ∧ 2 ≤ safety ∧ 24 ≤ discipline + safety + other) &&
    fee && evidence && cert && !viol)
def expiredTech (months : Nat) := (if 6 < months then months else 0, decide (6 < months),false)
def rehab (missing madeUp newUnits : Nat) :=
  (decide (2 * missing ≤ madeUp), decide (24 ≤ newUnits))
--@ 2180 2182 2183 2184 | 下一奇数年生日月末届满，一般完整单科24内含专科10安全2，提前21日续，留察补缺加等额不可挪下一轮。过期超六月按全部逾月追加且重新申请 | 非限项单科，当前非留察，时间同生日月或以后发证避免next歧义。另测留察三月内缺普通分；逾期以前周期合规，months整月，末位过期不得工作
theorem techCredit :
    techRenew 2026 21 10 2 12 true true true false = (2027,true) ∧
    techRenew 2025 20 10 2 12 true true true false = (2027,false) ∧
    techRenew 2025 21 10 1 13 true true true false = (2027,false) ∧
    rehab 3 6 18 = (true,false) ∧ rehab 3 5 24 = (false,true) ∧
    expiredTech 6 = (0,false,false) ∧ expiredTech 7 = (7,true,false) := by decide

def techNotice (posted list complete : Bool) (elapsed : Nat) (fit : Bool) :=
  (posted || (list && complete), decide (elapsed ≤ 30), fit && decide (30 < elapsed))
def studentOK (enrolled scheduled supervised repeated inRoom : Bool) :=
  enrolled && scheduled && supervised && (!repeated || inRoom)
def investigate (possible confirmed emergency issued evidence corrected lifted : Bool) :=
  (possible,possible && confirmed,emergency && issued && !(corrected && lifted),evidence)
--@ 2185 2186 2187 2188 2189 2190 | 持证者可贴证或完整公示，改名或特定处分30日申报，漏报有关程序可处分。学生重复操作需同室持证监督，相关投诉与危险延迟暂停分别判定 | 在册且活动属规定课程，危害认定后已发书面命令，末位危险证据是否占优；已纠正还须实际书面解除。fit仅指符合.021(A)(19)的程序，非改名自动入该款
theorem techNoticeCase :
    techNotice false true true 30 true = (true,true,false) ∧ techNotice false true false 31 true = (false,false,true) ∧
    techNotice true false false 31 false = (true,false,false) ∧ studentOK true true true true false = false ∧
    studentOK true true true true true = true ∧ studentOK false true true false false = false ∧
    investigate true false true true false true false = (true,false,true,false) ∧
    investigate true true true true true true true = (true,true,false,true) := by decide

def laserRoutes (usesLaser fiber health useMedical : Bool) :=
  (usesLaser || fiber, usesLaser, fiber, usesLaser && health && useMedical)
def lawStack (applicable records otherRecords extraOrder complied : Bool) :=
  applicable && records && otherRecords && (!extraOrder || complied)
--@ 2104 2108 2109 2110 2112 2113 2128 | 一般激光、指定光纤和医疗用途分别引ANSI Z136.1至3，登记人另留3B或4收转处记录及适用法规，合法追加要求仍有效 | 选用设备或维护者，未作ANSI内容判定，布尔输出标章节触发而非标准冲突；固定高类登记、extraOrder为已下达
theorem laserStandards :
    laserRoutes true false true true = (true,true,false,true) ∧
    laserRoutes false true false false = (true,false,true,false) ∧
    laserRoutes true false true false = (true,true,false,false) ∧
    lawStack true true true false false = true ∧ lawStack true true true true false = false ∧
    lawStack true false true true true = false ∧ lawStack true true false false true = false := by decide

def laserEntity (highOne highTwo commonControl sameRoof transit : Bool) :=
  if transit then 0 else if highOne && highTwo && !(commonControl && sameRoof) then 2
  else if highOne || highTwo then 1 else 0
def laserFile (before designated valid posted impliesApproval : Bool) :=
  before && designated && valid && posted && !impliesApproval
--@ 2115 2116 2117 2118 2119 2123 | 两处3B或4同屋同管理合一，运输及随附储存免登记；开办前申请并指定安全员，须有效张贴且不得暗示活动获批 | 独立地面建筑和同屋仅两种位置，非车辆，均为实际使用或共同运输；固定持有且行政控制、费用另足
theorem laserRegistration :
    laserEntity true true true true false = 1 ∧ laserEntity true true false true false = 2 ∧
    laserEntity true true true false false = 2 ∧ laserEntity true true false false true = 0 ∧
    laserFile true true true true true = false ∧ laserFile true true true false false = false ∧
    laserFile true true true true false = true ∧ laserFile true false true true false = false := by decide

def expiryPass (expiration filed today : Nat) (proper final : Bool) :=
  decide (today < expiration) || (decide (filed + 30 ≤ expiration) && proper && !final)
def transferPass (written before deviceReport : Bool) (elapsed : Nat) :=
  written && before && deviceReport && decide (elapsed ≤ 15)
--@ 2120 2121 2122 2124 | 证载到期后待决延续要求提前足30日；本州高类设备转出导致信息失准还须事先书告，15日内报告转移资料不能当然替代 | 仅观测到期后非同日，证照未另终止，按新申请要求受理；转出时原登记仍在，recipient的should不加强
theorem laserExpiry (deadline submitted today : Nat) (after : deadline < today) :
    (expiryPass deadline submitted today true false = true ↔ submitted + 30 ≤ deadline) ∧
    transferPass true true true 15 = true ∧ transferPass true false true 15 = false ∧
    transferPass true true true 16 = false := by
  simp [expiryPass,transferPass,Nat.not_lt.mpr (Nat.le_of_lt after)]

def showFile (lead : Nat) (notice registration fee variance faaRequired copyA copyB officer : Bool) :=
  decide (10 ≤ lead) && notice && registration && fee && variance && (!faaRequired || (copyA && copyB)) && officer
--@ 2111 2125 2126 | 外州临时演出须提前十工作日通知并登记缴费，另需FDA许可及演出清单、指定安全员与适用FAA副本 | 临时带入3B或4，演出另表含许可编号图等按首演口径及时；copyA与copyB表示覆盖各项非物理两份；不判演出安全
theorem visitingShow :
    showFile 10 true true true true true true true true = true ∧
    showFile 9 true true true true true true true true = false ∧ showFile 10 true true true true false false false true = true ∧
    showFile 10 true true true true true true false true = false ∧ showFile 10 true true true false false false false true = false ∧
    showFile 10 true true false true false false false true = false := by decide

def waivers (writing hardship spirit noRisk injustice purpose : Bool) :=
  (writing && hardship && spirit && noRisk,writing && injustice && purpose && noRisk)
def inspectDevice (time notice records action response : Bool) :=
  (time,notice && records,action,response)
def adjudication (soleLate claimed ground : Bool) :=
  let hearing := !soleLate && claimed
  (hearing,hearing && ground,!soleLate && !claimed)
--@ 2114 2193 | 同一医疗激光机构和放射技师分别申请豁免，困难与明显不义不互代 | 两主体并列，另核书面支持及不危害，两位仅裁量入口
theorem separateWaivers :
    waivers true true true true false true = (true,false) ∧ waivers true false true true true true = (false,true) ∧
    waivers true true true false true true = (false,false) := by decide

--@ 2127 2130 2131 | 激光检查合理时点与记录预告不同；单纯未按时报告拒绝无听证，放弃可得听证丧失两级复核 | 第三输出限正常有权未行使；执法及答复可查，非一切现场记录公开
theorem hearingWaiver :
    inspectDevice true false true true true = (true,false,true,true) ∧
    adjudication true true true = (false,false,false) ∧ adjudication false false true = (false,false,true) ∧
    adjudication false true true = (true,true,false) := by decide

def radioGate (start power : Nat) (fixedSite federal connected : Bool) :=
  let applyPublic := fixedSite && !federal && connected
  (applyPublic,applyPublic && decide (19971031 < start ∧ 7 < power))
def mixedPublic (first second : Nat) := decide (first + second ≤ 100)
--@ 2133 2138 2139 2140 2141 | 州内常规固定设施有效辐射功率不超7瓦免.021不免公众暴露限制；两频段分别过但相加超限恰为各不超100而和超100 | 1997年10月31日以后新设，许可控制人为主体，非业余医学消费类及微波炉，功率是按天线相对增益核出的ERP，先核定的各段占限百分数，未算物理量
theorem mixedExposure (a b : Nat) :
    radioGate 19971101 7 true false true = (true,false) ∧ radioGate 19971101 8 true false true = (true,true) ∧
    radioGate 19971101 8 true true true = (false,false) ∧
    (mixedPublic a 0 = true ∧ mixedPublic 0 b = true ∧ mixedPublic a b = false ↔
      a ≤ 100 ∧ b ≤ 100 ∧ 100 < a + b) := by
  simp [radioGate,mixedPublic]

def rfMove (days : Nat) (original temporary over : Bool) := !(original && temporary && !over && decide (days ≤ 30))
def surveyDue (storage idle modified exemptYear : Bool) (months : Nat) :=
  !(storage && idle) && (modified || (!exemptYear && decide (12 ≤ months)))
def rfWorker (trained experienced informed needsSign implant medical : Bool) :=
  (trained || experienced) && informed && (!(needsSign && implant) || medical)
--@ 2144 2145 2146 2147 | 已通知雇主临时迁移30天内且不超职业限免重报，不免变更调查；存而不用与年度特别豁免有别。警示区植入物须适任医师许可 | 固定应报设备及指定非电离辐射工并书面通知，needsSign为正常工作可能超限且依法已标示；恰十二月为到检查期限，不判迁移本身必为设备变更
theorem workerNotice :
    rfMove 30 true true false = false ∧ rfMove 31 true true false = true ∧ rfMove 30 true true true = true ∧
    surveyDue false false true true 2 = true ∧ surveyDue true true true false 13 = false ∧
    surveyDue false false false false 12 = true ∧ rfWorker true false true true true false = false ∧
    rfWorker false true true true true true = true ∧ rfWorker true true false false false false = false := by decide

def rfIncident (suspect confirmed : Bool) := (suspect || confirmed,confirmed,confirmed)
def archiveRF (years : Nat) (delivered consent : Bool) :=
  (!delivered && decide (years < 30), !delivered && consent && decide (30 ≤ years))
def incidents (days separate : Nat) := days + separate
--@ 2148 2149 2137 | 疑似超限即调查留档，已证实另双向通知；调查检查类记录至少三十年且销毁先书准，停业交付解除续存义务；持续违规逐日另计 | 对比事故调查与.105(A)(B)检查进出记录，三十年只算后者，第一位为仍在雇主持有期，第二位仅测原持有人销毁门槛；计数以独立持续违反已成立为输入，不计罚额
theorem rfArchive :
    rfIncident true false = (true,false,false) ∧ rfIncident true true = (true,true,true) ∧
    archiveRF 29 false true = (true,false) ∧ archiveRF 30 false false = (false,false) ∧
    archiveRF 30 false true = (false,true) ∧ archiveRF 1 true false = (false,false) ∧ incidents 5 2 = 7 := by decide

def poolInstall (plan revision final operate : Bool) (notice opening : Nat) :=
  plan && revision && final && operate && decide (7 ≤ notice ∧ 15 ≤ opening)
def poolPermit (useDate : Nat) (state badDesign material : Bool) := (!state,badDesign && !material && decide (useDate < 19640430))
--@ 3958 3974 | 改建许可由两时钟约束，完工前至少一周告知、非续期开门前15日申领，容量变更需事先书准。1964年4月30日前启用可酌限证，州办池只排地方补充 | 已有盖章签字方案，最终检查与书面营业许可分列，另例只看设计缺陷且不实质损及安全卫生；不豁免州章或许可本身
theorem poolOpening :
    poolInstall true true true true 7 15 = true ∧ poolInstall true true true true 6 15 = false ∧
    poolInstall true true true true 7 14 = false ∧ poolInstall true false true true 7 15 = false ∧
    poolPermit 19640429 true true false = (false,true) ∧ poolPermit 19640430 false true false = (true,false) ∧
    poolPermit 19640429 false true true = (true,false) := by decide

def sanitaryPool (sewer impractical approved title5 approvedSupply airGap intrusion : Bool) :=
  title5 && (sewer || (impractical && approved)) && approvedSupply && airGap && !intrusion
def drainage (watershed storm dep authority dechlorinated : Bool) :=
  (!watershed || dep) && (!storm || authority) && dechlorinated
--@ 3960 3961 3965 3972 3979 | 生活污水、饮用水源和排池废水三条审批链分离。公污不便才走批准替代且仍须Title 5，供水须气隙和无回流，池水排入雨水道及水源地流域叠加批准 | 仅列明场地障碍和合规替代，供水接公用泳池，既定排池非反洗，dep与authority为两个独立批准，另核除氯
theorem flows :
    sanitaryPool false true true true true true false = true ∧ sanitaryPool false false true true true true false = false ∧
    sanitaryPool true false false true true false false = false ∧ sanitaryPool true false false true false true false = false ∧
    drainage true true true false true = false ∧ drainage true true false true true = false ∧
    drainage false false false false false = false ∧ drainage true true true true true = true := by decide

def fittings (over rise : Nat) (safeMaterial resistant underwater adjustable : Bool) :=
  (safeMaterial && underwater && adjustable && decide (over ≤ 2 ∧ 6 ≤ rise),resistant)
def skimming (special skim deck fullChannel : Bool) (percent : Nat) :=
  special || skim || deck || (fullChannel && decide (50 ≤ percent))
--@ 3963 3964 3966 | 池材无毒与耐蚀建议分开，沿上注水口伸出至多二且高至少六英寸，回水入口没水可调。泳池不用撇沫器及沿面排水要周圈溢槽且容量至少半数 | 固定注口有防护无锐边，deck限同水平池面设计，special只免本款周圈槽项，未把表面近半目标当精确值
theorem poolFlow :
    fittings 2 6 true false true true = (true,false) ∧ fittings 3 6 true true true true = (false,true) ∧
    fittings 2 5 true true true true = (false,true) ∧ fittings 2 6 false true true true = (false,true) ∧
    skimming false false false true 49 = false ∧ skimming false false false true 50 = true ∧
    skimming false false true false 0 = true := by decide

def shallow (depth rise span label interval : Nat) (line : Bool) :=
  decide (3 ≤ depth ∧ (depth < 5 → 12 * rise ≤ span) ∧ 4 ≤ label ∧ interval ≤ 25) && line
def occupancy (near deep boards slides nonswimmers swimmers : Nat) :=
  decide (15 * nonswimmers ≤ near ∧ 20 * swimmers + 300 * boards + 100 * slides ≤ deep)
def fixtureLoad (load showers basins : Nat) := decide (load ≤ 40 * showers ∧ load ≤ 60 * basins)
--@ 3967 3968 3980 3959 3974 | 五英尺恰为浅区计容但不落入不足五英尺坡限；水面分区与跳板滑梯预留并算，许可容量反推淋浴与面盆 | 普通公池无增容亦无例外，深水标识间距英尺、字高英寸，非泳者使用分线。容量例均整40与60倍数；面积平方英尺，深区预留互不重叠
theorem swimmerCount :
    shallow 4 1 11 4 25 true = false ∧ shallow 5 1 11 4 25 true = true ∧
    shallow 5 1 12 4 26 true = false ∧ shallow 4 1 12 4 25 false = false ∧
    occupancy 900 1600 1 1 60 60 = true ∧ occupancy 900 1600 1 1 60 61 = false ∧
    occupancy 900 1600 1 1 61 60 = false ∧ fixtureLoad 120 3 2 = true ∧ fixtureLoad 120 2 2 = false := by decide

def walkAndDive (walk clearance perimeter ladders height headroom : Nat) :=
  (decide (4 ≤ walk ∧ 3 ≤ clearance ∧ 2 ≤ ladders ∧ perimeter ≤ 75 * ladders ∧ height ≤ 100 ∧ 13 ≤ headroom),
    decide (8 ≤ walk))
--@ 3969 3970 3971 | 一般公用跳板高度一米且净高13英尺，周道四与建议八分开；周长每75至少一梯且至少二，跳台旁另留三 | 1998年4月1日后批准新建，跳板高度厘米，其余英尺，整75周长，无其他替代设施且扶手合规
theorem poolWalk :
    walkAndDive 4 3 150 2 100 13 = (true,false) ∧ walkAndDive 8 2 150 2 100 13 = (false,true) ∧
    walkAndDive 8 3 225 2 100 13 = (false,true) ∧ walkAndDive 8 3 75 1 100 13 = (false,true) ∧
    walkAndDive 8 3 150 2 101 13 = (false,true) ∧ walkAndDive 8 3 150 2 100 12 = (false,true) := by decide

def lifeguards (year manager need present youngest : Nat) (certified qualified warning : Bool) :=
  decide (21 ≤ manager) && (decide (year < 1999) || certified) &&
  (if need = 0 then warning else qualified && decide (need ≤ present ∧ 16 ≤ youngest))
def bather (showered covered communicable : Bool) := (showered && !covered && !communicable,!communicable)
--@ 3973 3975 3976 3974 | 主管至少21岁且1999年起另需培训证明，救生员至少16、合证并常驻数按许可而非25人建议，免配另须告示。泳客洗浴不免包扎及传染病限制 | 开放公共泳池，主管可响应且已培训现场人员，need为许可人数。bather第二位为池所雇用的传染病限制；非全部入场或雇用条件
theorem guardShift :
    lifeguards 1998 21 1 1 16 false true false = true ∧ lifeguards 1999 21 1 1 16 false true false = false ∧
    lifeguards 2026 21 2 1 19 true true true = false ∧ lifeguards 2026 21 1 1 15 true true true = false ∧
    lifeguards 2026 21 0 0 0 true false true = true ∧ lifeguards 2026 20 0 0 0 true false true = false ∧
    bather true true false = (false,true) ∧ bather false false true = (false,false) := by decide

def lifesaving (area rings posts tubes : Nat) (board hook communication openAccess : Bool) :=
  decide (area ≤ 2000 * rings ∧ posts ≤ tubes) && board && hook && communication && openAccess
--@ 3977 3978 | 室外地下泳池救生圈不足两千平方英尺也进一档，另按岗配管并备背板、钩与公众无锁通信；面积加一仅在原恰满时失格 | 有救生员，管每岗覆盖，圈绳规格和急救箱另合规；通信含免费即时、号码与说明。其余项固定满足再测面积
theorem buoyCliff (area rings : Nat) :
    (lifesaving area rings 2 2 true true true true = true ∧
      lifesaving (area+1) rings 2 2 true true true true = false ↔ area = 2000 * rings) ∧
    lifesaving 1000 1 2 1 true true true true = false ∧ lifesaving 1000 1 2 2 true true true false = false := by
  simp [lifesaving]
  omega

def specialPool (design actual days temp reagentAge : Nat) (thermometer controlled : Bool) :=
  decide (design ≤ 30 ∧ actual ≤ 30 ∧ days ≤ 14 ∧ temp ≤ 104 ∧ reagentAge ≤ 12) &&
    thermometer && controlled
def closeTrigger (boardQuality testing kit clarity : Bool) :=
  (!(boardQuality && testing && kit && clarity),!(boardQuality && testing && kit))
def regularTest (num : Nat) (peak additional : Bool) := decide (4 ≤ num) && peak && additional
--@ 3962 3981 3982 3983 3984 3985 3986 3987 3988 | 特用池设计及实际周转半小时、14日排洗、104华氏度与温计；日检四含高峰。普通池关闭引.28至.31，滑槽只引至.30，透明度单独不达标触发结果有别 | 只比较即时关闭转引，boardQuality为已知.28结果，kit及testing代表相应水质不合格，clarity指最深点黑盘可见；不据此允许滑槽继续运营
theorem clarityGate :
    specialPool 30 30 14 104 12 true true = true ∧ specialPool 31 30 14 104 12 true true = false ∧
    specialPool 30 31 14 104 12 true true = false ∧ specialPool 30 30 15 104 12 true true = false ∧
    specialPool 30 30 14 105 12 true true = false ∧ specialPool 30 30 14 104 13 true true = false ∧
    regularTest 4 true true = true ∧ regularTest 3 true true = false ∧ regularTest 4 false true = false ∧
    closeTrigger true true true false = (true,false) ∧ closeTrigger false true true true = (true,true) := by decide

def slideExit (side adjacent opposite drop : Nat) (directed roped : Bool) :=
  ((decide (5 ≤ side) || (directed && decide (8 ≤ adjacent))) &&
    decide (5 ≤ adjacent ∧ 25 ≤ opposite) && roped, decide (1 < drop))
def innovate (safe extraRisk written maintained : Bool) := (safe && !extraRisk,written && maintained)
--@ 3988 3989 3990 3991 | 滑槽贴边不足五须导离且邻槽至少八，复用泳池须围绳，泵致水降超一英寸需储水区；创新设备实际使用仍须书面批准与妥善维护 | 普通两相邻终端，距离英尺，drop英寸，固定泳池兼落水池；创新第一位为示证裁量入口，第二位为另测书面与维护两项
theorem flumeGate :
    slideExit 4 8 25 1 true true = (true,false) ∧ slideExit 4 7 25 2 true true = (false,true) ∧
    slideExit 5 5 25 2 false true = (true,true) ∧ slideExit 4 8 25 1 true false = (false,false) ∧
    innovate true false false true = (true,false) ∧ innovate true false true false = (true,false) := by decide

def poolService (written mail inState receipted posted addressUnknown abroad : Bool) :=
  written && ((mail && inState && receipted) || (posted && (addressUnknown || abroad)))
def petitionDay (issued served filed : Nat) := (decide (filed ≤ served+7),decide (issued+7 < filed))
def poolFine (convicted permissionViolation otherPenalty : Bool) (days : Nat) :=
  if !convicted || (!permissionViolation && otherPenalty) then none
  else some ((if permissionViolation then 250 else 50) * days,500 * days)
--@ 3992 3993 3994 3996 | .41补充400通则，.42邮寄或张贴择符，.43(1)送达计听证七日与(5)签发计追加违法前件并存。定罪无证营业与无他罚兜底按日异幅 | 普通书令州内挂号或认证回执、住所不明或州外张贴两路，另有亲送等。签发不晚于送达不晚于书面申请，(5)只测未申请一支；罚金另例不重复计罚
theorem poolDelay (issued served filed : Nat) :
    (petitionDay issued served filed = (true,true) ↔ issued + 7 < filed ∧ filed ≤ served + 7) ∧
    petitionDay 1 4 9 = (true,true) ∧ poolService true true true false false false false = false ∧
    poolService true false false false true true false = true ∧ poolService true false true false true false false = false ∧
    poolFine true true false 2 = some (500,1000) ∧ poolFine true false false 2 = some (100,1000) ∧
    poolFine false true false 2 = none ∧ poolFine true false true 2 = none := by
  simp [petitionDay,poolService,poolFine]
  omega

def variance (injustice same written approved emergency silence : Bool) (elapsed : Nat) :=
  injustice && same && written && (approved || emergency || (silence && decide (30 ≤ elapsed)))
def undoVariance (reserved notice opportunity : Bool) := reserved || (notice && opportunity)
def posting (pool : Bool) (daily siteMonths : Nat) := decide (30 ≤ daily) && (pool || decide (12 ≤ siteMonths))
--@ 3997 3998 4464 | 冰场与泳池书面变通同等保护加显失公平，主管机关沉默满30日或书面紧急例外可开工，冰场另贴场内一年；未保留撤改权须书面通知并给听证 | 固定有效书面授予与备案，elapsed自各自州机关收件，紧急证明已出，reserved仅限按明确约款行使；另应可查与冰场归档
theorem varianceDays (elapsed : Nat) :
    (variance true true true false false true elapsed = true ↔ 30 ≤ elapsed) ∧
    variance true false true true true true 30 = false ∧ variance true true true false true true 2 = true ∧
    undoVariance false true false = false ∧ undoVariance true false false = true ∧
    posting true 30 3 = true ∧ posting false 30 3 = false ∧ posting false 30 12 = true := by
  simp [variance,undoVariance,posting]

def icePlan (indoor combustion gas : Bool) (uses weekday weekend : Nat) (everyUse : Bool) :=
  (indoor && combustion && gas, if uses < 4 then everyUse else decide (2 ≤ weekday ∧ 1 ≤ weekend))
def iceMark (minutes height reading : Nat) (log signed : Bool) :=
  (decide (minutes = 20 ∧ 3 ≤ height ∧ height ≤ 6) && log && signed,decide (reading < 5))
--@ 4444 4445 4446 4447 | 室内燃机排任一列明污染物落范围；周用不足四次按每次，通常至少周中二周末一，完成后20分与高度三至六英尺，NO₂低于0.5另记低于检出 | 用(B)特别频率解读，若坚持(A)全部叠加则少用例未核(A)(1)(3)，四次例周末营业；测量符合指定位置设备，reading为十分ppm，记录签字含时间地点
theorem iceWeek :
    icePlan true true true 3 1 2 true = (true,true) ∧ icePlan true true true 4 1 2 false = (true,false) ∧
    icePlan true true true 4 2 1 false = (true,true) ∧ icePlan true false false 3 3 0 true = (false,true) ∧
    iceMark 20 6 4 true true = (true,true) ∧ iceMark 20 3 5 true true = (true,false) ∧
    iceMark 19 4 4 true true = (false,true) ∧ iceMark 20 4 4 true false = (false,true) := by decide

def coSignal (ppm previous : Nat) :=
  (decide (30 < ppm),decide (60 < ppm ∨ (30 < ppm ∧ 5 ≤ previous)),decide (125 < ppm))
def iceResponse (gap fire localNotice : Nat) (immediate longTerm : Bool) :=
  immediate && longTerm && decide (gap ≤ 20 ∧ fire ≤ 60 ∧ localNotice ≤ 1440)
--@ 4448 4449 4450 | CO单次超60之外，六连超30触发通报。忽略历史只漏此前连五以上且本次31至60；纠正、20分内复查与1小时火警及24小时两处通报并行 | 已核合规的单一CO整ppm读数，previous为此前紧邻连续超30个数，另一污染物始终低，.010通报级读数且未到疏散，localNotice为两处通知分钟较晚者
theorem iceStreak (ppm prior : Nat) :
    ((coSignal ppm prior).2.1 = true ∧ (coSignal ppm 0).2.1 = false ↔
      30 < ppm ∧ ppm ≤ 60 ∧ 5 ≤ prior) ∧
    coSignal 30 10 = (false,false,false) ∧ coSignal 60 5 = (true,true,false) ∧
    iceResponse 20 60 1440 true true = true ∧ iceResponse 20 61 1440 true true = false ∧
    iceResponse 21 60 1440 true true = false ∧ iceResponse 20 60 1440 true false = false := by
  simp [coSignal,iceResponse]
  omega

def emergencyIce (ppm : Nat) (otherDanger ordered posted : Bool) :=
  let evacuate := (coSignal ppm 0).2.2
  (evacuate,evacuate || otherDanger,(evacuate || otherDanger) && ordered && posted)
def returnIce (readings elapsed bureau : Nat) (longTerm independent lifted : Bool) :=
  (decide (bureau ≤ 120),decide (3 ≤ readings ∧ elapsed ≤ 180) && longTerm && independent && lifted)
--@ 4448 4451 4458 | CO超125即须疏散，不超但另认危险也可紧急关停，实际暂停张贴生效；两小时报局，重入另核三连样三小时内、独立确认、长措及解除 | CO为整数，其他污染物低，疏散与证书分列；应急消防和地方通知另足，复测为两类均严格低于纠正线且采样合规，lifted指另无有效停令
theorem iceEvac :
    emergencyIce 125 true true true = (false,true,true) ∧ emergencyIce 126 false false false = (true,true,false) ∧
    emergencyIce 126 false true false = (true,true,false) ∧ returnIce 3 180 120 true true true = (true,true) ∧
    returnIce 3 181 120 true true true = (true,false) ∧ returnIce 3 180 121 true true false = (false,false) ∧
    returnIce 2 165 120 true true true = (true,false) ∧ returnIce 3 180 120 true false true = (true,false) := by decide

def equipmentLog (trained underLoad qualified signed monthly spec logged : Bool) :=
  (trained && underLoad && signed,qualified && signed,(monthly || spec) && logged)
--@ 4447 4452 4453 4454 | 发动机调校含带载检测，催化器装维另核人员资质并签档，实时监测校准按月或厂家规格均入档 | 共同signed只取两人均签或均未签。催化器.013所引106 CMR疑误，签记另依据105 CMR 675.007(C)自身要求
theorem rinkEquipment :
    equipmentLog true true true true false true true = (true,true,true) ∧
    equipmentLog true false true true true false false = (false,true,false) ∧
    equipmentLog true true false true true false true = (true,false,true) ∧
    equipmentLog true true true false false false true = (false,false,false) := by decide

def rinkProcess (writtenComplaint possible requested bothFail responsible : Bool) :=
  (writtenComplaint || possible,requested,bothFail && responsible)
def hearingRink (emergency : Bool) (request due hearing : Nat) :=
  if emergency then (decide (request ≤ 10),decide (hearing ≤ 3))
  else (decide (request ≤ due),decide (hearing ≤ 10))
def appealRight (pool aggrieved qualifying final : Bool) := aggrieved && (!pool || (qualifying && final))
def iceSanction (convicted first : Bool) (days : Nat) :=
  if !convicted || days = 0 then 0 else (if first then 100 else 500) + (days - 1) * 500
--@ 4455 4457 4458 4459 4460 | 冰场专章取代400，投诉时另自采、请求则协助，替代送达为最后手段。纠正令依履行日而紧急依收件十日且三营业日听证 | 分情形测试，其他送达方式均失败，普通听证无延期且申请当日收，due为令上相对收件天
theorem rinkOrders :
    rinkProcess true false true true true = (true,true,true) ∧ rinkProcess false false false false true = (false,false,false) ∧
    hearingRink false 11 12 10 = (true,true) ∧ hearingRink false 8 7 10 = (false,true) ∧
    hearingRink true 10 15 4 = (true,false) ∧ hearingRink true 10 15 3 = (true,true) := by decide

--@ 4461 4462 3995 | 冰场违令罚额须定罪方计，申请法院救济条文对冰场委员会决定和泳池所列终局决定措辞有别 | 冰场只查.021明列条件，法院管辖及一般终局性未判；每日违令定罪上限假设依次首后，无其他法定特别额
theorem iceReview :
    appealRight false true false false = true ∧ appealRight true true true false = false ∧
    iceSanction true true 3 = 1100 ∧ iceSanction true false 3 = 1500 ∧ iceSanction false true 3 = 0 := by decide

def sharedPower (units : Nat) (adjacent written newLease : Bool) :=
  decide (2 ≤ units ∧ units ≤ 3) && adjacent && written && newLease
def supplies (units : Nat) (exclusive adj written newLease pays tank paysOil : Bool) :=
  (!(pays && (exclusive || sharedPower units adj written newLease)), !(tank && paysOil))
--@ 3664 3665 3673 | 住客付费的相邻单元表带公用走廊灯，仅二三户、新租始且双项书面均备才免业主供电；供油另看单户罐与书面 | 专表除该灯外仅供一户，固定走廊，无独立合同义务，newLease仅指付公灯费要求始于新租期
theorem heatAndLight (u : Nat) (adj writing fresh electric tank oil : Bool) :
    ((supplies u false adj writing fresh electric tank oil).1 = false ↔
      electric ∧ (u = 2 ∨ u = 3) ∧ adj ∧ writing ∧ fresh) ∧
    ((supplies u false adj writing fresh electric tank oil).2 = false ↔ tank ∧ oil) := by
  simp [supplies,sharedPower]
  grind

def repairWho (ownerFitted tenantFitted exclusive alarmRequired : Bool) :=
  (ownerFitted,tenantFitted,exclusive,alarmRequired)
def brigade (observed deemedAdequate : Bool) := (observed,deemedAdequate)
--@ 3668 3669 3676 | 自选洗碗机按安装人区分维修，住户独用另负卫生注意；必备报警器由业主管护，查违即报消防，消防认足则本条不得再加码 | tenantFitted为自有自装，报警前提由建筑消防等外规共同确定，末项仅为本条不得加码，不反推当然可加
theorem alarmCare :
    repairWho true false true true = (true,false,true,true) ∧
    repairWho false true true false = (false,true,true,false) ∧
    repairWho true false false true = (true,false,false,true) ∧
    brigade true false = (true,false) ∧ brigade false true = (false,true) := by decide

def accessHousing (units : Nat) (special shelter commonLanding exclusive snowClause : Bool) :=
  (decide (3 < units) && !special && !shelter, !shelter, !commonLanding,
    commonLanding,exclusive && snowClause)
--@ 3671 3672 3691 | 多户楼逾三户主门自动锁有四类豁免，钥匙例外仅收容所；共梯紧邻平台除障归住户，专用通路除雪须明约 | special为另外三类，普通共梯与紧邻本户平台二择一，另测独用受控通路。不免业主安全与通行门免钥匙出楼义务
theorem stairCare :
    accessHousing 3 false false false true false = (false,true,true,false,false) ∧
    accessHousing 4 false false true true true = (true,true,false,true,true) ∧
    accessHousing 4 true false true false true = (false,true,false,true,false) ∧
    accessHousing 4 false true false false false = (false,false,true,false,false) := by decide

def noticeBoard (inResidence absentAlt streetPracticable visible : Bool) (hours inches : Nat) :=
  (inResidence || decide (20 ≤ inches), absentAlt || decide (hours ≤ 12), !streetPracticable || visible)
--@ 3677 3678 | 非自住业主联系牌至少二十平方英寸，电话每十二小时至少查一次有暂离替代例外，街道可见门牌另看可行性 | 普通个人，无物业代理，位置材质内容另合，权利书直接交付，街道为最近车行街且门牌已钉
theorem addressSigns :
    noticeBoard false false true false 12 19 = (false,true,false) ∧
    noticeBoard false false true true 13 20 = (true,false,true) ∧
    noticeBoard false true false false 13 20 = (true,true,true) ∧
    noticeBoard true false true true 12 0 = (true,true,true) := by decide

def residential (granted exceptLead leadCode meetsAllElse : Bool) :=
  granted && (exceptLead || leadCode) && meetsAllElse
def covers (shared changed washed soiled : Bool) (weeks months : Nat) :=
  (!shared, if changed then washed else decide (weeks ≤ 1), washed || (!soiled && decide (months < 3)))
--@ 3681 3683 3667 | 临时住所须书面准住，除明确另定仍承接防铅与寝具义务；换人洗床单、连用每周，毛巾不得共用，枕套脏或到季须洗 | 仅410内部的转引，例外参数不判断其他独立铅法；业主提供，washed按各项洗清，枕套按到期当刻测试
theorem temporaryBeds :
    residential false false true true = false ∧ residential true false false true = false ∧
    residential true false true true = true ∧ residential true false true false = false ∧
    covers true true false false 0 2 = (false,false,true) ∧
    covers false false false false 1 3 = (true,true,false) ∧
    covers false false false true 2 1 = (true,false,false) := by decide

def dry (notice ended doneAt : Nat) := decide (doneAt ≤ min notice ended + 48)
def shell (asbestosDefect corrected standards mold entry tenantCare : Bool) :=
  ((!asbestosDefect || (corrected && standards)) && !mold && !entry,tenantCare)
--@ 3670 3684 3685 | 水损业主时限从通知和事件结束较早者起48小时，改取较晚者误放区间；石棉修复须合标准，霉征或虫口另阻，住户合理注意独立 | 时间均同轴小时，其他防护项目合规，所有接触面已干才算完成。石棉只问纠正状态，不消除既往责任
theorem floodClock (notice ended doneAt : Nat) :
    (dry notice ended doneAt = false ∧ doneAt ≤ max notice ended + 48 ↔
      min notice ended + 48 < doneAt ∧ doneAt ≤ max notice ended + 48) ∧
    dry 2 6 51 = false ∧ dry 6 2 50 = true ∧
    shell true true false false false true = (false,true) ∧
    shell true true true false false false = (true,false) ∧
    shell false false false true false true = (false,true) ∧
    shell false false false false true true = (false,true) := by
  simp [dry,shell]

def nuisance (units : Nat) (entryFailure payByBag bulkOwn : Bool) :=
  (decide (2 ≤ units) || entryFailure,units == 1,decide (2 ≤ units) && !payByBag && !bulkOwn,
    (units == 1) || payByBag || bulkOwn)
--@ 3689 3690 | 单户虫害因结构失修可有两责任人，多户普通最终垃圾归业主，但按袋收费转住户，住户自有大件另算 | 普通一户或多户，非收容或寄宿等，业主失维护为必要防虫部件失守；后两项分指普通收处费业主义务及住户相应承担或大件自理
theorem sanitationCosts :
    nuisance 1 true false false = (true,true,false,true) ∧
    nuisance 1 false false false = (false,true,false,true) ∧
    nuisance 2 false false false = (true,false,true,false) ∧
    nuisance 2 false true false = (true,false,false,true) ∧
    nuisance 2 false false true = (true,false,false,true) := by decide

def drainagePermit (comp title5 inc plumbing grey finalOrder recorded ownershipChange : Bool) :=
  ((comp && title5 || inc && plumbing) && grey, finalOrder && recorded && !ownershipChange)
--@ 3657 3702 3654 | 自住独栋另类住宅排水豁免方案须合规堆肥或焚化厕并配获批灰水，终批仍待登记，换主前证失效 | 仅取定义与.710适用交集，无租用、变更、撤证，前后两测试独立。Title 5与管道规范合规作输入，安装获批等另足，不推定应批
theorem alternativePermit :
    drainagePermit true true false false true true false false = (true,false) ∧
    drainagePermit true false false false true false true false = (false,false) ∧
    drainagePermit false false true true true true true false = (true,true) ∧
    drainagePermit false false true true false true true true = (false,false) := by decide

def obstructionFee (obtained shown blocked convicted : Bool) (fine : Nat) :=
  obtained && shown && blocked && convicted && decide (10 ≤ fine ∧ fine ≤ 500)
def substituteReport (specialReason certification rights : Bool) := specialReason && certification && rights
--@ 3693 3711 | 另制检查表需专检理由栏、宣誓签字及权利书，阻检十至五百罚款须已取且出示令状并定罪 | 其他表栏齐，假设有权检查且依400.100(C)出示，非持令不排除别项权源
theorem inspectDwelling :
    substituteReport true false true = false ∧ substituteReport true true false = false ∧
    substituteReport true true true = true ∧ substituteReport false true true = false ∧
    obstructionFee true false true true 10 = false ∧ obstructionFee true true true false 10 = false ∧
    obstructionFee true true true true 10 = true ∧ obstructionFee true true true true 500 = true ∧
    obstructionFee true true true true 501 = false := by decide

def dwellingHearing (petitioner resistedOwner isOwner clerk board finalOrder aggrieved : Bool) :=
  (petitioner || resistedOwner != isOwner,clerk || board,finalOrder && aggrieved)
--@ 3654 3706 3708 3709 | 已送纠正令依责任方向识别他方听证举证机会，记录存书记或卫生会，另以受损与终局决定筛法院途径 | resistedOwner表示须改者为业主，二方单户；.830只用首句，不取后附目录，均指本章令；其他诉讼要件另核
theorem participants :
    dwellingHearing false true false true false false true = (true,true,false) ∧
    dwellingHearing false false true false true true true = (true,true,true) ∧
    dwellingHearing false false false false false true false = (false,false,false) ∧
    dwellingHearing true true true false true false false = (true,true,false) := by decide

/- Determination of Need. Separate each screen from the final merits. -/
def addBeds (asOf prior extra : Nat) :=
  decide (20191001 ≤ asOf ∧ 12 < prior + extra)
--@ 1581 1603 | 非医院全年仅有两次可预见的净增，逐项均不过十二床而合并须送件，恰在生效后合计十三床起 | 单一联邦财年，全设施许可床总数，无更早累加或其他触发，非.715(A)，排各豁免。日期以前只表示本版(B)尚未触发
theorem splitBeds (date first second : Nat) (h₁ : first ≤ 12) (h₂ : second ≤ 12) :
    ((addBeds date 0 first = false ∧ addBeds date 0 second = false ∧
      addBeds date first second = true) ↔ 20191001 ≤ date ∧ 13 ≤ first + second) ∧
    addBeds 20191001 6 7 = true ∧ addBeds 20190930 6 7 = false := by
  simp [addBeds]
  omega

def mustApply (advance : Nat) (beds outpatient gross adverseFinding : Bool) :=
  beds || outpatient || gross || adverseFinding || decide (advance < 60)
--@ 1603 1604 | 本应先有决定的研究专用重大服务改变，通知恰六十天与迟一天是否改变结果取决于床位、门诊、营收与专属性认定 | 固定非联邦合格社区中心，变更专用于所列研究，营收不计入，其他通知对象及格式均足，adverseFinding为主管否认专属，非技术内容
theorem leadResearch (b o g c : Bool) :
    (mustApply 59 b o g c ≠ mustApply 60 b o g c ↔
      b = false ∧ o = false ∧ g = false ∧ c = false) := by decide +revert

def projectSite (interest zoning variance exempt attested written result : Bool) :=
  interest && (zoning || variance || exempt) && attested && written && result
def facilityLicense (needIssued whole sole : Bool) := (needIssued,whole && sole)
--@ 1602 1608 1605 1606 | 转址须书面附权益及用地证据、宣誓并先经判断；医院指定地初证须先有决定，转让裁定另以全证单受让为门槛 | 分三个筛选，其余附件均备，result为部门作出是否重大判断，非完成后续许可。非Shriners、无其他特殊豁免，不推定每次收购都须裁定
theorem relocation :
    projectSite true false true false true true true = true ∧
    projectSite true false false false true true true = false ∧
    projectSite false false false true true true true = false ∧
    projectSite true true false false false true true = false ∧
    projectSite true true false false true true false = false ∧
    facilityLicense false true true = (false,true) ∧ facilityLicense true true false = (true,false) ∧
    facilityLicense true false true = (true,false) := by decide

def raiseFunds (issued pledge warning withdrawal failedProsecution discretion disapproved : Bool) :=
  (issued || (pledge && warning),pledge && (withdrawal || (failedProsecution && discretion) || disapproved))
def reviseNeed (pending material allowed cannotFile insignificant inScope reasonable priorApproval : Bool) :=
  (pending && material && !allowed && cannotFile, !pending && (insignificant || (inScope && reasonable && priorApproval)))
--@ 1587 1589 1596 | 项目决定前只测有告知的公开认捐，书面撤回、裁量视撤或实体驳回时作废通知，单纯拖延不足 | 首项公募入口与另时点认捐善后分开，未裁撤情形无其他终结事由，拖延已达不合理
theorem pledgeAfter :
    raiseFunds false true true false true false false = (true,false) ∧
    raiseFunds false true true false true true false = (true,true) ∧
    raiseFunds false true true true false false false = (true,true) ∧
    raiseFunds false true true false false false true = (true,true) ∧
    raiseFunds false true false false false false false = (false,false) ∧
    raiseFunds false false true false false false false = (false,false) := by decide
--@ 1588 1600 | 待决重大修订不准且不能继续则自动驳回重报，核准后仅微变或范围内合理重大变更已先获准可沿用原决定 | 明示许可除外，重大性由主管认定，批准程序另足，不推定自动延期
theorem amendStage :
    reviseNeed true true false true false false false false = (true,false) ∧
    reviseNeed true true true true false false false false = (false,false) ∧
    reviseNeed true true false false false false false false = (false,false) ∧
    reviseNeed false false false false true false false false = (false,true) ∧
    reviseNeed false false false false false true true true = (false,true) ∧
    reviseNeed false false false false false false true true = (false,false) := by decide

def commentsNeed (elapsed slip : Nat) (party waivedForParty waivedForOthers : Bool) :=
  (decide (elapsed ≤ 30 + slip) && !(if party then waivedForParty else waivedForOthers),party)
def beforeMeeting (lead : Nat) (previous good prejudice adverse : Bool) :=
  (decide (20 ≤ lead),decide (7 ≤ lead) && !previous && good && prejudice && !adverse)
--@ 1582 1590 1591 1593 1595 | 无听证时双方三十日历日书评同限，末日闭门顺延，紧急可分别豁免，登记方另有报告前二十日评论和七日延期请求且仅准一次 | slip为末日闭门至首次开门日差，无另延，第二位标登记方身份；另测距会议日数，申请书副本齐、好因、显著损己且不损他，仅为准许必要条件
theorem applicationComments :
    commentsNeed 32 2 true false false = (true,true) ∧ commentsNeed 32 2 false false false = (true,false) ∧
    commentsNeed 31 0 false false false = (false,false) ∧ commentsNeed 30 0 true true false = (false,true) ∧
    commentsNeed 30 0 false true false = (true,false) ∧
    beforeMeeting 20 false true true false = (true,true) ∧ beforeMeeting 7 false true true false = (false,true) ∧
    beforeMeeting 6 false true true false = (false,false) ∧ beforeMeeting 7 true true true false = (false,false) ∧
    beforeMeeting 7 false true true true = (false,false) := by decide

def fastTrack (officer chair shown confirmed : Bool) (days : Nat) :=
  (officer && chair && shown,decide (days ≤ 30),confirmed)
def readyToAct (emergency copies directed hearing : Bool) (days : Nat) :=
  emergency || (decide (30 ≤ days) && copies && (!directed || hearing))
def delegated (dollars : Nat) (emergency : Bool) := emergency || decide (dollars < 3000000)
--@ 1594 1599 1607 | 紧急申请双签及损害说明，三十日内辨认，确认后在最低授权清单且不受普通等候；长期照护项目三百万整不属低额项 | 正常程序测试无其他例外。首项为表件必要门槛，说明含项目应急与无裁定可衡量损害，清单不强制专员亲自决定，另委托另计
theorem emergencyNeed :
    fastTrack true false true false 30 = (false,true,false) ∧
    fastTrack true true true true 31 = (true,false,true) ∧
    readyToAct false true true false 30 = false ∧ readyToAct false true false false 29 = false ∧
    readyToAct false true true true 30 = true ∧ readyToAct true false true false 1 = true ∧
    delegated 2999999 false = true ∧ delegated 3000000 false = false ∧ delegated 3000000 true = true := by decide

def projectMerits (need value equity rest : Bool) (noticeLag receiptLag : Nat) (ceo chair : Bool) :=
  (need && value && equity && rest,decide (noticeLag ≤ 14),decide (receiptLag ≤ 30) && ceo && chair)
def preliminary (inappropriate orderedFurtherReview : Bool) (lag : Nat) :=
  (inappropriate && orderedFurtherReview,decide (lag ≤ 14))
--@ 1583 1584 1596 1597 1598 | 一般实体路径需求价值平等保证缺一不可，书面通知十四日和获准方双签收悉三十日分开；选择初步再审亦须十四日通知且算.615(B)行动 | 证据清楚可信、rest为其余因素，收悉期自书面通知，首项未过时不测试实际签回义务。最后一对取已下令初步再审且终局不宜，非实质批准
theorem determinationClocks :
    projectMerits true true false true 14 30 true true = (false,true,true) ∧
    projectMerits true true true true 15 30 true true = (true,false,true) ∧
    projectMerits true true true true 14 31 true true = (true,true,false) ∧
    projectMerits true true true true 14 30 true false = (true,true,false) ∧
    preliminary true true 14 = (true,true) ∧ preliminary true true 15 = (true,false) := by decide

def influence (initiated status delegate undulyFound : Bool) :=
  (initiated && !status && !delegate,initiated && !status && !delegate && undulyFound)
def opinion (proper discretion electronic perpetual : Bool) :=
  (proper && discretion,!(proper && discretion) || (electronic && perpetual))
def guidelines (necessary issued changedAfter : Bool) :=
  (necessary,issued && changedAfter)
--@ 1609 1596 1586 1610 | 申请人主动游说专员可引发裁量驳回，单查进度除外；另请书面咨询未附意见，作出裁示须入持续公开电子材料 | pending，不含其他不当影响；delegate为规则允许的工作人员沟通。proper含标题、地址、兴趣、事实与条款，discretion指实际同意作出，次项查是否满足电子公开
theorem inquiries :
    influence true false false true = (true,true) ∧ influence true false false false = (true,false) ∧
    influence true true false true = (false,false) ∧ influence true false true true = (false,false) ∧
    opinion true true true true = (true,true) ∧ opinion true false false false = (false,true) ∧
    opinion true true false true = (true,false) ∧ opinion true true true false = (true,false) := by decide

def waiver (authority issued stated rationale terms : Bool) (days : Nat) :=
  (authority,issued && stated && rationale && terms && decide (days ≤ 60))
--@ 1611 1596 1612 | 主管可为目的发必要指引，但已提交后修改不得及该案；另行豁免须说明规则理由条件且六十日内通知 | changedAfter严格晚于Filing Date，guidelines次项为禁用。waiver两项分别问权限与已发件通知和文书是否合要求
theorem changeGuidelines :
    guidelines true true true = (true,true) ∧ guidelines true true false = (true,false) ∧
    waiver true true true true true 60 = (true,true) ∧ waiver true true true true true 61 = (true,false) ∧
    waiver true true true false true 60 = (true,false) := by decide

def reconsiderNeed (inquiry heard : Bool) (prior later : Nat) :=
  inquiry && heard && decide (21 ≤ prior ∧ later ≤ 14)
def civilNeed (department taxpayers superior : Bool) (days amount : Nat) :=
  (department || taxpayers) && superior && decide (amount ≤ days * 500)
--@ 1601 1598 1613 | 条件不履行可撤原决定，初查后审前二十一日预告并给发言机会，撤后十四日书告；另测法院日五百民事上限 | 固定正当依据且选择撤销，免顺延，内容当事人齐全。另假设同一违规连续天数，州内合格十纳税人或部门请求，高院指Superior Court，仅筛上限不判实罚
theorem lossOfApproval :
    reconsiderNeed true true 21 14 = true ∧ reconsiderNeed true true 20 14 = false ∧
    reconsiderNeed true false 21 14 = false ∧ reconsiderNeed true true 21 15 = false ∧
    civilNeed false true true 2 1000 = true ∧ civilNeed true false true 2 1001 = false ∧
    civilNeed false false true 2 500 = false := by decide

/- Registry duties: facility, practitioner, registry, researcher. -/
def tumorCase (listed inSituCervix ordinaryExcludedSkin benignListed : Bool) :=
  (listed && !inSituCervix && !ordinaryExcludedSkin) || benignListed
def registryDuty (within knownFacility : Bool) := (within,within && !knownFacility)
def registryFormat (facility manual extraRequested extraSent electronic paper : Bool) :=
  manual && (!extraRequested || extraSent) && (electronic || (!facility && paper))
--@ 3566 3567 3568 3569 3570 | 癌症登记排宫颈原位等但收列明良性中枢病例，个人确知设施将报才走免报；设施不得以纸替电子，按手册并补所要资料 | 州内医院与持牌诊断者同时涉案，known含已报或将报，字段按当前手册及另行要求给定，纸媒与电子均指获批。皮肤项仅取明列且非再列入部位
theorem cancerRecord :
    tumorCase true true false false = false ∧ tumorCase true false true false = false ∧
    tumorCase false false false true = true ∧ tumorCase true false false false = true ∧
    registryDuty true false = (true,true) ∧ registryDuty true true = (true,false) ∧
    registryFormat true true false false false true = false ∧ registryFormat false true false false false true = true ∧
    registryFormat true true true false true false = false ∧ registryFormat true false false false true false = false ∧
    registryFormat true true true true true false = true := by decide

def checkChart (staff necessary request prescription : Bool) := (staff && necessary,request && prescription)
def cancerParent (signed witness notarized certified photo mark : Bool) :=
  signed && (witness || notarized) && certified && photo && mark
--@ 3572 3573 | 登记核查限获授权所必需，药剂师按要求另交抗癌处方记录；父母取未成年子女资料须签字见证或公证、出生证认证件与合格身份证件 | 前两项分别问医疗机构与持牌药剂师，第三项为部门可披露门槛。witness指定人员，mark签名或记号，父母直接取件
theorem registryAccess :
    checkChart true false true true = (false,true) ∧ checkChart true true false true = (true,false) ∧
    cancerParent true true false true true true = true ∧ cancerParent true false true true true true = true ∧
    cancerParent true false false true true true = false ∧ cancerParent true true false false true true = false ∧
    cancerParent true true false true true false = false := by decide

def congenitalDuplicate (resident inWindow otherReported unrelated : Bool) :=
  resident && inWindow && !otherReported && !unrelated
def congenitalForm (days : Nat) (manualNoSSN includesSSN minimal paper electronic code : Bool) :=
  decide (days ≤ 30) && manualNoSSN && !includesSSN && minimal && (paper || electronic) && code
--@ 3576 3580 | 麻州居民境外出生仍报，非居民仅来会诊及已知他医已报或仅为别因就诊的重复报告有别 | 固定属应报诊断，inWindow仅取产前、分娩、未满三周岁或明确超龄，不裁定三岁文字边界，后两项限重复情形。代理报送不移责任
theorem avoidDuplicate :
    congenitalDuplicate true true false false = true ∧ congenitalDuplicate false true false false = false ∧
    congenitalDuplicate true true true false = false ∧ congenitalDuplicate true true false true = false ∧
    congenitalDuplicate true false false false = false := by decide
--@ 3577 3578 3579 3583 3580 3582 | 诊断后三十日内按认可编码纸电任选，手册须禁收社会保障号且实报不得含号，去重也须最小化 | 只检应报确诊个案，code为主管指示下医学认可体系，不限列举，具他项必要字段，双测手册和实际
theorem registryForm :
    congenitalForm 30 true false true true false true = true ∧
    congenitalForm 30 true false true false true true = true ∧
    congenitalForm 31 true false true false true true = false ∧
    congenitalForm 30 false false true true false true = false ∧
    congenitalForm 30 true true true true false true = false ∧
    congenitalForm 30 true false false true false true = false ∧
    congenitalForm 30 true false true true false false = false := by decide
def verifyCopy (missing trained advance needed recopy verified inaccurate resolved : Bool) :=
  (missing && trained && advance && needed,!recopy,if inaccurate then resolved else verified)
def formChange (existsBody consulted : Bool) := (!existsBody || consulted,false)
--@ 3581 3584 | 已报不全时合资格摘要员先告后阅必需部分，质检副本禁再复制，准确核完即毁、疑误待澄清 | 固定州内医师办公室且法定应报范围，无须患者同意，后两项另测登记处已获质检副本，第三输出为应迅速销毁
theorem copyLife :
    verifyCopy true true false true false true false false = (false,true,true) ∧
    verifyCopy true true true true true true true false = (true,false,false) ∧
    verifyCopy true true true false false true true true = (false,true,true) := by decide
--@ 3578 3585 | 如已设咨询委员会改表应会商，委员会无约束性决定权 | 其余修订准据具备，仅问会商门槛及委员会权能
theorem advisoryForm :
    formChange true false = (false,false) ∧ formChange true true = (true,false) ∧
    formChange false false = (true,false) := by decide

def birthFile (inState by24B by46 : Bool) := inState && by24B && !by46
def birthIntake (sheet purposeNotice caption : Bool) (elapsed : Nat) :=
  (sheet && purposeNotice,caption && decide (elapsed ≤ 10))
def birthPurpose (recordKeeping licensing research minimal : Bool) :=
  (recordKeeping || research) && !licensing && minimal
--@ 3587 3589 3590 3591 3592 3593 | 本州24B出生资料排46章1节，监护人工作表告知与十日内标密报送分开，单以决定个人执照资格不属通常行政用途 | 固定保密个体资料，仅取登记管理或研究，均另有正当公共卫生目的且非强制披露、扶养执行或独立公务特款；最小化不等于获准公开
theorem confidentialBirth :
    birthFile true true false = true ∧ birthFile true true true = false ∧ birthFile false true false = false ∧
    birthIntake true true true 11 = (true,false) ∧ birthIntake true false true 10 = (false,true) ∧
    birthIntake true true false 10 = (true,false) ∧
    birthPurpose true false false true = true ∧ birthPurpose false true false true = false ∧
    birthPurpose false false true true = true ∧ birthPurpose false false true false = false := by decide

def aggregateData (suppressed application agreement minimum released authority embargo : Bool) :=
  if suppressed then released || (authority && embargo) else application && agreement && minimum
--@ 3595 3596 3597 | 汇总资料小格抑制前走有限集协议，抑制后转去标识规则。政府公共卫生机构守提前禁发条件可在部门首发前满足后一路 | 固定外部政府申请者、正当统计用途、格式费用齐，无他法或法院限制。协议含再披露约束；不推定实际交付
theorem smallCells (a c m r h e : Bool) :
    (aggregateData false a c m r h e = false ∧ aggregateData true a c m r h e = true ↔
      (a = false ∨ c = false ∨ m = false) ∧ (r = true ∨ (h = true ∧ e = true))) := by
  decide +revert
def studyBirth (approved minimum studyNeeds irb exempt contacting contactReview breach : Bool) :=
  (approved,minimum && studyNeeds && (irb || exempt) && (!contacting || contactReview),breach)
--@ 3594 3598 3600 | 可识别资料研究须获准，评审考虑不可替代、最少字段及审查或豁免，接触另须协议审查，违反临时条件可拒后续使用 | 三输出分问获批门槛、部分推荐考量与未来裁量依据。非自动获准或拒绝，接触协议适格要求另足，非受禁资料
theorem studyAccess :
    studyBirth false true true true false false false false = (false,true,false) ∧
    studyBirth true true true false true true true true = (true,true,true) ∧
    studyBirth false true true false true true false false = (false,false,false) ∧
    studyBirth false false true true true false false true = (false,false,true) := by decide

/- 330.400 sentence two only. External comparator c.140 §145B(a), not a second
   coverage credit here. Natural-number offsets measured from acquisition.
   sixAt is a calendar anniversary offset, zero when already six months. -/
def initialWindow (days sixAt completed : Nat) := decide (completed ≤ max days sixAt)
def combinedWindow (sixAt completed : Nat) :=
  initialWindow 30 sixAt completed && initialWindow 90 sixAt completed
--@ 3616 | 对同一未免疫新得犬猫，将九十日规章加到三十日法条对迁入或取得专句结果完全冗余，反向误放精确区间为超过三十与六月两者且不晚于九十 | 分别只取105 CMR与GL c.140 §145B(a)第二句，同一取得日为零，无豁免且非科研机构，日历满六月用实际偏移。非诊疗建议，未判一般首句独立作用
theorem dualDeadline (sixAt completed : Nat) :
    combinedWindow sixAt completed = initialWindow 30 sixAt completed ∧
    (initialWindow 90 sixAt completed = true ∧ initialWindow 30 sixAt completed = false ↔
      30 < completed ∧ sixAt < completed ∧ completed ≤ 90) := by
  constructor
  · rw [Bool.eq_iff_iff]
    simp [combinedWindow,initialWindow]
    omega
  · simp [initialWindow]
    omega
--@ 3616 | 同一个体任意完成日两期限判定都一样，当且仅当到满六月至少还有九十天；余四十天时四十一日为单向反例 | 沿用第二句限定，未从时间集合推现实可用日，未将规章较宽写作许可，排所有特别例外
theorem deadlineSame (sixAt : Nat) :
    ((∀ day, initialWindow 90 sixAt day = initialWindow 30 sixAt day) ↔
      90 ≤ sixAt) ∧ initialWindow 90 40 41 = true ∧ initialWindow 30 40 41 = false := by
  refine ⟨?_,rfl,rfl⟩
  constructor
  · intro h
    have hm := h 90
    rw [Bool.eq_iff_iff] at hm
    simp [initialWindow] at hm
    omega
  · intro h day
    unfold initialWindow
    rw [Nat.max_eq_right h,Nat.max_eq_right (show 30 ≤ sixAt by omega)]

def visitProof (age : Nat) (visiting qualified proof able : Bool) :=
  (visiting && decide (6 ≤ age) && !qualified,!proof,(!qualified || !proof) && able)
def qualifiedRecord (vet supervised licensed direction : Bool) :=
  (vet || supervised) && licensed && direction
def animalTag (cat wears record : Bool) := wears || (cat && record)
--@ 3611 3612 3613 3614 3617 3618 | 本章资质、批准与依说明三重门，犬戴牌与猫备记录有别；到访六月门槛与机构验凭、无凭而状况许可的离院义务分开 | 只测330文本，不推出监督替代兽医本人或猫仅备记录即可过州法。visiting含展出；缺证明触发补正条款不推入院当然合法，排豁免
theorem animalRecords :
    qualifiedRecord false true true true = true ∧ qualifiedRecord false false true true = false ∧
    qualifiedRecord true false false true = false ∧ qualifiedRecord true false true false = false ∧
    animalTag true false true = true ∧ animalTag false false true = false ∧
    visitProof 6 true false false true = (true,true,true) ∧ visitProof 5 true false false false = (false,true,false) ∧
    visitProof 6 true true false true = (false,true,true) ∧ visitProof 6 true true true true = (false,false,false) := by decide

def municipalBenefit (insured selfInsured assistance ordinary specialBat : Bool) :=
  !(insured || selfInsured || assistance) && (ordinary || specialBat)
def exposurePaper (certified otherCommunity bothNotified requested sworn : Bool) :=
  (certified,!otherCommunity || bothNotified,!requested || sworn)
--@ 3619 3620 3621 | 无三类保障且通常法定情形或另合蝙蝠标准时地方有提供或支付义务，忽略独立路径会漏掉哪组 | 只判地方费用资格，ordinary为.100(A)全条件及其四选一，specialBat为现行双指南已判定，未给医学判断，不得因程序不当拖延
theorem uninsuredAccess (i s a o b : Bool) :
    (municipalBenefit i s a o b = true ∧ municipalBenefit i s a o false = false ↔
      i = false ∧ s = false ∧ a = false ∧ o = false ∧ b = true) := by decide +revert
--@ 3622 3623 3625 | 服务或付款前专业人员书证、异地实际给付后通知两方、另索具结三事各自独立 | 假设服务已给，异地相对居住地，双方为事发地卫生会和动物检查员，具结含合格代签且内容完备；仅文书义务
theorem paymentProof :
    exposurePaper true true false false false = (true,false,true) ∧
    exposurePaper true false false true false = (true,true,false) ∧
    exposurePaper false true true true true = (false,true,true) := by decide

/- 700 enforcement and notice clocks, then distinct 720/721/722 screens. -/
def tamperFile (hours workdays : Nat) (officialForm potential violation suppliedOriginal askedOriginal : Bool) :=
  (decide (hours ≤ 24) && officialForm,potential,violation && decide (30 < workdays),
    suppliedOriginal || !askedOriginal)
def grounds (falseFiling uncooperative misused : Bool) := falseFiling || uncooperative || misused
def actions (groundsFound violation concurrentNecessary : Bool) :=
  (groundsFound,violation,violation && concurrentNecessary)
--@ 4472 4471 4477 | 怀疑篡改自发现24小时核报，另核有调查依据、检查列违后自缺失表寄出三十营业日是否过期及原件请求 | 已受理投诉，potential为主管认为可能违法，非否定其他调查义务，violation为检查已列违且已发表尚未补正计划，记录已及时给副本
theorem drugComplaint :
    tamperFile 24 31 true true true false true = (true,true,true,false) ∧
    tamperFile 25 30 true true true false false = (false,true,false,true) ∧
    tamperFile 20 20 false true false true true = (false,true,false,true) := by decide

--@ 4478 4482 | 虚假重要材料、拒配调查或违规用监测资料中任一认定足使主持人作维持初决 | 假定已受处理进入裁决程序，无其他撤停拒续依据，只查第一输出，不推唯一终局处分
theorem administrativeCases (a b c : Bool) :
    (actions (grounds a b c) true true).1 = false ↔ a = false ∧ b = false ∧ c = false := by
  decide +revert
--@ 4477 4483 | 初查后确认违法应采取适当措施，此救济路径明示的程序并用还看是否确有需要 | 仅测.130明示许可及.100(C)义务，未主张无特别需要必禁
theorem concurrentAction :
    (actions true true true).2 = (true,true) ∧ (actions true true false).2 = (true,false) ∧
    (actions false false true).2 = (false,false) := by decide

def stateRegistration (emergency groundsChosen professional federal : Bool) :=
  (emergency,groundsChosen || federal,professional || federal)
def appealTime (lagSinceNotice lagSinceReceipt : Nat) (written : Bool) :=
  (written && decide (lagSinceNotice ≤ 14),written && decide (lagSinceReceipt ≤ 14))
--@ 4478 4479 4480 4481 | 危险可先即停，关联联邦证停撤既可成为处理依据又使登记失效；紧急通知与普通收件后十四天分列 | professional及federal仅指基础及关联证停撤，groundsChosen为其他已认定依据；两种听证起算按文字分别取数，失效通知另遵.006(H)
theorem suspension :
    stateRegistration true false false false = (true,false,false) ∧
    stateRegistration false false true false = (false,false,true) ∧
    stateRegistration false false false true = (false,true,true) ∧
    appealTime 15 14 true = (false,true) ∧ appealTime 14 14 true = (true,true) ∧
    appealTime 14 14 false = (false,false) := by decide

def waiverScreen (hard exceptional safe acceptable proof : Bool) :=
  (hard && safe && acceptable && proof, exceptional && safe && acceptable && proof)
--@ 4484 4511 4512 | 两章普通豁免同需过重负担，处方临时还可凭不可控技术等情形，相同安全补偿书证下仅后者过的充要条件 | 固定双重适格主体，书证直交主管，hard为两处都认定的负担，exceptional指.075任一门槛，暂不合规时段固定；裁量非当然
theorem distinctWaiver (h e s m w : Bool) :
    ((waiverScreen h e s m w).1 = false ∧ (waiverScreen h e s m w).2 = true ↔
    h = false ∧ e = true ∧ s = true ∧ m = true ∧ w = true) := by decide +revert

def listGate (federal posted stateReview adopted essential established patent onlyOne : Bool) :=
  ((federal && posted) || (stateReview && adopted)) && (!essential || established) && !patent && !onlyOne
def interchangeDuty (onList flagged available : Bool) (original alternative : Nat) :=
  onList && flagged && available && decide (alternative < original)
--@ 4488 4490 4491 4492 4493 | 联邦等效公布或州审列路径均另排专利侵害、独厂单价、必要而未证等效；标互换且有可得廉价品才触发本款 | 行政资格筛选，federal含同名等必要认定，stateReview含委员会资料评估，adopted含.080程序，单一候选无其他规则干预，不作具体药品认定
theorem onList :
    listGate true true false false true false false false = false ∧
    listGate true true false false true true false false = true ∧
    listGate false false true false false false false false = false ∧
    listGate false false true true false false false false = true ∧
    listGate false false true true false false true false = false ∧
    listGate true true false false false false false true = false ∧
    interchangeDuty true true true 80 80 = false ∧ interchangeDuty true true true 80 79 = true ∧
    interchangeDuty true false true 80 79 = false := by decide
def petitionNotice (written forwarded reviewed priorDecember : Bool) (lead : Nat) :=
  (written && forwarded && reviewed,priorDecember || (written && decide (30 ≤ lead)))
def adoption (staff commission commissioner council : Bool) := staff && commission && commissioner && council
--@ 4495 4496 4497 4498 4499 | 书请及附件转会初审，公告前30日届期内申请人和上年十二月书索者收邮告；评议后职员、委员会、主管及理事会各有环节 | 首项为是否完成初审链，另测独立邮告门槛，固定书请合格式且起期已到，末项只测流程完成不预判采纳哪版
theorem listProcedure :
    petitionNotice true true true false 30 = (true,true) ∧
    petitionNotice true true true false 29 = (true,false) ∧
    petitionNotice false false false true 0 = (false,true) ∧
    petitionNotice true false false true 20 = (false,true) ∧
    adoption true true true false = false ∧ adoption true false true true = false ∧
    adoption true true true true = true := by decide
def failedTransmission (scope defect converted complete logged known checked extra : Bool) :=
  scope && defect && converted && complete && logged && (known || checked) && !extra
def forms (hospital clear secure : Bool) := hospital && clear && secure
--@ 4503 4504 4505 4506 4507 | 执业人签发或药师记写均受格式安全约束，意外传输失败例外须核实，医院多品同表另须指示清楚 | 第一项仅测.040(C)例外，限定VI、指导所指不可预料故障及转换、法定信息、即时记录、身份善意核实、非Additional。第二项只取多品同表，其余合规
theorem formatCheck :
    failedTransmission true true true true true false true false = true ∧
    failedTransmission true true true true true false false false = false ∧
    failedTransmission true true true true true true false true = false ∧
    failedTransmission false true true true true true true false = false ∧
    forms false true true = false ∧ forms true false true = false ∧
    forms true true false = false ∧ forms true true true = true := by decide

def clinicScope (registered receiving volunteer policy listed authorized : Bool) :=
  ((registered && receiving) || (volunteer && policy)) && (listed || authorized)
def dischargeRecord (released noLongerRegistered refill retail : Bool) (days smallest ordered : Nat) :=
  released && noLongerRegistered && !refill && decide (days ≤ ordered) &&
    (!retail || decide (days ≤ max 14 smallest))
--@ 4515 4516 4517 | 门诊注册且受治或志愿雇员循政策，非即用受控发放另需许可记载或法定授权；出院首方零售缺货、仅大包装例外不同 | 两类药房分案，医师及表式等另合。出院须离住院床且不再登记，固定首次，无零售指零售渠道不可得。天数仅测行政上界非用药指引
theorem pharmacyScope :
    clinicScope true false false false true false = false ∧ clinicScope true true false false false false = false ∧
    clinicScope false false true true false true = true ∧ clinicScope false false true false true true = false ∧
    dischargeRecord true true false true 15 14 20 = false ∧ dischargeRecord true true false true 15 15 20 = true ∧
    dischargeRecord true true false true 16 15 20 = false ∧ dischargeRecord true true false false 16 15 20 = true ∧
    dischargeRecord true false false false 16 15 20 = false ∧ dischargeRecord true true true true 14 14 20 = false := by decide

/- 920.005(G) and .006(A)(2): historical printed example, not a current rate. -/
def patientDirect (listedHospital uncovered thirdPartyApplied apparent withheld : Bool) :=
  (listedHospital && uncovered, apparent && !thirdPartyApplied,withheld)
def localAppeal (written appearance upheld : Bool) :=
  (written && appearance,!upheld)
--@ 4622 4624 4628 | 列院直接付款只看实际未保部分，显然可申请而未办可拒、故意隐瞒可全价；院内听证另须请求，维持则无进一步院内申诉 | 列院例取Shattuck和实际未覆盖项目，独立评估申请人不利事由；withheld含明知且故意隐瞒合法所问，次对仅查听证申请及未触发维持终结非保证再审
theorem hospitalAssessment :
    patientDirect true true false true false = (true,true,false) ∧
    patientDirect true false true true false = (false,false,false) ∧
    patientDirect true true true true true = (true,false,true) ∧
    localAppeal true false true = (false,false) ∧ localAppeal true true true = (true,false) := by decide

def fourAdjusted (income liquid exceptional : Nat) := income + liquid - exceptional
def fourMaximum (annualIncome lowAnnual : Nat) :=
  annualIncome / 12 - lowAnnual * 92 * 8 / 10000
def fourSchedule (m n : Nat) := m ≤ 205 ∧ n ≤ 205
def fourBoth (prior m n : Nat) := fourSchedule m n ∧ prior + m + n ≤ 1013
--@ 4623 4625 4626 | 四口算例以年度13500和基数12500得月上限205，按明载年上限1013，任意两月只测月限全不失真恰在此前累计至多603 | 1978基数举例，假定现金500、税前13500、牙费500且无其他调整，仅取整除，1013照例不外推舍入；无免费优先，测上限集合而非账单
theorem budgetCap (prior : Nat) :
    fourMaximum (fourAdjusted 13500 500 500) 12500 = 205 ∧
    ((∀ m n, fourSchedule m n ↔ fourBoth prior m n) ↔ prior ≤ 603) := by
  refine ⟨rfl,?_⟩
  constructor
  · intro h
    have h₁ := ((h 205 205).mp (by unfold fourSchedule; omega)).2
    omega
  · intro h m n
    unfold fourBoth fourSchedule
    omega
--@ 4625 4626 | 同一年度已有713时两月逐月可能上限不变但两月各205不再同时可行，遗漏恰为两月合计超过300的逐月可行点 | 两月均有收费，正整数美元，证明投影用另一月1满足每日或每次最低的一次费用，前额例如205加205加205加98。仅测两项上限，不推定具体账单或真实制度变更
theorem budgetPair (m n : Nat) :
    ((∃ b, 1 ≤ b ∧ fourSchedule m b) ↔ ∃ b, 1 ≤ b ∧ fourBoth 713 m b) ∧
    ((∃ a, 1 ≤ a ∧ fourSchedule a n) ↔ ∃ a, 1 ≤ a ∧ fourBoth 713 a n) ∧
    (fourSchedule m n ∧ ¬ fourBoth 713 m n ↔ fourSchedule m n ∧ 300 < m+n) ∧
    fourSchedule 205 205 ∧ ¬fourBoth 713 205 205 := by
  unfold fourBoth fourSchedule
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_,?_,?_⟩
  · rintro ⟨b,h,h₁,h₂⟩
    exact ⟨1,by omega⟩
  · rintro ⟨b,h,h₁,h₂⟩
    exact ⟨b,h,h₁⟩
  · rintro ⟨a,h,h₁,h₂⟩
    exact ⟨1,by omega⟩
  · rintro ⟨a,h,h₁,h₂⟩
    exact ⟨a,h,h₁⟩
  all_goals omega

def charityCharge (listedFacility category reached : Bool) :=
  (listedFacility && category && !reached,!listedFacility)
--@ 4626 4629 | 规章当时列明两院中合类别病人年度义务未满享免费，满后才可按章计，不适用一般一美元最低 | 仅历史Lakeville、Massachusetts Hospital School与普通对照院，不认定当前营业或义务，另规冲突取优先
theorem hospitalMinimum :
    charityCharge true true false = (true,false) ∧ charityCharge true true true = (false,false) ∧
    charityCharge true false false = (false,false) ∧ charityCharge false true false = (false,true) := by decide

def outreach (modest present speaks guest entertainment onSite quarterly setting offLabel : Bool) :=
  modest && present && speaks && !guest && !entertainment &&
    (onSite || (quarterly && setting && !offLabel))
def paidCME (direct attendees organizer speaker reasonable market accredited : Bool) :=
  (!direct && attendees && organizer,speaker && reasonable && market && accredited)
def charityGift (exchange violates : Bool) := !exchange && !violates
--@ 4643 4645 4646 4647 | 本地标准适度餐会，院外非继续教育另看季度报告与场所及禁推广，继续教育直接付餐费与主办方自决全员供餐不同，讲者补偿和慈善另核 | 适用厂商，非受薪医师，无其他特别许可；present和speaks指营销代理在场介绍，院内另足教育目的。讲者按合理市价及认证准则，慈善不得换处方
theorem speakerMeals :
    outreach true true true false false false true true false = true ∧
    outreach true true true false false false false true false = false ∧
    outreach true true true false false true false true false = true ∧
    outreach true true true false false false true true true = false ∧
    outreach true true true true false true false true false = false ∧
    paidCME true true true true true true true = (false,true) ∧
    paidCME false true true true true false true = (true,false) ∧
    charityGift true false = false ∧ charityGift false true = false ∧ charityGift false false = true := by decide

def annualDisclosure (cents : Nat) (federal transmitted : Bool) :=
  decide (5000 ≤ cents) && !(federal && transmitted)
def filingFee (date : Nat) := if 20090701 ≤ date ∧ date ≤ 20120701 then 2000 else 0
--@ 4648 | 独立两次合法交易逐笔五十美元门槛，错用合计多报恰是两笔各不足合计足且不满足联邦双重豁免；历史2000元费截至2012年七月一日 | 合格受益者及销售用途，排分拆规避；分为美分，联邦披露及转达状态两件相同，日期只取历年七一，本款费非其他注册费
theorem disclosureDifference (a b : Nat) (f t : Bool) :
    (annualDisclosure (a+b) f t = true ∧ annualDisclosure a f t = false ∧ annualDisclosure b f t = false ↔
      5000 ≤ a+b ∧ a < 5000 ∧ b < 5000 ∧ ¬(f = true ∧ t = true)) ∧
    filingFee 20120701 = 2000 ∧ filingFee 20130701 = 0 := by
  refine ⟨?_,rfl,rfl⟩
  cases f <;> cases t <;> simp [annualDisclosure] <;> omega
def marketingPenalty (intent agency venueDA agDPH contest : Bool) (events assessed : Nat) :=
  intent && agency && (agDPH || venueDA) && contest && decide (assessed ≤ events * 5000)
--@ 4643 4649 4650 | 本规章故意明知违反按交易事件各最高五千，主体须有管辖地区检察官或总检察长或卫生厅，罚前十日给通知与非正式争执机会 | intent兼明知，agency为机关亲自签发，contest含十日前规定邮递和机会，独立事件，无他项程序争点，未决定实罚数
theorem eventFines :
    marketingPenalty true true true false true 2 10000 = true ∧
    marketingPenalty true true false true true 2 10001 = false ∧
    marketingPenalty false true true false true 2 500 = false ∧
    marketingPenalty true true false false true 2 500 = false ∧
    marketingPenalty true true false true false 2 500 = false := by decide

/- Hospital review and patient protections. -/
def acquisition (acute merged : Bool) (intentDays : Nat) (sufficient evasion : Bool) :=
  (acute,merged,decide (90 ≤ intentDays) && sufficient && !evasion)
def suitabilityRecord (outside corrections funding cfo : Bool) :=
  outside && corrections && funding && cfo
--@ 2245 2253 | 收购须事前九十日意向，急症院另排公听、并购公开诸案；规避目的直接阻认，适格复核须考虑外州合规、纠正表现、财力与财务主管记录 | 固定急症院执照复核，记录输入为已考量而非均无负面，第三输出仅意向期限等必要门槛，未把及时申请等同永久许可
theorem changeOwner :
    acquisition true true 89 true false = (true,true,false) ∧
    acquisition true true 90 true false = (true,true,true) ∧
    acquisition true true 90 true true = (true,true,false) ∧
    suitabilityRecord true true true false = false ∧ suitabilityRecord true true true true = true := by decide

def affiliate (licensed agreement fullCoverage : Bool) :=
  (licensed && agreement,agreement && fullCoverage)
def onlineDirector (credential residency experienced protocol radio director board : Bool) :=
  credential && (residency || experienced) && protocol && radio && (!director || board)
def emsRights (restriction suspension revocation : Bool) (hours : Nat) :=
  (!restriction && !suspension && !revocation) || decide (hours ≤ 48)
--@ 2289 2290 2291 2292 | 附属院持证加协议，全天在线，急诊资历有两路径但主任另须专科认证，限制而非仅撤停亦触发48小时报告 | 协议指合170.300且服务持证，fullCoverage为每周七日全天，credential为现有本州院急诊资质，协议单一EMT，通知内容齐，不涉诊疗
theorem emsControl :
    affiliate true false true = (false,false) ∧ affiliate true true false = (true,false) ∧
    onlineDirector true false true true true false false = true ∧
    onlineDirector true true false true true true false = false ∧
    onlineDirector true true false true true true true = true ∧
    emsRights true false false 49 = false ∧ emsRights false false true 48 = true := by decide

def deterioration (staff patient family fullTime documented feedback : Bool) :=
  staff && patient && family && fullTime && documented && feedback
def dischargeRole (guardian authorized fallbackKnown responsible objects : Bool) :=
  ((!guardian && !authorized && fallbackKnown && responsible), !objects)
def dischargeHelp (notEnglish translated disagreement met ordered leaving : Bool) :=
  ((!notEnglish || translated) && (!disagreement || met),ordered || leaving)
--@ 2293 2318 2321 | 急症院家属可直接求援且应记录及评满意度；出院熟人后备代表有顺位，患者可拒协助，翻译、异议会谈和离院令另算 | 固定一般住院非急诊转院，参与意愿和代表资格两事分开，met为协调人与医师共同会谈，leaving限违医嘱自行离开，不免其他义务
theorem patientVoice :
    deterioration true true false true true true = false ∧ deterioration true true true true true false = false ∧
    deterioration true true true true true true = true ∧
    dischargeRole false true true true false = (false,true) ∧ dischargeRole false false true true true = (true,false) ∧
    dischargeHelp true false true true true false = (false,true) ∧ dischargeHelp true true true false false true = (false,true) ∧
    dischargeHelp true true true true false false = (true,false) := by decide

def exemptionFiles (declines signed informed proof : Bool) :=
  if declines then signed && informed else proof
--@ 2312 2313 | 流感与新冠分别看个人拒绝、风险告知签名和非豁免凭证，拒一种不自动免另一种 | 在院志愿者亦属人员，无供应例外，仅按.325(F)和.326(E)及证明规则，拒绝不排其他缓解措施，未推定当前另行政策
theorem twoRecords :
    (exemptionFiles true true true false,exemptionFiles false true true false) = (true,false) ∧
    (exemptionFiles true false true false,exemptionFiles false false true true) = (false,true) ∧
    exemptionFiles true true false true = false := by decide

def reportClocks (delay report : Nat) :=
  (decide (report ≤ 7),decide (report ≤ delay + 7))
--@ 2315 2316 | 院内其他严重伤害且为列明SRE，发生后第七日与发现后第七日两钟，仅后者过的全部窗口 | 非即时上报类，无主管另指，.331报告已作，.332另须书报并告患者及确认；两报告固定同日，以发生日为零，delay为发现日
theorem discoveredEvent (delay report : Nat) (h : delay ≤ report) :
    (reportClocks delay report = (false,true) ↔ 7 < report ∧ report - delay ≤ 7) ∧
    reportClocks 2 8 = (false,true) ∧ reportClocks 2 7 = (true,true) := by
  simp [reportClocks]
  omega
def capacityReport (acute daily staffed occupied composition : Bool) (weekly yearly : Nat) :=
  staffed && occupied && composition && if acute then daily && decide (1 ≤ weekly) else decide (1 ≤ yearly)
--@ 2317 | 急症医院每周至少报一次且含逐日数据，非急症至少年度，均含按类床数和患者资料 | 无加频命令或更严指南，固定其余格式和指定内容，计各相应期间次数
theorem censusFrequency :
    capacityReport true false true true true 1 52 = false ∧ capacityReport true true true true true 1 52 = true ∧
    capacityReport false false true true true 0 1 = true ∧ capacityReport false false true false true 0 1 = false := by decide

def maternityBasics (direct referral languages plain record24 available : Bool) :=
  ((direct || referral) && languages && plain,record24 && available)
def referralSite (levelThree written regular monitor : Bool) :=
  (levelThree || written) && (!regular || monitor)
def laborSpace (changed : Bool) (feet : Nat) := !changed || decide (120 ≤ feet)
--@ 2352 2353 2354 2361 | 产科可自供或外转但须多语言及浅白材料，24周记录须到分娩可取，非三级有主要三级书约，常转另查质控，新建或改建待产室每床120平方英尺 | direct及referral均含文化语言适当，常规产前路径，记录含摘要，书约内容及跨州资格另合，单床。旧室结果仅指本项不触发
theorem maternityRights :
    maternityBasics false true true true true false = (true,false) ∧
    maternityBasics true false true false true true = (false,true) ∧
    referralSite false false false false = false ∧ referralSite false true true false = false ∧
    referralSite true false false false = true ∧ laborSpace true 119 = false ∧
    laborSpace true 120 = true ∧ laborSpace false 119 = true := by decide

def levelOne (ia ib certified onCall : Bool) := (ia || ib) && certified && onCall
def applyIIA (peak : Nat) (projection quality : Bool) :=
  decide (1500 ≤ peak) || projection || quality
def applyIIB (peak first second : Nat) (quality : Bool) :=
  decide (2000 ≤ peak ∨ (2500 ≤ first ∧ 2500 ≤ second)) || quality
def applyIII (peak annualBirths small : Nat) (projection : Bool) :=
  decide (2000 ≤ peak ∨ (0 < annualBirths ∧ annualBirths ≤ 10 * small)) || projection
--@ 2349 2363 2364 2365 | 一级含IA和IB，主管或代表全天待命，IIA申请以三年任一年1500或证明将达或质量，IIB及III有各自替代，III低体重比例恰十分一也可入筛 | 仅各条首段的申请或指定局部条件，非综合批准，不冲抵下级另项要求；peak为适用过去三年峰值，small严格低于2500克，比例已证明，年出生均正
theorem maternityLevels :
    levelOne false true true true = true ∧ levelOne true false true false = false ∧
    applyIIA 1499 true false = true ∧ applyIIA 1499 false false = false ∧ applyIIA 1500 false false = true ∧
    applyIIB 1999 1200 1500 false = false ∧ applyIIB 1999 1200 1500 true = true ∧
    applyIII 1999 1500 150 false = true ∧ applyIII 1999 1500 149 false = false ∧
    applyIII 2000 1500 149 false = true := by decide
--@ 2364 | IIB申请中前IIA指定后两年各2500路径若任一年仍在近三年则完全冗余；不重合时删去该路的精确差别 | 比较.640(B)入口本身，已定位两完整指定后年度，未限制申请日期，也不假定这两年总在最近三年内，其他条件固定
theorem nurseryOverlap (peak first second : Nat) (quality : Bool) :
    ((first ≤ peak ∨ second ≤ peak) →
      applyIIB peak first second quality = applyIIB peak 0 0 quality) ∧
    (applyIIB peak first second quality = true ∧ applyIIB peak 0 0 quality = false ↔
      peak < 2000 ∧ 2500 ≤ first ∧ 2500 ≤ second ∧ quality = false) ∧
    applyIIB 1999 2500 2500 false = true := by
  constructor
  · intro h
    rw [Bool.eq_iff_iff]
    cases quality <;> simp [applyIIB] <;> omega
  · cases quality <;> simp [applyIIB] <;> omega

def techRetain (serviceDate : Nat) (working approvedProgram shortage diligent granted : Bool) :=
  (working && decide (serviceDate ≤ 20130701)) || approvedProgram || (shortage && diligent && granted)
def assistCirculator (qualified present assigned careerFit supervised : Bool) :=
  qualified && present && assigned && careerFit && supervised
--@ 2416 2417 | 外科技术员就业祖父线含2013年七月一日，特定培训或招不足后获豁免另走；协助巡回须适格护士全程在场、指派、能力及监督 | 排除另证执业内与其他例外，approvedProgram为主管认定军队等培训，qualified为定义中的执照培训及随时可介入注册护士，非临床指引
theorem surgicalTeam :
    techRetain 20130701 true false false false false = true ∧
    techRetain 20130702 true false false false false = false ∧
    techRetain 20130702 true false true true false = false ∧
    techRetain 20130702 true false true true true = true ∧
    assistCirculator true true true true true = true ∧ assistCirculator true false true true true = false ∧
    assistCirculator false true true true true = false := by decide

/- License intake and enforcement, restricted to administrative issues. -/
def labReg (controlled screening : Bool) :=
  (controlled,screening,!controlled && !screening)
def stationRep (inState licensed approved accredited federal : Bool) :=
  if inState then licensed || approved else accredited || federal
--@ 3345 3348 3353 | 最低规范亦及院属，51条控制下申批证、筛查项目函、其余申照，代设站另依被代理者州内外资质 | 三类取互斥实例，州内licensed指111D §5，approved指51条医院或诊所部分，州外另取认可或联邦许可。仅主体授权，不涉作业
theorem laboratoryStanding :
    labReg true false = (true,false,false) ∧ labReg false true = (false,true,false) ∧
    labReg false false = (false,false,true) ∧ stationRep true false true false false = true ∧
    stationRep true false false true false = false ∧ stationRep false false false true false = true := by decide

def labWaiver (hard spirit record noResultImpact noBankImpact : Bool) :=
  (hard && spirit && record && noResultImpact,hard && spirit && record && noBankImpact)
def projectException (waived priorWritten experimental current : Bool) :=
  (waived,priorWritten && experimental && current)
--@ 3346 2446 3349 | 实验室与血库豁免共同需过重负担、实质合宗旨及书证，另看各自质量对象；专项服务试行须事前书准且按期续 | 两独立申请假设前三项真值相同。专项不因获其他豁免而免批准，current为有效期内，未推定必准
theorem waiverScope :
    labWaiver true true true false true = (false,true) ∧ labWaiver true true true true false = (true,false) ∧
    labWaiver true true false true true = (false,false) ∧ projectException true false true true = (true,false) ∧
    projectException false true true true = (false,true) ∧ projectException true true true false = (true,false) := by decide

def labReconsider (reasonable emergency : Bool) (correctionDays requestDays silentDays : Nat) :=
  (reasonable && (emergency || decide (30 ≤ correctionDays)),decide (requestDays ≤ 10),
    decide (requestDays ≤ 10 ∧ 10 ≤ silentDays))
--@ 3350 | 纠正令期限合理且通常收件起至少三十日，十日内书请复议，十日届满未行动视拒 | 主管宣告紧急只去三十下限，书请内容及签字齐，申请与收件同日，无顺延，silentDays为已届满整日
theorem labReview :
    labReconsider true false 29 10 10 = (false,true,true) ∧
    labReconsider true true 29 10 9 = (true,true,false) ∧
    labReconsider false true 29 11 10 = (false,false,false) ∧
    labReconsider true false 30 10 10 = (true,true,true) := by decide

def labChanges (roleLag locationAdvance weeks : Nat) (permission : Bool) :=
  (decide (roleLag ≤ 30),decide (15 ≤ locationAdvance),permission && decide (weeks ≤ 6))
def directorTerms (months concurrent absence : Nat) (certified : Bool) :=
  ((decide (months ≤ 3) || certified) && decide (concurrent ≤ 3),decide (6 < absence))
--@ 3351 3352 3357 3359 | 获许可或批准机构主管变更三十日内书报、迁址提前十五日，离职后可获准过渡至多六周；在任超三月须期内认证，同时任职至多三处，连续缺席超六周须替代 | 非将离职和缺席等同，分两案例，整月整周，离职预告另足，.041(C)残缺句未用
theorem labManagement :
    labChanges 30 15 6 true = (true,true,true) ∧ labChanges 31 14 6 false = (false,false,false) ∧
    labChanges 30 15 7 true = (true,true,false) ∧ directorTerms 3 3 6 false = (true,false) ∧
    directorTerms 4 3 7 false = (false,true) ∧ directorTerms 4 4 7 true = (false,true) ∧
    directorTerms 4 3 7 true = (true,true) := by decide

def promotions (professional ethical substantiated truthful notice other outsourced identified : Bool) :=
  ((if professional then ethical && substantiated else notice && other) && truthful,!outsourced || identified)
--@ 3354 | 专业广告与公众广告书面请求告知项不同，转外服务在手册上须标明另地 | 职业媒体无公众招揽，公众项other含他法；第二项独立测已列服务的手册
theorem advertisement :
    promotions true true true true false true true false = (true,false) ∧
    promotions false true true true false true true true = (false,true) ∧
    promotions false true true true true true true true = (true,true) := by decide

def supervisors (licensed general tech joint dualQualified reporting available : Bool) :=
  licensed && general && tech && (!joint || dualQualified) && reporting && available
def personnelFile (employee records matchesRole writtenPlan progress : Bool) :=
  (employee && records && matchesRole,writtenPlan && progress)
--@ 3360 3361 3362 3364 3366 | 双类监督职位允许兼任须另合该专资格，执照范围、一般监督报告及专科主管充分在岗可咨询另核 | 仅人事职权配置，非应急、非特殊科室，排作业和技术认定
theorem supervisorRoles :
    supervisors true true true true false true true = false ∧
    supervisors true true true false false true true = true ∧
    supervisors true true true true true true true = true ∧
    supervisors true true true true true false true = false ∧
    supervisors true true true true true true false = false ∧
    supervisors false true true true true true true = false := by decide
--@ 3374 3384 | 有学员须提交书面计划并能提供进展记录，在职人员另有档案和资历相符要求 | 仅行政文档，固定有雇员和学员。employee表示现有个人资历档案，records含健康监督证据，不涉及培训内容
theorem traineeRecords :
    personnelFile true true true false true = (true,false) ∧ personnelFile true false true true true = (false,true) ∧
    personnelFile true true false true false = (false,false) := by decide

def bankStatus (inHospital hospitalLicensed approval physician trained : Bool) :=
  (if inHospital then hospitalLicensed else approval,physician && trained)
def bankNotice (day changeLag : Nat) (form meets requested : Bool) :=
  (decide (day ≤ 10) && form,decide (changeLag ≤ 30),!meets && requested)
def fatalNotice (donor transfusion : Bool) := (donor || transfusion,transfusion)
def bankLicense (hospital stateApproval mobile violation : Bool) :=
  (hospital && violation,stateApproval && violation,mobile && violation)
--@ 2433 2434 2435 2439 | 院内外血库均受管，外部须获批且主任须医师及适格经验；不符时分医院照、非医院批准和51A院外项目后果 | 分案固定州内，stateApproval为184B非院主体，mobile指51A，后两路含批准可停撤与院外服务权可收回，.140仅用A至C
theorem bankOversight :
    bankStatus false true false true true = (false,true) ∧ bankStatus true true false false true = (true,false) ∧
    bankStatus false false true true true = (true,true) ∧
    bankLicense true false false true = (true,false,false) ∧
    bankLicense false true false true = (false,true,false) ∧
    bankLicense false false true true = (false,false,true) := by decide
--@ 2437 2438 2441 2444 | 上月活动当月十日前含当日按指定表报，主任变更三十日；未达标准按要求交资料，致死供者和输血反应上报对象有别 | 只测本章文书与通知对象，末对依次州厅和条文明列联邦机关，不判其他联邦义务
theorem bloodBankRecords :
    bankNotice 10 30 true false true = (true,true,true) ∧ bankNotice 11 31 true true true = (false,false,false) ∧
    bankNotice 10 30 false true false = (false,true,false) ∧ fatalNotice true false = (true,false) ∧
    fatalNotice false true = (true,true) := by decide

/- Reporting, access and onward disclosure are distinct legal actions. -/
def localReport (hours : Nat) (immediate electronic full directed phone : Bool) :=
  immediate && electronic && full && decide (hours ≤ 24) && (!directed || phone)
def onward (needed designated written exceptional protectedGovernment : Bool) :=
  (needed && designated,(written || exceptional) && !protectedGovernment)
--@ 3537 3539 3540 3549 | 地方接获同时落入列举与异常群发须即刻电子报告且不晚于24小时，指示时加电话；指定访问须具体需要，部门向所列政府披露HIV身份另禁 | 同一事件给足两条全部字段，immediate另判不把24小时当宽限。后两项另测非本局人员的指定访问和部门对外披露保密关，非其他授权判断
theorem accessLimits :
    localReport 2 false true true false false = false ∧
    localReport 0 true true true true false = false ∧ localReport 0 true true true true true = true ∧
    onward false true true false false = (false,true) ∧ onward true true false true true = (true,false) ∧
    onward true false false false false = (false,false) := by decide
def initialDuty (foodManager foodReason supervisor unusual cluster : Bool) :=
  (foodManager && foodReason) || (supervisor && (unusual || cluster))
def directReport (direct immediate : Bool) (lag : Nat) := immediate && (!direct || decide (lag ≤ 24))
--@ 3542 3543 3544 | 食品经理知或有理由相信雇员涉食品传播、校方主管知异常个案或群发分别足以触发，直接报州则州另须24小时内告地方 | 限对应场所主管，非另有医务身份。unusual及cluster均含已知疑似，电话等路径合规，lag为州接报后时差，不取代原即报
theorem reportingRoutes :
    initialDuty true true false false false = true ∧ initialDuty false false true true false = true ∧
    initialDuty false false true false true = true ∧ initialDuty false true false true true = false ∧
    directReport true true 24 = true ∧ directReport true true 25 = false ∧
    directReport false true 25 = true ∧ directReport false false 0 = false := by decide
def temporaryOrder (months extra : Nat) (review found : Bool) :=
  decide (months ≤ 12) && (extra == 0 || (review && found && decide (extra ≤ 12)))
--@ 3548 | 新认公共卫生事项临时报告令首期与复核必要后延长各至多十二月，合计不超二十四并不充分 | 仅取一次延长，首期正数，主管必要性已认定，延长期另须判断修规延续
theorem twoPeriods (a b : Nat) (r n : Bool) (h : temporaryOrder a b r n = true) :
    a + b ≤ 24 ∧ temporaryOrder 11 13 true true = false ∧ temporaryOrder 12 12 true true = true ∧
    temporaryOrder 12 1 false true = false := by
  refine ⟨?_,rfl,rfl,rfl⟩
  simp [temporaryOrder] at h
  omega
def collectionScope (evaluated diagnosed namedDisease namedInjury requested necessary : Bool) :=
  requested && necessary && (((evaluated || diagnosed) && namedDisease) || namedInjury)
def schoolNurse (required firstEffort priorNotice timelyProvided : Bool) :=
  required && firstEffort && priorNotice && !timelyProvided
--@ 3559 3560 3561 3562 | 职责所需依请求调取记录，环境名单含仅评估者、伤害名单独立；校护向医方取入学所需记录须先善意索家长并告知 | 前项仅部门在.192和.193明列范围依.190和.191(A)查阅，非推无其他依据；后项单测家长未及时交且无同意，按76章15条要求
theorem recordAuthority :
    collectionScope true false true false true true = true ∧
    collectionScope false false false true true true = true ∧
    collectionScope false false true false true true = false ∧
    collectionScope true false true false true false = false ∧
    schoolNurse true true false false = false ∧ schoolNurse true true true false = true ∧
    schoolNurse true false true false = false := by decide
end MA.Health58.Health
#print axioms MA.Health58.Health.officerChange
#print axioms MA.Health58.Health.unchangedOfficers
#print axioms MA.Health58.Health.seatsCut
#print axioms MA.Health58.Health.oneSeat
#print axioms MA.Health58.Health.oldEvidence
#print axioms MA.Health58.Health.credentials
#print axioms MA.Health58.Health.filingDelay
#print axioms MA.Health58.Health.recoverCredential
#print axioms MA.Health58.Health.oppositeSilence
#print axioms MA.Health58.Health.officerProcess
#print axioms MA.Health58.Health.reportTraffic
#print axioms MA.Health58.Health.nursingTransfer
#print axioms MA.Health58.Health.staffing
#print axioms MA.Health58.Health.tnsChannels
#print axioms MA.Health58.Health.tanLicense
#print axioms MA.Health58.Health.tanGrounds
#print axioms MA.Health58.Health.tanDate
#print axioms MA.Health58.Health.techEntry
#print axioms MA.Health58.Health.techCredit
#print axioms MA.Health58.Health.techNoticeCase
#print axioms MA.Health58.Health.laserStandards
#print axioms MA.Health58.Health.laserRegistration
#print axioms MA.Health58.Health.laserExpiry
#print axioms MA.Health58.Health.visitingShow
#print axioms MA.Health58.Health.separateWaivers
#print axioms MA.Health58.Health.hearingWaiver
#print axioms MA.Health58.Health.mixedExposure
#print axioms MA.Health58.Health.workerNotice
#print axioms MA.Health58.Health.rfArchive
#print axioms MA.Health58.Health.poolOpening
#print axioms MA.Health58.Health.flows
#print axioms MA.Health58.Health.poolFlow
#print axioms MA.Health58.Health.swimmerCount
#print axioms MA.Health58.Health.poolWalk
#print axioms MA.Health58.Health.guardShift
#print axioms MA.Health58.Health.buoyCliff
#print axioms MA.Health58.Health.clarityGate
#print axioms MA.Health58.Health.flumeGate
#print axioms MA.Health58.Health.poolDelay
#print axioms MA.Health58.Health.varianceDays
#print axioms MA.Health58.Health.iceWeek
#print axioms MA.Health58.Health.iceStreak
#print axioms MA.Health58.Health.iceEvac
#print axioms MA.Health58.Health.rinkEquipment
#print axioms MA.Health58.Health.rinkOrders
#print axioms MA.Health58.Health.iceReview
#print axioms MA.Health58.Health.heatAndLight
#print axioms MA.Health58.Health.alarmCare
#print axioms MA.Health58.Health.stairCare
#print axioms MA.Health58.Health.addressSigns
#print axioms MA.Health58.Health.temporaryBeds
#print axioms MA.Health58.Health.floodClock
#print axioms MA.Health58.Health.sanitationCosts
#print axioms MA.Health58.Health.alternativePermit
#print axioms MA.Health58.Health.inspectDwelling
#print axioms MA.Health58.Health.participants
#print axioms MA.Health58.Health.splitBeds
#print axioms MA.Health58.Health.leadResearch
#print axioms MA.Health58.Health.relocation
#print axioms MA.Health58.Health.pledgeAfter
#print axioms MA.Health58.Health.amendStage
#print axioms MA.Health58.Health.applicationComments
#print axioms MA.Health58.Health.emergencyNeed
#print axioms MA.Health58.Health.determinationClocks
#print axioms MA.Health58.Health.inquiries
#print axioms MA.Health58.Health.changeGuidelines
#print axioms MA.Health58.Health.lossOfApproval
#print axioms MA.Health58.Health.cancerRecord
#print axioms MA.Health58.Health.registryAccess
#print axioms MA.Health58.Health.avoidDuplicate
#print axioms MA.Health58.Health.registryForm
#print axioms MA.Health58.Health.copyLife
#print axioms MA.Health58.Health.advisoryForm
#print axioms MA.Health58.Health.confidentialBirth
#print axioms MA.Health58.Health.smallCells
#print axioms MA.Health58.Health.studyAccess
#print axioms MA.Health58.Health.dualDeadline
#print axioms MA.Health58.Health.deadlineSame
#print axioms MA.Health58.Health.animalRecords
#print axioms MA.Health58.Health.uninsuredAccess
#print axioms MA.Health58.Health.paymentProof
#print axioms MA.Health58.Health.drugComplaint
#print axioms MA.Health58.Health.administrativeCases
#print axioms MA.Health58.Health.concurrentAction
#print axioms MA.Health58.Health.suspension
#print axioms MA.Health58.Health.distinctWaiver
#print axioms MA.Health58.Health.onList
#print axioms MA.Health58.Health.listProcedure
#print axioms MA.Health58.Health.formatCheck
#print axioms MA.Health58.Health.pharmacyScope
#print axioms MA.Health58.Health.hospitalAssessment
#print axioms MA.Health58.Health.budgetCap
#print axioms MA.Health58.Health.budgetPair
#print axioms MA.Health58.Health.hospitalMinimum
#print axioms MA.Health58.Health.speakerMeals
#print axioms MA.Health58.Health.disclosureDifference
#print axioms MA.Health58.Health.eventFines
#print axioms MA.Health58.Health.changeOwner
#print axioms MA.Health58.Health.emsControl
#print axioms MA.Health58.Health.patientVoice
#print axioms MA.Health58.Health.twoRecords
#print axioms MA.Health58.Health.discoveredEvent
#print axioms MA.Health58.Health.censusFrequency
#print axioms MA.Health58.Health.maternityRights
#print axioms MA.Health58.Health.maternityLevels
#print axioms MA.Health58.Health.nurseryOverlap
#print axioms MA.Health58.Health.surgicalTeam
#print axioms MA.Health58.Health.laboratoryStanding
#print axioms MA.Health58.Health.waiverScope
#print axioms MA.Health58.Health.labReview
#print axioms MA.Health58.Health.labManagement
#print axioms MA.Health58.Health.advertisement
#print axioms MA.Health58.Health.supervisorRoles
#print axioms MA.Health58.Health.traineeRecords
#print axioms MA.Health58.Health.bankOversight
#print axioms MA.Health58.Health.bloodBankRecords
#print axioms MA.Health58.Health.accessLimits
#print axioms MA.Health58.Health.reportingRoutes
#print axioms MA.Health58.Health.twoPeriods
#print axioms MA.Health58.Health.recordAuthority
