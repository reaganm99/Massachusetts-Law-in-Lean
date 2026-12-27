import Std
namespace MA.Campus51.Rights
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter3/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter3/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section193~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section30A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter7C/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section1F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section4B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter73/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section14D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section32A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section32B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section34A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section36E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section45B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section45C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter75/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151C/Section2

-- Student billing. O is affirmative addition, W is deduction on request.
-- Examine a single organization, underlying assessment, authorization and billing period.
def incidental (hours dollars : Nat) := decide (hours ≤ 25 ∧ dollars < 2500)
def agentCore (compensated lobbying contact writtenTechnicalOnly : Bool) :=
  compensated && lobbying && contact && !writtenTechnicalOnly
def group44 (hasAgent organized profit gift paidMember : Bool) (spent : Nat) :=
  !hasAgent && organized && decide (250 < spent) &&
    (profit || gift || paidMember || decide (2000 < spent))
--@ 18638 27278 | 立法游说附带性推定要求同一报告期时数至多二十五且报酬严格低于二千五百美元，仅应书面请求给技术答复另排除 | 时数金额取整数，推定可被反驳，未以推定失效直接推成受规管代理
theorem incidentalLimits :
    incidental 25 2499 = true ∧ incidental 26 2499 = false ∧ incidental 25 2500 = false ∧
    agentCore true true true true = false ∧ agentCore true true true false = true := by decide
--@ 18644 27278 19263 | 不雇两类代理的有组织立法支出在无利润、竞选捐款及成员报酬时须超过二千才越过第44节除外，否则一般线为二百五十 | 仅该节报告范围，年度款限法定用途，学生收费的组织交叉定义取从严范围，另有雇代理独立肢
theorem twoMoneyLimits (spent : Nat) (profit gift paidMember : Bool) :
    group44 false true profit gift paidMember spent = true ↔
    (if profit || gift || paidMember then 250 else 2000) < spent := by
  cases profit <;> cases gift <;> cases paidMember <;> simp [group44] <;> omega
def late44 (days : Nat) := 50 * min days 20 + 100 * (days - 20)
--@ 18644 | 第四十四节逾期日罚第二十一日起翻倍，累计首次超过一千美元恰在二十日后 | 未获减免，实际须申报且迟延天数已按送达或邮戳核定
theorem graduated (days : Nat) :
    1000 < late44 days ↔ 20 < days := by unfold late44; omega

def organization (publicStudents payersAdmitted controlled partisanDocument : Bool) :=
  publicStudents && payersAdmitted && controlled && !partisanDocument
def poll (sanctioned certified : Bool) (yes voters : Nat) :=
  sanctioned && certified && decide (yes ≤ voters ∧ voters < 2 * yes)
def coverage (studentOrg usesAgent independent44 official : Bool) :=
  studentOrg && (usesAgent || independent44) && !official
--@ 19263 27278 | 投票人过半而非全体在校生过半，获认可学联授权与认证均需成立，平票不足 | 同一正式公投，分母固定为参加表决者，弃权计法另核
theorem strictMajority (yes voters : Nat) (h : yes ≤ voters) :
    poll true true yes voters = true ↔ voters / 2 + 1 ≤ yes := by
  simp [poll]; omega
--@ 19263 27278 18644 | 会员向可免缴费缴纳者开放、学生掌控、章程无特定立场且非学生官方代表的团体可由无代理路线落入 | 已另证有组织年度专项开支二千零一美元，无利润捐款成员费；未指称任何现实社团
theorem coveredGroup :
    coverage (organization true true true false) false
      (group44 false true false false false 2001) false = true ∧
    coverage true true false true = false ∧ organization true false true false = false ∧
    poll true true 51 100 = true ∧ poll true true 50 100 = false ∧ poll true false 60 100 = false := by decide

inductive Form where
  | absent | optIn | optOut | mandatory
  deriving DecidableEq
def charge (form : Form) (base amount : Nat) (add waive : Bool) : Nat :=
  match form with
  | .absent => base
  | .optIn => if add then base + amount else base
  | .optOut => if waive then base else base + amount
  | .mandatory => base + amount
--@ 19263 27278 | 一笔账单上学生不作标记也不主动加款时，主动加入与勾选退出金额不同恰需正费额 | 第29节第一款，其他费用不变，金额未计资助折扣，未把两种非强制机制等同
theorem passiveStudent (base fee : Nat) :
    charge .optIn base fee false false ≠ charge .optOut base fee false false ↔ 0 < fee := by
  simp [charge]; omega
def display (f : Form) (separateItem voluntary nature endorsement addText boldBox bothTotals : Bool) :=
  separateItem && voluntary && nature && endorsement &&
  ((decide (f = .optIn) && addText) || (decide (f = .optOut) && boldBox && bothTotals))
--@ 19263 | 两类非强制款均须单列与揭示不代表董事会背书，退出型另有粗体勾选及含费不含费双总额 | endorsement还包括说明由学生团体要求列项；测试缺少总额及未说明主动加款的反例
theorem itemization :
    display .optIn true true true true true false false = true ∧
    display .optOut true true true true true true false = false ∧
    display .optOut true true true true false true true = true ∧
    display .optIn true true true true false true true = false := by decide

-- Positive duties only. The two booleans 'authorizedO' and 'authorizedW' denote
-- the legal characterization of the vote, not automatic inferences from its count.
def duties (o w : Bool) (f : Form) : Prop :=
  (o = true → f = .optIn) ∧ (w = true → f = .optOut)
def requiresW (broad authorizedO authorizedW : Bool) :=
  authorizedW || (broad && authorizedO)
--@ 19263 27278 27161 | 同一账项强制采用两种互斥表式才会使正面义务无解，形式冲突不以实际收款为前提 | 单一账项不可分，尚未加入一般不得列账命令，未决定法律位阶
theorem noJointForm (o w : Bool) :
    (¬∃ f, duties o w f) ↔ o = true ∧ w = true := by
  constructor
  · intro h
    cases o <;> cases w
    · exact (h ⟨.absent, by simp [duties]⟩).elim
    · exact (h ⟨.optOut, by simp [duties]⟩).elim
    · exact (h ⟨.optIn, by simp [duties]⟩).elim
    · exact ⟨rfl,rfl⟩
  · rintro ⟨rfl,rfl⟩ ⟨f,ho,hw⟩
    have eq := (ho rfl).symm.trans (hw rfl)
    contradiction
--@ 19263 27278 | 若公投明定主动加入且未批准退出型，冲突正好取决于第二十九节第二款是否把任何非强制授权都转为退出型 | 仅大学系统与满足双重组织资格及多数的同一项目，未把语义宽读当既定法
theorem ballotMeaning (broad : Bool) :
    (¬∃ f, duties true (requiresW broad true false) f) ↔ broad = true := by
  rw [noJointForm]; simp [requiresW]
--@ 19263 27278 | 仅授权退出型时，两条积极命令可共存，但未解决大学法一般不得列账条款 | 专指同一投票通过可免缴款，不以学生不动作推成主动加入
theorem onlyW :
    duties false (requiresW true false true) .optOut ∧
    duties false (requiresW false false true) .optOut ∧
    ¬duties true false .optOut := by simp [duties, requiresW]

-- If the other enactment's general assessment ban reaches this fee and
-- attaching its chosen mechanism counts as assessment, a single obligation
-- may still be impossible even where no second positive duty applies.
def pairRules (o w restrictO restrictW : Bool) (f : Form) : Prop :=
  duties o w f ∧ (restrictO = true → f ≠ .optIn) ∧
    (restrictW = true → f ≠ .optOut) ∧ f ≠ .mandatory
