import Std
namespace MA.Protection55

/- I. Ch. 258E. Age in whole years, constant from incident to filing.
   Section 8(5) is a notice, not a jurisdictional grant. -/
abbrev juvenile (amended : Bool) (age : Nat) := age < if amended then 18 else 17
abbrev noticeGate (age : Nat) := age < 17
abbrev gap (amended : Bool) (age : Nat) := juvenile amended age ∧ ¬noticeGate age

--@ 43822 43831 | 修法前两处年龄门槛一致，修法后法定告知年龄条件遗漏且仅遗漏十七周岁被告，反向遗漏为空 | 仅比 §8(5) 括注必要条件与 §2 少年法院专属管辖，实际攻击者即被告且年龄未变，未把通知当作管辖规则
theorem missedAge (n : Nat) :
    (juvenile false n ↔ noticeGate n) ∧ (gap true n ↔ n=17) ∧
    (noticeGate n → juvenile true n) := by
  simp [gap, juvenile, noticeGate]
  omega

abbrev signal (amended : Bool) (age : Nat) : Bool × Bool :=
  (decide (age < (if amended then 18 else 17)), decide (age < 17))
abbrev attainable (amended : Bool) (pair : Bool × Bool) :=
  ∃ age, signal amended age = pair

--@ 43822 43831 | 允许十六岁至十八岁等不同事实，两项年龄指示各自均可真可假，修法后联合值独增真与假这一对 | 表示同一个人的两项年龄测试，未推断申请结果或概率，修法参见 St.2014 c.284 §74
theorem unchangedMarginals (r a b : Bool) :
    (∃ n, (signal r n).1=a) ∧ (∃ m, (signal r m).2=b) ∧
    (attainable r (a,b) ↔ a=b ∨ (r=true ∧ a=true ∧ b=false)) := by
  refine ⟨⟨if a then 16 else 18, ?_⟩, ⟨if b then 16 else 18, ?_⟩, ?_⟩
  · cases a <;> cases r <;> decide
  · cases b <;> cases r <;> decide
  · constructor
    · rintro ⟨n, h⟩
      cases a <;> cases b <;> cases r <;> simp [signal] at h ⊢ <;> omega
    · rintro (h|⟨hr,ha,hb⟩)
      · subst b
        exact ⟨if a then 16 else 18, by cases a <;> cases r <;> decide⟩
      · subst r; subst a; subst b
        exact ⟨17,rfl⟩

--@ 43822 43831 | 对给定人群，整组年龄信号不变当且仅当无人十七岁 | 已限定事件、现场告知与起诉时年龄相同，不代表执法人员实际使用了有误指引
theorem stableCohort {ι : Type} (age : ι → Nat) :
    (∀ i, signal false (age i) = signal true (age i)) ↔
    ∀ i, age i ≠ 17 := by
  simp only [signal, Bool.false_eq_true, ↓reduceIte, Prod.mk.injEq, and_true]
  constructor
  · intro h i hi
    have h' := h i
    rw [hi] at h'
    contradiction
  · intro h i
    have h' := h i
    by_cases k : age i < 17
    · simp [k, show age i < 18 by omega]
    · simp [k, show ¬ age i < 18 by omega]

abbrev control (pattern singleKind intent effect : Bool) :=
  (pattern=true ∨ singleKind=true) ∧ intent=true ∧ effect=true
abbrev abuse (household other : Bool) (c : Prop) :=
  household=true ∧ (other=true ∨ c)
abbrev harassment (acts : Nat) (aggregate forced listed : Bool) :=
  (3 ≤ acts ∧ aggregate=true) ∨ forced=true ∨ listed=true

--@ 41357 41362 | 将胁迫控制加入虐待定义，家庭成员申请保护的该入口新增当且仅当旧三项均无且新项满足，单次列明行为也可足够 | 依 St.2024 c.118，目的与合理恐惧或安全自主感降低等结果分别查明，程序要件固定，不是自动获令
theorem protectionDelta (h o p k i e : Bool) :
    (abuse h o (control p k i e) ∧ ¬abuse h o False ↔
      h=true ∧ o=false ∧ (p=true ∨ k=true) ∧ i=true ∧ e=true) ∧
    abuse true false (control false true true true) ∧
    ¬abuse true false (control false false true true) := by
  simp [abuse, control]
  grind

--@ 43818 43823 | 骚扰一般路径把逐次合格行为从两次加到三次时，仅在整体效果成立且两项独立单次路径均无时改变可申请性 | 行为分别满足故意、恶意、针对性和法定目的并滤除受保护表达，整体效果不要求逐次实现
theorem thresholdAct (n : Nat) (e f k : Bool) :
    harassment (n+1) e f k ∧ ¬harassment n e f k ↔
    n=2 ∧ e=true ∧ f=false ∧ k=false := by
  cases e <;> cases f <;> cases k <;> simp [harassment] <;> omega

abbrev mandate (filed possible : Bool) :=
  (filed, filed && possible)
abbrev prepared (joint chiefs proSe : Bool) :=
  ((joint && proSe), (chiefs && proSe))

--@ 41363 43824 41373 43820 | 两章均须有可自行填报的诉状表，但一章须联合制定另一章由审判法院首席法官采纳，提交后母语可行性只影响母语要求 | 表格检查限制定者及自行填报，通知只看程序民刑性质说明及母语条件
theorem formsAndNotice (j c q : Bool) :
    (prepared j c true = (true,true) ↔ j=true ∧ c=true) ∧
    prepared j c false = (false,false) ∧
    mandate true q = (true,q) ∧ mandate false q = (false,false) := by
  simp [prepared, mandate]

abbrev emergency (closed severe danger : Bool) :=
  (closed=true ∨ severe=true) ∧ danger=true
abbrev inForce (issued expired : Bool) := issued=true ∧ expired=false
abbrev requiresCertification (issued expired certified : Bool) := inForce issued expired ∧ certified=true

--@ 43829 | 休庭或身体严重困难可分别开启紧急路径，二者不能替代骚扰迫切危险，下一法院日认证不是生效先决 | 已达重大可能性标准，签发仍属裁量，仅看其他条件齐备的电话紧急令
theorem urgentRelief (c s v filed ended cert : Bool) :
    (emergency c s false ↔ False) ∧ (emergency c true v ↔ v=true) ∧
    (emergency true s v ↔ v=true) ∧
    (inForce filed ended ∧ ¬requiresCertification filed ended cert ↔ filed=true ∧ ended=false ∧ cert=false) := by
  cases filed <;> cases ended <;> simp [emergency, requiresCertification, inForce]


/- II. Distinct procedural duties at the same procedural stage. -/
abbrev effective (qualifying current : Bool) := qualifying=true ∧ current=true
abbrev presume (copy statement : Bool) := copy=true ∧ statement=true
abbrev imported (qualifying current filed : Bool) :=
  (effective qualifying current, filed=true ∧ qualifying=true)
abbrev addressOnOrder (requested : Bool) := requested=false
abbrev servePlaintiff (moving hidden : Bool) := moving=true ∧ hidden=true

--@ 41369 43830 41372 43819 | 外州保护令在原地仍生效，未在本州提交不影响承认，执法推定另看副本及受保护人陈述，提交才触发两章中针对外令的地址保密条款 | 已具备管辖、正当程序与其余承认条件，提交指完整合规提交，保密不含法院命令例外，不判其他依据
theorem noRegistrationBarrier (f copy said : Bool) :
    (imported true true f).1 ∧ ((imported true true f).2 ↔ f=true) ∧
    ¬effective true false ∧
    (presume copy said ↔ copy=true ∧ said=true) ∧
    (imported true true false).1 ∧ ¬presume true false := by
  simp [effective, presume]

--@ 41362 43823 41372 43819 | 住址不公开与可向被告展示是两层要求，特请隐藏后被告申请变更则由法院通知原告 | 仅本州案件通常路径，假设特请隐藏有效且构成无法获知，未有另行披露命令
theorem notifyWithoutAddress (hidden : Bool) :
    (servePlaintiff true hidden ↔ ¬addressOnOrder hidden) ∧
    ¬servePlaintiff false hidden ∧
    ¬(servePlaintiff true hidden ∧ addressOnOrder hidden) := by
  cases hidden <;> simp [servePlaintiff, addressOnOrder]

abbrev outOfStateBasis (active covered localAb : Bool) := active=true ∧ covered=true ∧ localAb=false
abbrev blockedEvidence (active covered localParties localAbuse : Bool) :=
  localParties=true ∧ outOfStateBasis active covered localAbuse
abbrev considerImpact (active covered changing : Bool) :=
  active=true ∧ covered=true ∧ changing=true

--@ 41360 | 2025年11月5日起，特定外州性别肯定医疗禁令与认定的证据限制受麻州虐待例外及当事人条件约束，变更监护时考量中断不随之解除 | 同时有适格外法及据之所作认定，localAbuse 含忽视或虐待，解除排除不等于证据可用
theorem foreignFinding (localAbuse parties : Bool) :
    (blockedEvidence true true parties localAbuse ↔ parties=true ∧ localAbuse=false) ∧
    (outOfStateBasis true true localAbuse ∧ ¬blockedEvidence true true parties localAbuse ↔
      localAbuse=false ∧ parties=false) ∧
    considerImpact true true true ∧ ¬outOfStateBasis false true localAbuse := by
  cases parties <;> simp [blockedEvidence, considerImpact, outOfStateBasis]

abbrev animalCare (order owned child : Bool) :=
  order=true ∧ (owned=true ∨ child=true)
abbrev expedite (warrant imminent : Bool) := warrant=true ∧ imminent=true
abbrev notifyWarrant (warrant : Bool) := warrant=true

--@ 41359 43823 | 骚扰案作出禁联令可进一步交付同住未成年子女所持家养动物，单有请求未签发不触发，动物受紧迫威胁可触发执行令状通知 | 已有 §3 列明命令类型，交付属裁量，执行须另有违反所列命令的令状及法院危险认定
theorem animalOrder (w h : Bool) :
    animalCare true false true ∧ ¬animalCare false false true ∧
    ¬animalCare true false false ∧
    (expedite w h ↔ w=true ∧ h=true) := by
  simp [animalCare, expedite]

--@ 41371 43832 | 两章审查发现未执行令状均须通知并转送行踪，只有另认申请人面临紧迫人身危险才触发该款尽快执行要求 | 已有相关信息，限审理申诉时的令状路径，另有动物威胁路径不排除
theorem warrantStages (w h : Bool) :
    (notifyWarrant w ∧ ¬expedite w h ↔ w=true ∧ h=false) ∧
    (expedite w h → notifyWarrant w) := by
  cases w <;> simp [notifyWarrant, expedite]

abbrev arrestRoutes (order violation felony : Bool) :=
  (order && violation, !order && felony)
abbrev reports (investigates dual : Bool) : Nat :=
  (if investigates then 1 else 0) + (if dual then 1 else 0)

--@ 41370 43831 | 已有列明命令且亲见违反或有相当理由为应逮捕，无令而有重罪依据为优先逮捕，双捕须另具报告 | 两章共同路径，假设安全条件具备，无其他列明轻罪及殴打依据，报告数限事件及双捕两类
theorem dualArrest (o v f : Bool) :
    (arrestRoutes o v f = (true,false) ↔ o=true ∧ v=true) ∧
    (arrestRoutes o v f = (false,true) ↔ o=false ∧ f=true) ∧
    reports true true = 2 ∧ reports true false = 1 := by
  cases o <;> simp [arrestRoutes, reports]

abbrev reviewEnd (affidavit request : Bool) :=
  if affidavit && request then 2 else 10
abbrev suspendNow (order danger : Bool) := order=true ∧ danger=true

--@ 41364 43825 | 两章临时或紧急令遇相应迫切危险须交缴，职业所需宣誓书与加急请求齐备才使第三至第十工作日的听审从合时变为过晚 | 收件同日，法院与一般工作日重合，限交缴及暂停的复审，非全部听审
theorem occupationalReview (a r : Bool) (d : Nat) :
    (d ≤ 10 ∧ ¬d ≤ reviewEnd a r ↔ a=true ∧ r=true ∧ 3 ≤ d ∧ d ≤ 10) ∧
    suspendNow true true ∧ ¬suspendNow false true := by
  cases a <;> cases r <;> simp [reviewEnd, suspendNow] <;> omega

abbrev continued (extension review risk : Bool) :=
  (extension=true ∨ review=true) ∧ risk=true
abbrev courtReports (ordered ended : Bool) : Nat :=
  if ordered then if ended then 2 else 1 else 0

--@ 41365 43826 41366 43827 | 续行修改与复审可分别引出交缴令，须认定返还风险，令终止时法院再报失效信息 | 续行修改限 §4 或 §5 对应命令，风险分别为虐待或骚扰可能，计独立新令的签发和失效两个节点，未并计早先临时令
theorem surrenderLifecycle (m r risk endFlag : Bool) :
    (continued m r risk ↔ (m=true ∨ r=true) ∧ risk=true) ∧
    (courtReports ((m || r) && risk) endFlag = 2 ↔
      continued m r risk ∧ endFlag=true) ∧ courtReports true false=1 := by
  cases m <;> cases r <;> cases risk <;> cases endFlag <;> decide

abbrev mayReduce (abuseCase indigent hardship immediateFamily : Bool) :=
  indigent=true ∨ hardship=true ∨ (abuseCase=true ∧ immediateFamily=true)
abbrev due (program other : Nat) := program + other + 350

--@ 41358 43821 | 两章缓刑转治疗的附加费均350美元，若只有非受扶养的直系家属发生重大困难，明列减免根据不同 | 两类适格转介各自满足，本人与受扶养人困难输入同时满足或同时不满足两章措辞，未将裁量减免当成结果
theorem familyHardship (i h k : Bool) (cost fines : Nat) :
    (mayReduce true i h k ∧ ¬mayReduce false i h k ↔
      i=false ∧ h=false ∧ k=true) ∧ due cost fines - cost - fines = 350 := by
  constructor
  · cases i <;> cases h <;> simp [mayReduce]
  · unfold due
    omega


/- III. Child Advocate: different thresholds for notification, disclosure and damages. -/
abbrev critical (served harm failure risk : Bool) :=
  (served=true ∧ harm=true) ∨ (failure=true ∧ (risk=true ∨ harm=true))
abbrev reviewContact (investigate impedes : Bool) :=
  (investigate, investigate && !impedes)

--@ 19524 19534 | 未实际重伤且未在服务中的孩子，仍可能因合理相信机关失职致紧迫严重风险触发通报，妨碍调查仅免协调而不免事先告知 | risk 含法定因果和损害程度，harm 含死亡及濒死，已决定自行调查时比较两项义务
theorem prevention (f r i : Bool) :
    (critical false false f r ↔ f=true ∧ r=true) ∧
    (reviewContact true i = (true,false) ↔ i=true) ∧
    critical true true false false := by
  cases i <;> simp [critical, reviewContact]

abbrev namedVotes (listSize votes terms : Nat) :=
  listSize=3 ∧ votes ≤ 3 ∧ 3 < 2*votes ∧ terms<2
abbrev headCompliance (chosen : Prop) (fullTime executiveControl : Bool) :=
  chosen ∧ fullTime=true ∧ executiveControl=false

--@ 19531 19532 | 三人名单及首次完整任命后再任，三位任命者中两票可过半，行政机关不得因参与提名而控制办公室，第三个完整任期不合 | 专职候选已在名单，排除中途补缺，非对整个任命程序的确认
theorem secondTerm (v : Nat) (e : Bool) :
    (headCompliance (namedVotes 3 v 1) true e ↔ (v=2 ∨ v=3) ∧ e=false) ∧
    ¬namedVotes 3 v 2 ∧ ¬namedVotes 2 v 1 := by
  simp [headCompliance, namedVotes]
  omega

def officeBlocks : List Nat := [1,3,2,2,4,2,2,1,1,1,1,3,1]
abbrev statedRoster (distinct : Nat) := distinct=25
abbrev enumeratedRoster (distinct overlaps : Nat) :=
  distinct+overlaps=officeBlocks.sum + 3

--@ 19533 | 章内总数25与逐项24职加3任命之差恰为2，若所有席位各由不同人占用，两个文句不能同时满足 | 满编且逐席计算，重合量是席位数减独立人数，未认定重合任职合法、现实缺额或裁判结论
theorem councilSeats (n k : Nat) :
    officeBlocks.sum=24 ∧
    (statedRoster n ∧ enumeratedRoster n k ↔ n=25 ∧ k=2) ∧
    ¬(statedRoster n ∧ enumeratedRoster n 0) := by
  have h : officeBlocks.sum=24 := by decide
  simp [statedRoster, enumeratedRoster, h]
  omega

abbrev routine (published timely reviews : Bool) :=
  published=true ∧ timely=true ∧ reviews=true
abbrev specialReport (examined filed : Bool) := examined=true → filed=true

--@ 19525 19526 19527 | 已公开一般年报且按时提交行为健康报告仍可能欠缺线上及另报数据复核，另作体系调查后才发生专项报告义务 | 固定一般报告完整及对象合法，及时指4月1日前含当日，专项限 §11 咨询后实际开展
theorem reportTriggers (d e f : Bool) :
    (routine true true d ∧ ¬specialReport e f ↔ d=true ∧ e=true ∧ f=false) ∧
    specialReport false false ∧ ¬routine true true false := by
  cases e <;> simp [routine, specialReport]

abbrev jointPlan (goals domestic staff : Bool) := goals=true ∧ domestic=true ∧ staff=true
abbrev traumaReview (detection assistance yearEnd : Bool) :=
  detection=true ∧ assistance=true ∧ yearEnd=true

--@ 19530 21224 | 跨机关组年度目标与家暴教育、培训审查均达标，仍不可替代儿童创伤组的识别、康复服务复核及年终报告 | 仅两组列明任务切片，年终指不迟于12月31日，审查不等于项目已获实施
theorem distinctTasks (d s a : Bool) :
    (jointPlan true true true ∧ ¬traumaReview d s a ↔
      d=false ∨ s=false ∨ a=false) ∧
    ¬jointPlan false true true ∧ traumaReview true true true := by
  cases d <;> cases s <;> simp [jointPlan, traumaReview]

abbrev inspect (op lic funded reasonable : Bool) :=
  (op=true ∨ lic=true ∨ funded=true) ∧ reasonable=true
abbrev confidentialReview (need : Bool) := need=true
abbrev shareStats (identifies : Bool) := identifies=false

