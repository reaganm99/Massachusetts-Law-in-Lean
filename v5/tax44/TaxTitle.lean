import Std
namespace MA.Tax44.TaxTitle
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section50A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section50B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section57A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section61A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section62A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section64A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section69A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section71
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section77A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section77C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section81A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section81B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section84A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section98

/- Separate clocks use business days, calendar days, hours or anniversary
   indices as specified by each tag. Amounts are exact common-unit balances. -/
def certificateDays (city : Bool) (pop : Nat) :=
  if city || decide (5000<pop) then 10 else 20
def feeRetention (town localRule : Prop) (pop : Nat) :=
  town ∧ localRule ∧ pop<5000

--@ 23081 | 镇人口恰五千，出证仍适用二十工作日但不能仅依小镇条例自留费用，同人口城市为十工作日 | §23 书面申请，假定两种人口统计均一致，扣周末及节假日
theorem populationEdges :
    certificateDays false 5000=20 ∧ ¬feeRetention True True 5000 ∧
    certificateDays true 5000=10 := by simp [certificateDays, feeRetention]

def scaledFee (scheduled assessed : Nat) := min (200*scheduled) assessed

--@ 23082 23083 | 适用不同地方采纳方案的商业建筑，评估额不超过二万时两种名义费率同受千分之五约束 | §§23A、23B 旧方案假定1988年元旦前采纳，不叠加，两百倍金额
theorem feeConvergence (value : Nat) :
    scaledFee 100 value=scaledFee 150 value ↔ value≤20000 := by
  unfold scaledFee
  omega

def mortgageDemand (resident written description : Prop) (sent july : Nat) :=
  resident ∧ written ∧ description ∧ sent<july

--@ 23072 23105 | 本地抵押权人书面附土地描述在七月一日前通知，可改变催缴对象，七月一日才通知不满足 | §§16、38 同评估年，无其他触发事由，按日序
theorem julyCutoff (j : Nat) :
    mortgageDemand True True True j (j+1) ∧ ¬mortgageDemand True True True (j+1) (j+1) := by
  simp [mortgageDemand]

--@ 23069 23072 | 同人三地块并一份催缴，若每份均按法定最高额，较三份少六十美元 | §§15(2)、16 仅书面催缴项目，不计邮费，无豁免
theorem demandSaving (n : Nat) :
    30*(n+1)-30=30*n ∧ 30*(3:Nat)-30=60 := by omega

def auctionClock (seized posted sold : Nat) :=
  seized≤posted ∧ posted+48≤sold ∧ sold≤seized+30*24

--@ 23085 | 扣押后第三十天末前拍卖且提前四十八小时公告，最晚公告为扣后第二十八天对应时刻 | §25 按连续24小时日、未赎回、合格地点与多语通知
theorem postingHorizon (seized posted : Nat) (h : seized≤posted) :
    (∃ sold, auctionClock seized posted sold) ↔ posted≤seized+28*24 := by
  constructor
  · rintro ⟨s,_,k,t⟩
    omega
  · intro h2
    exact ⟨posted+48,h,by omega,by omega⟩

def distraint (days : Nat) (collect seizure exempt : Prop) :=
  14≤days ∧ collect ∧ seizure ∧ ¬exempt

--@ 23084 23089 | 催后满十四日取得征收令仍不能跳过第二令状，必要职业工具即使双令齐全也被排除 | §§24、29 只看一般扣押条件，拒付成立，法院财产和支付能力另查
theorem separateWarrants :
    ¬distraint 14 True False False ∧ ¬distraint 14 True True True ∧
    distraint 14 True True False := by simp [distraint]

def distressSurplus (gross tax interest custody disposal : Nat) :=
  gross-(tax+interest+custody+disposal)

--@ 23069 23085 23088 | 三十天内卖出不意味着可把全部保管期按日收取；若保管足七天，错误计足十天会少返三天费用 | §§15(13)、25、28 假定十天纯保管同日价，款足，另项运输等均无
theorem excessCustody (gross tax interest daily sale : Nat)
    (h : tax+interest+10*daily+sale≤gross) :
    distressSurplus gross tax interest (7*daily) sale =
    distressSurplus gross tax interest (10*daily) sale+3*daily := by
  unfold distressSurplus
  omega