--@ 19263 27278 27161 | 纳入交叉列账禁令后，无解恰有三种来源：双重正命令、加入型被另一禁令覆盖或退出型被另一禁令覆盖 | restrict参数表示相应表式属于另一法禁止的评估且未获例外，仅作交叉适用假设
theorem fullMatrix (o w ro rw' : Bool) :
    (¬∃ f, pairRules o w ro rw' f) ↔
    (o = true ∧ w = true) ∨ (o = true ∧ ro = true) ∨ (w = true ∧ rw' = true) := by
  constructor
  · intro h
    cases o <;> cases w
    · exact (h ⟨.absent, by simp [pairRules,duties]⟩).elim
    · have hw : rw' = true := by
        cases rw' <;> simp
        exact h ⟨.optOut, by simp [pairRules,duties]⟩
      exact Or.inr (Or.inr ⟨rfl,hw⟩)
    · have ho : ro = true := by
        cases ro <;> simp
        exact h ⟨.optIn, by simp [pairRules,duties]⟩
      exact Or.inr (Or.inl ⟨rfl,ho⟩)
    · exact Or.inl ⟨rfl,rfl⟩
  · rintro cause ⟨f,h,hro,hrw,_⟩
    rcases cause with hboth | hfirst | hsecond
    · exact (noJointForm o w).2 hboth ⟨f,h⟩
    · exact hro hfirst.2 (h.1 hfirst.1)
    · exact hrw hsecond.2 (h.2 hsecond.1)
--@ 19263 27278 | 窄义公投加不把可选列项当征收时有加入型解，仅缩窄公投仍可能因交叉禁令无解 | 分别测试第29节b与c，不假定真实授权内容
theorem twoSwitches :
    pairRules true false false true .optIn ∧
    (¬∃ f, pairRules true false true true f) := by
  constructor
  · simp [pairRules,duties]
  · rw [fullMatrix]; simp

def mandatoryAllocation (target official : Bool) := target && !official
--@ 19263 27278 27161 27157 | 活动费原用途授权不能推翻禁止将强制活动费付给未获排除游说对象的专款限制 | 三节正式学生代表排除分别认定，未把合法公投等同于强制缴纳
theorem separateProhibition :
    mandatoryAllocation true false = true ∧ mandatoryAllocation true true = false ∧
    charge .mandatory 100 10 false true = 110 ∧ charge .optOut 100 10 false true = 100 := by decide

-- Section 18 in this snapshot has no billing paragraph (b).
def collectionByReference (paragraphLocated : Bool) (proposed : Form) : Option Form :=
  if paragraphLocated then some proposed else none
def coveredInsurance (full : Bool) (load fullLoad : Nat) :=
  full || decide (0 < fullLoad ∧ 3 * fullLoad ≤ 4 * load)
def requiredWaiver (current eligible : Bool) (priorMonths months : Nat) (documented : Bool) :=
  current && eligible && (decide (12 ≤ priorMonths) || (decide (6 ≤ months) && documented))
--@ 19240 27278 27161 19263 | 现行第18节为学生保险，不能凭其中豁免用语确定收费表式，另拟第29节第二款只作备选 | 第73章第1F节文本另有or异文，两处指针均未静默修正
theorem staleMethod :
    collectionByReference false .optIn = none ∧ collectionByReference false .optOut = none ∧
    collectionByReference true .optOut = some .optOut ∧ coveredInsurance false 9 12 = true := by decide
--@ 19240 27294 | 非全日制达到四分之三课程量进入保险门槛，学生保险费却排除于大学一般学生收费定义 | 课程量按学校统一单位计，不推出实际保险费可豁免
theorem loadBoundary (load total : Nat) (h : 0 < total) :
    coveredInsurance false load total = true ↔ (3*total+3)/4 ≤ load := by
  simp [coveredInsurance,h]; omega
--@ 19240 | 入机构计划资格前满一年与已满六月加经济负担证明两路分列，仅满一年现有参保不必然满足第一路 | MassHealth仍参保和资格持续，书面证明与其他要求另核，时间以完整月周年计
theorem separateClocks :
    requiredWaiver true true 5 12 false = false ∧ requiredWaiver true true 5 12 true = true ∧
    requiredWaiver true true 12 12 false = true ∧ requiredWaiver false true 12 13 true = false := by decide

-- Membership, oversight and allocation of power.
def inCarveout (date number : Nat) : Prop :=
  44 ≤ number ∧ number ≤ if date < 20251125 then 58 else 57
--@ 27274 21730 | 2025年11月25日第七十五章第一节外部引用范围只在第七C章第58节改变 | 仅节号归属，现第58节Agency列交通三单位，不能倒推出旧版大学实体义务
theorem changedReference (n : Nat) :
    (inCarveout 20251124 n ∧ ¬inCarveout 20251125 n) ↔ n = 58 := by
  simp [inCarveout]; omega
def procurement58 (transportAgency publicWorks immediate emergency designBuild : Bool) :=
  transportAgency && publicWorks && !(immediate || emergency || designBuild)
--@ 21730 27274 | 即使工程有技术服务需求，大学不因旧引项自动成为现行第58节机关，列名机关紧急项目另排除 | 只用第58节现定义和g项；紧急及立即书面决定等法定要件已分别核定，不作溯及
theorem procurementScope :
    procurement58 false true false false false = false ∧
    procurement58 true true false true false = false ∧ procurement58 true true false false false = true := by decide

def umassSeats (students secretary appointed : Nat) :=
  decide (students = 2 ∧ secretary = 1 ∧ appointed = 16)
def publicShare (principal members : Nat) := decide (3 * principal ≤ members)
def attendanceVacancy (academicRegular julAug : Nat) := decide (4 ≤ academicRegular - julAug)
def studentEnds (full satisfactory : Bool) := !full || !satisfactory
--@ 27293 19253 19289 | 大学系统十九有票席位与州立大学十一人董事会的州雇员三分之一上限分别容六与三人 | 高教系统主要雇员另有禁令；第二例不含社区学院无表决权联络人
theorem boardThresholds (p : Nat) :
    umassSeats 2 1 16 = true ∧
    (publicShare p (2+1+16) = true ↔ p ≤ 6) ∧
    (publicShare p 11 = true ↔ p ≤ 3) := by
  simp [publicShare,umassSeats]; omega
--@ 27293 19253 | 同一学年缺席四次常会若其中一次在七八月不触发此空缺，学生另有失去全时资格分支 | 公共大学与其他公校常会均剔除暑期两月，学生退出仅用大学系统标准
theorem summerAbsence :
    attendanceVacancy 4 1 = false ∧ attendanceVacancy 5 1 = true ∧
    studentEnds true false = true ∧ studentEnds false true = true := by decide

def fullMeeting (voting nonvoting : Nat) (openFull countAll : Bool) :=
  decide (9 ≤ voting + if openFull && countAll then nonvoting else 0)
--@ 27293 27328 | 三个无票学生仅可参加全体公开会，九人法定人数的两读只在不足九票席而总到会至少九人时分叉 | 两读分别计有表决权者或所有成员，未决开放会议法及现行细则，且非表决通过数
theorem quorumGap (v n : Nat) (openFull : Bool) :
    fullMeeting v n openFull true ≠ fullMeeting v n openFull false ↔
    openFull = true ∧ v < 9 ∧ 9 ≤ v+n := by
  cases openFull <;> simp [fullMeeting] <;> omega
--@ 27293 27328 | 六名有票加三名无票可令公开全会两读分叉，转入非公开环节不能继续靠三名无票者 | 仅条件算例，未推定有权转闭门或任意指定学生有票
theorem publicOnly :
    fullMeeting 6 3 true true = true ∧ fullMeeting 6 3 true false = false ∧
    fullMeeting 6 3 false true = false := by decide
def slate (size day : Nat) (distinct : Bool) :=
  decide (2 ≤ size ∧ size ≤ 5 ∧ day ≤ 60) && distinct
def ownChoice (elapsed : Nat) (timelyList : Bool) := decide (60 < elapsed) && !timelyList
--@ 27293 | 劳工席位来自不同工会的二至五人名单第六十日可交，逾期无合格名单方转选择分支 | 日序已折算；不判断已交瑕疵名单能否等同从未交付
theorem laborList :
    slate 2 60 true = true ∧ slate 6 60 true = false ∧ slate 2 61 true = false ∧
    ownChoice 60 false = false ∧ ownChoice 61 false = true ∧ ownChoice 61 true = false := by decide

inductive Act where
  | curriculum | regulation | meeting | sealChange | travel
  deriving DecidableEq
def delegable (officer appropriate : Bool) (act : Act) :=
  officer && appropriate && decide (act = .travel)
def travelAuthority (approved coordinated : Bool) := approved && coordinated
--@ 27327 27295 27307 27328 27340 27310 | 课程、规则、会议和改印章四项权限不能循第三A节委托；旅行政策不在四项内仍须采购协调 | 限五项列举，旅行委托其他限制另核，未断言大学必须设印
theorem retained :
    delegable true true .curriculum = false ∧ delegable true true .regulation = false ∧
    delegable true true .meeting = false ∧ delegable true true .sealChange = false ∧
    delegable true true .travel = true ∧ travelAuthority true false = false := by decide
def stateDelegate (regulation tuition activity meeting : Bool) :=
  !(regulation || tuition || activity || meeting)
--@ 27144 27156 27157 27158 27153 | 州立大学采纳规则、定学费、活动费及会议权限另属不得委托清单，旅行仍需协调 | 只测试第一A至C节和采纳规则，第1D节等其他事件未断言可委托
theorem stateList :
    stateDelegate true false false false = false ∧ stateDelegate false true false false = false ∧
    stateDelegate false false true false = false ∧ stateDelegate false false false true = false ∧
    travelAuthority true false = false := by decide
def executivePurpose (tenure honorary : Bool) := tenure || honorary
def filedRules (published senateClerk : Bool) := published && senateClerk
--@ 27307 27328 27144 | 大学董事会向参议院书记备案后转送不同于州立大学直接备案；闭会增列事由不能替代规则公布 | 第三十A章旧引项效力未决，荣誉学位及终身教职仅核明列事由，不肯定实际会议合规
theorem publication :
    executivePurpose true false = true ∧ executivePurpose false true = true ∧
    filedRules false true = false ∧ filedRules true false = false ∧ filedRules true true = true := by decide

def branchAllowed (bankBoard bankCommissioner : Bool) := bankBoard || bankCommissioner
def terms (council trustees : Nat) (chosen : Nat) : Prop :=
  chosen = council ∧ chosen = trustees
--@ 27306 19262 27160 19289 | 若总法与校园特授权均适用且租约同一具体条款须同时符合两机关决定，则存在共同条款恰须两决定相等 | 只论确定且不可分的条款；专门法优先、机关协同及是否出租另核，银行须有批准
theorem branchTerms (general specific : Nat) :
    (∃ n, terms general specific n) ↔ general = specific := by
  constructor
  · rintro ⟨_,a,b⟩; exact a.symm.trans b
  · intro h; exact ⟨general,rfl,h⟩
--@ 27306 19262 27160 | 银行监管机关之一批准并不消除董事会与高教委员会对同一租金决定不一致 | 纯假设币额，仅公共高校三项并读，不主张存在真实争议
theorem rentConflict :
    branchAllowed true false = true ∧ ¬∃ n, terms 10 11 n := by
  refine ⟨rfl,?_⟩; rw [branchTerms]; decide

def votingShare (institutional total : Nat) : Prop := 2*institutional < total
def staffService (foundation allTime : Nat) : Prop := 4*foundation ≤ allTime
--@ 19273 27293 | 受认证基金会管理机构不容校方占一半有票席位，借用人员工时恰四分之一却不被时数上限排除 | 基金会资格与董事会准予免费使用已核，校方指受托人与雇员去重，不能套大学本会比例
theorem foundation :
    ¬votingShare 5 10 ∧ votingShare 4 10 ∧ staffService 10 40 ∧ ¬staffService 11 40 ∧
    publicShare 5 19 = true := by unfold votingShare staffService; decide
def uncertifiedName (fundraising written asTitle : Bool) :=
  !asTitle && (!fundraising || written)
--@ 19273 | 未认证基金获书面许可可为募款使用校名，并不同时获准把校名嵌入法人名 | 仅本节限制，董事会认证已撤销同样适用
theorem titleUse :
    uncertifiedName true true false = true ∧ uncertifiedName true true true = false ∧
    uncertifiedName true false false = false := by decide

def debt (approvedBudget principal : Nat) : Prop := 100 * principal ≤ 8 * approvedBudget
def facility (requested signed : Bool) (elapsed : Nat) :=
  requested && signed && decide (elapsed ≤ 365)
--@ 27295 | 单笔流动资金授信本金以年初核定预算百分之八为限，年中追加不能提高该限额 | 预算按董事会核定且排除本财年调整，单笔限额，不推出允许拆分
theorem debtBound (base amount : Nat) :
    debt base amount ↔ amount ≤ (2*base)/25 := by unfold debt; omega
--@ 27295 | 还清期限从额度关闭交易日计算，后提款不重置三百六十五日，批准另须董事会授权请求及书面同意 | closing按授信交易成立日输入，非销户日，未测另行十个工作日抄送
theorem closingDate :
    facility true true 365 = true ∧ facility true true 366 = false ∧
    facility false true 314 = false ∧ facility true false 314 = false := by decide

-- Access to study, fees and eligibility. Rate entitlement is not identical to domicile.
def medResidence (own family : Nat) := decide (7 ≤ own ∨ 7 ≤ family)
def stationed (member massOrders : Bool) := member && massOrders
def classification (differential military decisive : Bool) (own family : Nat) (inState : Bool) : Prop :=
  (military = true → inState = true) ∧
  (differential = true → medResidence own family = true → inState = true) ∧
  (differential = true → decisive = true → inState = true → medResidence own family = true)
--@ 27316 27315 19243 19289 | 医学院学费确分州内外时，军人法定州内分类与七年居住标准只有在同一分类、七年排他且两支均不足时才会无解 | 成员奉令驻州、同一录取日和单一分类假设，不将收费上限、身份与居籍混为一词，另核联邦法
theorem statusConflict (diff mil exclusiveRule : Bool) (own family : Nat) :
    (¬∃ inState, classification diff mil exclusiveRule own family inState) ↔
    diff = true ∧ mil = true ∧ exclusiveRule = true ∧ own < 7 ∧ family < 7 := by
  by_cases h : 7 ≤ own ∨ 7 ≤ family
  · have existsTrue : ∃ v, classification diff mil exclusiveRule own family v :=
      ⟨true,by simp [classification,medResidence,h]⟩
    simp [existsTrue]; omega
  · have a : own < 7 := by omega
    have b : family < 7 := by omega
    cases diff <;> cases mil <;> cases exclusiveRule <;>
      simp [classification,medResidence,h,a,b]
def rateDue (ordinary resident : Nat) (benefit : Bool) :=
  if benefit then min ordinary resident else ordinary
--@ 27316 19243 27294 | 七年居住测试与军人州内待遇可分栏，原居住测试不通过仍能给较低费率 | 仅协调路径，假定州内身份已另依法确认，不能只降费就推论身份登记也完成
theorem splitRate :
    medResidence 1 2 = false ∧ stationed true true = true ∧
    classification true true false 1 2 true ∧ rateDue 20 12 true = 12 ∧ medResidence 1 7 = true := by
  unfold classification; decide
def protection (event continuous residentAccepted child : Bool) :=
  event && (residentAccepted || (child && continuous))
--@ 19243 | 奉调等事件后未独立子女的持续就读可独立保留分类，配偶的对应文字还要录取后居州 | 已合法取得初始州内身份，event为适用角色列明事由，只比较不因该事由丧失
theorem childRoute (event enrolled resident : Bool) :
    protection event enrolled resident true ≠ protection event enrolled resident false ↔
    event = true ∧ enrolled = true ∧ resident = false := by
  cases event <;> cases enrolled <;> cases resident <;> decide

def universityAward (worthy need : Bool) (yearsBeforeEntry yearOfAward : Nat) :=
  worthy && need && decide (4 ≤ yearsBeforeEntry ∧ 1 ≤ yearOfAward ∧ yearOfAward ≤ 4)
def graduateAward (worthy need : Bool) (yearsBeforeAward yearOfAward : Nat) :=
  worthy && need && decide (4 ≤ yearsBeforeAward ∧ 1 ≤ yearOfAward ∧ yearOfAward ≤ 5)
--@ 27313 19237 | 大学奖学金与高教委员会研究生奖虽均见四年，观察点不同且第五受助年仅后者未超期 | 同一合格需要者，分别核入学前及获奖前连续居住，只测必要条件，不作叠领推断
theorem yearsAndDates :
    universityAward true true 3 1 = false ∧ graduateAward true true 4 1 = true ∧
    universityAward true true 4 5 = false ∧ graduateAward true true 4 5 = true := by decide
def herter (grade count : Nat) (selected finished pursues : Bool) :=
  selected && finished && pursues && decide ((grade = 10 ∨ grade = 11) ∧ count ≤ 25)
def fellowship (awards months employed total : Nat) (supervised staff : Bool) :=
  supervised && staff && decide (awards ≤ 5 ∧ months ≤ 12 ∧ total < 2*employed)
--@ 27314 19237 | 议会研究员每年五席与工作周过半同时约束，Herter二十五席高中选拔另到实际入学才付款 | 限席数含本人、服务工时不超过整周，未省略提案和评审，未把保证当即付
theorem grants :
    fellowship 5 12 20 40 true true = false ∧ fellowship 5 12 21 40 true true = true ∧
    fellowship 6 12 21 40 true true = false ∧ herter 11 25 true true false = false ∧
    herter 10 25 true true true = true := by decide

def charges (tuition generalFees : Nat) := tuition + generalFees
def majorityTuition (tuition fees : Nat) := decide (charges tuition fees < 2*tuition)
def creditGate (established : Nat) (fullyFunded approved : Bool) :=
  decide (established < 20160701) || fullyFunded || approved
--@ 27294 | 排除住宿、膳食、特定课程项目活动与学生保险后，学费须严格高于其余一般费之和 | 一般收费中仅两类且互斥，不计之后对个别学生的减免
theorem tuitionShare (t f : Nat) : majorityTuition t f = true ↔ f < t := by
  simp [majorityTuition,charges]; omega
--@ 27294 19237 | 法定减免在2016年7月1日起新设须有完全配套拨款或董事会批准，不能只看学生获奖资格 | 限第1B节列入的减免，按设立日而非领款日，不宣称既有每种奖项均自动抵扣
theorem appropriation :
    creditGate 20160630 false false = true ∧ creditGate 20160701 false false = false ∧
    creditGate 20160701 true false = true ∧ creditGate 20160701 false true = true := by decide
def yearlyState (vaFixed : Bool) (tuition roomBoard : Nat) :=
  (vaFixed || decide (100 ≤ tuition)) && decide (420 ≤ roomBoard)
--@ 27156 19289 27294 | 州立大学适用退伍军人机关定价例外可去掉学费百元线，不自动拿掉食宿年费下限，大学系统收费结构另算 | 仅设宿舍餐厅且实际适用食宿支出，按正文金额，未判合理性或实际费率
theorem housingFloor :
    yearlyState true 90 420 = true ∧ yearlyState true 90 419 = false ∧
    yearlyState false 90 420 = false ∧ majorityTuition 90 80 = true := by decide

def officerAdmit (regular commuting recommended exam : Bool) :=
  regular && commuting && recommended && exam
def officerSalary (enrolledGood : Bool) (credits hours : Nat) (vacation : Bool) :=
  enrolledGood && decide (credits = 16 ∧ hours = 24) && vacation
--@ 27163 27155 19289 | 州立大学警消四年学位录取、在读州付学费与地方雇主三十二周工资另有门槛 | 仅普通州立大学，十六学时二十四工时按字面恰值，假期常规轮值及毕业后等年服务协议另核
theorem firefighter :
    officerAdmit true true true true = true ∧ officerSalary true 16 23 true = false ∧
    officerSalary true 16 24 false = false ∧ officerSalary true 16 24 true = true := by decide
def exemption30 (resident prescribed equivalent developmental visionAlone : Bool) :=
  resident && (prescribed || equivalent) && developmental && !visionAlone
def accommodations (prescribed equivalent developmental : Bool) :=
  (prescribed || equivalent) && developmental
def refuseBlind (covered blindCause : Bool) := covered && blindCause
--@ 19265 27295 27293 35608 | 仅视障不触发第三十节标准化考试豁免并不授权因失明拒绝，大学录取标准还须照顾法定发展障碍 | 学校符合第151C章，考试路径限州居民，照顾不当然等于免试
theorem differentProtections :
    exemption30 true true false false true = false ∧ refuseBlind true true = true ∧
    accommodations false true true = true ∧ exemption30 false false true true false = false := by decide
--@ 19265 19259 35608 | 盲人教学职位与学生招生分别受保护，视力情形之外另有经诊断发展障碍仍可满足考试路径 | 第25节限公立高校教师职位和因果，未扩大到一切岗位
theorem employmentScope :
    refuseBlind true true = true ∧ refuseBlind false true = false ∧
    exemption30 true false true true false = true ∧ exemption30 true false false true false = false := by decide
inductive Course where
  | noDecision | forCredit | audit
  deriving DecidableEq
def course (selected prerequisites auditPolicy : Bool) : Course :=
  if !selected then .noDecision else if prerequisites then .forCredit else
    if auditPolicy then .audit else .noDecision
def dual (qualified publicSchool acceptedPrivateCredit : Bool) :=
  qualified && (publicSchool || acceptedPrivateCredit)
--@ 19266 19275 19265 | 重度发展障碍非学籍项目免一般入学条件不必然取得课程学分，私校高中双修又受该校毕业学分裁量 | 前者限已入选的有学分本科课，旁听按校规，后者仅高中学分，未推导优先录取
theorem academicCredit :
    course true false true = .audit ∧ course true true true = .forCredit ∧
    course false true true = .noDecision ∧ dual true false false = false ∧ dual true true false = true := by decide

def collegeConstitutions (us mass : Bool) := us && mass
def nonresident (paid : Bool) := paid
def teacherSchool (localMandate agreed : Bool) := !localMandate || agreed
--@ 27164 27171 27173 27155 | 州立大学可收已缴费外州生并可为本州居民增设课程，但两部宪法必修并非二选一 | 仅第六节外州缴费路线与第八节增设权限，未断言收费后必须录取
theorem bothConstitutions :
    nonresident true = true ∧ collegeConstitutions true false = false ∧
    collegeConstitutions false true = false ∧ collegeConstitutions true true = true := by decide
--@ 27165 27144 27162 27295 | 教师实习校协议中波士顿为可选、菲奇堡等为应签；文理学院农业教学另有明确授权 | 限列名实习学校情境，未据大学系统农业专属目的排除第73章个别授权，也未核机构迁移
theorem localAgreement :
    teacherSchool false false = true ∧ teacherSchool true false = false ∧
    teacherSchool true true = true := by decide
def doctoral (higher umass partner : Bool) := higher && umass && partner
--@ 27295 27144 | 联合博士项目需要高教董事会、大学董事会及合作州立大学董事会三方批准 | 仅联合授予分支，其他权限与学科计划另核
theorem pairedDoctorate :
    doctoral true true false = false ∧ doctoral false true true = false ∧
    doctoral true false true = false ∧ doctoral true true true = true := by decide

def missedService (enrolled unable covered : Bool) := enrolled && unable && covered
def equivalent (returns unavailable replaces equalCredit : Bool) :=
  !(returns && unavailable) || (replaces && equalCredit)
def excludedTime (qualifying critical determined : Bool) := qualifying && critical && determined
--@ 19281 19282 19289 | 服役致无法结课可选择全额退费退出或无罚补修，返校时原课停开须提供等值替课，累计离校排除另核 | 两节服役定义不同，covered分别外给，累计排除限法定任务及副官认定，未直接计算联邦复学资格
theorem uniformed :
    missedService true true true = true ∧ equivalent true true true false = false ∧
    equivalent true true true true = true ∧ excludedTime true true false = false := by decide
def recruiting (sameInfo sameOpportunity : Bool) := sameInfo && sameOpportunity
--@ 19274 19289 19282 | 公立高校给予军方相同招募场地机会仍不能替代相同学生信息要求，也不能代替个人复学保护 | 只比较已给非军方招募者的范围，不推出披露额外信息
theorem equalAccess :
    recruiting false true = false ∧ recruiting true false = false ∧ recruiting true true = true := by decide

def staffRange (dean head : Bool) (lo hi actual : Nat) :=
  dean || head || (lo ≤ actual && actual ≤ hi)
--@ 27317 27315 | 医学院一般专业人员薪级上下界均可取，系主任可另定 | 限董事会所聘专业人员，非一般雇员，未推论须超出薪级
theorem salaryBounds (lo hi : Nat) (h : lo ≤ hi) :
    staffRange false false lo hi lo = true ∧ staffRange false false lo hi hi = true ∧
    staffRange false false lo hi (hi+1) = false ∧ staffRange false true lo hi (hi+1) = true := by
  simp [staffRange,h]
def medBudget (detailed separateBudget separateForecasts : Bool) :=
  detailed && separateBudget && separateForecasts
--@ 27318 27343 | 一般详列预算与医学院分列估算所附预算及分列年度预测同时适用，详细程度不替代分列 | 仅查三项要求，未判定第29章报送程序
theorem forecasts :
    medBudget true true false = false ∧ medBudget true false true = false ∧
    medBudget true true true = true := by decide
def giftLimits (donated used receivedUnder8 compatible : Bool) :=
  donated && used && (!receivedUnder8 || compatible)
--@ 27319 | 接受符合第113章第8节的遗赠并完成符合用途的使用后，违反赠与条件仍不能据此处置遗体 | used 限法定用途，compatible 表示不违任何适用遗赠条件，不判定其他程序或第8节外的赠与效力
theorem giftOverrides :
    giftLimits true true true false = false ∧ giftLimits true true true true = true ∧
    giftLimits false true true true = false := by decide

def agencyTrigger (police maCharity approved findsOther : Bool) :=
  (police || (maCharity && approved)) && !findsOther
def reportDestinations (da designee others : Bool) := (da || designee) && others
--@ 27320 | 医学院在法定标的送交后区分警察与州内法人慈善机构，校方认定与执法无关即阻却，报告可送检方指定人且须兼顾其他法定收件人 | 仅行政职责，不涉及任何操作流程，未判定拨款
theorem agency :
    agencyTrigger true false false false = true ∧ agencyTrigger false true false false = false ∧
    agencyTrigger false true true false = true ∧ agencyTrigger true true true true = false ∧
    reportDestinations false true true = true ∧ reportDestinations true true false = false := by decide
def financeApproval (express reasonedInTime : Bool) (daysSinceReceipt : Nat) :=
  express || (30 < daysSinceReceipt && !reasonedInTime)
def medAgreement (hospital mission bothFiled : Bool) (daysSinceFiling : Nat) (finance : Bool) :=
  (hospital || mission) && bothFiled && 30 ≤ daysSinceFiling && finance
--@ 27321 | 备案提前量从两处均已报送算起，默示批准另从财政主管收到材料后审查期届满算，先满备案期可仍不能签约 | 日数为期间内对应编号日，30日尚在审查中，31代表届满后；材料完整、尚无明示批准，未处理休假日及送达争议
theorem filingGap (f r : Nat) (hf : 30 ≤ f) (hr : r ≤ 30) :
    medAgreement true false true f (financeApproval false false r) = false ∧
    medAgreement true false true f (financeApproval true false r) = true := by
  simp [medAgreement,financeApproval,hf,Nat.not_lt.mpr hr]
--@ 27321 | 即便明批也不能省略双报送或缩短提前量，逾期无合格书面否决才进入默批支路 | 仅同一交易的签约前提，否决指按时发给董事会且附理由，审批条件另已满足；未外推一般豁免
theorem authorization :
    medAgreement true false false 31 true = false ∧ medAgreement false true true 29 true = false ∧
    medAgreement false true true 31 (financeApproval false false 31) = true ∧
    medAgreement true true true 31 (financeApproval false true 31) = false ∧
    medAgreement false false true 31 true = false := by decide
def serviceClause (admission years : Nat) (inMA eligible : Bool) :=
  admission < 1995 || (4 ≤ years && inMA && eligible)
def loanTimeline (internship residency : Bool) := (internship, internship && residency)
--@ 27322 | 1995学年入学即纳入最低四年州内合格服务条款，三个条件缺一不合 | 限法定学习合同的最低服务条款，1995年前只表示该门槛未触发，不解读其他合同
theorem minimumService :
    serviceClause 1994 0 false false = true ∧ serviceClause 1995 3 true true = false ∧
    serviceClause 1995 4 false true = false ∧ serviceClause 1995 4 true false = false ∧
    serviceClause 1995 4 true true = true := by decide
--@ 27322 | 实习完成而住院培训未结束是已起息但不能强制偿还或服务的精确窗口 | 假定两项均必修、无替代服务、正数差额；第二分量只表示法定提前追偿障碍消失，年息百分之八，复利和分期未定
theorem interestGap (i r : Bool) :
    loanTimeline i r = (true,false) ↔ i = true ∧ r = false := by
  cases i <;> cases r <;> decide

def training (deployment nonDeployment livedConsult : Bool) :=
  deployment && nonDeployment && livedConsult
--@ 27323 | 同时教授部署与非部署症状仍欠有亲历者咨询，单查授课主题会漏掉开发程序 | 面向持证心理健康专业人员的继续教育，已满足其余内容、咨询对象，未判断具体课程
theorem curriculum :
    training true true false = false ∧ training true false true = false ∧
    training false true true = false ∧ training true true true = true := by decide
def clinicalSeat (quota : Nat) (assigned assets affiliation elected : Bool) :=
  2 ≤ quota && assigned && assets && affiliation && elected
--@ 27333 27293 | 校长受托任命资产受让关联机构至少两名董事时可选本校区民选学生代表，席位数不等于公司董事总数 | 限伍斯特校区，任命责任来自协议或立法，§1A 当选资格另核，未添当年度表决权条件
theorem clinicalTrustee :
    clinicalSeat 1 true true true true = false ∧ clinicalSeat 2 true true true true = true ∧
    clinicalSeat 2 true true false true = false ∧ clinicalSeat 2 true true true false = false := by decide

def routeFine (coveredFee rec32 revolving scholarship useForAid : Bool) :=
  (!coveredFee || revolving) && (!rec32 || (scholarship && useForAid))
--@ 27293 27311 | 同笔第32A节回收的停车罚款若也属第1A节所定费，机械并行要求资金同时满足周转与奖学金信托分类，并限奖学金用途 | 单一结算时点、同一款项，未先用优先条款；未断定两类账户互斥或该款当然属于两者
theorem doubleBook (r s u : Bool) :
    routeFine true true r s u = true ↔ r = true ∧ s = true ∧ u = true := by
  cases r <;> cases s <;> cases u <;> decide
--@ 27293 27311 | 若禁止双重分类且不许分阶段转入，同一款两义务并行无解；放松账户互斥时有满足解 | 解释压力测试，未证实际会计规则如此；不计第32A节优先或先收后转
theorem ledgerClash (r s u : Bool) (h : ¬ (r = true ∧ s = true)) :
    routeFine true true r s u = false ∧ routeFine true true true true true = true := by
  cases r <;> cases s <;> cases u <;> simp_all [routeFine]
def specialRouting (fee recovered r s aid : Bool) :=
  if recovered then s && aid else !fee || r
--@ 27311 27293 27154 | 依两体系交通专款的优先保留语句，特定回收款进奖学金而普通费仍须周转，能化解互斥设定 | 仅示范以特别条款覆盖冲突部分的读法；州立系统另经该系统董事会，未把其款项并入大学
theorem narrowPriority :
    specialRouting true true false true true = true ∧
    specialRouting true true true false true = false ∧
    specialRouting true false false true true = false := by decide
def officerGate (civil fullTime certified : Bool) :=
  !civil && (!fullTime || certified)
--@ 27311 27154 27293 | 两类校园交通授权均不含民事送达，大学全职任命还须先有第6E章认证 | 限物业内交通执法、适格雇员及任命指挥已满足；非全职或另一体系不能反推免于认证
theorem civilServiceBar (c : Bool) :
    officerGate true true c = false ∧ officerGate false true c = c := by
  cases c <;> decide
def aidRequest (agreement policeAction shortResources : Bool) :=
  agreement && policeAction && shortResources
def visiting (available amount months : Nat) :=
  amount ≤ available && amount ≤ 25000 && months ≤ 12
--@ 27312 27311 | 同号第32B节互援协议中资源不足且需要警务行动是所列支援条件，不能套用访问讲席年度二万五千美元及一年任期限制 | 分别为2014年与1972年成法，限邻州合格城市、指定区域及权限内，月数按整月，不推定豁免任职认证
theorem twinEnactments :
    aidRequest true true false = false ∧ aidRequest true true true = true ∧
    visiting 30000 25001 12 = false ∧ visiting 25000 25000 12 = true ∧
    visiting 25000 24000 13 = false ∧ visiting 23000 24000 12 = false := by decide

def directPurchase (umass named : Bool) (amount : Nat) :=
  named || amount ≤ (if umass then 100000 else 500)
--@ 27151 27280 | 非列名采购可独立办理的金额差恰为五百美元以上至十万美元，含上限 | 以整美元总价计，仅本两节授权，未比较采购法其他授权、禁令或拆单
theorem purchasingGap (n : Nat) :
    (directPurchase true false n = true ∧ directPurchase false false n = false) ↔
    (500 < n ∧ n ≤ 100000) := by
  simp [directPurchase]; omega
def bidGate (practical competitive : Bool) := !practical || competitive
--@ 27151 27280 | 属列名项目时金额上限不适用，可行时仍应竞争采购 | 州立系统另要求现代采购方法及邀请投标，大学要求竞争投标；不判定具体可行性及邀请成效
theorem listedGoods (u : Bool) (n : Nat) :
    directPurchase u true n = true ∧ bidGate true false = false ∧
    bidGate false false = true := by simp [directPurchase,bidGate]

def leave (years halfYears salaryHalfUnits pledged : Nat) (written endorsement : Bool) :=
  6 ≤ years && ((halfYears == 2 && salaryHalfUnits == 1) ||
    (halfYears == 1 && salaryHalfUnits == 2)) && pledged == 2 * halfYears && written && endorsement
def refundTrigger (service promised : Nat) (excused : Bool) := service < promised && !excused
--@ 27167 | 六年届满，一年半薪与半年全薪分别要求承诺返岗两年和一年；未满期有董事会免除分支 | 年数从任教起或前次实际或未递延本应结束日依法计，书面推荐及事先协议必需，半年度为服务单位，未计算歧义退款公式
theorem studyLeave :
    leave 6 2 1 4 true true = true ∧ leave 6 1 2 2 true true = true ∧
    leave 5 2 1 4 true true = false ∧ leave 6 1 2 1 true true = false ∧
    refundTrigger 1 2 false = true ∧ refundTrigger 1 2 true = false := by decide
def removal (years : Nat) (reelected cause written asks full answer : Bool) (notice : Nat) :=
  !(3 ≤ years && reelected) || (cause && written && (!asks || (full && answer && 30 ≤ notice)))
--@ 27168 27152 | 州立教师连任达到三学年后即使董事会有人事权，要求听证时提前书面通知第29日与第30日分界，不申请也须有正当理由及书面列明 | years 指再任前连续三个学年，董事会完整听证在免职前、允许本人或代理人答辩；未触发不表示可以解雇
theorem hearingWindow :
    removal 3 true true true true true true 29 = false ∧
    removal 3 true true true true true true 30 = true ∧
    removal 3 true true false false false false 0 = false ∧
    removal 3 true true true false false false 0 = true := by decide
def publicTenure (published cause hearing judicial : Bool) :=
  published && cause && hearing && judicial
--@ 27281 27300 27168 | 大学雇员免普通文官法不消灭公开教师任期政策、正当事由、解聘听证和司法复审要求 | 区分第73章个别教师程序与第75章政策内容，不移植三年或三十日
theorem judicialReview :
    publicTenure true true true false = false ∧ publicTenure true true true true = true ∧
    publicTenure false true true true = false := by decide
def exceptionPay (total exempt : Nat) (professor : Bool) :=
  professor && 100 * exempt ≤ total
--@ 27152 | 州立系统教授级以上教职例外人数按合并基数，99人不能给一名，100人才能给一名 | 限学术院长及专业教学人员，人数含拟批准者，未认定一般专业人员类别可规避限制
theorem salaryQuota (n : Nat) :
    exceptionPay n 1 true = true ↔ 100 ≤ n := by simp [exceptionPay]
def payReadings (generalIndependent : Bool) (medicalInRange : Bool) :=
  (generalIndependent && !medicalInRange, medicalInRange)
--@ 27281 27317 | 大学一般薪级自主与医学院范围要求只在把自主误读成特定超幅选择也必然有效时出现对立 | 比较一般授权能否支撑超幅与医学院规则是否满足；假定同一法定薪级、普通非院长非系主任、无特别优先，未判定一般薪级所指或废止
theorem payDiverges :
    payReadings true false = (true,false) ∧ staffRange false false 1 2 3 = false ∧
    staffRange false true 1 2 3 = true := by decide

def annualBooks (annual monthly web plain : Bool) := annual && monthly && web && plain
def universityReport (publicCopy governor secretary legislature : Bool) :=
  publicCopy && governor && secretary && legislature
--@ 27275 27293 27286 27148 | 大学年财报与按月送会计长之外，尚有网页全文及通俗摘要，大学年度公开报告又须送州务卿 | 政府两方收齐年度收支报表为 annual，州立系统有相同月报与年报基本项，未说两类报告绝不能合一
theorem website :
    annualBooks true true true false = false ∧ annualBooks true true true true = true ∧
    universityReport true true false true = false ∧ universityReport true true true true = true := by decide
def trustSpending (ended freeBalance original general : Bool) :=
  if ended && freeBalance then general else original
--@ 27149 27277 27145 27342 | 同类自给项目存续期按信托目的开支，结束后无约束余额转一般目的，两个体系均在州审计范围 | 限两章一般项目并已按董事会指示，非专项资金，州审计频率由审计员决定，未从有约束余额推论可支取
theorem residual :
    trustSpending false true false true = false ∧ trustSpending true true false true = true ∧
    trustSpending true true true false = false := by decide
def budgetDirection (umass governor legislature education : Bool) :=
  governor && legislature && (!umass || education)
def assignFunds (trustees officer designated : Bool) := trustees || (officer && designated)
--@ 27146 27343 27147 27344 | 两体系预算格式指示主体不同，年度拨款后的调配指示可由各自获指定主管作出 | 各指示均已作出，调配限核拨内账户间调转，未纳入预支与会计凭证条件
theorem allocation :
    budgetDirection true true true false = false ∧ budgetDirection false true true false = true ∧
    assignFunds false true false = false ∧ assignFunds false true true = true := by decide
def premises (owned used occupied : Bool) := owned && (used || occupied)
def bondCompliance (issued fidelity amount : Bool) := issued && fidelity && amount
--@ 27279 27345 27166 | 州有大学在用建筑的维修义务、纪念建筑保险选择权、州立校长履职保证并不互替 | 仅第12节财产支路及第73章第4节保证金，假定纪念堂由州持有且在用、金额已指定，保险本身不算履职担保
theorem insuredOnly :
    premises true true false = true ∧ bondCompliance false true true = false ∧
    bondCompliance true true true = true := by decide

def ipHook (sponsored nonLibrary other : Bool) := sponsored || nonLibrary || other
def foundationWork (authorized interferes : Bool) := authorized && !interferes
--@ 27282 27284 | 仅用图书馆不足以满足第14A节设施路径，另有资助协议则可能适用；基金会活动仍受妨碍正常校务认定限制 | 限适格成果及人员，other含经费设备材料或时间；未将图书馆排除移植第14C节，未认定知识产权归属
theorem libraryOnly :
    ipHook false false false = false ∧ ipHook true false false = true ∧
    ipHook false false true = true ∧ foundationWork true true = false := by decide
def council (community alumni students recommendation : Bool) :=
  community && alumni && students && recommendation
def extensionPolicy (present yes : Nat) :=
  8 ≤ present && yes ≤ present && present ≤ 14 && 2*14 ≤ 3*yes
--@ 27283 27285 | 一般校区委员会要有学生代表性及校区负责人推荐，另设推广监督会十四席时八人出席可达法定人数却不足修订政策 | 限十四席全满、三分之二按全体、秘书无票且不另占席，两个机构分开
theorem extensionVote :
    council true true false true = false ∧ council true true true false = false ∧
    extensionPolicy 8 8 = false ∧ extensionPolicy 14 9 = false ∧ extensionPolicy 10 10 = true := by decide

def intelligible (sent clear voluntary : Bool) := sent && clear && voluntary
def caseRelease (stripped discloses : Bool) := stripped && !discloses
--@ 27287 | 机构转交收养研究邀请仍须由中心以清楚语句告知无参加义务，匿名案例发表须区分清除标识与继续保密 | 限本条指定受保护来源和案例研究，去除标识后仍再识别的风险外给，未认定参加同意或聚合资料全部可公开
theorem adoption :
    intelligible true true false = false ∧ intelligible true true true = true ∧
    caseRelease true true = false ∧ caseRelease true false = true := by decide
def stationStaff (director chemist helpers equipment : Bool) :=
  director && chemist && helpers && equipment
def annualRate (tested approvedRate requested : Nat) :=
  requested = 0 ∨ requested = tested * approvedRate
--@ 27288 27289 27290 27291 27297 | 站点应有主任、化学师及必要支持，法定两类检测费均可不收，若按统一年度单价全收则总额相加 | 仅人事与法定收费算术，两类分别定价，整单位、不推论只能全免或全收
theorem rateArithmetic (n m p q : Nat) :
    stationStaff true false true true = false ∧ annualRate n p 0 ∧
    annualRate m q (m*q) ∧ n*p + m*q = m*q + n*p := by
  exact ⟨rfl,Or.inl rfl,Or.inr rfl,Nat.add_comm _ _⟩
def dispatch (following resident newspaper request : Bool) :=
  !following && (resident || newspaper) && request
--@ 27292 27290 | 普通站点研究公告的依请求分送覆盖州内居民或报纸，紧随条文例外与主动出版分开 | following为可能的后节例外输入，未认定其指向，未认定无请求即无需出版
theorem stationBulletin :
    dispatch false false true true = true ∧ dispatch false true false false = false ∧
    dispatch true true true true = false := by decide
def farms (farm labor stations : Bool) := farm && labor && stations
--@ 27298 27299 | 维持试验农场及示范站不能替代章程中对学生劳动的公正合理规定 | 既有法定场所，未推断学生必须劳动或劳动合同
theorem laborRule : farms true false true = false ∧ farms true true true = true := by decide

def saleGate (area : Nat) (eligible restrictions approval : Bool) :=
  area ≤ 100 && eligible && restrictions && approval
def leaseGate (area : Nat) (eligible ownerUse written form : Bool) :=
  area ≤ 50 && eligible && ownerUse && written && form
def improvementTax (operative building liableParty : Bool) :=
  operative && building && liableParty
--@ 27301 27302 27303 | 同一适格受让人其他条件齐备时，面积允许出售但超过住宅租赁上限的区间正是半英亩以上至一英亩 | 地点限阿默斯特或哈德利州有土地、每人累计百分之一英亩，出租限承租人自费建维自住；出售批交易、出租批形式
theorem acreage (n : Nat) :
    (saleGate n true true true = true ∧ leaseGate n true true true true = false) ↔
    (50 < n ∧ n ≤ 100) := by simp [saleGate,leaseGate]; omega
--@ 27302 27303 27304 | 州长及参事会批准租约格式是生效必要条件，承租人及受让人的课税分支另要有建筑 | 符合全部其他条件，计税价值用当地评估，不反推其他不动产免税
theorem improvements :
    leaseGate 50 true true true false = false ∧
    improvementTax (leaseGate 50 true true true true) true true = true ∧
    improvementTax true false true = false := by decide
def forestUse (selected whole : Nat) (protectAll : Bool) := selected ≤ whole && protectAll
--@ 27305 27308 | 托比山只选部分地块用于教学研究实作不缩小整个州有示范林的维护范围 | 地块同单位，选定部分各项用途已齐，未推导最小选定面积
theorem residualProtection :
    forestUse 2 10 false = false ∧ forestUse 2 10 true = true := by decide

def voucherBand (tenths : Nat) : Option Nat :=
  if tenths ≤ 100 then some 75
  else if 110 ≤ tenths ∧ tenths ≤ 500 then some 50
  else none
def barred (useHead : Bool) (tenths people : Nat) :=
  if useHead then decide (51 ≤ people) else decide (510 ≤ tenths)
def mayVoucher (useHead : Bool) (units people cost amount prior : Nat) :=
  match voucherBand units with
  | none => false
  | some p => !barred useHead units people && amount*100 ≤ cost*p &&
              amount*100 ≤ cost*75 && prior + amount ≤ 75000
--@ 27337 | 按十分之一全职当量精度，前两档均未明定比例的范围恰为大于十不足十一或大于五十 | none 表示无明示分档，绝不推出法定不合格；第iii项若读自然人数，尚须单核，保留机构规章进位等问题
theorem fractional (n : Nat) :
    voucherBand n = none ↔ (100 < n ∧ n < 110) ∨ 500 < n := by
  unfold voucherBand
  by_cases h : n ≤ 100
  · simp [h]; omega
  · by_cases k : 110 ≤ n ∧ n ≤ 500 <;> simp [h,k] <;> omega
--@ 27337 | 十点五当量十一人落在比例档间且未触发五十一人排除；五十点五当量五十一人只在依人数读排除时明确不合格 | 假定可有非整数当量且不作四舍五入，默认总比例上限不视为单独授予资格
theorem gapSamples :
    voucherBand 105 = none ∧ barred true 105 11 = false ∧ barred false 105 11 = false ∧
    voucherBand 505 = none ∧ barred true 505 51 = true ∧ barred false 505 51 = false := by decide
--@ 27337 | 五十一名兼职合计十当量，第一档与第三项表面重叠；按人数禁领与按当量禁领使同笔申请结果相反 | 尚无取整或单位统一规则，假定满足其他条件，仅属金额和人数初筛，核券非义务
theorem mixedUnits :
    voucherBand 100 = some 75 ∧
    mayVoucher true 100 51 100000 75000 0 = false ∧
    mayVoucher false 100 51 100000 75000 0 = true := by decide
--@ 27337 | 每家公司每年上限与单价成本比例并行，前次使用一美元即可使七万五千美元新券超额；十一当量改取一半 | 整美元计，同一年度、合格小企业、核心设施成本口径既定，无意推导有权获券
theorem annualVoucher :
    mayVoucher true 100 10 100000 75000 0 = true ∧
    mayVoucher true 100 10 100000 75000 1 = false ∧
    mayVoucher true 110 11 100000 50001 0 = false ∧
    mayVoucher true 110 11 100000 50000 0 = true := by decide
def seed (student advised ready : Bool) (initial renewals : Nat) (needed : Bool) :=
  (!student || advised) && !ready && initial ≤ 50000 && renewals ≤ 2 && (renewals == 0 || needed)
def reserve (total university : Nat) := 2*university ≥ total ∧ university ≤ total
--@ 27336 27337 | 学生主导种子申请须有适格指导，五万美元首笔、最多两次必要续助独立于企业券年度上限 | 限已有商业潜力且未商业化，竞争与优先另核，续助单额不推定，两个管理机关分开
theorem seedConditions :
    seed true true false 50000 2 true = true ∧ seed true false false 50000 2 true = false ∧
    seed true true false 50000 3 true = false ∧ seed true true false 50001 0 false = false ∧
    seed true true false 50000 1 false = false ∧
    mayVoucher true 100 10 100000 50001 0 = true := by decide
--@ 27336 | 每次授权或拨款期的预留金额按最小货币单位遇奇数须向上取半 | 只算金额界限，保留适格条件，预留不等于实际发放
theorem oddReserve (n : Nat) :
    ¬ reserve (2*n+1) n ∧ reserve (2*n+1) (n+1) := by unfold reserve; omega

def tvAgreement (employee stockholder : Bool) := !employee && !stockholder
--@ 27324 27277 | 即使一般合同促进学校目标，阿默斯特电视中心的相关电视网合同仍受董事任职或持股排除 | 限规定节目与电视网、关系属同一学校董事，不判断回避或间接持股
theorem broadcaster :
    tvAgreement true false = false ∧ tvAgreement false true = false ∧
    tvAgreement false false = true := by decide
inductive UnitProgram where
  | institute | testing | business | marine | reuse | other
def namedProgram : UnitProgram → Bool
  | .other => false
  | _ => true
def restrictedFunding (program : UnitProgram) (toxicsAppropriation startup operations : Bool) :=
  namedProgram program && toxicsAppropriation && (startup || operations)
--@ 27325 27326 27329 27330 27331 | 环境四节列举五类机构项目，毒物减量基金不得为启动或维持运营拨款，中心与测试设施分别列入 | 按实体涵盖海洋项目的读法，未将一切环境项目或私人资助都算入，其他款仍由大学管理
theorem restrictedSources :
    restrictedFunding .institute true true false = true ∧
    restrictedFunding .testing true false true = true ∧
    restrictedFunding .business true false true = true ∧
    restrictedFunding .marine true false true = true ∧
    restrictedFunding .reuse true true false = true ∧
    restrictedFunding .other true true true = false ∧
    restrictedFunding .reuse false true false = false := by decide
def specialIncome (separate exclusive : Bool) := separate && exclusive
def panel (extra short medium : Nat) :=
  3 ≤ extra && extra ≤ 5 && 1 ≤ short && short ≤ 2 && 1 ≤ medium && medium ≤ 2 &&
  short + medium ≤ extra
--@ 27332 27277 | 专项收入须另立特别信托且不得挪用；首届三名追加委员不能同时给两名三年及两名四年任期 | 仅核第43节行政财务及首任席数，消费者和医生代表等另已满足，未把一般资金合并规则用于免除专户
theorem dedicatedAccount :
    specialIncome true false = false ∧ specialIncome true true = true ∧
    panel 3 2 2 = false ∧ panel 4 2 2 = true ∧ panel 5 1 1 = true ∧ panel 6 1 1 = false := by decide
def openResources (consulting training publiclyAvailable : Bool) :=
  consulting && training && publiclyAvailable
def officeExpense (directed approved operating : Bool) := directed && approved && operating
--@ 27334 27338 | 公共管理中心提供收费咨询与低价培训仍须建立公开资源；争议解决办公室另有收费支出审批 | 公开不等于免费，两单位不混同，仅取办公室独立账户支出，不外推社区补助
theorem publicPrograms :
    openResources true true false = false ∧ openResources true true true = true ∧
    officeExpense true false true = false ∧ officeExpense true true true = true := by decide
def newCenter (eligible uncovered available : Bool) :=
  (eligible && uncovered, eligible && available)
def finalGrant (recommended finalDecision contract : Bool) :=
  recommended && finalDecision && contract
--@ 27338 27339 | 盲区合格新中心受优先仍可无款，审核委员会已推荐也不能替代办公室终定或波士顿校区付款合同 | 两分量为优先与预算最低门槛；仅测试已推荐者，未认定肯定推荐是必要条件，不推定自动获款
theorem startup :
    newCenter true true false = (true,false) ∧ newCenter true false true = (false,true) ∧
    finalGrant true false true = false ∧ finalGrant true true false = false ∧
    finalGrant true true true = true := by decide

end MA.Campus51.Rights
#print axioms MA.Campus51.Rights.incidentalLimits
#print axioms MA.Campus51.Rights.twoMoneyLimits
#print axioms MA.Campus51.Rights.graduated
#print axioms MA.Campus51.Rights.strictMajority
#print axioms MA.Campus51.Rights.coveredGroup
#print axioms MA.Campus51.Rights.passiveStudent
#print axioms MA.Campus51.Rights.itemization
#print axioms MA.Campus51.Rights.noJointForm
#print axioms MA.Campus51.Rights.ballotMeaning
#print axioms MA.Campus51.Rights.onlyW
#print axioms MA.Campus51.Rights.fullMatrix
#print axioms MA.Campus51.Rights.twoSwitches
#print axioms MA.Campus51.Rights.separateProhibition
#print axioms MA.Campus51.Rights.staleMethod
#print axioms MA.Campus51.Rights.loadBoundary
#print axioms MA.Campus51.Rights.separateClocks
#print axioms MA.Campus51.Rights.changedReference
#print axioms MA.Campus51.Rights.procurementScope
#print axioms MA.Campus51.Rights.boardThresholds
#print axioms MA.Campus51.Rights.summerAbsence
#print axioms MA.Campus51.Rights.quorumGap
#print axioms MA.Campus51.Rights.publicOnly
#print axioms MA.Campus51.Rights.laborList
#print axioms MA.Campus51.Rights.retained
#print axioms MA.Campus51.Rights.stateList
#print axioms MA.Campus51.Rights.publication
#print axioms MA.Campus51.Rights.branchTerms
#print axioms MA.Campus51.Rights.rentConflict
#print axioms MA.Campus51.Rights.foundation
#print axioms MA.Campus51.Rights.titleUse
#print axioms MA.Campus51.Rights.debtBound
#print axioms MA.Campus51.Rights.closingDate
#print axioms MA.Campus51.Rights.statusConflict
#print axioms MA.Campus51.Rights.splitRate
#print axioms MA.Campus51.Rights.childRoute
#print axioms MA.Campus51.Rights.yearsAndDates
#print axioms MA.Campus51.Rights.grants
#print axioms MA.Campus51.Rights.tuitionShare
#print axioms MA.Campus51.Rights.appropriation
#print axioms MA.Campus51.Rights.housingFloor
#print axioms MA.Campus51.Rights.firefighter
#print axioms MA.Campus51.Rights.differentProtections
#print axioms MA.Campus51.Rights.employmentScope
#print axioms MA.Campus51.Rights.academicCredit
#print axioms MA.Campus51.Rights.bothConstitutions
#print axioms MA.Campus51.Rights.localAgreement
#print axioms MA.Campus51.Rights.pairedDoctorate
#print axioms MA.Campus51.Rights.uniformed
#print axioms MA.Campus51.Rights.equalAccess
#print axioms MA.Campus51.Rights.salaryBounds
#print axioms MA.Campus51.Rights.forecasts
#print axioms MA.Campus51.Rights.giftOverrides
#print axioms MA.Campus51.Rights.agency
#print axioms MA.Campus51.Rights.filingGap
#print axioms MA.Campus51.Rights.authorization
#print axioms MA.Campus51.Rights.minimumService
#print axioms MA.Campus51.Rights.interestGap
#print axioms MA.Campus51.Rights.curriculum
#print axioms MA.Campus51.Rights.clinicalTrustee
#print axioms MA.Campus51.Rights.doubleBook
#print axioms MA.Campus51.Rights.ledgerClash
#print axioms MA.Campus51.Rights.narrowPriority
#print axioms MA.Campus51.Rights.civilServiceBar
#print axioms MA.Campus51.Rights.twinEnactments
#print axioms MA.Campus51.Rights.purchasingGap
#print axioms MA.Campus51.Rights.listedGoods
#print axioms MA.Campus51.Rights.studyLeave
#print axioms MA.Campus51.Rights.hearingWindow
#print axioms MA.Campus51.Rights.judicialReview
#print axioms MA.Campus51.Rights.salaryQuota
#print axioms MA.Campus51.Rights.payDiverges
#print axioms MA.Campus51.Rights.website
#print axioms MA.Campus51.Rights.residual
#print axioms MA.Campus51.Rights.allocation
#print axioms MA.Campus51.Rights.insuredOnly
#print axioms MA.Campus51.Rights.libraryOnly
#print axioms MA.Campus51.Rights.extensionVote
#print axioms MA.Campus51.Rights.adoption
#print axioms MA.Campus51.Rights.rateArithmetic
#print axioms MA.Campus51.Rights.stationBulletin
#print axioms MA.Campus51.Rights.laborRule
#print axioms MA.Campus51.Rights.acreage
#print axioms MA.Campus51.Rights.improvements
#print axioms MA.Campus51.Rights.residualProtection
#print axioms MA.Campus51.Rights.fractional
#print axioms MA.Campus51.Rights.gapSamples
#print axioms MA.Campus51.Rights.mixedUnits
#print axioms MA.Campus51.Rights.annualVoucher
#print axioms MA.Campus51.Rights.seedConditions
#print axioms MA.Campus51.Rights.oddReserve
#print axioms MA.Campus51.Rights.broadcaster
#print axioms MA.Campus51.Rights.restrictedSources
#print axioms MA.Campus51.Rights.dedicatedAccount
#print axioms MA.Campus51.Rights.publicPrograms
#print axioms MA.Campus51.Rights.startup
