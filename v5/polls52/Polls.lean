import Std

namespace MA.Polls52

-- Monetary units here are costs, with the secretary's optional improvements
-- already approved and undertaken. A replacement is supplied on application.
def costs (first maintenance improvements replacement : Nat)
    (damaged lost destroyed applied : Bool) : Nat × Nat :=
  (first + improvements, maintenance +
    if applied && (damaged || lost || destroyed) then replacement else 0)

--@ 26351 26353 26354 | 适用州票箱首次提供和已选定核准改良由州承担，遗失申请替换时市镇支出恰增替换费 | 维护照付，仅计四项，固定§7A区划及§32核准
theorem replacementDelta (f m i r : Nat) :
    let a := costs f m i r false true false false
    let b := costs f m i r false true false true
    b.1 = a.1 ∧ b.1 = f+i ∧ b.2 = a.2+r ∧ b.2=m+r := by simp [costs]

abbrev damagePenalty (wilful malicious : Bool) (fine months : Nat) :=
  (wilful = true ∨ malicious = true) ∧
    ((0 < fine ∧ fine ≤ 500 ∧ months = 0) ∨
     (fine = 0 ∧ 0 < months ∧ months ≤ 12))

--@ 26352 26351 | 就按§26供给的票箱毁损，两种主观要件分别足够，法条二选一上界不能拼成并罚 | 限正整美元和整月处罚向量，年按十二月，不处理裁量判刑
theorem disjunctiveSanction :
    damagePenalty true false 500 0 ∧ damagePenalty false true 0 12 ∧
    ¬ damagePenalty true true 500 12 ∧ ¬ damagePenalty false false 1 0 := by decide

abbrev sealProtocol (designated sealedRequired endTerm returnedSeal records docs : Bool) :=
  designated = true ∧ sealedRequired = true ∧
    (endTerm = true → returnedSeal = true ∧ records = true ∧ docs = true)

--@ 26356 | 假设指定印记且已封全部法定容器，未移交档案的印章单还会在任满时失败 | 仅交接条件，任内保管另须满足
theorem sealAndRecords (ended : Bool) :
    sealProtocol true true ended true false true ↔ ended = false := by cases ended <;> decide

abbrev mayAppoint (written officer candidateHere : Bool) (n : Nat) :=
  written = true ∧ 1 ≤ n ∧ officer = false ∧ candidateHere = false

--@ 26357 | 书面任命人数充足仍排除§11官员和本区候选人，异区候选身份本身不触发此门槛 | 限使用投票机，候选在本区预先作业另禁
theorem custodianConflict (n : Nat) (o c : Bool) (hn : 0 < n) :
    mayAppoint true o c n ↔ o=false ∧ c=false := by simp [mayAppoint, show 1 ≤ n by omega]

-- Warden-designated precinct officers, a cohort drawn only from the two
-- leading parties. Machine failure additionally requires a cross-party pair.
abbrev repairWitnesses (a b : Nat) :=
  2 ≤ a+b ∧ a=b ∧ 0<a ∧ 0<b

--@ 26357 26362 17474 | 两大党监修时，满足规章至少两人与法条等额、异党在场恰等于每党同一正人数 | 限长官要求的机械停机修复，两党且均经指定，另须签报原因
theorem balancedRepair (a b : Nat) :
    repairWitnesses a b ↔ 1 ≤ a ∧ a=b := by unfold repairWitnesses; omega

--@ 26357 26362 17474 | 两人但同党可过只看人数的检查，仍缺异党和均衡 | 反事实弱化，仅看监修资格，不推断修复结果
theorem twoIsNotEnough : 2 ≤ 2+0 ∧ ¬repairWitnesses 2 0 ∧ repairWitnesses 1 1 := by decide

abbrev emergencyUse (machines needWork : Nat) := 0 < machines ∧ machines = needWork

abbrev removeRequired (mechanicalFailure restored : Bool) :=
  mechanicalFailure=true ∧ restored=false

--@ 26358 26362 | 仅一台停机不可修而其余可用时应停用该台，不满足全部须修调的备用票触发条件 | 固定无其他故障，提前备票和停机报表义务独立
theorem lastMachine (remaining : Nat) :
    (removeRequired true false ∧ ¬emergencyUse (remaining+1) 1) ↔
      0 < remaining := by simp [removeRequired,emergencyUse]; omega

abbrev backup (machines needWork : Nat) (largeMark listEntry : Bool) :=
  emergencyUse machines needWork ∧ largeMark=true ∧ listEntry=true

--@ 26358 | 四机均须修调且实际改投，漏背面大字或漏正式名册标注均不过关 | 机器故障用官方缺席式票，不含挑战票
theorem backupEvidence : backup 4 4 true true ∧ ¬backup 4 4 true false ∧
    ¬backup 4 4 false true ∧ ¬backup 4 3 true true := by decide

abbrev noReexam (approved accuracyLost efficiencyLost capacityLost : Bool) :=
  approved=true ∧ accuracyLost=false ∧ efficiencyLost=false ∧ capacityLost=false

--@ 26359 26369 | 已批准设备或电子名册的小改进即便保持精度及效率，丧失容量也会失去明确免重审条款 | 此项豁免不成立不推出重审必需
theorem capacityMatters (c : Bool) :
    noReexam true false false c ↔ c=false := by cases c <;> decide

-- Two 30-day outer limits, represented relative to the submission date.
-- No earliest permissible filing date or reconciliation is implied.
abbrev statutoryOuter (approvedAt filedAt : Nat) := filedAt ≤ approvedAt+30
abbrev regulatoryOuter (filedAt : Nat) := filedAt ≤ 30

--@ 26359 17463 | 固定提交时零点，按批准后30日与提交后30日分别审查，同一报告仅过成文法外界恰在(30,批准日+30] | 只比最迟日期，完成审查和批准同日，未断定提交定义或实际违法
theorem laterWindow (day filed : Nat) :
    (statutoryOuter day filed ∧ ¬regulatoryOuter filed) ↔
    30 < filed ∧ filed ≤ day+30 := by unfold statutoryOuter regulatoryOuter; omega

--@ 26359 17463 | 提交后20日批准、40日报告，离批准20日但超过提交30日上限 | 假设两条针对同一完整提交和同一报告，不是已发生事件
theorem filingExample : statutoryOuter 20 40 ∧ ¬regulatoryOuter 40 := by decide

abbrev submission (specs demo : Bool) (events communities : Nat) :=
  specs=true ∧ demo=true ∧ 2 ≤ events ∧ 1 ≤ communities

--@ 17464 17463 | 缺少第二场测试不能用增加社区数替代，两次可在同地完成 | 无酌情修改，含合规证明与办公室演示，非测试许可
theorem distinctElections :
    submission true true 2 1 ∧ ¬submission true true 1 2 := by decide

abbrev expertCap (appropriation : Bool) (experts : Nat) :=
  experts=0 ∨ (appropriation=true ∧ experts ≤ 3)

--@ 26359 17464 | 三名合格专家仅在有拨款时通过此项，第四名即使有拨款亦不过 | 设备审查酌聘上限，不套用§33I技术专家条款
theorem threeExperts (a : Bool) :
    (expertCap a 3 ↔ a=true) ∧ ¬expertCap a 4 := by cases a <;> decide

abbrev continueUse (approved revoked : Bool) (lead : Nat) :=
  approved=true ∧ revoked=false ∧ 180 ≤ lead

--@ 26359 17465 17463 | 州选举非实地测试时原批准已达180日，依法撤回仍阻断继续使用 | 已在用设备，听证后不合规可撤而非自动撤，书面报告与通知分开
theorem withdrawn (days : Nat) (h : 180 ≤ days) :
    continueUse true false days ∧ ¬continueUse true true days := by simp [continueUse,h]

-- 950 CMR 50.01(1) describes a device, not an entire mixed precinct.
abbrev electronic (tabulator specialInk punch : Bool) :=
  tabulator=true ∨ specialInk=true ∨ punch=true
abbrev machine (mechanicalOrAutomatic tabulator specialInk punch : Bool) :=
  mechanicalOrAutomatic=true ∧ ¬electronic tabulator specialInk punch

--@ 17461 | 依§37授权的投票方法规章，同一设备属于电子系统时排除53章投票机路径，仅机械自动不能分流 | 限可投可计装置，电子系统可用纸票，不推出整个投票站只能适用一章
theorem methodsPartition (e i p : Bool) :
    (machine true e i p ∨ electronic e i p) ∧
    ¬(machine true e i p ∧ electronic e i p) := by cases e <;> cases i <;> cases p <;> decide

-- A voting machine *with electronic components* need not be an electronic
-- voting SYSTEM. Keep the two predicates separate.
abbrev counters (components publicCount protective dedicated internalReg : Bool) :=
  publicCount=true ∧ (protective=true ∨ components=true) ∧
    (dedicated=true ∨ (components=true ∧ internalReg=true))

--@ 26361 17462 | 仅装电子登记及公开计数器时，保护和候选人问题专用计数器替代方案只适用于含电子组件机 | 限计数器子项，未豁免公开计数和其余装置
theorem componentException (c : Bool) :
    (counters c true false false true ↔ c=true) ∧
    ¬counters c false true true true := by cases c <;> decide

abbrev capacity (alreadyUsed paperLayout replacingSame : Bool) (spaces replaced total : Nat) :=
  alreadyUsed=true ∨ 50 ≤ spaces ∨ paperLayout=true ∨
  (replacingSame=true ∧ 2*replaced ≤ total)

--@ 17462 | 原有五台同型少格机仅更换两台可免50格，换三台不可，纸面同式结构另行豁免 | 新机1979年4月3日未用，更换仅为替代，例中总数奇数
theorem capacityException :
    capacity false false true 49 2 5 ∧ ¬capacity false false true 49 3 5 ∧
    capacity false true true 49 3 5 ∧ capacity false false false 50 0 5 := by decide

abbrev primaryNotice (separate : Bool) (sentLead : Nat) :=
  separate=true → 120 ≤ sentLead

--@ 26360 17461 | 州初选按党分机列名且提前119天通知不够，120天过关，非按党分机不套此限 | §33针对分机台数决定通知，区别分开标记单元和采购
theorem separatePartyMachines :
    ¬primaryNotice true 119 ∧ primaryNotice true 120 ∧ primaryNotice false 119 := by decide

abbrev secrecyReview (paper candidate : Nat) := paper ≤ candidate

--@ 26360 17462 | 机器或电子系统若保密度低于官方纸票，下限未过，即使是只差一级 | 仅抽象序数刻度，比较通过不代表获得批准
theorem noPrivacyDiscount (level : Nat) :
    ¬secrecyReview (level+1) level ∧ secrecyReview level level := by unfold secrecyReview; omega

abbrev adopt (approved majority : Bool) (minDays days noticeDelay : Nat) :=
  approved=true ∧ majority=true ∧ minDays ≤ days ∧ noticeDelay ≤ 5
