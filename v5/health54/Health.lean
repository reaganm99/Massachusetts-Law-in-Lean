import Std
namespace MA.Health54.Health
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section227
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section231
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section233
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section234
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section24K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25J%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section51M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section53H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section70I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section71A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section71A%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section71C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72CC
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72L%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72W%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section72Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section73
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12AA
-- https://www.mass.gov/regulations/105-CMR-13000-hospital-licensure
-- https://www.mass.gov/regulations/105-CMR-15000-standards-for-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-15500-patient-and-resident-abuse-prevention-reporting-investigation-penalties-and-registry
-- https://www.mass.gov/regulations/105-CMR-15600-the-training-of-nurses-aides-in-long-term-care-facilities
-- https://www.mass.gov/regulations/105-CMR-77500-certified-medication-aides-in-long-term-care-facilities

/- Emergency room encounters. Ordinary §51 licensee, emergency department
   operating, adult with decision capacity. Bed classes are disjoint here.
   A negative gate says only that this particular route was not established. -/
def acute (listed other : Nat) : Bool := decide (listed + other < 2 * listed)
def needsHelp (primary difficulty : Bool) : Bool := primary && difficulty
def interpreter (listed other : Nat) (primary difficulty seeks receives : Bool) : Bool :=
  acute listed other && needsHelp primary difficulty && (seeks || receives)
--@ 31575 31585 2255 | 普通持牌医院急诊求助者尚未接受服务，主要用另一口语而难以听懂英语时，四类床位合数超过其余床位就触发本路径 | §25J(b) 明引 §25B，限第51节持证院并开急诊，排除麻大教学医院，以部门确认的床位分类为准
theorem waitingRoom (beds others : Nat) :
    interpreter beds others true true true false = true ↔ others < beds := by
  simp [interpreter, acute, needsHelp]
  omega

--@ 31585 2255 | 在有急诊的适格医院，把非英语者限为完全不能说英语，会漏掉因主要用他语而理解困难的求助者 | 设能说但听懂有困难，患者或求助者途径，只测可获得口译，非强制接受
theorem difficultyCounts (seek receive : Bool) :
    interpreter 7 5 true true seek receive = true ↔ seek = true ∨ receive = true := by
  cases seek <;> cases receive <;> decide

def lawRemote (unforeseeable failure : Bool) : Bool := unforeseeable || failure
def regRemote (unforeseeable failure proofA proofB : Bool) : Bool :=
  (unforeseeable && proofA) || (failure && proofB)
--@ 31585 2259 | 急诊远程口译两事由证据齐备时，把择一错写成两者兼具恰漏掉只有一种事由的场合 | §25J(b) 与 130.1105(E)，A 为无合理方法事先预见某语种需要，B 为本案雇员或签约口译无法提供胜任服务，其余条件成立
theorem emergencyXor (a b : Bool) :
    (lawRemote a b = true ∧ regRemote a b true true = true ∧ (a && b) = false) ↔ a ≠ b := by
  cases a <;> cases b <;> decide

--@ 31585 2259 | 事由成立而规章可记录要求不满足，恰在至少一事由成立且每一真事由都缺可记录依据时出现 | 可记录性分支对应，不把某事由证据移用到另一项，不据此单独推出违法或诉权
theorem remoteProofGap (a b pa pb : Bool) :
    (lawRemote a b = true ∧ regRemote a b pa pb = false) ↔
     (a = true ∨ b = true) ∧ (a = true → pa = false) ∧ (b = true → pb = false) := by
  cases a <;> cases b <;> cases pa <;> cases pb <;> decide

def interpreterPlan (written qualifications appointed annual community languages : Bool) : Bool :=
  written && qualifications && appointed && annual && community && languages
--@ 2256 2257 | 有含协调员资格的书面制度并任命负责人仍不足，年度语言评估缺社区参与或需告示语种识别就遗漏要求 | 130.1102 和 1103(A)，限制度和评估三项，未合并其他质控要求
theorem localInput (community languages : Bool) :
    interpreterPlan true true true true community languages = false ↔
    community = false ∨ languages = false := by
  cases community <;> cases languages <;> decide

def informed (oral written signs : Bool) : Bool := (oral || written) && signs
--@ 2258 | 只用主要语言口头通知免费口译权可以走个别通知路径，仍须有关键接触点译文标牌 | 130.1104 首两句，标牌取部门提供版本，存档和请求副本另审
theorem signIsSeparate (oral written : Bool) :
    informed oral written true = true ∧ informed oral written false = false ↔
      oral = true ∨ written = true := by
  cases oral <;> cases written <;> decide

def atBedside (competent free minor promptedFamily : Bool) : Bool :=
  competent && free && !minor && !promptedFamily
def trained (current skills ethics terms : Bool) : Bool := current && skills && ethics && terms
--@ 2259 2260 31585 | 已能双语沟通且免费、不鼓励亲友代劳，成人志愿者还须有技能、伦理与专业术语训练，儿童即使全具也不得充任 | 1105(C)(D)、1106(A)，志愿者纳入合规口译安排并能展示能力，不把家庭史收集当成替代口译
theorem volunteerLimit (child ethics terms : Bool) :
    atBedside (trained true true ethics terms) true child false = true ↔
      child = false ∧ ethics = true ∧ terms = true := by
  cases child <;> cases ethics <;> cases terms <;> decide

def dualEntry (sysLang sysRace chartLang chartRace : Bool) : Bool :=
  sysLang && sysRace && chartLang && chartRace
--@ 2261 | 急诊管理系统已存语言和自报族裔，工作人员使用的病历仍须同时具备两者 | 一位已自报的患者、唯一在用病历，非强制患者自报
theorem chartBoth (language race : Bool) :
    dualEntry true true language race = true ↔ language = true ∧ race = true := by
  cases language <;> cases race <;> decide

def translationDuty (main translated available : Bool) : Bool :=
  !main || (translated && available)
--@ 2257 2262 | 需求评估已列为主要语群时，仅有书面口译权提示并未履行出院须知翻译及提供义务 | 1103(A) 与 1108，主次语群由评估给定，较少见语言的 should 不转成同等强制条件
theorem writtenPriority (translated available : Bool) :
    (translationDuty false translated available = true ∧ translationDuty true translated available = false) ↔
      translated = false ∨ available = false := by
  cases translated <;> cases available <;> decide

def personAction (speaker denied causal : Bool) : Bool := speaker && denied && causal
def stateAction (regulator written substantial : Bool) : Bool := regulator && written && substantial
--@ 31585 | 个人因院方未尽合理判断而被拒适当急救可走个人路径，仍可能缺州检察长路径所需书面通知 | §25J(e)，三年内适格个人，causal 已含不合理判断与因果，州路径为收到州监管机关对实质不合规的书面通知
theorem twoPlaintiffs (denied causal written : Bool) :
    (personAction true denied causal = true ∧ stateAction true written true = false) ↔
      denied = true ∧ causal = true ∧ written = false := by
  cases denied <;> cases causal <;> cases written <;> decide

def damageFloor (n : Nat) : Nat := 250 * n
--@ 31585 | 已认定多次违反时将个人赔偿下限固定成一笔250美元的少算额为其余次数乘250 | §25J(e) 每次违反，已胜诉，次数外给，排除实际损害增额及费用
theorem extraViolations (n : Nat) : damageFloor (n + 1) - 250 = 250 * n := by
  unfold damageFloor
  omega

/- Records. A physical original converted to a preserved archive is distinct
   from its contents. No litigation hold, no special federal retention rule. -/
def destroyContent (years noticeDays : Nat) (secure : Bool) : Bool :=
  decide (20 ≤ years ∧ 30 ≤ noticeDays) && secure
def destroySheet (converted secure : Bool) (years days : Nat) : Bool :=
  (converted && secure) || destroyContent years days secure
--@ 31779 2328 | 已妥善转换并保留档案内容时，可以安全销毁纸质原件，二十年未满仍不能销毁唯一记录 | §70 与 130.370(A)(F)，普通医院诊疗档案，年自出院或末次治疗算，不含特殊更长期限、其他保存命令
theorem archiveIsNotDeletion (years days : Nat) (early : years < 20) :
    destroySheet true true years days = true ∧ destroyContent years days true = false := by
  simp [destroySheet, destroyContent, Nat.not_le.mpr early]

--@ 31779 2328 | 保存届满后的保密销毁仍需提前至少三十日书面通知卫生部，通知患者不能代替 | §70 及 130.370(F)，足二十年，通知已按要求列明类别、服务日期和拟销毁事项，days 为有效提前量
theorem noticeGap (years days : Nat) (h : 20 < years) :
    destroyContent years days true = false ↔ days < 30 := by
  simp [destroyContent, show 20 ≤ years by omega]

def rawImage (years : Nat) : Bool := decide (5 ≤ years)
--@ 31779 2328 | 同日检查与末次治疗，原始影像的最低保留期已过而签署的结果报告尚须保存，恰在满五年未满二十年 | 130.370(B)，已保留全部生成的报告、解释、样本描记且医院采用较短原片分类，仅保留期不推毁损许可
theorem scanWindow (y : Nat) :
    (rawImage y = true ∧ destroyContent y 30 true = false) ↔ 5 ≤ y ∧ y < 20 := by
  simp [rawImage, destroyContent]

def benefit (eligible documentation social needs : Bool) : Bool :=
  eligible && documentation && (social || needs)
def benefitFulfilled (charge days : Nat) : Bool := decide (charge = 0 ∧ days ≤ 30)
--@ 31779 31784 2328 | 适格住院患者书面申请并当场证明福利申诉用途，一般合理复制费规则仍须让位于免收费及三十日要求 | §70、§70E(g) 和 130.370(C)，本人、非精神卫生部门医院、普通病历，social 与 needs 分指社会保障及联邦或州经济审查福利，限两项后果
theorem benefitException (social needs : Bool) (charge days : Nat)
    (covered : social = true ∨ needs = true) :
    benefit true true social needs = true ∧
    (benefitFulfilled charge days = false ↔ 0 < charge ∨ 30 < days) := by
  simp [benefit, benefitFulfilled, covered]
  omega

def posted (units : Nat) (central complete : Bool) : Bool :=
  decide (100 ≤ units) && central && complete
def rightsNotice (sign atAdmission member control enroll : Bool) : Bool :=
  sign && atAdmission && (!(member && control) || enroll)
--@ 31784 2329 | 入院书面告知和合格公示已经完成，缺投保时告知恰在会员且医院由同一组织拥有或控制时仍有缺口 | 第70E节和 130.371，公示标题正体大写高度按百分之一英寸计，至少一处显眼中央位置，内容含全部权利，排除宗教例外
theorem enrollNotice (member control : Bool) :
    rightsNotice (posted 100 true true) true member control false = false ↔
      member = true ∧ control = true := by
  cases member <;> cases control <;> decide

def noDelay (patient certified risk : Bool) : Bool := (patient || certified) && risk
--@ 31784 | 为先讨论支付来源而拖延紧急救命治疗有实质健康风险时，尚非患者者也可由认证急诊单元路径获得不拖延权 | 第70E节(k)机构义务，风险事实明确，未评 EMTALA 或推导其他情形可拒治
theorem emergencyNewcomer (certified risk : Bool) :
    noDelay false certified risk = true ↔ certified = true ∧ risk = true := by
  cases certified <;> cases risk <;> decide

def ordinaryInsurance (routine claimed policy : Bool) : Bool := routine && claimed && policy
def specialRelease (perRequest purpose distinct : Bool) : Bool := perRequest && purpose && distinct
def hivDisclosureBar (other report consent : Bool) : Bool := other && !report && !consent
--@ 31784 31785 | 保险人常规核赔即使通过第70E节保密保留条款，缺逐次、说明目的且独立的书面同意仍受第70F节第三方 HIV 结果披露禁令 | 普通私方核赔、已索赔且保单准许查阅；无公共卫生报告、捐献检测、刑事辩护宪法问题；前一条仅排除自身障碍
theorem payorNotConsent (each purpose separate : Bool) :
    (ordinaryInsurance true true true = true ∧
      hivDisclosureBar true false (specialRelease each purpose separate) = true) ↔
      each = false ∨ purpose = false ∨ separate = false := by
  cases each <;> cases purpose <;> cases separate <;> decide

def hivTestBar (donation verbal : Bool) : Bool := !donation && !verbal
--@ 31785 | 普通 HIV 抗体检测已有事先口头知情同意、无独立书面授权时，检测本身与向私人第三人披露结果的门槛分离 | §70F(1)(2)，向卫生部的合格法定报告单列，排除身份披露单独判断及捐献检测
theorem testingAndDisclosure (toDPH : Bool) :
    hivTestBar false true = false ∧ (hivDisclosureBar true toDPH false = true ↔ toDPH = false) := by
  cases toDPH <;> decide

def geneticTest (listedMaterial genePurpose excluded existingDiagnosis : Bool) : Bool :=
  listedMaterial && genePurpose && !excluded && !existingDiagnosis
--@ 31785 31786 | HIV 检测被遗传检测定义明确排除，即使使用所列材料也不能据此免除 HIV 检测自己的同意门槛 | §70G(a) 与 §70F，无捐献，非司法命令；另排除诊断现存疾病的检验
theorem hivCarveOut (genePurpose diagnosis : Bool) :
    geneticTest true genePurpose true diagnosis = false ∧ hivTestBar false false = true := by
  cases genePurpose <;> cases diagnosis <;> decide

def priorWritten (capable subject representative specific complete : Bool) : Bool :=
  (if capable then subject else representative) && specific && complete
def labRequest (signed research : Bool) : Bool := signed || research
--@ 31786 | 有行为能力者仅由他人代签不能满足先前书面同意；本人已合格签署也不替代实验室收到开单者签证 | §70G(a)(b) 普通非研究预测检测、无(e)豁免，完整表含五类声明，签证保证已获同意而非同意本身
theorem laboratoryWarranty (subject warranty : Bool) :
    (priorWritten true subject true true true = true ∧ labRequest warranty false = false) ↔
      subject = true ∧ warranty = false := by
  cases subject <;> cases warranty <;> decide

def parentMaterials (prenatal postnatal counseling received : Bool) : Bool :=
  (prenatal || postnatal || counseling) && received
--@ 31787 | 仅提供遗传咨询的适格人员收到唐氏综合征阳性结果也触发向准父母或新父母提供部门材料的义务 | 只用 St.2012 c.126 的同号第70H节，须合乎文化语言，未推断可以披露个人遗传资料
theorem counselingOnly (positive : Bool) :
    parentMaterials false false true positive = positive := by
  cases positive <;> decide

def localMove (documented certified starts stops : Bool) : Bool :=
  documented && certified && (starts || stops)
--@ 31787 | 院内因不再需要原房间常设特护而换房，病历记载及医师认证缺一则此路径不成立 | 只用 St.2012 c.224 §87 的同号第70H节，限第71节持证院内，跨 Medicare 认证状态保留通知听证权，向医疗主任申诉权另存
theorem stepDown (documented certified : Bool) :
    localMove documented certified false true = true ↔ documented = true ∧ certified = true := by
  cases documented <;> cases certified <;> decide

def outboundGap (outside express named independent tpo : Bool) : Bool :=
  outside && !tpo && !(express && named && independent)
--@ 31788 | 对适用的跨州披露，患者虽明确书面点名授权，若未独立于其他协议且不属纯付款、治疗或医疗运营例外，仍留下第(b)(ii)项缺口 | §70I(b)(ii)(f)，只测受规制企业向州外点名人披露指定资料，排除其他例外或另法，2025年11月5日起，交付表格另审
theorem separateAgreement (independent tpo : Bool) :
    outboundGap true true true independent tpo = true ↔ independent = false ∧ tpo = false := by
  cases independent <;> cases tpo <;> decide

/- Facility-level permissions never imply compliance with a separate obligation. -/
def waiverPossible (hard safe adequate compensating documented : Bool) : Bool :=
  hard && safe && adequate && compensating && documented
def binding (inScope specialExclusion waived : Bool) : Bool :=
  inScope && !specialExclusion && !waived
--@ 2230 2232 | 一般受许可管制且无明示排除，困难与安全事实齐备仍须可接受补偿措施、书面证明和实际豁免决定才能排除该规章要求 | 130.010、.050，只论单一规章要求，部长可而非必须豁免，不豁免成文法
theorem noAutomaticWaiver (comp doc granted : Bool) :
    binding true false (waiverPossible true true true comp doc && granted) = false ↔
      comp = true ∧ doc = true ∧ granted = true := by decide +revert

