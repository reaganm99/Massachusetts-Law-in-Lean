import Std
namespace MA.Finance42
-- M.G.L. c.55 and 970 CMR 1.00. Whole-dollar examples and bounds.
-- Tests apply to ordinary elections under the indicated route, not a compliance engine.
def donorLimit (prior newAmount : Nat) := prior + newAmount ≤ 1000
def joint (a b amount x : Nat) :=
  x ≤ amount ∧ donorLimit a x ∧ donorLimit b (amount-x)
--@ 26518 26523 18027 | 两名普通捐款者联名支票存在合规分配恰需两人既有额度都未超且合计不超两千 | 只看同一候选人及其委员会全年普通上限，未指定比例的整数美元，不含其他限制
theorem jointCapacity (a b amount : Nat) :
    (∃ x, joint a b amount x) ↔ a≤1000 ∧ b≤1000 ∧ a+b+amount≤2000 := by
  constructor
  · rintro ⟨x,ok⟩
    unfold joint donorLimit at ok
    omega
  · intro h
    refine ⟨min amount (1000-a),?_⟩
    unfold joint donorLimit
    omega
--@ 26523 26518 18027 | 两人联名偶数金额能等分的充要条件取决于既有捐款较高者 | 无特别选举或特定身份，允许等分并非强制
theorem equalSplit (a b half : Nat) :
    joint a b (2*half) half ↔ max a b + half ≤ 1000 := by
  unfold joint donorLimit
  omega
--@ 18027 26518 26523 | 一人先捐750另一人尚未捐，千元支票等分不可行但250与750可行 | 复核规章例示，非强制分配，书面要求另计
theorem allocationWitness :
    ¬joint 750 0 1000 500 ∧ joint 750 0 1000 250 := by
  unfold joint donorLimit
  omega
def notifyJoint (amount signer : Nat) := signer < amount ∧ 2*signer ≠ amount
--@ 18027 26518 | 在750与零的既有余额下，若先捐者是唯一签字者，则千元支票所有合法分法都触发非等分通知 | 仅两人联名，另一人为未签署人，收件起30日内书面通知
theorem unequalNotice (x : Nat) (ok : joint 750 0 1000 x) :
    notifyJoint 1000 x := by
  unfold joint donorLimit at ok
  unfold notifyJoint
  omega
--@ 26518 18027 | 年内特选后再参加常规州议会选举时，两个千元窗口允许的总量至多两千且不能互借 | 同一普通个人、同一候选人，特选日归前段
theorem specialSplit (early late : Nat) (ok : early+late=2000) :
    (early ≤ 1000 ∧ late ≤ 1000) ↔ early=1000 ∧ late=1000 := by omega
--@ 26518 18042 | 博弈委员会特定持证人年度200元门槛与州议会两段额度交叠时，年度门槛更紧 | 仅向他人候选人及其委员会捐款，已核属23K章第14节，排除公投
theorem gamingCap (early late : Nat) :
    (early≤1000 ∧ late≤1000 ∧ early+late≤200) ↔ early+late≤200 := by omega
--@ 26517 26518 18027 | 未成年人跨不同候选人累计全年上限，分别符合千元仍可能超过25元 | 未满十八岁全年不变，非本人竞选
theorem minorExample :
    donorLimit 0 15 ∧ donorLimit 0 11 ∧ (25:Nat)<15+11 := by simp [donorLimit]
--@ 26518 18027 | 普通个人给同党州级与地方委员会分别捐款，合计五千时一端增加必须由另一端等额减少才维持总额 | 同一年度同一政党，仅这两项金额
theorem oneParty (state town delta : Nat) (full : state+town=5000) (room : delta≤town) :
    state+delta+(town-delta)=5000 ∧ (state+delta+town≤5000 ↔ delta=0) := by omega

def pacPair (x y : Nat) (common : Bool) :=
  if common then x+y≤500 else x≤500 ∧ y≤500
--@ 26514 18029 | 两个普通PAC分别合规而合并后超额，恰为各自至多500且合计超过500 | 同一候选人年度，不含独立支出PAC，控制认定外给
theorem commonControl (x y : Nat) :
    pacPair x y false ∧ ¬pacPair x y true ↔ max x y≤500 ∧ 500<x+y := by
  simp only [pacPair,if_true,Bool.false_eq_true,if_false]
  omega