def firstUseDays (isMachine statewide : Bool) : Nat :=
  if isMachine || statewide then 120 else 60
def stopDays (statewide : Bool) : Nat := if statewide then 90 else 30

--@ 26370 17461 26359 | 地方首次启用电子系统与投票机的时间差恰为提前60至119日，州大选两者同为120日 | 设备早已核准，合法多数且五日内通知，不含停止使用
theorem municipalDifference (lead : Nat) :
    (adopt true true (firstUseDays false false) lead 5 ∧
      ¬adopt true true (firstUseDays true false) lead 5 ↔ 60 ≤ lead ∧ lead < 120) ∧
    firstUseDays false true = firstUseDays true true := by
  simp [firstUseDays,adopt]

--@ 26369 26370 | 州选举提前60天决定并第五日通知，电子名册过其门槛而两类计票设备首次使用均不过 | 名册适格机关已投票，另两项已获多数，三个对象都已核准
theorem booksAreDifferent :
    adopt true true 60 60 5 ∧ ¬adopt true true 60 60 6 ∧
    ¬adopt true true (firstUseDays false true) 60 5 ∧
    ¬adopt true true (firstUseDays true true) 60 5 := by decide

--@ 26370 | 机器和电子系统停用时，地方满足且州大选不满足的时间窗恰为提前30至89日 | 五日内通知，排除影响州务卿设备选择的操作
theorem stopWindow (lead : Nat) :
    (stopDays false ≤ lead ∧ ¬stopDays true ≤ lead) ↔
      30 ≤ lead ∧ lead < 90 := by simp [stopDays]

--@ 17463 26370 | 假设州审批先于地方决定，决定距州大选120日合格仍可因审批距投票不足180日失败 | 非实地试用，批准效力持续，先后以提前天数倒序比较
theorem independentCalendars (decision approval : Nat) (h : decision ≤ approval) :
    (adopt true true 120 decision 5 ∧ ¬continueUse true false approval) ↔
      120 ≤ decision ∧ decision ≤ approval ∧ approval < 180 := by
  simp [adopt,continueUse,h]

-- Antecedent: a machine place, an official-ballot election and a valid
-- challenge. Follow the challenge route even after the usual list check.
abbrev enterMachine (checked eligible challenged certificate : Bool) :=
  checked=true ∧ eligible=true ∧ challenged=false ∧ certificate=true
abbrev challengeFile (officialMarked oath voterWrites officerAdds deposited cv : Bool) :=
  officialMarked=true ∧ oath=true ∧ voterWrites=true ∧ officerAdds=true ∧
   (deposited=true → cv=true)

--@ 26362 26372 26373 26440 | 名册及证书就绪仍不能让被合法质疑者用机器，改走挑战票宣誓记载且入箱后加C.V. | 固定现场适用正式票的机器选举，§85姓名住址、质疑人及理由另记
theorem challengedRoute :
    enterMachine true true false true ∧ ¬enterMachine true true true true ∧
    challengeFile true true true true true true ∧
    ¬challengeFile true false true true true true ∧
    ¬challengeFile true true true true true false := by decide

abbrev protectedChoice (declared unableReadEnglish physical unableRead : Bool) :=
  declared=true ∧ (unableReadEnglish=true ∨ physical=true ∨ unableRead=true)

--@ 26362 26432 | 已向主持人陈明无法自行投票，英语阅读障碍或身体障碍各自足以进入指定协助例外 | 只取声明且障碍致不能填投，指定者适格，联邦限制另审
theorem chosenAssistance :
    protectedChoice true true false false ∧ protectedChoice true false true false ∧
    ¬protectedChoice false true false false ∧ ¬protectedChoice true false false false := by decide

abbrev insideInstructions (differentParties departedBeforeVote persuasion : Bool) :=
  differentParties=true ∧ departedBeforeVote=true ∧ persuasion=false

--@ 26363 26362 | 入亭后要求进一步操作指导，异党两员没有提前离开或试图劝选均不合格 | 限两名指导者，区别栏外一般指导和§79指定协助
theorem retireBeforeVoting (stays persuades : Bool) :
    insideInstructions true (!stays) persuades ↔ stays=false ∧ persuades=false := by
  cases stays <;> cases persuades <;> decide

abbrev writeInMachine (place written affixed enclosed : Bool) :=
  place=true ∧ (written=true ∨ affixed=true ∨ enclosed=true)
abbrev writeInPaper (place written affixed : Bool) :=
  place=true ∧ (written=true ∨ affixed=true)

--@ 26364 26365 | 未列名候选人的机器与电子系统纸票通道，固定未采用放入方式时，位置与书写或贴签要求一致 | 仅按明文最低形式，未断定最终计票，不含卡套通道
theorem writeInAgreement (place written affixed : Bool) :
    (writeInMachine place written affixed false ↔ writeInPaper place written affixed) ∧
    ¬writeInMachine false written affixed true ∧ ¬writeInPaper false written affixed := by
  cases place <;> cases written <;> cases affixed <;> decide

abbrev blanks (seats spaces : Nat) := seats=spaces

--@ 26365 | 电子计数纸票两职各须预留相应名额，合计相同仍可能两职各错一格 | 单一职务候选名单末尾，适用第53章第34条的明示例外
theorem perOffice (a b : Nat) :
    (a+1)+(b+2) = (a+2)+(b+1) ∧ ¬blanks (a+1) (a+2) ∧ ¬blanks (b+2) (b+1) := by
  unfold blanks; omega

abbrev markPrecheck (demoUnits assigned checking officers : Nat) :=
  1 ≤ demoUnits ∧ 1 ≤ assigned ∧ 2*checking > officers

--@ 26365 | 设已展示一台并指派讲解员，开场检查恰半数陪同仍不足，多一人方过 | 仅特别标记单元，陪同人员母数给定，主持人另计
theorem beforeOpening (n : Nat) :
    ¬markPrecheck 1 1 n (2*n) ∧ markPrecheck 1 1 (n+1) (2*n) := by
  unfold markPrecheck; omega

abbrev central (designationLead units miles : Nat) (inState : Bool) :=
  designationLead ≥ 7 ∧ units ≥ 1 ∧ miles ≤ 50 ∧ inState=true

--@ 26366 17484 | 纸卡集中计票站提前7天指定、1台、州内50英里通过，距离或日期各越界1即失败 | 已选集中方式，整数里程已知，逐站办法另计
theorem centralBoundaries :
    central 7 1 50 true ∧ ¬central 6 1 50 true ∧ ¬central 7 1 51 true ∧
    ¬central 7 1 50 false ∧ ¬central 7 0 50 true := by decide

abbrev pretest (readyLead testedLead deckSize : Nat)
    (rejectOvervotes model otherAccuracies : Bool) :=
  4 ≤ readyLead ∧ 4 ≤ testedLead ∧ 50 ≤ deckSize ∧ rejectOvervotes=true ∧
    model=true ∧ otherAccuracies=true

--@ 26366 17479 | 备妥程序不能替代实际测试，单票式50张也不能替代超额选择退回测试 | 正式使用在选举日，模型及其他准确性项已满足，非初选
theorem deckConditions :
    pretest 6 4 50 true true true ∧ ¬pretest 6 3 50 true true true ∧
    ¬pretest 6 4 49 true true true ∧ ¬pretest 6 4 50 false true true := by decide

-- Notice is the later of service on every relevant committee chair and
-- posting. All dates below are LEADS, in days before the election. A first
-- operational use A days early implements the separate guidance in 26-12.
abbrev coupled (A notice test : Nat) := A+4 ≤ test ∧ test+3 ≤ notice
abbrev marginal (A notice test : Nat) := A+4 ≤ test ∧ A+7 ≤ notice

--@ 17479 | 测试提前量单独投影相等，任一可行测试日均可给出满足间距的通知日 | 不限日历上界，A=0按规章，提前启用参数另据通告26-12
theorem testProjection (A t : Nat) :
    ((∃ n, coupled A n t) ↔ (∃ n, marginal A n t)) ∧
    ((∃ n, coupled A n t) ↔ A+4 ≤ t) := by
  have hc : (∃ n, coupled A n t) ↔ A+4 ≤ t :=
    ⟨fun ⟨_,h⟩ => h.1, fun h => ⟨t+3,h,Nat.le_refl _⟩⟩
  have hm : (∃ n, marginal A n t) ↔ A+4 ≤ t :=
    ⟨fun ⟨_,h⟩ => h.1, fun h => ⟨A+7,h,Nat.le_refl _⟩⟩
  exact ⟨hc.trans hm.symm, hc⟩

--@ 17479 | 通知提前量单独投影相等，可行下限恰为距首次使用七天 | 向各党书面通知和张贴均完成的较晚日，不免除地点时间内容义务
theorem noticeProjection (A n : Nat) :
    ((∃ t, coupled A n t) ↔ (∃ t, marginal A n t)) ∧
    ((∃ t, coupled A n t) ↔ A+7 ≤ n) := by
  have hc : (∃ t, coupled A n t) ↔ A+7 ≤ n := by
    constructor
    · rintro ⟨t,h,k⟩; omega
    · intro h; exact ⟨A+4, Nat.le_refl _, by omega⟩
  have hm : (∃ t, marginal A n t) ↔ A+7 ≤ n :=
    ⟨fun ⟨_,h⟩ => h.2, fun h => ⟨A+4,Nat.le_refl _,h⟩⟩
  exact ⟨hc.trans hm.symm,hc⟩

--@ 17479 | 只查两个单独下限不会拒绝合格组合，误放恰为达单独下限却少于三天间隔的全部组合 | 假想审核器删去间距，未声称实际实施
theorem exactlyWhatIsLost (A n t : Nat) :
    (coupled A n t → marginal A n t) ∧
    ((marginal A n t ∧ ¬coupled A n t) ↔ A+4 ≤ t ∧ A+7 ≤ n ∧ n<t+3) := by
  unfold coupled marginal; omega

--@ 17479 | 两个各自合格日程交叉配对产生误放，通知仍早于测试 | 无提前投放，通知提前7天与测试提前5天的间隔只有2天
theorem crossedCalendar :
    coupled 0 7 4 ∧ coupled 0 8 5 ∧ marginal 0 7 5 ∧ 5 < (7 : Nat) ∧
    ¬coupled 0 7 5 ∧ coupled 0 8 4 := by decide

--@ 17479 | 早于首次使用四天测试时两个下限已足够，任何更早的固有测试日都有误放配对 | 固定可行测试提前量，存在性反例允许通知日自由选择
theorem exactRedundancy (A t : Nat) (ht : A+4 ≤ t) :
    (∀ n, marginal A n t ↔ coupled A n t) ↔ t=A+4 := by
  constructor
  · intro h
    have k := (h (A+7)).mp ⟨ht,Nat.le_refl _⟩
    unfold coupled at k
    omega
  · intro h n
    unfold marginal coupled; omega