--@ 19535 19528 | 对只获行政机关资助的设施合理时段即可进入，认定必要时列明保密材料须向办公室提交，但可识别统计不走公开例外 | 限履职审核，未使用重大事件报告向列明机关分享的另一路径，统计不具识别性只允许而不强迫公开
theorem privateReview (h n i : Bool) :
    (inspect false false true h ∧ confidentialReview n ∧ ¬shareStats i ↔
      h=true ∧ n=true ∧ i=true) ∧ ¬inspect false false false true := by
  simp [inspect, confidentialReview, shareStats]

abbrev compulsory (relevant denied : Bool) := relevant=true ∧ denied=true
abbrev enforceRequest (issued absent refused : Bool) :=
  issued=true ∧ (absent=true ∨ refused=true)
abbrev contemptGround (ordered failed : Bool) := ordered=true ∧ failed=true

abbrev independentSource (own elsewhere : Bool) := own=false ∧ elsewhere=true

--@ 19536 19528 | 先请求被拒可发传票，未遵可申请强制而非直接按违反法院令处罚，办公室持有不使独立来源当然免于取证 | 其他可取来源无独立特权且不存在延期禁令，限Suffolk高等法院路径
theorem subpoenaChain (r k a f : Bool) :
    (compulsory r k ∧ enforceRequest true a f ∧ ¬contemptGround false true ↔
      r=true ∧ k=true ∧ (a=true ∨ f=true)) ∧ contemptGround true true ∧
    independentSource false true ∧ ¬independentSource true true := by
  simp [compulsory, enforceRequest, contemptGround, independentSource, and_assoc]

abbrev targeting (communicated informed action : Bool) :=
  (communicated=true ∨ informed=true) ∧ action=true
abbrev damages (forbidden : Prop) (knows willful : Bool) :=
  forbidden ∧ (knows=true ∨ willful=true)
abbrev restoration (loss costs fees : Nat) := 3*loss + costs + fees

--@ 19537 | 联系或提供信息均可受保护，禁止报复与三倍赔偿的主观门槛不同，费用和律师费另加 | 已有因果关系及受保护行为，金额为假定查明损失和费用，不处理其他抗辩
theorem retaliation (k w : Bool) (d c f : Nat) :
    (targeting true false true ∧ ¬damages (targeting true false true) k w ↔
      k=false ∧ w=false) ∧ damages (targeting false true true) true false ∧
    restoration d c f - (d+c+f) = 2*d := by
  simp [targeting, damages, restoration]
  omega

abbrev protectedDuty (scope gross malicious bad : Bool) :=
  scope=true ∧ ¬(gross=true ∨ malicious=true ∨ bad=true)

--@ 19529 | 州法民事损害诉讼中即使志愿者已在职责范围内，重大过失、恶意和不诚信任一均排除此条保护 | 只问法定保护，缺保护不推定责任，限与履职有关的作为或不作为
theorem immunityLimits (g m b : Bool) :
    (protectedDuty true g m b ↔ g=false ∧ m=false ∧ b=false) ∧
    ¬protectedDuty false g m b := by
  cases g <;> cases m <;> simp [protectedDuty]

abbrev boardSize (n : Nat) := 10+12+n
abbrev extraMembers (k : Nat) := 3 ≤ k ∧ k ≤ 28
abbrev grantApproval (n v : Nat) (stateAgency evaluation : Bool) :=
  v ≤ n ∧ n < 2*v ∧ stateAgency=false ∧ evaluation=true

--@ 21213 21214 | 十当然十二私营另三至二十八人足成二十五至五十人，满额时二十五票仍不足通过附评估条款的合格资助 | 全体而非在场者为分母，假设申请方符合其他要求，受州资助的列明州机关排除
theorem awardThreshold (k : Nat) :
    (extraMembers k ↔ 25 ≤ boardSize k ∧ boardSize k ≤ 50) ∧
    ¬grantApproval (boardSize 28) 25 false true ∧
    grantApproval (boardSize 28) 26 false true ∧
    ¬grantApproval (boardSize 28) 50 true true := by
  simp [grantApproval, extraMembers, boardSize]
  omega

abbrev inTrust (index : Nat) := 1 ≤ index ∧ index ≤ 9
abbrev availableAdvocacy (index : Nat) (appropriated : Bool) :=
  index=10 ∧ appropriated=true

--@ 18836 21214 | 儿童信托基金§203列举引文止于第9项，不能仅由新增第10项倡导权推得免拨款支出来源 | 仅按§203编号触发，排除§202第四段及其他重合用途，未判独立拨款是否存在
theorem narrowReference (n : Nat) (a : Bool) :
    (availableAdvocacy n a → ¬inTrust n) ∧ inTrust 9 ∧
    ¬availableAdvocacy 10 false ∧ availableAdvocacy 10 true := by
  simp [availableAdvocacy, inTrust]
  omega


abbrev rightsNotice (spoken given exitTime : Nat) (nonEnglish possible translated : Bool) :=
  spoken < given ∧ given < exitTime ∧
  ((nonEnglish=true ∧ possible=true) → translated=true)

--@ 43831 43822 | 被告恰十七岁且受害人获符合程序的现场告知，告知括注仍未覆盖少年法院门槛，程序另要求先读再交副本及可行的母语告知 | 现场告知对象为受害人，固定通常首次申请，同一年龄，无紧急值班法官、续令或移送，时间为事件序号
theorem noticeProcedure (r c l : Nat) (n p : Bool) :
    (rightsNotice r c l n p false ∧ gap true 17 ↔
      r<c ∧ c<l ∧ (n=false ∨ p=false)) ∧
    rightsNotice 1 2 3 true true true ∧ gap true 17 ∧
    ¬rightsNotice 2 1 3 true true true := by
  cases n <;> cases p <;> simp [rightsNotice, gap, juvenile, noticeGate]


/- IV. DCF service requests, permitted disclosures and the separate records. -/
abbrev ordinaryReview (inState written offered : Bool) :=
  inState=true ∧ written=true ∧ offered=true
abbrev assessEligibility (emergency abated : Bool) := emergency=false ∨ abated=true
abbrev refusalNotice (filed offered : Bool) := filed=true ∧ offered=false

--@ 5679 5680 5682 | 州内书面申请初审发现不提供所求服务应书面通知，属可提供项目时非紧急或紧急缓解后进入资格评估 | 排除特殊通道，仅§4.02本身，评估考虑需要与收益，不把申请资格等同获服务
theorem serviceTriage (f o e a : Bool) :
    (ordinaryReview true f o ∧ assessEligibility e a ↔
      f=true ∧ o=true ∧ (e=false ∨ a=true)) ∧
    (refusalNotice f o ↔ f=true ∧ ¬ordinaryReview true f o) := by
  cases f <;> simp [ordinaryReview, assessEligibility, refusalNotice]

abbrev routed (reg other : Bool) := reg=true ∨ other=true
abbrev childIdentifier (report known erased : Bool) :=
  report=true ∧ known=true ∧ erased=false
abbrev formRemoval (redactA redactB shredBoth : Bool) :=
  (redactA=true ∧ redactB=true) ∨ shredBoth=true

--@ 5603 5605 5606 5607 | 51A儿童已知姓名入中央库，电脑抹除后不再保留，该操作与两种纸表均涂销或均粉碎的合规测试可分离 | 仅比较 §12.04 库与 §12.05 表的操作效果，不解释末句选择权为两项必须并做，未定届期
theorem distinctCopies (a b : Bool) :
    routed true false ∧ routed false true ∧ childIdentifier true true false ∧
    ¬childIdentifier true true true ∧ ¬formRemoval true false false ∧
    (formRemoval a b false ↔ a=true ∧ b=true) ∧ formRemoval a b true := by
  simp [routed, childIdentifier, formRemoval]

abbrev providerRoute (working required : Bool) := working=true ∧ required=true
abbrev regulator (employee designee central : Bool) :=
  employee=true ∧ (central=true → designee=true)

--@ 5608 | 为受照护儿童服务所必需也不使一般雇员取得中央库放行权限，普通文件与中央库人员要求分离 | 限部门雇员且接收方受部门委托，designee 包括专员本人，不推其他来源可放行
theorem providerTransfer (needs d : Bool) :
    (providerRoute true needs ∧ regulator true d false ∧ ¬regulator true d true ↔
      needs=true ∧ d=false) ∧ ¬providerRoute false true := by
  simp [providerRoute, regulator]

abbrev noticeAttempt (effort reached documented : Bool) :=
  effort=true ∧ (reached=false → documented=true)
abbrev consentRecord (verified written oral recorded : Bool) :=
  verified=true ∧ (written=true ∨ (oral=true ∧ recorded=true))

--@ 5609 5613 | 民事强制程序联系未果须记录努力，普通口头同意在无书面时也须留档，书面同意不免合理验明身份 | 两条并行留档规则分别核验，通知须给合理异议时间，未把一般口头同意用于另须书面情形
theorem recordDuties (d v : Bool) :
    (noticeAttempt true false d ∧ consentRecord v false true d ↔
      d=true ∧ v=true) ∧ noticeAttempt true true false ∧
    ¬consentRecord false true false false ∧ consentRecord true true false false := by
  cases d <;> simp [noticeAttempt, consentRecord]

abbrev releaseWindow (vol : Bool) := if vol then 45 else 30
abbrev firstGate (written official courtOrder : Bool) :=
  written=true ∨ official=true ∨ courtOrder=true
abbrev ordinaryNames (da : Bool) := da=false
abbrev moreFiles (requested relevant compatible : Bool) :=
  requested=true ∧ relevant=true ∧ compatible=true

--@ 5610 5712 | 一般放行应隐去报告人，移送后向地区检察官交付两种报告不涂销，增补档案须请求并认定直接相关且不违儿童最佳利益 | 不将可向检察官讨论等于必须提供全部资料，未含法庭另令
theorem daDocuments (r h : Bool) :
    ordinaryNames false ∧ ¬ordinaryNames true ∧
    (moreFiles true r h ↔ r=true ∧ h=true) ∧ ¬moreFiles false r h := by
  simp [ordinaryNames, moreFiles]

--@ 5610 | 一般申请有合规书面同意可过首门但无当然获准，材料繁多改变初请日起第31到45日的交付时效 | 仅地区主管已批准的部分，非律师身份核验已毕，未用审批日起算
theorem bulkyRequest (d : Nat) (s : Bool) :
    (d ≤ releaseWindow true ∧ ¬d ≤ releaseWindow false ↔ 31 ≤ d ∧ d ≤ 45) ∧
    (firstGate s false false ↔ s=true) ∧ firstGate false true false := by
  simp [releaseWindow, firstGate]
  omega

abbrev teamFiles (plan related : Bool) := plan=true ∨ related=true
abbrev minimalTeam (supervisor : Bool) := 1+1+1+(if supervisor then 1 else 0)

--@ 5713 | 多学科组至少一位部门及检方之外成员，要求主管加入使最低人数由三增至四，其他家庭卷须直接关系计划落实 | 假设角色分别由不同人担任，审查已启动，未含可选人口贩运专家，资料限保密履职使用
theorem serviceTeam (s : Bool) :
    (minimalTeam s = 4 ↔ s=true) ∧ minimalTeam false=3 ∧
    teamFiles true false ∧ ¬teamFiles false false ∧ teamFiles false true := by
  cases s <;> decide

abbrev litigation (party written pledge adverse : Bool) :=
  party=true ∧ written=true ∧ pledge=true ∧ adverse=false
abbrev parentMedical (surrendered objection otherStatute : Bool) :=
  surrendered=false ∧ objection=false ∧ otherStatute=false

--@ 5615 5600 5611 | 牙科也属医疗，通常照护儿童父母无异议时有访问路径，已交付收养则父母视为未授权者，诉讼卷另须书面请求承诺及最佳利益审查 | 分别限定非诉医疗无令及无儿童反对、诉讼时部门为当事人且适格受任律师，书面反对来自供件人
theorem dentalFiles (s b p : Bool) :
    (parentMedical s b false ↔ s=false ∧ b=false) ∧
    ¬parentMedical true false false ∧
    (litigation true true p b ↔ p=true ∧ b=false) ∧ ¬litigation true false true false := by
  simp [parentMedical, litigation]

abbrev adoptionGate (order nonIdentifying approved : Bool) :=
  order=true ∨ (nonIdentifying=true ∧ approved=true)

--@ 5604 5614 5832 | 收养档案转专门渠道，已完成收养向外部披露时机构核准只能打开 §5D 非识别分支，适格法院书面令另行起效 | 适用 §5C/D 的机构规则，法院令仅及令中指定范围和方式，不评介生父母身份查阅新法
theorem adoptionPrivacy (n a : Bool) :
    (adoptionGate true n a ∧ ¬adoptionGate false n a ↔ n=false ∨ a=false) ∧
    adoptionGate false true true := by
  cases n <;> simp [adoptionGate]

abbrev specialAgent (authorized bureau currentCustody : Bool) :=
  authorized=true ∧ (bureau=true ∨ currentCustody=true)

--@ 5616 5617 | 同属授权代表，特别调查局访问与青少年服务部门儿童卷访问的明文差别恰在请求时后者未羁管儿童 | 对比同一儿童卷，仅看规定授权，不推定其他特权限制失效
theorem agencyAtRequest (a c : Bool) :
    specialAgent a true c ∧ ¬specialAgent a false c ↔ a=true ∧ c=false := by
  cases a <;> simp [specialAgent]

abbrev statement (written dissatisfied : Bool) := written=true ∧ dissatisfied=true
abbrev stateFunds (state solely otherUse : Bool) :=
  state=true ∧ solely=true ∧ otherUse=false

--@ 5618 5619 | 个人可提交书面异议说明入卷，即使已入卷也不因此取得联邦款项申请之外的跨州机关使用依据 | 限异议说明含个人数据，同一州的不同机关，接收机关实际另用不符唯一目的
theorem annotationUse (f k : Bool) :
    (statement true true ∧ ¬stateFunds true f k ↔ f=false ∨ k=true) ∧
    ¬statement false true ∧ stateFunds true true false := by
  cases f <;> simp [statement, stateFunds]


/- V. Disability rights, deaf services and rehabilitation. -/
abbrev directorAppointment (governor admin professional : Bool) :=
  governor=true ∧ (admin=true ∨ professional=true)
abbrev hearingCommissioner (secretary approved experience fluent : Bool) :=
  secretary=true ∧ approved=true ∧ experience=true ∧ fluent=true

--@ 21191 21202 | 残障办公室主任的相关经验可为行政或专业，聋人事务负责人另须具备服务经验并流利掌握手语 | 两种任命分别为州长任命、厅长任命并获州长同意，尽力寻找聋或听损人士不当硬资格
theorem signLanguage (p a f : Bool) :
    (directorAppointment true a p ∧ ¬hearingCommissioner true true true f ↔
      (a=true ∨ p=true) ∧ f=false) ∧ ¬hearingCommissioner true false true true := by
  simp [directorAppointment, hearingCommissioner]

abbrev disabilityGrant (accept spend : Bool) := accept=true ∧ spend=true
abbrev hearingGrant (gift budget directed : Bool) :=
  (gift=true ∧ directed=true) ∨ (gift=false ∧ budget=true)

--@ 21192 21201 | 已入专户的联邦地方补助与私人捐赠在听障委员会的拨款门槛分离，残障办公室另核受领与支出审批 | 两个机构不同资金账户，支出限法定目的，定向指主管已决定用途
theorem specialAccounts (a s : Bool) :
    (hearingGrant true false true ∧ ¬hearingGrant false false true ∧
      disabilityGrant a s ↔ a=true ∧ s=true) ∧ hearingGrant false true false := by
  simp [hearingGrant, disabilityGrant]

abbrev provideData (function request : Bool) := function=true ∧ request=true
abbrev requestedResources (reasonable appropriated : Bool) :=
  reasonable=true ∧ appropriated=true

--@ 21193 21194 21203 21207 | 为识别无障碍服务缺口的必要州机关信息依主任请求提供，听障委员会协助他机关交付服务的合理资源请求另受拨款限制 | 区分信息与资源，固定履职目的且无保密冲突，不削减听障服务评估与建议职责
theorem accessPlanning (r a : Bool) :
    (provideData true r ∧ ¬requestedResources r a ↔ r=true ∧ a=false) ∧
    ¬provideData false true ∧ requestedResources true true := by
  cases r <;> simp [provideData, requestedResources]

abbrev vacated (missed : Nat) := 2 ≤ missed
abbrev declared (missed : Nat) (chair : Bool) := 2 ≤ missed ∧ chair=true

--@ 21195 21276 | 同一历年缺席两次例行季度会议，一处视为出缺，另一处须主席行使裁量，两结论相异的必要充分条件 | 限普通任命成员，本年度尚未补缺，前者为残障办公室后者为 MassAbility
theorem vacancyLanguage (m : Nat) (c : Bool) :
    (vacated m ∧ ¬declared m c ↔ 2 ≤ m ∧ c=false) ∧
    (declared m c → vacated m) ∧ ¬vacated 1 := by
  cases c <;> simp [vacated, declared]

abbrev auditory (severe visual tactile : Bool) :=
  severe=true ∧ (visual=true ∨ tactile=true)
abbrev deafCouncil (n represented meetings : Nat) :=
  12 ≤ n ∧ n ≤ 20 ∧ represented ≤ n ∧ n < 2*represented ∧ 8 ≤ meetings

--@ 21200 21204 | 严重听损且主要接收模式仅触觉也落定义，但委员过半按四类自认去重，二十人至少十一且年会八次 | 代表人数已按自我认同统计，未以临床定义强制赋类，四类均衡属合理努力，其他资格固定
theorem representation (k m : Nat) :
    auditory true false true ∧ ¬auditory true false false ∧
    (deafCouncil 20 k m ↔ 11 ≤ k ∧ k ≤ 20 ∧ 8 ≤ m) ∧
    deafCouncil 13 7 8 := by
  simp [auditory, deafCouncil]
  omega

abbrev outsideHours (regularDay : Bool) (hours : Nat) (finance certified : Bool) :=
  (regularDay=true → hours ≤ 4) ∧ finance=false ∧ certified=true
abbrev referralCost (impaired : Bool) (cost : Nat) := if impaired then 0 else cost

--@ 21205 | 获准译员州雇员在另有州薪之日最多四小时且不得参与订约机关财务管理，紧急转介维护费不得向听损者收取 | 非工作时段且不属本职，已核书面紧迫需要证明，限本条兼职例外与可收取的维护费，未推零薪酬
theorem afterHours (h c : Nat) :
    (outsideHours false h false true ∧ ¬outsideHours true h false true ↔ 4<h) ∧
    ¬outsideHours true 1 true true ∧ referralCost true c=0 ∧ referralCost false c=c := by
  simp [outsideHours, referralCost]

