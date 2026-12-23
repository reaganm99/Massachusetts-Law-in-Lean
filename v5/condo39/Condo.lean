import Std
namespace MA.Condo39.Condo
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183A/Section9

/- Elapsed periods are integer indices after an independently established anchor.
   Amounts and floor areas use exact common units. No judicial determination is
   inferred from an economic or procedural gate. -/
def leaseGate (start submitted duration : Nat) : Prop :=
  start ≤ submitted ∧ submitted + 60 ≤ start + duration

--@ 39988 | 整年模型下租约原长六十年且提交时尚余六十年迫使同年起算提交 | §2 创建日严格晚于1993年4月6日并在租期内提交，假定周年对齐
theorem noSeasoning (x y : Nat) : leaseGate x y 60 ↔ x = y := by
  unfold leaseGate
  omega

--@ 39988 40000 | 依三估价路径放弃购买后谈判恰六十年续租满足续租年限，却不能保证推迟一年才提交的新项目也达标 | §8A(f)与§2比较两个独立情形，未断言续租要重提
theorem renewalVsFresh (x : Nat) :
    60 ≤ (60 : Nat) ∧ ¬leaseGate x (x + 1) 60 := by
  unfold leaseGate
  omega

def exactOffer (p q r price : Nat) := 3 * price = p + q + r

--@ 40000 | 三份独立估价中最高价增加三单位使精确平均报价增加一单位 | §8A(f) 期满前自愿报价，假设能整除
theorem appraisalRevision (a b c x y : Nat)
    (h : exactOffer a b c x) (k : exactOffer a b (c+3) y) :
    y = x + 1 := by
  unfold exactOffer at *
  omega

--@ 40000 | 租期终止使第三单元消失时剩余原份额二比三，按比例重分一万基点唯一为四千和六千 | §8A(d) 无其他单元，须另登记修正总契
theorem survivingShares (x y : Nat) (total : x+y=10000) (ratio : 3*x=2*y) :
    x=4000 ∧ y=6000 := by omega

inductive TitleMode where | deeds | registered
def routed (mode : TitleMode) (record file185 : Prop) : Prop :=
  match mode with
  | .deeds => record
  | .registered => file185

def subjectToSubdivision (buildingDivision : Prop) (otherwiseRegulated : Prop) :=
  ¬buildingDivision ∧ otherwiseRegulated

def masterSlice (m : TitleMode) (r f statement land : Prop) :=
  routed m r f ∧ statement ∧ land

--@ 39983 39984 39988 39999 | 建筑分户免分割管制的情形仍可因缺创建声明而不满足总契要件，即使已按登记土地路径提交 | §§15、16、2、8(a)(b) 仅取登记路径和两项内容，土地所有权项目，未推出登记效力
theorem divisionIsSeparate (r : Prop) :
    ¬subjectToSubdivision True True ∧ routed .registered r True ∧ ¬masterSlice .registered r True False True := by
  simp [masterSlice, routed, subjectToSubdivision]

def deedSlice (lease name leaseMark land address reference share : Prop) :=
  (lease → name ∧ leaseMark) ∧ (land ∨ address) ∧ reference ∧ share

def unitRealty (owned leased : Prop) := owned ∨ leased
def shareTravels (realty transfer : Prop) := realty ∧ transfer

--@ 39994 39996 40001 | 在租赁土地上已成立的单元转让中，地址与总契索引齐全但漏写共有份额，份额仍随单元走而契据列项不全 | §3、§5(b)(1)、§9(a)(b)(e) 假设转让有效，名称和租赁标示合规
theorem travelsDespiteOmission :
    shareTravels (unitRealty False True) True ∧ ¬deedSlice True True True False True True False := by
  simp [shareTravels, unitRealty, deedSlice]

