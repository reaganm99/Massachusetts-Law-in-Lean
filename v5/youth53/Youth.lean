import Std
namespace MA.Youth53.Youth
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section33B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section33C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section39M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section51H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section54B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section55A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section55B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section58B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section60A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section63A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section68A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section68B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section68C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section69A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section72A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section72B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section74
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section88
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter119/Section89
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter120/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter276/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter276B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter276B/Section3
-- https://www.mass.gov/regulations/109-CMR-400-classification-of-youth-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-500-involuntary-room-confinement-of-youth-detained-by-or-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-700-the-granting-of-passes-for-youth-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-800-the-granting-and-revocation-of-conditional-liberty-for-youth-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/109-CMR-900-discharge-of-juveniles-committed-to-the-department-of-youth-services
-- https://www.mass.gov/regulations/110-CMR-100-principles-and-responsibilities-of-the-department-of-social-services
-- https://www.mass.gov/regulations/110-CMR-1100-medical-authorizations
-- https://www.mass.gov/regulations/110-CMR-400-intake

/- The unit is a charge, evaluated at a procedural stage.
   An earlier allegation, proof of a distinct earlier act, and a final verdict
   are three different inputs. Dates are ordered event indices, not day counts. -/
def minor (misdemeanor : Bool) (maxMonths : Nat) : Bool :=
  misdemeanor && decide (maxMonths ≤ 6)
def priorProof (adjudicated pleaOrVerdictCWOF admittedFactsCWOF wallaceFinding : Bool) : Bool :=
  adjudicated || pleaOrVerdictCWOF || admittedFactsCWOF || wallaceFinding
def priorIncident (earlier current : Nat) (proved : Bool) : Bool :=
  decide (earlier < current) && proved
def delinquencyGate (age : Nat) (civil localLaw petty prior : Bool) : Bool :=
  decide (12 ≤ age ∧ age < 18) && !civil && !localLaw && (!petty || prior)
--@ 33180 | 普通州法轻罪法定最高刑恰六个月时，错写成少于六个月会把无合格前案的首次行为纳入 | 年满12未满18，不含民事、地方规则与特别管辖，罚金单处罚用零月
theorem sixMonthBoundary (age maximum : Nat) (ha : 12 ≤ age) (hb : age < 18) (prior : Bool) :
    (delinquencyGate age false false (decide (maximum < 6)) prior = true ∧
     delinquencyGate age false false (minor true maximum) prior = false) ↔
      maximum = 6 ∧ prior = false := by
  cases prior <;> simp [delinquencyGate, minor, ha, hb] <;> omega

--@ 33180 | 同一件初次事件的多项轻微轻罪不能仅按罪项序号把第二项视为再犯，即使证明本事件的另一行为也不形成先前事件 | 少年法院首次行为规则2和3(B)，普通州法、无其他前案，事件序号相同表示同一事件
theorem sameIncident (event : Nat) (proved : Bool) :
    delinquencyGate 15 false false true (priorIncident event event proved) = false := by
  simp [delinquencyGate, priorIncident]

--@ 33180 | 固定当前轻微轻罪和另一候选行为，先后关系与前行为获证明缺一不可；仅有先前可能理由不能替代证明 | 仅审首次排除，合格前行为已通过判决、认可的暂缓认定或专门听证认定，Wallace W.及Nick N.
theorem priorGate (e c : Nat) (p : Bool) :
    delinquencyGate 15 false false true (priorIncident e c p) = true ↔
      e < c ∧ p = true := by
  simp [delinquencyGate, priorIncident]

--@ 33180 33187 | 承认事实充分后法院实际作出不作有罪认定的延期处置，会在其他证明路径均无时改变首次判断 | Fayad F.解释，固定不同且较早的合格事件，55B的承认本身非已作延期处置
theorem admissionDifference (d p a w : Bool) :
    (priorProof d p a w = true ∧ priorProof d p false w = false) ↔
      a = true ∧ d = false ∧ p = false ∧ w = false := by
  simp [priorProof]
  grind

--@ 33180 | 较重罪名可先审，若最后只剩轻微轻罪，首次行为排除会在无合格前案时改变管辖结果 | Vince V.中无争议的首次行为且仅余较轻罪，非判定任一降格都应撤案
theorem verdictChange (prior : Bool) :
    (delinquencyGate 16 false false false prior = true ∧
     delinquencyGate 16 false false true prior = false) ↔ prior = false := by
  simp [delinquencyGate]

--@ 33180 | 相同年龄和两项罪名，只有较重行为在前且已获证明才开启后起轻微轻罪的首次门槛 | 规则3(B)(3)至(5)，无其他前案，四例按合格认定布尔值，非起诉有罪结论
theorem fourHistories :
    (([priorIncident 2 2 true, priorIncident 3 2 true,
       priorIncident 1 2 false, priorIncident 1 2 true]).map
       (delinquencyGate 15 false false true)) = [false,false,false,true] := by
  decide

def youthful (age : Nat) (statePrison previous serious firearm : Prop) : Prop :=
  14 ≤ age ∧ age < 18 ∧ statePrison ∧ (previous ∨ serious ∨ firearm)
def criminalMurder (age : Nat) (degreeOne degreeTwo : Prop) : Prop :=
  14 ≤ age ∧ age < 18 ∧ (degreeOne ∨ degreeTwo)
--@ 33180 33182 | 若仅把年龄和州监狱门槛加在既往收治一项上，会在严重伤害或列举武器项产生确切误报 | 仅52与54的共同要件，previous为既往交DYS，serious含法定伤害威胁，firearm限列举条款，未计最低收治期
theorem qualificationScope (a : Nat) (prison previous harm gun : Prop) :
    (((14 ≤ a ∧ a < 18 ∧ prison ∧ previous) ∨ harm ∨ gun) ∧
       ¬ youthful a prison previous harm gun) ↔
       (harm ∨ gun) ∧ (a < 14 ∨ 18 ≤ a ∨ ¬ prison) := by
  unfold youthful
  grind

--@ 33180 33182 33216 | 基础少年重罪门槛并未排除命案，加入第74条后，原已达门槛的案件被另行分流恰在控一级或二级谋杀 | 控罪时审查，年龄按行为时，其他合并罪及移送另判
theorem murderOverride (age : Nat) (prison previous harm gun one two : Prop)
    (h : youthful age prison previous harm gun) :
    (youthful age prison previous harm gun ∧ criminalMurder age one two) ↔ one ∨ two := by
  unfold youthful at h
  unfold youthful criminalMurder
  grind

def cureNeeded (police felony issued included : Prop) : Prop :=
  police ∧ felony ∧ issued ∧ ¬ included
--@ 33182 | 警方为重罪逮捕提交的申请其余有效，缺追踪号不阻却签发，检方后补义务取决于实际签发和遗漏 | 指定警方重罪申请，许可签发不等于必签发，排除其他缺陷
theorem trackingNumber (issued provided : Prop) :
    (¬ cureNeeded True True issued provided ∧ ¬ provided) ↔ ¬ issued ∧ ¬ provided := by
  unfold cureNeeded
  grind

def judicialDiversion (indicted listed carveout minimum noncontinuable : Prop) (years : Nat) : Prop :=
  ¬ indicted ∧ ¬ (listed ∧ ¬ carveout) ∧ years ≤ 5 ∧ ¬ minimum ∧ ¬ noncontinuable
def prosecutorRoute (probable : Prop) : Prop := probable
--@ 33183 | 已有签发可能理由时，第54A(g)排除法院途径的情形仍落在检察官独立许可内 | (a)(d)(g)仅看这两条权限，法院其他资格固定，例外仅针对列举罪，年数取整年刑罚，许可不等于应分流
theorem diversionRoutes (i l e m n : Prop) (y : Nat) :
    (prosecutorRoute True ∧ ¬ judicialDiversion i l e m n y) ↔
      i ∨ (l ∧ ¬ e) ∨ 5 < y ∨ m ∨ n := by
  unfold prosecutorRoute judicialDiversion
  grind

--@ 33183 | 在其他资格满足且属列举罪时，特定例外只能解除列表障碍，不能越过五年或最低监禁限制 | 第277章70C转引已经逐案判断，排除不得暂缓认定或存档的罪
theorem listOnly (minimum : Prop) (years : Nat) :
    (judicialDiversion False True True minimum False years ∧
     ¬ judicialDiversion False True False minimum False years) ↔ years ≤ 5 ∧ ¬ minimum := by
  unfold judicialDiversion
  grind

def schoolStay (before writtenObjection : Prop) : Prop := before ∧ ¬ writtenObjection
def educationProbation (before writtenObjection : Prop) : Prop := ¬ before ∧ ¬ writtenObjection
--@ 33184 | 教育分流在提审前默认暂停与提审后默认审前监督之间恰有一个默认分支，书面异议出现时两种默认均让位于法院裁量 | 限第272章列举罪，提审后已咨询辩方，不将异议作检方否决权
theorem educationDefault (before objected : Prop) :
    ((schoolStay before objected ∨ educationProbation before objected) ∧
     ¬ (schoolStay before objected ∧ educationProbation before objected)) ↔ ¬ objected := by
  unfold schoolStay educationProbation
  grind

def summonResident (localParent localGuardian residentKnown : Prop) : Prop :=
  ¬ localParent ∧ ¬ localGuardian ∧ residentKnown
--@ 33185 | 跳过本州监护人的传唤顺位，仅查父母会误选同住人 | 第55条适用于依54条到庭路径，父母和监护人限定已知在州内，分角色不重合
theorem guardianBeforeResident (p g r : Prop) :
    (¬ p ∧ r ∧ ¬ summonResident p g r) ↔ ¬ p ∧ g ∧ r := by
  unfold summonResident
  grind

def waiverReady (written counsel conference motionsDisposed complied : Prop) : Prop :=
  written ∧ counsel ∧ conference ∧ motionsDisposed ∧ complied
--@ 33186 | 仅凭书面放弃陪审和代理律师手续会漏掉会议及听证、审前证据动议处置与命令履行三项时序要求 | 已有律师并提交合规证明，书面同意法官审理，排除自行放弃律师的情形
theorem discoveryBeforeWaiver (conference disposed obeyed : Prop) :
    ¬ waiverReady True True conference disposed obeyed ↔
       ¬ conference ∨ ¬ disposed ∨ ¬ obeyed := by
  unfold waiverReady
  grind

def motionPossible (decided exceptional goodCause : Prop) (days : Nat) : Prop :=
  (decided ∧ exceptional) ∨ (¬ decided ∧ (days ≤ 21 ∨ goodCause))
--@ 33187 | 将21日或正当理由重提规则机械用于已决定的动议，会忽略法院为实质正义酌准的独立要求 | 已决定指放弃陪审决定登记前已提交且裁断，例外须实际行使裁量
theorem motionsAfterWaiver (decided exceptional goodCause : Prop) (day : Nat) :
    ((day ≤ 21 ∨ goodCause) ∧ ¬ motionPossible decided exceptional goodCause day) ↔
      decided ∧ ¬ exceptional ∧ (day ≤ 21 ∨ goodCause) := by
  unfold motionPossible
  grind

def adjournmentCap (objection : Prop) (days : Nat) : Prop := objection → days ≤ 15
--@ 33188 | 儿童均反对时，两次分别未越十五日界限仍可累计超过十五日 | 第52至84条范围内，仅单次时长测试，另行延期法源与迅速审判另查
theorem perAdjournment (x y : Nat) :
    (adjournmentCap True x ∧ adjournmentCap True y ∧ ¬ adjournmentCap True (x+y)) ↔
      x ≤ 15 ∧ y ≤ 15 ∧ 16 ≤ x+y := by
  simp [adjournmentCap]
  omega

def reportPackage (basic special performance probation ended conduct : Prop) : Prop :=
  basic ∧ (special → performance) ∧ (probation ∧ ended → conduct)
--@ 33189 | 已作基础调查却既无特教表现记录也无期末行为报告，遗漏义务的条件为在法定特教班或监督期已结束 | 普通少年案件，按应收材料和应另作报告分别看，并非要求同一日提交
theorem extraReports (special probation ended : Prop) :
    ¬ reportPackage True special False probation ended False ↔ special ∨ (probation ∧ ended) := by
  unfold reportPackage
  grind

def cwofProbation (proved child adult barred : Prop) : Prop :=
  proved ∧ child ∧ adult ∧ ¬ barred
--@ 33190 | 指控已达排除合理怀疑标准时，仅凭少年同意仍会因欠缺至少一位家长或监护人同意或列举除外罪漏检 | 仅§58首段暂不认定并附监督的裁量路径，其他限制独立
theorem noFindingGate (child adult barred : Prop) :
    (child ∧ ¬ cwofProbation True child adult barred) ↔ child ∧ (¬ adult ∨ barred) := by
  unfold cwofProbation
  grind

def beforeCustodyCap (indictment : Prop) (age : Nat) : Prop :=
  (indictment ∧ age < 21) ∨ (¬ indictment ∧ age < 20)
--@ 33212 33190 | 案件管辖可持续，普通路径与经大陪审团起诉路径授予新收治的年龄上限差集是20周岁 | §72及§58年长少年处分，仅比较新收治年龄，非推定必须收治或所有后续管辖随之结束
theorem ageOfCommitment (nowAge : Nat) :
    (beforeCustodyCap True nowAge ∧ ¬ beforeCustodyCap False nowAge) ↔ nowAge = 20 := by
  unfold beforeCustodyCap
  grind

def juvenileTreatment (apprehended b18 b19 : Nat) : Prop :=
  b18 < apprehended ∧ apprehended < b19
def transferHearing (apprehended b19 : Nat) : Prop := b19 < apprehended
--@ 33212 33213 | 年满十八后才被捕者，排除十九岁生日当天时，未满十八同等待遇与第72A独立听证两个路径恰好择一 | 犯罪在未满十八且属于少年范围，非命案，不处理故意延迟、既有传唤效力及生日当日
theorem delayedApprehension (a b18 b19 : Nat) (late : b18 < a) (offBirthday : a ≠ b19) :
    (juvenileTreatment a b18 b19 ∨ transferHearing a b19) ∧
    ¬ (juvenileTreatment a b18 b19 ∧ transferHearing a b19) := by
  unfold juvenileTreatment transferHearing
  omega

