import Std

namespace MA.Rights73

/- Federal cross-references in the fixed 111 CMR 3.02.
   The 2025 CFR contains the vending program in 34 pt.395.
   Title 45 pts.311–399 are reserved, not a substitute source.
   The inputs below describe a program, not an individual award.
   A checker that simply drops an unresolved rule is hypothetical. -/

inductive Authority where
  | randolph | rehabilitation

def title395 : Authority → Nat
  | .randolph => 34
  | .rehabilitation => 45

def found (title part : Nat) : Prop := title = 34 ∧ part = 395

structure Training where
  base : Bool
  overlap : Bool
  capacityGroup : Bool
  licenseGroup : Bool
  practical : Bool
  advancement : Bool

def rehabMin (s : Training) :=
  (s.capacityGroup = true → s.practical = true) ∧
  (s.licenseGroup = true → s.advancement = true)

def review (s : Training) (link : Prop) :=
  s.base = true ∧ ((s.overlap = true ∧ link) → rehabMin s)

--@ 5900 5901 5903 20913 | 3.02按制定法分开索引联邦引文。若把不同编的第395部覆盖成末项并漏核未解析规范，错过联邦培训要求的充要条件是州独立门槛通过、联邦规则适用且两类应有课程至少一项缺失。保留3.03明确指向则消除此类遮蔽 | 固定2025年联邦法典规章版。34 CFR 395.11，45 CFR 311–399保留。州3.05的may仅取孤立列举下界，非允许不履行联邦义务。§133B(1)要求制规与联邦法一致。缺号不判为许可
theorem byAuthority (s : Training) :
    let full := found (title395 .randolph) 395
    let overwritten := found (title395 .rehabilitation) 395
    let repaired := overwritten ∨ found 34 395
    (review s full → review s overwritten) ∧
    ((review s overwritten ∧ ¬review s full) ↔
      s.base = true ∧ s.overlap = true ∧
        ((s.capacityGroup = true ∧ s.practical = false) ∨
         (s.licenseGroup = true ∧ s.advancement = false))) ∧
    (review s repaired ↔ review s full) := by
  simp [found,title395,review,rehabMin]
  grind


/- Vocational rehabilitation (VR). Day zero is the initial
   request for review. We analyze one sequence, not the only
   lawful one. The baseline uses calendar days with relevant
   deadlines on open dates, no tolling and no early resolution.
   1.03(1); 34 CFR 361.57(c),(d),(e)(1). -/

def paper (meeting panel mailed appeal : Nat) : Prop :=
  meeting ≤ 15 ∧ meeting ≤ panel ∧ panel ≤ meeting + 15 ∧
  panel ≤ mailed ∧ mailed ≤ panel + 10 ∧
  mailed ≤ appeal ∧ appeal ≤ mailed + 30

def schedule (appeal firstNotice hearing limit : Nat) : Prop :=
  appeal ≤ firstNotice ∧ firstNotice ≤ appeal + 10 ∧
  firstNotice + 30 ≤ hearing ∧ hearing ≤ limit

def feasible (appeal limit : Nat) : Prop :=
  ∃ notice hearing, schedule appeal notice hearing limit

--@ 5879 5880 5889 | 职业康复初次请求复核后，若等申请听证才寄通知，则不延长的六十日与提前三十日两项同时可行，当且仅当申请在第30日或之前收到 | 限未解决、未获延期、无休假顺延或预通知的序列。允许收件即寄；可行仅指两个非负日序存在，不保证有空档或送达
theorem feasibleIff (appeal limit : Nat) :
    feasible appeal limit ↔ appeal + 30 ≤ limit := by
  constructor
  · rintro ⟨n,h,hn⟩
    unfold schedule at hn
    omega
  · intro hh
    exact ⟨appeal,appeal+30,by unfold schedule; omega⟩

--@ 5879 5880 5886 5887 5889 | 先前各步骤均及时，仍可能不存在排期。行政复核决定寄出日m不超过40，申请日a不超过70。冲突区恰为a大于30。若误从申请听证重启六十日，全部表面恢复 | 会议与小组审查各在召开当日结束，小组决定发出即寄。最初受理复核为第0日。把听证申请当新时钟只作对照，不作为联邦法解释
theorem restart (meeting panel mailed appeal : Nat)
    (timely : paper meeting panel mailed appeal) :
    mailed ≤ 40 ∧ appeal ≤ 70 ∧
    (¬feasible appeal 60 ↔ 30 < appeal) ∧
    feasible appeal (appeal + 60) ∧
    ((feasible appeal (appeal + 60) ∧ ¬feasible appeal 60) ↔ 30 < appeal) := by
  simp only [feasibleIff]
  unfold paper at timely
  omega