--@ 17479 | 若测试固定，最少需要把通知提前的天数为截断差，推迟测试并非总能替代 | 已满足距首次使用四天，提前量均为整数
theorem minimalShift (A n t shift : Nat) (h : A+4 ≤ t) :
    coupled A (n+shift) t ↔ t+3-n ≤ shift := by unfold coupled; omega

--@ 17479 | 对选举日版本合格日程，改依通告按首次使用日倒推仍合格恰在原测试提前余量足够时 | 额外假设提前投放且通告适用，不把通告措辞放进规章
theorem advanceSensitivity (A n t : Nat) (h : coupled 0 n t) :
    coupled A n t ↔ A ≤ t-4 := by unfold coupled at *; omega

abbrev advanceAccess (businessDays : Nat) (openToPublic secured unread : Bool) :=
  2 ≤ businessDays ∧ openToPublic=true ∧ secured=true ∧ unread=true

--@ 26349 17479 | 通过测试通知的三日间距不等于通过提前开封投放的两工作日公告 | §25B(h)另行公告，固定测试与投放间距，工作日计数作为输入
theorem distinctNotices :
    coupled 5 12 9 ∧ ¬advanceAccess 1 true true true ∧
    advanceAccess 2 true true true ∧ ¬advanceAccess 2 false true true := by decide

abbrev warranty (serviceYears : Nat) (maintenanceBond indemnityBond : Bool) :=
  2 ≤ serviceYears ∧ maintenanceBond=true ∧ indemnityBond=true

--@ 26367 | 出租专用计票设备时，较长维修保证不能代替另项侵权诉讼抗辩及赔偿保证 | 固定出租，保证人充分，两周年自租期起，购入不适用本例
theorem bondsIndependent :
    warranty 2 true true ∧ ¬warranty 3 true false ∧ ¬warranty 1 true true := by decide

abbrev chairedByClerk (centralSite : Bool) := centralSite=true
abbrev roster (centralSite clerkPresides crossParty : Bool) (a b : Nat) :=
  (clerkPresides=true ↔ chairedByClerk centralSite) ∧ crossParty=true ∧ a=b

--@ 26368 17484 | 集中站由市镇书记员主持，非集中站由长官主持，改主持人不免检票员两党均分 | 限卡票站，市镇书记员与长官为不同人，站长与站书记异党，其余人员已齐
theorem centralException :
    roster true true true 2 2 ∧ roster false false true 2 2 ∧
    ¬roster true false true 2 2 ∧ ¬roster true true true 2 1 := by decide

abbrev manual (rejected mutilatedUnfeedable : Bool) :=
  rejected=true ∨ mutilatedUnfeedable=true
def handCredit (setAside mutilatedUnfeedable overvote : Bool) (marks : Nat) : Nat :=
  if (setAside || mutilatedUnfeedable) && !overvote then marks else 0

--@ 26368 17484 | 机器退回或损坏不能送入均转手计，某职超选不抹去同卡另一职合格票 | 尚未计入的卡片，异党双员，不重打孔，固定第二职一有效票
theorem officeSpecific :
    manual true false ∧ manual false true ∧
    handCredit true false true 2=0 ∧ handCredit true false false 1=1 ∧
    handCredit false true false 1=1 := by decide

abbrev tabulated (machineVotes handVotes absentee extra : Nat) :=
  machineVotes+handVotes+absentee+extra

--@ 26368 17484 | 单选区同一候选人手计并入总票时，已由手计记入者若又机器累加会恰多出手计数 | 分区、不重复，手计为有效票数，非拒卡张数
theorem noDoubleCounting (m h a b : Nat) :
    tabulated (m+h) h a b = tabulated m h a b+h ∧
    (tabulated (m+h) h a b = tabulated m h a b ↔ h=0) := by unfold tabulated; omega

-- §37 requires several distinct regulatory subjects. Model presence of
-- coverage only, with the represented purposes as a separate input.
abbrev prescribed (approvals materials methods purposes : Bool) :=
  approvals=true ∧ materials=true ∧ methods=true ∧ purposes=true

--@ 26375 | 设备核准与投票方法规则不能替代用品与计票程序规则 | 仅法规主题是否列全，最后一项汇总准确、公正和效率三目标，未评价充分性
theorem ruleSubjects : prescribed true true true true ∧ ¬prescribed true false true true ∧
    ¬prescribed true true false true := by decide

-- The only local reduction supplied as input is a determination that
-- three (rather than four) inspectors are needed in a city.
abbrev electionStaff (city machinePath reduction : Bool) (inspectors : Nat) :=
  (if city then (if machinePath && reduction then 3 else 4) else 2) ≤ inspectors

--@ 17470 17474 17478 | 三名检票员在城市不达普通纸票或电子系统四名要求，按投票机规则书记决定减至三名时可过 | 仅人数，假设该机站减员决定依法有效，排除小镇例外及独立成文法问题
theorem cityInspectors :
    ¬electionStaff true false true 3 ∧ electionStaff true true true 3 ∧
    ¬electionStaff true true false 3 ∧ electionStaff true false false 4 := by decide

abbrev partyGate (listsFiled : Bool) (sameParty allInspectors : Nat) :=
  listsFiled=true → 2*sameParty ≤ allInspectors

--@ 17470 17474 17478 | 三名检票员中同党两人超过半数，此项限制只在规定名单均已提交时启动 | 固定享有提名名单条件，仍须分开审查整体党派均衡和岗位
theorem listsTrigger (filed : Bool) :
    (partyGate filed 2 3 ↔ filed=false) ∧ partyGate filed 2 4 := by cases filed <;> decide

abbrev machineSupplies (registered certificates pamphlets : Nat) :=
  registered ≤ certificates ∧ registered ≤ 100*pamphlets

--@ 26358 17471 17475 | 两百登记人须至少两份州选举说明册，投票机站另须两百份授权证，说明册不能抵证 | 双年州选举，整百人样本，纸票站只取说明册要求
theorem separateSupplies :
    machineSupplies 200 200 2 ∧ ¬machineSupplies 200 199 3 ∧
    ¬machineSupplies 200 201 1 := by decide

abbrev lockBox (lockedOrSealed paper tooFullToOperate : Bool) :=
  lockedOrSealed=true ∨ (paper=true ∧ tooFullToOperate=true)

--@ 17471 17475 | 纸票站满至无法工作时有锁封例外，投票机站票箱对应款未列同一例外 | 仅两条锁封款，不推出可自行开箱或无其他规范
theorem lockException :
    lockBox false true true ∧ ¬lockBox false false true ∧ ¬lockBox false true false := by decide

abbrev keyDelivery (leadMinutes : Nat) (sealedSeparate examinedByBoth : Bool) :=
  30 ≤ leadMinutes ∧ sealedSeparate=true ∧ examinedByBoth=true
abbrev mayOpen (matchNumbers notified examinedAndCertified : Bool) :=
  matchNumbers=true ∨ (notified=true ∧ examinedAndCertified=true)

--@ 26371 17475 | 钥匙密封分包并提前30分钟仍不能克服外封号码不合，单通知不足，另须检查和证明 | 两党在场各自查验，适用有保护计数器和外封的机器
theorem envelopeMismatch :
    keyDelivery 30 true true ∧ ¬keyDelivery 29 true true ∧
    ¬mayOpen false true false ∧ mayOpen false true true := by decide

def net (initial closing : Nat) : Nat := closing-initial

--@ 26371 17475 | 固定可继续使用且无回卷的机械设备，非零初读在终值中扣除后新增票守恒 | 先记录签署、张贴及副本归档，排除需维修的直接电子机
theorem initialOffset (start finish : Nat) (h : start ≤ finish) :
    net start finish + start=finish ∧ (net start finish=finish ↔ start=0) := by unfold net; omega

abbrev questionSheet (opticalOrPrintedCard selected votedOnBallot : Bool) :=
  opticalOrPrintedCard=true ∧ selected=true ∧ votedOnBallot=true
abbrev summarySheet (impracticable : Bool) (voters sheets : Nat) :=
  impracticable=true → voters ≤ sheets

--@ 17466 26372 | 另纸载题不把投票移到另纸；机器无法呈现摘要的另一路径要求逐人发一份 | 光扫题目已获相应官员选择，机器摘要另据州务卿认定，非同一义务
theorem questionNotVote :
    questionSheet true true true ∧ ¬questionSheet true true false ∧
    ¬summarySheet true 40 39 ∧ summarySheet true 40 40 := by decide

def overall (machineCount machineWriteIns challengedVotes absenteeVotes : Nat) :=
  machineCount + machineWriteIns + challengedVotes + absenteeVotes

--@ 26373 17477 | 机器普通票、机上另记自填、挑战及缺席票相加，若重复加入已并入机器小计的自填票则等额高估 | 固定同一职务互斥渠道，先分记，挑战仅指未另记入缺席项者
theorem separateThenAdd (m w c a : Nat) :
    overall m w c a = (m+w)+(c+a) ∧
    (overall (m+w) w c a=overall m w c a ↔ w=0) := by unfold overall; omega

abbrev afterAnnouncement (machinePath namedOrWrittenRep : Bool) (elapsedMinutes : Nat) :=
  if machinePath then namedOrWrittenRep=true ∧ elapsedMinutes < 60 else elapsedMinutes < 30

--@ 26373 17477 17483 | 结果公布后45分钟，列名候选人仍在机器检查窗，电子计票纸带半小时窗已过 | 仅在场者的明示保障，排除端点，不把标题窄于正文作为身份限制
theorem inspectionWindows :
    afterAnnouncement true true 45 ∧ ¬afterAnnouncement false true 45 ∧
    afterAnnouncement false false 20 ∧ ¬afterAnnouncement true false 20 := by decide

def twoOffices (identityMark : Bool) (votesA votesB : Nat) : Nat × Nat :=
  if identityMark then (0,0) else
    (if votesA>1 then 0 else votesA, if votesB>1 then 0 else votesB)

--@ 17477 | 机站缺席票第一个单席职超选不使第二职失票，识别选民的非法标记则两职均空白 | 故意识别标记仅限未经授权者，区别挑战票法定外部记载
theorem ballotVsOffice : twoOffices false 2 1=(0,1) ∧ twoOffices true 2 1=(0,0) := by decide

abbrev writeAtCard (officeShown intent noPreference otherCandidate : Bool) :=
  officeShown=true ∧ intent=true ∧
   ((noPreference=false ∧ otherCandidate=false) ∨ (noPreference=true ∧ otherCandidate=false))
abbrev markCheckOnly (noPreference otherCandidate : Bool) :=
  1 + (if noPreference then 1 else 0) + (if otherCandidate then 1 else 0) ≤ (1:Nat)

--@ 17482 | 总统初选卡上无偏好与明确自填并列仍计自填，缺职务名称则不过关 | 限另无实选候选人，禁止套用一般超选算法，卡票流程
theorem noPreferenceException (np : Bool) :
    (writeAtCard true true np false ∧ ¬markCheckOnly np false ↔ np=true) ∧
    ¬writeAtCard false true np false := by cases np <;> decide