def youthUnit (convicted prison : Prop) (ageNow : Nat) : Prop := convicted ∧ prison ∧ ageNow < 18
--@ 33216 33214 | 以犯罪年龄同时决定命案分流及服刑隔离会在年满十八后误报少年分区要求 | 行为时14至17整岁、一级或二级谋杀定罪并判州监狱，只判本款年龄，不裁定其他分离要求或假释
theorem ageAtHousing (thenAge nowAge : Nat) (h : criminalMurder thenAge True False) :
    (youthUnit True True thenAge ∧ ¬ youthUnit True True nowAge) ↔ 18 ≤ nowAge := by
  unfold criminalMurder at h
  unfold youthUnit
  grind

def section58Return (murder lesser properJoin : Prop) : Prop :=
  ¬ murder ∧ (lesser ∨ properJoin)
--@ 33216 33214 33190 | 原命案控罪分流不锁死最终量处，未判谋杀而判合适合并罪时，若只检查较轻包含罪将漏掉第58条回转 | §72B末句在高等法院作处分，非移回少年法院，不推定可适用所有第58条选项
theorem fallbackDisposition (m l j : Prop) :
    (section58Return m l j ∧ ¬ (¬ m ∧ l)) ↔ ¬ m ∧ ¬ l ∧ j := by
  unfold section58Return
  grind

def evidenceUseBar (same subsequentDelinquencyOrCrime : Prop) : Prop :=
  ¬ (same ∧ subsequentDelinquencyOrCrime)
def motorException (license cancellation tort adultAdmissible : Prop) : Prop :=
  (license ∨ cancellation ∨ tort) ∧ adultAdmissible
--@ 33192 33194 | 在普通规则会排除的不利使用场景，机动车裁判的特别例外还须满足成人证据标准并属于三类指定程序之一 | 仅58B裁判和处置，限驾照撤复、指定保险取消及该儿童过失驾驶侵权，不把其他卷宗一并开放
theorem evidenceCarveout (license cancellation tort adult : Prop) :
    (evidenceUseBar True False ∧ motorException license cancellation tort adult) ↔
      adult ∧ (license ∨ cancellation ∨ tort) := by
  unfold evidenceUseBar motorException
  grind

def publishName (age priorOccasions : Nat) (statePrison : Prop) : Prop :=
  14 ≤ age ∧ age < 18 ∧ 2 ≤ priorOccasions ∧ statePrison
def withhold (indictment consent : Prop) : Prop := ¬ indictment ∧ ¬ consent
def excludePublic (indictment : Prop) : Prop := ¬ indictment
--@ 33195 33201 | 公开姓名、开放整卷和公众旁听是三种不同结果，普通少年案中可同时须公开姓名、保留卷宗与排除一般公众 | 固定无司法同意的普通少年案，既往次数按不同场合的合格裁判，现控亦须为成人可判州监狱罪，非有直接利益者
theorem nameOnly (age n : Nat) (prison : Prop) :
    (publishName age n prison ∧ withhold False False ∧ excludePublic False) ↔
      14 ≤ age ∧ age ≤ 17 ∧ n ≥ 2 ∧ prison := by
  unfold publishName withhold excludePublic
  grind

--@ 33195 33201 | 十五岁普通案件既有同一次裁判中的两项罪，计作两次会误公开姓名 | 假设只有一次合格场合、无其他法源及法院许可，旁听和卷宗另计
theorem countsNotOccasions :
    publishName 15 2 True ∧ ¬ publishName 15 1 True ∧ withhold False False ∧ excludePublic False := by
  simp [publishName, withhold, excludePublic]

def juryDefault (trial waived : Prop) : Prop := trial ∧ ¬ waived
def notCriminalProceeding (ordinary : Prop) : Prop := ordinary
--@ 33181 33186 | 普通少年案即使已书面表示放弃陪审并获律师协助，仍不能仅凭非刑事定性取消陪审，未完成必要程序的缺口为下列三种障碍之并集 | 限正式审判及普通§53范围，其他放弃条件齐备，conference含庭前会议及其结果听审，disposal含全部庭前披露申请
theorem proceduralClassification (trial conference disposal complied : Prop) :
    (notCriminalProceeding True ∧
     juryDefault trial (waiverReady True True conference disposal complied)) ↔
      trial ∧ (¬ conference ∨ ¬ disposal ∨ ¬ complied) := by
  unfold juryDefault notCriminalProceeding waiverReady
  grind

def probationCustody (assigned beforeFinal : Prop) : Prop := assigned ∧ beforeFinal
def endReport (assigned ended : Prop) : Prop := assigned ∧ ended
--@ 33193 33189 | 监督结束应报行为而第59条结案前无令状带回权不再满足的组合恰为已指定、监督已结束且已终局 | 区分最终处分前权力与期末报告，未判断其他拘捕依据或到场后裁量
theorem finalReport (a f e : Prop) :
    (endReport a e ∧ ¬ probationCustody a f) ↔ a ∧ e ∧ ¬ f := by
  unfold probationCustody endReport
  grind

def reportOmitted (placed ended filed : Prop) : Prop := placed ∧ ended ∧ ¬ filed
--@ 33189 33200 | 将专员选择性监督误当指定官员监督期末报告的前置条件会漏掉未被专员查问的应报未报案件 | 第64条仅确定专员可以监督与查问，第57条指定官员义务不依赖其行使选择权
theorem supervisionIsOptional (p e f inquiry : Prop) :
    (reportOmitted p e f ∧ ¬ (inquiry ∧ reportOmitted p e f)) ↔ p ∧ e ∧ ¬ f ∧ ¬ inquiry := by
  unfold reportOmitted
  grind

def paymentToOfficer (civilLiability onProbation ordered immediate : Prop) : Prop :=
  civilLiability ∧ onProbation ∧ ordered ∧ ¬ immediate
--@ 33197 33192 | 机动车案中的赔偿仍依第62条，不能把交通罚款一概送交监督官，给出实际应转交赔偿的范围 | 仅第58B案中作为监督条件的赔偿，法院认定构成民事责任且已命赔偿，即付与非即付分开
theorem restitutionRouting (liable probation ordered immediate : Prop) :
    (ordered ∧ ¬ paymentToOfficer liable probation ordered immediate) ↔
      ordered ∧ (¬ liable ∨ ¬ probation ∨ immediate) := by
  unfold paymentToOfficer
  grind

def harborDefense (goodFaithRisk intent actualAbuse : Prop) : Prop :=
  goodFaithRisk ∧ ¬ intent ∧ ¬ actualAbuse
def residual63A (age : Nat) (assist harbor defense : Prop) : Prop :=
  19 ≤ age ∧ (assist ∨ (harbor ∧ ¬ defense))
--@ 33199 | 对窝藏分支的善意保护抗辩若误扩到协助违反少年法院命令，会在同时满足协助分支时漏检 | 成年人年满19，未成年人及明知故意、逃离指定监护等逐项预判，抗辩要求合理善意的特定风险且无加害意图或实际加害
theorem clauseSpecificDefense (age : Nat) (assist harbor risk intent abuse : Prop) :
    (residual63A age assist harbor (harborDefense risk intent abuse) ∧
     ¬ (19 ≤ age ∧ (assist ∨ harbor) ∧ ¬ harborDefense risk intent abuse)) ↔
      19 ≤ age ∧ assist ∧ risk ∧ ¬ intent ∧ ¬ abuse := by
  unfold residual63A harborDefense
  grind

def pretrialBond (before consent : Prop) : Prop := before ∧ consent
def probation87 (before guiltyPlea consent found : Prop) : Prop :=
  (before ∧ ¬ guiltyPlea ∧ consent) ∨ found
--@ 33198 33199 45028 | 两条文的审前具结及普通审前监督均需同意，若无同意时仍通过监督阶段门槛，必是有罪认定后的分支 | 第63或63A成年被告的两项裁量，监督按276章87，已排除特别限制，found为有罪认定或裁决，不以具结代替监督
theorem pretrialConsent (before guiltyPlea consent found : Prop) :
    (probation87 before guiltyPlea consent found ∧ ¬ pretrialBond True consent) ↔
      found ∧ ¬ consent := by
  unfold probation87 pretrialBond
  grind

def ordinaryArrestException (age : Nat) (request inWarrant : Prop) : Prop :=
  14 ≤ age ∧ age < 18 ∧ request ∧ inWarrant
--@ 33203 | 接受书面到庭承诺后，若把逮捕员书面请求与令状内指示之间的连接词改成任选其一，额外覆盖恰为仅具一种的14至17岁情形 | 第67(b)依文本并列条件作敏感性分析，固定法院不开庭，未判定无令状羁押合法性或其他独立依据
theorem warrantReading (age : Nat) (r w : Prop) :
    ((14 ≤ age ∧ age < 18 ∧ (r ∨ w)) ∧ ¬ ordinaryArrestException age r w) ↔
      14 ≤ age ∧ age ≤ 17 ∧ ((r ∧ ¬ w) ∨ (w ∧ ¬ r)) := by
  unfold ordinaryArrestException
  grind

def lockupScreen (exception approval separate : Prop) : Prop :=
  exception ∧ approval ∧ separate
--@ 33202 33203 | 即使已满足警察拘留的一项列明例外，警署或镇拘留设施仍须书面批准且有独立地点 | 第66条及第67(c)的14至17岁警署场所筛查，排除120章12另案，不扩至监狱或矫正所
theorem separatePlace (age : Nat) (a s : Prop) (lo : 14 ≤ age) (hi : age < 18) :
    ¬ lockupScreen (ordinaryArrestException age True True) a s ↔ ¬ a ∨ ¬ s := by
  unfold lockupScreen ordinaryArrestException
  grind

def noticeLate (declined : Prop) (business : Nat) : Prop := declined ∧ 2 < business
def mayRecommend (eligible already missed violent : Prop) : Prop :=
  eligible ∧ (already ∨ missed ∨ violent)
--@ 33204 33182 | 在指控可依第54条起诉的非逃犯分支，三种追加情形任选其一即可进入建议路径，部门未采纳并超过两营业日未告知另触发迟延 | 已满14的在押待审者、不能交保且已交青年服务部，固定法院已书面建议并说明理由，建议不拘束
theorem recommendationNotice (existing missed violent declined : Prop) (d : Nat) :
    (mayRecommend True existing missed violent ∧ noticeLate declined d) ↔
      (existing ∨ missed ∨ violent) ∧ declined ∧ 3 ≤ d := by
  unfold mayRecommend noticeLate
  grind

def sheriffPath (age : Nat) (first second superior noBail : Prop) : Prop :=
  criminalMurder age first second ∧ superior ∧ noBail
--@ 33204 33216 | 十四至十七岁被控命案即使排除少年法院管辖，也须高等法院在指定阶段留置且不能交保才触发交郡治安官 | 固定行为年龄和控罪，第68条末段，交郡治安官不自行授权与成年人混押
theorem murderSafekeeping (age : Nat) (f s court unable : Prop) (h : criminalMurder age f s) :
    ¬ sheriffPath age f s court unable ↔ ¬ court ∨ ¬ unable := by
  unfold sheriffPath
  grind

def diagnosticPlacement (defaultBail : Prop) (days : Nat) : Prop :=
  defaultBail ∧ days ≤ 30
def diagnosticReport (completed : Prop) : Prop := completed
--@ 33205 33207 | 第68A诊断已完成仍有报告建议义务，即使欠保收治路径因未欠保或超过30日不可用 | 固定已获同意且转介青年服务部，报告按完成触发，第68C诊断服务义务与可设办公室区分，不论其他羁押权
theorem diagnosticScope (b : Prop) (days : Nat) :
    (diagnosticReport True ∧ ¬ diagnosticPlacement b days) ↔ ¬ b ∨ 31 ≤ days := by
  unfold diagnosticReport diagnosticPlacement
  grind

def detentionHome (separate exclusiveUse : Prop) : Prop := separate ∧ exclusiveUse
--@ 33206 33203 | 有批准和内部隔离的警署分区满足所选留置门槛，但若欠缺与警署完全分离或专用性，即不符合第68B的设施规定 | 仅比两套设施标准，不推第67条留置本身合法或排除第68B替代安置
theorem distinctFacilities (approved segregated detached youthOnly : Prop) :
    (lockupScreen True approved segregated ∧ ¬ detentionHome detached youthOnly) ↔
      approved ∧ segregated ∧ (¬ detached ∨ ¬ youthOnly) := by
  unfold lockupScreen detentionHome
  grind

def schoolToCourt (requested pending supervised : Prop) : Prop := requested ∧ (pending ∨ supervised)
def schoolToDYS (committed possessed : Prop) : Prop := committed ∧ possessed
--@ 33208 33209 | 同一相关在校信息向法院报告和向青年服务部提供的两个触发不同，已交部门但无司法请求或无待审监督时仅第二项触发 | 固定学校有该项相关在校出勤信息，仅按本州两条看对象门槛，保留联邦学生记录和隐私约束
theorem schoolRecipients (r p s c : Prop) :
    (schoolToDYS c True ∧ ¬ schoolToCourt r p s) ↔ c ∧ (¬ r ∨ (¬ p ∧ ¬ s)) := by
  unfold schoolToCourt schoolToDYS
  grind

def additionalSummons (age : Nat) (pending appropriate : Prop) : Prop :=
  age < 18 ∧ pending ∧ appropriate
def capias (issued failed : Prop) : Prop := issued ∧ failed
--@ 33185 33210 33211 | 初始传唤顺位与案件中追加传唤分开，具备追加传唤资格而尚不能据此强制到场的完整条件 | 第70条仍待决且对象为父母监护或同住人，依55送达，71需已有效传唤且未到，法院有裁量
theorem attendanceSteps (age : Nat) (p eligible served failed : Prop) :
    (additionalSummons age p eligible ∧ ¬ capias served failed) ↔
       age < 18 ∧ p ∧ eligible ∧ (¬ served ∨ ¬ failed) := by
  unfold additionalSummons capias
  grind