def premises (control clinical site service : Bool) : Bool :=
  !(control && clinical) || (site && service)
def pilot (approved site service : Bool) : Bool := approved && premises true true site service
--@ 2233 2234 2271 | 创新临床项目即使先获书面批准，在受控场所开诊仍须许可证同时覆盖场所和服务 | 130.051、.100、.125，假设无特别豁免，项目条件已履行
theorem innovationScope (site service : Bool) :
    pilot true site service = false ↔ site = false ∨ service = false := by decide +revert

def initialFile (lead : Nat) (stateCheck fireCheck fee : Bool) : Bool :=
  decide (60 ≤ lead) && stateCheck && fireCheck && fee
--@ 2242 2243 | 首次许可文件其余完备且已缴费，恰提前六十日仍须州检查和地方消防两证，少一日不能凭双证补足 | 130.101(A)(C)、.102，非转让、不求视同资质；机构更名问题不由此判断
theorem certificates (state fire : Bool) :
    (initialFile 60 state fire true = true ∧ initialFile 59 true true true = false) ↔
      state = true ∧ fire = true := by decide +revert

def reportChange (day : Nat) : Bool := decide (day ≤ 30)
def nameChange (prior : Bool) (day : Nat) : Bool := prior && reportChange day
--@ 2244 2250 | 改名后在三十个日历日内才首次报告，符合一般变更报告时间仍缺事先通知 | .103(A) 与 .105，假定名称真实固定有区别性，事后报告不回溯成为事前通知
theorem lateName (d : Nat) :
    (reportChange d = true ∧ nameChange false d = false) ↔ d ≤ 30 := by
  simp [nameChange, reportChange]

def alteration (preliminary finalSpecs written : Bool) (approved start : Nat) : Bool :=
  preliminary && finalSpecs && written && decide (approved < start)
--@ 2251 | 既有医院改建虽已提交初步及最终图纸规格，书面批准与动工同时或更晚仍欠事先要件 | .107，按有序事件序号比较，非按日粗化；无施工豁免
theorem preconstruction (approval start : Nat) :
    alteration true true true approval start = false ↔ start ≤ approval := by
  simp [alteration]

def riskCause (participates preexisting exempt : Bool) : Bool :=
  !participates && !(preexisting && exempt)
def hearing (decidedRevoke decidedNonrenew : Bool) : Bool := decidedRevoke || decidedNonrenew
--@ 31504 2252 2275 2278 | 既有风险项目未获法定规章豁免又未参加规定项目可构成拒绝续证事由，但尚未决定时并不触发该项听证 | §203(d)、130.108(A)、.130(G)、.131，限该项事由且无其他处分，区分裁量原因和作出决定
theorem riskProceeding (exempt decided : Bool) :
    (riskCause false true exempt = true ∧ hearing false decided = false) ↔
      exempt = false ∧ decided = false := by decide +revert

def unitsListed (nameAddress separate : Bool) (total a b : Nat) : Bool :=
  nameAddress && separate && decide (total = a + b)
def copies (main satellite certificate : Bool) : Bool := main && satellite && certificate
--@ 2254 2268 2272 | 许可列全一个核准卫星单元及两服务床位总分项且本部已公示，仍可能独缺卫星单元的许可证副本 | .110(A)、.121(A)、.126，两个互斥床位分组，合数由事实给定，现行检查证本部显著公示
theorem satelliteCopy (a b : Nat) (sat : Bool) :
    (unitsListed true true (a+b) a b = true ∧ copies true sat true = false) ↔ sat = false := by
  simp [unitsListed, copies]

def carryOver (elapsedMonths : Nat) (timely acted : Bool) : Bool :=
  decide (elapsedMonths < 24) || (timely && !acted)
--@ 2270 | 两年期满仍无续证决定时，原许可延续取决于是否及时申请；决定后不能再单靠待决延续 | .124，按完整周年折成月，排除中途撤销或其他延续依据，不断言新许可无效
theorem pendingRenewal (m : Nat) (after : 24 ≤ m) (timely acted : Bool) :
    carryOver m timely acted = true ↔ timely = true ∧ acted = false := by
  simp [carryOver, Nat.not_lt.mpr after]

def defectCount (satellite inspected : Bool) (observed : Nat) : Nat :=
  if satellite && inspected then observed else 0
def correctionLate (sent filing : Nat) : Bool := decide (sent + 10 < filing)
--@ 2263 2264 2265 | 无预告实查卫星单元发现至少一项须逐项列明，按发送日起算十日，改从晚收到的日期起算会误放一段迟报 | .111 至 .113，已发缺陷书，按叙述衔接适用，.113 中编号错引保留，不认作已纠正，时间为日历日
theorem dispatchClock (n sent receipt filed : Nat) :
    (defectCount true true (n+1) > 0 ∧ correctionLate sent filed = true ∧
      correctionLate receipt filed = false) ↔ sent+10 < filed ∧ filed ≤ receipt+10 := by
  simp [defectCount, correctionLate]

def shutdownSteps (announce notify close : Nat) : Bool :=
  decide (announce + 30 ≤ notify ∧ notify + 90 ≤ close)
--@ 2269 31662 | 计划停办必要卫生服务时既要预告报送意向又要正式通知，若只预留一百二十日两段之间就没有浮动空间 | §51G(4) 与 .122(B)，无特殊豁免，日历日，收件人内容及公开听证另审，非暂时撤床
theorem minimumClosure (initial formal : Nat) :
    shutdownSteps initial formal (initial + 120) = true ↔ formal = initial + 30 := by
  simp [shutdownSteps]
  omega

def earlierBedNotice (months advance : Nat) : Bool :=
  decide (6 < months ∧ advance < 30)
--@ 2269 | 暂撤床超过六个月才进入提前三十日书面通知门槛，把六个月也算入恰误报六个月且提前不足三十日的计划 | 130.122(A)，非全部或实质部分停办服务，月份为整月
theorem bedsSix (m d : Nat) :
    ((6 ≤ m ∧ d < 30) ∧ earlierBedNotice m d = false) ↔ m = 6 ∧ d < 30 := by
  simp [earlierBedNotice]
  omega

def suspendEligible (violation imminent : Bool) : Bool := violation && imminent
def adjudication (hearingDay : Nat) (officer commissioner : Bool) : Bool :=
  decide (hearingDay ≤ 21) && officer && commissioner
--@ 2279 2280 | 紧迫危险暂停已书面即刻生效，及时开听证且听证官已决定仍不足以构成部长复核后的最终机关决定 | .132、.133，未提前解除；21日自暂停通知计至开始听证，非最终决定之期限
theorem suspensionReview (day : Nat) (review : Bool) :
    (suspendEligible true true = true ∧ adjudication day true review = true) ↔
      day ≤ 21 ∧ review = true := by
  simp [adjudication, suspendEligible]

def safety (accessible visual staffed call : Bool) : Bool :=
  accessible && visual && (staffed || call)
def annualAudit (day night language : Bool) : Bool := day && night && language
--@ 2273 2274 | 无人全天值守但两处都有可即时求助号码且警报可无障碍使用，若只白天检查仍缺急诊年度夜间复核 | .127(B)(1)(2)、.128，自2024年起，visual 指不只靠音频且有清晰照明标识，另有多部门参与及非英语标识复核
theorem nightReview (call night : Bool) :
    (safety true true false call = true ∧ annualAudit true night true = false) ↔
      call = true ∧ night = false := by decide +revert

def incorporated (plan utilization life conflict : Bool) : Bool :=
  !(plan || utilization || life || conflict)
def deemable (incorporatedRule accredited stricter : Bool) : Bool :=
  incorporatedRule && accredited && !stricter
--@ 2300 2302 | 已认证非精神专科医院，若是已指明的更严联邦条件，可仍属州引入条件却不在视同满足范围 | 130.200、.202(A)，限所引联邦条件，排除三项明列例外，stricter 含部长按法定程序指明，不推联邦独立效力
theorem accreditationScope (conflict strict : Bool) :
    (incorporated false false false conflict = true ∧
      deemable (incorporated false false false conflict) true strict = false) ↔
      conflict = false ∧ strict = true := by decide +revert

def fullSurvey (accredited optsIn : Bool) : Bool := !accredited || !optsIn
def verifySurvey (sample severity history : Bool) : Bool := sample || severity || history
--@ 2303 2305 | 有认证并选择视同计划的医院，不因免于该款全面调查触发项而免受抽样核查整改 | .203、.205，抽样、严重程度、违规历史仅为核查裁量依据，未推必查
theorem sampledHospital (sample severity history : Bool) :
    (fullSurvey true true = false ∧ verifySurvey sample severity history = true) ↔
       sample = true ∨ severity = true ∨ history = true := by decide +revert

def deemedReview (requestDays responseDays : Nat) (silent : Bool) : Bool :=
  decide (requestDays ≤ 15 ∧ 20 < responseDays) && silent
--@ 2304 | 视同资格被拒后第十五日合格书面申请仍及时，收到请求满二十日后持续沉默的效果是维持原处理 | .204(B)(C)，取第二十一日及以后，无提前回应；两段分别从收通知与收请求算
theorem confirmedBySilence (request : Nat) :
    deemedReview request 21 true = true ↔ request ≤ 15 := by
  simp [deemedReview]

def serviceBar (classBias joins recipientBias : Bool) : Bool :=
  classBias || (joins && recipientBias)
--@ 2306 | 将参加 Medicaid 错当作全部反歧视保护的前提，恰漏掉未参加医院基于所列属性的服务歧视 | 130.206(A)(B)，classBias 为已证实的种族、信条、肤色、性别、残疾或国籍来源差别，另一路取对受益人的歧视
theorem universalFloor (bias joins recipient : Bool) :
    (serviceBar bias joins recipient = true ∧ (joins && (bias || recipient)) = false) ↔
      bias = true ∧ joins = false := by decide +revert

def earlyClass (cesarean : Bool) (hours : Nat) : Bool :=
  decide (hours < if cesarean then 96 else 48)
def earlyReview (consent practitioners simultaneous assessed : Bool) : Bool :=
  consent && practitioners && simultaneous && assessed
--@ 2366 2367 | 自出生满四十八小时但未满九十六小时，剖宫产仍属提早出院；即使母亲同意且双方主诊参与，院方方案仍须可同步出院并评估风险 | .660、.661，限医院考虑提早出院的协议，保留母亲自愿选择权，排除夜间另行同意问题
theorem twoLengths (hours : Nat) (sync assessed : Bool) :
    (earlyClass true hours = true ∧ earlyClass false hours = false ∧
      earlyReview true true sync assessed = false) ↔
       48 ≤ hours ∧ hours < 96 ∧ (sync = false ∨ assessed = false) := by
  cases sync <;> cases assessed <;> simp [earlyClass, earlyReview] <;> omega

def birthNotice (atAdmission pre materials appeal : Bool) : Bool :=
  atAdmission && (!pre || materials) && appeal
def timelyVisit (eligible consent : Bool) (delay : Nat) : Bool :=
  !(eligible && consent) || decide (delay ≤ 48)
--@ 2368 2371 | 预登记与入院均书面告知家访和申诉权，仍可能因同意后的首次家访距提早出院超过四十八小时而不合格 | .662、.665，所需语言信息和家访执行者合格，计时自母婴出院，拒绝服务另须记录
theorem noticeVersusVisit (consent : Bool) (delay : Nat) :
    (birthNotice true true true true = true ∧ timelyVisit true consent delay = false) ↔
      consent = true ∧ 48 < delay := by
  cases consent <;> simp [birthNotice, timelyVisit]

def planWritten (contemplated names arrangements : Bool) : Bool :=
  !contemplated || (names && arrangements)
def dischargeProcess (plan transferProtocol : Bool) : Bool := plan && transferProtocol
--@ 2369 2370 | 有转送临床信息的一般规程，个案只要考虑提早出院就仍须书面计划列明双方基层服务者并安排适当居家服务 | .663 至 .664，未到实际出院，转送规程的建议内容不当作逐项硬要求
theorem transferNotPlan (names home protocol : Bool) :
    (protocol = true ∧ dischargeProcess (planWritten true names home) protocol = false) ↔
      protocol = true ∧ (names = false ∨ home = false) := by decide +revert

def stayed (filed pending proposed : Bool) : Bool := filed && pending && proposed
def agencySteps (received contacted asked madeAvailable : Bool) : Bool :=
  !received || (contacted && (!asked || madeAvailable))
--@ 2372 2373 2375 | 通过电话有效提出给付被拒申诉即可在待决期阻止拟提早出院，未要求调病历不影响中止 | .666、.667、.669，已收件并立即联络适格有关方，是否索取病历属裁量
theorem appealByPhone (pending request supplied : Bool) :
    (stayed true pending true = true ∧ agencySteps true true request supplied = true) ↔
      pending = true ∧ (request = false ∨ supplied = true) := by decide +revert

def decisionNotice (complete immediateCall written : Bool) : Bool :=
  !complete || (immediateCall && written)
--@ 2374 | 收齐所要材料并作出决定后，及时书面确认不能弥补未立即电话通知各适格方 | .668，书面按合理期间判断，不自行设天数
theorem callThenWriting (call letter : Bool) :
    decisionNotice true call letter = false ↔ call = false ∨ letter = false := by decide +revert

/- Clinical rights, reporting and referrals. This models legal predicates
   supplied by a qualified decision maker, never a medical recommendation. -/
def evaluation (belief priorRescue : Bool) : Bool := belief || priorRescue
def additionalLink (administered prescribed : Bool) : Bool := administered || prescribed
def noEarly (sincePresentation endEval : Nat) : Bool :=
  decide (sincePresentation < min 24 endEval)
--@ 31654 | 以到院起二十四小时与评估结束较早者为界；把两者都等到的算法恰在两时点之间额外拦截 | §51 1/2(b) 已触发评估，假定完整评估会在给定时点完成且患者愿意留院，排除近三月既往评估及其他留院理由
theorem earlierEnd (t done : Nat) :
    (noEarly t done = false ∧ t < max 24 done) ↔
      (done ≤ t ∧ t < 24) ∨ (24 ≤ t ∧ t < done) := by
  simp [noEarly]
  omega

--@ 31654 31586 | 到院前获纳洛酮即可进入评估路径，但出院前直接衔接继续激动剂治疗的特定义务另看急诊是否给药或开方 | §51 1/2(b)(c) 保留 §25J 1/2，独立义务；无近三月评估、无拒绝，专指该种继续治疗衔接，不取消其他转介
theorem rescueOnly (given prescribed : Bool) :
    (evaluation false true = true ∧ additionalLink given prescribed = false) ↔
      given = false ∧ prescribed = false := by decide +revert

def antagonistGap (history diagnosis overdose educated : Bool) (doses : Nat) : Bool :=
  (history || diagnosis || overdose) && !(educated && decide (2 ≤ doses))
--@ 31586 | 出院仅有阿片使用史也可触发患者教育及至少两剂拮抗剂处方或发放；仅作教育且剂量不足仍有缺口 | 适格急诊医院、卫星急诊或独立精神科医院，无拒绝，给患者或监护人，非治疗建议
theorem historyAlone (educated : Bool) (doses : Nat) :
    antagonistGap true false false educated doses = true ↔ educated = false ∨ doses < 2 := by
  cases educated <;> simp [antagonistGap]

def emergencyDrug (approved postUse : Bool) : Bool := approved && postUse
def offerDispense (indicated asked contraindicated : Bool) : Bool × Bool :=
  (indicated, asked && !contraindicated)
def careTeamInfo (emergencyLicensed treatingStaff : Bool) : Bool :=
  emergencyLicensed && treatingStaff
--@ 2246 2247 2248 31784 | 合格紧急避孕药、适应情形及无禁忌时，医院向护理人员提供材料、向到诊者主动提出与依请求发放分属不同条件 | §70E、.1040至.1042，持急诊证医院、法定适龄受害人、无适应性争议，药品限获批且用于事后避孕，未推定请求
theorem offerNotDispense (approved request : Bool) :
    (emergencyDrug approved true = true ∧ careTeamInfo true true = true ∧
      offerDispense true request false = (true,false)) ↔
      approved = true ∧ request = false := by decide +revert

def assaultReport (justice police area identity : Bool) : Bool :=
  justice && police && area && !identity
