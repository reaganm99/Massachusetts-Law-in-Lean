import Std
namespace MA.Election40
-- M.G.L. c.54, selected text. Lead times measured backwards from election.
-- An asserted gate only tests its named conditions, not the validity of a vote.
def weekdayBand (n : Nat) :=
  n < 5000 ∨ (5000 < n ∧ n < 40000) ∨ 40000 < n
def weekend (n sat sun : Nat) :=
  (n < 5000 ∧ 4 ≤ sat + sun ∧ (sat = 0 ∨ 2 ≤ sat) ∧ (sun = 0 ∨ 2 ≤ sun)) ∨
  (5000 ≤ n ∧ n < 25000 ∧ 6 ≤ sat + sun ∧ (sat = 0 ∨ 3 ≤ sat) ∧ (sun = 0 ∨ 3 ≤ sun)) ∨
  (25000 ≤ n ∧ n < 40000 ∧ 4 ≤ sat ∧ 4 ≤ sun) ∨
  (40000 ≤ n ∧ n < 75000 ∧ 6 ≤ sat ∧ 6 ≤ sun) ∨
  (75000 ≤ n ∧ 8 ≤ sat ∧ 8 ≤ sun)
--@ 26349 | 提前现场投票非周末三个人数区间漏掉且仅漏掉登记人数恰为5000和40000的自治市 | §25B(b)(3)严格不等式字面推演，未断言两类城市免除义务
theorem weekdayHoles (n : Nat) :
    ¬ weekdayBand n ↔ n = 5000 ∨ n = 40000 := by unfold weekdayBand; omega
--@ 26349 | 非周末分档漏掉的两个点在周末均有明确方案，但只开周六六小时仅在较小者可行 | 限完整周末，整数小时
theorem weekendContrast (n : Nat) (gap : ¬ weekdayBand n) :
    weekend n 6 6 ∧ (weekend n 6 0 ↔ n = 5000) := by
  unfold weekdayBand at gap
  unfold weekend
  omega
--@ 26349 | 恰能以单个周末日覆盖最低小时的自治市登记人数严格小于25000 | 仅比较总量和逐日下限，不考虑其他日
theorem oneWeekendDay (n : Nat) : (∃ h, weekend n h 0) ↔ n < 25000 := by
  constructor
  · rintro ⟨h,hours⟩
    unfold weekend at hours
    omega
  · intro h
    refine ⟨6,?_⟩
    unfold weekend
    omega
--@ 26349 | 登记人数5000至24999且两天均开、合计恰六小时时只能三三分配 | 周六日都开展投票
theorem splitWeekend (n s t : Nat) (l : 5000 ≤ n) (u : n < 25000)
    (x : 0 < s) (y : 0 < t) (total : s+t=6) :
    weekend n s t ↔ s=3 ∧ t=3 := by unfold weekend; omega

def earlyWindow (biennial : Bool) (lead : Nat) :=
  4 ≤ lead ∧ lead ≤ if biennial then 17 else 10
--@ 26349 26407 | 两年一届十一月州选举相对州初选多出的现场提前投票期恰为倒数第11至17日 | §25B(b)(2)期间不等于每日开放，适用§62通常选期
theorem extraWeek (lead : Nat) :
    earlyWindow true lead ∧ ¬earlyWindow false lead ↔ 11 ≤ lead ∧ lead ≤ 17 := by
  simp only [earlyWindow,if_true,Bool.false_eq_true,if_false]
  omega
--@ 26349 26408 | 两年州选举按最低七日提前召集会晚于提前投票点指定的最迟日24天 | 选址至少早于提前期14日，比较两个最后日期，不认定实际召集迟误
theorem siteVsCall (designation : Nat) (site : 17+14 ≤ designation) :
    24 ≤ designation - 7 ∧ earlyWindow true 7 := by
  exact ⟨by omega,by simp [earlyWindow]⟩