def harmlessForm (variance authorityOnFace : Prop) : Prop := variance ∧ authorityOnFace
def qualifiedOfficer (civil criminal inCounty : Prop) : Prop := inCounty ∧ (civil ∨ criminal)
--@ 33220 | 文书偏离样式仍可不具实质影响时，执行者资格仍独立要求案件所在郡及民事或刑事送达资质 | 第58条合法收治令，文面明显属本章权限，未据83条残余转引恢复废止条款
theorem executionSeparate (authority civil criminal county : Prop) :
    (harmlessForm True authority ∧ ¬ qualifiedOfficer civil criminal county) ↔
      authority ∧ (¬ county ∨ (¬ civil ∧ ¬ criminal)) := by
  unfold harmlessForm qualifiedOfficer
  grind

def jointAnimal (employees : Nat) (joint agree : Prop) : Prop :=
  2 ≤ employees ∧ joint ∧ agree
--@ 33221 | 符合人员且共同知悉时，缺协商同意或不足两人均不能按多人推举一人报告路径办理 | 第85(c)部门雇员非仅承包商，(a)职务内合理怀疑已成立，不从许可推导法定个人强制报告
theorem jointReport (n : Nat) (a : Prop) :
    ¬ jointAnimal n True a ↔ n < 2 ∨ ¬ a := by
  unfold jointAnimal
  grind

def restraintGround (escape unavoidable threat orderNecessary : Prop) : Prop :=
  (escape ∧ unavoidable) ∨ threat ∨ orderNecessary
def courtroomException (individualOrder specificFacts coveredGround : Prop) : Prop :=
  individualOrder ∧ specificFacts ∧ coveredGround
--@ 33222 | 单有逃跑风险仍须即时可信且不能以其他办法制止，不能把后项额外加在安全威胁和维持秩序分支 | 仅指定少年法庭出庭约束，固定法官个案命令和在案具体认定，风险已含必要性，未含一般押解
theorem restraintScope (e u t o : Prop) :
    (courtroomException True True (restraintGround e u t o) ∧ ¬ ((e ∨ t ∨ o) ∧ u)) ↔
      ¬ u ∧ (t ∨ o) := by
  unfold courtroomException restraintGround
  grind

--@ 33222 | 无替代的即时逃跑风险也不能用类别政策替代个案命令与在案具体认定 | 分别检验命令和事实，允许听取保安意见并不赋予法院人员最终决定权
theorem individualizedOrder (individual findings : Prop) :
    ¬ courtroomException individual findings (restraintGround True True False False) ↔
      ¬ individual ∨ ¬ findings := by
  unfold courtroomException restraintGround
  grind

def restraintAge (a : Nat) : Prop := a < 21
def statisticalAge (a : Nat) (retained : Prop) : Prop := a < 18 ∨ (a < 22 ∧ retained)
--@ 33212 33222 33225 | 仍受少年法院管辖的年长少年被告，统计定义覆盖而法庭约束专门年龄定义不覆盖的恰为21周岁 | 第72(b)管辖依法持续，限youthful offender程序而无并行的其他资格，排除命案，不推断允许上铐
theorem localDefinitions (a : Nat) (retained : Prop) :
    (statisticalAge a retained ∧ ¬ restraintAge a) ↔ a = 21 ∧ retained := by
  unfold statisticalAge restraintAge
  grind

def securedBar (status compact uncharged protective : Prop) : Prop :=
  (status ∧ ¬ compact) ∨ uncharged ∨ protective
def adultContactBar (bar delinquent : Prop) : Prop := bar ∨ delinquent
--@ 33223 | 跨州协定例外仅修饰身份违法项，将其套在三个分支整体上会误放未被指控或受保护的少年 | 第87(a)青年服务部及矫正部所列安全设施，独立审查其他事由
theorem compactScope (status compact none protection : Prop) :
    (securedBar status compact none protection ∧ ¬ ((status ∨ none ∨ protection) ∧ ¬ compact)) ↔
      compact ∧ (none ∨ protection) := by
  unfold securedBar
  grind

--@ 33223 | 没有第87(a)所列禁止事由的案件仍可能受第87(b)成人接触禁令保护 | 限所列部门与机构接触成年在押者，delinquent含已指称或已认定
theorem broaderSeparation (s c n p d : Prop) :
    (adultContactBar (securedBar s c n p) d ∧ ¬ securedBar s c n p) ↔
      d ∧ (¬ s ∨ c) ∧ ¬ n ∧ ¬ p := by
  unfold securedBar adultContactBar
  grind

def restorative (voluntary prosecution victim sexual family serious : Prop) : Prop :=
  voluntary ∧ prosecution ∧ victim ∧ ¬ (sexual ∨ family ∨ serious)
--@ 33224 45067 45068 | 已有被害人及检方同意且自愿时，裁判前恢复性司法仍因三类排除之一不合资格 | 第88条依276B章办理，性犯罪及家庭关系按确切转引，严重伤害含死亡，排除另行警务项目
theorem restorationLimits (sex family harm : Prop) :
    ¬ restorative True True True sex family harm ↔ sex ∨ family ∨ harm := by
  unfold restorative
  grind

--@ 33224 45067 45068 33183 | 第54A检察官分流权限不能代替第276B共同同意要求 | 普通可用两途径且无276B第3条除外罪的少年，已有可能理由且自愿，非判定检察官可单方决定恢复性项目
theorem diversionNotRestoration (prosecution victim : Prop) :
    (prosecutorRoute True ∧ ¬ restorative True prosecution victim False False False) ↔
      ¬ prosecution ∨ ¬ victim := by
  unfold prosecutorRoute restorative
  grind

/- Family and agency rules. Separate a presumption, a permission, a bar
   and the distinct duty to take procedural steps. -/
def agencyPresumption (age : Nat) (agency court : Prop) : Prop :=
  agency ∧ ¬ court ∧ 12 ≤ age
def courtTestimony (competent willing consulted : Prop) : Prop :=
  competent ∧ willing ∧ consulted
--@ 33122 33125 | 部门参加诉讼也不把法院听证变成部门程序，年满十二本身不能替代法院的能力、意愿和必要咨询判断 | 固定部门参与且儿童有律师，§1仅部门利益决定中的能力推定，§21A为法院证言许可路径
theorem separateVoices (age : Nat) (c w l : Prop) :
    (agencyPresumption age True False ∧ ¬ agencyPresumption age True True ∧ ¬ courtTestimony c w l) ↔
       12 ≤ age ∧ (¬ c ∨ ¬ w ∨ ¬ l) := by
  unfold agencyPresumption courtTestimony
  grind

def specialist (examinedNeed best primary : Prop) : Prop := examinedNeed ∧ best ∧ primary
--@ 33147 | 仅有检查认定的特殊需要尚不能满足机构或学校安置例外，须再有最佳利益判断和机构主要目的 | 固定在部门照护或监护中，§32首句，仅机构例外并保留理由入卷
theorem specialistPlacement (need best purpose : Prop) :
    (need ∧ ¬ specialist need best purpose) ↔ need ∧ (¬ best ∨ ¬ purpose) := by
  unfold specialist
  grind

def screeningRequired (screened evaluated : Prop) (elapsed : Nat) : Prop :=
  ¬ (screened ∧ evaluated ∧ elapsed ≤ 30)
--@ 33147 | 已有近期筛查评估可免入寄养时复做，已识别行为健康需要仍触发适当转介 | 入系统前最近30日内含边界，固定评估符合规定标准，转介单独判断
theorem referralDespiteRecency (days : Nat) (s e need : Prop) :
    (¬ screeningRequired s e days ∧ need) ↔ s ∧ e ∧ days ≤ 30 ∧ need := by
  unfold screeningRequired
  grind

def emergencyMove (urgent abuse neglect : Prop) : Prop := urgent ∧ (abuse ∨ neglect)
--@ 33147 | 把所有紧急情形都视为可无健康计划移出，会多出既非虐待也非忽视的紧急事件 | 寄养中有医疗需要且未制定个性化方案，仅审移出，无计划移出不等于新安置也获准
theorem planException (u a n : Prop) :
    (u ∧ ¬ emergencyMove u a n) ↔ u ∧ ¬ a ∧ ¬ n := by
  unfold emergencyMove
  grind

def placementFactors (physical mental moral : Prop) : Prop := physical ∧ mental ∧ moral
--@ 33148 33122 | 家庭安置即使均考虑了身心健康，仍未履行第33条列举维度的情形恰为遗漏道德健康相关因素 | 固定三类因素均与本案有关，§1长期福祉另有开放要素，不据此推导安置结论
theorem moreThanPhysical (p m o : Prop) :
    (p ∧ m ∧ ¬ placementFactors p m o) ↔ p ∧ m ∧ ¬ o := by
  unfold placementFactors
  grind

def positiveHistory (adjudicated admitted documented substantiated : Prop) : Prop :=
  adjudicated ∨ admitted ∨ documented ∨ substantiated
def assessmentTime (finding referral finish : Nat) : Prop := finding ≤ 5 ∧ finish ≤ referral + 10
--@ 33150 | 仅查询违法裁判记录会遗漏承认、记载报告或已查实报告中的非裁判情形 | 第33B家庭安置筛查仅限列举性违法或纵火，记录筛查不等于行为已获认定
theorem historyAlternatives (adj admission doc sub : Prop) :
    (positiveHistory adj admission doc sub ∧ ¬ adj) ↔ ¬ adj ∧ (admission ∨ doc ∨ sub) := by
  unfold positiveHistory
  grind

--@ 33150 | 当日立即转介时，检查和评估满足各自工作日期限仍可能晚于从安置日起直接算十日的错误期限 | 安置当天为零，已满足实际转介前提，单独迟延不推导损害赔偿
theorem staggeredReview (day finish : Nat) :
    (assessmentTime day day finish ∧ 10 < finish) ↔
      day ≤ 5 ∧ 11 ≤ finish ∧ finish ≤ 15 ∧ finish ≤ day+10 := by
  unfold assessmentTime
  omega

def oneCaregiver (d1 t1 d2 t2 : Prop) : Prop := (d1 ∧ t1) ∨ (d2 ∧ t2)
--@ 33151 | 两名在场员工中必须至少有同一人获指定且受训，将两种资格分开查会误放恰好两种交叉配置 | 仅合同群居照护项目，固定同一儿童与两名现场人员，指定含代表该儿童作决定权限
theorem sameCaregiver (d1 t1 d2 t2 : Prop) :
    (((d1 ∨ d2) ∧ (t1 ∨ t2)) ∧ ¬ oneCaregiver d1 t1 d2 t2) ↔
      (d1 ∧ ¬ t1 ∧ ¬ d2 ∧ t2) ∨ (¬ d1 ∧ t1 ∧ d2 ∧ ¬ t2) := by
  unfold oneCaregiver
  grind

def tortShield (prudent gross reckless intentHarm discriminatory : Prop) : Prop :=
  prudent ∧ ¬ (gross ∨ reckless ∨ intentHarm ∨ discriminatory)
--@ 33151 | 假设其余积极要件具备，忽略因法定歧视意图行为所致损害会在哪些情况下额外保留免责 | (b)仅授权受训员工允许参加适龄活动引起的指定侵权请求，排除条款均含损害因果，失去免责不等于成立侵权
theorem equalityCarveout (gross reckless intentional biased : Prop) :
    (tortShield True gross reckless intentional False ∧
      ¬ tortShield True gross reckless intentional biased) ↔
      ¬ gross ∧ ¬ reckless ∧ ¬ intentional ∧ biased := by
  unfold tortShield
  grind

def transport (patrol necessary suitable provided designated : Prop) : Prop :=
  ¬ patrol ∧ (necessary → suitable ∧ (provided ∨ designated))
--@ 33152 | 仅排除巡逻押送车不足，确需车辆时还须适当且由部门提供或指定 | 已涉程序且目的地为法院或机构，仅该条车辆测试，部门实际指定不要求所有权
theorem transportGate (patrol suitable supplied marked : Prop) :
    (¬ patrol ∧ ¬ transport patrol True suitable supplied marked) ↔
      ¬ patrol ∧ (¬ suitable ∨ (¬ supplied ∧ ¬ marked)) := by
  unfold transport
  grind

def orderAssent (suitable assent : Prop) : Prop := suitable ∧ assent
def priorVisit (custodian guardian : Prop) : Prop := custodian ∨ guardian
--@ 33153 | 一方因一级谋杀另一方被定罪时，孩子适龄且同意并不替代命令前带孩子探视所需的监护同意 | 仅末两句，孩子同意为法院下令的必要条件，未认定充分或应下令
theorem twoConsents (mature assent c g : Prop) :
    (orderAssent mature assent ∧ ¬ priorVisit c g) ↔ mature ∧ assent ∧ ¬ c ∧ ¬ g := by
  unfold orderAssent priorVisit
  grind

def needsPermit (incoming placement blood marriage : Prop) : Prop :=
  incoming ∧ placement ∧ ¬ (blood ∨ marriage)
def prePermit (written individual blanket : Prop) : Prop := written ∧ (individual ∨ blanket)
--@ 33154 | 为非血亲非姻亲跨境安置，仅有书面申请仍缺所需担保的准确条件 | 限§36家庭安置许可文字，担保须符合部门批准条件，亲属不免其他跨州协定或法院要求
theorem bondOptions (blood spouse written individual blanket : Prop) :
    (needsPermit True True blood spouse ∧ written ∧ ¬ prePermit written individual blanket) ↔
      ¬ blood ∧ ¬ spouse ∧ written ∧ ¬ individual ∧ ¬ blanket := by
  unfold needsPermit prePermit
  grind

def closedBy38 (dnr withdraw protectionCustody : Prop) : Prop :=
  ¬ ((dnr ∨ withdraw) ∧ protectionCustody)
--@ 33156 33157 | 第38A两类法庭申请均涉及裁判资料，但第38条不公开听证例外还要求保护令下的部门监护 | 仅第1至38A庭审，对例外不推定一定开放或许可公布姓名
theorem hearingScope (d w c : Prop) :
    ((d ∨ w) ∧ closedBy38 d w c) ↔ (d ∨ w) ∧ ¬ c := by
  unfold closedBy38
  grind

def completeOpinions (treating ethics second sameSpecialty affiliated : Prop) : Prop :=
  treating ∧ ethics ∧ second ∧ sameSpecialty ∧ ¬ affiliated
