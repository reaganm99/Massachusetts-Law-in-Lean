import Std
namespace Rights29

/- Part I: text-level tests. "Original" selects only the unrevised text. -/
inductive Version where | original | later deriving DecidableEq
open Version

def pressGround (v : Version) (press nonClosingRestraint closure : Bool) :=
  decide (v = original) && press && (nonClosingRestraint || closure)
--@ 18427|原XVI的新闻自由不受限制判断可检出未关闭报社的限制，被取代后不能沿用原依据|限制及新闻属性外给，LXXVII另核
theorem partialRestraint : pressGround original true true false = true ∧
    pressGround later true true false = false := by decide

def armyTest (peace consent subordinate governed : Bool) :=
  (!peace || consent) && subordinate && governed
--@ 18428|假定维持军队且立法机关同意，平战两时仍都须从属并接受文官治理|仅检两项民政约束和同意条件
theorem peaceApproval (peace s g : Bool) :
    armyTest peace true s g = true ↔ s = true ∧ g = true := by
  cases peace <;> cases s <;> cases g <;> decide

def observance (allOther earlyFrugal lateFrugal exact : Bool) :=
  allOther && earlyFrugal && lateFrugal && exact
--@ 18429|早期遵守节俭要求，后期失守仍不满足可要求持续遵守的标准|两期抽检，仅给出必要条件，节俭评价外给
theorem subsequentLapse (rest exact : Bool) :
    observance rest true false exact = false ∧ observance true true true true = true := by
  cases rest <;> cases exact <;> decide

inductive Activity where | acquire | possess | protect | transfer deriving DecidableEq
def propertyExamples (v : Version) (a : Activity) :=
  decide (v = original) && match a with
  | .acquire | .possess | .protect => true
  | .transfer => false
--@ 18430|原I列举保护财产也列取得和占有，不能凭列举将转让归为明列或认定禁止转让|历史明文清单，无穷尽效力，CVI已取代
theorem protectionBeyondHolding :
    propertyExamples original .acquire && propertyExamples original .possess &&
    propertyExamples original .protect && !propertyExamples original .transfer &&
    !propertyExamples later .protect = true := by decide

def delegation (derived particularExpress law execution : Bool) :=
  !(law || execution) || (derived && particularExpress)
--@ 18432|只停止法律执行也不得以一般授权替代明示特定情形|受托方路径，不裁立法机关直接行为
theorem bareMandate (l e : Bool) :
    delegation true false l e = false ↔ l = true ∨ e = true := by
  cases l <;> cases e <;> decide

inductive Ground where | floorSpeech | debate | independent deriving DecidableEq
def externalBar (inEitherHouse elsewhere : Bool) (g : Ground) :=
  inEitherHouse && elsewhere && decide (g ≠ .independent)
--@ 18433|同一议员有院内辩论，外部投诉直接基于辩论与基于独立事由有别|只检明文基础，不解决混合证据或内部纪律
theorem complaintBasis :
    externalBar true true .debate = true ∧ externalBar true true .independent = false ∧
    externalBar true false .floorSpeech = false := by decide

def fiscalDefect (fixed levied popular legislative : Bool) :=
  (fixed || levied) && !(popular || legislative)
--@ 18435|尚未征收时已确定税额且两种同意都缺仍触发XXIII，任一同意排除此项缺陷|假设属税，局限确定和征收两阶段
theorem preCollection (p l : Bool) : fiscalDefect true false p l = true ↔
    p = false ∧ l = false := by cases p <;> cases l <;> decide

def penaltyDefect (court cruel unusual excessiveSurety : Bool) :=
  court && (cruel || unusual || excessiveSurety)
--@ 18438|非死刑情形下非常但不残酷的惩罚与单独过高的担保均触发禁止|限法院和另行认定的标准，CXVI死刑不在样本内
theorem disjunctive (c s : Bool) :
    penaltyDefect true c true s = true ∧ penaltyDefect true false false true = true := by
  cases c <;> cases s <;> decide

def quarters (war owner civil manner : Bool) :=
  if war then civil && manner else owner