def earlyMail (townMeeting concurrent hearing publicVote : Prop) (notice : Nat) :=
  ¬townMeeting ∧ (concurrent ∨ ¬(hearing ∧ publicVote ∧ 45 ≤ notice))
--@ 26349 | 市镇选举与列举州级选举同日，经听证且提前45日公开记名表决也不能退出邮寄 | §25B(a)(1)针对有资格登记选民，不含镇民大会
theorem simultaneous (h v : Prop) (lead : Nat) :
    earlyMail False True h v lead := ⟨id,Or.inl trivial⟩
--@ 26349 | 单独举行的地方选举即使有公开听证及公开记名表决，提前44日仍不足以退出 | 比较45日下限，不含镇民大会
theorem localOpt (lead : Nat) :
    earlyMail False False True True lead ↔ lead < 45 := by
  simp [earlyMail]
--@ 26349 | 自愿加设提前现场投票的登记官请求门槛在偶数人数时恰好一半即足 | 限非强制地方场次，表决还要距开始五个营业日
theorem halfRequest (n yes b : Nat) (even : n=2*yes) :
    (n ≤ 2*yes ∧ 5 ≤ b) ↔ 5 ≤ b := by omega
--@ 26420 26349 | 一般投票场所警力要求不能套作提前站点硬门槛 | §25B(j)排除§72，限两条的强制配置条件
theorem securityScope (early regularBuilding : Prop) (e : early) :
    ¬ (regularBuilding ∧ ¬early) := fun h => h.2 e
--@ 26350 26349 | 适用州选举中设施投票资料90日分发期限比通常申请表45日寄出期限早至少45日 | 限同时适用的两年州选举，登记满60日且无已获接受申请
theorem twoDispatches (issued : Nat) (early : 90 ≤ issued) :
    45 ≤ issued - 45 := by omega
--@ 26350 | 设施迟收到资料时须立即展示，可能迟于14日前提交的行动报告 | 限通常45日截止后才收到，比较顺序而非免除报告
theorem facilityDelay (receipt filed : Nat) (late : receipt < 14) (ok : 14 ≤ filed) :
    min receipt 45 = receipt ∧ receipt < filed := by omega

def ordinaryApplicant (away physical religious applied certified : Prop) :=
  (away ∨ physical ∨ religious) ∧ applied ∧ certified
--@ 26442 26349 | 无离城、身体障碍或宗教理由者即使满足申请认证也不能仅依§86，仍可走州选举提前邮寄 | 假定普通合格登记选民，§25B通道用强制覆盖分支
theorem differentPaths :
    ¬ordinaryApplicant False False False True True ∧ earlyMail False True True True 45 := by
  exact ⟨by simp [ordinaryApplicant],simultaneous _ _ _⟩

def mailApplication (businessLead minute : Nat) :=
  5 < businessLead ∨ (businessLead = 5 ∧ minute < 1020)
--@ 26445 26349 | 邮寄缺席与提前邮寄在倒数第五个工作日均严格排除17时整 | 以收件为准，普通申请，其他营业日按绝对截止时刻读
theorem strictFifth (m : Nat) : mailApplication 5 m ↔ m ≤ 1019 := by
  unfold mailApplication
  omega
--@ 26349 | 仍赶得上地方提前邮寄申请而已错过残障便利申请的营业日差集仅有倒数第五和第六日 | 两者均以收到为准，假设当日17时前
theorem accommodationGap (b m : Nat) (time : m < 1020) :
    mailApplication b m ∧ ¬7 ≤ b ↔ b = 5 ∨ b = 6 := by unfold mailApplication; omega
--@ 26442 26349 | 名列永久残障名册且符合寄送条件时，缺席申请表28日寄送下限较一般提前申请表下限晚17天 | 只比同一场次的寄表截止日，不推定免申请
theorem permanentMail (lead : Nat) :
    (28 ≤ lead ∧ ¬45 ≤ lead) ↔ 28 ≤ lead ∧ lead - 28 < 17 := by omega

