import Std
namespace MA.Policy43

/- Test fixed policy clauses and documented exceptions. Amounts in whole
   dollars unless scaled; no assumption that policy limits equal damages. -/

def fireGate (existing added fair years : Nat) := existing+added ≤ fair ∧ years ≤ 7
--@ 38898 38899 | 自住住宅被要求续保的金额上界同时受未清抵押额与公平价值扣原有保险额限制 | 假设明知与要求续保，本次替换保单不计入并存保单，期限整年，非自愿投保或§96A情形
theorem compulsoryRenewal (existing added fair mortgage years : Nat) (h : existing ≤ fair) :
    (fireGate existing added fair years ∧ added ≤ mortgage) ↔
    added ≤ min (fair-existing) mortgage ∧ years ≤ 7 := by
  unfold fireGate; omega

--@ 38898 38902 | 失用保险免除§95价值限制不等于一并拿掉该条七年期限 | 仅检验豁免的文字范围，假设该条其余要件适用
theorem valueOnly (e a fair years : Nat) :
    (years ≤ 7 ∧ ¬fireGate e a fair years) ↔ years ≤ 7 ∧ fair < e+a := by
  unfold fireGate; omega

--@ 38898 38901 | 签发时未超公平价值，建筑物全毁时仍可能须退超额保费并付息 | 一张火险、建筑价值下跌、无其他保险，损失时实际价值独立输入，不含失用保险
theorem laterOverInsurance (face issued lost : Nat) :
    (fireGate 0 face issued 1 ∧ lost < face) ↔ face ≤ issued ∧ lost < face := by
  simp [fireGate]

--@ 38901 38258 38259 | 两公司六四联合保单按保费份额退还整年6%利息及超额保费，两份合计等于全额年息后应退 | 同一连续承保期恰一年、超额保费总额以500美元倍数，无舍入
theorem refundShares (k : Nat) :
    300*k + 18*k + (200*k + 12*k) = 530*k ∧ 100*(530*k) = 106*(500*k) := by omega

def mortgagePaid (available senior junior : Nat) :=
  min senior available + min junior (available-senior)
def cityPaid (due certified : Nat) := min due certified

--@ 38903 38904 | 市镇优先款与两顺位抵押权人合计受偿额等于赔款及三项债权和二者较小值 | §97A适用，证明载有损失日已欠并计息的法定债款、无联邦优先，保单涵盖两项抵押且权利已证明
theorem priorities (due liens senior junior : Nat) :
    cityPaid due liens + mortgagePaid (due-cityPaid due liens) senior junior =
    min due (liens+senior+junior) := by unfold cityPaid mortgagePaid; omega

--@ 38903 38904 | 次顺位抵押权人获正额的充要条件为债权为正且赔款严格超过市镇及首位债权总额 | 同一保单，均为合格权利，不处理联邦优先与额外利息
theorem juniorPositive (due town senior junior : Nat) :
    0 < min junior (due-cityPaid due town-senior) ↔
    0 < junior ∧ town+senior < due := by unfold cityPaid; omega

def lienGate (loss units : Nat) (occupies domicile : Prop) :=
  loss ≥ 5000 ∧ ¬(occupies ∧ units ≤ 4 ∧ domicile)
def printedGate (loss units : Nat) (occupies : Prop) :=
  loss ≥ 5000 ∧ ¬(occupies ∧ units ≤ 4)

--@ 38904 38906 | 市镇留置权证明的§97A条件与§99第十四款打印文字有差集，恰为满5000美元、自住四户以下但非住所 | 一户以上住宅，自住与法律住所分别输入；仅比较条件，未断言二者事实可分或条款冲突
theorem domicileText (loss units : Nat) (occupies domicile : Prop) :
    (lienGate loss units occupies domicile ∧ ¬printedGate loss units occupies) ↔
    loss ≥ 5000 ∧ occupies ∧ units ≤ 4 ∧ ¬domicile := by
  unfold lienGate printedGate; grind

def vacancy (units days : Nat) := days > (if units ≤ 3 then 60 else 30)
--@ 38904 38905 38906 | 自住且设住所的四户住宅可在两项小住宅例外内，却不属三户以下的60日空置档 | 比较保险标的分类而非假定同时自住空置，单元与户数一致，未以书面修改空置条款
theorem fourUnits (units : Nat) :
    (units ≤ 4 ∧ ¬lienGate 5000 units True True ∧ vacancy units 31) ↔ units=4 := by
  simp [lienGate,vacancy]; split <;> omega

