import Std
namespace Founding28

/- C. Applications can predate the eighteenth birthday.
   Only the election-age gate is calculated, not the registration rule. -/
def reachedAtPoll (adultDay electionDay : Nat) := decide (adultDay ≤ electionDay)
--@ 18287|以达到十八岁的日期为界，用较早申请日替代投票日会错排且仅错排两日之间成年者|十八岁门槛的事件时间测试，非登记程序规则
theorem ageCut (adult application election : Nat) :
    (reachedAtPoll adult election = true ∧ reachedAtPoll adult application = false) ↔
      application < adult ∧ adult ≤ election := by
  simp [reachedAtPoll]
  omega

/- CI §3. Venue refers to the clerk for the Commonwealth, not
   a requirement to vote in the particular district. -/
inductive District where
  | representative | councillor | senate | municipal
  deriving DecidableEq
def originalRoute (voter clerk petition : Bool) (what : District) :=
  voter && clerk && petition && what != .municipal
--@ 18288|CI第3节将州选民向指定书记员提交的顾问区申请纳入原始管辖，市政区不在三类之列|仅选区设立和原始管辖，未定时限及救济
theorem councillorVenue :
    originalRoute true true true .councillor ∧ ¬originalRoute true false true .councillor ∧
    ¬originalRoute true true true .municipal := by decide

/- CII. Appending one more recess requires room in the accumulated total. -/
def concurrentRecess (both : Bool) (lengths : List Nat) :=
  both && decide (lengths.sum ≤ 30)
--@ 18289|既有休会总日数合规时，新增一段可行当且仅当不超过剩余额度且两院同意|只计该条休会总日数，时段不重叠
theorem remainingRecess (durations : List Nat) (agreed : Bool) (newDays : Nat)
    (past : durations.sum ≤ 30) :
    concurrentRecess agreed (durations ++ [newDays]) = true ↔
    agreed = true ∧ newDays ≤ 30 - durations.sum := by
  simp [concurrentRecess]
  omega

/- CIII. Distinguish the appropriation exception from a loan of credit.
   The public ownership and exclusive public control requirements
   are read as one joint exception. -/
inductive AidMode where
  | appropriation | credit | otherUse
  deriving DecidableEq
def institutionBar (owned controlled soldiersOrLibrary preexisting : Bool) (mode : AidMode) :=
  !(owned && controlled) && !(mode == .appropriation && (soldiersOrLibrary || preexisting))
--@ 18290|对既有义务或列举公益对象的拨款例外不自动扩张到信用出借，差异恰在机构未过公共门槛且具例外时出现|CIII替换XLVI第2节，排除另列教会及高教补助，公有与专控合读
theorem creditException (o c l p : Bool) :
    institutionBar o c l p .appropriation ≠ institutionBar o c l p .credit ↔
      (o = false ∨ c = false) ∧ (l = true ∨ p = true) := by
  cases o <;> cases c <;> cases l <;> cases p <;> decide

/- CIV. Administration and refund must concern the covered revenue. -/
def revenueMisuse (sourceCovered inLieu authorizedPurpose relatedRefundOrAdmin : Bool) :=
  sourceCovered && !inLieu && !(authorizedPurpose || relatedRefundOrAdmin)
--@ 18291|已涵盖非代税收入即便不投向建设项目，相关退款及管理支出仍可排除此用途禁令|仅列明收入来源，其他被允许支出和立法指示外定
theorem refundBoundary :
    ¬revenueMisuse true false false true ∧ revenueMisuse true false false false ∧
    ¬revenueMisuse false false false false := by decide

/- CIX. The former town and city detail obligations differed. -/
def censusDetail (superseded city precincts wards : Bool) : Option Bool :=
  if superseded then none else some (precincts && (!city || wards))
