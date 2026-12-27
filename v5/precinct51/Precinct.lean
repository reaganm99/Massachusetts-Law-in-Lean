import Std
namespace MA.Precinct51


-- Two routes to the Address Confidentiality Program. Only the occupational
-- route is considered for professionals who do not meet the survivor test.
abbrev mayApply (ordinary recommended eligibleHealth : Bool) :=
  (ordinary = true ∧ recommended = true) ∨ eligibleHealth = true
abbrev protectedService (licensed here lawful below discrimination : Bool) :=
  licensed = true ∧ here = true ∧ lawful = true ∧ below = false ∧ discrimination = false

--@ 21850 17238 | 州内合格持证人提供许可服务，低于专业标准或违反反歧视法任一均排除这一路径，不能仅凭病人州外排除 | 限在麻州实际提供的法定服务类别，非保险、协助和其他分支，未推断外州责任
theorem providerExclusions (below bias : Bool) :
    (¬ protectedService true true true below bias) ↔ below = true ∨ bias = true := by
  cases below <;> cases bias <;> decide



--@ 21851 17223 17238 17239 | 若把普通申请推荐要求套用于医疗职业路径，错误排除恰为符合职业路径却无推荐的申请 | 只比较能否申请，免推荐不直接等于免所有文件；补助人签名按实际有协助时另核
theorem wrongRoute (o r h : Bool) :
    (mayApply o r h ∧ ¬ ((o = true ∨ h = true) ∧ r = true))
    ↔ h = true ∧ r = false := by
  cases o <;> cases r <;> cases h <;> decide



abbrev screening (resident route evidence alternate : Bool) :=
  resident = true ∧ route = true ∧ (evidence = true ∨ alternate = true)
--@ 17225 17239 21851 | 同为本州居民且有可采证明，无受害经历的职业申请人在分别核准规则下通过本组门槛，合并两套必要条件则被拒 | 假定其余书面材料、安全说明、监护等齐备，替代证明已经获准；不把通过门槛说成当然发证
theorem distinctCertification (activity primary alt : Bool) :
    (screening true activity primary alt ∧ ¬ screening true false primary alt)
    ↔ activity = true ∧ (primary = true ∨ alt = true) := by
  simp [screening]



abbrev assistantLive (years : Nat) (left terminated : Bool) :=
  years < 2 ∧ left = false ∧ terminated = false
abbrev participantLive (years : Nat) (ended : Bool) :=
  years < 4 ∧ ended = false
--@ 17224 17225 21851 | 同日签发无终止且仍任职时，参与人有效而协助人初证到期是第二周年至第四周年前 | 已过完整周年，未续期，参与人提交和获证同日；离职立即终止与可裁量终止分开
theorem twoTerms (y : Nat) :
    (participantLive y false ∧ ¬ assistantLive y false false) ↔ 2 ≤ y ∧ y < 4 := by
  simp [participantLive,assistantLive]; omega


-- Distinct dates are anniversary ordinals, never years times 365.
abbrev live (endDay today : Nat) (cancelled : Bool) := today < endDay ∧ cancelled = false
abbrev timelyNotice (sent expiry : Nat) := sent + 30 ≤ expiry
--@ 21851 17225 17239 | 四年按提交或按认证起算，两种终期在查询日分类不同的必要充分条件是未提前终止且查询日在两终期之间 | 只比较已获证后的同日状态，终点用不含届满日的周年日序；若提交被解释为认证同日则差集为空
theorem startMatters (fileEnd certEnd day : Nat) (h : fileEnd ≤ certEnd) (stop : Bool) :
    (¬ (live fileEnd day stop ↔ live certEnd day stop)) ↔
    stop = false ∧ fileEnd ≤ day ∧ day < certEnd := by
  cases stop <;> simp [live] <;> omega



--@ 21851 17225 17239 17232 17246 | 两个截止口径对续期提示是否及时的分歧恰为提前三十日平移后的区间，即便提示当天资格判断相同 | 未续未撤销，给定两个周年日序，按自然日比较；不假定行政上必有延迟
theorem noticeShift (f c s : Nat) :
    (timelyNotice s c ∧ ¬ timelyNotice s f) ↔ f < s + 30 ∧ s + 30 ≤ c := by
  unfold timelyNotice; omega



--@ 21851 17232 17246 17225 17239 | 若认证较申请晚十日，两套规则在发提示日都认定有效，却对提示及时性相反，随后才出现资格分歧 | 日序原点设为提交的第四周年前一百日，无闰日夹点，不主张实际获证延迟
theorem shiftedExample :
    live 100 75 false ∧ live 110 75 false ∧
    ¬ timelyNotice 75 100 ∧ timelyNotice 75 110 ∧
    ¬ live 100 105 false ∧ live 110 105 false := by decide


abbrev requiredSubstitute (need onlyUse exemption pending : Bool) :=
  pending = true ∨ ¬ (need = true ∧ onlyUse = true ∧ exemption = true)
--@ 21853 17227 17229 17241 17243 | 必要性及用途限制均满足也不能代替收到书面豁免；审查或上诉中仍接受替代地址 | 已示原卡并为新公共记录提出请求，书面豁免指覆盖本记录的有效决定，缺少义务不等于必须拒绝
theorem exemptionPending (written pending : Bool) :
    requiredSubstitute true true written pending ↔ written = false ∨ pending = true := by
  cases written <;> cases pending <;> decide



--@ 21853 17229 17243 | 把两个豁免实质条件取其一即足，在无在审事项且误发豁免的反事实中恰在两条件异值时改变审核 | 测试审查表，法定决定仍属权限；不是已查到误发事件
theorem bothGrounds (need limit : Bool) :
    (requiredSubstitute need limit true false ∧ (need = true ∨ limit = true)) ↔
    need ≠ limit := by cases need <;> cases limit <;> decide


abbrev adequateNotice (emergency immediate : Bool) (lead : Nat) :=
  7 ≤ lead ∨ (emergency = true ∧ immediate = true)
--@ 17226 17240 17230 17244 | 两项目书面变更通知，忽略突发事件补救会在不足七日但属不可预见且事后立即通知时多触发取消分支 | 只算联系方式变更，立即是事实判断，预告与即时补救覆盖同一个变化
theorem emergencySaves (short : Nat) (urgent prompt : Bool) :
    (adequateNotice urgent prompt short ∧ ¬ 7 ≤ short) ↔
    short < 7 ∧ urgent = true ∧ prompt = true := by
  cases urgent <;> cases prompt <;> simp [adequateNotice] <;> omega


def requiredAddress (vehicle : Bool) : Nat := if vehicle then 1 else 0
--@ 17228 17242 17230 17244 | 通常替代邮址与专用车辆街址不能任意互换，同一地址代码无法同时符合两类用途 | 两种指定地址确实不同，车辆包括驾照、登记、车险及车辆消费税；未判断个别豁免
theorem oneCodeFails : ¬ ∃ a, a = requiredAddress true ∧ a = requiredAddress false := by
  simp [requiredAddress]


--@ 21852 17230 17244 | 仅看更名一项，法条失证文字与规章强制取消项目的差集恰在已更名且及时告知 | 比较单个明列触发项，不把未命中当作继续有效；法条首句与分项用语有别，提供文件可另申请
theorem rename (changed timely : Bool) :
    (changed = true ∧ ¬ (changed = true ∧ timely = false)) ↔
    changed = true ∧ timely = true := by cases changed <;> cases timely <;> decide