-- Initial machine tally for one office, one valid handwritten candidate
-- not indicated on the machine. Entries are (listed, write-in, blank).
def corrected (alreadyVoted : Bool) (listed wi blank : Nat) : Nat × Nat × Nat :=
  if alreadyVoted then (listed-1,wi,blank+1) else (listed,wi+1,blank-1)

def total (a : Nat × Nat × Nat) := a.1+a.2.1+a.2.2

--@ 17483 | 光扫未涂写入标记的单席票，已涂正式候选则改空白，否则把原空白转给自填，两路总量均守恒 | 仅一名清晰自填且与正式候选不同，先验机器分类及可扣数正确
theorem conserved (b : Bool) (l w z : Nat)
    (h : if b then 0<l else 0<z) :
    total (corrected b l w z) = l+w+z := by
  cases b <;> simp [corrected,total] at * <;> omega

--@ 17483 | 同一自填名因已有正式候选标记与否导致相反的更正方向 | 固定§54.06(9)(d)(g)，无其他异常，非超出标记数已被机器置空的(f)项
theorem oppositeCorrections :
    corrected true 1 0 0=(0,0,1) ∧ corrected false 0 0 1=(0,1,0) := by decide

abbrev crossedLimit (allowed card envelope : Nat) :=
  card ≤ allowed ∧ envelope ≤ allowed ∧ allowed < card+envelope

--@ 17482 17484 | 卡和套各未越界但合并超选，须转手计其余职务，满额卡上再加一选择总会触发 | 一个额外的有效不同人名，不含总统无偏好特例，未在站计入
theorem cardAndEnvelope (seats : Nat) (h : 0<seats) :
    crossedLimit seats seats 1 ∧ handCredit true false true (seats+1)=0 ∧
    handCredit true false false 1=1 := by simp [crossedLimit,handCredit]; omega

-- Ballot design, notices, and the right to vote. Distinguish printed
-- names, rank, and the legal effect of a voter's mark.
abbrev purchaseBond (service indemnity : Bool) := service=true ∧ indemnity=true

--@ 26377 26367 | 州购系统与市镇租入专用设备在维修条件均满足时，均不能缺侵权赔偿担保 | 前者按§39购入、后者按§33G租赁，两年保修和充分保证人固定
theorem purchaseAndLease (indemnity : Bool) :
    (purchaseBond true indemnity ↔ warranty 2 true indemnity) ∧
    (purchaseBond true indemnity ↔ indemnity=true) := by cases indemnity <;> decide

abbrev ballotSource (stateOffice bySecretary electronicUse approvedForm : Bool) :=
  stateOffice=bySecretary ∧ (electronicUse=true → approvedForm=true)

--@ 26379 26375 26359 | 地方选举电子系统票式须州批准，但不改变市镇书记员编发主体 | 单层级，不含混合选举，州批准票式不等于设备核准
theorem formVsSupply :
    ballotSource false false true true ∧ ¬ballotSource false true true true ∧
    ¬ballotSource false false true false ∧ ballotSource true true true true := by decide

abbrev electedIncumbent (sameOffice overlap districtToAtLarge : Bool) :=
  sameOffice=true ∧ overlap=true ∧ districtToAtLarge=false

--@ 26380 26382 | 上届民选代表本届选区有局部交叠的同职身份规则，按区改选全市的明确例外排除 | 输入同职取表面职位，限所列议员等，排除章程特别规定和另行选任
theorem anyPortion (transition : Bool) :
    (electedIncumbent true true transition ↔ transition=false) ∧
    ¬electedIncumbent true false transition := by cases transition <;> decide

def priority (incumbent party : Bool) : Nat := if incumbent then 0 else if party then 1 else 2
def ranking (school incumbent party : Bool) : Nat :=
  if school then (if incumbent then 0 else 1) else priority incumbent party

--@ 26382 | 普通州职位在非在任者中先党派，州选举全区选地区学校委员会则同层按姓氏并不列党派 | 只比层级，不含任期分组、同姓细分、州长组合
theorem noPartyPriority (incumbent : Bool) :
    ranking false false true < ranking false false false ∧
    ranking true true false < ranking true false true ∧
    ranking true incumbent true = ranking true incumbent false ∧
    ranking false true false < ranking false false true := by cases incumbent <;> decide

def pairedMark (marked : Bool) : Bool × Bool := (marked,marked)

--@ 26381 26430 26382 | 印刷州长搭档组只凭同一方框交叉记号，单人投影都可取两值，联合恰限两者同取 | 已选固定组合且无自填、废票或其他选组，不推断全体投票方式
theorem printedPair (g l : Bool) :
    (∃ x, (pairedMark x).1 = g) ∧ (∃ x, (pairedMark x).2 = l) ∧
    ((∃ x, pairedMark x = (g,l)) ↔ g=l) := by
  refine ⟨⟨g,rfl⟩,⟨l,rfl⟩,?_⟩
  simp [pairedMark]

abbrev governorName (sameSurname givenAndAddress : Bool) :=
  sameSurname=true → givenAndAddress=true

--@ 26380 26381 | 州长副州长仅列姓的例外在同姓时触发名字及地址要求 | 名字及地址按投票名单，固定无其他例外
theorem surnameException (s : Bool) :
    (governorName s false ↔ s=false) ∧ governorName s true := by cases s <;> decide

abbrev multiOrder (nonPrimaryElapsedHours : Nat) (written : Bool) :=
  written=true ∧ nonPrimaryElapsedHours ≤ 72

--@ 26380 | 多重提名的候选人排序书面指示迟1小时转入机关定序支线 | 无先行初选，基准为最后申报时点，固定已送达且不重复印名
theorem nominationClock :
    multiOrder 72 true ∧ ¬multiOrder 73 true ∧ ¬multiOrder 72 false := by decide

def firstOffice (elector senate : Bool) := if elector then 0 else if senate then 1 else 2
abbrev presidentialLine (printedElectors pairedSurnames : Bool) :=
  printedElectors=false ∧ pairedSurnames=true

--@ 26387 26386 26380 | 总统选举人栏居左首却不列选举人姓名，改用总统副总统姓；无此职则依参议员是否参选变首栏 | 固定州选举及适格票面组合，其他职位另排
theorem firstColumn :
    firstOffice true true=0 ∧ firstOffice false true=1 ∧ firstOffice false false=2 ∧
    presidentialLine false true ∧ ¬presidentialLine true true := by decide

abbrev electorWrite (lead : Nat) (pledges writtenAcceptances unprinted surnamesOnly : Bool) :=
  60 ≤ lead ∧ pledges=true ∧ writtenAcceptances=true ∧ unprinted=true ∧ surnamesOnly=true

--@ 26431 26430 26382 | 总统选举人自填写入同一对姓氏，名单迟交、候选人已列票或欠书面接受均失去本路径 | 特定空格，名单格式地址、全体选举人本州选民身份及州认证已给定
theorem listGate :
    electorWrite 60 true true true true ∧ ¬electorWrite 59 true true true true ∧
    ¬electorWrite 60 true false true true ∧ ¬electorWrite 60 true true false true := by decide

def questionNumber (articleCount ordinaryBefore : Nat) := articleCount+ordinaryBefore+1

--@ 26383 | 若两个成组法定问题均排在第一个普通余题之前，三分题与二分题各只占一号，按五号会多算三 | 假设两组题确须列入双年州票，不主张任一外章如今仍要求列入
theorem groupedNumbers (constitutional : Nat) :
    questionNumber constitutional (3+2)=questionNumber constitutional 2+3 ∧
    questionNumber constitutional 2=constitutional+3 := by unfold questionNumber; omega

abbrev advisoryNotice (publicPolicy nonbindingLabel : Bool) :=
  publicPolicy=true → nonbindingLabel=true
abbrev educationProcedure (filedUnder19 : Bool) := filedUnder19=false

--@ 26384 26399 | 按第53章§19提出的公共政策题被排除于§53说明程序，仍须在相关选票明示不具约束力 | 固定确属此类公共政策题，未把其他征询一概归入
theorem publicPolicy :
    ¬educationProcedure true ∧ advisoryNotice true true ∧ ¬advisoryNotice true false := by decide

def baselineLead (state : Bool) : Nat := if state then 60 else 35
def filingLead (state : Bool) (other : Option Nat) := other.getD (baselineLead state)
abbrev mayPrintTiming (state : Bool) (received : Nat) := baselineLead state ≤ received

--@ 26385 26402 | 地方接受题若另有较晚申报期，满足其申报期仍触发印刷禁令的区间精确可算 | 假设申报与收到最终书面通知同日，按§42C优先文字，州仅双年选举
theorem letterPriority (state : Bool) (days special : Nat) :
    (filingLead state (some special) ≤ days ∧ ¬mayPrintTiming state days) ↔
      special ≤ days ∧ days < baselineLead state := by simp [filingLead,mayPrintTiming]

--@ 26385 26402 | 无另期且通知和申报同日，两款下限相同，州提前60日和地方提前35日恰过线 | 不是当然可印，单独处理先申报后通知
theorem sameCutoffs (state : Bool) (days : Nat) :
    ((filingLead state none ≤ days) ↔ mayPrintTiming state days) ∧
    mayPrintTiming true 60 ∧ mayPrintTiming false 35 := by
  simp [filingLead,mayPrintTiming,baselineLead]

--@ 26385 26402 | 提前35天申请与34天才收到最终书面通知可同时出现，按时申请不足以跨过印刷期限 | 假设两事件可分开，地方一般接受题，无另法
theorem differentEvents :
    filingLead false none ≤ 35 ∧ ¬mayPrintTiming false 34 := by decide

abbrev accepted (yes no : Nat) := 2*yes > yes+no

--@ 26402 | 只计就问题投票者，过半等价于赞成多于反对，空白足够多时全体投票人作分母会改变结果 | 两个有效选项，适用默认接受规则，排除特别法另定
theorem localMajority (y n abstain : Nat) :
    (accepted y n ↔ n<y) ∧
    ((accepted y n ∧ ¬(2*y>y+n+abstain)) ↔ n<y ∧ y≤n+abstain) := by
  unfold accepted; omega

-- Units of 1/16 inch.
abbrev ordinaryPaper (pages width length typeHeight : Nat) :=
  2 ≤ pages ∧ 72 ≤ width ∧ width ≤ 80 ∧ 96 ≤ length ∧ length ≤ 216 ∧
    2 ≤ typeHeight ∧ typeHeight ≤ 4

--@ 26388 | 折叠普通票两页及尺寸字体边界，以十六分之一英寸计一单位误差可使宽或长不过关 | 仅普通候选人，排除总统副总统及联邦参议员和本章另定
theorem foldedPaper :
    ordinaryPaper 2 72 216 2 ∧ ordinaryPaper 2 80 96 4 ∧
    ¬ordinaryPaper 1 72 216 2 ∧ ¬ordinaryPaper 2 71 216 2 ∧
    ¬ordinaryPaper 2 80 217 4 := by decide

