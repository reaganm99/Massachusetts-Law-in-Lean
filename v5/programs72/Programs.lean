import Std
namespace MA.Programs72.Programs
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-3000-hazardous-waste
-- https://www.mass.gov/regulations/310-CMR-4000-massachusetts-contingency-plan
-- https://www.mass.gov/regulations/310-CMR-4400-dep-selection-approval-and-regulation-of-water-pollution-abatement-projects-receiving-financial-assistance-from-the-state-revolving-fund
-- https://www.mass.gov/regulations/310-CMR-800-the-prevention-andor-abatement-of-air-pollution-episode-and-air-pollution-incident-emergencies
-- https://www.mass.gov/regulations/314-CMR-300-surface-water-discharge-permit-program
-- https://www.mass.gov/regulations/314-CMR-400-massachusetts-surface-water-quality-standards


/- The three references on pages 75, 100 and 365 point to the same
   appendix number. Page 119 gives a different one. No editorial
   correction is made in this model. The numbers encode the federal
   Title 40 edition date, part and appendix respectively. -/

def matches40 (date part appendix wantPart wantAppendix : Nat) : Prop :=
  date = 20080701 ∧ part = wantPart ∧ appendix = wantAppendix

def listingPath (date part appendix : Nat) :=
  matches40 date part appendix 261 7

def through162 (date part appendix : Nat) :=
  matches40 date part appendix 261 9

def through161 (date part appendix : Nat) :=
  matches40 date part appendix 264 9

--@ 11360 11431 11438 11450 | 30.130说明毒性列名依据，30.142的移出清单申请也把原引文改写为经30.162采用的第261部附录七。不存在一个默认版本的同一部、同一附录同时符合明引和30.162的附录九 | 固定州站PDF物理75、100、119页。30.011未另规定时取2008年7月1日。仅证明文号不能统一，不认定条文无效或行政机关采用何解释
theorem citationPaths (date part appendix : Nat) :
    ¬ (listingPath date part appendix ∧ through162 date part appendix) ∧
    ((listingPath date part appendix ∨ through162 date part appendix) ↔
      date = 20080701 ∧ part = 261 ∧ (appendix = 7 ∨ appendix = 9)) := by
  unfold listingPath through162 matches40
  omega

--@ 11360 11449 11450 11668 | 对30.664(7)(b)地下水清单与列名依据的转引，只按附录编号索引会错误相并。部号与法定版本均核验时两者分离 | 固定30.664(7)有统计显著污染证据、无另行适用例外。只核文件范围，不断言两个清单所涉物质全不重叠
theorem appendixKey (date part appendix : Nat) :
    ((through161 date part appendix ∨ through162 date part appendix) ∧
       ¬ through161 date part appendix ↔
      date = 20080701 ∧ part = 261 ∧ appendix = 9) ∧
    (through161 date part appendix → ¬ through162 date part appendix) := by
  unfold through161 through162 matches40
  omega

def researchException (clearCharacteristics clearConstituents : Prop) :=
  clearCharacteristics ∧ clearConstituents

--@ 11450 11431 11753 | 对原已列名的研究处理残余物，若固定30.864明引七的审查，误把不匹配的转引默认为已排除列名成分会在哪些案件多给例外。若未核实即关闭路径又会少给哪些 | 只审30.864(3)(c)1.b，clear与absent为许可人已向主管部门证明无相应特性、无致列名成分。转引冲突仅作为假想软件输入，不假定附录九证明缺失或主管部门实际做法
theorem unresolvedLookup (clear absent : Prop) :
    let resolves := through162 20080701 261 7
    let direct := researchException clear absent
    let permissive := researchException clear (¬ resolves ∨ absent)
    let strict := researchException clear (resolves ∧ absent)
    ((permissive ∧ ¬ direct) ↔ clear ∧ ¬ absent) ∧
    ((direct ∧ ¬ strict) ↔ clear ∧ absent) ∧
    ((permissive ↔ strict) ↔ ¬ clear) := by
  simp [researchException,through162,matches40]
  grind

--@ 11753 11450 | 同一引文错位对另类剩余材料的影响会被独立事先批准路径遮蔽。假设本已按商品管理、具备法定商品特性 | 仅30.864(3)(c)2。present为有致列名成分，safe为已证明无威胁。direct按明引七判断，转引无法核实即视成分不存在仅是假想错误政策
theorem approvalMasksLookup (clear present safe prior : Prop) :
    let direct := clear ∧ (¬ present ∨ (present ∧ safe ∧ prior))
    let fallback := clear ∧
      (¬ through162 20080701 261 7 ∨ ¬ present ∨ (present ∧ safe ∧ prior))
    (fallback ∧ ¬ direct) ↔ clear ∧ present ∧ (¬ safe ∨ ¬ prior) := by
  simp only [through162,matches40]
  grind

--@ 11449 11668 | 30.161清单中初次发现项未复核仍进入合规监测基础。若只收复核确认项，会漏哪些且能否满足7日通知 | 固定30.664(7)正常路径，依法给出初次发现项、全部复核均在一个月内，无(7)(f)等替代证明。未确认时仅讨论(c)明示进入路径，非反向认定不得列入
theorem monitorBasis (found resampled confirmed written : Prop) (lag : Nat) :
    let basis := found ∧ (¬ resampled ∨ (resampled ∧ confirmed))
    let restrictive := found ∧ resampled ∧ confirmed
    (basis ∧ ¬ restrictive ∧ written ∧ lag ≤ 7) ↔
    found ∧ ¬ resampled ∧ written ∧ lag < 8 := by
  grind


/- The rows are indexed by their PDF headings, not by guessed source
   intervals. These are documentary listing tests only. -/
def k001 (sludge creosote penta : Prop) := sludge ∧ (creosote ∨ penta)
def f034 (residue creosote excluded : Prop) := residue ∧ creosote ∧ ¬ excluded
def generatorExposure (shorthand noncompliant exempt listed : Prop) :=
  shorthand ∧ noncompliant ∧ ¬ exempt ∧ listed

--@ 11432 11433 11431 | 木材防腐残余物中K001须从F034排除。若忽略排除，原本已有K001的案卷虽未改变有无列名，却可能多一代码 | 限有争议的工艺残余物，不取废水分支。sludge为该工艺废水处理底泥；creosote、penta指相关工艺。无30.142除名及独立其他代码
theorem woodCode (sludge creosote penta residue : Prop) :
    let k := k001 sludge creosote penta
    let f := f034 residue creosote k
    let unfiltered := f034 residue creosote False
    (k ∨ f ↔ k ∨ unfiltered) ∧
      (unfiltered ∧ ¬ f ↔ residue ∧ sludge ∧ creosote) ∧ ¬ (k ∧ f) := by
  unfold k001 f034
  grind

--@ 11374 11433 11431 11518 | 30.301(3)借30.100引入30.101至199。若只查30.100单一节号，会漏掉K001独立列名所涉产生者的责任入口 | 固定本州产生者、工艺废水底泥，无其他危废路径。noncompliance为已另行成立的30.000违规，delisted为依法除名。仅标记州层面合规责任入口，不确定任何罚额
theorem listThroughRange (creosote penta noncompliance delisted : Prop) :
    let k := k001 True creosote penta
    (generatorExposure (101 ≤ 132 ∧ 132 ≤ 199) noncompliance delisted k ∧
      ¬ generatorExposure (132 = 100) noncompliance delisted k) ↔
    noncompliance ∧ ¬ delisted ∧ (creosote ∨ penta) := by
  unfold generatorExposure k001
  grind

def ma04 (otherwiseRegulated directlyListed : Prop) (basisPoints : Nat) :=
  ¬ otherwiseRegulated ∧ (directlyListed ∨ 100 ≤ basisPoints)

--@ 11432 11448 11431 | MA04的直接列名与成分达到百分之一是两条路径。最大含量恰为100基点且无直接列名时，错把未附废码的列名行略过会漏掉一例 | 仅油漆制造废物。other指其他规制，direct指原料本身另有列名。30.160原件103页Barium行有登记号、废码栏横线。含量按某原料内部重量计，假设只有该行成分可能触发含量分支，无除名
theorem ingredientRow (other direct : Prop) (content : Nat) (cap : content ≤ 10000) :
    (ma04 other direct content ∧ ¬ ma04 other direct 0 ↔
      ¬ other ∧ ¬ direct ∧ 100 ≤ content ∧ content ≤ 10000) ∧
    (ma04 other direct content ∧ ¬ (¬ other ∧ (direct ∨ content > 100)) ↔
      ¬ other ∧ ¬ direct ∧ content = 100) := by
  unfold ma04
  grind


/- Only the administrative treatment of existing determinations is
   modelled. A rejected item of evidence says nothing about safety. -/