--@ 18029 26514 | 推翻特定关系推定后，如仍有独立共同控制认定，不能据此恢复两个额度 | 仅1.06(2)(b)(c)推定，(1)(b)多因素认定为输入
theorem rebuttal (presumed rebutted independent : Prop) (h : rebutted) :
    ((presumed ∧ ¬rebutted) ∨ independent) ↔ independent := by simp [h]
--@ 26514 18029 18027 | 州级与同党单一镇级委员会向同一候选人捐货币款项，分计总额恰四千须各达各自上限 | 货币捐赠，非实物，不涉及支付工具限制
theorem partyMaximum (state town : Nat) (full : state+town=4000) :
    state≤3000 ∧ town≤1000 ↔ state=3000 ∧ town=1000 := by omega
def receivePAC (own allPrior gift cap : Nat) :=
  own+gift≤500 ∧ allPrior+gift≤cap
--@ 26514 26515 18027 | 普通PAC捐给州众议员候选人的单次空间受单一来源与全体PAC双重剩余额限制 | 既有累计均未越界，候选人与其委员会合并计
theorem houseRoom (own total gift : Nat) (one : own≤500) (all : total≤7500) :
    receivePAC own total gift 7500 ↔ gift≤min (500-own) (7500-total) := by
  unfold receivePAC
  omega
--@ 26514 26515 | 既收其他PAC七千二百美元时，新来源四百元在州众议员与参议员竞选下结论不同 | 仅比较年度限额而非竞选合法性
theorem officeContrast :
    ¬receivePAC 0 7200 400 7500 ∧ receivePAC 0 7200 400 18750 := by simp [receivePAC]
--@ 26514 26515 18027 | 州参议员要达到18750总额，按每组最多500计算至少需38个独立来源组 | 不含党委员会或独立支出PAC，合并后来源数
theorem senateSources (count total : Nat) (cap : total≤500*count) (full : total=18750) :
    38≤count := by omega
--@ 26514 18027 | 全州职位竞选委员会当年接受公共资助后，通常100元委员会间捐款上限不能当作许可 | 不含向党委员会支付实际商品服务对价
theorem publicFunds (gift : Nat) (positive : 0<gift) (funded : Prop) :
    (gift≤100 ∧ (funded → gift=0)) ↔ gift≤100 ∧ ¬funded := by simp [Nat.ne_of_gt positive]
--@ 26516 26518 18027 | 公投委员会接受普通成年人捐款无该金额上限，不等于可把资金转给候选人 | 仅向目的相符的另一公投委员会转赠，非候选人或政党
theorem ballotTransfer (ballot same candidate party : Prop) (toCampaign : candidate) :
    ¬(ballot ∧ same ∧ ¬candidate ∧ ¬party) := fun h => h.2.2.1 toCampaign
--@ 26514 | 2025年7月1日起成人照护列入个人用途排除，已由政府补偿时不能依该项排除 | 仅比较第六段两版成人照护明列项，不论其他独立排除
theorem careAmendment (newVersion adultCare reimbursed : Prop) (a : adultCare) :
    (newVersion ∧ adultCare ∧ ¬reimbursed) ↔ newVersion ∧ ¬reimbursed := by simp [a]

def noncorp (commercial letter disclosed : Prop) (prior waived : Nat) :=
  commercial ∨ (letter ∧ disclosed ∧ donorLimit prior waived)
--@ 18026 26518 | 非公司个人债权人减免需并入既有捐款，商业合理和解路径不成立时余额决定减免上限 | 限普通个人对单一他人候选人，已有减免函并报实物捐赠
theorem debtRoom (prior waived : Nat) (ok : prior≤1000) :
    noncorp False True True prior waived ↔ waived≤1000-prior := by
  simp only [noncorp,donorLimit,false_or,true_and]
  omega
