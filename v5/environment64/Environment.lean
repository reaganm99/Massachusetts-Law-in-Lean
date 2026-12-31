import Std
namespace MA.Environment64.Environment
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-400-timely-action-schedule-and-fee-provisions-0
-- https://www.mass.gov/regulations/310-CMR-4000-massachusetts-contingency-plan

-- 一项可跨场，不因涉及两个场地就把一项拆作两项。
def clash (applicant round : Nat → Nat) (sites : Nat → Nat → Prop) (i j : Nat) : Prop :=
  i ≠ j ∧ round i = round j ∧
    (applicant i = applicant j ∨ ∃ s, sites i s ∧ sites j s)

def grants (eligible : Nat → Prop) (applicant round : Nat → Nat)
    (sites : Nat → Nat → Prop) (funded : Nat → Prop) : Prop :=
  (∀ i, funded i → eligible i) ∧
    ∀ i j, funded i → funded j → ¬ clash applicant round sites i j

--@ 12205 | 任一项目存在含它的授予组合恰当它独立合格 | 仅就两项数量上限和给定个体资格，空组合及单项均可承受，索引只代表不同候选资助单，未计实际评审和预算
theorem grantProjection (eligible : Nat → Prop) (applicant round : Nat → Nat)
    (sites : Nat → Nat → Prop) (i : Nat) :
    (∃ funded, grants eligible applicant round sites funded ∧ funded i) ↔ eligible i := by
  constructor
  · rintro ⟨f,⟨h,_⟩,hi⟩
    exact h i hi
  · intro h
    refine ⟨fun j => j = i,⟨?_,?_⟩,rfl⟩
    · rintro j rfl
      exact h
    · rintro j k hj hk bad
      exact bad.1 (hj.trans hk.symm)

--@ 12205 | 数量限制对所有逐一合格组合均无改变恰当任意两个合格项目不在同一轮撞申请人或共用任何一场地 | 一项申请可跨场，同一项不自撞，跨轮另核其余规则；单独考察本条，不推准予请求权
theorem grantNeutrality (eligible : Nat → Prop) (applicant round : Nat → Nat)
    (sites : Nat → Nat → Prop) :
    (∀ funded, (∀ i, funded i → eligible i) → grants eligible applicant round sites funded) ↔
    ¬ ∃ i j, eligible i ∧ eligible j ∧ clash applicant round sites i j := by
  constructor
  · rintro h ⟨i,j,ei,ej,bad⟩
    have subset : ∀ k, k = i ∨ k = j → eligible k := by
      rintro k (rfl|rfl)
      · exact ei
      · exact ej
    exact (h _ subset).2 i j (.inl rfl) (.inr rfl) bad
  · intro h f hf
    exact ⟨hf, fun i j fi fj bad => h ⟨i,j,hf i fi,hf j fj,bad⟩⟩

def pairGrant (shared left right : Bool) (a b budget : Nat) : Prop :=
  (if left then a else 0) + (if right then b else 0) ≤ budget ∧
    ¬ (shared = true ∧ left = true ∧ right = true)

--@ 12205 | 镇委员会和独立社区团体两份异场改同场各自授予选项不变，损失仅是可负担的双授予 | 同轮、每项均合其他资格且单独可负担，按固定金额的假设预算比较；只观测上限内选项，不论实际竞争顺位
theorem twoApplicants (a b budget : Nat) (ha : a ≤ budget) (hb : b ≤ budget)
    (shared choice left right : Bool) :
    ((∃ t, pairGrant shared choice t a b budget) ∧
     (∃ t, pairGrant shared t choice a b budget)) ∧
    ((pairGrant false left right a b budget ∧ ¬ pairGrant true left right a b budget) ↔
       left = true ∧ right = true ∧ a + b ≤ budget) := by
  constructor
  · refine ⟨⟨false,?_⟩,⟨false,?_⟩⟩ <;> cases choice <;> simp [pairGrant,ha,hb]
  · cases left <;> cases right <;> simp [pairGrant]

--@ 12205 | 同场上限相对只核两份固定数额预算完全冗余当且仅当总额高于预算 | 同轮两人各一申请，共用同一场地，独立合格，未设金额可裁减；假设预算并非实际轮次数据
theorem budgetAlreadyBlocks (a b budget : Nat) :
    (∀ x y, pairGrant false x y a b budget ↔ pairGrant true x y a b budget) ↔
      budget < a + b := by
  constructor
  · intro h
    have hh := h true true
    simpa [pairGrant] using hh
  · intro h x y
    cases x <;> cases y <;> simp [pairGrant,Nat.not_le_of_lt h]

--@ 12205 12206 | 两个合格主体可争同一场，但自身属于责任人或本场实施人、无法接收资金、不当限制公众参与均失资格；场地本身也须合条件 | 假定均属受影响主体类别，三类肯定场地事由归并，永久解决排除限已分级提交有效文本，完成声明另计
theorem eligibility :
  let f := fun (tier listed regulated unfinished solution completion entity shutsOut involved : Bool) =>
    (tier || listed || (regulated && unfinished)) && !(tier && solution) && !completion &&
      entity && !shutsOut && !involved
  f true false false true false false true false false = true ∧
  f true true false false true false true false false = false ∧
  f false false true false false false true false false = false ∧
  f false false true true false false false false false = false ∧
  f false true false true false false true true false = false ∧
  f true false false true false false true false true = false := by decide

--@ 12205 | 其他来源不直接冲减单项上限；另受项目总成本约束时机械抵扣会漏掉哪些资助额 | 固定其他来源为计入总资助的既获款，无其他超过成本情形；正数请求，外加不超过成本
theorem wrongOffset (amount other ceiling cost : Nat) (positive : 0 < amount) :
    (amount ≤ ceiling ∧ amount + other ≤ cost ∧ ¬ (amount ≤ ceiling - other)) ↔
    amount ≤ ceiling ∧ ceiling < amount + other ∧ amount + other ≤ cost := by omega

--@ 12207 11862 | 公众参与法律建议可列，诉讼不得列；现场观察另需行动方与业主或经营人许可，未由本规自动取得私人进入权 | 固定不涉及机关人员或承包人，独立项目，现场未另取授权且业主或经营人有权同意进入，其余安全与不干扰条件已具
theorem eligibleActivities :
  let f := fun (advice adversary respondent owner operator : Bool) =>
    (advice && !adversary,respondent && (owner || operator),owner || operator)
  f true false true false true = (true,true,true) ∧ f true true true false false = (false,false,false) ∧
  f true false false true false = (true,false,true) := by decide

--@ 12208 12209 | 首告与延长均要双渠道，迟交以获延后的实际收件限判断 | 设按期授予延期并给定最终期限，首项、次项是各自公示合规，末项仅看收件，不以漏公告推定申请失权
theorem grantPeriods :
  let f := fun (press web renewedPress renewedWeb : Bool) (due extra received : Nat) =>
    (press && web,renewedPress && renewedWeb,decide (received ≤ due + extra))
  f true true true false 20 5 25 = (true,false,true) ∧
  f true false true true 21 5 27 = (false,true,false) ∧
  f true true true true 21 5 26 = (true,true,true) := by decide

--@ 12210 12211 | 排名不等于授予，签约并经审计长接受才视为授予，报销还须实支与单证 | 假定已列本轮优先名单，款项限已发生成本且协议其余条件均满足，不直接判付款到期
theorem awardStage :
  let f := fun (parties comptroller incurred evidence : Bool) =>
    (parties && comptroller,parties && comptroller && incurred && evidence)
  f true false true true = (false,false) ∧ f true true false true = (true,false) ∧
  f true true true false = (true,false) ∧ f true true true true = (true,true) := by decide

--@ 12212 12213 12214 | 受领人不得转移责任，承包商另存三年至争议终结较晚时，合理查账与到场检查的通知条件不同 | 固定有专业承包商且所查资料涉及未决争议与否，按末笔款整年，现场在项目实施地点，末两项仅本条合理时点及通知门槛
theorem oversight :
  let f := fun (delegated dispute reasonable notice : Bool) (years : Nat) =>
    (!delegated,decide (years < 3) || dispute,reasonable,reasonable && notice)
  f true false true false 2 = (false,true,true,false) ∧
  f false true true true 3 = (true,true,true,true) ∧
  f false false false true 4 = (true,false,false,false) := by decide

--@ 12197 12198 12201 | 受规场地不因私人实施而免一般参与职责，专项计划另征意见且相关重大者纳入 | 一个实施主体，政府可另自办；最后两项区分主动征集与已知相关重大意见的纳入，普通场地仍须考虑意见
theorem publicParticipation :
  let f := fun (agency pip relevant material : Bool) =>
    (agency,!agency,pip,pip && relevant && material)
  f false false true true = (false,true,false,false) ∧ f false true true false = (false,true,true,false) ∧
  f true true true true = (true,false,true,true) := by decide

--@ 12199 12200 | 逾十或正十签名与十名合资格居民有别；私方实施须同时抄主管，二十日内书面复信且邮件送达须同意和成功 | 固定同一受影响城市、适格场地，其他形式已足，末项只测回信时间和电子方式，未以抄件瑕疵否定法定权
theorem petitionSignatures :
  let f := fun (total locals days : Nat) (agency copied consent delivered : Bool) =>
    (decide (total ≥ 10),decide (locals ≥ 10),agency || copied,decide (days ≤ 20) && consent && delivered)
  f 10 9 20 false true true true = (true,false,true,true) ∧
  f 10 10 21 true false true true = (true,true,true,false) ∧
  f 11 10 18 false false false true = (true,true,false,false) ∧
  f 10 10 20 false true true false = (true,true,true,false) := by decide

--@ 12200 | 已交永久解决声明通常排出计划指定，但无效且须后续响应或另指定适当可重新进入范围；多数人草案前方准撤回 | 已分类，审查第3项资格而非当然重启；适式书面撤回、原签署人数正且无重复，余通知仍须履行
theorem petitionExceptions :
  let f := fun (solution invalid more directed draft : Bool) (signed withdrew : Nat) =>
    (!solution || directed || (invalid && more),!draft && decide (signed < 2 * withdrew))
  f true true false false false 10 5 = (false,false) ∧
  f true true true false false 10 6 = (true,true) ∧
  f true false false true true 11 10 = (true,false) := by decide

--@ 12199 12201 | 专案会议八十日上限和提前十四日公告压缩最迟公告日，法定公告替代普通广告须贵足两成或拒刊 | 两主张分别审查，合条件请愿日为零，假设公告日与会日可办且无顺延，广告同版、法定公告基准价为正，发新闻稿等另足
theorem meetingRange (notice ad legal : Nat) (refuses : Bool) :
    (∃ meeting : Nat, notice + 14 ≤ meeting ∧ meeting ≤ 80 ∧
      (refuses = true ∨ 100 * ad ≥ 120 * legal)) ↔
    notice ≤ 66 ∧ (refuses = true ∨ 5 * ad ≥ 6 * legal) := by
  constructor
  · rintro ⟨m,hk,hl,hr⟩
    cases refuses <;> simp at * <;> omega
  · intro h
    exact ⟨80,by omega,by decide,by cases refuses <;> simp at * <;> omega⟩

--@ 12200 12201 | 终止后重指定须新请愿，现有指定内另有应报释放只须此支书面通知；在分级前超第一阶段且公告后三十日内请愿扩大追溯 | 先后两项分别指重指定与原指定新释放，第三项只问特别回溯至全部响应；未将未及时请愿解释为无权
theorem continuingDesignation :
  let f := fun (ended freshRelease preTier : Bool) (elapsed : Nat) =>
    (ended,!ended && freshRelease,preTier && decide (elapsed ≤ 30))
  f true true true 30 = (true,false,true) ∧ f false true true 31 = (false,true,false) ∧
  f false false true 30 = (false,false,true) := by decide

--@ 12202 12199 | 业主超过五十可经批准改方式，卫生部门须先获告知并说明替代办法；边界剔除后新信息起三十日内更正 | 固定已先通知主管，后项仅按采用头等邮寄且用邮戳日，时间已含适用顺延；先前已受告，实质资料另足
theorem propertyNotice :
  let f := fun (owners : Nat) (approved healthPrior explained : Bool) (postmark : Nat) =>
    (decide (owners > 50) && approved && healthPrior && explained,decide (postmark ≤ 30))
  f 50 true true true 30 = (false,true) ∧ f 51 true true true 31 = (true,false) ∧
  f 51 true false true 29 = (false,true) ∧ f 51 true true false 30 = (false,true) := by decide

--@ 11859 11871 | 通报义务或实际响应即能入计划，未受监督不排除；实际实施人另须保护敏感人群、必要空气监测与法定工人方案 | 固定麻州已发生或威胁释放，未有另行响应义务，末项是三项的违反筛查
theorem publicSafety :
  let f := fun (notify action sensitive necessary monitor workerLaw plan : Bool) =>
    (notify || action, action && (!sensitive || (necessary && !monitor) || (workerLaw && !plan)))
  f true false false false false false false = (true,false) ∧ f false true true true false false false = (true,true) ∧
  f false true true false false true false = (true,true) ∧ f false true true false false false false = (true,false) := by decide

--@ 11860 | 二〇一四年初次一级证申请取消先于一般生效日，被错误延后的多要求，窗口精确在四月二十五日至六月十九日 | 旧条件均已满足，日期为合法历史日期，初次以外分支不论，排另有过渡规则，不把第10项可选择分级解释为强制
theorem staggered2014 (date : Nat) (initial : Bool) :
    let obsolete := initial && decide (date < 20140620)
    let correct := initial && decide (date < 20140425)
    (obsolete ≠ correct ↔ initial = true ∧ 20140425 ≤ date ∧ date < 20140620) ∧
    (correct = true → obsolete = true) := by
  cases initial <;> simp <;> omega

--@ 11864 11868 11869 11870 | 状态报告同时涉及声明、专业签章日期、说明相反重要信息及分析可靠；雇主保存意见依据至少五年与设计寿命较晚者 | 已属专业意见，主管收到永久解决文件日起算，设计寿命终点与当前均以相对整年给定，报告有重要相反资料
theorem signedOpinion :
  let f := fun (attested professional contrary valid : Bool) (years designEnd : Nat) =>
    (attested && professional && contrary && valid,decide (years < max 5 designEnd))
  f true true false true 5 7 = (false,true) ∧ f false true true true 5 4 = (false,false) ∧
  f true true true true 4 4 = (true,true) ∧ f true true true false 8 7 = (false,false) := by decide

--@ 11872 11867 | 纵容他人违反环境限制亦列禁，依法属违反时产生可反驳推定；优势证据反驳不消既存义务 | 固定既有法定成本负担，首项为违反、次项为推定尚存；未推事实反面、罚款或追索范围
theorem irreparable :
  let f := fun (direct tolerated caused rebutted : Bool) =>
    let violation := direct || tolerated || caused
    (violation,violation && !rebutted)
  f false true false true = (true,false) ∧ f false false true false = (true,true) ∧
  f false false false false = (false,false) := by decide

--@ 11873 11874 11880 | 变更增加暴露潜在且欠评估与响应，适格人知情即报；监测井停服未适当退役仍须维护，干扰预定监测亦在禁内 | 评价与追加均必需，固定变更时业主本人；后三项中井为独立对象，干扰已确定为非法
theorem continuingProtection :
  let f := fun (changed knows evaluation response decommissioned pendingInterference : Bool) =>
    (changed && knows && !evaluation && !response,!decommissioned,pendingInterference)
  f true true false false false false = (true,true,false) ∧
  f true false false false false true = (false,true,true) ∧
  f false false false false true true = (false,false,true) := by decide

