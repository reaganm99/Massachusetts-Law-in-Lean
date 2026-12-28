import Std
namespace MA.Employment53.Employment
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section148B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section2B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151B/Section4

/- Restrictive covenants, Massachusetts. St. 2018, c.228 §71 fixes the
   applicability cutoff at 2018-10-01 by date of agreement. Assumed throughout.
   Miele (SJC-13697) and Anaplan Parent (SJC-13917) separate the scope of the
   statute, the identity of the actual employer, and the signature requirement.
   Each result is a local test. Passing it never establishes enforceability. -/

def independent (contractFree factFree outside usualTrade : Prop) : Prop :=
  contractFree ∧ factFree ∧ outside ∧ usualTrade
def coveredWorker (services isIndependent : Prop) : Prop :=
  services ∧ (¬ isIndependent ∨ isIndependent)
--@ 35179 35067 | 在已为指定企业提供服务的个人中，只纳入148B雇员会漏掉同时满足四项独立性条件的承包人 | §24L(a)明列两类，固定未涉其他法定豁免，合同与事实控制分开，usualTrade为独立常业且与所供服务同性质
theorem contractorOverlap (services c f o u : Prop) :
    let ic := independent c f o u
    (coveredWorker services ic ∧ ¬ (services ∧ ¬ ic)) ↔ services ∧ c ∧ f ∧ o ∧ u := by
  simp [coveredWorker, independent]
  grind

def subjectCovenant (direct nexus proscribed competitionForfeit excluded : Prop) : Prop :=
  (direct ∨ nexus) ∧ (proscribed ∨ competitionForfeit) ∧ ¬ excluded
def signatureGate (worker employer : Prop) : Prop := worker ∧ employer
--@ 35179 | 母公司与子公司雇员订立的竞业条款即使属于法定范围，母公司签字也不能当然满足实际雇主签名门槛 | Anaplan Parent，已判为源自雇佣关系，子公司是唯一实际雇主，无代理签名、共同雇主或揭开面纱等情形
theorem parentSignature (nexus worker parent subsidiary : Prop) :
    (subjectCovenant False nexus True False False ∧
      signatureGate worker parent ∧ ¬ signatureGate worker subsidiary) ↔
      nexus ∧ worker ∧ parent ∧ ¬ subsidiary := by
  unfold subjectCovenant signatureGate
  grind

--@ 35179 | 漏掉并非直接由雇主签约但因雇佣关系产生的路径会错过符合其他条件的限制 | §24L(a)先审适用，其他排除事由逐项预判，未因母子公司关系自动认定联系
theorem employmentNexus (d n p f e : Prop) :
    (subjectCovenant d n p f e ∧ ¬ subjectCovenant d False p f e) ↔
      ¬ d ∧ n ∧ (p ∨ f) ∧ ¬ e := by
  unfold subjectCovenant
  grind

def financialTrigger (competition solicitation : Prop) : Prop := competition ∨ solicitation
--@ 35179 | 若没收仅因违反不招揽承诺，按任何经济后果均纳入竞业协议的测试会误判 | Miele，固定仅比较招揽与真正竞争的触发条件，无另外禁止竞争条款，无其他排除，分别评价可分离的承诺
theorem noSolicitation (competition soleSolicitation : Prop) :
    (financialTrigger competition soleSolicitation ∧
      ¬ subjectCovenant True True False competition (soleSolicitation ∧ ¬ competition)) ↔
      soleSolicitation ∧ ¬ competition := by
  unfold financialTrigger subjectCovenant
  grind

def separationExclusion (separation explicitWindow : Prop) (days : Nat) : Prop :=
  separation ∧ explicitWindow ∧ 7 ≤ days
--@ 35179 | 仅有离职背景不够，按本项排除还须明示足七营业日的撤回机会 | 固定竞业限制与离职相关，天数按有保证的完整营业日，其他排除与未命中时的效力另判
theorem rescissionWindow (s e : Prop) (d : Nat) :
    (s ∧ ¬ separationExclusion s e d) ↔ s ∧ (¬ e ∨ d ≤ 6) := by
  unfold separationExclusion
  grind

