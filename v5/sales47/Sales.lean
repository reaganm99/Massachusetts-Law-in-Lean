import Std
namespace MA.Sales47

-- Amounts in fifths of a cent internally. Inputs in integer cents.
def hold5 (value : Nat) := min value 250000
def refund5 (value paid : Nat) := 5 * paid - hold5 value
def writingGate (price : Nat) := 50000 ≤ price
--@ 29517 | 无约定时五百美元上限在履行总值达二千五百美元时触及 | 买方违约卖方正当扣货，抵销前，不舍入
theorem plateau (x : Nat) : hold5 x = 250000 ↔ 250000 ≤ x := by unfold hold5; omega
--@ 29517 29427 | 触及扣留上限必进入五百美元书面门槛 | 总履行价值等于售价；不排除例外
theorem plateauWriting (x : Nat) (h : hold5 x = 250000) : writingGate x := by
  unfold writingGate; unfold hold5 at h; omega
--@ 29517 29427 | 两处五百美元数字不能互换，进入书面门槛而未触及扣留上限恰落在半开区间 | 同一售价与总值；仅金额测试
theorem differentGates (x : Nat) : (writingGate x ∧ hold5 x < 250000) ↔ 50000 ≤ x ∧ x < 250000 := by
  unfold writingGate hold5; omega
--@ 29517 | 抵销前有返还额等价于已付超过百分之二十或超过五百美元 | 无有效约定，卖方正当扣货
theorem eitherExcess (x p : Nat) : 0 < refund5 x p ↔ x < 5*p ∨ 50000 < p := by
  unfold refund5 hold5; omega
--@ 29517 | 增付金额不足以跨过免返额度时边际返还小于增付额 | 非零增付，同一合同，未计抵销
theorem marginal (x p more : Nat) (h : 0 < more) :
    refund5 x (p+more) < refund5 x p + 5*more ↔ 5*p < hold5 x := by
  unfold refund5; omega
--@ 29517 | 以物给付的估值和转售价不同仍可给出相同返还额，恰在两者均未越界或数额相等 | 两个备选场景，转售条件另核
theorem goodsCredit (x p a b : Nat) : refund5 x (p+a) = refund5 x (p+b) ↔
    a = b ∨ 5*(p+max a b) ≤ hold5 x := by unfold refund5; omega

def confirms (merchant sufficient reason timely objected : Prop) (days : Nat) :=
  merchant ∧ sufficient ∧ reason ∧ timely ∧ ¬(objected ∧ days ≤ 10)
def modGate (newPrice : Nat) (signed confirmed exception : Prop) :=
  ¬ writingGate newPrice ∨ signed ∨ confirmed ∨ exception
--@ 29427 29435 | 原价低于五百、改后达到门槛时，合格商人确认函若遭书面反对，仅迟于十日能通过该路径 | 无另签书面、例外及独立禁改条款；不判断弃权，数量足
theorem changePrice (old newPrice d : Nat) (ho : old < 50000) (hn : 50000 ≤ newPrice) :
    modGate old False False False ∧
    (modGate newPrice False (confirms True True True True True d) False ↔ d > 10) := by
  simp [modGate, confirms, writingGate, hn, Nat.not_le.mpr ho]
--@ 29427 | 书面与庭审承认的单独数量上限中，任一路径可覆盖全量等价于需求不超二者较大值 | 两条分别充分，不叠加数量
theorem alternativeCaps (w a demand : Nat) : (demand ≤ w ∨ demand ≤ a) ↔ demand ≤ max w a := by omega
def accepts (inspect signifies failed inconsistent wrongful ratified : Prop) :=
  (inspect ∧ (signifies ∨ failed)) ∨ (inconsistent ∧ (¬ wrongful ∨ ratified))
--@ 29489 29427 | 无合理检查机会时，已收货且有侵害卖方的所有权抵触行为，收受例外中的接受要件恰取决于追认 | 第三款收货路径；不涉及付款
theorem receiptRatify (sign fail ratified : Prop) :
    accepts False sign fail True True ratified ↔ ratified := by simp [accepts]