--@ 5880 5887 5889 | 能发出的最迟合规通知日为申请后第十日与原请求后第三十日之小者。允许当日寄出仍不保证可把十日全部用完 | 固定申请已及时、未结案且无延期。只核日序，不以收到通知日替代寄发日
theorem mailRoom (appeal notice : Nat) :
    ((∃ hearing, schedule appeal notice hearing 60) ↔
      appeal ≤ notice ∧ notice ≤ min (appeal + 10) 30) ∧
    ((∀ n, appeal ≤ n → n ≤ appeal + 10 → ∃ hearing, schedule appeal n hearing 60) ↔
      appeal ≤ 20) := by
  constructor
  · constructor
    · rintro ⟨h,hm⟩
      unfold schedule at hm
      omega
    · intro hp
      exact ⟨notice+30,by unfold schedule; omega⟩
  · constructor
    · intro h
      obtain ⟨_,p⟩ := h (appeal+10) (by omega) (by omega)
      unfold schedule at p
      omega
    · intro h n ha hb
      exact ⟨n+30,by unfold schedule; omega⟩

--@ 5880 5887 5889 | 允许各申请日独立选排期，保证三十日申诉窗内任一日都可安排，当且仅当明确延期至少等于寄决定前已耗天数。若还要容纳每个寄信日，则另加十日 | 只算双方已同意的具体延长期度，不推有义务同意或可单方延期。审查从初次请求起，假定无其他顺延和撤回
theorem fullWindow (mailed extension : Nat) :
    ((∀ a, mailed ≤ a → a ≤ mailed+30 → feasible a (60+extension)) ↔
      mailed ≤ extension) ∧
    ((∀ a n, mailed ≤ a → a ≤ mailed+30 → a ≤ n → n ≤ a+10 →
      ∃ h, schedule a n h (60+extension)) ↔ mailed+10 ≤ extension) := by
  constructor
  · simp only [feasibleIff]
    constructor
    · intro h
      have hh := h (mailed+30) (by omega) (by omega)
      omega
    · intro hx n ha hb
      omega
  · constructor
    · intro h
      obtain ⟨_,p⟩ := h (mailed+30) (mailed+40) (by omega) (by omega) (by omega) (by omega)
      unfold schedule at p
      omega
    · intro hx n k ha hb hc hd
      exact ⟨k+30,by unfold schedule; omega⟩


--@ 5879 5880 5882 5886 5887 5889 | 实例。第0日书面请求，11日会谈，21日复核，28日寄决定，31日推定收到，35日提出听证申请。逐步均及时，却无60日内听证日序；双方若同意明确延至第65日，35日寄通知即可恰达 | 假定第0日同时收到个案原决定并向副专员递交有效复核信，当日为2026年2月23日。委员会各步均在当日完成。假定听证申请到达后才能发出本次有效通知。排除既有延长期、中止和提前解纷
theorem marchCase :
    paper 11 21 28 35 ∧
    28 + 3 = (31 : Nat) ∧ 31 ≤ (35 : Nat) ∧
    ¬feasible 35 60 ∧
    (∀ e, feasible 35 (60+e) ↔ 5 ≤ e) ∧
    schedule 35 35 65 65 ∧
    (∀ n h, schedule 35 n h 65 → n = 35 ∧ h = 65) := by
  simp only [paper,schedule,feasibleIff]
  repeat' apply And.intro
  all_goals intros; first | exact True.intro | omega