abbrev deviceFloor (price wholesale : Nat) := wholesale ≤ 2*price
abbrev deviceGrant (funded certified : Bool) := funded=true ∧ certified=true

--@ 21206 | 销售设备的当期批发价若是奇数分，最低整分售价须上取整，低收入本身不突破此底价 | 仅已拨款、经认证聋或重听者的销售价格底线，未处理租赁、公平合理及个人收费表
theorem devicePrice (price n : Nat) :
    (deviceFloor price (2*n+1) ↔ n+1 ≤ price) ∧
    ¬deviceGrant false true ∧ ¬deviceGrant true false := by
  simp [deviceFloor, deviceGrant]
  omega

abbrev managers (commissioners assistants deputies : Nat) :=
  commissioners ≤ 3 ∧ assistants ≤ 2 ∧ deputies ≤ 7

--@ 21275 | 三种不同助理职称合计最多十二人且取满必分别三、二、七，不能以总数判断分项合规 | 仅 §75(e)到(g)，拨款充分且不计其余职位
theorem staffing (a b c : Nat) (h : managers a b c) :
    a+b+c ≤ 12 ∧ (a+b+c=12 ↔ a=3 ∧ b=2 ∧ c=7) ∧ ¬managers 4 1 7 := by
  simp [managers] at *
  omega

abbrev rehabPerson (barrier prospects living : Bool) :=
  (barrier=true ∧ prospects=true) ∨ living=true
abbrev rehabPublic (clause : Nat) (eligible present need : Bool) :=
  eligible=true ∧ present=true ∧ (4 ≤ clause ∧ clause ≤ 15 → need=true)

--@ 21277 21278 | 独立生活显著改善可单独满足残障定义；已合资格且申请时在州内，§77第3项安置转第4项恢复服务改变明示财需门槛恰在未认定需资助时 | 限非盲人的职业康复，排除资金不足排序，已考虑类似福利，只问本款公共费用限制
theorem placementCost (need : Bool) :
    rehabPerson false false true ∧ ¬rehabPerson true false false ∧
    (rehabPublic 3 true true need ∧ ¬rehabPublic 4 true true need ↔ need=false) ∧
    ¬rehabPublic 3 true false true := by
  simp [rehabPerson, rehabPublic]

abbrev track (fit eligible : Bool) := fit=true ∧ eligible=true
abbrev procedure (practicable written : Bool) := practicable=true → written=true
abbrev preserveReferral (blocks : Bool) := blocks=false

--@ 21280 21283 | 被认定适合且合资格者须留档，可行时协作程序须书面确认，职业中心协议不得禁止经委员会介绍就业 | 未将登记自动转为共同就业安排，限程序内容与记录
theorem rehabFile (w b : Bool) :
    (track true true ∧ procedure true w ∧ preserveReferral b ↔ w=true ∧ b=false) ∧
    procedure false false ∧ ¬track true false := by
  simp [track, procedure, preserveReferral]

abbrev federalAllotment (rehab determination : Bool) :=
  rehab=true ∨ determination=true
abbrev specialSpending (source : Prop) (ordered approved : Bool) :=
  source ∧ (ordered=true ∨ approved=true)
abbrev giftRoute (proper compliant : Bool) := proper=true ∧ compliant=true

--@ 21274 21282 21284 | §74康复或§80残障认定对应的联邦法拨付，具委员会命令或批准时有§82无需专项拨款依据，非此来源不随之纳入 | 仅已确认源自列举联邦法拨款的州受配款，未将一般拨款条件与专项拨款等同
theorem federalSource (r d a : Bool) :
    (specialSpending (federalAllotment r d) false a ↔ (r=true ∨ d=true) ∧ a=true) ∧
    specialSpending (federalAllotment false true) true false ∧
    ¬specialSpending (federalAllotment false false) true true := by
  simp [specialSpending, federalAllotment]

--@ 21285 | 委员会接受适当有条件赠与后使用本息，即便获得批准也不得违反赠与条件，满足指令或批准可无专项拨款 | 非无条件赠与且机关已判断条件适当，限赠与专款路径
theorem restrictedGift (c o a : Bool) :
    (specialSpending (giftRoute true c) o a ↔ c=true ∧ (o=true ∨ a=true)) ∧
    ¬specialSpending (giftRoute true false) true true := by
  simp [specialSpending, giftRoute]

abbrev subjectRecord (applied attempted : Bool) := applied=true ∨ attempted=true
abbrev counselAccess (subject : Prop) (request written : Bool) :=
  subject ∧ request=true ∧ written=true
abbrev statsPermission (table identifies : Bool) := table=true ∧ identifies=false

--@ 21286 21208 | MassAbility尝试申请者即受覆盖，律师请求须有书面授权，两委员会均有不披露身份的统计发布例外 | 普通相关记录，排除有害医疗心理信息特殊路径，听障委员会不据此扩张律师权限
theorem attemptedApplication (w i : Bool) :
    (counselAccess (subjectRecord false true) true w ∧ statsPermission true i ↔
      w=true ∧ i=false) ∧ ¬statsPermission false false ∧ ¬subjectRecord false false := by
  simp [counselAccess, subjectRecord, statsPermission]

abbrev coordinator (secretary approval fullTime : Bool) :=
  secretary=true ∧ approval=true ∧ fullTime=true
abbrev migrationHire (office : Prop) (needed budget : Bool) :=
  office ∧ needed=true ∧ budget=true

--@ 21216 21217 | 难民与移民办公室主任兼州协调员，卫生与公共服务厅长任命加州长批准、专职均满足仍不越过必要聘员的拨款条件 | 只看主任权限及实际需要既定，不把行政主管裁量改为必聘
theorem coordinatorPower (s g a : Bool) :
    (migrationHire (coordinator s g true) true a ↔ s=true ∧ g=true ∧ a=true) ∧
    ¬migrationHire (coordinator true true true) true false := by
  simp [coordinator, migrationHire, and_assoc]

abbrev allowableContract (transfer118 transfer118E : Bool) :=
  transfer118=false ∧ transfer118E=false
abbrev timingBridge (cash certified charge : Nat) := charge ≤ cash + certified
abbrev closeYear (cash receipts charge : Nat) := charge ≤ cash + receipts

--@ 21218 21220 | 可在认证预期收入内弥补收支时间差，年终仍不得赤字；§207订约权限不能移转两章责任 | 限合格服务合同与信托基金该项支出，金额为单一现金流，无他项余额，不将州款用来替代被撤联邦资金
theorem trustForecast (c forecast actual bill : Nat) :
    (timingBridge c forecast bill ∧ ¬closeYear c actual bill →
      actual<forecast) ∧ timingBridge 0 50 40 ∧ ¬closeYear 0 30 40 ∧
    allowableContract false false ∧ ¬allowableContract true false ∧ ¬allowableContract false true := by
  simp [timingBridge, closeYear, allowableContract]
  omega

abbrev migrantCouncil (count meetings : Nat) := 15 ≤ count ∧ count ≤ 30 ∧ 6 ≤ meetings

--@ 21219 | 若把十名明列当然席也计入人数带宽，十五至三十名任命者中仅不超过二十时两种计数测试同过，年会仍至少六次 | 作为文义敏感性检查，假定无额外代表、席位互异，不认定法定口径争议已获裁断
theorem councilBand (appointed meetings : Nat) :
    migrantCouncil appointed meetings ∧ migrantCouncil (appointed+10) meetings ↔
    15 ≤ appointed ∧ appointed ≤ 20 ∧ 6 ≤ meetings := by
  unfold migrantCouncil
  omega


/- VI. 107 CMR. The two possible starting events of the sixty-day interval. -/
abbrev neutral (employee exception prior council conflict : Bool) :=
  (employee=false ∨ exception=true) ∧ prior=false ∧ council=false ∧ conflict=false
abbrev mediation (qualified : Prop) (voluntary pledge : Bool) :=
  qualified ∧ voluntary=true ∧ pledge=true

--@ 5238 5243 | 州调解办公室雇员的明文雇员例外可用于调解员而不能原样用于听证官，受过个案委托仍可能排除 | 固定实际公职且无其他例外，知识培训、名册及自愿保密条件另核，prior 表此前参与申请者职业康复
theorem differentNeutrals (p c : Bool) :
    (mediation (neutral true true p false c) true true ∧
       ¬neutral true false p false c ↔ p=false ∧ c=false) ∧
    ¬mediation (neutral true true false false false) false true := by
  simp [mediation, neutral]

abbrev challenge (written signed : Bool) (elapsed : Nat) :=
  written=true ∧ signed=true ∧ elapsed≤30
abbrev noticeLead (notice action : Nat) := notice < action
abbrev interimException (self misconduct limited : Bool) :=
  self=true ∨ misconduct=true ∨ limited=true

--@ 5241 5242 5240 5248 | IPE减项事先书面告知后第三十日签名请求可过申诉时限，及时请求也不消灭既定限期服务例外 | 挑战书其余项目完整、收到通知与发出同日，无豁免，例外仅核规章，未判缩减有其他联邦依据
theorem timelyChallenge (n a d : Nat) (k : Bool) :
    (noticeLead n a ∧ challenge true true (d-n) ∧ ¬interimException false false k ↔
      n<a ∧ d≤n+30 ∧ k=false) ∧ challenge true true 30 ∧ ¬challenge true false 1 := by
  simp [noticeLead, challenge, interimException]
  omega

abbrev mailDecision (close mailed : Nat) := close ≤ mailed ∧ mailed ≤ close+30
abbrev nextStep (received request : Nat) := received ≤ request ∧ request ≤ received+30
abbrev shiftReview (agree cause : Bool) := agree=true ∧ cause=true

--@ 5244 5245 5247 | 非正式复核改期需同意兼正当理由，决定寄出和申请安排听证的两个30日分别从复核结束、收件起算，收件滞后使合并六十日算法失效 | 已不服且继续，不把此例当作听证总期限的延长许可
theorem mailDelay (n : Nat) (a : Bool) :
    (shiftReview true a ↔ a=true) ∧ ¬shiftReview false true ∧
    mailDecision 0 30 ∧ nextStep (30+n) (60+n) ∧ (60 < 60+n ↔ 0<n) := by
  simp [shiftReview, mailDecision, nextStep]
  omega

abbrev earlyClock (hearing : Nat) := hearing ≤ 60
abbrev lateClock (schedule hearing : Nat) := hearing ≤ schedule + 60

--@ 5240 5242 5247 5252 | 首次书面复核请求与后续听证排期申请若非同日，迟起算单独放宽的区间恰为第六十日后至后请加六十日，反向差为空 | 已按时续请，职业康复非正式复核未和解，双方未议定延期，先后关系与通知条件另核，不将宽读当成联邦允许
theorem hearingWindows (s h : Nat) :
    (lateClock s h ∧ ¬earlyClock h ↔ 60<h ∧ h≤s+60) ∧
    (earlyClock h → lateClock s h) ∧
    ((∀ n, lateClock s n ↔ earlyClock n) ↔ s=0) := by
  unfold earlyClock lateClock
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro heq
    have q := (heq (s+60)).mp (by omega)
    omega
  · intro heq k
    omega

abbrev hearingTiming (request booked mailed heard : Nat) :=
  request ≤ booked ∧ booked ≤ request+10 ∧ booked ≤ mailed ∧ mailed+7 ≤ heard

--@ 5240 5245 5247 5252 | 第20日复核结束即寄收，第25日续请，第30日排期并发通知，第70日听证在续请六十日内却已越首次期限 | 首次提交当日即已安排初步日程，后续专门排期按第二次请求计，无另约延长，作为日期读法反例
theorem daySeventy :
    mailDecision 20 20 ∧ nextStep 20 25 ∧ hearingTiming 25 30 30 70 ∧
    lateClock 25 70 ∧ ¬earlyClock 70 ∧
    hearingTiming 25 30 30 60 ∧ earlyClock 60 := by decide

abbrev reviewThroughProvider (harmful selected unable : Bool) :=
  harmful=true ∧ selected=true ∧ unable=true
abbrev hearingScope (voc living : Bool) := voc=true ∨ living=true
abbrev dismissRoute (absent disruptive : Bool) := absent=true ∨ disruptive=true

--@ 5246 5249 5250 | 独立生活项目也在公平听证程序范围；有害卷宗选择专业陪阅且本人无力付费时委员会须供服务，持续扰乱可另引出驳回裁量 | 已通知有害认定，限选择该保护方式，不把证据权利当作免除出席义务
theorem hearingAccess (s d : Bool) :
    hearingScope false true ∧
    (reviewThroughProvider true s true ∧ ¬dismissRoute false d ↔ s=true ∧ d=false) ∧
    ¬reviewThroughProvider true false true ∧ dismissRoute true false := by
  simp [hearingScope, reviewThroughProvider, dismissRoute]

abbrev lateSubmission (reopened governingLaw : Bool) :=
  reopened=true ∨ governingLaw=true
abbrev presentation (materials oral law practice : Bool) :=
  materials=true ∧ oral=true ∧ law=true ∧ practice=true
abbrev decisionWindow (elapsed : Nat) := elapsed ≤ 30

--@ 5251 5253 | 所需口头证据不能仅靠闭幕后补交补足；未重开时相关法律依据仍有独立适用空间，书面决定另有三十日期限 | 普通非法律证据，法律例外指听证官自认相关的法律规则，不免委员会举证
theorem postHearing (n : Nat) :
    ¬presentation true false true true ∧ ¬lateSubmission false false ∧
    lateSubmission false true ∧ lateSubmission true false ∧
    (decisionWindow (n+30) ↔ n=0) := by
  simp [presentation, lateSubmission, decisionWindow]

abbrev privateRecord (client applicant : Bool) := client=true ∨ applicant=true
abbrev safeAggregate (reveals inferable : Bool) := reveals=false ∧ inferable=false
abbrev policyNotice (purpose mandatory effects : Bool) :=
  purpose=true ∧ mandatory=true ∧ effects=true

--@ 5286 5287 5289 | 申请人尚非客户也受记录规则保护，汇总资料不能合理反识别，申请时须告知用途、是否强制和拒绝效果 | 仅列三项通知内容，mandatory 为是否完成属性说明，非强迫同意，未含所有告知
theorem reidentification (i e : Bool) :
    privateRecord false true ∧ (safeAggregate false i ∧ policyNotice true true e ↔
      i=false ∧ e=true) ∧ ¬safeAggregate true false := by
  simp [privateRecord, safeAggregate, policyNotice]

abbrev normalThird (consent necessary : Bool) (elapsed : Nat) :=
  consent=true ∧ necessary=true ∧ elapsed ≤ 20
abbrev emergencyDoctor (crisis treating laterNotice : Bool) :=
  crisis=true ∧ treating=true ∧ laterNotice=true

--@ 5288 5290 | 一般第三方书面请求无知情书面同意不得走通常二十日提供路径，医疗急症中的治疗医生可在事后通知条件下另走无事先同意路径 | 排除传票等特殊例外，事后通知指急症结束时，紧急披露属裁量
theorem recordsEmergency (n : Nat) (l : Bool) :
    (emergencyDoctor true true l ∧ ¬normalThird false true n ↔ l=true) ∧
    normalThird true true 20 ∧ ¬normalThird true false 10 := by
  simp [emergencyDoctor, normalThird]

abbrev grantedFile (notice access : Nat) :=
  notice ≤ 10 ∧ access ≤ 20
abbrev harmfulRoute (harm intermediary : Bool) := harm=true → intermediary=true
abbrev copyCents (pages : Nat) := 10*pages

--@ 5291 5292 5293 | 本人完整准阅时十日通知与二十日访问同一起算，有害记录加保护渠道；每页十分的复印费须另预付 | 普通完整准许请求，保护途径已复核，计算整美分且付款形式先决另核，部分拒绝未套用
theorem accessDates (n p : Nat) (i : Bool) :
    (grantedFile n (n+15) ∧ harmfulRoute true i ↔ n≤5 ∧ i=true) ∧
    copyCents (p+1) = copyCents p + 10 := by
  simp [grantedFile, harmfulRoute, copyCents]
  omega

abbrev adjudication (requested : Bool) (start finish decision : Nat) :=
  if requested then start ≤ 20 ∧ finish ≤ decision ∧ decision ≤ finish+30
  else decision ≤ 20

--@ 5295 | 档案上诉有请求时二十日内开裁决听证、结束后三十日内决，未请求则直接二十日，单日听证在第二十日结束时两期限差三十日 | 以申诉日为零，未把另七日书面通知作裁决期限
theorem adjudicationDeadline (d : Nat) :
    adjudication true 20 20 d ∧ ¬adjudication false 20 20 d ↔ 21 ≤ d ∧ d ≤ 50 := by
  simp [adjudication]
  omega

abbrev appearWithRecords (lead : Nat) (served : Bool) := 3 ≤ lead ∧ served=true
abbrev discloseOnDemand (notice consent order : Bool) :=
  notice=true ∧ (consent=true ∨ order=true)

--@ 5296 5297 5298 | 具名雇员传票提前三工作日妥送即须携卷到场，不等于免去本人获通知、同意或法院令等披露门槛 | 不计出席日，已依法送达且无法定例外，披露条件仅作必要筛查
theorem compulsoryAccess (n : Nat) (c o : Bool) :
    (appearWithRecords n true ∧ ¬discloseOnDemand true c o ↔
      3≤n ∧ c=false ∧ o=false) ∧ ¬discloseOnDemand false true true := by
  cases c <;> cases o <;> simp [appearWithRecords, discloseOnDemand]

abbrev trailDuties (official electronic feasible : Bool) :=
  official=false ∧ (electronic=true ∨ feasible=true)
abbrev destruction (reference : Nat) := reference+3
abbrev trailRecord (trail ordinary : Bool) := trail=true ∨ ordinary=true

--@ 5299 5300 5301 5302 | 访问轨迹本身纳入档案，履职雇员适用特定登记例外，其他电子披露不能援用手工可行性限定，同基准结案三年处理 | 每卷设审计轨迹，限结案与最后活动同日，无延长保留事由，未主张另法无更长期限
theorem auditRecord (e f : Bool) (year : Nat) :
    trailRecord true false ∧ ¬trailDuties true e f ∧
    (trailDuties false e f ∧ ¬trailDuties false false f ↔ e=true ∧ f=false) ∧
    destruction year - year = 3 := by
  cases f <;> simp [trailRecord, trailDuties, destruction]