def priceRoute (accepted dueUnpaid conformingRiskLoss identified resaleFutile : Prop) :=
  dueUnpaid ∧ (accepted ∨ conformingRiskLoss ∨ identified ∧ resaleFutile)
--@ 29489 29490 29508 | 检查机会具备且未有效拒收，接受路径同时进入按约付款与到期未付的价款请求 | 已到期不付，整商业单位，其他抗辩另核
theorem acceptedDebt (sign i w r risk idn resale : Prop) :
    let accepted := accepts True sign True i w r
    accepted ∧ priceRoute accepted True risk idn resale := by simp [accepts, priceRoute]

def identifiedClaim (special paid tender byBuyer conforms household failed insolvent : Prop) (lag : Nat) :=
  special ∧ paid ∧ tender ∧ (¬ byBuyer ∨ conforms) ∧ (household ∧ failed ∨ insolvent ∧ lag ≤ 10)
def reclaim (creditInsolvent written recent superior : Prop) (lag : Nat) :=
  creditInsolvent ∧ (lag ≤ 10 ∨ written ∧ recent) ∧ ¬ superior
--@ 29469 29470 | 不合格货物仍可有特别财产权，但买方自行特定化排除两条取回路径 | 已有特别财产权，其他条件任意
theorem specialNotEnough (p t h f i : Prop) (d : Nat) :
    ¬ identifiedClaim True p t True False h f i d := by simp [identifiedClaim]
--@ 29470 29510 | 家用买方遇拒履或未交付且货物已特定，超过破产十日期间仍有取回路径 | 已付款且维持余款给付，合格货；不论发运，非权利归属时点
theorem householdRoute (b insolvent : Prop) (days : Nat) :
    identifiedClaim True True True b True True True insolvent days := by simp [identifiedClaim]
--@ 29470 29501 | 不含家用、书面误述及第三人优先时，买卖双方各自十日测试不同恰因两个时钟跨界 | 独立交易；首期款收妥到卖方破产，与收货到卖方请求
theorem insolvencyClocks (i j : Nat) :
    (identifiedClaim True True True False True False False True i ↔
      ¬ reclaim True False False False j) ↔ (i ≤ 10 ∧ 10 < j ∨ j ≤ 10 ∧ 10 < i) := by
  simp [identifiedClaim, reclaim]; omega
--@ 29501 | 逾十日的赊销取回筛查同时要求合格书面、三月窗口及无优先阻断 | 特定卖方发现买方收货时资不抵债；不裁决优先权
theorem lateReclaim (d : Nat) (h : 10 < d) (w recent superior : Prop) :
    reclaim True w recent superior d ↔ w ∧ recent ∧ ¬ superior := by
  simp [reclaim, Nat.not_le.mpr h, and_assoc]

def revocation (substantial expectCure cured unaware hard assurances timely changed notice : Prop) :=
  substantial ∧ (expectCure ∧ ¬ cured ∨ unaware ∧ (hard ∨ assurances)) ∧ timely ∧ ¬ changed ∧ notice
--@ 29490 29491 | 明知不符仍接受者在其余手续均备时能否因该瑕疵撤回取决于合理期待修补且未及时补救 | 实质减损、合理期内、无独立重大变化且已通知
theorem knownDefect (expect cured hard assurances : Prop) :
    revocation True expect cured False hard assurances True False True ↔ expect ∧ ¬ cured := by
  simp [revocation]
--@ 29491 29510 | 不知瑕疵且不走补救期待路径时，撤回进而进入买方救济须有发现困难或卖方保证的合理诱导 | 已通知其余要件均备，仅撤回路径
theorem unknownDefect (hard assurances : Prop) :
    revocation True False False True hard assurances True False True ↔ hard ∨ assurances := by
  simp [revocation]