--@ 18026 | 负债列报已六年但现有资金不足、预期未来有资金时，不能单凭无现款走注销声明途径 | 债权人继续营业且可找到，其余善意及商业努力条件给定
theorem oldDebt (years : Nat) (futureFunds : Prop) (old : 6≤years) :
    (6≤years ∧ ((True ∧ ¬futureFunds) ∨ False)) ↔ ¬futureFunds := by simp [old]
--@ 26517 18028 | 州参议员候选人两场相邻选举各借五万可分别达标，误按一个区间合并会超限 | 数额来自1.05(2)，法条快照缺贷款表，借款不是自捐
theorem loanPeriods (p g : Nat) (full : p+g=100000) :
    p≤50000 ∧ g≤50000 ↔ p=50000 ∧ g=50000 ∧ 50000<p+g := by omega
--@ 18028 | 个人自有资金未借银行贷款转贷本委员会时，零利息仍不能附加其他成本 | 仅1.05(1)(b)，银行同条件转贷另核
theorem costFree (interest fees : Nat) : interest+fees=0 ↔ interest=0 ∧ fees=0 := by omega
--@ 18048 26518 | 竞选委员会普通售物按全价计捐赠，扣除成本后才合规的差集 | 单一普通个人购买，无委员会间交易，售物成本不高于价格
theorem grossSale (prior price cost : Nat) (low : cost≤price) :
    donorLimit prior (price-cost) ∧ ¬donorLimit prior price ↔
    1000<prior+price ∧ prior+price≤1000+cost := by
  unfold donorLimit
  omega
--@ 18048 26514 | 两个候选人委员会间超过百元的交易，仅有公允价而标的可多次售卖不能完成列明反驳 | 假定无既有金额，限1.25(4)推定及所列反驳要件
theorem reusableAsset (price : Nat) (fair once : Prop) (high : 100<price) (fmv : fair) :
    (price≤100 ∨ (fair ∧ once)) ↔ once := by simp [Nat.not_le_of_lt high,fmv]
--@ 26519 26520 | 免费媒体时段等长但市值不同不能依媒体平等提供条款排除第8节 | 同一职位同一选举合格候选人，参照其他条件齐备，非认定违法
theorem equalValue (one two : Nat) (disclosed : Prop) (diff : one ≠ two) :
    ¬(True ∧ one=two ∧ disclosed) := fun h => diff h.2.1
--@ 26519 18048 | 正常营业同等条件取得的非捐赠收入，货币须存入披露而商品服务作为资产 | 已认定属于1.25(1)，不推及一般企业捐助
theorem normalReward (monetary deposited disclosed asset : Prop) (money : monetary) :
    ((monetary → deposited ∧ disclosed) ∧ (¬monetary → asset)) ↔ deposited ∧ disclosed := by
  simp [money]

def adultCare (cost usual : Nat) (family professional government : Prop) :=
  ¬government ∧ (family → professional ∧ cost≤usual)
--@ 26462 26514 | 亲属专业照护者的费用由政府未付时，超出平常报价仍不能依成人照护项排除 | 2025年7月1日后，照护属竞选引起、对象及亲属关系已核，专业关联如法定
theorem familyCare (cost normal : Nat) :
    adultCare cost normal True True False ↔ cost≤normal := by simp [adultCare]
--@ 26521 18027 | 同一人全年纯现金与纯汇票的方式上限产生51至100美元差集 | 比较两种分开的年度付款场景，未混合支付
theorem tenderGap (amount : Nat) :
    amount≤100 ∧ ¬amount≤50 ↔ 51≤amount ∧ amount≤100 := by omega
--@ 26521 26522 26463 | PAC直接入账即使身份已公开，缺少签署的授权卡副本也不能走该例外 | 仅§9A授权卡，假定个人捐款电子直存
theorem authorization (identity copy detail : Prop) (known : identity) (missing : ¬copy) :
    identity ∧ ¬(identity ∧ copy ∧ detail) := ⟨known,fun h => missing h.2.1⟩
--@ 26522 18031 26483 | 一次授权200美元即达职业雇主信息门槛，即使尚未实际入账到年度累计门槛 | 仅比较授权卡一次金额与已到款，不解释周期扣款边界
theorem authorizationAhead (received : Nat) (low : received<200) :
    200≤(200:Nat) ∧ ¬200≤received := by omega
