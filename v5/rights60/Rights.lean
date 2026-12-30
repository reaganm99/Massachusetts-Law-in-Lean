import Std
namespace MA.Rights60

--@ 42820 42909 42866 | 指定县还须具体条文生效，才停用不相容旧规则，委员办公室设分支另需最高法院批准 | c.234A §§1、8、5，假定不相容规范已由有权者辨定，适用日由法院分条指定，未把分支设立当生效前提
theorem countyReach (date effective : Nat) (designated inconsistent approved : Bool) :
    let operative := designated=true ∧ effective≤date
    let supplanted := operative ∧ inconsistent=true
    let localOffice := operative ∧ approved=true
    (supplanted ∧ ¬localOffice ↔ designated=true ∧ effective≤date ∧
     inconsistent=true ∧ approved=false) ∧
     (date<effective → ¬supplanted) := by
  dsimp only
  grind

--@ 42831 42855 | 法定住所与过半实际居住为备选基础，两个互不重叠的辖区各自过半不可能，一地有住所另一地住过半可双合格 | §§2、4，两个按时间不重合的既定辖区共365日，公民无其他失格，住所仅在甲。仅为区域资格，不推同时受召
theorem districtOverlap (a b : Nat) (homeA : Bool) (h : a+b≤365) :
    let left := homeA=true ∨ 365<2*a
    let right := 365<2*b
    (left ∧ right ↔ homeA=true ∧ 183≤b) ∧
     (a=182 ∧ b=183 → ((left ∧ right) ↔ homeA=true)) := by
  dsimp only
  grind

--@ 42855 | 假设将辖区资格改成住所与实际过半同时具备且已登记投票，精确漏掉三类合格者，职业不在筛选条件内 | §4，同一辖区美国公民，余失格事由均排除。假设筛选不是机关事实
theorem voterScreen (share : Nat) (resident voter : Bool) :
    let eligible := resident=true ∨ share>50
    let restricted := resident=true ∧ share>50 ∧ voter=true
    (eligible ∧ ¬restricted ↔
     (resident=true ∧ share≤50) ∨ (resident=false ∧ share>50) ∨
     (resident=true ∧ share>50 ∧ voter=false)) ∧
     (restricted → eligible) := by
  dsimp only
  grind

--@ 42855 42821 | 本年一月一日满十七的入册人到翌年起已满十八，名单年龄门槛与服役门槛只在同年未满十八前分离 | §§4、10，按完整生日年龄，元旦在镇，次年元旦年龄恰增一，在校等均不另行失格。名单合格不保证被抽到
theorem listedMinor (age : Nat) :
    let listed := age≥17
    let immediate := age≥18
    let nextYear := 18≤age+1
    (listed ↔ nextYear) ∧
     (listed ∧ ¬immediate ↔ age=17) := by
  dsimp only
  omega

--@ 42843 42895 | 不能仅因听力障碍一概排除，审判翻译须能力认定及许可，评议另须准许和不参与，仅有译员在场不使裁决失效 | §§3、4(4)、69，已有英语理解和表达能力及一般资格，未据此确定所有听障者能服役。审判及评议均有译员，真实完整翻译及禁参与指令均已作出
theorem accommodation (impracticable competent trial deliberation participated : Bool) :
    let eligible := impracticable=false
    let assist := eligible ∧ competent=true ∧ trial=true
    let joint := assist ∧ deliberation=true ∧ participated=false
    (eligible ∧ ¬assist ↔ eligible ∧ (competent=false ∨ trial=false)) ∧
     (assist ∧ ¬joint ↔ assist ∧ (deliberation=false ∨ participated=true)) ∧
     (joint → eligible) := by
  dsimp only
  grind

--@ 42855 | 医生三天六小时能力指引只给充分标准，永久失格登记还须终身不能履职的合格信及委员认定，不与安排便利等同 | §4(4)，有注意力、间歇与连续工作日前提，永久能力判断由医生作出，便利为法院裁量，排除其他失格，不从不满足指引反推永久失格
theorem permanentIncapacity (hours days : Nat) (letter determined accommodation : Bool) :
    let capable := 6≤hours ∧ 3≤days
    let permanent := letter=true ∧ determined=true
    (¬capable ∧ ¬permanent ↔
     (hours<6 ∨ days<3) ∧ (letter=false ∨ determined=false)) ∧
     (accommodation=true ∧ capable ∧ letter=false → ¬permanent) := by
  dsimp only
  grind

--@ 42855 | 专负同户永久残障人员日常照护且履职造成重大伤害风险，外出固定工作仍排除本项，单有医生信不够 | §4(5)，同户永久残障事实给定，信包含姓名年龄地址、照护性质和医生意见，其他失格未处理
theorem caregiverGate (sole risk outside letter : Bool) :
    let substantial := sole=true ∧ risk=true ∧ outside=false
    let complete := substantial ∧ letter=true
    (letter=true ∧ ¬complete ↔ letter=true ∧
     (sole=false ∨ risk=false ∨ outside=true)) ∧
     (substantial ∧ ¬complete ↔ substantial ∧ letter=false) := by
  dsimp only
  grind

--@ 42855 | 重罪判决七年门槛只消除已判一支，不消除重罪待决或羁押，六至七年变动仅在两者皆无时改变该项 | §4(7)，以整周年届满视为不再处于过去七年，未涉封存、撤判、特赦或轻微罪。仅本项文本，非个案适格意见
theorem convictionAge (elapsed : Nat) (pending custody : Bool) :
    let bar := fun t : Nat => t<7 ∨ pending=true ∨ custody=true
    (¬(bar elapsed ↔ bar (elapsed+1)) ↔ elapsed=6 ∧ pending=false ∧ custody=false) ∧
     (pending=true ∨ custody=true → bar elapsed) := by
  dsimp only
  grind

--@ 42855 42841 42827 | 冗员取消不能作为三年免役依据，近三年实际服役与本年或前三年曾被认定失格可暂停传唤的记录不同 | §§4(8)、16、28，曾召后在超员时取消且未开始履职，另可有真实服务。实际履职按周年计，失格按年份差。未预定其他服役
theorem cancelledService (yearGap serviceAge : Nat) (cancelled served finding : Bool) :
    let defense := served=true ∧ serviceAge<3
    let skip := finding=true ∧ yearGap≤3
    (cancelled=true ∧ skip ∧ ¬defense ↔ cancelled=true ∧ finding=true ∧ yearGap≤3 ∧
     (served=false ∨ serviceAge≥3)) ∧
     (yearGap=3 ∧ serviceAge=3 ∧ finding=true → skip ∧ ¬defense) := by
  dsimp only
  grind

--@ 42878 42897 42866 | 委员任期五年与六名法官咨询委员会的人员批准、最高法院批准分支机构是三个独立条件，非司法成员不得参与公事表决 | §§5至7，六名按法官核心解释，额外受聘非司法成员另算。固定有一主席且任命程序合法，不推表决胜负
theorem commissionerStructure (judges term nonVotingCast : Nat) (committee court : Bool) :
    let staffing := judges=6 ∧ nonVotingCast=0 ∧ committee=true
    let both := staffing ∧ court=true ∧ term=5
    (staffing ∧ ¬both ↔ staffing ∧ (court=false ∨ term≠5)) ∧
     (judges=6 ∧ committee=true ∧ ¬staffing → nonVotingCast>0) := by
  dsimp only
  grind

--@ 42909 42911 | 最高法院批准委员规章可产生地方履行义务，主管签信可委办部分职责，不能一并转移最终责任 | §§8、9，内容属于实施范围且已正式公布，市镇有合格登记或选举委员会，无其他责任来源。只核该项规章
theorem delegatedBoard (approved promulgated board signed shift : Bool) :
    let duty := approved=true ∧ promulgated=true
    let assigned := duty ∧ board=true ∧ signed=true
    let compliant := assigned ∧ shift=false
    (duty ∧ ¬compliant ↔ duty ∧ (board=false ∨ signed=false ∨ shift=true)) ∧
     (assigned ∧ ¬compliant ↔ assigned ∧ shift=true) := by
  dsimp only
  grind

--@ 42822 42825 | 人数达到两万须六月一日前交自动文件，未交者八月一日前交打印名单不能消除原先义务 | §§11、14，人数只取编号名单，按六月一日起第零日，八月一日为第61日，未交指全程未按§11提交，未把印刷表当同一内容
theorem residentMedium (size late : Nat) (file typed : Bool) :
    let june := size<20000 ∨ file=true
    let august := file=true ∨ (typed=true ∧ late≤61)
    (august ∧ ¬june ↔ 20000≤size ∧ file=false ∧ typed=true ∧ late≤61) ∧
     (size<20000 ∧ file=false → (june ∧ august ↔ typed=true ∧ late≤61)) := by
  dsimp only
  grind

--@ 42823 42824 42825 | 七月一日确定抽取数与九月一日前随机选择并不保证无电子文件市镇能赶上八月一日提交，额外条件是所需名单提前可用 | §§12至14，七月一日为0，八月一日为31，九月一日为62。假设本地打印依赖本次随机结果，不判机关实际送交顺序
theorem localSelectionClock (chosen production : Nat) :
    let state := chosen≤62
    let localReady := chosen+production≤31
    (localReady → state) ∧
     (state ∧ ¬localReady ↔ chosen≤62 ∧ 31<chosen+production) ∧
     (chosen=32 ∧ production=0 → state ∧ ¬localReady) := by
  dsimp only
  omega

--@ 42823 42827 | 两市人口一比二且总需求恰为三倍数时，按比例的唯一无舍入名额与总名单总数一致，单验总和不够 | §§12、16，恰可按比例的理想切片，固定两市辖区、编号名单、无重叠和充足候选人，名单打乱不改人数。未规定非整除取整
theorem quotaParity (first second unit : Nat) :
    let total := first+second=3*unit
    let proportional := 2*first=second
    (total ∧ proportional ↔ first=unit ∧ second=2*unit) ∧
     (unit>0 ∧ first=0 ∧ total → ¬proportional) := by
  dsimp only
  omega

--@ 42824 42826 42835 | 随机技术资料应请求提供，候选名单另限监督目的且可拒商业研究，完成问卷不属公开记录 | §§13、15、23，公众向办公室请求，商业研究按其重合监督目的分别认定，无特别法院命令，不问地方另途披露
theorem inspectionBoundary (request oversight research decline : Bool) :
    let technical := request=true
    let list := technical ∧ oversight=true ∧ ¬(research=true ∧ decline=true)
    let questionnaire := False
    (technical ∧ ¬list ↔ request=true ∧ (oversight=false ∨
     (research=true ∧ decline=true))) ∧
     (list → technical ∧ ¬questionnaire) := by
  dsimp only
  grind

--@ 42826 42827 | 九月一日前形成地方候选名单，十月一日前寄双份并形成辖区总名单，两项后续义务同截止不保证同步 | §§15、16，九月一日为零，名单已在当天完成，邮寄与汇总日号独立，固定正确字母序及总表打乱
theorem masterClose (mailed combined copies : Nat) :
    let files := combined≤30
    let mailing := mailed≤30 ∧ copies=2
    (files ∧ mailing ↔ max mailed combined≤30 ∧ copies=2) ∧
     (mailed=combined ∧ files → (mailing ↔ copies=2)) := by
  dsimp only
  omega


/-- The first date cannot be used. A usable alternative was supplied.
    near is an externally determined set of otherwise lawful, available dates. -/
def oldFallback (alternate proposed : Nat) : Prop := proposed = alternate
def newFallback (near : Nat → Prop) (proposed : Nat) : Prop := near proposed

--@ 42849 42833 | 首选不可用且旧备选可用，删去强制备选后同一输入的允许日期集合不变，当且仅当合理接近且可用的集合恰为该备选单元素 | §§21、34，对照2016文本与2018年第435章§§4、5、8、9。旧表按要求填妥，现制忽略附加备选；普通首次延后，日期均不超年限，同等容量，未假定机构实际选日
theorem amendmentInert (alternate : Nat) (near : Nat → Prop) :
    (∀ d : Nat, oldFallback alternate d ↔ newFallback near d) ↔
      near alternate ∧ ∀ d, near d → d=alternate := by
  constructor
  · intro h
    exact ⟨(h alternate).mp rfl, fun d hd => (h d).mpr hd⟩
  · rintro ⟨h, unique⟩ d
    constructor
    · intro he; exact he.symm ▸ h
    · exact unique d

--@ 42849 | 旧备选日仍可作为新分配结果，仅要求备选本身合理可用，不意味着所允许日期的整个集合没变 | §34，首日不可用，备选可用，至少另有一个合理日。过渡日期、其他安排和约束固定
theorem witnessNotEquality (alternate extra : Nat) (near : Nat → Prop)
    (h : near alternate ∧ near extra ∧ extra≠alternate) :
    (oldFallback alternate alternate ∧ newFallback near alternate) ∧
    ¬(∀ d, oldFallback alternate d ↔ newFallback near d) := by
  refine ⟨⟨rfl,h.1⟩, ?_⟩
  intro e
  exact h.2.2 ((e extra).mpr h.2.1)

/-- false and true denote two distinct, equally feasible, near dates.
    The same remaining capacity is used on both sides of the comparison. -/
def capacity (early late : Nat) (x y : Bool) : Prop :=
  (if x then 0 else 1) + (if y then 0 else 1) ≤ early ∧
  (if x then 1 else 0) + (if y then 1 else 0) ≤ late

def oldPair (early late : Nat) (altA altB x y : Bool) : Prop :=
  capacity early late x y ∧ x=altA ∧ y=altB

--@ 42833 42849 | 在两人总是申报同一备选且备选可用的一族旧表下，旧制联合分配仅同日，新制多出两种异日，而各自可取日期完全相同 | §§21、34，以同行者同填作为外部事实，两个候选日期均近且各余至少两位，两份都合规，允许独立裁量。投影对整个输入族取，不对某一固定旧表取
theorem correlatedDates (early late : Nat) (h : 2≤early ∧ 2≤late) (x y : Bool) :
    ((∃ a, oldPair early late a a x y) ↔ x=y) ∧ capacity early late x y ∧
    (∃ a b, oldPair early late a a x b) ∧ (∃ a b, oldPair early late a a b y) := by
  have allCapacity : ∀ p q : Bool, capacity early late p q := by
    intro p q
    cases p <;> cases q <;> simp [capacity] <;> omega
  refine ⟨?_, allCapacity x y, ⟨x,x,allCapacity x x,rfl,rfl⟩, ⟨y,y,allCapacity y y,rfl,rfl⟩⟩
  constructor
  · rintro ⟨a, _, h1, h2⟩; exact h1.trans h2.symm
  · intro he; exact ⟨y, allCapacity x y, he, rfl⟩

--@ 42833 42849 | 旧表备选任意独立变化时，每个容量可行的日期对都可由旧制实现，改用新文字不增加联合可行向量 | §§21、34，两个备选日期均合理，首日不可，同行限制撤去；两边容量逐日相同。只论备选本已可配的输入，无冲突抢位与单人优先序
theorem arbitraryDates (early late : Nat) (x y : Bool) :
    (∃ a b, oldPair early late a b x y) ↔ capacity early late x y := by
  constructor
  · rintro ⟨_,_,ready,_⟩; exact ready
  · intro ready; exact ⟨x,y,ready,rfl,rfl⟩