def annex (dispensed onReport : Bool) : Bool := !dispensed || onReport
--@ 32128 2249 | 已向两法定机关即时报告案发概区且实际发放时，漏记紧急避孕药或含受害人识别信息均有独立缺口 | c.112 §12A 1/2 与 130.1043，限该医院病例，有权机关为刑事司法信息部门和案发地警方，报告不得公示
theorem noPatientIdentifier (onReport identity : Bool) :
    (assaultReport true true true identity && annex true onReport) = false ↔
      identity = true ∨ onReport = false := by decide +revert

def fireNotice (serviceDuty : Bool) (percent : Nat) : Bool :=
  !serviceDuty && decide (5 ≤ percent)
--@ 32127 | 烧伤恰为体表百分之五，排除项取决于军人实际执行职责，误写为超过五的漏报区间仅含这个端点 | c.112 §12A，普通烧伤，按完整百分比；受报者为州消防长官与烧伤发生地警方，不套枪伤地点
theorem fireBoundary (duty : Bool) (p : Nat) :
    (fireNotice duty p = true ∧ ¬ 5 < p) ↔ duty = false ∧ p = 5 := by
  cases duty <;> simp [fireNotice] <;> omega

def therapyInterest (profit preferredExclusion : Bool) : Bool := profit && !preferredExclusion
def disclosureGap (patient board : Bool) : Bool := !(patient && board)
--@ 32129 | 医师持有利润分成的理疗转介，患者已充分获告知仍不能替代向注册委员会披露 | c.112 §12AA，排除法定 HMO 或优选安排，患者端含显要书面转介与本地替代说明，委员会端含共有人
theorem referralInterest (excluded board : Bool) :
    (therapyInterest true excluded = true ∧ disclosureGap true board = true) ↔
      excluded = false ∧ board = false := by decide +revert

def flagged (reportable preventable control unambiguous : Bool) : Bool :=
  reportable && preventable && control && unambiguous
--@ 31663 | 普通非 MassHealth 服务的严重应报事件，有上报义务并不自动满足本项禁收费的三个记录审查发现 | §51H(b)(d)，给定依法完成书面审查，三项分别是可避免、可控及明确制度失灵，只判断本句门槛
theorem reportNotPricing (preventable control cause : Bool) :
    flagged true preventable control cause = false ↔
      preventable = false ∨ control = false ∨ cause = false := by decide +revert

def associated (present incubating site extra : Bool) : Bool :=
  !present && !incubating && site && extra
def tracking (sent accessGranted : Bool) : Bool := sent && accessGranted
--@ 2294 2295 31663 | 满足指定感染部位与附加标准并只在入院后显现的病例，若入院时已潜伏则不入该定义；否则仅提交网络而未给部门访问权仍不足 | §51H(a)(b) 和 .1700、.1701，指定已注册医院、院内反应等其余成立，无其他上报事由
theorem accessAfterSubmission (incubating permission : Bool) :
    (associated false incubating true true = true ∧ tracking true permission = false) ↔
      incubating = false ∧ permission = false := by decide +revert

def checklistReporting (uses : Bool) (toDPH toCenter : Option Bool) : Bool :=
  toDPH == some uses && toCenter == some uses
--@ 31664 | 未使用照护清单时如实报告未使用同样须到两处，不能把未用处理成不报 | §51I(c)，无认可的相似计划，none 表示漏报，两个接收方为卫生部及 Betsy Lehman 中心
theorem accurateNonuse (a b : Option Bool) :
    checklistReporting false a b = true ↔ a = some false ∧ b = some false := by
  simp [checklistReporting]

def surgicalSubmission (dac sts secured : Bool) : Bool := dac && sts && secured
def pciSubmission (dac registry physician secure : Bool) : Bool :=
  dac && registry && physician && secure
--@ 2266 2267 2276 2277 | 同院心外科及经皮冠脉介入均已按标准向数据中心报送且保密措施齐备，医院参加 STS 不补足介入医师参加 NCDR 和向该库报送两项 | .1202、.1203、.1302、.1303，假设每类各一患者、介入仅一医师，费用与审计不在此内
theorem differentRegistries (registry clinician : Bool) :
    (surgicalSubmission true true true = true ∧
      pciSubmission true registry clinician true = false) ↔
        registry = false ∨ clinician = false := by decide +revert

def rapidResponse (direct family : Bool) (hours : Nat) : Bool :=
  direct && family && decide (hours = 24)
--@ 31678 | 急性医院全天可启动专人响应但家属不能直接请求，仍缺快速响应机制的一项要件 | §53F，设有病情恶化表征、职员及患者均能直接启动，快速反应组仅为例
theorem familiesCanCall (family : Bool) (h : Nat) :
    rapidResponse true family h = false ↔ family = false ∨ h ≠ 24 := by
  cases family <;> simp [rapidResponse]

def testimonyLimit (relationship judicial administrative : Bool) : Bool :=
  relationship && (judicial || administrative)
--@ 31680 | 建立医院与持照医师专业关系的合同只限行政听证作证或只限司法作证均触及禁止 | §53H，不限医疗过失案，排除未形成关系或纯非法庭事项
theorem bothForums (court administrative : Bool) :
    (testimonyLimit true court administrative = true ∧ ¬(court = true ∧ administrative = true)) ↔
       court ≠ administrative := by decide +revert

def councilThreshold (patientFamily total : Nat) : Bool := decide (total ≤ 2*patientFamily)
def publicReport (published requested supplied : Bool) : Bool :=
  published && (!requested || supplied)
--@ 31677 2296 2297 | 患者家庭咨询会奇数席位须向上取半；年度合规报告已呈交卫生部仍须对公众可得 | §53E 与 .1800、.1801(B)，成员按人去重，前任患者及家属计入，代表性建议不作硬门槛
theorem oddCouncil (k family : Nat) (posted : Bool) :
    (councilThreshold family (2*k+1) = true ∧ publicReport posted true true = false) ↔
      k+1 ≤ family ∧ posted = false := by
  simp [councilThreshold, publicReport]
  omega

def appropriate (terminal compatible consistent : Bool) : Bool :=
  (terminal && compatible) || consistent
def pamphlet (appropriatePatient capacity givenPatient givenAgent : Bool) : Bool :=
  !appropriatePatient || (if capacity then givenPatient else givenAgent)
def offerCounseling (diagnosed : Bool) (months : Nat) : Bool :=
  diagnosed && decide (months ≤ 6)
--@ 31532 2298 2299 | 非六个月终末期但讨论与病情意愿相符者仍可触发医院材料义务，失能者材料仅交本人不足 | §227(a)(c) 与 .1900、.1901(A)(F)，给定主诊判断及有权代理人，未推无其他咨询义务
theorem separateCounseling (months : Nat) (longer : 6 < months) (agent : Bool) :
    (offerCounseling true months = false ∧
      pamphlet (appropriate false true true) false true agent = false) ↔ agent = false := by
  simp [offerCounseling, Nat.not_le.mpr longer, pamphlet, appropriate]

def pediatric (age : Nat) (limited covered other : Bool) : Bool :=
  decide (age < 19) && limited && !covered && other
--@ 31567 31532 | 把一般终末期六个月定义错套到儿童舒缓项目，恰会误排预期更长且未满十九岁、相应服务未由第三方覆盖的合格儿童 | §§24K、227，限定已确诊限制寿命疾病、部门其他条件和拨款已满足；条文明确不创设可强制执行的给付权
theorem noLifeLimit (age months : Nat) (covered : Bool) :
    (pediatric age true covered true = true ∧ offerCounseling true months = false) ↔
      age < 19 ∧ covered = false ∧ 6 < months := by
  simp [pediatric, offerCounseling, and_assoc]

def validConsult (certified meetings : Nat) (consulted : Bool) : Bool :=
  decide (2 ≤ certified ∧ 2 ≤ meetings) && consulted
--@ 31539 31540 | 州舒缓教育项目即使已经咨询法定委员会，两个持证专家和每年两会的最低要求仍须分别满足 | §233(b) 委员会构成、会议与 §234 咨询职责合并合规测试；有拨款，持证为指定医师或护士；不主张程序当然无效
theorem councilMinima (specialists sessions : Nat) :
    validConsult specialists sessions true = false ↔ specialists < 2 ∨ sessions < 2 := by
  simp [validConsult]
  omega

def transferLaw (written onsite service publicEqual : Bool) : Bool :=
  written && onsite && service && publicEqual
--@ 31668 | 独立分娩中心须有现场书面转送计划且无歧视服务公保人群，若另要求与医院签约会误排满足这些条件者 | §51M(b)(i)(c)(d)，plan 已指明附近有产科和新生儿服务的医院，service 为可报销服务，非医院附属中心
theorem noContractCondition (plan equal contract : Bool) :
    (transferLaw plan true true equal = true ∧
     (transferLaw plan true true equal && contract) = false) ↔
       plan = true ∧ equal = true ∧ contract = false := by decide +revert

/- Composition of staffing limits and service guarantees. -/
def director (degree current : Bool) (years admin : Nat) : Bool :=
  degree && current && decide (4 ≤ years ∧ 2 ≤ admin)
--@ 2307 | 护理主管的行政监督经历计入四年护理总经历，误将两年另加会排除总经历四至不足六年且其中至少两年管理者 | .310，现行注册且护理学士，admin 为护理经历中的完整年
theorem notSixYears (years admin : Nat) :
    (director true true years admin = true ∧ years < 6) ↔
      4 ≤ years ∧ years < 6 ∧ 2 ≤ admin := by
  simp [director]
  omega

def outpatient (emergency routine rnAvailable : Bool) : Bool :=
  !emergency && !routine && rnAvailable
def assignment (unitException needsMet skills : Bool) : Bool :=
  unitException && needsMet && skills
--@ 2308 2309 | 仅配执业实务护士的普通门诊有注册护士随时支援且通常无技术护理需要，仍须满足患者类型和员工能力；该例外不延至急诊 | .311(B)(2)、.312，非相邻护理单元例外，限所测配置门槛
theorem emergencyExclusion (needs skill : Bool) :
    (assignment (outpatient false false true) needs skill = true ∧
     assignment (outpatient true false true) needs skill = false) ↔
      needs = true ∧ skill = true := by decide +revert

def slots (single pairedPatients nurses : Nat) : Prop :=
  single ≤ nurses ∧ pairedPatients ≤ 2 * (nurses - single)
--@ 31537 2308 | 已评估须一对一的重症患者每增加两人，单纯总人数除二给出的护士下界至少少算一人；给出混合分配的精确容量式 | §231、130.311(C)，single 为专护患者其余至多二人共用，人员均合格、无其他约束，只算容量必要条件，不替代 958 CMR 决策
theorem mixedAcuity (single pairable nurses : Nat) :
    (slots single pairable nurses ↔ 2 * single + pairable ≤ 2 * nurses) ∧
    (slots single pairable nurses → 2 ≤ single → single + pairable + 2 ≤ 2*nurses) := by
  unfold slots
  omega

def priorityMental (primary : Bool) (age : Nat) : Bool := primary && decide (age < 22)
--@ 2310 | 急诊对主要精神健康诉求误用十八岁作为加速评估程序界限，恰漏掉十八至二十一岁 | .313(B)，只测医院制定程序对象，不推定等待时间或住院权
theorem expeditedAge (age : Nat) (primary : Bool) :
    (priorityMental primary age = true ∧ ¬ (primary = true ∧ age < 18)) ↔
      primary = true ∧ 18 ≤ age ∧ age < 22 := by
  cases primary <;> simp [priorityMental] <;> omega

def timelyComplaint (written : Bool) (days : Nat) (notifyOutcome : Bool) : Bool :=
  written && decide (days ≤ 1) && notifyOutcome
--@ 2314 | 严重投诉内部当日口头上报并答复投诉人，不能替代一日内书面送达指定主管；一日期限不移给结案通知 | .330(B)(C)，仅两个程序控制点，written 表示书面收件
theorem complaintRecipient (written outcome : Bool) :
    (timelyComplaint written 1 outcome = true ∧ timelyComplaint false 0 outcome = false) ↔
      written = true ∧ outcome = true := by decide +revert

def team (individual approved accountable : Bool) : Bool :=
  approved && (individual || accountable)
def earlyScreen (hours workdays : Nat) (high : Bool) : Bool :=
  decide (hours ≤ 24) && (!high || decide (workdays ≤ 2))
--@ 2319 2320 | 指定出院协调单元而非个人时，须有获准专业人员、明确问责；即便入院后二十四小时内完成筛查，高风险者仍有识别后两个工作日上限 | .341(B)(C)、.342(D)，单元具名有照人员，工作日不当日历日，尽早要求另核
theorem teamAndTime (accountable : Bool) (workdays : Nat) :
    (team false true accountable && earlyScreen 24 workdays true) = true ↔
      accountable = true ∧ workdays ≤ 2 := by
  simp [team, earlyScreen]

def chartCopy (line signed reason retained : Bool) : Bool :=
  line && retained && (signed || reason)
--@ 2322 | 拒签出院计划记录原因含异议并保存副本可满足该项记录要求；签了字仍须保存 | .344，已设签字栏；签字证明参与与收件，不等于同意全部内容
theorem objectionInChart (signed reason : Bool) :
    (chartCopy true signed reason true = true ∧ chartCopy true signed reason false = false) ↔
      signed = true ∨ reason = true := by decide +revert

def summaryOnTime (inpatient : Bool) (lag : Nat) : Bool :=
  if inpatient then decide (lag = 0) else decide (lag ≤ 72)
--@ 2323 | 同样一份出院小结，延后不超过七十二小时但非同时发送，只过社区机构路径，不能照搬给接收入院机构 | .346(A)(3)，滞后为非负，零仅表同时；评估转介表和紧急通知另审
theorem summaryRecipient (lag : Nat) :
    (summaryOnTime false lag = true ∧ summaryOnTime true lag = false) ↔
      0 < lag ∧ lag ≤ 72 := by
  simp [summaryOnTime]
  omega

def trackingSystem (counts types monitored : Bool) : Bool := counts && types && monitored
def followup (complex noNetwork : Bool) : Bool := complex && noNetwork
--@ 2324 2325 2326 | 已有足以报告安置转介数量种类的档案及一般质量监测，对确有复杂后续需求且无非正式支持网络者仍须在随访计划中覆盖 | .347至.349，限定已安排院后服务，complex 为其他复杂需求而非多服务歧义，24小时联络只对计划指定者
theorem followupGap (complex unsupported listed : Bool) :
    (trackingSystem true true true = true ∧ followup complex unsupported = true ∧ listed = false) ↔
      complex = true ∧ unsupported = true ∧ listed = false := by decide +revert

def programScope (license approved : Bool) : Bool := license && approved
--@ 2327 2271 | 医院许可证覆盖相应场所服务仍不能取代物质使用障碍治疗项目的专门批准 | .125、.365，限医院正式项目，非个别急诊评估
theorem specialApproval (license bureau : Bool) :
    (license = true ∧ programScope license bureau = false) ↔
      license = true ∧ bureau = false := by decide +revert

def ehrKeep (elapsed : Nat) : Bool := decide (elapsed < 6)
--@ 2330 2328 | EHR 使用佐证已过六年与临床记录仍在二十年期内可并存，不能把前一时钟用于删除病历 | .375(B)(5)(b) 和 .370(A)，两种独立资料，例设报告期末与末次治疗同日，限该版保留语句，不推联邦项目沿用
theorem distinctObjects (age : Nat) :
    (ehrKeep age = false ∧ destroyContent age 30 true = false) ↔
      6 ≤ age ∧ age < 20 := by
  simp [ehrKeep, destroyContent]

def searchGift (believedDead believedNear : Bool) : Bool := believedDead || believedNear
--@ 2331 | 合理认为濒死已足以启动合理查找赠与或拒绝记录，不得等待确信死亡 | .380，合理信念外给，查找不授权取用
theorem searchBeforeDeath (dead near : Bool) :
    (searchGift dead near = true ∧ dead = false) ↔ near = true ∧ dead = false := by decide +revert

def availableConsent (one opposed : Bool) : Bool := one && !opposed
def ordinaryAutopsy (authorized complete canMeet : Bool) : Bool := authorized && complete && canMeet
--@ 2332 2334 2336 | 最高可用同顺位一人同意且表格完整，事先有同顺位反对或无法满足具体要求，任一即阻却普通院内尸检 | .382(A)、.384(A)(4)、.386(B)(C)，适格成年子女同顺位，前序各类无人可用，不涉法医程序
theorem vetoOrRequest (opposition canMeet : Bool) :
    ordinaryAutopsy (availableConsent true opposition) true canMeet = false ↔
      opposition = true ∨ canMeet = false := by decide +revert