def ignitionFile (aqueous named1 named2 equivalent : Prop) (percent degree : Nat) :=
  ¬ (aqueous ∧ percent < 24) ∧ degree < 60 ∧ (named1 ∨ named2 ∨ equivalent)

--@ 11442 11427 11426 | 只认两种列举文件而不认独立等效文件时，D001液体分支漏记还受水溶液例外和严格小于门槛限制 | 已有代表性样本与测定记录。百分数和摄氏读数取非负整数，named1、named2为(a)、(b)完整合规路径，排除其他特性。文件缺陷不能直接判废物安全
theorem equivalentFile (aqueous first second equiv : Prop) (pct degree : Nat) :
    (ignitionFile aqueous first second equiv pct degree ∧
      ¬ ignitionFile aqueous first second False pct degree) ↔
    ¬ first ∧ ¬ second ∧ equiv ∧ (¬ aqueous ∨ pct ≥ 24) ∧ degree ≤ 59 := by
  unfold ignitionFile
  grind

--@ 11428 11443 | D002记录若只认首项列举方法，等效证据损失何时被另一独立分支遮蔽。两个含等号边界和另一严格边界分开 | 固定代表性水溶液样本，测量与单位已复核，p为十分位读数，rate为既有法定条件下每年百分之一毫米数，rateValid是第二路依法确认的测定。只审第一路等效文字
theorem independentFinding (p rate : Nat) (named equiv rateValid : Prop) :
    let first := p ≤ 20 ∨ p ≥ 125
    let second := rateValid ∧ rate > 635
    (((named ∨ equiv) ∧ first ∨ second) ∧ ¬ (named ∧ first ∨ second)) ↔
    ¬ named ∧ equiv ∧ (p ≤ 20 ∨ 125 ≤ p) ∧ (¬ rateValid ∨ rate ≤ 635) := by
  grind

--@ 11444 11429 11519 11425 | 30.154明示无指定测试转30.124标准，若强制要求另交有名测试会遮掉已由知识证据确定的D003记录，继而漏做进一步成分判定 | 固定案件落到30.302(3)的特性审查。knowledge为已依据材料或过程核实的知识证据，criterion为符合30.124任一标准，exempt为30.104豁免，D003排除仅因D001的(5)例外。不否定另有适用测试
theorem noInventedCertificate (knowledge criterion namedFile exempt d001Only treated : Prop)
    (notSole : criterion → ¬ d001Only) :
    let reactive := ¬ exempt ∧ knowledge ∧ criterion
    let invented := reactive ∧ namedFile
    let excepted := d001Only ∧ treated
    ((reactive ∧ ¬ excepted) ∧ ¬ (invented ∧ ¬ excepted)) ↔
      knowledge ∧ criterion ∧ ¬ namedFile ∧ ¬ exempt := by
  grind

--@ 11430 11445 11446 | 对低于0.5%条件内的提取物文书，错收另一类游离液体报告并把边界当作含等号，分别在哪些情形改变本路径结论 | 固定30.125的低固体特定句，solids以万分比计。tclp、filter为分别满足30.155和30.156明引方法的既有记录。只查本句视为提取物的依据，不推断已超过毒性阈值或否定其他等效路径
theorem distinctFiles (solids : Nat) (tclp filter : Prop) :
    (solids ≤ 50 ∧ (tclp ∨ filter) ∧ ¬ (solids < 50 ∧ tclp)) ↔
    (solids = 50 ∧ (tclp ∨ filter)) ∨ (solids ≤ 49 ∧ filter ∧ ¬ tclp) := by
  grind

--@ 11446 11640 | 30.156判定文件确认存在相应液体时，无论有无容器或已加吸附剂，30.629两款衔接。错误排除其中任一情形会漏报 | 固定本节填埋限制适用，valid已满足法定方法，liquid与free为所列状态。未命中本路径不推定准入
theorem containerRule (valid liquid free container sorbents : Prop) :
    let found := valid ∧ (liquid ∨ free)
    let barred := (¬ container ∧ found) ∨ (container ∧ found)
    let narrowed := ¬ container ∧ found ∧ ¬ sorbents
    (barred ∧ ¬ narrowed) ↔ valid ∧ (liquid ∨ free) ∧ (container ∨ sorbents) := by
  grind


/- Class-specific cross references. Each range imports a particular
   actor, document or exception into the receiving provision. -/
def b1Disposal (list133 list136 unused land : Prop) :=
  (list133 ∨ list136) ∧ unused ∧ land

--@ 11471 11472 11473 | 30.231(2)以30.230纳入30.232。按许可路径申请时，回收地异于所报地址，省略地点导致漏检的完整范围 | 固定以构成处置的方式使用，拟按B(1)许可回收。未使用且通常用于土地，并列于或属于任一所列清单。另一路全面合规与未走许可申请者分开
theorem locationOmission (l133 l136 unused land choosePermit different stated : Prop) :
    let covered := b1Disposal l133 l136 unused land ∧ choosePermit
    (covered ∧ ¬ ((230 ≤ 232 ∧ 232 ≤ 239 ∧ different) → stated)) ↔
    (l133 ∨ l136) ∧ unused ∧ land ∧ choosePermit ∧ different ∧ ¬ stated := by
  unfold b1Disposal
  grind

--@ 11474 11478 11480 | 30.244把销售者定义用于30.240整组。30.246(2)(c)要求燃用方在接受首批交货前向销售者提供证明。仅按已成交识别销售者会漏掉拟售或已要约者 | 固定受规制燃料、接受首批货的义务人和可能接收该证明的交易相对方。eligibleBuyer指燃用意图或实际燃用，未假定发出要约即须交证明。conversionOnly为转交他人加工而对方不拟且不实际燃用的明文排除。sent为三项内容完整的事先证明，未审行业其他要求
theorem offersCount (completed proposed eligibleBuyer conversionOnly sent : Prop) :
    let recipient := (completed ∨ proposed) ∧ eligibleBuyer ∧ ¬ conversionOnly
    (240 ≤ 246 ∧ 246 ≤ 249 ∧ recipient ∧ ¬ sent ∧ ¬ (completed ∧ eligibleBuyer ∧ ¬ sent)) ↔
    proposed ∧ ¬ completed ∧ eligibleBuyer ∧ ¬ conversionOnly ∧ ¬ sent := by
  grind

--@ 11474 11508 11484 11475 11512 | 30.251(4)的B(2)与C路径须各自配套。两张许可任选、两组义务任选会多放哪些跨组文件 | 固定事涉其他危废且两类合规均独立评估，B组以30.241的许可路径检查期间与活动授权，pc为其余条件均合格的C许可，拟或已接收贮存异地生成材料时，还须满足30.294的危废管理义务，其他适用条件已满足。保留(c)全面遵守30.200以外规则的独立替代。仅审本款
theorem mixedPermit (pb pc activeB authorizedB storage hazardousRule general : Prop) :
    let compliesB := activeB ∧ authorizedB
    let compliesC := storage → hazardousRule
    let passed := (pb ∧ compliesB) ∨ (pc ∧ compliesC) ∨ general
    let mixed := ((pb ∨ pc) ∧ (compliesB ∨ compliesC)) ∨ general
    (mixed ∧ ¬ passed) ↔
      ¬ general ∧ ((pb ∧ ¬ pc ∧ compliesC ∧ ¬ compliesB) ∨
        (pc ∧ ¬ pb ∧ compliesB ∧ ¬ compliesC)) := by grind

--@ 11499 11501 11502 11500 | 30.273申请须解释如何合规于30.270整组。若只叙述30.271的实际回收形式而未交代30.272的异州去向，将漏掉双重通知缺口 | 固定按B(4)申请且有相应转移，非30.305或已有当地B(4)许可设施，目标在州外。认可可来自EPA或等效州资格，通知为法定书面形式。不把去向说明等同许可获批
theorem destinationNotice (metal valuable federal equivalent toDept toGen : Prop) :
    let destination := (federal ∨ equivalent) ∧ toDept ∧ toGen
    let forms := metal ∨ valuable
    (forms ∧ (federal ∨ equivalent) ∧ (toDept ∨ toGen) ∧
      ¬ ((270 ≤ 272 ∧ 272 ≤ 279) → destination)) ↔
    forms ∧ (federal ∨ equivalent) ∧ ((toDept ∧ ¬ toGen) ∨ (¬ toDept ∧ toGen)) := by
  grind

--@ 11483 11467 11486 11519 | 30.222要求产生地保存30.250整组合规文件，含30.253对30.302特性判定的明引。若只查燃料达标记录会漏掉哪些判定缺口 | 合规格使用过的油燃料，非所列取暖设备，其他特定文件均已具备。已过排除及清单判断。land为土地处置限制目的，test含合规等效办法，knowledge含材料或过程知识。只审所选子项
theorem documentaryGap (fuelRecord listed land test knowledge : Prop) :
    let determination := (land ∨ ¬ listed) → test ∨ knowledge
    (fuelRecord ∧ ¬ ((250 ≤ 253 ∧ 253 ≤ 269) → determination)) ↔
    fuelRecord ∧ (land ∨ ¬ listed) ∧ ¬ test ∧ ¬ knowledge := by grind