--@ 42849 | 两个日期各剩一席时，对任一可行向量只能一人一天，逐人各能选任一天，合并检查排除两种同日 | §34，同一法院，假设获准的每日上限已实施且固定，不将机关的酌定授权当真实限额
theorem onePlace (x y : Bool) :
    (capacity 1 1 x y ↔ x≠y) ∧ (∃ q, capacity 1 1 x q) ∧ (∃ p, capacity 1 1 p y) := by
  refine ⟨?_, ⟨!x, ?_⟩, ⟨!y, ?_⟩⟩
  · cases x <;> cases y <;> simp [capacity]
  · cases x <;> simp [capacity]
  · cases y <;> simp [capacity]


--@ 42828 42829 42830 | 通常需求函、裁量人数确定、正式传票各须提前十二周，最后一项达标不当然保证前两项 | §§17至19，普通任期，排除特别大陪审团短召与紧急。本命题还检发函在定数和邮寄前的计划可行性，顺序作为额外假设
theorem venireClock (letter quota mailed : Nat) :
    let allThree := 84≤letter ∧ 84≤quota ∧ 84≤mailed
    (allThree ↔ 84≤min letter (min quota mailed)) ∧
     (mailed≤quota ∧ quota≤letter → (allThree ↔ 84≤mailed)) ∧
     (84≤mailed ∧ ¬allThree → letter<84 ∨ quota<84) := by
  dsimp only
  omega

--@ 42830 42832 42833 42834 | 明信片是正式传票但不得附确认表，仍应提供资格通知与保密问卷，普通传票则应附表 | §§19至22，初次适格传票，另行提供通知与问卷也可，固定其余内容。严格区分附件和另行提供，未测邮局技术限制
theorem packetDifference (postcard enclosed notice questionnaire : Bool) :
    let provided := notice=true ∧ questionnaire=true
    let actual := provided ∧ postcard≠enclosed
    let blanket := provided ∧ enclosed=true
    (¬(actual ↔ blanket) ↔ provided ∧ postcard=true) ∧
     (actual ∧ postcard=true → enclosed=false) := by
  dsimp only
  grind

--@ 42836 42830 | 初次寄出满足十二周提前量时，回复仍在收件十日内也可能已触发再寄，欲保证及时回复不迟于再寄检查须预留投递时间 | §§19、24(a)(b)，距开庭日数作整数，十二周检查点取提前84日，回件日即收到日，等于检查时刻算收到，邮迟不归于陪审员
theorem latePostcard (lead delivery reply : Nat) :
    let timely := reply≤10
    let repeatMail := lead<84+delivery+reply
    (lead≥84 ∧ timely ∧ repeatMail ↔
      84≤lead ∧ reply≤10 ∧ lead<84+delivery+reply) ∧
     ((∀ n : Nat, n≤10 → 84+delivery+n≤lead) ↔ 94+delivery≤lead) ∧
     (lead=90 ∧ delivery=2 ∧ reply=6 → timely ∧ repeatMail) := by
  dsimp only
  refine ⟨by omega, ?_, by omega⟩
  constructor
  · intro h; specialize h 10 (by decide); omega
  · intro h n hn; omega

--@ 42836 42837 42838 | 普通与补召的最后通知未收检查点分别提前八周和三周，最后回复仅五日，误套十日恰放宽第六至十日 | §§24至26，普通传票与人数不足补召各自按其先行程序，假设初次已发，比较相同回件距开始的日数，不推实体违法
theorem finalSummons (lead finalDelay : Nat) :
    let ordinary := lead<56
    let additional := lead<21
    (ordinary ∧ ¬additional ↔ 21≤lead ∧ lead≤55) ∧
     (additional → ordinary) ∧
     (finalDelay≤10 ∧ ¬finalDelay≤5 ↔ 6≤finalDelay ∧ finalDelay≤10) := by
  dsimp only
  omega

--@ 42838 42839 42842 | 人数不足常规补召须至少六周，紧急补召或改变既有履职条件可在不足六周时另有路径 | §§26(a)、27、29，固定紧急权限有效行使和适当通知，区分已召和新补人员，不从人数不足自动推断紧急
theorem urgentNeed (lead : Nat) (shortfall urgent summoned : Bool) :
    let usual := shortfall=true ∧ 42≤lead
    let add := urgent=true ∧ summoned=false
    let move := urgent=true ∧ summoned=true
    ((add ∨ move) ∧ ¬usual ↔ urgent=true ∧ (shortfall=false ∨ lead<42)) ∧
     ¬(add ∧ move) := by
  dsimp only
  grind

--@ 42834 42835 42846 | 首日报到须交完成并签字的保密问卷，入选后原件留至案件终局，律师副本询问完需交回 | §§22、23、31，已入选且无另行命令，司法人员保存的副本排除。题设未终局，询问已结束且有销毁机会
theorem questionnaireRetention (declaration signed delivered retained returned : Bool) :
    let filing := declaration=true ∧ signed=true ∧ delivered=true
    let lifecycle := filing ∧ retained=true ∧ returned=true
    (filing ∧ ¬lifecycle ↔ filing ∧ (retained=false ∨ returned=false)) ∧
     (retained=true ∧ returned=true → (lifecycle ↔ filing)) := by
  dsimp only
  grind

--@ 42834 42847 | 问卷警语的故意重大失实与刑罚另需为逃避或取得服役目的分开，单列警语会遗漏目的门槛 | §§22、32，限保密问卷，与§71等其他罪名分开，罚额为定罪后最高额，不推是否有罪
theorem questionnaireCaution (fine : Nat) (willful material avoid secure : Bool) :
    let caution := willful=true ∧ material=true
    let offense := caution ∧ (avoid=true ∨ secure=true)
    let ceiling := offense ∧ fine≤2000
    (caution ∧ ¬offense ↔ caution ∧ avoid=false ∧ secure=false) ∧
     (offense ∧ ¬ceiling ↔ offense ∧ 2000<fine) := by
  dsimp only
  grind

--@ 42840 42848 | 收传票后向本人打听背景和有权限人员保密查资格犯罪记录是两种行为，后者不当然授权前者 | §§27A、33，仅查身份资格，排除其他法律授权，两个问题可发生在同一案，未公开犯罪资料
theorem backgroundCheck (received questioned official necessary confidential : Bool) :
    let prohibited := received=true ∧ questioned=true
    let records := official=true ∧ necessary=true ∧ confidential=true
    (records ∧ prohibited ↔ received=true ∧ questioned=true ∧ official=true ∧ necessary=true ∧ confidential=true) ∧
     (records ∧ ¬prohibited ↔ records ∧ (received=false ∨ questioned=false)) := by
  dsimp only
  grind

--@ 42844 42853 | 候补前一法院日下午三点后须查询，指定到场可免查询；法院同意电话待命则另需一小时内到场 | §§30、38，两个状态若兼有才同时核，查询时间为零时起分钟，下午三时整不计之后，电话联系资料齐备
theorem phoneInquiry (call returnAfter : Nat) (assigned : Bool) :
    let standby := assigned=true ∨ 900<call
    let telephone := returnAfter≤60
    (standby ∧ ¬telephone ↔ standby ∧ 61≤returnAfter) ∧
     (telephone ∧ ¬standby ↔ telephone ∧ assigned=false ∧ call≤900) := by
  dsimp only
  grind

--@ 42845 | 临时补足需原抽召人员至少七人，人数耗尽且超通常需求的宣誓书及法院事前认定不能事后补正该时序 | §30A，确实人数不足，事件按严格顺序，其他选取和签署条件齐，未主张事后即无任何救济
theorem extraPanel (original affidavit finding called : Nat) (exhausted extra : Bool) :
    let eligible := 7≤original ∧ exhausted=true ∧ extra=true
    let ordered := affidavit<finding ∧ finding<called
    (eligible ∧ ¬(eligible ∧ ordered) ↔ eligible ∧
     (finding≤affidavit ∨ called≤finding)) ∧
     (eligible ∧ ordered → 7≤original ∧ affidavit+2≤called) := by
  dsimp only
  grind

--@ 42849 42850 42851 | 延期选择或换址请求任一足以触发十四日通知，即使换址未批准，误用同时具备将漏且只漏两类单独申请 | §§34至36，已收适格答复，普通审判陪审员首次延期一年内或同辖区换址请求，非紧急。通知触发独立于实体裁量
theorem noticeXor (elapsed : Nat) (postpone transfer hardship : Bool) :
    let trigger := postpone=true ∨ transfer=true
    let both := postpone=true ∧ transfer=true
    let canTransfer := transfer=true ∧ hardship=true
    (¬(trigger ↔ both) ↔ postpone≠transfer) ∧
     (transfer=true ∧ ¬canTransfer → trigger) ∧
     (14<elapsed ∧ trigger ∧ ¬both ↔ 14<elapsed ∧ postpone≠transfer) := by
  dsimp only
  grind

--@ 42849 42852 | 一次且不超过一年适用于普通审判陪审员，列名公职人员书面证明公务可反复延期且不得短于预计期 | §§34、37，假设完整月数且无特殊召令，适格官员已证明必须离庭及预计期间。两路径分别比较，无上限不指无限个实际申请
theorem officePostponement (prior proposed stated : Nat) (official : Bool) :
    let normal := prior=0 ∧ proposed≤12
    let immediate := official=true ∧ stated≤proposed
    (immediate ∧ ¬normal ↔ official=true ∧ stated≤proposed ∧
      (0<prior ∨ 12<proposed)) ∧
     (12<stated → ¬(normal ∧ immediate)) := by
  dsimp only
  grind

--@ 42854 42856 42857 | 通常一日任期、须准备三日及预计超过三日须先告知并不互斥，受派未结案者可以持续 | §§39至41，普通审判案件，已排除另命、极端困难及短期限制。预计长度与第一日末未结案是独立事实
theorem oneDayRule (expected limit : Nat) (unfinished assigned : Bool) :
    let extended := expected>3
    let endOne := ¬(unfinished=true ∧ assigned=true)
    let lawfulLimit := limit≥3
    (extended ∧ endOne ∧ lawfulLimit ↔
      4≤expected ∧ (unfinished=false ∨ assigned=false) ∧ 3≤limit) ∧
     (assigned=true ∧ unfinished=true → ¬endOne) := by
  dsimp only
  grind

--@ 42854 42856 | 预计长审的一般不便只支持免于该长审，入席后评议前须极端困难并听证，评议中另要紧急或其他强理由 | §§39、40，只看各阶段明示理由，排除独立最佳司法利益、缺席和期满要求等其他路径
theorem phaseDismissal (days : Nat) (inconvenient extreme hearing emergency compelling : Bool) :
    let initial := 3<days ∧ inconvenient=true
    let before := hearing=true ∧ extreme=true
    let during := hearing=true ∧ (emergency=true ∨ compelling=true)
    (before ∧ ¬during ↔ hearing=true ∧ extreme=true ∧ emergency=false ∧ compelling=false) ∧
     (initial ∧ hearing=false → ¬before ∧ ¬during) := by
  dsimp only
  grind

--@ 42858 42859 42860 | 缺席记录可发告知以纠正，发后满三十日仍未解除方可走有记录、无正当理由的申请路径；预判不出席的令状另核 | §§42至44，取满三十日后整数日，无当日边界争议，已发合规告知且其他文件齐。未推定罪、罚款或签发令状
theorem delinquencyStage (days : Nat) (recorded removed excuse expected : Bool) :
    let application := recorded=true ∧ 30<days ∧ removed=false ∧ excuse=false
    let warrant := expected=true
    (application ∧ ¬warrant ↔ recorded=true ∧ 31≤days ∧ removed=false ∧
     excuse=false ∧ expected=false) ∧
     (warrant ∧ days≤30 → ¬application) := by
  dsimp only
  grind


--@ 42843 42887 42898 | 职业不能作为整类排除理由，个案已认定不公正仍须更换，职业或声誉不提升查明事实资格的指示由一方动议或法院自认需要触发 | §§3、67A、70，适格者，普通询问已经启动，特定偏见由法院认定；职业仅作独立标签。指示针对已入席者
theorem occupationDistinction (tagged biased motion judicial : Bool) :
    let instruction := motion=true ∨ judicial=true
    let illegalScreen := tagged=true ∨ biased=true
    let replace := biased=true
    (illegalScreen ∧ ¬replace ↔ tagged=true ∧ biased=false) ∧
     (instruction ∧ ¬replace ↔ biased=false ∧ (motion=true ∨ judicial=true)) := by
  dsimp only
  grind

--@ 42907 42841 | 办公室可依超需取消与法院确定不需后应及时取消分开，原为最少召集人数而需求减少恰会产生冗余 | §§78、28，固定无延迟运营所需，忽略其他用途，人数用于监测使用效率，不推办公室已行使裁量
theorem poolExcess (summoned former current : Nat) (determined : Bool) :
    let over := current<summoned
    let mustCancel := over ∧ determined=true
    (summoned=former → (over ↔ current<former)) ∧
     (over ∧ ¬mustCancel ↔ current<summoned ∧ determined=false) ∧
     (mustCancel → summoned-current>0) := by
  dsimp only
  grind

--@ 42862 42882 | 依法批准准则下可委办权限，热线设置仍须委员会批准，免费安排另看业务量和便利性 | §§46、63，限必要且适于委办的电话服务，免费理由采用并列满足，非自动免费权
theorem phoneDelegation (delegated guidelines committee volume convenience : Bool) :
    let authorized := delegated=true ∧ guidelines=true
    let line := authorized ∧ committee=true
    let free := line ∧ volume=true ∧ convenience=true
    (authorized ∧ ¬free ↔ authorized ∧
     (committee=false ∨ volume=false ∨ convenience=false)) ∧
      (free → line) := by
  dsimp only
  grind

--@ 42863 42864 42865 | 受雇者前三日雇主获极端困难豁免后，州替代每日报酬上限五十，工资更高时无法仅依本路径恢复原收入 | §§47至49，通常有薪一日，已证明受雇，按可给最高额作理论上界，不推酌定合理金额等于上界，另有特别奖项不计
theorem hardshipCeiling (day wage : Nat) (excused : Bool) :
    let initial := 1≤day ∧ day≤3
    let possible := if excused then 50 else wage
    (initial ∧ possible<wage ↔ 1≤day ∧ day≤3 ∧ excused=true ∧ 50<wage) ∧
     (initial ∧ excused=true ∧ wage>50 → wage-possible=wage-50) := by
  dsimp only
  grind

--@ 42864 42867 | 临时工前三月按排班或惯例可合理确定工时属常规受雇，而无此条件并非必失去前三日合理费用申请路径 | §§48、50，非自雇，适格出庭前3日，已提交及时申请且获所需认可，食物以外合理费用以日计
theorem irregularWork (cost food : Nat) (schedule practice : Bool) :
    let employed := schedule=true ∨ practice=true
    let costs := if employed then 0 else min cost 50
    let includingFood := if employed then 0 else min (cost+food) 50
    (includingFood>costs ↔ schedule=false ∧ practice=false ∧ cost<50 ∧ food>0) ∧
     (0<cost → (costs=0 ↔ employed)) := by
  dsimp only
  cases schedule <;> cases practice <;> simp <;> omega