--@ 18292|历史CIX市须同时列选区小区和分区，镇仅小区，差异恰在小区齐而分区不齐|CXVII替换后停用该历史路径
theorem wardDetail (p w : Bool) :
    (censusDetail false false p w ≠ censusDetail false true p w ↔
      p = true ∧ w = false) ∧ censusDetail true true p w = none := by
  cases p <;> cases w <;> decide

/- CV. An absent-voting authorization covers questions as well as officers. -/
def electionObject (officer submittedQuestion qualified away unable conflict : Bool) :=
  (officer || submittedQuestion) && qualified && (away || unable || conflict)
--@ 18293|CV授权对公投问题与选职选举同样适用，困难事由不能使普通调查成为该条选举|仅法律授权范围，非现行邮寄投票排他要件
theorem questionParity (q away unable clash : Bool) :
    electionObject true false q away unable clash = electionObject false true q away unable clash ∧
    electionObject false false q away unable clash = false := by
  simp [electionObject]

/- CVI. Partial abridgment is independently specified. -/
def equalityObjection (denied curtailed dueToListed : Bool) :=
  dueToListed && (denied || curtailed)
--@ 18294|因列举原因减损平等即便未完全剥夺也命中，单看剥夺漏掉的情形可精确刻画|替换权利宣言第1条，因果及减损事实已判
theorem partialAbridgment (d c ground : Bool) :
    equalityObjection d c ground ≠ (ground && d) ↔
    ground = true ∧ d = false ∧ c = true := by
  cases d <;> cases c <;> cases ground <;> decide

/- CVIII. Test uniform statutory distribution methods on all addresses.
   Each pair is (eligible people, individual packets sent) with a separate
   address-delivery flag. Each counted residence has eligible occupants. -/
structure Residence where
  eligible : Nat
  individual : Nat
  toAddress : Bool
def statewideMail (homes : List Residence) :=
  homes.all (fun h => decide (h.eligible ≤ h.individual)) || homes.all (·.toAddress)
def mixedMail (homes : List Residence) :=
  homes.all (fun h => decide (h.eligible ≤ h.individual) || h.toAddress)
--@ 18296|按全州统一送达方法与逐住址混合方法，两住址可产生不同合规结论|个人件各给不同选民，按户件独立标识，原文或字量词范围未定
theorem mailingAmbiguity :
    let homes : List Residence := [⟨2,0,true⟩,⟨1,1,false⟩]
    mixedMail homes ∧ ¬statewideMail homes := by decide
--@ 18296|全州统一采用任一完整送达方式必满足每住址至少一种方式|仅核覆盖，非材料内容或实际收件
theorem mailImplication (homes : List Residence) (h : statewideMail homes = true) :
    mixedMail homes = true := by
  simp [statewideMail,mixedMail] at *
  rcases h with p | p
  · exact fun r hr => Or.inl (p r hr)
  · exact fun r hr => Or.inr (p r hr)

def forestRoute (wild forest natural preservation recreation : Bool) :=
  ((wild || forest) && natural && preservation) || recreation
--@ 18297|非游憩用途仅森林身份不抵自然状态与保护目的两项要求|CX取代XLI，游憩按并列独立类别读，不推导税率
theorem forestStillNatural (wild natural purpose : Bool) :
    forestRoute wild true natural purpose false = true ↔ natural = true ∧ purpose = true := by
  simp [forestRoute]

def publicSchoolBar (publicSchool assignment denial ground : Bool) :=
  publicSchool && ground && (assignment || denial)
--@ 18298|未拒绝入学时按列举原因分配至公立学校仍可命中禁止，非公立不在本条|仅四个列举原因，未判断其他平等保护
theorem assignmentWithoutDenial :
    publicSchoolBar true true false true ∧ ¬publicSchoolBar false true false true ∧
    ¬publicSchoolBar true true false false := by decide

/- CXII. Compare amounts by cross multiplication, not equality of bills. -/
def sameClass (baseA taxA baseB taxB : Nat) :=
  decide (taxA * baseB = taxB * baseA)