--@ 33157 | 即使主治医生、伦理委员会和第二医生书面文件俱全，第二意见仍须同专业认证且不隶属该院 | 仅(dnr或撤维生)裁判资料要求，未讨论临床决定、家长意见及诉讼监护人其余要求
theorem independentOpinion (same affiliated : Prop) :
    ¬ completeOpinions True True True same affiliated ↔ ¬ same ∨ affiliated := by
  unfold completeOpinions
  grind

def noCodePrerequisite (seek permission : Prop) : Prop := seek ∧ permission
--@ 5590 33157 | 即使父母已同意且所列书面材料齐备，若未请求并取得事前司法批准仍不满足部门的该项门槛 | 仅受部门监护或作为其被监护人的情形，11.12(2)一般职员禁令保留，不从批准推出职员个人可同意
theorem permissionSeparate (docs recommendation sought granted : Prop) :
    (completeOpinions docs True True True False ∧ recommendation ∧ ¬ noCodePrerequisite sought granted) ↔
      docs ∧ recommendation ∧ (¬ sought ∨ ¬ granted) := by
  unfold completeOpinions noCodePrerequisite
  grind

def newbornScope (ageDays : Nat) (parent voluntary hospital police staffedFire : Prop) : Prop :=
  ageDays ≤ 7 ∧ parent ∧ voluntary ∧ (hospital ∨ police ∨ staffedFire)
def surrenderShield (placement appropriatePerson : Prop) : Prop := placement ∧ appropriatePerson
def abandonmentAge (years : Nat) : Prop := years < 10
--@ 33158 33159 | 在第39条弃置年龄范围内，若将刑事交付保护的日龄上限误作不含七日，第七日交给适当人员者恰被漏掉 | 固定新生儿且父母自愿交付有人值守的消防站，仅交付本身不足，不能反推第八日起有罪
theorem seventhDay (d : Nat) (recipient : Prop) :
    (abandonmentAge 0 ∧ surrenderShield (newbornScope d True True False False True) recipient ∧
       ¬ (d < 7 ∧ recipient)) ↔ d = 7 ∧ recipient := by
  unfold surrenderShield newbornScope abandonmentAge
  grind

def designatedNotice (placed : Prop) : Prop := placed
def independentReport (mandated independent : Prop) : Prop := mandated ∧ independent
--@ 33159 33172 | 接收机构须即刻通知安置事实，虽无交付以外的独立虐待忽视怀疑而不触发第二条报告路径，精确区分两者 | 合格自愿交付，工作人员属强制报告人，其他第51A事由已排除，怀疑按法定标准认定，身份资料非交付条件
theorem noticeNotAbuse (placed independent : Prop) :
    (designatedNotice placed ∧ ¬ independentReport True independent) ↔ placed ∧ ¬ independent := by
  unfold designatedNotice independentReport
  grind

--@ 33159 33158 33172 | 父母将七日龄婴儿交指定医院的适当人员，独立受虐证据可触发报告而不改变交付本身的保护 | 只比较单一事实与额外独立根据，交付推定弃置仅为启动终止亲权申请，非自动终止
theorem independentGround (basis : Prop) :
    (surrenderShield (newbornScope 7 True True True False False) True ∧
     independentReport True basis) ↔ basis := by
  simp [surrenderShield, newbornScope, independentReport]

def maternalPath (motherSide adjudicated acknowledged : Prop) : Prop :=
  motherSide ∨ adjudicated ∨ acknowledged
def statutoryVisit (parentage writtenBest disqualifyingAdoption : Prop) : Prop :=
  parentage ∧ writtenBest ∧ ¬ disqualifyingAdoption
--@ 33161 | 非婚生且父母分居时，统一要求亲子裁判或确认会漏掉母系祖辈路径 | 固定未婚未成年人，限申请门槛，不推最终授予，非继亲收养另行排除
theorem maternalException (m a r : Prop) :
    (maternalPath m a r ∧ ¬ (a ∨ r)) ↔ m ∧ ¬ a ∧ ¬ r := by
  unfold maternalPath
  grind

--@ 33161 | 仅凭书面最佳利益判断，会在未满足显著伤害等宪法门槛时过宽 | 固定适格父母反对，Blixt要求的反驳推定与伤害证明合为已司法评估变量，非继亲收养仍排除，不能据此自动获准
theorem constitutionalNarrowing (best adopted harmThreshold : Prop) :
    (statutoryVisit True best adopted ∧ ¬ (statutoryVisit True best adopted ∧ harmThreshold)) ↔
      best ∧ ¬ adopted ∧ ¬ harmThreshold := by
  unfold statutoryVisit
  grind

def siChild (age : Nat) (married : Prop) : Prop := age < 21 ∧ ¬ married
def specialRequest (age : Nat) (married alleges : Prop) : Prop := siChild age married ∧ alleges
--@ 33170 | 若仅以未满18岁判断第39M申请资格，会遗漏18至20岁的未婚申请人 | 固定已主张返回原籍国不符最佳利益，仅申请资格，不判断联邦移民身份
theorem findingsAge (age : Nat) (m : Prop) :
    (specialRequest age m True ∧ ¬ age < 18) ↔ 18 ≤ age ∧ age ≤ 20 ∧ ¬ m := by
  unfold specialRequest siChild
  grind

def reunionElement (left right : Prop) : Prop := left ∨ right
--@ 33170 | 重聚不可行可涉及一方或双方，将其改为必须双方都不可行恰漏掉单方不可行情形 | 已核法定虐待忽视遗弃或类似情形与不可行的因果，父母之一可行时另有无须列名规则，不推全部认定有利
theorem oneParent (l r : Prop) :
    (reunionElement l r ∧ ¬ (l ∧ r)) ↔ (l ∧ ¬ r) ∨ (r ∧ ¬ l) := by
  unfold reunionElement
  grind

def judicialHospital (reported requested detrimental authorized transferred hearing : Prop) : Prop :=
  reported ∧ requested ∧ detrimental ∧ authorized ∧ ¬ transferred ∧ ¬ hearing
--@ 33174 33172 | 医院依法获授权暂留后，误到两个终止事件都发生才止会在仅已移交或仅已可听证时额外留置 | 第51C首句，已依51A报告、请求放行、法院认定不利并授权，不裁判其他留院权限
theorem custodyOrHearing (transfer hearing : Prop) :
    (¬ (transfer ∧ hearing) ∧ ¬ judicialHospital True True True True transfer hearing) ↔
      (transfer ∧ ¬ hearing) ∨ (hearing ∧ ¬ transfer) := by
  unfold judicialHospital
  grind

def standardTeam (workers prosecutors qualifiedOutside : Nat) : Prop :=
  1 ≤ workers ∧ prosecutors = 1 ∧ 1 ≤ qualifiedOutside
--@ 33175 33173 | 普通第51B(k)服务团队虽已有两部门代表，若无合格外部委员则即使总人数够三人也不合该人员条件 | 固定个案工作者、一位相应检方代表，第三人不得是任一办公室雇员且须具指定经验培训，排除人口贩运特别团队
theorem outsideMember (others qualified : Nat) :
    (3 ≤ 2+others ∧ ¬ standardTeam 1 1 qualified) ↔ 1 ≤ others ∧ qualified = 0 := by
  unfold standardTeam
  grind

def protectiveAlert (substantiated reasonable past future : Prop) : Prop :=
  substantiated ∧ reasonable ∧ (past ∨ future)
--@ 33179 | 只接纳已经运送的保护警报会漏掉有合理理由预计跨州或跨国转移的情形 | 部门收发有关已查实报告儿童的警报，第51H是权限，不能推导必须警报或其他披露许可
theorem prospectiveTransfer (s r p f : Prop) :
    (protectiveAlert s r p f ∧ ¬ p) ↔ s ∧ r ∧ ¬ p ∧ f := by
  unfold protectiveAlert
  grind

/- Temporary custody in a child-requiring-assistance (CRA) case.
   Compare the *scope* of the V(a) route with the situation described in
   110 CMR 4.63(1). The latter is NOT assumed to be an exhaustive denial.
   Assume a valid pending case, requisite procedural protections and evidence.
   The narrow comparison fixes the hearing type and a parent, not a guardian.
   A: repeated refusal of lawful and reasonable parental commands, with the
      §21 impact on care, established at the assumed evidentiary hearing.
   B: likely absence from a scheduled fact-finding hearing, judicially found.
   Home is the current placement. Welfare and best-interests findings coincide.
   Fix compliance with additional cross-referenced requirements if applicable.
   A=false excludes a parental allegation altogether, A=true requires both
   allegation and support. For B fix a clear yes/no assessment, excluding ties
   and uncertainty between “not likely to appear” and “likely not to appear”.
   The two screening bits do not encode exercise of discretion.
-/
def prerequisites (written contrary efforts urgent : Bool) : Bool :=
  written && contrary && (efforts || urgent)
def courtRoute (base a b : Bool) : Bool := base && (a || b)
def specificSituation (base a b : Bool) : Bool := base && a && b
def applicationFlags (written contrary efforts urgent a b : Bool) : Bool × Bool :=
  let ready := prerequisites written contrary efforts urgent
  (courtRoute ready a b, specificSituation ready a b)
--@ 33165 5717 | 固定父母命令和已排事实调查听证，若误把规章所述情形当法院权限充分必要条件，漏掉者恰为其余前提具备且两分支仅成立一项 | §39H按Standing Order 3-21 V(a)(c)读，已核相应证据和程序，紧急须使预防性服务不可行，比较可考虑的权限不预测裁判
theorem custodySymmetricDifference (written contrary effort urgent a b : Bool) :
    applicationFlags written contrary effort urgent a b = (true,false) ↔
      written = true ∧ contrary = true ∧ (effort = true ∨ urgent = true) ∧ a ≠ b := by
  unfold applicationFlags prerequisites courtRoute specificSituation
  simp
  grind

--@ 33165 5717 | 同域内规章所述重合情形不会独自覆盖法院门槛之外的案件 | 仅单向包含，不能以未被列出推出禁止，也不解释4.63为对法庭的排他限制
theorem noReverseLoss (written contrary effort urgent a b : Bool) :
    applicationFlags written contrary effort urgent a b ≠ (false,true) := by
  unfold applicationFlags prerequisites courtRoute specificSituation
  simp
  grind

--@ 33165 5717 33162 | 固定已书面认定在家不利且已作合理努力，普通申请的四组事实分别给出两项筛查结果 | 第一位法院V(a)门槛，第二位4.63(1)所述情形，无抗命时另有按§39E成立的申请，非把出席风险当独立立案理由
theorem courtMatrix :
    ([(false,false),(true,false),(false,true),(true,true)].map
      (fun pair => applicationFlags true true true false pair.1 pair.2)) =
    [(false,false),(true,false),(true,false),(true,true)] := by
  decide

--@ 33165 5717 | 对任一满足至少一个触发项的案件，若错误把即时风险当成可跳过在家不利判断的条件，误放范围为有书面认定形式、紧急但无在家不利认定 | 比较V(c)与4.63(1)(a)(b)层次，urgent已含不能提供替代预防服务，书面形式独立于内容
theorem groupingRisk (signed contrary effort urgent a b : Bool) (trig : a || b = true) :
    (courtRoute (signed && ((contrary && effort) || urgent)) a b = true ∧
     courtRoute (prerequisites signed contrary effort urgent) a b = false) ↔
      signed = true ∧ urgent = true ∧ contrary = false := by
  simp [courtRoute, prerequisites] at *
  grind

def broaderJudicial (base parent guardian custodian fact disposition : Prop) : Prop :=
  base ∧ (parent ∨ guardian ∨ custodian ∨ fact ∨ disposition)
--@ 33165 5717 | 即使已把父母命令与事实调查听证改成析取，仍会漏掉仅监护人、照管人命令或仅处分听证缺席风险的案件 | V(a)法庭范围，每项均按裁判标准与适用阶段预判，4.63(1)只作文本对照，未决定另有代理解释
theorem beyondTwoFlags (base p g c fact disp : Prop) :
    (broaderJudicial base p g c fact disp ∧ ¬ (base ∧ (p ∨ fact))) ↔
      base ∧ ¬ p ∧ ¬ fact ∧ (g ∨ c ∨ disp) := by
  unfold broaderJudicial
  grind

def schoolTruancy (wilful unexcused : Prop) (days : Nat) : Prop :=
  wilful ∧ unexcused ∧ 8 < days
--@ 33124 33162 | 故意且未获准的缺课须一季度超过八个上课日，若按达到八天会额外纳入恰八日者 | 适龄在校儿童，固定学校申请的对应陈述与程序资料齐备，不排除反复违反校规的其他路径
theorem attendanceBoundary (d : Nat) (w u : Prop) :
    ((w ∧ u ∧ 8 ≤ d) ∧ ¬ schoolTruancy w u d) ↔ w ∧ u ∧ d = 8 := by
  unfold schoolTruancy
  grind

--@ 33124 33162 33165 5717 | 季度缺课九天与出庭风险是两个事实，在前者已达申请门槛且无家长命令问题时，只有法官另认定不太可能出席才出现两种筛查差集 | 固定季度缺课故意且未获准、学校材料齐备、听证已排期、书面在家不利和努力要件齐备，不从逃学推定不出庭
theorem truantWitness (nonappearance : Bool) :
    (schoolTruancy True True 9 ∧
     applicationFlags true true true false false nonappearance = (true,false)) ↔
      nonappearance = true := by
  cases nonappearance <;> simp [schoolTruancy, applicationFlags, prerequisites, courtRoute, specificSituation]

def conferenceDuration (days : Nat) (parent child : Prop) : Prop :=
  days ≤ 90 ∨ (parent ∧ child ∧ days ≤ 180)
--@ 33162 | 协商或转介超过最初九十日时，单方自愿书面同意不足以启动后九十日 | 从最初提交起算，第二期从第一期届满算，指定初始期满九十日，不自动持续
theorem writtenContinuation (d : Nat) (p c : Prop) :
    (90 < d ∧ conferenceDuration d p c) ↔ 91 ≤ d ∧ d ≤ 180 ∧ p ∧ c := by
  unfold conferenceDuration
  grind