/- VII. Independent living, home care and brain injury programs. -/
abbrev localDecision (partB localApplication ilc severe limitation benefit : Bool) :=
  partB=true ∧ localApplication=true ∧ ilc=true ∧ severe=true ∧ limitation=true ∧ benefit=true
abbrev ilRank (excluded institutional living vocational job : Bool) :=
  if excluded || institutional then 1 else if living then 2 else if vocational && job then 3 else 0
abbrev purchaseIL (statePlan comparable : Bool) :=
  statePlan=true ∧ comparable=false

--@ 5254 5256 5257 5260 | Title VII B 独立生活项目向当地中心申请，由中心核定严重损伤、严重限制和显著改善预期，材料仅有严重损伤不足 | 聚焦申请与资格核验，假设核定已记录，未把后续有偿服务审批交其他机关
theorem localIntake (l b : Bool) :
    (localDecision true true true true l b ↔ l=true ∧ b=true) ∧
    ¬localDecision true false true true true true ∧
    ¬localDecision true true false true true true := by
  simp [localDecision]

--@ 5255 5257 5259 | 曾入住机构者可居第一优先级但存在同质可替代福利时仍不能用B部分采购，三级就业路径排除前两级 | 严重残障、现有职业康复服务及就业需要固定，同质指可实际满足计划的相同或实质相同服务，只核采购障碍
theorem firstPriority (institution living comparable : Bool) :
    (ilRank false institution living true true = 3 ↔ institution=false ∧ living=false) ∧
    (ilRank false true living true true = 1 ∧ ¬purchaseIL true comparable ↔ comparable=true) ∧
    ¬purchaseIL false false := by
  cases institution <;> cases living <;> simp [ilRank, purchaseIL]

abbrev homeAge (age : Nat) (blind inMA : Bool) :=
  18≤age ∧ age≤59 ∧ blind=false ∧ inMA=true
abbrev homeIncome (n poverty : Nat) (assistance : Bool) :=
  n ≤ 3*poverty ∨ assistance=true
abbrev homeAvailable (otherState responsible : Bool) :=
  otherState=false ∧ responsible=false

--@ 5261 5264 5265 5271 | 59岁残障者在州内且收入正达贫困基准三倍可过财务年龄门槛，但州内另一项目可比资格、同住成年人负责家务及法定盲人转介分别影响本项目 | 满足医学证明、家务不能与独立生活需求，财评程序已完成，SSI等另获财务资格；年龄不排特殊其他项目
theorem homeBoundaries (p : Nat) (s o b : Bool) :
    (homeAge 59 b true ∧ homeIncome (3*p) p false ∧ homeAvailable s o ↔
      b=false ∧ s=false ∧ o=false) ∧
    ¬homeAge 60 false true ∧ ¬homeIncome (3*p+1) p false ∧
    homeIncome (3*p+1) p true := by
  simp [homeAge, homeIncome, homeAvailable]

abbrev policyCopy (submitted asks : Bool) := submitted=true ∧ asks=true
abbrev planDelivery (caseManager supervisor prior : Bool) :=
  caseManager=true ∧ supervisor=true ∧ prior=true

--@ 5262 5263 5266 | 可由他人转介不等于已经提交申请，申请人要求时须提供书面政策，服务开始前另须完成经主管批准并给付的计划 | 仅申请人专门给付条款，政策本身须公开，服务计划含经家务评估授权小时
theorem applicantCopy (a p : Bool) :
    (policyCopy a true ∧ ¬planDelivery true true p ↔ a=true ∧ p=false) ∧
    ¬policyCopy false true ∧ ¬planDelivery true false true := by
  simp [policyCopy, planDelivery]

abbrev ancillary (plan considered used purchasing : Bool) :=
  plan=true ∧ considered=true ∧ used=true ∧ purchasing=true

--@ 5268 5270 5276 | 计划已列辅助用品且适用可比福利时，先考虑、实际使用可抵费用的给付和遵守采购要求均有独立贡献 | 有合用福利且不触发另州项目排除，资金、供应者及评估齐备，仅看许可条件非自动采购
theorem ancillarySupply (u k : Bool) :
    (ancillary true true u k ↔ u=true ∧ k=true) ∧
    ¬ancillary true false true true ∧ ¬ancillary false true true true := by
  simp [ancillary]

abbrev continuedHome (unable left unwilling posesRisk : Bool) :=
  unable=false ∧ left=false ∧ unwilling=false ∧ posesRisk=false
abbrev suspendPending (adult left lostArea funding : Bool) :=
  adult=true ∨ left=true ∨ lostArea=true ∨ funding=true
abbrev noticeChange (hours services : Bool) := hours=true ∨ services=true

--@ 5267 5272 5273 | 年度评估只改小时也须书面通知；搬离州界既影响结案后30日续给，又可另使复核待决时暂停；一般不合作不在该暂停清单 | 固定已有结案决定，无双方另约、安全风险及其他例外，暂停为裁量，不主张届期自然消灭复核权
theorem pendingCase (left : Bool) :
    noticeChange true false ∧
    (continuedHome false left false false ↔ ¬suspendPending false left false false) ∧
    continuedHome false false false false ∧ suspendPending false false false true := by
  simp [noticeChange, continuedHome, suspendPending]

abbrev homeReview (request petition hearing final : Nat) :=
  request≤30 ∧ petition≤30 ∧ hearing≤60 ∧ final≤45
abbrev shippedComplaint (afterIssue lag : Nat) := lag≤afterIssue ∧ afterIssue≤lag+30

--@ 5274 5275 5285 | 家务项目按决定发出日起算三十日，脑损伤项目按收件起算，若发出与收到相隔若干日则两时效差精确为其间隔 | 比较各自初次书面异议，已收件后提出；家务项目另核行政决定后30日申请、收请后60日听审及听后45日寄决定
theorem issueOrReceipt (d lag : Nat) (h : lag≤d) :
    (shippedComplaint d lag ∧ ¬homeReview d 30 60 45 ↔ 30<d ∧ d≤lag+30) ∧
    ¬homeReview 30 30 60 46 := by
  simp [shippedComplaint, homeReview, h, and_comm]

abbrev headApplication (self guardian : Bool) := self=true ∨ guardian=true
abbrev headCriteria (external major capacity intent resident : Bool) :=
  external=true ∧ major=true ∧ capacity=true ∧ intent=true ∧ resident=true

--@ 5277 5278 5279 5280 | 州脑损伤项目监护人可签名启动程序，单纯中风不属外因创伤脑损伤，符合伤情仍须有参与能力、意愿与州内居住 | 本项目专门定义，不限年龄，排除中风并发外伤，病历与监护文书另齐
theorem brainInjury (w r : Bool) :
    headApplication false true ∧ ¬headApplication false false ∧
    ¬headCriteria false true true true true ∧
    (headCriteria true true true w r ↔ w=true ∧ r=true) := by
  simp [headApplication, headCriteria]

abbrev outsideProvider (necessary available : Bool) := necessary=true ∧ available=false
abbrev brainSupport (community money authorized : Bool) :=
  community=true ∧ money=true ∧ authorized=true

--@ 5282 5284 | 协调员认定必需而州内没有才落外州供应例外，不能替代社区环境、可用经费及事前书面授权 | 仅SHIP购买的项目，其他资源已查尽，服务可达，排除无偿信息转介
theorem externalCare (a w : Bool) :
    (outsideProvider true a ∧ brainSupport true true w ↔ a=false ∧ w=true) ∧
    ¬brainSupport false true true ∧ ¬outsideProvider false false := by
  simp [outsideProvider, brainSupport]

abbrev closureNotice (days : Nat) := days=30
abbrev preservePending (pending agreed : Bool) := pending=true ∧ agreed=false

--@ 5283 5285 | 脑损伤项目已提前三十日通知结案并不使待决上诉失效，若无另约则争议服务尚须维持 | 存续中的可提供服务，排除死亡等事实不可能情形，固定原服务正是申诉对象
theorem pendingProtection (p a : Bool) :
    (closureNotice 30 ∧ preservePending p a ↔ p=true ∧ a=false) ∧
    ¬closureNotice 29 ∧ ¬preservePending true true := by
  simp [closureNotice, preservePending]


/- VIII. Vocational services. Distinguish qualification, priority and financing. -/
abbrev referral (phone writing inPerson : Bool) := phone=true ∨ writing=true ∨ inPerson=true
abbrev vrApplication (writing dated signed : Bool) :=
  writing=true ∧ dated=true ∧ signed=true
abbrev prohibitedGround (age cost origin : Bool) := age=true ∨ cost=true ∨ origin=true

--@ 5305 5306 5308 | 仅电话足作职业康复转介但不替代书面签日申请，需报年龄不产生依年龄、费用或来源国拒绝的依据 | 已满足工作证明等其余条件，列出的三个拒绝理由为禁止子集，未论特定项目年龄条件
theorem intakeDistinction (a c : Bool) :
    referral true false false ∧ ¬vrApplication false false false ∧
    ¬vrApplication true false true ∧
    (prohibitedGround a c false ↔ a=true ∨ c=true) ∧ prohibitedGround false false true := by
  simp [referral, vrApplication, prohibitedGround]

abbrev benefitAssumed (clear unable : Bool) := ¬(clear=true ∧ unable=true)
abbrev potential (impair requires : Bool) (benefit : Prop) :=
  impair=true ∧ requires=true ∧ benefit
abbrev assignmentGuard (selected plan otherEnd : Bool) :=
  selected=true ∧ plan=true ∧ otherEnd=false

--@ 5307 5311 5312 | 实质就业障碍及需要已证时，无清楚且有说服力的不能获益证明仍保留推定；已获选并有核准有效计划者不因排序变化丧失该保护 | 仅获益与既有计划保护，假定试工评估等先决已满足，不由推定推实际安置
theorem vrPresumption (e n p : Bool) :
    (potential true true (benefitAssumed e n) ↔ e=false ∨ n=false) ∧
    (assignmentGuard true p false ↔ p=true) ∧ ¬assignmentGuard false true false := by
  cases e <;> simp [potential, benefitAssumed, assignmentGuard]

abbrev reviewPlan (sufficient comprehensive : Bool) :=
  comprehensive=true → sufficient=false
abbrev informationMinimum (necessary collected : Bool) :=
  collected=true → necessary=true
abbrev writtenAssessment (written : Bool) := written=true

--@ 5309 5314 5316 | 充分既有材料不能支持无必要的全面评估，且仍须书面记录所需评估，不能收集无关资料 | 初评与制订就业计划评估分阶段，只查必要性及书面要求
theorem proportionateAssessment (s n : Bool) :
    (reviewPlan s true ∧ informationMinimum n true ∧ writtenAssessment true ↔
      s=false ∧ n=true) ∧ reviewPlan true false ∧ ¬writtenAssessment false := by
  simp [reviewPlan, informationMinimum, writtenAssessment]

abbrev ipeRecord (necessary listed : Bool) := necessary=true → listed=true
abbrev outsideCosts (choosesOther paidByAgency : Bool) :=
  choosesOther=true → paidByAgency=false
abbrev accessibleInfo (possible provided : Bool) := possible=true → provided=true

--@ 5313 5315 5318 5319 | 就业计划即使不花委员会经费也要列必要服务，选择外部技术协助不由委员会负担该协助费，不免可行时提供母语或首选交流方式信息 | 外部选择只针对拟定计划协助费用，服务另列，未推因此必须采购
theorem freeService (l p : Bool) :
    (ipeRecord true l ∧ outsideCosts true false ∧ accessibleInfo true p ↔ l=true ∧ p=true) ∧
    ¬outsideCosts true true ∧ accessibleInfo false false := by
  simp [ipeRecord, outsideCosts, accessibleInfo]

abbrev contribution (ssi ssdi : Bool) (regular : Nat) :=
  if ssi || ssdi then 0 else regular
abbrev contributionGate (documented signed dated : Bool) :=
  documented=true ∧ signed=true ∧ dated=true

--@ 5320 5321 5322 | 两类社会保障给付只要一类经核实即零强制分担，若常规额原为零则金额不变，零额不免证明与签日期表格 | 仅规章所指SSI或SSDI受领人，非联邦资格计算，常规额为非豁免项目已有核算结果
theorem zeroShare (s d : Bool) (n : Nat) :
    (contribution s d n = n ↔ n=0 ∨ (s=false ∧ d=false)) ∧
    ¬contributionGate true false true ∧ contributionGate true true true := by
  cases s <;> cases d <;> simp [contribution, contributionGate, eq_comm]

abbrev firstUse (covered available delay lost medical : Bool) :=
  covered=true ∧ available=true ∧ delay=false ∧ lost=false ∧ medical=false
abbrev counseling (inProcess : Bool) := inProcess=true
abbrev referralHelp (failedPriority choseExtended : Bool) :=
  failedPriority=true ∨ choseExtended=true

--@ 5323 5324 5338 | 普通项目可比利益先用受延误、丢失即时岗位和极端医疗风险限制；咨询、信息转介不设该门槛，排序未入选仍有信息路径 | 已有合格可比利益，医疗风险具专业证据，未免可能资格者申请义务
theorem comparableUse (d l m : Bool) :
    (¬firstUse true true d l m ↔ d=true ∨ l=true ∨ m=true) ∧
    counseling true ∧ referralHelp true false ∧ ¬firstUse false true false false false := by
  cases d <;> cases l <;> simp [firstUse, counseling, referralHelp]

abbrev restorationOrder (writing urgent oral : Bool) :=
  writing=true ∨ (urgent=true ∧ oral=true)
abbrev restorationExam (lead : Nat) := 90 ≤ lead

--@ 5325 | 原件字面规定检查至少提前九十日，急症可先口头后书面授权并不在该句改动检查日数 | 仅按固定版本 at least 方向建模，不作临床建议或惯例断言，假设随后书面且其余条件满足
theorem restorationTiming (u o : Bool) :
    (restorationOrder false u o ∧ restorationExam 90 ↔ u=true ∧ o=true) ∧
    ¬restorationExam 89 ∧ restorationOrder true false false := by
  simp [restorationOrder, restorationExam]

abbrev outsideTraining (medical unavailable : Bool) (away home : Nat) :=
  medical=true ∨ unavailable=true ∨ away ≤ home
abbrev adaptHome (need newHome expand : Bool) :=
  need=true ∧ newHome=false ∧ expand=false

--@ 5326 | 项目可比时等价外州培训已属地点例外，若改为严格更低仅在费用相等且其余两例外均无时改变范围 | 其他申请条件满足，仅地点规则，不推学费全额支付
theorem trainingTie (m u : Bool) (a h : Nat) :
    outsideTraining m u a h ∧ ¬(m=true ∨ u=true ∨ a<h) ↔
    m=false ∧ u=false ∧ a=h := by
  cases m <;> cases u <;> simp [outsideTraining] <;> omega

abbrev maintenanceEnd (paidAfter : Nat) := min 30 paidAfter
abbrev commuteEnd : Nat := 30
abbrev workSuccess (days : Nat) (satisfied stable : Bool) :=
  90 ≤ days ∧ satisfied=true ∧ stable=true

--@ 5327 5328 5329 | 就业后生活补助在首薪与三十日取早，通勤普通上限三十日，首薪更早时两窗口有差，九十日安置指标另核 | 无例外豁免，paidAfter为首次领薪前可计完整日，金额限制、安置其余指标另核，不把指标当自动终结
theorem workTimeline (p : Nat) :
    (maintenanceEnd p < commuteEnd ↔ p<30) ∧
    maintenanceEnd p ≤ commuteEnd ∧ ¬workSuccess 30 true true ∧
    workSuccess 90 true true ∧ ¬workSuccess 90 false true := by
  simp [maintenanceEnd, commuteEnd, workSuccess]
  omega

abbrev modificationLimit (years miles : Nat) := years ≤ 2 ∧ miles ≤ 24000
abbrev priorVehicle (afterAnniversary : Bool) (workYears : Nat) :=
  afterAnniversary=true ∧ 2 ≤ workYears

--@ 5331 5332 | 无障碍住房新增生活空间被明列排除，车辆结构改装另核车龄里程，既有改装受七年又一日和累计竞争性就业两年约束 | 对比两种适配资助，固定必要性，无高里程或其他豁免，工作年数在所述七年内
theorem adaptation (m w : Nat) :
    ¬adaptHome true false true ∧ ¬adaptHome true true false ∧
    (modificationLimit 2 m ∧ priorVehicle true w ↔ m ≤ 24000 ∧ 2≤w) ∧
    ¬modificationLimit 3 500 ∧ ¬priorVehicle false 2 := by
  simp [adaptHome, modificationLimit, priorVehicle]

abbrev personalHours (n : Nat) (necessary approved : Bool) :=
  n ≤ 40 ∨ (necessary=true ∧ approved=true)
abbrev supplemental (primary preserved : Bool) := primary=true ∧ preserved=true

--@ 5333 5337 | 每周超四十小时个人协助需必要且获准，作为就业后配套仍须主要康复服务及未销毁个案卷 | 只看加时及就业后附带服务必要条件，已达就业且另有法定需要
theorem supportHours (n : Nat) (a : Bool) :
    (personalHours n true a ∧ ¬personalHours n false a ↔ 40<n ∧ a=true) ∧
    ¬supplemental false true ∧ ¬supplemental true false ∧ supplemental true true := by
  cases a <;> simp [personalHours, supplemental]

abbrev assistDevice (employment assessment : Bool) :=
  employment=true ∨ assessment=true
abbrev technicalSupport (needed qualified licensed : Bool) :=
  needed=true ∧ qualified=true ∧ licensed=true

--@ 5334 5336 | 辅助设备在就业以外另有资格评估用途，康复技术服务仍有职业目标必要性及适用资质门槛 | 两项仅按各自范围测试，不能推断重合设备免除执照
theorem assessmentTools (l : Bool) :
    assistDevice false true ∧ ¬assistDevice false false ∧
    (technicalSupport true true l ↔ l=true) ∧ ¬technicalSupport true false true := by
  simp [assistDevice, technicalSupport]

abbrev startup (months : Nat) (post : Bool) := months ≤ 6 ∧ post=false
abbrev miscellaneous (incidental ranked plan : Bool) :=
  incidental=true ∨ (ranked=true ∧ plan=true)
abbrev purchaseStandards (covered complies : Bool) := covered=true → complies=true

--@ 5335 5341 5342 | 自营开业存货最多六个月且非就业后供给，其他附随资格评估物品可例外不走排序计划，但仍须一般采购合规 | 分别为初始存货与其他物品，未用后者规避存货限制
theorem startupGoods (m : Nat) :
    (startup m false ↔ m≤6) ∧ ¬startup 1 true ∧
    miscellaneous true false false ∧ ¬miscellaneous false true false ∧
    ¬purchaseStandards true false := by
  simp [startup, miscellaneous, purchaseStandards]