--@ 18299|同类应税净基数翻倍时等比例等价于税额翻倍，等额账单未必合规|两笔正净基数，合理豁免已处理，不评估估值和舍入
theorem doublingTax (v a b : Nat) (positive : 0 < v) :
    sameClass v a (2*v) b = true ↔ b = 2*a := by
  simp only [sameClass,decide_eq_true_eq,← Nat.mul_assoc]
  rw [Nat.mul_comm a 2]
  constructor
  · intro h
    exact (Nat.eq_of_mul_eq_mul_right positive h).symm
  · intro h
    rw [h]

/- CXIII. Apply the edit only at the specified charter sentence.
   Deadline is relative to the starting event, not the revision date. -/
inductive CharterSlot where
  | targetOriginal | targetEdited | other
  deriving DecidableEq
def edit113 (s : CharterSlot) (months : Nat) :=
  if s == .targetOriginal && months == 10 then (CharterSlot.targetEdited,18) else (s,months)
--@ 18300|CXIII对指定旧句作一次替换，再施用不会累加八个月，其他句的十个月不变|仅II经LXXXIX所列第3节第六段首句，不重建选举条件
theorem localizedEdit (s : CharterSlot) (m : Nat) :
    let once := edit113 s m
    edit113 once.1 once.2 = once ∧ edit113 .other 10 = (.other,10) ∧
      edit113 .targetOriginal 10 = (.targetEdited,18) := by
  cases s <;> by_cases hm : m = 10 <;> simp [edit113,hm]

def costVote (sYes sVoters hYes hVoters : Nat) :=
  decide (2*sVoters ≤ 3*sYes ∧ 2*hVoters ≤ 3*hYes)
--@ 18303|两院合计三分之二不保证各院三分之二，分别达标则合计达标|限额外市镇雇佣成本例外，已排除同会期承担及地方接受，分母为各院出席投票者
theorem noPooling (s v h w : Nat) (clear : costVote s v h w = true) :
    2*(v+w) ≤ 3*(s+h) ∧ ¬costVote 1 3 3 3 ∧ 2*(3+3) ≤ 3*(1+3) := by
  simp [costVote] at *
  omega

def capitalText (welfare statute jurisdiction : Bool) :=
  (welfare, statute && jurisdiction)
--@ 18304|立法授权目的成立并不能提供已制定法律或有管辖权的法院|CXVI仅给目的性授权，第二项只是两项必要事实，未认定可实际判处
theorem authorizationNotEnactment :
    capitalText true false true = (true,false) ∧ capitalText true true false = (true,false) := by decide

/- CXVII. Historical boundaries as half-open periods indexed by
   first Wednesdays, not literal Jan 1 to Jan 1. -/
def oldDistrict (superseded : Bool) (census boundary : Nat) : Option Bool :=
  if superseded then none else some (decide (census + 5 ≤ boundary ∧ boundary < census + 15))
--@ 18305|原第五个一月口径下相邻两次十年普查的区期无重叠，交接点只归后一期|CXIX已改第五个一月，历史轨道停用；年度标号代表首周三
theorem handoff (c n : Nat) :
    ¬(oldDistrict false c n = some true ∧ oldDistrict false (c+10) n = some true) ∧
    oldDistrict false (c+10) (c+15) = some true ∧ oldDistrict true c n = none := by
  simp [oldDistrict]
  omega

def adjustYear (year : Nat) := decide (2001 ≤ year ∧ (year-2001)%2 = 0)
def increaseThenDecrease (pay : Nat) := (pay*110*90,10000)
--@ 18306|相邻有效调薪期先升10%再降10%不回原额，对任意正基数净少1%|按现有基薪复利读，精确分数，州长认定与舍入未建模
theorem adjustmentComposition (pay : Nat) (positive : 0 < pay) :
    adjustYear 2001 ∧ adjustYear 2003 ∧ ¬adjustYear 2002 ∧
    (increaseThenDecrease pay).1 = 9900*pay ∧
    (increaseThenDecrease pay).1 < pay*(increaseThenDecrease pay).2 := by
  simp [adjustYear,increaseThenDecrease]
  omega