--@ 11523 11560 11526 | 30.405收运入口明引30.310。六联纸单以第六联的产生者和承运人双签作抽检，与电子单替代并列。漏掉签名可能因有效电子单而不改变结果 | 固定本国普通公路交接，纸单若有承运人签名，日期已核，排除30.314、315例外和出口。已有其余纸单要件，含40 CFR 262.23。只审交接签名，不提前要求目的地后续签名，电子单须满足取得、完成、传输及有效签名
theorem signatureRoute (paper generator carrier eRecord eSigned : Prop) :
    let electronic := eRecord ∧ eSigned
    let strict := (paper ∧ generator ∧ carrier) ∨ electronic
    ((paper ∨ electronic) ∧ ¬ strict) ↔
      paper ∧ (¬ generator ∨ ¬ carrier) ∧ (¬ eRecord ∨ ¬ eSigned) := by grind


/- Special project designation. Only ordinary municipal support for
   Eligible Person / Eligible Tenant applications is counted. No
   approval probability or change in Massachusetts law is assumed. -/

def municipalLimit (residents : Nat) :=
  if residents ≤ 50000 then 2 else min 6 (2 + residents / 50000)
def counted (x : Bool) : Nat := if x then 1 else 0
def threeLetters (a b c : Bool) := counted a + counted b + counted c ≤ 2

--@ 11900 | 三个适格私人申请逐一及任取两个，所有支持组合都能在未超额的完整安排中出现，唯一不可能的三元组合是同时全支持 | 同一年同一个不超过五万人市镇，无此前占额、无书面特别请求。三份独立申请，固定其余条件。比较市镇普通支持的可能集合，不是最后许可
theorem supportTriples (a b c : Bool) :
    (∃ z, threeLetters a b z) ∧ (∃ y, threeLetters a y c) ∧
    (∃ x, threeLetters x b c) ∧
    (¬ threeLetters a b c ↔ a = true ∧ b = true ∧ c = true) := by
  refine ⟨⟨false,?_⟩,⟨false,?_⟩,⟨false,?_⟩,?_⟩ <;>
    cases a <;> cases b <;> cases c <;> simp [threeLetters,counted]

def extendsLetters (limit used total seen yes : Nat) :=
  yes ≤ seen ∧ seen ≤ total ∧ ∃ extra, extra ≤ total - seen ∧ used + yes + extra ≤ limit

--@ 11900 | 一年尚有若干普通支持名额。相较删除上限，观察任意k个项目的全部支持数首次出现差异之点为余量加一，前提是项目总数足够 | 其余项目可以全部不获支持，项目之间除上限外无联合约束。不给公共主体项目占额，不将未支持等同项目不合格。只检验选择集合
theorem extentOfObservation (limit used total seen : Nat)
    (room : used ≤ limit) (subset : seen ≤ total) :
    ((∀ yes, yes ≤ seen → extendsLetters limit used total seen yes) ↔
      seen ≤ limit - used) ∧
    (¬ extendsLetters limit used total seen seen ↔ limit - used + 1 ≤ seen) := by
  have extend (yes : Nat) : extendsLetters limit used total seen yes ↔
      yes ≤ seen ∧ used + yes ≤ limit := by
    unfold extendsLetters
    constructor
    · rintro ⟨_,_,e,_⟩
      omega
    · intro h
      exact ⟨h.1,subset,0,by omega⟩
  constructor
  · constructor
    · intro h
      have := (extend seen).mp (h seen (by omega))
      omega
    · intro h yes small
      exact (extend yes).mpr (by omega)
  · rw [extend]
    omega

--@ 11900 | 市镇人口正好五万仍为两额。两额已占用时第3份、五额已占用时第6份私人申请可新增普通支持的边界 | 仅在甲读法下，多于五万按全体居民每满五万加一，不超六。第三份及第六份边界均取决于读法。乙读法另证
theorem letterCap (people : Nat) :
    (3 ≤ municipalLimit people ↔ people > 50000) ∧
    (6 ≤ municipalLimit people ↔ people ≥ 200000) ∧ municipalLimit people ≤ 6 := by
  unfold municipalLimit
  split <;> omega

--@ 11899 11909 11900 11902 | 40.0070(1)指向40.0060组的实质审查。两市镇都有支持函时，错把公共机关申请占私人限额会在哪些情形错排本次项目。任一地已满须分出书面例外和主管裁量 | 固定两市镇均不超过五万人，项目跨两地。writtenA/B为各自主管书面请求，accept为部门实际选择按例外考虑。假设超额时只审项目资格，不主张请求本身扩展市镇名额或产生许可
theorem pairedTowns (usedA usedB pubA pubB : Nat) (writtenA writtenB accept : Prop) :
    let ordinary := usedA < 2 ∧ usedB < 2
    let exceptional := writtenA ∧ writtenB ∧ accept
    let reviewed := ordinary ∨ (¬ ordinary ∧ exceptional)
    (reviewed ∧ ¬ ordinary ↔
      (usedA ≥ 2 ∨ usedB ≥ 2) ∧ writtenA ∧ writtenB ∧ accept) ∧
    (ordinary ∧ ¬ (usedA + pubA < 2 ∧ usedB + pubB < 2) ↔
      usedA ≤ 1 ∧ usedB ≤ 1 ∧ (2 ≤ usedA + pubA ∨ 2 ≤ usedB + pubB)) := by
  grind

--@ 11900 11901 | 40.0061(2)(b)2文字提支持函却转至(3)(e)，40.0062申请明指(f)。保留独立申请材料核验后，错误地无条件加上(e)分类要求，只在非综合延长案且分类未交时会额外排除 | 限适格个人或承租人，支持函来自每个有关市镇并列明公共利益，其他材料齐。tier表示在申请时或之前已提交。另比较只要分类不再审信的错误审查，不改写原文
theorem supportReference (benefitLetters comprehensive tier : Prop) :
    let named := benefitLetters ∧ (comprehensive → tier)
    let expanded := benefitLetters ∧ tier
    (named ∧ ¬ expanded ↔ benefitLetters ∧ ¬ comprehensive ∧ ¬ tier) ∧
    ((tier ∧ ¬ named) ↔ tier ∧ ¬ benefitLetters) := by grind


/- Notification and independent abatement obligations. This is a model
   of legal time limits from assigned facts, not safety advice. -/
def dieselTrigger (left right : Nat) (sheen vehicleException : Prop) :=
  ¬ vehicleException ∧ (left + right ≥ 10 ∨ sheen)

--@ 11971 11972 11946 11951 | 在40.0350借40.0351定位油类表值的路径，柴油同一设施同一事件24小时内两笔合看。误把油膜也限于足量、并漏掉事故例外，可能双向出错 | 既有报告义务人知悉，已知整加仑量且为正总量，排除其他触发与豁免。40.1600表1物理381页柴油行另核10加仑，未把误并的表计入覆盖。vehicle仅乘用车事故致该车油箱破裂
theorem dieselComparison (a b : Nat) (sheen vehicle : Prop) :
    let required := dieselTrigger a b sheen vehicle
    let wrong := a + b ≥ 10
    (required ∧ ¬ wrong ↔ ¬ vehicle ∧ sheen ∧ a + b ≤ 9) ∧
    (wrong ∧ ¬ required ↔ vehicle ∧ 10 ≤ a + b) := by
  unfold dieselTrigger
  grind

--@ 11946 11951 11988 11990 11986 11934 11903 11979 | 特别项目许可及下游地位同在，后续分级期限暂停并不解除新的两小时通报及立即响应。把暂停扩成全面免除会漏报哪项独立缺口 | 固定同一责任方为应通知人和许可人，有效下游地位。柴油同一事件场地水面油膜分支，已知4和5加仑合计不足十加仑，除乘用车事故无别的例外，排除72小时等独立触发。prompt含尽快，ira表示履行立即响应
theorem stillRespond (sheen vehicle notified prompt ira : Prop) (minutes : Nat) :
    let triggered := dieselTrigger 4 5 sheen vehicle
    let report := notified ∧ prompt ∧ minutes ≤ 120
    let defects := (triggered ∧ ¬ report) ∨ (triggered ∧ ¬ ira)
    defects ↔ sheen ∧ ¬ vehicle ∧
      (¬ notified ∨ ¬ prompt ∨ 121 ≤ minutes ∨ ¬ ira) := by
  unfold dieselTrigger
  grind