def saleAd (published appointed places : Nat) (renamed former current : Prop) :=
  published+14≤appointed ∧ 2≤places ∧ current ∧ (renamed → former)

--@ 23057 23114 23115 23116 | 地名近三年内依法更名，报纸提前十四天且两处张贴不能补漏旧名 | §§1、40–42 张贴日亦为十四日前，描述、金额、身份等齐全
theorem renamedTown (d : Nat) :
    ¬saleAd d (d+14) 2 True False True ∧ saleAd d (d+14) 2 True True True := by
  simp [saleAd]

--@ 23114 23116 23118 | 原公告提前十四天且历次延期总计最多七日，实际拍卖不晚于该公告后二十一日 | §§40、42、44 假定公告恰提前十四天且每次延期均当场宣布
theorem adjournments (ad x y : Nat) (h : x+y≤7) :
    ad+14+x+y≤ad+21 ∧ ¬(x=4 ∧ y=4) := by omega

def lastTier (revenue city district1 district2 : Nat) :=
  revenue-city-district1-district2

--@ 23117 | 市镇取得后赎回所得先抵本级税费再按移交顺序抵两笔地区税，其他费率项目有余额恰需超过前三笔合计 | §43 税均已合法列账并成留置，利息费用含在相应层内
theorem redemptionWaterfall (r c a b : Nat) :
    0<lastTier r c a b ↔ c+a+b<r := by
  unfold lastTier
  omega

def townAtAuction (adjourned announced bidAfter : Prop) :=
  adjourned ∧ announced ∧ ¬bidAfter
def deemedTown (deposit : Prop) (sale paid : Nat) :=
  deposit ∧ sale+20<paid

--@ 23117 23122 23123 | 未即时交保证金导致拍卖无效与已交保证金后超二十日不付成交款的市镇拟制购买路径不同 | §§43、48、49 无人足额投标路径另需先延期并声明，未认定保证金违约自动移转
theorem failedPurchase (d : Nat) :
    ¬townAtAuction False True False ∧ ¬deemedTown False d (d+21) ∧
    deemedTown True d (d+21) ∧ ¬deemedTown True d (d+20) := by
  simp [townAtAuction, deemedTown]

def record60 (event recorded : Nat) := event≤recorded ∧ recorded≤event+60
def takingCosts (event recorded : Nat) (delivered : Prop) := record60 event recorded ∧ delivered

--@ 23130 23131 | 取地文书第六十日登记可过有效性时间门槛，未交市镇财长不能只凭登记满足费用列支条件 | §§54–55 其他要件假定成立
theorem deliveryAdditional (d : Nat) :
    record60 d (d+60) ∧ ¬takingCosts d (d+60) False ∧ ¬record60 d (d+61) := by
  simp [record60, takingCosts]

def affidavitEvidence (elapsedMonths : Nat) (annexed : Prop) := elapsedMonths≤3 ∧ annexed

--@ 23119 23133 23164 | 首次欠税拍卖契据与止赎后市镇售地契据起点和时限不同，另有三个月证明书期限不能替代 | §§45、57、77A 比较两个案例，均在各自起点后20日，证明书另按月
theorem separateInstruments (d : Nat) :
    record60 d (d+20) ∧ ¬d+20≤d+15 ∧ ¬record60 d (d+61) ∧
    affidavitEvidence 3 True ∧ ¬affidavitEvidence 3 False := by
  simp [record60, affidavitEvidence]

def townBuyer (normalData noBid defaulted : Prop) :=
  normalData ∧ (noBid ∨ defaulted)

--@ 23119 23123 23124 | 出价人不付而视作市镇购买时，普通拍卖契据内容齐全仍须写明不付事实 | §§45、49、50 已排除无人足额出价
theorem recitalRequired (d : Nat) :
    deemedTown True d (d+21) ∧ ¬townBuyer True False False ∧
    townBuyer True False True := by
  simp [deemedTown, townBuyer]

--@ 23125 | 非紧急保全要求按邮寄与张贴两步骤完成时点外加七十二小时，迟办一步即推后相同时长 | §50A 已有法定证书，两步骤完成时点由外给，连续小时
theorem serviceCompletion (m p : Nat) (h : m<p) :
    max m p+72-(m+72)=p-m ∧ m+72<max m p+72 := by omega