--@ 42867 42885 | 前三日非通常受雇者须不晚于首晨司法裁量听证会提出，超指引另需法院先准，个人问题可用请求触发私下听证 | §§50、66，取申请日与听证终了有序时点，给付前批准，适格申请。听证权不自行保住迟交申请
theorem firstMorningApplication (submitted endHearing approved paid : Nat) (request outside : Bool) :
    let timely := submitted≤endHearing
    let ready := timely ∧ (outside=true → approved<paid)
    let hearingRight := request=true
    (hearingRight ∧ ¬ready ↔ request=true ∧
     (endHearing<submitted ∨ (outside=true ∧ paid≤approved))) ∧
     (approved=paid ∧ outside=true → ¬ready) := by
  dsimp only
  grind

--@ 42869 42870 42871 42868 | 第四日起普通陪审每日五十，专案大陪审按首日私下审定个人标准给付，不超五十，两额相等须天数未过三日或标准五十 | §§51至54，实际出勤或其他依法记账天数，首日财务问卷已完备，排除补充奖项，固定个人费率不变，比较州负担的普通给付部分
theorem dailyRates (days rate : Nat) (_h : rate≤50) :
    let trial := (days-3)*50
    let grand := (days-3)*rate
    (trial=grand ↔ days≤3 ∨ rate=50) ∧
     (days=4 → trial=50 ∧ grand=rate) := by
  dsimp only
  constructor
  · constructor
    · intro he
      by_cases hc : days≤3
      · exact Or.inl hc
      · exact Or.inr (Nat.eq_of_mul_eq_mul_left (by omega : 0<days-3) he.symm)
    · rintro (h1|h2)
      · rw [Nat.sub_eq_zero_of_le h1]; simp
      · rw [h2]
  · intro h4; subst days; simp

--@ 42869 42870 | 一百元常规工资加十元额外路费且雇主支付额外给定，州五十上限使全补目标只在雇主至少六十时可达 | §§52、53，问卷分别报日薪与实际雇主日给付，假定法院采用高端目标110且雇主不超此额，未将其当成必给下限
theorem reportedWages (employer : Nat) (h : employer≤110) :
    (∃ state : Nat, state≤50 ∧ employer+state=100+10) ↔ 60≤employer := by
  constructor
  · rintro ⟨k, hk⟩; omega
  · intro he; exact ⟨110-employer, by omega⟩

--@ 42844 42872 | 未被指令到场的候补仍可获合理通话与旅费，日上限五十，不因费用补偿而计服务日 | §§30、55，当日未到，待命条件已履行，排除生病及特别事由，法院或办公室已核实际合理开支。只算上限
theorem standbyExpense (telephone travel : Nat) (directed appeared : Bool) :
    let standby := directed=false ∧ appeared=false
    let ceiling := min (telephone+travel) 50
    (standby ∧ ceiling=50 ↔ standby ∧ 50≤telephone+travel) ∧
     (standby ∧ ceiling>0 → appeared=false ∧ (telephone>0 ∨ travel>0)) := by
  dsimp only
  grind

--@ 42872 42873 | 假日或意外休庭须有特定收入影响与经济困难认定，财损报销则可由州负责任或司法利益支持 | §§55、56，受雇、实际执行服务发生合理财损，假日失薪或休庭不准返岗，按各自裁量入口对照，不推同一费用重复支付
theorem specialLoss (holidayLoss barredReturn hardship liable interests : Bool) :
    let dayRelief := (holidayLoss=true ∨ barredReturn=true) ∧ hardship=true
    let lossRelief := liable=true ∨ interests=true
    (dayRelief ∧ ¬lossRelief ↔ dayRelief ∧ liable=false ∧ interests=false) ∧
     (lossRelief ∧ ¬dayRelief ↔ lossRelief ∧
      (hardship=false ∨ (holidayLoss=false ∧ barredReturn=false))) := by
  dsimp only
  grind

--@ 42873 42874 | 隔离陪审的一般餐食安排权与应请求提供宗教适配餐义务不同，告知义务不以已有请求为前提 | §§56、56A，隔离期内原本会供餐，普通便利安排不替代依法适配，限制为上述范围内的告知及餐食，不判断宗教规范内容
theorem religiousMeals (sequestered meals request informed appropriate : Bool) :
    let occasion := sequestered=true ∧ meals=true
    let compliant := informed=true ∧ (request=true → appropriate=true)
    (occasion ∧ ¬compliant ↔ occasion ∧
     (informed=false ∨ (request=true ∧ appropriate=false))) ∧
     (occasion ∧ request=false ∧ informed=false → ¬compliant) := by
  dsimp only
  grind

--@ 42875 42876 42865 42879 | 双份凭证周末工作日后十四日内提供，雇主极端困难听证与民诉起算均从交付给雇主起算，不能统一算作周后四十四天 | §§57、58、49、60，交付和办妥时点从该周最后工作日起算，收证后尽实际可行转交，民诉取三十日届满后的时点，非对节假日顺延意见
theorem wageClocks (issued tender hearing suit copies : Nat) :
    let certificate := copies=2 ∧ issued≤14
    let clocks := hearing≤tender+30 ∧ tender+30<suit
    (certificate ∧ clocks → hearing<suit) ∧
     (tender+30=44 ↔ tender=14) ∧
     (certificate ∧ tender=17 ∧ hearing=46 ∧ suit=47 → hearing≤tender+30 ∧ ¬clocks) := by
  dsimp only
  omega

--@ 42879 42880 | 未获准而故意欠付兼触发两条救济，经济困难本身不抗辩。威胁可单独走后一条，民事路径不得重复择用 | §§60、61，同一受雇陪审员，三十日届满且管辖条件已成，威胁因陪审，未包括其他行为。故意与其他事实分开，不推倍数裁量已行使
theorem remedyElection (unpaid excused willful threat hardship : Bool) :
    let first := unpaid=true ∧ excused=false
    let second := threat=true ∨ (first ∧ willful=true)
    (first ∧ second ↔ first ∧ (threat=true ∨ willful=true)) ∧
     (second ∧ ¬first ↔ threat=true ∧ (unpaid=false ∨ excused=true)) ∧
     (first ∧ hardship=true ∧ willful=true → second) := by
  dsimp only
  grind

--@ 42879 42880 | 兼有故意欠薪时两途径都可各自选择而非并诉，区域法院只在前一路内列明 | §§60、61，已合民事时点且有地域和对人管辖，核明列法院，不排另有法源。布尔变量表示本案具体选择
theorem forumChoice (sixty sixtyOne superior : Bool) :
    let election := sixty≠sixtyOne
    let forum := sixty=true ∨ (sixtyOne=true ∧ superior=true)
    (election ∧ forum ↔
     (sixty=true ∧ sixtyOne=false) ∨ (sixty=false ∧ sixtyOne=true ∧ superior=true)) ∧
     (sixty=true ∧ sixtyOne=true → ¬election) := by
  dsimp only
  grind

--@ 42877 42873 | 州通常周支票合计不得超三百五十，隔离费用及特别法院奖项改经书记官，不得简单并入判超额 | §§59、56，按同一前周法定项目，未判是否有权拆票或确定给付，特别金额题设已获法院批准
theorem weeklyCheck (regular expense special : Nat) :
    let real := regular+expense≤350
    let merged := regular+expense+special≤350
    (merged → real) ∧
     (real ∧ ¬merged ↔ regular+expense≤350 ∧ 350-(regular+expense)<special) := by
  dsimp only
  omega


--@ 42881 42883 42884 | 手册与首晨说明即使内容一致，也须让位个案审判指令。通知义务和到场后工作依不同时间 | §§62至65，审判陪审员，二值内容表示同一具体争点，固定已读且欢迎人亲自出现，时序按先后序位。未把欢迎语本身视作指令
theorem judicialPriority (lead orientation welcome : Nat) (book briefing judge : Bool) :
    let timely := 10≤lead ∧ orientation<welcome
    let aligned := book=briefing
    let conflict := book≠judge ∨ briefing≠judge
    (timely ∧ aligned ∧ conflict ↔
     10≤lead ∧ orientation<welcome ∧ book=briefing ∧ book≠judge) ∧
     (book≠briefing → conflict) := by
  dsimp only
  grind

--@ 42883 42884 42885 | 首晨说明和欢迎一般可教育旁听，随后个人听证须另准且保密、不损庄重 | §§64至66，同一教育旁听者，法院对前两环节可分别排除，私下听证已被请求
theorem observerLimits (closeFirst closeWelcome permission secrecy decorum : Bool) :
    let general := closeFirst=false ∧ closeWelcome=false
    let hearing := permission=true ∧ secrecy=true ∧ decorum=true
    (general ∧ ¬hearing ↔ general ∧
     (permission=false ∨ secrecy=false ∨ decorum=false)) ∧
     (hearing ∧ ¬general ↔ hearing ∧ (closeFirst=true ∨ closeWelcome=true)) := by
  dsimp only
  grind

--@ 42886 42835 | 预计到场名单应提前十日交书记，通常可应请求查验，已填问卷则非公开记录 | §§67、23，公众请求，未特别裁定名单例外之外的披露。及时提供与可否查阅分开判断
theorem recordsChoice (lead : Nat) (request restricted completed : Bool) :
    let openList := request=true ∧ restricted=false
    let publicCopy := openList ∧ completed=false
    (openList ∧ ¬publicCopy ↔ request=true ∧ restricted=false ∧ completed=true) ∧
      (lead<10 ∧ openList → request=true ∧ ¬10≤lead) := by
  dsimp only
  grind

--@ 42887 42889 | 罚没地纳税责任本身非有因排除，实际不公正或刑事案件不理解三项基准仍须替换 | §§67A、C，按请求宣誓询问后法院认定，刑事基准分别为推定无罪、控方排除合理怀疑责任、被告无需举证，按一项合取外给
theorem causeTest (tax bias criminal understands : Bool) :
    let replace := bias=true ∨ (criminal=true ∧ understands=false)
    let enlarged := replace ∨ tax=true
    (enlarged ∧ ¬replace ↔ tax=true ∧ bias=false ∧
     (criminal=false ∨ understands=true)) ∧
     (criminal=true ∧ understands=false → replace) := by
  dsimp only
  grind

--@ 42887 42890 | 高等法院多被告刑案口头询问时间按被告合计配给控方，逐人等时不保证合计等时，个别偏见询问独立 | §67A、D，依法请求，二名被告，时间为允许而非实用。庭外因素已达到个别询问触发程度时须分开，其他合理限制和程序均满足
theorem defenseTime (defA defB state : Nat) (extraneous individual : Bool) :
    let aggregate := state=defA+defB
    let required := extraneous=true → individual=true
    (aggregate ∧ state=defA ↔ state=defA ∧ defB=0) ∧
     (aggregate ∧ ¬required ↔ aggregate ∧ extraneous=true ∧ individual=false) := by
  dsimp only
  grind

--@ 42888 42887 | 每方四次分别核，总计不超八次不能替代逐方限额，认定公正后至开审前仍可行使 | §§67A、B，普通民事两方无额外挑战，非歧视性行使，计数不含已因偏见被换者，排除法院规则另定
theorem civilChallenges (a b : Nat) (started : Bool) :
    let correct := a≤4 ∧ b≤4 ∧ started=false
    (correct → a+b≤8) ∧
     (started=false ∧ a+b=8 → (correct ↔ a=4 ∧ b=4)) ∧
     (a=3 ∧ b=5 → a+b=8 ∧ ¬correct) := by
  dsimp only
  grind

--@ 42891 42892 42893 | 六人或十二人民事团增选候补后不能按初始全团算六分之五，错算使恰五票或十票达标的裁决落空 | §§68至68B，普通足额、恰增一人或二人，宣誓后指定首席不入候补箱，排除有因减员、指令裁决、当事人合意和其他规则
theorem verdictDenominator (yes : Nat) (large : Bool) :
    let required := if large then 12 else 6
    let extra := if large then 2 else 1
    let box := required+extra-1
    let proper := 5*required≤6*yes
    let mistaken := 5*(box+1)≤6*yes
    (proper ∧ ¬mistaken ↔
     (large=false ∧ yes=5) ∨ (large=true ∧ (yes=10 ∨ yes=11))) ∧
     (box-extra=required-1) := by
  dsimp only
  cases large <;> simp <;> omega

--@ 42891 42854 | 评议后有强理由或紧急且听证后解除，在实际解任且有候补时须随机递补并重新评议 | §§39、68，排除其他解任法源，普通程序，候补仍在，实际解任非权限自动结果。重新评议不延续已投票数
theorem replaceAndRestart (hearing emergency compelling removed restart : Bool) :
    let allowed := hearing=true ∧ (emergency=true ∨ compelling=true)
    let complete := allowed ∧ removed=true ∧ restart=true
    (allowed ∧ removed=true ∧ ¬complete ↔
     hearing=true ∧ (emergency=true ∨ compelling=true) ∧ removed=true ∧ restart=false) ∧
     (removed=false → ¬complete) := by
  dsimp only
  grind

--@ 42894 | 第二次无果返回后禁止再送的两项例外为陪审团同意或请求解释法律，不能把两项合取 | §68C，充分评议，已返回一次或两次，未含强迫裁决、法院另有权终止审判，不推自动再送
theorem deadlock (returns : Nat) (consent clarify : Bool) :
    let mayContinue := returns=1 ∨ (returns=2 ∧ (consent=true ∨ clarify=true))
    let wrong := returns=1 ∨ (returns=2 ∧ consent=true ∧ clarify=true)
    mayContinue ∧ ¬wrong ↔ returns=2 ∧ consent≠clarify := by
  dsimp only
  grind

--@ 42896 | 民事现场查看须动议并预付陪审及随行人员费用，胜诉才按该款计入成本，刑案查看无同一预付文字 | §69A，查看对象相关，法院已酌准民事查看时再问成本；刑事已组团，只比该条门槛
theorem civilView (jury officer paid : Nat) (motion prevailed civil : Bool) :
    let gate := civil=true ∧ motion=true ∧ jury+officer≤paid
    let costs := gate ∧ prevailed=true
    (gate ∧ ¬costs ↔ gate ∧ prevailed=false) ∧
     (civil=true ∧ motion=true ∧ paid=jury → (gate ↔ officer=0)) ∧
     (civil=false → ¬costs) := by
  dsimp only
  grind

--@ 42899 42902 | 欺诈性违法加名或删名的刑罚边界，与受损当事人及时异议的撤销门槛分立 | §§71、74，普通非结构性名单瑕疵，刑罚上限仅定罪后，特别损害与及时性外给，不判必然撤销或有罪
theorem listFraud (fine months : Nat) (fraud insert delete timely prejudice : Bool) :
    let conduct := fraud=true ∧ (insert=true ∨ delete=true)
    let limit := fine≤10000 ∧ months≤24
    let review := timely=true ∧ prejudice=true
    (conduct ∧ ¬review ↔ conduct ∧ (timely=false ∨ prejudice=false)) ∧
     (conduct ∧ ¬limit ↔ conduct ∧ (10000<fine ∨ 24<months)) := by
  dsimp only
  grind