--@ 11875 11876 | 交件及留件不得误导不取决于明知，明知未完整制作应交文件是另一门槛 | 已作所列不完整陈述，适用范围由交件或留件决定，末项固定为应交材料，不对主观过错罚则下结论
theorem falseFile :
  let f := fun (sent held incomplete knows : Bool) =>
    (sent && incomplete,held && incomplete,knows && incomplete)
  f false true true false = (false,true,false) ∧ f true false true false = (true,false,false) ∧
  f false false true true = (false,false,true) ∧ f true true true true = (true,true,true) := by decide

--@ 11877 11878 11875 | 不可抗力促成延误时书面预警与减损并重，释放通知不入普通分支，第0560项延误另循专规，预期违期可另被要求担保 | 已有法定交件或响应期间，排第172项，普通分支只测事前与及时，未将不可抗力当自动延期
theorem timelyAssurance :
  let f := fun (force notice tier prompt before mitigate likely : Bool) =>
    (force && !notice && !tier && !(prompt && before && mitigate),tier,likely)
  f true false false true false true true = (true,false,true) ∧
  f true true false false false false false = (false,false,false) ∧
  f false false true false false false true = (false,true,true) := by decide

--@ 11879 11860 | 二〇〇六年四月三日已在适用范围的主动维护，危险或重大迁移状态改变首次报送路径；第3项排除约束后续报告 | 分别核过渡首报与当期报告，前项非一般生效推定，已确定必须首报，无危险与迁移时随下次状态报告交
theorem monitoringTransition :
  let f := fun (hazard migration active excepted : Bool) =>
    (hazard || migration,!(hazard || migration),active && !excepted)
  f false false true false = (false,true,true) ∧ f false true true true = (true,false,false) ∧
  f true false false false = (true,false,false) := by decide

--@ 11865 12185 12186 12187 | 第九条命令申诉中有迫切危险可临时执行，明示书面第十条乙项命令履行后争议责任或主张抗辩可在九十日内具文求偿 | 其余文书要素已具，包括场址号与命令案号，期限按调整后视同提交，第二项固定实际履行，排其他途径
theorem pendingAppeal :
  let f := fun (present risk express dispute defense itemized : Bool) (days : Nat) =>
    (present || risk,express && (dispute || defense) && itemized && decide (days ≤ 90))
  f true false true true false true 90 = (true,true) ∧
  f false true true false true true 91 = (true,false) ∧
  f true false false false true true 80 = (true,false) ∧ f true true true true false false 4 = (true,false) := by decide

--@ 12185 12188 12189 | 申请主张不等于认定，部分拒绝也不走裁决程序，部分准予仍须合理善意与实质免责门槛 | 假设适式履行并及时提出；结果按百分比给定，只核准予必要条件和有无非裁决的拒绝部分
theorem reimbursementMerits :
  let f := fun (notLiable defense reasonable goodFaith : Bool) (granted : Nat) =>
    ((notLiable || defense) && reasonable && goodFaith,decide (granted < 100))
  f true false true true 65 = (true,true) ∧ f false false true true 0 = (false,true) ∧
  f false true true false 0 = (false,true) ∧ f false true true true 100 = (true,false) := by decide

--@ 12177 12178 12179 12180 | 留置权优先所及未登记权益人即使姓名或地址不明仍享听证，报刊送达另有条件，通知须载放弃要求与避免设权的偿付方式 | 固定非业主、未登记权益知情范围含权益本身，知情截点及送达时事实一致，未放弃；前项是告知义务，余为听证资格、公告渠道、通知内容
theorem priorityNotice :
  let f := fun (priority recorded known waiver payment : Bool) =>
    (priority && (known || !recorded),priority,priority && !recorded && !known,waiver && payment)
  f true true false true true = (false,true,false,true) ∧
  f true false false false true = (true,true,true,false) ∧
  f true false true true false = (true,true,false,false) ∧
  f false false true true true = (false,false,false,true) := by decide

--@ 12181 12182 | 书面否认设权依据防放弃，不当然逐项争事实，明示否认的事实才由主管证明合理可能 | 非业主已知权益人由发出日起、未知而公告者由刊登日起，按适用程序已审定收件日，固定无顺延，第二项为开庭时指定事实
theorem denyFacts :
  let f := fun (elapsed : Nat) (basis fact : Bool) =>
    (basis && decide (elapsed ≤ 21),basis && decide (elapsed ≤ 21) && fact)
  f 21 true false = (true,false) ∧ f 20 true true = (true,true) ∧ f 22 true true = (false,false) ∧
  f 18 false true = (false,false) := by decide

--@ 12172 12173 12174 12175 | 州成本回收按发生日起界，足额付覆盖期费用并履行者排除；两人员工分项工时费再加间接费与外付 | 取一九九三年十月一起初始时薪间接费二十七元三十一分尚未调整之期，固定两种时薪分计，记录含成本账，早期可另追
theorem recoveryTotal :
  let f := fun (date hoursA hoursB invoices : Nat) (paid acts ledger : Bool) =>
    (decide (19931001 ≤ date) && !(paid && acts),ledger,
     hoursA * 2000 + hoursB * 3000 + (hoursA + hoursB) * 2731 + invoices)
  f 19930930 2 1 500 false true true = (false,true,15693) ∧
  f 19931001 2 1 500 true true true = (false,true,15693) ∧
  f 19931001 1 1 200 true false false = (true,false,10662) := by decide

--@ 12190 12191 | 选择日期不早于二〇一四年四月二十五日的机关行动或十乙命令场地可建专项档，即时响应不入 | 仅问可选第1300程序，不选仍留一般档，日期合法
theorem selectRecord :
  let f := fun (date : Nat) (dept order immediate : Bool) =>
    decide (date ≥ 20140425) && (dept || order) && !immediate
  f 20140424 true false false = false ∧ f 20140425 false true false = true ∧
  f 20140425 true false true = false ∧ f 20140620 false false false = false := by decide

--@ 12192 12193 | 档案结案须闭评、重大意见回复入档和选择报告，追加拟办或显著不同已办可重开并再告 | 非紧急一般分支，重开以已实际认证为前提，再告测二十一日提前量及意见机会
theorem certifyRecord :
  let f := fun (review response report extra different reopened comments : Bool) (lead : Nat) =>
    (review && response && report,extra || different,reopened && !(comments && decide (lead ≥ 21)))
  f true true false false false false true 21 = (false,false,false) ∧
  f true true true true false true true 20 = (true,true,true) ∧
  f true true true false true true false 21 = (true,true,true) ∧
  f true true true true true true true 21 = (true,true,false) := by decide

--@ 11866 11921 12194 12195 | 请求保护商业秘密仍交全文，认定保密才入保密卷；索引记位置可不在本区保存，调阅义务不及保密卷 | 固定重要资料属可另存技术文献，申请有效，保密不可摘要且无可分公开部分；依法披露仅指第0011项不阻却
theorem confidentialRecord :
  let f := fun (requests determination indexed review enforcement : Bool) =>
    let secret := requests && determination
    (requests,secret,indexed,review && !secret,secret && enforcement)
  f true false true true false = (true,false,true,true,false) ∧
  f true true true true true = (true,true,true,false,true) ∧
  f true true false false false = (true,true,false,false,false) := by decide

--@ 12162 12163 | 永久解决文件收件起随机两年、定向五年后受限，活动用途限制可穿透两者，漏存文件仅在定向事由；适用标准锁定收件时 | 固定非专业评估意见路线，按周年是否已过，超期事由已为机关合理相信且无其他，最后项取标准修订日与收件日比较
theorem auditWindow :
  let f := fun (pastTwo pastFive restriction omitted : Bool) (received revision : Nat) =>
    (restriction || !pastTwo,restriction || !pastFive || omitted,decide (revision ≤ received))
  f true true false true 20200101 20230401 = (false,true,false) ∧
  f true true true false 20170101 20170101 = (true,true,true) ∧
  f true false false false 20230101 20230401 = (false,true,false) ∧
  f true true false false 20190101 20230401 = (false,false,false) := by decide

--@ 12165 12166 12167 | 仅阅机关或公共档免两端稽核通知，可能妨碍执法仅免结果通知，已获告者可续行动除有相反命令 | 以是否全程仅阅卷判断有无事前通知义务，末项检验实际已通知者的继续资格
theorem auditNotices :
  let f := fun (readingOnly jeopardy informed halt : Bool) =>
    (!readingOnly,!readingOnly && !jeopardy,informed && !halt)
  f true false false false = (false,false,false) ∧ f false true true false = (true,false,true) ∧
  f false false true true = (true,true,false) := by decide

--@ 12168 12169 12170 | 跟进计划无决定逾九十日须实施，适时变更无书面决定逾二十一日推准，完成后交报告仍保成本义务 | 分属无决定两申请，变更适时书面且非附条件核准，另项目已获批，报告抽验专业意见和已取得数据
theorem silenceAtAudit :
  let f := fun (elapsed : Nat) (finished opinion data liability : Bool) =>
    (decide (elapsed > 90),decide (elapsed > 21),finished && !(opinion && data),liability)
  f 21 false false false true = (false,false,false,true) ∧ f 22 true true false true = (false,true,true,true) ∧
  f 90 true true true true = (false,true,false,true) ∧ f 91 true false true false = (true,true,true,false) := by decide

--@ 11919 | 合法请求无偿清除民事赔偿保护与潮区石油救助保护分别适用；人身损害例外与重大过失范围不同 | 固定两案次序，第二案非责任人且行动合法合规，首案为一般无偿协助且仅测第2项，不判断其他法优先
theorem volunteerRelief :
  let f := fun (requested free tidal bodily gross willful : Bool) =>
    (requested && free && !(gross || willful),tidal && !(bodily || gross || willful))
  f true true true true false false = (true,false) ∧
  f true false true false false false = (false,true) ∧
  f true true true false true false = (false,false) := by decide

--@ 11920 11923 | 口头责任通知须书面跟进，附中期日须书面；未及时请求延长引合理推定且可反驳，漏通知不自行消除追偿 | 前两项为口头后未书面和设定形式，第三项适当设限后另测，不把申请当批准
theorem interimDecision :
  let f := fun (oral follow written timely rebutted recoverable : Bool) =>
    (oral && !follow,written,!timely && !rebutted,recoverable)
  f true false false true false true = (true,false,false,true) ∧
  f false false true false true true = (false,true,false,true) ∧
  f true true true false false false = (false,true,true,false) := by decide

--@ 11922 11929 11862 | 机关人员合理通知合理时点可调查，私人合理努力未果可申请但仍须事先抄送，书面授权路径还要求同意 | 固定适格身份和必要目的，送达对象同时拥有经营，不涉搜查令或独立法源；后项为已授权后的另一步
theorem accessLimits :
  let f := fun (time notice exhausted copy authorized consent : Bool) =>
    (time && notice,exhausted && copy,authorized && consent)
  f true true true true true false = (true,true,false) ∧ f true false true false true true = (false,false,true) ∧
  f false true false true false true = (false,false,false) := by decide

--@ 11925 11869 | 专业意见签名印章齐即可能形成在册义务，缺日期仍有格式问题；登记后终止聘用须二十一日内书面报 | 固定主管已经收到唯一相关文件，已给足认定时间，报送日按适用规则确定
theorem sealAndDate :
  let f := fun (sign sealedForm dated : Bool) (days : Nat) =>
    (sign && sealedForm && dated,sign && sealedForm,sign && sealedForm && decide (days > 21))
  f true true false 22 = (false,true,true) ∧ f true false true 22 = (false,false,false) ∧
  f true true true 21 = (true,true,false) := by decide

--@ 11926 11927 11928 | 未获必要许可或未按条件行事可致认定不合规，与无人做必要响应均可引介入；技术不能须第三阶段报告排除暂时及永久可行方案 | 固定机关已识别所示许可瑕疵且无其他违约，末项仅检验已适时书面报告的必要门槛，不保证免除
theorem intervention :
  let f := fun (started permit conditions report temporary permanent : Bool) =>
    (!started || (started && !(permit && conditions)),report && !temporary && !permanent)
  f false false false true true false = (true,false) ∧ f true true true true false false = (false,true) ∧
  f true true false false false false = (true,false) ∧ f true false true true false true = (true,false) := by decide

--@ 11924 12208 | 主管发布一级名录年度频次与每次名录附资助消息不同，承办人的其他公告仍要附 | 固定一九九四年后正常年度示两份公告的附加项，首数计当年完整名录发布次数，其他私人公告另计
theorem annualLists :
  let f := fun (publications : Nat) (first second other : Bool) =>
    (decide (publications ≥ 1),first && second,other)
  f 1 true false true = (true,false,true) ∧ f 2 true true false = (true,true,false) ∧
  f 1 true true true = (true,true,true) := by decide

--@ 11900 11901 11902 | 申请人公共机关与私人分支不同，综合期申请允许同交分级但不宜迟交；实质反对意见即使形式全备仍是可拒事由 | 固定适格私人或政府，私人其他要件已足，支持信须各市镇；只测综合期延长，申请费用含齐，拒绝为可选
theorem projectApplication :
  let f := fun (government supported : Bool) (tier application : Nat) (fee correct opposition : Bool) =>
    (government || supported,decide (tier ≤ application),fee && correct,opposition)
  f true false 20 20 true true true = (true,true,true,true) ∧
  f false false 19 20 true true false = (false,true,true,false) ∧
  f false true 21 20 false true false = (true,false,false,false) := by decide

def extendedEnd (firstDay dayCorrection : Nat) := firstDay + 71 + dayCorrection
def statedEffect (notice carry : Nat) := notice + 36 + carry

--@ 11902 11909 | 孤立读第0070项第4款的延审无条件推准分支，附条件成就的表述生效日早于推准日的充要条件是通知日与各自顺延满足对应不等式 | 申请及费用收件较晚日次日计第一日；通知日起算不计当日。延审有效，至第七十二日无否决或附条件决定，未书面另延
theorem effectiveBefore (start notice endCarry effectCarry : Nat) :
    statedEffect notice effectCarry < extendedEnd start endCarry ↔
      notice + effectCarry < start + 35 + endCarry := by
  unfold statedEffect extendedEnd
  omega

--@ 11902 11909 | 按附表孤立取通知后三十六日上限，与单读第0070项第4款相比，提前区间恰为前一门槛至后一门槛前 | 仅看无决定且生效日早的分支，不在此题适用提前补时，时间均以适用届满后才观察，不从以后条件推当时有权
theorem prematureDecision (start notice observed : Nat)
    (early : notice < start + 35) :
    ((statedEffect notice 0 ≤ observed) ≠ (extendedEnd start 0 ≤ observed)) ↔
    notice + 36 ≤ observed ∧ observed < start + 71 := by
  unfold statedEffect extendedEnd
  constructor
  · intro h
    by_cases e : notice + 36 ≤ observed
    · exact ⟨e,by
        apply Nat.lt_of_not_ge
        intro h'
        apply h
        exact propext ⟨fun _ => by omega,fun _ => by omega⟩⟩
    · exact False.elim (h (propext ⟨fun _ => by omega,fun _ => by omega⟩))
  · rintro ⟨lo,hi⟩ h
    have : start + 71 + 0 ≤ observed := h.mp (by omega)
    omega

