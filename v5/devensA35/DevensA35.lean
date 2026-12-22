import Std
namespace MA.DevensA35

inductive Authority where | act | reuse | bylaw | regulation | reserved deriving DecidableEq
def prevails (specified act plan localLaw : Bool) : Authority :=
  if specified then .reserved else if act then .act else if plan then .reuse
  else if localLaw then .bylaw else .regulation
-- https://devensec.com/rules-regs/decregs101.html
--% m974-0 | 974 CMR 1.01 Precedence | 冲突时复用计划可以压过地方细则和规章，但遇特别顺序需保留 | 输入指同一冲突内各层实际适用，未判断内容
theorem planPriority (special act : Bool) :
    prevails special act true true = .reuse ↔ special = false ∧ act = false := by
  cases special <;> cases act <;> decide

def accessory (useArea principal : Nat) (same : Bool) : Prop :=
  same ∧ 2*useArea < principal
-- https://devensec.com/rules-regs/decregs102.html
--% m974-1 | 974 CMR 1.02 Accessory Use | 把两用途总面积误作分母会把主用途一半至不足全额计为附属 | 同一地块，比较主用途面积读法，未指定替代比例
theorem denominator (a p : Nat) :
    (accessory a (p+a) true ∧ ¬accessory a p true) ↔ p ≤ 2*a ∧ a < p := by
  simp [accessory]; omega

def titleGate (consent beforeTransfer mass newUser : Bool) : Prop :=
  consent ∧ (beforeTransfer → (mass ∨ (mass ∧ newUser)))
-- https://devensec.com/rules-regs/decregs103.html
--% m974-2 | 974 CMR 1.03 Submission | 转让前所有人同意仍不能使新使用人单独提交满足本款 | Mass Development 尚未转让，联署或其单署，仅两主体
theorem transfer (m u : Bool) : titleGate true true m u ↔ m := by
  cases m <;> cases u <;> simp [titleGate]

def adjust (shift drive : Nat) (safety obstacle : Bool) : Prop :=
  shift < 8 ∧ drive ≤ 3 ∧ (safety ∨ obstacle)
-- https://devensec.com/rules-regs/decregs104.html
--% m974-3 | 974 CMR 1.04(1)(d) | 改善视距的入口调三英尺仍在例内，建筑移八英尺却不在对应例内 | 已批场地图，两项调整分别按整英尺比较，仅例示，主任仍须判断
theorem exampleEdges (n : Nat) :
    (adjust n 3 true false ∧ ¬adjust (n+1) 3 true false) ↔ n = 7 := by
  simp [adjust]; omega

def ordinaryWaiver (requested replied doc : Nat) : Prop := requested < doc ∧ replied < doc
def designWaiver (requested expiry : Nat) : Prop := requested < expiry
-- https://devensec.com/rules-regs/decregs103.html
--% m974-2 | 974 CMR 1.03 Waivers | 在完整性认定期限当天申请普通材料豁免已迟，设计标准豁免若审查期限未至仍满足本项时间要求 | 书面随申请或补件，主任与 DEC 各自裁量，不判断能否补交
theorem waiverTiming (doc reply expiry : Nat) :
    (¬ordinaryWaiver doc reply doc ∧ designWaiver doc expiry) ↔ doc < expiry := by
  simp [ordinaryWaiver,designWaiver]

def publicHearing (levelTwo : Bool) : Prop := levelTwo
def ordinaryVotes (yes : Nat) := 2*yes > 7
-- https://devensec.com/rules-regs/decregs105.html
--% m974-4 | 974 CMR 1.05 Voting Process | 恰七位委员出席时，普通过半不够复议，复议票够仍不够修规 | 仅法定人数七位且普通事项无特别规定，投票数非最终许可
theorem quorum (n : Nat) (h : n ≤ 7) :
    ((ordinaryVotes n ∧ n < 7) ↔ 4 ≤ n ∧ n ≤ 6) ∧ (n ≥ 7 → n < 8) := by
  unfold ordinaryVotes; omega