--@ 42901 42902 | 陪审池组成异议通常须在个人询问前提出并裁决，异议保全和特别损害两个撤销必要条件不代替该时序 | §§73、74，书面附宣誓及事实人口资料，排除另命，时点严格排序，非结构性程序错误。未证明满足时应准
theorem challengeStage (filed decided exam : Nat) (preserved harm : Bool) :
    let early := filed<exam ∧ decided<exam
    let review := preserved=true ∧ harm=true
    (early ∧ ¬review ↔ max filed decided<exam ∧ (preserved=false ∨ harm=false)) ∧
     (review ∧ filed<exam ∧ ¬early ↔ review ∧ filed<exam ∧ exam≤decided) := by
  dsimp only
  grind

--@ 42901 42887 | 组成异议成立排除整个候选池，不能仅按个别不公正补一人，二者差额恰为其余人数 | §§73、67A，各自适用阶段平行比较，固定对照只有一人被个别认定，候选池为正整数，无交叉续审
theorem poolVsPerson (pool : Nat) (h : pool≥1) :
    (pool=1 ↔ pool-1=0) ∧
     (pool>1 ↔ 1<pool ∧ pool-1+1=pool) ∧
     (pool=12 → pool-1=11) := by
  omega

--@ 42903 | 审理本案陪审员受同次开庭当事人款待，审前或审后均可因相对方动议触发另审裁量 | §74A，固定同次开庭已有裁决，审前与审后为互斥输入，只计规定途径，不处理贿赂等另法
theorem gratuityRoute (sitting actual opponent after : Bool) :
    let relief := sitting=true ∧ actual=true ∧ opponent=true
    let afterOnly := relief ∧ after=true
    (relief ∧ ¬afterOnly ↔ sitting=true ∧ actual=true ∧ opponent=true ∧ after=false) ∧
     (opponent=false → ¬relief) := by
  dsimp only
  grind

--@ 42900 42869 | 办公室官方电子记录年后保存三年，书记官的大陪审财务问卷解散后一年；同年末解散仍有两年差 | §§72、52，分别属于两个保管者，假定同年12月底解散，整月到期测试，不推届满应销毁或可公开
theorem recordRetention (months : Nat) :
    let record := months<36
    let questionnaire := months<12
    (record ∧ ¬questionnaire ↔ 12≤months ∧ months≤35) ∧
     (questionnaire → record) := by
  dsimp only
  omega

--@ 42904 42905 42906 | 司法中心不能供给且委员会同意方可转外采购服务，适用采购条件及用受赠资金的国库和用途条件仍独立 | §§75至77，限定实际付费的外部服务交易，合法已接受非联邦赠款，排除特别免购路径
theorem juryProcurement (unavailable committee procurement deposited conform : Bool) :
    let source := unavailable=true ∧ committee=true
    let buy := source ∧ procurement=true
    let spending := buy ∧ deposited=true ∧ conform=true
    (source ∧ ¬spending ↔ source ∧
     (procurement=false ∨ deposited=false ∨ conform=false)) ∧
     (buy ∧ ¬spending → deposited=false ∨ conform=false) := by
  dsimp only
  grind

--@ 42861 42907 42908 | 研究利用率和法院提供数据与年度报告列明管理、满意度信息分属不同环节，及时性不能相互替代 | §§45、78、79，非闰年四月一日序91，报告其他项全具，法院数据及时性按案外标准，研究指改进利用率程序，不推下游报告一定由某法院生成
theorem utilizationReport (report : Nat) (study timely management satisfaction : Bool) :
    let pipeline := study=true ∧ timely=true
    let complete := report≤91 ∧ management=true ∧ satisfaction=true
    (pipeline ∧ ¬complete ↔ pipeline ∧ (report>91 ∨ management=false ∨ satisfaction=false)) ∧
     (complete ∧ ¬pipeline ↔ complete ∧ (study=false ∨ timely=false)) := by
  dsimp only
  grind

--@ 42908 42910 | 年度报告四月一日前必须出，会议六月一日前须委员会批准但可选，同日举办并非均适时 | §§79、80，非闰年从一月一日为1，比较同一日完成上年度报告及召开已计划会议，不推会议为必办
theorem annualConference (day : Nat) (approved : Bool) :
    let publicReport := day≤91
    let conference := day≤152 ∧ approved=true
    (conference ∧ ¬publicReport ↔ 92≤day ∧ day≤152 ∧ approved=true) ∧
     (publicReport ∧ ¬conference ↔ day≤91 ∧ approved=false) := by
  dsimp only
  grind


--@ 42693 42708 42743 | 公证人签发被告申请的证人传票须记明申请方，送达可展示并宣读、交副本或留住所；贫困被告传证不以预付旅行出庭费为必要 | c.233 §§1至3，固定公证人已接有效请求及送达人适格，以展示宣读或留住所两类事实测试，排除其他送达规则。非本人自愿
theorem criminalSummons (noted read abode indigent paid : Bool) :
    let valid := noted=true ∧ (read=true ∨ abode=true)
    let required := valid ∧ (indigent=true ∨ paid=true)
    (required ∧ paid=false ↔ valid ∧ indigent=true ∧ paid=false) ∧
     (valid ∧ ¬required ↔ valid ∧ indigent=false ∧ paid=false) := by
  dsimp only
  grind

--@ 42754 42755 | 涉及银行专员公务时，知情本部门人员代到场可构成履行，法院另令则不得仅靠该路径排除缺席损害 | §§3A、4，已合法传唤，自身未出席，固定有因果损害且无其他缺席理由。比较代履行与普通路径，不排法院另设方式
theorem commissionerAppearance (official substitute ordered otherExcuse : Bool) :
    let substituteOK := official=true ∧ substitute=true ∧ ordered=false
    let exposure := ¬substituteOK ∧ otherExcuse=false
    (otherExcuse=false ∧ ¬exposure ↔ otherExcuse=false ∧ substituteOK) ∧
     (ordered=true → (exposure ↔ otherExcuse=false)) := by
  dsimp only
  grind

--@ 42755 42766 | 依法必须出席而无正当原因未到，损害赔偿和藐视不同。刑事可罚二百并至一月，其他只测二十 | §§4、5，限列明法院前缺席，固定适格证人，罚额及期限为上限，实际裁量、赔偿额与其他程序另核
theorem defaultConsequences (fine months loss : Nat) (excuse criminal : Bool) :
    let contempt := excuse=false
    let damages := contempt ∧ 0<loss
    let penalty := contempt ∧ (if criminal then fine≤200 ∧ months≤1 else fine≤20 ∧ months=0)
    (damages → contempt) ∧
     (penalty ∧ fine>20 → criminal=true ∧ months≤1) ∧
     (contempt ∧ loss=0 → ¬damages) := by
  dsimp only
  grind

--@ 42789 42814 42819 | 市议会证人按民事费且已传唤交费才有本节缺席带到路径，行政参事会的转引则是州议会标准 | §§7至9，分别为权限内听证，题设传唤方式正确，缺席确定。比较费路径与§9适用主体，不推行政参事会无他权
theorem councilWarrant (municipal civilFee legislativeFee : Bool) :
    let fees := if municipal then civilFee else legislativeFee
    let warrant := municipal=true ∧ fees=true
    (warrant ↔ municipal=true ∧ civilFee=true) ∧
     (fees=true ∧ ¬warrant ↔ municipal=false ∧ legislativeFee=true) := by
  dsimp only
  grind

--@ 42694 42695 | 可传唤但不能强制到场之庭可请法官强制到场和作证，已有强制到场权限之庭则请求强制作证 | §§10、11，适格机关已申请，固定其自身无强制作证权限。上级法院裁量未行使，分别表示两条法源入口
theorem tribunalPowers (summon compel : Bool) :
    let ten := summon=true ∧ compel=false
    let eleven := summon=true ∧ compel=true
    ((ten ∨ eleven) ↔ summon=true) ∧ ¬(ten ∧ eleven) ∧ (compel=true → ¬ten) := by
  dsimp only
  grind

--@ 42696 42697 | 缅因或毗邻州普通刑事证书路径，双倍法定费和双倍往返旅行支出分别足额方进入最高三百罚则，统一法未自行废除此途径 | §§12、13、13C，适格书记证明属地居民及重要性，已送且无正当理由拒赴。非保护医疗活动及无其他障碍，未推实际罚款
theorem neighborCertificate (fee roundTrip paidFee paidTrip penalty : Nat) (maine adjacent : Bool) :
    let state := maine=true ∨ adjacent=true
    let due := state ∧ 2*fee≤paidFee ∧ 2*roundTrip≤paidTrip
    let valid := due ∧ penalty≤300
    (state ∧ ¬valid ↔ state ∧
     (paidFee<2*fee ∨ paidTrip<2*roundTrip ∨ 300<penalty)) ∧
     (due → 2*(fee+roundTrip)≤paidFee+paidTrip) := by
  dsimp only
  grind

--@ 42698 42700 | 外州证人强制程序须重要且必要、无过度困难及目的和过境州均提供针对入境前事项的保护，单有目的州保护不足 | §§13A、13C，互惠、法院证书和听证齐，一过境州，排除特别禁止及羁押建议。事项相对入境顺序分立，不判断外州法实际内容
theorem uniformWitness (arose entrance : Nat) (material necessary hardship destination transit : Bool) :
    let baseline := material=true ∧ necessary=true ∧ hardship=false ∧ destination=true
    let process := baseline ∧ transit=true
    let oldMatter := arose<entrance
    (baseline ∧ ¬process ↔ baseline ∧ transit=false) ∧
     (process ∧ ¬oldMatter ↔ process ∧ entrance≤arose) := by
  dsimp only
  grind

--@ 42698 18907 | 通常传唤要件齐备下，保护医疗调查的阻断在联邦强制或本地亦构成犯罪时不触发，患者不在州内本身不改变保护 | §13A及c.12 §11I½(a)，限依法持照且身处本州提供本州允许的明列服务，排除不达标准及歧视。犯罪为同一组行为全部在本州发生时；未合并其他协助禁止
theorem shieldTrigger (below discrimination federal localCrime away : Bool) :
    let covered := below=false ∧ discrimination=false
    let blocked := covered ∧ federal=false ∧ localCrime=false
    let mistaken := blocked ∧ away=false
    (blocked ∧ ¬mistaken ↔ below=false ∧ discrimination=false ∧
      federal=false ∧ localCrime=false ∧ away=true) ∧
     (covered ∧ ¬blocked ↔ covered ∧ (federal=true ∨ localCrime=true)) := by
  dsimp only
  grind

--@ 42698 18907 | 2025年新增的机关不协助规则与传票障碍分别编码。原已因调查保护服务且无本地罪名而禁发时，再加协助关不改变该项禁发 | §13A及c.12 §11I½(g)，限定两关同时覆盖的调查，行为全在麻州也合法，已排除(f)，无其他不法，机关涵盖与否及是否属协助外给，未认定法院即行政机关
theorem agencyOverlap (covered federal agency assistance : Bool) :
    let prior := covered=true ∧ federal=false
    let additional := agency=true ∧ assistance=true ∧ covered=true ∧ federal=false
    let both := prior ∨ additional
    (both ↔ prior) ∧
     (prior ∧ ¬additional ↔ prior ∧ (agency=false ∨ assistance=false)) := by
  dsimp only
  grind

--@ 42698 42699 | 两向互惠证人往返每英里十美分、出行出席每日五美元；来麻证人超证书期留置另须法院命令及立即按日给付 | §§13A、13B，整美分计，所列日数为合格日总数，额外支出以已足原预付为前提，无其他支付法源
theorem interstateTender (miles days beyond supplement : Nat) (ordered : Bool) :
    let initial := 10*miles+500*days
    let total := initial+500*beyond
    let continuation := beyond=0 ∨ (ordered=true ∧ 500*beyond≤supplement)
    (total=initial ↔ beyond=0) ∧
     (¬continuation ↔ 0<beyond ∧ (ordered=false ∨ supplement<500*beyond)) := by
  dsimp only
  grind

--@ 42702 42703 42704 42707 | 仲裁等适格人员可主持，通常举手；声明其他方式更庄重或按适用宗教礼仪是独立替代条件，无宗教者仍须真实作证 | §§14至16、19，后两种方式只比较许可，固定依法任命的仲裁员前证人，不涉§§17、18。无信仰不构成可信度攻击依据
theorem oathModes (authorized solemn otherReligion none hand : Bool) :
    let regular := authorized=true ∧ hand=true
    let alternate := authorized=true ∧ (solemn=true ∨ otherReligion=true)
    let obligation := authorized=true ∧ none=true
    (alternate ∧ ¬regular ↔ authorized=true ∧ hand=false ∧ (solemn=true ∨ otherReligion=true)) ∧
     (obligation ∧ hand=false → authorized=true ∧ ¬regular) := by
  dsimp only
  grind

--@ 42705 42706 | 贵格会成员可直接确认，其他人声明良心顾虑后尚须经调查认可。故只看宗教身份漏掉已认可的非成员 | §§17、18，法院要求宣誓，无其他替代方式。适格确认仍受伪证约束
theorem affirmation (friend scruple accepted : Bool) :
    let alternative := friend=true ∨ (scruple=true ∧ accepted=true)
    (alternative ∧ friend=false ↔ friend=false ∧ scruple=true ∧ accepted=true) ∧
     (scruple=true ∧ ¬alternative ↔ scruple=true ∧ friend=false ∧ accepted=false) := by
  dsimp only
  grind

--@ 42709 | 配偶私人交谈禁证与配偶不得强制作证是两项不同限制，配偶间犯罪解除前项不自动解除后项 | §20 First、Second，刑事被告的现配偶，排除c.273等另行例外，私人交谈无第三人，非子女虐待时对照。仅限条文
theorem spousePaths (privateTalk crimeAgainst childAbuse : Bool) :
    let testimonyBar := privateTalk=true ∧ crimeAgainst=false ∧ childAbuse=false
    let compelBar := childAbuse=false
    (compelBar ∧ ¬testimonyBar ↔ childAbuse=false ∧
     (privateTalk=false ∨ crimeAgainst=true)) ∧
     (testimonyBar → compelBar) := by
  dsimp only
  grind

--@ 42709 | 按条文分别取非亲属且不同户与亲属且同户两个前件，混合身份使两前件都不成立，不能把前者否定直接替换成后者 | §20 Fourth，未成年子女案件，父母就法律权利求教内容对其作不利证言；仅列两句逻辑，法官解释和可采性另核，不将此形式差表示为裁判漏洞
theorem familyHousehold (relative resident : Bool) :
    let outside := relative=false ∧ resident=false
    let both := relative=true ∧ resident=true
    (¬outside ∧ ¬both ↔ relative≠resident) ∧
     (¬(¬outside ↔ both) ↔ relative≠resident) := by
  dsimp only
  grind

--@ 42710 | 受规制职业告解和为寻求宗教或精神慰藉的沟通是独立受保护入口，后者不以仪式属必要功课为条件 | §20A，列名人员且具职业身份，均仅按当事人同意测试，不及一般世俗交谈
theorem pastoralPrivilege (confession discipline spiritual consent : Bool) :
    let ritual := confession=true ∧ discipline=true
    let withheld := (ritual ∨ spiritual=true) ∧ consent=false
    (withheld ∧ ¬ritual ↔ spiritual=true ∧ consent=false ∧
     (confession=false ∨ discipline=false)) ∧
     (consent=true → ¬withheld) := by
  dsimp only
  grind