--@ 11901 11902 11909 | 同日收齐，十五日发延审，第五十一日是若获推准所列的生效算点，单读第0070项第4款尚未推准且第六十日拒绝可阻断该支 | 以收件日为零且次日第一日，末日开门，假定有效延审；迟于通知后三十六日的决定仅测第4项句法阻断，未断其独立效力
theorem noticeFifteen :
  let f := fun (complete fee notice decision elapsed : Nat) (denialOrConditional : Bool) =>
    let endDay := extendedEnd (max complete fee + 1) 0
    let effect := statedEffect notice 0
    (effect,endDay,decide (elapsed ≥ endDay) && !(denialOrConditional && decide (decision < endDay)))
  f 0 0 15 0 51 false = (51,72,false) ∧ f 0 0 15 0 72 false = (51,72,true) ∧
  f 0 0 15 60 72 true = (51,72,false) ∧ f 0 0 15 35 71 true = (51,72,false) := by decide

--@ 11902 11903 11904 11905 11906 | 变更和移转承接剩余期，获准延长默认两年且未消旧违约；三路分别核地块理由、受让人同意和延长专业意见，事件通知仍在 | 固定持有人已签通用文件，附加认证与披露均足，月份给定，剩余期短于两年，届期内实际迟交未获豁免；末列另审通知合规
theorem durationChange :
  let f := fun (months : Nat) (reason consent opinion late notified : Bool) =>
    (if reason then months else 0, if consent then months else 0, if opinion then 24 else 0,late,notified)
  f 5 true false true true false = (5,0,24,true,false) ∧
  f 14 false true true false true = (0,14,24,false,true) ∧ f 7 true true false true true = (7,7,0,true,true) := by decide

--@ 11907 11908 | 交回需书面加状态报告，提交永久解决等也终止；撤销停证另有事由、意向预告与后续重新定期 | 第一项取主动交回与永久解决，假定未过期且未证明无释放；后二项在另一有效许可上以欠费为唯一事由，听证权说明在预告中
theorem permitEnd :
  let f := fun (written report permanent feesUnpaid intent revoked more : Bool) =>
    ((written && report) || permanent,feesUnpaid && intent,revoked && more)
  f true false false true false false true = (false,false,false) ∧
  f false false true true true true false = (true,true,false) ∧
  f true true false true true true true = (true,true,true) := by decide

--@ 11897 11898 12167 | 稽核结论通常须发但单凭结论无听证，随附或后发行政罚意向、命令可独立进入两路，另案资助拒绝不得拼入 | 第一项是是否强制出具通知，余项为指定对象可申请，给定确有结论和适格附带决定，不以发现违规推定发行，罚款适用第5章
theorem hearingAttachment :
  let f := fun (recordsOnly jeopardy penalty order findings grantDenied : Bool) =>
    (!(recordsOnly || jeopardy),penalty,order,
     (if findings || grantDenied then some false else none))
  f false false false false true true = (true,false,false,some false) ∧
  f true false true false true false = (false,true,false,some false) ∧
  f false true false true true true = (false,false,true,some false) ∧
  f false false true true true true = (true,true,true,some false) ∧
  f false false true false false false = (true,true,false,none) := by decide

--@ 11882 11883 11885 11886 | 达报告浓度的油类非其他危废选择提单路径时，许可接收地与前九项先具，有限清除可免追踪号，收讫签名在运输完成后 | 固定适用第30.252条第2项且所需签字一应齐，前九项中仅测试追踪号与两种审批签法，未否定联单替代
theorem ladingStages :
  let f := fun (approved limited tracking lsp dept complete receiver : Bool) =>
    (approved && (limited || tracking) && (lsp || dept),complete && !receiver)
  f true true false false true false false = (true,false) ∧ f true false false true false false false = (false,false) ∧
  f false true false true false false true = (false,false) ∧ f true false true true false true false = (true,true) := by decide

--@ 11884 11885 11887 | 非油散装危废原址贮存超过九十日须下一件出具记录，另一提单原址案一百二十日内特定计划只影响移出期，安全义务不去 | 两组不同废物并列，提单例无第4项异地临时情形，合格计划已给具体安排，后项只测安全存放及可行时避敏感者
theorem temporaryStorage :
  let f := fun (days filed : Nat) (plan secure practicable nearby : Bool) =>
    (decide (days > 90),decide (days > 120) && !(plan && decide (filed ≤ 120)),
      secure && !(practicable && nearby))
  f 90 0 false true true true = (false,false,false) ∧
  f 121 120 true true false true = (true,false,true) ∧ f 121 121 true false false false = (true,true,false) := by decide

--@ 11889 11890 11891 11892 | 地表排放、公共管网与非公处理三条路线各自的许可不同，联邦紧急排除不替代州要求；外运另受废物管理 | 分测候选路径，地表联邦证适用，公共路径另有地方条件且接收非强制，非公路径处理能力另足，末项为是否引致第三十节外运管理
theorem outlets :
  let f := fun (federal emergency stateOrExempt sewerExempt terms specific exported : Bool) =>
    ((federal || emergency) && stateOrExempt,sewerExempt && terms,specific && terms,exported)
  f false true false true true false false = (false,true,false,false) ∧
  f true false true false true true true = (true,false,true,true) ∧
  f false false true true false true false = (false,false,false,false) := by decide

--@ 11893 11894 11895 | 废水与添加剂在地表路径的明文条件不同，渗入建筑两者均受限，地下水隆起条款对添加剂明限地下施用，监测报告另测完整性 | 只问第1款两项筛查，未推许可；废水在地表或地下排放且需交状态报告，末项含另行采集的全部相关数据
theorem additiveScope :
  let f := fun (infiltration mounding subsurface basic other : Bool) =>
    (!(infiltration || mounding),!(infiltration || (mounding && subsurface)),basic && other)
  f false true false true false = (false,true,false) ∧
  f false true true true true = (false,false,true) ∧ f true false false false true = (false,false,false) := by decide

--@ 11896 | 修复排气的一百磅条件不含正好一百，显著风险以下另循事前专业意见，主管明令优先 | 固定属第3款甲项指定系统，乙项其他条件均合，第三款以外条件另核，不作工程建议
theorem writtenOverride :
  let f := fun (pounds : Nat) (lowRisk prior order : Bool) =>
    !order && (decide (pounds < 100) || (lowRisk && prior))
  f 100 true false false = false ∧ f 99 false false false = true ∧
  f 100 true true false = true ∧ f 99 true true true = false := by decide

--@ 11910 11911 11912 11913 | 联邦方案未决前有合规且后续受管或已审无意见等可构成充分监管；不免成本，联邦项目以外响应仍可调查并依法介入 | 只测无决定时支路及已审无意见支路，其他充分事由假定无，独立非联邦行动由主管合理判定必要
theorem federalReview :
  let f := fun (decision compliant future noComment liability separate necessary : Bool) =>
    ((!decision && compliant && future) || (decision && noComment),liability,separate && necessary)
  f false true false false true true true = (false,true,true) ∧
  f true false false true true false false = (true,true,false) ∧
  f false true true false false true false = (true,false,false) := by decide

--@ 11914 11915 11916 12200 | 三类他管设施同排单独一百二十日通知，但参与计划资格所需评估不同 | 固定非主管实施且分别已满足各自许可和其他准则，非同时触发较快通知；前两类比较联邦评估与危废等效，末类需固废初评或相当，排其他指定资格
theorem adequatePrograms :
  let f := fun (slow rcra comparable initial solidEquivalent : Bool) =>
    (!slow,rcra,rcra || comparable,initial || solidEquivalent)
  f true false true false false = (false,false,true,false) ∧
  f false true false false true = (true,true,true,true) ∧ f true false false true false = (false,false,false,true) := by decide

--@ 11917 11918 11886 | 持证辐射设施仅放射事项入特别认可；海警响应另排责任人，提单专业与应报通知不因一般豁免消失 | 两场分测，一方已持证且受监管，另一方为指定航道油及适格行动；第三项为特定提单需聘专业人，末项给定通报基础义务
theorem narrowFederal :
  let f := fun (radio rp lading reportable : Bool) =>
    (radio,!rp,!rp && lading,reportable)
  f false false true true = (false,true,true,true) ∧ f true true true true = (true,false,false,true) ∧
  f true false false false = (true,true,false,false) := by decide

--@ 11932 11933 11937 | 下游地位初报看水迁移、通知及贡献排除，变更须现地位及最近一次报者书面许可，不以确认具体上游源为必要 | 属第5条前两款责任范围且现或曾为产权人或经营者，无不当关联，通知与此前响应已合规，未确定具体地点不否定已证上游迁移
theorem priorHolder :
  let f := fun (migration contribution current modified initial latest : Bool) =>
    let base := migration && !contribution
    (base,base && current && (if modified then latest else initial))
  f true false true true true false = (true,false) ∧ f true false true true false true = (true,true) ∧
  f true true true false true false = (false,false) ∧ f true false true false true false = (true,true) := by decide

--@ 11934 11935 11936 | 有产权却拒合理进入或主管设中期日均可终止下游地位，维持期间后续期限豁免不免提交计费年 | 已有效提交，后续信息失格等其他终止事由皆无，假定另无年费减免；第三项只问提交当年初始应付
theorem propertyContinuation :
  let f := fun (possesses access interim billable : Bool) =>
    let ended := (possesses && !access) || interim
    (ended,!ended,billable)
  f true false false true = (true,false,true) ∧ f false false false true = (false,true,true) ∧
  f false true true false = (true,false,false) := by decide

--@ 11938 11939 11940 | 立即永久方案可行且更经济时与暂时分支错开；专业人员以履行表现标准论证省略仅及特定评估阶段 | 尚无无显著风险状态，暂时可行，固定省略事项属列举、技术理由充分，后两报告事项缺一不可
theorem phasedWork :
  let f := fun (feasible cheaper diligence activity basis : Bool) =>
    (feasible && cheaper,!(feasible && cheaper),diligence && activity && basis)
  f true true false true true = (true,false,false) ∧ f true false true true false = (false,true,false) ∧
  f false false true true true = (false,true,true) := by decide

--@ 11943 11957 11958 | 通知期间不得早于九三年十月起，适格担保人取取得占有或产权与知情较晚者 | 义务期间本身不免已有责任，固定该日以后开始且知情的释放，无其他应报身份；日时为同一序号，产权或占有首次取得后未失，非计算到期
theorem laterKnowledge (owner know floorDate : Nat)
    (knownAfter : floorDate ≤ know) :
    max floorDate (max owner know) = max owner know ∧
    (max owner know > know ↔ know < owner) := by omega

--@ 11944 11987 11959 | 电话通知无须专业人士，随后六十日表格及立即响应另有义务，立即响应专业聘用有特别监督豁免 | 已在适用的两小时或七十二小时类型，表格收件按特别规则计，末项为已开展响应的专业聘用缺失
theorem differentRoles :
  let f := fun (phone professional expresslyExempt : Bool) (elapsed : Nat) =>
    (phone,decide (elapsed ≤ 60), !expresslyExempt && !professional)
  f true false false 60 = (true,true,true) ∧ f true false true 61 = (true,false,false) ∧
  f false true false 58 = (false,true,false) := by decide

--@ 11946 11947 11954 11955 | 既成释放危及道路安全推迫切危险，数量不控制两小时义务；威胁有即将达量或可能迫切危险两支，已迫切须响应 | 仅测相应分支，固定物质合范围，无第317项和迟延例外，其余触发皆无；后项只就既成道路案
theorem threatenedRoad :
  let f := fun (road danger likely quantity possible : Bool) =>
    (road && danger,(likely && quantity) || possible,road && danger)
  f true true false false false = (true,false,true) ∧ f false false false false true = (false,true,false) ∧
  f false false true true false = (false,true,false) ∧ f true false true false false = (false,false,false) := by decide

--@ 11948 | 七十二小时文本的半英寸与括号内零点零四英尺若均精确处理，百分之一英寸格点上仅两值判别不同 | 仅测印文单位，未选择法定精度、量测标准或实务适用，不排其他触发
theorem convertedThreshold (hundredths : Nat) :
    ((48 ≤ hundredths ∧ ¬ 50 ≤ hundredths) ↔
      hundredths = 48 ∨ hundredths = 49) ∧
    (4 * 12 ≤ hundredths ↔ 48 ≤ hundredths) := by omega

--@ 11949 11947 11958 | 储罐严密性测试失败的七十二小时威胁与独立两小时触发相交取短，两小时受阻例外仍须尽快且不得不合理延误 | 已知测试失败，无第317项，主管收报时点同基准小时，两小时受阻已达优势证据，尽快含合理性，不讨论超过七十二小时
theorem overlappingThreat :
  let f := fun (short obstructed prompt : Bool) (hours : Nat) =>
    if short then prompt && (decide (hours ≤ 2) || obstructed) else decide (hours ≤ 72)
  f true false true 3 = false ∧ f false false false 3 = true ∧
  f true true true 4 = true ∧ f true true false 4 = false := by decide

--@ 11950 11951 11952 | 一百二十日报告类别中油污土须连续两方码而危材支无此门槛；普通车辆事故豁免另算；有限清除累计容量区分 | 首二项浓度及其他均已足，车辆例外限条列乘用车油箱破裂汽柴油，末项独立未报且无短期触发，只看容量非操作许可
theorem classesOfRemoval :
  let f := fun (oil passenger : Bool) (volume : Nat) =>
    ((!oil || decide (2 ≤ volume)) && !passenger,decide (volume ≤ if oil then 100 else 20))
  f true false 1 = (false,true) ∧ f false false 1 = (true,true) ∧ f true true 10 = (false,true) ∧
  f false false 21 = (true,false) ∧ f true false 21 = (true,true) := by decide

--@ 11959 11960 11978 | 快速口报数量以已知为限，后交表格另记知情时间、适用口报时间和坐标，纯长支不负该口报时间项 | 固定口报已发生但数量未说，表中其他资料已完整，快速分支按六十日内区域收件另测
theorem distinctReports :
  let f := fun (known knowledgeStamp oralStamp coordinates : Bool) (days : Nat) =>
    (!known,knowledgeStamp && oralStamp && coordinates && decide (days ≤ 60),knowledgeStamp && coordinates)
  f false true false true 55 = (true,false,true) ∧ f true true true true 60 = (false,true,true) ∧
  f true true true true 61 = (false,false,true) ∧ f false false true true 50 = (true,false,false) := by decide

--@ 11961 11962 | 已报撤回的六十日从首报计且二十一日内反对可阻未来义务终止，未报告者因责任通知抗辩从收件六十日计 | 固定原申报人有新增充分资料且文件合式，未报者依另案佐证自身非应报主体，未排独立响应权限
theorem retraction :
  let f := fun (daysAfterReport daysFromNotice : Nat) (contrary : Bool) (objection : Nat) =>
    (decide (daysAfterReport ≤ 60) && !(contrary && decide (objection ≤ 21)),decide (daysFromNotice ≤ 60))
  f 60 61 false 0 = (true,false) ∧ f 60 59 true 21 = (false,true) ∧
  f 59 60 true 22 = (true,true) ∧ f 61 56 false 0 = (false,true) := by decide

--@ 11965 11968 11969 11970 | 定义、列名或特征可识别，特征预审在标准检验与合理认知中择一；列名与特征仍各服从明示排除 | 三路事实均给定，排除为整项排除，第二输出测拟立另一特征的先决条件
theorem identification :
  let f := fun (definition listed trait excluded method knowledge : Bool) =>
    ((definition || listed || trait) && !excluded,method || knowledge)
  f true false false false false true = (true,true) ∧ f false true false true true false = (false,true) ∧
  f false false true false false false = (true,false) ∧ f false false false false true true = (false,true) := by decide