--@ 5880 5886 5887 5889 | 冲突原因只需三条不等式：收件后寄通知、提前至少30日、原期末为第60日。删去任一条即可构造其他条件满足的日期 | 第35日收到申请。首个反事实允许提前寄出，第二个缩短通知期，第三个放开时限。三个删项只用于找出最小致因，不作为合法处置建议
theorem minimalCore :
    ¬(∃ n h : Nat, 35 ≤ n ∧ n+30 ≤ h ∧ h ≤ 60) ∧
    (∃ n h : Nat, n < 35 ∧ n+30 ≤ h ∧ h ≤ 60 ∧ n ≤ 45) ∧
    (∃ n h : Nat, 35 ≤ n ∧ n+30 > h ∧ h ≤ 60 ∧ n ≤ 45 ∧ n ≤ h) ∧
    (∃ n h : Nat, 35 ≤ n ∧ n+30 ≤ h ∧ h > 60 ∧ n ≤ 45) := by
  refine ⟨?_,⟨30,60,by decide⟩,⟨35,60,by decide⟩,⟨35,65,by decide⟩⟩
  rintro ⟨n,h,hh⟩
  omega

--@ 5880 5886 5887 5889 | 改变起算解释的敏感性。允许预先寄有效通知最多P日、双方明确延长E日、起点向后移动S日，合用能挽回排期恰在P与E与S之和抵足缺口时 | 非负假想参数。强制通知日仍在首次复核或之后，听证在收到申请或之后，不能凭假想预排或重启推当前程序有效。排除其他顺延
theorem slack (appeal early added reset : Nat) :
    let limit := 60+added+reset
    ((∃ n h, appeal ≤ n+early ∧ n ≤ appeal+10 ∧ n+30 ≤ h ∧
      appeal ≤ h ∧ h ≤ limit) ↔
      appeal ≤ limit ∧ appeal ≤ 30+early+added+reset) := by
  constructor
  · rintro ⟨n,h,p⟩
    omega
  · intro hp
    exact ⟨appeal-early,max appeal (appeal-early+30),by omega⟩

--@ 5880 5887 5889 | 即使委员会议程允许当日发信，决定寄出后给足30日会产生多少个超出听证可行界的申请日序。若寄出日在30日内，损失相对于当日即申的晚申请日数恰等于已耗天数 | 仅取邮寄次日起30个自然日标签，不将闭门日或尚未收决定日视作可实际提交。以最迟通知日和早期复核时钟为界
theorem lateTail (mailed : Nat) :
    let cut := max mailed 30
    let lost := (mailed+30) - cut
    lost = min mailed 30 ∧
    (∀ d : Nat, mailed < d → d ≤ mailed+30 →
      (¬feasible d 60 ↔ cut < d)) ∧
    (mailed ≤ 30 → (mailed+30) - cut = mailed) := by
  simp only [feasibleIff]
  refine ⟨?_,?_,?_⟩
  all_goals intros; omega

--@ 5880 5887 5889 | 复核决定寄出日起算与收件日起算不得混用。两种期限均为30日时，误从推定收件日起算仅在多出来的三天内不同 | 发信后连续三个开放日，无反证，两个末日均开放，排无实际送达等其他例外。只比行政复核后的书面申请，不裁定其他程序能否继续
theorem postmark (mailed filed : Nat) :
    let presumed := mailed + 3
    let inTime := filed ≤ mailed + 30
    let byReceipt := filed ≤ presumed + 30
    (inTime → byReceipt) ∧
    ((byReceipt ∧ ¬inTime) ↔ mailed+31 ≤ filed ∧ filed ≤ mailed+33) ∧
    (mailed+30 < filed → ¬feasible filed 60) := by
  simp only [feasibleIff]
  omega


--@ 5878 5880 5883 5888 5889 | 在第60日前解纷，原争议的未结听证时钟不继续计算。仅参加调解、正在商议调整、单方请求推迟均不能自动增加联邦时限；在案件仍须听证时，单方延长读法误判的全部区间可确定 | 职业康复。调解和非正式途径不阻断原时钟。双方明确同意E日延期单列。§1.03(4)明文排除上位法期间，未预判有效上位延期产生何种附带程序
theorem pendingVR (appeal extra oneSide : Nat)
    (resolved joined mediation : Bool) :
    let agreed := if joined then extra else 0
    let room := 60 + agreed
    let active := resolved = false
    let ok := active → feasible appeal room
    let guessed := active → feasible appeal (room + if mediation then oneSide else 0)
    (ok → guessed) ∧
    ((guessed ∧ ¬ok) ↔
      resolved = false ∧ mediation = true ∧
      30 + agreed < appeal ∧ appeal ≤ 30+agreed+oneSide) ∧
    (resolved = true → ok) ∧
    (joined = false → resolved = false → (ok ↔ appeal ≤ 30)) := by
  cases resolved <;> cases joined <;> cases mediation <;> simp [feasibleIff] <;> omega