def custodyDuring (start release day : Nat) (qualifyingCause : Bool) :=
  qualifyingCause && decide (start ≤ day ∧ day < release)
--@ 18307|因重罪定罪而入矫正机构的连续期间内适用，释放时点不再据该段羁押排除|按严格先后事件构成左闭右开区间，只审CXX，非登记恢复判决
theorem releaseEnds (s r d : Nat) (ordered : s < r) (afterRelease : r ≤ d) :
    custodyDuring s r s true = true ∧ custodyDuring s r d true = false := by
  simp [custodyDuring]
  omega

/- Superseded/annulled readings return none in the replacement era.
   A false historical predicate does not mean passage or validity. -/
def adjournI (replaced objected approved prevented : Bool) (days : Nat) :=
  if replaced then none else some (objected && !approved && prevented && decide (days ≤ 5))
--@ 18309|历史I期内休会仍须实际阻断退回，且须有异议未批准，单纯休会不够|已由XC第2节取代，仅测旧条不生效触发
theorem preventedNecessary (d : Nat) (h : d ≤ 5) :
    adjournI false true false false d = some false ∧
    adjournI false true false true d = some true ∧
    adjournI true true false true d = none := by simp [adjournI,h]

def municipalII (abolished warned applied consent : Bool) (pop yes cast : Nat) :=
  if abolished then none else some
    (warned && applied && consent && decide (12000 ≤ pop ∧ cast < 2*yes))
--@ 18310|历史II多数按出席并投票者计，人口12000并不要求6001赞成，平票不足|经合法会议、同意申请，LXXXIX废止后禁用
theorem votersNotInhabitants :
    municipalII false true true true 12000 51 100 = some true ∧
    municipalII false true true true 12000 50 100 = some false ∧
    municipalII true true true true 12000 51 100 = none := by decide

def historicTax (deleted exempt assessedWithin paidBySelf parent master guardian : Bool) :=
  if deleted then none else some (exempt || (assessedWithin && (paidBySelf || parent || master || guardian)))
--@ 18311|历史III的纳税条件将两年窗口放在评税，父母代缴可过，逾期评税仅代缴不够|仅已删除税款分支，法定免税仍须其余资格
theorem alternatePayer :
    historicTax false false true false true false false = some true ∧
    historicTax false false false false true false false = some false ∧
    historicTax false true false false false false false = some true ∧
    historicTax true false true false true false false = none := by decide

def recessVacancy (superseded recessed covered governor council fit successorAppointed : Bool) :=
  if superseded then none else
    some (recessed && covered && governor && council && fit && !successorAppointed)
--@ 18312|历史IV休会中秘书或司库空缺的临时任命到议会任命继承人即终止，非固定七年任期|仅原第二段，XVII已替代，假定依法提名任命
theorem successorEndsAuthority :
    recessVacancy false true true true true true false = some true ∧
    recessVacancy false true true true true true true = some false ∧
    recessVacancy true true true true true true false = none := by decide

def adSites (publicWay publicPlace privateParcel visible : Bool) :=
  publicWay || publicPlace || (privateParcel && visible)
--@ 18314|离开公众视野恰在既非公共道路也非公共场所的私人地块改变广告授权范围|只判断L明文范围，非断言已禁止广告
theorem visibilityMatters (w p parcel : Bool) :
    adSites w p parcel true ≠ adSites w p parcel false ↔
    w = false ∧ p = false ∧ parcel = true := by
  cases w <;> cases p <;> cases parcel <;> decide

def preservation (landmark historic antiquarian authorizedActor paid followsRule : Bool) :=
  let purpose := landmark || historic || antiquarian
  (purpose,purpose && authorizedActor && paid && followsRule)