--@ 26483 26474 18031 | 同一捐赠人两次各不足200而合计达标，第二次收款会触发补索资料期限 | 资料未给、§18(g)一般情形，首次征询等另核
theorem aggregateOccupation (x y : Nat) (prior : x<200) :
    200≤x+y ∧ y<200 ↔ 200-x≤y ∧ y≤199 := by omega
--@ 26483 18031 | 收到触发额后45日内书面追索，若当天取得资料且原报告有缺，补报最迟不超过收款后75日 | 取得日期另晚则不能套用75日
theorem supplementClock (got letter supplement : Nat)
    (follow : letter≤got+45) (amend : supplement≤letter+30) :
    supplement≤got+75 := by omega
--@ 26483 18031 | 对已尽力索取仍无资料的后续捐款，法条保留许可的宽读与规章首200后退款要求会同时命中 | 仅比较门槛，整笔在首200之后，未裁断解释优先
theorem subsequentGift (prior gift : Nat) (efforts unavailable : Prop)
    (reached : 200≤prior) (positive : 0<gift) (e : efforts) (u : unavailable) :
    (200≤prior+gift ∧ efforts) ∧ (200≤prior ∧ 0<gift ∧ efforts ∧ unavailable) :=
  ⟨⟨by omega,e⟩,reached,positive,e,u⟩
--@ 26483 18033 26463 | 特定执法等人员可在公开报告使用工作地址，但内部须保留工作与住宅双址 | 已适用1.10(8)，小额亦不自动免除内部留存
theorem addressRecords (work home : Prop) (shown : work) :
    work ∧ (work ∧ home) ↔ home := by simp [shown]

def bundle (count highest index : Nat) (regulated delivered written : Prop) :=
  2≤count ∧ index<highest ∧ regulated ∧ (delivered ∨ written)
--@ 26464 18030 | 受管制中介至少两笔时，触发额度看单笔最大值越过当期指数额而非总额 | 适格汇集、排除本人及本组织自捐，指数额作为年度输入
theorem bundleLimit (x y limit : Nat) :
    bundle 2 (max x y) limit True True False ↔ x>limit ∨ y>limit := by
  simp only [bundle,true_or,and_true]
  omega
--@ 26464 18030 | 总和超过指数额但两笔均恰达指数额不触发双归属 | 正额度，受规制中介亲交
theorem sumNotTrigger (k : Nat) (pos : 0<k) :
    k<k+k ∧ ¬bundle 2 k k True True False := by
  exact ⟨by omega,fun q => Nat.lt_irrefl k q.2.1⟩
--@ 26464 18030 | 一笔超额仍缺两笔条件；两笔下单纯口头动员且未交付亦无规章通道 | 排除书面标明安排者的情形
theorem bundleRoutes (x k : Nat) :
    ¬bundle 1 x k True True True ∧ ¬bundle 2 x k True False False := by
  simp [bundle]
--@ 26464 18030 | 汇集报告原件十日内提交不替代收款当日向候选人送副本 | 仅1.07(4)触发后的双期限
theorem bundleDates (receipt filed : Nat) (delay : receipt<filed) (ok : filed≤receipt+10) :
    filed≤receipt+10 ∧ ¬filed=receipt := by omega
--@ 26463 26464 18027 | 匿名捐赠不能因未达汇集门槛而接受，不可退回时还须在30日内依指定方式转出 | §10实名要求与1.04(5)，保留记录，不涉违法归缴另令
theorem anonymousDonation (known returnable : Prop) (day : Nat) (anon : ¬known)
    (cannot : ¬returnable) :
    (known ∨ returnable ∨ day≤30) ↔ day≤30 := by simp [anon,cannot]

def spend (treasurer filed authorized selfCheck : Prop) :=
  treasurer ∧ filed ∧ authorized ∧ ¬selfCheck
--@ 26510 | 即便主席授权，司库未合格或签给自己的支票都不能满足支出门槛 | 其余申报齐全，支票签署者有支出权限
theorem signatureBarrier (t s : Prop) : spend t True True s ↔ t ∧ ¬s := by simp [spend]
--@ 26510 26513 | 首次培训30日期限不构成无合格司库仍可支出的宽限期 | 向OCPF报送的委员会，首次培训与书面接受分开
theorem trainingGap (trainedDay : Nat) (inside : trainedDay≤30) (qualified : Prop) :
    (trainedDay≤30 ∧ spend qualified True True False) ↔ qualified := by
  simp [spend,inside]