abbrev supportedWindow (months : Nat) (special stable agreed : Bool) :=
  months ≤ 18 ∨ (special=true ∧ stable=false ∧ agreed=true)
abbrev schoolTransition (individualized experiences goal : Bool) :=
  individualized=true ∧ experiences=true ∧ goal=true

--@ 5339 5340 | 学生学校过渡可指向支持性就业，原件支持服务超过十八个月的一条路径需特殊情形、未稳定和共同同意，过渡活动要求独立 | 仅固定州规章历史文字，不覆盖后续联邦服务期限，排除转介后就业后路径
theorem studentPlacement (s k g : Bool) :
    (schoolTransition true true true ∧ supportedWindow 19 s k g ↔
      s=true ∧ k=false ∧ g=true) ∧
    supportedWindow 18 false true false ∧ ¬schoolTransition true false true := by
  simp [schoolTransition, supportedWindow]

abbrev eepOpen (onOrAfter : Bool) := onOrAfter=false
abbrev eepContinue (enrolledBefore : Bool) (output attendance weeks : Nat) :=
  enrolledBefore=true ∧ 25≤output ∧ 75≤attendance ∧ 8≤weeks
abbrev extendedChoice (chose needsWipa : Bool) := (chose, chose && needsWipa)

--@ 5346 5348 5349 5350 | 2008年2月1日起州EEP不再收新转介，不妨碍此前参加者续留和另向本地延伸就业提供者转介，WIPA转介还看需要 | 区分州就业支持项目与VR外来源，续留资格另核，不推历史项目今天仍供服务
theorem eepChannels (n : Bool) :
    ¬eepOpen true ∧ eepContinue true 25 75 8 ∧
    extendedChoice true n = (true,n) ∧ extendedChoice false n = (false,false) := by
  simp [eepOpen, eepContinue, extendedChoice]

abbrev eepProvider (approved contract budget : Bool) :=
  approved=true ∧ contract=true ∧ budget=true
abbrev eepAppeal (commissionEligibility employerHours : Bool) :=
  commissionEligibility=true ∧ employerHours=false

--@ 5353 5354 5355 | 连续八周的生产及出勤测试不能代替批准、合同和拨款；委员会续资格决定可诉，提供者工时决定不走该复审 | 产出与月出勤用已核连续期内最低百分比，申诉为书面且仅比较两类单一决定
theorem continuedWork (o a : Nat) :
    (eepContinue true o a 8 ↔ 25≤o ∧ 75≤a) ∧
    ¬eepContinue true 100 100 7 ∧ ¬eepProvider true false true ∧
    eepAppeal true false ∧ ¬eepAppeal false true := by
  simp [eepContinue, eepProvider, eepAppeal]


/- IX. 121 CMR 1.000. Appeals in the refugee resettlement program. -/
abbrev fairOfficer (director appointed prior : Bool) :=
  (director=true ∨ appointed=true) ∧ prior=false
abbrev preclearance (director another : Bool) := director=true ∨ another=true
abbrev boundFindings (same otherLaw : Bool) := same=true ∧ otherLaw=false

--@ 6374 6376 6407 | 主任与指定听证官均受先前参与回避限制，决定不得预审，事实认定对同当事人后续行政程序原则上有拘束力 | 仅同案事实且无法律特别规定，最终行政决定仍可依法司法复核
theorem independentHearing (p e : Bool) :
    (fairOfficer true false p ∧ fairOfficer false true p ∧ boundFindings true e ↔
      p=false ∧ e=false) ∧ preclearance false true ∧ ¬fairOfficer false false false := by
  simp [fairOfficer, boundFindings, preclearance]

abbrev hearingInterpreter (hearingLoss own waiver : Bool) :=
  hearingLoss=true ∧ own=false ∧ waiver=false
abbrev languageInterpreter (insufficient own : Bool) := insufficient=true ∧ own=false
abbrev bilingualGap (insufficient bilingual own : Bool) :=
  insufficient=true ∧ bilingual=false ∧ own=false

--@ 6378 6380 6423 | 有合语种个案经理可使普通服务无需另配口译，不消灭听证英语障碍免费口译路径；听障路径另有自备与知情自愿书面放弃例外 | 英语能力确实阻碍参与，无把两种障碍混同，限机构配备而非自带口译资格
theorem interpretation (b o w : Bool) :
    (languageInterpreter true o ∧ ¬bilingualGap true b o ↔ b=true ∧ o=false) ∧
    (hearingInterpreter true o w ↔ o=false ∧ w=false) ∧
    languageInterpreter true false := by
  cases o <;> simp [languageInterpreter, hearingInterpreter, bilingualGap]

abbrev representative (signed dual waived : Bool) :=
  signed=true ∧ (dual=true → waived=true)
abbrev oathRequired (testifies translates : Bool) := testifies=true ∨ translates=true

--@ 6375 6377 6379 6422 | 一般联系可由他人陪同，听证代表另交签署授权，若兼任口译还须签确认及放弃异议声明，未作证的口译也须宣誓或确认 | 固定听证时已同行，检查最终文件齐备，不把代理授权当成口译放弃
theorem dualCapacity (s w : Bool) :
    (representative s false false ∧ ¬representative s true w ↔ s=true ∧ w=false) ∧
    oathRequired false true ∧ representative true true true := by
  cases s <;> simp [representative, oathRequired]

abbrev allFiles (before during copy : Bool) :=
  before=true ∧ during=true ∧ copy=true
abbrev correctEntry (challenged inaccurate : Bool) := challenged=true ∧ inaccurate=true

--@ 6381 6394 6420 | 听证时准阅不能替代事前机会及合理复制机会，当事人对本人档案提出异议经确认错误须更正 | 更正仅建模已提异议的子集，无排除其他纠正途径；假定合法非特权资料
theorem examination (b c i : Bool) :
    (allFiles b true c ∧ correctEntry true i ↔ b=true ∧ c=true ∧ i=true) ∧
    ¬allFiles false true true ∧ ¬correctEntry true false := by
  simp [allFiles, correctEntry, and_assoc]

abbrev requestNotice (application affecting : Bool) := application=true ∨ affecting=true
abbrev paperwork (asks assistance : Bool) := asks=true → assistance=true
abbrev canChallenge (adverse proposed inaction : Bool) :=
  adverse=true ∨ proposed=true ∨ inaction=true

--@ 6382 6421 6467 | 未作决定也可触发争议入口，初次申请即有听证权书面告知，申请表填写协助受请求触发 | 两章和程序规则合读，具体可受理理由、期限与驳回另核
theorem inaction (asks aided : Bool) :
    canChallenge false false true ∧ requestNotice true false ∧ requestNotice false true ∧
    (¬paperwork asks aided ↔ asks=true ∧ aided=false) := by
  cases asks <;> simp [canChallenge, requestNotice, paperwork]

abbrev rescueTime (notice : Bool) (days : Nat) := days ≤ if notice then 45 else 60
abbrev rcaStay (days : Nat) (automatic computation declined : Bool) :=
  days ≤ 10 ∧ ¬(automatic=true ∧ computation=false) ∧ declined=false
abbrev barredClass (automatic computation : Bool) := automatic=true ∧ computation=false

--@ 6375 6383 6384 6386 | 有正式通知且同日送达机关，现金减停的听证请求第十一至四十五日仍在申诉期却不再满足十日续给，纯自动调额无计算争议另可驳回 | 通知提前恰十日，排除届满、后续变动、放弃等，日差按两期限同起点入模，未处理邮戳与收件冲突
theorem stayWindow (n : Nat) (q : Bool) :
    (rescueTime true n ∧ ¬rcaStay n false false false ↔ 11 ≤ n ∧ n ≤ 45) ∧
    (barredClass true q ↔ ¬rcaStay 5 true q false) ∧ rescueTime false 60 := by
  simp [rescueTime, rcaStay, barredClass]
  omega

abbrev hearingEnd (application : Bool) := if application then 30 else 60
abbrev reasonAccepted (denied late : Bool) := denied=true ∨ late=true

--@ 6383 6385 6403 | 不及时处理申请与有正式通知的拒绝申请分别适用六十与四十五日请求窗口，但无延期时二者均须自听证请求三十日内裁决 | 失办从申请日起，拒绝从通知日起，窗口最后一天当面提交，无豁免、另行延期及停算
theorem twoClocks :
    reasonAccepted false true ∧ reasonAccepted true false ∧
    rescueTime false 60 ∧ ¬rescueTime true 60 ∧
    60 + hearingEnd true = 90 ∧ 45 + hearingEnd true = 75 ∧
    hearingEnd false = 60 := by decide

abbrev suspendDelay (consider requested : Bool) := consider=true ∧ requested=false
abbrev validShift (notified : Bool) := notified=true
abbrev orderedNotice (date time place : Bool) := date=true ∧ time=true ∧ place=true

--@ 6387 6391 6400 | 考虑可能更正且申请人未请求拖延时不能仅以此延期；改期预先通知与续审时间地点通知各有条件 | 限相应程序的必要条件，不把申请人要求解释成当然延期
theorem adjournment (r n : Bool) :
    (suspendDelay true r ∧ validShift n ↔ r=false ∧ n=true) ∧
    ¬orderedNotice true true false ∧ orderedNotice true true true := by
  simp [suspendDelay, validShift, orderedNotice]

abbrev expedited (asked : Bool) (days hours : Nat) :=
  if asked then 48≤hours else 10≤days
abbrev missed (waived : Bool) (elapsed : Nat) (good : Bool) :=
  waived=false ∧ ¬(elapsed ≤ 10 ∧ good=true)
abbrev vacateGround (days : Nat) (written good : Bool) :=
  days≤10 ∧ written=true ∧ good=true

--@ 6390 | 加急自动放弃十日事前邮寄要求但仍须至少四十八小时联系，整日计第2至9日落在两种门槛之间 | 只算申请人通知，同一时间渠道假设，五工作日登记排期及其他人另算
theorem expeditedContact (n : Nat) :
    expedited true n (24*n) ∧ ¬expedited false n (24*n) ↔ 2≤n ∧ n≤9 := by
  simp [expedited]
  omega

--@ 6388 6392 6393 | 书面审理放弃出席与无故缺席有别，错过重排期限后另有自驳回通知起十日书面请求撤销的路径 | 固定首次与再次申请的理由评价分开，撤销属裁量，未将缺席一律视为放弃
theorem secondChance (d : Nat) :
    ¬missed true d false ∧
    (missed false 11 true ∧ vacateGround d true true ↔ d≤10) ∧
    ¬missed false 10 true ∧ ¬vacateGround 10 false true := by
  simp [missed, vacateGround]

abbrev subpoenaTurn (days : Nat) := days≤2
abbrev protectResponse (petition time : Bool) := petition=true ∧ time=false
abbrev cannotExclude (newEvidence adequate : Bool) := newEvidence=true ∧ adequate=true

--@ 6395 6396 | 向机关书面请求传票后两工作日签发，撤销申请来不及回应须延；先前未提交本身在对方有合理回应时间时不是排证理由 | 仅机关签发且已有撤销申请，未判断实体传票及证据可采性
theorem respond (t : Bool) :
    subpoenaTurn 2 ∧ ¬subpoenaTurn 3 ∧
    (protectResponse true t ↔ ¬cannotExclude true t) := by
  simp [subpoenaTurn, protectResponse, cannotExclude]

abbrev grouped (soleRule fact : Bool) := soleRule=true ∧ fact=false
abbrev interimOrder (legality : Bool) := legality=true

--@ 6398 6399 6404 | 纯ORI规章合法性问题且无个案事实争议可合并，听证官无权宣告规章非法，须作中间令且仍须最终书面决定；单一政策适用不当然走合法性路径 | 假设已合法进入听证，无自动调额驳回事由，个案呈述权仍在
theorem groupAndRule (f : Bool) :
    (grouped true f ∧ interimOrder true ↔ f=false) ∧
    grouped true false ∧ ¬interimOrder false ∧ ¬grouped false false := by
  simp [grouped, interimOrder]

abbrev lateGate (reopened stipulated waived : Bool) :=
  reopened=true ∨ stipulated=true ∨ waived=true
abbrev resumed (written : Bool) (notice : Nat) := written=true ∧ notice=10
abbrev medicalRecord (ordered included agencyPays : Bool) :=
  ordered=true → included=true ∧ agencyPays=true

--@ 6397 6401 6402 6404 | 命令中立医学检查须入卷且机关付费，闭幕后新证据的排除可因重开、约定回应程序或放弃回应解除，重开另须十日书面通知 | 结论须有记录基础，不把解除排除等于当然采纳，重开限裁决前
theorem postClose (s w : Bool) :
    (lateGate false s w ↔ s=true ∨ w=true) ∧
    ¬medicalRecord true false true ∧ ¬medicalRecord true true false ∧
    resumed true 10 ∧ ¬resumed false 10 ∧ lateGate true false false := by
  simp [lateGate, medicalRecord, resumed]

abbrev servedDecision (rights party requested interpreter : Bool) :=
  rights=true ∧ party=true ∧ (requested=true → interpreter=true)
abbrev payment (n : Nat) := n≤30
abbrev courtAction (n receipt : Nat) := receipt ≤ n ∧ n ≤ receipt+30

--@ 6405 6406 6408 6409 | 书面决定须告知执行及司法审查权，请求时送口译员；给付30日自决定日起，诉期30日自收件日起，收件迟则两者截止不等 | 仅有应给利益且兼有不服事项，未含复议停期，送达其他主体已完成，不将十日权利告知表述并为给付截止
theorem decisionReceipt (n lag : Nat) (q i : Bool) :
    (courtAction n lag ∧ ¬payment n ↔ lag≤n ∧ n≤lag+30 ∧ 30<n) ∧
    (servedDecision true true q i ↔ q=false ∨ i=true) := by
  cases q <;> simp [courtAction, payment, servedDecision, and_assoc]

abbrev courtFile (filed review copy : Bool) := filed=true → review=true ∧ copy=true
abbrev monthlyPublic (names addresses other : Bool) :=
  names=false ∧ addresses=false ∧ other=false
abbrev administrativeData (needed privateOK : Bool) := needed=true ∧ privateOK=true

--@ 6410 6411 6419 | 司法复核起诉后上诉人可查阅复制证据，与按月公开决定汇编的去识别要求并存；项目管理需同时必要且不侵保密 | 仅申诉人本人、文书及月汇编，另需录音等查阅，排除单独法定披露路径
theorem disclosureLayers (k i : Bool) :
    (courtFile true true k ∧ monthlyPublic false false i ↔ k=true ∧ i=false) ∧
    ¬administrativeData true false ∧ ¬monthlyPublic true false false := by
  simp [courtFile, monthlyPublic, administrativeData]


/- X. Refugee program. Date of Entry and eligibility windows are not filing dates. -/
abbrev byProgram (office contractor other : Bool) :=
  (office=true ∨ contractor=true) ∧ other=false
abbrev rightsDelivery (accessible explained signed : Bool) :=
  accessible=true ∧ explained=true ∧ signed=true

--@ 6414 6417 6418 6424 | 通过承包人管理不撤去针对残障等理由的反歧视要求；当事人签字不能代替解释全部权利义务及正常办公时开放规则 | 限机构与本项目承包人，other 为非项目行为，未裁断歧视主观要件或损害
theorem providerDuties (c e : Bool) :
    (byProgram false c false ∧ rightsDelivery true e true ↔ c=true ∧ e=true) ∧
    byProgram true false false ∧ ¬rightsDelivery false true true := by
  simp [byProgram, rightsDelivery]

abbrev entryDate (domesticAsylum : Bool) (arrival award : Nat) :=
  if domesticAsylum then award else arrival
abbrev docsGate (resident proof category : Bool) :=
  resident=true ∧ proof=true ∧ category=true
abbrev residenceCheck (contradiction incomplete : Bool) :=
  contradiction=true ∨ incomplete=true

--@ 6415 6430 6431 6432 | 本州居住无最低时长且材料完备无冲突通常免额外居住核验；境内主庇护申请人与以难民身份抵达者的资格起点差等于批准滞后 | 两类均具证明，日期为月序号，限主申请人、不含派生身份，住所变化另核
theorem eventDate (arrival lag : Nat) :
    docsGate true true true ∧ ¬docsGate false true true ∧
    ¬residenceCheck false false ∧ residenceCheck false true ∧
    entryDate true arrival (arrival+lag) - entryDate false arrival (arrival+lag) = lag := by
  simp [docsGate, residenceCheck, entryDate]

abbrev accessTime (span month : Nat) (applied otherwise : Bool) :=
  1 ≤ month ∧ month ≤ span ∧ applied=true ∧ otherwise=true
abbrev longServices (month : Nat) (plan : Bool) := 1 ≤ month ∧ month≤60 ∧ plan=true
abbrev priorReview (days : Nat) := 30≤days

--@ 6433 6465 6461 | 入境起算而不随迟申请重置，八月改十二月上限只在第九至十二个资格月且已申请及其他条件齐备时改变时间门，届满前至少三十日复核 | 仅对比2016州规章及2026联邦更正后的起算窗口，固定相应人群，不表示州已付款或特定追补
theorem periodCorrection (month : Nat) (a k : Bool) :
    (accessTime 12 month a k ∧ ¬accessTime 8 month a k ↔
      9≤month ∧ month≤12 ∧ a=true ∧ k=true) ∧
    (accessTime 8 month a k → accessTime 12 month a k) ∧
    longServices 13 true ∧ ¬priorReview 29 := by
  cases a <;> cases k <;> simp [accessTime, longServices, priorReview] <;> omega

abbrev rnVerified (available conflict challenged : Bool) :=
  available=true ∧ conflict=false ∧ challenged=false
abbrev checkAgain (changingFact change questioned : Bool) :=
  if changingFact then change=true else questioned=true

--@ 6425 6429 6464 | 已有安置资料遇矛盾或本人质疑不能仅凭原件核实，稳定资料复验与可变收入变动重核的触发不同 | 老资料固定且来自R&P，身份、入境日期和就业参与不可自证，问复验不问最终资格
theorem repeatVerification (c q : Bool) :
    (¬rnVerified true c q ↔ c=true ∨ q=true) ∧
    (checkAgain true c q ∧ ¬checkAgain false c q ↔ c=true ∧ q=false) := by
  cases c <;> simp [rnVerified, checkAgain]