def replacement (used lead minute cutoffDay cutoffTime : Nat) (returned : Prop) :=
  used < 2 ∧ returned ∧ (cutoffDay < lead ∨ (cutoffDay=lead ∧ minute < cutoffTime))
--@ 26436 26445 26349 | 邮寄收到的提前票补换若赶上前五日17时界限，同一时间也赶上缺席票前一日正午界限 | 自行请求污损换票，已换次数与退回事实相同，不含拒票补发
theorem replacementImplies (k l m : Nat) (r : Prop) (ok : replacement k l m 5 1020 r) :
    replacement k l m 1 720 r := by
  exact ⟨ok.1,ok.2.1,Or.inl (by have h := ok.2.2; omega)⟩
--@ 26436 26445 26349 | 选前三日退回邮寄污损票首次请求替换，两个渠道的时限结论不同 | §25B(a)(12)第五日按日历日，非普通申请的第五营业日
theorem replacementGap : replacement 0 3 600 1 720 True ∧ ¬replacement 0 3 600 5 1020 True := by
  simp [replacement]
--@ 26436 26445 | 普通工作日选前一日恰好正午，现场缺席初次申请尚可而邮寄污损替换已过 | 不含逢周日假日及医疗例外
theorem noonSplit (m : Nat) :
    m ≤ 720 ∧ ¬replacement 0 1 m 1 720 True ↔ m = 720 := by
  simp only [replacement,true_and,Nat.zero_lt_succ]
  omega
--@ 26436 26349 26445 | 已换两次者即使提前退回也不能取得第三张替代票 | 限污损换票，原票不计在两次中
theorem replacementCount (k l m c t : Nat) (r : Prop) (n : 2 ≤ k) :
    ¬replacement k l m c t r := fun ok => Nat.not_lt_of_le n ok.1

def admittedRoute (lead : Nat) := lead ≤ 7
def lateApplication (lead minute : Nat) := lead < 7 ∨ (lead = 7 ∧ 720 < minute)
--@ 26445 26451 | 医疗机构入院的特殊交付日期成立而延至闭票申请的时间条件不成立，当且仅当第七日正午及以前入院 | §91B(c)按日期、§89按正午，假定选前入院且依法声明，不排除其他渠道
theorem hospitalGap (lead minute : Nat) :
    admittedRoute lead ∧ ¬lateApplication lead minute ↔ lead=7 ∧ minute≤720 := by
  unfold admittedRoute lateApplication
  omega
--@ 26451 26453 | 城内书面指定医疗机构由官员亲交的票不能按普通邮寄票返还方式处理 | §91B(b)和§92(b)，不含另有特殊交付
theorem institutionReturn (mailed sameOfficer : Prop)
    (duty : ¬mailed ∧ sameOfficer) : ¬(mailed ∨ ¬sameOfficer) :=
  fun h => h.elim duty.1 (fun no => no duty.2)
--@ 26451 26442 | 医疗机构指定与永久残障名单寄表同为28日前，前者另须两名有权人员及书面手续 | 仅比两项时限与指定的最低签署数，假设当地适格机构
theorem facilityDesignation (lead officers : Nat) (written : Prop) (onTime : 28 ≤ lead) :
    (28 ≤ lead ∧ 2 ≤ officers ∧ written) ↔ 2 ≤ officers ∧ written := by simp [onTime]

def byFamily (family related signed sent : Prop) := family ∧ related ∧ signed ∧ sent
--@ 26445 26449 26450 | 特别合格选民可由家属依法代申，家属途径本身不满足本人到场同次申请并投票条件 | 假设资格另核、关系已声明、具结送达、签名可信，限代理人非本人
theorem proxyVisit (family related sworn filed genuine self : Prop)
    (proxy : byFamily family related sworn filed) (trusted : genuine) (other : ¬ self) :
    (genuine ∧ family) ∧ ¬(genuine ∧ self) :=
  ⟨⟨trusted,proxy.1⟩,fun h => other h.2⟩