def budgetParcel (value : Nat) := if value>1000 then 80 else 0

--@ 23126 | 成熟税产权中一宗恰千元一宗超千元，按宗最低额八十，已拨三十且估算恰最低则待补五十 | §50B 两宗均由市镇持有，财长书面认证另行
theorem budgetThreshold (v : Nat) (h : 1000<v) :
    budgetParcel 1000+budgetParcel v-30=50 := by simp [budgetParcel, h]

def smallLot (area cents : Nat) := area≤4000 ∧ cents≤50

--@ 23127 | 恰四千平方英尺且年度欠税五十美分的地块可过简式数字条件，超一美分则不过；出售与同契据分摊分母可不同 | §51 均未改善未占用，共四宗出售、其中两宗同契，各总费用十二
theorem splitCosts (auction deed : Nat) (h : 4*auction=12) (k : 2*deed=12) :
    smallLot 4000 50 ∧ ¬smallLot 4000 51 ∧ deed=2*auction := by
  simp [smallLot]
  omega

def assignGate (publication owner auction transfer bid redeem : Nat) :=
  publication+14≤auction ∧ owner+10≤transfer ∧ redeem≤bid

--@ 23114 23128 | 同日拍卖转让时业主通知可比最低提前量的公告晚四日，出价仍不能低于赎回额 | §§40、52 两处张贴等齐备，最高出价，非住宅
theorem assignmentGap (d v : Nat) :
    assignGate d (d+4) (d+14) (d+14) v v ∧
    ¬assignGate d (d+5) (d+14) (d+14) v v ∧
    ¬assignGate d d (d+14) (d+14) v (v+1) := by
  simp [assignGate]

def assignmentResidential (mail site publicPlace : Prop) := mail ∧ site ∧ publicPlace
def takingResidential (mail site website : Prop) (places : Nat) :=
  mail ∧ site ∧ website ∧ 2≤places

--@ 23128 23129 | 第一类住宅已邮寄、现场及两处公共张贴但缺市镇网站，可过转让通知渠道切片却未过取地渠道 | §§52、53 仅比较渠道，七语提示和统一表格、时间内容另核
theorem websiteDistinct :
    assignmentResidential True True True ∧ ¬takingResidential True True False 2 := by
  simp [assignmentResidential, takingResidential]

def actualPossession (taking foreclosed restrained : Prop) :=
  (taking ∧ ¬restrained) ∨ (¬taking ∧ foreclosed)

--@ 23119 23129 23130 | 同在止赎前，市镇取地可即时占有而普通拍卖买受人不能仅凭契据主张占有 | §§45、53、54 取地登记合格且未禁制，其他路径不论
theorem possessionDifference :
    actualPossession True False False ∧ ¬actualPossession False False False ∧
    ¬actualPossession True False True := by simp [actualPossession]

--@ 23129 | 市镇占有收租先扣必要费用再抵税费，抵扣额与返还额相加等于净收入 | §53 收入不少于费用，税费统一折算，无其他扣款
theorem rentalWaterfall (income cost due : Nat) (h : cost≤income) :
    cost+min (income-cost) due + (income-cost-due)=income := by omega

def checkPenalty (value : Nat) := if value<2500 then 2500 else value

--@ 23134 | 未兑付支票按美元输入、美分输出，二千五百整时与以下同为二十五美元，高于该额才严格增加 | §57A 假定已通知并决定征收，无善意且有合理依据的撤销
theorem penaltyBoundary (value : Nat) :
    checkPenalty value=2500 ↔ value≤2500 := by
  unfold checkPenalty
  split <;> omega

--@ 23135 23136 | 分别评税且过十月一日，权利人代付对方应付税款，抵押债务向相反方向调整，等额两情形相差双倍 | §§58、59 两个独立场景，无另约，本金足抵
theorem mortgageAdjustment (debt tax : Nat) (h : tax≤debt) :
    debt+tax-(debt-tax)=2*tax := by omega

def certifiedBase (original later : Nat) (cert : Bool) :=
  original + if cert then later else 0