def deemed (elapsed : Nat) (timelyDoc : Bool) : Prop := elapsed > 14 ∧ ¬timelyDoc
-- https://devensec.com/rules-regs/decregs105.html
--% m974-4 | 974 CMR 1.05 DOC | 无及时 DOC 时视为完整不等于已实际签发，期限起算仍缺日期 | 二级末次会后，自然日，工作日届满，无外部暂停，未推定批准
theorem deemedOnly (elapsed : Nat) (h : elapsed > 14) :
    deemed elapsed false ∧ ¬deemed elapsed true := by simp [deemed,h]

def engraved (installed published : Nat) : Prop := 4*published ≥ installed
-- https://devensec.com/rules-regs/decregs106.html
--% m974-5 | 974 CMR 1.06 Monumentation (d) | 按最低比例理解，余一至三座也要多公布一组，不可向下取整 | 新界标，公布对应坐标和高程，未判选点分布
theorem remainder (n r p : Nat) (hr : 1 ≤ r) (ht : r < 4) :
    engraved (4*n+r) p ↔ n < p := by unfold engraved; omega

def docAllowed (paid total : Nat) : Prop := 4*paid ≥ 3*total
-- https://devensec.com/rules-regs/decregs107.html
--% m974-6 | 974 CMR 1.07 Unified Permit Fees (c) + 1.05 | 费用未足时主任不能发 DOC，但逾期视为完整按字面仍可能发生 | 普通非市政项目，最终会已开且未暂停，仅并读两个条件
theorem feeClock (total paid d : Nat) (h : 4*paid < 3*total) (hd : d > 14) :
    ¬docAllowed paid total ∧ deemed d false ∧ paid < total := by
  simp [docAllowed,deemed]; omega

-- Table 1 and Table 2 amounts were separately checked in the original HTML.
def firstFee (thousands : Nat) := 1300 + 13 * (thousands - 100)
def secondFee (thousands : Nat) := 13000 + 11 * (thousands - 1000)
-- https://devensec.com/rules-regs/decregs107.html
--% m974-6 | 974 CMR 1.07 Table 1 原网页 | 一百万美元同时落在两档，表列计算却相同，下一十万美元档增一千一百 | 仅已取整金额的表内基费与增量，未算地块及其他费用
theorem millionOverlap :
    firstFee 1000 = secondFee 1000 ∧ firstFee 1000 = 13000 ∧
    secondFee 1100 = firstFee 1000 + 1100 := by decide

def lowElectrical (value : Nat) : Prop := value < 50000
def middleElectrical (value : Nat) : Prop := 50001 ≤ value ∧ value ≤ 100000
-- https://devensec.com/rules-regs/decregs107.html
--% m974-6 | 974 CMR 1.07 Table 2 原网页 | 工业商业机构电工项目的两个金额行之间，五万美元整数点恰好落空 | 仅单项许可普通电工金额行，between 取含两端，不推断应付额或免收
theorem electricGap (v : Nat) (h : v ≤ 100000) :
    (¬lowElectrical v ∧ ¬middleElectrical v) ↔ v = 50000 := by
  unfold lowElectrical middleElectrical; omega

def voteLimit (doc : Nat) (variance : Bool) : Nat :=
  doc + max (max 75 63) (if variance then 90 else 0)
-- https://devensec.com/rules-regs/decregs108.html
--% m974-7 | 974 CMR 1.08 Table 3 | 同份场地加湿地申请增列变通后，新增十五天投票区间 | 无延期，截止日工作日，同一 DOC，二级最终投票
theorem longest (d v : Nat) :
    (voteLimit d false < v ∧ v ≤ voteLimit d true) ↔ d+76 ≤ v ∧ v ≤ d+90 := by
  simp [voteLimit]; omega

def requestTime (received expires : Nat) (written explains : Bool) : Prop :=
  written ∧ explains ∧ received < expires
-- https://devensec.com/rules-regs/decregs109.html
--% m974-8 | 974 CMR 1.09 Extensions | 请求在原届满日收到仅在诉讼暂停实际顺延时才满足提前收到 | 假设书面说明齐全，按已算明的顺延天数，批准仍有裁量
theorem suspension (deadline delay : Nat) :
    requestTime deadline (deadline+delay) true true ↔ delay > 0 := by simp [requestTime]