def atEntry (provided offer start : Nat) : Prop := provided ≤ offer ∧ provided + 10 ≤ start
def midService (notice effective : Nat) (separateFair : Prop) : Prop :=
  notice + 10 ≤ effective ∧ separateFair
--@ 35179 | 入职时按正式录用通知和入职前十营业日的较早日给付，误按较晚日会多计恰有一项及时的情形 | 单位为外部折算营业日序，交付当日可计及时，不固定两个截止日的相对顺序
theorem earlierDeadline (d o s : Nat) :
    ((d ≤ o ∨ d + 10 ≤ s) ∧ ¬ atEntry d o s) ↔
      ((d ≤ o ∧ s < d+10) ∨ (o < d ∧ d+10 ≤ s)) := by
  unfold atEntry
  omega

--@ 35179 | 即使通知到生效已足十营业日，任职中非离职签约仍可能因欠缺独立公平合理对价未通过 | §24L(b)(ii)，固定书面及签名、律师权提示齐备，另审(b)(vii)，不把在职本身当独立对价
theorem separateConsideration (d e : Nat) (fair : Prop) :
    (d + 10 ≤ e ∧ ¬ midService d e fair) ↔ d + 10 ≤ e ∧ ¬ fair := by
  unfold midService
  grind

def durationOK (months : Nat) (fiduciary unlawfulTaking : Prop) : Prop :=
  months ≤ 12 ∨ ((fiduciary ∨ unlawfulTaking) ∧ months ≤ 24)
def gardenRequiredPeriod (month total : Nat) (special : Prop) : Prop :=
  1 ≤ month ∧ month ≤ total ∧ ¬ (special ∧ 12 < month)
--@ 35179 | 合格延长时，处于有效期内却无需依该条继续付园艺休假对价的月份恰为第十三月至合格期末 | 按完整月计算，延长确因违反信义义务或非法取走财产，未考虑另有付款合同及前十二月员工违约
theorem paidAndRestricted (month total : Nat) (fid taking : Prop) :
    (durationOK total fid taking ∧ 1 ≤ month ∧ month ≤ total ∧
      ¬ gardenRequiredPeriod month total (fid ∨ taking)) ↔
      (fid ∨ taking) ∧ 13 ≤ month ∧ month ≤ total ∧ total ≤ 24 := by
  unfold durationOK gardenRequiredPeriod
  grind

def salaryFloor (annualized referenceSalary : Nat) : Prop := referenceSalary ≤ 2*annualized
--@ 35179 | 对离职前两年内仅有两档年化基本工资者，用末档替最高档会误放末档不超过两倍给付率而先前档高于两倍者 | 园艺休假路径，按同一最小货币单位年化，不作整除舍尾，按比例支付、持续性和其他对价路径另审
theorem peakNotFinal (earlier last payment : Nat) :
    (salaryFloor payment last ∧ ¬ salaryFloor payment (max earlier last)) ↔
      last ≤ 2 * payment ∧ 2 * payment < earlier := by
  unfold salaryFloor
  omega

def consideration (garden agreed specified : Prop) : Prop := garden ∨ (agreed ∧ specified)
--@ 35179 | 排除合格园艺休假后，未写入协议的约定对价不能单独过关 | 固定只比较(b)(vii)，在职(b)(ii)要求独立，其他一般要件另计
theorem namedAlternative (g a s : Prop) :
    ((g ∨ a) ∧ ¬ consideration g a s) ↔ ¬ g ∧ a ∧ ¬ s := by
  unfold consideration
  grind

def protectedClass (age : Nat) (nonexempt enrolled intern shortTerm noCause laidOff : Prop) : Prop :=
  age ≤ 18 ∨ nonexempt ∨ (enrolled ∧ (intern ∨ shortTerm)) ∨ noCause ∨ laidOff
--@ 35179 | 将十八岁或以下误收紧为未满十八岁时，受影响者恰为已满十八且不属其他三种排除的人 | 仅(c)所列不得执行对象，学生含全日与非全日、带薪与不带薪，非其他合同失效，另行救济不排除
theorem ageEighteen (age : Nat) (n e i s f l : Prop) :
    (protectedClass age n e i s f l ∧ ¬ (age < 18 ∨ n ∨ (e ∧ (i ∨ s)) ∨ f ∨ l)) ↔
      age = 18 ∧ ¬ n ∧ (¬ e ∨ (¬ i ∧ ¬ s)) ∧ ¬ f ∧ ¬ l := by
  unfold protectedClass
  grind