--@ 42711 | 收养和免除收养同意的披露例外在闭门听证和重大照护关联、儿童福利优先之外另须先告知非保密，普通监护权没有这项附加文字 | §20B(e)，适格心理治疗沟通，封闭审理及实质权衡分别给定，比较该款，不推必然披露
theorem therapyCustody (chambers significant child warned : Bool) :
    let custody := chambers=true ∧ significant=true ∧ child=true
    let adoption := custody ∧ warned=true
    (custody ∧ ¬adoption ↔ chambers=true ∧ significant=true ∧ child=true ∧ warned=false) ∧
     (adoption → custody) := by
  dsimp only
  grind

--@ 42711 | 法院指定检查即使事前已告知不保密，例外仅及精神情绪争点，不能移用作有罪承认 | §20B(b)，法院已作所需事实认定，评价特定举证用途，分离同一内容的用途，不推其他证据规则
theorem mentalExamination (order warned mental guilt : Bool) :
    let openPurpose := order=true ∧ warned=true ∧ mental=true
    let use := openPurpose ∧ guilt=false
    (openPurpose ∧ ¬use ↔ order=true ∧ warned=true ∧ mental=true ∧ guilt=true) ∧
     (guilt=true → ¬use) := by
  dsimp only
  grind

--@ 42712 42713 42714 | 列罪或任一重罪证人有效拒答或很可能拒答均可触发书面豁免令，但仅预计拒答不能使拒答生效条件提前成就 | §§20C至E，适格法院、检察申请、听证及书面令均已完成，题设实际拒答均主张自证其罪特权。拒答与预计分开，排除其他特权
theorem immunityTiming (listed felony likely refused : Bool) :
    let eligible := listed=true ∨ felony=true
    let issue := eligible ∧ (likely=true ∨ refused=true)
    let effective := issue ∧ refused=true
    (issue ∧ ¬effective ↔ eligible ∧ likely=true ∧ refused=false) ∧
     (effective ↔ eligible ∧ refused=true) := by
  dsimp only
  grind

--@ 42714 42716 42717 | 豁免不消除强制下作伪证或藐视的使用例外，受命仍拒可起藐视程序，裁判后拘束不超一年或先履行日 | §§20E、G、H，固定有效书面令与已闻审的藐视认定，年界日外给，无上诉中止。强制作证中例外与后续拒答为独立阶段
theorem immunityContempt (compliance anniversary : Nat) (perjury contempt refused : Bool) :
    let barredUse := perjury=false ∧ contempt=false
    let bound := min compliance anniversary
    (¬barredUse ↔ perjury=true ∨ contempt=true) ∧
     (refused=true → bound≤anniversary ∧ bound≤compliance) ∧
     (bound=anniversary ↔ anniversary≤compliance) := by
  dsimp only
  grind

--@ 42718 42716 | 豁免本人受强制证言不得用于一般追诉，另名被告仅凭该人资料也不得定罪，附加他证只解除单一来源障碍 | §§20G、I，仅一位依法获豁免者，与其他未豁免证据作对照，排除伪证及藐视，不推补强后足以定罪
theorem soleEvidence (againstWitness otherEvidence : Bool) :
    let prohibitedUse := againstWitness=true
    let only := otherEvidence=false
    ¬prohibitedUse ∧ ¬only ↔ againstWitness=false ∧ otherEvidence=true := by
  dsimp only
  grind


--@ 42777 42695 42694 | 能自行传唤并强制到场者仍可寻求上级法官强制作证，不同于因缺席藐视并带到的权限 | §§6、10、11，前者仅限§6列名且发生§5缺席的机关，后者另经申请。是否可签令与实际签令分开
theorem compulsionMatrix (listed contempt summon compel : Bool) :
    let warrant := listed=true ∧ contempt=true
    let testimony := summon=true ∧ compel=true
    let attendance := summon=true ∧ compel=false
    (¬warrant ∧ testimony ↔ (listed=false ∨ contempt=false) ∧ summon=true ∧ compel=true) ∧
     (warrant ∧ ¬(attendance ∨ testimony) ↔ warrant ∧ summon=false) := by
  dsimp only
  grind

--@ 42709 | 被害人既非亲属也不同住，被告行为时未满十八而作证程序时已成年，误按行为日会额外排除亲代证言 | §20 Fourth，Rajiv R. 2025，限定控方在列名程序传不利证人，Vigiani 2021 中辩方主动传亲代后交叉询问另论
theorem testimonyBirthday (incident hearing : Nat) (prosecution : Bool) (h : incident≤hearing) :
    let now := hearing<18 ∧ prosecution=true
    let frozen := incident<18 ∧ prosecution=true
    (now → frozen) ∧
     (frozen ∧ ¬now ↔ prosecution=true ∧ incident≤17 ∧ hearing≥18) := by
  dsimp only
  grind

--@ 42719 42720 42722 | 性侵援助咨询员35小时，与家庭暴力和人口贩运两类人员25小时的差在25至34，不能仅凭训练取代各自主管条件 | §§20J、K、M，三种角色各在对应机构，35按完成35小时解释，主要职责等均齐。仅测试角色定义
theorem counselorHours (hours : Nat) (licensed domestic trafficking : Bool) :
    let assault := 35≤hours ∧ licensed=true
    let abuse := 25≤hours ∧ domestic=true
    let traffickingCase := 25≤hours ∧ trafficking=true
    (abuse ∧ traffickingCase ∧ ¬assault ↔ 25≤hours ∧ domestic=true ∧
     trafficking=true ∧ (hours≤34 ∨ licensed=false)) ∧
     (assault → 25≤hours) := by
  dsimp only
  grind

--@ 42719 42720 42721 | 具资格中心地址保密与顾问沟通的书面同意门槛分离，交付通信同意不能直接套给中心街址 | §§20J、K、L，民事请求，来源为两款所列机构，对象仅中心地址或适格保密交流。仅比较成文限制，无宪法覆核或其他强制披露
theorem shelterPrivacy (domestic crisis location written : Bool) :
    let scope := domestic=true ∨ crisis=true
    let protectedInfo := scope ∧ (location=true ∨ written=false)
    let consentOnly := scope ∧ written=false
    (protectedInfo ∧ ¬consentOnly ↔ scope ∧ location=true ∧ written=true) ∧
     (location=false → (protectedInfo ↔ consentOnly)) := by
  dsimp only
  grind

--@ 42720 42722 | 家暴和人口贩运案件刑事转交条件须先有法院审查和有利被告内容，后者未成年人在非刑事发现中另看监护人书面同意 | §§20K、M，限两款明示文字比较，不重建Lampron–Dwyer程序，不据此推实际取阅或采纳。非刑事限所列程序
theorem confidentialReview (child victim guardian examined exculpatory : Bool) :
    let noncriminal := if child then guardian else victim
    let criminal := examined=true ∧ exculpatory=true
    (criminal ∧ noncriminal=false ↔ criminal ∧
     ((child=true ∧ guardian=false) ∨ (child=false ∧ victim=false))) ∧
     (examined=false → ¬criminal) := by
  dsimp only
  grind

--@ 42723 | 为儿童家庭部门社工验证工作证时，善意怀疑仅解除必须接受证件的条件，不能据此强索驾照或私人联系方式 | §20N(c)(d)(e)，公务中、已出示合格证，另查执法报告发放前地址和私人电话删节，不判断可用其他认证途径
theorem identityException (doubt accepted license privateDemand reportPrivate : Bool) :
    let identity := doubt=true ∨ accepted=true
    let requirements := license=false ∧ privateDemand=false
    let release := reportPrivate=false
    (identity ∧ ¬requirements ↔ identity ∧
     (license=true ∨ privateDemand=true)) ∧
     (requirements ∧ ¬release ↔ license=false ∧ privateDemand=false ∧ reportPrivate=true) ∧
     (doubt=true ∧ accepted=false ∧ release → identity ∧ (requirements ↔
      license=false ∧ privateDemand=false)) := by
  dsimp only
  grind

--@ 42723 | 法院披露家庭联系方式的例外需正当事由并经下令，能限制时还须加限制；工作地址另循机构认证送达 | §20N(a)(b)，适格社工，诉前或法院程序，工作地址由机构认证，其他诉讼送达规则齐备，后者不自动满足私人信息披露
theorem socialWorkerOrder (cause order possible limits workplace : Bool) :
    let exceptionPath := cause=true ∧ order=true ∧ (possible=true → limits=true)
    (workplace=true ∧ ¬exceptionPath ↔ workplace=true ∧
     (cause=false ∨ order=false ∨ (possible=true ∧ limits=false))) ∧
     (exceptionPath ∧ limits=false → possible=false) := by
  dsimp only
  grind

--@ 42724 | 危机干预信息有保密例外，提供者为事件参与人、受助者明示同意且放弃、另向第三人透露各能触发所列例外 | §20O(b)(c)(vi)(vii)，适格人员和服务，排除前五项，明示同意专指作证，未推其他法不再限制
theorem peerCommunication (participant waive express third : Bool) :
    let waiver := waive=true ∧ express=true
    let outside := participant=true ∨ waiver ∨ third=true
    (outside ∧ ¬waiver ↔ (participant=true ∨ third=true) ∧
     (waive=false ∨ express=false)) ∧
     (participant=false ∧ third=false → (outside ↔ waiver)) := by
  dsimp only
  grind

--@ 42725 | 最低刑期届满起算与判刑日不等，排除潜逃期间后，州监禁重罪十年关仍可能通过而误用判刑日会失败 | §21 Third 和时间排除句，无后续犯罪，完整年，用于可信度，假定所有潜逃时间在最低期届满之后，末日按未过十年计，其他限制另核
theorem convictionClock (term elapsed absent : Nat) :
    let prison := elapsed-term-absent≤10
    let fromSentence := elapsed-absent≤10
    (fromSentence → prison) ∧
     (prison ∧ ¬fromSentence ↔ 10+absent<elapsed ∧ elapsed≤10+absent+term) := by
  dsimp only
  omega

--@ 42725 | 一般轻罪过五年与适格非州监禁重罪过十年的例外各核后续犯罪窗口，单罚款交通记录还独需近五年另罪 | §21 First、Second、Fourth，比较不同背景的见证者，完整年且避开恰满五、十年的后罪边界；普通轻罪及非州监禁重罪按判刑，后罪在其后
theorem laterOffense (prior recent : Nat) (hasOther : Bool) :
    let five := hasOther=true ∧ recent<5
    let misdemeanor := prior≤5 ∨ five
    let felony := prior≤10 ∨ (hasOther=true ∧ recent<10)
    (misdemeanor → felony) ∧
     (misdemeanor ∧ ¬five ↔ prior≤5 ∧ (hasOther=false ∨ recent≥5)) ∧
     (prior>10 → (felony ∧ ¬misdemeanor ↔ hasOther=true ∧ 5≤recent ∧ recent<10)) := by
  dsimp only
  grind

--@ 42726 42727 | 工作圈名誉与居住社区受同等限制，法定性行为名誉禁用不因来自工作圈而解除，具体实例另核 | §§21A、B，适格列罪案件，仅争此类名誉和实例，排除宪法例外，实例程序包已含书面动议、举证说明、庭内审查、书面权衡
theorem reputationBarrier (workplace specific defendant recentCondition procedure : Bool) :
    let illustrated := specific=true ∧ (defendant=true ∨ recentCondition=true) ∧ procedure=true
    let erroneous := illustrated ∨ (workplace=true ∧ specific=false)
    (erroneous ∧ ¬illustrated ↔ workplace=true ∧ specific=false) ∧
     (illustrated ∧ defendant=false → recentCondition=true ∧ procedure=true) := by
  dsimp only
  grind

--@ 42728 42729 | 传对方公司负责人或代理可交叉询问，举本人矛盾前言仍需指明场合、询问且承认时给解释机会 | §§22、23，假设两规则在该程序均适用，主体为实际被传的公司人员。诉讼规则可能改变次序，不推本方可用坏品格攻击
theorem callingAdverse (officer agent occasion asked explain : Bool) :
    let cross := officer=true ∨ agent=true
    let proof := occasion=true ∧ asked=true ∧ explain=true
    cross ∧ ¬proof ↔ cross ∧ (occasion=false ∨ asked=false ∨ explain=false) := by
  dsimp only
  grind

--@ 42730 | 人伤案书面请求后迟于十日提供陈述副本，只有落在法院准许的延长期内才通过本时限 | §23A，适格签署或录制陈述，文本或逐字稿准确，按请求后日数，法院经动议并通知准延，未推必然可采
theorem writtenCopy (day allowed : Nat) (recorded signed : Bool) :
    let subjectMatter := recorded=true ∨ signed=true
    let ordinary := day≤10
    let withExtension := day≤max 10 allowed
    subjectMatter ∧ withExtension ∧ ¬ordinary ↔
     subjectMatter ∧ 11≤day ∧ day≤allowed := by
  dsimp only
  grind

--@ 42731 42711 | 法院精神检查陈述既受争点限制又排除认罪，按精神争点且非认罪仍不能省略撤除治疗特权所需告知 | §23B、§20B(b)，适用c.123 §§15、16且同时构成受保护沟通，法院确认全部要件中仅告知待查，未及其他例外
theorem examIntersection (mental confessed warned : Bool) :
    let statutory := mental=true ∧ confessed=false
    let intersection := statutory ∧ warned=true
    (statutory ∧ ¬intersection ↔ mental=true ∧ confessed=false ∧ warned=false) ∧
     (confessed=true → ¬intersection) := by
  dsimp only
  grind

--@ 42732 | 非司法指定调解人三十小时培训加四年经验或受三年机构约束，劳动争议除外，两项经验都要求会漏掉仅满足一项者 | §23C，非当事人，书面协议和沟通场合均齐，年数为完整年，机构关系已具，排除司法政府指定路径
theorem mediationPrerequisites (hours experience institution : Nat) (labor : Bool) :
    let base := hours≥30 ∧ labor=false
    let qualified := base ∧ (experience≥4 ∨ institution≥3)
    let strict := base ∧ experience≥4 ∧ institution≥3
    qualified ∧ ¬strict ↔ base ∧
     ((experience≥4 ∧ institution<3) ∨ (experience<4 ∧ institution≥3)) := by
  dsimp only
  grind

--@ 42733 | 非故意事故向伤者或其家属表达同情仅限民事举作承责用途，不能推所有表达和用途均排除 | §23D，已认定纯同情非独立过失承认，不涉医疗另法，家属按列明资格
theorem sympathyUse (willful injured family liability : Bool) :
    let recipient := injured=true ∨ family=true
    let bar := willful=false ∧ recipient ∧ liability=true
    (recipient ∧ ¬bar ↔ recipient ∧ (willful=true ∨ liability=false)) ∧
     (bar ∧ injured=false → family=true) := by
  dsimp only
  grind

--@ 42734 | 智力障碍定义要十八岁前表现且至少两项能力限制，刑事与非刑事的证明标准不同，不能因达较低标准自动越过较高标准 | §23E(a)(b)，已有限制程度及智力认定、适格动议听证和法定严重损害风险，两个标准是否达成由法院判定，不给阈值百分比
theorem alternativeTestimony (onset skills : Nat) (preponderance clear : Bool) (h : clear=true → preponderance=true) :
    let definition := onset<18 ∧ 2≤skills
    let criminal := definition ∧ clear=true
    let civil := definition ∧ preponderance=true
    (civil ∧ ¬criminal ↔ onset<18 ∧ 2≤skills ∧ preponderance=true ∧ clear=false) ∧
     (criminal → civil) := by
  dsimp only
  grind