--@ 5880 5883 5886 | 个案会议缺席后，1.09(3)文字触发行政复核放弃和终止；1.06(3)的一般视为放弃条件在十日内请求重排且有正当理由时未触发。即使此时亦有书面告知要求 | 限两项明示触发且申请人本人未出席。把及时请求与正当理由均满足作为一般放弃条件的反向边界。未据此主张必获重排、上位听证权丧失或决定实体胜败
theorem nonappearance (missed refiled cause : Bool) (requestDay proofDay : Nat) :
    let endsReview := missed = true
    let writtenNotice := missed = true
    let avoids := refiled = true ∧ cause = true ∧ requestDay ≤ 10 ∧ proofDay ≤ 10
    let deemed := missed = true ∧ ¬avoids
    (deemed → endsReview ∧ writtenNotice) ∧
    ((endsReview ∧ ¬deemed) ↔
      missed = true ∧ refiled = true ∧ cause = true ∧ max requestDay proofDay ≤ 10) ∧
    (missed = true → (deemed ↔ refiled = false ∨ cause = false ∨
      10 < max requestDay proofDay)) := by
  cases missed <;> cases refiled <;> cases cause <;> simp <;> omega

--@ 5878 5880 5881 5884 | 就业个别计划制定前已在提供的评估服务也可受联邦等待期保护。若只对已按计划提供的项目执行州文字，恰漏掉尚未纳入计划且无适用例外的一组。提前书面告知不消除中止服务限制 | 34 CFR 361.57(b)(4)与州1.07并行。固定已进入待决阶段，无其他事由。请求限本人或适格授权代表；行为、关联与证据事实同时满足或同时不满足，避免以单纯指控替代取得服务的事实
theorem prePlan (pending inPlan assessment wants exceptionProof notice : Bool) :
    let covered := pending = true ∧ wants = false ∧ exceptionProof = false
    let stateBar := covered ∧ inPlan = true
    let federalBar := covered ∧ (assessment = true ∨ inPlan = true)
    let wrongOverride := federalBar ∧ notice = false
    (stateBar → federalBar) ∧
    ((federalBar ∧ ¬stateBar) ↔
      pending = true ∧ wants = false ∧ exceptionProof = false ∧
      assessment = true ∧ inPlan = false) ∧
    ((stateBar ∧ ¬wrongOverride) ↔
      covered ∧ inPlan = true ∧ notice = true) := by
  grind

--@ 5883 5889 | 对职业康复案件有利于申请人的一部分决定，普通的充分证据标准不替代明确且有说服力的证据和违反法律的明显错误认定。专员不能只看整份结论是否有利 | 已到适格审核层级、被改动部分有利与否单列，仅看限制能否阻止改动。未满足限制的反面不推出能改，更不推所有决定都须上交复审
theorem mixedRuling (partly wholly clearError convincing substantial : Bool)
    (includes : wholly = true → partly = true)
    (levels : convincing = true → substantial = true) :
    let covered := partly = true ∧ ¬(clearError = true ∧ convincing = true)
    let allOrNothing := wholly = true ∧ ¬(clearError = true ∧ convincing = true)
    let lowerBar := partly = true ∧ ¬(clearError = true ∧ substantial = true)
    (allOrNothing → covered) ∧ (lowerBar → covered) ∧
    ((covered ∧ ¬allOrNothing) ↔
      partly = true ∧ wholly = false ∧ (clearError = false ∨ convincing = false)) ∧
    ((covered ∧ ¬lowerBar) ↔
      partly = true ∧ clearError = true ∧ substantial = true ∧ convincing = false) := by
  grind


/- Separate license, actual operation, and application status. The
   federal tests record express positive language, not an exhaustive
   characterization of every way to obtain relief. -/

structure Status where
  issued : Bool
  suspended : Bool
  revoked : Bool
  operates : Bool
  applicant : Bool

def holds (s : Status) := s.issued = true ∧ s.suspended = false ∧ s.revoked = false
def vendor (s : Status) := holds s ∧ s.operates = true