--@ 38906 | 三户及四户住宅的空置档只在第31至60个连续整日之间给出不同结果 | 仅标准条款、无补充书面约定，不判实际空置
theorem vacancyDifference (days : Nat) :
    (vacancy 4 days ∧ ¬vacancy 3 days) ↔ 31 ≤ days ∧ days ≤ 60 := by
  simp [vacancy]; omega

--@ 38905 | 增保额首次触发超过25%重填申请的最少整美元为原额四分之一向下取整加一 | 原有保额为正，不变更投保人或抵押权人，排除小自住等豁免
theorem newApplication (old extra : Nat) :
    125*old < 100*(old+extra) ↔ old/4+1 ≤ extra := by omega

--@ 38908 38903 | 市值恰等全部抵押未触发§99B不足值禁线，但低于抵押总额的赔款仍不能覆盖次位权利 | §99B(c)替代损失条款，按签发时未变权利，无市镇先偿，赔款已定；不推定批准
theorem valueNoAssurance (senior junior due : Nat) (h : due < senior+junior) (k : 0 < junior) :
    ¬ senior+junior < senior+junior ∧ min junior (due-senior) < junior := by omega

def cancelEarliest (owner bank : Nat) (nonpayment : Bool) :=
  max (owner + (if nonpayment then 10 else 5)) (bank+20)
--@ 38906 | 保险人欠费解约相较一般解约须延后生效的精确条件是抵押权人先收通知超过十日 | 保单向抵押权人给付，均有有效法定理由及书面通知，无生效前补缴，比较最早时点
theorem noticeDominance (owner bank : Nat) :
    cancelEarliest owner bank false < cancelEarliest owner bank true ↔ bank+10 < owner := by
  simp [cancelEarliest]; omega

--@ 38906 38904 | 损失额与应付额相同且无危险建筑条件时，1000至4999美元需十日前通知但未到留置证明门槛 | 非自住建筑，标准第十五款，其他停付事由另判
theorem buildingBand (amount : Nat) :
    (1000 ≤ amount ∧ ¬lienGate amount 5 False False) ↔
    1000 ≤ amount ∧ amount < 5000 := by simp [lienGate]

--@ 38906 | 两间出租单元须分别适用750美元搬迁上限，混池会高估可付额 | 无其他保单受益，输入合格实际搬迁成本，一间超额另一间未满，限火灾搬迁
theorem noPooling (a b : Nat) (ha : a > 750) (hb : b < 750) :
    min a 750 + min b 750 < min (a+b) 1500 := by omega

def claimOrigin (notice sent statement : Nat) (gotNotice timelyDemand : Bool) :=
  if timelyDemand then statement else if gotNotice then notice else sent
--@ 38257 38906 | 无立即书面索证要求时，及时火灾地点通知或双缺时派员可分别起算30日支付期 | 标准火单，无其他障碍，未走重建修复；两个情形分别检验且公司确已派员
theorem substitutedStart (n s proof : Nat) :
    claimOrigin n s proof true false + 30 < claimOrigin n s proof false false + 30 ↔ n < s := by
  simp [claimOrigin]

--@ 38257 38906 | 及时索证后收到宣誓书，拟重建通知与赔付替换期限之间恰有15日差 | 已按要求立即提交、送达与提交同日，直接给付或替换与通知为备选
theorem repairClock (n s proof today : Nat) (given : Bool) :
    let start := claimOrigin n s proof given true
    (start+15 < today ∧ today ≤ start+30) ↔ proof+16 ≤ today ∧ today ≤ proof+30 := by
  simp [claimOrigin]; omega

--@ 38906 | 两年期限内已提交定损时，裁决或明示放弃后至少90日的保障从何时开始延长通常期限 | 两周年日以日序输入，排除禁诉、程序终结等再起诉例外；仅比较期限下界
theorem suitFloor (anniversary award : Nat) :
    anniversary < max anniversary (award+90) ↔ anniversary < award+90 := by omega


/- Fire-policy reference. Model only stated clocks, not invented due
   dates for unstated events such as submission of the insured's slate. -/
def selection (demand names chosen : Nat) :=
  demand ≤ names ∧ names ≤ demand+10 ∧ names ≤ chosen ∧ chosen ≤ names+10
--@ 38245 38906 | 收到书面定损请求后保险人交三人名单再由被保险人选一，所有可能完成日恰为0至20日 | 标准保单、双方收件当日计入同一日轴，本分支不控制反向名单日期
theorem firstSlate (d c : Nat) :
    (∃ n, selection d n c) ↔ d ≤ c ∧ c ≤ d+20 := by
  constructor
  · rintro ⟨n,h⟩; unfold selection at h; omega
  · intro h; exact ⟨min c (d+10),by unfold selection; omega⟩