def damagesGate (accepted notified : Prop) := accepted ∧ notified
--@ 29491 29513 29490 | 瑕疵通知和撤回通知不可合并，已报违约可达损害入口却未必完成撤回 | 已接受且及时报违约、未通知撤回，损失与金额另证
theorem separateNotice (change : Prop) :
    damagesGate True True ∧ ¬ revocation True True False False False False True change False := by
  simp [damagesGate, revocation]

def overdue (receipt reasonable nowDay : Nat) := receipt + min reasonable 30 < nowDay
def earlyRemedy (repudiation beforeDue substantial : Prop) := repudiation ∧ beforeDue ∧ substantial
def retracts (beforeDue cancelled changed final clear demanded assured : Prop) :=
  beforeDue ∧ ¬ cancelled ∧ ¬ changed ∧ ¬ final ∧ clear ∧ (¬ demanded ∨ assured)
--@ 29492 29499 | 担保与配额修改两处三十日上限在所有观察日产生相同超时结果恰因各自截止点相同 | 已各自触发且未响应，非同一法律后果，日末闭区间
theorem sameDeadline (a r b s : Nat) :
    (∀ d, overdue a r d ↔ overdue b s d) ↔ a + min r 30 = b + min s 30 := by
  unfold overdue
  constructor
  · intro h
    have ha := h (a + min r 30)
    have hb := h (b + min s 30)
    omega
  · intro h d; omega
--@ 29492 29499 | 先收通知也可能后超时，恰在合理期差额超过收件日差时 | 第一钟正当担保要求、第二钟合格迟延通知；未响应
theorem reversedClock (a b r s : Nat) (h : a < b) :
    (∃ d, overdue b s d ∧ ¬ overdue a r d) ↔ b - a < min r 30 - min s 30 := by
  unfold overdue
  constructor
  · rintro ⟨d,hd⟩; omega
  · intro hh; exact ⟨a + min r 30, by omega⟩
--@ 29492 29493 29494 | 未给担保超时形成拒履后，单有清楚履约意思仍不能撤回已被正当要求担保的拒履 | 未到期且实质减损，无取消或其他终局障碍，尚未补担保
theorem assuranceStillNeeded (r a d : Nat) (h : a + 30 < d) :
    earlyRemedy (overdue a r d) True True ∧ ¬ retracts True False False False True True False := by
  simp [earlyRemedy, overdue, retracts]; omega
--@ 29494 | 拒履撤回已补担保仍会因到期、取消、重大变位或终局表示任一项受阻 | 意思清楚，正当要求担保
theorem remainingBars (before c m f : Prop) :
    ¬ retracts before c m f True True True ↔ ¬ before ∨ c ∨ m ∨ f := by unfold retracts; grind

def partialExcuse (greater substitute basic government fair timely quota : Prop) :=
  ¬ greater ∧ ¬ substitute ∧ (basic ∨ government) ∧ fair ∧ timely ∧ quota
def wholeChoice (excused notice written whole : Prop) := excused ∧ notice ∧ written ∧ whole
--@ 29497 29498 | 可用且应当要约接受的替代履行阻止对同一交付直接主张免履 | 无过错运输失灵，部分产能受影响，单一路径
theorem substituteFirst (b g f t q : Prop) : ¬ partialExcuse False True b g f t q := by
  simp [partialExcuse]
--@ 29498 29499 29495 | 部分产能分配中，即便免责成立，买方书面选择扩大到整体还以整体实质受损为界 | 依配额通知行权，已收通知且未过期
theorem quotaWhole (f q w : Prop) :
    wholeChoice (partialExcuse False False True False f True q) True True w ↔ f ∧ q ∧ w := by
  simp [wholeChoice, partialExcuse, and_assoc]
--@ 29498 29499 | 及时发迟延通知却不报预计配额时，本分配免责链断开 | 只看部分产能分配，非其他迟延通知路径
theorem missingQuota (b g w : Prop) :
    ¬ wholeChoice (partialExcuse False False b g True True False) True True w := by
  simp [wholeChoice, partialExcuse]