--@ 11966 11967 | 五年复核不替代联邦清单变动后的逐项评价，外部已有认定、性质及提交的科学证据均应考虑，非自动列名 | 固定有人提交实质相关数据，首项只看两次复核间隔，第二项指规定两表生效后有变动，第三项是考量是否齐
theorem federalList :
  let f := fun (years : Nat) (federal outsideEvidence traits submissions : Bool) =>
    (decide (years ≤ 5),federal,outsideEvidence && traits && submissions)
  f 4 true true true false = (true,true,false) ∧ f 6 false true true true = (false,false,true) ∧
  f 5 true false true true = (true,true,false) := by decide

--@ 11946 11971 11973 | 同设施同种二十四小时累计与逐次判断仅在单笔均不足、合计达标时不同，列名又具特征仍取列名量 | 固定受规列名危材并另有特征，无其他触发与排除，两个非负量统一单位，报量为该物的列名值
theorem aggregate (a b listedLimit : Nat) :
    ((listedLimit ≤ a+b) ∧ ¬ (listedLimit ≤ a ∨ listedLimit ≤ b)) ↔
      max a b < listedLimit ∧ listedLimit ≤ a + b := by omega

--@ 11974 11975 11976 11950 | 分析日版本控制浓度，潜在水源区也进地下水一类并牵动土壤一类，五百英尺边界与合理疑义另纳一类 | 土壤为列名非油危材，两个候选已知有效法定值不假定大小，水区事实已定，距离到条列对象，非特殊排出
theorem reportingClass :
  let f := fun (feet : Nat) (current potential doubt : Bool) (amount one two : Nat) =>
    let area := current || potential
    let soil := area || doubt || decide (feet ≤ 500)
    (area,soil,decide ((if soil then one else two) ≤ amount))
  f 501 false true false 4 4 6 = (true,true,true) ∧ f 500 false false false 5 4 6 = (false,true,true) ∧
  f 501 false false true 3 4 6 = (false,true,false) ∧ f 501 false false false 5 4 6 = (false,false,false) := by decide

--@ 11977 11942 11982 | 不达通报仍因显著风险须响应，实施时通常免计划中的交件、审批与费用，既存法定责任保留 | 责任人人身范围已确定，固定不须通报且无其他加严；另行通知给定为要求恢复该三项，末项为既有责任仍在
theorem nonReportable :
  let f := fun (risk underway directed liable : Bool) =>
    (risk,underway && !directed,liable)
  f true true false true = (true,true,true) ∧ f true true true true = (true,false,true) ∧
  f false true false false = (false,true,false) := by decide

--@ 11983 11985 11982 | 初期一年取各触发最早者，责任人永久解决或第一阶段与分级成套才过；分级前永久解决一百二十日费界 | 两个既有触发为口报与另发责任通知，未撤回，年度窗口按日历已核定，案例无顺延，费仅该项
theorem initialWindow :
  let f := fun (oral issuance delivered : Nat) (permanent first tier withinYear : Bool) =>
    (withinYear && (permanent || (first && tier)), permanent && !tier && decide (delivered > min oral issuance + 120))
  f 6 2 122 true false false true = (true,false) ∧ f 6 2 123 true false false true = (true,true) ∧
  f 2 3 127 false false true true = (false,false) ∧ f 2 3 127 false true true true = (true,false) := by decide

--@ 11984 11988 11989 11991 | 初步调查不含移除，评估在无明令时免先批；两小时或七十二小时义务即引立即响应，至少评估 | 已有适当信息调查，排独立迫切危险与主管另令，首项只看初步调查边界，后项为缺评估
theorem mandatoryAssessment :
  let f := fun (removal prohibition urgent short assessed : Bool) =>
    (!removal,!prohibition,(urgent || short) && !assessed)
  f true false true false false = (false,true,true) ∧
  f false true false true true = (true,false,false) ∧ f false false false true false = (true,true,true) := by decide

--@ 11990 11992 11993 | 责任通知收件七十二小时与另设中期日取早口述意向，行动计划列理由进度，首份状态报告自首次沟通一百二十日 | 固定须立即响应，无更早口头触发，无提前完成和主管另定；小时与日分别计，首报取给定到期日
theorem statedIntention :
  let f := fun (communication interim : Nat) (basis plan : Bool) (firstDay : Nat) =>
    (decide (communication ≤ min 72 interim),basis && plan,firstDay + 120)
  f 72 84 true false 5 = (true,false,125) ∧ f 61 60 true true 6 = (false,true,126) ∧
  f 42 43 false true 3 = (true,false,123) := by decide

--@ 11954 11994 | 可能迫切危害须评，视为迫切者只依本项可评；前者人身支十四日内启动，六十日内可交暂不能判断的替代意见 | 固定单一分支，主管无书面变更，替代意见含调查安排或清除控制计划；另有立即响应义务
theorem hazardOpinion :
  let f := fun (potential : Bool) (start submit : Nat) (finalOpinion alternative : Bool) =>
    (potential,potential && !(decide (start ≤ 14 ∧ submit ≤ 60) && (finalOpinion || alternative)))
  f true 14 60 false true = (true,false) ∧ f true 15 59 true false = (true,true) ∧
  f true 14 61 false true = (true,true) ∧ f false 14 62 false false = (false,false) := by decide

--@ 11995 11996 11997 | 立即响应完成时关键路径四种专业依据任一，指定场实施公众计划，完成后可继续评估或减缓或提交永久解决 | 固定其余完成条件全足，两种不可行研判并作一支，第二三项独立核查指定场义务与后续路径是否有一
theorem IRACompletion :
  let f := fun (passive infeasible phaseIV pip implemented solution abatement further : Bool) =>
    (passive || infeasible || phaseIV,!pip || implemented,solution || abatement || further)
  f false true false true false false true false = (true,false,true) ∧
  f false false false false false true false false = (false,true,true) ∧
  f true false false true true false false false = (true,true,false) := by decide

--@ 11999 12000 12001 12002 | 永久解决后补救仍可有快速减缓，但理解不够不得实施，非预期条件实质不同不得继续；开工前须完整计划与适用缴费证 | 固定已按第1067项选补救，排另定和敏感受体添加剂；方案其余信息已齐，现场发现独立检验继续条件
theorem abatementPlan :
  let f := fun (understood objectives schedule fee receipt changed : Bool) =>
    let complete := objectives && schedule && (!fee || receipt)
    (complete,complete && understood,complete && understood && !changed)
  f true true true true false false = (false,false,false) ∧
  f true true true false false true = (true,true,false) ∧
  f false true true true true false = (true,false,false) ∧
  f true true false false false false = (false,false,false) := by decide

--@ 12003 12004 12006 | 减缓措施目标实现且终止活动才完成，完工后一般六十日报告与初案收件后一百二十日永久解决例外时钟不同 | 普通非修订分支，主管未另定；第一项为首状态报告基准，第三项是已完工且终报合期或豁免，末为已完工但未报永久解决亦未继续响应，未由终报豁免推状态报告免除
theorem abatementClocks :
  let f := fun (initial completed finalReport solution : Nat) (goals stopped filed continued : Bool) =>
    let done := goals && stopped
    (initial + 120,done,done && ((filed && decide (solution ≤ initial + 120)) ||
       decide (finalReport ≤ completed + 60)), done && !(filed || continued))
  f 0 50 113 120 true true true false = (120,true,true,false) ∧
  f 0 50 113 121 true true true true = (120,true,false,false) ∧
  f 4 57 115 0 true false false true = (124,false,false,false) ∧
  f 4 57 115 0 true true false false = (124,true,true,true) ∧
  f 4 57 115 0 true true false true = (124,true,true,false) := by decide

--@ 12005 12199 | 一般减缓实施前二十日内通知，有限清除转来则与完整计划同日 | 已给主管机关及卫生委员会合格通知内容，日期按日序，不讨论第447项第2款名称异文
theorem abatementPublication :
  let f := fun (converted : Bool) (file start sent : Nat) =>
    if converted then decide (sent = file) else decide (sent < start ∧ start ≤ sent + 20)
  f false 7 29 8 = false ∧ f false 7 29 9 = true ∧
  f true 7 29 7 = true ∧ f true 7 29 9 = false := by decide

--@ 12008 12009 12014 | 公用工程发现两小时或七十二小时事件不能继续直至交立即响应终报，继续施工须立即响应；紧急修理只改普通释放通报顺序 | 固定受规工程、不过豁免身份项，末项另案仅第315项且紧急修复及时性已给定，其余事前告知已足
theorem utilityStop :
  let f := fun (urgent short completed critical prompt : Bool) (hours : Nat) =>
    ((urgent || short) && !completed,urgent || short,critical && prompt && decide (hours ≤ 72))
  f true false false true true 73 = (true,true,false) ∧
  f false true true true true 72 = (false,true,true) ∧
  f false false false true false 14 = (false,false,false) := by decide

--@ 12010 12011 12009 | 符合公用工程专规可免一般事前批准，但个案禁止或条件仍在，工人和邻近群体保护及特定临存回场未豁免 | 固定安全或交通原因不能在场临存且异地地点合格，送回用于指定目的，其他要求均足，时点按日
theorem utilityCompliance :
  let f := fun (workers community prohibition conditioned met : Bool) (back : Nat) =>
    let base := workers && community && decide (back ≤ 14)
    (base,base && !prohibition && (!conditioned || met))
  f true true true false false 14 = (true,false) ∧ f true true false true false 14 = (true,false) ∧
  f false true false false false 14 = (false,false) ∧ f true true false true true 14 = (true,true) ∧
  f true true false true true 15 = (false,false) := by decide

--@ 12012 12013 | 公用工程意向通知后一百二十日首报，完成六十日内终报；留存修复物须另具附案及合规管理 | 已有活动按常规报送，两期限按绝对序号，后项只问留存是否阻断完成，无其他例外
theorem utilityReports :
  let f := fun (intent finish report : Nat) (removed managed abatement remedy : Bool) =>
    (intent + 120,decide (report ≤ finish + 60),removed || (managed && (abatement || remedy)))
  f 4 155 216 false true false true = (124,false,true) ∧
  f 6 201 261 false false true true = (126,true,false) ∧
  f 0 158 211 true false false false = (120,true,true) := by decide

--@ 12016 12017 12018 11940 | 第一阶段报告在分级必需，通常有三井基线与双半径地图，技术论证许可的特定省略不免信息充分 | 固定分级场地，无第483项第2款例外，专业论证只获免井数，地图为五百英尺和半英里
theorem firstInvestigation :
  let f := fun (wells : Nat) (justified smallMap largeMap sufficient : Bool) =>
    (justified || decide (wells ≥ 3)) && smallMap && largeMap && sufficient
  f 2 true true true true = true ∧ f 2 false true true true = false ∧
  f 3 false true false true = false ∧ f 2 true true true false = false := by decide

--@ 12019 12020 12021 12199 | 第一阶段专业意见、结果和认证齐才合表，地方告知另附结论及调阅方法，永久解决分支还需交声明 | 普通分级或支持永久解决，未有免项，前后结果分支已判定，最后项查后续是否到位
theorem tierOutcomes :
  let f := fun (opinion result certification summary access permanent statement classify : Bool) =>
    (opinion && result && certification,summary && access,if permanent then statement else classify)
  f true true false true true false false true = (false,true,true) ∧
  f true true true true false true false true = (true,false,false) ∧
  f false true true false true true true false = (false,false,true) := by decide

--@ 12023 12024 | 适时下游提交可免分级提交，普通无豁免且两件皆缺才因逾期默认；经机关不合规改类另计 | 以适用最早日为准，下游限一年内，按无提交义务即无该项迟交读，未将此前例外推成免后续行动
theorem defaultTier :
  let f := fun (solution downgradient tier noncompliant changed : Bool) =>
    let duty := !(solution || downgradient)
    (duty,(duty && !tier) || (noncompliant && changed))
  f false true false false false = (false,false) ∧ f false false false false false = (true,true) ∧
  f false false true true true = (true,true) ∧ f true false false false false = (false,false) := by decide

--@ 12025 12028 12034 12199 | 分级案书面通知须比公示早三日且公示不晚于提交后七日，双方表格声明与合规史不相替 | 初报第零日，地方通知不早于提交，排延期移转、特别供水与顺延，基本认证已足
theorem publicationRange (letter : Nat) (attest history : Bool) :
    (∃ publish : Nat, letter + 3 ≤ publish ∧ publish ≤ 7 ∧ attest = true ∧ history = true) ↔
    letter ≤ 4 ∧ attest = true ∧ history = true := by
  constructor
  · rintro ⟨p,h1,h2,h3,h4⟩
    exact ⟨by omega,h3,h4⟩
  · rintro ⟨d,a,b⟩
    exact ⟨7,by omega,by decide,a,b⟩

--@ 12026 12027 11860 | 旧二级场仅因两类立即响应标准命中，分级、已知、已着手均早于二〇一四六月二十日免强制改类，临界日不能套 | 固定第0520项第2款丙丁同时满足且无其他一级因素，首次改类，非单支争议，未判其他免除
theorem grandfathered (tier knowledge work : Nat) :
    ¬ (tier < 20140620 ∧ knowledge < 20140620 ∧ work < 20140620) ↔
      20140620 ≤ max tier (max knowledge work) := by omega

--@ 12025 12027 12029 12031 | 机关或持续承办人重新分级通常不重置五年期限，错从改类日重算放入的日期恰为越过原截止但在重算期内 | 初始生效日和改类日为同月同日相隔整年，未延期或重设亦无例外，初始起算到期含当日
theorem classificationReset (first changed measured : Nat) (h : first ≤ changed) :
    ((measured ≤ changed + 5) ≠ (measured ≤ first + 5)) ↔
      first + 5 < measured ∧ measured ≤ changed + 5 := by
  constructor
  · intro diff
    by_cases k : measured ≤ first + 5
    · exact False.elim (diff (propext ⟨fun _ => k,fun _ => by omega⟩))
    · by_cases w : measured ≤ changed + 5
      · exact ⟨by omega,w⟩
      · exact False.elim (diff (propext ⟨fun _ => by omega,fun _ => by omega⟩))
  · rintro ⟨a,b⟩ heq
    have := heq.mp b
    omega

--@ 12032 12033 11897 | 机关改类七日内向公众及指定清单送达，受不利影响者向上改类可按二十一日期限请求听证 | 普通二级改一级或反向，不取旧一级甲，适用第1章收件与程序已核，理由限分类准则，结果为告知和听证请求门槛
theorem changedByAgency :
  let f := fun (publish hearing : Nat) (pip mailed higher affected reason : Bool) =>
    (decide (publish ≤ 7) && (!pip || mailed),higher && affected && reason && decide (hearing ≤ 21))
  f 7 21 true false true true true = (false,true) ∧ f 8 21 true true false true true = (false,false) ∧
  f 6 22 false false true true true = (true,false) ∧ f 7 21 true true true true false = (true,false) := by decide

--@ 12030 11860 | 重设期限申请二〇〇七年十二月十四日分界两侧分别起算，同日无该二分支 | 固定适格租户取得占用，日期均合法，仅第1款丙丁文义，排另允迟报；未推同日无限期
theorem exactBoundary :
  let f := fun (date : Nat) =>
    if date < 20071214 then some 20071214 else if date > 20071214 then some date else none
  f 20071213 = some 20071214 ∧ f 20071214 = none ∧ f 20071215 = some 20071215 := by decide

--@ 11943 11957 | 取得占有与取得产权各足以触发符合条件的担保人调查，单有融资无此两项不触发，九三年门槛另查 | 释放与高度可能性已具，限本规身份，非另有法定通知项目。第一项只看调查主体，第二项仅看已知应报释放的期间与主体
theorem securedPossession :
  let f := fun (lender title possession operator : Bool) (start known : Nat) =>
    let party := operator || (lender && (title || possession))
    (party,party && decide (start ≥ 19931001 ∧ known ≥ 19931001))
  f true false true false 19931001 19931002 = (true,true) ∧
  f true true false false 19931001 19931001 = (true,true) ∧
  f true false false false 19931001 19931003 = (false,false) ∧
  f false false false true 19930930 19931003 = (true,false) := by decide