abbrev labels (units sets : Nat) := 2 ≤ sets ∧ 3*units ≤ 2*sets

--@ 26389 | 设备标签按每台至少一套半且每区至少两套，额外一台令三台时四套不足 | 整套供给，分区不合并，另须按§35A供挑战票
theorem exactLabels (k : Nat) :
    labels 3 k ↔ 5 ≤ k := by unfold labels; omega

abbrev inventoryRecord (printed delivered : Bool) (years : Nat) :=
  printed=true ∧ delivered=true ∧ 1 ≤ years
abbrev stateShipment (sealedBallots auxiliarySeparate outerMarked : Bool)
    (receivedHours receiptYears : Nat) :=
  sealedBallots=true ∧ auxiliarySeparate=true ∧ outerMarked=true ∧
    12 ≤ receivedHours ∧ 1 ≤ receiptYears

--@ 26390 26403 | 保留印制与送达数一年不替代州票包收据保存及至少提前十二小时收到的独立要求 | 不以寄出代收到，小时相对选举日期，内部两包外合一
theorem shipmentTrace :
    inventoryRecord true true 1 ∧ stateShipment true true true 12 1 ∧
    ¬stateShipment true true true 11 1 ∧ ¬stateShipment true true true 12 0 ∧
    ¬stateShipment true false true 12 1 := by decide

abbrev changeRequired (death ineligible printed practicable : Bool) :=
  (death=true ∨ ineligible=true) ∧ (printed=false ∨ practicable=true)

--@ 26391 | 因死亡或不适格获补提名后，可行性只在已印票的换票支线起作用 | 两种原因任一，补提名已合法成立，未评价事实上的可行性
theorem afterPrinting (p : Bool) :
    changeRequired true false false p ∧ (changeRequired false true true p ↔ p=true) := by
  cases p <;> decide

abbrev supplyAndDisplay (supplied posted : Nat) := 10 ≤ supplied ∧ posted=3 ∧ posted ≤ supplied

--@ 26392 17471 17475 | 供应十份以上示例票与张贴三份是两项任务，足数张贴不能补救供应不足 | 非初选，示例彩纸无背书，机站另需十份机面样票
theorem sampleCounts :
    supplyAndDisplay 10 3 ∧ ¬supplyAndDisplay 3 3 ∧ ¬supplyAndDisplay 10 2 := by decide

abbrev rightsDistribution (consulted pollingForms published website offices : Bool) :=
  consulted=true ∧ pollingForms=true ∧ published=true ∧ website=true ∧ offices=true

--@ 26393 | 权利清单已上网及在出版物刊发仍不能免去登记点送交或准备前咨询 | 适宜张贴格式与法律更新另审，机关含车管登记点
theorem websiteInsufficient :
    rightsDistribution true true true true true ∧ ¬rightsDistribution true true true true false ∧
    ¬rightsDistribution false true true true true := by decide

abbrev stateLists (sentLead wardA wardB : Nat) := 5 ≤ sentLead ∧ 3 ≤ wardA ∧ 3 ≤ wardB
abbrev localLists (postedLead : Nat) (everyCityPrecinct : Bool) (townPlaces : Nat) :=
  4 ≤ postedLead ∧ everyCityPrecinct=true ∧ 1 ≤ townPlaces

--@ 26394 26396 26397 | 州选举按每选区三处张贴，不能跨区凑数；地方市及用正式票的镇各看提前四天 | 州例固定城市两ward、收到即贴；地方两地并列独立检查，州五日是发送时间
theorem publicationUnits :
    stateLists 5 3 3 ∧ ¬stateLists 5 2 4 ∧ ¬stateLists 4 3 3 ∧
    localLists 4 true 1 ∧ ¬localLists 3 true 1 ∧
    ¬localLists 4 false 1 ∧ ¬localLists 4 true 0 := by decide

abbrev sendNewspaper (state listed inState inCity : Bool) :=
  listed=true ∧ if state then inState=true else inCity=true

--@ 26398 | 列入指定名录的州内外市报纸收州名单而非本市名单，未列名的市报不触发 | 每家一份，报纸是否选用与寄送独立
theorem newspaperScope :
    sendNewspaper true true true false ∧ ¬sendNewspaper false true true false ∧
    ¬sendNewspaper false false true true := by decide

def registryLead (boston : Bool) : Nat := if boston then 24 else 90

--@ 26399 | 双年州选举名册送交时间只足波士顿而不足其余地区恰为提前24至89日 | 区别选民手册寄送时点，未处理后续补正
theorem bostonLead (d : Nat) :
    (registryLead true ≤ d ∧ ¬registryLead false ≤ d) ↔ 24 ≤ d ∧ d<90 := by
  simp [registryLead]

abbrev reviewGate (voters elapsed : Nat) (clearFalse clearMisleading clearInconsistent : Bool) :=
  50 ≤ voters ∧ elapsed ≤ 20 ∧
    (clearFalse=true ∨ clearMisleading=true ∨ clearInconsistent=true)

--@ 26399 | 适用标题或声明审查时，明确误导单独足够跨过法定缺陷门槛，不能替代50选民和20日要求 | 司法判断作输入，裁量非必令修改，不套用迟收征询和第53章第19条问题
theorem titlePetition :
    reviewGate 50 20 false true false ∧ ¬reviewGate 49 20 false true false ∧
    ¬reviewGate 50 21 false true false ∧ ¬reviewGate 50 20 false false false := by decide

abbrev materials (fiscal support opposition : Nat) :=
  fiscal ≤ 100 ∧ support ≤ 150 ∧ opposition ≤ 150
abbrev supplyArgument (receivedInTime : Bool) := receivedInTime=false

--@ 26399 26400 | 财政说明及正反意见各自限字，维持总数而互换一字会越界，某侧逾期未收则由州准备 | Article XLVIII全州措施，含允许的延期后才判未按时，未代替中立性审查
theorem editorialLimits :
    materials 100 150 150 ∧ ¬materials 101 149 150 ∧ ¬materials 100 149 151 ∧
    supplyArgument false ∧ ¬supplyArgument true := by decide

-- Informational and administrative safeguards. Keep scope predicates and
-- express penalty alternatives separate. No actual case is adjudicated.
abbrev challengedDisclosure (recountDuty required : Bool) :=
  recountDuty=true ∧ required=false
abbrev fromRecount (derived required : Bool) :=
  derived=true ∧ required=false

--@ 26555 26605 26440 | 同一被质疑选票信息非依法披露时，重计职责与信息实际源于重计是两独立条件，同时满足才触及两款 | 选举场景且确有信息披露，§14仅第一句，排除依法提供
theorem disclosureOverlap (duty derived required : Bool) :
    (challengedDisclosure duty required ∧ fromRecount derived required) ↔
      duty=true ∧ derived=true ∧ required=false := by
  cases duty <;> cases derived <;> cases required <;> decide

--@ 26555 26605 | 同一被质疑票，职责存在与事实来源可分，两款在所取片段不相互蕴含 | 固定非依法披露，比较文本构成项而非起诉选择
theorem distinctInformation :
    (challengedDisclosure true false ∧ ¬fromRecount false false) ∧
    (fromRecount true false ∧ ¬challengedDisclosure false false) ∧
    ¬challengedDisclosure true true ∧ ¬fromRecount true true := by decide

abbrev penaltyOr (maxFine maxMonths fine months : Nat) :=
  (0<fine ∧ fine≤maxFine ∧ months=0) ∨ (fine=0 ∧ 0<months ∧ months≤maxMonths)

--@ 26555 26605 | §14第一句被质疑票披露处罚向量是§56条向量的真子集，存在共同解，不能推出互斥或并罚 | 只取条文正整数美元或整月，未处理一般量刑法
theorem nestedRanges (f m : Nat) :
    (penaltyOr 100 6 f m → penaltyOr 500 12 f m) ∧
    penaltyOr 100 6 100 0 ∧ penaltyOr 500 12 500 0 ∧ ¬penaltyOr 100 6 500 0 := by
  unfold penaltyOr; omega

-- §25B(h) cross-refers to §14 as a whole. The two downstream sentences
-- concern different information. Parameterize two readings of the ceiling.
abbrev earlyDisclosure (beforeClose disclosed : Bool) :=
  beforeClose=true ∧ disclosed=true
def ceilingChoice (second : Bool) := if second then (500,12) else (100,6)
abbrev referencedRange (before disclosed second : Bool) (fine months : Nat) :=
  earlyDisclosure before disclosed ∧
   penaltyOr (ceilingChoice second).1 (ceilingChoice second).2 fine months

--@ 26349 26555 | 若提前披露结果仅转引处罚，按两种上限映射的分歧恰为101至500美元或7至12月 | 比较两种假设，未确定适用哪句；限投票截止前明确公开，正整数罚金或整月
theorem crossReferenceSensitivity (before disclosed : Bool) (f m : Nat) :
    (referencedRange before disclosed true f m ∧ ¬referencedRange before disclosed false f m) ↔
      before=true ∧ disclosed=true ∧
       ((101≤f ∧ f≤500 ∧ m=0) ∨ (f=0 ∧ 7≤m ∧ m≤12)) := by
  cases before <;> cases disclosed <;> simp [earlyDisclosure,referencedRange,ceilingChoice,penaltyOr]
  omega

abbrev neglectChallenge (legal wilful negligent omittedBoth : Bool) :=
  legal=true ∧ (wilful=true ∨ negligent=true) ∧ omittedBoth=true

--@ 26554 26440 | 合法质疑下主持人漏要求姓名住所又漏记质疑人原因，单过失或单故意各自触及，非必两者兼有 | 受票前两项均漏的明确子情形，不处理仅漏一项的解释
theorem negligentEnough :
    neglectChallenge true false true true ∧ neglectChallenge true true false true ∧
    ¬neglectChallenge true false false true ∧ ¬neglectChallenge false true false true := by decide

abbrev abusivePurpose (qualified intimidation ascertainVote otherIllegal : Bool) :=
  qualified=true ∧ (intimidation=true ∨ ascertainVote=true ∨ otherIllegal=true)

--@ 26575 | 对合格选民提出质疑时，恐吓或探知投票任一目的足够；未证任一目的不触及本片段 | 其他非法目的独立输入，仅此条，不推断质疑有效
theorem badPurpose (i a : Bool) :
    abusivePurpose true i a false ↔ i=true ∨ a=true := by cases i <;> cases a <;> decide

abbrev unauthorizedViewing (voterAllows authorizedPurpose : Bool) :=
  voterAllows=true ∧ authorizedPurpose=false

--@ 26567 26432 | 因身体障碍陈明并合法指定协助者时，允许其为协助看票不满足未经授权目的这一构成项 | 固定真实陈述、授权范围内及非雇主非工会代理，未论其他条款
theorem assistanceException :
    protectedChoice true false true false ∧ ¬unauthorizedViewing true true ∧
    unauthorizedViewing true false := by decide