--@ 5901 5902 5912 5914 | 已有有效许可但尚未经营者可获直接相关且可披露的财政资料，却不在州经营者委员会选民之内。投票时不缴费本身不能剥夺经营者资格 | 同一盲人，已核发状态另计。投票其余程序资格已足，排非正常替代经营，保留资料披露保密排除。格式是否可行另判
theorem informationVote (s : Status) (relevant confidential feePaid : Bool) :
    let data := holds s ∧ relevant = true ∧ confidential = false
    let ballot := vendor s
    let duesRule := ballot ∧ feePaid = true
    ((data ∧ ¬ballot) ↔
      s.issued = true ∧ s.suspended = false ∧ s.revoked = false ∧
      s.operates = false ∧ relevant = true ∧ confidential = false) ∧
    ((ballot ∧ ¬data) ↔
      vendor s ∧ (relevant = false ∨ confidential = true)) ∧
    ((ballot ∧ ¬duesRule) ↔ holds s ∧ s.operates = true ∧ feePaid = false) ∧
    (s.suspended = true → ¬data ∧ ¬ballot) := by
  unfold vendor holds
  grind

--@ 5900 5901 5912 | 财务资料和解释协助的州主体为持证人，联邦395.12明列实际经营者。只按后者过滤时漏掉的州主体相同，但解释协助还需另有请求。把34错落到45不应抹去州保护 | 固定本项目直接相关且法律允许披露的同份数据。34 CFR 395.1(b)(aa)与395.12，州联邦身份判断在此切面一致。协助仅检查约便时，不推服务结果
theorem scopeOfData (s : Status) (request : Bool) :
    let state := holds s
    let federal := found (title395 .randolph) 395 ∧ vendor s
    let missing := found (title395 .rehabilitation) 395 ∧ vendor s
    let help := fun route : Prop => route ∧ request = true
    ((state ∨ federal) ↔ state ∨ missing) ∧
    ((state ∧ ¬federal) ↔ holds s ∧ s.operates = false) ∧
    ((help state ∧ ¬help federal) ↔ holds s ∧ s.operates = false ∧ request = true) ∧
    ((help federal ∧ ¬help missing) ↔ vendor s ∧ request = true) := by
  simp [found,title395,vendor]
  grind

--@ 5878 5891 5901 5913 | 对州委员会作为或不作为不满，未持证的申请人与尚未经营的持证人不因经营者过滤而失去申诉入口。只筛作为另漏掉仅不作为的情形 | 限项目范围内不满，合格步骤与时限另核。州3.15(1)的提起程序不等于1.14的听证后请求联邦仲裁
theorem intake (s : Status) (action inaction : Bool) :
    let complained := action = true ∨ inaction = true
    let inState := (holds s ∨ s.applicant = true) ∧ complained
    let onlyTraders := vendor s ∧ complained
    let onlyActions := (holds s ∨ s.applicant = true) ∧ action = true
    ((inState ∧ ¬onlyTraders) ↔
      complained ∧ ((holds s ∧ s.operates = false) ∨ (s.applicant = true ∧ ¬holds s))) ∧
    ((inState ∧ ¬onlyActions) ↔
      action = false ∧ inaction = true ∧ (holds s ∨ s.applicant = true)) ∧
    (onlyTraders → inState) ∧ (onlyActions → inState) := by
  unfold vendor
  grind

--@ 5891 5900 5901 5913 | 对已受理并听证的项目作为争议，州1.14和3.15列出申请人或持证人。联邦§107d–1(a)列持证人，若只看395.13中的经营者字样会漏掉不经营的持证人。联邦法条保留时，规章较窄的字面集合不会缩小该集合 | 假定属于联邦适用项目，已完整听证且决定仍令请求人不满，暂不含特殊395.6(e)所有权案件。只比资格文字，不推无证申请人即有独立联邦权、排除其他途径或任择法院管辖
theorem twoFloors (s : Status) :
    let stateMention := holds s ∨ s.applicant = true
    let act := holds s
    let regulation := found (title395 .randolph) 395 ∧ vendor s
    (regulation → act) ∧ (act → stateMention) ∧
    ((stateMention ∧ ¬act) ↔ s.applicant = true ∧ ¬holds s) ∧
    ((act ∧ ¬regulation) ↔ holds s ∧ s.operates = false) ∧
    ((act ∨ regulation) ↔ act) := by
  simp [found,title395,vendor]
  grind