def listedUpdate (building area lot : Nat) : Prop := building > 800 ∨ 10*area ≥ lot
-- https://devensec.com/rules-regs/decregs110.html
--% m974-9 | 974 CMR 1.10(b) | 从八百增至八百零一平方英尺只在原地表变更不足一成时改变两项触发结果 | 独立按附属建筑细项，假设无其他触发，不裁定一般新建筑条款，排除公共卫生
theorem ancillary (changed lot : Nat) :
    (listedUpdate 801 changed lot ∧ ¬listedUpdate 800 changed lot) ↔ 10*changed < lot := by
  unfold listedUpdate; omega

def varianceGate (isUse grounds : Bool) (votes varVote permitVote : Nat) : Prop :=
  ¬isUse ∧ grounds ∧ votes ≥ 7 ∧ varVote < permitVote
-- https://devensec.com/rules-regs/decregs111.html
--% m974-10 | 974 CMR 1.11 Variances | 票数足且具实质理由不能补救用途变通或未先单独表决 | 必须变通的申请，按先后事件编号，理由合取为输入，不推定已准
theorem varianceSequence (u : Bool) (n a b : Nat) (hn : n ≥ 7) :
    ¬varianceGate u true n a b ↔ u ∨ b ≤ a := by
  cases u <;> simp [varianceGate,hn]

def byRequest (sent vote : Nat) : Prop := vote ≤ sent + 45
def byReceipt (received vote : Nat) : Prop := vote ≤ received + 45
-- https://devensec.com/rules-regs/decregs112.html
--% m974-11 | 974 CMR 1.12(1)(b)–(c) + 1.08 Table 3 | 若请求日按发出日理解，则收到日起算独有的末段正好等于传递时差 | 书面合格请求已在三十天内收到，公开听证，未延期且届满是工作日
theorem reconsideration (sent received vote : Nat) (hs : sent ≤ received) :
    (byReceipt received vote ∧ ¬byRequest sent vote) ↔
      sent + 45 < vote ∧ vote - (sent+45) ≤ received - sent := by
  unfold byReceipt byRequest; omega

def permanentClear (building site : Bool) : Prop := building ∧ site
def tempSurety (site surety : Bool) : Prop := ¬site → surety
-- https://devensec.com/rules-regs/decregs113.html
--% m974-12 | 974 CMR 1.13 Certificates of Occupancy | 建筑已完但场地未完时，足额担保仅通过临时证前提，不能解除正式证障碍 | 现场工程与许可相关，临时发证仍由官员裁量
theorem occupancySplit (s : Bool) :
    (tempSurety false s ∧ ¬permanentClear true false) ↔ s := by simp [tempSurety,permanentClear]

def civilCeiling (daysA daysB : Nat) := 300*daysA + 300*daysB
-- https://devensec.com/rules-regs/decregs114.html
--% m974-13 | 974 CMR 1.14 Enforcement Powers (b) | 两项分别持续的违法若从同日开始，按共同日历日计会漏掉较短持续期的额度 | 两个独立违法，已进入可罚阶段，只算授权最高额
theorem separateOffenses (a b : Nat) :
    civilCeiling a b - 300 * max a b = 300 * min a b := by
  unfold civilCeiling; omega

def evidenceLand (consecutiveDays aggregateMonths : Nat) : Prop :=
  consecutiveDays ≥ 90 ∨ aggregateMonths ≥ 6
def terminated (voluntary intent : Bool) : Prop := voluntary ∧ intent
-- https://devensec.com/rules-regs/decregs115.html
--% m974-14 | 974 CMR 1.15 Abandonment (d) | 土地停用即使单次都不足九十日，年内总六个月仍可构成初步证据，非当然终止 | 土地用途，自愿停用，意图仍由事实判定，不换算月日
theorem rebuttable (d m : Nat) (h : d < 90) :
    (evidenceLand d m ∧ ¬terminated true false) ↔ m ≥ 6 := by
  simp [evidenceLand,terminated]; omega


def reconsiderFirst (count : Nat) (supermajority : Bool) : Prop :=
  count < 1 ∨ supermajority