--@ 26450 26449 | 对特别合格申请不予认证，仅发书面通知而不提供听取意见机会不能满足专条 | 比较一般不登记告知与特别程序，未推定拒绝理由合法
theorem hearingOpportunity (notice heard : Prop) (given : notice) :
    ¬(notice ∧ heard) ↔ ¬heard := by simp [given]

def stateDispatch (asked sent : Nat) (finding notified choice : Prop) :=
  45 ≤ asked ∧ sent ≤ asked ∧ 45 ≤ sent ∧ finding ∧ notified ∧ choice
--@ 26452 | 联邦选举恰提前45日收到海外申请时，州务卿代发若要满足期限仅剩同日 | 仅§91C(f)酌情路径，已认定地方无法及时交付、通知地方且遵循选民选择
theorem dispatchSameDay (sent : Nat) :
    stateDispatch 45 sent True True True ↔ sent=45 := by
  simp only [stateDispatch,and_true]
  omega
--@ 26452 26349 | 州务卿按提前30日下限交付一般提前投票资料，不能据此保证提前45日海外代发的时间要求 | 同场联邦选举两类材料及主体不同，只比较最迟日
theorem dispatchEarlier (a s : Nat) (p q r : Prop) (ok : stateDispatch a s p q r) :
    15 ≤ s - 30 := by have h := ok.2.2.1; omega

def provisionalID (mailAfter firstFederal priorProof federalRemote : Prop) :=
  mailAfter ∧ firstFederal ∧ ¬priorProof ∧ ¬federalRemote
--@ 26426 26452 | 享有联邦军人海外缺席投票资格者，即使首次联邦投票且邮寄登记也不触发§76B(b)(1) | 限特殊身份证明要求，不免除其他核验
theorem overseasID (m f p : Prop) : ¬provisionalID m f p True := by simp [provisionalID]
--@ 26426 26427 | 首次联邦现场选民须核验证件却未出示，仍可完成临时票，是否计入另看资格 | 其他要件齐备，限本选区身份已最终确认情形，非自动计票
theorem provisionalChoice (need shown affirmed eligible : Prop)
    (n : need) (no : ¬shown) (a : affirmed) (e : eligible) :
    ¬(need → shown) ∧ (affirmed ∧ eligible) :=
  ⟨fun h => no (h n),a,e⟩
--@ 26427 | 临时票处置报告最迟日与可电话查询首日之间，州选举较初选多两日 | 仅§76C(h)(j)州选举对州或总统初选
theorem statusLag (p e : Nat) (prim : p≤4) (general : e≤15) :
    (3 ≤ 7-p ∧ 5 ≤ 20-e) ∧ (20-15:Nat) = (7-4)+2 := by omega

-- Minutes since election day midnight, for domestic arrivals on or after election day.
def receiveBy (close got : Nat) (biennial mailedBy : Prop) :=
  got < close ∨ (biennial ∧ mailedBy ∧ got ≤ 3*1440+17*60)
-- The day-ten cutoff is abstracted to a date. Foreign tests avoid its final day.
def holdLiteral (close got : Nat) (outside finalRound mailedBy : Prop) :=
  close < got ∧ ¬(outside ∧ finalRound ∧ mailedBy ∧ got < 11*1440)
--@ 26454 26460 | 国内按期投邮的两年州选举缺席票，同时落入§93接收和孤立阅读§99不开封的交集，恰为闭票后至第三日17时 | 纯文本重叠检验，§93明示依§95处理，不据此建议拒收
theorem domesticOverlap (c t : Nat) :
    receiveBy c t True True ∧ holdLiteral c t False True True ↔
    c<t ∧ t≤5340 := by
  simp only [receiveBy,holdLiteral,true_and,false_and,not_false_eq_true,and_true]
  omega