abbrev reportBy (pendingAward : Bool) := if pendingAward then 1 else 5
abbrev mustRemind (provider : Bool) := provider=true
abbrev overpaidLate (original actual elapsed : Nat) := actual < original ∧ 5<elapsed
abbrev cooperateAudit (selected interview furnish : Bool) :=
  selected=true → interview=true ∧ furnish=true

--@ 6426 6491 6486 | 机构须定期说明变更报告责任；一般五工作日与等候SSI时获奖函一工作日之差在第二至五工作日，逾期可能而非必然形成多付 | 固定正在领现金或医疗援助，比较一般资料与SSI通知，不把迟报当欺诈
theorem awardLetter (d : Nat) :
    (d≤reportBy false ∧ ¬d≤reportBy true ↔ 2≤d ∧ d≤5) ∧
    reportBy true < reportBy false ∧ mustRemind true ∧
    ¬overpaidLate 400 400 6 ∧ overpaidLate 400 350 6 := by
  simp [reportBy, mustRemind, overpaidLate]
  omega

--@ 6427 6495 | 选中质量复核时提供必要信息不能代替本人访谈，不配合影响继续资格 | 限已选中且要求访谈及资料的典型情形，未推未选中即免全部审计资料义务
theorem auditDuties (i f : Bool) :
    (cooperateAudit true i f ↔ i=true ∧ f=true) ∧ ¬cooperateAudit true false true := by
  simp [cooperateAudit]

abbrev interviewTrigger (changed conflict : Bool) := changed=true ∨ conflict=true
abbrev excusedAbsence (byMeeting impossible nextDay : Bool) :=
  byMeeting=true ∨ (impossible=true ∧ nextDay=true)

--@ 6428 6463 | 资料冲突可安排面谈，未到者在会日联系仍可改约，事后补联须有不能事先联系且障碍结束次日联系的条件 | 只核缺席分支，未满足例外只是可能失去资格
theorem missedAppointment (i n : Bool) :
    interviewTrigger false true ∧
    (excusedAbsence false i n ↔ i=true ∧ n=true) ∧ excusedAbsence true false false := by
  simp [interviewTrigger, excusedAbsence]

abbrev alternativeAid (ssi tafdc : Bool) := ssi=true ∨ tafdc=true
abbrev medicalEntry (ssi tafdc medicaid minorProgram : Bool) :=
  ¬alternativeAid ssi tafdc ∧ medicaid=false ∧ minorProgram=false
abbrev reducedLead (ssi tafdc signed : Bool) :=
  ssi=true ∨ tafdc=true ∨ signed=true

--@ 6435 6436 6437 6439 6466 | 已确定SSI或TAFDC资格既排除难民医疗援助，又触发仅免提前通知的例外；仅MassHealth资格也排医疗，单独看不属于上述两项通知例外 | 固定未进无陪伴未成年人项目且无其他通知例外，充分通知仍须按时给，不把申请待决视作已核准
theorem medicalAlternatives (s t m : Bool) :
    (¬medicalEntry s t m false ∧ ¬reducedLead s t false ↔ s=false ∧ t=false ∧ m=true) ∧
    ¬medicalEntry false false false true ∧ reducedLead true false false := by
  cases s <;> cases t <;> simp [medicalEntry, alternativeAid, reducedLead]

abbrev fullStudent (months : Nat) (aligned : Bool) := months<12 ∧ aligned=true
abbrev medicalIndependent (funded time other : Bool) :=
  funded=true ∧ time=true ∧ other=true

--@ 6434 6438 6440 6472 6473 | 对有资金且时间及其他条件合格者，全日制就业培训达十二个月会失现金学生例外，医疗不以参与就业服务、现金资格或该学生测试为前提 | 其余课程条件和个案核验固定，期限差异另核，不推医疗当然获批
theorem medicalSeparation (m : Nat) :
    (medicalIndependent true true true ∧ ¬fullStudent m true ↔ 12≤m) ∧
    fullStudent 11 true ∧ ¬medicalIndependent true false true := by
  simp [medicalIndependent, fullStudent]

abbrev initialProvider (inArea requested consulted approved : Bool) :=
  inArea=true ∧ ¬(requested=true ∧ consulted=true ∧ approved=true)
abbrev identityReview (initialAgency : Bool) := initialAgency=false
abbrev useOriginal (canCopy returned copied : Bool) :=
  returned=true ∧ (canCopy=true → copied=true)

--@ 6454 6455 6458 6459 | 原安置机构在区内继续担任个案机构时有身份核验例外，因更方便经协商获准改派的其他机构不承继；可复制时仍允申请人保留原件 | 初始资格核定，原机构已请求且两机构协商，改派者非原R&P，不排其他证明
theorem reassignment (a : Bool) :
    (initialProvider true true true a ↔ a=false) ∧
    ¬identityReview true ∧ identityReview false ∧
    ¬useOriginal true false true ∧ useOriginal true true true := by
  simp [initialProvider, identityReview, useOriginal]

abbrev validFiling (signed dated : Bool) := signed=true ∧ dated=true
abbrev applicationTiming (first evidence decision : Nat) :=
  first≤5 ∧ decision≤evidence+5 ∧ evidence≤decision
abbrev decided (withdrawn facts : Bool) := withdrawn=false ∧ facts=true

--@ 6456 6457 6460 | 签名注明日期即提出申请，不因表面不合格拒收；首次联系后五日完成与收齐材料后五工作日书面决定不能合并为一次五日 | first 是首次联系到办妥的日数，evidence 和 decision 为工作日序号，非自愿撤回且事实齐全，应立即发决定通知
theorem distinctDeadlines (n : Nat) :
    validFiling true true ∧ ¬validFiling true false ∧ decided false true ∧
    applicationTiming 5 n (n+5) ∧ (5<n+5 ↔ 0<n) := by
  simp [validFiling, decided, applicationTiming]

abbrev indivisible (missing refusal cannotDetermine : Bool) :=
  (missing=true ∨ refusal=true) ∧ cannotDetermine=true
abbrev reconsider (onlyMissing : Bool) (days : Nat) := onlyMissing=true ∧ days≤30
abbrev retroactive (supplied : Bool) (days : Nat) := supplied=true ∧ days≤30

--@ 6425 6449 6462 | 申报单元一人不交材料导致家庭财务资格无法确定，整个受助单元不合格；仅缺件而三十日内补全须重审，不等于必追溯批准 | 初申请，拒绝与通知同日，重核义务与追溯酌权分列
theorem documentsCure (d : Nat) (r : Bool) :
    (indivisible false r true ∧ reconsider true d ↔ r=true ∧ d≤30) ∧
    ¬reconsider false 2 ∧ retroactive true 30 ∧ ¬retroactive true 31 := by
  simp [indivisible, reconsider, retroactive]

abbrev firstPay (day : Nat) := if day<15 then 15 else 1
abbrev completePay (verified : Nat) := verified≤14

--@ 6453 6461 | 现金每月两期，初申请在一日至十四日时下一期为十五日，十五日起下一期为下月一日，证明另限十四工作日 | following 取严格后继日，资格已在申请日成立，无节假日调整和补件重审
theorem semimonthly (d : Nat) :
    (firstPay d=1 ↔ 15≤d) ∧ firstPay 14=15 ∧
    completePay 14 ∧ ¬completePay 15 := by
  simp [firstPay, completePay]

abbrev oneOrTwo (married : Bool) : Nat := if married then 531 else 428+428
abbrev difference (standard income : Nat) := standard-income
abbrev summaryVerdict (standard income : Nat) : Option Bool :=
  if income<standard then some true else if standard<income then some false else none

--@ 6441 6450 | 摘要的低于及高于分支只在收入等于标准时留空，步骤七把零额及负差明确判为不合格 | 金额为非负整数，差额截零仅表示可付部分，先完成规定顺序扣除
theorem equalityClosed (s i : Nat) :
    (summaryVerdict s i = none ↔ i=s) ∧
    (0 < difference s i ↔ i<s) ∧ (difference s i = 0 ↔ s≤i) := by
  unfold summaryVerdict difference
  split <;> simp <;> omega

--@ 6442 6451 | 同住且无子女两名成年人无收入时，未婚各为独立受助单元与结婚合并单元的金额上限差325美元 | 仅原规章月度表，两人其余资格均满足，不使用现行支付额假设
theorem marriageUnit : oneOrTwo false - oneOrTwo true = 325 ∧ oneOrTwo true=531 := by decide

abbrev marriedNet (income : Nat) := difference 428 (income-428)

--@ 6443 6450 6451 | 一名合格与一名仅入申报单元的同住配偶按一步单人标准先扣再求给付，第二配偶收入不超过428美元时上限不变，856起无正额 | 原表整美元，合格者无收入，另一人为计入的非劳动收入，步骤六负额按表中给付上限处理
theorem spouseIncome (n : Nat) :
    (marriedNet n = 428 ↔ n≤428) ∧ (marriedNet n=0 ↔ 856≤n) := by
  unfold marriedNet difference
  omega

abbrev minCare (underTwo : Bool) (cost : Nat) := min cost (if underTwo then 200 else 175)
abbrev travel (cost : Nat) := min cost 150

--@ 6447 | 全职照护费扣除在实际成本超过175时才随二岁分界变化，差不超过25，交通费用另封顶150 | 单名被扶养儿童，必要照护、无报销且交通最廉及证明均满足，未用OCR缺损的三分之一行
theorem careDeduction (n : Nat) :
    (minCare true n = minCare false n ↔ n≤175) ∧
    minCare true n - minCare false n ≤ 25 ∧ travel n ≤ 150 := by
  simp [minCare, travel]
  omega

abbrev valuedRent (heated : Bool) := if heated then 12630 else 10200
abbrev benefitWithHousing (heated : Bool) := difference 42800 (valuedRent heated)
abbrev excludedNutrition (freeMeals : Bool) (amount : Nat) := if freeMeals then 0 else amount

--@ 6445 6446 6450 6451 6452 | 一人仅获全额免费住所时，计价由不供暖改为供暖使月应计差额减少2430美分，法定学校餐给付不并入 | 原表版本，无其他豁免及收入，学校餐只是排除项，不把一般免费食物等同学校餐
theorem inKind (meal : Nat) :
    benefitWithHousing false - benefitWithHousing true = 2430 ∧
    benefitWithHousing true + excludedNutrition true meal = 30170 := by
  simp [benefitWithHousing, excludedNutrition, difference, valuedRent]

abbrev thousandths (weeklyAverage : Nat) := weeklyAverage*4333
abbrev fourWeekShortcut (weeklyAverage : Nat) := weeklyAverage*4000

--@ 6444 6448 | 连续四周周均工资换月数4.333与误用4的算法仅在零周均时一致，精确差为周均的0.333 | 原规章完整四周、稳定整数周均，结果放大千倍，未引入未规定的舍入
theorem weeklyPay (n : Nat) :
    (thousandths n = fourWeekShortcut n ↔ n=0) ∧
    thousandths n - fourWeekShortcut n = 333*n := by
  unfold thousandths fourWeekShortcut
  omega


/- XI. Employment obligations, appeal safeguards and checks. -/
abbrev officialMail (post delivered : Nat) := post≤45 ∨ delivered≤45
abbrev timelyStay (posted delivered : Nat) (expiry fact : Bool) :=
  (posted≤10 ∨ delivered≤10) ∧ ¬(expiry=true ∧ fact=false)

--@ 6468 6469 6465 | 正式通知后第九日寄至个案机构、第十二日收件仍过邮戳测试，纯时间届满且无日期争议则续付例外阻却，入境日期争议另交USCIS | 仅时效门槛，事实争议限定非入境日期，受理日按实际收件，排除其他续给例外
theorem mailingDate (f : Bool) :
    officialMail 9 12 ∧
    (timelyStay 9 12 true f ↔ f=true) ∧
    ¬timelyStay 12 12 false false ∧ officialMail 12 12 := by
  simp [officialMail, timelyStay]

abbrev languageTraining (hours : Nat) (concurrent planned funded : Bool) :=
  20≤hours ∧ hours≤30 ∧ concurrent=true ∧ planned=true ∧ funded=true
abbrev alternativeProvider (participant available : Bool) :=
  participant=true ∧ available=false

--@ 6470 6471 6475 6476 | 计划中英语培训不能用先后安排替代同期要求，非豁免参加者每周20至30小时，无签约方仍须转其他提供者 | 小时为全部批准服务，资格及资金齐，含计划节点，非指单一英语班最低课时
theorem concurrentTraining (h : Nat) (p : Bool) :
    (languageTraining h p true true ↔ 20≤h ∧ h≤30 ∧ p=true) ∧
    ¬languageTraining 25 false true true ∧ alternativeProvider true false := by
  simp [languageTraining, alternativeProvider]

abbrev retentionBonus (funds early retained : Bool) :=
  funds=true ∧ early=true ∧ retained=true
abbrev offerScreen (pays safe planned : Bool) := pays=true ∧ safe=true ∧ planned=true
abbrev goodCause (discriminates : Bool) (daily weekly : Nat) :=
  discriminates=true ∨ 8<daily ∨ 40<weekly
abbrev refusalBreach (offer : Prop) (refused : Bool) (cause : Prop) :=
  offer ∧ refused=true ∧ ¬cause

--@ 6416 6478 6479 | 日超八小时或周超四十小时或查明雇主歧视可分别排除无故拒绝合宜岗位，八小时且四十小时不触发超时理由 | 证据及其余岗位条件齐备，无其他正当理由，未把给付不合规当一般劳动法违法判定
theorem refusalCause (d w : Nat) (r : Bool) :
    (refusalBreach (offerScreen true true true) true (goodCause r d w) ↔
      r=false ∧ d≤8 ∧ w≤40) ∧ ¬goodCause false 8 40 ∧
    goodCause true 8 40 ∧ goodCause false 9 36 ∧ goodCause false 7 42 := by
  cases r <;> simp [refusalBreach, offerScreen, goodCause]

abbrev planBonus (funded eligible time : Bool) :=
  funded=true ∧ eligible=true ∧ time=true

--@ 6472 6474 | 早就业留任奖励除激励目标外还受资金、时间资格和其他条件限制，已早就业及持续参与不推出必给 | 仅抽取门槛，不添加任职日数或金额
theorem optionalBonus (e t f : Bool) :
    (retentionBonus f true true ∧ planBonus f e t ↔ f=true ∧ e=true ∧ t=true) ∧
    ¬retentionBonus true true false := by
  simp [retentionBonus, planBonus]

abbrev remedied (withdrawn signed revisions : Bool) :=
  withdrawn=true ∨ (signed=true ∧ revisions=true)
abbrev sanctionMinimum (medical second : Bool) :=
  if medical then 0 else if second then 2 else 1
abbrev translatedRules (english preferred : Bool) := english=true ∧ preferred=true

--@ 6480 6481 6482 | 和解可由撤回认定或签署纠正并接受修订完成，失败时同人同类无故辞职拒工第二次最低两月，医疗不适用，参与程序须备英文及本人语文 | 纠正与修订合规，第二次限明列类型，零表示本款无医疗制裁，不是医疗资格结论
theorem reconciliation (w s r : Bool) :
    (¬remedied w s r ↔ w=false ∧ (s=false ∨ r=false)) ∧
    sanctionMinimum false true=2 ∧ sanctionMinimum false false=1 ∧
    sanctionMinimum true true=0 ∧ ¬translatedRules true false := by
  cases w <;> cases s <;> simp [remedied, sanctionMinimum, translatedRules]

abbrev complaintReview (oral written unsatisfied asks : Bool) :=
  (oral=true ∨ written=true) ∧ unsatisfied=true ∧ asks=true
abbrev reply (specific responded prompt confidential : Bool) :=
  responded=true ∧ (if specific then confidential=true else prompt=true)

--@ 6483 6484 6485 | 辅助程序若只接受书面投诉，恰在仅口头且对机构答复不满并请求复核时漏转ORI；个案查询须依保密要求回复 | 限适格MRRP事项，基层答复不满须先由主管答复，个案与一般查询仅比明列条件，不及正式听证
theorem inquiry (o w u a : Bool) :
    (complaintReview o w u a ∧ ¬complaintReview false w u a ↔
     o=true ∧ w=false ∧ u=true ∧ a=true) ∧
    ¬reply true true true false ∧ reply false true true false ∧
    ¬reply true false false true := by
  cases o <;> cases w <;> cases u <;> cases a <;> decide

abbrev refund (paid due : Nat) := paid-due
abbrev makeWhole (paid due : Nat) := due-paid
abbrev referralDuty (over : Nat) (intent : Bool) := 0<over ∧ intent=true
abbrev optionalOffset (both known : Bool) := both=true ∧ known=true

--@ 6486 6487 6490 | 单笔付款不能同时多付且少付，跨笔两额能及时确定才可抵销，转特别调查还须有理由相信多付直接源于故意欺骗 | 法律原因独立于金额，同一受助单元，未认定刑事责任
theorem recoveryReferral (p d : Nat) (k : Bool) :
    ¬(0<refund p d ∧ 0<makeWhole p d) ∧
    (referralDuty (refund p d) k ↔ d<p ∧ k=true) ∧
    optionalOffset true true ∧ ¬optionalOffset true false := by
  simp [refund, makeWhole, referralDuty, optionalOffset]
  omega

abbrev protectedBalance (gross payment deduct standard : Nat) :=
  deduct ≤ payment ∧ 9*standard ≤ 10*(gross+(payment-deduct))
abbrev priorPayment (original cut : Nat) :=
  (original-cut, original, decide (0<original))

--@ 6488 6451 | 追回额压至零实付时，若其他总收入足以保九成标准则可过留存测试，资格重核仍用扣前给付且视为继续领取 | 仅非零原给付和追回上限，单人原表428美元，金额为美分，不把九成保障解释为必须扣足
theorem noCheck (g p : Nat) (h : 0<p) :
    (protectedBalance g p p 42800 ↔ 38520≤g) ∧
    priorPayment p p = (0,p,true) := by
  simp [protectedBalance, priorPayment, h]
  omega

abbrev replacement (doubt lost returned corrected : Bool) (days : Nat) :=
  doubt=false ∧ ((lost=true ∧ 4≤days) ∨ (returned=true ∧ corrected=true))
abbrev beforeReissue (cashed stopped signed : Bool) :=
  if cashed then signed=true else stopped=true