def separatedWaiver (writing phone witnessed : Bool) : Bool := writing || (phone && witnessed)
def telephone (readEntire witness questions copied marked : Bool) : Bool :=
  readEntire && witness && questions && copied && marked
--@ 2335 2336 | 分居配偶有见证的电话明示放弃解决顺位，仍不替代次顺位电话授权所需的全程见证和副本 | .386(D)、.385，可找到配偶，无其他同级异议，电话表格逐项宣读填写、问答和标识已具，见证含全体许可
theorem twoPhoneCalls (heard copyGiven : Bool) :
    (separatedWaiver false true true = true ∧
     telephone true heard true copyGiven true = false) ↔ heard = false ∨ copyGiven = false := by decide +revert

def organConsent (official releasedWithBody useOther ordered : Bool) : Bool :=
  if official then releasedWithBody else useOther && !ordered
--@ 2332 2333 2334 | 法医路径虽排除普通尸检规则，随遗体发还的器官仍不能未经合格处置同意自行留存 | .383 保留 .384(A)(6)，对照 .382(B) 普通目的，限医院拟留存已发还器官，无其他法律命令
theorem coronerCarveBack (released : Bool) :
    (organConsent true released false false = true ∧
      organConsent false false false false = false) ↔ released = true := by decide +revert

def writtenProcess (standardized conversation documentation : Bool) : Bool :=
  standardized && conversation && documentation
--@ 2337 2335 | 允许电话授权的医院即便个案对话合格仍须书面制定如何取得及记录授权的程序 | .387 及 .385，电话标记和副本亦具备，检查制度完备性，不断言个案当然无效
theorem policyGap (records : Bool) :
    (telephone true true true true true = true ∧
      writtenProcess true true records = false) ↔ records = false := by decide +revert

def imagingUnit (stationary mobile diagnostic : Bool) : Bool := (stationary || mobile) && diagnostic
def imagingGaps (scope licensed dense notice : Bool) : Bool :=
  scope && (!licensed || (dense && !notice))
--@ 31707 2338 | 医院经营流动诊断乳腺摄影仍须专项许可，已有许可时医师认定组织致密还须另给通俗书面通知 | §5Q(a)(b)、.390，州内合格设施，许可含有效临时许可，未替代细目审查
theorem mobileLicense (license dense supplied : Bool) :
    imagingGaps (imagingUnit false true true) license dense supplied = true ↔
      license = false ∨ (dense = true ∧ supplied = false) := by decide +revert

def lossReport (weeks grams : Nat) (excluded : Bool) : Bool :=
  !excluded && decide (20 ≤ weeks ∨ 350 ≤ grams)
def lossProtocol (excluded : Bool) : Bool := !excluded
--@ 31503 2339 | 医院内非人工流产胎死，报告门槛是孕周或重量，二者均不足仍须执行遗体处置告知规程 | §202 与 .395，普通有医师在场，无暴力线索，胎死已依法确定，周和克为完成单位，非胎儿死亡证明全审
theorem lossBelowThreshold (weeks grams : Nat) (excluded : Bool) :
    (lossProtocol excluded = true ∧ lossReport weeks grams excluded = false) ↔
      excluded = false ∧ weeks < 20 ∧ grams < 350 := by
  cases excluded <;> simp [lossProtocol, lossReport]

def maternalNotice (during : Bool) (postDays : Nat) : Bool :=
  during || decide (postDays ≤ 90)
--@ 2362 | 未发生胎死报告事由仍可能有产妇死亡报告，产后第九十日仍计入，第九十一日仅凭时间不计 | .628(B)，已分娩并在其后死亡，按指南办理，不能以婴儿结局作为前提
theorem maternalBoundary (day : Nat) :
    (maternalNotice false day = true ∧ maternalNotice false (day+1) = false) ↔ day = 90 := by
  simp [maternalNotice]
  omega

def combinedRoom (area : Nat) : Bool := decide (250 ≤ area)
def postpartumRoom (area beds : Nat) : Bool :=
  if beds = 1 then decide (150 ≤ area) else decide (124*beds ≤ area)
--@ 2355 2356 2357 2358 | 新建双床普通产后室满足最低面积却达不到 LDR 分娩室及 LDRP 室门槛，整数面积仅248或249平方英尺 | .620至.623，LDRP 与 LDR 均按房计，普通产后多床按床计，只比面积，不主张两床可作 LDR
theorem roomDifference (ft : Nat) :
    (postpartumRoom ft 2 = true ∧ combinedRoom ft = false) ↔ ft = 248 ∨ ft = 249 := by
  simp [postpartumRoom, combinedRoom]
  omega

def unitCare (together isolate nursery secure : Bool) : Bool :=
  together && isolate && nursery && secure
--@ 2358 2359 2360 | 已有共同隔离能力并满足母亲全天同室要求，不消灭保留健康新生儿室及限制安全出入的要求 | .623(B)、.624(B)(D)、.626，隔离指制度涵盖此能力，非要求对所有母婴实施隔离
theorem nurseryStillNeeded (nursery secure : Bool) :
    unitCare true true nursery secure = false ↔ nursery = false ∨ secure = false := by decide +revert

def localOnly (localMode regional appropriate : Bool) : Bool :=
  localMode && appropriate && !regional
def birthingRoomMode (localMode regional : Bool) : Bool := localMode || regional
--@ 2356 2389 | 将医院 LDR 允许的局部或区域模式一概沿用到分娩中心会误放区域麻醉 | .621(B)(3) 与 .815(B)(3)，只查文本模式限制，设临床适当且两模式互斥，不推具体医疗方案
theorem regionalDifference (regional : Bool) :
    (birthingRoomMode (!regional) regional = true ∧
      localOnly (!regional) regional true = false) ↔ regional = true := by decide +revert

def roundClock (staffMidwife physician policy : Bool) : Bool :=
  (staffMidwife || physician) && policy
def parentConsult (ob pediatric neonatal : Bool) : Bool := ob && (pediatric || neonatal)
--@ 2390 2391 | 本院助产士全天待命且书面政策公开，可走一般服务安排；不能替代附属中心须有的儿科或新生儿科咨询安排 | .816、.817(B)，母院有产科及新生儿服务，妇产科已覆盖，均取具有母院权限者
theorem callNotConsult (pediatric neonatal : Bool) :
    (roundClock true false true = true ∧ parentConsult true pediatric neonatal = false) ↔
      pediatric = false ∧ neonatal = false := by decide +revert

def birthReporting (general highRisk special : Bool) : Bool :=
  general && (!highRisk || special)
--@ 2392 | 分娩中心高风险婴儿即使已完成专项报告仍须通常出生报告，反向亦然 | .818，给定指南适用的高风险个案，常规收件各机关作一组
theorem twoBirthReports (general extra : Bool) :
    (birthReporting general true extra = false ∧ (general || extra) = true) ↔
      general ≠ extra := by decide +revert

/- Satellite emergency facilities, trauma and stroke. The day of the filing is
   shared by three distinct clocks. A hearing date is an existential choice. -/
def mayOpen (file opening : Nat) (approved : Bool) : Bool :=
  decide (file + 90 ≤ opening) && approved
def publicMeeting (file ad meeting : Nat) : Prop :=
  meeting ≤ file + 60 ∧ file ≤ meeting + 60 ∧ ad + 30 ≤ meeting
--@ 2393 2394 2397 2398 | 卫星急诊满足九十日提前申请且已有书面批准时，存在合规公告和会议时序的充要条件是公告最迟申请后三十日 | .821、.822、.825、.826，仅给定一次合法公告日求可选会议日，会议限申请前后六十日，排除其余内容与程序瑕疵
theorem feasibleMeeting (file ad opening : Nat) (approved : Bool) :
    (mayOpen file opening approved = true ∧ ∃ m, publicMeeting file ad m ∧ m < opening) ↔
      file + 90 ≤ opening ∧ approved = true ∧ ad ≤ file + 30 := by
  simp only [mayOpen, Bool.and_eq_true, decide_eq_true_eq, publicMeeting]
  constructor
  · rintro ⟨⟨h, a⟩, m, ⟨u, _, v⟩, _⟩
    exact ⟨h, a, by omega⟩
  · rintro ⟨h, a, u⟩
    exact ⟨⟨h,a⟩,file+60,⟨by omega, by omega, by omega⟩,by omega⟩

def certifiedNotice (sent filed : Nat) (changed withdrawn alternatives : Bool) : Bool :=
  decide (sent ≤ filed) && (!changed || withdrawn) && alternatives
def publicPlan (roads network date : Bool) : Bool := roads && network && date
--@ 2395 2396 2399 | 卫星急诊按时挂号告知变更及替代机构，不免除宣教方案的道路标识和持续社区信息网两项 | .823、.824、.827，申请当天寄出认可的认证邮件并附副本，照护种类、救护运输级别及其他项目均已具
theorem publicCampaign (day : Nat) (roads network : Bool) :
    (certifiedNotice day day true true true = true ∧ publicPlan roads network true = false) ↔
      roads = false ∨ network = false := by
  cases roads <;> cases network <;> simp [certifiedNotice, publicPlan]

def hospitalShare (hours total : Nat) : Bool := decide (total ≤ 4*hours)
def practitioner (eligible : Bool) (years hospital total : Nat) : Bool :=
  eligible && decide (3 ≤ years) && hospitalShare hospital total
def physicianTrack (eligible : Bool) (hospital total : Nat) : Bool :=
  eligible && hospitalShare hospital total
--@ 2400 2401 2402 | 年工作量不能被四整除时向下取整会使三类卫星人员都不足25%，即使只有一小时余数亦须再满一小时 | .828至.830，年工时为整数，医院急诊服务时间为法定种类，医师资质、执业护士或助理全职三年、护士三年及各类认证均另行满足
theorem roundTowardCare (k : Nat) :
    physicianTrack true k (4*k+1) = false ∧ practitioner true 3 k (4*k+1) = false ∧
    practitioner true 3 (k+1) (4*k+1) = true ∧ physicianTrack true (k+1) (4*k+1) = true := by
  simp [physicianTrack, practitioner, hospitalShare]
  omega

def oversight (supervised validated conference : Bool) : Bool :=
  supervised && validated && conference
def reviewDue (known ambulance transfer : Bool) (hours : Nat) : Bool :=
  (known && decide (hours ≤ 72)) || ambulance || transfer
def quarterlyEntry (quarter hours : Nat) (known : Bool) : Bool :=
  decide (1 ≤ quarter ∧ quarter ≤ 8 ∧ hours ≤ 72) && known
--@ 2405 2408 | 单纯后来住院者在七十二小时内且为卫星急诊所知，首两年季度报告和质量筛查都计入，第二年后仍须质量筛查 | .833(2)、.836(C)，完整营业季度从1计，步入后未直接转院且未死亡；超出此报告窗口不排除其他报告
theorem afterEightQuarters (q h : Nat) (first : 1 ≤ q) (known : Bool) :
    (reviewDue known false false h = true ∧ quarterlyEntry q h known = false) ↔
      known = true ∧ h ≤ 72 ∧ 8 < q := by
  cases known <;> simp [reviewDue, quarterlyEntry, first] <;> omega

--@ 2404 2405 | 所有救护车送抵者都入卫星质量筛查，即使后续住院未知；医疗主任监督核验还须包含死亡与发病病例会议 | .832 和 .833(5)，院前质量程序和个案筛查并行，未将病例会议设为每例必开
theorem ambulanceReview (meeting : Bool) (hours : Nat) :
    (reviewDue false true false hours = true ∧ oversight true true meeting = false) ↔
       meeting = false := by
  simp [reviewDue, oversight]

def turnaround (laboratory consultation : Nat) : Bool :=
  decide (laboratory < 60 ∧ consultation ≤ 30)
--@ 2406 2407 | 同用不超过来检验两项服务能力，恰误放检验结果等满一小时且会诊不超过三十分钟的情形 | .834(B)、.835(C)，两段分别计整分钟，基本现场检验严格少于一小时，会诊从决定有必要起
theorem lessThanVersusWithin (lab consult : Nat) :
    ((lab ≤ 60 ∧ consult ≤ 30) ∧ turnaround lab consult = false) ↔
      lab = 60 ∧ consult ≤ 30 := by
  simp [turnaround]
  omega

def diversion (web current delegated agreement : Bool) : Bool :=
  web && current && (!delegated || agreement)
def radio (first second : Bool) : Prop := ∀ index : Bool, (if index then first else second) = true
--@ 2409 2410 | 已参加部门实时网络且急诊和卫星状态更新及时，指定第三方维护仍须书面划分责任 | .840、.841，限持急诊许可医院，current 包括建议的直接相关数据
theorem outsourcing (delegated agreement : Bool) :
    diversion true true delegated agreement = false ↔ delegated = true ∧ agreement = false := by decide +revert

--@ 2403 2409 2410 | 网络分流状态实时准确不能抵销与院前提供者的任一次无线通信违反全州计划 | .831、.840和.841，设仅两次无线通信，院方自行更新，独立检验两通道
theorem twoChannels (first second : Bool) :
    (diversion true true false false = true ∧ ¬ radio first second) ↔
      first = false ∨ second = false := by
  cases first <;> cases second <;> simp [radio, diversion]

def verification (pediatric : Bool) (level : Nat) : Bool :=
  decide (1 ≤ level ∧ level ≤ if pediatric then 2 else 3)
def traumaLevel (designated reports written : Bool) : Bool :=
  designated || (reports && written)
def nameBar (publicUse designated : Bool) : Bool := publicUse && !designated
--@ 2412 | ACS同级认证在成人路径有效而不在儿科路径的唯一等级是三级 | .851(A)，单一路径，登记、转诊协议、会诊和其他标准另审
theorem pediatricTrauma (level : Nat) :
    (verification false level = true ∧ verification true level = false) ↔ level = 3 := by
  simp [verification]
  omega

--@ 2411 2413 2414 | 非指定医院满足急诊创伤服务的数据和书面转院要求，仍不得在公众标识自称创伤中心 | .850、.852、.853，按具体数据集已合规为输入，保留.852对.851(D)的交叉编号问题，非急诊许可充分条件
theorem notATitle (reports written use : Bool) :
    (traumaLevel false reports written = true ∧ nameBar use false = true) ↔
      reports = true ∧ written = true ∧ use = true := by decide +revert

def changeNotice (change loss : Bool) (council department : Nat) : Bool :=
  !(change || loss) || decide (90 ≤ council ∧ 90 ≤ department)
--@ 2415 | 计划改变 ACS 认证级别即使不失指定，两处通知中较晚的一处决定是否达到提前九十日 | .854，区域急救委员会与卫生部，按至少九十日读法，提前量自拟生效日反算
theorem bothRecipients (a b : Nat) :
    changeNotice true false a b = true ↔ 90 ≤ min a b := by
  simp [changeNotice]
  omega

def expertise (courses credits : Nat) : Bool :=
  decide (2 ≤ courses ∧ 8 ≤ credits)
def strokeReady (year : Nat) (ed satellite : Bool) : Bool :=
  decide (2026 ≤ year) && (ed || satellite)
def careAgreement (primary endovascular transfer communication : Bool) : Bool :=
  (primary || endovascular) && transfer && communication
--@ 2281 | 无卒中专科培训及其他获批替代条件时，年会议次数再多也不能把同一类条件重复计数替代八个学分 | .1401 Acute Stroke Expertise，两个不同类别，会议按合格课程或会议次数计
theorem differentQualifications (courses credits : Nat) (many : 2 ≤ courses) :
    expertise courses credits = false ↔ credits < 8 := by
  simp [expertise, many]

--@ 2282 2283 | 自2026年起仅卫星急诊就触发最低卒中准备，书面协调协议可选服务区内两种伙伴，远程会诊不能代替转送通信条款 | .1402、.1403(C)，伙伴须具相应指定能力，transfer 包含运送接收，限协议要件
theorem readyAtSatellite (primary vascular transfer communication : Bool) :
    (strokeReady 2026 false true = true ∧
      careAgreement primary vascular transfer communication = true) ↔
      (primary = true ∨ vascular = true) ∧ transfer = true ∧ communication = true := by decide +revert