--@ 18315|古迹或历史财产维护的公共用途认定独立于补偿，欠补偿不满足征取任一权益的明文门槛|仅LI公共用途与征取前提，限州或市镇
theorem publicUseNotTaking (rules : Bool) :
    preservation false false true true false rules = (true,false) ∧
    preservation false true false true true true = (true,true) := by
  cases rules <;> decide

def historicalBreak (removed concurrent : Bool) (prior elapsed added : Nat) :=
  if removed then none else some (concurrent && decide (prior+added ≤ 30 ∧ elapsed+added ≤ 60))
--@ 18316|历史LII新增可用休会日数上界为累计余额与首次集合后剩余天数之小者|已由CII替换；elapsed为休会前已过日数
theorem formerSlack (p e a : Nat) (hp : p ≤ 30) (he : e ≤ 60) :
    (historicalBreak false true p e a = some true ↔ a ≤ min (30-p) (60-e)) ∧
      historicalBreak true true p e a = none := by
  simp [historicalBreak]
  omega

def forceAuthority (training instruction parade rebellion invasion enforcement authorized : Bool) :=
  (training || instruction || parade, rebellion || invasion || enforcement,authorized)
--@ 18318|LIV规定召集、动用与制定组织规章是不同权限，训练或执法不自行产生立法授权|三位各为列举目的或组织授权门槛，未评具体行动
theorem authoritySeparation :
    forceAuthority true false false false false false false = (true,false,false) ∧
    forceAuthority false false false false false true false = (false,true,false) ∧
    forceAuthority false false false false false false true = (false,false,true) := by decide

inductive Instrument where
  | charter | franchise | incorporation | other
  deriving DecidableEq
def reservedPower (i : Instrument) (_elapsedYears : Nat) :=
  match i with
  | .charter | .franchise | .incorporation => (true,true)
  | .other => (false,false)
--@ 18319|对特许经营和设立法人法案经过任意年数仍保留撤改两权，第三类以外不从LIX推断|仅范围与期间，不判断行权是否合法
theorem noSunset (n : Nat) :
    reservedPower .franchise n = (true,true) ∧
    reservedPower .incorporation (n+1) = (true,true) ∧
    reservedPower .other n = (false,false) := by exact ⟨rfl,rfl,rfl⟩

inductive Acting where
  | secretary | attorney | treasurer | auditor
  deriving DecidableEq
def lastInLine (dual sec ag treasury audit : Bool) : Option Acting :=
  if !dual then none else if sec then some .secretary else if ag then some .attorney
  else if treasury then some .treasurer else if audit then some .auditor else none
--@ 18320|审计长代理当且仅当双缺位、前三顺位均不可履职且审计长可履职|仅LV所列代理顺位，无值可能是未触发或列举穷尽
theorem auditorIff (d s a t u : Bool) :
    lastInLine d s a t u = some .auditor ↔
      d = true ∧ s = false ∧ a = false ∧ t = false ∧ u = true := by
  cases d <;> cases s <;> cases a <;> cases t <;> cases u <;> decide

def resubmission (obsolete firstTimely originating recommendation enactedAgain : Bool) :=
  if obsolete then none else
    let returned := firstTimely && originating && recommendation
    some (returned,returned && enactedAgain)
--@ 18321|历史LVI退回原院后须重新呈交的触发是再制定，即使未采纳建议内容|已由XC第3节取代，首次五日内及指定修正外定
theorem reenactmentTrigger :
    resubmission false true true true false = some (true,false) ∧
    resubmission false true true true true = some (true,true) ∧
    resubmission false true false true true = some (false,false) ∧
    resubmission true true true true true = none := by decide

def formerReappointment (oldNameClause nameChanged independentBar : Bool) :=
  if oldNameClause then some (nameChanged, !independentBar) else none