--@ 6492 6493 6494 | 未退回的遗失票按含出票日四日起核准，退回且纠正寄送障碍是另一分支，已兑付时须签否认背书而非只申请止付 | 假设已按规定请求且无疑点，计数从出票日为第一日，未含窃取报警
theorem checkReplacement (n : Nat) (s : Bool) :
    (replacement false true false false n ↔ 4≤n) ∧
    replacement false false true true 1 ∧ ¬replacement true true false false 5 ∧
    (beforeReissue true true s ↔ s=true) ∧ beforeReissue false true false := by
  simp [replacement, beforeReissue]


/- XII. Classification and privacy. July 12, 2013 is represented by a
   parameter on a serial-day axis. No actual registry data used. -/
abbrev webCandidate (level : Nat) := level=2 ∨ level=3
abbrev standalone (level finalDay cutoff : Nat) :=
  webCandidate level ∧ ¬(level=2 ∧ finalDay<cutoff)
abbrev website (level finalDay cutoff : Nat) :=
  (level=2 ∧ cutoff<finalDay) ∨ level=3
abbrev judicialLimit (level finalDay cutoff : Nat) :=
  ¬(level=2 ∧ finalDay≤cutoff)

--@ 21162 16081 16105 | 仅把 §1.27 的 prior to 排除条件接在公网上网范围后，比联读 §1.03 的 after 多出且仅多出界日当天最终定为二级者，反向遗漏为空 | 界日2013年7月12日，未随后改级，非在押，个人合格字段，比较候选排除而非实际公开或司法错误
theorem internetBoundary (level finalDay cutoff : Nat) :
    (standalone level finalDay cutoff ∧ ¬website level finalDay cutoff ↔
      level=2 ∧ finalDay=cutoff) ∧
    (website level finalDay cutoff → standalone level finalDay cutoff) ∧
    (standalone level finalDay cutoff ∧ judicialLimit level finalDay cutoff ↔
      website level finalDay cutoff) := by
  unfold standalone website judicialLimit webCandidate
  omega

abbrev afterMotion (initial cutoff : Nat) (motion raised : Bool) :=
  if motion && raised then website 3 initial cutoff else website 2 initial cutoff
abbrev mereReview (initial cutoff : Nat) (motion : Bool) :=
  motion=true ∨ website 2 initial cutoff

--@ 16081 16105 16110 | 对界日以前或当日二级者，委员会提请升为三级遭拒不改变网站判断，若把提请即当重新分类则恰在这一组合误放 | 限Moe及Doe No.326573型的同级维持，已假定最终判决，官网范围独立于查询式渠道
theorem failedUpgrade (d c : Nat) (m g : Bool) :
    (mereReview d c m ∧ ¬afterMotion d c m g ↔ d≤c ∧ m=true ∧ g=false) ∧
    (afterMotion d c true false ↔ website 2 d c) := by
  cases m <;> cases g <;> simp [mereReview, afterMotion, website] <;> omega

abbrev officialQuery (level age : Nat) (protection written : Bool) :=
  webCandidate level ∧ 18≤age ∧ protection=true ∧ written=true
abbrev stationQuery (age : Nat) (protection present identified signed : Bool) :=
  18≤age ∧ protection=true ∧ present=true ∧ identified=true ∧ signed=true

--@ 21169 21170 16106 16081 | 界日二级非在押人员不属公开网站范围，年满十八的适格保护性书面查询另有路径，在警署查询还有到场证件及签名要求 | 合法指名请求、资料可用且非受害人身份字段，未把受限电子门户视为无条件公开
theorem portalNotWebsite (cutoff age : Nat) :
    (officialQuery 2 age true true ∧ ¬website 2 cutoff cutoff ↔ 18≤age) ∧
    ¬stationQuery 18 true false true true ∧ stationQuery 18 true true true true ∧
    ¬officialQuery 1 age true true := by
  simp [officialQuery, webCandidate, website, stationQuery]

abbrev webNear (days : Nat) := days≤7
abbrev portalNear (days year : Nat) := days≤year

--@ 16105 16106 | 预期释放前七日的官网排除与一年内的定向电子查询条件有差，差异窗口恰为八日至一年 | 已最终定为三级且其他条件满足，year 是对应周年精确天数，未按固定365日硬算，不推许可等于发布
theorem releaseWindowGap (d y : Nat) (h : 7≤y) :
    (portalNear d y ∧ ¬webNear d ↔ 8≤d ∧ d≤y) ∧
    (webNear d → portalNear d y) := by
  unfold webNear portalNear
  omega

abbrev prohibitedUse (crime discrimination harassmentUse : Bool) :=
  crime=true ∨ discrimination=true ∨ harassmentUse=true
abbrev employeeShield (publicEmployee lawfulActivity good : Bool) :=
  publicEmployee=true ∧ lawfulActivity=true ∧ good=true
abbrev warningReport (inquiry websitePosted : Bool) :=
  inquiry=true ∨ websitePosted=true

--@ 21174 21175 21169 16105 | 定向报告与网页均要警示，公职人员善意履职披露的免责不授予查询者利用数据针对登记人犯罪、非法歧视或骚扰的权限 | 删除受害人信息等限制仍在，分别判断发布者和使用者，只核法条分支
theorem downstreamUse (d h : Bool) :
    warningReport true false ∧ warningReport false true ∧
    (employeeShield true true true ∧ prohibitedUse false d h ↔ d=true ∨ h=true) ∧
    ¬employeeShield false true true ∧ prohibitedUse true false false := by
  simp [warningReport, employeeShield, prohibitedUse]

abbrev annualNotification (third predator home work student : Bool) :=
  (third,third && predator,third && (home || work || student))

--@ 16107 21171 | 三级社区主动告知有年度、特定身份每九十日及地址变动或入学事件三类，普通二级的可查性不触发该三级路径 | 只计触发类型不算合并后的发送次数，home含次要地址，未评额外裁量通知
theorem notificationKinds (p w : Bool) :
    annualNotification true p false w false=(true,p,w) ∧
    annualNotification false false true true true=(false,false,false) ∧
    annualNotification true true false false true=(true,true,true) := by
  simp [annualNotification]

abbrev literalThreshold (grade : Nat) := 1≤grade
abbrev governingThreshold (grade : Nat) := 2≤grade
abbrev subsidiaryThreshold (fact : Nat) := 1≤fact

--@ 21172 16081 16092 | 原始最终分级文义优势证据与判例后清楚且有说服力标准差异只在较低标准达标而较高未达标，辅助事实仍可按前者 | 新审理且证明标准有序，非量化概率，区分SJC判例与未同步法条，不处理旧终局重开
theorem dueProcess (grade fact : Nat) :
    (literalThreshold grade ∧ ¬governingThreshold grade ↔ grade=1) ∧
    (governingThreshold grade → literalThreshold grade) ∧
    (subsidiaryThreshold fact ∧ ¬governingThreshold grade ↔ 1≤fact ∧ grade≤1) := by
  unfold literalThreshold governingThreshold subsidiaryThreshold
  omega

abbrev publicInterest (risk danger safety explicitFinding : Bool) :=
  risk=true ∧ danger=true ∧ safety=true ∧ explicitFinding=true
abbrev levelChange (recommended finalLevel : Nat) :=
  1 ≤ recommended ∧ recommended ≤ 3 ∧ 1 ≤ finalLevel ∧ finalLevel ≤ 3

--@ 21171 16092 16098 | 二级路径仅有中度再犯风险和危险性不足，拟上网时还须明确认定互联网公开服务于公共安全，听证官不受建议级别约束 | 仅Doe No.496501后新审理且拟公开，三项均按更高证明标准分别评价，只测试必要条件与权限范围，不导出特定最终等级
theorem levelTwo (r d s f : Bool) :
    (r=true ∧ d=true ∧ ¬publicInterest r d s f ↔
      r=true ∧ d=true ∧ (s=false ∨ f=false)) ∧
    levelChange 2 1 ∧ levelChange 2 2 ∧ levelChange 2 3 ∧ ¬levelChange 2 4 := by
  cases r <;> cases d <;> cases s <;> cases f <;> decide

abbrev priorPolicy (inconsistent : Bool) := inconsistent=false
abbrev savedClassification (recommended final : Bool) :=
  (recommended=true ∧ final=false) ∨ final=true
abbrev screening (register : Bool) := (register, !register)

--@ 16079 16080 16084 | 规章切换取消相抵旧政策，不因此撤销已出最终分类或尚未最终分类者的建议，另经认定无登记义务须停传播 | 仅看规章版本保留，不越过判决、另行撤销或后续个案改变
theorem preservedDecisions (f : Bool) :
    ¬priorPolicy true ∧ savedClassification true f ∧ savedClassification false true ∧
    screening false=(false,true) ∧ screening true=(true,false) := by
  cases f <;> decide

abbrev workConnection (run total : Nat) := 14<run ∨ 30<total
abbrev secondary (yearDays monthDays : Nat) (routine : Bool) :=
  14≤yearDays ∨ (routine=true ∧ 4≤monthDays)

--@ 21161 16081 | 工作联系的连续十四日与年度累计三十日均为严格超过，次住址年度十四日含当日，规律月住四日可单独足够 | 非主住所且非永久地址、独立短期工作段，回到纯定义而非完整登记触发，不区分有薪无薪
theorem durationWords (n : Nat) :
    (secondary n 0 false ∧ ¬workConnection n n ↔ n=14) ∧
    secondary 4 4 true ∧ ¬workConnection 14 30 ∧ workConnection 14 31 := by
  simp [secondary, workConnection]
  omega

abbrev canReport (agency hasResponsibility excluded : Bool) :=
  agency=true ∧ hasResponsibility=true ∧ excluded=false
abbrev requestDeadline (follow : Bool) := if follow then 10 else 15
abbrev riskReferral (known compromised : Bool) := known=true ∧ compromised=false

--@ 21161 16112 21176 | 适格机关应请求交相关资料初次十五工作日、补充十工作日；警方主动转送再犯风险资料另有妨碍在侦案件禁止条款 | 不是以主动转送例外推翻被请求职责，普通州行政司法机关不含公设辩护委员会，限定不同事件
theorem riskSources (d : Nat) (i : Bool) :
    (d≤requestDeadline false ∧ ¬d≤requestDeadline true ↔ 11≤d ∧ d≤15) ∧
    ¬canReport true true true ∧ canReport true true false ∧
    (riskReferral true i ↔ i=false) := by
  simp [requestDeadline, canReport, riskReferral]
  omega

abbrev receivedData (custody ack : Nat) := custody≤5 ∧ ack≤10
abbrev levelRoute (level : Nat) := if level=2 ∨ level=3 then true else false
abbrev releasedInPerson (level elapsed : Nat) (sameAddress : Bool) :=
  levelRoute level=true ∧ sameAddress=false ∧ elapsed≤2

--@ 21163 21164 21165 16083 | 监管机关收押传数据五日、收到确认书后转送十日；释放时二三级相关地址有变才有该两日亲到路径，年度亲到路径不能套普通邮寄 | 专限普通在押释放和年度核验两个节点，排除无家可归及特殊身份，未合并释放前后动作
theorem registrySchedule (d : Nat) (same : Bool) :
    receivedData 5 10 ∧ ¬receivedData 6 9 ∧
    (releasedInPerson 3 d same ↔ same=false ∧ d≤2) ∧ releasedInPerson 2 2 false ∧
    ¬releasedInPerson 2 1 true ∧ ¬releasedInPerson 1 1 false ∧ levelRoute 1=false := by
  simp [receivedData, levelRoute, releasedInPerson]

abbrev standardEnd (conviction release : Nat) := max conviction release + 20
abbrev factorStart (committed : Bool) (conviction release : Nat) :=
  if committed then release else conviction

--@ 21167 16111 | 普通二十年登记期以判决与全部羁押监管终结较迟日起，因性犯罪羁押者因素29社区时间却自最近释放起算，监管晚结束可使两起点不同 | 年度周年刻度，排除终身、提前终止及其他特殊程序；只取因素起点不推分值或实际风险
theorem separateOrigins (c r s : Nat) (h : c≤r) :
    standardEnd c (r+s) = factorStart true c r + s + 20 ∧
    (standardEnd c (r+s) = factorStart true c r + 20 ↔ s=0) ∧
    factorStart false c r = c := by
  simp [standardEnd, factorStart]
  omega

abbrev feeCollectible (active waivedHearing exhausted lost hardshipGranted : Bool) :=
  active=true ∧ (waivedHearing=true ∨ (exhausted=true ∧ lost=true)) ∧ hardshipGranted=false
abbrev remissionRequest (form atRegistration : Bool) := form=true ∧ atRegistration=true

--@ 21177 16104 | 七十五美元年费先过放弃听证或穷尽救济败诉门槛，申请困难豁免须规定表且随登记提出，准予期内不收 | 仍负登记义务且付款节点已到，困难裁量已决定，未推申请等于批准
theorem feeStage (w e k : Bool) :
    (feeCollectible true w e true k ↔ (w=true ∨ e=true) ∧ k=false) ∧
    ¬feeCollectible true false true false false ∧
    ¬remissionRequest true false ∧ remissionRequest true true := by
  simp [feeCollectible, remissionRequest]


/- XIII. Ordinary non-provisional hearing and review. Separate calendar
   days, business days, and event order. Positive lags are supplied using
   the governing computation rule, not a holiday calendar. -/
abbrev documentTime (elapsed : Nat) (written extended : Bool) (extra : Nat) :=
  elapsed ≤ 30 + if written && extended then extra else 0
abbrev hearingWaiver (elapsed : Nat) (form : Bool) :=
  ¬(form=true ∧ elapsed≤20)

--@ 16085 16086 21172 | 相同逝日数，材料仍可按时而听证申请已逾期的普通窗口恰为第21至30日，书面申请获准延长材料期不延长听证申请期 | 前后两次分别自收件起算，表格齐备不撤回，有合理事由且延长期已确定，不推实际程序失权
theorem separateNotices (d e : Nat) :
    (documentTime d true false e ∧ hearingWaiver d true ↔ 21≤d ∧ d≤30) ∧
    (documentTime d true true e ∧ hearingWaiver d true ↔ 21≤d ∧ d≤30+e) ∧
    hearingWaiver 19 false ∧ ¬documentTime 31 true false 5 := by
  simp [documentTime, hearingWaiver]
  omega

abbrev nonlawyer (juvenileAtNotice : Bool) (calendar business : Nat) :=
  juvenileAtNotice=false ∧ 10≤calendar ∧ 10≤business
abbrev counselAppointment (minor retained indigent : Bool) :=
  retained=false ∧ (minor=true ∨ indigent=true)

--@ 16081 16087 | 同日提交非律师出庭通知与授权，成年案件只计十个日历日会多放行工作日未满十日者；获通知时未成年者须有律师 | 授权签署日期和关系齐，未成年且未自聘可获指派，不以成年贫困认定替代
theorem representationClock (c b : Nat) (i : Bool) :
    (10≤c ∧ ¬nonlawyer false c b ↔ 10≤c ∧ b<10) ∧
    ¬nonlawyer true c b ∧ counselAppointment true false i ∧
    (counselAppointment false false i ↔ i=true) := by
  simp [nonlawyer, counselAppointment]
  omega

abbrev originalService (lead : Nat) (file : Bool) := 30≤lead ∧ file=true
abbrev discovery (board other lists : Nat) :=
  10≤board ∧ 10≤other ∧ 10≤lists
abbrev supplement (lead : Nat) (cause allowed : Bool) :=
  5≤lead ∧ cause=true ∧ allowed=true

--@ 16088 16095 | 首次通知至少提前三十日并同时给档案，此后双方拟出示材料及证人名单通常均提前十日，最后五至九日只可能走有正当理由获准增改名单路径 | 普通首次听证，双方同日提交，原始名单按期，比较同一提前量，保密遮蔽及专家材料另计
theorem laterLists (n : Nat) :
    originalService 30 true ∧ ¬originalService 30 false ∧
    (supplement n true true ∧ ¬discovery n n n ↔ 5≤n ∧ n<10) ∧
    ¬supplement 5 true false ∧ ¬supplement 5 false true := by
  simp [originalService, discovery, supplement]

abbrev priorChange (workLead : Nat) (aff doc : Bool) :=
  3≤workLead ∧ aff=true ∧ doc=true
abbrev absenceCure (calendarLag : Nat) (aff doc cause : Bool) :=
  calendarLag≤10 ∧ aff=true ∧ doc=true ∧ cause=true
abbrev shortenedNotice (priorGranted cured : Bool) :=
  priorGranted=true ∨ cured=true

--@ 16089 16090 16088 | 事前三工作日改期书面申请与缺席闭会后十日正当理由书面申请均须宣誓书与佐证，获准后再通知可短于通常三十日 | 前门仅受理时点和附件，后门正当理由认定已给定，排除律师冲突证人缺席及在押特别考量
theorem reschedule (w d : Nat) (a k : Bool) :
    ((priorChange w a k ∧ absenceCure d a k true) ↔
      3≤w ∧ d≤10 ∧ a=true ∧ k=true) ∧
    ¬absenceCure 10 true true false ∧
    ¬originalService 29 true ∧ shortenedNotice true false ∧
    shortenedNotice false true ∧ ¬shortenedNotice false false := by
  simp [priorChange, absenceCure, originalService, shortenedNotice]
  grind

abbrev privateSubmission (live juvenileReview internalProcedure : Bool) :=
  live=true ∧ juvenileReview=false ∧ internalProcedure=false
abbrev additionalWriting (allowed copied response : Bool) :=
  allowed=true ∧ copied=true ∧ response=true

--@ 16091 16096 | 自申请听证至终局的单方接触限制排除特定少年建议复核及纯内部程序讨论；准许庭后书证仍应立即给各方副本并给对方书面回应期 | 限向参与决定人员提交争议内容，已准许并纳入庭后证据，未将内部例外视作实质通信许可
theorem writtenResponse (j p c r : Bool) :
    (¬privateSubmission true j p ↔ j=true ∨ p=true) ∧
    (¬additionalWriting true c r ↔ c=false ∨ r=false) ∧
    ¬privateSubmission false false false := by
  cases j <;> cases p <;> cases c <;> cases r <;> decide

abbrev motionFiled (lead : Nat) (served : Bool) := 10≤lead ∧ served=true
abbrev subpoenaFiled (workLead : Nat) (writing : Bool) := 21≤workLead ∧ writing=true
abbrev witnessTimely (days : Nat) := 10≤days