--@ 12036 12037 12039 12041 | 首阶段报告及后续需求决定综合程序，提前开展二期现场工作仅免分级前置范围提交，不能当然免聘专业人员 | 已分级，检查事先提交、聘用及主管特别要求的范围审批，不讨论提前工作另行授权；无范围内容例外
theorem assessEntry :
  let f := fun (phaseOne need early lsp scope approvalOrdered approved : Bool) =>
    let hit := phaseOne && need
    (hit,hit && !early && !scope,hit && !lsp,hit && !early && approvalOrdered && !approved)
  f true true true false false false false = (true,false,true,false) ∧
  f true true false true true true false = (true,false,false,true) ∧
  f true false false false false true false = (false,false,false,false) ∧
  f true true false true false false false = (true,true,false,false) := by decide

--@ 12040 12042 12043 12029 | 二期评估风险与补救需要缺一不可，可能影响等级的新信息需同交重大许可变更申请，三周年当日永久声明不当然免交 | 固定有适用许可，其他意见、认证、报告等齐，按一般三年与严格早于计算，日零为三周年当天，以前用负值；不涉及主管中间限
theorem phaseTwoProof :
  let f := fun (permanent report : Int) (risk need alters concurrent : Bool) =>
    let waived := decide (permanent < 0)
    (waived, waived || (decide (report ≤ 0) && risk && need && (!alters || concurrent)))
  f (-1) 1 false false true false = (true,true) ∧
  f 0 0 true true true false = (false,false) ∧ f 1 0 true true true true = (false,true) ∧
  f 1 1 true true false true = (false,false) ∧ f 2 0 true false false false = (false,false) ∧
  f 2 0 false true false true = (false,false) := by decide

--@ 12037 12039 12043 12047 12056 12029 | 二三期合并交件只剩较早的三年期限，第四周年才交漏二期；成果须合表并覆盖各期意见 | 已按序完成，适合合并，无豁免、延长或中间期限，整周年比较；未由同交推定同时开工
theorem combinedPlan (elapsed : Nat) (form second third : Bool) :
    ((elapsed ≤ 3 ∧ elapsed ≤ 4 ∧ form = true ∧ second = true ∧ third = true) ↔
      elapsed ≤ 3 ∧ (form && second && third) = true) ∧
    (elapsed ≤ 4 ∧ ¬ (elapsed ≤ 3 ∧ elapsed ≤ 4) ↔ elapsed = 4) := by
  simp only [Bool.and_eq_true]
  constructor
  · constructor
    · rintro ⟨h,_,a,b,c⟩
      exact ⟨h,⟨a,b⟩,c⟩
    · rintro ⟨h,⟨a,b⟩,c⟩
      exact ⟨h,by omega,a,b,c⟩
  · omega

--@ 12045 12047 12142 | 二期足以证明永久解决时交声明，仍须整治者进三期；下游产权报件只在临时方案的前序门槛上提供另一支 | 只算一般二期两种结果和第1050项第2款，不以其消除第1款戊关于三期评价的措辞或认定下游当然适格
theorem twoOutcomes :
  let f := fun (permanent phaseThree down : Bool) =>
    (permanent,!permanent,!permanent && (phaseThree || down))
  f true false false = (true,false,false) ∧ f false false false = (false,true,false) ∧
  f false false true = (false,true,true) ∧ f false true false = (false,true,true) := by decide

--@ 12048 12049 12050 12051 12052 | 初筛要有可行技术与可用专才且有望达无显著风险，能通过初筛仍可能须比较效能和可靠性 | 固定单一候选及场况，人员可用不要求已签约，详评豁免另须同类实绩、列举处理、安全及很可能永久性四项，末项仅查两种比较
theorem technologyScreen :
  let f := fun (tech people low proven treatment safe lasting effectiveness reliability : Bool) =>
    let shortlist := tech && people && low
    let detail := shortlist && !(proven && treatment && safe && lasting)
    (shortlist,detail,detail && !(effectiveness && reliability))
  f true false true true true true true false false = (false,false,false) ∧
  f true true true true true true true false false = (true,false,false) ∧
  f true true true true true true false true false = (true,true,true) ∧
  f true true true true false true true true true = (true,true,false) ∧
  f true true false true true true true true true = (false,false,false) := by decide

--@ 12047 12053 | 成本效益与及时性均严格胜出才进入明示永久优先或临时优先例外，分别胜出不命中任一比较 | 已具可行永久方案，各一候选，评分越高效益越好，日数越小越快；仅比较第852项第2款与第859项第2款主句，不适用无可行替代或推论平局
theorem alternatives (a b daysA daysB : Nat) :
    ¬ (a > b ∧ daysA < daysB) ∧ ¬ (b > a ∧ daysB < daysA) ↔
    (a ≤ b ∧ daysA ≤ daysB) ∨ (b ≤ a ∧ daysB ≤ daysA) ∨
      a = b ∨ daysA = daysB := by omega

--@ 12053 12054 12055 12142 | 不可行永久方案选临时，仍评估可行性并附开发计划，下游例外限计划分支；可行仍须继续推进 | 已选择临时，固定第3期已完成，第一项为评估要求的欠缺，次为第861项第2款辛开发计划欠缺，末为第1050项第1款戊通过；不解释第859项所称无此方案的全部外延
theorem temporarySteps :
  let f := fun (feasible evaluated down plan continuing : Bool) =>
    (!evaluated,!feasible && !down && !plan,!feasible || continuing)
  f false true false false false = (false,true,true) ∧
  f false false true false false = (true,false,true) ∧
  f true true false false false = (false,false,false) ∧
  f true true false false true = (false,false,true) := by decide

--@ 12053 12054 12063 | 场内工程屏障选用须已证无可行替代，建成后即使照图也须竣工图，永久方案达到背景且以此设计才免该可行性评估 | 固定永久方案；无屏障时亦无其他现场围封，图纸变更是相对实施计划重大变更，按各阶段独立测
theorem barrierRecord :
  let f := fun (barrier noneFeasible varies designed reached : Bool) =>
    (barrier && !noneFeasible,barrier || varies,!(designed && reached))
  f true true false true true = (false,true,false) ∧
  f true false false true false = (true,true,true) ∧
  f false false true false true = (false,true,true) ∧
  f false false false true true = (false,false,false) := by decide

--@ 12058 12060 12062 12037 12029 | 三期选定须进四期，公告二十日与实施计划收齐均先具，技术理由仅可支持省略评估内容，未取代程序 | 已在一二类，无主管额外要求、敏感对象添加剂或许可欠缺。只核已到第四阶段项目，公告日零，二十日届满后观察，技术理由已符合第193项
theorem implementation :
  let f := fun (elapsed : Nat) (received element technical documented : Bool) =>
    let content := element || (technical && documented)
    (content,decide (elapsed ≥ 20) && received && content)
  f 19 true true false false = (true,false) ∧
  f 20 false false true true = (true,false) ∧
  f 20 true false true false = (false,false) ∧
  f 20 true false true true = (true,true) := by decide

--@ 12061 12065 12066 | 施工后初运达设计与性能标准、同一签意见人员终检、许可清单和附表缺一分别留缺口 | 只验已实际取得有关许可及有施工图的通常案，已提交所有其他文件，末项是附表含五期活动指示而非要求五期
theorem finalInspector :
  let f := fun (designed performance sameLsp listing phaseEntry : Bool) =>
    (designed && performance,sameLsp && listing,phaseEntry,
      designed && performance && sameLsp && listing && phaseEntry)
  f true false true true true = (false,true,true,false) ∧
  f true true false true true = (true,false,true,false) ∧
  f true true true false true = (true,false,true,false) ∧
  f true true true true false = (true,true,false,false) ∧
  f true true true true true = (true,true,true,true) := by decide

--@ 12044 12057 12067 12074 12199 | 二三期交摘要结论，四期交实施方案描述并对施工提前三日告知，五期交完成表；指定场地各期均要执行参与计划 | 各期报告均已要求，给定四期现场实施，其余无另触发的现场活动，调阅方法与机关收件已足，不排另行解决声明告知
theorem publicPhases :
  let f := fun (phase ahead : Nat) (summary description form designated plan : Bool) =>
    let notice := if phase ≤ 3 then summary else if phase = 4 then description else form
    (notice, decide (phase = 4 ∧ ahead < 3), designated && !plan)
  f 2 0 true false false true false = (true,false,true) ∧
  f 3 0 false true true true true = (false,false,false) ∧
  f 4 2 true true false true false = (true,true,true) ∧
  f 4 3 true false false false false = (false,false,false) ∧
  f 5 0 true true false true false = (false,false,true) ∧
  f 5 0 false false true true true = (true,false,false) := by decide

--@ 12064 12071 12077 | 主动运行遇紧急危险或重大迁移，四期初运与五期监测月报不同于临时解决后的半年频率，五期承接旧期时状态沿旧表 | 四期仅在终检前试运，五期第一份状态报同交后，临时后已主动运行；分案给出月数，末项为进入五期沿用旧状态表与否，不推沿用监测表
theorem monitoring :
  let f := fun (hazard migration fromEarlier : Bool) (earlierNext : Nat) =>
    let monthly := hazard || migration
    (if monthly then 1 else 6, if monthly then 1 else 6, 6,
     if fromEarlier then earlierNext else 6)
  f true false false 2 = (1,1,6,6) ∧ f false true false 4 = (1,1,6,6) ∧
  f false false true 2 = (6,6,6,2) ∧ f false false false 3 = (6,6,6,6) := by decide

--@ 12066 12068 12070 12076 12146 | 四期尚未达标须监控方进五期及收件换费，已达临时而须保全则在另一制度，永久当费年仍应缴 | 仅比较互斥的实际分支，四期合式完成表与所需解决声明均已收，临时后按适用计划执行；各输出为五期触发、临时后触发、收费种类及永久当年保留
theorem feeSwitch :
  let f := fun (permanent temporary needed plan : Bool) =>
    let fifth := !(permanent || temporary) && needed
    let post := temporary && needed && plan
    (fifth,post,if permanent then 0 else if temporary then 1 else if fifth then 2 else 3,permanent)
  f false false true true = (true,false,2,false) ∧ f false true true true = (false,true,1,false) ∧
  f false true false false = (false,false,1,false) ∧ f true false false false = (false,false,0,true) := by decide

--@ 12070 12071 12072 | 五期不当然具有运行状态，主动运行且以永久解决为目标、消除重大危险、报告与完整报件均必要 | 其余绩效与维护计划均合规且无另定，按通常六个月首报，不在旧期续行，五期本身在各案均已启动
theorem operationStatus :
  let f := fun (active permanentGoal hazard complete : Bool) (firstMonth : Nat) =>
    let deadline := decide (firstMonth ≤ 6)
    (deadline,active && permanentGoal && !hazard && complete && deadline)
  f true true false true 6 = (true,true) ∧ f true true false true 7 = (false,false) ∧
  f false true false true 6 = (true,false) ∧ f true false false true 6 = (true,false) ∧
  f true true true true 6 = (true,false) ∧ f true true false false 6 = (true,false) := by decide

--@ 12072 | 机械故障后三十日通知合期、恢复及载明恢复的报告均在通知后一百二十日内，存在合期通知日当且仅当恢复和报告时点上界成立 | 无中间限，日零知情，恢复在通知后或同日，记录不早于恢复，含届满日，无顺延；非主动评估关停
theorem mechanicalFailure (resumed documented : Nat) :
    (∃ notice : Nat, notice ≤ 30 ∧ notice ≤ resumed ∧ resumed ≤ documented ∧
      resumed ≤ notice + 120 ∧ documented ≤ notice + 120) ↔
    resumed ≤ documented ∧ documented ≤ 150 ∧ documented ≤ resumed + 120 := by
  constructor
  · rintro ⟨day,h⟩
    omega
  · intro h
    exact ⟨min resumed 30,by omega⟩

--@ 12073 12075 12076 | 五期达到解决须随终检监测交完成表，临时后继续维护可免残留说明及终止理由，附条件永久仍须附条件声明 | 只列无条件永久、附条件永久及临时；后续持续维护限临时后符合计划与报送，未把免两项推及成果意见或认证
theorem finalStatement :
  let f := fun (permanent conditions continuing residual termination certification : Bool) =>
    let relief := !permanent && continuing
    (if permanent then if conditions then 1 else 0 else 2,
      certification && (relief || (residual && termination)))
  f true true false true false true = (1,false) ∧ f true false false true true true = (0,true) ∧
  f false false true false false true = (2,true) ∧ f false false false false false true = (2,false) ∧
  f false false true false false false = (2,false) := by decide

--@ 11848 11851 11856 11909 | 附表适用须申请与收费俱到二〇一七年三月二十四日，申请期按较晚事件的次日起，首末共三十六日 | BWSC50 初证，完整件和适用费用均实际收齐，给定合法公历比较及相应日序，无停表、协商、末日顺延。两日期门槛未达仅否定该版附表
theorem feePeriod :
  let f := fun (file fee received paid : Nat) =>
    let start := max received paid + 1
    (decide (file ≥ 20170324 ∧ fee ≥ 20170324),start,start+35)
  f 20170323 20170324 0 1 = (false,2,37) ∧
  f 20170324 20170323 1 0 = (false,2,37) ∧
  f 20170324 20170324 0 0 = (true,1,36) ∧
  f 20260406 20260409 0 3 = (true,4,39) := by decide

def secondDeadline (start notice : Nat) (interim : Bool) :=
  notice + 36 + (if interim then (start + 35) - notice else 0)

--@ 11848 11851 11856 11909 | 首段若算中间审查且延审通知是其完成，提前天数逐日补入第二段，合期通知后一律对齐七十二日；不补时则只在末日对齐 | 采用两段各三十六日，首日计第一天，零顺延，无其他调整，第二段补时解释为条件假设，不裁定文书适法
theorem scheduleAlignment (start notice : Nat) (interim : Bool)
    (_issued : start ≤ notice) (timely : notice ≤ start + 35) :
    (secondDeadline start notice interim = extendedEnd start 0 ↔
      interim = true ∨ notice = start + 35) ∧
    secondDeadline start notice interim ≤ extendedEnd start 0 := by
  cases interim <;> simp [secondDeadline,extendedEnd] <;> omega

--@ 11849 11851 11856 11902 11909 | 第十五日发通知，无缺件无决定时附表不补时算第五十一日，补时及七十二日支均算第七十二日。书面延期、书面缺件与否决各能阻断所测一般推准 | 仅新申请，已收适用费用，依第4章定义把未及时出具文件作为条件，缺件独立测试，决定含附条件及否决，均指第五十一日前已交付
theorem presumptions :
  let f := fun (asOf : Nat) (written change adverse : Bool) =>
    let clear := !(written || change || adverse)
    (clear && decide (asOf ≥ secondDeadline 1 15 false),
     clear && decide (asOf ≥ secondDeadline 1 15 true),
     clear && decide (asOf ≥ extendedEnd 1 0),statedEffect 15 0)
  f 51 false false false = (true,false,false,51) ∧
  f 72 false false false = (true,true,true,51) ∧
  f 72 true false false = (false,false,false,51) ∧
  f 72 false true false = (false,false,false,51) ∧
  f 72 false false true = (false,false,false,51) := by decide