abbrev signedBy (signed dated : Bool) (received deadline : Nat) :=
  signed = true ∧ dated = true ∧ received ≤ deadline
--@ 17236 17250 17230 17244 | 修规同意书以收到为准，改用寄出日会在已签已注明日期且途中越过指定时点时漏掉取消事由 | 已收到明确通知，时点含日和时，不排除上诉，非申请书有效期
theorem lateAgreement (s d : Bool) (posted received cutoff : Nat) :
    (signedBy s d posted cutoff ∧ ¬ signedBy s d received cutoff) ↔
    s = true ∧ d = true ∧ posted ≤ cutoff ∧ cutoff < received := by
  cases s <;> cases d <;> simp [signedBy] <;> omega



def appealTo (health : Bool) (days : Nat) : Nat :=
  if 30 < days then 0 else if health then 1 else 2
--@ 17231 17245 | 两项目按相同书面期限但复议机关不同，三十日内普通路径五人委员会、职业路径项目经理 | 代码0逾本条时限，1经理，2委员会；拒证或取消，无暂停顺延，不以复议等同维持
theorem appealBody (days : Nat) :
    (appealTo true days ≠ appealTo false days) ↔ days ≤ 30 := by
  unfold appealTo; split <;> simp_all



--@ 17229 17243 17231 17245 | 相同拒绝日基准下，机构附新资料重提豁免仍及时而个人书面复议超时的日期为31至60日 | 不同事项的时钟不可混用，假定提交当日收讫，均含末日
theorem agencyNotPerson (n : Nat) (h : Bool) :
    (n ≤ 60 ∧ appealTo h n = 0) ↔ 31 ≤ n ∧ n ≤ 60 := by
  unfold appealTo; cases h <;> split <;> simp <;> omega


abbrev forward24 (served court : Bool) (hours : Nat) :=
  (served = true ∨ court = true) → hours ≤ 24
--@ 17233 17234 17247 17248 | 送达文书与有法院回邮地址来函独立触发二十四小时转寄，只在二者兼具时检查会漏掉异值且迟转的情形 | 已向州务卿有效送达或符合来函条件，仍有效参与，整小时；不推论只有这些邮件应转寄
theorem independentClocks (service court : Bool) (elapsed : Nat) :
    (((service = true ∧ court = true) → elapsed ≤ 24) ∧ ¬ forward24 service court elapsed)
    ↔ service ≠ court ∧ 24 < elapsed := by
  cases service <;> cases court <;> simp [forward24]


-- §5 restricts inspection/copying. Whether that is the SAME act required by
-- the disclosure provision is explicit. No real protected address is used.
abbrev exceptions (chief commissioner ordered fraud : Bool) :=
  chief = true ∨ commissioner = true ∨ ordered = true ∨ fraud = true
abbrev required (chief ordered suspicion : Bool) :=
  chief = true ∨ ordered = true ∨ suspicion = true
abbrev canPerform (ban duty : Prop) :=
  ∃ act : Bool, (ban → act = false) ∧ (duty → act = true)


--@ 21854 17235 17249 | 若规章要求的披露必须是同一法定受控查阅或复制，则无可行决定恰在有规避执法的合理根据而四项法定例外均不具备 | 比较同一地址、机关归属及接收主体，假设两种命令和警长请求均满足各自要件；排除其他授权，是否同一行为保留为参数
theorem inspectionGap (chief comm order fraud suspicion sameAct : Bool) :
    (¬ canPerform (sameAct = true ∧ ¬ exceptions chief comm order fraud)
       (required chief order suspicion)) ↔
    sameAct = true ∧ suspicion = true ∧ ¬ exceptions chief comm order fraud := by
  have feasible (ban duty : Prop) : canPerform ban duty ↔ ¬ (ban ∧ duty) := by
    classical
    constructor
    · rintro ⟨v,b,r⟩ ⟨u,w⟩
      have a := b u
      have e := r w
      simp_all
    · intro h
      by_cases d : duty
      · exact ⟨true,fun b => False.elim (h ⟨b,d⟩),fun _ => rfl⟩
      · exact ⟨false,fun _ => rfl,fun u => False.elim (d u)⟩
  rw [feasible]
  unfold required exceptions
  grind





--@ 21854 17235 17249 | 同一无请求无命令事实若能采取不开放查阅复制的披露方式，逻辑不可满足性即消失 | 只是范围敏感性，未确认任何具体披露方式合法，地址与证据均为虚设
theorem mediumMatters :
    (¬ canPerform (true = true ∧ ¬ exceptions false false false false)
      (required false false true)) ∧
    canPerform (false = true ∧ ¬ exceptions false false false false)
      (required false false true) := by
  exact ⟨(inspectionGap false false false false true true).mpr (by decide),
    ⟨true,by simp,fun _ => rfl⟩⟩


--@ 21854 17235 17249 | 法定有条件机关申请可落入地址查阅禁令例外但未自动触发规章列明的强制披露，申请卷仍免法定公开 | 只取机关首长指定、必要性、方式均符合的请求，排除执法等其他触发，查阅地址不同于要求公开申请卷
theorem exceptionNotDuty (comm : Bool) :
    (exceptions false comm false false ∧ ¬ required false false false) ↔ comm = true := by
  constructor
  · simp [exceptions]
  · intro h
    exact ⟨Or.inr (Or.inl h), by simp [required]⟩


abbrev rulePower (authorized necessary : Bool) := authorized = true ∧ necessary = true
abbrev consulted (health survivors civil healthOrgs : Bool) :=
  health = true ∧ survivors = true ∧ civil = true ∧ healthOrgs = true
--@ 21856 17222 17237 | 项目经理权限同时有法定范围与必要性两门槛，不能替代州务卿制定执行规章时逐一咨询的义务 | 仅检查制定程序，咨询输入分别为卫生主管、幸存者组织、民权组织及其余法列组织全体，不要求同意，不类推到表格
theorem consultationSeparate (surv civil rest : Bool) :
    (rulePower true true ∧ ¬ consulted true surv civil rest) ↔
      surv = false ∨ civil = false ∨ rest = false := by
  cases surv <;> cases civil <;> cases rest <;> decide


--@ 21852 21851 17230 17244 | 知情虚假申请触发法定取消，规章单项未明列知情门槛，两个文字条件差集为不知情而内容虚假 | 只比较申请中虚假陈述，不含其他误导或另行事由，未裁断是否应读入主观过错
theorem stateOfMind (falseStatement knowing : Bool) :
    (falseStatement = true ∧ ¬ (falseStatement = true ∧ knowing = true)) ↔
      falseStatement = true ∧ knowing = false := by
  cases falseStatement <;> cases knowing <;> decide


abbrev identitySwitch (filingStatus confidentialEvidence : Bool) :=
  filingStatus = true ∨ confidentialEvidence = true
--@ 21851 26045 26060 26041 17225 17239 | 在提交四周年至认证四周年之间，若无另三项证据，街道清单与登记宣誓书的项目保护判断会随期限选择改变 | 单独考察仍有效项目成员分支，排除其他保护与续证；第37条年度册未列该第四项，不能据此公布
theorem privacyPropagation (other : Bool) (f c day : Nat) :
    (identitySwitch (decide (day < c)) other ∧ ¬ identitySwitch (decide (day < f)) other)
      ↔ other = false ∧ f ≤ day ∧ day < c := by
  cases other <;> simp [identitySwitch] <;> omega