--@ 16093 16094 16095 | 同日向委员会申请传票、提交一般书面动议及完整证人名单，传票按时则后二者的时间亦合格，逆向差恰为提前至少十日历日却不足二十一工作日 | 书面、内容及同步送达满足，非改期、复议、庭中动议，不推签发或必准传唤
theorem subpoenaLag (c b : Nat) (h : b≤c) :
    (subpoenaFiled b true → motionFiled c true ∧ witnessTimely c) ∧
    (motionFiled c true ∧ witnessTimely c ∧ ¬subpoenaFiled b true ↔
     10≤c ∧ b≤20) ∧ ¬motionFiled 15 false := by
  simp [motionFiled, subpoenaFiled, witnessTimely]
  omega

abbrev factualUse (offered privileged excluded reliable : Bool) :=
  offered=true ∧ privileged=false ∧ excluded=false ∧ reliable=true
abbrev markedOnly (offered excluded : Bool) := offered=true ∧ excluded=true
abbrev freeCopy (indigent requested : Bool) := indigent=true ∧ requested=true

--@ 16096 16097 16100 | 听证官排除的已出示材料仍须入卷作识别之用，但不得用作认定依据；书面申请的贫困当事人可免费得誊本 | 仅庭审通常材料，未纳入事先涂除的保密数据，特权不失效，可信性已评，卷宗不公开
theorem recordNotProof (e f i : Bool) :
    (markedOnly true e ∧ ¬factualUse true false e true ↔ e=true) ∧
    ¬factualUse true true false true ∧
    (freeCopy i f ↔ i=true ∧ f=true) ∧ ¬freeCopy true false := by
  simp [markedOnly, factualUse, freeCopy]

abbrev reliefDuties (findings ended police fbi : Bool) :=
  findings=true ∧ ended=true ∧ police=true ∧ fbi=true
abbrev registerDuties (obligations police fbi : Bool) (lag : Nat) :=
  obligations=true ∧ police=true ∧ fbi=true ∧ lag≤3

--@ 16098 16101 16103 | 终局解除登记须有书面理由、迅速停传播并通知各适格警署和联邦调查局；终局有义务分级应说明义务并在三工作日内传送给这些机关 | 仅核两分支附加义务，普通终局书面决定和有效送达固定，解除后未把迅速等同三日
theorem decisionEffects (p f : Bool) (d : Nat) :
    (reliefDuties true true p f ∧ ¬registerDuties true p f d ↔
      p=true ∧ f=true ∧ 3<d) ∧
    ¬reliefDuties true false true true ∧ ¬registerDuties false true true 2 := by
  cases p <;> cases f <;> simp [reliefDuties, registerDuties]

abbrev classificationReconsider (openTime error overlooked change : Bool) :=
  openTime=true ∧ (error=true ∨ overlooked=true ∨ change=true)
abbrev inherent (ordinary injustice listed : Bool) :=
  ordinary=false ∧ injustice=true ∧ listed=true
abbrev judicialBy (proper : Bool) (denial day : Nat) :=
  day≤(if proper then denial else 0)+30
abbrev boardStay (days : Nat) := 0<days ∧ days≤60
abbrev courtStay (days : Nat) (findings goodCause : Bool) :=
  0<days ∧ (days≤60 ∨ (findings=true ∧ goodCause=true))

--@ 16094 16099 | 可常规复议时无从援引固有权限，常规程序三项任一在期间内满足即过该项筛查 | 错误限机械文字、重要因素漏错及不可预见重大变化，固有权限限防止或减轻不公及法定事由，书面申请程序另计
theorem alternateRemedy (e o c : Bool) :
    (inherent (decide (classificationReconsider true e o c)) true true ↔
      e=false ∧ o=false ∧ c=false) ∧
    inherent false true true ∧ ¬inherent false true false ∧ ¬inherent false false true := by
  cases e <;> cases o <;> cases c <;> decide

--@ 16094 16102 22323 21173 | 适格复议遭驳回时司法申请三十日重新自收到驳回通知起算，另发停止令时法院有书面认定及充分理由方可越过委员会六十日上限 | 起点为收到终局决定，未延展未遇节假日，无自动停止，停止令另行裁量，法院须加速，不是准予结论
theorem reconsiderationTime (d t n : Nat) (f g : Bool) :
    (judicialBy true d t ∧ ¬judicialBy false d t ↔ 30<t ∧ t≤d+30) ∧
    (courtStay n f g ∧ ¬boardStay n ↔ 60<n ∧ f=true ∧ g=true) ∧
    ¬courtStay 0 true true ∧ ¬boardStay 0 := by
  cases f <;> cases g <;> simp [judicialBy, boardStay, courtStay] <;> omega

abbrev judicialClocks (filing decision : Nat) :=
  filing≤30 ∧ decision≤filing+60
abbrev judicialCounsel (indigent request : Bool) := indigent && request

--@ 16102 21173 | 无复议从签收起三十日内提审查，法院自申请起六十日决定，两钟均合格时签收至决定至多九十日且等号强制末日起诉 | 无另行延展、普通计日无顺延，诉讼和记录封存，贫困且请求应指派律师，不推逾期裁判当然无效
theorem judicialOuterBound (f d : Nat) (i : Bool) :
    (judicialClocks f d → d≤90) ∧ (judicialClocks f 90 ↔ f=30) ∧
    judicialCounsel i true=i ∧ judicialCounsel i false=false := by
  simp [judicialClocks, judicialCounsel]
  omega

abbrev transferMotion (final : Bool) (lead elapsed : Nat) (minor medical : Bool) :=
  if final then minor=true ∨ medical=true ∨ 3≤elapsed else 10≤lead
abbrev possibleDenial (minor overThree : Bool) := minor=false ∧ overThree=false
abbrev waitingOrigin (last updated : Nat) (opportunity : Bool) :=
  if opportunity then updated else last

--@ 16108 16109 | 同一解除请求终局前通常至少提前十日，事后转终止程序，普通三周年可提出却仍可能因无犯罪未严格超过三年被简驳；仅补材料不重置时钟 | 前者限排期后其他两入口已过，后者排除羁押待审等另因，少年唯一犯罪和合格医疗变故单列，不推实体获准
theorem motionSwitch (old latest : Nat) :
    transferMotion false 10 0 false false ∧ ¬transferMotion false 9 8 false false ∧
    transferMotion true 0 3 false false ∧ possibleDenial false false ∧
    ¬transferMotion true 0 2 false false ∧ transferMotion true 0 2 false true ∧
    transferMotion true 0 1 true false ∧ ¬possibleDenial true false ∧
    waitingOrigin old latest false=old ∧ waitingOrigin old latest true=latest := by
  simp [transferMotion, possibleDenial, waitingOrigin]

/- XIV. Do not collapse the statutory verification form and the regulatory
   registration form. The dates may coincide. -/
abbrev subsequentYear (initial renewal : Nat) := initial < renewal
abbrev verifyInTime (received returned : Nat) :=
  received≤returned ∧ returned≤received+5
abbrev registerInTime (received returned : Nat) :=
  received≤returned ∧ returned≤received+10
abbrev annualDuty (initial renewal : Nat) (secondThird inPerson : Bool) :=
  subsequentYear initial renewal ∧ secondThird=inPerson

--@ 21164 21165 16083 | 收到后续年度登记及核实两表且同日起算，单看规章十日会多接受第六至十日，收件日不同时漏查窗口随两收件日移动 | 限同时完成义务者，年度亲到或邮寄方式已匹配，不预设两表同一或必同时送达，较早日期为规章表收件日，排除顺延
theorem renewalGap (earlier lag action : Nat) (later : earlier+lag≤action) :
    (registerInTime earlier action ∧ ¬verifyInTime (earlier+lag) action ↔
      earlier+lag+5<action ∧ action≤earlier+10) ∧
    ((∀ n, earlier+lag≤n → registerInTime earlier n → verifyInTime (earlier+lag) n)
      ↔ 5≤lag) ∧
    (registerInTime earlier action ∧ ¬verifyInTime earlier action ↔
      earlier+6≤action ∧ action≤earlier+10) := by
  unfold registerInTime verifyInTime
  refine ⟨by omega, ?_, by omega⟩
  constructor
  · intro h
    by_cases k : 5≤lag
    · exact k
    · have := h (earlier+10) (by omega) (by omega)
      omega
  · intro h n h₁ h₂
    omega

--@ 21164 21165 16083 | 二级首次六月登记，同年九月生日不属后续年度，次历年生日则须亲到，一级后续年度邮寄路径不替代亲到 | 依 Commonwealth v. Loring，固定初次实际登记及九月生日、在州内普通地址，另行变更、特殊频率和故意要件未计
theorem birthdayForms (year : Nat) :
    ¬annualDuty year year true true ∧ annualDuty year (year+1) true true ∧
    ¬annualDuty year (year+1) true false ∧ annualDuty year (year+1) false false := by
  simp [annualDuty, subsequentYear]

abbrev reevaluate (present votes : Nat) (newInfo : Bool) :=
  newInfo=true ∧ 4≤present ∧ present≤7 ∧ votes≤present ∧ present<2*votes

--@ 21171 21172 16081 16110 | 新资料指向风险上升时，以四至七人出席并按出席多数判断，三票仅在四人或五人时开启审查通知，启动不等于最终升级 | 固定程序合法、票数不超过人数，按出席构成Full Board读法作敏感性分析，四人仅为规章下限，非一切事项表决规则
theorem voteBeforeUpgrade (p initial cutoff : Nat) :
    (reevaluate p 3 true ↔ p=4 ∨ p=5) ∧ ¬reevaluate 7 4 false ∧
    reevaluate 7 4 true ∧
    (afterMotion initial cutoff true false ↔ website 2 initial cutoff) := by
  simp [reevaluate, afterMotion]
  omega

/- XV. Counterfactual severance, not a representation that a judgment
   invalidating 1.27(2)(a) has been entered. -/
abbrev afterSeverance (struck : Bool) (level day cutoff : Nat) :=
  website level day cutoff ∧ (struck=true ∨ standalone level day cutoff)
abbrev isolatedAfter (struck : Bool) (level day cutoff : Nat) :=
  webCandidate level ∧ (struck=true ∨ standalone level day cutoff)

--@ 16113 16105 16081 | 若有权法院仅排除 §1.27(2)(a) 的二级时间短语而保留 §1.03 定义，上网候选结果逐人不变；漏读定义的独立测试会新增界日前二级者 | 假设性可分割检验，不声称存在这种裁判，限定已最终分类一至三级且无后续重分级，其他条件满足
theorem severableDate (l d c : Nat) :
    (afterSeverance false l d c ↔ afterSeverance true l d c) ∧
    (isolatedAfter true l d c ∧ ¬isolatedAfter false l d c ↔ l=2 ∧ d<c) := by
  simp [afterSeverance, isolatedAfter, website, standalone, webCandidate]
  omega
end MA.Protection55
#print axioms MA.Protection55.missedAge
#print axioms MA.Protection55.unchangedMarginals
#print axioms MA.Protection55.stableCohort
#print axioms MA.Protection55.protectionDelta
#print axioms MA.Protection55.thresholdAct
#print axioms MA.Protection55.formsAndNotice
#print axioms MA.Protection55.urgentRelief
#print axioms MA.Protection55.noRegistrationBarrier
#print axioms MA.Protection55.notifyWithoutAddress
#print axioms MA.Protection55.foreignFinding
#print axioms MA.Protection55.animalOrder
#print axioms MA.Protection55.warrantStages
#print axioms MA.Protection55.dualArrest
#print axioms MA.Protection55.occupationalReview
#print axioms MA.Protection55.surrenderLifecycle
#print axioms MA.Protection55.familyHardship
#print axioms MA.Protection55.prevention
#print axioms MA.Protection55.secondTerm
#print axioms MA.Protection55.councilSeats
#print axioms MA.Protection55.reportTriggers
#print axioms MA.Protection55.distinctTasks
#print axioms MA.Protection55.privateReview
#print axioms MA.Protection55.subpoenaChain
#print axioms MA.Protection55.retaliation
#print axioms MA.Protection55.immunityLimits
#print axioms MA.Protection55.awardThreshold
#print axioms MA.Protection55.narrowReference
#print axioms MA.Protection55.noticeProcedure
#print axioms MA.Protection55.serviceTriage
#print axioms MA.Protection55.distinctCopies
#print axioms MA.Protection55.providerTransfer
#print axioms MA.Protection55.recordDuties
#print axioms MA.Protection55.daDocuments
#print axioms MA.Protection55.bulkyRequest
#print axioms MA.Protection55.serviceTeam
#print axioms MA.Protection55.dentalFiles
#print axioms MA.Protection55.adoptionPrivacy
#print axioms MA.Protection55.agencyAtRequest
#print axioms MA.Protection55.annotationUse
#print axioms MA.Protection55.signLanguage
#print axioms MA.Protection55.specialAccounts
#print axioms MA.Protection55.accessPlanning
#print axioms MA.Protection55.vacancyLanguage
#print axioms MA.Protection55.representation
#print axioms MA.Protection55.afterHours
#print axioms MA.Protection55.devicePrice
#print axioms MA.Protection55.staffing
#print axioms MA.Protection55.placementCost
#print axioms MA.Protection55.rehabFile
#print axioms MA.Protection55.federalSource
#print axioms MA.Protection55.restrictedGift
#print axioms MA.Protection55.attemptedApplication
#print axioms MA.Protection55.coordinatorPower
#print axioms MA.Protection55.trustForecast
#print axioms MA.Protection55.councilBand
#print axioms MA.Protection55.differentNeutrals
#print axioms MA.Protection55.timelyChallenge
#print axioms MA.Protection55.mailDelay
#print axioms MA.Protection55.hearingWindows
#print axioms MA.Protection55.daySeventy
#print axioms MA.Protection55.hearingAccess
#print axioms MA.Protection55.postHearing
#print axioms MA.Protection55.reidentification
#print axioms MA.Protection55.recordsEmergency
#print axioms MA.Protection55.accessDates
#print axioms MA.Protection55.adjudicationDeadline
#print axioms MA.Protection55.compulsoryAccess
#print axioms MA.Protection55.auditRecord
#print axioms MA.Protection55.localIntake
#print axioms MA.Protection55.firstPriority
#print axioms MA.Protection55.homeBoundaries
#print axioms MA.Protection55.applicantCopy
#print axioms MA.Protection55.ancillarySupply
#print axioms MA.Protection55.pendingCase
#print axioms MA.Protection55.issueOrReceipt
#print axioms MA.Protection55.brainInjury
#print axioms MA.Protection55.externalCare
#print axioms MA.Protection55.pendingProtection
#print axioms MA.Protection55.intakeDistinction
#print axioms MA.Protection55.vrPresumption
#print axioms MA.Protection55.proportionateAssessment
#print axioms MA.Protection55.freeService
#print axioms MA.Protection55.zeroShare
#print axioms MA.Protection55.comparableUse
#print axioms MA.Protection55.restorationTiming
#print axioms MA.Protection55.trainingTie
#print axioms MA.Protection55.workTimeline
#print axioms MA.Protection55.adaptation
#print axioms MA.Protection55.supportHours
#print axioms MA.Protection55.assessmentTools
#print axioms MA.Protection55.startupGoods
#print axioms MA.Protection55.studentPlacement
#print axioms MA.Protection55.eepChannels
#print axioms MA.Protection55.continuedWork
#print axioms MA.Protection55.independentHearing
#print axioms MA.Protection55.interpretation
#print axioms MA.Protection55.dualCapacity
#print axioms MA.Protection55.examination
#print axioms MA.Protection55.inaction
#print axioms MA.Protection55.stayWindow
#print axioms MA.Protection55.twoClocks
#print axioms MA.Protection55.adjournment
#print axioms MA.Protection55.expeditedContact
#print axioms MA.Protection55.secondChance
#print axioms MA.Protection55.respond
#print axioms MA.Protection55.groupAndRule
#print axioms MA.Protection55.postClose
#print axioms MA.Protection55.decisionReceipt
#print axioms MA.Protection55.disclosureLayers
#print axioms MA.Protection55.providerDuties
#print axioms MA.Protection55.eventDate
#print axioms MA.Protection55.periodCorrection
#print axioms MA.Protection55.repeatVerification
#print axioms MA.Protection55.awardLetter
#print axioms MA.Protection55.auditDuties
#print axioms MA.Protection55.missedAppointment
#print axioms MA.Protection55.medicalAlternatives
#print axioms MA.Protection55.medicalSeparation
#print axioms MA.Protection55.reassignment
#print axioms MA.Protection55.distinctDeadlines
#print axioms MA.Protection55.documentsCure
#print axioms MA.Protection55.semimonthly
#print axioms MA.Protection55.equalityClosed
#print axioms MA.Protection55.marriageUnit
#print axioms MA.Protection55.spouseIncome
#print axioms MA.Protection55.careDeduction
#print axioms MA.Protection55.inKind
#print axioms MA.Protection55.weeklyPay
#print axioms MA.Protection55.mailingDate
#print axioms MA.Protection55.concurrentTraining
#print axioms MA.Protection55.refusalCause
#print axioms MA.Protection55.optionalBonus
#print axioms MA.Protection55.reconciliation
#print axioms MA.Protection55.inquiry
#print axioms MA.Protection55.recoveryReferral
#print axioms MA.Protection55.noCheck
#print axioms MA.Protection55.checkReplacement
#print axioms MA.Protection55.internetBoundary
#print axioms MA.Protection55.failedUpgrade
#print axioms MA.Protection55.portalNotWebsite
#print axioms MA.Protection55.releaseWindowGap
#print axioms MA.Protection55.downstreamUse
#print axioms MA.Protection55.notificationKinds
#print axioms MA.Protection55.dueProcess
#print axioms MA.Protection55.levelTwo
#print axioms MA.Protection55.preservedDecisions
#print axioms MA.Protection55.durationWords
#print axioms MA.Protection55.riskSources
#print axioms MA.Protection55.registrySchedule
#print axioms MA.Protection55.separateOrigins
#print axioms MA.Protection55.feeStage
#print axioms MA.Protection55.separateNotices
#print axioms MA.Protection55.representationClock
#print axioms MA.Protection55.laterLists
#print axioms MA.Protection55.reschedule
#print axioms MA.Protection55.writtenResponse
#print axioms MA.Protection55.subpoenaLag
#print axioms MA.Protection55.recordNotProof
#print axioms MA.Protection55.decisionEffects
#print axioms MA.Protection55.alternateRemedy
#print axioms MA.Protection55.reconsiderationTime
#print axioms MA.Protection55.judicialOuterBound
#print axioms MA.Protection55.motionSwitch
#print axioms MA.Protection55.renewalGap
#print axioms MA.Protection55.birthdayForms
#print axioms MA.Protection55.voteBeforeUpgrade
#print axioms MA.Protection55.severableDate