abbrev markedByOther (authorized forAnother : Bool) :=
  authorized=false ∧ forAnother=true

--@ 26435 26602 26440 | 挑战票依法外部附注与擅自加识别标志存在授权差异 | 限他人票上的识别标志支线，非候选姓名旁涂记，不裁断§25
theorem lawfulAnnotation :
    ¬markedByOther true true ∧ markedByOther false true ∧ ¬markedByOther false false := by decide

abbrev countingPen (enteringTally red : Bool) :=
  enteringTally=true ∧ red=true

--@ 26435 17483 | 电子计票手工复核两员中，红笔不能让非登记者持笔，登记者亦不得用普通黑墨 | 固定手上持计票笔，限投票站复核环节
theorem recordingRoles :
    countingPen true true ∧ ¬countingPen false true ∧ ¬countingPen true false := by decide

abbrev townInspection (official beforeClose consent toIdentify : Bool) :=
  official=false ∧ beforeClose=true ∧ consent=false ∧ toIdentify=true

--@ 26556 | 镇主持人探查选民所选对象支线，未用官方票且未闭票时同意与否改变触发 | 固定已查阅、目的明确，不推论其他保密法授权
theorem inspectionConsent (consent : Bool) :
    (townInspection false true consent true ↔ consent=false) ∧
    ¬townInspection true true consent true := by cases consent <;> decide

abbrev retentionInspection (retained109 examined permitted required : Bool) :=
  retained109=true ∧ (examined=true ∨ permitted=true) ∧ required=false

--@ 26558 | 书记或选委准他人查验§109留存票也受限，法定必须除外 | 固定法定保管人和来源，只取查验行为
theorem permissionCounts :
    retentionInspection true false true false ∧ retentionInspection true true false false ∧
    ¬retentionInspection true false true true ∧ ¬retentionInspection false true false false := by decide

abbrev complaintBar (mailedInTime prepaid addressed : Bool) :=
  mailedInTime=true ∧ prepaid=true ∧ addressed=true

--@ 26559 | 选举结果记录副本按期投邮、付邮及正确地址才满足本款阻却，后两项各不可省 | 限副本已制作、仅争送达迟延，阻却不成立不等同有罪
theorem timelyMail :
    complaintBar true true true ∧ ¬complaintBar true false true ∧
    ¬complaintBar true true false ∧ ¬complaintBar false true true := by decide

abbrev wrongResult (wilful signed issued mismatch : Bool) :=
  wilful=true ∧ (signed=true ∨ issued=true) ∧ mismatch=true

--@ 26560 | 与适用结果不符且故意时，签署或发出任一足够触及 | 固定所列官员，以有效记录或重计为准，不在两者冲突时选优
theorem signOrIssue :
    wrongResult true true false true ∧ wrongResult true false true true ∧
    ¬wrongResult false true true true ∧ ¬wrongResult true true true false := by decide

abbrev officialSeal (wilful breach : Bool) := wilful=true ∧ breach=true
abbrev generalDuty (duty refusal intentionalFailure intentionalContrary : Bool) :=
  duty=true ∧ (refusal=true ∨ intentionalFailure=true ∨ intentionalContrary=true)

--@ 26557 26564 | 对负保管封装法定义务的选举官员，故意以违法方式封装可同时触发特定与一般职责片段 | 限故意执行且违反封装义务，不由重合推导累罚
theorem dutyOverlap (wilful breach : Bool) :
    (officialSeal wilful breach → generalDuty true false false (wilful && breach)) ∧
    generalDuty true true false false ∧ ¬officialSeal false false := by
  cases wilful <;> cases breach <;> decide

abbrev generalPenalty (fine months : Nat) :=
  (fine=0 ∨ (5 ≤ fine ∧ fine≤1000)) ∧ months≤12 ∧ (0<fine ∨ 0<months)

--@ 26557 26564 | §16明列罚金或监禁，§22明列可并处且罚金下限五，文本处罚集合互不包含 | 仅条文整数选项，不处理一般最低额、量刑或并罪
theorem alternativeAndBoth :
    generalPenalty 500 1 ∧ ¬penaltyOr 500 12 500 1 ∧
    penaltyOr 500 12 4 0 ∧ ¬generalPenalty 4 0 ∧ generalPenalty 5 0 := by decide

abbrev voterInterference (wilful authority hinders aids : Bool) :=
  wilful=true ∧ authority=false ∧ (hinders=true ∨ aids=true)

--@ 26572 | 选民赴场或投票期间，故意无权协助阻碍与亲自阻碍均在本支线 | 只取阻碍支线，无暴力要件，未把另项诱导披露并入
theorem obstruction :
    voterInterference true false false true ∧ voterInterference true false true false ∧
    ¬voterInterference true true false true ∧ ¬voterInterference false false true false := by decide

abbrev absentViolation (entrusted wilful violates : Bool) :=
  entrusted=true ∧ wilful=true ∧ violates=true
abbrev ballotDelivery (knows wilful outside : Bool) :=
  knows=true ∧ wilful=true ∧ outside=true

--@ 26563 26570 | 固定许可缺席投票的选举中，明知故意违法送达可触及一般人支线，是否受托市镇官员决定§21主体 | 已独立确认偏离§91A、§91B，非合法代交例，不推导法定推定
theorem entrustedOfficer (responsible : Bool) :
    ballotDelivery true true true ∧
    (absentViolation responsible true true ↔ responsible=true) ∧
    ¬ballotDelivery false true true := by cases responsible <;> decide

abbrev judicialDisposition (justice writtenSpecific reliesFacts affidavit certifiedAndFiled : Bool) :=
  justice=true ∧ writtenSpecific=true ∧ (reliesFacts=true → affidavit=true) ∧
    certifiedAndFiled=true

--@ 26607 | 选举法追诉偏离通常审判判决，依事实申请须宣誓书，无事实依赖则此项不触发 | 其余司法公益、具体书面动议固定，另须裁判者书面证明入卷，不推定缓刑
theorem affidavitGate (facts : Bool) :
    (judicialDisposition true true facts false true ↔ facts=false) ∧
    judicialDisposition true true facts true true ∧
    ¬judicialDisposition true true facts true false := by cases facts <;> decide

-- Distinguish elements of adjacent prohibitions. The Bool arguments encode
-- established facts, not evidentiary or mens rea inferences.
abbrev electionNotice (wilful officialProper defaced removed : Bool) :=
  wilful=true ∧ officialProper=true ∧ (defaced=true ∨ removed=true)
abbrev specimenRemoved (wilful posted during : Bool) :=
  wilful=true ∧ posted=true ∧ during=true

--@ 26565 26566 | 依法张贴的选举通告被故意移除不以投票进行中为本条条件，示例票被撤则本分支另有时间条件 | 区分通告与示例票，非候选名单或投票物资
theorem noticeOrSpecimen (during : Bool) :
    electionNotice true true false true ∧
    (specimenRemoved true true during ↔ during=true) ∧
    ¬electionNotice false true false true := by cases during <;> decide

abbrev refuseQualified (coveredEvent knows qualified refusal : Bool) :=
  coveredEvent=true ∧ knows=true ∧ qualified=true ∧ refusal=true

--@ 26553 | 已知拒收适格人所呈票的特定分支须在所列初选、党团会或大会，普通选举不可直接套 | 仅取明知拒收而无其他情形，固定会议官员
theorem rejectionScope :
    refuseQualified true true true true ∧ ¬refuseQualified false true true true ∧
    ¬refuseQualified true true false true := by decide

abbrev scope26 (unqualified knows wilful voteOrAttempt : Bool) :=
  unqualified=true ∧ knows=true ∧ wilful=true ∧ voteOrAttempt=true
abbrev scope28 (aiding unqualified voteOrAttempt : Bool) :=
  aiding=true ∧ unqualified=true ∧ voteOrAttempt=true

--@ 26568 26571 | 明知不适格仍故意尝试投票者与另名协助者的分支可同现，主行为人故意与帮助行为非同一输入 | 初选，固定不适格与已成立的帮助行为，不由缺明知推断帮助者责任
theorem twoActors (assisted : Bool) :
    (scope26 true true true true ∧ scope28 assisted true true ↔ assisted=true) ∧
    ¬scope26 true true false true := by cases assisted <;> decide

abbrev absentAttempt (entitled knowingViolation votes attempts : Bool) :=
  (votes=true ∨ attempts=true) ∧
  (entitled=false ∨ (entitled=true ∧ knowingViolation=true))

--@ 26569 | 缺席投票未遂也在条文中，适格者支线另需明知违规 | 不给不适格支线推定严格责任，按两支表述保留差异
theorem attemptOnly (entitled knows : Bool) :
    absentAttempt entitled knows false true ↔ entitled=false ∨ knows=true := by
  cases entitled <;> cases knows <;> decide

abbrev electionsBoth (fine months : Nat) :=
  fine≤10000 ∧ months≤60 ∧ (0<fine ∨ 0<months)
abbrev absentAnd (fine months : Nat) :=
  0<fine ∧ fine≤10000 ∧ 0<months ∧ months≤60

--@ 26568 26569 26571 | 按§26、28的可并处与§27的和字面建模，两种处罚向量的差恰在单项轴上 | 文本连接词敏感性，整数美元与月，无量刑法或裁判结论
theorem penaltyConnectives (f m : Nat) :
    (absentAnd f m → electionsBoth f m) ∧
    ((electionsBoth f m ∧ ¬absentAnd f m) ↔
      (0<f ∧ f≤10000 ∧ m=0) ∨ (f=0 ∧ 0<m ∧ m≤60)) := by
  unfold absentAnd electionsBoth; omega

abbrev pollOrder (disorder notice persists refusesToLeave : Bool) :=
  disorder=true ∧ notice=true ∧ persists=true ∧ refusesToLeave=true

--@ 26594 | 经主持人等通知后继续扰乱而拒离两项缺一均不满足本组合 | 固定初选、党团会或选举现场，通知主体适格
theorem requiredNotice :
    pollOrder true true true true ∧ ¬pollOrder true false true true ∧
    ¬pollOrder true true true false ∧ ¬pollOrder true true false true := by decide

abbrev officialInterference (duty direct aids : Bool) :=
  duty=true ∧ (direct=true ∨ aids=true)
abbrev transmission (wilful coveredTransport interference : Bool) :=
  wilful=true ∧ coveredTransport=true ∧ interference=true

--@ 26596 26597 | 故意阻碍履职官员运送投票站往来选票可同时触及两项，离开输送情境仅剩履职妨碍分支 | 固定所列官员，未推导竞合处罚或任一条严格责任
theorem officerAndTransport (t : Bool) :
    (officialInterference true true false ∧ transmission true t true) ↔ t=true := by
  cases t <;> decide

abbrev alteration50 (primaryOrCaucus altered : Bool) :=
  primaryOrCaucus=true ∧ altered=true
abbrev alteration55 (fraud altered : Bool) := fraud=true ∧ altered=true