--@ 11986 11979 11990 11903 | 特别项目许可的40.0400整体义务含立即响应意向沟通。四个时间中，若忽略两项现场口头时点，错误放宽的窗口恰为哪些小时 | 四个时点都发生，单位为统一小时。仅比较最迟时刻，未假定事先沟通足以代替当场履行。interim已给定，首项本人正在口头通报，次项部门口述责任，第三项责任通知收件后72小时，不重算两小时报告义务
theorem oralDeadlines (selfOral told letter interim atHour : Nat) :
    let shortened := min (letter + 72) interim
    let full := min (min selfOral told) shortened
    (atHour ≤ shortened ∧ ¬ atHour ≤ full) ↔
    (selfOral < atHour ∨ told < atHour) ∧ atHour ≤ letter + 72 ∧ atHour ≤ interim := by
  omega

--@ 11934 11998 12007 12000 12008 | 40.0184(3)下游材料允许的两类措施各引一组规则。持续实施时，出现重大偏离和未提交立即响应终报的范围可以不同 | 两类措施分别满足本身初始资格，现仅检40.0442(1)(b)和40.0461(3)。different指所遇物质、迁移或暴露路径明显不同。urgent为同一局部已识别的两小时或72小时事项
theorem abatementRoutes (different urgent completed : Prop) :
    let ram := ¬ different
    let utility := urgent → completed
    (ram ∧ ¬ utility ↔ ¬ different ∧ urgent ∧ ¬ completed) ∧
    (utility ∧ ¬ ram ↔ different ∧ (¬ urgent ∨ completed)) ∧
    (¬ ram ∧ ¬ utility ↔ different ∧ urgent ∧ ¬ completed) := by grind


--@ 11881 11885 12007 12009 | 两处14日起算点并不相同。初挖后才移出时，按移出起算通过却按初挖起算未通过的完整差集，反方向为空 | 固定公用设施措施符合安全或交通需要、非危废、合格异地临存及回原址原点附近的回填或场内处理条件。均取已算好的自然日序、无调整。只比条件，不裁两规范的解释优先
theorem returnWindow (excavation removal returned : Nat)
    (order : excavation ≤ removal) (later : removal ≤ returned) :
    let fromDig := returned ≤ excavation + 14
    let fromRemoval := returned ≤ removal + 14
    (fromRemoval ∧ ¬ fromDig ↔
      max removal (excavation + 15) ≤ returned ∧ returned ≤ removal + 14) ∧
    (fromDig → fromRemoval) ∧
    ((∃ r, removal ≤ r ∧ r ≤ removal + 14 ∧ excavation + 14 < r) ↔
      excavation < removal) := by
  refine ⟨by omega,by omega,?_⟩
  constructor
  · rintro ⟨r,_⟩
    omega
  · intro h
    exact ⟨removal + 14,by omega⟩

def professionalRelief (oil : Prop) (amount : Nat) :=
  (oil ∧ amount ≤ 100) ∨ (¬ oil ∧ amount ≤ 20)

--@ 11881 11885 12007 12009 | 公用工程的专业人员豁免仅剔除40.0034(4)(a)一项，不同时剔除临存管理义务。把混合类误套纯油标准会在何体积误免 | 固定40.0462(4)指定活动且已达适用浓度。oil为仅油或废油，否则为指定有害物或与油混合，量为场地累积整立方码。固定未聘专业人员，选用同一主体的另一贮存地点且不属危废，stored表示临存管理合规，除所列门槛外其他条件已具
theorem professionalScope (oil stored : Prop) (amount : Nat) :
    let relief := professionalRelief oil amount
    ((amount ≤ 100 ∧ ¬ relief) ↔ ¬ oil ∧ 21 ≤ amount ∧ amount ≤ 100) ∧
    (relief ∧ ¬ (relief ∧ stored) ↔
      ¬ stored ∧ (amount ≤ 20 ∨ (oil ∧ amount ≤ 100))) := by
  unfold professionalRelief
  grind

--@ 11888 11891 11892 12000 | 40.0442(2)(c)所列地下水项目排放引入40.0040。仅查接收方条件却漏查非公设施许可限值和设施适足性会错收哪些文件 | 固定公共污水处理厂与非公处理厂二选一，公共分支其他条件已具。terms为接收方适用许可批准条件均满足。均不推定接收方依此有义务接收，也不免其他许可
theorem worksAndPermission (nonpublic terms limits adequate : Prop) :
    let standards := terms ∧ (nonpublic → limits ∧ adequate)
    (terms ∧ ¬ standards ↔ terms ∧ nonpublic ∧ (¬ limits ∨ ¬ adequate)) ∧
    (standards ∧ nonpublic → terms ∧ limits ∧ adequate) := by grind

--@ 12015 12016 11940 12019 | 第一期报告意见以40.0480整组为准。只因井数不足就断言不能给合规意见会漏掉哪些经技术论证免除且已说明的情形 | 固定须提交第一期报告且其他材料齐，不讨论修改数量的中间方案。只审专业人员依现场情况及RAPS完全免除三井要求，报告须披露项目和理由。未推定专业人员须给肯定意见
theorem wellOpinion (wells : Nat) (professional identified reasons : Prop) :
    let adequate := wells ≥ 3 ∨ (professional ∧ identified ∧ reasons)
    (adequate ∧ ¬ wells ≥ 3 ↔
      wells ≤ 2 ∧ professional ∧ identified ∧ reasons) ∧
    (professional ∧ ¬ adequate ↔
      professional ∧ wells ≤ 2 ∧ (¬ identified ∨ ¬ reasons)) := by grind


/- Sensitivity only. No claim about the Department's chosen denominator. -/
def overThresholdLimit (residents : Nat) :=
  min 6 (2 + (residents - 50000) / 50000)

--@ 11900 | 两种加额读法的普通市镇支持差异逐一定位到第三至第六份。二十五万起六份封顶令结果重新相同 | 甲按全体居民，乙仅以超过五万部分为基数，各满五万加一。比较同年正序的第n份私人支持，无其他占额，不引公共机关、书面请求或部门裁量。均为敏感性假设，未判定实际解释
theorem capSensitivity (people ordinal : Nat) :
    let allCount := municipalLimit people
    let excess := overThresholdLimit people
    excess ≤ allCount ∧
    (allCount ≠ excess ↔ 50000 < people ∧ people < 250000) ∧
    (allCount = 6 ∧ excess = 6 ↔ 250000 ≤ people) ∧
    ((ordinal ≤ allCount ∧ ¬ ordinal ≤ excess) ↔
      (ordinal = 3 ∧ 50000 < people ∧ people < 100000) ∨
      (ordinal = 4 ∧ 100000 ≤ people ∧ people < 150000) ∨
      (ordinal = 5 ∧ 150000 ≤ people ∧ people < 200000) ∨
      (ordinal = 6 ∧ 200000 ≤ people ∧ people < 250000)) := by
  unfold municipalLimit overThresholdLimit
  split <;> omega

--@ 11900 | 同一支持历史在两读法下均可行时，全部剩余申请的支持集合有差异，当且仅当人口在分歧段且申请量能耗尽较紧余量后再多一份 | 其余项目可任意不支持。总量为本次比较的待决私人申请数，只比较普通市镇支持。两读法未指称任何既有软件或修订
theorem capInvisible (people used total : Nat)
    (history : used ≤ overThresholdLimit people) :
    (∃ k, k ≤ total ∧ used + k ≤ municipalLimit people ∧
      ¬ used + k ≤ overThresholdLimit people) ↔
    50000 < people ∧ people < 250000 ∧ overThresholdLimit people < used + total := by
  obtain ⟨le,neq,_⟩ := capSensitivity people 3
  constructor
  · rintro ⟨n, _⟩
    have h := neq.mp (by omega)
    omega
  · rintro ⟨lo,hi,more⟩
    have h := neq.mpr ⟨lo,hi⟩
    exact ⟨overThresholdLimit people + 1 - used, by omega⟩


/-
Scope of selected collective citations in 310 CMR 40. Omitting the chapter
prefix "40." gives numerical paragraph keys, e.g., 40.0061 becomes 61.
We compare a lookup confined to the literal number with a lookup that
loads the defined member sections. These are deliberately different
hypothetical checklists. A failed lookup never decides the legal merits.
-/
def band (lo hi code : Nat) := lo ≤ code ∧ code ≤ hi
def specialGroup := band 61 70
def comprehensiveGroup := band 801 899
def assessmentGroup := band 831 849
def alternativesGroup := band 851 869
def implementationGroup := band 871 889
def ongoingGroup := band 891 899
def riskGroup := band 901 999
def solutionGroup := band 1001 1099
def publicGroup := band 1400 1449