--@ 18439|有屋主同意时和平与战争安置条件出现差别恰因缺文官或无法定方式|只查士兵驻屋所列必要条件
theorem wartimeGap (c m : Bool) :
    quarters false true c m ≠ quarters true true c m ↔ c = false ∨ m = false := by
  cases c <;> cases m <;> decide

def worship (faithReason estateHarm peaceBroken obstruct : Bool) :=
  faithReason && estateHarm && !peaceBroken && !obstruct
--@ 18441|仅因宗教观点损害财产也进入保护，未扰乱和平仍须另验是否阻碍他人礼拜|按两个例外分别排除，未裁其他法源
theorem estateInterference (o : Bool) :
    worship true true false o = true ↔ o = false := by cases o <;> decide

def salary (honorable fixed standingLaw : Bool) := honorable && fixed && standingLaw
--@ 18442|最高司法法院法官报酬数额适当且确定仍不能代替由常设法律确立|限薪酬规范，不由此推算执行救济
theorem adHocPay (amount fixed : Bool) : salary amount fixed false = false := by
  cases amount <;> cases fixed <;> decide

inductive Branch where | legislative | executive | judicial deriving DecidableEq
def noUsurp (actor first second : Branch) := actor = first ∧ actor = second
--@ 18443|同一部门行使两项已经确定分别属于不同部门的权力，不可能两项都符合XXX|权力归类外给，保留宪法特别规定
theorem mixedFunctions (a x y : Branch) (h : x ≠ y) : ¬ noUsurp a x y := by
  intro both; exact h (both.1.symm.trans both.2)

/- Part II, chapter I. Historical tests only have force for the specified text. -/
def maySchedule (v : Version) (opening dissolution lastWed : Nat) :=
  v = original ∧ opening = lastWed ∧ dissolution + 1 = lastWed
--@ 18446|旧五月日程下解散与年度开会相差一日，同日解散开会不合|历史五月末周三旧文，按连续日号，未处理其他召集
theorem predecessor (d w : Nat) : ¬ maySchedule original d d w ∧ ¬ maySchedule later w d w := by
  constructor
  · rintro ⟨_, h, g⟩; omega
  · intro h; cases h.1

def schedule (v : Version) (dukes nantucket : Nat) :=
  v = original ∧
    6 + 6 + 5 + 4 + 3 + 1 + 3 + 2 + (dukes + nantucket) + 5 + 1 + 1 + 2 = 40
--@ 18451|原始过渡配额两县合区共一席，若两县各计至少一席，其余不变即突破总额|两变量仅作席额记账，不在合区内另作法律分配，历史表
theorem pooledSeat (d n : Nat) : schedule original d n ↔
    (d = 1 ∧ n = 0) ∨ (d = 0 ∧ n = 1) := by
  simp only [schedule]; constructor
  · rintro ⟨_, h⟩; omega
  · intro h; exact ⟨trivial, by omega⟩

def meeting (v : Version) (warning poll : Nat) (called dueNotice : Bool) :=
  v = original ∧ called = true ∧ dueNotice = true ∧ warning + 7 ≤ poll
--@ 18453|原参议选举会议依规召集仍须提前七日，第七日通知与再迟一日结果相反|旧日历，警示与会议日按日期差，非现行日程
theorem warningCut (poll : Nat) (h : 7 ≤ poll) :
    meeting original (poll-7) poll true true ∧ ¬ meeting original (poll-6) poll true true := by
  simp [meeting]; omega

def summon (v : Version) (votes total notice assembly : Nat) :=
  v = original ∧ 2*votes > total ∧ notice + 14 = assembly
--@ 18454|核票已毕，召集门槛为严格多数时会议前14天发召集令的最低票数为总票半数向下取整加一|旧制单席两候选且按正数有效投票人数，召集令按正好14天
theorem tieExclusion (total votes day : Nat) :
    summon original votes total day (day+14) ↔ votes ≥ total / 2 + 1 := by
  simp [summon]; omega

def withinPool (v : Version) (vacancies eligible rank : Nat) :=
  v = original ∧ 0 < rank ∧ rank ≤ eligible ∧ rank ≤ 2*vacancies