--@ 18322|LVII历史姓名规则下旧委任失效与可用新名再申请并存，姓名改变本身不构成再任阻却|仅末句，LXIX已改；独立阻却外给，可申请不等于获任
theorem reappointmentStillOpen :
    formerReappointment true true false = some (true,true) ∧
    formerReappointment true true true = some (true,false) ∧
    formerReappointment false true false = none := by decide

def retirement58 (superseded consent notice hearing aged mental physical : Bool) :=
  if superseded then none else
    some (consent && notice && hearing && (aged || mental || physical))
--@ 18323|历史LVIII身体失能可独立满足事由，通知不能代替听证|已由XCVIII取代，仅州长裁量退休前提，养老金另审
theorem physicalGround :
    retirement58 false true true true false false true = some true ∧
    retirement58 false true true false false false true = some false ∧
    retirement58 true true true true false false true = none := by decide

def zoningBasis (building district byUse byConstruction : Bool) :=
  building && district && (byUse || byConstruction)
--@ 18324|仅依据构造也可命中建筑分区授权，但无指定区域则两种依据齐备仍不足|只检LX授权，不推定具体地方条例有效
theorem alternateZoning :
    zoningBasis true true false true ∧ zoningBasis true true true false ∧
    ¬zoningBasis true false true true := by decide

/- LXI. A concrete two-choice information model. A turnout rule can
   distinguish abstention while not distinguishing the two choices. -/
inductive Response where
  | absent | optionA | optionB
  deriving DecidableEq
def attendanceOnly (r : Response) := r != .absent
def privateChoices {α : Type} (observe : Response → α) :=
  observe .optionA = observe .optionB
--@ 18325|若仅观察是否投票，两种选择不可区分而未投可区分，故强制参与与选择保密在此模型可并存|仅单个观察通道，无推定现有强制投票法或全面保密
theorem turnoutWithoutChoices :
    privateChoices attendanceOnly ∧ attendanceOnly .absent ≠ attendanceOnly .optionA ∧
    ¬privateChoices (fun x => x) := by
  unfold privateChoices
  decide

def debtUse (statedPurpose principalReduction principalDischarge : Bool) :=
  statedPurpose || principalReduction || principalDischarge
--@ 18326|LXII第4节本金部分减少可独立支持用途，非原目的的纯利息支付不能靠本金例外|只检第4节；第1节已由LXXXIV替代，未判断借款成立
theorem principalOnly (orig : Bool) :
    debtUse orig true false = true ∧ debtUse false false true = true ∧
    debtUse false false false = false := by cases orig <;> decide

def budgetEdits (old proposed : List Nat) (kept added : Nat) :=
  decide (kept ≤ old.length ∧ proposed.length = kept+added)
def consolidation (taxRevenueBudgetItems : Nat) (billsContaining : Nat) :=
  decide (taxRevenueBudgetItems = 0 ∨ billsContaining = 1)
--@ 18327|LXIII第3节可删增预算项目不解除税收收入支持之预算拨款集中于单一法案的要求|检项目数与法案数，特殊拨款另案；第2及5节旧文未用
theorem billUnity :
    budgetEdits [50,10] [70,25] 1 1 ∧
    ¬consolidation 2 2 ∧ consolidation 2 1 := by decide

/- LXIV §3. Monday=0, Wednesday=2. -/
def assemblyDay (janFirst : Nat) := 1 + ((9-janFirst)%7)
--@ 18328|历史LXIV第3节每年一月首次周三必落首七日，偏移确为周三|周一零起，LXXXII整体替换后其第2节重述该集会日
theorem firstWednesday (w : Nat) (hw : w < 7) :
    1 ≤ assemblyDay w ∧ assemblyDay w ≤ 7 ∧ (w+assemblyDay w-1)%7 = 2 := by
  unfold assemblyDay
  omega

inductive CivilRole where
  | stateOffice | countyOffice | municipalOffice | other
  deriving DecidableEq
def sexDisability (role : CivilRole) (becauseSex independent : Bool) :=
  (role != .other && becauseSex, independent)