def vascularDesignation (thrombectomy comprehensive continuous certification : Bool) : Bool :=
  (thrombectomy || comprehensive) && continuous && certification
def redesignate (renew submitted current : Bool) : Bool :=
  !renew || (submitted && current)
--@ 2284 2285 | 有综合卒中中心认证及全天能力，续医院许可证时仍须重申指定并附当前认证函 | .1404(A)(C)、.1405(B)，限已获血管内能力指定、全国认可认证及标准符合，额外指南另核
theorem renewalLetter (submitted current : Bool) :
    (vascularDesignation false true true true = true ∧
      redesignate true submitted current = false) ↔ submitted = false ∨ current = false := by decide +revert

def strokeAssurance (collect analyze report : Bool) : Bool := collect && analyze && report
def education (ed ems community : Bool) : Bool := ed && ems && community
--@ 2286 2287 2288 | 初级卒中服务医院即使收集并提交数据且培训院内急诊人员，遗漏分析、急救系统培训或社区教育仍有缺口 | .1406至.1408，限指定初级卒中服务，其他相关人员培训与项目要求预设成立
theorem distinctAudiences (analysis ems publicInfo : Bool) :
    (strokeAssurance true analysis true && education true ems publicInfo) = false ↔
      analysis = false ∨ ems = false ∨ publicInfo = false := by decide +revert

/- Long-term care. A denial, a protected causal ground, and an exception
   are independent facts. A protected trait alone is never the ground input. -/
def sharedCapacity (people : Nat) (request space approved : Bool) : Bool :=
  decide (people ≤ 14) && request && space && approved
def deniedByBias (denied actualMotive perceivedMotive exceptionApplies : Bool) : Bool :=
  denied && (actualMotive || perceivedMotive) && !exceptionApplies
def roomScreen (left right : Bool) : Bool :=
  !deniedByBias (left != right) false true false
def capacityOnly (left right : Bool) : Bool :=
  let inRoomOne := (if left then 1 else 0) + (if right then 1 else 0)
  decide (inRoomOne ≤ 2 ∧ 2 - inRoomOne ≤ 2)
--@ 31795 31808 | 具备共同居住条件的二名住民请求同住，若给定一切拆分均因被感知的受保护属性而部分拒绝，则各人可住两室任一，联合审查排除恰两种拆分 | §72(d)(1)、§72GG(b)(ii)(c)，新建小型护理单元，二房条件相同且各可容二人，否决原因是额外给定事实，未由分房反推歧视
theorem sharedRoomProjection :
    sharedCapacity 2 true true true = true ∧
    (∀ r s : Bool, capacityOnly r s = true) ∧
    (∀ r : Bool, (∃ s, roomScreen r s = true) ∧ (∃ s, roomScreen s r = true)) ∧
    (∀ r s : Bool, roomScreen r s = false ↔ r ≠ s) := by
  decide

--@ 31795 31808 | 即使允许共享，单元已有十四人时再引入一人越过总容量；缺房中立拒绝与因感知属性部分拒绝由不同谓词检验 | §72(d) 新建小型单元，既有住民与新住民分开；§72GG(b)(ii) 不将实际空间限制自动作为(c)临床例外
theorem neutralRefusal (n : Nat) (full : 14 ≤ n) :
    sharedCapacity (n+1) true true true = false ∧
    deniedByBias true false false false = false ∧
    deniedByBias true false true false = true := by
  simp [sharedCapacity, deniedByBias]
  omega

def narrowerBar (cause other exceptionApplies : Bool) : Bool :=
  cause && !other && !exceptionApplies
--@ 31808 | 对已经拒绝入院的事实，若误须唯一受保护动机，则漏掉同时含受保护和其他动机且无适用例外的情形 | §72GG(b)(i)(c)，actualMotive 指受实际属性驱动，另设无感知路径。例外逐要求限于合理临床判断不兼容或所引规则不一致的范围
theorem partMotive (protectedReason other exceptionApplies : Bool) :
    (deniedByBias true protectedReason false exceptionApplies = true ∧
      narrowerBar protectedReason other exceptionApplies = false) ↔
      protectedReason = true ∧ other = true ∧ exceptionApplies = false := by decide +revert

def trainingDue (newHire equivalent documented : Bool) (lookbackMonths : Nat) : Bool :=
  newHire && !(equivalent && documented && decide (lookbackMonths ≤ 24))
--@ 31808 | 新入职人员仅能证明曾受同等培训仍不足，距今逾两年或未向机构交证明就不走首年培训豁免 | §72GG(j)(1)(4)，以整月周年比较且取两年端点可计入，独立于每两年培训及 St.2024 c.197 §33 过渡安排
theorem trainingRecords (months : Nat) (documentation : Bool) :
    trainingDue true true documentation months = true ↔
      documentation = false ∨ 24 < months := by
  cases documentation <;> simp [trainingDue]

def residentNotice (packet receipt biasNotice : Bool) : Bool :=
  packet && receipt && biasNotice
--@ 31797 31808 | 护理院入院法令指南即使已有签收记录也不能替代随附的反歧视及投诉通知 | §72AA 和 §72GG(d)，限两条明确交集的护理院，新住民本人签收，通知含申诉专员现行联系方式
theorem twoDocuments (signed notice : Bool) :
    residentNotice true signed notice = false ↔ signed = false ∨ notice = false := by decide +revert

def staffPrivacy (direct authorized part full : Bool) : Bool :=
  !direct && !authorized && (part || full)
--@ 31808 | 非直接照护人员在个人护理时仅因住民部分未着衣也受在场限制，明示授权方能排除此项禁令 | §72GG(f)，住民或有权代表授权，排除(c)的具体不兼容，非推定允许其他人在场
theorem privacyEvenPartial (authorized : Bool) :
    staffPrivacy false authorized true false = true ↔ authorized = false := by decide +revert

def careHome (ambulatory routineNeed : Bool) (n : Nat) : Bool :=
  ambulatory && !routineNeed && decide (4 ≤ n)
def medicationGate (facility scheduled written stored : Bool) : Bool :=
  !(facility && scheduled) || (written && stored)
--@ 31789 31798 | 按照顾可独行老人设立且达四人规模的休养院也受列名精神药物事前书面同意与病历留存要求约束 | §71(a)、§72BB，自身满足 rest home 目的要件，无常规专业护理需要；同意含有权签署、核准表与用途剂量已知影响
theorem restHomeConsent (n : Nat) (paper chart : Bool) :
    medicationGate (careHome true false n) true paper chart = false ↔
      4 ≤ n ∧ (paper = false ∨ chart = false) := by
  cases paper <;> cases chart <;> simp [medicationGate, careHome]

def fundHandling (requested agreed fiduciary : Bool) : Bool :=
  requested && agreed || fiduciary
--@ 31791 | 管理员本人为受托人时即使没有另行请求和同意仍须将住民资金存入适格有息账户 | 第71A 1/2节，限第71节持证机构，另一请求路径包括本人或其受托人，利息分配另审
theorem fiduciaryPath (req agree : Bool) :
    (fundHandling req agree true = true ∧ fundHandling req agree false = false) ↔
      req = false ∨ agree = false := by decide +revert

def veteransInspection (emergency : Bool) (annualCount maxGap : Nat) : Bool :=
  decide (2 ≤ annualCount) && (!emergency || decide (maxGap ≤ 30))
--@ 31792 | 满足每年两次仍可能在持续宣布紧急运行时违反每三十日至少一次的频率 | 第71A 3/4节，州营退伍军人之家，假定完整年度紧急运行，maxGap 含边界在内，未计部门更频要求
theorem inspectionRhythm (count gap : Nat) :
    (veteransInspection false count gap = true ∧ veteransInspection true count gap = false) ↔
       2 ≤ count ∧ 30 < gap := by
  simp [veteransInspection]
  omega

def nonspecialTraining (advertises direct activities supervisor : Bool) : Bool :=
  !advertises && (direct || activities || supervisor)
--@ 31794 | 不标榜专门失智护理的第71节持证机构也须给活动主管及一线主管失智专项培训，不能只筛直接护理员 | §71C(c)，仅非宣传机构路径，宣传机构另适用(a)(b)，未推其免训
theorem beyondDirectStaff (direct activities supervisor : Bool) :
    (nonspecialTraining false direct activities supervisor = true ∧ direct = false) ↔
      direct = false ∧ (activities = true ∨ supervisor = true) := by decide +revert

def lighting (backup corridor bedroom : Nat) : Bool :=
  decide (90 ≤ backup ∧ 5 ≤ corridor ∧ 1 ≤ bedroom)
def switchAccess (always reachable : Bool) : Bool := always || reachable
--@ 31799 | 夜间走廊五、病室一英尺烛光且备用照明九十分钟时，灯非持续开启的病区仍要轮椅使用者可触及开关 | §72C，已满足其他照明条件且无额外备用时长，按整数英尺烛光和分钟
theorem accessibleLight (minutes : Nat) (always : Bool) :
    (lighting minutes 5 1 && switchAccess always false) = true ↔
      90 ≤ minutes ∧ always = true := by
  simp [lighting, switchAccess]

def outbreakReview (annual material : Bool) (elapsed : Nat) : Bool :=
  annual && (!material || decide (elapsed ≤ 30))
--@ 31800 | 年度审查与实质变更后三十日内提交更新同时存在；(b)(c)重复表述不会延成六十日 | §72CC，同一次变更，同一设施，elapsed 自变更至提交，部门复核另行
theorem repeatedDeadline (delay : Nat) :
    ((outbreakReview true true delay && outbreakReview true true delay) = false ∧ delay ≤ 60) ↔
      30 < delay ∧ delay ≤ 60 := by
  simp [outbreakReview]

def phoneGaps (privacy chair amplified deferred : Bool) : Bool :=
  !deferred && !(privacy && chair && amplified)
--@ 31801 | 确有困难但无有效延期豁免，电话虽私密可供轮椅者使用仍须扩音 | §72D，困难认定与规则下实际给予延期或豁免分开
theorem accessiblePhone (granted amplified : Bool) :
    phoneGaps true true amplified granted = true ↔ granted = false ∧ amplified = false := by decide +revert

def interactiveTraining (interactive annualLeadership trends : Bool) : Bool :=
  interactive && annualLeadership && trends
--@ 31802 | 许可认证年度主管培训已开设，仍须互动形式及工作人员高频缺陷趋势培训，不能以可选的主题代替 | §72DD(a)(b)，trends 含符合条文频次，不在此解释 biannual
theorem requiredTopics (interactive trends : Bool) :
    interactiveTraining interactive true trends = false ↔
      interactive = false ∨ trends = false := by decide +revert

def withoutOpportunity (danger severe repeatOffense : Bool) : Bool :=
  danger || severe || repeatOffense
def correctionCause (failed diligent goodFaith : Bool) : Bool :=
  failed && !(diligent && goodFaith)
--@ 31803 | 同类第二次违反可保留不先给正式纠正机会的执法路径，即使另一个逾期事由因无疏忽及善意尝试而不成立 | §72E(b)(d)，复犯限连续十二个完整月内同类第二次，限两款可并行评估的已有纠正日案件，抗辩须被认可
theorem alternativeEnforcement (second diligent goodFaith : Bool) :
    (withoutOpportunity false false second = true ∧
      correctionCause true diligent goodFaith = false) ↔
      second = true ∧ diligent = true ∧ goodFaith = true := by decide +revert

def communicationGrant (request cms funds : Bool) : Bool := request && cms && funds
--@ 31804 | 居民沟通辅助技术有申请且有联邦民事罚款资金，仍须联邦 CMS 批准才可用该来源 | §72EE(b)，仅联邦罚款资金分支，获准仍属裁量，未推其他来源同受限制
theorem cmsApproval (funds approval : Bool) :
    (communicationGrant true true funds = true ∧ communicationGrant true approval funds = false) ↔
      funds = true ∧ approval = false := by decide +revert

def aggregate (count : Nat) (owned operated : Bool) : Bool :=
  decide (2 ≤ count) && owned && operated
--@ 31806 | 多家技术护理机构只属同一所有人而非由其共同运营时，不能单由所有触发本条合并分析要求 | §72FF(a)，保留年度机构级和行业级分析，未断言不得另作合并
theorem ownerAndOperator (n : Nat) (operated : Bool) :
    (aggregate n true true = true ∧ aggregate n true operated = false) ↔
      2 ≤ n ∧ operated = false := by
  cases operated <;> simp [aggregate]

/- Report flow and confidentiality. Distinguish a good-faith reporting safe
   harbor from the contents of the report and from disclosure of identities. -/
def wrongfulUse (temporary permanent consent : Bool) : Bool :=
  (temporary || permanent) && !consent
def reportComplete (immediate oral : Bool) (writtenHours : Nat) : Bool :=
  immediate && (!oral || decide (writtenHours ≤ 48))
--@ 31805 31807 | 未经同意故意临时挪用也可触发强制报告；即时口头报告仍须四十八小时内书面跟进，直接电子报告不同 | §72F、§72G，适格有偿护理人员有合理理由怀疑，收件为卫生部，电子或传真初报本身即书面，未解内部汇报流程
theorem temporaryUse (hours : Nat) :
    (wrongfulUse true false false = true ∧ reportComplete true false hours = true ∧
     reportComplete true true hours = false) ↔ 48 < hours := by
  simp [wrongfulUse, reportComplete]

def treatmentException (prescribed doctor applicableCourt : Bool) : Bool :=
  prescribed && (doctor || applicableCourt)
--@ 2843 31805 | 已满足潜在伤害判断时，遵处方治疗的具体用法仍须有医嘱或适用的法院授权才走规章该项排除 | 155.003 Mistreatment(2)(b) 与 §72F，限该项，不将规章自动作为成文法免责；不涉(a)(c)
theorem prescribedAuthority (doctor court : Bool) :
    (treatmentException true doctor court = true ∧
      treatmentException false doctor court = false) ↔ doctor = true ∨ court = true := by decide +revert

def reporterContents (ageKnown ageGiven contact : Bool) : Bool :=
  (!ageKnown || ageGiven) && contact
--@ 2845 31807 | 书面报告人不知受害人年龄可省该项，不免除报告人联系方式 | §72G、155.005(B)(F)，限两项内容，联系方式包括姓名地址电话和联络地点
theorem ageUnknown (known contact : Bool) :
    reporterContents known false contact = true ↔ known = false ∧ contact = true := by decide +revert

def identityBar (staff statutory priorWritten : Bool) : Bool :=
  !staff && !statutory && !priorWritten
def shield (goodFaith report : Bool) : Bool := goodFaith && report
--@ 2846 31807 | 善意报告有报告行为本身的免责，仍不得据此自行向外部人披露报告人身份 | 155.006(A)(B)、§72G，第三人非授权机关，无法定另命，书面同意来自受影响人
theorem shieldNotDisclosure (good permission : Bool) :
    (shield good true = true ∧ identityBar false false permission = true) ↔
      good = true ∧ permission = false := by decide +revert

def notifyBoard (professional harmFinding omission : Bool) : Bool :=
  professional && (harmFinding || omission)
def notifyAttorney (harmFinding omission : Bool) : Bool := harmFinding || omission
--@ 2847 2852 31813 | 已认定持证强制报告人应报未报，即使无其直接加害认定，仍触发注册委员会及检察长通知 | 155.007 与 .012(A)(B)、§72L，已调查、有合理怀疑且确实未报，区分机关通知与之后纪律决定
theorem omittedReport (harm omission : Bool) :
    (notifyBoard true harm omission = true ∧ notifyAttorney harm omission = true ∧ harm = false) ↔
      harm = false ∧ omission = true := by decide +revert

def healthClock (danger : Bool) (hours days : Nat) : Bool :=
  if danger then decide (hours ≤ 24) else decide (days ≤ 7)
--@ 2848 31809 | 同时收到口头和书面报告，若存在进一步虐待的即时危险，在七日内仍可能错过二十四小时调查期 | §72H(2)、.008(A)，拨款到位，排除单独 mistreatment 类和先口头后书面起算争点，小时与日输入同一实际区间
theorem dangerClock (hours days : Nat) :
    (healthClock false hours days = true ∧ healthClock true hours days = false) ↔
       days ≤ 7 ∧ 24 < hours := by
  simp [healthClock]