--@ 11852 11851 11856 | 项目复杂达双倍且照表办不完，常规申请可进另表门槛，清理许可不可仅凭该支改表，BWSC50仍有专列 | 固定主管作出认定，均非专列个案短表，非湿地意向书，无其他另令。首项仅测第4.05条第1款乙路径，次项为该路径下通知及时性
theorem alternativeSchedule :
  let f := fun (cleanup : Bool) (regular work days : Nat) (cannotFinish : Bool) =>
    let eligible := !cleanup && decide (work ≥ 2 * regular) && cannotFinish
    (eligible,eligible && decide (days ≤ 30))
  f true 6 12 30 true = (false,false) ∧ f false 6 12 30 true = (true,true) ∧
  f false 6 11 30 true = (false,false) ∧ f false 6 17 31 true = (true,false) ∧
  f false 6 17 20 false = (false,false) := by decide

--@ 11849 11853 11897 | 镇作为清理项目申请人适用时限不等于须付听证费，私人缴百元后改简式退七十五，普通执法罚全胜和只减罚不同 | 分别适用一般人员首句、项目特别定义，排交通局等，已取得听证权，不同退款路径不叠计；非简式执法全胜含撤罚
theorem hearingFees :
  let f := fun (town simplified enforcement wins : Bool) =>
    let paid := if town then 0 else 100
    (paid,if town then 0 else if simplified then 75 else if enforcement && wins then 100 else 0)
  f true false false true = (0,0) ∧ f false true false true = (100,75) ∧
  f false false true true = (100,100) ∧ f false false true false = (100,0) ∧
  f false false false true = (100,0) := by decide

--@ 11853 11897 | 一般听证同时附具困难宣誓请求，拒绝后十日缴款另算；原申请二十一日与补缴分别合期才避开两项瑕疵 | 一般适格命令对象，无特别时限或送达问题，无顺延，命令签发为零日，拒免在申请后，先前未缴款
theorem waiverTiming (request refusal payment : Nat) (_seq : request ≤ refusal)
    (after : refusal ≤ payment) :
    request ≤ 21 ∧ payment ≤ refusal + 10 ↔
      request ≤ 21 ∧ payment - refusal ≤ 10 := by omega

--@ 11855 | 自愿专项讲习收费须至迟登记时告知，资料含在内才免单列封面价，按请求提供计价依据 | 资料单卖则亦收费，已有人请求依据，登记告知与依据出示均独立，不推可免去整笔费用
theorem courseMaterials :
  let f := fun (atRegistration bundled cover basis : Bool) =>
    (atRegistration && (bundled || cover),basis && atRegistration && (bundled || cover))
  f true true false true = (true,true) ∧ f true false false true = (false,false) ∧
  f true false true false = (true,false) ∧ f false true true true = (false,false) := by decide

def continuedTier (filed due : Nat) (expired prior regular : Bool) : Prop :=
  (filed > 20240301 ∧ filed ≤ due ∧ regular = true) ∨
  (filed < 20240301 ∧ expired = false ∧ regular = true) ∨
  (filed < 20240301 ∧ expired = true ∧ prior = true)

--@ 12029 12077 | 合期且分界前未过期，报告合规但过渡前三项不适用恰在三月一日当天 | 固定非下游，分级有效且尚未永久解决，当期状态与适用定期审查均按期才记作合规。比较充分条件，不能由此推同日失效
theorem transitionCoverage (filed due : Nat) (regular : Bool) (within : filed ≤ due) :
    (¬ continuedTier filed due false true regular ∧ regular = true) ↔
      filed = 20240301 ∧ regular = true := by
  cases regular <;> simp [continuedTier,within]
  omega

--@ 12029 12077 | 三月一日前已报且分级已逾，旧报频率不足区分主动维护的六个月与其余一年的补办，恢复合规后免再交 | 旧报含当时适用定期审查，固定非下游且有审查义务，按过渡当日起整月数，补报与展期同交；未以补办消除既有违约
theorem cureMonths :
  let f := fun (active prior : Bool) (month : Nat) (extension resumed : Bool) =>
    let timely := !prior && extension && decide (month ≤ if active then 6 else 12)
    (prior,timely,timely && resumed)
  f true false 6 true true = (false,true,true) ∧
  f true false 7 true true = (false,false,false) ∧
  f false false 12 true false = (false,true,false) ∧
  f false false 12 false true = (false,false,false) ∧
  f false false 13 true true = (false,false,false) ∧
  f true true 0 false true = (true,false,false) := by decide

--@ 12143 12142 12139 | 二〇一四年六月二十日旧类转换，三类解决并不能区分两种旧丙类的永久方案可行性 | 限先前提交的甲一、甲三、丙一、丙二四种，分别编码零至三，编码二的临时解决另记可行性，当日不由此旧类转换
theorem historicalClasses :
  let f := fun (whenFiled kind : Nat) =>
    if whenFiled < 20140620 then some (min kind 2, if kind ≥ 2 then some (kind == 3) else none)
    else none
  f 20140619 0 = some (0,none) ∧ f 20140619 1 = some (1,none) ∧
  f 20140619 2 = some (2,some false) ∧ f 20140619 3 = some (2,some true) ∧
  f 20140620 2 = none := by decide

--@ 12129 12130 12131 | 须报告且无充分他管例外的临时解决仍欠永久目标；可行时继续 | 首项为该规适用，次为评估足以支撑且有合式临时声明，末项为永久方案可行时最终义务；不处理其他区域
theorem incompleteSite :
  let f := fun (exempt adequate documented feasible : Bool) =>
    let valid := !exempt && adequate && documented
    (!exempt,valid,valid && feasible)
  f false true true false = (true,true,false) ∧ f false true true true = (true,true,true) ∧
  f false false true true = (true,false,false) ∧ f true true true true = (false,false,false) := by decide

--@ 12132 12141 | 附条件永久解决的可预见期间受最先结束的必要条件限制，按最长计算多算的时期精确可刻画 | 两个必要条件分别是用途限制和暴露阻断，已考虑未来气候影响，无其他条件；按完整期间单位，非无条件的无限期
theorem shortestHorizon (useLimit mitigation horizon : Nat) :
    (horizon ≤ max useLimit mitigation ∧ ¬ (horizon ≤ useLimit ∧ horizon ≤ mitigation)) ↔
      min useLimit mitigation < horizon ∧ horizon ≤ max useLimit mitigation := by omega

--@ 12133 12134 12141 12144 | 依靠庭院非商业种植管理建议，即使不须用途限制，仍有条件且须在永久声明中记录；依靠被动阻断另案须限制 | 排其他必须或禁止限制事由，庭院仅住宅种植；两种单因案件分别符合第1013或1012项，第三案不依赖限制，其余永久条件已具
theorem gardenRestriction :
  let f := fun (garden passive documented : Bool) =>
    let conditional := garden || passive
    (passive,conditional,garden && !documented)
  f true false false = (false,true,true) ∧ f true false true = (false,true,false) ∧
  f false true true = (true,true,false) ∧ f false false false = (false,false,false) := by decide

--@ 12135 12144 12145 | 已证明背景值免背景可行性评估及永久声明方法项，单纯威胁解除也免后一项，临时声明另须指明永久可行性 | 固定已尽可行降低，背景条件已分案核实；比较两种表单所列内容门槛，不把同一场地假定为同时两种结案
theorem solutionForms :
  let f := fun (background abated methods feasibility : Bool) =>
    (!background,background || abated || methods,methods && feasibility)
  f true false false true = (false,true,false) ∧ f false true false true = (true,true,false) ∧
  f false false true false = (true,true,false) ∧ f false false true true = (true,true,true) ∧
  f false false false true = (true,false,false) := by decide

--@ 12140 12141 12054 | 超三法土壤上限时，恰十五英尺不进深埋支，屏障支可独立满足，其余待处置堆存物仍阻断永久解决 | 非背景，给定土壤深度，采用两支均须评估且不可进一步降至上限的读法，非地下水，固定其余附条件要求
theorem deepSoil :
  let f := fun (depth : Nat) (barrier evaluated infeasible waste : Bool) =>
    (decide (depth > 15) || barrier) && evaluated && infeasible && !waste
  f 15 false true true false = false ∧ f 15 true true true false = true ∧
  f 16 false true true false = true ∧ f 16 false true true true = false ∧
  f 20 true true false false = false ∧ f 16 true false true false = false := by decide

--@ 12136 12137 12138 | 旧临时方案启停警报选项不能自动带入新永久方案；注册另要双向告警能力、书面完成及连续上传时的网址与传输证明 | 限负压模式，无其他特批。首项仅测旧设备启停替代的时间门槛，次为一般注册完整性，末为转入新永久时另核维修资源证明，其他常规要件已足
theorem legacyDevice :
  let f := fun (installed : Nat) (stopStart vacuum returns written continuous url demonstrated funding : Bool) =>
    let alternative := decide (installed < 20240301) && stopStart
    let complete := vacuum && returns && written && (!continuous || (url && demonstrated))
    (alternative,complete,complete && funding)
  f 20240229 true false true true false false false true = (true,false,false) ∧
  f 20240301 true false true true false false false true = (false,false,false) ∧
  f 20240229 true true true true true false true true = (true,false,false) ∧
  f 20240301 false true true true true true true true = (false,true,true) ∧
  f 20240301 false true true true true true true false = (false,true,false) ∧
  f 20240401 false true false true false false false true = (false,false,false) := by decide

--@ 12136 12137 12072 | 三十日实际停机通知与六十日内会造成迫近危险的永久方案准入禁限不同，临时评估关停满三十日不能只在次报说明 | 已具受影响的非短期住户，首项仅核永久准入危险门槛，余项为两制度第30日双通知与临时评估例外，余下计划、续报及恢复记录均足
theorem shutdown :
  let f := fun (dangerAt outage : Nat) (dep occupants nextReport : Bool) =>
    let complied := decide (outage < 30) || (dep && occupants)
    (decide (dangerAt > 60),complied,complied && nextReport)
  f 60 29 false false true = (false,true,true) ∧
  f 61 30 true false true = (true,false,false) ∧
  f 61 30 true true false = (true,true,false) ∧
  f 61 31 true true true = (true,true,true) := by decide

--@ 11999 12000 12147 12029 | 已报附条件永久且受用途限制，纯油一百与混合二十方码界内有简支，但变更用途也会进减缓，超减缓范围改四期且须有效分级 | 仅限允许挖土，无新释放，给定在减缓范围内与否，另核用途变更及地方通知，已过期时须展期，未推任何数量本身允许施工
theorem excavation :
  let f := fun (oil : Bool) (yards : Nat) (changing inScope tier : Bool) =>
    let small := decide (yards ≤ if oil then 100 else 20) && !changing
    let phaseFour := !small && !inScope
    (small,!small && inScope,phaseFour,phaseFour && !tier)
  f true 100 false true false = (true,false,false,false) ∧
  f false 20 false true false = (true,false,false,false) ∧
  f false 21 false true false = (false,true,false,false) ∧
  f true 100 true true false = (false,true,false,false) ∧
  f true 101 false false false = (false,false,true,true) ∧
  f true 101 false false true = (false,false,true,false) := by decide

--@ 12148 12149 12150 11856 | 单件环境限制授予申请须1072A、专业意见、载全负担的权属证与足额费，齐件仍未登记不当然生效 | 无1072B情形，二〇一七年三月二十四日后私人申请，正确填制且无其他欠件，末项仅在已批准且依法登记时真
theorem grantRecord :
  let f := fun (form opinion title : Bool) (fee : Nat) (approved recorded : Bool) =>
    let complete := form && opinion && title && decide (fee = 1290)
    (complete,complete && approved && recorded)
  f true true true 1290 true false = (true,false) ∧ f true true true 1290 true true = (true,true) ∧
  f true true true 1289 false false = (false,false) ∧ f true false true 1290 false false = (false,false) ∧
  f true true false 1290 false false = (false,false) := by decide

--@ 11856 12149 | 同场六宗地还要共用意见和相同条款才可申请合审，已付总额足够时退款总受一千二百九十底限 | 排除费用总上限争议，给定最终实际已收总额与核定成本，单一意见同时满足各授予，不推定必合审
theorem consolidatedGrant :
  let f := fun (parcels : Nat) (sameOpinion sameTerms : Bool) (paid cost : Nat) =>
    if parcels ≥ 6 ∧ sameOpinion ∧ sameTerms then some (paid - max 1290 cost) else none
  f 5 true true 5000 601 = none ∧ f 6 true true 5000 601 = some 3710 ∧
  f 6 true false 5000 1780 = none ∧ f 6 false true 5000 1700 = none ∧
  f 6 true true 5000 1720 = some 3280 ∧ f 8 true true 5000 5130 = some 0 := by decide

--@ 12148 12151 | 机关实施响应或业主漏登各可进入机关限制分支，已建行政卷须入卷，否则先通知；实施仍待登记 | 限适格机关响应或授予后应登未登，给定是否实际选择施加，不断听证及送达方式
theorem administrativeLimit :
  let f := fun (agency defaulted imposes file registry : Bool) =>
    let use := (agency || defaulted) && imposes
    (agency || defaulted,use && file,use && !file,use && registry)
  f false true true false false = (true,false,true,false) ∧
  f true false true true true = (true,true,false,true) ∧
  f false true false true false = (true,false,false,false) ∧
  f false false false false false = (false,false,false,false) := by decide

--@ 12152 12153 12148 | 两名在册权利人均获挂号通知，登记应等较晚通知满三十日，书面豁免必须齐备；联邦专项另用核准表 | 已确认为适用第1074项通知步骤的场地，日期按较晚通知起，实际目标登记日已在双方通知之后，不就未通知情形推效力
theorem twoInterestHolders :
  let f := fun (days : Nat) (first second federal usual specialForm : Bool) =>
    let rightForm := if federal then specialForm else usual
    (rightForm,rightForm && ((first && second) || decide (days ≥ 30)))
  f 29 true false false true false = (true,false) ∧ f 29 false true false true false = (true,false) ∧
  f 29 true true false true false = (true,true) ∧ f 30 false false false true false = (true,true) ∧
  f 30 false false true false true = (true,true) ∧ f 30 false false true true false = (false,false) := by decide

--@ 12154 12155 12156 12150 | 未明确允许且可能危及风险标准的变更须事先专业评价，认定必须修订时还须成套权属证明与登记 | 已选授予限制，普通变更非解除，必要额外响应及声明另具；第三项查强制修订时交件登记的欠缺，非否认自愿修订
theorem changedUse :
  let f := fun (permitted mayHarm requiresChange form title registry : Bool) =>
    let check := !permitted && mayHarm
    let amend := check && requiresChange
    (check,amend,amend && !(form && title && registry))
  f false true true true true false = (true,true,true) ∧
  f false true true true false true = (true,true,true) ∧
  f false true true true true true = (true,true,false) ∧
  f false true false false false false = (true,false,false) ∧
  f true true false false false false = (false,false,false) ∧
  f false false false false false false = (false,false,false) := by decide

--@ 12155 12156 12157 12158 11856 | 修订与不再必要的全部或部分解除各用不同表格，按附表各付一千零四十或七百九十五元，生效均须登记 | 授予限制单项普通申请，表格均为A后缀，2017年3月24日后，无减免，除所示条件均合，已获准才论登记
theorem grantChanges :
  let f := fun (release part : Bool) (form fee : Nat) (registry : Bool) =>
    let required := if release then if part then 1083 else 1084 else 1082
    let complete := decide (form = required ∧ fee = if release then 795 else 1040)
    (complete,complete && registry)
  f false false 1082 1040 true = (true,true) ∧ f false false 1082 795 false = (false,false) ∧
  f true false 1084 795 false = (true,false) ∧ f true true 1084 795 false = (false,false) ∧
  f true true 1083 795 true = (true,true) := by decide