--@ 38245 | 被保险人交反向名单若无另定期限，前述两个十日钟不能推出第二人选定日的统一上界 | 仅所读条文的显式时间约束，不推定可无限拖延或排除合理时间义务
theorem otherSlateUnbounded (d budget : Nat) :
    ∃ names chosen, selection d d d ∧ d ≤ names ∧ names ≤ chosen ∧
      chosen ≤ names+10 ∧ d+budget < chosen := by
  exact ⟨d+budget,d+budget+1,by unfold selection; omega⟩

--@ 38245 38248 | 假设两套名单当日交付且第三人于次人选定后第十日获选，首次听证最迟请求后30日 | 第三人及时由二人选定，不将向监管人申请等同当日任命，不含替补
theorem promptHearing (d a b third first : Nat)
    (ha : selection d d a) (hb : selection d d b)
    (hc : third = max a b+10) (hd : first ≤ third+10) : first ≤ d+30 := by
  unfold selection at *; omega

--@ 38248 | 无全体同意时三次听证最后一天不得超过第三评议人选定后第24日 | 第一次十天、两次间隔各七天，未对裁决日作推断
theorem thirdSession (origin a b c : Nat) (h : a ≤ origin+10) (k : b ≤ a+7) (m : c ≤ b+7) :
    c ≤ origin+24 := by omega

def candidate (qualified priorPartyNomination recentService consent : Prop) :=
  qualified ∧ ¬priorPartyNomination ∧ (recentService → consent)
--@ 38246 38247 | 替补申请所列三人即使均具普通资格且同意排除近期任职障碍，仍不能列入原双方提过者 | 不适用替换监管人所任第三人或共同协议补缺，合格含本州居民无利害且愿任
theorem formerNominee (consented : Prop) :
    ¬candidate True True True consented ∧ (candidate True False True consented ↔ consented) := by
  simp [candidate]

--@ 38245 38246 38247 | 双方初始提名名单互不重复且替补须列三位不同新人时，共至少九名人选 | 假设初始两组三名均不同，替补不属免列名情形，候选总池内无其他限制
theorem poolSize (pool : Nat) :
    3 ≤ pool-(3+3) ↔ 9 ≤ pool := by omega

def majorityAward (votes : Nat) (written : Prop) := 3 < 2*votes ∧ written
def valuationResult (defense : Prop) (cash : Nat) : Prop × Nat := (defense,cash)
--@ 38252 38256 38253 | 实际现金价值保险下书面多数可确定有争议的健全价值，未因此消灭保险人的法律抗辩 | 减费或共保条款，损失无争议，三人且非双方书面转章251程序
theorem soundValue (votes cash proposed : Nat) (defense : Prop) :
    (majorityAward votes True ∧ (valuationResult defense cash).2 = proposed ∧
      (valuationResult defense cash).1) ↔ votes ≥ 2 ∧ cash = proposed ∧ defense := by
  simp [majorityAward,valuationResult]; grind

--@ 38249 38250 | 已制两份裁决书并依通常方式分送时，费用复核十日期限取决于公布而非签字日 | 未采用其他合法公布方式，送达同日，非未裁决情形
theorem publicationMatters (signed published : Nat) (h : signed < published) :
    ∃ petition, signed+10 < petition ∧ published ≤ petition ∧ petition ≤ published+10 :=
  ⟨published+10,by omega⟩

def releaseGate (publication paid : Nat) (waived petition resolved : Prop) :=
  (waived ∨ publication+10 ≤ paid) ∧ (petition → resolved)
--@ 38250 38251 | 书面放弃可排除十日等待，但若已有费用复核申请仍须等决定通知 | 有裁决且相对方有效申请，决定通知未发，不论标准赔款时钟是否已届
theorem waiverNotReview (pub pay : Nat) :
    releaseGate pub pay True False False ∧ ¬releaseGate pub pay True True False := by
  simp [releaseGate]

--@ 38251 38906 | 强行同时适用30日赔付上界与公布后10日下界时，有解恰要求公布不晚于声明后20日 | 仅检验两个文字时钟，§101C另称60日，保留引用差异；无放弃或复核，不判法律优先与停钟
theorem simultaneousClocks (statement pub : Nat) :
    (∃ pay, releaseGate pub pay False False False ∧ pay ≤ statement+30) ↔
    pub ≤ statement+20 := by
  constructor
  · rintro ⟨pay,h,k⟩; simp [releaseGate] at h; omega
  · intro h; exact ⟨pub+10,by simp [releaseGate],by omega⟩