--@ 26599 26604 | 固定改动已投票，初选党团会限定与欺诈目的分别改变相应条文文字门槛 | 只取改动，其他选举限§55，未推断§50无需任何罪过
theorem fraudAndEvent (p f : Bool) :
    ((alteration50 p true ∧ alteration55 f true) ↔ p=true ∧ f=true) ∧
    ((alteration50 p true ↔ alteration55 f true) ↔ p=f) := by cases p <;> cases f <;> decide

abbrev machinePenalty (fine months : Nat) (statePrison : Bool) :=
  (fine=0 ∨ (100 ≤ fine ∧ fine≤500)) ∧
    ((months=0 ∧ statePrison=false) ∨
     (statePrison=false ∧ 12≤months ∧ months≤30) ∨
     (statePrison=true ∧ 30≤months ∧ months≤60)) ∧
    (0<fine ∨ 0<months)

--@ 26600 | 投票机条款两种监禁期限的整月交集恰为30个月 | 给定§51适用，罚金取零，按文字比较期限不合并两类设施或认定量刑
theorem confinementIntersection (m : Nat) :
    (machinePenalty 0 m false ∧ machinePenalty 0 m true) ↔ m=30 := by
  simp [machinePenalty]; omega

abbrev endorsement (wilful forged : Bool) := wilful=true ∧ forged=true
abbrev deposit (hasOfficial exception61 : Bool) := hasOfficial=true ∨ exception61=true

--@ 26601 26438 | 缺正式背书不得入箱有§61例外，背书伪造的故意门槛不等于入箱条件 | 假定无正式背书且不存在伪造，§61资格由外部确认
theorem endorsementException :
    ¬deposit false false ∧ deposit false true ∧ ¬endorsement false false ∧
    endorsement true true ∧ ¬endorsement false true := by decide

-- State and HAVA complaints. HAVA signature and oath are from 52 USC
-- §21112(a)(2)(C) and are kept apart from the state text.
abbrev stateForm (urgent written : Bool) := urgent=true ∨ written=true
abbrev federalStateForm (written notarized : Bool) := written=true ∧ notarized=true
abbrev federalForm (written notarized signed sworn : Bool) :=
  federalStateForm written notarized ∧ signed=true ∧ sworn=true

--@ 17489 17490 | 州务卿认定紧急时一般地方选举投诉可例外免书面，专门HAVA支线仍要求书面和公证 | 另查联邦签名与宣誓，紧急性并非按固定天数自动推定
theorem urgencyDoesNotTransfer (u : Bool) :
    (stateForm u false ↔ u=true) ∧ ¬federalStateForm false true ∧
    ¬federalStateForm true false ∧ federalStateForm true true := by cases u <;> decide

--@ 17490 | 仅复查州规两项形式会漏掉联邦层签名或宣誓检查 | 独立字段敏感性，未断言实际公证可以缺签或缺宣誓
theorem federalOverlay (s o : Bool) :
    (federalStateForm true true ∧ ¬federalForm true true s o) ↔ s=false ∨ o=false := by
  cases s <;> cases o <;> decide

abbrev investigation (informed requested urgent reportWritten sentToBoth : Bool) :=
  informed=true ∧ requested=true ∧
    (urgent=false → reportWritten=true ∧ sentToBoth=true)

--@ 17491 17489 | 紧急时报告书面及送交例外不消除告知当地官员并请求答复的调查要求 | 已进入报告阶段，秘书认定紧急，报告本身仍提交，排除提前驳回
theorem investigationWaiver :
    investigation true true true false false ∧ ¬investigation true false true true true ∧
    ¬investigation true true false true false := by decide

abbrev comment (elapsed : Nat) (written : Bool) := elapsed≤10 ∧ written=true
abbrev havaInTime (elapsed : Nat) := elapsed≤90

--@ 17491 17492 | 常规报告送出后书面评论十日与HAVA决定自提交起九十日不重置，报告晚于第80日会越过后者 | 统一计日约定，未同意延长，非紧急且两流程均适用，不代表必须等待十日
theorem separateClocks (sent : Nat) :
    (comment 10 true ∧ ¬havaInTime (sent+10)) ↔ 80<sent := by
  simp [comment,havaInTime]

abbrev orderProcedure (consulted contrary agNotified : Bool) :=
  consulted=true ∧ contrary=true ∧ agNotified=true
abbrev postNoticeOption (order disobeyed : Bool) :=
  order=true ∧ disobeyed=true

--@ 26610 17492 17493 | 发布合规命令前通知总检察长属前置，违令后再次通报为可选，两者触发不同 | 限法定地方行为模式或标准等，经咨询作违法判断，命令及民事执行仍属裁量
theorem twoNotifications :
    orderProcedure true true true ∧ ¬orderProcedure true true false ∧
    ¬orderProcedure false true true ∧ postNoticeOption true true ∧
    ¬postNoticeOption true false := by decide

abbrev decisionService (urgent mailed hand phone : Bool) :=
  mailed=true ∧ (urgent=true → hand=true ∨ phone=true)

--@ 17492 | 紧急决定须邮寄并另以面交或电话告知地方官员 | 决定书已附理由，邮件对双方，民事救济独立，不推导命令因送达瑕疵失效
theorem urgentDelivery (h p : Bool) :
    (decisionService true true h p ↔ h=true ∨ p=true) ∧
    ¬decisionService true false h p := by cases h <;> cases p <;> decide

-- N and T cap how early the two acts can happen, independently.
abbrev bounded (A N T n t : Nat) := n≤N ∧ t≤T ∧ coupled A n t
abbrev independent (A N T n t : Nat) := n≤N ∧ t≤T ∧ marginal A n t

--@ 17479 | 任意有限日期窗且有可行测试日时，两个审核器的通知投影都恰为距首次使用至少七天且不早于通知窗左界 | 上界N和T按距选举日的提前天数计，先后反向
theorem finiteNotice (A N T n : Nat) (ht : A+4≤T) :
    ((∃ t, bounded A N T n t) ↔ A+7≤n ∧ n≤N) ∧
    ((∃ t, independent A N T n t) ↔ A+7≤n ∧ n≤N) := by
  constructor
  · constructor
    · rintro ⟨t,h,k,q,r⟩; omega
    · rintro ⟨p,q⟩; exact ⟨A+4,q,ht,Nat.le_refl _,by omega⟩
  · constructor
    · rintro ⟨t,h,k,q,r⟩; omega
    · rintro ⟨p,q⟩; exact ⟨A+4,q,ht,Nat.le_refl _,p⟩

--@ 17479 | 可行通知窗下完整规则的测试提前量上限严格为min(T,N减三)，仅查下限则为T | 连续自然日窗，以最早允许通知日作为配对见证
theorem finiteTest (A N T t : Nat) (hn : A+7≤N) :
    ((∃ n, bounded A N T n t) ↔ A+4≤t ∧ t≤min T (N-3)) ∧
    ((∃ n, independent A N T n t) ↔ A+4≤t ∧ t≤T) := by
  constructor
  · constructor
    · rintro ⟨n,h,k,q,r⟩; omega
    · rintro ⟨q,h⟩; exact ⟨N,Nat.le_refl _,by omega,q,by omega⟩
  · constructor
    · rintro ⟨n,h,k,q,r⟩; omega
    · rintro ⟨q,h⟩; exact ⟨N,Nat.le_refl _,h,q,hn⟩

--@ 17479 | 各自日期窗非空时，两轴投影都相同当且仅当最早通知至最早测试间隔至少三日 | 任意有限连续日期窗，T加三不超过N
theorem projectionCriteria (A N T : Nat) (hn : A+7≤N) (ht : A+4≤T) :
    ((∀ n, (∃ t, bounded A N T n t) ↔ (∃ t, independent A N T n t)) ∧
     (∀ t, (∃ n, bounded A N T n t) ↔ (∃ n, independent A N T n t))) ↔ T+3≤N := by
  constructor
  · rintro ⟨_,proj⟩
    have h := (proj T).mpr ((finiteTest A N T T hn).2.mpr ⟨ht,Nat.le_refl _⟩)
    have k := (finiteTest A N T T hn).1.mp h
    omega
  · intro h
    constructor
    · intro n
      exact (finiteNotice A N T n ht).1.trans (finiteNotice A N T n ht).2.symm
    · intro t
      rw [(finiteTest A N T t hn).1,(finiteTest A N T t hn).2]
      omega

--@ 17479 | 各自日期窗非空时，联合可行集合相同当且仅当测试固定在距首次使用四天的最迟日 | 以最迟通知与最早测试组合检验三日间距
theorem wholeCalendarEquality (A N T : Nat) (hn : A+7≤N) (ht : A+4≤T) :
    (∀ n t, independent A N T n t ↔ bounded A N T n t) ↔ T=A+4 := by
  constructor
  · intro h
    have k := h (A+7) T
    unfold independent bounded coupled marginal at k
    omega
  · intro h n t
    unfold independent bounded coupled marginal; omega

--@ 17479 | 即使另查通知在测试之前，漏掉最小间距仍会精确多放一日或两日之差 | 已达两项提前量下限，整数日
theorem orderIsInsufficient (A n t : Nat) (m : marginal A n t) :
    (t<n ∧ ¬coupled A n t) ↔ n=t+1 ∨ n=t+2 := by
  unfold marginal at m
  unfold coupled; omega

--@ 17479 | 2026年11月3日首次使用，10月26或27日通知搭配29或30日测试，误放恰为27日至29日 | 两轴各两值，不含提前投票投放，其余要件固定合规
theorem novemberRectangle (n t : Nat) :
    (independent 0 8 5 n t ∧ ¬bounded 0 8 5 n t) ↔ n=7 ∧ t=5 := by
  unfold independent bounded coupled marginal; omega

-- Intent, means, and timing for inducements and reprisals.
abbrev giftInducement (giftOrPromise influence withhold : Bool) :=
  giftOrPromise=true ∧ (influence=true ∨ withhold=true)
abbrev jobInducement (threat favorablePromise toInfluence : Bool) :=
  (threat=true ∨ favorablePromise=true) ∧ toInfluence=true
abbrev jobResponse (adverse favorable becauseVoteOrContribution : Bool) :=
  (adverse=true ∨ favorable=true) ∧ becauseVoteOrContribution=true

--@ 26576 26577 | 以赠礼促弃投、威胁减薪企图影响捐款、因投票奖励加薪属三种不同分支，未兑现威胁不等于未尝试 | 固定面向选民与法定影响目的，非因投票捐款的待遇变更不套报偿支线
theorem inducementVsResponse :
    giftInducement true false true ∧ jobInducement true false true ∧
    ¬jobResponse false false true ∧ jobResponse false true true ∧
    ¬jobResponse false true false ∧ ¬giftInducement true false false := by decide

abbrev jobPromise (promoteOwn appointmentPromise announcementException : Bool) :=
  promoteOwn=true ∧ appointmentPromise=true ∧ announcementException=false