-- Residents, street lists, and the separate voting lists. Never feed
-- identifying input into these tests. Ages fixed at relevant snapshots.
abbrev survey (boston : Bool) (age : Nat) := (if boston then 17 else 3) ≤ age
abbrev building (condo : Bool) (units age : Nat) :=
  (condo = true ∨ 8 < units) ∧ 3 ≤ age
abbrev sendSchool (boston : Bool) (age : Nat) := boston = false ∧ 3 ≤ age ∧ age ≤ 21
abbrev street (boston : Bool) (age : Nat) := survey boston age ∧ 17 ≤ age
--@ 26000 26045 26048 | 波士顿合格多户住宅应向选务机关报住户，但该市居民普查年龄门槛尚未达到的恰为三至十六岁 | 限年初确居、产权公寓或出租住宅群，多户业主申报另有接收机关，未推断可公开儿童资料
theorem bostonBuilding (condo : Bool) (n a : Nat) :
    (building condo n a ∧ ¬ survey true a) ↔
    (condo = true ∨ 9 ≤ n) ∧ 3 ≤ a ∧ a ≤ 16 := by
  cases condo <;> simp [building,survey] <;> omega




--@ 26000 26048 | 八套以下含八套的产权公寓和出租住宅群有不同报告义务，波士顿或无登记官的城市改收件人不改此门槛 | 仅所有人负责的多户定义，不适用旅馆、养老机构或校园的其他身份
theorem premises (n a : Nat) :
    (building true n a ∧ ¬ building false n a) ↔ 3 ≤ a ∧ n ≤ 8 := by
  simp [building]; omega


--@ 26045 26087 26023 | 同属学委会名单和十七岁居民名册且可由临时助理协办列册者，年龄交集为十七至二十一岁 | 非波士顿、无特别法或保密事由，居民名册以标志另示登记状态，不能以列入推定投票资格
theorem schoolIntersection (a : Nat) :
    (sendSchool false a ∧ street false a ∧ 17 ≤ a) ↔ 17 ≤ a ∧ a ≤ 21 := by
  simp [sendSchool,street,survey]; omega




abbrev officialFields (registered marked foreign nation : Bool) :=
  (registered = true → marked = true) ∧ (foreign = true → nation = true)
--@ 26095 26087 | 居民名单送公职人员的附加字段，漏登记符号或漏外国籍两缺陷独立，不能一律按美国公民未登记处理 | 固定名单内十七岁以上，其他地址、出生、职业字段与楼号齐备；未断言一人可同时既登记又不合格
theorem fieldLoss (r m f n : Bool) :
    ¬ officialFields r m f n ↔
      (r = true ∧ m = false) ∨ (f = true ∧ n = false) := by
  cases r <;> cases m <;> cases f <;> cases n <;> decide


abbrev subdivision (city : Bool) (pop : Nat) := city = true ∨ 5000 < pop
abbrev decennial (city divided : Bool) (pop year : Nat) :=
  (city = true ∨ (12000 ≤ pop ∧ divided = true)) ∧
   1944 ≤ year ∧ (year - 1944) % 10 = 0
--@ 26087 26091 | 2024既分区镇按最小选举区整序而不触发第63条定期交划区名单的区间为5001至11999人 | 固定同口径人口和1944起十年序列，排除另行请求及特别法，不判别其他重划法源
theorem twoPopulationCuts (n : Nat) :
    (subdivision false n ∧ ¬ decennial false true n 2024) ↔
      5001 ≤ n ∧ n < 12000 := by
  simp [subdivision,decennial]
  <;> omega



--@ 26091 | 只按双年选举触发会把2026错列入定期交件，下一周期为2034 | 已分区并满一万二千人的镇，其他年份请求分支另行处理
theorem offCycle (n : Nat) (h : 12000 ≤ n) :
    ¬ decennial false true n 2026 ∧ decennial false true n 2034 := by
  simp [decennial,h]


abbrev corrected (sworn credible : Bool) (time close : Nat) :=
  sworn = true ∧ credible = true ∧ time < close
def bookEntry (established requested special : Bool) :=
  established && requested && !special
--@ 26096 26002 | 元旦应列未列居民可经宣誓补列，即使已在截止前宣誓并补列，仍可能未请求证明而不触发专册记载 | 已信服，模型明确宣誓时间，无特别法，取仅依请求发证的实现，不排除其他途径发证
theorem certificateNeeded (ask : Bool) (t endAt : Nat) :
    (corrected true true t endAt ∧
      bookEntry (decide (t < endAt)) ask false = false) ↔ t < endAt ∧ ask = false := by
  cases ask <;> simp [corrected,bookEntry] <;> omega


--@ 26007 | 特别法与本章规定同一公职行为的不同日期取较早者，单采本章会宽放的日期精确落在两者间 | 仅同一机关行为，非直接缩短私人申请或宣誓时限；元旦与四月一日居住基准日替换另论
theorem earlierOfficialAct (ordinary localDate act : Nat) :
    (act ≤ ordinary ∧ ¬ act ≤ min ordinary localDate) ↔
    localDate < act ∧ act ≤ ordinary := by omega


abbrev approvedHelp (boston police approved : Bool) :=
  approved = true ∧ (boston = false ∨ police = true)
--@ 26006 | 获对应批准后，波士顿与一般地区在第14A条明列协助渠道的差集是非警察的其他适格协助人 | 波士顿为市长批准，区分协助访查与承担收件的机关，不排其他授权
theorem helpDiffers (police ok : Bool) :
    (approvedHelp false police ok ∧ ¬ approvedHelp true police ok)
    ↔ ok = true ∧ police = false := by
  cases police <;> cases ok <;> decide



def deliverTo (boston otherCityNoBoard : Bool) := boston || otherCityNoBoard
--@ 26048 26000 26041 | 特定城市由选举机关承接房屋报告与年度册义务，错误只为波士顿切换会遗漏其他无登记官城市 | 非波士顿输入指另一座无登记官的城市，承接机关也可为具同等职权者
theorem successor (b c : Bool) :
    (deliverTo b c = true ∧ b = false) ↔ b = false ∧ c = true := by
  cases b <;> cases c <;> decide


abbrev noName (protectedRoute safetyPersonnel requested : Bool) :=
  protectedRoute = true ∨ (safetyPersonnel = true ∧ requested = true)
--@ 26045 26046 17447 | 若公开登记时必须宣读每名登记者姓名且保密条款涵盖同次宣读，则按字面并行无解恰在保护事由或公职安保人员已申请 | 限同次同名同一听众，未采特别规范优先、非公开方式或范围限缩前的诊断；不声称行政实践泄露姓名
theorem nameCollision (protectedRoute safety ask : Bool) :
    ¬ canPerform (noName protectedRoute safety ask) True ↔
      protectedRoute = true ∨ (safety = true ∧ ask = true) := by
  cases protectedRoute <;> cases safety <;> cases ask <;>
    simp [canPerform,noName] <;> grind