--@ 40001 | 有充分土地描述且份额明列时，租赁项目的地址替代方案仍无法补救欠缺租赁标示 | §9 仅考察列出字段，名称合规
theorem postalAddressDoesNotCure (addr : Prop) :
    ¬deedSlice True True False True addr True True := by
  simp [deedSlice]

def commercial (house total : Nat) := 10 * house ≤ total
def roomsRequired (house total : Nat) (dwelling : Prop) :=
  ¬commercial house total ∨ dwelling

--@ 39990 39999 | 保持既有单户设计面积不变时，在商业界线增加非住宅面积不会恢复非居住单元房间数记载要求 | §21(b)(1)覆盖§8(d)，面积精确，无其他用途变化
theorem addOffices (h x : Nat) :
    ¬roomsRequired h (10*h+x) False ∧ roomsRequired h (10*h+x) True := by
  simp [roomsRequired, commercial]

--@ 39990 39999 | 面积恰在一成界线上把一单位办公室改为单户设计，会使另一个非居住单元重新需要房间数 | §21按面积判定，总面积正且有足够可转换面积
theorem convertedOffice (h : Nat) :
    ¬roomsRequired h (10*h) False ∧ roomsRequired (h+1) (10*h) False := by
  simp [roomsRequired, commercial]

def ordinaryRestoration (h area : Nat) (contrary : Prop) :=
  ¬(commercial h area ∧ contrary)
def partitionGate (loss value yes owners : Nat) :=
  value < 10*loss ∧ 4*yes < 3*owners
def buyoutGate (loss value yes owners cost funds : Nat) :=
  value < 10*loss ∧ 3*owners ≤ 4*yes ∧ value < 10*(cost-funds)
def improvementGate (value yes owners cost : Nat) :=
  3*owners ≤ 4*yes ∧ value < 10*cost

--@ 39985 | 同一灾损及时同意数不能同时跨过分割起诉与异议人申请购买的两条门槛 | §17(b)按120日届满同一截面、无后补一致，假定无商业章程改写
theorem incompatibleRoutes (l v y n c f : Nat) :
    ¬(partitionGate l v y n ∧ buyoutGate l v y n c f) := by
  unfold partitionGate buyoutGate
  omega

--@ 39985 | 超过灾损门槛且表决通过后，保险及其他可用资金每增加一单位，触发购买申请的最低整数重建成本亦提高一单位 | §17(b)(2) 只判异议人经济门槛，分母用灾前价值
theorem rebuildingMinimum (l v y n c f : Nat) (loss : v < 10*l)
    (pass : 3*n ≤ 4*y) :
    buyoutGate l v y n c f ↔ f + v / 10 + 1 ≤ c := by
  unfold buyoutGate
  omega

--@ 39985 39986 | 同价值及表决下若重建净超支达到购买申请门槛，则等额总成本改善也达到经济门槛 | §§17–18 假定同一异议人和相同估值，两个备选项目，排除§21改写
theorem grossImplication (l v y n c f : Nat) (h : buyoutGate l v y n c f) :
    improvementGate v y n c := by
  unfold buyoutGate improvementGate at *
  omega

--@ 39985 39986 | 三票对四户，价值一千，花费一百二十且可用资金二十时，改善通过而重建净超支正好一成未通过 | §17损失二百，§18改善不扣资金，均只判申请数值条件
theorem grossConverseFails :
    improvementGate 1000 3 4 120 ∧ ¬buyoutGate 200 1000 3 4 120 20 := by
  unfold improvementGate buyoutGate
  omega

--@ 39985 39990 | 商业边界上冲突章程可排除默认重建规则，即使损失和票数都达到默认分割门槛 | §21(a)(6) 仅假定对该特定条款有效豁免，不推断替代救济
theorem commercialDisplacement :
    partitionGate 20 100 2 4 ∧ ¬ordinaryRestoration 10 100 True ∧
    ordinaryRestoration 11 100 True := by
  simp [partitionGate, ordinaryRestoration, commercial]