--@ 26454 26460 26456 | 闭票20时，境内按期寄出且翌日10时收到的票给出重叠实例 | 两年州选举，§93指向§95的处理义务与§99孤立字面比较
theorem nextMorning :
    receiveBy 1200 2040 True True ∧ holdLiteral 1200 2040 False True True := by
  apply (domesticOverlap _ _).mpr
  decide
--@ 26454 26349 | 两年州选举第三日17时整与迟一分钟的境内按期寄票跨过接收界限 | §25B(a)(13)与§93中直到按含端点读取
theorem minuteEdge (c : Nat) (h : c < 1440) :
    receiveBy c 5340 True True ∧ ¬receiveBy c 5341 True True := by
  simp only [receiveBy,true_and]
  omega
--@ 26454 26460 | 非邮寄返回若恰好闭票时收到，严格早于和严格晚于两个文字条件都未命中 | 仅比较文字，未含现场排队与延期命令，不推定票效
theorem closeInstant (c : Nat) :
    ¬ receiveBy c c True False ∧ ¬holdLiteral c c False True False := by
  simp [receiveBy,holdLiteral]
--@ 26456 26460 26454 | 选后第四至第九日收到的按时境外寄出州决选缺席票已越过国内三日界限但仍落在境外例外内 | 仅十日窗内部，避开第十日的小时解释，非电子途径
theorem foreignInterior (c t : Nat) (close : c < 1440)
    (lo : 4*1440 ≤ t) (hi : t < 10*1440) :
    ¬receiveBy c t True True ∧ ¬holdLiteral c t True True True := by
  simp only [receiveBy,holdLiteral,true_and]
  omega

def fwab (arrival close : Nat) (stateValid : Prop) := arrival < close ∧ ¬stateValid
--@ 26456 26452 26454 | 军人海外电子联邦手写替代票须早于闭票且无有效州票，存在有效州票则即使准时也不计替代票 | 限电邮或传真，其他联邦要件外给
theorem statePriority (a c : Nat) (t : a<c) (valid : Prop) :
    fwab a c valid ↔ ¬valid := by simp [fwab,t]
--@ 26456 | 电邮替代票应附保密权放弃表，漏附并非单独废票原因 | 假设满足计票其他要件，不将形式要求等同票效
theorem waiverGap (a c : Nat) (t : a<c) (attached : Prop) (no : ¬attached) :
    fwab a c False ∧ ¬(fwab a c False ∧ attached) :=
  ⟨⟨t,id⟩,fun h => no h.2⟩
--@ 26453 26349 26454 | 邮寄投入即属死亡规则的投票时点，投后死亡受保护仍可能错过收件期限 | 限投时合格、两年州选举境内寄票，死亡绝非单独废票理由
theorem posthumousLate (c cast death got : Nat)
    (close : c<1440) (before : cast<c) (after : cast<death)
    (late : 5340<got) :
    cast < death ∧ ¬receiveBy c got True True ∧ cast < got := by
  simp only [receiveBy,true_and]
  omega

def defective (family assistedApp assistedEnvelope mismatch improper insufficient : Prop) :=
  improper ∨ insufficient ∨ (¬family ∧ ¬assistedApp ∧ ¬assistedEnvelope ∧ mismatch)
--@ 26455 26459 26453 | 指定协助者签内封后，签名差异不能独立触发缺陷，但宣誓书与交付仍须合规 | §98所需书面声明另核，假定确属协助签名
theorem assistedReview (f a m i s : Prop) :
    defective f a True m i s ↔ i ∨ s := by simp [defective]
--@ 26455 26445 26349 | 依法家属代申时两渠道均免签名比对，不免宣誓书审查 | 仅家属确为申请签名人，限§94和§25B共同要件
theorem familyReview (a b m i s : Prop) :
    defective True a b m i s ↔ i ∨ s := by simp [defective]