def splitLand (partLand multiple : Prop) := partLand ∨ multiple

--@ 23124 23128 23139 | 同一未转让税产权的后期税经认证才计入本路径的赎回及转让本金，漏认证时本金少整笔 | §§50、52、61 不含利息费用，无§61A情形
theorem certificationDelta (base subTax : Nat) :
    certifiedBase base subTax true-certifiedBase base subTax false=subTax := by
  simp [certifiedBase]

def transferable (auctionOK crossed : Prop) := auctionOK ∧ ¬crossed

--@ 23128 23139 23140 | 已有市镇税产权仅覆盖部分土地时不得按通常后税认证路径；依法交叉注明的账户即使转让价及通知合格也不能转让 | §§52、61、61A 已依法另取地并交叉注明
theorem crossReferenceBar :
    splitLand True False ∧ ¬transferable (assignGate 0 4 14 14 100 100) True := by
  simp [splitLand, transferable]

--@ 23141 23143 | 私人受让赎回改经财长，按§62加十元再依§63扣留十元使转交净款与直接路径相同 | 仅比较已受理金额，未决定§63等额文字与§62其他费用的协调
theorem indirectTender (direct : Nat) : direct+10-10=direct := by omega

def installment (redeem up years localMax : Nat) :=
  redeem ≤ 10*up ∧ years≤10 ∧ years≤localMax
def blocked (active missed otherLienLate : Prop) := active ∧ ¬missed ∧ ¬otherLienLate

--@ 23142 | 只允许整数美元时最低首付为赎回额除十向上取整，期限同时受地方及十年限制 | §62A 地方采纳、分类统一，未主张有权要求签约
theorem downPayment (amount first years cap : Nat) :
    installment amount first years cap ↔
    (amount+9)/10≤first ∧ years≤min cap 10 := by
  unfold installment
  omega

--@ 23142 23146 | 即使已满普通十二个月处置等待线，履约中协议仍可阻止财长提诉，另一同地留置款逾期会改变此项 | §§62A、65 只检验此项禁止，不推断其他门槛
theorem agreementStay (sale : Nat) (late : Prop) :
    sale+12<sale+13 ∧ (blocked True False late ↔ ¬late) := by
  simp [blocked]

--@ 23128 23141 23146 | 接受付款后依普通十二个月期限再延最多二十四月，转让不重置已获延长的界点 | §§52、62、65 仅普通分支，已有效书面延长且入账，不处理首次起诉日
theorem inheritedExtension (start inc : Nat) (h : inc≤24) :
    start+12+inc≤start+36 ∧ (start+12+inc=start+36 ↔ inc=24) := by omega

def retained (value balance appraisal : Nat) := value-balance-appraisal
def sold (gross balance accrued documented : Nat) := gross-balance-accrued-documented

--@ 23057 23144 23145 | 售价与最高最佳用途估值相同、已核成本同额时，保留与出售剩余权益的差为新增税费等截至保留净额 | §§1、64、64A 终局判决后，有权人另依法申请，费用实际合理无重复
theorem equityDifference (v b a costs : Nat) :
    retained v b costs-sold v b a costs=min a (retained v b costs) := by
  unfold retained sold
  omega

--@ 23057 23145 | 假设保留估值三十万、判决余额二十五万、评估费两千，出售另有一万后期应计和一万五成本，售价要达三十二万三才不低于保留净额 | §§1、64A 销售成本已含相关评估费，非对具体案件估价
theorem proceedsBreakEven (gross : Nat) :
    retained 300000 250000 2000 ≤ sold gross 250000 10000 15000 ↔ 323000≤gross := by
  unfold retained sold
  omega

def election (newText : Bool) (finalDay act : Nat) :=
  finalDay≤act ∧ act≤finalDay+if newText then 30 else 14

--@ 23145 | 2025年8月5日新版比旧版多容纳第十五至三十日的保留或出售选择 | §64A(a) 两段文本分别测试，同一相对日期，不判过渡案件
theorem amendmentWindow (d x : Nat) :
    election true d x ∧ ¬election false d x ↔ d+15≤x ∧ x≤d+30 := by
  simp only [election, if_true, Bool.false_eq_true, if_false]
  omega