def withdrawal (yes owners required : Nat) (recorded liens : Prop) :=
  3*owners ≤ 4*yes ∧ required ≤ yes ∧ recorded ∧ liens

--@ 39985 39987 | 普通移除达到基础票数必排除同票数下的及时同意不足 | §§17、19 两事项假设赞成人数相同，分割起诉和出售移除有别
theorem removalAndPartition (l v y n r : Nat) (a b : Prop)
    (h : withdrawal y n r a b) : ¬partitionGate l v y n := by
  unfold withdrawal partitionGate at *
  omega

def arbitrationPanel (owner organization pair : Nat) :=
  owner = 1 ∧ organization = 1 ∧ pair = 1

--@ 39980 39985 | 异议人跨过重建购买申请门槛且采用章程估价仲裁时，三人均由双方直接指定不符合组成 | §12(a)与§17，第三席必须由前二人选，不代替法院批准
theorem thirdSeat (x y : Nat) (all : x+y=3) :
    buyoutGate 20 100 3 4 15 1 ∧ ¬arbitrationPanel x y 0 ∧ x+y > 2 := by
  unfold buyoutGate arbitrationPanel
  omega

def maintenanceRules (work vouchers collection staff admin protection : Prop) :=
  work ∧ vouchers ∧ collection ∧ staff ∧ admin ∧ protection

--@ 39979 39985 | 小额灾损按维修规则走，正好一成也在内，已有维修方法却缺付款凭证核准方法仍未满足章程列项 | §§11(a)至(e)、17(a) 假定共有部位必须重建、无商业改写，其他列项齐
theorem bylawsGap (l v : Nat) (h : v=10*l) :
    10*l ≤ v ∧ ¬maintenanceRules True False True True True True := by
  simp [maintenanceRules, h]

def ownerCap (award funds pct : Nat) := pct * (award-funds)
def municipalLien (charge pct : Nat) := pct * charge

--@ 39981 39982 | 相同名义总额和份额下，先耗共同资金后的个人责任上限与按份市政留置额之差恰为该份额对应的已耗资金 | §13、14 两个独立债项，金额放大100倍，份额为整数百分数，非不动产税且排除两法例外
theorem assetPriority (claim fund share : Nat) (h : fund ≤ claim) :
    ownerCap claim fund share + share * fund = municipalLien claim share := by
  unfold ownerCap municipalLien
  rw [← Nat.mul_add, Nat.sub_add_cancel h]

--@ 39981 | 两户份额总计百分之百时，个人责任上限之和刚好覆盖耗尽共同资产后未偿余额 | §13 已耗尽，非共同地产直接执行，金额放大100倍
theorem combinedCaps (c f x y : Nat) (h : x+y=100) :
    ownerCap c f x + ownerCap c f y = 100*(c-f) := by
  unfold ownerCap
  rw [← Nat.add_mul, h]

noncomputable def individualDebt (h area : Nat) (waiver : Prop) (assessment : Nat) : Nat := by
  classical
  exact if commercial h area ∧ waiver then 0 else assessment

inductive Defense where | abandonment | nonuse | offset
def remainingBill (bill : Nat) : Defense → Nat
  | .abandonment | .nonuse | .offset => bill
noncomputable def debtWithLien (house area bill : Nat) (waiver : Prop) :=
  (individualDebt house area waiver bill, bill)

--@ 39990 39997 39998 | 商业项目章程免个人责任仍保有留置额，普通项目弃用不能复制这一效果 | §§6(b)、7、21(a)(2) 合法已评额足额留置、商业章程有效全免，未判断留置顺位
theorem liabilityNotLien (bill : Nat) (h : 0 < bill) :
    debtWithLien 10 100 bill True = (0,bill) ∧
    debtWithLien 11 100 bill True = (bill,bill) ∧
    remainingBill bill .nonuse = bill ∧ 0 ≠ bill := by
  simp [debtWithLien, individualDebt, commercial, remainingBill, Nat.ne_of_lt h]