--@ 26511 26510 | 单一候选人委员会的书面同意不等于可授权政治行动委员会；党团恰半数未达例外 | 仅州议会一院内同一党团，非认定所有PAC关系
theorem caucusVote (voters members : Nat) (tie : members=2*voters) :
    ¬members<2*voters := by omega
--@ 26512 26510 | 同一雇主恰半数未触发捐赠人多数雇主命名项，加一人则跨界 | 仅适用非政党非候选人委员会；不推定其他命名义务免除
theorem employerMajority (same total : Nat) (tie : 2*same=total) :
    ¬total<2*same ∧ total+1<2*(same+1) := by omega
--@ 26465 26466 | 若政治委员会以取得提名文件为条件向候选人索款，即使主张善意慈善也不能从§11例外推出§12豁免 | 仅文字比较，是否真属慈善另核
theorem charitySeparate (goodCharity demand prerequisite : Prop) (ask : demand)
    (condition : prerequisite) (claim : goodCharity) :
    ¬(demand ∧ ¬goodCharity) ∧ (demand ∧ prerequisite) :=
  ⟨fun h => h.2 claim,ask,condition⟩
--@ 26467 26468 18047 | 非民选有偿公职人员在政府建筑内仅浏览社交页面，并不因此构成募款收受 | 排除其他行为与公物助选，地点和身份不能代替动作
theorem viewOnly (employee building act : Prop) (passive : ¬act) :
    ¬((employee ∧ act) ∨ (building ∧ act)) :=
  fun h => h.elim (fun x => passive x.2) (fun x => passive x.2)
--@ 26467 18047 | 指向带小额捐赠按钮的竞选主页与直接指向捐赠页在意图传播条款上分化 | 公职人员故意分享，仅看目的页面，附加募款文字另核
theorem linkTarget (intent primary button : Prop) (sent : intent) (small : button) :
    (intent ∧ ¬primary ∧ button) ↔ ¬(intent ∧ primary) := by simp [sent,small]
--@ 26469 26467 18047 | 公职人员可响应社交帖向候选人捐赠，并不因此可替候选人主动募款 | 非民选有偿公职人员，个人资源，合规捐赠与主动征募分开
theorem giveNotSolicit (candidateGift solicit : Prop) (gift : candidateGift) :
    (candidateGift ∧ ¬solicit) ↔ ¬solicit := by simp [gift]
--@ 26470 26471 26472 | 政治组织雇员例外只消除一般雇佣条款，不能消除另有公职或州交易关系的独立保护 | 假设被要求捐款的理由分别与相应关系关联
theorem employmentException (service vendor paid politics : Prop) (special : politics) :
    (service ∨ vendor ∨ (paid ∧ ¬politics)) ↔ service ∨ vendor := by simp [special]
--@ 26470 26473 | 因拒捐而威胁降级不必等到实际降级才触发§17列举行为 | 公职人员对公职人员，动机已给定，非推断实际处罚
theorem threatStage (actual threat refusal : Prop) (no : ¬actual) (r : refusal) :
    ((actual ∨ threat) ∧ refusal) ↔ threat := by simp [no,r]

-- Both late windows use a lead in hours. "inside" represents the shared date
-- condition after the eighteenth day; it is not converted to a 432-hour clock.
def lateCandidate (gift received deposit : Nat) (inside : Prop) :=
  500≤gift ∧ inside ∧ 72<received ∧ 72<deposit
def lateStateParty (gift received : Nat) (inside : Prop) :=
  500≤gift ∧ inside ∧ 24<received
--@ 26474 26477 26482 18041 | 同时收存且金额至少五百时，州政党委员会比候选人委员会多出的临选报告区间是提前超过24至72小时 | §18C(b)(vi)(vii)及§19(f)，均在倒数第18日之后，§1.18的款号沿用原文另核
theorem lateWindow (gift lead : Nat) (money : 500≤gift) :
    lateStateParty gift lead True ∧ ¬lateCandidate gift lead lead True ↔
    24<lead ∧ lead≤72 := by
  simp [lateStateParty,lateCandidate,money]