--@ 5891 5901 5913 | 州级仲裁请求、听证后法定联邦投诉入口与部长收到有效投诉后的组庭义务分列。申请人仅被州文字提及时不自动进入此联邦持证分支，持证人可投诉也不等于部长已收到 | 20 USC 107b(6)、107d–1(a)、107d–2(a)，只取覆盖内具体行政作为、完整听证、仍未解决、获识别的有效材料本人投诉路径。请求权不等于实际投诉、裁决胜利或赔偿
theorem stages (s : Status) (covered unresolved proper receipt : Bool) :
    let eligible := covered = true ∧ unresolved = true
    let request := eligible ∧ (holds s ∨ s.applicant = true)
    let mayFile := eligible ∧ holds s
    let convene := mayFile ∧ proper = true ∧ receipt = true
    (convene → request) ∧
    ((request ∧ ¬mayFile) ↔ eligible ∧ s.applicant = true ∧ ¬holds s) ∧
    ((mayFile ∧ ¬convene) ↔
      eligible ∧ holds s ∧ (proper = false ∨ receipt = false)) ∧
    ((request ∧ ¬convene) ↔
      (eligible ∧ s.applicant = true ∧ ¬holds s) ∨
      (mayFile ∧ (proper = false ∨ receipt = false))) := by
  grind


--@ 5900 5901 5903 20913 | 假想把州列举课程措辞从可列入改为须列入。若既保留联邦要求又逐一核对两类适用人，合并判断在联邦适用范围内对任何方案不变。若孤立读州文，变化可见 | 假定修法只新加与34 CFR 395.11同范围、同强度的两项条件，其他审查保持不变。未假定发生过这种修法。联邦不适用分支只为测试模型边界
theorem addedMandate (s : Training) :
    let federal := review s (found (title395 .randolph) 395)
    let current := s.base = true
    let amended := current ∧ rehabMin s
    ((current ∧ federal ∧ ¬amended) ↔
      s.base = true ∧ s.overlap = false ∧ ¬rehabMin s) ∧
    (s.overlap = true → ((current ∧ federal) ↔ amended ∧ federal)) ∧
    ((current ∧ ¬amended) ↔ s.base = true ∧
      ((s.capacityGroup = true ∧ s.practical = false) ∨
       (s.licenseGroup = true ∧ s.advancement = false))) := by
  simp [review,found,title395,rehabMin]
  grind

--@ 5900 5901 5903 | 按培训项目逐人核，联邦法§107d–4的进阶培训覆盖全部学员，34 CFR 395.11列全部持证人。对尚未领证的在训者只取持证人会漏掉项目覆盖的法条要求，反向只取学员亦然 | 学员指该联邦计划内学员，持证人指有效许可。比较联邦专员保障责任与州许可机关项目义务的受益范围并集，主体责任和救济仍分开。两路既不假定互斥也不假定事实上一定出现全部组合
theorem upward (trainee valid offered : Bool) :
    let commissioner := trainee = true ∧ offered = false
    let agency := valid = true ∧ offered = false
    let gap := commissioner ∨ agency
    ((gap ∧ ¬agency) ↔ trainee = true ∧ valid = false ∧ offered = false) ∧
    ((gap ∧ ¬commissioner) ↔ trainee = false ∧ valid = true ∧ offered = false) ∧
    ((gap ∧ ¬(commissioner ∧ agency)) ↔ offered = false ∧ trainee ≠ valid) ∧
    (trainee = valid → (commissioner ↔ agency)) := by
  cases trainee <;> cases valid <;> cases offered <;> simp

--@ 5900 5901 5903 | 同一学员同时有经营能力和持证资格时，只提供在岗训练或只提供进阶训练都达不到两项要求。若项目设计只看到“至少有一门”，错收集合恰为缺其中一门 | 每项按对适用群体的全部项目内容已提供计，两类群体均存在。培训供给与个人实际参加、取得许可、获派经营机会独立
theorem twoCourses (practical upwardTraining : Bool) :
    let fact := Training.mk true true true true practical upwardTraining
    let correct := review fact (found (title395 .randolph) 395)
    let oneEnough := practical = true ∨ upwardTraining = true
    (correct → oneEnough) ∧
    ((oneEnough ∧ ¬correct) ↔ practical ≠ upwardTraining) ∧
    ((¬oneEnough ∧ ¬correct) ↔ practical = false ∧ upwardTraining = false) := by
  cases practical <;> cases upwardTraining <;> simp [review,rehabMin,found,title395]