def parentAppointment (eligible indigent custody : Prop) : Prop := eligible ∧ indigent ∧ custody
def childAppointment (unable : Prop) : Prop := unable
--@ 33163 33164 | 儿童本人不能聘请律师的资格不以是否争议监护为条件，家长按第39F条的指定路径则限监护事务 | 固定适格家长贫困，事实调查需儿童和律师在场，家长获听取机会与其获得指定律师另判
theorem counselStages (custody : Prop) :
    (childAppointment True ∧ ¬ parentAppointment True True custody) ↔ ¬ custody := by
  unfold childAppointment parentAppointment
  grind

def mayDismiss (motion best unanimous : Prop) : Prop := motion ∧ (best ∨ unanimous)
--@ 33164 | 申请处分听证前的撤销动议，独以儿童利益为条件会漏掉一致同意项 | 已由可申请人及时提起，法院仍有裁量，监督官建议路径另计
theorem agreedDismissal (motion best allAgree : Prop) :
    (mayDismiss motion best allAgree ∧ ¬ (motion ∧ best)) ↔ motion ∧ allAgree ∧ ¬ best := by
  unfold mayDismiss
  grind

def policeProtection (missedSummons runaway nonresponse : Prop) : Prop :=
  missedSummons ∨ (runaway ∧ nonresponse)
--@ 33165 | 警察保护性带离并非只需离家，未违背传唤时还须有相当理由相信不会回应传唤 | 符合第21条，固定执法者对离家与拒不响应分别达到可能理由，限必要门槛
theorem runawayAlone (missed run noAnswer : Prop) :
    ((missed ∨ run) ∧ ¬ policeProtection missed run noAnswer) ↔ ¬ missed ∧ run ∧ ¬ noAnswer := by
  unfold policeProtection
  grind

def craBar (application custodial inCRA shackles : Prop) : Prop :=
  (application ∨ custodial) ∧ inCRA ∧ shackles
def cumulativeScreen (exception specialBar : Prop) : Prop := exception ∧ ¬ specialBar
--@ 33164 33165 33222 | 对法院认可的脚镣，满足第86条个别例外仍会被求助案件特别禁令筛除的精确条件 | 比较累积适用读法，固定系受保护少年且在庭，分清申请对象与保护性带离身份，不宣称第86条要求约束
theorem restraintOverlap (order findings risk application protectedChild inCRA : Prop) :
    (courtroomException order findings risk ∧
     ¬ cumulativeScreen (courtroomException order findings risk)
        (craBar application protectedChild inCRA True)) ↔
      order ∧ findings ∧ risk ∧ (application ∨ protectedChild) ∧ inCRA := by
  unfold courtroomException cumulativeScreen craBar
  grind

def actionCompatible (wear exception specialBar : Prop) : Prop :=
  wear → (exception ∧ ¬ specialBar)
--@ 33164 33165 33222 | 即使求助程序中法官已认定个案危险并签令，两个限制的组合仍有共同可行行为 | 仅检验法条对佩戴的禁令与例外，未加入必须佩戴的另行有效命令，不判断保安替代措施
theorem removeIsCompatible (wear : Prop) :
    actionCompatible wear (courtroomException True True True) (craBar True True True True) ↔ ¬ wear := by
  unfold actionCompatible courtroomException craBar
  grind

def temporaryBudget (reviews duration : Nat) : Prop :=
  reviews ≤ 2 ∧ duration ≤ 15 + 15*reviews
--@ 33165 5717 | 临时监护每次十五日、至多两次继续，若只查总计45日就会放过尚无足够复核的区间 | 只求必要时长上界，reviews为依法完成的继续复核次数，每次均须适格裁判和书面理由，非一次可命45日
theorem reviewsMatter (r d : Nat) (h : r ≤ 2) :
    (d ≤ 45 ∧ ¬ temporaryBudget r d) ↔ 15 + 15*r < d ∧ d ≤ 45 := by
  unfold temporaryBudget
  omega

def orderCeiling (renewals : Nat) : Nat := 120 + 90*renewals
def liveOrder (renewals elapsed cutoff : Nat) : Prop :=
  renewals ≤ 3 ∧ elapsed ≤ orderCeiling renewals ∧ elapsed ≤ cutoff
--@ 33164 5719 | 第39G处分的120日加三次最多90日得390日，但若生日限制先到，只查390会误放其后至第390日 | 已依法获三次足额延长，cutoff为经日历折算的生日最迟允许时点，非从规章推导一律390日
theorem birthdayCutoff (day cutoff : Nat) :
    (day ≤ 390 ∧ ¬ liveOrder 3 day cutoff) ↔ cutoff < day ∧ day ≤ 390 := by
  unfold liveOrder orderCeiling
  omega

--@ 33164 5719 | 同一儿童若分别按学校与家长合格申请比较，只有16岁界点之后、18岁界点及处分长度截止前可能出现时长差 | 假定各自具备申请事实且已逐次获准延长，两个生日界点按统一日序模型输入，不混用初审临时令
theorem filerMatters (renewals elapsed b16 b18 : Nat) :
    (liveOrder renewals elapsed b18 ∧ ¬ liveOrder renewals elapsed b16) ↔
      renewals ≤ 3 ∧ elapsed ≤ 120+90*renewals ∧ b16 < elapsed ∧ elapsed ≤ b18 := by
  unfold liveOrder orderCeiling
  omega

def craAppeal (eligible orderWithinEToH : Prop) : Prop := eligible ∧ orderWithinEToH
--@ 33166 | 若单以终局裁判筛选求助案件单法官审查，会漏掉有资格者对39E至H非终局命令及认定的救济 | 固定儿童、家长、法定监护人或照管人，审查申请时限和实体胜败另查，原少年法院仍可管辖
theorem interlocutoryReview (e inScope final : Prop) :
    (craAppeal e inScope ∧ ¬ (e ∧ inScope ∧ final)) ↔ e ∧ inScope ∧ ¬ final := by
  unfold craAppeal
  grind

def accompaniment (advocate team : Prop) : Prop := advocate ∨ team
--@ 33168 33175 | 为受剥削儿童提供倡导人渠道与到庭陪同不是同一要求，特定团队成员可满足陪同而不取代获得倡导人渠道 | §39K(a)及§51D适格团队，单次到庭，其他服务义务独立
theorem advocateOrTeam (access advocate team : Prop) :
    (access ∧ accompaniment advocate team ∧ ¬ advocate) ↔ access ∧ ¬ advocate ∧ team := by
  unfold accompaniment
  grind

def restorationGround (failed welfare safety : Prop) : Prop := failed ∨ welfare ∨ safety
--@ 33169 | 第39L自行恢复程序的判断若仅看严重未履行会漏掉儿童福祉或安全要求的情形 | 仅条件性分析(c)两种恢复裁量，预设适法程序已存在，不据此认定当前可对未成年人提出原指控或当然恢复
theorem welfareRestoration (failed welfare safety : Prop) :
    (restorationGround failed welfare safety ∧ ¬ failed) ↔ ¬ failed ∧ (welfare ∨ safety) := by
  unfold restorationGround
  grind

/- Counterfactual severance, not a finding that any law is invalid.
   Number §§51A … 51F by 1 … 6. One entire section i alone is assumed
   invalid, with all other coverage conditions held fixed.
   The particular adoption instruction is in §51B(j), the second section.
   Losing that textual instruction does not disable §37's general mandate. -/
def remainingDuty (removed target : Nat) : Prop := 1 ≤ target ∧ target ≤ 6 ∧ target ≠ removed
def specificMandate (removed target : Nat) : Prop :=
  remainingDuty removed target ∧ remainingDuty removed 2
def generalMandate (administrativeDuty : Prop) : Prop := administrativeDuty
--@ 33155 33173 33178 | 假定51A至F恰一整条失效，其他仍有效行政职责的一般制定规章指令仍在，而51B(j)特定实施指令消失恰在被移除者为B | §37一般义务不以51B存在为前提，§51G只防连带失效，目标为另条有效独立部门职责，不推该职责实务上一定可执行
theorem rulemakingAfterSeverance (removed target : Nat)
    (h : remainingDuty removed target) :
    (generalMandate (remainingDuty removed target) ∧ ¬ specificMandate removed target) ↔ removed = 2 := by
  unfold generalMandate specificMandate
  unfold remainingDuty at *
  omega

--@ 33173 33178 | 若失效者不是51B且仅此一条失效，51B(j)仍指向范围内一切其余有效条文 | 序号1至6对应51A至F，不把51G本身或51H列入实施清单，检验继续效力而非宣告失效
theorem remainingTargets (removed target : Nat) (h : removed ≠ 2) :
    specificMandate removed target ↔ 1 ≤ target ∧ target ≤ 6 ∧ target ≠ removed := by
  unfold specificMandate remainingDuty
  omega

/- Administrative rules for access, child welfare and CRA proceedings. -/
def directLanguage (fluent interpreter : Prop) : Prop := fluent ∨ interpreter
def oralAccess (unreadable oral : Prop) : Prop := unreadable → oral
--@ 5529 | 有适当语言社工或有效口译仍不能替代无任何文字阅读能力者必须口头沟通这一步 | 已按可用性先安排熟练社工、否则用口译，口头并非唯一方式，排除需另核手语等专门便利情形
theorem oralCommunication (fluent interpreter cannotRead oral : Prop) :
    (directLanguage fluent interpreter ∧ ¬ oralAccess cannotRead oral) ↔
      (fluent ∨ interpreter) ∧ cannotRead ∧ ¬ oral := by
  unfold directLanguage oralAccess
  grind

def deafInterpreter (qualified effective : Prop) : Prop := qualified ∧ effective
def accommodation (facility communication meeting service : Prop) : Prop :=
  facility ∧ communication ∧ meeting ∧ service
--@ 5529 5531 | 已安排合格有效口译的聋人客户仍可能缺少设施、服务或会议的合理便利 | 以美式手语为主要语言，已核沟通便利，其他三类便利按具体需求预判，未规定唯一方式
theorem accessBeyondTranslation (q effective f m s : Prop) :
    (deafInterpreter q effective ∧ ¬ accommodation f True m s) ↔
      q ∧ effective ∧ (¬ f ∨ ¬ m ∨ ¬ s) := by
  unfold deafInterpreter accommodation
  grind

def outreach (recruitment diversity : Prop) : Prop := recruitment ∧ diversity
def racialPlacementBar (raceGround delay deny : Prop) : Prop := raceGround ∧ (delay ∨ deny)
--@ 5532 | 为多样化招募而外展与基于种族、肤色或原国籍延迟安置分开检查，误将前者作后者豁免会漏掉仅延迟的情形 | 第1.09(2)(3)合格招募类别和目标已核，固定同案伴随两个不同行为，规章不禁止招募不解除安置禁令
theorem recruitingNotDefense (recruiting diversity race delay : Prop) :
    (racialPlacementBar race delay False ∧
     ¬ (racialPlacementBar race delay False ∧ ¬ outreach recruiting diversity)) ↔
       recruiting ∧ diversity ∧ race ∧ delay := by
  unfold racialPlacementBar outreach
  grind

def admissionBar (basis deniedOpportunity : Prop) : Prop := basis ∧ deniedOpportunity
--@ 5532 | 把安置延迟条款的三类依据照搬给成为寄养或收养父母机会的拒绝，会漏掉残障等其他列明依据 | 仅比较同款两段明列范围，其他列明项包括残障，未断言任一未列明理由合法
theorem discriminationLists (race additional denied : Prop) :
    (admissionBar (race ∨ additional) denied ∧ ¬ admissionBar race denied) ↔
       ¬ race ∧ additional ∧ denied := by
  unfold admissionBar
  grind

def transitionGoal (unable court voluntary : Prop) : Prop := unable ∧ (court ∨ voluntary)
def newPlan (placement reunificationImpossible : Prop) : Prop :=
  placement ∧ reunificationImpossible
--@ 5525 5526 | 确定无法团聚后应迅速转向其他永久方案，若只纳入法院安置会漏掉家长自愿申请路径 | 父母不能在家照护且儿童已进入替代照护，采用§1.02(4)目标，不推定必须收养
theorem voluntaryPermanency (u c v impossible : Prop) :
    (newPlan (transitionGoal u c v) impossible ∧ ¬ newPlan (u ∧ c) impossible) ↔
      u ∧ ¬ c ∧ v ∧ impossible := by
  unfold transitionGoal newPlan
  grind

def solelyHomeless (housing independent : Prop) : Prop := housing ∧ ¬ independent
def interventionPolicy (cannot fails : Prop) : Prop := cannot ∨ fails
--@ 5524 5534 33122 | 困境家庭应获援助不推出可仅因无家可归而移走儿童，若把住房状态当独立照护不足会误判何时介入 | 固定无其他照护不足依据，必要保护与替代照护的法律决定另行审查，援助义务与实际移出严格区分
theorem povertyProxy (housing unable fails : Prop) :
    (interventionPolicy (housing ∨ unable) fails ∧ ¬ interventionPolicy unable fails) ↔
     solelyHomeless housing (unable ∨ fails) := by
  unfold solelyHomeless interventionPolicy
  grind

def facilityEfforts (visits conferences consultations : Prop) : Prop := visits ∧ conferences ∧ consultations
--@ 5533 | 只核定期探视会漏掉在矫正机构进行个案会议或其他协商的合理努力欠缺 | 固定服刑家长，有关行为均指可行范围内已作努力，另行有效禁止探视等不在域内
theorem parentInCustody (v c o : Prop) :
    (v ∧ ¬ facilityEfforts v c o) ↔ v ∧ (¬ c ∨ ¬ o) := by
  unfold facilityEfforts
  grind

def earlyAlert (evidence statutory listed : Prop) : Prop := evidence ∧ (statutory ∨ listed)
def supportedNotice (supported statutory listed : Prop) (business : Nat) : Prop :=
  supported ∧ (statutory ∨ listed) ∧ business ≤ 5
--@ 33173 5710 | 已有早期证据达到相当理由时，不得把即时通知推迟到部门支持决定后五营业日的第二时钟 | 固定法定与规章均列明的虐待忽视所致严重伤害，第一时钟不等最终调查，另有文件传送及服务计划要求
theorem earlyEvidence (reasonable supported : Prop) :
    (earlyAlert reasonable True True ∧ ¬ supportedNotice supported True True 0) ↔
      reasonable ∧ ¬ supported := by
  unfold earlyAlert supportedNotice
  grind