--@ 26045 26046 17447 | 选择保密优先时存在唯一符合调整后宣读规则的布尔决定 | 明示优先假设，适用于单次姓名宣读，未证明解释为司法定论
theorem specificPriority (r e n : Bool) :
    ∃ spoken : Bool, (noName r e n → spoken = false) ∧
      (¬ noName r e n → spoken = true) ∧
      ∀ other : Bool, (noName r e n → other = false) →
        (¬ noName r e n → other = true) → spoken = other := by
  by_cases h : noName r e n
  · exact ⟨false, fun _ => rfl, fun j => (j h).elim,fun _ a _ => (a h).symm⟩
  · exact ⟨true, fun j => (h j).elim, fun _ => rfl,fun _ _ b => (b h).symm⟩



--@ 26045 26068 17502 | 一般地区普查与附拨款中央数据库年龄下限一致，波士顿本地来源与中央三岁口径在三至十六岁分离 | 限已拨款且按中央居民字段独立列要求，未推断州无其他收集渠道或可向公众提供
theorem centralAge (b : Bool) (age : Nat) :
    (age ≥ 3 ∧ ¬ survey b age) ↔ b = true ∧ 3 ≤ age ∧ age < 17 := by
  cases b <;> simp [survey] <;> omega


abbrev centralAccess (listed designated reasonable : Bool) (fee cost : Nat) :=
  (listed = true ∨ designated = true) ∧ reasonable = true ∧ fee ≤ cost
--@ 26068 26082 | 当地州级政党委可免费取得投票册，中央资料指定收费路径的成本上限不必为零 | 不同记录，给定符合资格及合理性，未排除中央免费，无地址保护或其他保密事由
theorem pricing (fee cost : Nat) :
    (centralAccess true false true fee cost ∧ fee ≠ 0) ↔ 0 < fee ∧ fee ≤ cost := by
  simp [centralAccess]; omega



abbrev formsRequired (asked eligible registered : Bool) :=
  asked = true ∧ eligible = true ∧ registered = false
--@ 26071 26062 | 符合条件未登记者申请表须可得，入籍文件自愿出示后须记录；二者独立，非取得表格前置条件 | 假定年度调查与后续登记同人，未出示时不排除其他资格查验
theorem noCompelledPapers (ask produced recorded : Bool) :
    (formsRequired ask true false ∧ ¬ (produced = true → recorded = true)) ↔
    ask = true ∧ produced = true ∧ recorded = false := by
  cases ask <;> cases produced <;> cases recorded <;> decide


abbrev regularSession (ordered clearAccess requested enough : Bool) :=
  ordered = true ∧ clearAccess = true ∧ (requested = true → enough = true)
--@ 26076 26078 | 即使现场已井然且通道畅通，提出请求后未派足警察仍不满足合并职责 | 区分登记官维持秩序与警察主管依请求派足员两主体，不定义何为足够
theorem detailRequest (asked enough : Bool) :
    ¬ regularSession true true asked enough ↔ asked = true ∧ enough = false := by
  cases asked <;> cases enough <;> decide



abbrev commission (l r : Nat) := l = 2 ∧ r = 2
abbrev capped (l r : Nat) := l ≤ 2 ∧ r ≤ 2 ∧ 0 < l ∧ 0 < r
--@ 26010 26011 26013 | 四席均分属两大党时各党不超二人且均有代表等价于一党两席 | 分别比较第16A条选举委员会与第17条四人登记委员会的席位限制，不合并机构；无其他党派或未入党者
theorem fullBoard (l r : Nat) (h : l+r=4) :
    capped l r ↔ commission l r := by
  unfold capped commission; omega




--@ 26008 26013 26010 | 通常四人组书记员未入党而其余三席按二比一分配时，满足上限却不满足另一类委员会的严格对半 | 以两大党各有代表和每党至多二人作比较；不推论完整任命程序合规
theorem unenrolledClerk : capped 2 1 ∧ ¬ commission 2 1 ∧ 2+1+1=4 := by decide


abbrev chooseRemoval (one two : Nat) := (one < two ∨ two < one)
--@ 26013 26014 | 书记员与另两名登记官同党超出两人上限，任期相同则较短者测试不能选出任何人 | 已书面投诉并经告知听证，任期输入为剩余期限，不主张任期相等实际可达或不得补救
theorem tiedRemainders (a b : Nat) :
    (¬ capped (1+2) 1 ∧ ¬ chooseRemoval a b) ↔ a = b := by
  unfold capped chooseRemoval; omega


abbrev temp (remaining requests : Nat) (party written : Bool) :=
  remaining < 2 * requests ∧ party = true ∧ written = true
--@ 26021 26008 | 一席空缺时应取其余三人之书面多数；误以原四人计的差异恰为两人请求且临时任命同党而书面 | 假定死亡所致、请求者不同、任命者有权且仅检可任命门槛
theorem remainingMajority (n : Nat) (party doc : Bool) :
    (temp 3 n party doc ∧ ¬ temp 4 n party doc) ↔
    n = 2 ∧ party = true ∧ doc = true := by
  cases party <;> cases doc <;> simp [temp] <;> omega



abbrev stillInOffice (endDay qualifies now : Nat) (removed : Bool) :=
  removed = false ∧ (now < endDay ∨ now < qualifies)
--@ 26022 26010 | 两种留任条款在任期届满与继任合格之日中取较晚，不能直接按任期截断 | 固定无提前免职、有效在任和已任命继任者；合格时间含所需任命，排除特别过渡
theorem holdover (expiry next now : Nat) :
    (stillInOffice expiry next now false ∧ expiry ≤ now)
    ↔ expiry ≤ now ∧ now < next := by
  simp [stillInOffice]; omega


abbrev trained (clerk designee noticeA noticeB : Bool) :=
  clerk = true ∧ designee = true ∧ noticeA = true ∧ noticeB = true
--@ 26012 | 书记员与指定人员均完成年度培训后，仅一人通报仍不足 | 两人不同，指定人员可以是登记官或选举委员，固定培训由州组织且免费
theorem trainingFollowup (a b : Bool) :
    (¬ trained true true a b ∧ (a = true ∨ b = true)) ↔ a ≠ b := by
  cases a <;> cases b <;> decide


abbrev visiting (allow localVoter unable : Bool) :=
  allow = true ∧ localVoter = true ∧ unable = true
abbrev assistants (n : Nat) (different : Bool) :=
  n = 1 ∨ (n = 2 ∧ different = true)
--@ 26024 26050 26026 | 一名助理可被指定执行单人登记官职责，却不满足两人平衡上门登记要求 | 决定委派前已满足缺席投票开放、本地登记选民和身体障碍条件；按本项两人代表两党
theorem delegationSize (n : Nat) (opposite : Bool) :
    (visiting true true true ∧ assistants n opposite ∧ ¬ (n = 2 ∧ opposite = true))
    ↔ n = 1 := by
  cases opposite <;> simp [visiting,assistants] <;> omega


--@ 26023 26026 | 配置名册中两党人数相等，仍可挑出违法的同党二人组合恰在每党至少有二人 | 仅两党，登记官指定两名不同助理，名册整体平衡与受派组合分开
theorem rosterNotPair (left right : Nat) (h : left = right) :
    ((2 ≤ left ∨ 2 ≤ right) ∧ ¬ assistants 2 false) ↔ 4 ≤ left + right := by
  simp [assistants]; omega


abbrev acceptablePay (byCount reduction : Bool) (appointed changed : Nat) :=
  byCount = false ∧ (reduction = true → changed < appointed)