/- 3.06(4)-(5). A full day as vendor equals two half-day
   units. "Employee" below is a licensed, nonoperating worker.
   No simultaneous double-counting, leave or no-fault closure. -/
def ahead (va ea vb eb : Nat) :=
  2*vb + eb < 2*va + ea ∨ (2*vb + eb = 2*va + ea ∧ vb < va)

--@ 5901 5904 | 同在第一顺位，甲比乙多d个经营日，乙比甲多k个持证雇用日。甲获推荐恰在k不超过两倍d，等分由较多经营日决胜。若雇用日按全额计，就在d与两倍d之间改荐乙 | 只有两个双时点合格者，双方均满足近三年连续六个月经营要求，d为正，非经营持证雇用日不重叠，按邀请日既得资历比较。只核遴选委员会推荐，非主管最终决定
theorem tieBreak (commonV commonE d k : Nat) (more : 0 < d) :
    let a := commonV+d
    let b := commonE+k
    let preferred := ahead a commonE commonV b
    let fullDays := commonV+b < a+commonE ∨
      (commonV+b = a+commonE ∧ commonV < a)
    (preferred ↔ k ≤ 2*d) ∧
    ((preferred ∧ ¬fullDays) ↔ d < k ∧ k ≤ 2*d) ∧
    (fullDays → preferred) ∧
    (k = 2*d → preferred ∧ ¬ahead commonV b a commonE) := by
  dsimp only [ahead]
  omega

--@ 5902 5904 | 暂停期间不累积，暂停前不归零。甲暂停结束，双方仍为第一顺位，错把停牌期间算作持证雇用日会改荐甲的确切条件为乙的半日优势正但不超过该期间天数 | 同一经营日较多的甲，停牌在本次邀请前结束。已有资历均按本规章有效期内的全时日数，不外推撤销后重领、旧制资历、无过错关闭。均通过三年内连续六个月门槛
theorem pausedDays (va ea vb eb gap : Nat) (senior : vb < va) :
    let right := ahead va ea vb eb
    let credited := ahead va (ea+gap) vb eb
    let lead := 2*vb+eb - (2*va+ea)
    (right → credited) ∧
    ((credited ∧ ¬right) ↔ 0 < lead ∧ lead ≤ gap) ∧
    (lead = gap → gap > 0 → credited ∧ ¬right) ∧
    (gap = 0 → (right ↔ credited)) := by
  dsimp only [ahead]
  omega

--@ 5901 5902 5904 | 只在遴选日检查许可证会把邀请日暂停后恢复者当作合格，反向错误则放入后来暂停者。双时点还不同于两日期间每日都核 | 仅3.06(4)(c)指定两日的许可证分项，其余资格满足，许可种类适合，未撤销。中间暂停另以事实表示，不刻画因暂停不能有效提交申请的日期
theorem twoDates (atInvite during atChoice : Bool) :
    let checked := atInvite = false ∧ atChoice = false
    let alwaysValid := checked ∧ during = false
    ((atChoice = false ∧ ¬checked) ↔ atInvite = true ∧ atChoice = false) ∧
    ((atInvite = false ∧ ¬checked) ↔ atChoice = true ∧ atInvite = false) ∧
    ((checked ∧ ¬alwaysValid) ↔
      atInvite = false ∧ atChoice = false ∧ during = true) ∧
    (alwaysValid → checked) := by
  cases atInvite <;> cases during <;> cases atChoice <;> simp

--@ 5904 | 前两人资历和经营日都相同时不能凭后勤雇用日再切出严格顺序。要求主管裁量而不以雇用日拆分的精确位置 | 固定两名第一顺位、无其他合格者，经营日与非经营的持证雇用日均已经过计入、折算和排除规则，排练习及其他资历来源。不裁定主管应如何选择
theorem exactTie (va ea vb eb : Nat) :
    ((¬ahead va ea vb eb ∧ ¬ahead vb eb va ea) ↔ va = vb ∧ ea = eb) ∧
    ¬(ahead va ea vb eb ∧ ahead vb eb va ea) ∧
    (2*va+ea = 2*vb+eb → (ahead va ea vb eb ↔ vb < va)) := by
  unfold ahead
  omega