--@ 38251 38906 | 将§101C对60日的提及假设为备选期限而非改写标准表，公布日21至50日有不同可行性 | 反事实文字一致性诊断，不将60日认定为有效期限，忽略放弃及复核
theorem referenceBand (s p : Nat) :
    (¬ (∃ pay, releaseGate p pay False False False ∧ pay ≤ s+30) ∧ p+10 ≤ s+60) ↔
    s+21 ≤ p ∧ p ≤ s+50 := by
  rw [simultaneousClocks]; omega

--@ 38250 38251 | 被保险人胜诉时保险人向第三评议人付全费、向受保人付净额，其总支出仅增加半费 | 裁决足以扣费，费用以二倍半费表示，无其他费用和利息
theorem netAward (gross halfFee : Nat) (h : halfFee ≤ gross) :
    gross-halfFee + 2*halfFee = gross + halfFee := by omega

--@ 38255 38250 | 接管中的保险公司无裁决时承担全额第三人费用，优先支付后损失债权所剩资金会减少 | 仅费用与一笔损失两债权，无和解扣减、无其他优先权，资金不超损失额
theorem receiverQueue (available fee loss : Nat) (h : available ≤ loss) :
    min available fee + min loss (available-fee) = available := by omega

def willfulRefusal (s100 s100a s101d deliberate : Prop) :=
  deliberate ∧ (s100 ∨ s100a ∨ s101d)
--@ 38254 38245 38246 38252 | 故意拒绝参与独立价值评定即使没有损失额争议或替补申请，仍落入列举拒绝范围 | 有权代表保险人且依法负担该义务，区分故意与迟延
theorem valuationOnly (refusal willful : Prop) :
    willfulRefusal False False refusal willful ↔ refusal ∧ willful := by
  unfold willfulRefusal; grind

def filingGate (age : Nat) (earlyApproval objection : Prop) :=
  (age ≥ 30 ∨ earlyApproval) ∧ ¬objection
--@ 38258 38260 | 火险与放射性污染联合保单的表式提前签发均须提前书准，且不能绕过时限内书面异议 | 同类两家以上、其他条件满足，尚不足30日，排除法院改判
theorem earlyForm (age : Nat) (h : age < 30) (approved blocked : Prop) :
    filingGate age approved blocked ↔ approved ∧ ¬blocked := by
  simp [filingGate,Nat.not_le.mpr h]

--@ 38258 38259 38245 | 组合火单向任一公司提交书面定损请求即触发共同义务，直接送达较晚者不得另起十日 | 两家、通知到位且申请有效，按最早日期，反向名单另议
theorem jointReceipt (a b answer : Nat) :
    answer ≤ min a b+10 ↔ answer ≤ a+10 ∧ answer ≤ b+10 := by omega

def binds (flood : Bool) (issuer facility : Prop) := if flood then issuer else facility
--@ 38261 38262 | 洪灾协会名义保单与犯罪保险项目的指定送达路径只在恰好送达一种主体时分离 | 发行公司与核准机构相异，均已符合各自项目条件，仅比较指定路径
theorem differentRecipients (issuer facility : Prop) :
    ¬(binds true issuer facility ↔ binds false issuer facility) ↔
      (issuer ∧ ¬facility) ∨ (facility ∧ ¬issuer) := by
  simp [binds]; grind


def mayOmit (loss deductible : Nat) : Prop := loss - deductible < 1500
--@ 38328 9125 | 选300与通常500免赔额使可不指派估损的判断分离，整美元毛损恰为1800至1999 | 同一车险事故、无玻璃或替换车辆特别免赔，排除其他例外；可免并非必须免
theorem switch (loss : Nat) : (mayOmit loss 500 ∧ ¬mayOmit loss 300) ↔
    1800 ≤ loss ∧ loss < 2000 := by unfold mayOmit; omega

--@ 9125 | 普通指派与送交估损在两段工作日期限内有解恰为七工作日以内 | 同一工作日日历、无干预、非当场要求、无免派，允许当日完成
theorem delivery (c sent : Nat) :
    (∃ d, c ≤ d ∧ d ≤ c+2 ∧ d ≤ sent ∧ sent ≤ d+5) ↔
    c ≤ sent ∧ sent ≤ c+7 := by
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _;exact ⟨min sent (c+2), by omega⟩

--@ 9125 | 恰等实际现金值的修复加残值满足严格全损线 | 已另具有效执照并亲检估价，全损为选择
theorem totalLoss (r v : Nat) (h : r ≤ v) :
    ¬(v < r+(v-r)) ∧ v < r+(v-r+1) := by omega