--@ 11899 11909 11900 11902 | 40.0070(1)决定时须考虑40.0060整组。只查同号页会同时漏掉项目资格因素与综合延期的分级时点。纳入整组却将支持信当作充分条件，又会漏掉另一类缺口 | 抽查两个应考虑事项，不把审查结论当作许可决定。固定私人申请及其他条件，letters为各地合格支持、年度名额或裁量例外均满足。tier为分级申请不晚于本申请。非综合延长无需按此项补交
theorem specialScreen (letters comprehensive tier factorConsidered : Prop) :
    let screen := (specialGroup 63 → factorConsidered) ∧
      (specialGroup 61 → letters ∧ (comprehensive → tier))
    let single := (60 = (63 : Nat) → factorConsidered) ∧
      (60 = (61 : Nat) → letters ∧ (comprehensive → tier))
    (single ∧ ¬ screen ↔ ¬ factorConsidered ∨ ¬ letters ∨ (comprehensive ∧ ¬ tier)) ∧
    (factorConsidered ∧ letters ∧ ¬ screen ↔
      factorConsidered ∧ letters ∧ comprehensive ∧ ¬ tier) := by
  simp [specialGroup, band]
  grind

--@ 12196 11915 12197 12206 | 21C设施公参按40.0113(1)(f)援入40.1400。范围含40.1401的资助信息目标，未凭此编号延到40.1453。错误地只向通过资格审查者提供相关信息会掩盖哪些公众告知缺口 | 非部门实施的适格21C场地，applicable和practicable为部门就该项所定。固定受影响的申请人。legal含授予时法定收付和承担资金责任。liable与responding均限该场地法定类别。信息目标面向公众，非个体通知权
theorem grantsAndInformation
    (applicable practicable informed legal excludes liable responding : Prop) :
    let screening := legal ∧ ¬ excludes ∧ ¬ liable ∧ ¬ responding
    let infoGap := applicable ∧ practicable ∧ publicGroup 1401 ∧ ¬ informed
    let confined := infoGap ∧ screening
    ¬ publicGroup 1453 ∧
    (infoGap ∧ ¬ confined ↔ applicable ∧ practicable ∧ ¬ informed ∧
      (¬ legal ∨ excludes ∨ liable ∨ responding)) ∧
    (confined → infoGap) := by
  simp [publicGroup,band]
  grind

--@ 12196 11915 12197 12206 12211 | 40.1400的告知目标与40.1458的明列资助区间并行。资助资格和事后报销审核不会因公参不适用而消失。把两个区间混同会多放哪些报销材料 | 候选受影响团体单独申请。剔除不合理限制参与、责任人及本场其他实施者。authorized为授奖时收付与承担责任资格，incurred为受资助人已发生费用，papers为协议所需付款前文件。仅付款条件抽检，非授奖或拨款命令
theorem agreementRange (imposed informed authorized incurred papers : Prop) :
    let notice := (imposed ∧ publicGroup 1401 → informed)
    let proper := (band 1450 1462 1453 → authorized) ∧ incurred ∧ papers
    let misrouted := (publicGroup 1453 → authorized) ∧ incurred ∧ papers
    (notice ∧ misrouted ∧ ¬ proper ↔
      (¬ imposed ∨ informed) ∧ incurred ∧ papers ∧ ¬ authorized) ∧
    (proper ∧ ¬ notice ↔
      authorized ∧ incurred ∧ papers ∧ imposed ∧ ¬ informed) := by
  simp [publicGroup,band]
  grind


/- The imported technical standard, an independent stricter requirement
   and a requirement to file a statement are three distinct questions. -/
def riskLayer (licensedOrInterim closed restored : Prop) : Prop :=
  ¬ licensedOrInterim ∧ ¬ closed ∧ riskGroup 901 ∧ ¬ restored

--@ 11915 12078 12079 12135 | 21C设施40.0113(1)(e)援入的风险表征义务须在两类填埋场边界外，回到背景值的单元适用40.0901例外。独立较严标准可遮蔽内部触发的误判 | 只问一项特定介质的风险表征。许可含30.099(6)的临时许可，关闭须符合310 CMR 30.633。restored为经响应措施降至背景，接近不算。strong为另有更严且独立要求本项的规范。此转引不要求永久或临时方案声明
theorem stricterLayer (licensedOrInterim closed restored strong : Prop) :
    let internal := riskLayer licensedOrInterim closed restored
    let target := internal ∨ strong
    let wrong := ((¬ licensedOrInterim ∨ ¬ closed) ∧ ¬ restored) ∨ strong
    (wrong ∧ ¬ target ↔ ¬ strong ∧ ¬ restored ∧
      ((licensedOrInterim ∧ ¬ closed) ∨ (¬ licensedOrInterim ∧ closed))) ∧
    (target ∧ ¬ internal ↔
      strong ∧ (licensedOrInterim ∨ closed ∨ restored)) ∧
    (target ∧ ¬ strong ↔
      ¬ licensedOrInterim ∧ ¬ closed ∧ ¬ restored ∧ ¬ strong) := by
  simp [riskLayer,riskGroup,band]
  grind

--@ 12078 12079 12135 | 背景值例外可以只到一项介质。甲已回到背景、乙尚未时不能将甲的风险豁免上提成全场不必再响应；只趋近背景不等于达到 | 二介质穷尽场地全部对象，甲乙各含所有相关物。固定适用40.0900且均已采取措施，比较40.0901(3)和40.1020(1)(2)的明示依据。其他可能终止依据及独立法律另计
theorem restorationUnits (a b towardA towardB : Prop)
    (first : a → towardA) (second : b → towardB) :
    let whole := a ∧ b
    let someRiskExempt := riskGroup 901 ∧ (a ∨ b)
    let approach := towardA ∧ towardB
    (someRiskExempt ∧ ¬ whole ↔ (a ∧ ¬ b) ∨ (¬ a ∧ b)) ∧
    (approach ∧ ¬ whole ↔ (towardA ∧ ¬ a ∧ towardB) ∨
      (towardB ∧ ¬ b ∧ towardA)) ∧
    (whole → approach ∧ someRiskExempt) := by
  simp [riskGroup,band]
  grind

def sufficientEvaluation (scope raps scale demonstrated applicable : Prop) :=
  scope ∧ raps ∧ scale ∧ demonstrated ∧ applicable

--@ 12047 12127 12131 12078 12079 | 40.0852(1)是否仍须第三期，取决于40.1000所要求的永久方案。不能只凭风险范围充分和所附达标说明判定。遗漏履行标准、复杂程度匹配或合规程序中任一门槛会错免第三期 | 固定已完成二期，普通需风险表征且未回到背景。scope已合40.0900科学方法及指南考虑。仅关注评估依据，假设永久方案其余全部条件均满足，demonstrated为评估就适用实体要求给出证明。未声称二期报告自动构成永久方案
theorem phaseThreeOmission (scope raps scale demonstrated applicable : Prop) :
    let evidence := sufficientEvaluation (riskGroup 901 ∧ scope)
      raps scale demonstrated applicable
    let regular := solutionGroup 1004 → evidence
    let shallow := scope ∧ demonstrated
    (¬ regular ∧ shallow ↔ scope ∧ demonstrated ∧
      (¬ raps ∨ ¬ scale ∨ ¬ applicable)) ∧
    (regular → shallow) ∧
    (¬ regular ∧ (1000 = (1004 : Nat) → evidence) ↔
      ¬ scope ∨ ¬ raps ∨ ¬ scale ∨ ¬ demonstrated ∨ ¬ applicable) := by
  simp [solutionGroup,riskGroup,band,sufficientEvaluation]
  grind


/- Before classification. "Clears" means only the named checks pass. -/
def inDefault (bothMissingLate noncompliance changed : Prop) :=
  bothMissingLate ∨ (noncompliance ∧ changed)

--@ 12035 12023 12024 12037 | 40.0501(5)允许分级前先行二期，但40.0502(2)禁止在默认ID场地做40.0800组行动，该组还要求聘请专业人士。假想仅检查有无书面另令会漏查哪些项目 | 只看无事先批准的二期普通案。未完成通常分级，不排除已转默认类。缺件为适用截止日过后永久方案声明与分级件均未提交。changed限已据40.0583改类且未恢复。无期限例外，书面另令限定为须获事先批准
theorem pendingTier (order bothMissingLate noncompliance changed licensed : Prop) :
    let barred := inDefault bothMissingLate noncompliance changed
    let phaseII := comprehensiveGroup 810
    let clears := ¬ order ∧ (phaseII → ¬ barred ∧ licensed)
    (¬ order ∧ ¬ clears ↔ ¬ order ∧
      (bothMissingLate ∨ (noncompliance ∧ changed) ∨ ¬ licensed)) ∧
    (clears ∧ noncompliance ↔ ¬ order ∧ noncompliance ∧
      ¬ changed ∧ ¬ bothMissingLate ∧ licensed) := by
  simp [comprehensiveGroup,band,inDefault]
  grind