def majorityOf (votes total : Nat) := total < 2*votes
def meteredVote (yes present : Nat) (notice purpose : Prop) :=
  majorityOf yes present ∧ notice ∧ purpose

--@ 39989 39997 | 六人出席四赞成可过按表收费的票数条件，却不够九人Plan E市议会行使购房权限的票数 | §§20、6(a) 分属两场表决，非波士顿、通知及专项目的满足，假定市议员九名
theorem attendanceDenominator :
    meteredVote 4 6 True True ∧ ¬majorityOf 4 9 := by
  simp [meteredVote, majorityOf]

def standstillEnd (received mailed : Nat) := min (received+24) (mailed+14)

--@ 39997 | 按十日上限及时寄明细，暂停执行终点与十四日签约截止重合 | §6(c) 书面请求，无已知三十日内拍卖，寄件即提供
theorem synchronized (r m : Nat) (h : m ≤ r+10) :
    standstillEnd r m = m+14 := by
  unfold standstillEnd
  omega

--@ 39997 | 逾十日寄明细时签约期终点比暂停执行期终点晚的天数正好等于寄件超期天数 | §6(c) 无三十日内拍卖通知，未决定违约后果
theorem lateMailGap (r m : Nat) (h : r+10 < m) :
    standstillEnd r m + (m-(r+10)) = m+14 ∧ standstillEnd r m < m+14 := by
  unfold standstillEnd
  omega

def protectedPriority (six fees : Nat) (bothNotices statement : Bool) :=
  six + if bothNotices && statement then fees else 0

--@ 39997 | 必需的两类通知或明细缺一，仍保留六个月合格费用，优先额较齐备情形恰少可计诉费 | §6(c) 适用的第一抵押权、1993后费用、无商业改写，排除其他顺位争议
theorem lostFeeComponent (s f : Nat) (n k : Bool) (h : n=false ∨ k=false) :
    protectedPriority s f n k = s ∧
    protectedPriority s f n k + f = protectedPriority s f true true := by
  rcases h with h|h <;> simp [protectedPriority, h]

--@ 39997 | 对同一期未付分摊款，租金追收的逾期门槛与六十日通知门槛之间有三十五天 | §6 仅计逾期日差，收租仍受第一抵押、特别通知、答复等约束
theorem rentWindow (d : Nat) :
    (25 ≤ d ∧ ¬60 ≤ d) ↔ ∃ k : Nat, k < 35 ∧ d = 25+k := by
  constructor
  · intro h
    exact ⟨d-25, by omega, by omega⟩
  · rintro ⟨k,h,e⟩
    omega

def initialOwnerDue (effective title : Nat) := max (effective+60) title

--@ 39995 | 晚于生效后六十日取得产权时，无另加六十日通知期 | §4(4) 初次姓名地址书面通知，非变更
theorem acquisitionDeadline (e t : Nat) (h : e+60 < t) :
    initialOwnerDue e t = t ∧ initialOwnerDue e t < t+60 := by
  unfold initialOwnerDue
  omega

def listOccupant (visitor : Prop) (days : Nat) := ¬(visitor ∧ days < 30)
def refusal (days : Nat) (biased : Prop) := days ≤ 30 ∧ ¬biased

--@ 39995 39980 | 三十日访客已超出免报范围，同为三十日的无歧视优先购买行使仍在期间 | §4(6)、§12(c) 独立时钟，假定有该章程条款及书面出售意向通知
theorem strictVisitorInclusiveRefusal :
    listOccupant True 30 ∧ refusal 30 False ∧ ¬refusal 30 True := by
  simp [listOccupant, refusal]

def reportOnTime (endDay completion available : Nat) :=
  completion ≤ endDay + 120 ∧ available ≤ completion + 30