def avoidanceBar (avoid resident employed : Prop) (days : Nat) : Prop :=
  avoid ∧ (resident ∨ employed) ∧ 30 ≤ days
--@ 35179 | 仅在州内居住或仅在州内工作者也可命中反规避条款，统一要求两种联系会漏掉其中单独一项 | 预设选择法律实致规避，布尔值表示离职时持续至该日的固定身份，天数为紧邻此前的完整天数，不论身份切换
theorem localConnection (a r e : Prop) (days : Nat) :
    (avoidanceBar a r e days ∧ ¬ (r ∧ e)) ↔
      a ∧ 30 ≤ days ∧ ((r ∧ ¬ e) ∨ (e ∧ ¬ r)) := by
  unfold avoidanceBar
  grind

def venue (residence suffolk agreedVenue : Prop) : Prop := residence ∨ (suffolk ∧ agreedVenue)
def forum (residence suffolk agreedVenue superior : Prop) : Prop :=
  venue residence suffolk agreedVenue ∧ (suffolk → superior)
--@ 35179 | 仅检查约定和居住县，仍会误放萨福克县内不符法院专属要求的申请，包括雇员本就居住该县者 | 仅(f)文本门槛，superior含其商事诉讼庭，排除联邦案件，不推选择法本身的效力
theorem countyNotCourt (r s m c : Prop) :
    (venue r s m ∧ ¬ forum r s m c) ↔ s ∧ (r ∨ m) ∧ ¬ c := by
  unfold forum venue
  grind

/- Age-related safeguards and wage-law procedures. “Over forty” is an input,
   not an integer floor. No inference about a person's fortieth birthday. -/
def retirement17b (age priorMonths annualBenefit : Nat) (executive policy vested : Prop) : Prop :=
  65 ≤ age ∧ 24 ≤ priorMonths ∧ (executive ∨ policy) ∧ vested ∧ 44000 ≤ annualBenefit
def ageGround (overForty privateJob ageMotive exception farm : Prop) : Prop :=
  overForty ∧ privateJob ∧ ageMotive ∧ ¬ exception ∧ ¬ farm
--@ 35168 35176 35600 | 强制退出被预定性为因年龄解雇时，65岁高管仅有即时不可没收的年度44000美元待遇仍可能因任职期不足两年不落入§4(17)(b) | 仅第149章24A及I和151B该项例外，在岗至退出前连续合格月份，无其他排除，非联邦合规结论
theorem executiveMonths (months benefit : Nat) (farm : Prop) (amount : 44000 ≤ benefit) :
    ageGround True True True (retirement17b 65 months benefit True False True) farm ↔
      ¬ farm ∧ months ≤ 23 := by
  unfold ageGround retirement17b
  grind

--@ 35168 35600 | 年龄及紧接两年岗位均合格者，待遇合并恰达44000时，把至少写成超过会误拒此退休例外 | 仅(b)实际高决策职位，按同一年度美元整数输入，金额为该雇主各项合格立即且不可没收的合计
theorem aggregateThreshold (one two : Nat) :
    (retirement17b 65 24 (one+two) False True True ∧ ¬ (44000 < one+two)) ↔
      one+two = 44000 := by
  simp [retirement17b]
  omega

def voidAgeTerm (entered cutoff : Nat) (bar ground : Prop) : Prop :=
  cutoff ≤ entered ∧ bar ∧ ground
--@ 35168 35169 35176 | 合同条款无效门槛与因年龄拒聘行为分开，固定共同年龄门槛后，未实施拒聘仍可有无效条款 | 日期界点为1984年9月1日含当日，已确认私营、年龄原因及无17项例外，非农工服务者，未推整个合同无效
theorem termWithoutRefusal (date cutoff : Nat) (prevents refused farm : Prop) :
    let g := ageGround True True True False farm
    (voidAgeTerm date cutoff prevents g ∧ ¬ (refused ∧ g)) ↔
       cutoff ≤ date ∧ prevents ∧ ¬ farm ∧ ¬ refused := by
  simp [voidAgeTerm, ageGround]
  grind