--@ 5880 5887 5889 | 推定收到决定后才可能请求听证时，至少有一个“既及时又能排期”的申请日，当且仅当寄决定不晚于第27日。若决定在第28日寄，三日推定已经穿过全部可行边界 | 三个中间日均开放，未提前得知结论。只作事实条件，不认为法律禁止在收到决定前申请。计算标签不保证机关实有空位
theorem afterReceipt (mailed : Nat) :
    (∃ a, mailed+3 ≤ a ∧ a ≤ mailed+30 ∧ feasible a 60) ↔ mailed ≤ 27 := by
  simp only [feasibleIff]
  constructor
  · rintro ⟨a,p⟩
    omega
  · intro hp
    exact ⟨mailed+3,by omega⟩

--@ 5880 5887 5889 | 若翻转顺序允许在寄行政复核决定时同时作有效的预先通知，一次预排听证可容纳之后三十天内的所有申诉日期，恰在决定寄出不迟于第30日。第28日寄的事例因此可恢复 | 仅为敏感性分析，假设预通知被认可且无须重新计算三十日前置期，明示申请不得晚于听证，未把预排视为已获准程序。其余事实与期限相同
theorem prebook (mailed : Nat) :
    (∃ h : Nat, mailed+30 ≤ h ∧ h ≤ 60 ∧
      ∀ a : Nat, mailed ≤ a → a ≤ mailed+30 → a ≤ h) ↔ mailed ≤ 30 := by
  constructor
  · rintro ⟨_,wh,hh,_⟩
    omega
  · intro early
    exact ⟨mailed+30,Nat.le_refl _,by omega,fun _ _ hx => hx⟩

--@ 5880 5887 5889 | 保留收到申请后十天内寄通知的基准，延长时间若足以覆盖逐日申请，也总能预留同一个听证日而各日另寄通知。若强求同一通知日，则延期多久都不能容纳完整申请窗 | 只谈日历标签与量词顺序，不把多个假想日期当作同一申请人实际多次申请。拘束分开看，未设人力容量约束
theorem commonSlot (mailed extension : Nat) :
    ((∀ a, mailed ≤ a → a ≤ mailed+30 → feasible a (60+extension)) ↔
      ∃ h, ∀ a, mailed ≤ a → a ≤ mailed+30 → ∃ n, schedule a n h (60+extension)) ∧
    ¬(∃ n, ∀ a, mailed ≤ a → a ≤ mailed+30 → ∃ h, schedule a n h (60+extension)) := by
  constructor
  · constructor
    · intro each
      have cap := (fullWindow mailed extension).1.mp each
      exact ⟨60+extension,fun a _ ha => ⟨a,by unfold schedule; omega⟩⟩
    · rintro ⟨h,one⟩ a ha hb
      obtain ⟨n,p⟩ := one a ha hb
      exact ⟨n,h,p⟩
  · rintro ⟨n,t⟩
    obtain ⟨_,early⟩ := t mailed (Nat.le_refl _) (by omega)
    obtain ⟨_,late⟩ := t (mailed+30) (by omega) (Nat.le_refl _)
    unfold schedule at early late
    omega

end MA.Rights73

#print axioms MA.Rights73.byAuthority
#print axioms MA.Rights73.feasibleIff
#print axioms MA.Rights73.restart
#print axioms MA.Rights73.mailRoom
#print axioms MA.Rights73.fullWindow
#print axioms MA.Rights73.marchCase
#print axioms MA.Rights73.minimalCore
#print axioms MA.Rights73.slack
#print axioms MA.Rights73.lateTail
#print axioms MA.Rights73.postmark
#print axioms MA.Rights73.pendingVR
#print axioms MA.Rights73.nonappearance
#print axioms MA.Rights73.prePlan
#print axioms MA.Rights73.mixedRuling
#print axioms MA.Rights73.informationVote
#print axioms MA.Rights73.scopeOfData
#print axioms MA.Rights73.intake
#print axioms MA.Rights73.twoFloors
#print axioms MA.Rights73.stages
#print axioms MA.Rights73.addedMandate
#print axioms MA.Rights73.upward
#print axioms MA.Rights73.twoCourses
#print axioms MA.Rights73.tieBreak
#print axioms MA.Rights73.pausedDays
#print axioms MA.Rights73.twoDates
#print axioms MA.Rights73.exactTie
#print axioms MA.Rights73.afterReceipt
#print axioms MA.Rights73.prebook
#print axioms MA.Rights73.commonSlot