--@ 42735 | 暴力刑事控诉中既往受虐经历和关系模式专家意见分别可进入合理性论证，误要求两项兼具会排除单项 | §23F，已主张正当防卫、胁迫或意外且证明目的及基础适格，仅比较本节允许，不排除其他法源
theorem defensiveEvidence (defense coercion accident history expert : Bool) :
    let trigger := defense=true ∨ coercion=true ∨ accident=true
    let possible := trigger ∧ (history=true ∨ expert=true)
    let mistake := trigger ∧ history=true ∧ expert=true
    possible ∧ ¬mistake ↔ trigger ∧ history≠expert := by
  dsimp only
  grind


--@ 42855 | 七十岁自动失格过滤错误排除的，恰是七十以上但没有在回复中选择退出者，未满十八者独立失格 | §4(1)(2)，按相关年龄已明确、辖区资格完备且无其他事由，选择限定法定答复
theorem seniorElection (years : Nat) (declines : Bool) :
    let ageGround := years<18 ∨ 70≤years ∧ declines=true
    let automatic := years<18 ∨ 70≤years
    (automatic ∧ ¬ageGround ↔ 70≤years ∧ declines=false) ∧
     (18≤years ∧ years<70 → ¬ageGround) := by
  dsimp only
  grind

--@ 42736 42738 42752 | 住处到开庭地超过三十英里可在相应程序录证，住处到录证地超过二十英里仍不满足就近强制门槛 | §§24、25、38，州内居民，土地或遗嘱法院民事案，排除其他两种取证事由。两套民诉规则任一覆盖则退出本组路径
theorem threeDistances (trial location : Nat) (civil district : Bool) :
    let scope := civil=false ∧ district=false
    let take := scope ∧ 30<trial
    let compel := take ∧ location≤20
    (take ∧ ¬compel ↔ scope ∧ 31≤trial ∧ 21≤location) ∧
     ((civil=true ∨ district=true) → ¬take) := by
  dsimp only
  grind

--@ 42753 42761 | 外州诉讼的州内非居民按送达地计算十英里门槛，向外州指定专员强制出席另须本州法定人员发出程序 | §§39、45合读，外州案件，州内实际找到的非居民，专员合法指定，本地邮寄不当然等于法定程序，仅检验两道条件
theorem outStateProcess (distance : Nat) (justice notary : Bool) :
    let process := justice=true ∨ notary=true
    let route := distance≤10 ∧ process
    (distance≤10 ∧ ¬route ↔ distance≤10 ∧ justice=false ∧ notary=false) ∧
     (process → (¬route ↔ 11≤distance)) := by
  dsimp only
  grind

--@ 42737 | 原告请求的医疗证言速记费先由原告负担，胜诉再加判，保险仅切换最终支付主体 | §24A，地区法院民事审判已授权纯医疗用途，保险是否覆盖已定，费用为正，不计收款风险
theorem medicalCost (cost : Nat) (won insured : Bool) (h : cost>0) :
    let carrier := if won && insured then cost else 0
    let defense := if won && !insured then cost else 0
    (carrier+defense=if won then cost else 0) ∧
     (carrier=0 ∧ defense>0 ↔ won=true ∧ insured=false) ∧
     (cost-(carrier+defense)=0 ↔ won=true) := by
  dsimp only
  grind

--@ 42739 42740 42742 | 已送达诉讼文书并申请，由对方代理人受副本可独立满足对象门槛，但不消灭通知义务，书面放弃或逾期未应诉方能免通知 | §§26、27、29，已向治安法官或公证人申请，固定书面通知分支、方式和期间合规，代理人有权收件、无其他对象
theorem noticeOmission (served agent waived defaulted : Bool) :
    let required := served=true ∧ waived=false ∧ defaulted=false
    let missed := required ∧ agent=false
    (served=true ∧ ¬required ↔ served=true ∧ (waived=true ∨ defaulted=true)) ∧
     (required ∧ ¬missed ↔ served=true ∧ waived=false ∧ defaulted=false ∧ agent=true) := by
  dsimp only
  grind

--@ 42741 | 整天整二十英里路程下，通知留二十四小时仍可能短缺路程日，恰由扣除星期日后的天数决定 | §28，认证副本已按要求交付，将两项视为并行下限，以完整日为单位，不处理零头和另加解释
theorem sundayTravel (days sundays blocks : Nat) (h : sundays≤days) :
    let ok := 24≤24*days ∧ 20*blocks≤20*(days-sundays)
    (24≤24*days ∧ ¬ok ↔ 1≤days ∧ days<blocks+sundays) ∧
     (days=2 ∧ sundays=1 ∧ blocks=2 → ¬ok) := by
  dsimp only
  omega

--@ 42744 42745 42746 | 先具结后主询、再对方询问、读毕签名，相邻顺序成立迫使签名时点与具结至少隔四个离散序号 | §§30至32，书面笔录，主持人询问与书写人资格已满足，两方均行使询问且无追加，序号非日
theorem depositionOrder (oath first second review signature : Nat) (h : oath<first ∧ first<second ∧ second<review ∧ review<signature) :
    oath+4≤signature ∧
     (signature=oath+4 → first=oath+1 ∧ second=oath+2 ∧ review=oath+3) := by
  omega

--@ 42747 42748 42749 | 缺席时记录通知并封递合规，也可能因无过错缺席进入酌排，使用原因不再存在另触发必排 | §§33至35，实际缺席，证书其余要素齐全，走密封非直交；原因消失指一切充分原因均消失，酌排限无必排事由
theorem certificateExclusion (noted sealedIntact innocent remains : Bool) :
    let delivered := noted=true ∧ sealedIntact=true
    let discretion := innocent=true ∧ remains=true
    let mandatory := remains=false
    (delivered ∧ ¬mandatory ∧ ¬discretion ↔ delivered ∧ remains=true ∧ innocent=false) ∧
     (delivered ∧ innocent=true → ((discretion ∨ mandatory) ∧ ¬(discretion ∧ mandatory))) := by
  dsimp only
  grind

--@ 42750 42757 42758 | 外州委任取证的书面问题虽已归档通知，保留异议仍要求委任发出前提出并记入，发出同刻已迟 | §§36、41、42，法院签发，合格受任人，默认书面，已应诉，问题未撤回，无反问，不据此确认可采
theorem commissionObjection (objected issued : Nat) (filed notified noted : Bool) :
    let regular := filed=true ∧ notified=true
    let preserved := objected<issued ∧ noted=true
    (regular ∧ ¬preserved ↔ regular ∧ (issued≤objected ∨ noted=false)) ∧
     (objected=issued → ¬preserved) := by
  dsimp only
  grind

--@ 42751 42749 | 前案撤诉后再诉，妥存记录满足复用路径仍不能克服一切使用理由已消失时的必排 | §§37、35，双方及原因同一，原录证合法，妥存指终结至再诉全程，非判定其他异议
theorem secondAction (discontinued nonsuit filed custody remains : Bool) :
    let path := (discontinued=true ∨ nonsuit=true) ∧ filed=true ∧ custody=true
    let survives := path ∧ remains=true
    (path ∧ ¬survives ↔ (discontinued=true ∨ nonsuit=true) ∧ filed=true ∧ custody=true ∧ remains=false) ∧
     (custody=false → ¬survives) := by
  dsimp only
  grind

--@ 42756 42759 | 两项法院规则授权并用，外州证言的归档事项落入一般及境外授权交集，本州归档无须援用境外授权 | §§40、43，限录证归档这一行为，未从授权推定已制定任何规则，受§24限制
theorem rulesOverlap (foreign filing scope : Bool) :
    let general := scope=true ∧ filing=true
    let special := scope=true ∧ filing=true ∧ foreign=true
    ((general ↔ general ∨ special) ∧
     (general ∧ ¬special ↔ scope=true ∧ filing=true ∧ foreign=false)) := by
  dsimp only
  grind

--@ 42760 | 境外非通常路径中，未给充分通知时须认定无法通知，单给通知又欠交叉询问机会仍不足 | §44，非§§41–43路径，当地合法有权者录取，满足仅进入法院酌择，无其他依据
theorem irregularAbroad (notice cross impossible : Bool) :
    let gate := (notice=true ∧ cross=true) ∨ impossible=true
    (gate ∧ notice=false ↔ notice=false ∧ impossible=true) ∧
     (notice=true ∧ impossible=false → (¬gate ↔ cross=false)) := by
  dsimp only
  grind


--@ 42762 42763 | 两名合格录证主持人中具律师身份至少一人，申请列名和送达两层人数均须覆盖全部利益相关人 | §§46、47，书面申请，其余内容已足，律师数按主持人中具有资格者，有限非重复名单与通知对象逐层包含，无放弃，通常方式足够
theorem allInterested (lawyers interested named served : Nat) (h : lawyers≤2 ∧ named≤interested ∧ served≤named) :
    let covered := 0<lawyers ∧ named=interested ∧ served=named
    (covered ↔ 1≤lawyers ∧ served=interested) ∧
     (0<lawyers ∧ ¬covered → served<interested) := by
  dsimp only
  omega

--@ 42764 | 第三人作证遭异议，证明可能重要且有灭失风险仍须排除调查取证或用于诉该证人的目的；要求申请方宣誓与是否提出异议分开 | §48，证人非申请人，已听取当事人，前两事实已认定，宣誓义务限有人提出合法要求
theorem objectedPreservation (objects discovery adverse requested examined : Bool) :
    let blocked := objects=true ∧ (discovery=true ∨ adverse=true)
    let oath := requested=false ∨ examined=true
    (¬blocked ∧ ¬oath ↔ requested=true ∧ examined=false ∧
     (objects=false ∨ discovery=false ∧ adverse=false)) ∧
     (objects=true ∧ adverse=true → blocked) := by
  dsimp only
  grind

--@ 42765 42767 | 保全笔录、主持人签署证书及申请须在取证后九十日内共同登记，非土地案件不以土地所在地登记为默认地点 | §§49、50，笔录和证书内容已合规，三个日期是各文件在同处完成登记距取证的日序，不涉节假日，非土地选一当事人居地
theorem recordPacket (transcript certificate petition : Nat) (land parcel party : Bool) :
    let place := (land=true ∧ parcel=true) ∨ (land=false ∧ party=true)
    let ok := place ∧ transcript≤90 ∧ certificate≤90 ∧ petition≤90
    (ok ↔ place ∧ max transcript (max certificate petition)≤90) ∧
     (land=false ∧ party=false → ¬ok) := by
  dsimp only
  grind

--@ 42768 42775 | 依法境外保全证言和州内保全证言适用同一诉讼关联门槛，列名与受通知者之外还要保留承继关系 | §§51、58，申请人提出原件，就同一权益，比较录证时或以后已有诉讼，限直接相对人与其承继者，不保证采纳
theorem preservedParity (action named notified successor abroad : Bool) :
    let linked := action=true ∧ (named=true ∨ notified=true ∨ successor=true)
    let narrow := action=true ∧ (named=true ∨ notified=true)
    let recognized := (abroad=false ∧ linked) ∨ (abroad=true ∧ linked)
    (recognized ↔ linked) ∧
     (recognized ∧ ¬narrow ↔ action=true ∧ named=false ∧ notified=false ∧ successor=true) := by
  dsimp only
  grind

--@ 42769 42770 42774 | 境外保全外居证人时，向高等法院或最高司法法院申请均可，另有州内土地登记义务；最高司法法院制规权限同样及于高等法院签发者 | §§52、53、57，按所选法院随后有效签发为假设，分别考察申请合规与制规客体，未推定已制规或申请必获准
theorem foreignCommission (superior high petition landCopy : Bool) :
    let forum := superior=true ∨ high=true
    let filing := forum ∧ petition=true ∧ landCopy=true
    let ruleReach := high=true ∨ superior=true
    (ruleReach ∧ ¬filing ↔ forum ∧ (petition=false ∨ landCopy=false)) ∧
     (superior=true ∧ high=false → ruleReach) := by
  dsimp only
  grind

--@ 42771 42772 42773 | 外州保全程序中州内对方至少提前十四日获通知、州外对方适用合理通知，听审充分事由后签发与反问是否实际提出相互独立 | §§54至56，一名州内一名州外相对人、两者均列名，已听审且书面主问已交，反问如交须使用，分步合规检验
theorem foreignHearing (lead : Nat) (reasonable cause filed taken : Bool) :
    let notices := lead≥14 ∧ reasonable=true
    let issue := notices ∧ cause=true
    let valid := issue ∧ (filed=false ∨ taken=true)
    (issue ∧ ¬valid ↔ 14≤lead ∧ reasonable=true ∧ cause=true ∧ filed=true ∧ taken=false) ∧
     (lead=13 ∨ reasonable=false → ¬issue) := by
  dsimp only
  grind

--@ 42776 42778 42779 42771 | 对所有人可用的保全途径要求公告与原程序累计，已知相对人的提前十四日通知不能由一般公告替代 | §§59至61并§54，州内列名相对人，法院签发，全流程合规检查，公告内容含时间、地点、主题及反问权；无追加个别通知令
theorem publicPlusPersonal (lead : Nat) (named general cross : Bool) :
    let publicNotice := named=true ∧ general=true ∧ cross=true
    let both := lead≥14 ∧ publicNotice
    (publicNotice ∧ ¬both ↔ publicNotice ∧ lead≤13) ∧
     (lead≥14 ∧ ¬both ↔ lead≥14 ∧ (named=false ∨ general=false ∨ cross=false)) := by
  dsimp only
  grind

--@ 42780 42767 | 对世登记从命令起三十日，不同于通常保全自取证九十日，命令在取证后第六十日两截止日才重合 | §§62、50，合法取证且已返回并获命令，仅比较两项明示日数与起点。§62 对登记方式的转引是否另叠加九十日未裁断
theorem recordClocks (order recording : Nat) (h : order≤recording) :
    let special := recording≤order+30
    let ordinary := recording≤90
    ((order+30=90) ↔ order=60) ∧
     (special ∧ ¬ordinary ↔ 90<recording ∧ recording≤order+30) ∧
     (order<60 → (special → ordinary)) ∧
     (order=70 ∧ recording=91 → special ∧ ¬ordinary) := by
  dsimp only
  omega

--@ 42781 42768 | 同一申请人就同一权益向无关联第三人使用证言，对世记录路径相对于仅限关系人的路径扩大的恰是相对人不具任何连接时 | §§63、51，分别假设普通及对世程序已依法完成，申请人本人举证且已成诉，原件或登记认证件，仍受其他异议
theorem againstStranger (named notified successor issue : Bool) :
    let common := issue=true ∧ (named=true ∨ notified=true ∨ successor=true)
    let universal := issue=true
    (universal ∧ ¬common ↔ named=false ∧ notified=false ∧ successor=false ∧ issue=true) ∧
     (common → universal) := by
  dsimp only
  grind