def agencyStart (ref orderedTemp service custody : Prop) : Prop := ref ∨ orderedTemp ∨ service ∨ custody
def voluntaryApplication (ref applies : Prop) : Prop := ref ∧ applies
def protectionConference (ref need : Prop) : Prop := ref ∧ need
--@ 5715 5716 | 转介而未主动申请时仍可能须开保护会议，所漏正是转介显示可能需要保护的未申请者 | 已提交CRA，无法庭指定服务或监护命令，会议决定是否有必要采取法律行动，不预判起诉
theorem referralAlone (ref applies need : Prop) :
    (agencyStart ref False False False ∧ protectionConference ref need ∧ ¬ voluntaryApplication ref applies) ↔
      ref ∧ need ∧ ¬ applies := by
  unfold agencyStart voluntaryApplication protectionConference
  grind

def complyWithOrder (active available feasible : Prop) : Prop := active ∧ available ∧ feasible
def recommendedService (recommended available clinical : Prop) : Prop := recommended ∧ available ∧ clinical
--@ 5718 5719 | 仅根据临床判断筛服务建议会漏掉仍有效且有能力履行的法院命令路径 | 两处规章的命令合规限于服务可得且合理可履行的范围，法律顾问通知另行要求，未把建议等同命令
theorem orderNotRecommendation (active available feasible clinical : Prop) :
    (complyWithOrder active available feasible ∧ ¬ recommendedService True available clinical) ↔
      active ∧ available ∧ feasible ∧ ¬ clinical := by
  unfold complyWithOrder recommendedService
  grind

def socialRequired (subpoena : Prop) : Prop := subpoena
def counselRequired (area regional : Prop) : Prop := area ∨ regional
--@ 5720 | 对同一求助程序，社工仅获非正式邀请而法务人员已获地区主管请求时，只有后一类具有本条明定出席义务 | 社工按正式传票，法务按Area或Regional主管请求，其他法院命令另查
theorem separateAttendance (sub area regional : Prop) :
    (counselRequired area regional ∧ ¬ socialRequired sub) ↔ ¬ sub ∧ (area ∨ regional) := by
  unfold socialRequired counselRequired
  grind


--@ 33165 5717 | 把抗命的提出与听证支持区分，若有提出但未获支持，在有明确缺席风险时两者仍同时覆盖，在无缺席风险时两者都不覆盖 | 假设V(a)举行证据听证且按所列证明标准处理抗命分支，非主张每案都必须开该听证
theorem unsupportedAllegation (base b : Bool) :
    courtRoute base (true && false) b = specificSituation base true b := by
  simp [courtRoute, specificSituation]

--@ 33165 5717 | 当分开记录提出和听证支持时，差集是仅抗命证据获支持而无缺席风险，或有缺席风险但未提出抗命 | 仅考虑有听证并按V(a)所列标准处理的模型，基准前提与主例相同，已提出而未获支持不等于根本未提出
theorem allegationBoundary (base alleged supported b : Bool) :
    (courtRoute base (alleged && supported) b = true ∧
      specificSituation base alleged b = false) ↔
     base = true ∧ ((alleged = true ∧ supported = true ∧ b = false) ∨
      (alleged = false ∧ b = true)) := by
  simp [courtRoute, specificSituation]
  grind

/- G.L. c.120, §§16–19. The printed scheme is modeled as a counterfactual.
   Kenniston, 453 Mass. 179 (2009), prevents reliance on this route.
   Fix an ordinary commitment ending at 18 and no independent custody basis. -/
def beyondExpiryRequest (danger timely facts : Prop) : Prop := danger ∧ timely ∧ facts
def textConfirmation (request fullHearing courtDanger : Prop) : Prop :=
  request ∧ fullHearing ∧ courtDanger
def textProlongation (age : Nat) (confirmed earlierDischarge : Prop) : Prop :=
  18 ≤ age ∧ age < 21 ∧ confirmed ∧ ¬ earlierDischarge
def continuedCustody (printed validSource independent : Prop) : Prop :=
  (printed ∧ validSource) ∨ independent
--@ 33261 33262 33263 33264 | 对原期限到18岁的少年，单按纸面危险性延长路径与依Kenniston排除此路径后的留置差集，要求两项危险判断、届期前手续、听证、未提前解除且年龄在18至20岁 | §17至19仅作反事实，固定申请及时且所需书面事实无缺陷、通知等程序合法时的路径，另有独立合法羁押依据时两者不再有该差集
theorem invalidRoute (age : Nat) (agency hearing court early independent : Prop) :
    let nominal := textProlongation age
      (textConfirmation (beyondExpiryRequest agency True True) hearing court) early
    (continuedCustody nominal True independent ∧ ¬ continuedCustody nominal False independent) ↔
      18 ≤ age ∧ age ≤ 20 ∧ agency ∧ hearing ∧ court ∧ ¬ early ∧ ¬ independent := by
  simp [continuedCustody, textProlongation, textConfirmation, beyondExpiryRequest]
  grind

--@ 33261 33262 33263 33264 | 若部门及法院在全程程序后均判断有危险，仅用印本路径会在18岁时得出继续留置而依判例屏蔽后不会，两种路径到21岁均不再以此为据 | 固定无提前解除或其他依据，违法性来自Kenniston解释，未通过Lean独立证明宪法判断
theorem dangerOnlyWitness :
    let nominal := fun age => textProlongation age
      (textConfirmation (beyondExpiryRequest True True True) True True) False
    continuedCustody (nominal 18) True False ∧
    ¬ continuedCustody (nominal 18) False False ∧
    ¬ continuedCustody (nominal 21) True False := by
  simp [continuedCustody, textProlongation, textConfirmation, beyondExpiryRequest]

def mustDischarge (ageLimit revoked enlisted deceased : Prop) : Prop :=
  ageLimit ∨ revoked ∨ enlisted ∨ deceased
def mayRefer (eligible married otherAgency adultProbation documentedSpecial : Prop) : Prop :=
  eligible ∨ married ∨ otherAgency ∨ adultProbation ∨ documentedSpecial
--@ 33261 5520 5522 | 尚未到所定届龄时把区域主任可推荐条件转成必须解除，会将无其他强制原因的符合推荐条件者纳入 | 固定在州内在管人员，年龄由裁判确定为18至21中的适用一项，eligible预判良好适应，特殊情形已完整记载，所列差集不预测主任决定
theorem distinctionOfDischarge (age limit : Nat) (revoked enlisted good married agency adult exc : Prop) :
    (mayRefer good married agency adult exc ∧ ¬ mustDischarge (limit ≤ age) revoked enlisted False) ↔
      age < limit ∧ ¬ revoked ∧ ¬ enlisted ∧ (good ∨ married ∨ agency ∨ adult ∨ exc) := by
  unfold mayRefer mustDischarge
  grind

def serviceConsideration (age : Nat) (after requested : Prop) : Prop := age < 22 ∧ after ∧ requested
def offerWindow (day : Nat) : Prop := 1 ≤ day ∧ day ≤ 90
--@ 33261 5521 | 以原九十日要约窗口为唯一受理条件，会遗漏届满后未满22岁的离管者提出的新申请 | 先前拒绝或不遵约终止均不当然消灭法定考虑义务，按已折算要约第一日至第九十日计，非推定有权获续供
theorem afterOffer (age day : Nat) (after requested : Prop) (elapsed : 0 < day) :
    (serviceConsideration age after requested ∧ ¬ offerWindow day) ↔
      age ≤ 21 ∧ after ∧ requested ∧ 90 < day := by
  unfold serviceConsideration offerWindow
  grind

def endServices (department notice heard : Prop) : Prop := notice ∧ (department → heard)
--@ 5520 5521 33261 | 自愿服务协议双方可终止，已通知却尚未提供陈述机会时，仅青年一方通过此程序筛查 | 限有效协议，heard为已给予机会而非要求实际陈述，未论承诺或其他独立保护
theorem terminationAsymmetry (notice heard : Prop) :
    (endServices False notice heard ∧ ¬ endServices True notice heard) ↔ notice ∧ ¬ heard := by
  unfold endServices
  grind

def dueReviewFailure (initialMissed : Prop) (today anniversary : Nat) : Prop :=
  initialMissed ∨ anniversary < today
def dischargeOnPetition (failure petitioned necessity : Prop) : Prop :=
  failure ∧ petitioned ∧ ¬ necessity
--@ 33278 | 逾期未检查或首次遗漏可请求法院解除，但直接自动解除会多计未请求或部门已证明仍有必要者 | 既往检查周年日由外部日历折算，仍未复查，法院已妥善通知部门后审理，非将一年恒作365天
theorem missedReviewIsNotDischarge (miss petition necessity : Prop) (today anniversary : Nat) :
    (dueReviewFailure miss today anniversary ∧ ¬ dischargeOnPetition
      (dueReviewFailure miss today anniversary) petition necessity) ↔
      (miss ∨ anniversary < today) ∧ (¬ petition ∨ necessity) := by
  unfold dueReviewFailure dischargeOnPetition
  grind

def personalAccess (ageAtCommitment : Nat) (relation reasonable : Prop) : Prop :=
  7 ≤ ageAtCommitment ∧ ageAtCommitment < 18 ∧ relation ∧ reasonable
--@ 33267 | 以申请时年龄替代收治时年龄会拒绝收治时未满18但现已成年的列举查阅者 | 只比较该条在合理时间查阅本人收治记录的年龄门槛，申请人为本人或列举家长、监护人、律师，不判断其他法律下获取途径
theorem ageAtEntry (entry nowAge : Nat) (rel time : Prop) (ordered : entry ≤ nowAge) :
    (personalAccess entry rel time ∧ ¬ personalAccess nowAge rel time) ↔
      7 ≤ entry ∧ entry < 18 ∧ 18 ≤ nowAge ∧ rel ∧ time := by
  unfold personalAccess
  grind

def commitmentUse (same laterDelinquency laterWayward sentencing : Prop) : Prop :=
  same ∧ (laterDelinquency ∨ laterWayward ∨ sentencing)
--@ 33267 33194 | 第60条一般后续刑事程序例外若直接套到DYS收治资料，会把同人在刑事审理但尚非量刑阶段也纳入 | 排除waywardness，其他标记分别表示后续少年、刑事、量刑程序，区分解除本项排除与真正证据可采
theorem criminalUse (same criminal delinquency sentencing : Prop) :
    (¬ evidenceUseBar same (delinquency ∨ criminal) ∧
      ¬ commitmentUse same delinquency False sentencing) ↔
      same ∧ criminal ∧ ¬ delinquency ∧ ¬ sentencing := by
  unfold commitmentUse evidenceUseBar
  grind

def advanceNotices (residence offense placement : Nat) : Prop :=
  residence + 7 ≤ placement ∧ offense + 7 ≤ placement
--@ 33256 | 对特定重罪收治后回通常住所者，两地中较晚完成的警务通知恰决定是否已满足双方至少提前七日的条件 | 列举行为、居住地和行为地不同，按统一合法折算的日序，无其他特例，实际安置另有即刻通报
theorem laterPoliceNotice (r o p : Nat) :
    advanceNotices r o p ↔ max r o + 7 ≤ p := by
  unfold advanceNotices
  omega

def confinementBan (punish harass noncompliance retaliate : Prop) : Prop :=
  punish ∨ harass ∨ noncompliance ∨ retaliate
def incidentReport (secure covered regulation policy : Prop) : Prop :=
  secure ∧ covered ∧ (regulation ∨ policy)
--@ 33254 | 仅拦截惩罚性强制单间禁闭会漏掉独立骚扰、因不服从而施加或报复的动机 | 固定DYS同时扣留和收治，未命中该禁令不产生授权
theorem punitiveOnly (p h n r : Prop) :
    (confinementBan p h n r ∧ ¬ p) ↔ ¬ p ∧ (h ∨ n ∨ r) := by
  unfold confinementBan
  grind

--@ 5495 5496 5497 | 每十五分钟查看的政策底线若被当作唯一标准，会漏报违反更严部门政策但每次间隔仍在十五分钟以内的案件 | 在指定硬件警戒项目强制单间禁闭，固定最宽间隔的解释，排除其他违反，此处只算严重事件报送，不推处分
theorem closerChecks (gap limit : Nat) (hardware covered : Prop) :
    (incidentReport hardware covered (gap > 15) (gap > limit) ∧ ¬ (gap > 15)) ↔
      hardware ∧ covered ∧ limit < 15 ∧ limit < gap ∧ gap ≤ 15 := by
  unfold incidentReport
  grind

def calming (eligible failed least : Prop) : Prop := eligible ∧ failed ∧ least
def administrative (eligible unavailable reasonable : Prop) : Prop :=
  eligible ∧ unavailable ∧ reasonable
def roomScreen (care administrativePurpose watch prohibited : Prop) : Prop :=
  (care ∨ administrativePurpose) ∧ ¬ watch ∧ ¬ prohibited
--@ 5494 33254 | 即使非睡眠期间安危路径已达较轻干预失败且用时最短要求，只排除惩罚或不服从制裁仍会漏掉自杀监视、骚扰或报复 | 固定DYS扣留并收治、硬件警戒项目，非安置许可，其他政策另查
theorem concurrentPurposes (eligible failed least watch p h n r : Prop) :
    let purpose := calming eligible failed least
    (roomScreen purpose False False (p ∨ n) ∧
     ¬ roomScreen purpose False watch (confinementBan p h n r)) ↔
      eligible ∧ failed ∧ least ∧ ¬ p ∧ ¬ n ∧ (watch ∨ h ∨ r) := by
  simp [roomScreen, confinementBan, calming]
  grind

--@ 5494 | 事件调查要求较轻手段不可用，若改写为必须曾尝试且失败，在没有手段可供尝试时会漏掉案件 | 仅调查目的，充分合规地排除禁用情形与其他路径，用时为合理必要
theorem unavailableIsNotFailed (event available triedFailed : Prop) :
    (administrative event (¬ available) True ∧ ¬ administrative event triedFailed True) ↔
      event ∧ ¬ available ∧ ¬ triedFailed := by
  unfold administrative
  grind