def audit (h l x y : Nat) := 3*h ≤ 4*x ∧ l ≤ 4*y
--@ 38328 | 分档复检最少件数为高档四分之三、低档四分之一各自向上取整之和 | 维修估价严格大于4000为高档，其余为低档，按各档件数
theorem separate (h l n : Nat) :
    (∃ x y, audit h l x y ∧ x ≤ h ∧ y ≤ l ∧ x+y ≤ n) ↔
      (3*h+3)/4 + (l+3)/4 ≤ n := by
  unfold audit
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _;exact ⟨(3*h+3)/4,(l+3)/4,by omega⟩

--@ 38328 | 一件4000与一件4001混合复检一件达到加权总数但无法同时满足分档 | 整美元、两件均属复检母体
theorem pooled (x y : Nat) (h : x+y=1) : 3+1 ≤ 4*(x+y) ∧ ¬audit 1 1 x y := by
  unfold audit;omega

--@ 38328 9125 | 行业直付方案生效与个别采用时钟可并行，最早实施由两种日期的较晚者决定 | 外部211 CMR 123.04(2)，假设提前获批，采用通知在获批后，分别按提交和采用通知起算
theorem industry (filed notice start : Nat) :
    (∃ effective, filed+60 ≤ effective ∧ effective ≤ start ∧ notice+14 ≤ start) ↔
    max (filed+60) (notice+14) ≤ start := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨filed+60,by omega⟩

--@ 38328 9125 | 采用通知距提交46日以内时按60日生效可当日实施，无须机械相加到74日 | 外部211 CMR 123.04(2)，同一获批行业方案且通知有效，忽略其他障碍
theorem overlap (lag : Nat) : max 60 (lag+14)=60 ↔ lag ≤ 46 := by omega

--@ 38328 9125 | 即使取得修车店数量豁免，缺少质量保证仍使两项合取检验失败 | 外部211 CMR 123.06，已获有效特定数量豁免，使用名单店且其余要件满足
theorem warranty (shops : Nat) (waiver guarantee : Prop) (w : waiver) :
    ((5 ≤ shops ∨ waiver) ∧ guarantee) ↔ guarantee := by simp [w]


--@ 9123 9125 | 以受督月数达三个月为例，尚未满十八的申请人无法靠延长实习补足年龄条件 | 一般执照申请年龄及实习子项，实际获证及全损查勘资格另审
theorem trainee (age months extra : Nat) (h : 3 ≤ months) :
    ¬ (18 ≤ age ∧ 3 ≤ months+extra) ↔ age < 18 := by omega



end MA.Policy43
#print axioms MA.Policy43.compulsoryRenewal
#print axioms MA.Policy43.valueOnly
#print axioms MA.Policy43.laterOverInsurance
#print axioms MA.Policy43.refundShares
#print axioms MA.Policy43.priorities
#print axioms MA.Policy43.juniorPositive
#print axioms MA.Policy43.domicileText
#print axioms MA.Policy43.fourUnits
#print axioms MA.Policy43.vacancyDifference
#print axioms MA.Policy43.newApplication
#print axioms MA.Policy43.valueNoAssurance
#print axioms MA.Policy43.noticeDominance
#print axioms MA.Policy43.buildingBand
#print axioms MA.Policy43.noPooling
#print axioms MA.Policy43.substitutedStart
#print axioms MA.Policy43.repairClock
#print axioms MA.Policy43.suitFloor
#print axioms MA.Policy43.firstSlate
#print axioms MA.Policy43.otherSlateUnbounded
#print axioms MA.Policy43.promptHearing
#print axioms MA.Policy43.thirdSession
#print axioms MA.Policy43.formerNominee
#print axioms MA.Policy43.poolSize
#print axioms MA.Policy43.soundValue
#print axioms MA.Policy43.publicationMatters
#print axioms MA.Policy43.waiverNotReview
#print axioms MA.Policy43.simultaneousClocks
#print axioms MA.Policy43.referenceBand
#print axioms MA.Policy43.netAward
#print axioms MA.Policy43.receiverQueue
#print axioms MA.Policy43.valuationOnly
#print axioms MA.Policy43.earlyForm
#print axioms MA.Policy43.jointReceipt
#print axioms MA.Policy43.differentRecipients
#print axioms MA.Policy43.switch
#print axioms MA.Policy43.delivery
#print axioms MA.Policy43.totalLoss
#print axioms MA.Policy43.separate
#print axioms MA.Policy43.pooled
#print axioms MA.Policy43.industry
#print axioms MA.Policy43.overlap
#print axioms MA.Policy43.warranty
#print axioms MA.Policy43.trainee