--@ 42782 18696 | 废止后新行为无法单靠残留转引进入临终陈述特别路径，废止时已系属的旧法起诉则有默认保留条件 | §64、c.4 §6第二项，2018 c.155 §2已废c.272 §19。仅对比合法系属旧案与废止后新行为两组，无相反立法意图或文义，合法旧案为假设，无涉合宪、其他保留、其他临终证言路径
theorem obsoleteReference (act repealDay : Nat) (pending alleged dying : Bool) :
    let saved := act<repealDay ∧ pending=true
    let special := saved ∧ alleged=true ∧ dying=true
    (repealDay≤act → ¬special) ∧
     (pending=true ∧ act<repealDay → (special ↔ alleged=true ∧ dying=true)) ∧
     (alleged=true ∧ dying=true ∧ ¬special ↔ alleged=true ∧ dying=true ∧ (repealDay≤act ∨ pending=false)) := by
  dsimp only
  grind

--@ 42783 42784 | 民事死亡声明与同案死者书面答问各有传闻障碍解除途径，亲知共同必要，善意认定不足时代表人提交仍可能单独满足后者 | §§65、65A，已按规则交答的当事人死亡，声明位于同案答问中，仅比较法定传闻理由，欠缺善意认定不是恶意认定
theorem hearsayReach (knowledge good representative : Bool) :
    let general := knowledge=true ∧ good=true
    let answer := knowledge=true ∧ representative=true
    ((general ∨ answer) ↔ knowledge=true ∧ (good=true ∨ representative=true)) ∧
     (answer ∧ ¬general ↔ knowledge=true ∧ representative=true ∧ good=false) := by
  dsimp only
  grind

--@ 42785 42783 | 针对遗产的口头允诺主张，可用反向交易习惯驳斥，若没有关于允诺的口头证言则善意亲知的死者声明通道仍可存在 | §§66、65，针对遗嘱执行人的民事案，同时有两份不同证据，习惯有反驳关联性与否外给，只查指定门槛
theorem counterproof (oral rebuts knowledge good : Bool) :
    let habit := oral=true ∧ rebuts=true
    let words := knowledge=true ∧ good=true
    (words ∧ ¬habit ↔ knowledge=true ∧ good=true ∧ (oral=false ∨ rebuts=false)) ∧
     (oral=false → ¬habit) := by
  dsimp only
  grind

--@ 42786 42787 | 衡平案件在法院无另令时沿用法律诉讼取证方式，签名免另证见证手续的路径仍排除遗嘱，旧有宣誓书用途另保留 | §§67、68，已见证文书，衡平救济，比较两条明确授权，不以遗嘱排除推定其他证明绝对不可用
theorem equityWill (ordered will prior : Bool) :
    let viaLaw := ordered=false ∧ will=false
    let available := viaLaw ∨ prior=true
    (available ∧ will=true ↔ prior=true ∧ will=true) ∧
     (¬available ↔ prior=false ∧ (ordered=true ∨ will=true)) := by
  dsimp only
  grind

--@ 42788 42792 | 外州法院记录认证和外州公证宣誓书各有印章条件，后者还要求行为发生于任命辖区，不能由法院记录已认证代替 | §§69、73，外州证据包包括两件，记录保管身份及公证任职资格均合格，两枚印章分别考察，无涉内容真实性
theorem sealScope (clerk courtSeal territory official : Bool) :
    let judicial := clerk=true ∧ courtSeal=true
    let affidavit := territory=true ∧ official=true
    (judicial ∧ ¬affidavit ↔ clerk=true ∧ courtSeal=true ∧ (territory=false ∨ official=false)) ∧
     (official=true ∧ territory=false → ¬affidavit) := by
  dsimp only
  grind

--@ 42790 42793 42794 | 州立法成立法团的法律作为公法，可用授权印本充分证明；印本是否具备并不改变相关州法的司法认知义务 | §§70、74、75，本州成立法人立法或其他公法，所举为其法律内容，非私人章程及个案事实，否定分支只未走该印本路径
theorem corporateActs (incorporation otherLaw material printed authority : Bool) :
    let publicLaw := incorporation=true ∨ otherLaw=true
    let notice := publicLaw ∧ material=true
    let evidence := publicLaw ∧ printed=true ∧ authority=true
    (otherLaw=false ∧ notice ∧ ¬evidence ↔ otherLaw=false ∧ incorporation=true ∧ material=true ∧
      (printed=false ∨ authority=false)) ∧
     (evidence → (notice ↔ material=true)) := by
  dsimp only
  grind

--@ 42794 | 市条例印本通常免认证，真实性受质疑且法院认为必要时，仍要补相应认证或证明 | §75，限第二句，未主张质疑自动排除证据，所需手续由法院确定
theorem questionedPrint (questioned necessary certified attested : Bool) :
    let requirement := questioned=true ∧ necessary=true
    let ready := ¬requirement ∨ certified=true ∨ attested=true
    (¬ready ↔ questioned=true ∧ necessary=true ∧ certified=false ∧ attested=false) ∧
     (questioned=false → ready) := by
  dsimp only
  grind

--@ 42795 | 车辆登记机关副本免第二层签名真伪证明但仍需保管官认证，误免全部将放行未认证副本 | §76，普通州部门与登记机关对比，不取公用运输例外，不否定其他法条途径
theorem signatureException (registry keeper stateSeal : Bool) :
    let gate := keeper=true ∧ (registry=true ∨ stateSeal=true)
    let loose := registry=true ∨ (keeper=true ∧ stateSeal=true)
    (loose ∧ ¬gate ↔ registry=true ∧ keeper=false) ∧
     (gate ∧ stateSeal=false ↔ keeper=true ∧ registry=true ∧ stateSeal=false) := by
  dsimp only
  grind

--@ 42796 | 依两部证券法之一申报的副本，保管人认证须与委员之一或秘书的合规证书组合，不须两者共同签证 | §76A，联邦证券交易委员会或合法继受者，证书须证明适格人与形式，身份及真实性另核
theorem commissionCopy (act33 act34 keeper member secretary : Bool) :
    let act := act33=true ∨ act34=true
    let valid := act ∧ keeper=true ∧ (member=true ∨ secretary=true)
    let excessive := act ∧ keeper=true ∧ member=true ∧ secretary=true
    (valid ∧ ¬excessive ↔ act ∧ keeper=true ∧ member≠secretary) ∧
     (keeper=false → ¬valid) := by
  dsimp only
  grind

--@ 42797 | 旧运价档案印件有编号和生效日期才走免认证正确性推定，单列其中之一不足 | §76B，限假定已经向州际商务委员会实际归档的旧件，未把继任机关视为法定旧机构，未由日期推定现行
theorem archivalRates (archived number dateLabel : Bool) :
    let presumptive := archived=true ∧ number=true ∧ dateLabel=true
    let loose := archived=true ∧ (number=true ∨ dateLabel=true)
    (loose ∧ ¬presumptive ↔ archived=true ∧ number≠dateLabel) ∧
     (archived=false → ¬presumptive) := by
  dsimp only
  grind

--@ 42798 42799 42802 | 银行账务副本等效认证与付款的初步证明分开，主管认证可另走副本路径，付款对账单仍需可辨的票据副本配合 | §§77、77A、79A，适格银行及票据，宣誓指完整盖章且载明真确完备等要件，§79A仅用银行部分，未据此裁断票据争议
theorem bankCopy (affidavit certified paid legible : Bool) :
    let original := affidavit=true ∨ certified=true
    let payment := paid=true ∧ legible=true
    (original ∧ paid=true ∧ ¬payment ↔ original ∧ paid=true ∧ legible=false) ∧
     (original ∧ affidavit=false ↔ certified=true ∧ affidavit=false) := by
  dsimp only
  grind


--@ 42816 42817 42818 | 同一儿童庭外陈述在三类程序的明示门槛不同，指定保护程序不因缺少一般路径的不能作证或可靠性要素就被本条挡下 | §§81至83，未满十岁、相同法定题材、材料性已认定，听者证言和证明力比较另给。非§119特定案取一般民事或刑事法条要素，未合并宪法附加要求、旧法保留或事实认定
theorem childForum (years : Nat) (heard stronger unavailable reliable : Bool) :
    let protective := years<10 ∧ heard=true ∧ stronger=true
    let usual := protective ∧ unavailable=true ∧ reliable=true
    (protective ∧ ¬usual ↔ years≤9 ∧ heard=true ∧ stronger=true ∧
     (unavailable=false ∨ reliable=false)) ∧
     (10≤years → ¬protective ∧ ¬usual) := by
  dsimp only
  grind

--@ 42816 42817 | 仅比较特别可靠性清单，民事文本明列佐证审查，不能据此把有佐证和已审查佐证混为一事 | §§81(c)(2)、82(c)(2)完整列举部分，其他项目已审查，清晰性有指定专家支持，刑事只比法条列举，不是刑事宪法充分条件
theorem corroborationReview (clarity timing sincerity considered existsProof : Bool) :
    let shared := clarity=true ∧ timing=true ∧ sincerity=true
    let civil := shared ∧ considered=true
    let strict := civil ∧ existsProof=true
    (shared ∧ ¬civil ↔ shared ∧ considered=false) ∧
     (civil ∧ ¬strict ↔ shared ∧ considered=true ∧ existsProof=false) := by
  dsimp only
  grind

--@ 42816 42817 | 证人未到与已尽合理手段仍未能促到的差额，另受勤勉善意及法官具体记录限制 | §§81(b)(4)、82(b)(4)，只比缺席路径，无其他不能作证事由，无法送达本身不等于穷尽合理手段
theorem availabilityEfforts (absent processFails otherFails diligent findings : Bool) :
    let nonappearance := absent=true ∧ processFails=true
    let found := nonappearance ∧ otherFails=true ∧ diligent=true ∧ findings=true
    (nonappearance ∧ ¬found ↔ nonappearance ∧
     (otherFails=false ∨ diligent=false ∨ findings=false)) ∧
     (otherFails=false → ¬found) := by
  dsimp only
  grind

--@ 42800 | 交易即刻或合理期间内按常规制作，仍须严格早于诉讼开始；符合该基础时刑事陪审审理另有基础事实交陪审判断 | §78，已认定善意及常规记录制度，合理期间末日外给，已排除其他障碍，提交义务在实际准入后，仅核时点及移交
theorem businessTiming (event entry suit endTime : Nat) (criminal jury : Bool) :
    let timed := event≤entry ∧ entry≤endTime ∧ entry<suit
    let submit := timed ∧ criminal=true ∧ jury=true
    (event≤entry ∧ entry≤endTime ∧ ¬timed ↔ event≤entry ∧ entry≤endTime ∧ suit≤entry) ∧
     (timed ∧ ¬submit ↔ timed ∧ (criminal=false ∨ jury=false)) := by
  dsimp only
  grind

--@ 42801 42811 | 医院和普通企业在制作要求下交书记官保管，通知后七天均未领回时触发寄还，仅医院条文明示认证邮件 | §§79、79J，试审完毕已发通知，无授权人七天内领回，比较各自文本最低寄送要求，认证邮件也算邮件，不推两条绝对互斥
theorem returnMail (days : Nat) (collected mailed certified : Bool) :
    let due := days>7 ∧ collected=false
    let hospital := ¬due ∨ (mailed=true ∧ certified=true)
    let business := ¬due ∨ mailed=true
    (hospital → business) ∧
     (business ∧ ¬hospital ↔ 8≤days ∧ collected=false ∧ mailed=true ∧ certified=false) := by
  dsimp only
  grind

--@ 42811 42800 | 业务记录交付认证解决识别门槛，不自动满足善意常规制作与先于诉讼的传闻例外 | §§79J、78，法庭要求出示，时间合理，证明真确完整并已交书记官，独立考察两个门槛，无其他例外
theorem foundationLayers (made commenced : Nat) (affidavit delivered good regular : Bool) :
    let identified := affidavit=true ∧ delivered=true
    let foundation := made<commenced ∧ good=true ∧ regular=true
    (identified ∧ ¬foundation ↔ identified ∧
     (commenced≤made ∨ good=false ∨ regular=false)) ∧
     (made=commenced → ¬foundation) := by
  dsimp only
  grind

--@ 42801 42809 | 同一人身伤害侵权案内，已故医师的医学意见与本州病历分别经裁量及法定分支，纯法律责任判断不由两条放行 | §§79、79H，分别提出法定病历原件及实际诊治或检查原告的已故医师报告。限纯责任判断与纯医疗资料，排除混合因果记载，不计其他证据来源
theorem medicalSources (licensed discretion legalOnly treatment : Bool) :
    let report := licensed=true ∧ discretion=true ∧ legalOnly=false
    let record := treatment=true ∧ legalOnly=false
    (legalOnly=true → ¬record ∧ ¬report) ∧
     (record ∧ ¬report ↔ treatment=true ∧ legalOnly=false ∧
     (licensed=false ∨ discretion=false)) := by
  dsimp only
  grind

--@ 42803 | 公开职业汇编有事实资料仍须供该职业使用且通常被使用和信赖，满足后法院还可不采 | §79B，民事事实命题，公众可得及职业相关性已定，使用和信赖分别外给
theorem occupationalFacts (intended used relied grants : Bool) :
    let threshold := intended=true ∧ used=true ∧ relied=true
    let chosen := threshold ∧ grants=true
    (used=true ∧ ¬threshold ↔ used=true ∧ (intended=false ∨ relied=false)) ∧
     (threshold ∧ ¬chosen ↔ threshold ∧ grants=false) := by
  dsimp only
  grind

--@ 42804 42808 | 医疗过失案同时引专家著作和合格医疗报告，同日有效通知距开庭三十日与距举证十日分别计算，后者通过不保证前者 | §§79C、79G，举证在开庭当日或之后；著作作者资质、相关性及通知详情齐，医疗报告具结、认证邮件回执和及时归档均具备，日期按有效动作给定
theorem medicalNotices (lead delay : Nat) :
    let textOk := lead≥30
    let reportOk := lead+delay≥10
    (textOk → reportOk) ∧
     (reportOk ∧ ¬textOk ↔ lead<30 ∧ 10≤lead+delay) ∧
     (lead=9 ∧ delay=1 → reportOk ∧ ¬textOk) := by
  dsimp only
  omega

--@ 42804 | 提前足三十日且列明著作其余信息时，页码缺失仅在可能或可行标页的情形造成该项通知瑕疵 | §79C，限定书面通知内容，可能性和可行性另行认定，未论补救
theorem pageDetail (days : Nat) (possible practicable pages : Bool) :
    let complete := days≥30 ∧ ((possible=false ∧ practicable=false) ∨ pages=true)
    (30≤days ∧ ¬complete ↔ 30≤days ∧ (possible=true ∨ practicable=true) ∧ pages=false) ∧
     (days=29 → ¬complete) := by
  dsimp only
  grind

--@ 42805 42806 | 永久留档胶片印件和通常业务耐久复制品对原件可用性要求不同，法定保留义务只阻止依该条销毁原件 | §§79D第二段、79E，通常业务、原件本可采且复制准确耐久，识别已足，印件另需以永久保存为目的，后续不可用不推销毁合法
theorem filmAndRetention (permanent unavailable preservation reproduced : Bool) :
    let film := reproduced=true ∧ permanent=true ∧ unavailable=true
    let replica := reproduced=true
    let canDestroy := replica ∧ preservation=false
    (replica ∧ ¬film ↔ reproduced=true ∧ (permanent=false ∨ unavailable=false)) ∧
     (film ∧ ¬canDestroy ↔ film ∧ preservation=true) := by
  dsimp only
  grind