abbrev conditionedPower (coveredOffice corruptUseOrPromise consideration : Bool) :=
  coveredOffice=true ∧ corruptUseOrPromise=true ∧ consideration=true

--@ 26578 26579 | 为自身竞选作出公职任命承诺可能落入§34，§35另需滥用或承诺滥用公权及腐败条件 | 所列候选主体，依法仅宣布将来投票意向的例外另审，未认定个案贿选
theorem appointmentConditions (c : Bool) :
    jobPromise true true false ∧
    (conditionedPower true true c ↔ c=true) ∧
    ¬jobPromise true false true := by cases c <;> decide

abbrev publicPressure (employee officialAuthority politicalCoercion electionInterference : Bool) :=
  employee=true ∧ officialAuthority=true ∧
    (politicalCoercion=true ∨ electionInterference=true)
abbrev consideredAdvocacy (covered personPaid expensesOnly : Bool) :=
  covered=true ∧ personPaid=true ∧ expensesOnly=false

--@ 26580 26581 | 符合主体的州雇员仅实报实销不触发有偿倡议款，行使公权强迫政治行动仍可能另触§36 | 固定已就法定表决事项倡议，实际费用与强迫分别判断，不涉及其他伦理法
theorem expensesDoNotExcuseCoercion :
    ¬consideredAdvocacy true true true ∧ consideredAdvocacy true true false ∧
    publicPressure true true true false ∧ publicPressure true true false true ∧
    ¬publicPressure true false true true := by decide

abbrev certificateVote (absent presented attached : Bool) :=
  if absent then attached=true else presented=true
abbrev certificateBan (required : Bool) := required=false
abbrev certificateOfficer (electionOfficer required : Bool) :=
  electionOfficer=true ∧ certificateBan required

--@ 26075 26555 | 保密登记证现场出示与缺席附名单不可互换，非依法披露的一般保密义务广于§14第二句特定主体 | 满足保护登记前提，现场指正确投票点，排除依法必须披露
theorem confidentialCertificate :
    certificateVote false true false ∧ ¬certificateVote true true false ∧
    certificateVote true false true ∧ certificateBan false ∧
    ¬certificateOfficer false false ∧ certificateOfficer true false ∧
    ¬certificateOfficer true true := by decide

abbrev noInspection (examined permitted required : Bool) :=
  required=true ∨ (examined=false ∧ permitted=false)

--@ 26274 26558 | 对依法留存已投票的市镇书记员，禁止擅自查验及准许他人查验与特定罚则的明文查验分支互补 | 限§109第一句，未投票、损坏票、他种开封程序除外
theorem retentionComplement (e p r : Bool) :
    retentionInspection true e p r ↔ ¬noInspection e p r := by
  cases e <;> cases p <;> cases r <;> decide

abbrev electronicFWAB (receivedBeforeClose validStateBallot : Bool) :=
  receivedBeforeClose=true ∧ validStateBallot=false
abbrev completeFWAB (receivedBeforeClose validStateBallot form : Bool) :=
  electronicFWAB receivedBeforeClose validStateBallot ∧ form=true

--@ 26456 | 电邮或传真联邦自填缺席票，漏附自愿放弃秘密性表不单独使票失效，若误作计票要件，误拒恰为按时且无州票且缺表 | 合格海外或军人选民，其他要件已满足，区分提交义务与计票后果
theorem mandatoryWithoutInvalidity (r s f : Bool) :
    (electronicFWAB r s ∧ ¬completeFWAB r s f) ↔ r=true ∧ s=false ∧ f=false := by
  cases r <;> cases s <;> cases f <;> decide

--@ 17479 | 两轴投影相同但联合集合有差的充要条件是A加四严格小于T且T加三不超过N | 已假定各独立日期窗非空且连续，适用于任意此类上界
theorem hiddenDifference (A N T : Nat) (hn : A+7≤N) (ht : A+4≤T) :
    (((∀ n, (∃ t, bounded A N T n t) ↔ (∃ t, independent A N T n t)) ∧
      (∀ t, (∃ n, bounded A N T n t) ↔ (∃ n, independent A N T n t))) ∧
     ¬(∀ n t, independent A N T n t ↔ bounded A N T n t)) ↔
     A+4<T ∧ T+3≤N := by
  rw [projectionCriteria A N T hn ht, wholeCalendarEquality A N T hn ht]
  omega

end MA.Polls52
#print axioms MA.Polls52.replacementDelta
#print axioms MA.Polls52.disjunctiveSanction
#print axioms MA.Polls52.sealAndRecords
#print axioms MA.Polls52.custodianConflict
#print axioms MA.Polls52.balancedRepair
#print axioms MA.Polls52.twoIsNotEnough
#print axioms MA.Polls52.lastMachine
#print axioms MA.Polls52.backupEvidence
#print axioms MA.Polls52.capacityMatters
#print axioms MA.Polls52.laterWindow
#print axioms MA.Polls52.filingExample
#print axioms MA.Polls52.distinctElections
#print axioms MA.Polls52.threeExperts
#print axioms MA.Polls52.withdrawn
#print axioms MA.Polls52.methodsPartition
#print axioms MA.Polls52.componentException
#print axioms MA.Polls52.capacityException
#print axioms MA.Polls52.separatePartyMachines
#print axioms MA.Polls52.noPrivacyDiscount
#print axioms MA.Polls52.municipalDifference
#print axioms MA.Polls52.booksAreDifferent
#print axioms MA.Polls52.stopWindow
#print axioms MA.Polls52.independentCalendars
#print axioms MA.Polls52.challengedRoute
#print axioms MA.Polls52.chosenAssistance
#print axioms MA.Polls52.retireBeforeVoting
#print axioms MA.Polls52.writeInAgreement
#print axioms MA.Polls52.perOffice
#print axioms MA.Polls52.beforeOpening
#print axioms MA.Polls52.centralBoundaries
#print axioms MA.Polls52.deckConditions
#print axioms MA.Polls52.testProjection
#print axioms MA.Polls52.noticeProjection
#print axioms MA.Polls52.exactlyWhatIsLost
#print axioms MA.Polls52.crossedCalendar
#print axioms MA.Polls52.exactRedundancy
#print axioms MA.Polls52.minimalShift
#print axioms MA.Polls52.advanceSensitivity
#print axioms MA.Polls52.distinctNotices
#print axioms MA.Polls52.bondsIndependent
#print axioms MA.Polls52.centralException
#print axioms MA.Polls52.officeSpecific
#print axioms MA.Polls52.noDoubleCounting
#print axioms MA.Polls52.ruleSubjects
#print axioms MA.Polls52.cityInspectors
#print axioms MA.Polls52.listsTrigger
#print axioms MA.Polls52.separateSupplies
#print axioms MA.Polls52.lockException
#print axioms MA.Polls52.envelopeMismatch
#print axioms MA.Polls52.initialOffset
#print axioms MA.Polls52.questionNotVote
#print axioms MA.Polls52.separateThenAdd
#print axioms MA.Polls52.inspectionWindows
#print axioms MA.Polls52.ballotVsOffice
#print axioms MA.Polls52.noPreferenceException
#print axioms MA.Polls52.conserved
#print axioms MA.Polls52.oppositeCorrections
#print axioms MA.Polls52.cardAndEnvelope
#print axioms MA.Polls52.purchaseAndLease
#print axioms MA.Polls52.formVsSupply
#print axioms MA.Polls52.anyPortion
#print axioms MA.Polls52.noPartyPriority
#print axioms MA.Polls52.printedPair
#print axioms MA.Polls52.surnameException
#print axioms MA.Polls52.nominationClock
#print axioms MA.Polls52.firstColumn
#print axioms MA.Polls52.listGate
#print axioms MA.Polls52.groupedNumbers
#print axioms MA.Polls52.publicPolicy
#print axioms MA.Polls52.letterPriority
#print axioms MA.Polls52.sameCutoffs
#print axioms MA.Polls52.differentEvents
#print axioms MA.Polls52.localMajority
#print axioms MA.Polls52.foldedPaper
#print axioms MA.Polls52.exactLabels
#print axioms MA.Polls52.shipmentTrace
#print axioms MA.Polls52.afterPrinting
#print axioms MA.Polls52.sampleCounts
#print axioms MA.Polls52.websiteInsufficient
#print axioms MA.Polls52.publicationUnits
#print axioms MA.Polls52.newspaperScope
#print axioms MA.Polls52.bostonLead
#print axioms MA.Polls52.titlePetition
#print axioms MA.Polls52.editorialLimits
#print axioms MA.Polls52.disclosureOverlap
#print axioms MA.Polls52.distinctInformation
#print axioms MA.Polls52.nestedRanges
#print axioms MA.Polls52.crossReferenceSensitivity
#print axioms MA.Polls52.negligentEnough
#print axioms MA.Polls52.badPurpose
#print axioms MA.Polls52.assistanceException
#print axioms MA.Polls52.lawfulAnnotation
#print axioms MA.Polls52.recordingRoles
#print axioms MA.Polls52.inspectionConsent
#print axioms MA.Polls52.permissionCounts
#print axioms MA.Polls52.timelyMail
#print axioms MA.Polls52.signOrIssue
#print axioms MA.Polls52.dutyOverlap
#print axioms MA.Polls52.alternativeAndBoth
#print axioms MA.Polls52.obstruction
#print axioms MA.Polls52.entrustedOfficer
#print axioms MA.Polls52.affidavitGate
#print axioms MA.Polls52.noticeOrSpecimen
#print axioms MA.Polls52.rejectionScope
#print axioms MA.Polls52.twoActors
#print axioms MA.Polls52.attemptOnly
#print axioms MA.Polls52.penaltyConnectives
#print axioms MA.Polls52.requiredNotice
#print axioms MA.Polls52.officerAndTransport
#print axioms MA.Polls52.fraudAndEvent
#print axioms MA.Polls52.confinementIntersection
#print axioms MA.Polls52.endorsementException
#print axioms MA.Polls52.urgencyDoesNotTransfer
#print axioms MA.Polls52.federalOverlay
#print axioms MA.Polls52.investigationWaiver
#print axioms MA.Polls52.separateClocks
#print axioms MA.Polls52.twoNotifications
#print axioms MA.Polls52.urgentDelivery
#print axioms MA.Polls52.finiteNotice
#print axioms MA.Polls52.finiteTest
#print axioms MA.Polls52.projectionCriteria
#print axioms MA.Polls52.wholeCalendarEquality
#print axioms MA.Polls52.orderIsInsufficient
#print axioms MA.Polls52.novemberRectangle
#print axioms MA.Polls52.inducementVsResponse
#print axioms MA.Polls52.appointmentConditions
#print axioms MA.Polls52.expensesDoNotExcuseCoercion
#print axioms MA.Polls52.confidentialCertificate
#print axioms MA.Polls52.retentionComplement
#print axioms MA.Polls52.mandatoryWithoutInvalidity
#print axioms MA.Polls52.hiddenDifference