--@ 39977 | 财年后第一百五十日才向全体开放报告且两个期限都合规，完成日必为第一百二十日 | §10(d) 普通项目，未改写期限
theorem forcedCompletion (e c : Nat) :
    reportOnTime e c (e+150) ↔ c=e+120 := by
  unfold reportOnTime
  omega

--@ 39977 | 即使财年后第一百五十日内已开放，提前完成仍可造成向业主开放超期 | §10(d) 完成日后另计三十日，非抵押权人请求
theorem earlyCompletionTrap (e : Nat) :
    e+140 ≤ e+150 ∧ ¬reportOnTime e (e+100) (e+140) := by
  unfold reportOnTime
  omega

def varyReview (yes total years : Nat) := 67*total ≤ 100*yes ∧ years ≤ 2

--@ 39977 | 恰三分之二权益可过撤回修改的多数门槛却不够修改审阅频率，且即使全票也不能延至三年 | §10(d)(m) 五十户以上、控制权已转交、年度表决、无商业覆盖
theorem supermajorityGap (x : Nat) (h : x>0) :
    majorityOf (2*x) (3*x) ∧ ¬varyReview (2*x) (3*x) 2 ∧ ¬varyReview x x 3 := by
  unfold majorityOf varyReview
  omega

def fiveSilence (dual : Prop) (objection : Nat) :=
  dual ∧ 60 < objection
def amendmentSilence (dual returnRequest everyone : Prop) (response objection : Nat) :=
  dual ∧ returnRequest ∧ everyone ∧ 60 < response ∧ 60 < objection

--@ 39996 39992 | 认证及普通邮件条件成立时，不反对但及时回应的抵押权人可满足§5的沉默条件，却不满足§23无回应且无反对读法 | §§5(b)、23 假定各自适用、双邮件含回执请求、全部一押已通知，回应非同意，分别考察
theorem responseDifference (d : Nat) (h : d≤60) :
    fiveSilence True 61 ∧ ¬amendmentSilence True True True d 61 := by
  simp [fiveSilence, amendmentSilence, h]

--@ 39996 39992 | 同日起算的修正同意推定数值及邮件条件蕴涵§5不反对门槛 | 不从§23直接推断§5实质同意，均为管理机关书面通知，日数为最早事件
theorem noticeProjection (a b c : Prop) (r o : Nat)
    (h : amendmentSilence a b c r o) : fiveSilence a o := by
  exact ⟨h.1,h.2.2.2.2⟩

def deemedEV (received denial : Nat) (reasonableDelay : Prop) :=
  received + 60 < denial ∧ ¬reasonableDelay

--@ 39978 39992 | 同日寄出但隔三日收到，寄后第六十二日出现回应及书面拒绝时，抵押权推定同意条件可满足而充电设备未默准 | §23与§10A(d) 两份不同申请，无合理补件延误，均在窗口过后回看
theorem mailingVsReceipt (m : Nat) :
    amendmentSilence True True True 62 62 ∧ ¬deemedEV (m+3) (m+62) False := by
  simp [amendmentSilence, deemedEV]

--@ 39978 | 收件第六十一日才书面拒绝时，合理补件导致延误恰能阻却此项默准 | §10A(d) 假定必须申请且无较早拒绝，未推定实际批准
theorem informationException (m : Nat) (reason : Prop) :
    deemedEV m (m+61) reason ↔ ¬reason := by
  simp [deemedEV]

def eVote (inPerson online quorum : Nat) (allowed : Prop) :=
  allowed ∧ quorum ≤ inPerson + online

--@ 39993 | 管理机关准许电子投票时，补足法定人数所需的最低不重复线上参与数为截断差 | §24(b)(c) 业主会均获通知及访问条件，保证参与，人数门槛外给
theorem quorumDeficit (n e q : Nat) :
    eVote n e q True ↔ q-n ≤ e := by
  simp only [eVote, true_and]
  omega

def retained (priorMisrepresentation : Prop) (work transfer : Nat) :=
  priorMisrepresentation ∨ work < transfer