def finalReport (consent approval order : Bool) : Bool := consent || approval || order
def pendingInfo (written pending : Bool) : Bool := written && pending
--@ 2849 31810 | 外部公众书面请求可取得进行中调查的进度信息，不能借该请求取得结案报告 | §72I、.009(A)(B)，无另行资格，比较先后阶段；结案披露途径为书面知情同意、书面批准或有权法院命令，非调查工作底稿
theorem statusOnly (consent approval order : Bool) :
    (pendingInfo true true = true ∧ finalReport consent approval order = false) ↔
      consent = false ∧ approval = false ∧ order = false := by decide +revert

def preventionPolicy (prior review temp volunteer : Bool) : Bool :=
  prior && review && temp && volunteer
--@ 2850 | 申请前已由跨专业团队制定制度并年度复核，遗漏临时人员或志愿者培训与胜任评估仍不完整 | .010(A)，正式人员已满足，按各自职责要求
theorem includeVolunteers (annual temp volunteer : Bool) :
    (annual = true ∧ preventionPolicy true annual temp volunteer = false) ↔
      annual = true ∧ (temp = false ∨ volunteer = false) := by decide +revert

def revisedPlan (first amended : Nat) : Bool :=
  decide (first ≤ 10 ∧ amended ≤ 5)
--@ 2851 2265 | 长期护理虐待调查整改从收件而非发件起十日；医院执照路径从发件起十日，另遇驳回重交期限为收驳回后五日 | .011(B) 与 130.113，比较相同日程下两类不同检查，不主张同次检查适用两条，无延期或节假日差异
theorem twoCorrectionClocks (mail wait revised : Nat) :
    (revisedPlan wait revised = true ∧ correctionLate 0 (mail+wait) = true) ↔
      wait ≤ 10 ∧ revised ≤ 5 ∧ 10 < mail + wait := by
  simp [revisedPlan, correctionLate, and_assoc]

inductive Injury where | none | ordinary | severeOrSexual | fatal
def statutoryCap : Injury → Nat
  | .none => 25000
  | .ordinary => 50000
  | .severeOrSexual => 100000
  | .fatal => 250000
def regulatoryCeiling (dollars : Nat) : Bool := decide (dollars ≤ 2500)
def statutoryCeiling (tier : Injury) (dollars : Nat) : Bool := decide (dollars ≤ statutoryCap tier)
--@ 31812 2852 | 就同一无伤害挪用，规章金额上限测试拒绝而修订后成文法上限测试不拒绝的区间恰为大于2500至25000美元 | §72K(b)、105 CMR 155.012(B)，仅检验数字上界，四档互斥输入；未推两者同时管同项救济、规章失效或法院必判
theorem remedyInterval (amount : Nat) :
    (statutoryCeiling .none amount = true ∧ regulatoryCeiling amount = false) ↔
      2500 < amount ∧ amount ≤ 25000 := by
  simp [statutoryCeiling, statutoryCap, regulatoryCeiling]
  omega

--@ 31812 2852 | 四个指定伤害档位均有共同可通过的正数金额，合取两个上限在任何一档都只留下较低上限 | 限同一笔非负整数美元，伤害档位已确定，仅展示两上限兼容性，不作效力或实际可得金额判断
theorem commonPositive (tier : Injury) (amount : Nat) :
    (statutoryCeiling tier 2000 = true ∧ regulatoryCeiling 2000 = true) ∧
    ((statutoryCeiling tier amount && regulatoryCeiling amount) = regulatoryCeiling amount) := by
  cases tier <;> simp [statutoryCeiling, statutoryCap, regulatoryCeiling] <;> omega

def hearingWindow (noticeBusiness requestDays hearingDays : Nat) : Bool :=
  decide (noticeBusiness ≤ 10 ∧ requestDays ≤ 30 ∧ hearingDays ≤ 120)
--@ 2842 2853 2854 | 护工不利调查后的通知、请求与完成听证三段时限不能只核后两段合计，不允许一段借用另一段余额 | .002适用范围、.013(B)(C)(E)、.014(A)，适格三类人员，前十个工作日已满足，请求当日收到，固定后两段总150日
theorem hearingNotFungible (ask finish : Nat) (sum : ask + finish = 150) :
    hearingWindow 10 ask finish = true ↔ ask = 30 ∧ finish = 120 := by
  simp [hearingWindow]
  omega

def neglectFinding (neglect demonstratedBeyondControl : Bool) : Bool :=
  neglect && !demonstratedBeyondControl
def removalGate (pastYear noPattern isolated : Bool) : Bool := pastYear && noPattern && isolated
--@ 2854 31811 | 已证明疏忽由控制范围外因素导致时不得作此认定；既往另案一年后申请移除仍须无行为模式且单次 | §72J 与 .014(D)(G)，区分形成认定前的抗辩与已登记疏忽项目申请，不等于必然删除
theorem differentStages (pattern single : Bool) :
    (neglectFinding true true = false ∧ removalGate true (!pattern) single = false) ↔
      pattern = true ∨ single = false := by decide +revert

def agreedSanction (agreed breach : Bool) : Bool × Bool := (agreed, agreed && breach)
--@ 2855 | 同意替代性暂停或考验时即放弃听证，只有又被认定违反条件才走按已裁决报告路径 | .015(B)，只测这一路径，不等于此前无任何登记
theorem acceptanceBeforeBreach (accepted violation : Bool) :
    (agreedSanction accepted violation = (true,false) ↔ accepted = true ∧ violation = false) ∧
    ((agreedSanction accepted violation).2 = true → (agreedSanction accepted violation).1 = true) := by decide +revert

def statutoryAide (rest listed : Bool) : Bool := rest || listed
def regulatoryAide (rest listed trained : Bool) (months : Nat) : Bool :=
  rest || decide (months ≤ 4) || (trained && listed)
--@ 31811 2856 | 非休养院使用未列册护工，若只看规章超过四个月的限制会漏掉成文法未设该宽限的前四个月 | §72J 与 .016(B)，受雇且时长外给，以已满整月日期对比，未主张规章授权，另有培训、查询、暂停与联邦规则
theorem noRegistryGrace (months : Nat) (trained : Bool) :
    (statutoryAide false false = false ∧ regulatoryAide false false trained months = true) ↔
       months ≤ 4 := by
  simp [statutoryAide, regulatoryAide]

def historyImmunity (asked employed allegedProvedFalse knowledge : Bool) : Bool :=
  asked && employed && !(allegedProvedFalse && knowledge)
--@ 31814 | 依请求提供现任或前雇员经历证明，资料已被指称且证明虚假仍须证明明知虚假才排除此项免责 | §72L 1/2，适格机构、具名对象且内容限雇用史，排除免责不推定已构成赔偿责任
theorem knowinglyFalse (falseProven knows : Bool) :
    historyImmunity true true falseProven knows = false ↔
      falseProven = true ∧ knows = true := by decide +revert

/- Hospital liens. All parties, notice contents and certified mailing methods
   not varied here are assumed correct. Monetary amounts are integral cents. -/
def lien (workersComp : Bool) (charge notice settlement : Nat) : Bool :=
  !workersComp && decide (charge ≤ settlement ∧ notice < settlement)
def lienRecovery (valid received : Bool) (reasonable ward net : Nat) : Nat :=
  if valid && received then min reasonable (min ward net) else 0
--@ 31780 31781 31782 | 已满足留置权通知并实际收到的付款人，对同一笔医院费用承担的该项金额受合理必要费、普通病房价及实付净额三个上界共同约束 | §§70A至70C，非工伤、费用在和解前、全部法定受件人已按规定寄送、无清偿或失权、律师优先已扣净，限单一权利及一年内请求
theorem threeCaps (reasonable ward net request fee posted settled : Nat)
    (early : fee < settled) (sent : posted < settled) :
    request ≤ lienRecovery (lien false fee posted settled) true reasonable ward net ↔
      request ≤ reasonable ∧ request ≤ ward ∧ request ≤ net := by
  simp [lien, Nat.le_of_lt early, sent, lienRecovery]
  omega

def invoiceDeadline (received discharged : Nat) : Nat := max received discharged + 10
def survives (received discharged furnished : Nat) : Bool :=
  decide (furnished ≤ invoiceDeadline received discharged)
--@ 31781 31782 31783 | 合格通知受件人在病人出院前请求认证明细，错从收件日统一起十日会提前消灭留置权及相关付款人责任 | §70D 认证邮件附回执要求，已有效留置，认证明细内容齐全，取日指标且先收件后出院，无其他消灭事由
theorem dischargeDefersLoss (received discharged furnished : Nat)
    (before : received < discharged) :
    (survives received discharged furnished = true ∧
      survives received received furnished = false) ↔
      received + 10 < furnished ∧ furnished ≤ discharged + 10 := by
  simp [survives, invoiceDeadline]
  omega

--@ 31780 31781 31782 31783 | 在同一已获赔案件中，通知迟至和解当日或合格明细逾期，均能使该项付款人责任降为零 | §70A至70D，非工伤，付款人已收件，普通病房价100、合理费120、净额90，第32日出院第33日收请求，和解日为30，付款在此后且明细请求方受通知在先
theorem independentLienFailures (sent furnished : Nat) :
    lienRecovery (lien false 1 sent 30 && survives 33 32 furnished) true 120 100 90 = 0 ↔
      30 ≤ sent ∨ 43 < furnished := by
  simp [lienRecovery, lien, survives, invoiceDeadline]
  omega

def crisis (danger naturalOnly beyond remedy : Bool) : Bool :=
  danger && !(naturalOnly && beyond && remedy)
def immediateReceiver (sworn grounds necessary : Bool) : Bool := sworn && grounds && necessary
--@ 31815 31816 | 仅以灾害紧急情形为接管理由时，不可控自然灾害且已采取适当补救会排除；缺补救仍须证实危险及即时接管必要性 | §§72M、72N，唯一事由，自然灾害为唯一原因且超控制，宣誓材料充分，danger 为迫近死亡或严重身体伤害
theorem emergencyExclusionReceiver (danger remedial necessity : Bool) :
    immediateReceiver true (crisis danger true true remedial) necessity = true ↔
      danger = true ∧ remedial = false ∧ necessity = true := by decide +revert

def residentStanding (rejected noAction : Bool) (elapsedDays : Nat) : Bool :=
  rejected || (noAction && decide (5 < elapsedDays))
--@ 31816 | 住民先向部门或检察长请愿被拒，可不待五日期满；若仅沉默须先经过完整五日 | §72N，elapsedDays 为请愿次日起第几日，沉默分支至第六日仍无行动，其他诉权及送达另审
theorem petitionRefused (rejected : Bool) :
    (residentStanding rejected true 2 = true ∧ residentStanding false true 6 = true) ↔
      rejected = true := by decide +revert

def repairs (closure danger qualify : Bool) : Bool := danger || (!closure && qualify)
--@ 31817 | 仅为最低限度维持项目参与且不涉及健康危险的重大维修，在批准关闭前后所列权限范围不同 | §72O，合理性、法院权限已满足，关闭决议明确，区分范围与有义务实施，不评贷款
theorem closureNarrows (danger qualify : Bool) :
    (repairs false danger qualify = true ∧ repairs true danger qualify = false) ↔
      danger = false ∧ qualify = true := by decide +revert

def rentSchedule (application notice hearingDate : Nat) : Prop :=
  application ≤ hearingDate ∧ hearingDate ≤ application+15 ∧ notice+10 ≤ hearingDate
--@ 31818 | 可避让租约但继续运营必需的财产，若申请后才发利害人通知，能同时满足十五日内听证和提前十日通知当且仅当最迟第五日通知 | §72P，法院已认定、接管人实际占有且须申请，日按实际间隔，不涉及通知异议
theorem rentalHearing (file notice : Nat) (ordered : file ≤ notice) :
    (∃ h, rentSchedule file notice h) ↔ notice ≤ file+5 := by
  constructor
  · rintro ⟨h, _, due, sent⟩
    omega
  · intro early
    exact ⟨notice+10, by omega, by omega, Nat.le_refl _⟩

def commonwealthPriority (expenditure fraud ownership control common : Bool) : Bool :=
  expenditure && (fraud || ownership || control || common)
--@ 31817 31819 | 为第72O节重大维修已有州支出，抵押权人无欺诈也可能因所有权、显著控制或共同控制而被州留置权优先 | §72Q，已依法备案且房屋为法定标的，欺诈分支含阻碍债权，未推其他抵押权当然优先
theorem insiderPriority (owner control common : Bool) :
    commonwealthPriority true false owner control common = true ↔
      owner = true ∨ control = true ∨ common = true := by decide +revert

def formerReturn (licensed pending restitution paid assumes security : Bool) : Bool :=
  licensed && !pending && restitution && (paid || (assumes && security))
def orderLicense (appointment now termination : Nat) : Bool :=
  decide (appointment ≤ now ∧ now < termination)
--@ 31820 31822 | 接管令在接管期间有许可效力，不能作为交回原持证人时的继续许可；已处理补偿且承债未清偿时还须充分担保 | §72R 首次交回路径及 §72T，排除另行保证金和关闭，假定全部补偿返还且无待决拒撤停程序
theorem postReceiver (license security : Bool) :
    (orderLicense 2 8 9 = true ∧ orderLicense 2 9 9 = false ∧
     formerReturn license false true false true security = true) ↔
      license = true ∧ security = true := by decide +revert

def sueReceiver (leave gross intent : Bool) : Bool × Bool := (leave, gross || intent)
--@ 31821 | 即使重大过失或故意不当使接管人进入个人责任范围，起诉仍有先获法院许可要求 | §72S，责任事实另行证明，普通情形官方身份和接管财产清偿另审
theorem leaveFirst (gross intentional : Bool) :
    sueReceiver false gross intentional = (false,true) ↔
      gross = true ∨ intentional = true := by decide +revert

def lockedAccess (locked resident master : Bool) : Bool :=
  !locked || (resident && master)
--@ 31824 | 若以带锁抽屉落实私人储存，住民钥匙和管理者或指定人总钥匙两者均要，提供总钥匙不取代住民个人进入 | §72V，限定抽屉方案，其他安全存储路径另计
theorem residentKey (resident master : Bool) :
    (lockedAccess true resident master = false ∧ master = true) ↔
      resident = false ∧ master = true := by decide +revert

def tobaccoBar (employee careArea : Bool) : Bool := employee && careArea
def commonSpaces (lobby cafeteria conference lounge : Bool) : Bool :=
  lobby && cafeteria && conference && lounge
--@ 31827 | 即便四类公共场所划好禁烟区，员工在不属这四类地点的患者照护区使用烟草仍受禁止 | §72X，公私护理院，烟草定义外给，不推其他区允许吸烟
theorem beyondLobby (employee : Bool) :
    (commonSpaces true true true true = true ∧ tobaccoBar employee true = true) ↔
      employee = true := by decide +revert

def pool (forHire ownOnly : Bool) : Bool := forHire && !ownOnly
def locationGap (locations registered : Nat) : Bool := decide (registered < locations)
--@ 31828 | 营业性临时医护派遣机构只登记一处在多营业点时不足，单独只提供本人服务者不入该登记路径 | §72Y，场所均独立，服务对象符合设施定义，未评支付费率
theorem separateLocations (sites : Nat) (self : Bool) :
    (pool true self && locationGap sites 1) = true ↔
      self = false ∧ 2 ≤ sites := by
  cases self <;> simp [pool, locationGap] <;> omega

def familyCouncil (residents : Nat) (staff invited : Bool) : Bool :=
  decide (2 ≤ residents) && (!staff || invited)
def responseMissing (written complaintAnswered : Bool) (workdays : Nat) : Bool :=
  written && !(complaintAnswered && decide (workdays ≤ 5))
--@ 31829 | 两名不同住民的家属会议邀请员工出席仍可成立，书面请求答复不得超过五个工作日 | §72Z(b)(g)(j)，只邀请列席且保留私议机会，限技术护理或中间照护机构，回答须书面
theorem invitedStaff (invite : Bool) (days : Nat) :
    (familyCouncil 2 true invite = true ∧ responseMissing true true days = true) ↔
      invite = true ∧ 5 < days := by
  simp [familyCouncil, responseMissing]

def dailyOffenses (correctBy lastFailure : Nat) : Nat := lastFailure - correctBy
--@ 31830 | 书面责令纠正后持续不履行，逐日独立违章次数从纠正日次日开始而非从命令日或截止日开始 | §73(b)，限可纠正规章违反，lastFailure 为仍未履行的最后一日，另一次基础违法不含在内
theorem afterDeadline (due extra : Nat) :
    dailyOffenses due (due + extra) = extra ∧
      dailyOffenses due due = 0 := by
  unfold dailyOffenses
  omega