--@ 26474 26477 26482 18041 | 距选举80小时收到但卡款在70小时前才到账，不满足候选人收存双门槛 | 假设两者均在倒数第18日后，到账才算存入
theorem cardLag :
    lateCandidate 500 80 80 True ∧ ¬lateCandidate 500 80 70 True := by
  simp [lateCandidate]
--@ 26477 26482 | 州党委员会提前四十八小时收款并同刻存入，按存入后七十二小时报送上限可能跨过选举日基准 | 仅时钟比较，不免其他报表
theorem stateDeadline (election deposit : Nat) (h : election=deposit+48) :
    lateStateParty 500 48 True ∧ deposit+72=election+24 := by
  exact ⟨by simp [lateStateParty],by omega⟩

def commScope (recipients leadDays : Nat) (otherExcluded : Prop) :=
  100≤recipients ∧ leadDays≤90 ∧ ¬otherExcluded
--@ 26462 18037 26480 | 候选人选民指南即使触及百人及九十日门槛，也可因同题同机会且无倾向提示排除 | 限合格指南、列举媒介、一般或特别选举，假设无其他排除
theorem neutralGuide (n d : Nat) (questions opportunity neutral : Prop)
    (audience : 100≤n) (date : d≤90) (q : questions) (o : opportunity) :
    commScope n d (questions ∧ opportunity ∧ neutral) ↔ ¬neutral := by
  simp [commScope,audience,date,q,o]
--@ 26462 26480 18037 26477 | 七日内已发生的千元合格传播支出必过年度250元门槛，但逆向不成立 | 限同年非委员会、已使用服务且金额计入年度，不含尚未履行合同
theorem rapidImpliesAnnual (week year : Nat) (withinYear : week≤year)
    (urgent : 1000≤week) : 250<year ∧ (250<(999:Nat) ∧ ¬1000≤(999:Nat)) := by omega
--@ 26480 18037 | 一般七日报告从服务实际使用日计，按付款日计算可提前错判逾期 | 仅非加速路径，假设先付款后使用
theorem useDate (paid used : Nat) (delay : paid<used) :
    ∃ f, paid+7<f ∧ f≤used+7 := ⟨used+7,by omega⟩
--@ 26480 18037 26477 | 单纯识别向地方申报的市镇候选人时，规章纸件路径与孤立首句电子路径不同 | §18F须与后段合读，限单一候选人，无混合管辖
theorem localReport (director municipal digital paper : Prop)
    (localOnly : municipal ∧ ¬director) :
    ((director → digital) ∧ (municipal ∧ ¬director → paper)) ↔ paper := by
  simp [localOnly.1,localOnly.2]
def vendor (promised contracts : Nat) := 5000≤promised ∨ 5000≤contracts
--@ 26478 26477 | 供应商五千含本数，转包披露五百不含本数；不能混用门槛 | 仅年度转包实付，无另计债务；电子申报身份另核
theorem vendorEdges :
    vendor 5000 0 ∧ ¬(500<(500:Nat)) ∧ 500<(501:Nat) := by simp [vendor]
--@ 26478 18046 | 月末最后一天发生支出，供应商五日内明细和次月五日监管报送可能同日到期 | 适用按月存管报告，整日模型无顺延，非特别补选附加报告
theorem vendorDates (length paid : Nat) (valid : paid≤length) :
    paid+5≤length+5 ∧ (paid+5=length+5 ↔ paid=length) := by omega