--@ 18455|旧制候选不足两倍空缺时，所有落选有票者仍可入池，但人数少于空缺会使不重复补足不可能|同区按票数严格排名，未设补救，XXIV另定
theorem shortage (voters missing rank : Nat) (h : voters < missing) (r : 0 < rank) :
    (withinPool original missing voters rank ↔ rank ≤ voters) ∧
    ¬ withinPool original missing voters missing := by
  simp [withinPool]; omega

def senatorProperty (v : Version) (freehold personal : Nat) :=
  v = original ∧ (freehold ≥ 300 ∨ personal ≥ 600 ∨ freehold + personal ≥ 600)
--@ 18456|原参议员资格在两类财产均未达各自门槛时，动产补足至合计600镑才通过混合路径|历史，same sum按600，资格财产和居住另核
theorem combineHoldings (f p : Nat) (h : f < 300) (k : p < 600) :
    senatorProperty original f p ↔ 600-f ≤ p := by
  simp [senatorProperty]; omega

def separateAdjourn (x y : Nat) := 0 < x ∧ x ≤ 2 ∧ 0 < y ∧ y ≤ 2
--@ 18457|中间确已复会的两次单院休会总计最多四日，且四日可达，总和两日上限过严|有法定人数，非CII两院共同休会，排除假复会
theorem reconvened (x y : Nat) (h : separateAdjourn x y) :
    x+y ≤ 4 ∧ (x+y = 4 ↔ x = 2 ∧ y = 2) ∧ separateAdjourn 2 2 := by
  unfold separateAdjourn at *; omega

inductive Authority where | senate | house | executive deriving DecidableEq
def internal (president officers rules : Authority) :=
  president = .senate ∧ officers = .senate ∧ rules = .senate
--@ 18458|参院自行选议长和任命其余官员，仍不能把制定本院议事规则归给行政部门或众院|仅检机关替代，不裁授权协助
theorem ruleIndependence (p o : Authority) :
    ¬ internal p o .executive ∧ ¬ internal p o .house := by
  simp [internal]

def impeachment (swornLast trial : Nat) (remove disqualify fine : Bool) :=
  swornLast < trial ∧ (remove || disqualify) = true ∧ fine = false
--@ 18459|假定参院弹劾裁断含免职及取消资格，全员最后宣誓若不早于开审或另加罚金即失败|限已成立众院弹劾，时点有序，单独刑事程序另核
theorem oathOrder (s t : Nat) (f : Bool) :
    ¬ impeachment s t true true f ↔ t ≤ s ∨ f = true := by
  cases f <;> simp [impeachment]

def business (v : Version) (present : Nat) := v = original ∧ present ≥ 16
--@ 18460|旧十六人规则下，恰在离席者多于原人数减十六时丧失办事人数|旧规则已改，离席期间无补进，普通事务
theorem walkout (p left : Nat) (h : business original p) (k : left ≤ p) :
    ¬ business original (p-left) ↔ left > p-16 := by
  simp [business] at *; omega

def mandate (equal : Bool) (peopleElected : Bool) (v : Version) (years : Nat) :=
  equal = true ∧ peopleElected = true ∧ (v = original → years = 1)
--@ 18462|人民年选与平等原则互不替代，即使去掉年选措辞也不能据本条容许取消平等|只测原句和删除年选词后的剩余文字，后制任期另核
theorem equalitySurvives (v : Version) (years : Nat) :
    ¬ mandate false true v years ∧ ¬ mandate true false v years := by
  simp [mandate]

def retained (delegatedAt : Option Nat) (t : Nat) :=
  match delegatedAt with | none => True | some d => t < d
--@ 18463|一次将来的明示授权可改变原保留依据，前后判断相异恰在授权时刻夹于两观察点之间|按原文单次有效授权，未撤销，无联邦法优先权判断
theorem laterDelegation (d t u : Nat) (h : t ≤ u) :
    (¬ (retained (some d) t ↔ retained (some d) u)) ↔ t < d ∧ d ≤ u := by
  unfold retained; omega