/- Facility scope, training, and resident access. -/
def admission (need capacity appliedEqually evaluated written : Bool) : Bool :=
  need && capacity && appliedEqually && evaluated && written
--@ 2724 31808 | 同样评估后机构转来的申请人确因设施能力不足且无受保护动机而未录取，不满足本项歧视动机门槛；有偏见时须另问(c) | .003(A)(B)、§72GG(b)(i)(c)，只比入院必要条件与动机条款，不将能力不足推为普遍抗辩
theorem genuineCapacity (care bias conflict : Bool) :
    (admission true care true true true = false ∧
     deniedByBias true bias false conflict = false) ↔
      care = false ∧ (bias = false ∨ conflict = true) := by decide +revert

def literature (department equivalent timely suitable : Bool) : Bool :=
  (department || equivalent) && timely && suitable
--@ 2751 2752 | 主诊认为讨论合乎愿望及情境时，非终末期住民仍可属适格对象，及时提供文化语言适当的等效手册即可满足材料路径 | 150.030(2)、.031(A)至(C)，具决定能力，等效含(B)及指南要求，非临终咨询全部义务
theorem equivalentPamphlet (timely suitable : Bool) :
    (appropriate false false true = true ∧ literature false true timely suitable = true) ↔
      timely = true ∧ suitable = true := by decide +revert

def aideCounts (classTime demonstrated performing : Bool) : Bool :=
  !classTime && demonstrated && performing
--@ 2858 2861 | 适用培训规则的长期护理住院单位，不得将课堂受训时段计为辅助人员配置；已掌握部分任务在执行该任务时另计 | 156.010、.110，只取.110正文，不用混入的后续节，排除岗前介绍及临床授课时段
theorem countedTime (demo task : Bool) :
    (aideCounts true demo task = false ∧ aideCounts false demo task = true) ↔
      demo = true ∧ task = true := by decide +revert

def courseFloor (hours : Nat) : Bool := decide (75 ≤ hours)
def statutoryFloor (hours : Nat) : Bool := decide (60 ≤ hours)
--@ 31825 2867 | 护工课程仅核最低六十小时会漏掉六十至七十四小时的不达规章者，规章达标则满足成文法最低时数 | §72W、156.300(A)，同一护工项目，假定时数口径一致、模块完整；特殊追加任务另计，不推两下限矛盾
theorem hoursStack (h : Nat) :
    ((statutoryFloor h = true ∧ courseFloor h = false) ↔ 60 ≤ h ∧ h < 75) ∧
      (courseFloor h = true → statutoryFloor h = true) := by
  simp [statutoryFloor, courseFloor]
  omega

def nonEnglishExam (trained works majority : Bool) : Bool := trained && works && majority
--@ 31825 | 非英语住民占主导机构工作的护工，在该机构受训也是本条非英语应试选择权要件 | §72W，语种由部门决定，majority 是法定 predominantly 的已决输入，不自定比例
theorem examLanguage (trained works : Bool) :
    nonEnglishExam trained works true = false ↔ trained = false ∨ works = false := by decide +revert

def providerApplication (days : Nat) : Bool := decide (60 ≤ days)
def curriculum (days : Nat) (approved : Bool) : Bool :=
  decide (8*7 ≤ days) && approved
--@ 2863 2864 2868 | 首次课程按八周提交且获批并不保证机构申请够六十日；同日提交时仅56至59日之间发生此差距 | 156.200(B)、.210(A)(C)、.310，以八周为最低提前量，课程与机构申请分开，未推允许无资质开课
theorem providerVsCourse (lead : Nat) :
    (curriculum lead true = true ∧ providerApplication lead = false) ↔
      56 ≤ lead ∧ lead < 60 := by
  simp [curriculum, providerApplication]

def primaryInstructor (nursing facility : Nat) (experience study : Bool) : Bool :=
  decide (2 ≤ nursing ∧ 1 ≤ facility) && (experience || study)
--@ 2865 | 即使具有合格教学经历及二十四接触小时课程，仍不能替代两年护理经历中一年在二或三级设施的要件 | 156.220(A)(1)(2)(a)，注册在效，无豁免，不使用咨询替代支路
theorem levelExperience (nursing facility : Nat) (total : 2 ≤ nursing) :
    primaryInstructor nursing facility true true = false ↔ facility = 0 := by
  simp [primaryInstructor, total]

def teachingRatio (students instructors : Nat) (clinical : Bool) : Bool :=
  if clinical then decide (students ≤ 10*instructors) else decide (students ≤ 25*instructors)
--@ 2866 | 同一师资配置可过课堂却过不了实操，人数区间为每师十人以上至二十五人 | 156.230(D)，限最低比例，十人端点不含
theorem twoRatios (students instructors : Nat) :
    (teachingRatio students instructors false = true ∧ teachingRatio students instructors true = false) ↔
      10*instructors < students ∧ students ≤ 25*instructors := by
  simp [teachingRatio]
  omega

def completion (passed signed issued : Bool) : Bool := passed && signed && issued
def competency (training evaluation : Bool) : Bool := training && evaluation
--@ 2866 2869 2870 | 主讲人签发的规定格式完成证可证明培训完成，不能代替部门依联邦标准另行评估胜任力 | 156.230(C)、.400、.500，测试两项过程齐备，未推签发认证
theorem certificateNotEvaluation (evalDone : Bool) :
    (completion true true true = true ∧
     competency (completion true true true) evalDone = false) ↔ evalDone = false := by decide +revert

def renewMedication (cnaCurrent training exam paid : Bool) : Bool :=
  cnaCurrent && training && exam && paid
def adverseCause (cnaExpired outside : Bool) : Bool := cnaExpired || outside
--@ 4534 4536 4538 | 给药助理已交费并通过复训考试，缺现行 CNA 证明会阻碍处理；证书实际过期还属可处分事由 | 775.002、.004、.006(1)(d)，限确已过期对应无现行证明、其他要件完备，未提交不当然等于过期
theorem certificationLapse (expired : Bool) :
    (renewMedication (!expired) true true true = false ∧ adverseCause expired false = true) ↔
       expired = true := by decide +revert

def aideMedication (nonNarcotic allowedRoute order employed formal : Bool) : Bool :=
  nonNarcotic && allowedRoute && order && (employed || formal)
def prescribing (attempt : Bool) : Bool := !attempt
--@ 31826 4534 4537 | 所在机构已有正式工作关系且药品属列明范围，仍须有处方或医嘱，执行权限不延及自行开方 | §72W 1/2、775.002、.005，假定已持资格并在法定监督下、定期评估，非药品建议
theorem administeringNotPrescribing (order writes : Bool) :
    (aideMedication true true order false true = true ∧ prescribing writes = false) ↔
      order = true ∧ writes = true := by decide +revert

def finalSanction (decision consent : Bool) : Bool := decision || consent
--@ 4538 4539 | 就越界执业事由，即使有处分依据，通常暂停或撤证仍需正式听证后终局命令或同意协议 | 775.006(1)(e)、.007(1)(e)，未纳入即时临时措施，警示函不作正式处分
theorem causeNotOrder (outside decision consent : Bool) :
    (adverseCause false outside = true ∧ finalSanction decision consent = false) ↔
      outside = true ∧ decision = false ∧ consent = false := by decide +revert

/- Additional service lines. Distinguish the authority to give advice
   from designation, and compulsory reporting from public access. -/
def injuryExemption (notSafer interferes specified department : Bool) : Bool :=
  (notSafer || interferes) && specified && department
def injuryPolicy (written updateNeeded revised control exempt : Bool) : Bool :=
  written && (!updateNeeded || revised) && (control || exempt)
--@ 2236 2237 2238 2239 | 有证据表明特定防护技术干扰医疗程序且医院说明情形，仍须卫生部最终认可；适用豁免也不取消书面计划更新要求 | .1002(B)至.1005，限专门技术排除，更新必要性已确定，其他安全措施另核
theorem exemptionIsLimited (approved updated : Bool) :
    injuryPolicy true true updated false (injuryExemption false true true approved) = true ↔
      approved = true ∧ updated = true := by decide +revert

def privateLog (retained confidential used annual : Bool) : Bool :=
  retained && confidential && used && annual
--@ 2240 2241 | 急性及非急性持证医院均须保持锐器伤害日志保密，同时把规定信息按年报部门，保密不等于免报 | .1006(B)(C)、.1007，院内保存并用于质改，报数据项依部门指南，非交付公众
theorem confidentialReporting (confidential annual : Bool) :
    (privateLog true confidential true annual = false ∧ confidential = true) ↔
      confidential = true ∧ annual = false := by decide +revert

def jointService (singleDirector commonProtocol jointQA : Bool) : Bool :=
  singleDirector && commonProtocol && jointQA
def offsite (agreement oversight localCoordinator : Bool) : Bool :=
  agreement && oversight && localCoordinator
--@ 2342 2344 | 同一都市区非毗邻的联合项目满足统一负责人和质控，不能代替与独立持证诊所的书面协议、医院监督与现场协调人条款 | .527(B) 和 .536 独立诊所服务条款，限明确同时符合两种场景的自体项目，其他协议项目合格
theorem governanceAndContract (oversight coordinator : Bool) :
    (jointService true true true = true ∧ offsite true oversight coordinator = false) ↔
      oversight = false ∨ coordinator = false := by decide +revert

def lateAccreditation (months : Nat) (filed recovered : Bool) : Bool :=
  decide (30 < months) && !filed && !recovered
def lossNotice (lost denied : Bool) (hours : Nat) : Bool :=
  !(lost || denied) || decide (hours ≤ 48)
--@ 2345 2348 | 临时许可逾三十个月无申请证明但已按补正机会提交，不等于 FACT 已拒绝；一旦收到明确拒绝则另须四十八小时内书面报告 | .540(A) 及 .580，区分证明迟延和实际拒绝，按正文衔接，保留.540项号疑点，不推补件后必获证
theorem documentationVersusDenial (hours : Nat) :
    (lateAccreditation 31 false true = false ∧ lossNotice false true hours = false) ↔
      48 < hours := by
  simp [lateAccreditation, lossNotice]

def programRenewal (applied requested supplied : Bool) : Bool :=
  applied && (!requested || supplied)
--@ 2346 2347 | 续医院执照时同步申请续项目批准仍须提供已被部门索取的资料 | .560、.570，既有项目，维持和续期均涉资料条款
theorem requestedDocuments (request supplied : Bool) :
    programRenewal true request supplied = false ↔
      request = true ∧ supplied = false := by decide +revert

def maternalRenewal (request evidence : Bool) : Bool := request && evidence
def approvalAtRenewal (committeeAdvice departmentDecision : Bool) : Bool × Bool :=
  (committeeAdvice, departmentDecision)
--@ 2350 2351 | 围产咨询委员会的支持意见不代替续证时重新申请母婴服务级别，也不是部门批准 | .605、.610，委员会已召集，文件齐备，程序与机关决定分开
theorem advisoryOnly (request department : Bool) :
    (maternalRenewal request true = false ∧
     approvalAtRenewal true department = (true,false)) ↔
      request = false ∧ department = false := by decide +revert

def pediatricService (age : Nat) (nursery : Bool) : Bool :=
  decide (age ≤ 21) && !nursery
def pediatricChoice (age : Nat) (nursery : Bool) : Bool :=
  pediatricService age nursery && decide (15 ≤ age)
--@ 2376 | 非新生儿例外住院者从十五到二十一岁仍属儿科患者，却可由收治医师选择其他服务 | .700 定义，限上述选择权路径，未推所有儿科服务均可替换
theorem adolescentChoice (age : Nat) :
    pediatricChoice age false = true ↔ 15 ≤ age ∧ age < 22 := by
  simp [pediatricChoice, pediatricService]
  omega

def specialist (application waived levelMet : Bool) : Bool :=
  application && (waived || levelMet)
def designatedBeds (adultUnit designated adaptable : Bool) : Bool :=
  adultUnit && designated && adaptable
--@ 2378 2381 | 被指定为一级的儿科专科服务在成人病区标明专床，仍须满足十五岁以下适配要求，除非取得相应豁免 | .730(C)、.760，限定已有此类指定的假定场景，只论床位要求，未断言必能获该级别
theorem designatedPediatricBeds (waived adaptable : Bool) :
    specialist true waived (designatedBeds true true adaptable) = false ↔
      waived = false ∧ adaptable = false := by decide +revert

def pediatricED (onDuty onCall : Bool) (minutes : Nat) : Bool :=
  onDuty && onCall && decide (minutes ≤ 30)
--@ 2382 | 儿科急诊合格会诊者全天待命且三十分钟内可到，仍须急诊室始终有受过儿科复苏培训的医师当班 | .761(A)(1)(2)，两个岗位可由合格者兼任，未增加人员数量
theorem bedsideVersusOnCall (duty : Bool) (minutes : Nat) :
    pediatricED duty true minutes = false ↔ duty = false ∨ 30 < minutes := by
  cases duty <;> simp [pediatricED]

def tertiaryApplications (levelIII : Bool) (transplant catheter : Bool) : Bool :=
  (!transplant || levelIII) && (!catheter || levelIII)
--@ 2343 2419 | 尚无许可三级儿科服务时，拟开儿童移植项目或申请儿童心导管批准的任一路已触发缺口，不以二者兼营为限 | .535、.915(B)，只问两程序共同必要资格，非执照充分条件
theorem oneProgramEnough (tx cath : Bool) :
    tertiaryApplications false tx cath = false ↔ tx = true ∨ cath = true := by decide +revert

def hospiceRequired (service approved : Bool) : Bool := !service || approved
--@ 2383 2298 | 仅有姑息服务不能从定义直接推为临终关怀项目；实际提供临终关怀服务者才在本条触发专门许可 | .800、.1900，区分住院机构一般减痛照护与已单独认定的 hospice 服务，不限其他许可
theorem hospiceService (service licensed : Bool) :
    hospiceRequired service licensed = false ↔ service = true ∧ licensed = false := by decide +revert

def directors (adminQualified clinicalQualified canBoth : Bool) : Bool :=
  adminQualified && clinicalQualified && canBoth
def policyBefore (policy file : Nat) : Bool := decide (policy < file)
--@ 2384 2385 | 分娩中心两项主管职务可由一人兼任的条件已具，也不能把跨专业书面制度推迟到申请提交时 | .810、.811(A)(3)，用事件序号，申请增项，两任职资格和能力均满足
theorem policyFirst (draft filing : Nat) :
    (directors true true true = true ∧ policyBefore draft filing = false) ↔ filing ≤ draft := by
  simp [directors, policyBefore]

def disabilityEquipment (standard accommodates : Bool) : Bool := standard && accommodates
def birthChart (minuteOne minuteFive : Bool) : Bool := minuteOne && minuteFive
--@ 2386 2387 | 已具最低设备并登记出生一分钟评分，仍须满足残障患者设备需求并记录五分钟评分 | .812、.813(A)(1)，两项独立审查，母婴同一次服务，评分容许等效，其他设备和记录齐备
theorem accessAndRecord (access followupScore : Bool) :
    (disabilityEquipment true access && birthChart true followupScore) = false ↔
      access = false ∨ followupScore = false := by decide +revert

def hearingFollowup (appointment notice completed contact : Bool) : Bool :=
  appointment && notice && (completed || contact)
--@ 2388 | 无法现场听筛的分娩中心即使已预约并用家长能懂的语言书面告知，出生两周内确认尚未筛查时还须联系家长 | .814(G)，确认已按期作出，年度报告、转介能力另核
theorem screenContact (complete contact : Bool) :
    hearingFollowup true true complete contact = false ↔
      complete = false ∧ contact = false := by decide +revert

def adultSite (licensed satellite freestanding : Bool) : Bool := licensed && !satellite && !freestanding
def electrophysiologyGate (approved implant : Bool) : Bool := approved || implant
--@ 2418 2429 | 植入特定设备可在电生理条款不受心导管批准这一门槛，但不消除卫星地点的心导管操作禁令 | .900、.980，比较不同项目的特定限制，implant 仅起搏器、除颤器及监测设备植入，不推排除其他审批
theorem limitedImplantException (approved device : Bool) :
    (adultSite true true false = false ∧ electrophysiologyGate approved device = true ∧ approved = false) ↔
      device = true ∧ approved = false := by decide +revert

def committee (formed experts managers consumers representative : Bool) : Bool :=
  !formed || (experts && managers && consumers && representative)