--@ 23145 | 新版在第三十日作选择，距保留估价努力目标尚九十天，距挂牌期限尚一百五十天 | §64A(a)至(c) 2025年8月5日起，假定判决起点一致，无合意延期
theorem independentClocks (d : Nat) :
    election true d (d+30) ∧ d+120-(d+30)=90 ∧ d+180-(d+30)=150 := by
  simp [election]

def auctionEligible (bid value : Nat) (office employee : Prop) :=
  2*value≤3*bid ∧ ¬office ∧ ¬employee

--@ 23145 | 挂牌满十二月未售转拍卖，无当地公职或雇佣关系者的最低整数报价为估价三分之二向上取整 | §64A(c)(2) 假定非任命或当选公职且非市镇雇员，未推断必须成交
theorem auctionFloor (bid value : Nat) :
    auctionEligible bid value False False ↔ (2*value+2)/3 ≤ bid := by
  simp [auctionEligible]
  omega

--@ 23145 | 对同日发两种通知，书面请求的十八月与争议诉讼十二月相差六个月 | §64A(d)(3)(f) 未知全部身份地址路径，非认定晚诉仍可受理
theorem claimNotComplaint (notice step : Nat) :
    (notice+12<step ∧ step≤notice+18) ↔
    (notice+13≤step ∧ step≤notice+18) := by omega

--@ 23145 | 请求期限从通知算十八月，未领余额处置从销售或估价算十九月，只有通知晚逾一个月时前者界点才更晚 | §64A(d)(3)(e) 按同日月序比较，不将三十日等同一个月，不推断冲突解决
theorem competingClocks (valuation notice : Nat) :
    valuation+19<notice+18 ↔ valuation+1<notice := by omega

def accelerated (municipal abandoned overCertified consent : Prop) :=
  consent ∨ (municipal ∧ (abandoned ∨ overCertified))
def overRoute (redemption assessed : Nat) (recorded : Prop) :=
  assessed<redemption ∧ recorded

--@ 23146 23176 | 赎回额仅等于评估额不满足提前起诉超值路径，多一元且认证宣誓已登记时满足 | §§65、81B 市镇持有，排除同意、弃置及协议延期
theorem excessStrict (value : Nat) :
    ¬accelerated True False (overRoute value value True) False ∧
    accelerated True False (overRoute (value+1) value True) False := by
  simp [accelerated, overRoute]

def abandoned (unused unoccupied uninhabitable dangerous : Prop) :=
  unused ∧ unoccupied ∧ (uninhabitable ∨ dangerous)

--@ 23057 23146 23175 | 仅空置不够，未使用且无人合法占用并有危险才可满足所示弃置组合 | §§1、65、81A 不适居或危险任选一，另须检查通知、三十日未着手纠正及宣誓登记
theorem vacancyNotEnough :
    ¬abandoned True True False False ∧ accelerated True (abandoned True True False True) False False := by
  simp [abandoned, accelerated]

def defaultOrder (issue due order : Nat) (proper motion failed : Prop) :=
  issue+20≤due ∧ due<order ∧ proper ∧ motion ∧ failed

--@ 23147 23148 | 从实际签发起至少二十天后为答复日，缺席令严格晚于答复日，整数日最早为第二十一日 | §§66、67 已依法通知、申请人动议且未出庭答辩
theorem defaultMinimum (issue due order : Nat)
    (h : defaultOrder issue due order True True True) : issue+21 ≤ order := by
  simp [defaultOrder] at h
  omega

def juryClaim (timely requested : Prop) := timely ∧ requested
def contestTitle (timely specifications : Prop) := timely ∧ specifications
def redeemAnswer (timely right offer : Prop) := timely ∧ right ∧ offer

--@ 23149 23153 23154 | 及时答辩列权利并提出赎回不等同于另列产权异议事项，也不代替陪审请求 | §§68、70、71 无延期，无异议明细且无陪审请求，未推定法院准赎回
theorem separatePleadings :
    redeemAnswer True True True ∧ ¬contestTitle True False ∧ ¬juryClaim True False := by
  simp [redeemAnswer, contestTitle, juryClaim]