--@ 26455 26458 26267 | 将非实质瑕疵一概当成不当签署会与不得仅据此拒票相冲突 | 仅检验过宽候选解释，§103Q另保护选举和结果而非一概宣告票有效
theorem harmlessReading (reject : Prop) :
    ¬((defective False False False False True False → reject) ∧ ¬reject) :=
  fun h => h.2 (h.1 (Or.inl trivial))
--@ 26455 26349 | 缺席拒票如明显来不及补发可不走替换程序，提前邮寄拒票条款未明列同一条件 | 仅比较各条触发条件，不裁定补救是否实际可行
theorem cureText (rejected tooLate : Prop) :
    rejected ∧ ¬(rejected ∧ ¬tooLate) ↔ rejected ∧ tooLate := by
  classical
  by_cases h : rejected <;> simp [h]
--@ 26455 26454 | 及时收到的替代缺席票仍有实质缺陷时不得仅凭按时收到推得划销R的条件 | 仅§94明确触发路径
theorem strikeR (c t : Nat) (timely : t<c) (defect : Prop) :
    (receiveBy c t False False ∧ ¬defect) ↔ ¬defect := by
  simp [receiveBy,timely]
def challengeDuties (absent oath voterWrites officerWrites records : Prop) :=
  records ∧ ((absent ∧ ¬oath ∧ ¬voterWrites ∧ officerWrites) ∨
    (¬absent ∧ oath ∧ voterWrites ∧ ¬officerWrites))
--@ 26440 26457 | 缺席票挑战免通常宣誓且改由投箱人员记姓名住址，不能照搬现场流程 | 布尔项表示要求而非禁止额外行为，保留挑战人及理由记录
theorem challengeException (o v f r : Prop) :
    challengeDuties True o v f r ↔ r ∧ ¬o ∧ ¬v ∧ f := by simp [challengeDuties]

def supplies (stock reserve town rest : Nat) := reserve + town + rest ≤ stock
--@ 26443 26444 | 纸质缺席投票材料必须兼顾州留用与各地供给，仅满足单个自治市并不保证足额 | 假设州务卿已确定各项必要套数且无额外补货
theorem inventory (stock town rest reserve : Nat) (exactStock : stock=town)
    (other : 0 < rest+reserve) : ¬supplies stock reserve town rest := by
  unfold supplies
  omega
--@ 26443 26453 | 邮寄普通缺席票使用带宣誓书内封及寄给书记员的外封，外封必须足以套住票与内封 | 抽象为线性容量，忽略厚度及折叠
theorem nestedEnvelopes (ballot inner outer : Nat)
    (i : ballot≤inner) (o : inner≤outer) : ballot≤outer := Nat.le_trans i o

def equity (day finalDay : Nat) (refused rejected unidentified unlawful : Prop) :=
  day ≤ finalDay ∧ (refused ∨ rejected ∨ unidentified ∨ unlawful)
--@ 26261 26455 | 对不当拒票寻求衡平救济的起诉日可至法定最终核票日，过日则本条路径关闭 | §103限列明法院和救济，拒票不当需另证
theorem countRemedy (d f : Nat) :
    equity d f False True False False ↔ d ≤ f := by simp [equity]
--@ 26260 26262 | 适用市镇选举的材料说明职责转交书记员，无正式票的党团会议不得由此推出同一职责 | §103A适用性与职责替换，限§102官员用印刷说明，非公众一般信息
theorem localInstructions (caucus official clerkIssued : Prop) (c : caucus) (no : ¬official) :
    ((¬(caucus ∧ ¬official) → clerkIssued) ∧ ¬clerkIssued) ↔ ¬clerkIssued := by
  simp [c,no]

def petitionSchedule (act certify file ordinary : Nat) :=
  act+60 ≤ file ∧ certify+14 ≤ file ∧ file < ordinary