--@ 42807 | 市镇道路证明书在书记官与档案记载同时成立时提供公共道路初步证明，不能以国家道路签署人代换 | §79F，仅市镇道路路径，主体身份按实际职务给定，排除州及都会机构管辖，无终局认定
theorem municipalWay (municipal clerkOnFile stateSigner recorded : Bool) :
    let valid := municipal=true ∧ clerkOnFile=true ∧ recorded=true
    let substitute := municipal=true ∧ (clerkOnFile=true ∨ stateSigner=true) ∧ recorded=true
    (substitute ∧ ¬valid ↔ municipal=true ∧ clerkOnFile=false ∧ stateSigner=true ∧ recorded=true) ∧
     (recorded=false → ¬valid) := by
  dsimp only
  grind

--@ 42810 | 窃车事实在限定保单诉讼中给强行进入的初步证明，不能据此补齐车门车窗已锁的独立事实 | §79I，索赔车内私人物品，保单要求门窗紧锁及可见强入痕迹，锁闭取外给事实，不裁决赔付或痕迹证明
theorem vehicleProof (policy stolen doors windows : Bool) :
    let prima := policy=true ∧ stolen=true
    let locked := doors=true ∧ windows=true
    (prima ∧ ¬locked ↔ policy=true ∧ stolen=true ∧ (doors=false ∨ windows=false)) ∧
     (doors=false ∧ windows=true ∧ policy=true ∧ stolen=true → prima ∧ ¬locked) := by
  dsimp only
  grind

--@ 42812 | 电子副本有真实性实质疑问或不公即丧失法定等同路径，准确且可目读的输出却可属原件 | §79K，计算机数据，比较两种不同载体，疑问针对原件，原件分类不解决真实性争议
theorem fileOutput (authQuestion unfair readable accurate : Bool) :
    let duplicate := authQuestion=false ∧ unfair=false
    let original := readable=true ∧ accurate=true
    (original ∧ ¬duplicate ↔ readable=true ∧ accurate=true ∧
     (authQuestion=true ∨ unfair=true)) ∧
     ((authQuestion≠unfair) → ¬duplicate) := by
  dsimp only
  grind

--@ 42813 | 意外医疗结果中的错误陈述，陈述者或防方专家在诉讼宣誓询问下实质矛盾可触发例外，重大并发症告知义务与此独立 | §79L，适格主体向患者就偏离预期结果作错误陈述，已提民事请求；限定法条所述重大事实意见，过失致重大并发症另给，非泛化所有致歉
theorem regretAndDisclosure (maker expert sworn complication mistakeCause : Bool) :
    let exceptionApplies := sworn=true ∧ (maker=true ∨ expert=true)
    let inform := complication=true ∧ mistakeCause=true
    (inform ∧ ¬exceptionApplies ↔ inform ∧ (sworn=false ∨ (maker=false ∧ expert=false))) ∧
     (exceptionApplies ∧ ¬inform ↔ exceptionApplies ∧ (complication=false ∨ mistakeCause=false)) := by
  dsimp only
  grind

--@ 42815 | 依法取得的速记证言凭指定且宣誓的速记员认证后，仍须证言本身可以证明，不能只查证书 | §80，法庭记录依法取得，资格与内容门槛独立，不推出其他途径也排除
theorem stenographerProof (appointed sworn certificate competent : Bool) :
    let formal := appointed=true ∧ sworn=true ∧ certificate=true
    let route := formal ∧ competent=true
    (certificate=true ∧ ¬route ↔ certificate=true ∧
     (appointed=false ∨ sworn=false ∨ competent=false)) ∧
     (formal ∧ ¬route ↔ formal ∧ competent=false) := by
  dsimp only
  grind


def previousService (want alt : Nat) (usable other : Bool) (near : Nat → Prop) (d : Nat) : Prop :=
  if usable then d=want else if other then oldFallback alt d else newFallback near d

def currentService (want : Nat) (usable : Bool) (near : Nat → Prop) (d : Nat) : Prop :=
  if usable then d=want else newFallback near d

--@ 42849 42833 | 合法首选可用、旧备选也不可用、合理集合恰为可用备选三种情况穷尽修法前后日期可行集不变的原因 | §§21、34，固定容量、适宜性、合理接近性与首次申请，首选可用即照办为解释前提，旧制落入末级时也以首选作接近基准。非实际选日结果
theorem completeDates (want alt : Nat) (usable other : Bool) (near : Nat → Prop) :
    (∀ d, previousService want alt usable other near d ↔ currentService want usable near d) ↔
    usable=true ∨ other=false ∨ (near alt ∧ ∀ d, near d → d=alt) := by
  cases usable <;> cases other <;> simp only [previousService, currentService, Bool.false_eq_true,
    Bool.true_eq_false, ↓reduceIte, or_true, true_or, false_or, iff_self, forall_const]
  exact amendmentInert alt near

--@ 42849 | 若机构同时使用同一固定的两日择早次序，两日都合理有位且首选不可用时，实际结果相同恰在旧备选就是早日时；日期可行集始终不同 | §34，假设确定性次序只用于裁量分支，并非有此政策。备选为早晚之一，早日对应真；分别检验实际值和整个文本许可集
theorem chosenDate (altEarly : Bool) :
    let oldChoice := altEarly
    let newChoice := true
    ((oldChoice=newChoice) ↔ altEarly=true) ∧
    (∃ candidate : Bool, (candidate=true ∨ candidate=false) ∧ candidate≠oldChoice) := by
  dsimp only
  cases altEarly
  · exact ⟨Iff.rfl, true, Or.inl rfl, by decide⟩
  · exact ⟨Iff.rfl, false, Or.inr rfl, by decide⟩


--@ 42816 42817 | 两条中即便已审查佐证并通过明示要件，另查判例的先行通知、必要性、在案认定与独立佐证后，差额恰为至少一项保障欠缺者 | §§81、82，Colin C. 与 Quentin 对照，限控方或儿童家庭部门分别主张、法定其他条件齐备，末项在民事取裁判建议从严检查。是证明清单，非自动排除
theorem proceduralSafeguards (reviewed notice compelling onRecord independent : Bool) :
    let listed := reviewed=true
    let guarded := listed ∧ notice=true ∧ compelling=true ∧ onRecord=true ∧ independent=true
    (listed ∧ ¬guarded ↔ reviewed=true ∧
     (notice=false ∨ compelling=false ∨ onRecord=false ∨ independent=false)) ∧
     (reviewed=true ∧ notice=true ∧ compelling=true ∧ onRecord=true →
      (¬guarded ↔ independent=false)) := by
  dsimp only
  grind

--@ 42817 | 若把残句误简化成只查具结、准确留存和充分交叉机会，补回独立听审及认定门槛恰剔除前者均具备却漏听审或漏认定的组合 | §82(c) 前半，证据指南§804(b)(9)补语及 Quentin 脚注5；显式假设的错误读法，不将补语当固定库连续原文。无第二分支，其他门槛均假定满足
theorem omittedHearing (sworn recorded cross hearing finding : Bool) :
    let fragment := sworn=true ∧ recorded=true ∧ cross=true
    let supplied := hearing=true ∧ finding=true ∧ fragment
    (¬(fragment ↔ supplied) ↔ fragment ∧ (hearing=false ∨ finding=false)) ∧
     (hearing=true ∧ finding=true → (fragment ↔ supplied)) := by
  dsimp only
  grind

end MA.Rights60
#print axioms MA.Rights60.countyReach
#print axioms MA.Rights60.districtOverlap
#print axioms MA.Rights60.voterScreen
#print axioms MA.Rights60.listedMinor
#print axioms MA.Rights60.accommodation
#print axioms MA.Rights60.permanentIncapacity
#print axioms MA.Rights60.caregiverGate
#print axioms MA.Rights60.convictionAge
#print axioms MA.Rights60.cancelledService
#print axioms MA.Rights60.commissionerStructure
#print axioms MA.Rights60.delegatedBoard
#print axioms MA.Rights60.residentMedium
#print axioms MA.Rights60.localSelectionClock
#print axioms MA.Rights60.quotaParity
#print axioms MA.Rights60.inspectionBoundary
#print axioms MA.Rights60.masterClose
#print axioms MA.Rights60.amendmentInert
#print axioms MA.Rights60.witnessNotEquality
#print axioms MA.Rights60.correlatedDates
#print axioms MA.Rights60.arbitraryDates
#print axioms MA.Rights60.onePlace
#print axioms MA.Rights60.venireClock
#print axioms MA.Rights60.packetDifference
#print axioms MA.Rights60.latePostcard
#print axioms MA.Rights60.finalSummons
#print axioms MA.Rights60.urgentNeed
#print axioms MA.Rights60.questionnaireRetention
#print axioms MA.Rights60.questionnaireCaution
#print axioms MA.Rights60.backgroundCheck
#print axioms MA.Rights60.phoneInquiry
#print axioms MA.Rights60.extraPanel
#print axioms MA.Rights60.noticeXor
#print axioms MA.Rights60.officePostponement
#print axioms MA.Rights60.oneDayRule
#print axioms MA.Rights60.phaseDismissal
#print axioms MA.Rights60.delinquencyStage
#print axioms MA.Rights60.occupationDistinction
#print axioms MA.Rights60.poolExcess
#print axioms MA.Rights60.phoneDelegation
#print axioms MA.Rights60.hardshipCeiling
#print axioms MA.Rights60.irregularWork
#print axioms MA.Rights60.firstMorningApplication
#print axioms MA.Rights60.dailyRates
#print axioms MA.Rights60.reportedWages
#print axioms MA.Rights60.standbyExpense
#print axioms MA.Rights60.specialLoss
#print axioms MA.Rights60.religiousMeals
#print axioms MA.Rights60.wageClocks
#print axioms MA.Rights60.remedyElection
#print axioms MA.Rights60.forumChoice
#print axioms MA.Rights60.weeklyCheck
#print axioms MA.Rights60.judicialPriority
#print axioms MA.Rights60.observerLimits
#print axioms MA.Rights60.recordsChoice
#print axioms MA.Rights60.causeTest
#print axioms MA.Rights60.defenseTime
#print axioms MA.Rights60.civilChallenges
#print axioms MA.Rights60.verdictDenominator
#print axioms MA.Rights60.replaceAndRestart
#print axioms MA.Rights60.deadlock
#print axioms MA.Rights60.civilView
#print axioms MA.Rights60.listFraud
#print axioms MA.Rights60.challengeStage
#print axioms MA.Rights60.poolVsPerson
#print axioms MA.Rights60.gratuityRoute
#print axioms MA.Rights60.recordRetention
#print axioms MA.Rights60.juryProcurement
#print axioms MA.Rights60.utilizationReport
#print axioms MA.Rights60.annualConference
#print axioms MA.Rights60.criminalSummons
#print axioms MA.Rights60.commissionerAppearance
#print axioms MA.Rights60.defaultConsequences
#print axioms MA.Rights60.councilWarrant
#print axioms MA.Rights60.tribunalPowers
#print axioms MA.Rights60.neighborCertificate
#print axioms MA.Rights60.uniformWitness
#print axioms MA.Rights60.shieldTrigger
#print axioms MA.Rights60.agencyOverlap
#print axioms MA.Rights60.interstateTender
#print axioms MA.Rights60.oathModes
#print axioms MA.Rights60.affirmation
#print axioms MA.Rights60.spousePaths
#print axioms MA.Rights60.familyHousehold
#print axioms MA.Rights60.pastoralPrivilege
#print axioms MA.Rights60.therapyCustody
#print axioms MA.Rights60.mentalExamination
#print axioms MA.Rights60.immunityTiming
#print axioms MA.Rights60.immunityContempt
#print axioms MA.Rights60.soleEvidence
#print axioms MA.Rights60.compulsionMatrix
#print axioms MA.Rights60.testimonyBirthday
#print axioms MA.Rights60.counselorHours
#print axioms MA.Rights60.shelterPrivacy
#print axioms MA.Rights60.confidentialReview
#print axioms MA.Rights60.identityException
#print axioms MA.Rights60.socialWorkerOrder
#print axioms MA.Rights60.peerCommunication
#print axioms MA.Rights60.convictionClock
#print axioms MA.Rights60.laterOffense
#print axioms MA.Rights60.reputationBarrier
#print axioms MA.Rights60.callingAdverse
#print axioms MA.Rights60.writtenCopy
#print axioms MA.Rights60.examIntersection
#print axioms MA.Rights60.mediationPrerequisites
#print axioms MA.Rights60.sympathyUse
#print axioms MA.Rights60.alternativeTestimony
#print axioms MA.Rights60.defensiveEvidence
#print axioms MA.Rights60.seniorElection
#print axioms MA.Rights60.threeDistances
#print axioms MA.Rights60.outStateProcess
#print axioms MA.Rights60.medicalCost
#print axioms MA.Rights60.noticeOmission
#print axioms MA.Rights60.sundayTravel
#print axioms MA.Rights60.depositionOrder
#print axioms MA.Rights60.certificateExclusion
#print axioms MA.Rights60.commissionObjection
#print axioms MA.Rights60.secondAction
#print axioms MA.Rights60.rulesOverlap
#print axioms MA.Rights60.irregularAbroad
#print axioms MA.Rights60.allInterested
#print axioms MA.Rights60.objectedPreservation
#print axioms MA.Rights60.recordPacket
#print axioms MA.Rights60.preservedParity
#print axioms MA.Rights60.foreignCommission
#print axioms MA.Rights60.foreignHearing
#print axioms MA.Rights60.publicPlusPersonal
#print axioms MA.Rights60.recordClocks
#print axioms MA.Rights60.againstStranger
#print axioms MA.Rights60.obsoleteReference
#print axioms MA.Rights60.hearsayReach
#print axioms MA.Rights60.counterproof
#print axioms MA.Rights60.equityWill
#print axioms MA.Rights60.sealScope
#print axioms MA.Rights60.corporateActs
#print axioms MA.Rights60.questionedPrint
#print axioms MA.Rights60.signatureException
#print axioms MA.Rights60.commissionCopy
#print axioms MA.Rights60.archivalRates
#print axioms MA.Rights60.bankCopy
#print axioms MA.Rights60.childForum
#print axioms MA.Rights60.corroborationReview
#print axioms MA.Rights60.availabilityEfforts
#print axioms MA.Rights60.businessTiming
#print axioms MA.Rights60.returnMail
#print axioms MA.Rights60.foundationLayers
#print axioms MA.Rights60.medicalSources
#print axioms MA.Rights60.occupationalFacts
#print axioms MA.Rights60.medicalNotices
#print axioms MA.Rights60.pageDetail
#print axioms MA.Rights60.filmAndRetention
#print axioms MA.Rights60.municipalWay
#print axioms MA.Rights60.vehicleProof
#print axioms MA.Rights60.fileOutput
#print axioms MA.Rights60.regretAndDisclosure
#print axioms MA.Rights60.stenographerProof
#print axioms MA.Rights60.completeDates
#print axioms MA.Rights60.chosenDate
#print axioms MA.Rights60.proceduralSafeguards
#print axioms MA.Rights60.omittedHearing