-- Independent limitation tests in completed months on matching anniversary dates.
def injuryOpen (injury filing : Nat) := injury ≤ filing ∧ filing ≤ injury + 36
def saleClock (future awaitDiscovery : Prop) [Decidable future] [Decidable awaitDiscovery]
    (tender discovery : Nat) := if future ∧ awaitDiscovery then discovery else tender
def saleOpen (start filing : Nat) := start ≤ filing ∧ filing ≤ start + 48
--@ 29455 29524 | 交付后受伤时两个默认截止点一致恰隔十二个月 | 分别假定各自适用，普通担保、无缩短中止，不裁决冲突
theorem equalExpiry (t i : Nat) : t + 48 = i + 36 ↔ i = t + 12 := by omega
--@ 29455 29524 | 伤后存在仅三年伤害测试尚开放的日期恰在受伤晚于交付十二个月时 | 分别测试，月周年日，非规则选择
theorem injuryOutlasts (t i : Nat) (hi : t ≤ i) :
    (∃ f, injuryOpen i f ∧ ¬ saleOpen t f) ↔ t + 12 < i := by
  unfold injuryOpen saleOpen
  constructor
  · rintro ⟨f,h⟩; omega
  · intro h; exact ⟨i+36, by omega⟩
--@ 29455 29524 | 伤后存在仅四年买卖测试开放的日期恰在伤害早于交付后十二个月时 | 同月日，诉因独立假设
theorem saleOutlasts (t i : Nat) (hi : t ≤ i) :
    (∃ f, i ≤ f ∧ saleOpen t f ∧ ¬ injuryOpen i f) ↔ i < t+12 := by
  unfold injuryOpen saleOpen
  constructor
  · rintro ⟨f,h⟩; omega
  · intro h; exact ⟨t+48, by omega⟩
--@ 29524 | 明示未来履行且必须等待、应发现与伤害同月时，发现起算能把已过普通期限的伤害末日纳入 | 发现晚于交付十二个月；不处理中止
theorem futureShift (t i : Nat) (h : t + 12 < i) :
    saleOpen (saleClock True True t i) (i+36) ∧ ¬ saleOpen (saleClock True False t i) (i+36) := by
  simp [saleClock, saleOpen]; omega
def secondAction (endFirst deadline refile : Nat) (voluntary neglect : Prop) :=
  deadline < refile ∧ endFirst ≤ refile ∧ refile ≤ endFirst + 6 ∧ ¬ voluntary ∧ ¬ neglect
--@ 29524 | 六个月再诉窗口存在原期外日期恰需终结后六月晚于原截止且无两类排除 | 首诉及时仍可另诉，相同违约，只看终结后日期
theorem extraTime (e d : Nat) (v n : Prop) :
    (∃ f, e < f ∧ secondAction e d f v n) ↔ d < e+6 ∧ ¬ v ∧ ¬ n := by
  unfold secondAction
  constructor
  · rintro ⟨f,h1,h2,h3,h4,h5,h6⟩; exact ⟨by omega,h5,h6⟩
  · rintro ⟨h,hv,hn⟩; exact ⟨e+6,by omega,h,by omega,Nat.le_refl _,hv,hn⟩

def buyerLoss (basis price incidental consequential saved : Nat) :=
  basis + incidental + consequential - (price + saved)
def sellerLoss (basis unpaid incidental saved : Nat) :=
  unpaid + incidental - (basis + saved)
--@ 29511 29512 29514 | 补购与市场价路径的非负差额相等恰在基价相同或两笔均无正差额 | 假定各自可用，同附带后果损失及节省，不合并求偿
theorem coverTie (c m p i k s : Nat) :
    buyerLoss c p i k s = buyerLoss m p i k s ↔ c=m ∨ max c m + i + k ≤ p+s := by
  unfold buyerLoss; omega
--@ 29511 29512 29514 | 较高补购价仍可能给出较低净额，恰需市场路径的额外可赔费用盖过差价且市场净额为正 | 只变附带支出；合格性独立审查
theorem costReversal (c m p i j : Nat) (h : m < c) :
    buyerLoss c p i 0 0 < buyerLoss m p j 0 0 ↔ c-m+i < j ∧ p < m+j := by
  unfold buyerLoss; omega