-- https://devensec.com/rules-regs/decregs112.html
--% m974-11 | 974 CMR 1.12 Limit on Reconsideration | 首请之后的重复请求须另过超多数例外，不能以重新提交日期重置 | 同请愿人与同一份申请，仅次数条件，超多数认定另给
theorem repeatRequest (n : Nat) (v : Bool) :
    reconsiderFirst (n+1) v ↔ v := by simp [reconsiderFirst]

def hearingWindow (docsDelivered hearingClose : Nat) : Prop :=
  docsDelivered + 30 ≤ hearingClose
-- https://devensec.com/rules-regs/decregs105.html
--% m974-4 | 974 CMR 1.05 Town Comment Period | 若镇方在完整性认定后才收到材料，按认定日起三十天闭会可能过早 | 假设从送达起算并给足三十日，认定日为零，不涉及延长和假日
theorem townLag (lag : Nat) :
    ¬hearingWindow lag 30 ↔ lag > 0 := by unfold hearingWindow; omega

-- https://devensec.com/rules-regs/decregs201.html
--% m974-16 | 974 CMR 2.01 + 1.05, 1.08 | 二级分区申请若同日闭会并最终投票，镇方材料迟于第45天送达将无可行时间 | 完整性认定日为零，仅单项分区，假设三十日从镇收到起，未延期，无假日
theorem subdivisionWindow (lag : Nat) :
    (∃ v : Nat, hearingWindow lag v ∧ v ≤ 75) ↔ lag ≤ 45 := by
  simp only [hearingWindow]
  constructor
  · rintro ⟨x,h,g⟩; omega
  · intro h; exact ⟨75, by omega, by omega⟩

def signed (firstPage : Nat) (otherPages chairOrDesignee : Bool) : Prop :=
  firstPage ≥ 7 ∧ (otherPages → chairOrDesignee)
-- https://devensec.com/rules-regs/decregs202.html
--% m974-17 | 974 CMR 2.02 Endorsement | 达到普通表决多数未必达到二级签署门槛，七人签首页亦不补后页签名 | 二级最终图，多页且仅法定七人到会，票与签名分别输入
theorem signatures (n : Nat) (h : n ≤ 7) :
    (ordinaryVotes n ∧ ¬signed n true true ↔ n ≥ 4 ∧ n < 7) ∧
    ¬signed 7 true false := by
  simp [ordinaryVotes,signed]; omega

def offSite (inside capacity safety env : Bool) : Prop :=
  inside ∧ (capacity ∨ safety ∨ env)
-- https://devensec.com/rules-regs/decregs204.html
--% m974-19 | 974 CMR 2.04 Conditions (d) | 项目地界外不等于 Devens 以外，重大环境问题认定也不能跨过地域限制 | 三种问题均须 DEC 就分区引致的重大公共设施影响作认定，仅裁量条件
theorem outerBoundary (c s e : Bool) :
    ¬offSite false c s e ∧ offSite true false false true := by simp [offSite]

def consentRoute (owner allHolders noEffect entireOne allUnreleasedOne : Bool) : Prop :=
  (owner ∧ allHolders) ∨ noEffect ∨ entireOne ∨ allUnreleasedOne
def takesEffectGate (registered filedBoth verifiedBoth : Bool) : Prop :=
  if registered then verifiedBoth else filedBoth
-- https://devensec.com/rules-regs/decregs205.html
--% m974-20 | 974 CMR 2.05 Consent and Recordation | 全部未释放地块售予一人可打开无同意审批路径，仍不能替代土地法院核验 | 善意有偿且背书后受保护地块，按例外覆盖同意门槛读法，登记土地，两件均须核验
theorem grantee (verified : Bool) :
    consentRoute false false false false true ∧
    (¬takesEffectGate true true verified ↔ verified = false) := by
  cases verified <;> simp [consentRoute,takesEffectGate]