--@ 26266 | 地方提前确定议题请愿提交日，决定时点距最迟送验日至少46日 | §103P通常年度或两年选举，所定日期须早于原日
theorem petitionLead (a c f o : Nat) (ok : petitionSchedule a c f o) :
    a+46 ≤ f-14 ∧ a+60 < o := by unfold petitionSchedule at ok; omega
--@ 26460 26274 | 过时封件不开封保存至销毁并不意味着届时也销毁投票名册 | §99无例外封件，§109名册移交后另存两年
theorem listAfter (expire envelopeDisposal listDisposal : Nat)
    (destroy : envelopeDisposal=expire) (retain : expire+2 ≤ listDisposal) :
    2 ≤ listDisposal-envelopeDisposal ∧ listDisposal ≠ envelopeDisposal := by omega

def fixRecord (d last : Nat) (sworn : Prop) := sworn ∧ d < last
--@ 26279 26280 | 按15日传送期限读，更正补充记录在最后一天送达不属于明示须接收的截止日前 | §111前置时间，非禁止收件，适用§112列举职务
theorem correctionDay (d : Nat) :
    d ≤ 15 ∧ ¬fixRecord d 15 True ↔ d=15 := by simp only [fixRecord,true_and]; omega
--@ 26277 26281 26282 | 未封口须记载并重送，即使有独立的票数可查保护，补件仍须早于认定日才能触发§113保护 | 两种不拒收依据并列比较，未裁断冲突
theorem unsealedCopy (d decision : Nat) (ascertain conform memo resent : Prop)
    (known : ascertain) (late : decision≤d) (duties : memo ∧ resent) :
    (ascertain ∨ (d<decision ∧ conform)) ∧ ¬(d<decision ∧ conform) ∧ memo ∧ resent :=
  ⟨Or.inl known,fun h => Nat.not_lt_of_le late h.1,duties⟩
--@ 26283 26284 | 州长审查及列举州职认证均须至少五名参事，州长不能充抵第五名 | 仅限首句列举的认证事项
theorem councilFloor (others : Nat) : 5 ≤ others ↔ 6 ≤ others+1 := by omega
--@ 26284 26285 | 普通州选举15日17时后最早认证时，未列名当选人新报财产的三日期限至少到选后第18日 | 未报且非特别选举，无重计，日历日模型
theorem writeInDeadline (day minute : Nat) (ok : day>15 ∨ day=15 ∧ minute>1020) :
    18 ≤ day+3 := by omega
--@ 26280 26287 | 总统选举人票记录十五日内传送、传送后十日内审查，选后至审查累计至多25日 | 不以审查日推定公告日，未处理联邦期限
theorem electorReview (sent reviewed : Nat) (s : sent≤15) (r : reviewed≤sent+10) :
    reviewed≤25 := by omega
--@ 26287 26288 | 选举人争议申请和听证窗口串联，听证最迟日恰与无争议时公告后14日期满日重合 | 比较不同分支，收到争议通知时不得直接推定当选
theorem contestHearing (petition hearing : Nat) (p : petition≤7)
    (minWait : petition+3≤hearing) (limit : hearing≤petition+7) :
    3≤hearing ∧ hearing≤14 ∧ (hearing=14 ↔ petition=7 ∧ hearing=petition+7) := by omega
--@ 26287 26288 | 公告及争议申请共同的五分之一门槛对非整除票数须向上取整 | 仅比较票数门槛，另须公告、争议、程序要件
theorem fifthThreshold (total votes : Nat) :
    total ≤ 5*votes ↔ (total+4)/5 ≤ votes := by omega

--@ 26445 26451 | 在倒数第七日上午10时住院揭示特殊送达和延后申请的分界 | 受罚则约束下已声明，机构适格，仅验证时间
theorem admissionMorning : admittedRoute 7 ∧ ¬lateApplication 7 600 :=
  (hospitalGap 7 600).mpr (by decide)