--@ 29505 29507 29509 | 卖方实际转售路径超过市场路径的精确条件 | 全价未付，转售合格，市场法足额，费用一致，非负部分
theorem resaleAdvantage (r m p i s : Nat) :
    sellerLoss m p i s < sellerLoss r p i s ↔ r < m ∧ r+s < p+i := by unfold sellerLoss; omega
--@ 29507 29512 29522 | 共用同一知悉时市价时，买卖两方向纯差价不可能同时为正 | 履行前审理预期拒履的镜像情景，全价未付，地点相同，无额外费用
theorem oppositeSpread (m p : Nat) :
    ¬ (0 < sellerLoss m p 0 0 ∧ 0 < buyerLoss m p 0 0 0) := by unfold sellerLoss buyerLoss; omega
--@ 29507 29512 29522 29514 29509 | 附带损失使两镜像净额同时为正恰在市价处于两边成本扩出的开区间 | 反事实比较，非双方对同一违约均可赔
theorem overlapCosts (m p b s : Nat) :
    (0 < sellerLoss m p s 0 ∧ 0 < buyerLoss m p b 0 0) ↔ m < p+s ∧ p < m+b := by
  unfold sellerLoss buyerLoss; omega
def evidence (notReady substitute costAdjusted notice : Prop) :=
  notReady ∧ substitute ∧ costAdjusted ∧ notice
--@ 29522 | 替代市场证据虽时地合理且已调整运费，仍需法院认可的通知 | 原价证据不易取得，不判断证明力
theorem noticeGate (notice : Prop) : evidence True True True notice ↔ notice := by simp [evidence]
def needLoss (known preventCover preventOtherwise : Prop) := known ∧ ¬ preventCover ∧ ¬ preventOtherwise
--@ 29511 29514 | 未补购并不当然排斥其他救济，但可合理补购避免的需求损失过不了后果损失门槛 | 已知需求路径，排除人身财产伤害分支
theorem preventable (known otherwisePossible : Prop) : ¬ needLoss known True otherwisePossible := by
  simp [needLoss]
def merchantDisclaimer (mentions written conspicuous consumer injury : Prop) :=
  mentions ∧ (written → conspicuous) ∧ ¬ consumer ∧ ¬ injury
def fitnessDisclaimer (written conspicuous consumer injury : Prop) :=
  written ∧ conspicuous ∧ ¬ consumer ∧ ¬ injury
--@ 29452 29453 | 两种通常明示措辞筛查均通过要求提及适销性、书面显著、无消费者或人伤覆盖 | 排除按现状等特殊路径及组织内部分配，不判断保证是否成立
theorem bothDisclaimers (m w c u i : Prop) :
    (merchantDisclaimer m w c u i ∧ fitnessDisclaimer w c u i) ↔ m ∧ w ∧ c ∧ ¬u ∧ ¬i := by
  unfold merchantDisclaimer fitnessDisclaimer; grind
--@ 29452 29453 | 非消费者非人伤时，适销性措辞通过而适用性未过，在已提及适销性时恰为口头 | 限第二款通常措辞
theorem oralSplit (w c : Prop) :
    (merchantDisclaimer True w c False False ∧ ¬ fitnessDisclaimer w c False False) ↔ ¬w := by
  unfold merchantDisclaimer fitnessDisclaimer; grind
def onlyRemedy (expressExclusive failedPurpose valid : Prop) :=
  expressExclusive ∧ ¬ failedPurpose ∧ valid
def consumerLimit (implied facilities : Prop) := ¬ implied ∧ facilities
--@ 29453 29518 | 消费品制造商即便维持州内充分设施，亦不能依此把默示保证救济锁定为唯一 | 制造商消费品条款，设施仅涉明示保证
theorem noFacilitiesCure (facilities : Prop) :
    ¬ onlyRemedy True False (consumerLimit True facilities) := by simp [onlyRemedy, consumerLimit]