def inquiryEntry (relevant home : Prop) : Prop := relevant ∧ ¬ home
def furnishCopy (record demanded : Prop) : Prop := record ∧ demanded
--@ 35170 35171 | 家庭雇主住所的家务劳动场所可在进入调查例外内，但不因此免于应要求交经宣誓核实的现有年龄记录 | 年龄条款适用，记录已存在，合格人员调查相关事项，仅比较本组权限，不决定其他法律下强制搜查
theorem homeProduction (domestic record request : Prop) :
    (furnishCopy record request ∧ ¬ inquiryEntry True domestic) ↔
      domestic ∧ record ∧ request := by
  unfold furnishCopy inquiryEntry
  grind

def obstruct (delay necessaryEntry denied requiredInfo refused : Prop) : Prop :=
  delay ∨ (necessaryEntry ∧ denied) ∨ (requiredInfo ∧ refused)
--@ 35170 35172 | 不得依24C进入家庭家务场所时，单拒绝该项进入与妨碍调查或拒交其他必要资料不同 | 固定无其他入内权限，检查人员适格且可合法索要另项资料，未以拒绝进入本身推导阻碍
theorem otherObstruction (delay denied needed refused : Prop) :
    obstruct delay (inquiryEntry True True) denied needed refused ↔
      delay ∨ (needed ∧ refused) := by
  simp [obstruct, inquiryEntry]

def ageRetaliation (dismissal evidence testified farm : Prop) : Prop :=
  dismissal ∧ (evidence ∨ testified) ∧ ¬ farm
def wageRetaliation (adverse complaint testified aboutTo perceived : Prop) : Prop :=
  adverse ∧ (complaint ∨ testified ∨ aboutTo ∨ perceived)
--@ 35173 35176 35443 | 若把工资法保护仅按年龄法条文的已给证据或已作证筛选，会漏掉即将作证及仅因雇主相信可能投诉而被解雇的分支 | 同时涉及两章的非农投诉事实，解雇均假定有相应因果，未作证或另行提供证据或本人投诉，不否定其他反报复法
theorem anticipatedComplaint (fired expected believed : Prop) :
    (wageRetaliation fired False False expected believed ∧
      ¬ ageRetaliation fired False False False) ↔
      fired ∧ (expected ∨ believed) := by
  unfold wageRetaliation ageRetaliation
  grind

def summoned (reason : Prop) (days required : Nat) : Prop := reason ∧ required ≤ days
def publishable (notice hearing finding : Prop) : Prop := notice ∧ hearing ∧ finding
--@ 35174 35436 | 同一雇主面临两类分别有依据的调查，按十日发年龄程序传唤不能替代最低工资程序十五日通知 | 固定两案均有合理根据，比较预先通知整日数下限，不推定实务中必召唤
theorem noticeContrast (lead : Nat) :
    (summoned True lead 10 ∧ ¬ summoned True lead 15) ↔
      10 ≤ lead ∧ lead ≤ 14 := by
  simp [summoned]
  omega

--@ 35174 | 仅合理理由与通知已满十日还不足以在该程序内公布雇主名称 | 私营、非农、无例外，固定依法传唤，公布仍属裁量，故意失实陈述的责任另判
theorem hearingBeforePublication (n : Nat) (reason heard finding : Prop) :
    (summoned reason n 10 ∧ ¬ publishable (summoned reason n 10) heard finding) ↔
      reason ∧ 10 ≤ n ∧ (¬ heard ∨ ¬ finding) := by
  unfold publishable summoned
  grind

def appealAge (aggrieved withinAG : Prop) (recommend filed : Nat) : Prop :=
  aggrieved ∧ withinAG ∧ recommend ≤ filed ∧ filed ≤ recommend + 30
--@ 35174 35175 | 若将年龄调查决定的建议日改为稍后登报日，会在原三十日期限之后把申请判为及时 | 假定属24G下可审查的决定、申请人受不利影响、递交不早于公布，未处理24H指向151章16至20的程序衔接
theorem wrongPublicationClock (date pub filed : Nat) (sequence : date ≤ pub) (later : pub ≤ filed) :
    (appealAge True True pub filed ∧ ¬ appealAge True True date filed) ↔
      date + 30 < filed ∧ filed ≤ pub + 30 := by
  simp [appealAge]
  omega