--@ 12159 12157 12152 | 已录通知的文字错误只在非登记土地且非实质时可用确认书，否则原通知须1084C终止并立即替换 | 限通知本身，排修订文件另作修订路径，替件遵守一般通知要件
theorem confirmation (registered substantive : Bool) :
    let confirm := !registered && !substantive
    let substitute := registered || substantive
    (confirm != substitute) = true ∧
    ((confirm != !substantive) = true ↔ registered = true ∧ substantive = false) := by
  cases registered <;> cases substantive <;> decide

--@ 12160 12199 12201 | 已交临时或永久声明要告知调阅途径，指定参与场还须执行计划；有计划不能替代地方告知 | 固定列举地方机关皆应获通知，普通告知形式已合，只看调阅途径与符合第1405项的计划
theorem solutionNotice :
  let f := fun (route designated proper implemented : Bool) =>
    route && (!designated || (proper && implemented))
  f false true true true = false ∧ f true false false false = true ∧
  f true true true false = false ∧ f true true false true = false ∧
  f true true true true = true := by decide

--@ 10999 11000 11001 11031 11032 | 单设施日设计流量增至一万，审批层级、地下水许可裁量及增容变通要求同时改变；少读水表不能改变 | 既有单系统升级，适用列明设计表且无第416项，越现许可容量，卫生污水，无例外开发，升级路径另合规；不公与同等保护均具才排该项裁量
theorem dailyFlow :
  let f := fun (design meter : Nat) (state variance unjust equivalent : Bool) =>
    let high := decide (design ≥ 10000)
    (state || high,high && decide (design < 15000) && !(unjust && equivalent),
     high && !variance, high && decide (meter < 10000),!high)
  f 9999 9000 false false false false = (false,false,false,false,true) ∧
  f 10000 9000 false false true false = (true,true,true,true,false) ∧
  f 14999 12000 true true true true = (true,false,false,false,false) ∧
  f 15000 10000 false false false false = (true,false,true,false,false) ∧
  f 9000 8000 true false false false = (true,false,false,false,true) := by decide

--@ 11002 11001 | 旧营地总量严格大于一万而单系统可恰一万，百英尺间距含端点；与单系统一万起的查明义务分开 | 固定九三年十二月一日已存临时用营地，两系统无其他限制并合规，仅比数量间距及第006项第1款文字，不判断特别法取代
theorem camps :
  let f := fun (a b apart : Nat) =>
    (decide (10000 < a+b ∧ a+b < 15000 ∧ max a b ≤ 10000 ∧ apart ≥ 100),
      decide (max a b ≥ 10000))
  f 10000 2000 100 = (true,true) ∧ f 9000 1000 100 = (false,false) ∧
  f 8000 6000 99 = (false,false) ∧ f 10001 2000 101 = (false,true) ∧
  f 8000 7000 105 = (false,false) ∧ f 7000 7000 100 = (true,false) := by decide

--@ 11003 11004 11030 11036 11106 | 既建设施后合并一年合格证与机关共同性认定不同，井区合并后两处各低于两千仍可触发过滤要求，受害者可申请听证 | 普通非分割例外，已批准二区，两设施共用处理且机关已按因素作出认定；仅看过滤条件，非由相关受益人直接推认定
theorem sharedThreshold :
  let f := fun (a b : Nat) (joined common adverse : Bool) =>
    (joined, common && decide (a+b ≥ 2000), common && adverse)
  f 1200 900 false true true = (false,true,true) ∧
  f 1100 899 true true false = (true,false,false) ∧
  f 1200 899 false false true = (false,false,false) ∧
  f 1001 999 true true true = (true,true,true) := by decide

--@ 11005 11006 11021 11022 | 资格与考试取得评价资格，代表业主者不能兼作审批机关成员；实测先于设计和申请，认证第六十一日成为撤销事由 | 独立代理、机关在场且共同检查并已记录水文季节，认证以实测日零，未推自动撤销；前项为可代表业主
theorem evaluator :
  let f := fun (qualified passed member joint : Bool) (field design application sent : Nat) =>
    (qualified && passed && !member && joint,
      decide (field < design ∧ field < application),decide (sent > field + 60))
  f true true false true 1 2 3 61 = (true,true,false) ∧
  f true true true true 1 2 3 62 = (false,true,true) ∧
  f true true false true 3 2 4 60 = (true,false,false) ∧
  f true false false true 1 2 2 24 = (false,true,false) ∧
  f true true false false 2 3 2 50 = (false,false,false) := by decide

--@ 11007 11008 11009 11012 | 个人安装许可最长二年与施工许可通常三年分开，发现现场不符须停工重申请，未拿合格证排污另违规 | 固定两证同日起算，前者给满两年，后者尚未完工，按整月并避开当日时点，无延期；末为假设此时向新系统排污的独立检查
theorem permitStages :
  let f := fun (months : Nat) (differs certificate : Bool) =>
    (decide (months < 24),decide (months < 36) && !differs,differs,!certificate)
  f 23 false false = (true,true,false,true) ∧ f 25 false false = (false,true,false,true) ∧
  f 37 false false = (false,false,false,true) ∧ f 14 true false = (true,false,true,true) := by decide

--@ 11010 11011 11013 | 默认业主与经营者各负全责，许可申请构成合理时段入内同意，实际受阻可求令状，信息要求可及其他人 | 只问法定主体可及性；末项假定行政机关调查是否受规制、所求合理，非令状当然签发
theorem inspectionAccess :
  let f := fun (owns operates files reasonable barred relevant : Bool) =>
    (owns || operates,files && reasonable,reasonable && barred,relevant)
  f false true true true true true = (true,true,true,true) ∧
  f true false false true true false = (true,false,true,false) ∧
  f false false false true false true = (false,false,false,true) ∧
  f true true true false false true = (true,false,false,true) := by decide

--@ 11013 11014 11105 11106 | 单纯整改信不得走命令申诉，地方命令进法院，州命令对象可申请听证；逐日逾期各成一项 | 仅肯定指明途径，不排第026项第4款转引产生的其他复核；无另行停止，给定命令已有效送达并逾期未遵
theorem recourse :
  let f := fun (letter state adverse target : Bool) (days : Nat) =>
    (!letter && !state && adverse,!letter && state && target,if letter || !target then 0 else days)
  f true true true true 5 = (false,false,0) ∧ f false true true true 3 = (false,true,3) ∧
  f false false true true 2 = (true,false,2) ∧ f false true true false 1 = (false,false,0) := by decide

--@ 11015 11016 | 未批添加剂推荐限列举职业而实际添加及未经批准的恢复工艺推荐不限职业；许可不等于认可效果 | 假定两个独立产品同一许可状态，前项限单纯推荐，工艺排通常抽吸疏通，已获准后宣称背书仍违规
theorem endorsement :
  let f := fun (listed allowed recommends acts claims : Bool) =>
    (!allowed && (acts || (listed && recommends)),!allowed && (acts || recommends),allowed && claims)
  f false false true false false = (false,true,false) ∧ f true false true false false = (true,true,false) ∧
  f false false false true false = (true,true,false) ∧ f true true true true true = (false,false,true) := by decide

--@ 11017 11033 11028 | 私井距吸收区一百与距化粪池五十英尺各自独立，还在一百五十英尺场评记录圈内 | 典型私饮水井，均无减距许可；头两项为各自距离违反，末项按系统拟址测量，非由水源记录直接推禁建
theorem wellDistances :
  let f := fun (field tank location : Nat) =>
    (decide (field < 100),decide (tank < 50),decide (location ≤ 150))
  f 100 50 52 = (false,false,true) ∧ f 99 54 58 = (true,false,true) ∧
  f 102 49 70 = (false,true,true) ∧ f 190 160 170 = (false,false,false) := by decide

--@ 11018 11093 | 弃用或合法接管前档案可查，接管后停用的旧系统未经复检认定不得再用 | 限同一系统接管后才停用，弃用手续已办，末项只核复用门槛，不免其他批准，不推终止保管即准销毁或拒绝查询
theorem abandoned :
  let f := fun (connected stopped inspection canComply : Bool) =>
    let out := connected && stopped
    (!connected,out,out && !(inspection && canComply))
  f false false false false = (true,false,false) ∧ f true true true false = (false,true,true) ∧
  f true true false true = (false,true,true) ∧ f true true true true = (false,true,false) := by decide

--@ 11022 11023 11024 11027 11028 | 主区与备用区各两深孔，不得靠合计四孔替代；地层厚度、速度区边界、遇岩实际深度分别留档 | 固定有两区、各有可辨层且遇岩，涉及速度区，无额外测试要求，主管在场，其他字段全齐；不推准建
theorem observedArea :
  let f := fun (primary reserve : Nat) (thickness velocity rock : Bool) =>
    (decide (primary ≥ 2 ∧ reserve ≥ 2), thickness && velocity && rock)
  f 3 1 true true true = (false,true) ∧ f 1 3 true true true = (false,true) ∧
  f 2 2 false true true = (true,false) ∧ f 2 2 true false true = (true,false) ∧
  f 2 2 true true false = (true,false) ∧ f 2 2 true true true = (true,true) := by decide

--@ 11025 11026 11034 | 在场见证最限制地点试验且土质不变才可考虑沿用旧值，两分钟与流量两千分界分别影响净距 | 已按顺序做完其余步骤，固定沿用获准时才读取第二项，分钟每英寸、距离按英尺，鼓起量给定，非技术设计建议
theorem percolation :
  let f := fun (present limiting unchanged : Bool) (rate flow distance rise : Nat) =>
    let minHeight := if rate ≤ 2 then 5 else 4
    (present && limiting && unchanged,decide (distance ≥ minHeight + if flow ≥ 2000 then rise else 0))
  f true true true 2 1999 5 1 = (true,true) ∧
  f true true true 2 2000 5 1 = (true,false) ∧
  f true true true 3 2000 5 1 = (true,true) ∧
  f true false true 3 2000 5 1 = (false,true) ∧
  f false true true 2 1999 4 0 = (false,false) ∧
  f true true false 2 1999 5 0 = (false,true) := by decide

--@ 11035 | 速度区旧槽更换例外，原址九五年三月三十一日已存且确无迁出办法才进入例外，堆肥厕无该支 | 海岸沙丘，旧槽已毁；重建升高建筑时按可提高推定且无反证
theorem coastalTank :
  let f := fun (tank old outside elevated : Bool) => tank && old && !(outside || elevated)
  f true true false false = true ∧ f false true false false = false ∧
  f true false false false = false ∧ f true true false true = false ∧
  f true true true false = false := by decide

--@ 11000 11003 11081 11082 11083 | 分割后共用须申请，未增容与增容的无变通路径不同；普通增容还受各自可建流量限制，集群例外只排该项 | 仅分割两设施，已完成检查，登记和财务及其余技术要求具备；两条分别测试未增与增容，第一项为共用申请的运维计划门槛
theorem dividedFacility :
  let f := fun (plan increase cluster : Bool) (proposed separate : Nat) =>
    (plan,plan && !increase,plan && increase && (cluster || decide (proposed ≤ separate)))
  f false false false 1000 1000 = (false,false,false) ∧
  f true false false 800 1000 = (true,true,false) ∧
  f true true false 1001 1000 = (true,false,false) ∧
  f true true false 1000 1000 = (true,false,true) ∧
  f true true true 1001 1000 = (true,false,true) := by decide

--@ 11086 11090 | 仅走经验人员路径，满一年并训练考试仍须机关批准；现有槽与配水箱都要揭开检查 | 固定检查已按其他要求开展，设施同时有两部件，未由此证明新业主预定用途足够
theorem licensedInspection :
  let f := fun (months : Nat) (training passed valid tank distribution : Bool) =>
    (decide (months ≥ 12) && training && passed && valid,tank && distribution)
  f 11 true true false true true = (false,true) ∧
  f 12 true true false true true = (false,true) ∧
  f 12 true true true false true = (true,false) ∧
  f 12 true true true true false = (true,false) ∧
  f 15 true true true true true = (true,true) := by decide

--@ 11087 11088 11089 11095 | 吸收系统过载造成回流经认定则进入升级，万至不足一万五由州审批，通常发现起两年但迫近危险另缩 | 私人普通设施，仅测指定失败标准，非更严重第304项第2款，排继续使用进度表，给定已指定的更短月数，流量均不足一万五
theorem backup :
  let f := fun (flow : Nat) (confirmed : Bool) (shortened elapsed : Nat) =>
    (confirmed,confirmed && decide (flow ≥ 10000 ∧ flow < 15000),
      confirmed && decide (elapsed > min shortened 24))
  f 9999 true 24 24 = (true,false,false) ∧ f 10000 true 24 25 = (true,true,true) ∧
  f 14999 true 4 5 = (true,true,true) ∧ f 12345 false 24 25 = (false,false,false) := by decide

--@ 11091 11092 11007 | 污泥达到十二英寸抽取门槛不当然允许更换，抽取能消急险则只限抽取；否则另核二十四小时、十四日、三十日三限 | 无其他抽取触发，持证者进行非吸收区必要结构抢修，其他合规且不改设计，给定先行通知小时、开工后报件和完成天数
theorem repairWindows :
  let f := fun (sludge : Nat) (pumpingWorks licensed : Bool) (advance filed done : Nat) =>
    (decide (sludge ≤ 12),!pumpingWorks && licensed && decide (advance ≥ 24 ∧ filed ≤ 14 ∧ done ≤ 30))
  f 12 true true 24 14 30 = (true,false) ∧ f 12 false true 24 14 30 = (true,true) ∧
  f 13 false true 23 14 30 = (false,false) ∧ f 12 false true 24 15 30 = (true,false) ∧
  f 12 false true 24 14 31 = (true,false) ∧ f 11 false false 24 13 28 = (true,false) := by decide

--@ 11097 11098 | 原系统只坏一个列明件，修复配合、水力正常且取得合格证可达目标；偏离通常标准须限于不可全面合规下必要最小幅度 | 既有私人小系统不增容，固定技术程序其他合规，后项仅看第405项偏离条件，不将建议次序写成义务
theorem componentGoal :
  let f := fun (compatible hydraulic certificate feasible listed minimal : Bool) =>
    (compatible && hydraulic && certificate,!feasible && listed && minimal)
  f true true true true true true = (true,false) ∧ f true true false true true true = (false,false) ∧
  f false false false false true true = (false,true) ∧
  f false false false false false true = (false,false) ∧ f false true false false true false = (false,false) := by decide

--@ 11032 11096 11099 11102 | 超既有批准容量的设计增流须先升级，不能只用地方升级批准，另求变通须不公且无完整替代途径并改善保护 | 符合七八年或现规范既有系统，变通只审第414项三门槛，排学校与禁变通条；最大可行符合本身无当然推定
theorem increasedDesign :
  let f := fun (old proposed : Nat) (upgraded unjust another better : Bool) =>
    let over := decide (proposed > old)
    (over && !upgraded, over, over && unjust && !another && better)
  f 1200 1300 false true true true = (true,true,false) ∧
  f 1200 1300 true true false true = (false,true,true) ∧
  f 1200 1300 true true false false = (false,true,false) ∧
  f 1200 1200 false false false false = (false,false,false) := by decide