--@ 29453 29518 | 州内设施门槛和基本目的落空分别足以阻断制造商明示保证唯一救济 | 消费品，已明确排他，无其他阻却，设施指快速合理履行能力
theorem expressLock (facilities failed : Prop) :
    onlyRemedy True failed (consumerLimit False facilities) ↔ facilities ∧ ¬failed := by
  unfold onlyRemedy consumerLimit; grind

def barsDefect (inspectable omitted curable merchants writtenDemand : Prop) :=
  inspectable ∧ omitted ∧ (curable ∨ merchants ∧ writtenDemand)
def rejection (nonconforming timely notice precluded : Prop) :=
  nonconforming ∧ timely ∧ notice ∧ ¬ precluded
--@ 29484 29485 29488 | 已及时拒收通知仍不能依未列明可见瑕疵，恰在可补救或双方商人且有合格书面要求 | 一般非分批买卖，唯一不符点，无救济限制
theorem unstated (c m w : Prop) :
    ¬ rejection True True True (barsDefect True True c m w) ↔ c ∨ m ∧ w := by
  unfold rejection barsDefect; grind
--@ 29485 29489 | 合理检查机会后无其他接受行为，单纯通知迟延即使拒收行为及时仍可导致接受 | 唯一有效性障碍为通知，拒收本身正当
theorem ineffectiveNotice (n : Prop) :
    accepts True False (¬ rejection True True n False) False False False ↔ ¬ n := by
  simp [accepts, rejection]
def sellEfforts (merchant localAgent secured instructions perishable dropping : Prop) :=
  merchant ∧ ¬ localAgent ∧ ¬ secured ∧ ¬ instructions ∧ (perishable ∨ dropping)
--@ 29486 29487 29485 | 等待已满无指示时，出售选项附合理努力义务的条件 | 正当拒收且占有，无当地代理或经营点，无担保利益，不强求卖成
theorem effortGate (m p d : Prop) :
    sellEfforts m False False False p d ↔ m ∧ (p ∨ d) := by simp [sellEfforts]
--@ 29486 29487 | 没有惯常佣金时按销售总额百分之十上限补计佣金，申请额提高但上限不变的精确区域 | 十分之一分计，费用未含佣金，合理性另核
theorem commissionCap (gross low high : Nat) (h : low < high) :
    min gross (10*low) = min gross (10*high) ↔ gross ≤ 10*low := by omega
def stoppable (bailee insolvent freight otherRight received ack negotiated : Prop) :=
  bailee ∧ (insolvent ∨ freight ∧ otherRight) ∧ ¬ received ∧ ¬ ack ∧ ¬ negotiated
--@ 29501 29502 29504 | 已有拒履扣货事由与另发现破产两种情景的停运权差异恰在小批且无截止事件 | 保管人持有，承认仅限法定方式，未算通知执行
theorem smallShipment (f r a n : Prop) :
    (stoppable True True f True r a n ∧ ¬ stoppable True False f True r a n) ↔
      ¬f ∧ ¬r ∧ ¬a ∧ ¬n := by unfold stoppable; grind
--@ 29501 29504 | 买受人已受领后停运路径关闭，赊购破产返还仍可开放 | 十日内提出，第三方权利未阻却
theorem receiptSwitch (d : Nat) (h : d ≤ 10) (a n : Prop) :
    ¬ stoppable True True True True True a n ∧ reclaim True False False False d := by
  simp [stoppable, reclaim, h]
def replevin (identified failedCover futile reserved satisfied : Prop) :=
  identified ∧ (failedCover ∨ futile ∨ reserved ∧ satisfied)
--@ 29515 29510 29470 | 非家用且卖方未破产时，已特定货物仍可按保留发货且清偿或提出清偿取回 | 已拒履，未走补购不能分支，非裁量特定履行
theorem independentRecovery (r s : Prop) :
    (replevin True False False r s ∧ ¬ identifiedClaim True True True False True False True False 0) ↔
    r ∧ s := by simp [replevin, identifiedClaim]