--@ 26025 | 已获任人员不受随后减薪，按登记人数计酬即使新任也不允许 | 同日先后用时序编号，按严格之后解释，固定已完成宣誓
theorem reduction (app cut : Nat) :
    (acceptablePay false false app cut ∧ ¬ acceptablePay false true app cut) ↔
    app ≤ cut := by simp [acceptablePay]



abbrev officeException (town appointed : Bool) (pop : Nat) :=
  town = true ∧ pop < 2000 ∧ appointed = true
--@ 26027 | 小镇特定任命兼任例外在1999与2000之间翻转，民选职位不在此例外 | 只取镇经理或镇行政委员直接任命的镇职；非公证等独立例外，另满足选民条件
theorem incompatibilityBoundary (n : Nat) :
    (officeException true true n ∧ ¬ officeException true true (n+1) ∧
       ¬ officeException true false n) ↔ n = 1999 := by
  simp [officeException]; omega



def supervisors (signers sites : Nat) := if 10 ≤ signers then 2*sites else 0
--@ 26079 | 合格请愿由九人增至十人时，按登记地点而非市镇总数计算的两党监督员数增加两倍地点数 | 总督征得同意，按一年期委派职位数，不限制其他任命权
theorem tenthSigner (n : Nat) :
    supervisors 10 n - supervisors 9 n = 2*n ∧
    (supervisors 10 n = 2 ↔ n = 1) := by
  simp [supervisors]; omega



abbrev posted (state boston : Bool) (lead : Nat) :=
  (state = true ∧ boston = true) ∨ (if state then 60 else 20) ≤ lead
--@ 26082 26083 | 足够年度地方选举却不足双年州选举的首批张贴提前日为二十至五十九，波士顿州选分支例外 | 波士顿仅表示未适用该六十日义务，不判断另法；后续新增姓名另有维护义务
theorem postingWindow (b : Bool) (d : Nat) :
    (posted false b d ∧ ¬ posted true b d) ↔ b = false ∧ 20 ≤ d ∧ d < 60 := by
  cases b <;> simp [posted]



abbrev newNames (authorized localPaper principal localPrint countyPrint : Bool) :=
  principal = true ∨ (authorized = true ∧
    (if localPaper then localPrint = true else countyPrint = true))
--@ 26083 | 替代张贴仅印县报可满足这一项的条件是获准且当地无报 | 限新增普通姓名、主办公室未补贴、县报非本地报，另行保留增补名单与查阅义务
theorem countyOnly (authorized localPaper : Bool) :
    newNames authorized localPaper false false true ↔
      authorized = true ∧ localPaper = false := by
  cases authorized <;> cases localPaper <;> decide


abbrev announcedCaucus (chair caller updated partyField : Bool) :=
  (chair = true ∨ caller = true) → updated = true ∧ partyField = true
--@ 26090 26083 | 政党会议两类请求人任选其一，纵已取得最后公布的名册，仍要补后登者并带党籍 | 指合格主席或召集人已请求，限政党会议，认证与保密另外满足
theorem staleCopy (chair caller field : Bool) :
    ¬ announcedCaucus chair caller false field ↔ chair = true ∨ caller = true := by
  cases chair <;> cases caller <;> cases field <;> decide


abbrev pollLists (dual copied inactive : Bool) :=
  inactive = true ∧ (dual = true → copied = true)
--@ 26088 26080 | 即便无需双份投票册仍须备妥非活动名单，漏双份仅在要求双份时另成缺陷 | 固定应使用投票册的选举及送交其他要求满足
theorem separateList (dual copy inactive : Bool) :
    ¬ pollLists dual copy inactive ↔ inactive = false ∨ (dual = true ∧ copy = false) := by
  cases dual <;> cases copy <;> cases inactive <;> decide


def reportNumbers (regularCity stateBiennial clerkMember : Bool) :=
  (regularCity || stateBiennial,regularCity && !clerkMember)
--@ 26089 26011 | 第17条换届后市书记员不再为成员，通常市选须同时向州务卿与市书记员报数 | 限通常市选或双年州选的两个报送主体，非其他市选，登记终日后，区级细数齐备
theorem dualReporting (localVote state : Bool) :
    reportNumbers localVote state false = (true,true) ↔ localVote = true := by
  cases localVote <;> cases state <;> decide



-- Census division: no assumption that a city and a town are interchangeable.
abbrev divisionYear (year : Nat) := 2001 ≤ year ∧ (year - 2001) % 10 = 0
--@ 26256 26404 26091 | 2001年起十年一次的市镇划分周期与1944年起十年一次的选民名单交付周期不重合 | 限常规法定周期、排除请求交件、特别法、临时改期或其他年份另行变更
theorem distinctCycles (y : Nat) :
    ¬ (divisionYear y ∧ decennial true true 12000 y) := by
  unfold divisionYear decennial; omega



abbrev mandated (pop : Nat) (already directed : Bool) :=
  6200 ≤ pop ∨ already = true ∨ directed = true
abbrev canDiscontinue (pop : Nat) (frozen : Bool) := pop < 6200 ∧ frozen = false
--@ 26404 26416 26447 26461 | 不满6200人的已分区镇即使未获大会指示也进入定期划分义务，同时可能符合另行撤销许可的人口门槛 | 目的相同的冻结先排除；不同决定时点，两项并存不等于同一时刻必须划又必须撤
theorem smallDivided (n : Nat) (hasParts freeze : Bool) :
    (mandated n hasParts false ∧ canDiscontinue n freeze) ↔
    n < 6200 ∧ hasParts = true ∧ freeze = false := by
  cases hasParts <;> cases freeze <;> simp [mandated,canDiscontinue] <;> omega



--@ 26404 26447 | 恰在6199增至6200时，原本无分区且无大会指示的镇从不强制进入强制分区 | 无宪法用途冻结，仅比较法定人数阈值，不把撤销许可理解为未分区也有可撤对象
theorem threshold (n : Nat) :
    (¬ mandated n false false ∧ mandated (n+1) false false) ↔ n = 6199 := by
  simp [mandated]; omega


abbrev capacity (people parts : Nat) := people ≤ 4000 * parts
--@ 26341 26404 | 一万人以下且至少6200人的镇，两个选区在人口上限上够用的精确区间截至8000人；同样下界适用于单个市辖区 | 仅人数必要条件，不以平均替代每区合规、连片、边界、人口大致相等或同区限制
theorem twoOrThree (n : Nat) (lo : 6200 ≤ n) (hi : n < 10000) :
    ¬ capacity n 1 ∧ (capacity n 2 ↔ n ≤ 8000) ∧ capacity n 3 := by
  unfold capacity; omega