--@ 12035 12037 12038 12039 12046 12047 12055 12142 | 40.1050(2)(a)点名40.0830与40.0850。普通临时方案的二三期审查中，技术论证可免一个评价要素，不能同时免二期报告、三期计划等程序。合并不等于省略 | 无下游替代，假设二期、三期适合合并且其余工作均完毕。element为一项可免的实质评估，reason及record为适当论证、现场说明与所需证明均已提供。报告及计划各指已具全部程序件。仅审所列文书，不判临时方案成立
theorem technicalNotProcedural (element reason record report plan : Prop) :
    let justified := reason ∧ record
    let substantive := element ∨ (comprehensiveGroup 810 ∧ justified)
    let procedural := (assessmentGroup 832 → report) ∧
      (alternativesGroup 852 ∧ alternativesGroup 861 → plan)
    let required := substantive ∧ procedural
    let loose := element ∧ procedural ∨ justified
    (loose ∧ ¬ required ↔ reason ∧ record ∧ (¬ report ∨ ¬ plan)) ∧
    (required ∧ ¬ element ↔ ¬ element ∧ reason ∧ record ∧ report ∧ plan) ∧
    (required ∧ ¬ justified ↔ element ∧ report ∧ plan ∧ (¬ reason ∨ ¬ record)) := by
  simp [comprehensiveGroup,assessmentGroup,alternativesGroup,band]
  grind

--@ 12038 12039 12041 12046 12047 12055 12142 | 同一件中可同时存在二期与三期的独立欠缺。把二期现场工作提前这一例外也套到三期详细分析，会漏掉何种文件 | 已分级，无下游替代。早做现场工作仅影响二期事先范围书，其他情形须按时交含计划进度的范围书。第三期如须详细评价，需讨论筛后方案逐标准比较和权重。无技术免除或部门另令，仅审这两组内容
theorem earlyFieldwork (early timely schedule detailed comparisons weights : Prop) :
    let second := assessmentGroup 832 ∧ assessmentGroup 834 ∧ ¬ early → timely ∧ schedule
    let third := alternativesGroup 852 ∧ alternativesGroup 861 ∧ detailed →
      comparisons ∧ weights
    let proper := second ∧ third
    let conflated := early ∨ (timely ∧ schedule ∧ third)
    (conflated ∧ ¬ proper ↔ early ∧ detailed ∧ (¬ comparisons ∨ ¬ weights)) ∧
    (¬ second ∧ ¬ third ↔ ¬ early ∧ (¬ timely ∨ ¬ schedule) ∧
      detailed ∧ (¬ comparisons ∨ ¬ weights)) ∧
    (proper → conflated) := by
  simp [assessmentGroup,alternativesGroup,band]
  grind

--@ 12038 12046 12047 12142 | 40.1050(2)(b)的下游报件与40.0852(3)前序例外同时通过，仍可能达不到40.1050(1)(e)独立列出的三期结论。若坚持累积检查，在哪些事实增加排除 | 仅比较所列各句一起读取或下游另读两种检验，不决定哪种解释有法律效力。second和third已分别按两条群核实完成，down表示合式下游报件并在其后才拟达临时方案。feasible为三期认定可行，否则已认定不可行，continuing为将按要求继续
theorem downstreamReading (down second third feasible continuing : Prop) :
    let stages := ((assessmentGroup 832 ∧ second) ∧ (alternativesGroup 852 ∧ third)) ∨ down
    let sequence := stages ∧ (down ∨ third)
    let aftermath := third ∧ (¬ feasible ∨ (feasible ∧ continuing))
    let separated := down ∨ (second ∧ aftermath)
    let cumulative := sequence ∧ aftermath
    (separated ∧ ¬ cumulative ↔ down ∧ (¬ third ∨ (feasible ∧ ¬ continuing))) ∧
    (cumulative → separated) ∧
    (cumulative ∧ ¬ second ↔ down ∧ ¬ second ∧ third ∧ (¬ feasible ∨ continuing)) := by
  simp [assessmentGroup,alternativesGroup,band]
  grind


--@ 12059 12060 12061 12066 | 四期声明中的专业意见涉及40.0870。履行接收计划、按书面令获批、重大修改事先报送和初运达标是不同问题。若一律要求审批却忽略修改报送，两方向均会错判 | 对实施合规作局部检查。固定无40.0046(3)情形和其他审批缺欠。filed为完整计划已获部门收件，ordered为另有事先批准书面指令，modified为实施了重大修改。只比较意见所问内容，不假定意见结论为肯定或部门仅收肯定意见
theorem implementationOpinion (filed ordered approved modified timely performance : Prop) :
    let implementation := implementationGroup 871 →
      filed ∧ (ordered → approved) ∧ (modified → timely)
    let content := implementation ∧ performance
    let checklist := filed ∧ approved ∧ performance
    (checklist ∧ ¬ content ↔ filed ∧ approved ∧ performance ∧ modified ∧ ¬ timely) ∧
    (content ∧ ¬ checklist ↔ filed ∧ performance ∧ ¬ ordered ∧ ¬ approved ∧
      (¬ modified ∨ timely)) := by
  simp [implementationGroup,band]
  grind

--@ 12059 12060 12066 12069 12070 | 四期活动完成与有必要继续实施触发五期范围。依据40.0879(3)切换收费还取决于收到合式且指明确需五期的完成声明。只按技术必要性切换太早的全部时段 | 固定四期其他工作已完成，final表示完成终检，need为实现永久或临时方案确需后续运行、维护或监测。receipt表示部门已收到合式声明，假设其如实标明所需活动。仅测本条触发，不判断当期已收款项、账户余额或退款
theorem feeBeforeReceipt (final need receipt : Prop) :
    let phaseIV := implementationGroup 871 ∧ final
    let phaseV := ongoingGroup 891 ∧ phaseIV ∧ need
    let fee := receipt ∧ phaseV
    (need ∧ ¬ fee ↔ need ∧ (¬ final ∨ ¬ receipt)) ∧
    (phaseV ∧ ¬ fee ↔ need ∧ final ∧ ¬ receipt) ∧
    (fee → final ∧ need) := by
  simp [implementationGroup,ongoingGroup,band]
  grind

--@ 12066 12069 12070 12071 | 同一完成声明收件触发收费转换和常规首次报告时钟，却不在收件当天即届满。把四期完成月当成收件月时，何时误判首报迟交。累计多算至少一项到期常规报告恰需两事件月差加本周期余月达到六 | 固定四期已完成、确需五期且合式声明据实写明，五期一直实施。没有前期持续主动运行的原时程，非补充监测报告，未另缩期。日期为同一日号的连续月份且无顺延。首次按不迟于门槛比较，periods数截至观察月已到期的最低报告期数，不推断提前交即合规
theorem receiptClock (done received filed : Nat)
    (chronology : done ≤ received) (after : received ≤ filed) :
    let covers := ongoingGroup 891 ∧ ongoingGroup 892
    let switched := covers ∧ received ≤ filed
    let late := covers ∧ received + 6 < filed
    let fromDone := done + 6 < filed
    let periods := (filed - received) / 6
    (fromDone ∧ ¬ late ↔ max (done + 7) received ≤ filed ∧ filed ≤ received + 6) ∧
    (late → fromDone ∧ switched) ∧
    (switched ∧ periods = 0 ↔ received ≤ filed ∧ filed < received + 6) ∧
    (¬ late ∧ periods > 0 ↔ filed = received + 6) ∧
    (periods < (filed - done) / 6 ↔
      received - done + ((filed - received) % 6) ≥ 6) := by
  simp [ongoingGroup,band]
  omega


--@ 12069 12070 12071 | 当五期主动运行从首次状态报告时就已实施，只随半年状态报告交监测报告，恰在哪些案件会漏报，且每完整半年漏几次 | 首份按通常六个月时点准时同交，固定五期持续，未从前期延续主动运行。k为首份以后经过的整月数，整月周年同日。urgent为处置迫切危险或重大迁移。只数最低频率，不含延迟启动及其他书面频率
theorem monitorGaps (k : Nat) (urgent : Bool) :
    let ordinary := 1 + k / 6
    let monitoring := if urgent then 1 + k else 1 + k / 6
    (ongoingGroup 891 ∧ ongoingGroup 892 ∧ ordinary < monitoring ↔
      urgent = true ∧ 0 < k) ∧
    (urgent = true → monitoring - ordinary = 5 * (k / 6) + k % 6) ∧
    (urgent = false → monitoring = ordinary) := by
  cases urgent <;> simp [ongoingGroup,band] <;> omega


/- Archived numeric rows, read as predicates on already determined legal
   inputs. These examples concern the meaning of a reporting rule and
   the possible effect of indexing a different table or column. -/
def airSignificantEight (ppm : Nat) : Prop := 50 ≤ ppm
def airEpisodeEight (ppm duration : Nat) : Prop := 40 ≤ ppm ∧ 12 ≤ duration