--@ 26479 18043 | 专项基金设立通知须早于首份捐赠报告到期日，次月5日首次通知已迟而报告可仍按期 | 收到非竞选捐赠的首月，报告按次月第五日
theorem fundNotice (day : Nat) : day≤5 ∧ ¬day<5 ↔ day=5 := by omega
--@ 26479 18043 | 当月只收到50元贷款仍须报总数但未越过列名线 | 专项基金贷款视作捐赠，非竞选捐款，无当月其他收入
theorem fundLoan : 0<(50:Nat) ∧ ¬50<(50:Nat) := by decide
--@ 26479 18043 26514 | 另设专户不排除竞选委员会自身直接支付合规费用，但专募款不能存进竞选户 | 仅区分资金来源和支付主体，不能把委员会资产转给专户
theorem separateFunds (direct compliant transfer soleCampaignDeposit : Prop)
    (paid : direct) (ok : compliant) :
    ((direct → compliant) ∧ ¬transfer ∧ ¬soleCampaignDeposit) ↔
    ¬transfer ∧ ¬soleCampaignDeposit := by simp [paid,ok]
--@ 18035 18040 18036 | 地方转州的过渡入账区间自地方末次截止日翌日起至目的变更日，首次触发存管可能更早 | 限先有新职位筹支后提交表格，依1.13(7)取较早者
theorem transitionIn (last activity form : Nat) (active : last<activity) (later : activity<form) :
    min activity form=activity ∧ last+1≤activity ∧ activity≤form := by omega
--@ 18035 18036 | 转回市镇后仍兼任须向州申报职位时，不能自动终止州申报 | 已满足转回前提，保留主管独立要求并行报送权
theorem concurrent (incumbent ordered : Prop) (still : incumbent) :
    ¬(¬incumbent ∧ ¬ordered) := fun no => no.1 still
--@ 18046 18040 | 同日多笔存款可同日交多份报告，但把三笔合成一份不能满足逐笔要求 | 不计另须报送的过渡及外部活动表
theorem distinctDeposits (d reports : Nat) (multiple : 2≤d) (separate : d≤reports) :
    reports≠1 := by omega
--@ 26490 26491 18038 | 地方候选人报告次年才提交时，网站保留至申报年后第六年底，会晚于按选举年计的线下期限 | 仅候选人授权且有上网要求的报告；州主管处零余额同以选举年计
theorem websiteRetention (election filing : Nat) (next : filing=election+1) :
    filing+6=(election+6)+1 ∧ election+6<filing+6 := by omega
--@ 26491 18038 | 市镇有网站时仅一类别超过千元即可触发上网，不能把收入和支出各六百相加套门槛 | §18地方报告，其他类别均未超过，起算为申报截止日
theorem webCategories : (1000:Nat)<600+600 ∧ ¬1000<max (600:Nat) 600 := by decide

inductive ReportTopic where
  | lateDeposit | bankReview
  deriving DecidableEq
def clause19 (g : Bool) : ReportTopic :=
  if g then .bankReview else .lateDeposit
--@ 18041 26482 | 规章1.18(1)标出的§19(g)与本版存款迟报条款主题不符，本版§19(f)才含临选收存窗口 | 只比冻结版本的款号和主题，不推定更正文字或执法效力
theorem crossReference :
    clause19 true ≠ ReportTopic.lateDeposit ∧ clause19 false = ReportTopic.lateDeposit := by
  simp [clause19]
--@ 26482 18033 | 银行披露后七日内审阅报告，若漏候选人须另补姓名和支持反对方向 | 限普通PAC或州党委员会的候选人支出，记录细节义务另核
theorem bankReview (lag : Nat) (identified appended : Prop) (missing : ¬identified) :
    (lag≤7 ∧ (¬identified → appended)) ↔ lag≤7 ∧ appended := by simp [missing]
--@ 26490 26482 | 账户存在未偿义务且有非零赤字时，不能仅凭余额无结余认定年度申报与留存要求已终止 | 两类触发条件分别给定，假设仅有赤字无残余资产
theorem deficitReports (surplus debt : Nat) (none : surplus=0) (outstanding : 0<debt) :
    ¬(surplus=0 ∧ debt=0) ∧ debt≠surplus := by omega
--@ 26510 18033 26483 | 按相关选举和按大选起算的六年留存期，若大选在后，兼顾两者须至少到大选后六年 | 仅比较同时受两要求的同份账簿，周年坐标
theorem preserveBoth (relevant general endYear : Nat) (order : relevant≤general) :
    (relevant+6≤endYear ∧ general+6≤endYear) ↔ general+6≤endYear := by omega