def retainedAgeLaw (affected : Nat) (sameApplication : Prop) (sectionNo : Nat) : Prop :=
  1 ≤ sectionNo ∧ sectionNo ≤ 9 ∧ ¬ (sectionNo = affected ∧ sameApplication)
--@ 35177 35176 35173 | 假设仅对特定人的农工除外适用失效，其他农工仍适用排除，反报复条款本身也继续存在 | A至I依次为1至9，假设仅I对一个人失效，没有认定现实有任何失效，其他条件固定且无独立排除
theorem farmHypothesis (samePerson : Prop) :
    (retainedAgeLaw 9 samePerson 6 ∧
      ageRetaliation True True False (retainedAgeLaw 9 samePerson 9)) ↔ samePerson := by
  simp [retainedAgeLaw, ageRetaliation]

def wageQuestion (authorized atWork domestic duringHours aboutWageHours : Prop) : Prop :=
  authorized ∧ atWork ∧ ¬ domestic ∧ duringHours ∧ aboutWageHours
def wageStatement (necessary oath perjuryDeclaration : Prop) : Prop :=
  necessary ∧ (oath ∨ perjuryDeclaration)
--@ 35441 35453 | 家庭住所家务劳动的现场询问不适用，书面工资陈述若依法需要，接受宣誓或伪证处罚声明两者之一 | 仅151章17及3(3)，固定合格部门人员、真实完整书面声明与工作时间，不作其他入内许可
theorem homeWages (need oath declaration : Prop) :
    (wageStatement need oath declaration ∧ ¬ wageQuestion True True True True True) ↔
      need ∧ (oath ∨ declaration) := by
  simp [wageStatement, wageQuestion]

--@ 35441 35443 | 把家务劳动的现场询问场所排除带入工资投诉报复保护会漏掉在家雇员 | 固定雇员确已作工资法投诉且其他门槛满足，adverse为由此导致的解雇或其他歧视
theorem householdRetaliation (domestic adverse : Prop) :
    (wageRetaliation adverse True False False False ∧
      ¬ wageQuestion True True domestic True True) ↔ domestic ∧ adverse := by
  unfold wageRetaliation wageQuestion
  grind

def restrain (applied notice cause ordered : Prop) : Prop :=
  applied ∧ notice ∧ cause ∧ ordered
--@ 35438 | 提交最低工资决定审查申请不自动中止，已提出附带请求、通知并说明理由也仍须法院实际颁令 | 固定起诉及受不利影响资格、没有其他暂缓依据，裁量与实际颁令分别观察
theorem noAutomaticStay (applied notified cause ordered : Prop) :
    ((applied ∧ notified ∧ cause) ∧ ¬ restrain applied notified cause ordered) ↔
      applied ∧ notified ∧ cause ∧ ¬ ordered := by
  unfold restrain
  grind

def orderEvidence (prosecution civil certified current signed attested : Prop) : Prop :=
  (prosecution ∨ civil) ∧ certified ∧ current ∧ signed ∧ attested
--@ 35449 35443 | 第19条起诉中仅核副本正确及专员签字，仍可能缺少在证书日期有效的说明或州务卿认证 | 职业适用，限与原件同等效力和初步证据路径，非判其他证据不可采
theorem authenticatedOrder (verified current signed attested : Prop) :
    ((verified ∧ signed) ∧ ¬ orderEvidence True False verified current signed attested) ↔
      verified ∧ signed ∧ (¬ current ∨ ¬ attested) := by
  unfold orderEvidence
  grind

def certifiedRate (approved issued : Prop) (day expiry rate authorized : Nat) : Prop :=
  approved ∧ issued ∧ day ≤ expiry ∧ authorized ≤ rate
--@ 35457 35435 | 获批学徒计划不使低于该职业工资标准的给付当然被许可，仍须有证、在期内且不低于证载标准 | 限第9条学徒证书记载路径，工资标准及证载范围由外部判定，不讨论其他独立联邦或州最低工资，不扩展至残障豁免
theorem certificateNecessary (issued : Prop) (day expiry pay special ordinary : Nat)
    (below : pay < ordinary) :
    (pay < ordinary ∧ ¬ certifiedRate True issued day expiry pay special) ↔
      ¬ issued ∨ expiry < day ∨ pay < special := by
  unfold certifiedRate
  grind