--@ 12498 12500 | 同以一氧化碳八小时平均ppm读表，8.01表1的重大危害参照线和8.03(2)(c)紧急阶段指标不能互代。用前者直接代替后者的浓度与气象双条件会双向误判 | 固定单站、无其他污染物触发。duration是部门依据气象作出的超标持续判断小时数，不是八小时平均的统计时长。只比较8.03(1)(d)所列条件，不以表值代替实际宣告或健康建议
theorem referenceOrEpisode (ppm duration : Nat) :
    let reference := airSignificantEight ppm
    let episode := airEpisodeEight ppm duration
    (episode ∧ ¬ reference ↔ 40 ≤ ppm ∧ ppm ≤ 49 ∧ 12 ≤ duration) ∧
    (reference ∧ ¬ episode ↔ 50 ≤ ppm ∧ duration ≤ 11) ∧
    ((reference ∧ 12 ≤ duration) → episode) := by
  unfold airSignificantEight airEpisodeEight
  omega

--@ 12498 12500 | 同一组观测中每小时值均低于一小时表值，两个四小时块也可均低于四小时表值，但八小时已达表1。两段可实现的差集及与紧急阶段指标关系 | 两个相邻四小时块，块内一小时CO平均ppm恒定。等时算术平均，考察本八小时内的整点窗口，四小时滑窗是两值凸组合。表1达到指达到或超过该行数字。不据此裁断实际宣告
theorem averagingWindows (a b duration : Nat) :
    let short := 125 ≤ a ∨ 125 ≤ b ∨ 75 ≤ a ∨ 75 ≤ b
    let long := airSignificantEight ((a+b)/2)
    (long ∧ ¬ short ↔ a + b ≥ 100 ∧ a ≤ 74 ∧ b ≤ 74) ∧
    (long → (airEpisodeEight ((a+b)/2) duration ↔ 12 ≤ duration)) ∧
    (¬ short ∧ long → a ≥ 26 ∧ b ≥ 26) := by
  unfold airSignificantEight airEpisodeEight
  omega

def reportLevel (base maximum : Nat) := max (max 100 base) (5 * maximum)
def notifyFile (unlimited known : Prop) (base maximum expected : Nat) :=
  unlimited ∧ known ∧ reportLevel base maximum < expected

--@ 12766 12767 | 314 CMR 3.17附录B中1V与3V均列名。将1V误套3V的一般通知线只在原申请最高值尚未吸收特殊线时多报，恰达通知线不属超过 | 3.19(20)(g)1制造业持证人。1V丙烯醛、3V苯，固定原申请已报告及两反事实记录中的浓度数值相同，单位微克每升。known为知悉或有理由相信所列活动和排放事实，unlimited为许可未设该物限值。不涉及工艺或其他义务
theorem pollutantIdentity (known unlimited : Prop) (maximum expected : Nat) :
    let oneV := notifyFile unlimited known 200 maximum expected
    let threeV := notifyFile unlimited known 100 maximum expected
    (threeV ∧ ¬ oneV ↔ known ∧ unlimited ∧ 100 < expected ∧
      5 * maximum < expected ∧ expected ≤ 200) ∧
    (oneV → threeV) ∧
    (reportLevel 100 maximum = reportLevel 200 maximum ↔ 40 ≤ maximum) ∧
    (threeV ∧ ¬ oneV → maximum ≤ 39) := by
  unfold notifyFile reportLevel
  grind

--@ 12766 12767 | 许可未限制的已列1V排放与另一原申请未报物质的新用途，构成不同的即时通知分支。忽略后一项会在哪些事实漏掉通知 | 固定适格商业持证人已知悉，1V已在申请中列明，单位微克每升。第二物为另一有毒污染物，use涵盖已开始或预期作为中间或最终产品或副产品使用或制造。只检明文报告触发，不判是否许可排放
theorem secondPollutant (use notReported : Prop) (maximum expected : Nat) :
    let discharge := notifyFile True True 200 maximum expected
    let full := discharge ∨ (use ∧ notReported)
    (full ∧ ¬ discharge ↔
      use ∧ notReported ∧ (expected ≤ 200 ∨ expected ≤ 5 * maximum)) ∧
    (full ∧ expected = 200 ↔ expected = 200 ∧ use ∧ notReported) := by
  unfold notifyFile reportLevel
  grind

--@ 12773 12772 | 314 CMR 4.06表30第177物理页的锌行按总浓度取值。4.05(5)(g)要求适用的数字与叙述条件从严。误用溶解量何时改变这一项结论，何时被独立叙述条件吸收 | 固定仅审适用表30的地表水单项，无场地专门替代标准。总量与溶解量均为整数微克每升且定义域已核。味嗅及美观不良分别按各自适用标准认定，不推全水质合规或联邦效力
theorem totalZinc (total dissolved : Nat) (tasteOdor aesthetic : Prop)
    (part : dissolved ≤ total) :
    let numeric := total ≤ 5000
    let literal := numeric ∧ ¬ tasteOdor ∧ ¬ aesthetic
    let component := dissolved ≤ 5000 ∧ ¬ tasteOdor ∧ ¬ aesthetic
    (component ∧ ¬ literal ↔
      dissolved ≤ 5000 ∧ total ≥ 5001 ∧ ¬ tasteOdor ∧ ¬ aesthetic) ∧
    (literal → component) ∧
    (numeric ∧ ¬ literal ↔ total ≤ 5000 ∧ (tasteOdor ∨ aesthetic)) ∧
    ((component ↔ literal) ↔
      total ≤ 5000 ∨ 5000 < dissolved ∨ tasteOdor ∨ aesthetic) := by
  grind


/-
A project occupies one fixed position in the ordered observations. The
remaining labelled positions are put last for counting only. Nothing in
this model constrains the choice of a subset except the common cap.
-/
def extendsVector (room total : Nat) (seen : List Bool) : Prop :=
  ∃ hidden : List Bool, seen.length + hidden.length = total ∧
    (seen ++ hidden).count true ≤ room

--@ 11900 | 任意已观察项目都有固定位置。保留每项是否获普通支持，完整延拓存在当且仅当观察数量未越界且已见支持数不超过年度剩余额 | 固定一个市镇、一年和互异的私人申请。room为已扣合法历史的普通余量。无跨市镇或额外约束，无书面例外，未观察项目允许全部不支持。按观察位置排在前列的顺序写向量
theorem vectorProjection (room total : Nat) (seen : List Bool) :
    extendsVector room total seen ↔
    seen.length ≤ total ∧ seen.count true ≤ room := by
  constructor
  · rintro ⟨rest,h,k⟩
    rw [List.count_append] at k
    omega
  · rintro ⟨bounded,fits⟩
    refine ⟨List.replicate (total - seen.length) false, ?_, ?_⟩
    · rw [List.length_replicate]
      omega
    · simp [List.count_replicate,fits]

--@ 11900 | 对任意项目结果向量，当前选择无法延拓而删去任意非空一组观察后都可延拓，当且仅当向量比剩余额多一项并且每一项都是支持 | 延续vectorProjection范围。删去的是观察位置，未删除申请本身。重新允许未观察决定任取。不假定各项目支持概率独立，不推定最终许可
theorem minimalVector (room total : Nat) (seen : List Bool)
    (subset : seen.length ≤ total) :
    (¬ extendsVector room total seen ∧
      ∀ shorter : List Bool, shorter.Sublist seen → shorter.length < seen.length →
        extendsVector room total shorter) ↔
    seen.length = room + 1 ∧ ∀ decision, decision ∈ seen → true = decision := by
  simp only [vectorProjection]
  constructor
  · rintro ⟨bad,all⟩
    have many : room < seen.count true := by omega
    have size : seen.count true ≤ seen.length := List.count_le_length
    have unanimous (d : Bool) (hd : d ∈ seen) : true = d := by
      cases d with
      | true => rfl
      | false =>
        have len := List.length_erase_of_mem hd
        have h := (all (seen.erase false) List.erase_sublist (by omega)).2
        rw [List.count_erase_of_ne (by decide : true ≠ false)] at h
        omega
    have same := List.count_eq_length.mpr unanimous
    have len := List.length_dropLast (xs := seen)
    have fit := (all seen.dropLast (List.dropLast_sublist seen) (by omega)).2
    have short : seen.dropLast.count true = seen.dropLast.length := by
      apply List.count_eq_length.mpr
      intro d hd
      exact unanimous d ((List.dropLast_sublist seen).subset hd)
    exact ⟨by omega,unanimous⟩
  · rintro ⟨size,all⟩
    have same := List.count_eq_length.mpr all
    refine ⟨by omega,?_⟩
    intro v _ shorter
    have count : v.count true ≤ v.length := List.count_le_length
    omega