def retain (transferred accepted : Bool) : Prop := ¬(transferred ∧ accepted)
-- https://devensec.com/rules-regs/decregs206.html
--% m974-21 | 974 CMR 2.06 Conveyance (c)–(d) | 就拟移交道路而言，即使 DEC 已批工程且实际移交，MassDevelopment 未接受仍应保留权属 | 仅分析移交及接受两要件，未将批复等同接受，不裁民事物权
theorem retainTitle (accepted : Bool) :
    retain true accepted ↔ accepted = false := by cases accepted <;> simp [retain]

def easementWidth (left right : Nat) : Prop := left ≥ 10 ∧ right ≥ 10
-- https://devensec.com/rules-regs/decregs206.html
--% m974-21 | 974 CMR 2.06 Conveyance (a) | 总二十英尺不能替代中心线两侧各十英尺 | 拟供接受，道路以外且图上未示地役权，比较是否覆盖规定条带
theorem centerLine (l r : Nat) (h : l+r = 20) :
    easementWidth l r ↔ l = r := by unfold easementWidth; omega

def sidewalk (width : Nat) (safe approved : Bool) : Prop :=
  width ≥ 7 ∨ (safe ∧ approved ∧ width ≥ 5)
-- https://devensec.com/rules-regs/decregs207.html
--% m974-22 | 974 CMR 2.07 Highest Standard Sidewalks | 仅五或六整英尺时安全认定与准予减宽会改变结果 | 高人流，全段铺设，只检宽度，非缩短临街长度分支
theorem sidewalkBand (w : Nat) :
    (sidewalk w true true ∧ ¬sidewalk w true false) ↔ w = 5 ∨ w = 6 := by
  simp [sidewalk]; omega

def pavement (turn pavementRadius : Nat) : Prop := turn ≥ 35 ∧ pavementRadius ≥ 45
-- https://devensec.com/rules-regs/decregs207.html
--% m974-22 | 974 CMR 2.07(k),(l), Table 1 | 单看三十五英尺转弯半径无法证明环岛四十五英尺外侧铺装半径 | 获准的 Local Street 回车场，两个测量概念独立，表列按最低值读
theorem differentRadii (t p : Nat) (h : t ≥ 35) :
    ¬pavement t p ↔ p < 45 := by unfold pavement; omega

def crossings (ada state : Bool) (crosswalks treated : Nat) : Prop :=
  ada ∧ state ∧ treated = crosswalks
-- https://devensec.com/rules-regs/decregs209.html
--% m974-24 | 974 CMR 2.09 Appendix B Figures A, B notes | 缺一个过街点的触觉带仍未满足附注全部明列条件 | 仅图旁文字条件，计数指完成过渡和触觉带的不同点位，不推测外法是否也要求
theorem tactile (n : Nat) : ¬crossings true true (n+1) n := by simp [crossings]

inductive Review where | director | commission deriving DecidableEq
def hearingDuty (r : Review) : Prop := publicHearing (r == .commission)
def fullSite (r : Review) : Prop := r = .commission
-- https://devensec.com/rules-regs/decregs301.html
--% m974-25 | 974 CMR 3.01 + 1.03, 1.05 | 正式场地审批走二级，不能省掉公开听证 | 排除无需正式场地审批的小调整和一级开发图；只推听证必要性
theorem siteHearing (r : Review) (h : fullSite r) : hearingDuty r := by
  change r = .commission at h
  subst r; rfl

def areaTrigger (lot changed disturbed shared : Nat) (commonPlan : Bool) : Prop :=
  10*changed ≥ lot ∨ disturbed ≥ 43560 ∨ (commonPlan ∧ shared ≥ 43560)
-- https://devensec.com/rules-regs/decregs302.html
--% m974-26 | 974 CMR 3.02(1)(e) | 单项变更不足一成且扰动不足一英亩，共同计划达到一英亩仍触发审查 | 平方英尺，共同计划总面积指扰动总量，不与地表变化量混同
theorem smallSite (l a d s : Nat) (ha : 10*a < l) (hd : d < 43560) (c : Bool) :
    areaTrigger l a d s c ↔ c ∧ s ≥ 43560 := by
  simp [areaTrigger,Nat.not_le.mpr ha,Nat.not_le.mpr hd]

def follows104 (exclusive : Bool) (r : Review) : Prop :=
  exclusive → r = .director