--@ 26341 26378 | 同一市辖区仅两块、分属两个国会选区且人口合计不超四千时，人数容许合一而跨界限制仍阻止合一 | 两块各有正人口且在不同国会区，未判断两块单立是否完整合法
theorem crossDistrict (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    (capacity (a+b) 1 ∧ ¬ (a = 0 ∨ b = 0)) ↔ a+b ≤ 4000 := by
  unfold capacity; omega


def continuation (city splitCore splitCouncil : Bool) :=
  splitCore || (city && splitCouncil)
--@ 26341 26461 | 划区完成后仅跨州长顾问选区时，市辖区与镇在继续保持不变的明列范围不同 | 专比各末句，其他三类选区均不跨，假设宪法继续使用期；不推论可立即重划
theorem councilOnly (core council : Bool) :
    (continuation true core council ≠ continuation false core council)
    ↔ core = false ∧ council = true := by
  cases core <;> cases council <;> decide


abbrev remediation (notice presentation council : Nat) :=
  notice ≤ 35 ∧ notice ≤ presentation ∧ presentation ≤ notice+7 ∧
    presentation ≤ council ∧ council ≤ presentation + 7
--@ 26256 26404 | 城市缺陷通知、提建议、议会处理三个期限都用满时，窗口终点正等于第49日，镇一般补正外限亦为第49日 | 从向州务卿通知之末日起算，假定当日送达，未加送达缓冲；行政命令与地方逾期接管另计
theorem noSlack (n p c : Nat) (h : remediation n p c) :
    c ≤ 49 ∧ (c = 49 ↔ n = 35 ∧ p = 42 ∧ c = p + 7) := by
  unfold remediation at h; omega



--@ 26256 26404 | 通知若在第35日发出而次日才收到，两个七日均用满将越过第49日；接管十五日与单区大镇明列第64日同终点 | 示范时钟错位，按第35日作最后通知日，不推论市长可无视独立外限或主事人另行期限
theorem deliveryLag (lag : Nat) :
    (49 < (35+lag)+7+7 ↔ 0 < lag) ∧ (49+15:Nat) = 64 := by omega


abbrev cityMap (postedEvery mailedAll : Bool) :=
  postedEvery = true ∨ mailedAll = true
abbrev townMap (clerk : Bool) (minPublic : Nat) := clerk = true ∧ 3 ≤ minPublic
--@ 26395 26434 26257 | 变更地图已按要求另行公布并分发且即报州务卿，只给每位受影响者寄件可以替代市的公众张贴却不能代替镇的三处张贴 | 固定每区最少张贴数及镇书记员办公室条件，非投票站迁址通知
theorem mapNotPoll (n : Nat) :
    (cityMap false true ∧ ¬ townMap true n) ↔ n < 3 := by
  simp [cityMap,townMap]


abbrev needsSecretary (wardChanged created changed discontinued : Bool) :=
  wardChanged = true ∨ created = true ∨ changed = true ∨ discontinued = true
--@ 26257 26447 26434 | 仅撤销时仍须立即书面通知州务卿，不能只依据新设与更改两项判断 | 撤销依法有效，第8条新设或更改时张贴的范围不作排他推论
theorem discontinued (created changed ended : Bool) :
    (needsSecretary false created changed ended ∧ ¬ (created = true ∨ changed = true))
    ↔ created = false ∧ changed = false ∧ ended = true := by
  cases created <;> cases changed <;> cases ended <;> decide


abbrev convenienceSplit (before after day : Nat) :=
  before = after ∧ day ≤ 20
--@ 26433 26257 | 为方便投票而拆分不改变镇民代表数量和选举区域，只做到向州即时通知仍可能漏掉二十日内逐人书面通知 | 有代表制的镇，在普遍调整前，原地域保持，新投票站已定，票区标号和年底生效另查
theorem countPreserved (n d : Nat) :
    (convenienceSplit n n d ∧ ¬ convenienceSplit n (n+1) d) ↔ d ≤ 20 := by
  simp [convenienceSplit]


def ordinaryStaff (city deputies : Bool) :=
  let inspectors := if city then 4 else 2
  (2+inspectors) * (if deputies then 2 else 1)
--@ 26276 26289 26291 26374 | 普通城市十二人，采纳无副职条款后六人，通常镇八人；只免副职还未降到六人以下 | 每个投票区基本配置，排除增员、共址、豁免和特别章程；机器投票可另行裁减须顾及第13条
theorem noDeputies :
    ordinaryStaff true true = 12 ∧ ordinaryStaff false true = 8 ∧
    ordinaryStaff true false = 6 ∧ ¬ ordinaryStaff true false < 6 := by decide



abbrev partyPattern (total l r other : Nat) :=
  l+r+other=total ∧ l=r ∧ 3*other ≤ total
--@ 26298 26276 26289 26291 | 按两大党等额、其他合计至多三分之一理解，六人或八人基本配置的其他人选数只能是零或二 | 各党依法提交名单，仅计数投影，另有正副同党、正书记异党及检查员占比规则，不证明每种可排班
theorem evenOthers (l r o : Nat)
    (h : partyPattern (ordinaryStaff true false) l r o ∨
         partyPattern (ordinaryStaff false true) l r o) :
    o = 0 ∨ o = 2 := by
  simp [ordinaryStaff,partyPattern] at h; omega



abbrev appointing (lead : Nat) (written : Bool) := 0 < lead ∧ lead ≤ 42 ∧ written = true
abbrev fill (lead : Nat) (vacant ready : Bool) :=
  0 < lead ∧ lead ≤ 21 ∧ vacant = true ∧ ready = true
--@ 26311 26298 | 选前已书面认定人手不足且同岗有缺有合适人时，任命机关六周例外与书记员三周例外只在第22至42日间分离 | 按七日为周含边界，任职名单与党籍豁免为许可，非全部任职条件一并免除
theorem staffingWindows (days : Nat) :
    (appointing days true ∧ ¬ fill days true true) ↔ 22 ≤ days ∧ days ≤ 42 := by
  simp [appointing,fill]; omega


abbrev removableOnTime (city : Bool) (lead : Nat) :=
  if city then 8 ≤ lead else 0 < lead
--@ 26323 26311 | 成为本区候选而未立即辞任，选前一至七日免职满足镇选时点但不满足市选；两者均已进入三周补缺窗口 | 固定实际免职留下职位空缺且有愿任适任者，排除州选11月1日节点；补缺不能治愈迟免
theorem removeAndFill (d : Nat) :
    (removableOnTime false d ∧ ¬ removableOnTime true d ∧ fill d true true)
      ↔ 1 ≤ d ∧ d ≤ 7 := by
  simp [removableOnTime,fill]; omega


def deputyAct (absent deputyPresent : Bool) := absent && deputyPresent
def payException (opening served : Bool) := opening || served
--@ 26334 26344 | 到场副职尚未替岗也可能属于薪酬限制的例外，精确条件是出席开票站而正职未缺席 | 通常有副职制度，排除职位空缺，例外不产生具体给薪额
theorem attendancePay (absent opening : Bool) :
    (payException opening (deputyAct absent true) = true ∧ deputyAct absent true = false)
    ↔ opening = true ∧ absent = false := by
  cases absent <;> cases opening <;> decide


abbrev noDeputyFallback (noDeputy principalMissing : Bool) :=
  noDeputy = true ∧ principalMissing = true
abbrev optionalFill (adopted atOpen missing : Bool) :=
  adopted = true ∧ atOpen = true ∧ missing = true
--@ 26289 26334 26338 | 免设副职城市正职缺席触发同党资深检查员代理，可选书记员任命同时进入条件的恰是已采纳且开门时缺席 | 主任或书记员，假定两种同党人选均存在，未决定优先或任命免除永久岗位
theorem openingOverlap (adopted opening missing : Bool) :
    (noDeputyFallback true missing ∧ optionalFill adopted opening missing)
    ↔ adopted = true ∧ opening = true ∧ missing = true := by
  cases adopted <;> cases opening <;> cases missing <;> decide


abbrev ballotTeam (inspectors distinct oathA oathB : Bool) :=
  inspectors = true ∧ distinct = true ∧ oathA = true ∧ oathB = true
--@ 26339 26342 | 两名检查员不同党担任发票员仍需各自事先宣誓，漏任一人不可仅凭党派合格 | 州选或市选，均已被主管指派，假定每项已宣誓也已记录
theorem oathBoth (a b : Bool) :
    ¬ ballotTeam true true a b ↔ a = false ∨ b = false := by
  cases a <;> cases b <;> decide


abbrev pollSupervisor (signers lead : Nat) (signer committee candidate : Bool) :=
  signers = 10 ∧ 21 ≤ lead ∧ signer = false ∧ committee = false ∧ candidate = false
--@ 26345 26079 | 恰十人书面请愿且被提名者无禁止身份时，登记监督员人数触发已满足而选举监督员许可的期限要件仍欠缺当且仅当不足21日 | 两项请愿各自向适当机关、州选或市选，前者按地点、后者按列明投票区；不解释多于十人的效力
theorem supervisorPetition (d : Nat) :
    (supervisors 10 1 = 2 ∧ ¬ pollSupervisor 10 d false false false) ↔ d < 21 := by
  simp [supervisors,pollSupervisor]


abbrev challenger (state stateApp localApp partisan openNow : Bool) :=
  openNow = true ∧ (if state then stateApp = true else localApp = true ∧ partisan = true)
--@ 26441 26345 | 州与地方组织均分别委任且站点开放时，两条政党委挑战人渠道能否适用只在市镇不经党派提名时有别 | 固定各选举层次和站点，挑战人不是总督任命的监督员；保留他人依法异议
theorem appointmentLevel (p : Bool) :
    (challenger true true true p true ∧ ¬ challenger false true true p true) ↔ p = false := by
  cases p <;> decide




abbrev sharedRoster (precincts voters : Nat) := 2 ≤ precincts ∧ voters ≤ 3000
abbrev oneWarden (precincts : Nat) (voted : Bool) := precincts ≤ 5 ∧ voted = true
--@ 26346 26291 | 两至五区同楼且镇投票采纳，单主任例外可用但一般共用一套人员的上限不满足恰为超过三千人 | 全镇同楼，前者仍每区一书记员，后者仍需分票箱与名册；不推论两许可互斥
theorem coLocated (n total : Nat) (h : 2 ≤ n) :
    (oneWarden n true ∧ ¬ sharedRoster n total) ↔ n ≤ 5 ∧ 3000 < total := by
  simp [oneWarden,sharedRoster,h]


abbrev equip (city : Bool) (voters booths : Nat) :=
  voters ≤ 75 * booths ∧ (if city then 5 else 3) ≤ booths
--@ 26347 | 普通投票区同一设备数量满足镇却不足市的范围是三或四个且各自容量足够 | 一处一选区、非机器投票，按不足七十五亦须一个计算，未检围栏距离及耗材
theorem equipmentDifference (v b : Nat) :
    (equip false v b ∧ ¬ equip true v b) ↔ 3 ≤ b ∧ b ≤ 4 ∧ v ≤ 75*b := by
  simp [equip]; omega



--@ 26347 26374 | 机器投票只需一处供受质疑者标记，不等于普通纸票标记处合格，也不等于其他电子系统所需专用单元足够 | 分开三类场景，只比数量，专用单元按每125人向上计，不从人数豁免推断设备豁免
theorem specialUnits (v : Nat) :
    (¬ equip false v 1 ∧ ¬ v ≤ 125 * 1) ↔ 126 ≤ v := by
  simp [equip]; omega


--@ 26348 26346 | 投票结束仍在计票时，楼内售酒禁令继续适用，而已采纳的国旗展示时段已结束 | 同一被指定建筑，假设展示时段只取投票时间，其他酒类规定不在范围
theorem afterPoll (openPoll counting : Bool) :
    ((openPoll = true ∨ counting = true) ∧ ¬ (true = true ∧ openPoll = true))
      ↔ openPoll = false ∧ counting = true := by
  cases openPoll <;> cases counting <;> decide


abbrev stationLead (special : Bool) (n : Nat) :=
  (if special then 10 else 20) ≤ n
--@ 26346 26082 | 波士顿以外双年州选投票站按二十日前指定，若用同一日才贴投票名册，迟延精确发生在提前20至59日 | 有选区的镇，固定一般时限，无特别法；不得混同名册和站址公告
theorem stationNotList (n : Nat) :
    (stationLead false n ∧ ¬ posted true false n) ↔ 20 ≤ n ∧ n < 60 := by
  simp [stationLead,posted]


-- 950 CMR 51.02(2)(a), printed row 510–1,000. Scope is table coverage,
-- not exemption from federal or state accessibility law.
abbrev listedRow (n : Nat) :=
  (1 ≤ n ∧ n ≤ 25) ∨ (26 ≤ n ∧ n ≤ 50) ∨ (51 ≤ n ∧ n ≤ 75) ∨
  (76 ≤ n ∧ n ≤ 100) ∨ (101 ≤ n ∧ n ≤ 150) ∨ (151 ≤ n ∧ n ≤ 200) ∨
  (201 ≤ n ∧ n ≤ 300) ∨ (301 ≤ n ∧ n ≤ 400) ∨ (401 ≤ n ∧ n ≤ 500) ∨
  (510 ≤ n ∧ n ≤ 1000) ∨ 1001 ≤ n
--@ 17468 17467 | 有场内停车的联邦投票站，按州规逐行精确匹配时恰有501至509九个正整数无行可用 | 限州PDF表的覆盖性，非法律真空；该表转引联邦标准，1991年4.1.2(5)与2010年208.2均自501起
theorem tableHole (n : Nat) (pos : 0 < n) :
    ¬ listedRow n ↔ 501 ≤ n ∧ n ≤ 509 := by
  unfold listedRow; omega




--@ 17468 | 在表内漏列规模按引文对应百分之二补测，满足最低比例的最小整数均为十一 | 仅比例比较，不含专用场地、替代无障碍措施或其他更严规范
theorem eleven (n : Nat) (pos : 0 < n) (hole : ¬ listedRow n) :
    (100*10 < 2*n) ∧ (2*n ≤ 100*11) := by
  have h := (tableHole n pos).mp hole
  omega


--@ 17468 | 若面包车位最低比例按州表八分之一与2010联邦六分之一分别向上取整，只备一个时差异恰为须有七或八个无障碍位 | 给定1996年9月1日后划线且两标准适用的假设，未认定既有场地须立即更改
theorem vanSpaces (requiredSpaces : Nat) :
    (requiredSpaces ≤ 8 * 1 ∧ ¬ requiredSpaces ≤ 6 * 1)
      ↔ requiredSpaces = 7 ∨ requiredSpaces = 8 := by omega


abbrev ready (filed notice election : Nat) :=
  filed ≤ notice ∧ notice + 180 ≤ election
abbrev withinResponse (filed reply : Nat) :=
  filed ≤ reply ∧ reply ≤ filed + 30
--@ 17469 | 非紧急无障碍豁免申请和公告都及时，仍可能公告时已无可提交书面意见的日子，当且仅当公告比申请晚三十日以上 | 以偶数年首次联邦选举为锚，受理与申请同日，按申请后含第三十日、允许公告当日响应，未假定其他规范允许迟发公告
theorem noticeCanLag (f n e : Nat) (h : ready f n e) :
    (¬ ∃ r, n ≤ r ∧ withinResponse f r) ↔ f+30 < n := by
  unfold ready at h
  constructor
  · intro none
    by_cases q : f + 30 < n
    · exact q
    exact False.elim (none ⟨n,Nat.le_refl _,h.1,by omega⟩)
  · rintro lag ⟨r,later,_,within⟩
    omega




--@ 17469 | 在申请与公告均未超过法定最晚日时，提前211日申请而提前180日才公告是无剩余回应日的最小整数落差见证 | 以申请日为零，非紧急不可得豁免，假设无更早知悉；仅提示时钟错位
theorem noResponseDay :
    ready 0 31 211 ∧ withinResponse 0 30 ∧ ¬ withinResponse 0 31 ∧
    ¬ ready 0 32 211 := by decide


--@ 17469 17467 | 非紧急申请时限满足时，按申请起三十日的答复末日至主管九十日前通知决定的最迟日相差至少六十日 | 以首次联邦选举为锚，未推断必须等满答复期或当然获得豁免
theorem directorWindow (f n e : Nat) (h : ready f n e) :
    f+30+60 ≤ e-90 := by
  unfold ready at h; omega


def assignedOption (emergency approved office prior : Bool) :=
  approved && ((emergency && office) || (!emergency && prior))
--@ 17469 | 获准紧急豁免在办公室缺席投票无需预先申请，非紧急不可得路径明列预先书面申请 | 限规章两条资格相同且已分配到该点的老年或残障选民，比较办公室渠道，后续制定法与其他路径另核
theorem noAdvance (ok prior : Bool) :
    (assignedOption true ok true prior = true ∧ assignedOption false ok true prior = false)
    ↔ ok = true ∧ prior = false := by
  cases ok <;> cases prior <;> decide




--@ 17467 17468 17469 | 州规整章适用全州各项选举并不等于每项均为联邦选举，将联邦条款特指的无豁免义务机械扩张会额外纳入纯地方选举 | 仅比较范围，不裁断地方选举是否另受无障碍规范拘束，也不把联邦豁免扩张到其他法源
theorem scopeOfAccessibility (federal exempt : Bool) :
    ((true = true ∧ exempt = false) ∧ ¬ (federal = true ∧ exempt = false)) ↔
    federal = false ∧ exempt = false := by
  cases federal <;> cases exempt <;> decide


--@ 26045 26068 17502 | 规章中央登记中街道信息以市镇已收集为条件；若只依本地法定最低收集范围，无法推得州条文的全体三岁以上字段 | 给定波士顿十六岁单一反例，邮件、其他数据来源和法定例外暂略，非登记选举资格
theorem cityFeedOnly :
    (3:Nat) ≤ 16 ∧ ¬ survey true 16 ∧ survey false 16 := by decide

end MA.Precinct51

#print axioms MA.Precinct51.providerExclusions
#print axioms MA.Precinct51.wrongRoute
#print axioms MA.Precinct51.distinctCertification
#print axioms MA.Precinct51.twoTerms
#print axioms MA.Precinct51.startMatters
#print axioms MA.Precinct51.noticeShift
#print axioms MA.Precinct51.shiftedExample
#print axioms MA.Precinct51.exemptionPending
#print axioms MA.Precinct51.bothGrounds
#print axioms MA.Precinct51.emergencySaves
#print axioms MA.Precinct51.oneCodeFails
#print axioms MA.Precinct51.rename
#print axioms MA.Precinct51.lateAgreement
#print axioms MA.Precinct51.appealBody
#print axioms MA.Precinct51.agencyNotPerson
#print axioms MA.Precinct51.independentClocks
#print axioms MA.Precinct51.inspectionGap
#print axioms MA.Precinct51.mediumMatters
#print axioms MA.Precinct51.exceptionNotDuty
#print axioms MA.Precinct51.consultationSeparate
#print axioms MA.Precinct51.stateOfMind
#print axioms MA.Precinct51.privacyPropagation
#print axioms MA.Precinct51.bostonBuilding
#print axioms MA.Precinct51.premises
#print axioms MA.Precinct51.schoolIntersection
#print axioms MA.Precinct51.fieldLoss
#print axioms MA.Precinct51.twoPopulationCuts
#print axioms MA.Precinct51.offCycle
#print axioms MA.Precinct51.certificateNeeded
#print axioms MA.Precinct51.earlierOfficialAct
#print axioms MA.Precinct51.helpDiffers
#print axioms MA.Precinct51.successor
#print axioms MA.Precinct51.nameCollision
#print axioms MA.Precinct51.specificPriority
#print axioms MA.Precinct51.centralAge
#print axioms MA.Precinct51.pricing
#print axioms MA.Precinct51.noCompelledPapers
#print axioms MA.Precinct51.detailRequest
#print axioms MA.Precinct51.fullBoard
#print axioms MA.Precinct51.unenrolledClerk
#print axioms MA.Precinct51.tiedRemainders
#print axioms MA.Precinct51.remainingMajority
#print axioms MA.Precinct51.holdover
#print axioms MA.Precinct51.trainingFollowup
#print axioms MA.Precinct51.delegationSize
#print axioms MA.Precinct51.rosterNotPair
#print axioms MA.Precinct51.reduction
#print axioms MA.Precinct51.incompatibilityBoundary
#print axioms MA.Precinct51.tenthSigner
#print axioms MA.Precinct51.postingWindow
#print axioms MA.Precinct51.countyOnly
#print axioms MA.Precinct51.staleCopy
#print axioms MA.Precinct51.separateList
#print axioms MA.Precinct51.dualReporting
#print axioms MA.Precinct51.distinctCycles
#print axioms MA.Precinct51.smallDivided
#print axioms MA.Precinct51.threshold
#print axioms MA.Precinct51.twoOrThree
#print axioms MA.Precinct51.crossDistrict
#print axioms MA.Precinct51.councilOnly
#print axioms MA.Precinct51.noSlack
#print axioms MA.Precinct51.deliveryLag
#print axioms MA.Precinct51.mapNotPoll
#print axioms MA.Precinct51.discontinued
#print axioms MA.Precinct51.countPreserved
#print axioms MA.Precinct51.noDeputies
#print axioms MA.Precinct51.evenOthers
#print axioms MA.Precinct51.staffingWindows
#print axioms MA.Precinct51.removeAndFill
#print axioms MA.Precinct51.attendancePay
#print axioms MA.Precinct51.openingOverlap
#print axioms MA.Precinct51.oathBoth
#print axioms MA.Precinct51.supervisorPetition
#print axioms MA.Precinct51.appointmentLevel
#print axioms MA.Precinct51.coLocated
#print axioms MA.Precinct51.equipmentDifference
#print axioms MA.Precinct51.specialUnits
#print axioms MA.Precinct51.afterPoll
#print axioms MA.Precinct51.stationNotList
#print axioms MA.Precinct51.tableHole
#print axioms MA.Precinct51.eleven
#print axioms MA.Precinct51.vanSpaces
#print axioms MA.Precinct51.noticeCanLag
#print axioms MA.Precinct51.noResponseDay
#print axioms MA.Precinct51.directorWindow
#print axioms MA.Precinct51.noAdvance
#print axioms MA.Precinct51.scopeOfAccessibility
#print axioms MA.Precinct51.cityFeedOnly