--@ 18329|LXIX第1节覆盖县级职务；排除因性别而不合格不消除独立资格障碍|只检三个政府层级，其他类型未在本测试中覆盖
theorem countyGround :
    sexDisability .countyOffice true true = (true,true) ∧
    sexDisability .other true true = (false,true) := by decide

def legislativeLimits (during created raised recess revisionCommittee : Bool) :=
  (during && (created || raised),during && recess && !revisionCommittee)
--@ 18330|特定法典总修订委员会报酬例外不会解除任期内对新设或增酬职位的任命限制|修订委员会专指提交议会采纳的全面修订审查委员会
theorem exceptionDoesNotLeak (d c r k : Bool) :
    (legislativeLimits d c r k true).1 = (legislativeLimits d c r k false).1 ∧
    legislativeLimits true false true true true = (true,false) := by
  exact ⟨rfl,rfl⟩

def placement66 (obsolete : Bool) (departments : Nat) (directGovernor directCouncil withinDepartment : Bool) :=
  if obsolete then none else some (decide (departments ≤ 20) && (directGovernor || directCouncil || withinDepartment))
--@ 18331|历史LXVI直属机关可免归入部门但不免整体20部门上限，普通机关须归入|1921年1月1日组织期限，LXXXVII废止后停用
theorem placementScope :
    placement66 false 20 false true false = some true ∧
    placement66 false 21 false true false = some false ∧
    placement66 false 20 false false false = some false ∧
    placement66 true 20 false true false = none := by decide

def recordedVote (separate recorded : Bool) (yes voters : Nat) :=
  separate && recorded && decide (2*voters ≤ 3*yes)
--@ 18332|紧急序言即便无人要求点名也须另行记录表决，每院最低赞成数为投票数两倍除三上取整|仅立法路径每院必要条件；额外点名义务另验
theorem emergencyMinimum (yes cast : Nat) :
    (recordedVote true true yes cast = true ↔ (2*cast+2)/3 ≤ yes) ∧
    recordedVote true false yes cast = false := by
  simp [recordedVote]
  omega

/- LXVIII performs a deletion scoped to the first line. Model the
   indicated token in its enacted position, retaining the entire tail. -/
inductive Word68 where
  | every | male | citizen | remainder
  deriving DecidableEq
def delete68 : List Word68 → List Word68
  | .every :: .male :: .citizen :: tail => .every :: .citizen :: tail
  | text => text
--@ 18333|LXVIII仅删首行指定位置的资格词，后文即便有同形词也原样保留且二次执行稳定|按历史英文词序的局部编辑，非现时选民资格判断
theorem targetedDeletion (tail : List Word68) :
    let original := Word68.every :: .male :: .citizen :: tail
    delete68 original = Word68.every :: .citizen :: tail ∧
    delete68 (delete68 original) = delete68 original ∧
    (delete68 original).length + 1 = original.length := by
  simp [delete68]

def townMeeting70 (abolished : Bool) (pop yes cast : Nat) (warned consent application electedOnly : Bool) :=
  if abolished then none else some (decide (6000 < pop ∧ cast < 2*yes) &&
    warned && consent && application && electedOnly)
--@ 18334|历史LXX代表镇民大会恰逾六千且票数过半也不能替代合法通知、申请或代表须经选举条件|LXXXIX废止，按出席且投票者计算，代表须经选举不设人数上限
theorem representativeStructure :
    townMeeting70 false 6001 3 5 true true true true = some true ∧
    townMeeting70 false 6001 3 5 true true false true = some false ∧
    townMeeting70 false 6001 3 5 true true true false = some false ∧
    townMeeting70 true 6001 3 5 true true true true = none := by decide

/- Compare an asserted term-of-years sunset to the text's "forever".
   The duration comes from the challenged claim, not from the charter. -/