--@ 23141 23149 | 新§68的百分之八年率与§62文本相同，旧§68十六；同本金完整一年单利差额等于新利息 | §68第一段2025年8月5日修订，百倍金额，未处理过渡税年或判决费用
theorem interestChange (base : Nat) : 16*base-8*base=8*base := by omega

def foreclosure (defaulted missed absent denied : Prop) :=
  defaulted ∨ missed ∨ absent ∨ denied

--@ 23148 23149 23150 | 无缺席且未逾答复日仍可能因未遵法院确定的赎回条件触发止赎裁判 | §§67至69 法院已允许赎回但未按期履行
theorem answerNotCompletion :
    redeemAnswer True True True ∧ foreclosure False True False False := by
  simp [redeemAnswer, foreclosure]

def equityDispute (withinYear vacated : Prop) := withinYear ∧ ¬vacated

--@ 23145 23151 | 即使争议仍在十二月期限内，按§69A撤销止赎裁判会使§64A程序须驳回 | §69A 已实际撤销，不以申请代替裁定
theorem vacaturSuspends (v : Prop) : equityDispute True v ↔ ¬v := by
  simp [equityDispute]

def buyerOffer (deed filing : Nat) (specified evidence : Prop) :=
  filing≤deed+6 ∧ specified ∧ evidence
def collectorOffer (deed notice : Nat) := notice≤deed+24

--@ 23120 23177 | 税契有瑕疵而购者无可主张权利时，第七个月购者主动书面交回路径已过六个月，征收员通知路径仍在两年内 | §§46、82 两项前提分别满足，按周年月，未等同利率
theorem defectRoutes (d : Nat) :
    ¬buyerOffer d (d+7) True True ∧ collectorOffer d (d+7) := by
  simp [buyerOffer, collectorOffer]

def noResponseRecord (notice recorded : Nat) (complied certified : Prop) :=
  notice+30<recorded ∧ ¬complied ∧ certified

--@ 23177 23178 23179 | 征收员要求释放后逾三十日不回应，须另有合格登记步骤才能据此触发停止计息及后续纠错 | §§82至84 假定未回应、证明和通知副本及边注合规，利息从登记停止
theorem noAutomaticRelease (d : Nat) :
    ¬noResponseRecord d (d+31) False False ∧ noResponseRecord d (d+31) False True := by
  simp [noResponseRecord]

def invalidRefund100 (price received years : Nat) :=
  min price received * (100+6*min years 2)

--@ 23180 | 经法院判无效且证书和全额权益释放齐备，买价高于市镇实收，两年后本息上限由实收额决定 | §84A 假定整年单利、无其他抵扣，金额放大一百倍
theorem judicialRefund (price received years : Nat) (h : received<price) (k : 2≤years) :
    invalidRefund100 price received years=received*112 := by
  simp [invalidRefund100, Nat.min_eq_right (Nat.le_of_lt h), Nat.min_eq_right k]

def coTenant (paid recorded filed : Nat) :=
  paid≤recorded ∧ recorded≤paid+30 ∧ recorded≤filed ∧ filed≤recorded+60

--@ 23181 23182 | 共有人付清全税后要维持留置，若第九十日才提执行诉，宣誓证书只能恰在第三十日登记 | §§85、86 资格与内容齐，不决定先存抵押等顺位
theorem cotenantCutoff (p r : Nat) :
    coTenant p r (p+90) ↔ r=p+30 := by
  unfold coTenant
  omega

--@ 23138 23182 | 非所有人税款证明按证书日起三十天登记与共有人留置证明按付款日起算可能得出不同期限 | §§60、86 假定两个独立案件同付款日、前者在取地拍卖前合法代付
theorem differentCertificates (d : Nat) :
    d+31≤d+2+30 ∧ ¬coTenant d (d+31) (d+50) := by
  unfold coTenant
  omega

def validRefund (paid action : Nat) (protest other : Prop) :=
  action≤paid+3 ∧ (protest ∨ other)

--@ 23195 | 普通计税错误追还在书面抗议且按月及时起诉时仍只限超额，不等于退回全款 | §98 未涉§60或§85例外，已纳税额高于正的法定应纳额，未断言必胜
theorem overpaymentOnly (d paid due : Nat) (h : 0<due) (k : due<paid) :
    validRefund d (d+3) True False ∧ 0<paid-due ∧ paid-due<paid := by
  simp only [validRefund, true_or, and_true]
  omega