def deduct (notice sameContract : Prop) (due damages claim : Nat) :=
  notice ∧ sameContract ∧ claim ≤ due ∧ claim ≤ damages
--@ 29516 29511 | 补购赔额能全部抵扣未付价款恰在额外净成本不超过未付部分 | 同合同、通知、补购合格，无后果损失，金额非负计
theorem coverDeduction (c p i s due : Nat) :
    deduct True True due (buyerLoss c p i 0 s) (buyerLoss c p i 0 s) ↔ c+i ≤ p+s+due := by
  simp [deduct, buyerLoss]; omega
def action (interest destroyed risk assumed : Prop) := interest ∨ destroyed ∧ (risk ∨ assumed)
def fiduciary (standing risk arrangement : Prop) := standing ∧ ¬ risk ∧ ¬ arrangement
--@ 29521 29469 | 因特定化有特别财产权者即使不承担风险也可起诉且无分配约定时负受信义务 | 第三方造成可诉损害，受本人利益限制
theorem specialTrust (destroyed assumed : Prop) :
    fiduciary (action True destroyed False assumed) False False := by simp [fiduciary, action]
--@ 29521 | 原无权属利益及风险者事后接风险入口与事发时的受信判断并存 | 无分配约定，毁损指灭失或侵占
theorem assumedRisk (destroyed assumed : Prop) :
    fiduciary (action False destroyed False assumed) False False ↔ destroyed ∧ assumed := by
  simp [fiduciary, action]

end MA.Sales47
#print axioms MA.Sales47.plateau
#print axioms MA.Sales47.plateauWriting
#print axioms MA.Sales47.differentGates
#print axioms MA.Sales47.eitherExcess
#print axioms MA.Sales47.marginal
#print axioms MA.Sales47.goodsCredit
#print axioms MA.Sales47.changePrice
#print axioms MA.Sales47.alternativeCaps
#print axioms MA.Sales47.receiptRatify
#print axioms MA.Sales47.acceptedDebt
#print axioms MA.Sales47.specialNotEnough
#print axioms MA.Sales47.householdRoute
#print axioms MA.Sales47.insolvencyClocks
#print axioms MA.Sales47.lateReclaim
#print axioms MA.Sales47.knownDefect
#print axioms MA.Sales47.unknownDefect
#print axioms MA.Sales47.separateNotice
#print axioms MA.Sales47.sameDeadline
#print axioms MA.Sales47.reversedClock
#print axioms MA.Sales47.assuranceStillNeeded
#print axioms MA.Sales47.remainingBars
#print axioms MA.Sales47.substituteFirst
#print axioms MA.Sales47.quotaWhole
#print axioms MA.Sales47.missingQuota
#print axioms MA.Sales47.equalExpiry
#print axioms MA.Sales47.injuryOutlasts
#print axioms MA.Sales47.saleOutlasts
#print axioms MA.Sales47.futureShift
#print axioms MA.Sales47.extraTime
#print axioms MA.Sales47.coverTie
#print axioms MA.Sales47.costReversal
#print axioms MA.Sales47.resaleAdvantage
#print axioms MA.Sales47.oppositeSpread
#print axioms MA.Sales47.overlapCosts
#print axioms MA.Sales47.noticeGate
#print axioms MA.Sales47.preventable
#print axioms MA.Sales47.bothDisclaimers
#print axioms MA.Sales47.oralSplit
#print axioms MA.Sales47.noFacilitiesCure
#print axioms MA.Sales47.expressLock
#print axioms MA.Sales47.unstated
#print axioms MA.Sales47.ineffectiveNotice
#print axioms MA.Sales47.effortGate
#print axioms MA.Sales47.commissionCap
#print axioms MA.Sales47.smallShipment
#print axioms MA.Sales47.receiptSwitch
#print axioms MA.Sales47.independentRecovery
#print axioms MA.Sales47.coverDeduction
#print axioms MA.Sales47.specialTrust
#print axioms MA.Sales47.assumedRisk