def asGuardian (age : Nat) (inCharge dead unlocated appointed : Prop) : Prop :=
  age < 18 ∧ inCharge ∧ (dead ∨ unlocated) ∧ ¬ appointed
def benefitRepresentative (inCharge withFamily coveredApplication : Prop) : Prop :=
  inCharge ∧ ¬ withFamily ∧ coveredApplication
--@ 33269 | DYS可代为提交特定福利申请而无权以此充任监护人的差集，包括已指定监护人及双亲状态不合门槛者 | 固定未满18且DYS照管，withFamily表示同父母或监护人居住，dead和unlocated须分别覆盖双亲，申请仅限章118E与18规定项目
theorem benefitsWithoutGuardianship (age : Nat) (withFamily covered dead unknown appointed : Prop)
    (minor : age < 18) :
    (benefitRepresentative True withFamily covered ∧ ¬ asGuardian age True dead unknown appointed) ↔
      ¬ withFamily ∧ covered ∧ (appointed ∨ (¬ dead ∧ ¬ unknown)) := by
  unfold benefitRepresentative asGuardian
  grind

def payUnclaimed (unclaimed absent : Prop) (years : Nat) : Prop := unclaimed ∧ absent ∧ years ≥ 7
--@ 33270 | 以不知道去向的总年数计七年，会早缴那些成年后不满七年的前被照管人款项 | 固定年度十一月三十日核查，失联持续至当日，按整年且无零头的年龄示例，未认领，付款同步证明另核
theorem sevenYearsAfterAge (before after : Nat) :
    (payUnclaimed True True (before + after) ∧ ¬ payUnclaimed True True after) ↔
      after ≤ 6 ∧ 7 - after ≤ before := by
  simp [payUnclaimed]
  omega

def warrant13 (committed escaped paroled breach : Prop) : Prop :=
  committed ∧ (escaped ∨ (paroled ∧ breach))
def ownEscape (completed attempted : Prop) : Prop := completed ∨ attempted
--@ 33257 33273 | 仅本人企图逃离虽触及第26条行为范围，却不单独满足第13条所列签发逮捕令的事由 | 固定收治者、既遂指逃出设施，无帮助他人情形，仅两个所列事由，不否定其他逮捕权限也不判断可诉性
theorem attemptIsNotEscape (completed attempted paroled breach : Prop) :
    (ownEscape completed attempted ∧ ¬ warrant13 True completed paroled breach) ↔
      ¬ completed ∧ attempted ∧ (¬ paroled ∨ ¬ breach) := by
  unfold ownEscape warrant13
  grind

def emergencyPass (committed secure family medical death facility region finalApproval : Prop) : Prop :=
  committed ∧ secure ∧ family ∧ (medical ∨ death) ∧ facility ∧ region ∧ finalApproval
--@ 5502 5503 | 对已满足两级批准的在管安全安置者，仅以紧急医疗事由处理会漏掉独立的家庭成员死亡事由且仍须放行前最终批准 | immediate family范围预判，含合格代理人及加急审阅，电话批准后书面请求和确认另核
theorem emergencyOnly (family medical death finalApproval : Prop) :
    (emergencyPass True True family medical death True True finalApproval ∧ ¬ medical) ↔
      family ∧ ¬ medical ∧ death ∧ finalApproval := by
  unfold emergencyPass
  grind

def returnToSecure (regulation policy terms : Prop) : Prop := regulation ∨ policy ∨ terms
def passWarrant (unsupervised late : Prop) : Prop := unsupervised ∧ late
--@ 5504 | 通行证违规可触发即刻返回而未必满足所列逮捕令事由，具体差集要求有违规且非无监督逾期 | 仅列举的可裁量依据，未推定签发或强制返回
theorem separatePassRemedies (reg policy terms free late : Prop) :
    (returnToSecure reg policy terms ∧ ¬ passWarrant free late) ↔
      (reg ∨ policy ∨ terms) ∧ (¬ free ∨ ¬ late) := by
  unfold returnToSecure passWarrant
  grind

def revocationScope (committed newBail violationNoBail : Prop) : Prop :=
  committed ∧ ¬ newBail ∧ ¬ violationNoBail
def preliminaryPlacement (scope written reviewed probable : Prop) : Prop :=
  scope ∧ written ∧ reviewed ∧ probable
--@ 5506 5510 | 即便书面指称已经复核且有相当理由，忽略新案法院保释羁押及监督违规无保释羁押两排除会扩大初步安置路径 | 固定面临撤回社区自由的收治人员，仅8.06(1)(2)部门先行安置，不处理(5)其他机关另行羁押时撤回逮捕令
theorem scopeBeforePlacement (bail violation recorded checked probable : Prop) :
    (preliminaryPlacement True recorded checked probable ∧
     ¬ preliminaryPlacement (revocationScope True bail violation) recorded checked probable) ↔
      recorded ∧ checked ∧ probable ∧ (bail ∨ violation) := by
  unfold preliminaryPlacement revocationScope
  grind

def signAgreement (written youth caseworker manager : Prop) : Prop :=
  written ∧ youth ∧ (caseworker ∨ manager)
--@ 5507 5509 | 即使社区地点是家，书面协议若被误要求两名部门代表同时签署，将拒绝恰有一方签署的有效组合 | 少年本人须签，manager包含合格代理人，仅签名门槛，条款、审阅和至少每四个月复核另计
theorem oneAgencySignature (written youth worker manager : Prop) :
    (signAgreement written youth worker manager ∧ ¬ (written ∧ youth ∧ worker ∧ manager)) ↔
      written ∧ youth ∧ ((worker ∧ ¬ manager) ∨ (manager ∧ ¬ worker)) := by
  unfold signAgreement
  grind

def disclosure (ordinary emergent : Prop) (production hearing : Nat) (prompt : Prop) : Prop :=
  (ordinary → production + 2 ≤ hearing) ∧ (emergent → prompt ∧ production < hearing)
--@ 5511 5513 | 把普通证据提前两个营业日规则套到等候期间突发伤害行为的特别证据，将排除已尽快在听证前一个营业日提供者 | 同一材料仅属8.07(3)急性处理事由，符合伤害或意图、治疗紧迫及用于处分，固定不同营业日提交，未排除同日开庭前送达
theorem emergencyDisclosure (g h : Nat) (prompt : Prop) :
    (disclosure False True g h prompt ∧ ¬ disclosure True False g h prompt) ↔
      prompt ∧ g + 1 = h := by
  unfold disclosure
  grind

def waiverAffirm (signed hasLawyer consulted adequate effective : Prop) : Prop :=
  signed ∧ (hasLawyer → consulted) ∧ adequate ∧ effective
--@ 5512 | 书面放弃不能单独支撑确认撤回，仍须在已委任或聘请律师时咨询并通过理由和效力审查 | 当事人已选择放弃，未聘任者不强制接受提供的律师，未发生后续变更质疑
theorem writtenIsInsufficient (signed lawyer advised proper valid : Prop) :
    (signed ∧ ¬ waiverAffirm signed lawyer advised proper valid) ↔
      signed ∧ ((lawyer ∧ ¬ advised) ∨ ¬ proper ∨ ¬ valid) := by
  unfold waiverAffirm
  grind

def continuance (requested granted properNotice needMore : Prop) : Prop :=
  requested ∧ granted ∧ ¬ properNotice ∧ needMore
--@ 5513 5514 | 七个工作日后才举行听证时，若把通知不足与另需阅卷时间择一即可，会误扩当事人申请延期例外 | 固定已申请且获批，测8.09列明的延期条件，排除8.10(5)另为公平审理的主动延期、放弃及其他独立依据
theorem partyDelay (day : Nat) (notice need : Prop) :
    ((7 < day ∧ (¬ notice ∨ need)) ∧ ¬ continuance True True notice need) ↔
      7 < day ∧ ((notice ∧ need) ∨ (¬ notice ∧ ¬ need)) := by
  unfold continuance
  grind

def classifyTreatment (found : Prop) (days : Nat) (special : Prop) : Prop :=
  found ∧ (120 < days ∨ special)
def directTerm (found : Prop) (days : Nat) : Prop := found ∧ 1 ≤ days ∧ days ≤ 120
--@ 5508 5515 | 撤回听证后，一至一百二十日符合直接安置期限并不排除另须分类，交集恰为还指明专门安置的情形 | 只比直接期限范围与指明治疗的分类转介，未把二者视作互斥裁量，不推定强制隔离
theorem specializedOverlap (found : Prop) (day : Nat) (special : Prop) :
    (classifyTreatment found day special ∧ directTerm found day) ↔
      found ∧ 1 ≤ day ∧ day ≤ 120 ∧ special := by
  unfold classifyTreatment directTerm
  grind

def twoDayFailure (business : Nat) (underAdvisement : Prop) : Prop :=
  2 < business ∧ ¬ underAdvisement
--@ 5514 5513 | 普通书面作出决定的两营业日测试与少年收到决定的两营业日测试不同，邮递延迟会造成仅后一项未通过 | 固定不在合理审议例外，已按相同起点折算营业日，不推定例外对另条收件权的效力
theorem decisionAndReceipt (issued received : Nat) :
    (¬ twoDayFailure issued False ∧ 2 < received) ↔
      issued ≤ 2 ∧ 3 ≤ received := by
  simp [twoDayFailure]
  omega

def timelyClassificationAppeal (written : Prop) (receipt submitted : Nat) : Prop :=
  written ∧ submitted ≤ receipt + 7
--@ 5493 | 将告知权利的发文起点错用作七营业日分类上诉时钟，会漏掉收件较晚导致的合法递交 | 计营业日，递交不早于收件，少年或其律师具名，程序告知另须发文后一个营业日内
theorem receiptClock (issued received submitted : Nat) (written : Prop)
    :
    (timelyClassificationAppeal written received submitted ∧
      ¬ timelyClassificationAppeal written issued submitted) ↔
      written ∧ issued < received ∧ issued + 7 < submitted ∧ submitted ≤ received + 7 := by
  unfold timelyClassificationAppeal
  grind

def classificationResponse (business : Nat) : Prop := business ≤ 14
def revocationResponse (calendar : Nat) : Prop := calendar ≤ 14
--@ 5493 5516 | 从收到上诉起，十四营业日的分类答复门槛与十四日历日的撤回上诉裁定门槛的差集 | 对照不同程序，固定两种钟已由同一期间分别折算，非同一案件中直接套两套规则
theorem separateAppealClocks (business calendar : Nat) (order : business ≤ calendar) :
    (classificationResponse business ≠ revocationResponse calendar) ↔
      business ≤ 14 ∧ 15 ≤ calendar := by
  simp [classificationResponse, revocationResponse]
  grind

def emergencyGround (imminent unannounced noAlternative : Prop) : Prop :=
  imminent ∨ (unannounced ∧ noAlternative)
def specialCounsel (ground : Prop) (requestedDays : Nat) : Prop := ground ∧ 7 < requestedDays
--@ 5507 5517 | 拟社区安置突然无法使用且无其他合理安置时，即使无迫在眉睫的人身危险，请求超过七天仍触发紧急条款律师权 | 固定拟超出原返回社区日期，计划变化未充分事先通知，测试8.13专列权利，七日内不据此否认其他权利
theorem alternativeEmergency (abrupt noPlace : Prop) (days : Nat) :
    specialCounsel (emergencyGround False abrupt noPlace) days ↔
      abrupt ∧ noPlace ∧ days ≥ 8 := by
  unfold specialCounsel emergencyGround
  grind

/- The frozen source is the earlier text, which permits the specified dismissal.
   St. 2026 c.179, §§53,62, scheduled for 2027-11-04, changes "may" to "shall".
   Fix a case within both populations and the same factual findings. The two
   actions concern this motion alone. No independent duty or bar is assumed.
   For a newly filed motion clearly governed by one version, compare dates on a
   common ordinal scale. No claim about proceedings straddling the effective date.
   https://malegislature.gov/Laws/SessionLaws/Acts/2026/Chapter179
   https://www.mass.gov/info-details/mass-general-laws-c119-ss-39g
-/
def actionOnMotion (revised timely inInterests unanimous dismiss : Prop) : Prop :=
  let trigger := mayDismiss timely inInterests unanimous
  (dismiss → trigger) ∧ (revised ∧ trigger → dismiss)

--@ 33164 | 第39G新旧两版若只问能否依此动议驳回，所有输入都得到相同回答 | 旧文may，2026年法第179章§53修订为shall，§62延后至2027年11月4日，假定两版均适格，不计其他动议或撤销依据
theorem dismissalStillAvailable (revised motion best allAgree : Prop) :
    actionOnMotion revised motion best allAgree True ↔ mayDismiss motion best allAgree := by
  simp [actionOnMotion]

--@ 33164 | 同一动议从可驳回改为应驳回后，旧版允许而新版不允许的选项恰为动议及时有效、利益或一致同意成立且选择不驳回 | 只考察是否在此动议上驳回，利益项指已向法院作出充分证明，未证明不等于反面成立，未判断改法后的实践
theorem dismissalChoiceLoss (motion best allAgree dismiss : Prop) :
    (actionOnMotion False motion best allAgree dismiss ∧
     ¬ actionOnMotion True motion best allAgree dismiss) ↔
      motion ∧ (best ∨ allAgree) ∧ ¬ dismiss := by
  unfold actionOnMotion mayDismiss
  grind

--@ 33164 | 全部选项都不变的充分必要条件是未达有效动议入口或两项根据均未成立 | 固定其余规则，两动作仅指本项动议获准与否，排除另有强制依据的场合
theorem dismissalInvariance (motion best allAgree : Prop) :
    (∀ dismiss : Prop, actionOnMotion False motion best allAgree dismiss ↔
      actionOnMotion True motion best allAgree dismiss) ↔
    ¬ motion ∨ (¬ best ∧ ¬ allAgree) := by
  constructor
  · intro h
    have inst := h False
    simp [actionOnMotion, mayDismiss] at inst
    grind
  · intro h d
    unfold actionOnMotion mayDismiss
    grind