--@ 39991 | 无先前虚假陈述，移交日不变时，将受保证施工从移交前移到移交后会改变开发人保留责任例外 | §22 止赎接管，对同类有保证施工，只看明列保留项，不推断其他免责
theorem transitionRisk (w t u : Nat) (h : w<t) (k : t<u) :
    retained False w t ∧ ¬retained False u t := by
  simp only [retained, false_or]
  omega

def lenderThreshold (yes asked : Nat) := 51*asked ≤ 100*yes
def limitedUse (yes asked : Nat) (neighbors impeded affectedOwner askedBank affectedBank : Prop) :=
  lenderThreshold yes asked ∧ neighbors ∧
    (impeded → affectedOwner ∧ (askedBank → affectedBank))

--@ 39995 39996 | 对已按§4要求通知的二百名一押权人，普通多数一百零一仍不足地役权门槛，但一百零二足够 | §5(b)(2)(i) 仅同意比例，不判和平使用等要件
theorem strictMajorityNotEnough :
    majorityOf 101 200 ∧ ¬lenderThreshold 101 200 ∧ lenderThreshold 102 200 := by
  simp [majorityOf, lenderThreshold]

--@ 39995 39996 | 受阻非毗邻单元业主已同意但其一押权人未同意时，若该权人要求通知，即使其加入分母不致跌破百分之五十一也会卡住指定 | §5(b)(2)(ii) 直接且实质阻碍、毗邻者全同意，其他要求通知者中六名同意
theorem individualVeto :
    limitedUse 6 10 True True True False False ∧ lenderThreshold 6 11 ∧
    ¬limitedUse 6 11 True True True True False := by
  simp [limitedUse, lenderThreshold]

--@ 39996 | 在仅靠沉默取得地役权所需同意、登记不早于第六十日届满时，生效不早于第九十日，取等必须当日登记 | §5(b) 合规双邮件，按最早第六十日末登记为下界，不断定可当日办理
theorem stackedEasement (mail recordDay : Nat) (h : mail+60 ≤ recordDay) :
    mail+90 ≤ recordDay+30 ∧ (recordDay+30=mail+90 ↔ recordDay=mail+60) := by
  omega

def chargeSelectively (ownerDefault misconduct limitedWork : Prop) :=
  ownerDefault ∨ misconduct ∨ limitedWork

--@ 39997 | 无违约且无不当行为时仍可能只向一户评费，限用共同部位维修是该模型剩下的独立路径 | §6(a)(ii) 仅比较三项，维修针对该户专属设施，假定选择评费
theorem privateAllocation (work : Prop) :
    chargeSelectively False False work ↔ work := by
  simp [chargeSelectively]

--@ 39997 40000 | 租金列共同费用且两户按四比六分摊时，再向第二户单列其租客不当行为费用不改变第一户应付 | §8A(e)、§6(a) 无面积替代、无商业改写，组织选择将另笔费用只向第二户评收
theorem isolatedTenantExpense (rent damage x y : Nat)
    (base : 10*x=4*rent) (total : x+y=rent+damage) :
    10*(y-damage)=6*rent ∧ y ≥ damage := by omega

def protectedLease (recorded paid tender complied : Prop) :=
  recorded ∧ (paid ∨ tender) ∧ complied

--@ 40000 | 已登记同意且遵守其他关键契约时，及时以认证邮件提出支付可在尚未实际付款时满足保护条件，但不能补救其他关键违约 | §8A(b) 仅本人租金份额，不处理他人违约归责
theorem tenderLimit :
    protectedLease True False True True ∧ ¬protectedLease True False True False := by
  simp [protectedLease]

def deviceCostsContinue (removed restored : Prop) := ¬(removed ∧ restored)