def migrant (seasonal camp student familyPlan : Prop) : Prop :=
  seasonal ∧ camp ∧ ¬ student ∧ ¬ familyPlan
def insuranceDuty (covered federal : Prop) (days : Nat) : Prop :=
  covered ∧ ¬ federal ∧ 10 < days
--@ 35452 | 即使季节性跨州务工且住雇主所给营地，超过十日也须区分在校学生、家庭医疗计划和政府核准合同 | 固定农企或种植者，学生限条列正规在学，已满十日后按第十一工作日示例，不推其他医保义务
theorem migrantExclusions (days : Nat) (student family fed : Prop) (elapsed : 10 < days) :
    ¬ insuranceDuty (migrant True True student family) fed days ↔ student ∨ family ∨ fed := by
  unfold insuranceDuty migrant
  grind

def boardCap (days : Nat) : Nat := min (45*days) 3150
def doctorCap (days : Nat) : Nat := min (7*days) 490
--@ 35452 | 病房食宿和住院医生费用的两种独立日额上限同时达到各自总上限的最早时点为七十日 | 所列名义美元上限，非实际费用或当前所有保险项目给付金额
theorem sharedCeiling (d : Nat) :
    (boardCap d = 3150 ∧ doctorCap d = 490) ↔ 70 ≤ d := by
  unfold boardCap doctorCap
  omega

def employerShare (missed disabledWeek : Bool) (fifths : Nat) : Nat :=
  if missed || disabledWeek then 5*fifths else 3*fifths
--@ 35452 | 同一周既漏扣又因失能整周不能工作时，雇主承担整份保费一次，不能把两个补差相加 | 固定周保费为五等份且非零，常态雇主三份，每一份用同一货币单位
theorem noDoublePremium (u : Nat) (h : 0 < u) :
    employerShare true true u = 5*u ∧
    employerShare true true u < employerShare false false u + 2*u + 2*u := by
  simp [employerShare]
  omega

end MA.Employment53.Employment
#print axioms MA.Employment53.Employment.contractorOverlap
#print axioms MA.Employment53.Employment.parentSignature
#print axioms MA.Employment53.Employment.employmentNexus
#print axioms MA.Employment53.Employment.noSolicitation
#print axioms MA.Employment53.Employment.rescissionWindow
#print axioms MA.Employment53.Employment.earlierDeadline
#print axioms MA.Employment53.Employment.separateConsideration
#print axioms MA.Employment53.Employment.paidAndRestricted
#print axioms MA.Employment53.Employment.peakNotFinal
#print axioms MA.Employment53.Employment.namedAlternative
#print axioms MA.Employment53.Employment.ageEighteen
#print axioms MA.Employment53.Employment.localConnection
#print axioms MA.Employment53.Employment.countyNotCourt
#print axioms MA.Employment53.Employment.executiveMonths
#print axioms MA.Employment53.Employment.aggregateThreshold
#print axioms MA.Employment53.Employment.termWithoutRefusal
#print axioms MA.Employment53.Employment.homeProduction
#print axioms MA.Employment53.Employment.otherObstruction
#print axioms MA.Employment53.Employment.anticipatedComplaint
#print axioms MA.Employment53.Employment.noticeContrast
#print axioms MA.Employment53.Employment.hearingBeforePublication
#print axioms MA.Employment53.Employment.wrongPublicationClock
#print axioms MA.Employment53.Employment.farmHypothesis
#print axioms MA.Employment53.Employment.homeWages
#print axioms MA.Employment53.Employment.householdRetaliation
#print axioms MA.Employment53.Employment.noAutomaticStay
#print axioms MA.Employment53.Employment.authenticatedOrder
#print axioms MA.Employment53.Employment.certificateNecessary
#print axioms MA.Employment53.Employment.migrantExclusions
#print axioms MA.Employment53.Employment.sharedCeiling
#print axioms MA.Employment53.Employment.noDoublePremium