--@ 11099 11100 11101 | 新建请求需证几乎全部受益使用受剥夺及同等保护，邻户告知提前十日，所附条件书面另核 | 一般地方变通，其余不公事实具备，所有毗邻者已挂号通知，列明项目可变；后项假定附条件准予独立查文书
theorem newVariance :
  let f := fun (benefit equivalent : Bool) (lead : Nat) (conditions written : Bool) =>
    (benefit && equivalent,decide (lead ≥ 10),!conditions || written)
  f true true 10 true false = (true,true,false) ∧ f true false 11 true true = (false,true,true) ∧
  f false true 9 false false = (false,false,true) ∧ f true true 9 true true = (true,false,true) := by decide

--@ 11054 11103 | 天然透水层四英尺下限新建不得变通，升级缺替代且各项证明齐时两英尺是考虑底线 | 取主区备用区最低厚度，限原位更换，其他门槛另核；证明含全址深孔、邻地请求不获和设计同时地下水测试
theorem varianceFloor :
  let f := fun (main reserve : Nat) (fresh alternate proof : Bool) =>
    let depth := min main reserve
    (decide (depth ≥ 4), !fresh && !alternate && proof && decide (2 ≤ depth ∧ depth < 4))
  f 4 4 true false true = (true,false) ∧ f 4 3 true false true = (false,false) ∧
  f 2 4 false false true = (false,true) ∧ f 1 4 false false true = (false,false) ∧
  f 4 2 false true true = (false,false) ∧ f 4 2 false false false = (false,false) := by decide

--@ 11104 11031 10999 | 中小学获准水表变通后用开学日均量两倍，日均五千已触及万加仑审批门槛，大学无此学校路径 | 以私人学校为例且其余要件齐，批准由州机关作出，中小学含公私两类，未获准仍按适用设计量，不由此变更申请审批机关
theorem schoolMeter :
  let f := fun (school approved : Bool) (average standard : Nat) =>
    let design := if school && approved then 2 * average else standard
    (design,decide (design ≥ 10000))
  f true true 4999 12000 = (9998,false) ∧ f true true 5000 12000 = (10000,true) ∧
  f true false 4999 12000 = (12000,true) ∧ f false false 4500 11000 = (11000,true) := by decide

--@ 11108 11109 11110 11111 11112 | 区域合作与转装地点监管有别，首收镇许可跨年终止，其他过境镇另登记，车辆豁免不径免设备检查或处理场批准 | 首项是可组区，次项为无固定储存的车辆间转卸地点，三项只查第502项，末项是设备与处置。均用合规公路罐车，首收许可当年已发
theorem wasteDistrict :
  let f := fun (internal permanent exempt sameYear transit equipment works : Bool) =>
    (internal,!permanent,exempt || (sameYear && transit),equipment && works)
  f true false false true true true true = (true,true,true,true) ∧
  f true true false false true true true = (true,false,false,true) ∧
  f true false true false false false true = (true,true,true,false) ∧
  f true false false true false true true = (true,true,false,true) ∧
  f false false true false false true false = (false,true,true,false) := by decide

--@ 11070 11084 | 既有氮敏感区住宅堆肥灰水方案增至六百六十须无黑水排放且场外处置，采用增量后年度检查结果次年一月底双方收齐 | 只限住宅第7款，排新建或设施增流，非商业七百七十上限；日期均为次年有效月日，两个收件时间独立
theorem greywater :
  let f := fun (black offSite : Bool) (dept town : Nat) =>
    let available := !black && offSite
    (available,available && decide (max dept town ≤ 131))
  f false true 131 131 = (true,true) ∧ f false true 201 130 = (true,false) ∧
  f false true 130 201 = (true,false) ∧ f true true 130 129 = (false,false) ∧
  f false false 131 131 = (false,false) := by decide

--@ 11073 11074 11080 | 堆肥厕属替代类型，通用认证免再报有使用条件，未循环副产液的两种列举去向或特别批准均可 | 无地下水许可替代，给定无直接液污排放，其他条件具备。灰水含池及渗滤、清运人有证且合法处置，只测免再次向州申请
theorem generalCertificate :
  let f := fun (recycles tank leach removal specialApproval : Bool) =>
    recycles || (tank && leach) || removal || specialApproval
  f false true true false false = true ∧ f false false true false false = false ∧
  f false false false true false = true ∧ f false false false false true = true ∧
  f true false false false false = true ∧ f false true false false false = false := by decide

--@ 11029 11094 11072 11075 | 通常设计偏离需特定路径，未获批不得销售或安装；补救使用另限既存失败等设施、未满一万且不增流 | 固定未另有共享、变通、地方升级或地下水许可，非标提案，第一项为缺批准仍出售或安装，第二项只测补救前三门槛，其余未断
theorem remedialUse :
  let f := fun (approved sale install failing : Bool) (old planned : Nat) =>
    (!approved && (sale || install),failing && decide (planned < 10000 ∧ planned ≤ old))
  f false true false true 9999 9999 = (true,true) ∧ f false false true true 10000 10000 = (true,false) ∧
  f false false false true 8500 8600 = (false,false) ∧ f true true true false 8400 8000 = (false,false) := by decide

--@ 11074 11076 11078 11040 | 试点限十五处且每处使用前批准，地方先批、必需运行监测计划须获准，普通注册卫生师设计至两千 | 单项技术，无替代资格，拟作为第几处按已批准总数含本次计，给定既有不增流试点，分开测试设计人与试点
theorem pilots :
  let f := fun (count flow : Nat) (townFirst stateSite plans engineer : Bool) =>
    (decide (count ≤ 15) && townFirst && stateSite && plans, engineer || decide (flow ≤ 2000))
  f 15 2000 true true true false = (true,true) ∧ f 16 2000 true true true false = (false,true) ∧
  f 15 2001 true true true false = (true,false) ∧ f 14 2600 false true true true = (false,true) ∧
  f 2 1000 true false true false = (false,true) ∧ f 3 1300 true true false false = (false,true) := by decide

--@ 11077 11079 | 临时批准比较基准随接管可行性改变；通用认证另需州内大规模使用或同气候外州可比资料并证明等效 | 给定法定口径的预测与证明，外州资料含运行维护和监测文件，不由试点或临时批准自动推认证
theorem provisional :
  let f := fun (sewer basic equivSewer proven domestic other : Bool) =>
    (if sewer then equivSewer else basic,proven && (domestic || other))
  f true true false false false false = (false,false) ∧
  f false true false false true false = (true,false) ∧
  f false true false true false true = (true,true) ∧
  f true true true true false false = (true,false) := by decide
end MA.Environment64.Environment
#print axioms MA.Environment64.Environment.grantProjection
#print axioms MA.Environment64.Environment.grantNeutrality
#print axioms MA.Environment64.Environment.twoApplicants
#print axioms MA.Environment64.Environment.budgetAlreadyBlocks
#print axioms MA.Environment64.Environment.eligibility
#print axioms MA.Environment64.Environment.wrongOffset
#print axioms MA.Environment64.Environment.eligibleActivities
#print axioms MA.Environment64.Environment.grantPeriods
#print axioms MA.Environment64.Environment.awardStage
#print axioms MA.Environment64.Environment.oversight
#print axioms MA.Environment64.Environment.publicParticipation
#print axioms MA.Environment64.Environment.petitionSignatures
#print axioms MA.Environment64.Environment.petitionExceptions
#print axioms MA.Environment64.Environment.meetingRange
#print axioms MA.Environment64.Environment.continuingDesignation
#print axioms MA.Environment64.Environment.propertyNotice
#print axioms MA.Environment64.Environment.publicSafety
#print axioms MA.Environment64.Environment.staggered2014
#print axioms MA.Environment64.Environment.signedOpinion
#print axioms MA.Environment64.Environment.irreparable
#print axioms MA.Environment64.Environment.continuingProtection
#print axioms MA.Environment64.Environment.falseFile
#print axioms MA.Environment64.Environment.timelyAssurance
#print axioms MA.Environment64.Environment.monitoringTransition
#print axioms MA.Environment64.Environment.pendingAppeal
#print axioms MA.Environment64.Environment.reimbursementMerits
#print axioms MA.Environment64.Environment.priorityNotice
#print axioms MA.Environment64.Environment.denyFacts
#print axioms MA.Environment64.Environment.recoveryTotal
#print axioms MA.Environment64.Environment.selectRecord
#print axioms MA.Environment64.Environment.certifyRecord
#print axioms MA.Environment64.Environment.confidentialRecord
#print axioms MA.Environment64.Environment.auditWindow
#print axioms MA.Environment64.Environment.auditNotices
#print axioms MA.Environment64.Environment.silenceAtAudit
#print axioms MA.Environment64.Environment.volunteerRelief
#print axioms MA.Environment64.Environment.interimDecision
#print axioms MA.Environment64.Environment.accessLimits
#print axioms MA.Environment64.Environment.sealAndDate
#print axioms MA.Environment64.Environment.intervention
#print axioms MA.Environment64.Environment.annualLists
#print axioms MA.Environment64.Environment.projectApplication
#print axioms MA.Environment64.Environment.effectiveBefore
#print axioms MA.Environment64.Environment.prematureDecision
#print axioms MA.Environment64.Environment.noticeFifteen
#print axioms MA.Environment64.Environment.durationChange
#print axioms MA.Environment64.Environment.permitEnd
#print axioms MA.Environment64.Environment.hearingAttachment
#print axioms MA.Environment64.Environment.ladingStages
#print axioms MA.Environment64.Environment.temporaryStorage
#print axioms MA.Environment64.Environment.outlets
#print axioms MA.Environment64.Environment.additiveScope
#print axioms MA.Environment64.Environment.writtenOverride
#print axioms MA.Environment64.Environment.federalReview
#print axioms MA.Environment64.Environment.adequatePrograms
#print axioms MA.Environment64.Environment.narrowFederal
#print axioms MA.Environment64.Environment.priorHolder
#print axioms MA.Environment64.Environment.propertyContinuation
#print axioms MA.Environment64.Environment.phasedWork
#print axioms MA.Environment64.Environment.laterKnowledge
#print axioms MA.Environment64.Environment.differentRoles
#print axioms MA.Environment64.Environment.threatenedRoad
#print axioms MA.Environment64.Environment.convertedThreshold
#print axioms MA.Environment64.Environment.overlappingThreat
#print axioms MA.Environment64.Environment.classesOfRemoval
#print axioms MA.Environment64.Environment.distinctReports
#print axioms MA.Environment64.Environment.retraction
#print axioms MA.Environment64.Environment.identification
#print axioms MA.Environment64.Environment.federalList
#print axioms MA.Environment64.Environment.aggregate
#print axioms MA.Environment64.Environment.reportingClass
#print axioms MA.Environment64.Environment.nonReportable
#print axioms MA.Environment64.Environment.initialWindow
#print axioms MA.Environment64.Environment.mandatoryAssessment
#print axioms MA.Environment64.Environment.statedIntention
#print axioms MA.Environment64.Environment.hazardOpinion
#print axioms MA.Environment64.Environment.IRACompletion
#print axioms MA.Environment64.Environment.abatementPlan
#print axioms MA.Environment64.Environment.abatementClocks
#print axioms MA.Environment64.Environment.abatementPublication
#print axioms MA.Environment64.Environment.utilityStop
#print axioms MA.Environment64.Environment.utilityCompliance
#print axioms MA.Environment64.Environment.utilityReports
#print axioms MA.Environment64.Environment.firstInvestigation
#print axioms MA.Environment64.Environment.tierOutcomes
#print axioms MA.Environment64.Environment.defaultTier
#print axioms MA.Environment64.Environment.publicationRange
#print axioms MA.Environment64.Environment.grandfathered
#print axioms MA.Environment64.Environment.classificationReset
#print axioms MA.Environment64.Environment.changedByAgency
#print axioms MA.Environment64.Environment.exactBoundary
#print axioms MA.Environment64.Environment.securedPossession
#print axioms MA.Environment64.Environment.assessEntry
#print axioms MA.Environment64.Environment.phaseTwoProof
#print axioms MA.Environment64.Environment.combinedPlan
#print axioms MA.Environment64.Environment.twoOutcomes
#print axioms MA.Environment64.Environment.technologyScreen
#print axioms MA.Environment64.Environment.alternatives
#print axioms MA.Environment64.Environment.temporarySteps
#print axioms MA.Environment64.Environment.barrierRecord
#print axioms MA.Environment64.Environment.implementation
#print axioms MA.Environment64.Environment.finalInspector
#print axioms MA.Environment64.Environment.publicPhases
#print axioms MA.Environment64.Environment.monitoring
#print axioms MA.Environment64.Environment.feeSwitch
#print axioms MA.Environment64.Environment.operationStatus
#print axioms MA.Environment64.Environment.mechanicalFailure
#print axioms MA.Environment64.Environment.finalStatement
#print axioms MA.Environment64.Environment.feePeriod
#print axioms MA.Environment64.Environment.scheduleAlignment
#print axioms MA.Environment64.Environment.presumptions
#print axioms MA.Environment64.Environment.alternativeSchedule
#print axioms MA.Environment64.Environment.hearingFees
#print axioms MA.Environment64.Environment.waiverTiming
#print axioms MA.Environment64.Environment.courseMaterials
#print axioms MA.Environment64.Environment.transitionCoverage
#print axioms MA.Environment64.Environment.cureMonths
#print axioms MA.Environment64.Environment.historicalClasses
#print axioms MA.Environment64.Environment.incompleteSite
#print axioms MA.Environment64.Environment.shortestHorizon
#print axioms MA.Environment64.Environment.gardenRestriction
#print axioms MA.Environment64.Environment.solutionForms
#print axioms MA.Environment64.Environment.deepSoil
#print axioms MA.Environment64.Environment.legacyDevice
#print axioms MA.Environment64.Environment.shutdown
#print axioms MA.Environment64.Environment.excavation
#print axioms MA.Environment64.Environment.grantRecord
#print axioms MA.Environment64.Environment.consolidatedGrant
#print axioms MA.Environment64.Environment.administrativeLimit
#print axioms MA.Environment64.Environment.twoInterestHolders
#print axioms MA.Environment64.Environment.changedUse
#print axioms MA.Environment64.Environment.grantChanges
#print axioms MA.Environment64.Environment.confirmation
#print axioms MA.Environment64.Environment.solutionNotice
#print axioms MA.Environment64.Environment.dailyFlow
#print axioms MA.Environment64.Environment.camps
#print axioms MA.Environment64.Environment.sharedThreshold
#print axioms MA.Environment64.Environment.evaluator
#print axioms MA.Environment64.Environment.permitStages
#print axioms MA.Environment64.Environment.inspectionAccess
#print axioms MA.Environment64.Environment.recourse
#print axioms MA.Environment64.Environment.endorsement
#print axioms MA.Environment64.Environment.wellDistances
#print axioms MA.Environment64.Environment.abandoned
#print axioms MA.Environment64.Environment.observedArea
#print axioms MA.Environment64.Environment.percolation
#print axioms MA.Environment64.Environment.coastalTank
#print axioms MA.Environment64.Environment.dividedFacility
#print axioms MA.Environment64.Environment.licensedInspection
#print axioms MA.Environment64.Environment.backup
#print axioms MA.Environment64.Environment.repairWindows
#print axioms MA.Environment64.Environment.componentGoal
#print axioms MA.Environment64.Environment.increasedDesign
#print axioms MA.Environment64.Environment.newVariance
#print axioms MA.Environment64.Environment.varianceFloor
#print axioms MA.Environment64.Environment.schoolMeter
#print axioms MA.Environment64.Environment.wasteDistrict
#print axioms MA.Environment64.Environment.greywater
#print axioms MA.Environment64.Environment.generalCertificate
#print axioms MA.Environment64.Environment.remedialUse
#print axioms MA.Environment64.Environment.pilots
#print axioms MA.Environment64.Environment.provisional