def inLieu (allJoin unrelatedLien accepted recorded : Prop) :=
  allJoin ∧ ¬unrelatedLien ∧ accepted ∧ recorded

--@ 23166 | 地方立法机关接受且各权益人共同签契仍不能越过非市镇负担排除项 | §77C 仅看替代止赎的条件，另须登记，未授回购权
theorem municipalOnly (outside : Prop) :
    inLieu True outside True True ↔ ¬outside := by simp [inLieu]

end MA.Tax44.TaxTitle
#print axioms MA.Tax44.TaxTitle.populationEdges
#print axioms MA.Tax44.TaxTitle.feeConvergence
#print axioms MA.Tax44.TaxTitle.julyCutoff
#print axioms MA.Tax44.TaxTitle.demandSaving
#print axioms MA.Tax44.TaxTitle.postingHorizon
#print axioms MA.Tax44.TaxTitle.separateWarrants
#print axioms MA.Tax44.TaxTitle.excessCustody
#print axioms MA.Tax44.TaxTitle.renamedTown
#print axioms MA.Tax44.TaxTitle.adjournments
#print axioms MA.Tax44.TaxTitle.redemptionWaterfall
#print axioms MA.Tax44.TaxTitle.failedPurchase
#print axioms MA.Tax44.TaxTitle.deliveryAdditional
#print axioms MA.Tax44.TaxTitle.separateInstruments
#print axioms MA.Tax44.TaxTitle.recitalRequired
#print axioms MA.Tax44.TaxTitle.serviceCompletion
#print axioms MA.Tax44.TaxTitle.budgetThreshold
#print axioms MA.Tax44.TaxTitle.splitCosts
#print axioms MA.Tax44.TaxTitle.assignmentGap
#print axioms MA.Tax44.TaxTitle.websiteDistinct
#print axioms MA.Tax44.TaxTitle.possessionDifference
#print axioms MA.Tax44.TaxTitle.rentalWaterfall
#print axioms MA.Tax44.TaxTitle.penaltyBoundary
#print axioms MA.Tax44.TaxTitle.mortgageAdjustment
#print axioms MA.Tax44.TaxTitle.certificationDelta
#print axioms MA.Tax44.TaxTitle.crossReferenceBar
#print axioms MA.Tax44.TaxTitle.indirectTender
#print axioms MA.Tax44.TaxTitle.downPayment
#print axioms MA.Tax44.TaxTitle.agreementStay
#print axioms MA.Tax44.TaxTitle.inheritedExtension
#print axioms MA.Tax44.TaxTitle.equityDifference
#print axioms MA.Tax44.TaxTitle.proceedsBreakEven
#print axioms MA.Tax44.TaxTitle.amendmentWindow
#print axioms MA.Tax44.TaxTitle.independentClocks
#print axioms MA.Tax44.TaxTitle.auctionFloor
#print axioms MA.Tax44.TaxTitle.claimNotComplaint
#print axioms MA.Tax44.TaxTitle.competingClocks
#print axioms MA.Tax44.TaxTitle.excessStrict
#print axioms MA.Tax44.TaxTitle.vacancyNotEnough
#print axioms MA.Tax44.TaxTitle.defaultMinimum
#print axioms MA.Tax44.TaxTitle.separatePleadings
#print axioms MA.Tax44.TaxTitle.interestChange
#print axioms MA.Tax44.TaxTitle.answerNotCompletion
#print axioms MA.Tax44.TaxTitle.vacaturSuspends
#print axioms MA.Tax44.TaxTitle.defectRoutes
#print axioms MA.Tax44.TaxTitle.noAutomaticRelease
#print axioms MA.Tax44.TaxTitle.judicialRefund
#print axioms MA.Tax44.TaxTitle.cotenantCutoff
#print axioms MA.Tax44.TaxTitle.differentCertificates
#print axioms MA.Tax44.TaxTitle.overpaymentOnly
#print axioms MA.Tax44.TaxTitle.municipalOnly