def finiteReservation (expires elapsed : Nat) := decide (elapsed ≤ expires)
--@ 18319|任一有限年限解释在到期次年都与特许经营永久受撤改权约束不符|审查人为设定的期限，非宣告特许本身永久有效
theorem finiteSunsetFails (bound : Nat) :
    (reservedPower .franchise (bound+1)).1 = true ∧
    finiteReservation bound (bound+1) = false := by
  simp [reservedPower,finiteReservation]

def temporaryMeasure (start due submitted : Nat) := decide (start ≤ submitted ∧ submitted ≤ start+due)
--@ 18300|指定句替换适用后新增按期区间恰为第10个月届满之后至第18个月届满|仅比较被替换数字，同日周年月作为离散输入，未定义月底顺延
theorem additionalMonths (start filed : Nat) :
    (temporaryMeasure start (edit113 .targetOriginal 10).2 filed = true ∧
     temporaryMeasure start 10 filed = false) ↔
    start+10 < filed ∧ filed ≤ start+18 := by
  simp [temporaryMeasure,edit113]
  omega

--@ 18328|在首周三之前不存在更早的一月周三|历史LXIV第3节日期运算，非沿用已废止的旧任期
theorem minimalWednesday (w d : Nat) (hw : w < 7) (hd : 1 ≤ d)
    (early : d < assemblyDay w) : (w+d-1)%7 ≠ 2 := by
  unfold assemblyDay at early
  omega

--@ 18332|给定各院合法分母，投票人数从三倍数多一人时最低赞成数增加一，余二进整三时不再增加|按投票者人数计，无论点名与否，不代表其他紧急条件齐备
theorem roundingEmergency (n : Nat) :
    (2*(3*n+1)+2)/3 = 2*n+1 ∧
    (2*(3*n+2)+2)/3 = (2*(3*n+3)+2)/3 := by omega

end Founding28
#print axioms Founding28.ageCut
#print axioms Founding28.councillorVenue
#print axioms Founding28.remainingRecess
#print axioms Founding28.creditException
#print axioms Founding28.refundBoundary
#print axioms Founding28.wardDetail
#print axioms Founding28.questionParity
#print axioms Founding28.partialAbridgment
#print axioms Founding28.mailingAmbiguity
#print axioms Founding28.mailImplication
#print axioms Founding28.forestStillNatural
#print axioms Founding28.assignmentWithoutDenial
#print axioms Founding28.doublingTax
#print axioms Founding28.localizedEdit
#print axioms Founding28.noPooling
#print axioms Founding28.authorizationNotEnactment
#print axioms Founding28.handoff
#print axioms Founding28.adjustmentComposition
#print axioms Founding28.releaseEnds
#print axioms Founding28.preventedNecessary
#print axioms Founding28.votersNotInhabitants
#print axioms Founding28.alternatePayer
#print axioms Founding28.successorEndsAuthority
#print axioms Founding28.visibilityMatters
#print axioms Founding28.publicUseNotTaking
#print axioms Founding28.formerSlack
#print axioms Founding28.authoritySeparation
#print axioms Founding28.noSunset
#print axioms Founding28.auditorIff
#print axioms Founding28.reenactmentTrigger
#print axioms Founding28.reappointmentStillOpen
#print axioms Founding28.physicalGround
#print axioms Founding28.alternateZoning
#print axioms Founding28.turnoutWithoutChoices
#print axioms Founding28.principalOnly
#print axioms Founding28.billUnity
#print axioms Founding28.firstWednesday
#print axioms Founding28.countyGround
#print axioms Founding28.exceptionDoesNotLeak
#print axioms Founding28.placementScope
#print axioms Founding28.emergencyMinimum
#print axioms Founding28.targetedDeletion
#print axioms Founding28.representativeStructure
#print axioms Founding28.finiteSunsetFails
#print axioms Founding28.additionalMonths
#print axioms Founding28.minimalWednesday
#print axioms Founding28.roundingEmergency