def firstSeat (v : Version) (existing : Bool) (polls : Nat) :=
  v = original ∧ (existing = true ∨ polls ≥ 150)
--@ 18464|旧建制镇与以后新建制镇在首席资格上的差别精确落在不足150计税人时|原始建制附带选举特权，假设其余条件相同，后续分配法另核
theorem grandfather (p : Nat) :
    (firstSeat original true p ∧ ¬ firstSeat original false p) ↔ p < 150 := by
  simp [firstSeat]

def retainsSeat (v : Version) (resident : Bool) (freehold ratable : Nat) :=
  v = original ∧ resident = true ∧ (freehold ≥ 100 ∨ ratable ≥ 200)
--@ 18465|已当选旧制众议员若仍居本镇但不动产跌破100镑，另有足额计税财产则不因该跌幅立即失格|原始财产条款，连续居住及持有期合格，非当代失席规则
theorem alternateEstate (f r : Nat) (h : f < 100) :
    ¬ retainsSeat original true f r ↔ r < 200 := by
  simp [retainsSeat]; omega

def suffrage (v : Version) (male : Bool) (age years localIncome estate : Nat) :=
  v = original ∧ male = true ∧ age ≥ 21 ∧ years ≥ 1 ∧ (localIncome ≥ 3 ∨ estate ≥ 60)
--@ 18466|旧条同镇年收入不限但有至少60镑财产，满21岁与连续居镇满一年仍是独立门槛|仅历史原文，男性条件及年龄财产限制均不可移作现行资格
theorem notEnoughAssets (a y i e : Nat) (h : e ≥ 60) :
    (suffrage original true a y i e ↔ 21 ≤ a ∧ 0 < y) ∧
    ¬ suffrage later true a y i e := by
  simp [suffrage]; omega

def hearings (charged heard tried : Nat → Bool) :=
  ∀ i, charged i = true → heard i = true ∧ tried i = true
--@ 18468|众院所提任一弹劾如参院只听不审，即使其余事项状态未知，仍不满足全部义务|区分听取与审理的完成记录，未推定结局或时限
theorem stopAfterHearing (c h t : Nat → Bool) (i : Nat)
    (exception : c i = true ∧ h i = true ∧ t i = false) : ¬ hearings c h t := by
  intro done
  have j := (done i exception.1).2
  rw [exception.2.2] at j
  contradiction

def moneyRoute (houseOrigin propose concur : Bool) :=
  houseOrigin && (propose || concur)
--@ 18469|众院发起财政议案后参院可单独提出或同意修正，无须二者兼具|仅测一种有明示权限的参院修正动作，不要求实际修改
theorem alternativeAmendment :
    moneyRoute true true false = true ∧ moneyRoute true false true = true ∧
    moneyRoute true false false = false := by decide

end Rights29
#print axioms Rights29.partialRestraint
#print axioms Rights29.peaceApproval
#print axioms Rights29.subsequentLapse
#print axioms Rights29.protectionBeyondHolding
#print axioms Rights29.bareMandate
#print axioms Rights29.complaintBasis
#print axioms Rights29.preCollection
#print axioms Rights29.disjunctive
#print axioms Rights29.wartimeGap
#print axioms Rights29.estateInterference
#print axioms Rights29.adHocPay
#print axioms Rights29.mixedFunctions
#print axioms Rights29.predecessor
#print axioms Rights29.pooledSeat
#print axioms Rights29.warningCut
#print axioms Rights29.tieExclusion
#print axioms Rights29.shortage
#print axioms Rights29.combineHoldings
#print axioms Rights29.reconvened
#print axioms Rights29.ruleIndependence
#print axioms Rights29.oathOrder
#print axioms Rights29.walkout
#print axioms Rights29.equalitySurvives
#print axioms Rights29.laterDelegation
#print axioms Rights29.grandfather
#print axioms Rights29.alternateEstate
#print axioms Rights29.notEnoughAssets
#print axioms Rights29.stopAfterHearing
#print axioms Rights29.alternativeAmendment