-- https://devensec.com/rules-regs/decregs303.html
--% m974-27 | 974 CMR 3.03 Review + 3.01, 1.04 | 若将交叉引用理解成强制单一主任一级管辖，则与正式场地图的二级分派不可兼得 | 仅在同案单一层级排他解释下；若仅借用程序则此推论消失
theorem literalConflict (exclusive : Bool) :
    (∃ r, fullSite r ∧ follows104 exclusive r) ↔ exclusive = false := by
  cases exclusive <;> simp [fullSite,follows104]

def directApproval (complete wetlands notNeeded rest : Bool) : Prop :=
  complete ∧ (wetlands ∨ notNeeded) ∧ rest
-- https://devensec.com/rules-regs/decregs303.html
--% m974-27 | 974 CMR 3.03 Review Criteria (c),(j) | 无需湿地命令须有明确认定，单凭无命令不能得出满足或不满足 | 其他标准均满足，未判附条件批准
theorem wetlandsFinding (n : Bool) :
    directApproval true false n true ↔ n := by simp [directApproval]

def handicap (total marked : Nat) : Prop :=
  if total ≤ 500 then marked ≥ 6 ∧ 100*marked ≥ 2*total
  else marked ≥ 10 ∧ 200*marked ≥ 3*total
-- https://devensec.com/rules-regs/decregs304.html
--% m974-28 | 974 CMR 3.04 Parking (a)c | 总数由五百升至五百零一，表列百分比下降但十位最低数仍然约束 | 仅规定车位数为 500 或 501，按至少比例，非初期实际施工数或州法最终要求
theorem rateKink (m : Nat) :
    (handicap 500 m ↔ m ≥ 10) ∧ (handicap 501 m ↔ m ≥ 10) := by
  simp [handicap]; omega

def frontLimit (required front : Nat) : Prop := 10*front ≤ required
-- https://devensec.com/rules-regs/decregs304.html
--% m974-28 | 974 CMR 3.04 Parking (a)a | 用实际增建量替代法定需求量作分母会多放行前排车位 | 非铁路工业贸易一百五十英尺例外，全部为允许类型，仅数量检验
theorem frontError (required built front : Nat) :
    (frontLimit built front ∧ ¬frontLimit required front) ↔
    required < 10*front ∧ 10*front ≤ built := by unfold frontLimit; omega

end MA.DevensA35
#print axioms MA.DevensA35.planPriority
#print axioms MA.DevensA35.denominator
#print axioms MA.DevensA35.transfer
#print axioms MA.DevensA35.exampleEdges
#print axioms MA.DevensA35.waiverTiming
#print axioms MA.DevensA35.quorum
#print axioms MA.DevensA35.deemedOnly
#print axioms MA.DevensA35.remainder
#print axioms MA.DevensA35.feeClock
#print axioms MA.DevensA35.millionOverlap
#print axioms MA.DevensA35.electricGap
#print axioms MA.DevensA35.longest
#print axioms MA.DevensA35.suspension
#print axioms MA.DevensA35.ancillary
#print axioms MA.DevensA35.varianceSequence
#print axioms MA.DevensA35.reconsideration
#print axioms MA.DevensA35.occupancySplit
#print axioms MA.DevensA35.separateOffenses
#print axioms MA.DevensA35.rebuttable
#print axioms MA.DevensA35.repeatRequest
#print axioms MA.DevensA35.townLag
#print axioms MA.DevensA35.subdivisionWindow
#print axioms MA.DevensA35.signatures
#print axioms MA.DevensA35.outerBoundary
#print axioms MA.DevensA35.grantee
#print axioms MA.DevensA35.retainTitle
#print axioms MA.DevensA35.centerLine
#print axioms MA.DevensA35.sidewalkBand
#print axioms MA.DevensA35.differentRadii
#print axioms MA.DevensA35.tactile
#print axioms MA.DevensA35.siteHearing
#print axioms MA.DevensA35.smallSite
#print axioms MA.DevensA35.literalConflict
#print axioms MA.DevensA35.wetlandsFinding
#print axioms MA.DevensA35.rateKink
#print axioms MA.DevensA35.frontError