--@ 33164 | 以提前生效日运行修订条文，对有合格动议且根据成立者，仅在提前日与真实生效日之间误删不驳回选项 | 两个输入为合法折算日序，限明确适用该版本的新案，排除跨日期过渡诉讼
theorem prematureVersion (wrong effective day : Nat) (motion best allAgree : Prop) :
    (actionOnMotion (effective ≤ day) motion best allAgree False ∧
      ¬ actionOnMotion (wrong ≤ day) motion best allAgree False) ↔
      wrong ≤ day ∧ day < effective ∧ motion ∧ (best ∨ allAgree) := by
  unfold actionOnMotion mayDismiss
  grind

-- School-aged child, matched behavior and same quarter only.
def oldCRA (age : Nat) (behavior : Prop) : Prop := 6 ≤ age ∧ age < 18 ∧ behavior
def revisedCRA (age : Nat) (dcf dys behavior : Prop) : Prop :=
  12 ≤ age ∧ age < 18 ∧ ¬ dcf ∧ ¬ dys ∧ behavior
--@ 33124 | 同一适龄儿童按两版第21条均达到学季缺课行为条件，旧定义纳入而修订定义排除的精确条件是旧年龄段内未满12岁或已在DCF或DYS监护下 | 仅比定义，固定两套年龄边界按已满下限未满18，2026年第179章§§43–44、62延后施行，不含其他事由及可否立案的程序判断
theorem revisedPopulation (age days : Nat) (dcf dys wilful unexcused : Prop) :
    (oldCRA age (schoolTruancy wilful unexcused days) ∧
       ¬ revisedCRA age dcf dys (schoolTruancy wilful unexcused days)) ↔
      wilful ∧ unexcused ∧ 8 < days ∧ 6 ≤ age ∧ age < 18 ∧
        (age < 12 ∨ dcf ∨ dys) := by
  unfold oldCRA revisedCRA schoolTruancy
  grind

--@ 33124 33164 | 设同一名十五岁非在管儿童本季故意无故缺课九日，及时动议各方一致而利益项未独立证明，两版都有驳回选项，只有旧版还有不驳回选项 | 假定两套学校前置义务与申请程序均已满足，仅按两版定义和动议文字演示，非预测裁判
theorem unchangedPopulationChangedChoice :
    oldCRA 15 (schoolTruancy True True 9) ∧
    revisedCRA 15 False False (schoolTruancy True True 9) ∧
    actionOnMotion False True False True True ∧ actionOnMotion True True False True True ∧
    actionOnMotion False True False True False ∧ ¬ actionOnMotion True True False True False := by
  simp [oldCRA, revisedCRA, schoolTruancy, actionOnMotion, mayDismiss]

-- The revised §39E(c)(1) separately addresses what the filing reports and its
-- purpose. A false value for the former is not proof of actual compliance.
def schedulingBar (statesMissingReferral : Prop) : Prop := statesMissingReferral
def schoolPurposeBar (iep placement504 otherSchoolDuty : Prop) : Prop :=
  iep ∨ placement504 ∨ otherSchoolDuty
--@ 33162 33124 | 季度缺课门槛与2027年修订的学校申请目的限制是不同筛查，即使没有明示缺少转介，仍会有不应由学校提起的事项 | §39E(c)(1)修订适用后，iep包括制定、修订及依计划安置，placement504指制定或修改504便利计划，非凡有残障或计划者都禁止
theorem purposeNotReferral (days : Nat) (missing iep plan504 duty : Prop) :
    (schoolTruancy True True days ∧ ¬ schedulingBar missing ∧ schoolPurposeBar iep plan504 duty) ↔
     days ≥ 9 ∧ ¬ missing ∧ (iep ∨ plan504 ∨ duty) := by
  unfold schoolTruancy schedulingBar schoolPurposeBar
  grind

def notifyAreas (homeDA incidentDA homeLocal incidentLocal : Prop) : Prop :=
  homeDA ∧ incidentDA ∧ homeLocal ∧ incidentLocal
--@ 33173 5710 | 儿童住地与涉嫌虐待地跨县跨市时，筛查早期已有合理原因却只通知住地机关，会缺少发生地检方或当地执法机关至少一方 | 固定两地机关不同，§51B(k)及4.51(1)列举的同一事实，均为立即报告，排除材料副本与后续服务计划通知
theorem placesOfNotice (evidence homeDA offenseDA homeLocal offenseLocal : Prop) :
    (earlyAlert evidence True True ∧ homeDA ∧ homeLocal ∧
      ¬ notifyAreas homeDA offenseDA homeLocal offenseLocal) ↔
      evidence ∧ homeDA ∧ homeLocal ∧ (¬ offenseDA ∨ ¬ offenseLocal) := by
  unfold earlyAlert notifyAreas
  grind

def supervisedHome (committed community agreed : Prop) : Prop := committed ∧ community ∧ agreed
--@ 33256 5507 5508 5509 | 即便回通常住所前已完全满足特定警务提前通知，仅有青年签署而无任何部门方签名仍过不了书面社区协议门槛 | 固定属于所列罪且在治疗计划中回家，通知按统一折算日序，签名以外要件齐备，不推定实际放行
theorem returnNeedsAgreement (residence offense placement : Nat) (w m : Prop) :
    (advanceNotices residence offense placement ∧
      ¬ supervisedHome True True (signAgreement True True w m)) ↔
      max residence offense + 7 ≤ placement ∧ ¬ w ∧ ¬ m := by
  rw [laterPoliceNotice]
  unfold supervisedHome signAgreement
  grind

end MA.Youth53.Youth
#print axioms MA.Youth53.Youth.sixMonthBoundary
#print axioms MA.Youth53.Youth.sameIncident
#print axioms MA.Youth53.Youth.priorGate
#print axioms MA.Youth53.Youth.admissionDifference
#print axioms MA.Youth53.Youth.verdictChange
#print axioms MA.Youth53.Youth.fourHistories
#print axioms MA.Youth53.Youth.qualificationScope
#print axioms MA.Youth53.Youth.murderOverride
#print axioms MA.Youth53.Youth.trackingNumber
#print axioms MA.Youth53.Youth.diversionRoutes
#print axioms MA.Youth53.Youth.listOnly
#print axioms MA.Youth53.Youth.educationDefault
#print axioms MA.Youth53.Youth.guardianBeforeResident
#print axioms MA.Youth53.Youth.discoveryBeforeWaiver
#print axioms MA.Youth53.Youth.motionsAfterWaiver
#print axioms MA.Youth53.Youth.perAdjournment
#print axioms MA.Youth53.Youth.extraReports
#print axioms MA.Youth53.Youth.noFindingGate
#print axioms MA.Youth53.Youth.ageOfCommitment
#print axioms MA.Youth53.Youth.delayedApprehension
#print axioms MA.Youth53.Youth.ageAtHousing
#print axioms MA.Youth53.Youth.fallbackDisposition
#print axioms MA.Youth53.Youth.evidenceCarveout
#print axioms MA.Youth53.Youth.nameOnly
#print axioms MA.Youth53.Youth.countsNotOccasions
#print axioms MA.Youth53.Youth.proceduralClassification
#print axioms MA.Youth53.Youth.finalReport
#print axioms MA.Youth53.Youth.supervisionIsOptional
#print axioms MA.Youth53.Youth.restitutionRouting
#print axioms MA.Youth53.Youth.clauseSpecificDefense
#print axioms MA.Youth53.Youth.pretrialConsent
#print axioms MA.Youth53.Youth.warrantReading
#print axioms MA.Youth53.Youth.separatePlace
#print axioms MA.Youth53.Youth.recommendationNotice
#print axioms MA.Youth53.Youth.murderSafekeeping
#print axioms MA.Youth53.Youth.diagnosticScope
#print axioms MA.Youth53.Youth.distinctFacilities
#print axioms MA.Youth53.Youth.schoolRecipients
#print axioms MA.Youth53.Youth.attendanceSteps
#print axioms MA.Youth53.Youth.executionSeparate
#print axioms MA.Youth53.Youth.jointReport
#print axioms MA.Youth53.Youth.restraintScope
#print axioms MA.Youth53.Youth.individualizedOrder
#print axioms MA.Youth53.Youth.localDefinitions
#print axioms MA.Youth53.Youth.compactScope
#print axioms MA.Youth53.Youth.broaderSeparation
#print axioms MA.Youth53.Youth.restorationLimits
#print axioms MA.Youth53.Youth.diversionNotRestoration
#print axioms MA.Youth53.Youth.separateVoices
#print axioms MA.Youth53.Youth.specialistPlacement
#print axioms MA.Youth53.Youth.referralDespiteRecency
#print axioms MA.Youth53.Youth.planException
#print axioms MA.Youth53.Youth.moreThanPhysical
#print axioms MA.Youth53.Youth.historyAlternatives
#print axioms MA.Youth53.Youth.staggeredReview
#print axioms MA.Youth53.Youth.sameCaregiver
#print axioms MA.Youth53.Youth.equalityCarveout
#print axioms MA.Youth53.Youth.transportGate
#print axioms MA.Youth53.Youth.twoConsents
#print axioms MA.Youth53.Youth.bondOptions
#print axioms MA.Youth53.Youth.hearingScope
#print axioms MA.Youth53.Youth.independentOpinion
#print axioms MA.Youth53.Youth.permissionSeparate
#print axioms MA.Youth53.Youth.seventhDay
#print axioms MA.Youth53.Youth.noticeNotAbuse
#print axioms MA.Youth53.Youth.independentGround
#print axioms MA.Youth53.Youth.maternalException
#print axioms MA.Youth53.Youth.constitutionalNarrowing
#print axioms MA.Youth53.Youth.findingsAge
#print axioms MA.Youth53.Youth.oneParent
#print axioms MA.Youth53.Youth.custodyOrHearing
#print axioms MA.Youth53.Youth.outsideMember
#print axioms MA.Youth53.Youth.prospectiveTransfer
#print axioms MA.Youth53.Youth.custodySymmetricDifference
#print axioms MA.Youth53.Youth.noReverseLoss
#print axioms MA.Youth53.Youth.courtMatrix
#print axioms MA.Youth53.Youth.groupingRisk
#print axioms MA.Youth53.Youth.beyondTwoFlags
#print axioms MA.Youth53.Youth.attendanceBoundary
#print axioms MA.Youth53.Youth.truantWitness
#print axioms MA.Youth53.Youth.writtenContinuation
#print axioms MA.Youth53.Youth.counselStages
#print axioms MA.Youth53.Youth.agreedDismissal
#print axioms MA.Youth53.Youth.runawayAlone
#print axioms MA.Youth53.Youth.restraintOverlap
#print axioms MA.Youth53.Youth.removeIsCompatible
#print axioms MA.Youth53.Youth.reviewsMatter
#print axioms MA.Youth53.Youth.birthdayCutoff
#print axioms MA.Youth53.Youth.filerMatters
#print axioms MA.Youth53.Youth.interlocutoryReview
#print axioms MA.Youth53.Youth.advocateOrTeam
#print axioms MA.Youth53.Youth.welfareRestoration
#print axioms MA.Youth53.Youth.rulemakingAfterSeverance
#print axioms MA.Youth53.Youth.remainingTargets
#print axioms MA.Youth53.Youth.oralCommunication
#print axioms MA.Youth53.Youth.accessBeyondTranslation
#print axioms MA.Youth53.Youth.recruitingNotDefense
#print axioms MA.Youth53.Youth.discriminationLists
#print axioms MA.Youth53.Youth.voluntaryPermanency
#print axioms MA.Youth53.Youth.povertyProxy
#print axioms MA.Youth53.Youth.parentInCustody
#print axioms MA.Youth53.Youth.earlyEvidence
#print axioms MA.Youth53.Youth.referralAlone
#print axioms MA.Youth53.Youth.orderNotRecommendation
#print axioms MA.Youth53.Youth.separateAttendance
#print axioms MA.Youth53.Youth.unsupportedAllegation
#print axioms MA.Youth53.Youth.allegationBoundary
#print axioms MA.Youth53.Youth.invalidRoute
#print axioms MA.Youth53.Youth.dangerOnlyWitness
#print axioms MA.Youth53.Youth.distinctionOfDischarge
#print axioms MA.Youth53.Youth.afterOffer
#print axioms MA.Youth53.Youth.terminationAsymmetry
#print axioms MA.Youth53.Youth.missedReviewIsNotDischarge
#print axioms MA.Youth53.Youth.ageAtEntry
#print axioms MA.Youth53.Youth.criminalUse
#print axioms MA.Youth53.Youth.laterPoliceNotice
#print axioms MA.Youth53.Youth.punitiveOnly
#print axioms MA.Youth53.Youth.closerChecks
#print axioms MA.Youth53.Youth.concurrentPurposes
#print axioms MA.Youth53.Youth.unavailableIsNotFailed
#print axioms MA.Youth53.Youth.benefitsWithoutGuardianship
#print axioms MA.Youth53.Youth.sevenYearsAfterAge
#print axioms MA.Youth53.Youth.attemptIsNotEscape
#print axioms MA.Youth53.Youth.emergencyOnly
#print axioms MA.Youth53.Youth.separatePassRemedies
#print axioms MA.Youth53.Youth.scopeBeforePlacement
#print axioms MA.Youth53.Youth.oneAgencySignature
#print axioms MA.Youth53.Youth.emergencyDisclosure
#print axioms MA.Youth53.Youth.writtenIsInsufficient
#print axioms MA.Youth53.Youth.partyDelay
#print axioms MA.Youth53.Youth.specializedOverlap
#print axioms MA.Youth53.Youth.decisionAndReceipt
#print axioms MA.Youth53.Youth.receiptClock
#print axioms MA.Youth53.Youth.separateAppealClocks
#print axioms MA.Youth53.Youth.alternativeEmergency
#print axioms MA.Youth53.Youth.dismissalStillAvailable
#print axioms MA.Youth53.Youth.dismissalChoiceLoss
#print axioms MA.Youth53.Youth.dismissalInvariance
#print axioms MA.Youth53.Youth.prematureVersion
#print axioms MA.Youth53.Youth.revisedPopulation
#print axioms MA.Youth53.Youth.unchangedPopulationChangedChoice
#print axioms MA.Youth53.Youth.purposeNotReferral
#print axioms MA.Youth53.Youth.placesOfNotice
#print axioms MA.Youth53.Youth.returnNeedsAgreement