--@ 2420 | 部门可不设侵入性心脏服务咨询委员会，但若设立，临床专家和管理者不能代替消费者及地域和机构代表性 | .930，代表性指地域、社区和三级医院，专家含法定医护
theorem ifConvened (created users : Bool) :
    committee created true true users true = false ↔ created = true ∧ users = false := by decide +revert

def lowVolume (annual threshold : Nat) : Bool := decide (annual < threshold)
def qualityResponse (submitted requested results : Nat) : Bool :=
  decide (submitted ≤ 30 ∧ requested ≤ 30 ∧ results ≤ 10)
--@ 2421 2426 | 服务量低于指定数时，仅维护季度质量报告并及时提交不替代三十日内请求同行审查和收结果后十日内上报 | .935(A) 与 .965，.935所引(E)为病历、季度报告实际在(F)，按文字所述报告建模，排除其他指南
theorem lowVolumeReview (annual minimum request results : Nat) :
    (lowVolume annual minimum = true ∧ qualityResponse 30 request results = false) ↔
      annual < minimum ∧ (30 < request ∨ 10 < results) := by
  simp [lowVolume, qualityResponse]
  omega

def credentials (diagnostic intervention cardio interventional : Bool) : Bool :=
  (!diagnostic || cardio) && (!intervention || interventional)
--@ 2422 | 同时开展诊断和介入的服务，负责人单具心血管病认证不满足附加的介入心脏病认证门槛 | .940(A)(1)(2)，限医师主任，培训经验及其他维持要求另核
theorem twoCertificates (diag inter : Bool) :
    credentials true true diag inter = true ↔ diag = true ∧ inter = true := by decide +revert

def recoverySafety (device direct ongoing : Bool) : Bool := device && direct && ongoing
--@ 2423 2424 2425 | 项目已有指定设备，若恢复区不能从操作室直接到达或连续照护政策未覆盖书面同意至出院，仍缺独立条件 | .950、.960、.962，限成人心导管服务的三项机构要求，设备含指定泵及维护
theorem recoveryPath (device access continuum : Bool) :
    (device = true ∧ recoverySafety device access continuum = false) ↔
      device = true ∧ (access = false ∨ continuum = false) := by decide +revert

def requestedData (asked volume outcomes utilization : Bool) : Bool :=
  !asked || (volume && outcomes && utilization)
--@ 2427 | 部门请求三类资料时数量和结局两项都报仍须利用情况 | .970，未推没有请求可拒绝其他法定例行报送
theorem utilizationStillDue (request utilization : Bool) :
    requestedData request true true utilization = false ↔
      request = true ∧ utilization = false := by decide +revert

def collaboration (surgery : Bool) (partners : Nat) (emergency routine : Bool) : Bool :=
  surgery || (decide (1 ≤ partners) && emergency && routine)
--@ 2428 | 无心外科项目的医院即有合格三级医院伙伴，协议也须同时列常规及紧急转送 | .975(2)，partners 指现行书面合作协议数，假定其余协议内容齐全，指南禁做项目另核
theorem transferTerms (partners : Nat) (emergency routine : Bool) :
    collaboration false partners emergency routine = false ↔
      partners = 0 ∨ emergency = false ∨ routine = false := by
  cases emergency <;> cases routine <;> simp [collaboration]

/- Pediatric service designations. Eligibility to use a service is not
   definitionally identical to membership in its ordinary age class. -/
def overflow (age : Nat) (crisis safe authorized separate recorded : Bool) : Bool :=
  decide (21 ≤ age) && crisis && safe && authorized && separate && recorded
--@ 2376 2377 | 以儿科患者年龄定义替代全部儿科入住路径会漏掉年逾二十一的合规应急溢出安置；满二十一岁恰属两条年龄范围交集 | .700 和 .720(B)(2)，一般内外科临时紧急满床、不危及儿童、双主管同意、不同室且留登记，年龄用周岁
theorem ageOverlap (age : Nat) :
    ((pediatricService age false = true ∧ overflow age true true true true true = true) ↔ age = 21) ∧
    ((pediatricService age false = false ∧ overflow age true true true true true = true) ↔ 21 < age) := by
  simp [pediatricService, overflow]
  omega

def acceptableLevelII (unit subunit contiguous adjacent : Bool) : Bool :=
  unit || (subunit && contiguous && adjacent)
def levelIII (common base conflicts higher : Bool) : Bool :=
  common && (conflicts || base) && higher
--@ 2377 2379 2380 | 三级儿科项目适用明确冲突优先条款时，错把二级要求一概累加，恰误排共同规则与三级要求都满足、冲突的二级要求未满足者 | .720、.740 和 .750，按单个冲突点比较，conflicts 外给，其他不冲突义务均独立保留，不宣称已发现现实冲突
theorem expressPriority (common base conflict higher : Bool) :
    (levelIII common base conflict higher = true ∧ levelIII common base false higher = false) ↔
      common = true ∧ conflict = true ∧ base = false ∧ higher = true := by decide +revert

--@ 2379 2380 | 未发生冲突时，三级项目若借成人病区内二级子单元路径，分散房间或护士站不相邻均不能只凭已达三级新增条件补足 | .740(A)、.750，假定仅有此路径，永久指定床、设备和其他要求具备，房间多于一间
theorem unopposedRequirements (contiguous adjacent : Bool) :
    levelIII true (acceptableLevelII false true contiguous adjacent) false true = false ↔
      contiguous = false ∨ adjacent = false := by decide +revert

--@ 2377 | 临时应急满床虽有批准和安全判断，仍不得把转入的成人与儿科患者同室；分室亦须可供检查的逐次登记 | .720(B)(2)，仅该临时路径，成年患者，不借用(B)(1)最适治疗意见路径
theorem overflowDocumentation (age : Nat) (separate logged : Bool) :
    (21 ≤ age ∧ overflow age true true true separate logged = false) ↔
      21 ≤ age ∧ (separate = false ∨ logged = false) := by
  cases separate <;> cases logged <;> simp [overflow] <;> omega
end MA.Health54.Health
#print axioms MA.Health54.Health.waitingRoom
#print axioms MA.Health54.Health.difficultyCounts
#print axioms MA.Health54.Health.emergencyXor
#print axioms MA.Health54.Health.remoteProofGap
#print axioms MA.Health54.Health.localInput
#print axioms MA.Health54.Health.signIsSeparate
#print axioms MA.Health54.Health.volunteerLimit
#print axioms MA.Health54.Health.chartBoth
#print axioms MA.Health54.Health.writtenPriority
#print axioms MA.Health54.Health.twoPlaintiffs
#print axioms MA.Health54.Health.extraViolations
#print axioms MA.Health54.Health.archiveIsNotDeletion
#print axioms MA.Health54.Health.noticeGap
#print axioms MA.Health54.Health.scanWindow
#print axioms MA.Health54.Health.benefitException
#print axioms MA.Health54.Health.enrollNotice
#print axioms MA.Health54.Health.emergencyNewcomer
#print axioms MA.Health54.Health.payorNotConsent
#print axioms MA.Health54.Health.testingAndDisclosure
#print axioms MA.Health54.Health.hivCarveOut
#print axioms MA.Health54.Health.laboratoryWarranty
#print axioms MA.Health54.Health.counselingOnly
#print axioms MA.Health54.Health.stepDown
#print axioms MA.Health54.Health.separateAgreement
#print axioms MA.Health54.Health.noAutomaticWaiver
#print axioms MA.Health54.Health.innovationScope
#print axioms MA.Health54.Health.certificates
#print axioms MA.Health54.Health.lateName
#print axioms MA.Health54.Health.preconstruction
#print axioms MA.Health54.Health.riskProceeding
#print axioms MA.Health54.Health.satelliteCopy
#print axioms MA.Health54.Health.pendingRenewal
#print axioms MA.Health54.Health.dispatchClock
#print axioms MA.Health54.Health.minimumClosure
#print axioms MA.Health54.Health.bedsSix
#print axioms MA.Health54.Health.suspensionReview
#print axioms MA.Health54.Health.nightReview
#print axioms MA.Health54.Health.accreditationScope
#print axioms MA.Health54.Health.sampledHospital
#print axioms MA.Health54.Health.confirmedBySilence
#print axioms MA.Health54.Health.universalFloor
#print axioms MA.Health54.Health.twoLengths
#print axioms MA.Health54.Health.noticeVersusVisit
#print axioms MA.Health54.Health.transferNotPlan
#print axioms MA.Health54.Health.appealByPhone
#print axioms MA.Health54.Health.callThenWriting
#print axioms MA.Health54.Health.earlierEnd
#print axioms MA.Health54.Health.rescueOnly
#print axioms MA.Health54.Health.historyAlone
#print axioms MA.Health54.Health.offerNotDispense
#print axioms MA.Health54.Health.noPatientIdentifier
#print axioms MA.Health54.Health.fireBoundary
#print axioms MA.Health54.Health.referralInterest
#print axioms MA.Health54.Health.reportNotPricing
#print axioms MA.Health54.Health.accessAfterSubmission
#print axioms MA.Health54.Health.accurateNonuse
#print axioms MA.Health54.Health.differentRegistries
#print axioms MA.Health54.Health.familiesCanCall
#print axioms MA.Health54.Health.bothForums
#print axioms MA.Health54.Health.oddCouncil
#print axioms MA.Health54.Health.separateCounseling
#print axioms MA.Health54.Health.noLifeLimit
#print axioms MA.Health54.Health.councilMinima
#print axioms MA.Health54.Health.noContractCondition
#print axioms MA.Health54.Health.notSixYears
#print axioms MA.Health54.Health.emergencyExclusion
#print axioms MA.Health54.Health.mixedAcuity
#print axioms MA.Health54.Health.expeditedAge
#print axioms MA.Health54.Health.complaintRecipient
#print axioms MA.Health54.Health.teamAndTime
#print axioms MA.Health54.Health.objectionInChart
#print axioms MA.Health54.Health.summaryRecipient
#print axioms MA.Health54.Health.followupGap
#print axioms MA.Health54.Health.specialApproval
#print axioms MA.Health54.Health.distinctObjects
#print axioms MA.Health54.Health.searchBeforeDeath
#print axioms MA.Health54.Health.vetoOrRequest
#print axioms MA.Health54.Health.twoPhoneCalls
#print axioms MA.Health54.Health.coronerCarveBack
#print axioms MA.Health54.Health.policyGap
#print axioms MA.Health54.Health.mobileLicense
#print axioms MA.Health54.Health.lossBelowThreshold
#print axioms MA.Health54.Health.maternalBoundary
#print axioms MA.Health54.Health.roomDifference
#print axioms MA.Health54.Health.nurseryStillNeeded
#print axioms MA.Health54.Health.regionalDifference
#print axioms MA.Health54.Health.callNotConsult
#print axioms MA.Health54.Health.twoBirthReports
#print axioms MA.Health54.Health.feasibleMeeting
#print axioms MA.Health54.Health.publicCampaign
#print axioms MA.Health54.Health.roundTowardCare
#print axioms MA.Health54.Health.afterEightQuarters
#print axioms MA.Health54.Health.ambulanceReview
#print axioms MA.Health54.Health.lessThanVersusWithin
#print axioms MA.Health54.Health.outsourcing
#print axioms MA.Health54.Health.twoChannels
#print axioms MA.Health54.Health.pediatricTrauma
#print axioms MA.Health54.Health.notATitle
#print axioms MA.Health54.Health.bothRecipients
#print axioms MA.Health54.Health.differentQualifications
#print axioms MA.Health54.Health.readyAtSatellite
#print axioms MA.Health54.Health.renewalLetter
#print axioms MA.Health54.Health.distinctAudiences
#print axioms MA.Health54.Health.sharedRoomProjection
#print axioms MA.Health54.Health.neutralRefusal
#print axioms MA.Health54.Health.partMotive
#print axioms MA.Health54.Health.trainingRecords
#print axioms MA.Health54.Health.twoDocuments
#print axioms MA.Health54.Health.privacyEvenPartial
#print axioms MA.Health54.Health.restHomeConsent
#print axioms MA.Health54.Health.fiduciaryPath
#print axioms MA.Health54.Health.inspectionRhythm
#print axioms MA.Health54.Health.beyondDirectStaff
#print axioms MA.Health54.Health.accessibleLight
#print axioms MA.Health54.Health.repeatedDeadline
#print axioms MA.Health54.Health.accessiblePhone
#print axioms MA.Health54.Health.requiredTopics
#print axioms MA.Health54.Health.alternativeEnforcement
#print axioms MA.Health54.Health.cmsApproval
#print axioms MA.Health54.Health.ownerAndOperator
#print axioms MA.Health54.Health.temporaryUse
#print axioms MA.Health54.Health.prescribedAuthority
#print axioms MA.Health54.Health.ageUnknown
#print axioms MA.Health54.Health.shieldNotDisclosure
#print axioms MA.Health54.Health.omittedReport
#print axioms MA.Health54.Health.dangerClock
#print axioms MA.Health54.Health.statusOnly
#print axioms MA.Health54.Health.includeVolunteers
#print axioms MA.Health54.Health.twoCorrectionClocks
#print axioms MA.Health54.Health.remedyInterval
#print axioms MA.Health54.Health.commonPositive
#print axioms MA.Health54.Health.hearingNotFungible
#print axioms MA.Health54.Health.differentStages
#print axioms MA.Health54.Health.acceptanceBeforeBreach
#print axioms MA.Health54.Health.noRegistryGrace
#print axioms MA.Health54.Health.knowinglyFalse
#print axioms MA.Health54.Health.threeCaps
#print axioms MA.Health54.Health.dischargeDefersLoss
#print axioms MA.Health54.Health.independentLienFailures
#print axioms MA.Health54.Health.emergencyExclusionReceiver
#print axioms MA.Health54.Health.petitionRefused
#print axioms MA.Health54.Health.closureNarrows
#print axioms MA.Health54.Health.rentalHearing
#print axioms MA.Health54.Health.insiderPriority
#print axioms MA.Health54.Health.postReceiver
#print axioms MA.Health54.Health.leaveFirst
#print axioms MA.Health54.Health.residentKey
#print axioms MA.Health54.Health.beyondLobby
#print axioms MA.Health54.Health.separateLocations
#print axioms MA.Health54.Health.invitedStaff
#print axioms MA.Health54.Health.afterDeadline
#print axioms MA.Health54.Health.genuineCapacity
#print axioms MA.Health54.Health.equivalentPamphlet
#print axioms MA.Health54.Health.countedTime
#print axioms MA.Health54.Health.hoursStack
#print axioms MA.Health54.Health.examLanguage
#print axioms MA.Health54.Health.providerVsCourse
#print axioms MA.Health54.Health.levelExperience
#print axioms MA.Health54.Health.twoRatios
#print axioms MA.Health54.Health.certificateNotEvaluation
#print axioms MA.Health54.Health.certificationLapse
#print axioms MA.Health54.Health.administeringNotPrescribing
#print axioms MA.Health54.Health.causeNotOrder
#print axioms MA.Health54.Health.exemptionIsLimited
#print axioms MA.Health54.Health.confidentialReporting
#print axioms MA.Health54.Health.governanceAndContract
#print axioms MA.Health54.Health.documentationVersusDenial
#print axioms MA.Health54.Health.requestedDocuments
#print axioms MA.Health54.Health.advisoryOnly
#print axioms MA.Health54.Health.adolescentChoice
#print axioms MA.Health54.Health.designatedPediatricBeds
#print axioms MA.Health54.Health.bedsideVersusOnCall
#print axioms MA.Health54.Health.oneProgramEnough
#print axioms MA.Health54.Health.hospiceService
#print axioms MA.Health54.Health.policyFirst
#print axioms MA.Health54.Health.accessAndRecord
#print axioms MA.Health54.Health.screenContact
#print axioms MA.Health54.Health.limitedImplantException
#print axioms MA.Health54.Health.ifConvened
#print axioms MA.Health54.Health.lowVolumeReview
#print axioms MA.Health54.Health.twoCertificates
#print axioms MA.Health54.Health.recoveryPath
#print axioms MA.Health54.Health.utilizationStillDue
#print axioms MA.Health54.Health.transferTerms
#print axioms MA.Health54.Health.ageOverlap
#print axioms MA.Health54.Health.expressPriority
#print axioms MA.Health54.Health.unopposedRequirements
#print axioms MA.Health54.Health.overflowDocumentation