--@ 26349 | 登记人数恰为四万时，周末两日各五小时不足且非周末没有文字分档 | 只作人数与营业时数算术，不推断免除
theorem fortyThousand : ¬weekdayBand 40000 ∧ ¬weekend 40000 5 5 := by
  unfold weekdayBand weekend
  omega
--@ 26445 26451 26453 | 医疗机构获准替代送票人须书面指定且非候选人，取回后仍须立即送交 | 限§91B(c)及§92(c)，亲交路线已选定且有时间
theorem agentChain (permission written candidate same immediate : Prop)
    (granted : permission) (nominated : written) (eligible : ¬candidate) :
    (permission ∧ written ∧ ¬candidate ∧ same ∧ immediate) ↔ same ∧ immediate := by
  simp [granted,nominated,eligible]
--@ 26456 26349 | 提前开封投入计票器的公开操作与禁止提前得出或公布结果可以同时满足 | 限已按规章办理、提前两个营业日公告、上锁不查验，严格闭票后
theorem advanceCount (opening close computed announced : Nat)
    (early : opening<close) (safe : close<computed) (releaseTime : computed≤announced) :
    opening<computed ∧ close<announced := by omega
end MA.Election40
#print axioms MA.Election40.weekdayHoles
#print axioms MA.Election40.weekendContrast
#print axioms MA.Election40.oneWeekendDay
#print axioms MA.Election40.splitWeekend
#print axioms MA.Election40.extraWeek
#print axioms MA.Election40.siteVsCall
#print axioms MA.Election40.simultaneous
#print axioms MA.Election40.localOpt
#print axioms MA.Election40.halfRequest
#print axioms MA.Election40.securityScope
#print axioms MA.Election40.twoDispatches
#print axioms MA.Election40.facilityDelay
#print axioms MA.Election40.differentPaths
#print axioms MA.Election40.strictFifth
#print axioms MA.Election40.accommodationGap
#print axioms MA.Election40.permanentMail
#print axioms MA.Election40.replacementImplies
#print axioms MA.Election40.replacementGap
#print axioms MA.Election40.noonSplit
#print axioms MA.Election40.replacementCount
#print axioms MA.Election40.hospitalGap
#print axioms MA.Election40.institutionReturn
#print axioms MA.Election40.facilityDesignation
#print axioms MA.Election40.proxyVisit
#print axioms MA.Election40.hearingOpportunity
#print axioms MA.Election40.dispatchSameDay
#print axioms MA.Election40.dispatchEarlier
#print axioms MA.Election40.overseasID
#print axioms MA.Election40.provisionalChoice
#print axioms MA.Election40.statusLag
#print axioms MA.Election40.domesticOverlap
#print axioms MA.Election40.nextMorning
#print axioms MA.Election40.minuteEdge
#print axioms MA.Election40.closeInstant
#print axioms MA.Election40.foreignInterior
#print axioms MA.Election40.statePriority
#print axioms MA.Election40.waiverGap
#print axioms MA.Election40.posthumousLate
#print axioms MA.Election40.assistedReview
#print axioms MA.Election40.familyReview
#print axioms MA.Election40.harmlessReading
#print axioms MA.Election40.cureText
#print axioms MA.Election40.strikeR
#print axioms MA.Election40.challengeException
#print axioms MA.Election40.inventory
#print axioms MA.Election40.nestedEnvelopes
#print axioms MA.Election40.countRemedy
#print axioms MA.Election40.localInstructions
#print axioms MA.Election40.petitionLead
#print axioms MA.Election40.listAfter
#print axioms MA.Election40.correctionDay
#print axioms MA.Election40.unsealedCopy
#print axioms MA.Election40.councilFloor
#print axioms MA.Election40.writeInDeadline
#print axioms MA.Election40.electorReview
#print axioms MA.Election40.contestHearing
#print axioms MA.Election40.fifthThreshold
#print axioms MA.Election40.admissionMorning
#print axioms MA.Election40.fortyThousand
#print axioms MA.Election40.agentChain
#print axioms MA.Election40.advanceCount