--@ 26510 26513 | 变更资料与就任同日时，第20日完成首次培训合时，但同日才报变更已超过10日 | 限须向OCPF报送的委员会，材料变更与书面接受分开
theorem trainingExample : (20:Nat)≤30 ∧ ¬(20:Nat)≤10 := by decide
--@ 18027 26523 | 联名票非均分且未签字者有份额，书面通知第30日为含端点的最后日 | 两人联名，限1.04(1)(c)，通知还须说明重分及退款选择
theorem jointNoticeDeadline (receipt sent : Nat) (uneven : notifyJoint 1000 250)
    (after : receipt+30≤sent) :
    ((notifyJoint 1000 250 → sent≤receipt+30) ↔ sent=receipt+30) := by
  simp [uneven]
  omega
end MA.Finance42
#print axioms MA.Finance42.jointCapacity
#print axioms MA.Finance42.equalSplit
#print axioms MA.Finance42.allocationWitness
#print axioms MA.Finance42.unequalNotice
#print axioms MA.Finance42.specialSplit
#print axioms MA.Finance42.gamingCap
#print axioms MA.Finance42.minorExample
#print axioms MA.Finance42.oneParty
#print axioms MA.Finance42.commonControl
#print axioms MA.Finance42.rebuttal
#print axioms MA.Finance42.partyMaximum
#print axioms MA.Finance42.houseRoom
#print axioms MA.Finance42.officeContrast
#print axioms MA.Finance42.senateSources
#print axioms MA.Finance42.publicFunds
#print axioms MA.Finance42.ballotTransfer
#print axioms MA.Finance42.careAmendment
#print axioms MA.Finance42.debtRoom
#print axioms MA.Finance42.oldDebt
#print axioms MA.Finance42.loanPeriods
#print axioms MA.Finance42.costFree
#print axioms MA.Finance42.grossSale
#print axioms MA.Finance42.reusableAsset
#print axioms MA.Finance42.equalValue
#print axioms MA.Finance42.normalReward
#print axioms MA.Finance42.familyCare
#print axioms MA.Finance42.tenderGap
#print axioms MA.Finance42.authorization
#print axioms MA.Finance42.authorizationAhead
#print axioms MA.Finance42.aggregateOccupation
#print axioms MA.Finance42.supplementClock
#print axioms MA.Finance42.subsequentGift
#print axioms MA.Finance42.addressRecords
#print axioms MA.Finance42.bundleLimit
#print axioms MA.Finance42.sumNotTrigger
#print axioms MA.Finance42.bundleRoutes
#print axioms MA.Finance42.bundleDates
#print axioms MA.Finance42.anonymousDonation
#print axioms MA.Finance42.signatureBarrier
#print axioms MA.Finance42.trainingGap
#print axioms MA.Finance42.caucusVote
#print axioms MA.Finance42.employerMajority
#print axioms MA.Finance42.charitySeparate
#print axioms MA.Finance42.viewOnly
#print axioms MA.Finance42.linkTarget
#print axioms MA.Finance42.giveNotSolicit
#print axioms MA.Finance42.employmentException
#print axioms MA.Finance42.threatStage
#print axioms MA.Finance42.lateWindow
#print axioms MA.Finance42.cardLag
#print axioms MA.Finance42.stateDeadline
#print axioms MA.Finance42.neutralGuide
#print axioms MA.Finance42.rapidImpliesAnnual
#print axioms MA.Finance42.useDate
#print axioms MA.Finance42.localReport
#print axioms MA.Finance42.vendorEdges
#print axioms MA.Finance42.vendorDates
#print axioms MA.Finance42.fundNotice
#print axioms MA.Finance42.fundLoan
#print axioms MA.Finance42.separateFunds
#print axioms MA.Finance42.transitionIn
#print axioms MA.Finance42.concurrent
#print axioms MA.Finance42.distinctDeposits
#print axioms MA.Finance42.websiteRetention
#print axioms MA.Finance42.webCategories
#print axioms MA.Finance42.crossReference
#print axioms MA.Finance42.bankReview
#print axioms MA.Finance42.deficitReports
#print axioms MA.Finance42.preserveBoth
#print axioms MA.Finance42.trainingExample
#print axioms MA.Finance42.jointNoticeDeadline