/-
Title 5 refers to a chapter-level citation in a different regulation.
The counterfactual checker that accepts an empty lookup models missing
information. It does not establish that a particular fill is lawful.
-/
def materialFlag (media debris managed : Prop) :=
  band 1 9999 6 ∧ (media ∨ debris) ∧ managed

--@ 11068 11857 11861 | 15.255(3)借40.0000全章合称定位40.0006。受规制的污染介质、污染杂物装入容器后，不因装箱而进入容器废物排除项。误按包装删去标记与只找同号页的遗漏分别发生在哪些记录 | 仅核指定填料的修复废物排除项。media、debris为40.0006所定义的污染介质、杂物，managed为依40.0030管理，排除另有散装废物等独立触发。packed仅描述放入容器。未断言存在通过洁净等其他审查的受污染填料
theorem crossChapterFill (media debris managed packed : Prop) :
    let flag := materialFlag media debris managed
    let packingRule := flag ∧ ¬ packed
    let emptyLookup := (0 = (6 : Nat)) ∧ (media ∨ debris) ∧ managed
    (flag ∧ ¬ packingRule ↔ managed ∧ packed ∧ (media ∨ debris)) ∧
    (packingRule ∧ ¬ emptyLookup ↔ managed ∧ ¬ packed ∧ (media ∨ debris)) ∧
    (flag ∧ ¬ emptyLookup ↔ managed ∧ (media ∨ debris)) := by
  simp [materialFlag,band]
  grind

--@ 11068 11857 11861 | 40.0000定义检索有误时，在两种独立拒因之一下，15.255的总审查仍可拒收而拒因集合改变。给定含有异类土层或独立洁净要求未达的案卷，两个检查器对整案均不放行 | 限构造于填土的系统，other为独立材料条件均已满足，layers为不同土类混合或分层，unchanged只指这三项构成的局部结论。仅给条件命题，不依据布尔赋值认定物理事实
theorem materialReasons (media debris managed packed layers other : Prop) :
    let flag := materialFlag media debris managed
    let named := ¬ flag ∧ ¬ layers ∧ other
    let narrowed := ¬ (flag ∧ ¬ packed) ∧ ¬ layers ∧ other
    let unchanged := (named ↔ narrowed)
    (unchanged ∧ flag ∧ packed ↔
      (media ∨ debris) ∧ managed ∧ packed ∧ (layers ∨ ¬ other)) ∧
    ((layers ∨ ¬ other) → ¬ named ∧ ¬ narrowed) := by
  simp [materialFlag,band]
  grind


/- An optional supplement and a required ranking document answer
   different questions. This tests the stated source of authority.
   Other powers of the Trust remain open. -/
def supplementalAuthority (department implementation : Prop) :=
  department ∧ implementation

--@ 12270 12271 12274 | 44.02允许环保部门发布辅助实施的补充程序。44.06(1)另要求部门书面分配普通评价指标的数值区间。遗漏补充程序不等于遗漏评分文件，清水信托自拟程序也不能仅凭基金管理身份援用44.02的部门授权 | 排除44.06(2)至(4)。固定审查年度和一个普通指标，无其他独立发布要求。issued为另发一份补充程序，若发布则核机关及实施用途。points含主管部门书面设定该指标分值范围。未判断其他可能授权
theorem supplementalOrRequired (issued department implementation points : Prop) :
    let authorized := supplementalAuthority department implementation
    let correct := (issued → authorized) ∧ points
    let compulsory := issued ∧ authorized ∧ points
    let interchangeable := (issued → implementation) ∧ points
    (correct ∧ ¬ compulsory ↔ ¬ issued ∧ points) ∧
    (interchangeable ∧ ¬ correct ↔ issued ∧ ¬ department ∧ implementation ∧ points) ∧
    (issued ∧ authorized ∧ ¬ correct ↔
      issued ∧ department ∧ implementation ∧ ¬ points) := by
  unfold supplementalAuthority
  grind

--@ 12270 12271 12280 | 地方政府只符合某份补充收费指南时，若把清水信托自拟文本误算成部门发布的实施指南，审批条件错判还须满足规划和收费收入条件且没有实际豁免。信托放贷的在先证书要求独立保留 | 固定补充文件用于实施44.00，未由另一路符合部门指南。department为环保部门发布，信托转发不改变来源。adequate含收费制度已采用且旨在取得足以支持含更换在内的维护运营的收入。waive只取部门对合格非点源项目实际行使裁量。certified表示已有部门向信托颁发的项目批准证，未推定必获贷款
theorem chargeAuthority (department planning adequate eligible waive certified : Prop) :
    let exemption := eligible ∧ waive
    let charges := (supplementalAuthority department True ∧ adequate) ∨ exemption
    let screen := planning ∧ charges
    let loose := planning ∧ (adequate ∨ exemption)
    (loose ∧ ¬ screen ↔
      planning ∧ adequate ∧ ¬ department ∧ (¬ eligible ∨ ¬ waive)) ∧
    (screen ∧ ¬ certified ↔ planning ∧ ¬ certified ∧
      ((department ∧ adequate) ∨ (eligible ∧ waive))) ∧
    (screen ∧ ¬ department ↔ planning ∧ ¬ department ∧ eligible ∧ waive) := by
  unfold supplementalAuthority
  grind


end MA.Programs72.Programs
#print axioms MA.Programs72.Programs.citationPaths
#print axioms MA.Programs72.Programs.appendixKey
#print axioms MA.Programs72.Programs.unresolvedLookup
#print axioms MA.Programs72.Programs.approvalMasksLookup
#print axioms MA.Programs72.Programs.monitorBasis
#print axioms MA.Programs72.Programs.woodCode
#print axioms MA.Programs72.Programs.listThroughRange
#print axioms MA.Programs72.Programs.ingredientRow
#print axioms MA.Programs72.Programs.equivalentFile
#print axioms MA.Programs72.Programs.independentFinding
#print axioms MA.Programs72.Programs.noInventedCertificate
#print axioms MA.Programs72.Programs.distinctFiles
#print axioms MA.Programs72.Programs.containerRule
#print axioms MA.Programs72.Programs.locationOmission
#print axioms MA.Programs72.Programs.offersCount
#print axioms MA.Programs72.Programs.mixedPermit
#print axioms MA.Programs72.Programs.destinationNotice
#print axioms MA.Programs72.Programs.documentaryGap
#print axioms MA.Programs72.Programs.signatureRoute
#print axioms MA.Programs72.Programs.supportTriples
#print axioms MA.Programs72.Programs.extentOfObservation
#print axioms MA.Programs72.Programs.letterCap
#print axioms MA.Programs72.Programs.pairedTowns
#print axioms MA.Programs72.Programs.supportReference
#print axioms MA.Programs72.Programs.dieselComparison
#print axioms MA.Programs72.Programs.stillRespond
#print axioms MA.Programs72.Programs.oralDeadlines
#print axioms MA.Programs72.Programs.abatementRoutes
#print axioms MA.Programs72.Programs.returnWindow
#print axioms MA.Programs72.Programs.professionalScope
#print axioms MA.Programs72.Programs.worksAndPermission
#print axioms MA.Programs72.Programs.wellOpinion
#print axioms MA.Programs72.Programs.capSensitivity
#print axioms MA.Programs72.Programs.capInvisible
#print axioms MA.Programs72.Programs.specialScreen
#print axioms MA.Programs72.Programs.grantsAndInformation
#print axioms MA.Programs72.Programs.agreementRange
#print axioms MA.Programs72.Programs.stricterLayer
#print axioms MA.Programs72.Programs.restorationUnits
#print axioms MA.Programs72.Programs.phaseThreeOmission
#print axioms MA.Programs72.Programs.pendingTier
#print axioms MA.Programs72.Programs.technicalNotProcedural
#print axioms MA.Programs72.Programs.earlyFieldwork
#print axioms MA.Programs72.Programs.downstreamReading
#print axioms MA.Programs72.Programs.implementationOpinion
#print axioms MA.Programs72.Programs.feeBeforeReceipt
#print axioms MA.Programs72.Programs.receiptClock
#print axioms MA.Programs72.Programs.monitorGaps
#print axioms MA.Programs72.Programs.referenceOrEpisode
#print axioms MA.Programs72.Programs.averagingWindows
#print axioms MA.Programs72.Programs.pollutantIdentity
#print axioms MA.Programs72.Programs.secondPollutant
#print axioms MA.Programs72.Programs.totalZinc
#print axioms MA.Programs72.Programs.vectorProjection
#print axioms MA.Programs72.Programs.minimalVector
#print axioms MA.Programs72.Programs.crossChapterFill
#print axioms MA.Programs72.Programs.materialReasons
#print axioms MA.Programs72.Programs.supplementalOrRequired
#print axioms MA.Programs72.Programs.chargeAuthority