--@ 39978 | 装置拆除后若公共部分尚未复原，维护维修更换费用负担的终止条件仍未达到 | §10A(e)(iii) 涉及公共部分，含继受业主，未计算具体金额
theorem restorationMatters (restored : Prop) :
    deviceCostsContinue True restored ↔ ¬restored := by
  simp [deviceCostsContinue]

--@ 39990 39977 | 过半董事签字仍可能低于商业总契明确要求的全员签署比例 | §§10(n)、21(b)(2) 只比较数值，§21原文另指向10(e)，不据此裁定效力
theorem signaturesConflict (n : Nat) (h : 3 ≤ n) :
    majorityOf (n-1) n ∧ ¬ n ≤ n-1 := by
  unfold majorityOf
  omega

--@ 39991 | 即使施工在移交后，已作虚假陈述这一独立保留项也使仅按施工日期判断保留责任失效 | §22 仅判是否存在任一保留项目，未将虚假陈述责任扩成保证责任
theorem misrepresentationIndependent (w t : Nat) (h : t < w) :
    retained True w t ∧ ¬retained False w t := by
  simp [retained]
  omega

end MA.Condo39.Condo
#print axioms MA.Condo39.Condo.noSeasoning
#print axioms MA.Condo39.Condo.renewalVsFresh
#print axioms MA.Condo39.Condo.appraisalRevision
#print axioms MA.Condo39.Condo.survivingShares
#print axioms MA.Condo39.Condo.divisionIsSeparate
#print axioms MA.Condo39.Condo.travelsDespiteOmission
#print axioms MA.Condo39.Condo.postalAddressDoesNotCure
#print axioms MA.Condo39.Condo.addOffices
#print axioms MA.Condo39.Condo.convertedOffice
#print axioms MA.Condo39.Condo.incompatibleRoutes
#print axioms MA.Condo39.Condo.rebuildingMinimum
#print axioms MA.Condo39.Condo.grossImplication
#print axioms MA.Condo39.Condo.grossConverseFails
#print axioms MA.Condo39.Condo.commercialDisplacement
#print axioms MA.Condo39.Condo.removalAndPartition
#print axioms MA.Condo39.Condo.thirdSeat
#print axioms MA.Condo39.Condo.bylawsGap
#print axioms MA.Condo39.Condo.assetPriority
#print axioms MA.Condo39.Condo.combinedCaps
#print axioms MA.Condo39.Condo.liabilityNotLien
#print axioms MA.Condo39.Condo.attendanceDenominator
#print axioms MA.Condo39.Condo.synchronized
#print axioms MA.Condo39.Condo.lateMailGap
#print axioms MA.Condo39.Condo.lostFeeComponent
#print axioms MA.Condo39.Condo.rentWindow
#print axioms MA.Condo39.Condo.acquisitionDeadline
#print axioms MA.Condo39.Condo.strictVisitorInclusiveRefusal
#print axioms MA.Condo39.Condo.forcedCompletion
#print axioms MA.Condo39.Condo.earlyCompletionTrap
#print axioms MA.Condo39.Condo.supermajorityGap
#print axioms MA.Condo39.Condo.responseDifference
#print axioms MA.Condo39.Condo.noticeProjection
#print axioms MA.Condo39.Condo.mailingVsReceipt
#print axioms MA.Condo39.Condo.informationException
#print axioms MA.Condo39.Condo.quorumDeficit
#print axioms MA.Condo39.Condo.transitionRisk
#print axioms MA.Condo39.Condo.strictMajorityNotEnough
#print axioms MA.Condo39.Condo.individualVeto
#print axioms MA.Condo39.Condo.stackedEasement
#print axioms MA.Condo39.Condo.privateAllocation
#print axioms MA.Condo39.Condo.isolatedTenantExpense
#print axioms MA.Condo39.Condo.tenderLimit
#print axioms MA.Condo39.Condo.restorationMatters
#print axioms MA.Condo39.Condo.signaturesConflict
#print axioms MA.Condo39.Condo.misrepresentationIndependent
